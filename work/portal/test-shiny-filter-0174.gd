extends SceneTree

const CODE = "DKF1.23.eJwzsLY2AENdQyBhCOIBSSMAOeIE1w"
var checks: Array = []
var detail: Dictionary = {}
func check(label: String, ok: bool) -> void:
	checks.append({"label":label,"pass":ok})
	if not ok: push_error(label)

func fresh(filter: Dictionary = {}) -> Sim:
	var s = Sim.new(Sim.new_state(78231,"knight"))
	s.st.hero.lvl = 70
	s.recompute()
	s.st.lf = filter.duplicate(true)
	s.st.sellf = [true,true,true,true,false,false]
	s.st.salv = false
	s.st.loot = []
	s.st.inv = []
	s.rare_mode = ""
	return s

func draw(s: Sim, lvl: int = 70, diff: int = 2) -> Dictionary:
	s.events.clear()
	s._drop_item(0,lvl,Defs.Rarity.RARE,"","",[1,1,diff])
	for e: Dictionary in s.events:
		if e.e == "loot": return e
	return {}

func seed_shiny(s: Sim, seed: int) -> void:
	s.rng.set_state(seed)
	s.rng2.set_state(seed)

func shiny_seed() -> int:
	var s = fresh()
	for n in range(1,2000):
		seed_shiny(s,n)
		s.st.loot.clear()
		var e = draw(s)
		if ForgeData.is_shiny(e.item): return n
	return -1

func rule(action: int, shiny: int = -1) -> Dictionary:
	var r = LootFilter.new_rule()
	r.a = action
	r.sh = shiny
	return r

