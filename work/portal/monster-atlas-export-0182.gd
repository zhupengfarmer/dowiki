extends SceneTree

var chapter:int=0
var checks:Array=[]
var boundary_results:Array=[]

func check(label:String,actual:Variant,expected:Variant)->void:
	checks.append({"label":label,"pass":actual==expected,"actual":actual,"expected":expected})

func _initialize()->void:
	export_monster_atlas()
	verify_endless_spawns()
	var failures:Array=checks.filter(func(r):return not r["pass"])
	var file=FileAccess.open("res://validation.json",FileAccess.WRITE)
	file.store_string(JSON.stringify({"pass":failures.is_empty(),"checks":checks.size(),"failures":failures,"version":Defs.BUILD,"boundaries":boundary_results}))
	file.close()
	quit(0 if failures.is_empty() else 1)

func verify_endless_spawns()->void:
	var atlas:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://monster-atlas.json"))
	var previous_champions:bool=Sim.champions
	Sim.champions=false
	for layer:int in [1999,2000,2001,2050,3000,4000,4001,4500,5000,5500,6000,6001,6500,7000,8500,10000,11000,12000]:
		var expected:Dictionary=atlas.endless[layer-1]
		check("boundary map mod count "+str(layer),expected.mods.size(),5 if layer<2000 else 6)
		var top_il:int=Defs.stage_item_level(int(expected.zone),int(expected.depth),EndlessData.DIFF)+EndlessData.il_bonus(layer)
		check("boundary item level maximum "+str(layer),int(expected.ilMax),top_il)
		check("boundary item level minimum "+str(layer),int(expected.ilMin),top_il-Defs.DIFF_ITEM_LEVEL_SPREAD)
		check("boundary quantity "+str(layer),int(expected.dqBp),EndlessData.dq_bonus_bp(layer))
		check("boundary ultimate odds "+str(layer),int(expected.ultOdds),EndlessData.ult_pet_odds(layer))
		var generated_item_levels:Array=[]
		if layer in [4000,4001,6000,6001,12000]:
			for item_seed:int in range(1,65):
				var item:Dictionary=Items.generate(DRng.new(item_seed),70,Defs.Rarity.RARE,"knight","","?",0,Defs.OWN_CLASS_BP,0,top_il)
				var item_level:int=Items.item_level(item)
				check("native generated item level "+str(layer)+"/"+str(item_seed),item_level>=int(expected.ilMin) and item_level<=int(expected.ilMax),true)
				generated_item_levels.append(item_level)
			check("generated item reaches minimum "+str(layer),generated_item_levels.min(),int(expected.ilMin))
			check("generated item reaches maximum "+str(layer),generated_item_levels.max(),int(expected.ilMax))
		boundary_results.append({"layer":layer,"hpPct":expected.hpPct,"dmgPct":expected.dmgPct,"zone":expected.zone,"depth":expected.depth,"enemies":expected.enemies.size(),"uberEndless":EndlessData.is_uber(layer),"dropQuantityBp":expected.dqBp,"ilMin":expected.ilMin,"ilMax":expected.ilMax,"waves":expected.waves,"kind":expected.kind,"ultOdds":expected.ultOdds,"sigilPpm":expected.sigilPpm,"generatedItemLevels":generated_item_levels})
		for seed_value:int in range(1,33):
			var sim:Sim=Sim.new(Sim.new_state(73117+seed_value*997,"knight"))
			sim._endless_set(layer)
			sim.st.phase="fight"
			sim.st.wave=1 if seed_value%2 else int(Defs.stage(int(sim.st.zone),int(sim.st.depth)).enc)-1
			sim._spawn_wave()
			for enemy:Dictionary in sim.st.enemies:
				var trait_id:String=str(enemy.get("tr",""))
				check("boundary trait valid "+str(layer),trait_id=="" or trait_id in Defs.ULT_TRAIT_IDS,true)
				if layer<2000:check("no ultimate trait before threshold",trait_id,"")
				var found:bool=false
				for variant:Dictionary in expected.enemies:
					if str(variant.mob)!=str(enemy.t) or bool(variant.elite)!=bool(enemy.elite):continue
					var same:bool=true
					for key:String in ["sm","sl","sv","mhp","dmg","dmin","dmax","xp","armor","mres","aspd","mvp","crit","critdmg","dodge","size","boss","mini","elite"]:
						var value:Variant=variant[key]
						if key=="mhp" and trait_id=="u_aegis":value=int(value)*160/100
						if key=="mvp" and trait_id=="u_rush":value=int(value)*300/100
						if value!=enemy[key]:same=false
					if same:found=true;break
				check("actual endless spawn matches "+str(layer)+"/"+str(seed_value)+"/"+str(enemy.t),found,true)
	Sim.champions=previous_champions
	check("4000 remains ordinary Endless",EndlessData.is_uber(4000),false)
	check("4001 starts Uber Endless",EndlessData.is_uber(4001),true)
	check("6000 final layer",EndlessData.MAX,12000)
	for pair:Array in [[4000,655980761,30417],[4001,754377875,33459],[6000,3731083912,90883]]:
		check("boundary HP percentage "+str(pair[0]),EndlessData.hp_pct(pair[0]),pair[1])
		check("boundary damage percentage "+str(pair[0]),EndlessData.dmg_pct(pair[0]),pair[2])

