class_name NetClient
extends RefCounted


















signal resynced(reason: String)
signal stalled(on: bool)
signal pumped
signal dropped(reason: String)
signal adopted(same_hero: bool)

const SEG_TICKS: = 150
const MAX_UNACKED: = 8
const MAX_SEG_INTENTS: = 450
const FULL_HASH_EVERY: = 8
const TRIES: = 6
const REPORT_GAP_MS: = 30000

var queue: = {}
var transport: Callable
var wait: Callable
var token: = ""
var steam_id: = ""
var chars: Array = []
var sim: Sim
var slot: = -1
var market_on: = true
var trade_on: = true
var server_dev: = false

var shop: = {}
var last_order: = 0
var terms: = 0
var terms_ver: = 0
var guest: = ""
var seq: = 0


static var pending: = {}
signal verified(ids: Array)

signal removed(items: Array)
var seg_from: = 0
var seg_in: Array = []
var seg_pk: Array = []
var seg_t: Dictionary = {}
var outbox: Array = []
var packets: Array = []
var seeds: = {}
var sending: = false
var last_error: = ""
var ban: = {}
var last_reject: = ""
var is_stalled: = false
var hold: = false
var lost: = false
var fresh: = true
var extra_events: Array = []
var holds: = {}
var guard: = true
var tampered: = 0
var _seal: = 0
var _sealed: = false
var _seal_parts: Dictionary = {}
var _report_at: = - REPORT_GAP_MS
var _rid: = 0
var _retry_at: = 0
var _backoff: = 0


var _wait_until: = 0
var _urgent: = false
var _crypto: = Crypto.new()


func _init(send: Callable) -> void :
	transport = send


func _call(method: String, path: String, body: Dictionary = {}) -> Dictionary:
	var res: Variant = await transport.call(method, path, token, body)
	if typeof(res) != TYPE_DICTIONARY or not res.has("status"):
		last_error = "network"
		return {"status": 0, "body": {"error": "network"}}
	if typeof(res.get("body")) != TYPE_DICTIONARY:
		res["body"] = {}
	last_error = str(res["body"].get("error", "network" if int(res["status"]) == 0 else "")) if int(res["status"]) != 200 else ""
	if last_error == "queue":

		queue = {"pos": maxi(1, int(res["body"].get("pos", 1))), "eta_s": maxi(0, int(res["body"].get("eta_s", 0))), "retry_s": clampi(int(res["body"].get("retry_s", 5)), 2, 30)}
	if last_error == "banned":
		ban = {"permanent": bool(res["body"].get("permanent", false)), "remaining": int(res["body"].get("remaining", 0)), "case": str(res["body"].get("case", "")).left(40)}
	return res





func login(ticket: String, dev_user: String = "") -> String:
	if hold or sending:
		return "busy"
	var body: = {"build": Defs.BUILD, "ck": NetClient.client_hash()}
	if guest != "":
		body["guest"] = guest
	elif dev_user != "":
		body["dev_user"] = dev_user
	else:
		body["ticket"] = ticket
	token = ""
	var res: Dictionary = await _call("POST", "/auth/session", body)
	if int(res["status"]) != 200:
		return last_error if last_error != "" else "network"
	token = str(res["body"]["token"])
	steam_id = str(res["body"]["steam_id"])
	chars = res["body"]["chars"]
	market_on = bool(res["body"].get("market", true))
	trade_on = bool(res["body"].get("trade", true))
	server_dev = bool(res["body"].get("dev", false))
	terms = int(res["body"].get("terms", 0))
	shop = res["body"]["shop"] if typeof(res["body"].get("shop")) == TYPE_DICTIONARY else {}

	Sim.set_caps(res["body"]["pt"] if typeof(res["body"].get("pt")) == TYPE_DICTIONARY else {})
	terms_ver = int(res["body"].get("terms_ver", 0))
	sim = null
	slot = -1
	hold = false
	lost = false
	_backoff = 0
	_retry_at = 0
	return ""



func terms_needed() -> bool:
	return terms_ver > 0 and terms < terms_ver



func accept_terms(v: int = Defs.TERMS_VER) -> String:
	if hold or sending:
		return "busy"
	var res: Dictionary = await _call("POST", "/auth/terms", {"v": v})
	if int(res["status"]) != 200:
		return last_error if last_error != "" else "network"
	terms = int(res["body"].get("terms", v))
	terms_ver = int(res["body"].get("terms_ver", terms_ver))
	return ""


func create(slot: int, cls: String, hero_name: String, vet: bool = false) -> String:
	var body: = {"slot": slot, "cls": cls, "name": hero_name}
	if vet:
		body["vet"] = 1
	return await _enter("/char/create", body)


