extends SceneTree
var checks: Array = []
var odds: Array = []
func check(label: String, ok: bool) -> void:
	checks.append({"label":label,"pass":ok})
	if not ok: push_error(label)
func _initialize() -> void:
	check("Ultimate unlock starts at 500",EndlessData.ULT_PET_FROM == 500)
	for n in [499,500,999,1000,2000]:
		check("Pet divisor %d" % n,Sim.ult_pet_div(n) == (4 if n >= 1000 else 5))
	for id in ["ult_frost_dragon","ult_skeleton_lord"]:
		check(id + " Ultimate",MinionData.is_ult(id))
		check(id + " exactly one star",MinionData.max_stars(id) == 1)
		check(id + " no ordinary drop weight",int(MinionData.MINIONS[id].ppm) == 0)
	check("Old pets still 5 stars",MinionData.max_stars("skeleton_lord") == Defs.PET_MAX_STARS)
	check("5000 per million is 0.5 percent",Sim.ULT_HOARD_PPM == 5000)
	var pool: Array = Sim.ult_hoard_pouches()
	check("Exactly 13 active pouches",pool.size() == 13)
	check("Retired pouches excluded",not ("small_500" in pool) and not ("small_1000" in pool))
	var buckets: Dictionary = {}
	for r in 1000000:
		var id: String = Sim.ult_hoard_pick(r)
		buckets[id] = int(buckets.get(id,0)) + 1
	for id in pool:
		check("Near equal probability pouch " + str(id),int(buckets[id]) in [76923,76924])
	var s = Sim.new(Sim.new_state(19488,"knight"))
	s.st.hero.lvl = 70
	s.st.endless = 500
	for n in [500,501,560,999,1000,2000]:
		var zd: Array = EndlessData.zd(n)
		s.st.zone = zd[0]
		s.st.depth = zd[1]
		for kind in Defs.MAT_DROP_MULT:
			var c: int = s.ult_pet_chance(int(Defs.MAT_DROP_MULT[kind]))
			var div: int = Sim.ult_pet_div(n)
			check("One drop threshold lower bound %d/%s" % [n,kind],Sim._ult_pet_pick(1,c) == "ult_frost_dragon")
			check("Dragon last inclusive %d/%s" % [n,kind],Sim._ult_pet_pick(c,c) == "ult_frost_dragon")
			check("Bone first inclusive %d/%s" % [n,kind],Sim._ult_pet_pick(c+1,c) == "ult_skeleton_lord")
			check("Bone last inclusive %d/%s" % [n,kind],Sim._ult_pet_pick(c*2,c) == "ult_skeleton_lord")
			check("No pet above both %d/%s" % [n,kind],Sim._ult_pet_pick(c*2+1,c) == "")
			odds.append({"layer":n,"zone":zd[0],"depth":zd[1],"kind":kind,"threshold":c,"denominator":100000000*div,"eachPercent":float(c)/float(100000000*div)*100.0})
	check("Class 300",ShopData.class_price("doomcaller") == 300)
	check("Existing classes 200",ShopData.class_price("monk") == 200)
	check("Pack 750 and parts 1350",ShopData.DOOM_PACK_PRICE == 750 and ShopData.doom_pack_worth() == 1350)
	check("Tome600",ShopData.VET_PRICE == 600)
	var shop = ShopData.empty()
	var skins: Dictionary = {}
	shop.stars = 750
	check("Pack purchase",ShopData.buy(shop,skins,ShopData.DOOM_PACK) == "")
	check("Pack exact grant",shop.stars == 0 and ShopData.class_owned(shop,"doomcaller") and skins.has("doomcaller/gilded") and ShopData.vet_count(shop) == 1)
	check("Owned class blocks duplicate pack",ShopData.buy(shop,skins,ShopData.DOOM_PACK) == "shop_owned")
	check("Tome consumed once",ShopData.vet_take(shop) and ShopData.vet_count(shop) == 0)
	check("No negative tomes",not ShopData.vet_take(shop) and ShopData.vet_count(shop) == 0)
	var sup = ShopData.empty()
	var sup_skins: Dictionary = {}
	sup.stars = 1600
	check("Supporter bought",ShopData.buy(sup,sup_skins,"supporter") == "")
	check("Supporter excludes Doomcaller class",not ShopData.class_owned(sup,"doomcaller"))
	check("Supporter still grants his shop outfit",sup_skins.has("doomcaller/gilded"))
	s.st.hero.lvl = 1
	s.st.hero.xp = 777
	var inv: Array = s.st.inv.duplicate(true)
	var unlocked: Array = s.st.unlocked.duplicate()
	s.veteran_boost(12345)
	check("Veteran exactly70 and no XP or Zenith",s.st.hero.lvl == 70 and s.st.hero.xp == 0 and s.st.hero.plvl == 0 and s.st.hero.pxp == 0)
	check("Veteran keeps starting gear and zone progress",s.st.inv == inv and s.st.unlocked == unlocked)
	check("Veteran marker/fullHP",s.st.vet == 12345 and s.st.hero.hp == s.hs.max_hp)
	var sp = {"slot":"stone","sg":"sup_area","gl":1,"gq":0,"gx":0}
	# Use the actual first Support Stone to test inventory export gating.
	sp.sg = SkillData.SUP_ORDER[0]
	check("Fresh support SteamID",Items.game_id(sp) == "stone:" + str(sp.sg))
	sp.bd = true
	check("Claimed support no SteamID",Items.game_id(sp) == "")
	sp.erase("bd")
	for key in ["gl","gq","gx"]:
		var mod: Dictionary = sp.duplicate(true)
		mod[key] = 2 if key == "gl" else 1
		check("Altered support cannot export " + key,Items.game_id(mod) == "")
	# Exercise the two Ultimate Bone Lord rule branches with ten real cast events.
	s.st.minions = {"ult_skeleton_lord":1}
	s.st.minion = "ult_skeleton_lord"
	s.recompute()
	s.st.enemies = [{"hp":1000000000,"mhp":1000000000,"armor":0,"mres":0,"dist":10,"boss":false,"mini":false,"elite":false,"big":false,"fx":{},"bf":{},"size":4}]
	var total: int = 0
	for i in range(1,11):
		s.events.clear()
		s._fire("cast","k_hew",{})
		var hits = s.events.filter(func(e:Dictionary)->bool:return e.get("e","") == "proc")
		check("Ultimate Bone Lord cast%d strike count" % i,hits.size() == (2 if i % 5 == 0 else 1))
		total += hits.size()
	check("Ten Strikes produces12pet hits",total == 12)
	var pass_all = checks.all(func(c:Dictionary)->bool:return c.pass)
	var f = FileAccess.open("res://systems-native-validation.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"pass":pass_all,"checks":checks.size(),"results":checks,"petOdds":odds},"\t"))
	f.close()
	quit(0 if pass_all else 1)
