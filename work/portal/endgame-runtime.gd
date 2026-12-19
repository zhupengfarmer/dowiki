extends SceneTree
var checks:Array=[]
var data:Dictionary={}
func check(label:String,actual:Variant,expected:Variant)->void:
	checks.append({"label":label,"actual":actual,"expected":expected,"pass":actual==expected})
func fresh()->Sim:
	var s:Sim=Sim.new(Sim.new_state(38476,"knight"))
	s.st.hero.lvl=70
	s.recompute()
	return s
func unlock(s:Sim)->void:
	s.st.rec[s._rec_key(10,7,2)]=[1,100]
func panel(e:Dictionary)->Dictionary:
	var out:Dictionary={}
	for k:String in ["t","boss","mini","elite","lvl","mhp","dmg","dmin","dmax","armor","mres","aspd","ab","size","sp","ranged","dt","mvp","crit","critdmg","dodge","xp","big","cor","dorm","ug"]:
		if e.has(k):out[k]=e[k]
	return out
func test_paragon()->void:
	var rows:Array=[]
	for lvl:int in [0,1,9,10,19,20,49,50,199,200,299,300,399,400,474,475,499,500,999,1000,1999,2000]:
		rows.append({"level":lvl,"nextLevel":lvl+1,"xp":Defs.paragon_xp_need(lvl)})
	data.paragon={"definitions":Defs.PARAGON,"keys":Defs.PARAGON_KEYS,"categories":Defs.PARAGON_CATS,"pointsPerLevel":Defs.PARAGON_POINTS,"xpSamples":rows,"xpKnots":Defs.PARAGON_KNOTS,"xpGrowth":Defs.PARAGON_GROWTH,"xpReference":Defs.PARAGON_REF,"xpNeed69":Defs.xp_need(69)}
	var s:Sim=fresh()
	s.st.hero.lvl=69;s.st.hero.xp=Defs.xp_need(69)-1;s.st.hero.pxp=0;s.st.hero.plvl=0
	s._gain_xp(1+1234)
	check("level 69 to 70",s.st.hero.lvl,70)
	check("surplus normal XP becomes Zenith XP",s.st.hero.pxp,1234)
	check("normal XP zero at max level",s.st.hero.xp,0)
	s=fresh();s.st.hero.pxp=0;s.st.hero.plvl=0
	s._gain_xp(Defs.paragon_xp_need(0)-1)
	check("Zenith XP threshold minus one",s.paragon_level(),0)
	s._gain_xp(1)
	check("first Zenith level",s.paragon_level(),1)
	check("first Zenith point",s.paragon_points_free(),1)
	s._gain_xp(Defs.paragon_xp_need(1)+Defs.paragon_xp_need(2)+123)
	check("multiple Zenith levels in one grant",s.paragon_level(),3)
	check("surplus Zenith XP",s.st.hero.pxp,123)
	for key:String in Defs.PARAGON_KEYS:
		s=fresh();s.st.hero.plvl=1000
		var baseline:Dictionary=s.hs.duplicate(true)
		check("allocate Zenith "+key,s.apply_intent({"a":"paragon","id":key,"n":1}),"")
		check("Zenith rank "+key,s.paragon_rank(key),1)
		var def:Dictionary=Defs.PARAGON[key]
		var stat:String=str(def.stat)
		if stat=="main":stat=Defs.CLASSES.knight.primary
		var changes:Dictionary={}
		for sk:String in s.hs:
			if s.hs[sk]!=baseline.get(sk):changes[sk]={"before":baseline.get(sk),"after":s.hs[sk]}
		data.paragon.get_or_add("runtimeStatChanges",{})[key]=changes
		if int(def.max)>0:
			check("bulk allocation clamps to cap "+key,s.apply_intent({"a":"paragon","id":key,"n":999}),"")
			check("capped Zenith rank "+key,s.paragon_rank(key),int(def.max))
			check("allocation rejected at cap "+key,s.apply_intent({"a":"paragon","id":key}),"max_level")
		var gold:int=int(s.st.hero.gold)
		check("free Zenith reset "+key,s.apply_intent({"a":"paragon_reset"}),"")
		check("reset keeps gold "+key,int(s.st.hero.gold),gold)
		check("reset refunds all points "+key,s.paragon_points_free(),1000)
	check("no points on new Zenith character",fresh().apply_intent({"a":"paragon","id":"main"}),"no_points")
