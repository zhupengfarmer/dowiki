func monster_panel(s:Sim,e:Dictionary)->Dictionary:
	var o:Dictionary={}
	for k:String in ["lvl","hp","mhp","dmg","dmin","dmax","xp","armor","mres","aspd","mvp","crit","critdmg","dodge","size","sp","boss","mini","elite","big","cor","ab"]:o[k]=e.get(k,false if k in ["boss","mini","elite","big","cor"] else 0)
	o["eliteDamage"]=Sim.big(e)
	o["infusion"]=Defs.infusion(int(s.st.zone),int(s.st.depth),s.difficulty())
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
		var out:Dictionary={"layer":layer,"zone":s.st.zone,"depth":s.st.depth,"mods":s.endless_mods(),"hpPct":EndlessData.hp_pct(layer),"dmgPct":EndlessData.dmg_pct(layer),"enemies":[]}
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
		if layer in [1,50,150,300,700,1400,2000]:check("endless layer exported "+str(layer),not out.enemies.is_empty(),true)
	for uid:String in UberData.ORDER:
		var s:Sim=Sim.new(Sim.new_state(89371,"knight"));var u:Dictionary=UberData.BOSSES[uid];s.st.uber=uid;s.st.zone=u.at[0];s.st.depth=u.at[1];s.st.diff=u.at[2];s._uber_spawn(70)
		var enemies:Array=[]
		for e:Dictionary in s.st.enemies:
			var o:Dictionary=monster_panel(s,e);o["mob"]=e.t;o["group"]=e.get("ug",-1);enemies.append(o)
		atlas.uber.append({"id":uid,"enemies":enemies})
	validate_monster_spawn_panels(atlas)
	var file=FileAccess.open("res://monster-atlas.json",FileAccess.WRITE);file.store_string(JSON.stringify(atlas));file.close()
	check("all monster tables present",atlas.mobs.size(),58)
	check("all 2000 endless layers present",atlas.endless.size(),2000)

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
