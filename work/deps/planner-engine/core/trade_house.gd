class_name TradeHouse
extends RefCounted
















var listings: Dictionary = {}
var boxes: Dictionary = {}
var pairs: Dictionary = {}
var sales: Array = []
const SALES_KEEP_S: = 8 * 86400
static var settle_s: int = Defs.TH_SETTLE_S
static var min_gold: int = Defs.TH_MIN_PRICE_GOLD
static var auctions_on: bool = false
var deferred: Dictionary = {}
var suspects: Array = []


var box_log: Array = []
var next_lid: = 1
var sold: Dictionary = {}
var hist: Dictionary = {}
const SOLD_KEEP: = 400
var log_keep: = 30



var dirty_l: = {}









var _meta: = {}
var _kind_cache: = {}



var _col_ok: = false
var _c_lid: = PackedInt64Array()
var _c_exp: = PackedInt64Array()
var _c_price: = PackedInt64Array()
var _c_cat: = PackedInt64Array()
var _c_flag: = PackedInt32Array()
var _c_txt: = PackedStringArray()
var _c_row: = {}
var _c_dead: = 0
var _cat_bit: = {}
var _col_gen: = 0
var _cnt: = {}
var _auc: = {}
var _bidx: = {}
var _cnt_n: = -1
var _ver: = 0
var _bcache: = {}
const BROWSE_CACHE_MS: = 4000
const BROWSE_CACHE_BIG_MS: = 15000
const BIG_HOUSE: = 30000


func _ttl() -> int:
	return BROWSE_CACHE_BIG_MS if listings.size() >= BIG_HOUSE else BROWSE_CACHE_MS
var _lj: = {}
var _bj: = {}
var _next_exp: = 0
var dirty_b: = {}
var dirty_h: = {}
var dirty_p: = {}
var dirty_s: = {}
var sales_new: Array = []
var full_needed: = false




static func durs(type: String) -> Array:
	return Defs.TH_AUC_DURS if type == "auc" else Defs.TH_FIX_DURS




static func list_fee(base: int, cur: String, type: String = "fix", dur: int = 0) -> int:
	var d: Array = durs(type)
	var bp: int = int(d[clampi(dur, 0, d.size() - 1)][1])
	var minimum: int = Defs.TH_LIST_MIN_STARS if cur == "stars" else Defs.TH_LIST_MIN_GOLD
	return maxi(minimum, int(ceil(float(base) * bp / 10000.0)))


static func dur_secs(type: String, dur: int) -> int:
	var d: Array = durs(type)
	return int(d[clampi(dur, 0, d.size() - 1)][0])



static func price_error(price: int, cur: String) -> String:

	if cur != "gold" and not (cur == "stars" and Defs.TH_STARS_ON):
		return "th_currency"
	if price < (Defs.TH_MIN_PRICE_STARS if cur == "stars" else min_gold):
		return "th_price_low"
	if price > (Defs.TH_MAX_PRICE_STARS if cur == "stars" else Defs.TH_MAX_PRICE_GOLD):
		return "th_price_high"
	return ""




static func offer_error(type: String, dur: int, price: int, start: int, cur: String) -> String:
	if type != "fix" and (type != "auc" or not auctions_on):
		return "th_type"
	if dur < 0 or dur >= durs(type).size():
		return "th_dur"
	if type == "fix":
		return price_error(price, cur)
	var e: String = price_error(start, cur)
	if e != "":
		return e
	if price != 0:
		if price <= start:
			return "th_buyout_low"
		return price_error(price, cur)
	return ""



static func min_bid(l: Dictionary) -> int:
	var bid: int = int(l.get("bid", 0))
	if bid <= 0:
		return int(l.get("start", 0))
	return bid + maxi(1, int(ceil(float(bid) * Defs.TH_BID_STEP_BP / 10000.0)))



static func hist_key(it: Dictionary) -> String:
	if Items.is_sigil(it):
		return "sigil:" + str(it.get("sig", ""))
	if Items.is_pouch(it):
		return "pouch:" + str(it.get("pouch", ""))
	if Items.is_res(it):
		return "res:%s:%s:%d" % [str(it.get("res", "")), str(it.get("rid", "")), int(it.get("d", 0))]
	if Items.is_minion(it) or Items.is_bless(it):
		return "%s:%d" % [str(it.get("base", "")), int(it.get("rar", 0))]
	if Items.is_stone(it):
		return "%s:%d:%d" % [str(it.get("base", "")), int(it.get("gl", 1)) / 5, 1 if int(it.get("gq", 0)) > 0 else 0]


	return "%s:%d:%s:%d:%d:%d" % [str(it.get("base", "")), int(it.get("rar", 0)), str(it.get("uq", it.get("kon", ""))), Items.item_level(it) / 10, 
		int(it.get("up", 0)), 1 if it.get("ancient", false) else 0]



static func median(vals: Array) -> int:
	if vals.is_empty():
		return 0
	var v: Array = vals.duplicate()
	v.sort()
	var m: int = v.size() / 2
	return int(v[m]) if v.size() % 2 == 1 else (int(v[m - 1]) + int(v[m])) / 2




func count_of(sid: String) -> int:
	_cnt_check()
	return (_cnt.get(sid, {}) as Dictionary).size()


func _bid_unlink(bidder: String, lid: int) -> void :
	if bidder != "" and _bidx.has(bidder):
		(_bidx[bidder] as Dictionary).erase(lid)
		if (_bidx[bidder] as Dictionary).is_empty():
			_bidx.erase(bidder)


func _cnt_check() -> void :
	if _cnt_n == listings.size():
		return
	_cnt = {}
	_auc = {}
	_bidx = {}
	for lid: int in listings:
		var l: Dictionary = listings[lid]
		var s0: String = str(l["sid"])
		if not _cnt.has(s0):
			_cnt[s0] = {}
		_cnt[s0][lid] = true
		if str(l.get("type", "fix")) == "auc":
			_auc[lid] = true
		var bd: String = str(l.get("bidder", ""))
		if bd != "":
			if not _bidx.has(bd):
				_bidx[bd] = {}
			_bidx[bd][lid] = true
	_cnt_n = listings.size()



func drop_listing(lid: int) -> void :
	var l: Variant = listings.get(lid)
	if l == null:
		return
	listings.erase(lid)
	dirty_l[lid] = true
	_lj.erase(lid)
	if _col_ok:
		var r: Variant = _c_row.get(lid)
		if r == null:
			_col_ok = false
		else:
			_c_lid[int(r)] = -1
			_c_row.erase(lid)
			_c_dead += 1
	_meta.erase(lid)
	_ver += 1
	if _cnt_n >= 0 and _cnt_n == listings.size() + 1:
		var s0: String = str(l["sid"])
		if _cnt.has(s0):
			(_cnt[s0] as Dictionary).erase(lid)
			if (_cnt[s0] as Dictionary).is_empty():
				_cnt.erase(s0)
		_auc.erase(lid)
		_bid_unlink(str(l.get("bidder", "")), lid)
		_cnt_n = listings.size()



func add(sid: String, sname: String, item: Dictionary, price: int, cur: String, now: int, type: String = "fix", dur: int = 0, start: int = 0) -> int:
	var lid: int = next_lid
	next_lid += 1
	_cnt_check()
	listings[lid] = {"lid": lid, "sid": sid, "sname": sname, "item": item.duplicate(true), "price": price, "cur": cur, "at": now, 
		"exp": now + dur_secs(type, dur), "type": type, "start": start, "bid": 0, "bidder": "", "bname": "", "bat": 0, "bids": 0}
	dirty_l[lid] = true
	if not _cnt.has(sid):
		_cnt[sid] = {}
	_cnt[sid][lid] = true
	if type == "auc":
		_auc[lid] = true
	_cnt_n = listings.size()
	_ver += 1
	if _col_ok:
		_col_add(lid, listings[lid])
	var ex: int = int(listings[lid]["exp"])
	if _next_exp == 0 or ex < _next_exp:
		_next_exp = ex
	return lid



