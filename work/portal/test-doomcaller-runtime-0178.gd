extends SceneTree
var checks: Array = []
var samples: Array = []
func check(label: String, pass_value: bool) -> void:
	checks.append({"label":label,"pass":pass_value})
	if not pass_value: push_error(label)
func fresh(level: int = 70, aura_ids: Array = ["ember","",""]) -> Sim:
	var sim = Sim.new(Sim.new_state(7188,"doomcaller"))
	sim.st.hero.lvl = level
	sim.st.hero.auras = aura_ids.duplicate()
	sim.st.hero.sk = {}
	sim.st.hero.an = []
	sim.st.hero.asc = ""
	sim.st.hero.bless = []
	sim.recompute()
	sim.st.buffs = {}
	sim.st.sh = {}
	sim._aura_sync()
	sim.rules = {}
	sim.tl = {}
	sim.tpot = {}
	sim.aam = {}
	sim.st.phase = "fight"
	sim.st.tick = 0
	sim.st.potions = 0
	sim.st.pot_at = 0
	sim.hs.hit = 100000
	sim.hs.max_hp = 100000
	sim.hs.heal_bp = 0
	sim.st.hero.hp = 50000
	for key in ["crit_bp","critdmg_bp","dmg_bp","special_bp","vs_healthy_bp","vs_injured_bp","vs_distant_bp","boss_bp","vuln_bp","vs_bleed_bp","vs_poison_bp","vs_burn_bp","vs_static_bp","vs_stunned_bp","vs_slowed_bp"]: sim.hs[key] = 0
	for kind in Defs.DMG_TYPES: sim.hs["dmg_"+kind+"_bp"] = 0
	sim.st.enemies = [{"hp":1000000000000,"mhp":1000000000000,"lvl":level,"armor":0,"mres":0,"dist":10,"lane":0,"size":4,"boss":false,"mini":false,"elite":false,"fx":{},"bf":{},"ab":[],"dodge":0,"ranged":false,"dmg":0,"t":"dummy","cds":{},"lock":0,"ch":0,"mvp":0,"sp":0,"aspd":1000}]
	sim.events.clear()
	return sim
func count_events(sim: Sim, id: String) -> int:
	return sim.events.filter(func(e:Dictionary)->bool:return e.get("e","")=="skill" and e.get("id","")==id).size()
func pulse_damage(sim: Sim, id: String) -> int:
	var total: int = 0
	for e: Dictionary in sim.events:
		if e.get("e","")=="skill" and e.get("id","")==id:
			for h: Array in e.get("hits",[]): total += int(h[1])
	return total
func tick_n(sim: Sim, count: int) -> void:
	for i in count:
		sim.st.tick += 1
		sim._tick_hero()
func test_coefficients() -> void:
	for level in [5,10,70]:
		var effective: int = 10 if level==5 else 20
		for key in ["ember","torment","dread"]:
			for zeal in [0,1,5]:
				var s = fresh(level,[key,"",""])
				check("Aura effective level %s/%d" % [key,level],s.aura_level()==effective)
				if zeal>0: s._buff("glow",effective,zeal)
				s._buffs_changed()
				var buff_id: String = Sim.AURA_BUFFS[key]
				var pm: int = 0
				if key=="ember": pm = 400+15*(effective-1)+(90+3*(effective-1))*zeal
				if key=="torment": pm = 190+7*(effective-1)+(35+(effective-1))*zeal
				if key=="dread": pm = 90+3*(effective-1)
				s._aura_pulse(buff_id,Defs.BUFFS[buff_id].pulse,effective)
				check("Pulse coefficient %s/L%d/Z%d" % [key,level,zeal],pulse_damage(s,buff_id)==100000*pm/1000)
				samples.append({"level":level,"effective":effective,"aura":key,"zeal":zeal,"pulsePM":pm,"damage":pulse_damage(s,buff_id)})
				if zeal==5:
					s.events.clear()
					s.st.enemies[0].fx = {}
					var rel: int = (500+18*(effective-1))*5 if key=="ember" else ((350+12*(effective-1))*5 if key=="torment" else (300+10*(effective-1))*5)
					s._aura_release(key,zeal,effective)
					check("Release coefficient %s/L%d" % [key,level],pulse_damage(s,buff_id)==100000*rel/1000)
func test_frequency() -> void:
	for key in ["ember","torment","dread"]:
		for twice in [false,true]:
			var s = fresh(70,[key,"",""])
			if twice: s.tl.wb_twicepulse = ["fixture",0]
			tick_n(s,10)
			var expected: int = (1 if key=="dread" else 2)*(2 if twice else 1)
			check("One second pulse frequency %s/twice%s" % [key,twice],count_events(s,Sim.AURA_BUFFS[key])==expected)
			samples.append({"aura":key,"twice":twice,"ticks":10,"events":count_events(s,Sim.AURA_BUFFS[key])})
	var multi = fresh(70,["ember","torment","dread"])
	multi.tl.wb_twicepulse = ["fixture",0]
	tick_n(multi,10)
	check("Lone Vigil disabled with multiple auras",count_events(multi,"aura_ember")==2 and count_events(multi,"aura_torment")==0)