func test_endless()->void:
	var s:Sim=fresh()
	check("Endless locked before final bloodmoon clear",s.endless_open(),false)
	check("Endless entry denied while locked",s.apply_intent({"a":"endless","n":1}),"locked")
	unlock(s)
	check("Endless unlock after final bloodmoon clear",s.endless_open(),true)
	check("first layer selectable",s.endless_pick_max(),1)
	check("cannot skip uncompleted layer",s.apply_intent({"a":"endless","n":2}),"locked")
	check("enter first Endless layer",s.apply_intent({"a":"endless","n":1}),"")
	check("Endless fixed to bloodmoon",s.difficulty(),2)
	check("Endless requires no key",s.cur_needs_key(),false)
	s._endless_done()
	check("Endless completion records best",s.endless_best(),1)
	check("second layer unlocks",s.endless_pick_max(),2)
	s.st.eb=2000
	check("Endless maximum layer capped",s.endless_pick_max(),2000)
	check("Endless 2001 rejected",s.apply_intent({"a":"endless","n":2001}),"locked")
	var layers:Array=[]
	for n:int in range(1,2001):
		var zd:Array=EndlessData.zd(n)
		var mods:Array=EndlessData.mods(n)
		check("Endless deterministic mods "+str(n),mods,EndlessData.mods(n))
		var unique:Dictionary={}
		for m:String in mods:unique[m]=true
		check("Endless unique mod count "+str(n),unique.size(),EndlessData.mod_count(n))
		check("Endless 70-stage cycle "+str(n),zd,[((n-1)%70)/7+1,(n-1)%7+1])
		var top_il:int=Defs.stage_item_level(int(zd[0]),int(zd[1]),2)+EndlessData.il_bonus(n)
		var sigils:Dictionary={}
		for kind:String in ["normal","elite","mini","boss"]:
			sigils[kind]={"legendary":Defs.sigil_ppm(kind,Defs.Rarity.LEGENDARY,2,int(zd[0]),int(zd[1]),n),"mythic":Defs.sigil_ppm(kind,Defs.Rarity.MYTHIC,2,int(zd[0]),int(zd[1]),n),"primal":Defs.sigil_ppm(kind,Defs.Rarity.DIVINE,2,int(zd[0]),int(zd[1]),n)}
		var row:Dictionary={"layer":n,"zone":zd[0],"depth":zd[1],"hpPct":EndlessData.hp_pct(n),"dmgPct":EndlessData.dmg_pct(n),"ilBonus":EndlessData.il_bonus(n),"mods":mods,"itemLevelMin":top_il-Defs.DIFF_ITEM_LEVEL_SPREAD,"itemLevelMax":top_il,"sigilPpm":sigils}
		layers.append(row)
	check("layer 1 hp multiplier",EndlessData.hp_pct(1),120)
	check("layer 1 damage multiplier",EndlessData.dmg_pct(1),115)
	check("layer 300 item bonus",EndlessData.il_bonus(300),900)
	check("layer 301 item bonus",EndlessData.il_bonus(301),901)
	check("layer 2000 item bonus",EndlessData.il_bonus(2000),2600)
	var samples:Array=[]
	for n:int in [1,49,50,70,71,149,150,299,300,301,699,700,1399,1400,2000]:
		s._endless_set(n)
		var zd:Array=EndlessData.zd(n)
		var stage:Dictionary=Defs.stage(int(zd[0]),int(zd[1]))
		var mob:String=str(stage.pool[0][1][0][0])
		var e:Dictionary=s._make_enemy(mob,70,0)
		var top_il:int=int(layers[n-1].itemLevelMax)
		var item_levels:Array=[]
		for seed_v:int in range(1,41):
			var item:Dictionary=Items.generate(DRng.new(seed_v),70,Defs.Rarity.RARE,"knight","","?",0,Defs.OWN_CLASS_BP,0,top_il)
			check("Endless actual generated item rarity "+str(n)+"/"+str(seed_v),int(item.rar),Defs.Rarity.RARE)
			var il:int=Items.item_level(item)
			check("Endless actual generated item level range "+str(n)+"/"+str(seed_v),il>=top_il-10 and il<=top_il,true)
			item_levels.append(il)
		var weights:Array=s.loot_weights_at("normal",70,2)
		check("Endless gear has no common "+str(n),int(weights[1]),0)
		check("Endless gear has no uncommon "+str(n),int(weights[2]),0)
		check("Endless final gear has no legendary "+str(n),int(weights[4]),0)
		var champ:Dictionary=e.duplicate(true);s._make_champion(champ,"warded",70)
		check("Endless champion remains level 70 "+str(n),int(champ.lvl),70)
		samples.append({"layer":n,"sampleMob":panel(e),"sampleChampion":panel(champ),"generatedItemLevels":item_levels,"gearWeights":weights,"drops":{"normal":s.endless_drops(n,"normal"),"elite":s.endless_drops(n,"elite"),"mini":s.endless_drops(n,"mini"),"boss":s.endless_drops(n,"boss")}})
	check("Endless stage 1 item level",int(layers[0].itemLevelMax),903)
	check("Endless stage 70 item level",int(layers[69].itemLevelMax),1210)
	check("Endless stage 71 item level falls at map cycle",int(layers[70].itemLevelMax),1113)
	check("Endless stage 300 item level",int(layers[299].itemLevelMax),1838)
	check("Endless stage 301 item level",int(layers[300].itemLevelMax),1840)
	check("Endless stage 2000 item level",int(layers[1999].itemLevelMax),3564)
	s._endless_set(3);s.st.enc="mini";s.st.enemies=[s._make_enemy("grave_spider",70,0)]
	var keys_before:int=int(s.st.keys[2]);s._wave_loot(0)
	check("Endless mini encounter still awards key",int(s.st.keys[2]),keys_before+1)
	var traits:Dictionary={}
	for m:String in EndlessData.MODS:traits[m]=Defs.TRAITS[m]
	data.endless={"max":EndlessData.MAX,"difficulty":EndlessData.DIFF,"lateFrom":EndlessData.LATE_FROM,"hpStart":EndlessData.HP_START,"hpGrowthPermille":EndlessData.HP_GROW_PM,"hpLatePerTenThousand":EndlessData.HP_LATE_PM,"dmgStart":EndlessData.DMG_START,"dmgGrowthPermille":EndlessData.DMG_GROW_PM,"dmgLatePerTenThousand":EndlessData.DMG_LATE_PM,"hpCap":EndlessData.HP_CAP,"itemLevelPerStage":Defs.ENDLESS_IL_PER_STAGE,"lateItemLevelPerStage":EndlessData.IL_LATE_PER_STAGE,"legendaryMultiplier":EndlessData.LEG_MULT,"rareMultiplierPct":EndlessData.RARE_MULT_PCT,"goldMultiplierPct":EndlessData.GOLD_MULT_PCT,"gemMultiplierPct":EndlessData.GEM_MULT_PCT,"xpPct":EndlessData.XP_PCT,"modThresholds":EndlessData.MODS_AT,"traits":traits,"layers":layers,"samples":samples}