func box(sid: String) -> Dictionary:
	dirty_b[sid] = true
	if not boxes.has(sid):
		boxes[sid] = {"gold": 0, "stars": 0, "items": [], "log": [], "held": []}
	if not boxes[sid].has("held"):
		boxes[sid]["held"] = []
	return boxes[sid]



static func access_error(sim: Sim) -> String:
	if sim == null:
		return "no_item"
	if int(sim.st["hero"]["lvl"]) < Defs.TH_MIN_LEVEL:
		return "th_level"
	return ""






func suspect(seller: String, buyer: String, hk: String, cur: String, amount: int, now: int) -> String:
	var vals: Array = []
	for e: Variant in hist.get(hk, []):
		if typeof(e) == TYPE_ARRAY and e.size() >= 3 and str(e[2]) == cur and int(e[0]) >= now - 7 * 86400:
			vals.append(int(e[1]))
	var n: int = vals.size()
	if n >= Defs.TH_ODD_MIN_N and amount >= median(vals) * Defs.TH_ODD_X and amount >= (Defs.TH_LIST_MIN_STARS * 50 if cur == "stars" else 100000):
		return "odd"
	if n >= Defs.TH_ODD_MIN_N and amount * Defs.TH_ODD_X <= median(vals) and median(vals) >= (50 if cur == "stars" else 100000):
		return "cheap"
	if n < Defs.TH_ODD_MIN_N and amount >= (Defs.TH_BIG_STARS if cur == "stars" else Defs.TH_BIG_GOLD):
		return "big"


	return ""


static func pair_key(a: String, b: String) -> String:
	return (a + "|" + b) if a < b else (b + "|" + a)


func _note_pair(seller: String, buyer: String, now: int) -> void :
	var k: String = pair_key(seller, buyer)
	var keep: Array = []
	for t: Variant in pairs.get(k, []):
		if int(t) >= now - 7 * 86400:
			keep.append(int(t))
	keep.append(now)
	pairs[k] = keep
	dirty_p[k] = true



func _prune(now: int) -> void :
	var keep: Array = []
	for sa: Dictionary in sales:
		if int(sa["at"]) >= now - SALES_KEEP_S:
			keep.append(sa)
	sales = keep
	if not pairs.is_empty():
		pairs = {}
		dirty_p = {}
		full_needed = true
	for sid: String in sold.keys():
		var sl: Array = sold[sid].filter( func(e: Variant) -> bool: return typeof(e) == TYPE_ARRAY and int(e[1]) >= now - SALES_KEEP_S)
		if sl.is_empty():
			sold.erase(sid)
		else:
			sold[sid] = sl

	for sid2: String in boxes.keys():
		var b: Dictionary = boxes[sid2]
		if int(b["gold"]) == 0 and int(b["stars"]) == 0 and b["items"].is_empty() and b.get("held", []).is_empty() and b["log"].is_empty()\
		and int(b.get("owe", {}).get("gold", 0)) == 0 and int(b.get("owe", {}).get("stars", 0)) == 0:
			boxes.erase(sid2)



func release(now: int) -> Array:
	var out: Array = []
	for sid: String in boxes:
		var b: Dictionary = boxes[sid]
		if not b.has("held"):
			b["held"] = []
		var keep: Array = []
		for h: Dictionary in b["held"]:


			if int(h["until"]) > now + Defs.TH_HOLD_S:
				h["until"] = now + Defs.TH_HOLD_S

			if int(h["until"]) <= now or str(h.get("why", "")) == "pair":
				_credit(sid, str(h["cur"]), int(h["n"]))
				_note(sid, {"k": "released", "name": "", "price": int(h["n"]), "cur": str(h["cur"]), "at": now})
				if not sid in out:
					out.append(sid)
			else:
				keep.append(h)
		b["held"] = keep
	return out





func release_all_held() -> Array:
	var n: = 0
	var g: = 0
	var st: = 0
	for sid: String in boxes.keys():
		var b: Dictionary = boxes[sid]
		if b.get("held", []).is_empty():
			continue
		box(sid)
		n += 1
		for h: Dictionary in b["held"]:
			h["until"] = 0
			if str(h["cur"]) == "stars":
				st += int(h["n"])
			else:
				g += int(h["n"])
	return [n, g, st]



func box_view(sid: String) -> Dictionary:
	if boxes.has(sid):
		if not boxes[sid].has("held"):
			boxes[sid]["held"] = []
		return boxes[sid]
	return {"gold": 0, "stars": 0, "items": [], "log": [], "held": []}



func held_of(sid: String) -> Dictionary:
	var out: = {"gold": 0, "stars": 0, "until": 0}
	for h: Dictionary in box_view(sid)["held"]:
		out[str(h["cur"])] = int(out[str(h["cur"])]) + int(h["n"])
		out["until"] = int(h["until"]) if int(out["until"]) == 0 else mini(int(out["until"]), int(h["until"]))
	return out



func drain_suspects() -> Array:
	var out: Array = suspects
	suspects = []
	return out


func _note(sid: String, e: Dictionary) -> void :
	var b: Dictionary = box(sid)
	b["log"].push_front(e)
	while b["log"].size() > log_keep:
		b["log"].pop_back()


func _credit(sid: String, cur: String, n: int) -> void :
	var b: Dictionary = box(sid)

	var owe: Dictionary = b.get("owe", {})
	var o: int = int(owe.get(cur, 0))
	if o > 0:
		var pay: int = mini(o, n)
		owe[cur] = o - pay
		b["owe"] = owe
		n -= pay
		if pay > 0:
			_note(sid, {"k": "owe_paid", "name": "", "price": pay, "cur": cur, "at": 0})
	b[cur] = int(b[cur]) + n




func _debit(sid: String, cur: String, n: int) -> int:
	var b: Dictionary = box(sid)
	var keep: Array = []
	for h: Dictionary in b["held"]:
		if n > 0 and str(h["cur"]) == cur:
			var take_h: int = mini(n, int(h["n"]))
			h["n"] = int(h["n"]) - take_h
			n -= take_h
		if int(h["n"]) > 0:
			keep.append(h)
	b["held"] = keep
	var have: int = int(b[cur])
	var take_b: int = mini(n, have)
	b[cur] = have - take_b
	n -= take_b
	if n > 0:
		var owe: Dictionary = b.get("owe", {})
		owe[cur] = int(owe.get(cur, 0)) + n
		b["owe"] = owe
	return n



func settle_owe(sid: String, cur: String, n: int) -> void :
	var owe: Dictionary = box(sid).get("owe", {})
	owe[cur] = maxi(0, int(owe.get(cur, 0)) - n)
	box(sid)["owe"] = owe








func has_trades_since(sid: String, since: int) -> bool:
	return sales.any( func(sa: Dictionary) -> bool: return not sa.get("done", false) and int(sa["at"]) >= since and (str(sa["buyer"]) == sid or str(sa["seller"]) == sid))


func defer_recall(buyer: String, list: Array, from: String) -> void :
	full_needed = true
	if not deferred.has(buyer):
		deferred[buyer] = []
	deferred[buyer].append({"sales": list, "from": from})


func buys_since(sid: String, since: int) -> Array:
	return sales.filter( func(sa: Dictionary) -> bool: return not sa.get("done", false) and str(sa["buyer"]) == sid and int(sa["at"]) >= since)


func undo_buy(sa: Dictionary, found: bool, now: int) -> int:
	sa["done"] = true
	full_needed = true
	var seller: String = str(sa["seller"])



	var short: int = _debit(seller, str(sa["cur"]), int(sa["amount"])) if found else 0
	var back: Dictionary = sa["item"].duplicate(true)
	back.erase("tid")
	back.erase("tl")
	if found:
		box(seller)["items"].append(back)
		blog(seller, "in_reversed", [back])
	_note(seller, {"k": "reversed" if found else "reversed_lost", "name": _iname(back), "price": int(sa["amount"]), "cur": str(sa["cur"]), "at": now})
	suspects.append({"seller": seller, "buyer": str(sa["buyer"]), "why": "reversed" if found else "reversed_lost", "price": int(sa["amount"]), "cur": str(sa["cur"]), 
		"hk": hist_key(back), "lid": int(sa["lid"]), "at": now})
	return short