func export_shift_forms(sim:Sim)->Array:
	var boss:Dictionary=sim.st.enemies[0]
	var forms:Array=[]
	var first:Dictionary=monster_panel(sim,boss)
	first["mob"]=boss.t;first["phase"]="knight";forms.append(first)
	check("shift initial form",boss.t,"ss_knight")
	check("shift guards count",sim.st.enemies.size()-1,4)
	boss.hp=boss.ufl
	sim._shift_tick()
	check("shift leaves at 60 percent",int(boss.ssp),2)
	for group:int in range(4):
		check("shift sequential guard "+str(group),int(boss.ssc),group)
		for guard:Dictionary in sim.st.enemies:
			if int(guard.get("ug",-1))==group:guard.hp=0
		sim._shift_tick()
	check("shift mage after guards",boss.t,"ss_mage")
	check("shift aegis is quarter max HP",int(boss.ssh),int(boss.mhp)*25/100)
	check("shift holds during shield",bool(boss.hold),true)
	var mage:Dictionary=monster_panel(sim,boss)
	mage["mob"]=boss.t;mage["phase"]="mage";forms.append(mage)
	var hp_before:int=int(boss.hp)
	sim._enemy_take(boss,int(boss.ssh)*10000/1900+10000,"physical")
	check("shift breaks shield",int(boss.ssh),0)
	check("shield overflow does not damage HP",int(boss.hp),hp_before)
	check("shield break resumes boss",boss.has("hold"),false)
	boss.hp=boss.ufl
	sim._shift_tick()
	check("shift final assassin",boss.t,"ss_assassin")
	check("shift retains damage taken multiplier",int(boss.stk),1900)
	var assassin:Dictionary=monster_panel(sim,boss)
	assassin["mob"]=boss.t;assassin["phase"]="assassin";forms.append(assassin)
	return forms

func monster_panel(s:Sim,e:Dictionary)->Dictionary:
	var o:Dictionary={}
	for k:String in ["lvl","hp","mhp","dmg","dmin","dmax","xp","armor","mres","aspd","mvp","crit","critdmg","dodge","size","sp","boss","mini","elite","big","cor","ab"]:o[k]=e.get(k,false if k in ["boss","mini","elite","big","cor"] else 0)
	o["eliteDamage"]=Sim.big(e)
	o["infusion"]=Defs.infusion(int(s.st.zone),int(s.st.depth),s.difficulty())
	for key:String in ["sm","sl","sv","stk","ssh","sshm","ssp","dorm","hold"]:
		if e.has(key):o[key]=e[key]
	return o
func monster_pack_positions(entries:Array)->Array:
	var rows:Dictionary={};var out:Array=[]
	for entry:Array in entries:
		var row:int=int(entry[2])
		if not rows.has(row):rows[row]=[]
		for i in int(entry[1]):rows[row].append(str(entry[0]))
	var keys:Array=rows.keys();keys.sort();var idx:int=0
	for row:int in keys:
		for mob:String in rows[row]:out.append({"mob":mob,"row":row,"index":idx});idx+=1
	return out