func test_six_choir() -> void:
	var s = fresh(70,["ember","torment","dread"])
	s.tl.wb_six = ["fixture",0]
	tick_n(s,10)
	check("Six Torments active aura retains half-second frequency",count_events(s,"aura_ember")==2)
	check("Six Torments other damaging auras once per second",count_events(s,"aura_torment")==1 and count_events(s,"aura_dread")==1)
	check("Six Torments 40 percent Torment coefficient",pulse_damage(s,"aura_torment")==12900)
	check("Six Torments inactive auras are not fully on",not s.aura_on("torment") and not s.aura_on("dread"))
	var c = fresh(70,["blood","",""])
	c.tl.wb_choir = ["fixture",0]
	c._buff("dragonform",20)
	c._buffs_changed()
	tick_n(c,10)
	check("Choir unequipped offensive auras once per second",count_events(c,"aura_ember")==1 and count_events(c,"aura_torment")==1 and count_events(c,"aura_dread")==1)
	check("Choir unequipped auras do not become aura_on",not c.aura_on("ember") and not c.aura_on("scale") and not c.aura_on("fervor"))
	check("Choir has no unequipped defensive aura attributes",c.bfv("armor_bp")==0 and c.bfv("crit_bp")==0)
	check("Choir 50 percent Wrath at full effective Zeal including Penance and Judgment amplification",pulse_damage(c,"aura_ember")==94430)
	check("Judgment own fire pulse once per second",count_events(c,"dragonform")==1)
func test_judgment() -> void:
	var s = fresh(70,["ember","torment","dread"])
	s._buff("glow",20,2)
	s._buff("dragonform",20)
	s._buffs_changed()
	check("Judgment full effective Zeal does not fill actual stacks",s.glow_eff()==5 and s.buff_stacks("glow")==2)
	check("Judgment turns on every equipped aura",s.aura_on("ember") and s.aura_on("torment") and s.aura_on("dread"))
	var left: int = s.aura_left()
	tick_n(s,10)
	check("Judgment pauses rotation clock",s.aura_left()==left)
	check("Judgment active offensive aura frequencies",count_events(s,"aura_ember")==2 and count_events(s,"aura_torment")==2 and count_events(s,"aura_dread")==1)
	check("Judgment Wrath with full effective Zeal and 15 percent amplification",pulse_damage(s,"aura_ember")==326600)
	var cap = fresh(70,["ember","",""])
	cap.tbm.glow = 2
	cap._buff("dragonform",20)
	cap._buffs_changed()
	check("Judgment respects modified seven-stack cap",cap.glow_eff()==7 and cap.buff_stacks("glow")==0)
func test_penance() -> void:
	for zeal in [0,1,5]:
		for dmg in [1000,1000000]:
			var s = fresh(70,["blood","",""])
			if zeal>0: s._buff("glow",20,zeal)
			var before: int = s.st.hero.hp
			s._rdo(["heal_glow",100,40,50],{"src":"doomcaller","from":"c","lv":20},"",{"dmg":dmg})
			var want: int = mini(dmg*(100+40*zeal)/10000,500)
			check("Penance damage ratio and 0.5 percent Life cap Z%d/D%d" % [zeal,dmg],s.st.hero.hp-before==want)
	var heal = fresh(70,["blood","",""])
	heal.hs.heal_bp = 5000
	heal._rdo(["heal_glow",100,40,50],{"src":"doomcaller","from":"c","lv":20},"",{"dmg":1000000})
	check("Penance healing effects apply after cap",heal.st.hero.hp==50750)
func test_clock() -> void:
	var s = fresh(70,["ember","torment",""])
	# Re-enable original class rules to inspect the genuine 3-second generator.
	s._talent_recalc()
	s._aura_sync()
	for t in range(1,121):
		s.st.tick = t
		s._tick_hero()
		if t in [5,10,29,30,60,90,119,120]: samples.append({"clockTick":t,"active":s.aura_cur(),"actualZeal":s.buff_stacks("glow"),"leftMs":s.aura_left(),"pulseCount":count_events(s,"aura_ember")})
		if t==29: check("Natural Zeal not before third second",s.buff_stacks("glow")==0)
		if t==30: check("Natural Zeal at third second",s.buff_stacks("glow")==1)
		if t==119: check("Rotation before 12 seconds",s.aura_cur()=="ember" and s.aura_left()==100)
	check("Rotation occurs on tick 120 before second pulse and resource rule",s.aura_cur()=="torment" and s.aura_left()==12000)
	check("Tick120 release uses pre-second 3 Zeal then fourth generator adds to new aura",s.buff_stacks("glow")==1)
func _initialize() -> void:
	check("Original source version",Defs.BUILD=="0.53.178")
	test_coefficients()
	test_frequency()
	test_six_choir()
	test_judgment()
	test_penance()
	test_clock()
	var failed: Array = checks.filter(func(v:Dictionary)->bool:return not v.pass)
	var report = {"pass":failed.is_empty(),"gameVersion":Defs.BUILD,"total":checks.size(),"passed":checks.size()-failed.size(),"failures":failed,"checks":checks,"samples":samples,"ticker":"After setup/_aura_sync, use st.tick=0 and loop: increment tick exactly once; _tick_hero(); _tick_channel() when present; _tick_effects(); _tick_status(enemy,index). _tick_hero already calls _aura_tick and handles all aura pulses; do not call them a second time. A second boundary is tick%10==0, half-second tick%5==0. Rotation occurs before that boundary's pulses and sec-resource events."}
	FileAccess.open("res://validation.json",FileAccess.WRITE).store_string(JSON.stringify(report,"\t"))
	print("DOOMCALLER_NATIVE ",checks.size()," checks; ",failed.size()," failures")
	quit(0 if failed.is_empty() else 1)
