class_name LootFilter
extends RefCounted






























const MAX_RULES: = 150
const MAX_STATS: = 6
const RULE_CODE_MAX: = 1600
const TRADE_PICK_MAX: = 60
const UP_MAX: = 20
const KON_PICK_MAX: = 30
const IL_MAX: = Defs.SELL_KEEP_IL_MAX
const CODE_MAX: = 16000
const CODE_PREFIX: = "DKF1."
const ACT_KEEP: = 0
const ACT_SELL: = 1
const ACT_SALV: = 2
const ARMOR: Array[String] = ["helm", "shoulders", "chest", "gloves", "belt", "pants", "boots"]
const JEWELRY: Array[String] = ["necklace", "ring"]
const RAR_BITS: = 3
const CODE_FIELDS: = 19
const CODE_FIELDS_16: = 16
const CODE_FIELDS_14: = 14
const CODE_FIELDS_13: = 13
const K_GEAR: = 0
const K_KON: = 1
const K_SIGIL: = 2
const K_CHARM: = 3
const TRADE_RAR_MIN: = 2
const TRADE_RAR_BITS: = 4
const CODE_FIELDS_11: = 11
const CODE_FIELDS_9: = 9
const CODE_FIELDS_OLD: = 12


static func empty() -> Dictionary:
	return {"rules": []}


static func new_rule() -> Dictionary:
	return {"on": true, "a": ACT_KEEP, "sl": "", "rm": 0, "i0": 0, "i1": 0, "so": -1, "st": [], "n": 0, "k": 0, "ki": [], "sh": -1, "pl": -1, "u0": 0, "u1": 0, "ue": -1, "tn": 0, "tt": 1}


static func slot_ok(sl: String) -> bool:
	return sl == "" or sl == "armor" or sl == "jewelry" or sl in Defs.SLOTS or (sl.begins_with("w:") and sl.substr(2) in Defs.WEAPON_TYPES)



static func clean_rule(r: Variant) -> Variant:
	if typeof(r) != TYPE_DICTIONARY:
		return null
	var o: = new_rule()
	o["on"] = bool(r.get("on", true))
	o["a"] = int(r.get("a", 0))
	if o["a"] < ACT_KEEP or o["a"] > ACT_SALV:
		return null
	o["sl"] = str(r.get("sl", ""))
	if not slot_ok(o["sl"]):
		return null
	var rm_in: int = maxi(0, int(r.get("rm", 0)))
	o["rm"] = rm_in & ((1 << RAR_BITS) - 1)
	if rm_in != 0 and int(o["rm"]) == 0:
		return null
	o["i0"] = clampi(int(r.get("i0", 0)), 0, IL_MAX)
	o["i1"] = clampi(int(r.get("i1", 0)), 0, IL_MAX)
	o["so"] = clampi(int(r.get("so", -1)), -1, 3)
	var keys: Array = Sim.sell_keep_keys()
	var st: Array = []
	if typeof(r.get("st")) == TYPE_ARRAY:
		for v: Variant in r["st"]:
			if typeof(v) != TYPE_ARRAY or v.size() != 2:
				return null
			var k: String = str(v[0])
			if not (k in keys):
				return null
			var have: = false
			for x: Array in st:
				have = have or str(x[0]) == k
			if have:
				continue
			st.append([k, clampi(int(v[1]), 0, ForgeData.TIERS)])
			if st.size() > MAX_STATS:
				return null
	o["st"] = st
	o["n"] = clampi(int(r.get("n", 0)), 0, st.size())
	o["sh"] = clampi(int(r.get("sh", -1)), -1, 1)
	o["pl"] = clampi(int(r.get("pl", -1)), -1, 1)
	o["u0"] = clampi(int(r.get("u0", 0)), 0, UP_MAX)
	o["u1"] = clampi(int(r.get("u1", 0)), 0, UP_MAX)
	o["ue"] = clampi(int(r.get("ue", -1)), -1, 1)
	o["tn"] = clampi(int(r.get("tn", 0)), 0, 6)
	o["tt"] = clampi(int(r.get("tt", 1)), 0, ForgeData.TIERS)

	if int(o["u0"]) > 0 or int(o["u1"]) > 0:
		o["pl"] = -1
	o["k"] = clampi(int(r.get("k", 0)), 0, 3)
	if int(o["k"]) >= K_SIGIL:

		if int(o["a"]) == ACT_SALV:
			o["a"] = ACT_SELL
		o["sl"] = ""
		o["rm"] = rm_in & ((1 << TRADE_RAR_BITS) - 1)
		o["i0"] = 0
		o["i1"] = 0
		o["so"] = -1
		o["sh"] = -1
		o["pl"] = -1
		o["u0"] = 0
		o["u1"] = 0
		o["ue"] = -1
		o["tn"] = 0
		o["tt"] = 1
		o["st"] = []
		o["n"] = 0

		var tki: Array = []
		if typeof(r.get("ki")) == TYPE_ARRAY:
			for v: Variant in r["ki"]:
				var tid: String = str(v)
				var known: bool = SigilData.SIGILS.has(tid) if int(o["k"]) == K_SIGIL else (BlessData.BLESSINGS.has(tid) and not BlessData.BLESSINGS[tid].get("ult", false))
				if not known:
					return null
				if not (tid in tki):
					tki.append(tid)
		if tki.size() > TRADE_PICK_MAX:
			return null
		tki.sort()
		o["ki"] = tki
		return o
	if int(o["k"]) == 1:

		if o["sl"] != "" and o["sl"] != "armor" and o["sl"] != "jewelry" and not (o["sl"] in ARMOR or o["sl"] in JEWELRY):
			return null
		if int(o["a"]) == ACT_SALV:
			o["a"] = ACT_SELL
		o["rm"] = 0
		o["i0"] = 0
		o["i1"] = 0
		o["so"] = -1
		o["sh"] = -1
		o["ue"] = -1
		o["tn"] = 0
		o["tt"] = 1
		o["st"] = []
		o["n"] = 0
		var ki: Array = []
		if typeof(r.get("ki")) == TYPE_ARRAY:
			for v: Variant in r["ki"]:
				var kid: String = str(v)
				if not KonData.ITEMS.has(kid):
					return null
				if not (kid in ki):
					ki.append(kid)
		if ki.size() > KON_PICK_MAX:
			return null
		ki.sort()
		o["ki"] = ki
	return o