func export_monster_atlas()->void:
	chapter=14
	var atlas:Dictionary={"gameVersion":Defs.BUILD,"encounters":[],"endless":[],"uber":[],"mobs":DeskData.MOBS,"abilities":DeskData.EABIL,"enemyStatuses":DeskData.ESTATUS,"traits":Defs.TRAITS,"rules":{}}
	var rules:Dictionary=atlas.rules
	rules["difficulty"]=Defs.DIFFICULTIES;rules["waveDrops"]=Defs.DROPS;rules["champChance"]=Defs.CHAMP_BP
	rules["eliteHP"]=Defs.ELITE_HP_MULT;rules["eliteDamage"]=Defs.ELITE_DMG_PCT;rules["rareHP"]=Defs.CHAMP_HP_PCT;rules["rareDamage"]=Defs.CHAMP_DMG_PCT;rules["rareXP"]=Defs.CHAMP_XP_MULT
	rules["corruptStats"]=Defs.CORRUPT_STAT_PCT;rules["corruptMarkedHP"]=Defs.CORRUPT_CHAMP_HP_PCT;rules["tenacity"]=Defs.TENACITY_PCT;rules["softTenacity"]=Defs.TENACITY_SOFT_PCT;rules["tickMs"]=Defs.TICK_MS
	rules["materialDrops"]=Defs.MAT_DROPS;rules["materialMultipliers"]=Defs.MAT_DROP_MULT;rules["uber"]=UberData.BOSSES
	atlas["waveRewards"]=[]
	for diff in 3:
		var s:Sim=Sim.new(Sim.new_state(89371,"knight"));s.st.diff=diff
		for stage_index in Defs.STAGES.size():
			var zone:int=stage_index/7+1;var depth:int=stage_index%7+1;var stage:Dictionary=Defs.STAGES[stage_index]
			s.st.zone=zone;s.st.depth=depth;s.st.endless=0;s.st.cor=0
			var levels:Array=Defs.enemy_levels(zone,depth,diff);var groups:Dictionary={};var pools:Array=stage.pool
			for kind:String in ["normal","elite","mini","boss"]:
				var drop:Dictionary=Defs.DROPS[kind];var df:Dictionary=Defs.DIFFICULTIES[diff];var values:Array=[]
				for edge:int in [0,1]:
					var lvl:int=int(levels[edge]) if kind=="normal" else int(levels[1])
					values.append(Defs.round_div(int(drop.gold_mult)*lvl*(800 if edge==0 else 1200)*(10000+int(df.gold_bp)*int(stage.lvl[0])),10000000)*int(df.gold_pct)/100)
				var endless_values:Array=[]
				for edge:int in [0,1]:endless_values.append(Defs.round_div(int(drop.gold_mult)*70*(800 if edge==0 else 1200)*(10000+int(df.gold_bp)*int(stage.lvl[0])),10000000)*int(df.gold_pct)/100*EndlessData.GOLD_MULT_PCT/100)
				atlas.waveRewards.append({"diff":diff,"zone":zone,"depth":depth,"kind":kind,"chance":drop.gold_bp,"min":maxi(1,int(values[0])),"max":maxi(1,int(values[1])),"endlessMin":maxi(1,int(endless_values[0])),"endlessMax":maxi(1,int(endless_values[1]))})
			var marked_candidates:Array=[]
			if stage.boss.is_empty():
				s.st.cor=1
				for pack:Array in pools:
					var strongest:Dictionary={}
					for pos:Dictionary in monster_pack_positions(pack[1]):
						var candidate:Dictionary=s._make_enemy(pos.mob,int(levels[1]),int(pos.index),int(pos.row),true,0)
						if strongest.is_empty() or int(candidate.mhp)>int(strongest.mhp):strongest=candidate
					if not strongest.is_empty() and strongest.t not in marked_candidates:marked_candidates.append(strongest.t)
				s.st.cor=0
			for pack_index in pools.size()+1:
				var last:bool=pack_index==pools.size()
				var entries:Array=stage.boss if last else pools[pack_index][1]
				var positions:Array=monster_pack_positions(entries)
				for pos:Dictionary in positions:
					var key:String=pos.mob+("|last" if last else "|pool")
					if not groups.has(key):groups[key]={"mob":pos.mob,"last":last,"positions":[],"packs":[]}
					groups[key].positions.append(pos)
				for entry:Array in entries:
					var key:String=str(entry[0])+("|last" if last else "|pool")
					groups[key].packs.append({"pack":pack_index,"weight":0 if last else int(pools[pack_index][0]),"count":int(entry[1]),"row":int(entry[2])})
			for group:Dictionary in groups.values():
				var mob:String=group.mob;var lead:int=int(Defs.MOBS[mob].lead) if group.last else 0
				var record:Dictionary={"mob":mob,"diff":diff,"zone":zone,"depth":depth,"last":group.last,"waveKind":("mini" if stage.mini else "boss") if group.last else "normal","eliteChance":int(stage.elite_bp),"rareChance":Defs.champ_bp(int(levels[1]),diff),"levels":levels,"waves":stage.enc,"packs":group.packs,"variants":[]}
				for cor in [0,1]:
					for grade:String in ["normal","elite","swift","brutal","ironhide","leeching","enraged","warded"]:
						if group.last and grade!="normal":continue
						if grade not in ["normal","elite"] and int(levels[1])<int(Defs.TRAITS[grade].from):continue
						var lvls:Array=[int(levels[1])] if group.last or grade=="elite" else range(int(levels[0]),int(levels[1])+1)
						for origin_level:int in lvls:
							s.st.cor=cor;var first:Dictionary={};var all_ab:Array=[]
							for pos:Dictionary in group.positions:
								var e:Dictionary=s._make_enemy(mob,origin_level,int(pos.index),int(pos.row),grade=="elite",lead)
								e.big=group.last or grade=="elite"
								if grade not in ["normal","elite"]:s._make_champion(e,grade,int(levels[1]))
								if first.is_empty():first=e
								for aid:String in e.ab:
									if aid not in all_ab:all_ab.append(aid)
							first.ab=all_ab
							var panel:Dictionary=monster_panel(s,first);panel["grade"]=grade;panel["originLevel"]=origin_level;panel["cor"]=cor>0
							record.variants.append(panel)
							check("monster actual HP positive "+mob+str(diff)+str(stage_index)+grade+str(cor)+str(origin_level),int(first.mhp)>0,true)
				if mob in marked_candidates:
					for variant:Dictionary in record.variants.duplicate():
						if variant.cor and variant.grade=="elite":
							var marked:Dictionary=variant.duplicate(true);marked["marked"]=true;marked.grade="corrupt_final";marked.hp=int(marked.hp)*Defs.CORRUPT_CHAMP_HP_PCT/100;marked.mhp=marked.hp;marked.size=int(marked.size)*12/10;record.variants.append(marked)
				atlas.encounters.append(record)
	# Every endless layer uses its own actual rotating stage, map-wide traits, and final-zone stat baseline.
	for layer in range(1,EndlessData.MAX+1):
		var s:Sim=Sim.new(Sim.new_state(89371,"knight"));s._endless_set(layer)
		var stage:Dictionary=Defs.stage(int(s.st.zone),int(s.st.depth));var packs:Array=stage.pool.duplicate();packs.append([0,stage.boss]);var groups:Dictionary={}
		for pi in packs.size():
			var last:bool=pi==packs.size()-1
			for pos:Dictionary in monster_pack_positions(packs[pi][1]):
				var key:String=pos.mob+("|last" if last else "|pool")
				if not groups.has(key):groups[key]={"mob":pos.mob,"last":last,"positions":[]}
				groups[key].positions.append(pos)
		var top_il:int=Defs.stage_item_level(int(s.st.zone),int(s.st.depth),EndlessData.DIFF)+EndlessData.il_bonus(layer)
		var sigils:Dictionary={}
		for kind:String in ["normal","elite","mini","boss"]:
			sigils[kind]={"legendary":Defs.sigil_ppm(kind,Defs.Rarity.LEGENDARY,EndlessData.DIFF,int(s.st.zone),int(s.st.depth),layer),"mythic":Defs.sigil_ppm(kind,Defs.Rarity.MYTHIC,EndlessData.DIFF,int(s.st.zone),int(s.st.depth),layer),"primal":Defs.sigil_ppm(kind,Defs.Rarity.DIVINE,EndlessData.DIFF,int(s.st.zone),int(s.st.depth),layer)}
		var out:Dictionary={"abyssMods":EndlessData.abyss_mods(layer),"shieldBase":EndlessData.shield_layers(layer,"normal"),"layer":layer,"zone":s.st.zone,"depth":s.st.depth,"mods":s.endless_mods(),"hpPct":EndlessData.hp_pct(layer),"dmgPct":EndlessData.dmg_pct(layer),"ilMin":top_il-Defs.DIFF_ITEM_LEVEL_SPREAD,"ilMax":top_il,"ilBonus":EndlessData.il_bonus(layer),"waves":Defs.stage_waves(int(s.st.zone),int(s.st.depth)),"kind":("mini" if stage.mini else "boss") if not stage.boss.is_empty() else "normal","dqBp":EndlessData.dq_bonus_bp(layer),"ultOdds":EndlessData.ult_pet_odds(layer),"sigilPpm":sigils,"enemies":[]}
		for group:Dictionary in groups.values():
			for elite in [false,true]:
				if group.last and elite:continue
				var lead:int=int(Defs.MOBS[group.mob].lead) if group.last else 0;var pos:Dictionary=group.positions[0]
				var e:Dictionary=s._make_enemy(group.mob,70,int(pos.index),int(pos.row),elite,lead);e.big=group.last or elite
				var all_ab:Array=[]
				for p:Dictionary in group.positions:
					var other:Dictionary=s._make_enemy(group.mob,70,int(p.index),int(p.row),elite,lead)
					for aid:String in other.ab:
						if aid not in all_ab:all_ab.append(aid)
				e.ab=all_ab
				var panel:Dictionary=monster_panel(s,e);panel["mob"]=group.mob;panel["last"]=group.last;out.enemies.append(panel)
		atlas.endless.append(out)
		if layer in [1,50,150,300,700,1400,2000,4000,4001,6000]:check("endless layer exported "+str(layer),not out.enemies.is_empty(),true)
	for uid:String in UberData.ORDER:
		var s:Sim=Sim.new(Sim.new_state(89371,"knight"));var u:Dictionary=UberData.BOSSES[uid];s.st.uber=uid;s.st.zone=u.at[0];s.st.depth=u.at[1];s.st.diff=u.at[2];s._uber_spawn(70)
		var enemies:Array=[]
		for e:Dictionary in s.st.enemies:
			var o:Dictionary=monster_panel(s,e);o["mob"]=e.t;o["group"]=e.get("ug",-1);enemies.append(o)
		var uber_record:Dictionary={"id":uid,"enemies":enemies,"mechanics":u}
		if str(u.get("kind",""))=="shift":uber_record["forms"]=export_shift_forms(s)
		atlas.uber.append(uber_record)
	validate_monster_spawn_panels(atlas)
	var file=FileAccess.open("res://monster-atlas.json",FileAccess.WRITE);file.store_string(JSON.stringify(atlas));file.close()
	check("all monster tables present",atlas.mobs.size(),61)
	check("all 12000 endless layers present",atlas.endless.size(),12000)