func select(slot: int) -> String:
	return await _enter("/char/select", {"slot": slot})



func _enter(path: String, body: Dictionary) -> String:
	if hold:
		return "busy"
	hold = true
	if sim != null and not lost:
		await settle()
	var res: Dictionary = await _call("POST", path, body)
	hold = false
	if int(res["status"]) != 200:
		return last_error if last_error != "" else "network"
	_adopt(res["body"])
	return ""



func leave() -> String:
	if hold:
		return "busy"
	hold = true
	if sim != null and not lost:
		await settle()
	var res: Dictionary = await _call("POST", "/char/leave")
	hold = false
	if int(res["status"]) != 200:
		return last_error if last_error != "" else "network"
	chars = res["body"]["chars"]
	sim = null
	slot = -1
	return ""


func delete(slot: int) -> String:
	var res: Dictionary = await _call("POST", "/char/delete", {"slot": slot})
	if int(res["status"]) != 200:
		return last_error if last_error != "" else "network"
	chars = res["body"]["chars"]
	return ""





func shop_call(what: String, args: Dictionary = {}) -> String:
	if sim != null:
		return await op("shop_" + what, args)
	var body: Dictionary = args.duplicate()
	body["op"] = what
	var res: Dictionary = await _call("POST", "/shop", body)
	if int(res["status"]) != 200:
		return last_error if last_error != "" else "network"
	shop = {"shop": res["body"].get("shop", {}), "skins": res["body"].get("skins", {}), "shop_on": bool(res["body"].get("shop_on", false)), 
		"cur": str(res["body"].get("cur", "")), "test": bool(res["body"].get("test", false))}
	last_order = int(res["body"].get("order", 0))
	return str(res["body"].get("error", ""))





func rank(board: String, cls: String = "", page: int = 0) -> Dictionary:
	var res: Dictionary = await _call("POST", "/rank", {"board": board, "cls": cls, "page": page})
	if int(res["status"]) != 200 or typeof(res["body"].get("rows")) != TYPE_ARRAY:
		return {}
	return Sim._ints(res["body"])




func trade_view(f: Dictionary) -> Dictionary:
	var res: Dictionary = await _call("POST", "/trade", f)
	if int(res["status"]) != 200 or typeof(res["body"].get("rows")) != TYPE_ARRAY:
		return {}
	return Sim._ints(res["body"])



func trade_price(hk: String, cur: String) -> Dictionary:
	var res: Dictionary = await _call("POST", "/trade_price", {"hk": hk, "cur": cur})
	if int(res["status"]) != 200 or typeof(res["body"].get("points")) != TYPE_ARRAY:
		return {}
	return Sim._ints(res["body"])



func uber_first(id: String) -> Dictionary:
	var res: Dictionary = await _call("POST", "/uber_first", {"id": id})
	if int(res["status"]) != 200 or typeof(res["body"].get("rows")) != TYPE_ARRAY:
		return {}
	return Sim._ints(res["body"])






func _verify_upto(upto: int) -> void :
	if pending.is_empty():
		return
	var ok: Array = []
	for id: Variant in pending.keys():
		if int(pending[id]) <= upto:
			ok.append(int(id))
			pending.erase(id)
	if not ok.is_empty():
		verified.emit(ok)



var _cut_now: = false


func note_loot(item: Dictionary) -> void :
	if needs_check(item):
		pending[int(item["id"])] = seq
		_cut_now = true


static func needs_check(item: Dictionary) -> bool:
	return int(item.get("rar", 0)) >= Defs.Rarity.LEGENDARY or bool(item.get("aby", false))


static func is_pending(item: Variant) -> bool:
	return typeof(item) == TYPE_DICTIONARY and not pending.is_empty() and pending.has(int(item.get("id", -1)))


static func _item_map(s: Sim) -> Dictionary:
	var out: = {}
	if s == null:
		return out
	var hero: Dictionary = s.st["hero"]
	for list: Variant in [s.st.get("inv", []), s.st.get("stash", []), s.st.get("loot", []), hero["equip"].values()]:
		for it: Variant in list:
			if typeof(it) == TYPE_DICTIONARY and it.has("id"):
				out[int(it["id"])] = it
	return out


var _expect_gone: = {}