func undo_sales(sid: String, since: int, now: int) -> Dictionary:
	var out: = {}
	for sa: Dictionary in sales:
		if sa.get("done", false) or str(sa["seller"]) != sid or int(sa["at"]) < since:
			continue
		sa["done"] = true
		full_needed = true
		var tid: int = int(sa["lid"])
		if not drop_tids({tid: true}, now).is_empty():
			recall_done(sa, now)
			continue
		var buyer: String = str(sa["buyer"])
		if not out.has(buyer):
			out[buyer] = []
		out[buyer].append(sa)
	return out



func recall_done(sa: Dictionary, now: int) -> void :
	_credit(str(sa["buyer"]), str(sa["cur"]), int(sa["amount"]))
	_note(str(sa["buyer"]), {"k": "recalled", "name": _iname(sa["item"]), "price": int(sa["amount"]), "cur": str(sa["cur"]), "at": now})



func drop_tids(tids: Dictionary, now: int) -> Dictionary:
	var found: = {}
	for sid: String in boxes:
		var b: Dictionary = boxes[sid]
		var keep: Array = []
		for it: Variant in b.get("items", []):
			if typeof(it) == TYPE_DICTIONARY and tids.has(int(it.get("tid", -1))):
				found[int(it["tid"])] = true
				blog(sid, "out_recalled", [it])
			else:
				keep.append(it)
		if keep.size() != b.get("items", []).size():
			dirty_b[sid] = true
		b["items"] = keep
	for lid: int in listings.keys():
		var l: Dictionary = listings[lid]
		if tids.has(int(l["item"].get("tid", -1))):
			found[int(l["item"]["tid"])] = true
			_refund(l, now, "refund")
			drop_listing(lid)
	return found



func _refund(l: Dictionary, now: int, why: String = "outbid") -> void :
	if str(l.get("bidder", "")) == "" or int(l.get("bid", 0)) <= 0:
		return
	_credit(str(l["bidder"]), str(l["cur"]), int(l["bid"]))
	_bid_unlink(str(l["bidder"]), int(l["lid"]))
	_note(str(l["bidder"]), {"k": why, "name": _iname(l["item"]), "price": int(l["bid"]), "cur": str(l["cur"]), "at": now})
	dirty_l[int(l["lid"])] = true
	l["bid"] = 0
	l["bidder"] = ""
	l["bname"] = ""
	_touch(int(l["lid"]))



func cancel(sid: String, lid: int, now: int) -> String:
	if not listings.has(lid):
		return "th_gone"
	var l: Dictionary = listings[lid]
	if str(l["sid"]) != sid:
		return "th_not_yours"
	if str(l.get("bidder", "")) != "":
		return "th_has_bids"
	drop_listing(lid)
	box(sid)["items"].append(l["item"])
	blog(sid, "in_cancel", [l["item"]])
	_note(sid, {"k": "cancel", "name": _iname(l["item"]), "at": now})
	return ""




func buy_check(buyer: String, lid: int, now: int) -> Dictionary:
	if not listings.has(lid):
		return {"err": "th_gone"}
	var l: Dictionary = listings[lid]
	if str(l["sid"]) == buyer:
		return {"err": "th_own"}
	if int(l["exp"]) <= now:
		return {"err": "th_gone"}
	if int(l["price"]) <= 0:
		return {"err": "th_no_buyout"}
	return {"err": "", "price": int(l["price"]), "cur": str(l["cur"])}


func buy_finish(buyer: String, lid: int, now: int, bname: String = "") -> Dictionary:
	var l: Dictionary = listings[lid]
	_refund(l, now, "outbid")
	_settle(l, buyer, int(l["price"]), now)
	return l



func bid_check(sid: String, lid: int, amount: int, now: int) -> Dictionary:
	if not listings.has(lid):
		return {"err": "th_gone"}
	var l: Dictionary = listings[lid]
	if str(l.get("type", "fix")) != "auc" or not auctions_on:
		return {"err": "th_not_auction"}
	if str(l["sid"]) == sid:
		return {"err": "th_own"}
	if int(l["exp"]) <= now:
		return {"err": "th_gone"}
	if str(l.get("bidder", "")) == sid:
		return {"err": "th_bid_top"}
	if amount < min_bid(l):
		return {"err": "th_bid_low"}
	if int(l["price"]) > 0 and amount >= int(l["price"]):
		return {"err": "th_bid_buyout"}
	var e: String = price_error(amount, str(l["cur"]))
	if e != "":
		return {"err": e}
	return {"err": "", "pay": amount, "cur": str(l["cur"])}


func bid_finish(sid: String, bname: String, lid: int, amount: int, now: int) -> void :
	var l: Dictionary = listings[lid]
	_refund(l, now, "outbid")
	dirty_l[lid] = true
	l["bid"] = amount
	_bid_unlink(str(l.get("bidder", "")), lid)
	l["bidder"] = sid
	if _cnt_n == listings.size():
		if not _bidx.has(sid):
			_bidx[sid] = {}
		_bidx[sid][lid] = true
	l["bname"] = bname
	l["bat"] = now
	_ver += 1
	l["bids"] = int(l.get("bids", 0)) + 1
	if int(l["exp"]) - now < Defs.TH_SNIPE_S:
		l["exp"] = now + Defs.TH_SNIPE_S
	_touch(lid)
	_note(sid, {"k": "bid", "name": _iname(l["item"]), "price": amount, "cur": str(l["cur"]), "at": now})



func _settle(l: Dictionary, buyer: String, amount: int, now: int) -> void :
	drop_listing(int(l["lid"]))
	var item: Dictionary = l["item"].duplicate(true)
	item["tl"] = now + Defs.TH_RELIST_S
	item["tid"] = int(l["lid"])
	box(buyer)["items"].append(item)
	blog(buyer, "in_bought", [item])
	sales.append({"lid": int(l["lid"]), "seller": str(l["sid"]), "buyer": buyer, "amount": amount, "cur": str(l["cur"]), "at": now, "item": item.duplicate(true), "done": false})
	sales_new.append(sales[-1])

	var seller: String = str(l["sid"])
	if not sold.has(seller):
		sold[seller] = []
	sold[seller].append([int(l["item"].get("id", -1)), now])
	dirty_s[seller] = true
	while sold[seller].size() > SOLD_KEEP:
		sold[seller].pop_front()
	var hk: String = hist_key(item)
	var cur: String = str(l["cur"])
	var why: String = suspect(seller, buyer, hk, cur, amount, now)


	if why != "":
		suspects.append({"seller": seller, "buyer": buyer, "why": why, "price": amount, "cur": cur, "hk": hk, "lid": int(l["lid"]), "at": now})
		why = ""
	if why != "":


		box(seller)["held"].append({"cur": cur, "n": amount, "until": now + Defs.TH_HOLD_S, "why": why})
		suspects.append({"seller": seller, "buyer": buyer, "why": why, "price": amount, "cur": cur, "hk": hk, "lid": int(l["lid"]), "at": now})
	else:


		if settle_s > 0:
			box(seller)["held"].append({"cur": cur, "n": amount, "until": now + settle_s, "why": "settle"})
		else:
			_credit(seller, cur, amount)
		if not hist.has(hk):
			hist[hk] = []
		hist[hk].append([now, amount, cur])
		dirty_h[hk] = true
		while hist[hk].size() > Defs.TH_HIST_KEEP:
			hist[hk].pop_front()
	var auc: bool = str(l.get("type", "fix")) == "auc"
	_note(seller, {"k": "held" if why != "" else "sold", "name": _iname(item), "price": amount, "got": amount, "cur": str(l["cur"]), "at": now, "auc": auc, "item": item})
	_note(buyer, {"k": "won" if auc and amount != int(l["price"]) else "bought", "name": _iname(item), "price": amount, "cur": str(l["cur"]), "at": now})




