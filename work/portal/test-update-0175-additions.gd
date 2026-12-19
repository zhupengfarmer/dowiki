func test_defense_175() -> void:
	check("Resistance cap 70%",Defs.CAP_RES_BP == 7000)
	check("General DR cap 65%",Defs.CAP_DR_BP == 6500)
	for rest: int in [0,1,100,525,1000,1499,1500,1501,3000,10000]:
		var expected: int = rest if rest >= 1500 else 700 + 800 * rest / 1500
		check("Mitigation knee %d" % rest,Defs.dmg_after_floor_bp(rest) == expected)
	for type: String in Defs.DMG_TYPES:
		var s = fresh()
		s.hs.max_hp = 10000000
		s.st.hero.hp = s.hs.max_hp
		s.st.hero.pot_at = 0
		s.hs.armor = 3500
		s.hs.mres = 3500
		s.hs.dr_bp = 6500
		s.hs["res_%s_bp" % type] = 7000
		check("New mitigation 980 of 10000 " + type,s._hero_take(10000,type,70) == 980)
		s.hs.dr_bp = 9999
		s.hs["res_%s_bp" % type] = 10000
		check("Excess defense capped " + type,s._hero_take(10000,type,70) == 980)
		s.hs.dr_bp = 2500
		s.hs["res_%s_bp" % type] = 2000
		check("Ordinary mitigation unchanged " + type,s._hero_take(10000,type,70) == 3000)
	var p = fresh()
	p.hs.max_hp = 10000000
	p.st.hero.hp = p.hs.max_hp
	p.hs.armor = 3500
	p.hs.res_physical_bp = 7000
	p.hs.dr_bp = 6500
	check("Pre-hit weakness and elite DR included",p._hero_take(3000,"physical",70,-1,3000) == 783)
	p.st.sh = {"test":500}
	p.st.shield = 500
	check("Shield applied after mitigation floor",p._hero_take(10000,"physical",70) == 480)
	check("Shield depleted normally",p.st.shield == 0)
func test_safe_175() -> void:
	for id: String in Defs.ABILITIES:
		check("Protective skill detection " + id,Defs.safe_ability(id) == (id in ["m_blink","m_blink_fir","m_blink_poi","k_stand"]))
	for id: String in ["m_blink","k_stand"]:
		var s = fresh("mage" if id == "m_blink" else "knight")
		s.st.hero.ab.slots[2] = id
		s.hs.cdr_bp = 8000
		s.hs.cd_rate_bp = 50000
		s.am[id] = {"cd":2000}
		var base: int = int(Defs.ABILITIES[id].cd) + int(Defs.ABILITIES[id].get("cd_lv",0)) * (s.ability_level(id)-1)
		check("Protective static CD floor " + id,s.ability_cd_total(id) * 10000 / s.hs.cd_rate_bp == base * 6000 / 10000)
		s._cast(id)
		check("Protective independent lock " + id,s.st.tc["safe:" + id] == base * 6000 / 10000)
		s.st.cd.clear()
		s.st.gcd = 0
		s.st.lock = 0
		check("Cooldown clearing cannot bypass safe lock " + id,not s._can_cast(id))
	for sid: String in ["phase","last_stand","kn_firststep","kn_lastbreath"]:
		var s = fresh()
		s.tpot[sid] = [0,100000,100000]
		s._buff(sid,5)
		var base: int = int(Defs.BUFFS[sid].ms) + int(Defs.BUFFS[sid].get("ms_lv",0)) * 4
		check("Safe duration limit " + sid,int(s.st.buffs[sid][0]) == base * 150 / 100)
func test_fatal_175() -> void:
	var s = fresh()
	s.hs.max_hp = 100000
	s.st.hero.hp = 50
	s.rules.fatal = [{"sel":"","if":[],"k":"test_rescue","icd":0,"per":0,"nth":1,"ch":10000,"do":[["revive",1000]],"lv":1,"from":"test","src":"test"}]
	check("First fatal rescue succeeds",s._hero_take(1000000,"physical",70) == 0 and s.st.hero.hp > 0)
	check("Shared fatal lock recorded",s.st.tc.get("fatal_any",0) == 30000)
	s.st.hero.hp = 50
	check("Second source cannot chain",s._hero_take(1000000,"physical",70) > 0 and s.st.hero.hp <= 0)
	s.st.tc.erase("fatal_any")
	s.st.hero.hp = 50
	check("Fatal rescue after lock expiry",s._hero_take(1000000,"physical",70) == 0 and s.st.hero.hp > 0)
	check("First Step ICD native rule",KonData.ITEMS.first_step.rules[0].icd == "$cooldown" and int(KonData.ITEMS.first_step.tok.cooldown[0]) / 10 == 20000)
func test_orbs_175() -> void:
	var s = fresh("elementalist")
	s.st.hero.ab.slots[0] = "el_orbs"
	var base: int = s.ability_pm("el_orbs")
	s.am.el_orbs = {"strikes":10000}
	check("All four groups receive extra strike",s.ability_pm("el_orbs") == base * 2)
	var ctx: Dictionary = s._ctx("el_orbs")
	s._do_hits(ctx,Defs.ABILITIES.el_orbs.hits,0,-1)
	var direct_hits: int = 0
	for hit: Array in ctx.hits:
		if hit.size() == 3: direct_hits += 1
	check("Eight direct Orbit hits across four groups",direct_hits == 8)
	var v = fresh("assassin")
	v._buff("veil",1)
	v.st.vhit = true
	var state: Dictionary = v.st.duplicate(true)
	var restored = Sim.new(state)
	check("Veil hit marker persists",restored.st.get("vhit",false))
	restored._veil_end()
	check("Restored spent Veil consumed",not restored.st.buffs.has("veil"))
func test_board_175() -> void:
	var fixture: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://board-fixture.json"))
	var s = fresh()
	s.st.hero.stars = fixture.boards.duplicate()
	while s.st.hero.stars.size() < 4: s.st.hero.stars.append("")
	s.st.hero.sk = {}
	for node: Dictionary in fixture.nodes:
		s.st.hero.sk[str(node.id).trim_prefix("node:")] = int(node.rank)
	s.recompute()
	check("Board dependency fixture opens second slot",s.star_slot_open(1) and str(s.star_slots()[1]) != "")
	var points: Dictionary = s.st.hero.sk.duplicate()
	var slots: Array = s.star_slots().duplicate()
	check("Dependent main replacement rejected",s.set_star_slot(0,"") == "star_slot_dep")
	check("Rejected replacement preserves all points",s.st.hero.sk == points and s.star_slots() == slots)
	for i in range(3,0,-1):
		if str(s.star_slots()[i]) != "": check("Clear later board first %d" % i,s.set_star_slot(i,"") == "")
	check("Main removal after dependents cleared",s.set_star_slot(0,"") == "")
