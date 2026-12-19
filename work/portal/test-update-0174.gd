extends SceneTree
var checks: Array = []
func check(label: String, value: bool) -> void:
	checks.append({"label":label,"pass":value})
	if not value: push_error(label)
func fresh(cls: String = "knight") -> Sim:
	var s = Sim.new(Sim.new_state(78231,cls))
	s.st.hero.lvl = 70
	s.recompute()
	s.st.phase = "fight"
	s.st.hero.hp = s.hs.max_hp
	s.st.mana = s.hs.max_mana
	s.st.enemies = [{"hp":1000000000000,"mhp":1000000000000,"lvl":70,"armor":0,"mres":0,"dist":10,"lane":0,"size":4,"boss":false,"mini":false,"elite":false,"fx":{},"bf":{},"ab":[],"dodge":0,"ranged":false,"dmg":0,"t":"dummy","cds":{},"lock":0,"ch":0,"mvp":0,"sp":0,"aspd":1000}]
	return s
func test_healing() -> void:
	var s = fresh()
	s.hs.max_hp = 100000
	for dmg: int in [100,10000,33333,33334,100000,10000000]:
		s.st.hero.hp = 1
		s._rdo(["heal_dmg",150,500],{"lv":1},"",{"dmg":dmg})
		check("Bat cap damage %d" % dmg,int(s.st.hero.hp) == 1 + mini(dmg * 150 / 10000,500))
	s.hs.heal_bp = 10000
	s.st.hero.hp = 1
	s._rdo(["heal_dmg",150,500],{"lv":1},"",{"dmg":1000000})
	check("Healing bonus applies after 500 cap",int(s.st.hero.hp) == 1001)
	s.hs.heal_bp = 0
	s.st.hero.hp = 1
	for i in 10: s._rdo(["heal_dmg",150,500],{"lv":1},"",{"dmg":1000000})
	check("Separate critical events heal separately",int(s.st.hero.hp) == 5001)
	check("Bat native rule capped",MinionData.MINIONS.void_bat.rules[0]["do"][0] == ["heal_dmg","$value",500])
func test_veil() -> void:
	var s = fresh()
	var ordinary: int = s.crit_nohit()
	s._buff("veil",1)
	check("Veil records excluded critical bonus",s.bfv("veil_crit") == 10000)
	check("No-hit critical chance excludes Veil",s.crit_nohit() == ordinary)
	var a = fresh()
	var b = fresh()
	a.hs.hit = 100000
	b.hs.hit = 100000
	b._buff("veil",1)
	check("Secondary proc unchanged by Veil",a._proc(0,1000,"physical") == b._proc(0,1000,"physical"))
	b._apply_status(b.st.enemies[0],"burn",1,1)
	for i in 10: b._tick_status(b.st.enemies[0],0)
	check("DOT leaves Veil active",b.st.buffs.has("veil"))
	s.hs.hit = 100000
	s.st.hero.ab.slots[0] = "k_hew"
	s._cast("k_hew")
	check("Direct skill consumes Veil",not s.st.buffs.has("veil"))
	var ch = fresh("assassin")
	ch._buff("veil",1)
	ch._veil_hit = true
	ch.st.chan = {"test":true}
	ch._veil_end()
	check("Channel keeps Veil until completion",ch.st.buffs.has("veil"))
	ch._veil_end(true)
	check("Channel completion consumes Veil",not ch.st.buffs.has("veil"))
	check("Night Ballad seven-second native rule",DivineData.WEAPON.dv_night.rules[0].icd == 70000)
	check("Mantle reduction halved",WikiData.UNIQUES.mantle_of_the_unseen_hand.mods == [["dr_bp",1000],["dodge_bp",500]])
func test_endless() -> void:
	for n: int in [1,99,100,199,200,999,1000,1999,2000]:
		var m: int = 100 + 5 * (n / 100)
		check("Bonus multiplier at %d" % n,EndlessData.bonus_mult_pct(n) == m)
		var u: int = EndlessData.BONUS_UP_PPM * m / 100
		var t: int = EndlessData.BONUS_T0_PPM * m / 100
		check("Upgrade threshold inclusive %d" % n,int(EndlessData.bonus_roll(u,1000000,1,n)[0]) == 1)
		check("Upgrade above threshold %d" % n,int(EndlessData.bonus_roll(u+1,1000000,1,n)[0]) == 0)
		check("T0 threshold inclusive %d" % n,bool(EndlessData.bonus_roll(1000000,t,1,n)[1]))
		check("T0 above threshold %d" % n,not bool(EndlessData.bonus_roll(1000000,t+1,1,n)[1]))
	var weights: Array = [1000,450,200,80,30,10]
	var at: int = 1
	for i in weights.size():
		check("Upgrade weight lower %d" % i,EndlessData.bonus_roll(1,1,at,1) == [i+1,true])
		at += int(weights[i])
		check("Upgrade weight upper %d" % i,int(EndlessData.bonus_roll(1,1000000,at-1,1)[0]) == i+1)
	var counts: Array = [0,0,0,0,0,0]
	for c in 1770: counts[int(EndlessData.bonus_roll(1,1000000,c+1,1)[0])-1] += 1
	check("Weighted level distribution exhaustive",counts == weights)
	var s = fresh()
	var it: Dictionary = {"slot":"weapon","rar":2,"ilvl":70,"stats":{"str":20},"affixes":["str"],"sec":[],"sh":true}
	s._apply_endless_bonus(it,6,true)
	check("Bonus pre-upgrade +6",it.up == 6)
	check("Bonus adds one greater affix",Items.greater_count(it) == 1)
