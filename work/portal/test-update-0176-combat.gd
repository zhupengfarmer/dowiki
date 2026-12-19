extends SceneTree
var checks: Array = []
var observations: Dictionary = {}
func check(label: String, ok: bool) -> void:
	checks.append({"label":label,"pass":ok})
	if not ok: push_error(label)
func fresh(cls: String = "knight", asc: String = "") -> Sim:
	var s = Sim.new(Sim.new_state(78231,cls))
	s.st.hero.lvl = 70
	s.st.hero.asc = asc
	s.recompute()
	s.st.phase = "fight"
	s.st.hero.hp = s.hs.max_hp
	s.st.mana = s.hs.max_mana
	s.hs.hit = 100000
	s.hs.crit_bp = 0
	s.st.enemies = [{"hp":1000000000000,"mhp":1000000000000,"lvl":70,"armor":0,"mres":0,"dist":10,"lane":0,"size":4,"boss":false,"mini":false,"elite":false,"fx":{},"bf":{},"ab":[],"dodge":0,"ranged":false,"dmg":0,"t":"dummy","cds":{},"lock":0,"ch":0,"mvp":0,"sp":0,"aspd":1000}]
	return s
func test_tokens() -> void:
	for row: Array in [["as_windrunner_0","value",4500],["as_venomstalker_0","value",2000],["as_beastmaster_0","pet",5000],["as_earthshaker_0","value",2000],["as_earthshaker_0","chance",4000],["as_stonefist_0","value",7000],["as_prismatist_0","value",1500]]:
		check("Native changed token " + str(row[0]) + "/" + str(row[1]),Sim.talent_tok(row[0],row[1],1) == int(row[2]))
	check("Venomstalker poison chance unchanged",Sim.talent_tok("as_venomstalker_0","chance",1) == 2500)
	var w = fresh("ranger","windrunner")
	var before: int = w.st.enemies[0].hp
	w._fire("hit","r_quick",{"e":w.st.enemies[0],"main":true,"type":"physical"})
	var baseline = fresh("ranger")
	var one: int = baseline._proc(0,450,"physical")
	check("Windrunner emits two actual 45% weapon procs",before - int(w.st.enemies[0].hp) == one * 2)
	var stone = fresh("monk","stonefist")
	for n in 3:
		var ctx: Dictionary = stone._ctx("mk_fist")
		stone._fire("pre","mk_fist",ctx)
		check("Stonefist third Strike extra " + str(n+1),int(ctx.extra) == (7000 if n == 2 else 0))
	var venom = fresh("ranger","venomstalker")
	venom._apply_status(venom.st.enemies[0],"poison",1,1)
	check("Venomstalker actual conditioned damage group 20%",venom._cond_bp(venom.st.enemies[0],"") == 2000)
	var earth = fresh("monk","earthshaker")
	earth._apply_status(earth.st.enemies[0],"tremor",1,1)
	check("Earthshaker actual conditioned damage group 20%",earth._cond_bp(earth.st.enemies[0],"") == 2000)
	var found: bool = false
	for r: Dictionary in earth.rules.hit:
		if r.src == "as_earthshaker_0":
			found = int(r.ch) == 4000 and str(r.sel) == "tag:aoe"
	check("Earthshaker live resolved rule uses 40% Area hit chance",found)
func test_pet_prism() -> void:
	var plain = fresh("ranger")
	var master = fresh("ranger","beastmaster")
	check("Beastmaster live pet damage bonus 50%",master.minion_dmg_bp() == 5000)
	var before0: int = plain.st.enemies[0].hp
	var before1: int = master.st.enemies[0].hp
	for s: Sim in [plain,master]:
		s._rdo(["dmg",10000,"physical","t",0],{"lv":1,"from":"m","src":"fixture"},"",{"e":s.st.enemies[0]})
	var normal: int = before0 - int(plain.st.enemies[0].hp)
	var boosted: int = before1 - int(master.st.enemies[0].hp)
	check("Actual pet damage output is 1.5x",boosted * 2 == normal * 3)
	observations.pet = {"without":normal,"beastmaster":boosted}
	var prism = fresh("elementalist","prismatist")
	check("Prismatist outside Prismatic gives no group bonus",prism.more_bp() == 0)
	var base: int = prism._proc(0,1000,"physical")
	prism._buff("prismatic",1)
	check("Prismatist live more group 15%",prism.more_bp() == 1500)
	var increased: int = prism._proc(0,1000,"physical")
	check("Prismatic actual output 1.15x",increased * 100 == base * 115)
	observations.prism = {"without":base,"with":increased}
