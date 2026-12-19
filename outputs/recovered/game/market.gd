class_name Market
extends RefCounted












var sim: Sim
var steam: SteamLink
var _n0: = 0


func _init(link: SteamLink) -> void :
	steam = link




static var offset: = 0


static func clock() -> int:
	return int(Time.get_unix_time_from_system()) + offset


func _begin() -> void :
	sim.now = clock()
	_n0 = sim.events.size()



func take_events() -> Array:
	if sim == null:
		return []
	var out: Array = sim.events.slice(mini(_n0, sim.events.size()))
	_n0 = sim.events.size()
	return out



func hold_left(_item_id: int) -> int:
	return 0


func upload(item_id: int) -> String:
	if sim == null:
		return "no_item"
	_begin()
	var err: String = sim.apply_intent({"a": "auction_upload", "id": item_id, "now": sim.now})
	if err != "":
		return err
	var l: Dictionary = sim.st["auction"]["list"][-1]
	return _confirm(l)



func _confirm(l: Dictionary) -> String:
	var iid: String = steam.add(str(l["gid"]))
	if iid == "":
		sim.apply_intent({"a": "auction_fail", "lid": int(l["lid"])})
		return "auction_failed"
	return sim.apply_intent({"a": "auction_confirm", "lid": int(l["lid"]), "iid": iid})



func withdraw(lid: int) -> String:
	if sim == null:
		return "auction_gone"
	_begin()
	var l: Variant = sim.auction_listing(lid)
	if l == null:
		return "auction_gone"
	if str(l["iid"]) == "":
		return "auction_pending"
	if sim.auction_wait(l) > 0:
		return "auction_cooldown"
	if not steam.consume(str(l["iid"])):
		_sync()
		return "auction_gone"
	return sim.apply_intent({"a": "auction_withdraw", "lid": lid, "now": sim.now})



func withdraw_received(iid: String) -> String:
	if sim == null:
		return "auction_gone"
	_begin()
	var known: = false
	for r: Dictionary in sim.st["auction"]["recv"]:
		if str(r["iid"]) == iid and not Items.from_game_id(str(r["gid"])).is_empty():
			known = true
	if not known:
		return "auction_gone"
	if not steam.consume(iid):
		_sync()
		return "auction_gone"
	return sim.apply_intent({"a": "auction_withdraw", "iid": iid, "now": sim.now})



func sync() -> void :
	if sim == null:
		return
	_begin()
	_sync()


func _sync() -> void :
	for l: Dictionary in sim.st["auction"]["list"].duplicate():
		if str(l["iid"]) == "":
			_confirm(l)
	sim.apply_intent({"a": "steam_sync", "inv": steam.inventory(), "now": sim.now})


func claim(mail_id: int) -> String:
	if sim == null:
		return "no_mail"
	_begin()
	return sim.apply_intent({"a": "mail_claim", "id": mail_id, "now": sim.now})



func claim_all() -> String:
	if sim == null:
		return "no_mail"
	_begin()
	return sim.apply_intent({"a": "mail_claim_all", "now": sim.now})



func take(mail_id: int, item_id: int, idx: int = -1) -> String:
	if sim == null:
		return "no_mail"
	_begin()
	return sim.apply_intent({"a": "mail_take", "id": mail_id, "item": item_id, "idx": idx, "now": sim.now})




func withdraw_all() -> String:
	if sim == null:
		return "auction_gone"
	_begin()
	var got: = 0
	for _k in Defs.WITHDRAW_BATCH:
		var ready: Array = sim.auction_ready()
		if ready.is_empty():
			break
		var one: Dictionary = ready[0]
		var err: String = withdraw(int(one["lid"])) if one.has("lid") else withdraw_received(str(one["iid"]))
		if err == "auction_gone":
			var again: Array = sim.auction_ready()
			if not again.is_empty() and str(again[0]) == str(one):
				return err
			got += 1
			continue
		if err != "":
			return err
		got += 1
	return "" if got > 0 else "auction_none"





const TH_ME: = "me"
static var _th: TradeHouse
static var th_path: = "user://trade_house.json"


static func local_house() -> TradeHouse:
	if _th == null:
		_th = TradeHouse.from_dict(DkStoreLite.read(th_path))
	return _th


static func _th_save() -> void :
	DkStoreLite.write(th_path, local_house().to_dict())


func _th_name() -> String:
	return str(sim.st["hero"].get("name", "")) if sim != null else ""



func th_view(f: Dictionary) -> Dictionary:
	var th: = local_house()
	var t: int = clock()
	if not th.expire(t).is_empty():
		_th_save()
	var out: Dictionary = th.browse(f, t, 54, TH_ME)
	out["mine"] = th.mine(TH_ME, t)
	out["bids"] = th.bids_of(TH_ME, t)
	out["held"] = th.held_of(TH_ME)
	out["box"] = th.box(TH_ME).duplicate(true)
	out["ok"] = true
	return out



func th_price(hk: String, cur: String) -> Dictionary:
	return local_house().price_info(hk, cur, clock())




