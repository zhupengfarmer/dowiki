extends SceneTree
var checks: Array = []
var observations: Dictionary = {}

func check(label: String, ok: bool) -> void:
	checks.append({"label":label,"pass":ok})
	if not ok: push_error(label)

func fresh(cls: String = "knight") -> Sim:
	var s = Sim.new(Sim.new_state(78231,cls))
	s.st.hero.lvl = 70
	s.st.hero.bless = []
	s.recompute()
	s.st.hero.hp = s.hs.max_hp
	s.st.mana = s.hs.max_mana
	return s

func cube_fixture(n: int, charm: String = "") -> Dictionary:
	var entries: Array = []
	for i in n:
		var stage: int = i + 1
		if stage in [10,20,30]:
			var bid: String = charm if stage == 10 and charm != "" else ("kindling" if stage == 10 else ("glass" if stage == 20 else "ascension"))
			entries.append({"b":bid,"r":int(BlessData.BLESSINGS[bid].rar)})
		else:
			entries.append({"k":"hp","p":"hp","v":100,"t":5})
	return {"lv":n,"s":entries,"c":0}

func source_rules(s: Sim, id: String) -> int:
	var count: int = 0
	for kind: String in s.rules:
		for r: Dictionary in s.rules[kind]:
			if str(r.get("k","" )).begins_with(id + "#"): count += 1
	return count

func test_costs_tiers() -> void:
	var mats: int = 0
	var gold: int = 0
	var stat_count: int = 0
	var charm_count: int = 0
	for stage in range(1,31):
		var c: Dictionary = CubeData.cost(stage)
		mats += int(c.cube_taz)
		gold += int(c.gold)
		check("Cost stage " + str(stage),int(c.cube_taz) == stage and int(c.gold) == stage * 25000)
		check("Item level stage " + str(stage),CubeData.stage_il(stage) == 40 + 60 * stage)
		var sum: int = 0
		for w: int in CubeData.tier_weights(stage): sum += w
		check("Tier weights sum stage " + str(stage),sum == 1000)
		if CubeData.is_charm_stage(stage): charm_count += 1
		else: stat_count += 1
	check("Full first unlock cost",mats == 465 and gold == 11625000)
	check("Full Cube has 27 stats and 3 charms",stat_count == 27 and charm_count == 3)
	check("T1 unavailable at stage 14",CubeData.tier_weights(14)[1] == 0)
	check("T1 starts stage 15",CubeData.tier_weights(15)[1] == 20)
	check("T0 unavailable stage 20",CubeData.tier_weights(20)[0] == 0)
	check("T0 starts stage 21 at 0.5%",CubeData.tier_weights(21)[0] == 5)
	check("T0 stage 26 at 0.8%",CubeData.tier_weights(26)[0] == 8)
	check("Charm stage rarities",CubeData.CHARM_STAGES == {10:2,20:3,30:-1} and CubeData.PRIMAL_PCT == 30)
	for cls: String in Defs.CLASSES:
		var pool: Array = CubeData.stat_pool(cls)
		var seen: Dictionary = {}
		var valid: bool = not pool.has("potions")
		for key: String in pool:
			valid = valid and not seen.has(key) and Defs.stat_allowed(key,cls)
			seen[key] = true
		check("Class stat pool unique and valid " + cls,valid)
	observations.cost = {"cubeTaz":mats,"gold":gold,"flameIfPurchased":mats * CubeData.SHOP_FLAME}

func test_exhaustive_pouches() -> void:
	var rows: Array = []
	for kind: String in ["normal","dusk","bloodmoon","endless","uber"]:
		for mini: bool in [false,true]:
			var small: int = 0
			var big: int = 0
			var none: int = 0
			var unexpected: int = 0
			for value in range(1,1000001):
				var result: String = CubeData.roll_pouch(value,kind,mini)
				if result == "cube_2": small += 1
				elif result == "cube_5": big += 1
				elif result == "": none += 1
				else: unexpected += 1
			var expected_small: int = {"normal":10000,"dusk":20000,"bloodmoon":30000,"endless":40000,"uber":30000}[kind] / (2 if mini else 1)
			var expected_big: int = 0 if kind == "normal" else expected_small / 2
			check("Exhaustive pouch distribution " + kind + (" mini" if mini else " boss"),small == expected_small and big == expected_big and none == 1000000 - small - big and unexpected == 0)
			rows.append({"difficulty":kind,"mini":mini,"rolls":1000000,"small":small,"big":big,"none":none,"expectedTaz":float(small * 2 + big * 5) / 1000000.0})
	observations.pouches = rows