func test_free_zones() -> void:
	var rows: Array = [["ranger","briarsong","r_rain"],["mage","frostfall_gloves","m_ring"],["mage","pyreclasm_cord","m_meteor"],["monk","fist_of_heaven","mk_mountain"],["elementalist","el_eclipse","el_hail"]]
	for row: Array in rows:
		var s = fresh(row[0])
		s._add_source("u:" + str(row[1]),WikiData.UNIQUES[row[1]],1,row[0])
		check("Native source enables free cast " + str(row[1]),s._free_cast_ids().has(row[2]))
		check("Triggered zone is not in skill slots " + str(row[2]),not row[2] in s.st.hero.ab.slots)
		s._free_cast(row[2],s.st.enemies[0])
		check("Triggered zone created " + str(row[2]),s.st.zones.size() == 1 and str(s.st.zones[0].id) == row[2])
		s.st.enemies = []
		var t: Dictionary = s.transient()
		check("Triggered native zone passes legality " + str(row[2]),s._t_legal(t,[]))
		s.rules.clear()
		check("Unbacked unequipped zone rejected " + str(row[2]),not s._t_legal(t,[]) and s.t_why == "legal13")
func kill_xp(level: int, enabled: bool, remaining: int = -1) -> int:
	var s = fresh()
	s.st.hero.lvl = level
	s.st.hero.xp = Defs.xp_need(level) - remaining if remaining >= 0 else 0
	s.st.xp2 = 1 if enabled else 0
	s.rare_mode = "client"
	s.ledger = true
	var mob: String = str(Defs.MOBS.keys()[0])
	for e: Dictionary in s.st.enemies:
		e.t = mob
		e.lvl = level
		e.xp = 100
		e.hp = 0
	var alive: Dictionary = s.st.enemies[0].duplicate(true)
	alive.hp = 1000000000000
	s.st.enemies.append(alive)
	s._kill(0)
	for e: Dictionary in s.events:
		if str(e.get("e","")) == "die": return int(e.xp)
	return -1
func test_xp() -> void:
	var s = fresh()
	s.st.hero.lvl = 69
	s.st.hero.xp = Defs.xp_need(69) - 1
	s.st.xp2 = 1
	check("XP activity enabled below level 70",s.xp2_active())
	check("Remaining XP to level 70 exact",s._xp_to_max() == 1)
	s.st.hero.lvl = 70
	check("XP activity stops at 70",not s.xp2_active())
	var ordinary: int = kill_xp(10,false)
	var doubled: int = kill_xp(10,true)
	check("Actual kill XP doubles below cap",ordinary > 0 and doubled == ordinary * 2)
	var near_base: int = kill_xp(69,false,1)
	var near_bonus: int = kill_xp(69,true,1)
	check("Actual bonus XP capped to remaining XP",near_bonus == near_base + 1)
	check("Level-70 actual kill XP unchanged",kill_xp(70,true) == kill_xp(70,false))
	observations.xp = {"ordinary":ordinary,"doubled":doubled,"nearCapOrdinary":near_base,"nearCapEvent":near_bonus}
func _initialize() -> void:
	Sim.det_hits = true
	Sim.det_target = true
	check("Installed version",Defs.BUILD == "0.53.176")
	test_tokens()
	test_pet_prism()
	test_free_zones()
	test_xp()
	var failed: Array = checks.filter(func(c: Dictionary) -> bool: return not c["pass"])
	var report: Dictionary = {"gameVersion":Defs.BUILD,"checks":checks,"total":checks.size(),"failed":failed,"pass":failed.is_empty(),"observations":observations}
	FileAccess.open("res://validation-combat.json",FileAccess.WRITE).store_string(JSON.stringify(report,"\t"))
	print("UPDATE_COMBAT_0176 ",checks.size()," checks ",failed.size()," failures")
	quit(0 if failed.is_empty() else 1)