static func norm(f: Variant) -> Dictionary:
	var out: = empty()
	if typeof(f) != TYPE_DICTIONARY or typeof(f.get("rules")) != TYPE_ARRAY:
		return out
	for r: Variant in f["rules"]:
		var c: Variant = clean_rule(r)
		if c != null and out["rules"].size() < MAX_RULES:
			out["rules"].append(c)
	return out



static func from_old(sellk: Variant) -> Dictionary:
	var out: = empty()
	if typeof(sellk) != TYPE_DICTIONARY:
		return out


	var on: bool = true


	var stats: Array = sellk.get("stats", []) if typeof(sellk.get("stats")) == TYPE_ARRAY else []
	for k: Variant in stats:
		var rs: = new_rule()
		rs["st"] = [[str(k), int(sellk.get("tier", ForgeData.TIERS))]]
		rs["on"] = on
		out["rules"].append(rs)
	if typeof(sellk.get("rules")) == TYPE_ARRAY:
		for r: Variant in sellk["rules"]:
			if typeof(r) != TYPE_ARRAY or r.size() < 4:
				continue
			var rr: = new_rule()
			rr["sl"] = str(r[0])
			rr["i0"] = int(r[3])
			if str(r[1]) != "":
				rr["st"] = [[str(r[1]), int(r[2])]]
			rr["on"] = on
			out["rules"].append(rr)
	return norm(out)




static func _slot_match(item: Dictionary, sl: String) -> bool:
	if sl == "":
		return true
	var slot: String = str(item.get("slot", "")).trim_suffix("2")
	if sl == "armor":
		return slot in ARMOR
	if sl == "jewelry":
		return slot in JEWELRY
	if sl.begins_with("w:"):
		return slot == "weapon" and str(item.get("wtype", "")) == sl.substr(2)
	return slot == sl



static func stat_hits(item: Dictionary, st: Array) -> int:
	var hits: = 0
	var keys: Array = item.get("affixes", []) + item.get("sec", [])
	for w: Array in st:
		var want: String = str(w[0])
		var top: int = int(w[1])
		for key: String in keys:
			var wk: String = "main" if key in ["str", "dex", "int"] else key
			if wk == want or key == want:
				var t: int = ForgeData.tier(item, key)
				if t < 0:
					t = ForgeData.TIERS
				if t <= top:
					hits += 1
					break
	return hits



static func is_gear(item: Dictionary) -> bool:
	return Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")) and not Items.is_fixed(item) and not Items.is_kon(item)\
	and not Items.is_uber_rare(item)



static func tier_count(item: Dictionary, top: int) -> int:
	var n: = 0
	for key: String in item.get("affixes", []) + item.get("sec", []):
		var t: int = ForgeData.tier(item, key)
		if t >= 0 and t <= top:
			n += 1
	return n



static func kon_for(sl: String) -> Array:
	var out: Array = []
	for kid: String in KonData.ITEMS:
		var ks: String = str(KonData.ITEMS[kid]["slot"])
		if sl == "" or ks == sl or (sl == "armor" and ks in ARMOR) or (sl == "jewelry" and ks in JEWELRY):
			out.append(kid)
	return out



