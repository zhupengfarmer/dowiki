class_name NetMarket
extends Market



var net: NetClient
var _net_events: Array = []
var _mail_seen: = {}
var _list_seen: = {}
var _recv_seen: = {}


func _init(client: NetClient, link: SteamLink) -> void :
	super (link)
	net = client


func hold_left(item_id: int) -> int:
	return net.hold_left(item_id)


func take_events() -> Array:
	var got: Array = _net_events
	_net_events = []
	return got




func _order(name: String, args: Dictionary = {}) -> String:
	if net.sim == null:
		return "no_item"
	_mail_seen = {}
	_list_seen = {}
	_recv_seen = {}
	for m: Dictionary in net.sim.st["mail"]:
		_mail_seen[int(m["id"])] = true
	for l: Dictionary in net.sim.st["auction"]["list"]:
		if str(l["iid"]) != "":
			_list_seen[str(l["iid"])] = int(l["item"].get("id", -1))
	for r: Dictionary in net.sim.st["auction"]["recv"]:
		_recv_seen[str(r["iid"])] = true
	var withdrawn: String = str(args.get("iid", ""))
	if args.has("lid"):
		var l0: Variant = net.sim.auction_listing(int(args["lid"]))
		withdrawn = str(l0["iid"]) if l0 != null else ""
	var err: String = await net.op(name, args)
	if net.sim == null:
		return err
	sim = net.sim
	sim.now = clock()
	for m: Dictionary in sim.st["mail"]:
		if not _mail_seen.has(int(m["id"])):
			_net_events.append({"e": "mail", "id": int(m["id"])})
	var sold: = 0
	var now_listed: = {}
	for l: Dictionary in sim.st["auction"]["list"]:
		now_listed[str(l["iid"])] = true

	var in_mail: = {}
	for m2: Dictionary in sim.st["mail"]:
		for mi: Variant in m2["items"]:
			if typeof(mi) == TYPE_DICTIONARY:
				in_mail[int(mi.get("id", -1))] = true
	for iid: String in _list_seen:
		if not now_listed.has(iid) and iid != withdrawn and not in_mail.has(int(_list_seen[iid])):
			sold += 1
	var fresh: = 0
	for r: Dictionary in sim.st["auction"]["recv"]:
		if not _recv_seen.has(str(r["iid"])):
			fresh += 1
	if sold > 0 or fresh > 0:
		_net_events.append({"e": "steam_sync", "sold": sold, "recv": fresh})
	return err


func upload(item_id: int) -> String:
	return await _order("auction_upload", {"id": item_id})


func withdraw(lid: int) -> String:
	return await _order("auction_withdraw", {"lid": lid})


func withdraw_received(iid: String) -> String:
	return await _order("auction_withdraw", {"iid": iid})


func sync() -> void :
	if net.market_on:
		await _order("steam_sync")


func claim(mail_id: int) -> String:
	return await _order("mail_claim", {"id": mail_id})


func claim_all() -> String:
	return await _order("mail_claim_all")


func take(mail_id: int, item_id: int, idx: int = -1) -> String:
	return await _order("mail_take", {"id": mail_id, "item": item_id, "idx": idx})


func withdraw_all() -> String:
	return await _order("auction_withdraw_all")



func th_view(f: Dictionary) -> Dictionary:
	var got: Dictionary = await net.trade_view(f)
	if got.is_empty():
		return {"ok": false, "rows": [], "total": 0, "page": 0, "pages": 1, "mine": [], "bids": [], "box": {"gold": 0, "stars": 0, "items": [], "log": []}}
	got["ok"] = true
	return got


func th_price(hk: String, cur: String) -> Dictionary:
	return await net.trade_price(hk, cur)


func th_list(item_id: int, price: int, cur: String, type: String = "fix", dur: int = 0, start: int = 0) -> String:
	return await _order("th_list", {"id": item_id, "price": price, "cur": cur, "type": type, "dur": dur, "start": start})


func th_bid(lid: int, amount: int) -> String:
	return await _order("th_bid", {"lid": lid, "amount": amount})


func th_cancel(lid: int) -> String:
	return await _order("th_cancel", {"lid": lid})


func th_buy(lid: int) -> String:
	return await _order("th_buy", {"lid": lid})


func th_collect() -> String:
	return await _order("th_collect")