func validate_monster_spawn_panels(atlas:Dictionary)->void:
	chapter=15
	var old_champions:bool=Sim.champions;var old_forced:String=Sim.force_trait
	var index:Dictionary={};var rewards:Dictionary={}
	for r:Dictionary in atlas.encounters:index[str(r.diff)+"/"+str(r.zone)+"/"+str(r.depth)+"/"+r.mob+"/"+str(r.last)]=r
	for r:Dictionary in atlas.waveRewards:rewards[str(r.diff)+"/"+str(r.zone)+"/"+str(r.depth)+"/"+r.kind]=r
	for diff in 3:
		for si in 70:
			var zone:int=si/7+1;var depth:int=si%7+1;var stage:Dictionary=Defs.STAGES[si]
			for mode:String in ["normal","elite","swift","ironhide","corrupt","final"]:
				if mode in ["swift","ironhide"] and int(Defs.enemy_levels(zone,depth,diff)[1])<int(Defs.TRAITS[mode].from):continue
				Sim.champions=false;Sim.force_trait=mode if mode in ["swift","ironhide"] else ""
				var s:Sim=Sim.new(Sim.new_state(73117+si*13+diff*997+mode.length(),"knight"));s.st.diff=diff;s.st.zone=zone;s.st.depth=depth;s.st.phase="fight";s.st.wave=int(stage.enc)-1 if mode=="final" else 1;s.st.elw=[2] if mode=="elite" else [];s.st.cor=1 if mode in ["corrupt","final"] else 0
				s.hs.gf_bp=0;s._spawn_wave()
				var last:bool=mode=="final" and not stage.boss.is_empty()
				for e:Dictionary in s.st.enemies:
					var key:String=str(diff)+"/"+str(zone)+"/"+str(depth)+"/"+str(e.t)+"/"+str(last)
					var r:Dictionary=index[key];var grade:String=str(e.get("tr","elite" if e.elite else "normal"))
					if e.get("cb",false) and stage.boss.is_empty():grade="corrupt_final"
					var match_panel:bool=false
					for v:Dictionary in r.variants:
						if v.grade!=grade or v.cor!=(s.st.cor>0) or v.lvl!=e.lvl:continue
						var same:bool=true
						for field:String in ["mhp","dmg","dmin","dmax","xp","armor","mres","aspd","mvp","crit","critdmg","dodge","size","boss","mini","elite","big"]:
							if v[field]!=e[field]:same=false
						for aid:String in e.ab:
							if aid not in v.ab:same=false
						if same:match_panel=true;break
					check("actual spawn matches exported panel "+key+"/"+mode,match_panel,true)
				# Run the original wave-reward function, with personal gold bonuses at zero.
				s.events.clear();s._wave_loot(0)
				var reward:Dictionary=rewards[str(diff)+"/"+str(zone)+"/"+str(depth)+"/"+str(s.st.enc)]
				for event:Dictionary in s.events:
					if event.e=="gold":check("actual wave gold within exported range "+str(diff)+"/"+str(si)+"/"+mode,int(event.n)>=int(reward.min) and int(event.n)<=int(reward.max),true)
	Sim.champions=old_champions;Sim.force_trait=old_forced