func test_mods_effects() -> void:
	var s = fresh()
	var base_hp: int = int(s.hs.max_hp)
	s.st.hero.cube = cube_fixture(1)
	s.recompute()
	check("One Cube stat contributes actual HP",int(s.hs.max_hp) == base_hp + 100)
	s.st.hero.cube = cube_fixture(2)
	s.recompute()
	check("Same stat from multiple stages stacks",int(s.hs.max_hp) == base_hp + 200)
	var worn = fresh()
	worn.st.hero.cube = cube_fixture(10,"ironhide")
	worn.st.hero.cube.s[9] = {"b":"kindling","r":2}
	worn.st.hero.bless = [{"bl":"ironhide"}]
	worn.recompute()
	var cube_only = fresh()
	cube_only.st.hero.cube = cube_fixture(10,"ironhide")
	cube_only.recompute()
	var both = fresh()
	both.st.hero.cube = cube_fixture(10,"ironhide")
	both.st.hero.bless = [{"bl":"ironhide"}]
	both.recompute()
	check("Cube armor charm matches one worn charm",int(cube_only.hs.armor) == int(worn.hs.armor) and int(cube_only.hs.mres) == int(worn.hs.mres))
	check("Duplicate Cube/worn charm does not double mods",int(both.hs.armor) == int(cube_only.hs.armor) and int(both.hs.mres) == int(cube_only.hs.mres))
	var proc_cube = fresh()
	proc_cube.st.hero.cube = cube_fixture(10,"kindling")
	proc_cube.recompute()
	check("Cube charm contributes its actual triggered rule",source_rules(proc_cube,"b:kindling") == 1)
	proc_cube.st.hero.bless = [{"bl":"kindling"}]
	proc_cube.recompute()
	check("Cube and worn triggered charm is deduplicated",source_rules(proc_cube,"b:kindling") == 1)
	check("Cube does not occupy equipped charm slots",proc_cube.st.hero.bless.size() == 1 and proc_cube.cube_charms() == ["kindling"])
	var other = fresh()
	check("New hero Cube starts independently",other.cube_level() == 0 and other.cube().s.is_empty())
	observations.charm = {"armor":int(cube_only.hs.armor),"magicResist":int(cube_only.hs.mres),"triggeredRuleCount":source_rules(proc_cube,"b:kindling")}

func test_progress_resources() -> void:
	var s = fresh()
	s.st.mats.cube_taz = 1000
	s.st.hero.gold = 100000000
	check("Cannot reroll before first unlock",s.apply_intent({"a":"cube_roll"}) == "cube_none")
	check("First unlock succeeds",s.apply_intent({"a":"cube_up","n":1}) == "")
	check("First unlock deducts exactly one and 25000",s.mat("cube_taz") == 999 and int(s.st.hero.gold) == 99975000 and s.cube_level() == 1)
	var first: Dictionary = s.cube().s[0].duplicate(true)
	check("Second unlock succeeds",s.apply_intent({"a":"cube_up","n":2}) == "")
	check("Second stage keeps first permanently",s.cube().s[0] == first and s.cube_level() == 2)
	var previous: Array = s.cube().s.duplicate(true)
	check("Older selected stage cannot be rerolled",s.apply_intent({"a":"cube_roll","n":1}) == "cube_changed" and s.cube().s == previous)
	var mat_before: int = s.mat("cube_taz")
	var gold_before: int = int(s.st.hero.gold)
	check("Reroll newest stage succeeds",s.apply_intent({"a":"cube_roll","n":2}) == "")
	check("Reroll keeps earlier stage and level",s.cube().s[0] == first and s.cube_level() == 2 and int(s.cube().c) == 3)
	check("Reroll newest uses its own stage cost",s.mat("cube_taz") == mat_before - 2 and int(s.st.hero.gold) == gold_before - 50000)
	s.st.mats.cube_taz = 0
	previous = s.cube().s.duplicate(true)
	gold_before = int(s.st.hero.gold)
	check("Insufficient material rejects without mutation",s.apply_intent({"a":"cube_up","n":3}) == "no_cube_taz" and s.cube().s == previous and int(s.st.hero.gold) == gold_before)
	s.st.mats.cube_taz = 100
	s.st.hero.gold = 0
	check("Insufficient gold rejects without material debit",s.apply_intent({"a":"cube_up","n":3}) == "no_gold" and s.mat("cube_taz") == 100 and s.cube().s == previous)
	s.st.hero.cube = cube_fixture(30)
	s.st.hero.gold = 10000000
	check("Thirty is maximum unlock",s.apply_intent({"a":"cube_up","n":31}) == "cube_max")
	var old29: Array = s.cube().s.slice(0,29).duplicate(true)
	check("Last charm still rerolls at cap",s.apply_intent({"a":"cube_roll","n":30}) == "" and s.cube().s.slice(0,29) == old29 and s.mat("cube_taz") == 70 and int(s.st.hero.gold) == 9250000)
	check("Last-stage charm has correct rarity",int(s.cube().s[29].r) in [4,5])
	var shop = fresh()
	shop.st.mats.dawnflame = 10
	check("Buy Cube Taz once",shop.apply_intent({"a":"tool_buy","to":"cube_taz"}) == "" and shop.mat("cube_taz") == 1 and shop.mat("dawnflame") == 5)
	check("Shop allows repeat purchase",shop.apply_intent({"a":"tool_buy","to":"cube_taz"}) == "" and shop.mat("cube_taz") == 2 and shop.mat("dawnflame") == 0)
	check("Shop rejects insufficient Flame Taz",shop.apply_intent({"a":"tool_buy","to":"cube_taz"}) == "no_flame" and shop.mat("cube_taz") == 2)