func _adopt(full: Dictionary) -> void :
	var same: bool = sim != null and slot >= 0 and int(full.get("slot", -1)) == slot
	var before: Dictionary = _item_map(sim) if same else {}
	if same:
		sim.load_state(full["state"])
	else:
		sim = Sim.new(full["state"])
	slot = int(full.get("slot", -1))

	var after: Dictionary = _item_map(sim)
	if not pending.is_empty():
		var ok: Array = []
		for id: Variant in pending.keys():
			if after.has(int(id)):
				ok.append(int(id))
		pending.clear()
		if not ok.is_empty():
			verified.emit(ok)
	if same:
		var gone: Array = []
		for id: int in before:
			if not after.has(id) and not _expect_gone.has(id):
				gone.append(before[id])
		if not gone.is_empty():
			removed.emit(gone)
	sim.rare_mode = "client"
	sim.rec_claims = true
	sim.claims = []
	sim.now = int(full.get("now", 0))
	if sim.now > 0:
		Market.offset = sim.now - int(Time.get_unix_time_from_system())
	sim.seed_fn = NetClient._seed_from.bind(seeds)
	seq = int(full["seq"])
	seg_from = int(sim.st["tick"])
	seg_in = []
	seg_pk = []
	seg_t = {}
	outbox = []
	packets = []
	seeds.clear()
	_take_seeds(full.get("seeds"))
	_take_holds(full.get("holds"))
	_take_standing(full.get("standing"))
	fresh = true
	lost = false
	extra_events = []
	_sealed = false
	_set_stalled(false)
	adopted.emit(same)


static func _seed_from(index: int, table: Dictionary) -> int:
	return int(table.get(index, 0))


func _take_seeds(got: Variant) -> void :
	if typeof(got) != TYPE_DICTIONARY:
		return
	for k: Variant in got:
		seeds[int(str(k))] = int(got[k])

	if sim != null:
		var cur: int = int(sim.st["tick"]) / Sim.RESEED_TICKS
		for k: int in seeds.keys():
			if k < cur - 1:
				seeds.erase(k)





func intent(d: Dictionary) -> String:
	if sim == null:
		return "no_char"
	if hold or lost:
		return "busy"
	var clean: Dictionary = Sim._ints(JSON.parse_string(JSON.stringify(d)))
	if not Sim.intent_ok(clean):
		return "unknown"
	if seg_in.size() >= MAX_SEG_INTENTS:
		cut()
	_check_seal()
	_begin()
	seg_in.append([int(sim.st["tick"]), clean])
	var err: String = sim.apply_intent(clean)
	_set_seal()
	return err



func step() -> Array:
	if sim == null or hold:
		return []


	if _cut_now:
		_cut_now = false
		if outbox.size() < MAX_UNACKED - 1:
			cut()
			_urgent = true
	var tick: int = int(sim.st["tick"])

	if lost or outbox.size() >= MAX_UNACKED or (tick % Sim.RESEED_TICKS == 0 and not seeds.has(tick / Sim.RESEED_TICKS)):
		_set_stalled(true)
		return []
	_set_stalled(false)
	_check_seal()
	_begin()
	var events: Array = sim.step()
	_set_seal()
	if not sim.claims.is_empty():
		seg_in.append_array(sim.claims)
		sim.claims = []


	var boss_down: = false
	for ev: Dictionary in events:
		if str(ev.get("e", "")) == "die" and (ev.get("boss", false) or ev.get("mini", false)):
			boss_down = true
	if boss_down or int(sim.st["tick"]) - seg_from >= SEG_TICKS or seg_in.size() >= MAX_SEG_INTENTS:
		cut()
		if boss_down:
			_urgent = true
	if not extra_events.is_empty():
		events = events + extra_events
		extra_events = []
	return events







func _set_seal() -> void :
	if guard:
		_seal = sim.seal()
		_seal_parts = sim.seal_parts()
		_sealed = true


func _check_seal() -> void :
	if not guard or not _sealed or sim.seal() == _seal:
		return
	_sealed = false
	tampered += 1
	var t: int = Time.get_ticks_msec()
	if token == "" or t - _report_at < REPORT_GAP_MS:
		return
	_report_at = t


	var now_p: Dictionary = sim.seal_parts()
	var what: PackedStringArray = []
	for k: String in now_p:
		if _seal_parts.has(k) and int(_seal_parts[k]) != int(now_p[k]):
			what.append("%s %d>%d" % [k, int(_seal_parts[k]), int(now_p[k])] if not (k in ["stats", "elixir", "enemies"]) else k)
	transport.call("POST", "/anticheat/report", token, {"details": ("seal %d tick %d %s" % [tampered, int(sim.st["tick"]), ", ".join(what)]).strip_edges().left(200)})