func _initialize() -> void:
	var uf = LootFilter.import_code(CODE)
	detail.userFilter = uf
	check("Current game version",Defs.BUILD == "0.53.174")
	check("Native import exactly one KEEP shiny rule",uf.rules.size() == 1 and uf.rules[0] == rule(LootFilter.ACT_KEEP,1))
	check("Native export roundtrip",LootFilter.import_code(LootFilter.export_code(uf)) == uf)
	var a = fresh()
	var b = fresh(uf)
	var count = 0
	var disposed = 0
	var differences = 0
	for n in 10000:
		a.st.loot.clear()
		b.st.loot.clear()
		a.found_trade.clear()
		b.found_trade.clear()
		var ea = draw(a)
		var eb = draw(b)
		if ea.item != eb.item: differences += 1
		if ForgeData.is_shiny(eb.item):
			count += 1
			if eb.sold or eb.salv: disposed += 1
	detail.pairedDrops = {"perGroup":10000,"shiny":count,"shinyDisposed":disposed,"differentItems":differences}
	check("Same seeds generate identical items with user filter",differences == 0)
	check("Shiny generated in sample",count > 200 and count < 400)
	check("User filter retains every shiny with free loot space",disposed == 0)
	var seed = shiny_seed()
	detail.shinySeed = seed
	check("Found deterministic shiny seed",seed > 0)
	var scenarios: Array = []
	for entry: Array in [
		["generic_sell",[rule(1)],false,false],
		["explicit_shiny_sell",[rule(1,1)],true,false],
		["explicit_shiny_salvage",[rule(2,1)],true,true],
		["keep_first",[rule(0,1),rule(1,1)],false,false],
		["sell_first",[rule(1,1),rule(0,1)],true,false]
	]:
		var s = fresh({"rules":entry[1]})
		seed_shiny(s,seed)
		var e = draw(s)
		check(str(entry[0]),ForgeData.is_shiny(e.item) and e.sold == entry[2] and e.salv == entry[3])
		scenarios.append({"case":entry[0],"sold":e.sold,"salvaged":e.salv,"auto":e.auto})
	detail.filterScenarios = scenarios
	var donor = fresh()
	seed_shiny(donor,seed)
	var shiny: Dictionary = draw(donor).item
	var up = shiny.duplicate(true)
	up.up = 1
	check("Upgraded shiny protected from explicit sale",not LootFilter.shiny_sell_ok(rule(1,1),up))
	var greater = shiny.duplicate(true)
	Items.make_greater(greater,str(greater.affixes[0]))
	check("T0 shiny protected from explicit sale",Items.greater_count(greater)>0 and not LootFilter.shiny_sell_ok(rule(1,1),greater))
	var bound = shiny.duplicate(true)
	bound.bsg = "l_veilwalkers_cowl"
	check("Bound shiny protected from explicit sale",not LootFilter.shiny_sell_ok(rule(1,1),bound))
	var fullResults: Array = []
	for mode: String in ["protected_full","disposable_space","fill_inventory","inventory_only","filters_disabled","keep_all"]:
		var s = fresh(uf)
		if mode == "keep_all": s.st.lf = {"rules":[rule(0)]}
		if mode == "filters_disabled": s.lf.f_autosell = 0
		if mode == "fill_inventory": s.lf.f_fill = 1
		for j in s.loot_cap():
			var filler = shiny.duplicate(true)
			filler.id = 100000+j
			if mode == "disposable_space" or mode == "keep_all": filler.erase("sh")
			s.st.loot.append(filler)
		seed_shiny(s,seed)
		var e = draw(s)
		var expect_sold = mode in ["protected_full","inventory_only","filters_disabled","keep_all"]
		check("Storage "+mode,ForgeData.is_shiny(e.item) and bool(e.sold) == expect_sold and not e.auto and not e.salv)
		fullResults.append({"case":mode,"sold":e.sold,"auto":e.auto,"lootCount":s.st.loot.size(),"inventoryCount":s.st.inv.size(),"gold":s.st.hero.get("gold",0)})
	detail.storageScenarios = fullResults
	# Online boss rewards use _grant_item; it has an extra inventory fallback.
	var grantSeed = -1
	var gs = fresh(uf)
	gs.rare_mode = "client"
	for n in range(1,2000):
		gs.st.loot.clear()
		gs.events.clear()
		gs._grant_item(Defs.Rarity.RARE,70,n,"",false,[1,1,2])
		if ForgeData.is_shiny(gs.events.back().item):
			grantSeed = n
			break
	check("Online reward deterministic shiny seed found",grantSeed > 0)
	var grantCases: Array = []
	for mode: String in ["empty","loot_full_inventory_free","both_full"]:
		var s = fresh(uf)
		s.rare_mode = "client"
		if mode != "empty":
			for j in s.loot_cap():
				var filler = shiny.duplicate(true)
				filler.id = 100000+j
				s.st.loot.append(filler)
		if mode == "both_full":
			for j in s.inv_cap():
				var filler = shiny.duplicate(true)
				filler.id = 200000+j
				s.st.inv.append(filler)
		s.events.clear()
		s._grant_item(Defs.Rarity.RARE,70,grantSeed,"",false,[1,1,2])
		var e: Dictionary = s.events.back()
		check("Online reward "+mode,ForgeData.is_shiny(e.item) and bool(e.sold) == (mode == "both_full") and not e.auto)
		grantCases.append({"case":mode,"sold":e.sold,"inventoryCount":s.st.inv.size(),"lootCount":s.st.loot.size()})
	detail.onlineRewardStorage = grantCases
	var low = fresh(uf)
	var lowCount = 0
	var maxIl = 0
	for n in 2000:
		low.st.loot.clear()
		var e = draw(low,51,0)
		maxIl = maxi(maxIl,Items.item_level(e.item))
		if ForgeData.is_shiny(e.item): lowCount += 1
	detail.belowThreshold = {"drops":2000,"maxItemLevel":maxIl,"shiny":lowCount}
	check("Below 520 no shiny",maxIl < 520 and lowCount == 0)
	var edge = fresh(uf)
	var edgeEligible = 0
	var edgeShiny = 0
	var badEdge = 0
	for n in 3000:
		edge.st.loot.clear()
		var e = draw(edge,52,0)
		if Items.item_level(e.item) >= 520: edgeEligible += 1
		if ForgeData.is_shiny(e.item):
			edgeShiny += 1
			if Items.item_level(e.item) < 520: badEdge += 1
	detail.threshold = {"drops":3000,"eligible":edgeEligible,"shiny":edgeShiny,"shinyBelow520":badEdge}
	check("520 included in shiny roll",edgeEligible > 0 and edgeShiny > 0 and badEdge == 0)
	var fail = checks.filter(func(c: Dictionary) -> bool: return not c["pass"])
	var f = FileAccess.open("res://result.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"version":Defs.BUILD,"checks":checks,"details":detail,"pass":fail.is_empty(),"failed":fail.size()},"\t"))
	print("SHINY_FILTER_TEST ",checks.size()," checks; failed=",fail.size(),"; paired shiny=",count)
	quit(0 if fail.is_empty() else 1)