func uber_spawn()->Sim:
	var s:Sim=fresh();s.st.uber="void_devourer";s.st.endless=0;s.st.zone=10;s.st.depth=7;s.st.diff=2
	s._uber_spawn(70)
	return s
func test_uber()->void:
	var s:Sim=fresh()
	check("Uber unknown",s.uber_error("missing"),"unknown")
	check("Uber initially locked",s.uber_error("void_devourer"),"locked")
	unlock(s)
	check("Uber unlocked",s.uber_error("void_devourer"),"")
	check("Uber entry",s.apply_intent({"a":"uber","id":"void_devourer"}),"")
	check("Uber bloodmoon difficulty",s.difficulty(),2)
	check("Uber requires no key",s.cur_needs_key(),false)
	check("Uber single wave",s.cur_waves(),1)
	s.now=21600+86400*100-1
	var previous_day:int=s.uber_day()
	s.st.ukill.void_devourer=previous_day
	check("Uber daily clear locked",s.uber_error("void_devourer"),"uber_today")
	check("Uber reset one second remaining",s.uber_reset_in(),1)
	s.now+=1
	check("Uber daily boundary advances",s.uber_day(),previous_day+1)
	check("Uber reset clears lock",s.uber_error("void_devourer"),"")
	check("Uber reset is 24 hours",s.uber_reset_in(),86400)
	s=uber_spawn()
	var boss:Dictionary=s.st.enemies[0]
	var baseline:Sim=fresh();baseline.st.zone=10;baseline.st.depth=7;baseline.st.diff=2
	var baseboss:Dictionary=baseline._make_enemy("void_devourer",70,0,0,false,2)
	var baseadd:Dictionary=baseline._make_enemy("void_stalker",70,1,1,false,0)
	check("Uber boss HP scale",int(boss.mhp),int(baseboss.mhp)*275/100)
	check("Uber boss damage scale",int(boss.dmg),int(baseboss.dmg)*127/100)
	check("Uber boss plus six adds",s.st.enemies.size(),7)
	check("Uber add HP scale",int(s.st.enemies[1].mhp),int(baseadd.mhp)*300/100)
	check("Uber add damage scale",int(s.st.enemies[1].dmg),int(baseadd.dmg)*130/100)
	var encounter:Array=[]
	for e:Dictionary in s.st.enemies:encounter.append(panel(e))
	check("Uber first shell not above 70 percent",boss.has("ushell"),false)
	boss.hp=int(boss.mhp)*70/100;s._uber_tick()
	check("Uber first shell at 70 percent",boss.get("ushell"),true)
	check("Uber first shell immunity",boss.bf.has("immune"),true)
	var awake:int=0
	for e:Dictionary in s.st.enemies:
		if e.has("ug") and not e.dorm:awake+=1
	check("Uber first shell wakes three adds",awake,3)
	var started:int=int(boss.ush_t)
	s.st.ut=started+200-1;s._uber_tick()
	check("Uber shell no rage at 20 seconds",int(boss.ur),0)
	s.st.ut=started+300-1;s._uber_tick()
	check("Uber shell first rage at 30 seconds",int(boss.ur),1)
	for e:Dictionary in s.st.enemies:
		if int(e.get("ug",-1))==0:e.hp=0
	s._uber_tick()
	check("Uber shell cleared after adds",boss.get("ushell"),false)
	check("Uber shell immunity removed",boss.bf.has("immune"),false)
	boss.hp=int(boss.mhp)*35/100;s._uber_tick()
	check("Uber second shell at 35 percent",int(boss.ush),2)
	awake=0
	for e:Dictionary in s.st.enemies:
		if int(e.get("ug",-1))==1 and not e.dorm:awake+=1
	check("Uber second shell wakes three adds",awake,3)
	s=uber_spawn();boss=s.st.enemies[0]
	s.st.ut=2399;s._uber_tick();check("Uber enrage at 240 seconds",int(boss.ur),1)
	s.st.ut=2499;s._uber_tick();check("Uber rage every ten seconds",int(boss.ur),2)
	s.rare_mode="server";s._uber_done()
	check("Uber completion records daily kill",s.uber_killed_today("void_devourer"),true)
	check("Uber guaranteed reward grant count",s.grants.size(),1)
	var grant:PackedStringArray=str(s.grants[0]).split(":")
	check("Uber guaranteed primal sigil rarity",int(grant[1]),Defs.Rarity.DIVINE)
	check("Uber guaranteed sigil type",str(grant[4]),"sig")
	var abilities:Dictionary={}
	for e:Dictionary in encounter:
		for aid:String in e.ab:abilities[aid]=DeskData.EABIL[aid]
	data.uber={"definitions":UberData.BOSSES,"order":UberData.ORDER,"resetUtcSeconds":UberData.RESET_UTC_S,"dailyLock":UberData.DAILY_LOCK,"encounters":encounter,"baselineBloodmoonBoss":panel(baseboss),"baselineBloodmoonAdd":panel(baseadd),"abilities":abilities,"guaranteedReward":{"rarity":Defs.Rarity.DIVINE,"level":int(grant[2]),"type":str(grant[4])},"shellFirstRageAfterSeconds":30}
func _initialize()->void:
	check("installed game version",Defs.BUILD,"0.53.172")
	data.gameVersion=Defs.BUILD
	test_paragon();test_endless();test_uber()
	var passed:int=0
	for c:Dictionary in checks:
		if c.pass:passed+=1
	var f:FileAccess=FileAccess.open("res://runtime-data.json",FileAccess.WRITE);f.store_string(JSON.stringify(data,"\t"));f.close()
	f=FileAccess.open("res://runtime-validation.json",FileAccess.WRITE);f.store_string(JSON.stringify({"gameVersion":Defs.BUILD,"total":checks.size(),"passed":passed,"checks":checks},"\t"));f.close()
	print("Endgame runtime: ",passed," / ",checks.size())
	quit(0 if passed==checks.size() else 1)