func _begin() -> void :
	if not fresh:
		return
	fresh = false
	sim.canon_transient()
	seg_t = sim.transient()
	if packets.is_empty():
		return
	var n0: int = sim.events.size()
	for p: Dictionary in packets:
		sim.apply_intent({"a": "packet", "gids": p["gids"]})
		seg_pk.append(int(p["id"]))
	packets = []
	extra_events.append_array(sim.events.slice(mini(n0, sim.events.size())))



func cut() -> void :
	if sim == null or (int(sim.st["tick"]) == seg_from and seg_in.is_empty() and seg_pk.is_empty()):
		return
	var seg: = {"seq": seq, "from": seg_from, "to": int(sim.st["tick"]), "pk": seg_pk, "in": seg_in, "h": sim.econ_digest()}

	seg["hp"] = sim.econ_parts()
	if int(seg["to"]) > seg_from:
		seg["t"] = seg_t
	if seq % FULL_HASH_EVERY == 0:
		seg["hf"] = sim.econ_hash()
	outbox.append(seg)
	seq += 1
	seg_from = int(sim.st["tick"])
	seg_in = []
	seg_pk = []
	seg_t = {}
	fresh = true


func _set_stalled(on: bool) -> void :
	if on != is_stalled:
		is_stalled = on
		stalled.emit(on)




func pump() -> void :
	if sim == null or sending or hold or token == "" or (outbox.is_empty() and not lost) or Time.get_ticks_msec() < _retry_at:
		return
	if not lost and not _urgent and Time.get_ticks_msec() < _wait_until and outbox.size() < MAX_UNACKED - 3:
		return
	_urgent = false
	sending = true
	var code: = 200
	if lost:
		if not await resync("lost"):
			code = 0
	else:
		var res: Dictionary = await _call("POST", "/sync", {"segments": outbox.slice(0, 16)})
		code = int(res["status"])
		if code == 200:
			_take_acks(res["body"])
	if code == 200:
		_backoff = 0
	else:


		_backoff = clampi(_backoff * 2, 500, 8000)
		_retry_at = Time.get_ticks_msec() + _backoff
	sending = false
	pumped.emit()
	if code != 200:
		_gone(code)



func _gone(code: int) -> void :
	if code == 401:
		token = ""

		dropped.emit("replaced" if last_error == "session_replaced" else "session")
	elif code == 403:
		token = ""
		dropped.emit("banned" if last_error == "banned" else "session")
	elif code == 409 and last_error == "no_char":
		dropped.emit("no_char")




func _take_acks(body: Dictionary) -> void :
	_wait_until = Time.get_ticks_msec() + clampi(int(body.get("wait_ms", 0)), 0, 60000) if typeof(body.get("wait_ms")) in [TYPE_INT, TYPE_FLOAT] else 0
	_take_holds(body.get("holds"))
	_take_standing(body.get("standing"))
	for ack: Variant in body.get("acks", []):
		if typeof(ack) == TYPE_DICTIONARY and not outbox.is_empty() and int(outbox[0]["seq"]) == int(ack.get("seq", -1)):
			outbox.pop_front()
			_verify_upto(int(ack.get("seq", -1)))
			_take_seeds(ack.get("seeds"))
			if typeof(ack.get("packet")) == TYPE_DICTIONARY:
				packets.append(Sim._ints(ack["packet"]))

	if not packets.is_empty() and not fresh and not body.has("resync") and outbox.size() < MAX_UNACKED - 1:
		cut()
		_urgent = true
	if body.has("resync"):
		last_reject = str(body.get("rejected", {}).get("reason", "out_of_sync"))
		_adopt(body["resync"])
		resynced.emit(last_reject)



func settle(tries: int = 20) -> bool:
	if sending:
		await pumped
	cut()
	while not outbox.is_empty() and tries > 0:
		tries -= 1
		var res: Dictionary = await _call("POST", "/sync", {"segments": outbox.slice(0, 16)})
		if int(res["status"]) != 200:
			return false
		_take_acks(res["body"])
	return outbox.is_empty()




func _new_rid() -> String:
	_rid += 1
	return "%s-%d" % [_crypto.generate_random_bytes(6).hex_encode(), _rid]



func _order(path: String, body: Dictionary) -> Dictionary:
	var res: Dictionary = {"status": 0, "body": {}}
	for i in TRIES:
		res = await _call("POST", path, body)
		var code: int = int(res["status"])
		if code != 0 and not (code == 409 and str(res["body"].get("error", "")) == "busy") and code != 503:
			return res
		if wait.is_valid():
			await wait.call(1.0 + i)
	return res