static func keys_for(sl: String) -> Array:
	var pools: Array = []
	if sl == "weapon" or sl.begins_with("w:"):
		pools = ["weapon"]
	elif sl == "armor":
		pools = ARMOR
	elif sl == "jewelry":
		pools = JEWELRY
	elif sl == "":
		pools = Defs.ITEM_POOLS.keys()
	else:
		pools = [sl]
	var out: Array = []
	for k: String in Sim.sell_keep_keys():
		for pn: String in pools:
			var pool: Dictionary = Defs.ITEM_POOLS.get(pn, {})
			var raw: String = "edmg" if k.begins_with("dmg_") and k != "dmg_flat" and k != "dmg_bp" else k
			if raw in pool.get("primary", []) or raw in pool.get("secondary", []):
				out.append(k)
				break
	return out



static func matches(r: Dictionary, item: Dictionary) -> bool:
	if not bool(r.get("on", true)):
		return false
	if int(r.get("k", 0)) >= K_SIGIL:
		var is_k: bool = Items.is_sigil(item) if int(r["k"]) == K_SIGIL else Items.is_bless(item)
		if not is_k:
			return false
		var trb: int = int(item.get("rar", 0)) - TRADE_RAR_MIN
		if int(r["rm"]) != 0 and not (trb >= 0 and trb < TRADE_RAR_BITS and (int(r["rm"]) & (1 << trb)) != 0):
			return false
		var tki: Array = r.get("ki", [])
		return tki.is_empty() or str(item.get("sig" if int(r["k"]) == K_SIGIL else "bl", "")) in tki
	if int(r.get("k", 0)) == 1:
		if not Items.is_kon(item) or not _slot_match(item, str(r["sl"])):
			return false
		var ki: Array = r.get("ki", [])
		return ki.is_empty() or str(item.get("kon", "")) in ki
	if not is_gear(item):
		return false
	if not _slot_match(item, str(r["sl"])):
		return false
	var rar: int = int(item.get("rar", 0))
	if int(r["rm"]) != 0 and (rar >= RAR_BITS or (int(r["rm"]) & (1 << rar)) == 0):
		return false
	var il: int = Items.item_level(item)
	if int(r["i0"]) > 0 and il < int(r["i0"]):
		return false
	if int(r["i1"]) > 0 and il > int(r["i1"]):
		return false
	var sh: int = int(r.get("sh", -1))
	if sh >= 0 and ForgeData.is_shiny(item) != (sh == 1):
		return false
	var upr: int = int(r.get("pl", -1))
	var plus: bool = int(item.get("up", 0)) > 0 or Items.greater_count(item) > 0
	if upr >= 0 and plus != (upr == 1):
		return false

	var upl: int = int(item.get("up", 0))
	if int(r.get("u0", 0)) > 0 and upl < int(r["u0"]):
		return false
	if int(r.get("u1", 0)) > 0 and upl > int(r["u1"]):
		return false
	var ue: int = int(r.get("ue", -1))
	if ue >= 0 and bool(item.get("ue", false)) != (ue == 1):
		return false
	if int(r.get("tn", 0)) > 0 and tier_count(item, int(r.get("tt", 1))) < int(r["tn"]):
		return false
	var so: int = int(r["so"])
	if so >= 0:
		var n_so: int = Items.sockets(item).size()
		if (so == 0 and n_so > 0) or (so > 0 and n_so < so):
			return false
	var st: Array = r["st"]
	if not st.is_empty():
		var need: int = st.size() if int(r["n"]) <= 0 else int(r["n"])
		if stat_hits(item, st) < need:
			return false
	return true





static func shiny_sell_ok(r: Dictionary, item: Dictionary) -> bool:
	if Items.bound_sigil(item) != "":
		return false
	var plus: bool = int(item.get("up", 0)) > 0 or Items.greater_count(item) > 0
	if not ForgeData.is_shiny(item) and not plus:
		return false
	return ( not ForgeData.is_shiny(item) or int(r.get("sh", -1)) == 1) and ( not plus or int(r.get("pl", -1)) == 1 or int(r.get("u0", 0)) > 0 or int(r.get("u1", 0)) > 0)



static func decide(f: Dictionary, item: Dictionary) -> Array:
	var rules: Array = f.get("rules", [])
	for i in rules.size():
		if matches(rules[i], item):
			return [int(rules[i]["a"]), i]
	return [-1, -1]




static func rule_code(r: Dictionary) -> String:
	var sts: PackedStringArray = []
	for w: Array in r["st"]:
		sts.append("%s:%d" % [str(w[0]), int(w[1])])
	return "%d;%s;%d;%d;%d;%d;%d;%d;%s;%d;%s;%d;%d;%d;%d;%d;%d;%d;5" % [int(r["a"]), str(r["sl"]), int(r["rm"]), int(r["i0"]), int(r["i1"]), int(r["so"]), 
		int(r["n"]), 1 if bool(r["on"]) else 0, ",".join(sts), int(r.get("k", 0)), "+".join(PackedStringArray(r.get("ki", []))), int(r.get("sh", -1)), 
		int(r.get("pl", -1)), int(r.get("u0", 0)), int(r.get("u1", 0)), int(r.get("ue", -1)), int(r.get("tn", 0)), int(r.get("tt", 1))]