func expire(now: int) -> Array:
	var out: Array = release(now)
	_prune(now)
	if _next_exp > now:
		return out
	var nx: = 0
	for l0: Dictionary in listings.values():
		var e0: int = int(l0["exp"])
		if e0 > now and (nx == 0 or e0 < nx):
			nx = e0
	_next_exp = nx
	for lid: int in listings.keys():
		var l: Dictionary = listings[lid]
		if int(l["exp"]) > now:
			continue
		var seller: String = str(l["sid"])
		if str(l.get("bidder", "")) != "" and int(l.get("bid", 0)) > 0:
			var winner: String = str(l["bidder"])
			_settle(l, winner, int(l["bid"]), now)
			if not winner in out:
				out.append(winner)
		else:
			drop_listing(lid)
			box(seller)["items"].append(l["item"])
			blog(seller, "in_expired", [l["item"]])
			_note(seller, {"k": "expired", "name": _iname(l["item"]), "at": now})
		if not seller in out:
			out.append(seller)
	return out




func drop_seller(sid: String, now: int = 0, since: int = 0) -> Array:



	var out: Array = []
	for lid: int in listings.keys():
		var l: Dictionary = listings[lid]
		if str(l["sid"]) == sid and int(l.get("at", 0)) >= since:
			_refund(l, now, "refund")
			drop_listing(lid)
			out.append(l["item"])
	return out




func drop_bidder(sid: String, since: int) -> int:
	var n: = 0
	for l: Dictionary in listings.values():
		if str(l.get("bidder", "")) == sid and int(l.get("bat", 0)) >= since:
			dirty_l[int(l["lid"])] = true
			_bid_unlink(sid, int(l["lid"]))
			l["bid"] = 0
			l["bidder"] = ""
			l["bname"] = ""
			_touch(int(l["lid"]))
			n += 1
	return n




func clear_box(sid: String) -> bool:
	if not boxes.has(sid):
		return false
	dirty_b[sid] = true
	var b: Dictionary = boxes[sid]
	blog(sid, "out_rollback", b["items"])
	var had: bool = int(b["gold"]) > 0 or int(b["stars"]) > 0 or not b["items"].is_empty()
	had = had or not b.get("held", []).is_empty()
	b["gold"] = 0
	b["stars"] = 0
	b["items"] = []
	b["held"] = []
	return had



func blog(sid: String, what: String, items: Array) -> void :
	if items.is_empty():
		return
	var names: Array = []
	for it: Variant in items.slice(0, 12):
		if typeof(it) == TYPE_DICTIONARY:
			names.append(_iname(it))
	box_log.append({"sid": sid, "what": what, "names": names, "n": items.size()})
	if box_log.size() > 5000:
		box_log = box_log.slice(box_log.size() - 2500)


func take(sid: String, n_items: int) -> void :
	var b: Dictionary = box(sid)
	blog(sid, "out_collect", b["items"].slice(0, mini(n_items, b["items"].size())))
	b["gold"] = 0
	b["stars"] = 0
	b["items"] = b["items"].slice(mini(n_items, b["items"].size()))





static func shown_price(l: Dictionary) -> int:
	return min_bid(l) if str(l.get("type", "fix")) == "auc" else int(l["price"])




func browse(f: Dictionary, now: int, per_page: int = 54, viewer: String = "") -> Dictionary:
	var q: String = str(f.get("q", "")).to_lower().strip_edges()
	var slot: String = str(f.get("slot", ""))
	var rar: int = int(f.get("rar", -1))
	var cur: String = str(f.get("cur", ""))
	var type: String = str(f.get("type", ""))
	var sort: String = str(f.get("sort", "new"))

	var il_sort: String = sort if sort in ["il_hi", "il_lo"] else ""
	if not sort in ["cheap", "dear", "end"]:
		sort = "new"
	var key: String = "%s|%s|%d|%s|%s|%s" % [q, slot, rar, cur, type, sort]

	var sf: Array = stat_filters(f)
	var up_min: int = clampi(int(f.get("up", 0)), 0, Defs.MAX_UPGRADE)

	var xf: Dictionary = more_filters(f)
	var fkey: String = "" if sf.is_empty() and up_min == 0 and xf.is_empty() and il_sort == ""\
	else "|%s|%d|%s|%s" % [str(sf), up_min, str(xf), il_sort]
	var t_ms: int = Time.get_ticks_msec()
	var hit: Variant = _bcache.get(key)
	var lids: PackedInt64Array


	if hit != null and t_ms - int(hit["t"]) < _ttl() and absi(now - int(hit["now"])) * 1000 < _ttl():
		lids = hit["lids"]
	else:
		lids = _browse_lids(q, slot, rar, cur, type, sort, now)
		if _bcache.size() > 300:
			_bcache = {}
		_bcache[key] = {"t": Time.get_ticks_msec(), "now": now, "lids": lids}
	if fkey != "":
		var fhit: Variant = _bcache.get(key + fkey)
		if fhit != null and t_ms - int(fhit["t"]) < _ttl() and absi(now - int(fhit["now"])) * 1000 < _ttl():
			lids = fhit["lids"]
		else:
			var keep: = PackedInt64Array()
			var ilk: Array = []
			for lid0: int in lids:
				var l0: Variant = listings.get(lid0)
				if l0 != null and filters_ok(l0["item"], sf, up_min, xf) and price_ok(l0, xf):
					keep.append(lid0)
					if il_sort != "":
						ilk.append([Items.item_level(l0["item"]) if l0["item"].has("slot") else 0, lid0])
			if il_sort != "":

				var hi: bool = il_sort == "il_hi"
				ilk.sort_custom( func(x: Array, y: Array) -> bool:
					if int(x[0]) != int(y[0]):
						return int(x[0]) > int(y[0]) if hi else int(x[0]) < int(y[0])
					return int(x[1]) > int(y[1]))
				keep = PackedInt64Array()
				for e: Array in ilk:
					keep.append(int(e[1]))
			lids = keep
			_bcache[key + fkey] = {"t": Time.get_ticks_msec(), "now": now, "lids": lids}
	var pages: int = maxi(1, (lids.size() + per_page - 1) / per_page)
	var page: int = clampi(int(f.get("page", 0)), 0, pages - 1)
	var rows: Array = []
	for lid: int in lids.slice(page * per_page, page * per_page + per_page):
		var l: Variant = listings.get(lid)
		if l != null:
			rows.append(public_row(l, now, viewer))
	return {"rows": rows, "total": lids.size(), "page": page, "pages": pages}




static func stat_filters(f: Dictionary) -> Array:
	var out: Array = []
	for n in [1, 2, 3, 4]:
		var k: String = str(f.get("s%d" % n, "")).strip_edges()
		if k == "" or not (k in L.ITEM_LINE_ORDER):
			continue
		out.append([k, clampi(int(f.get("t%d" % n, -1)), -1, ForgeData.TIERS)])
	return out


static func stat_ok(it: Dictionary, key: String, tier: int) -> bool:
	if not it.get("stats", {}).has(key):
		return false
	if tier < 0:
		return true
	if Items.is_greater(it, key):
		return true
	if tier == 0:
		return false
	var tr: Dictionary = it.get("tr", {})
	return tr.has(key) and int(tr[key]) <= tier


const IL_MAX: = 4000
const MORE_FLAGS: Array[String] = ["sh", "t0", "sig", "aby"]





