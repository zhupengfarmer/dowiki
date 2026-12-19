extends SceneTree
var checks: Array = []
func check(label: String, ok: bool) -> void:
	checks.append({"label":label,"pass":ok})
	if not ok: push_error(label)
func fresh(n: int, mats: int) -> Sim:
	var s = Sim.new(Sim.new_state(87712,"knight"))
	s.st.hero.lvl = 70
	s.st.hero.gold = 0
	s.st.mats.cube_taz = mats
	var rows: Array = []
	for i in n:
		rows.append({"b":"kindling","r":2} if i + 1 in [10,20,30] else {"k":"hp","p":"hp","v":100,"t":5})
	s.st.hero.cube = {"lv":n,"s":rows,"c":7}
	s.recompute()
	return s
func test_reset() -> void:
	for lv in range(31):
		for mats in range(5):
			var s = fresh(lv,mats)
			var old_cube: Dictionary = s.cube().duplicate(true)
			var old_inv: Array = s.st.inv.duplicate(true)
			var old_gear: Dictionary = s.st.hero.equip.duplicate(true)
			var old_rng: int = s.rng.s
			var want: String = "cube_reset_low" if lv < 2 else ("no_cube_taz" if mats < 3 else "")
			check("Preflight %d/%d" % [lv,mats],s.cube_error("reset") == want)
			var err: String = s.apply_intent({"a":"cube_reset","n":lv})
			check("Reset result %d/%d" % [lv,mats],err == want)
			if want != "":
				check("Rejected reset preserves Cube and materials %d/%d" % [lv,mats],s.cube() == old_cube and s.mat("cube_taz") == mats)
			else:
				check("Reset clears all stages %d/%d" % [lv,mats],s.cube_level() == 0 and s.cube().s.is_empty() and s.cube().c == 8)
				check("Flat material cost and no gold cost %d/%d" % [lv,mats],s.mat("cube_taz") == mats - 3 and int(s.st.hero.gold) == 0)
				check("Reset removes Cube stats and charm effects %d/%d" % [lv,mats],s.cube_mods().is_empty() and s.cube_charms().is_empty())
				check("Reset preserves gear and inventory %d/%d" % [lv,mats],s.st.inv == old_inv and s.st.hero.equip == old_gear)
				check("No random roll consumed %d/%d" % [lv,mats],s.rng.s == old_rng)
				check("Reset event %d/%d" % [lv,mats],s.events.any(func(e:Dictionary)->bool:return e.get("e") == "cube" and e.get("op") == "reset" and e.get("n") == lv))
	var stale = fresh(30,5)
	check("Stale stage rejects before debit",stale.apply_intent({"a":"cube_reset","n":29}) == "cube_changed" and stale.cube_level() == 30 and stale.mat("cube_taz") == 5)
	var s = fresh(30,4)
	s.st.hero.bless = [{"bl":"kindling"}]
	s.recompute()
	check("Full reset accepted at cap",s.apply_intent({"a":"cube_reset","n":30}) == "")
	check("Worn charm survives",s.st.hero.bless == [{"bl":"kindling"}] and s.cube_charms().is_empty())
	check("Cannot reroll zero-stage Cube",s.apply_intent({"a":"cube_roll"}) == "cube_none")
	check("Repeated reset cannot charge twice",s.apply_intent({"a":"cube_reset","n":0}) == "cube_reset_low" and s.mat("cube_taz") == 1)
	check("First stage requires fresh gold",s.apply_intent({"a":"cube_up","n":1}) == "no_gold" and s.cube_level() == 0)
	s.st.hero.gold = 25000
	check("Rebuild charges stage 1 again",s.apply_intent({"a":"cube_up","n":1}) == "" and s.cube_level() == 1 and s.mat("cube_taz") == 0 and s.st.hero.gold == 0)
func test_trade() -> void:
	var t = TradeHouse.new()
	t.listings[1] = {"lid":1,"price":100,"item":{"id":50}}
	t.boxes["a"] = [{"id":1,"gold":100}]
	var first: Dictionary = JSON.parse_string(t.to_json_fast())
	check("Initial trading snapshot",first.listings[0].price == 100 and first.boxes.a[0].gold == 100)
	t.listings[1].price = 200
	t.boxes["a"][0].gold = 300
	t.dirty_l[1] = true
	t.dirty_b["a"] = true
	var journal: Dictionary = t.journal_entry()
	check("Journal records current mutation",journal.L["1"].price == 200 and journal.B.a[0].gold == 300)
	check("Journal invalidates serialization caches",not t._lj.has(1) and not t._bj.has("a") and t.dirty_l.is_empty() and t.dirty_b.is_empty())
	var second: Dictionary = JSON.parse_string(t.to_json_fast())
	check("Post-journal full snapshot preserves current values",second.listings[0].price == 200 and second.boxes.a[0].gold == 300)
	t.boxes["a"][0].gold = 444
	var third: Dictionary = JSON.parse_string(t.to_json_fast())
	check("Mailbox snapshot always serializes current contents",third.boxes.a[0].gold == 444 and t._bj.is_empty())
func _initialize() -> void:
	check("Game version",Defs.BUILD == "0.53.177")
	check("Reset constants",CubeData.RESET_TAZ == 3 and CubeData.RESET_MIN == 2)
	check("Reset is deterministic intent",Sim.ACT_NOROLL.has("cube_reset") and Sim.ACT_INTENTS.has("cube_reset") and Sim.CLIENT_INTENTS.has("cube_reset"))
	test_reset()
	test_trade()
	var failed: Array = checks.filter(func(c:Dictionary)->bool:return not c["pass"])
	var report = {"pass":failed.is_empty(),"gameVersion":Defs.BUILD,"checks":checks.size(),"failures":failed,"results":checks}
	FileAccess.open("res://validation.json",FileAccess.WRITE).store_string(JSON.stringify(report,"\t"))
	print("UPDATE_0177 ",checks.size()," checks; ",failed.size()," failures")
	quit(0 if failed.is_empty() else 1)