func test_filter() -> void:
	var item: Dictionary = {"slot":"weapon","wtype":"sword","rar":2,"ilvl":70,"stats":{"str":20},"affixes":["str"],"sec":[],"tr":{"str":2},"up":0}
	var keep = LootFilter.new_rule()
	keep.sl = "w:sword"
	keep.st = [["main",2]]
	var sell = LootFilter.new_rule()
	sell.a = LootFilter.ACT_SELL
	check("Rule first match keeps",LootFilter.decide({"rules":[keep,sell]},item) == [0,0])
	check("Rule reversed sells",LootFilter.decide({"rules":[sell,keep]},item) == [1,0])
	check("Main attribute alias",LootFilter.matches(keep,item))
	keep.on = false
	check("Disabled rule skipped",LootFilter.decide({"rules":[keep,sell]},item) == [1,1])
	keep.on = true
	check("Rule share round trip",LootFilter.parse_rule(LootFilter.rule_code(keep)) == keep)
	var f = {"rules":[keep,sell]}
	check("Filter code round trip",LootFilter.import_code(LootFilter.export_code(f)) == f)
	item.sh = true
	check("Implicit Shiny disposal blocked",not LootFilter.shiny_sell_ok(sell,item))
	sell.sh = 1
	check("Explicit Shiny disposal permitted",LootFilter.shiny_sell_ok(sell,item))
	item.up = 1
	check("Upgraded Shiny remains protected",not LootFilter.shiny_sell_ok(sell,item))
	check("Sigil Flame salvage disabled",ForgeData.SALVAGE_SIGIL_FLAME == 0)
	check("Filter limits",LootFilter.MAX_RULES == 100 and LootFilter.MAX_STATS == 6 and LootFilter.IL_MAX == 4000)
func test_storage_trade_shop() -> void:
	var s = fresh()
	var sig: Dictionary = Items.make_sigil("l_veilwalkers_cowl")
	check("Unpurchased pocket allows ordinary stash",s.stash_room(sig))
	check("Store Sigil on ordinary page",s._stash_put(sig))
	check("Ordinary page counted correctly",s.stash_gear_n() == 1 and s.stash_sigil_n() == 0)
	check("Ordinary-page marker",sig.get("sw","") == "g")
	check("Trading suspicious hold one hour",Defs.TH_HOLD_S == 3600)
	check("Trading ordinary settlement one minute",Defs.TH_SETTLE_S == 60)
	check("Supporter full price",ShopData.supporter_price({}, {}) == 1600)
	check("Paid class receives credit",ShopData.supporter_price({"cls":{"assassin":true}}, {}) == 1400)
	check("Free class receives no credit",ShopData.supporter_price({"cls":{"knight":true}}, {}) == 1600)
	check("Supporter minimum 400",ShopData.supporter_price({"charm":10,"sigil":10}, {}) == 400)
	check("Trading license current credit",ShopData.supporter_price({"market":1}, {}) == 1570)
	var e: Dictionary = s.st.enemies[0]
	check("No enemy attack is not a threat",not s._threatened())
	for id: String in DeskData.EABIL:
		if int(DeskData.EABIL[id]["range"]) > 60 and not DeskData.EABIL[id].get("death",false):
			e.ab = [id]
			e.dist = 50
			check("Enemy ranged ability is threat",s._threatened())
			e.hp = 0
			check("Dead ranged enemy no threat",not s._threatened())
			break
func _initialize() -> void:
	check("Installed game version",Defs.BUILD == "0.53.174")
	test_healing()
	test_veil()
	test_endless()
	test_filter()
	test_storage_trade_shop()
	var failed: Array = checks.filter(func(c: Dictionary) -> bool: return not c["pass"])
	var f = FileAccess.open("res://validation.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"gameVersion":Defs.BUILD,"checks":checks,"total":checks.size(),"failed":failed.size(),"pass":failed.is_empty()},"\t"))
	print("UPDATE_REGRESSION ",checks.size()," failed ",failed.size())
	quit(0 if failed.is_empty() else 1)