static func more_filters(f: Dictionary) -> Dictionary:
	var out: = {}
	var il0: int = clampi(_n(f, "il0"), 0, IL_MAX)
	var il1: int = clampi(_n(f, "il1"), 0, IL_MAX)
	if il0 > 0:
		out["il0"] = il0
	if il1 > 0:
		out["il1"] = il1
	var wt: String = str(f.get("wt", ""))
	if wt in Defs.WEAPON_TYPES:
		out["wt"] = wt
	var p0: int = clampi(_n(f, "p0"), 0, 2000000000)
	var p1: int = clampi(_n(f, "p1"), 0, 2000000000)
	if p0 > 0:
		out["p0"] = p0
	if p1 > 0:
		out["p1"] = p1
	var sn: int = clampi(_n(f, "sn"), 0, 4)
	if sn > 0:
		out["sn"] = sn
	var fl: Array = []
	for w: String in str(f.get("fl", "")).split(",", false):
		if w in MORE_FLAGS and not w in fl:
			fl.append(w)
	if not fl.is_empty():
		fl.sort()
		out["fl"] = fl
	var soc: int = clampi(_n(f, "soc"), 0, 6)
	if soc > 0:
		out["soc"] = soc
	return out



static func copy_more(f: Dictionary, body: Dictionary) -> void :
	for n in [3, 4]:
		var sk: Variant = body.get("s%d" % n, "")
		f["s%d" % n] = str(sk).substr(0, 24) if typeof(sk) == TYPE_STRING else ""
		f["t%d" % n] = _n(body, "t%d" % n) if body.has("t%d" % n) else -1
	for k: String in ["il0", "il1", "p0", "p1", "sn", "soc"]:
		f[k] = _n(body, k)
	for k2: String in ["wt", "fl"]:
		var v: Variant = body.get(k2, "")
		f[k2] = str(v).substr(0, 24) if typeof(v) == TYPE_STRING else ""


static func _n(f: Dictionary, k: String) -> int:
	var v: Variant = f.get(k, 0)
	if typeof(v) == TYPE_INT or typeof(v) == TYPE_FLOAT:
		return int(v)
	if typeof(v) == TYPE_STRING and str(v).is_valid_int():
		return int(str(v))
	return 0



static func price_ok(l: Dictionary, xf: Dictionary) -> bool:
	if not xf.has("p0") and not xf.has("p1"):
		return true
	var pr: int = shown_price(l)
	return pr >= int(xf.get("p0", 0)) and ( not xf.has("p1") or pr <= int(xf["p1"]))


static func filters_ok(it: Dictionary, sf: Array, up_min: int, xf: Dictionary = {}) -> bool:
	if up_min > 0 and int(it.get("up", 0)) < up_min:
		return false
	var gear: bool = it.has("slot") and Defs.ITEM_POOLS.has(str(it.get("slot", "")).trim_suffix("2"))
	if not xf.is_empty():
		var needs_gear: bool = xf.has("il0") or xf.has("il1") or xf.has("wt") or xf.has("fl") or xf.has("soc")
		if needs_gear and not gear:
			return false
		if xf.has("il0") or xf.has("il1"):
			var il: int = Items.item_level(it)
			if il < int(xf.get("il0", 0)) or (xf.has("il1") and il > int(xf["il1"])):
				return false
		if xf.has("wt") and str(it.get("wtype", "")) != str(xf["wt"]):
			return false
		for w: String in xf.get("fl", []):
			match w:
				"sh":
					if not ForgeData.is_shiny(it):
						return false
				"t0":
					if Items.greater_count(it) <= 0:
						return false
				"sig":
					if Items.bound_sigil(it) == "":
						return false
				"aby":
					if not it.get("aby", false):
						return false
		if xf.has("soc") and Items.sockets(it).size() < int(xf["soc"]):
			return false
	if sf.is_empty():
		return true

	var need: int = sf.size() if int(xf.get("sn", 0)) <= 0 else mini(int(xf["sn"]), sf.size())
	var hits: = 0
	for e: Array in sf:
		if stat_ok(it, str(e[0]), int(e[1])):
			hits += 1
	return hits >= need



func _meta_of(lid: int, l: Dictionary) -> Array:
	var m: Variant = _meta.get(lid)
	if m != null:
		return m
	var it: Dictionary = l["item"]
	var kk: String = kind_of(it) + ("|p" if Items.is_pouch(it) else "") + ("|m" if Items.is_res(it) and str(it.get("res", "")) == "mat" else "")\
	+ ("|s" if Items.is_support(it) else "")
	var kc: Variant = _kind_cache.get(kk)
	if kc == null:
		var cats: = "|" + kind_of(it) + "|"
		for c: String in ["weapon", "armor", "jewelry", "sigil", "pet", "pouch", "rune", "gem", "mat", "key", "stone", "support", "currency"]:
			if kind_match(it, c):
				cats += c + "|"
		kc = [cats, L.in_all_langs( func() -> String: return TradeHouse.cat_words(it))]
		_kind_cache[kk] = kc


	var st: String = (TradeHouse.search_text(it) + " " + str(l["sname"]) + " " + str(kc[1]) + " " + str(kc[0]).replace("|", " #")).to_lower()
	var arr: Array = [st, kc[0], int(it.get("rar", 0))]
	_meta[lid] = arr
	return arr



func warm() -> void :
	_col_ensure()
	to_json_fast()


func _cat_mask(cats: String) -> int:
	var mask: = 0
	for c: String in cats.split("|", false):
		if not _cat_bit.has(c):
			if _cat_bit.size() >= 62:
				continue
			_cat_bit[c] = _cat_bit.size()
		mask |= 1 << int(_cat_bit[c])
	return mask


func _col_add(lid: int, l: Dictionary) -> void :
	var m: Array = _meta_of(lid, l)

	var v_exp: int = int(l.get("exp", 0))
	var v_price: int = shown_price(l)
	var v_cat: int = _cat_mask(m[1])
	var v_flag: int = (1 if str(l.get("cur", "")) == "stars" else 0) | (2 if str(l.get("type", "fix")) == "auc" else 0) | (clampi(int(m[2]), 0, 255) << 2)
	_c_row[lid] = _c_lid.size()
	_c_lid.append(lid)
	_c_exp.append(v_exp)
	_c_price.append(v_price)
	_c_cat.append(v_cat)
	_c_flag.append(v_flag)
	_c_txt.append(m[0])



func _touch(lid: int) -> void :
	if not _col_ok or not listings.has(lid):
		return
	var r: Variant = _c_row.get(lid)
	if r == null:
		_col_ok = false
		return
	_c_exp[int(r)] = int(listings[lid]["exp"])
	_c_price[int(r)] = shown_price(listings[lid])


func _col_ensure() -> void :


	var aligned: bool = _c_exp.size() == _c_lid.size() and _c_price.size() == _c_lid.size() and _c_cat.size() == _c_lid.size()\
	and _c_flag.size() == _c_lid.size() and _c_txt.size() == _c_lid.size()
	if _col_ok and aligned and _c_row.size() == listings.size() and _c_dead * 3 < _c_lid.size() + 3000:
		return
	_c_lid = PackedInt64Array()
	_c_exp = PackedInt64Array()
	_c_price = PackedInt64Array()
	_c_cat = PackedInt64Array()
	_c_flag = PackedInt32Array()
	_c_txt = PackedStringArray()
	_c_row = {}
	_c_dead = 0
	var ks: Array = listings.keys()
	ks.sort()
	for lid: int in ks:
		_col_add(lid, listings[lid])
	_col_ok = true
	_col_gen += 1