static func _int_ok(s: String) -> bool:
	return s.is_valid_int() and s.length() <= 6


static func parse_rule(code: String) -> Variant:
	if code.length() > RULE_CODE_MAX:
		return null
	var p: PackedStringArray = code.split(";")
	if p.size() == CODE_FIELDS_OLD:

		for i: int in [6, 7, 8]:
			if not _int_ok(p[i]):
				return null
		p = PackedStringArray([p[0], p[1], p[2], p[3], p[4], p[5], p[9], p[10], p[11]])
	if p.size() == CODE_FIELDS_9:
		p.append_array(PackedStringArray(["0", ""]))
	if p.size() == CODE_FIELDS_11:
		p.append_array(PackedStringArray(["-1", "2"]))
	if p.size() == CODE_FIELDS_13:
		if p[12] != "2":
			return null
		p = PackedStringArray(Array(p.slice(0, 12)) + ["-1", "3"])
	if p.size() == CODE_FIELDS_14:
		if p[13] != "3":
			return null
		p = PackedStringArray(Array(p.slice(0, 13)) + ["0", "0", "4"])
	if p.size() == CODE_FIELDS_16:
		if p[15] != "4":
			return null
		p = PackedStringArray(Array(p.slice(0, 15)) + ["-1", "0", "1", "5"])
	if p.size() != CODE_FIELDS:
		return null
	if p[18] != "5":
		return null
	for i: int in [0, 2, 3, 4, 5, 6, 7, 9, 11, 12, 13, 14, 15, 16, 17]:
		if not _int_ok(p[i]):
			return null
	var ki_in: Array = []
	if p[10] != "":
		for kid: String in p[10].split("+"):
			ki_in.append(kid)
	var st: Array = []
	if p[8] != "":
		for part: String in p[8].split(","):
			var kv: PackedStringArray = part.split(":")
			if kv.size() != 2 or not _int_ok(kv[1]):
				return null
			st.append([kv[0], int(kv[1])])
	return clean_rule({"a": int(p[0]), "sl": p[1], "rm": int(p[2]), "i0": int(p[3]), "i1": int(p[4]), "so": int(p[5]), 
		"n": int(p[6]), "on": p[7] == "1", "st": st, "k": int(p[9]), "ki": ki_in, "sh": int(p[11]), "pl": int(p[12]), "u0": int(p[13]), "u1": int(p[14]), 
		"ue": int(p[15]), "tn": int(p[16]), "tt": int(p[17])})



static func export_code(f: Dictionary) -> String:
	var lines: PackedStringArray = []
	for r: Dictionary in f.get("rules", []):
		lines.append(rule_code(r))
	var raw: PackedByteArray = "\n".join(lines).to_utf8_buffer()
	if raw.is_empty():
		return CODE_PREFIX + "0."
	var packed: PackedByteArray = raw.compress(FileAccess.COMPRESSION_DEFLATE)
	var b64: String = Marshalls.raw_to_base64(packed).replace("+", "-").replace("/", "_").replace("=", "")
	return CODE_PREFIX + str(raw.size()) + "." + b64



static func import_code(code: String) -> Variant:
	code = code.strip_edges()
	if code.length() > CODE_MAX or not code.begins_with(CODE_PREFIX):
		return null
	var rest: String = code.substr(CODE_PREFIX.length())
	var dot: int = rest.find(".")
	if dot <= 0 or not rest.substr(0, dot).is_valid_int():
		return null
	var size: int = int(rest.substr(0, dot))
	if size < 0 or size > MAX_RULES * RULE_CODE_MAX:
		return null
	var b64: String = rest.substr(dot + 1).replace("-", "+").replace("_", "/")
	while b64.length() % 4 != 0:
		b64 += "="
	if size == 0:
		return empty() if b64 == "" else null
	var packed: PackedByteArray = Marshalls.base64_to_raw(b64)
	if packed.is_empty():
		return null
	var raw: PackedByteArray = packed.decompress(size, FileAccess.COMPRESSION_DEFLATE) if size > 0 else PackedByteArray()
	if raw.size() != size:
		return null
	var text: String = raw.get_string_from_utf8()
	var out: = empty()
	if text == "":
		return out
	var lines: PackedStringArray = text.split("\n")
	if lines.size() > MAX_RULES:
		return null
	for ln: String in lines:
		var r: Variant = parse_rule(ln)
		if r == null:
			return null
		out["rules"].append(r)
	return out