func act(d: Dictionary) -> String:
	if sim == null:
		return "no_char"
	if hold or lost:
		return "busy"
	var clean: Dictionary = Sim._ints(JSON.parse_string(JSON.stringify(d)))
	if not Sim.intent_ok(clean, true):
		return "unknown"
	hold = true

	if sending:
		await pumped
	cut()
	var res: Dictionary = await _order("/act", {"segments": outbox.slice(0, 16), "tick": int(sim.st["tick"]), "intent": clean, "rid": _new_rid()})
	hold = false
	var body: Dictionary = res["body"]
	if int(res["status"]) == 200 or body.has("resync"):
		_take_acks(body)
	if body.has("resync"):
		return "out_of_sync"
	if int(res["status"]) != 200:
		if int(res["status"]) in [0, 409, 503]:
			lost = true
		return last_error if last_error != "" else "network"
	var err: String = str(body.get("error", ""))
	if int(body.get("roll", 0)) != 0:
		clean["roll"] = int(body["roll"])
		var n0: int = sim.events.size()
		err = sim.apply_intent(clean)
		_sealed = false
		extra_events.append_array(sim.events.slice(mini(n0, sim.events.size())))
	elif err == "" and str(clean.get("a", "")) in Sim.ACT_NOROLL:

		var n1: int = sim.events.size()
		err = sim.apply_intent(clean)
		_sealed = false
		extra_events.append_array(sim.events.slice(mini(n1, sim.events.size())))
	if sim.econ_digest() != str(body.get("h", "")):
		lost = true
		await resync("act")
		return "out_of_sync"
	return err



func resync(why: String) -> bool:
	var res: Dictionary = await _call("POST", "/resync")
	if int(res["status"]) != 200 or not res["body"].has("state"):
		return false
	last_reject = why
	_adopt(res["body"])
	resynced.emit(why)
	return true



func dev(d: Dictionary) -> String:
	if not server_dev:
		return "unknown"
	return await op("dev", {"intent": d})




func op(name: String, args: Dictionary = {}) -> String:
	if sim == null:
		return "no_char"
	if hold or lost:
		return "busy"
	hold = true
	Trail.note("op %s: settle" % name)
	if not await settle():
		hold = false
		return "network"
	Trail.note("op %s: send" % name)
	var body: Dictionary = args.duplicate()
	body["op"] = name
	body["tick"] = int(sim.st["tick"])
	body["t"] = sim.transient()
	body["rid"] = _new_rid()
	var res: Dictionary = await _order("/op", body)
	Trail.note("op %s: answer %d" % [name, int(res.get("status", -1))])
	hold = false
	if typeof(res["body"].get("shop")) == TYPE_DICTIONARY:
		shop = res["body"]["shop"]
	last_order = int(res["body"].get("order", 0))
	if res["body"].has("state"):


		if name in ["auction_upload", "th_list"] and args.has("id"):
			_expect_gone[int(args["id"])] = true
		_adopt(res["body"])
		_expect_gone.clear()
		Trail.note("op %s: adopted" % name)
	elif res["body"].has("resync"):
		_adopt(res["body"]["resync"])
		return "out_of_sync"
	else:

		if int(res["status"]) in [0, 409, 503]:
			lost = true
		return last_error if last_error != "" else "network"
	if int(res["status"]) != 200:
		return last_error if last_error != "" else "network"
	return str(res["body"].get("error", ""))




var standing: = {}
signal standing_changed


func _take_standing(v: Variant) -> void :
	if typeof(v) != TYPE_DICTIONARY:
		return
	var t: int = int(Time.get_unix_time_from_system())
	var st: = {}
	for k: String in ["rank", "trade"]:
		if v.has(k):
			st[k] = -1 if int(v[k]) < 0 else t + int(v[k])
	if v.has("strikes"):
		st["strikes"] = int(v["strikes"])
		st["next_ban"] = int(v.get("next_ban", 0))
	var was: bool = not standing.is_empty()
	standing = st
	if was != ( not st.is_empty()) or not st.is_empty():
		standing_changed.emit()


func _take_holds(h: Variant) -> void :
	if typeof(h) != TYPE_DICTIONARY:
		return
	var t: int = int(Time.get_unix_time_from_system())
	holds = {}
	for k: Variant in h:
		holds[str(k)] = t + int(h[k])



func hold_left(item_id: int) -> int:
	return maxi(0, int(holds.get(str(item_id), 0)) - int(Time.get_unix_time_from_system()))


static var _ck: = "?"



static func client_hash() -> String:
	if _ck == "?":
		_ck = ""
		if OS.has_feature("template"):
			var path: String = OS.get_executable_path().get_basename() + ".pck"
			if FileAccess.file_exists(path):
				_ck = FileAccess.get_sha256(path)
	return _ck