func _browse_lids(q: String, slot: String, rar: int, cur: String, type: String, sort: String, now: int) -> PackedInt64Array:
	if _meta.size() > listings.size() * 2 + 1000:
		var keep: = {}
		for k: int in listings:
			if _meta.has(k):
				keep[k] = _meta[k]
		_meta = keep
	_col_ensure()
	var need_mask: = 0
	if slot != "":
		if not _cat_bit.has(slot):
			return PackedInt64Array()
		need_mask = 1 << int(_cat_bit[slot])
	var fmask: = 0
	var fval: = 0
	if cur != "":
		fmask |= 1
		fval |= 1 if cur == "stars" else 0
		if cur != "stars" and cur != "gold":
			return PackedInt64Array()
	if type != "":
		fmask |= 2
		fval |= 2 if type == "auc" else 0
		if type != "auc" and type != "fix":
			return PackedInt64Array()
	var n: int = _c_lid.size()
	var lid_c: PackedInt64Array = _c_lid
	var exp_c: PackedInt64Array = _c_exp
	var flag_c: PackedInt32Array = _c_flag
	var cat_c: PackedInt64Array = _c_cat
	var txt_c: PackedStringArray = _c_txt
	var hits: = PackedInt64Array()
	if q != "" and not q.contains("\n"):
		return _text_hits(q, need_mask, fmask, fval, rar, sort, now)


	var sub: Dictionary = _sub(sort, slot, need_mask, now)
	if fmask == 0 and rar < 0:
		return sub["lids"]
	if bool(sub["ok_g"]):
		return _from_groups(sub, fmask, fval, rar)
	var src: PackedInt32Array = sub["rows"]
	var m: int = src.size()
	for k: int in m:
		var i2: int = src[k]
		if i2 >= n:
			continue
		if lid_c[i2] >= 0 and exp_c[i2] > now and (flag_c[i2] & fmask) == fval and (rar < 0 or (flag_c[i2] >> 2) == rar):
			hits.append(lid_c[i2])
	return hits


func _from_groups(sub: Dictionary, fmask: int, fval: int, rar: int) -> PackedInt64Array:
	var grp: PackedInt64Array = sub["grp"]
	var parts: Array = []
	for fl: int in sub["ranges"]:
		if (fl & fmask) == fval and (rar < 0 or (fl >> 2) == rar):
			parts.append(sub["ranges"][fl])
	var out: = PackedInt64Array()
	const LOW: = 2147483647
	if parts.size() == 1:
		var a: int = parts[0][0]
		var b: int = parts[0][1]
		out.resize(b - a)
		for k: int in b - a:
			out[k] = grp[a + k] & LOW
		return out
	var keys: = PackedInt64Array()
	for pr: Array in parts:
		keys.append_array(grp.slice(int(pr[0]), int(pr[1])))
	const POSLID: = (1 << 52) - 1
	var m: int = keys.size()
	for k2: int in m:
		keys[k2] = keys[k2] & POSLID
	keys.sort()
	out.resize(m)
	for k3: int in m:
		out[k3] = keys[k3] & LOW
	return out




var _tx: = {}


func _text_hits(q: String, need_mask: int, fmask: int, fval: int, rar: int, sort: String, now: int) -> PackedInt64Array:

	var words: PackedStringArray = q.split(" ", false)
	for wi0 in words.size():
		if _TAGS.has(words[wi0]):
			words[wi0] = str(_TAGS[words[wi0]])
	if words.size() == 1:
		q = words[0]
	if words.size() > 1 and words.size() <= 6:
		var acc: PackedInt32Array = _word_rows(words[0])
		for wi in range(1, words.size()):
			if acc.is_empty():
				break
			var other: PackedInt32Array = _word_rows(words[wi])
			var both: = PackedInt32Array()
			var a: = 0
			var b: = 0
			while a < acc.size() and b < other.size():
				if acc[a] == other[b]:
					both.append(acc[a])
					a += 1
					b += 1
				elif acc[a] < other[b]:
					a += 1
				else:
					b += 1
			acc = both
		return _rows_to_hits(acc, need_mask, fmask, fval, rar, sort, now)
	return _rows_to_hits(_word_rows(q), need_mask, fmask, fval, rar, sort, now)



const _TAGS: = {"kon": "#kon", "t0": "#t0", "shiny": "#shiny", "support": "#support", "supports": "#support", 
	"gem": "#gem", "gems": "#gem", "key": "#key", "keys": "#key", "pet": "#pet", "pets": "#pet", "sigil": "#sigil", "sigils": "#sigil", 
	"charm": "#rune", "charms": "#rune", "pouch": "#pouch", "pouches": "#pouch", "stone": "#stone", "stones": "#stone"}



func _word_rows(q: String) -> PackedInt32Array:
	var n: int = _c_lid.size()



	if _tx.is_empty() or int(_tx["gen"]) != _col_gen or n < int(_tx["n"]) or (int(_tx["n"]) != n and Time.get_ticks_msec() - int(_tx["built"]) >= _ttl()):
		var off: = PackedInt32Array()
		off.resize(n)
		var pos: = 0
		for i: int in n:
			off[i] = pos
			pos += _c_txt[i].length() + 1
		_tx = {"gen": _col_gen, "n": n, "all": "\n".join(_c_txt), "off": off, "built": Time.get_ticks_msec()}

	var tkey: String = "q:" + q
	var tc: Variant = _tx.get(tkey)
	var raw: PackedInt32Array
	var t_ms: int = Time.get_ticks_msec()
	if tc != null and t_ms - int(tc["t"]) < _ttl():
		raw = tc["rows"]
	else:
		var all: String = _tx["all"]
		var off2: PackedInt32Array = _tx["off"]
		var total_len: int = all.length()
		var at: int = all.find(q)
		while at >= 0:
			var r: int = off2.bsearch(at, false) - 1
			if r >= 0:
				raw.append(r)

			var nxt: int = off2[r + 1] if r + 1 < off2.size() else total_len
			at = all.find(q, maxi(at + 1, nxt))
		if _tx.size() > 400:
			_tx = {"gen": _tx["gen"], "n": _tx["n"], "all": _tx["all"], "off": _tx["off"], "built": _tx["built"]}
		_tx[tkey] = {"t": t_ms, "rows": raw}
	return raw



func _rows_to_hits(raw: PackedInt32Array, need_mask: int, fmask: int, fval: int, rar: int, sort: String, now: int) -> PackedInt64Array:
	var rows: = PackedInt32Array()
	var n_rows: int = mini(mini(_c_lid.size(), _c_exp.size()), mini(_c_cat.size(), _c_flag.size()))
	for r2: int in raw:
		if r2 < n_rows and _c_lid[r2] >= 0 and _c_exp[r2] > now and (need_mask == 0 or (_c_cat[r2] & need_mask) != 0)\
		and (_c_flag[r2] & fmask) == fval and (rar < 0 or (_c_flag[r2] >> 2) == rar):
			rows.append(r2)
	var hits: = PackedInt64Array()
	var m: int = rows.size()
	hits.resize(m)
	if sort == "new":
		for k: int in m:
			hits[k] = _c_lid[rows[m - 1 - k]]
		return hits
	var rank: PackedInt32Array = _rank(sort)
	const M: = 4194304
	var keyed: = PackedInt64Array()
	keyed.resize(m)
	for k2: int in m:

		var rk: int = int(rank[rows[k2]]) if rows[k2] < rank.size() else rank.size() + rows[k2]
		keyed[k2] = rk * M + rows[k2]
	keyed.sort()
	for k3: int in m:
		hits[k3] = _c_lid[keyed[k3] %M]
	return hits


var _rk: = {}



func _rank(sort: String) -> PackedInt32Array:
	var o: PackedInt32Array = _order(sort)
	var stamp: String = "%d|%d|%d" % [_col_gen, int(_ord[sort]["t"]), _c_lid.size()]
	var c: Variant = _rk.get(sort)
	if c != null and str(c["of"]) == stamp:
		return c["rank"]
	var rank: = PackedInt32Array()
	rank.resize(_c_lid.size())
	for k: int in o.size():
		rank[o[k]] = k
	_rk[sort] = {"of": stamp, "rank": rank}
	return rank


var _subs: = {}


