extends SceneTree
var checks: Array = []
func check(name: String, actual: Variant, expected: Variant) -> void:
	checks.append({"name":name,"actual":actual,"expected":expected,"pass":actual==expected})
func _initialize() -> void:
	Sim.det_hits = true
	Sim.det_target = true
	var driver = PlannerDriver.new()
	var b: Dictionary = Sim._ints(JSON.parse_string(FileAccess.get_file_as_string("res://ultimate-vectors.json")))
	var base = driver.fresh(b.basic,12345)
	var max_hp: int = base.hs.max_hp
	for id: String in ["u_titan","u_quantity","u_summons"]:
		var s = driver.fresh(b[id],12345)
		if id=="u_titan": check("independent doubled max Life",s.hs.max_hp,max_hp*2)
		if id=="u_quantity": check("2% pet plus5% charm quantity",s.hs.dq_bp,700)
		if id=="u_summons": check("independent summon amplification",s.hs.minion_more_bp,10000)
	for row: Array in [["u_a_veil","veil"],["u_mk_titan","titan"],["u_el_avatar","avatar"]]:
		var s = driver.fresh(b[row[0]],12345)
		check(str(row[0])+" native form active at fight start",s.st.buffs.has(row[1]),true)
	for id: String in ["basic","u_void_king","u_strike","duplicates"]:
		var s = driver.fresh(b[id],12345)
		s.st.h_ch = s.hs.atk_need
		s._cast("k_hew")
		var hits: int = 0
		for row: Dictionary in s.qa_rows:
			if str(row.path)=="direct": hits+=1
		check(id+" direct hit count",hits,1 if id=="basic" else 2)
	var power = driver.fresh(b.u_power,12345)
	power.st.h_ch = power.hs.atk_need
	check("power-only charm blocks Strike",power._can_cast("k_hew"),false)
	check("power-only block has explicit reason",driver.cast_reasons(power,"k_hew")[0].kind,"ultimateKind")
	check("power-only native Power cost",power.ability_cost(str(b.u_power.sk[1].v)),0)
	var blocked = driver.fresh(b.u_strike,12345)
	check("strike-only charm blocks Power",blocked._can_cast(str(b.u_power.sk[1].v)),false)
	var full = driver.fresh(b.cube60,12345)
	check("native Cube keeps60stages",full.cube_level(),60)
	check("native Cube ultimate flag",full.cube_ult(),true)
	check("native Cube applies ultimate charm",full._tlh("u_power"),true)
	check("worn+Cube ultimate effect deduplicated",full.tl.keys().count("b:u_power"),1)
	var ruin = driver.fresh(b.support,12345)
	check("Ultimate Ruin native skill more",ruin.amv("k_hew","more"),7000)
	var pass_all: bool = true
	for row: Dictionary in checks:
		if not row.pass: pass_all=false
	FileAccess.open("res://ultimate-result.json",FileAccess.WRITE).store_string(JSON.stringify({"pass":pass_all,"checks":checks},"  "))
	driver.free()
	quit(0 if pass_all else 1)