func mail_fixture(s: Sim, n: int, gold: int = 0) -> int:
	var items: Array = []
	for i in n: items.append({"id":50000 + i,"slot":"weapon","rar":2,"stats":{},"affixes":[],"sec":[]})
	s._send_mail("fixture","fixture",[],items,gold)
	return int(s.st.mail[-1].id)

func fill_inventory(s: Sim, free: int) -> void:
	s.st.inv = []
	for i in s.inv_cap() - free: s.st.inv.append({"id":1000+i,"slot":"weapon","rar":2,"stats":{},"affixes":[],"sec":[]})

func test_mail() -> void:
	var all = fresh()
	fill_inventory(all,2)
	var id0: int = mail_fixture(all,2,1000)
	var id1: int = mail_fixture(all,1,2000)
	var gold: int = int(all.st.hero.gold)
	var before: Array = all.st.mail.duplicate(true)
	var initial_inv: int = all.st.inv.size()
	check("Claim all rejects insufficient total space atomically",all.apply_intent({"a":"mail_claim_all"}) == "mail_space_all" and all.st.mail == before and all.st.inv.size() == initial_inv and int(all.st.hero.gold) == gold)
	all.st.inv.pop_back()
	check("Claim all fills all letters when space fits",all.apply_intent({"a":"mail_claim_all"}) == "" and int(all.mail_by_id(id0).done) > 0 and int(all.mail_by_id(id1).done) > 0 and int(all.st.hero.gold) == gold+3000)
	check("Claim all cannot claim a second time",all.apply_intent({"a":"mail_claim_all"}) == "no_mail")
	var partial = fresh()
	fill_inventory(partial,2)
	var pid: int = mail_fixture(partial,4,700)
	var pgold: int = int(partial.st.hero.gold)
	check("Single letter partially claims what fits",partial.apply_intent({"a":"mail_claim","id":pid}) == "" and partial.st.inv.size() == partial.inv_cap() and partial.mail_by_id(pid).items.size() == 2 and int(partial.mail_by_id(pid).done) == 0)
	check("Partial claim collects gold once",int(partial.st.hero.gold) == pgold+700 and int(partial.mail_by_id(pid).gold) == 0)
	check("Full backpack preserves remaining letter",partial.apply_intent({"a":"mail_claim","id":pid}) == "inv_full" and partial.mail_by_id(pid).items.size() == 2)
	partial.st.inv.pop_back()
	var iid: int = int(partial.mail_by_id(pid).items[1].id)
	check("Single attachment can be selected by index and ID",partial.apply_intent({"a":"mail_take","id":pid,"idx":1,"item":iid}) == "" and partial.mail_by_id(pid).items.size() == 1 and int(partial.mail_by_id(pid).done) == 0)
	partial.st.inv.pop_back()
	iid = int(partial.mail_by_id(pid).items[0].id)
	check("Last single attachment completes letter",partial.apply_intent({"a":"mail_take","id":pid,"idx":0,"item":iid}) == "" and int(partial.mail_by_id(pid).done) > 0 and int(partial.st.hero.gold) == pgold+700)
	var bundle = fresh()
	for i in 101: bundle._steam_back_mail({"id":90000+i,"slot":"weapon","rar":2})
	check("Steam return letters cap at 100 and spill to a new one",bundle.st.mail.size() == 2 and bundle.st.mail[0].items.size() == 100 and bundle.st.mail[1].items.size() == 1)
	check("Steam upload and bundle limits updated",Defs.AUCTION_MAX == 100 and Defs.MAIL_BUNDLE == 100 and Defs.WITHDRAW_BATCH == 5)
	var support: String = str(SkillData.SUPPORTS.keys()[0])
	var decoded: Dictionary = Items.from_game_id("stone:" + support)
	check("Steam support stone returns as a valid stone",not decoded.is_empty() and str(decoded.get("slot","")) == "stone" and str(decoded.get("sg","")) == support)

func _initialize() -> void:
	check("Installed version",Defs.BUILD == "0.53.176")
	test_costs_tiers()
	test_exhaustive_pouches()
	test_mods_effects()
	test_progress_resources()
	test_mail()
	var failed: Array = checks.filter(func(c: Dictionary) -> bool: return not c["pass"])
	var report: Dictionary = {"gameVersion":Defs.BUILD,"scope":"isolated native simulation; no network or observed live drops","checks":checks,"total":checks.size(),"failed":failed,"pass":failed.is_empty(),"observations":observations}
	FileAccess.open("res://validation-cube.json",FileAccess.WRITE).store_string(JSON.stringify(report,"\t"))
	print("UPDATE_CUBE_0176 ",checks.size()," checks ",failed.size()," failures")
	quit(0 if failed.is_empty() else 1)