func _sub(sort: String, slot: String, need_mask: int, now: int) -> Dictionary:
	var key: String = sort + "|" + slot
	var t: int = Time.get_ticks_msec()
	var o: Variant = _subs.get(key)
	if o != null and int(o["gen"]) == _col_gen and t - int(o["t"]) < _ttl() and absi(now - int(o["now"])) * 1000 < _ttl():
		return o
	var base: PackedInt32Array
	var n: int = _c_lid.size()
	if sort == "new":
		base = PackedInt32Array()
		base.resize(n)
		for i: int in n:
			base[i] = n - 1 - i
	else:
		base = _order(sort)
	var rows: PackedInt32Array
	if need_mask == 0:
		rows = base
	else:
		rows = PackedInt32Array()
		var cat_c: PackedInt64Array = _c_cat
		var lid_c: PackedInt64Array = _c_lid
		for k: int in base.size():
			var i2: int = base[k]
			if i2 < n and lid_c[i2] >= 0 and (cat_c[i2] & need_mask) != 0:
				rows.append(i2)
	var lids: = PackedInt64Array()
	var lid_c2: PackedInt64Array = _c_lid
	var exp_c2: PackedInt64Array = _c_exp
	var flag_c2: PackedInt32Array = _c_flag


	var grp: = PackedInt64Array()
	var ok_g: bool = rows.size() < 2097152
	for k2: int in rows.size():
		var i3: int = rows[k2]
		if i3 < n and lid_c2[i3] >= 0 and exp_c2[i3] > now:
			var lv: int = lid_c2[i3]
			lids.append(lv)
			var fl: int = flag_c2[i3]
			if lv >= 2147483648 or fl < 0 or fl >= 2048:
				ok_g = false
			if ok_g:
				grp.append((fl << 52) | (lids.size() - 1) << 31 | lv)
	var ranges: = {}
	if ok_g:
		grp.sort()
		var cur_f: = -1
		for g: int in grp.size():
			var fl2: int = grp[g] >> 52
			if fl2 != cur_f:
				if cur_f >= 0:
					ranges[cur_f][1] = g
				ranges[fl2] = [g, grp.size()]
				cur_f = fl2
	if _subs.size() > 200:
		_subs = {}
	var e: Dictionary = {"t": t, "now": now, "gen": _col_gen, "n": n, "rows": rows, "lids": lids, "grp": grp, "ranges": ranges, "ok_g": ok_g}
	_subs[key] = e
	return e


var _ord: = {}



func _order(sort: String) -> PackedInt32Array:
	var o: Variant = _ord.get(sort)
	var t: int = Time.get_ticks_msec()

	if o != null and int(o["gen"]) == _col_gen and t - int(o["t"]) < _ttl() and (o["rows"] as PackedInt32Array).size() == _c_lid.size():
		return o["rows"]
	const M: = 4194304
	var n: int = _c_lid.size()
	var packed: = PackedInt64Array()
	packed.resize(n)
	var fits: = n < M
	for i: int in n:
		var v: int = _c_exp[i] if sort == "end" else _c_price[i]
		if v < 0 or v >= 1099511627776:
			fits = false
			break

		packed[i] = v * M + (i if sort == "dear" else M - 1 - i)
	var rows: = PackedInt32Array()
	rows.resize(n)
	if fits:
		packed.sort()
		for k: int in n:
			var pk: int = packed[n - 1 - k] if sort == "dear" else packed[k]
			rows[k] = pk % M if sort == "dear" else M - 1 - pk % M
	else:
		var keyed: Array = []
		for i2: int in n:
			keyed.append([_c_exp[i2] if sort == "end" else _c_price[i2], i2])
		if sort == "dear":
			keyed.sort_custom( func(a: Array, b: Array) -> bool: return a[0] > b[0] or (a[0] == b[0] and a[1] > b[1]))
		else:
			keyed.sort_custom( func(a: Array, b: Array) -> bool: return a[0] < b[0] or (a[0] == b[0] and a[1] > b[1]))
		for k2: int in n:
			rows[k2] = keyed[k2][1]
	_ord[sort] = {"t": t, "gen": _col_gen, "rows": rows}
	return rows



static func public_row(l: Dictionary, now: int, viewer: String = "") -> Dictionary:
	return {"lid": int(l["lid"]), "sname": str(l["sname"]), "item": l["item"], "price": int(l["price"]), "cur": str(l["cur"]), 
		"left": maxi(0, int(l["exp"]) - now), "type": str(l.get("type", "fix")), "start": int(l.get("start", 0)), "bid": int(l.get("bid", 0)), 
		"min": min_bid(l), "bids": int(l.get("bids", 0)), "top": viewer != "" and str(l.get("bidder", "")) == viewer, 
		"mine": viewer != "" and str(l["sid"]) == viewer, "hk": hist_key(l["item"])}


func mine(sid: String, now: int) -> Array:
	var out: Array = []
	_cnt_check()
	for lid: int in _cnt.get(sid, {}):
		var l: Variant = listings.get(lid)
		if l != null and str(l["sid"]) == sid:
			out.append(public_row(l, now, sid))
	out.sort_custom( func(a: Dictionary, b: Dictionary) -> bool: return int(a["lid"]) > int(b["lid"]))
	return out



func bids_of(sid: String, now: int) -> Array:
	var out: Array = []
	_cnt_check()
	for lid: int in _bidx.get(sid, {}).keys():
		var l: Variant = listings.get(lid)
		if l != null and str(l.get("bidder", "")) == sid:
			out.append(public_row(l, now, sid))
	out.sort_custom( func(a: Dictionary, b: Dictionary) -> bool: return int(a["left"]) < int(b["left"]))
	return out



func ended_of(sid: String) -> Array:
	var out: Array = []
	for e: Dictionary in box_view(sid)["log"]:
		if str(e.get("k", "")) in ["sold", "held"]:
			out.append(e)
	return out




func price_info(hk: String, cur: String, now: int) -> Dictionary:
	var pts: Array = []
	var week: Array = []
	for e: Variant in hist.get(hk, []):
		if typeof(e) != TYPE_ARRAY or e.size() < 3 or str(e[2]) != cur:
			continue
		if int(e[0]) >= now - 30 * 86400:
			pts.append([int(e[0]), int(e[1])])
		if int(e[0]) >= now - 7 * 86400:
			week.append(int(e[1]))
	var sales: Array = pts.duplicate()
	sales.reverse()
	return {"hk": hk, "cur": cur, "sales": sales.slice(0, 8), "points": pts, "avg": median(week), "now": now}



static func kind_of(it: Dictionary) -> String:
	if Items.is_pouch(it):
		return "currency"
	if Items.is_minion(it):
		return "pet"
	if Items.is_bless(it):
		return "rune"
	if Items.is_stone(it):
		return "stone"
	if Items.is_res(it):
		var r: String = str(it.get("res", ""))
		if r == "mat":
			return "currency"
		return "gem" if r == "gem" else ("key" if r == "key" else "other")
	var s: String = str(it.get("slot", ""))
	return "ring" if s == "ring2" else s



const ARMOR_SLOTS: Array[String] = ["helm", "shoulders", "chest", "gloves", "belt", "pants", "boots"]


static func kind_match(it: Dictionary, f: String) -> bool:
	match f:
		"armor":
			return kind_of(it) in ARMOR_SLOTS
		"jewelry":
			return kind_of(it) in ["necklace", "ring"]
		"pouch":
			return Items.is_pouch(it)
		"mat":
			return Items.is_res(it) and str(it.get("res", "")) == "mat"
		"support":
			return Items.is_support(it)
	return kind_of(it) == f



static func cat_words(it: Dictionary) -> String:
	var out: = ""
	for c: String in ["weapon", "armor", "jewelry", "sigil", "pet", "pouch", "rune", "gem", "mat", "key", "stone", "support"]:
		if kind_match(it, c):
			out += L.t("th_cat_" + c).to_lower() + " "
	return out + L.t("slot_" + kind_of(it)).to_lower() if L.has("slot_" + kind_of(it)) else out


static func _iname(it: Dictionary) -> String:
	return L.item_name(it) if it.has("slot") else ""




static var _sw_cache: = {}
static var _sw_lock: = Mutex.new()


static func _sw_all(key: String, fn: Callable) -> String:
	_sw_lock.lock()
	var v: Variant = _sw_cache.get(key)
	_sw_lock.unlock()
	if v != null:
		return v
	var t: String = L.in_all_langs(fn)
	_sw_lock.lock()
	if _sw_cache.size() > 5000:
		_sw_cache = {}
	_sw_cache[key] = t
	_sw_lock.unlock()
	return t


