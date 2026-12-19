extends SceneTree
var checks: Array = []
var observations: Dictionary = {}
func check(label: String, ok: bool) -> void:
	checks.append({"label":label,"pass":ok})
	if not ok: push_error(label)
func node(id: String) -> Sim:
	var d: Dictionary = Defs.TALENTS[id]
	var s = Sim.new(Sim.new_state(8178,str(d.cls)))
	s.st.hero.lvl = 70
	s.st.hero.sk = {id:1}
	s.st.hero.asc = ""
	s.st.hero.an = []
	s.recompute()
	return s
func rule(s: Sim, on: String, id: String) -> Dictionary:
	for r: Dictionary in s.rules.get(on,[]):
		if str(r.src) == id: return r
	return {}
func test_display_mismatches() -> void:
	var s = node("as_warlord_0")
	s._fire("cast","k_banner",{})
	check("Battle Commander activates War Cry",s.st.buffs.has("warcry"))
	check("War Cry actual damage remains 15%",s.bfv("dmg_all_bp") == 1500)
	check("War Cry actual attack speed remains 10%",s.bfv("aspd_bp") == 1000)
	check("Battle Commander display is 20%",Sim.talent_tok("as_warlord_0","value",1) == 2000)
	observations.as_warlord_0 = {"displayBp":2000,"actualBp":s.bfv("dmg_all_bp")}
	for row: Array in [["as_tempest_1","dmg_lightning_bp",2500,3000],["as_tempest_4","manaregen",4,50000],["as_bloodletter_4","dot_bp",2500,3000]]:
		s = node(str(row[0]))
		check(str(row[0])+" actual stat",s.tmods.get(row[1]) == row[2])
		check(str(row[0])+" displayed token",Sim.talent_tok(str(row[0]),"value",1) == row[3])
		observations[row[0]] = {"stat":row[1],"actual":s.tmods.get(row[1]),"displayToken":row[3]}
func test_buffs_and_modifiers() -> void:
	var s = node("as_warlord_1")
	check("Drill Sergeant Arts cooldown 20%",s.amv("k_banner","cd") == 2000)
	for id: String in ["as_pyreknight_2","as_sunforged_2"]:
		s = node(id)
		check(id+" burn potency 45%",s.tpot.burn[0] == 4500)
	s = node("as_shadowblade_3")
	check("Ambusher potency 60%",s.tpot.veil[0] == 6000)
	s = node("as_stonefist_1")
	check("Knuckle Down basic skill 30%",s.amv("mk_fist","dmg") == 3000)
	check("Knuckle Down excludes power",s.amv("mk_pillar","dmg") == 0)
	s = node("as_beastmaster_7")
	check("Alpha pet damage is 70%",s.minion_dmg_bp() == 7000)
	check("Alpha summon duration remains 50%",s.amv("r_bear","sumdur") == 5000)
	s = node("as_bladedancer_8")
	s.st.hero.hp = s.hs.max_hp
	check("Perfect Form above 80% gains 65% crit damage",s.cond_stat("critdmg_bp") == 6500)
	s.st.hero.hp = int(s.hs.max_hp) * 80 / 100
	check("Perfect Form not active at 80% or below",s.cond_stat("critdmg_bp") == 0)
func test_resolved_rules() -> void:
	for row: Array in [["as_windrunner_7","pre",3500],["as_beastmaster_8","hit",2000],["as_bloodletter_2","hit",5000],["as_bladedancer_4","pre",3500],["as_bladedancer_6","hit",2000],["as_earthshaker_3","pre",4000],["as_earthshaker_5","hit",6000]]:
		var s = node(str(row[0]))
		check(str(row[0])+" resolved chance",rule(s,str(row[1]),str(row[0])).ch == row[2])
	for row: Array in [["as_pyreknight_5","hit",12000],["as_tempest_3","hit",6500],["as_tempest_7","cast",15000],["as_shadowblade_7","pre",6000]]:
		var s = node(str(row[0]))
		check(str(row[0])+" resolved action strength",rule(s,str(row[1]),str(row[0]))["do"][0][1] == row[2])
	var s = node("as_stonefist_7")
	for i in 8:
		var ctx: Dictionary = {"extra":0}
		s._fire("pre","mk_fist",ctx)
		check("Final Strike fourth-hit cadence %d" % [i+1],int(ctx.extra) == (8000 if (i+1)%4 == 0 else 0) and bool(ctx.get("sure",false)) == ((i+1)%4 == 0))
func enemy(hp: int, fx: Dictionary = {}) -> Dictionary:
	return {"hp":hp,"mhp":100,"dist":0,"boss":false,"mini":false,"elite":false,"fx":fx}
func test_conditions() -> void:
	var s = node("as_beastmaster_4")
	for hp in [1,34,35,49,50,51,80,100]:
		check("Predator strict above-half %d" % hp,s._cond_bp(enemy(hp),"r_quick") == (1500 if hp>50 else 0))
	s = node("as_shadowblade_5")
	for hp in [1,34,35,49,50,51,80,100]:
		var ctx = {"e":enemy(hp),"extra":0}
		s._fire("pre","a_evis",ctx)
		check("Death Mark strict above-half %d" % hp,ctx.extra == (5000 if hp>50 else 0))
	for row: Array in [["as_sunforged_8","burn",3000],["as_bloodletter_0","bleed",2000]]:
		s = node(str(row[0]))
		check(str(row[0])+" requires status",s._cond_bp(enemy(60),"") == 0)
		check(str(row[0])+" updated status bonus",s._cond_bp(enemy(60,{row[1]:[5000,1,1]}),"") == row[2])
	s = node("as_rimeheart_0")
	check("Frozen Heart Chill 20%",s._cond_bp(enemy(60,{"chill":[5000,1,1]}),"") == 2000)
	check("Frozen Heart Frozen 20%",s._cond_bp(enemy(60,{"frozen":[5000,1,1]}),"") == 2000)
	check("Frozen Heart dual conditions add 40%",s._cond_bp(enemy(60,{"chill":[5000,1,1],"frozen":[5000,1,1]}),"") == 4000)
	s = node("as_venomstalker_8")
	check("Plague Carrier no poison no bonus",s._cond_bp(enemy(60),"") == 0)
	for n in [1,2,5,10,20]:
		check("Plague Carrier 5 percent per actual stack %d" % n,s._cond_bp(enemy(60,{"poison":[5000,n,1]}),"") == 500*n)
func _initialize() -> void:
	check("Source build 0.53.178",Defs.BUILD == "0.53.178")
	test_display_mismatches()
	test_buffs_and_modifiers()
	test_resolved_rules()
	test_conditions()
	var failed = checks.filter(func(c:Dictionary)->bool:return not c["pass"])
	var report = {"pass":failed.is_empty(),"gameVersion":Defs.BUILD,"checks":checks.size(),"failures":failed,"results":checks,"displayDiscrepancies":observations}
	FileAccess.open("res://validation.json",FileAccess.WRITE).store_string(JSON.stringify(report,"\t"))
	print("BALANCE_0178 ",checks.size()," checks; ",failed.size()," failures")
	quit(0 if failed.is_empty() else 1)