func th_list(item_id: int, price: int, cur: String, type: String = "fix", dur: int = 0, start: int = 0) -> String:
	if sim == null:
		return "no_item"
	_begin()
	var th: = local_house()
	if TradeHouse.access_error(sim) != "":
		return TradeHouse.access_error(sim)
	var err: String = sim.apply_intent({"a": "th_list", "id": item_id, "price": price, "cur": cur, "type": type, "dur": dur, "start": start, 
		"count": th.count_of(TH_ME), "now": sim.now})
	if err != "":
		return err
	th.add(TH_ME, _th_name(), sim.th_out, price, cur, sim.now, type, dur, start)
	_th_save()
	return ""


func th_cancel(lid: int) -> String:
	var err: String = local_house().cancel(TH_ME, lid, clock())
	if err == "":
		_th_save()
	return err


func th_buy(lid: int) -> String:
	if sim == null:
		return "no_item"
	_begin()
	var th: = local_house()
	if TradeHouse.access_error(sim) != "":
		return TradeHouse.access_error(sim)
	var chk: Dictionary = th.buy_check(TH_ME, lid, sim.now)
	if str(chk["err"]) != "":
		return str(chk["err"])
	var err: String = sim.apply_intent({"a": "th_pay", "n": int(chk["price"]), "cur": str(chk["cur"])})
	if err != "":
		return err
	th.buy_finish(TH_ME, lid, sim.now)
	_th_save()
	return ""


func th_bid(lid: int, amount: int) -> String:
	if sim == null:
		return "no_item"
	_begin()
	var th: = local_house()
	if TradeHouse.access_error(sim) != "":
		return TradeHouse.access_error(sim)
	var chk: Dictionary = th.bid_check(TH_ME, lid, amount, sim.now)
	if str(chk["err"]) != "":
		return str(chk["err"])
	var err: String = sim.apply_intent({"a": "th_pay", "n": int(chk["pay"]), "cur": str(chk["cur"])})
	if err != "":
		return err
	th.bid_finish(TH_ME, _th_name(), lid, amount, sim.now)
	_th_save()
	return ""


func th_collect() -> String:
	if sim == null:
		return "no_item"
	_begin()
	var th: = local_house()
	var b: Dictionary = th.box(TH_ME)
	if int(b["gold"]) == 0 and int(b["stars"]) == 0 and b["items"].is_empty():
		return "th_empty"
	var err: String = sim.apply_intent({"a": "th_take", "gold": int(b["gold"]), "stars": int(b["stars"]), "items": b["items"]})
	if err != "":
		return err
	var took: int = sim.th_took
	th.take(TH_ME, took)
	_th_save()
	return "th_bag_full" if not th.box(TH_ME)["items"].is_empty() else ""



static func th_demo(n: int, lvl: int, seed_value: int = 7) -> int:
	var th: = local_house()
	var rng: = DRng.new(seed_value)
	var names: Array[String] = ["Varkos", "Ilyra", "Brannoc", "Sefi", "Morwen", "Tobrik", "Aelis", "Grum"]
	var slots: Array[String] = ["weapon", "helm", "chest", "gloves", "boots", "ring", "necklace", "belt", "pants", "shoulders"]
	var t: int = clock()
	var made: = 0
	for i in n:
		var it: Dictionary
		match i % 7:
			5:
				it = Items.make_minion(str(MinionData.MINIONS.keys()[i % MinionData.MINIONS.size()]))
			_:
				it = Items.generate(rng, maxi(1, lvl - 3 + i % 6), clampi(1 + i % 5, 0, Defs.Rarity.DIVINE), "knight", slots[i % slots.size()])
		it["id"] = 900000 + i
		var stars: = false
		var price: int = (5 + i * 3) if stars else int(pow(10.0, 3.0 + (i % 5) * 0.7)) * (1 + i % 3)
		var sid: = "npc%d" % (i % names.size())
		if th.count_of(sid) >= Defs.TH_MAX:
			continue
		var cur: String = "stars" if stars else "gold"
		var auc: bool = i % 3 == 1 and TradeHouse.auctions_on
		var lid: int
		if auc:

			lid = th.add(sid, names[i % names.size()], it, price * 2 if i % 2 == 0 else 0, cur, t - i * 900, "auc", i % 3, maxi(1 if stars else 100, price / 2))
			if i % 4 != 0:
				var other: int = (i + 3) % names.size()
				th.bid_finish("npc%d" % other, names[other], lid, TradeHouse.min_bid(th.listings[lid]), t - i * 600)
		else:
			lid = th.add(sid, names[i % names.size()], it, price, cur, t - i * 900, "fix", i % 2)

		var hk: String = TradeHouse.hist_key(it)
		if not th.hist.has(hk):
			th.hist[hk] = []
		if not th.hist[hk].any( func(e: Array) -> bool: return str(e[2]) == cur):
			for k in 14:
				var wob: float = 1.0 + 0.35 * sin(float(k) * 1.3 + i) + rng.range_i(-12, 12) / 100.0
				th.hist[hk].append([t - (30 - k * 2) * 86400 + rng.range_i(0, 40000), maxi(1, int(price * wob)), cur])
		made += 1
	_th_save()
	return made