static func search_text(it: Dictionary) -> String:
	if not it.has("slot"):
		return ""
	var parts: PackedStringArray = [L.in_all_langs( func() -> String: return L.item_name(it))]
	var rar: int = int(it.get("rar", 0))
	parts.append(_sw_all("r:%d" % rar, func() -> String:
		return L.t("rar_" + Defs.RARITY_KEYS[rar]) if rar >= 0 and rar < Defs.RARITY_KEYS.size() and L.has("rar_" + Defs.RARITY_KEYS[rar]) else ""))
	var seen: = {}
	for key: String in it.get("affixes", []) + it.get("sec", []) + it.get("stats", {}).keys():
		if seen.has(key):
			continue
		seen[key] = true
		parts.append(_sw_all("s:" + key, func() -> String:
			var n: String = L.stat_name(key)
			return n if n != key else ""))
	var bsg: String = Items.bound_sigil(it)
	if bsg != "" and not Items.sigil_def(bsg).is_empty():
		parts.append(_sw_all("g:" + bsg, func() -> String: return L.item_name(Items.make_sigil(bsg))))
		parts.append("#sigil")


	if ForgeData.is_shiny(it):
		parts.append(_sw_all("w:shiny", func() -> String: return "#shiny " + L.t("lf_shiny")))
	if Items.is_kon(it):
		parts.append("#kon")
	if Items.is_support(it):
		parts.append(_sw_all("w:support", func() -> String: return L.t("th_cat_support")))
	if Items.greater_count(it) > 0:
		parts.append("#t0")
	return " ".join(parts)






func sold_since(sid: String, since: int) -> Dictionary:
	var out: = {}
	for e: Variant in sold.get(sid, []):
		if typeof(e) == TYPE_ARRAY and e.size() == 2 and int(e[1]) >= since:
			out[int(e[0])] = true
	return out






func journal_entry() -> Dictionary:
	var e: = {"next": next_lid, "F": deferred}
	if not dirty_l.is_empty():
		var ls: = {}
		for lid: int in dirty_l:
			ls[str(lid)] = listings.get(lid)
		e["L"] = ls
	for part: Array in [["B", dirty_b, boxes], ["H", dirty_h, hist], ["P", dirty_p, pairs], ["D", dirty_s, sold]]:
		if not (part[1] as Dictionary).is_empty():
			var m: = {}
			for k: String in part[1]:
				m[k] = part[2].get(k)
			e[part[0]] = m
	if not sales_new.is_empty():
		e["S"] = sales_new



	for lid: int in dirty_l:
		_lj.erase(lid)
	for sid: String in dirty_b:
		_bj.erase(sid)
	clear_dirty()
	return e


func clear_dirty() -> void :
	dirty_l = {}
	dirty_b = {}
	dirty_h = {}
	dirty_p = {}
	dirty_s = {}
	sales_new = []
	full_needed = false



func apply_entry(e0: Dictionary) -> void :
	var e: Dictionary = Sim._ints(e0)
	next_lid = maxi(next_lid, int(e.get("next", next_lid)))
	if typeof(e.get("F")) == TYPE_DICTIONARY:
		deferred = e["F"]
	for lk: String in e.get("L", {}):
		var l: Variant = e["L"][lk]
		if typeof(l) == TYPE_DICTIONARY:
			listings[int(lk)] = l
		else:
			listings.erase(int(lk))
		_lj.erase(int(lk))
		_meta.erase(int(lk))
		_ver += 1
		_cnt_n = -1
		_col_ok = false
		_next_exp = 0
	for part: Array in [["B", boxes], ["H", hist], ["P", pairs], ["D", sold]]:
		for k: String in e.get(part[0], {}):
			var v: Variant = e[part[0]][k]
			if v == null:
				(part[1] as Dictionary).erase(k)
			else:
				part[1][k] = v
	for sa: Variant in e.get("S", []):
		if typeof(sa) == TYPE_DICTIONARY:
			sales.append(sa)


func to_dict() -> Dictionary:
	var ls: Array = []
	for l: Dictionary in listings.values():
		ls.append(l)
	return {"v": 4, "next": next_lid, "listings": ls, "boxes": boxes, "sold": sold, "hist": hist, "pairs": pairs, "sales": sales, "deferred": deferred}




func to_json_fast() -> String:
	var parts: = PackedStringArray()
	for lid: int in listings:
		var j: Variant = _lj.get(lid)
		if j == null or dirty_l.has(lid):
			j = JSON.stringify(listings[lid])
			_lj[lid] = j
		parts.append(j)
	if _lj.size() > listings.size() * 2 + 1000:
		var keep: = {}
		for k: int in listings:
			keep[k] = _lj[k]
		_lj = keep


	var bparts: = PackedStringArray()
	for sid: String in boxes:
		bparts.append(JSON.stringify(sid) + ":" + JSON.stringify(boxes[sid]))
	_bj = {}
	return "{\"v\":4,\"next\":%d,\"listings\":[%s],\"boxes\":{%s},\"sold\":%s,\"hist\":%s,\"pairs\":%s,\"sales\":%s,\"deferred\":%s}" % [next_lid, 
		",".join(parts), ",".join(bparts), JSON.stringify(sold), JSON.stringify(hist), JSON.stringify(pairs), JSON.stringify(sales), JSON.stringify(deferred)]


static func from_dict(d: Variant) -> TradeHouse:
	var th: = TradeHouse.new()
	if typeof(d) != TYPE_DICTIONARY:
		return th
	var dd: Dictionary = Sim._ints(d)
	th.next_lid = maxi(1, int(dd.get("next", 1)))
	for l: Variant in dd.get("listings", []):
		if typeof(l) == TYPE_DICTIONARY and l.has("lid") and typeof(l.get("item")) == TYPE_DICTIONARY:
			for k: String in ["type", "bidder", "bname"]:
				if not l.has(k):
					l[k] = "fix" if k == "type" else ""
			for k2: String in ["start", "bid", "bat", "bids"]:
				if not l.has(k2):
					l[k2] = 0
			th.listings[int(l["lid"])] = l
			th.next_lid = maxi(th.next_lid, int(l["lid"]) + 1)
	if typeof(dd.get("boxes")) == TYPE_DICTIONARY:
		for sid: String in dd["boxes"]:
			var b: Variant = dd["boxes"][sid]
			if typeof(b) == TYPE_DICTIONARY:
				th.boxes[sid] = {"gold": int(b.get("gold", 0)), "stars": int(b.get("stars", 0)), "items": b.get("items", []) if typeof(b.get("items")) == TYPE_ARRAY else [], 
					"log": b.get("log", []) if typeof(b.get("log")) == TYPE_ARRAY else [], 
					"held": b.get("held", []) if typeof(b.get("held")) == TYPE_ARRAY else [], 
					"owe": b.get("owe", {}) if typeof(b.get("owe")) == TYPE_DICTIONARY else {}}
				if b.has("owe_try"):
					th.boxes[sid]["owe_try"] = int(b["owe_try"])
	if typeof(dd.get("sales")) == TYPE_ARRAY:
		for sa: Variant in dd["sales"]:
			if typeof(sa) == TYPE_DICTIONARY and sa.has("lid") and sa.has("buyer") and sa.has("seller") and typeof(sa.get("item")) == TYPE_DICTIONARY:
				th.sales.append(sa)
	if typeof(dd.get("deferred")) == TYPE_DICTIONARY:
		th.deferred = dd["deferred"]
	for key: String in ["sold", "hist", "pairs"]:
		if typeof(dd.get(key)) == TYPE_DICTIONARY:
			for k3: String in dd[key]:
				if typeof(dd[key][k3]) == TYPE_ARRAY:
					{"sold": th.sold, "hist": th.hist, "pairs": th.pairs}[key][k3] = dd[key][k3]
	return th
