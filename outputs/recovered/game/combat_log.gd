class_name CombatLog
extends RefCounted







const KEEP: = 500
const DEATHS_KEEP: = 20
const RECENT_TICKS: = 100
const LAST_HITS: = 10














var lines: Array = []
var deaths: Array = []
var version: = 0
var death_n: = 0
var _recent: Array = []






var meter: = {"stage": _meter_new(), "all": _meter_new()}
var meter_v: = 0
var _mt_tick: = -1
var _mt_stage: = ""
const METER_GAP_TICKS: = 15


static func _meter_new() -> Dictionary:
	return {"src": {}, "ms": 0, "total": 0}



func meter_reset(scope: String = "all") -> void :
	meter[scope] = _meter_new()
	meter_v += 1


func _meter_add(key: String, d: int, crit: bool, type: String, rolls: bool = true) -> void :
	if d <= 0 or key == "":
		return
	for scope: String in ["stage", "all"]:
		var m: Dictionary = meter[scope]
		var row: Array = m["src"].get(key, [0, 0, 0, type, 0])
		if row.size() < 5:
			row.append(0)
		row[0] = Sim.sat_add(int(row[0]), d)
		row[4] = int(row[4]) + (1 if rolls else 0)
		row[1] = int(row[1]) + 1
		row[2] = int(row[2]) + (1 if crit else 0)
		if str(row[3]) == "":
			row[3] = type
		m["src"][key] = row
		m["total"] = Sim.sat_add(int(m["total"]), d)
	meter_v += 1



func _meter_time(sim: Sim) -> void :
	var tick: int = int(sim.st["tick"])
	var dt: int = 0 if _mt_tick < 0 else clampi(tick - _mt_tick, 0, METER_GAP_TICKS)
	_mt_tick = tick
	if dt <= 0 or str(sim.st.get("phase", "")) == "dead":
		return
	var alive: = false
	for e: Dictionary in sim.st["enemies"]:
		if int(e["hp"]) > 0:
			alive = true
			break
	if not alive:
		return
	for scope: String in ["stage", "all"]:
		meter[scope]["ms"] = int(meter[scope]["ms"]) + dt * Defs.TICK_MS



func meter_rows(scope: String) -> Array:
	var out: Array = []
	var src: Dictionary = meter[scope]["src"]
	for k: String in src:
		var r: Array = src[k]
		out.append([k, int(r[0]), int(r[1]), int(r[2]), str(r[3]), int(r[4]) if r.size() > 4 else int(r[1])])
	out.sort_custom( func(a: Array, b: Array) -> bool: return int(a[1]) > int(b[1]) or (int(a[1]) == int(b[1]) and str(a[0]) < str(b[0])))
	return out



static func meter_name(key: String) -> String:
	var p: PackedStringArray = key.split(":")
	match p[0]:
		"ab":
			return L.ab(p[1]) if Defs.ABILITIES.has(p[1]) else p[1]
		"amb":
			return L.t("log_ambush", [L.ab(p[1]) if Defs.ABILITIES.has(p[1]) else p[1]])
		"bf", "st":
			return L.status_name(p[1]) if Defs.STATUS.has(p[1]) or Defs.BUFFS.has(p[1]) else p[1]
		"px":
			var n: String = proc_name(p[2] if p.size() > 2 else "", p[1])
			return n if n != "" else L.t("log_effect")
		"thorns":
			return L.t("log_thorns")
	return L.t("log_effect")



static func meter_icon(key: String) -> String:
	var p: PackedStringArray = key.split(":")
	if p[0] == "ab" and Defs.ABILITIES.has(p[1]):
		return "icons/k/" + str(Defs.ABILITIES[p[1]]["icon"])
	if p[0] == "amb":
		return "icons/k/" + str(Defs.BUFFS["veil"]["icon"])
	if p[0] in ["bf", "st"]:
		var d: Dictionary = Defs.STATUS.get(p[1], Defs.BUFFS.get(p[1], {}))
		if d.has("icon") and str(d["icon"]) != "":
			return "icons/k/" + str(d["icon"])
	return ""


func clear() -> void :
	lines = []
	_recent = []
	version += 1


static func _clock() -> String:
	var t: Dictionary = Time.get_time_dict_from_system()
	return "%02d:%02d:%02d" % [int(t["hour"]), int(t["minute"]), int(t["second"])]


static func proc_name(src: String, from: String) -> String:
	match from:
		"b":
			return L.x(str(BlessData.BLESSINGS.get(src, {}).get("name", src)))
		"u":
			return L.x(str(WikiData.UNIQUES.get(src, {}).get("name", src)))
		"k":
			return L.x(str(KonData.ITEMS.get(src, {}).get("name", src)))
		"m":
			return L.x(str(MinionData.MINIONS.get(src, {}).get("name", src)))
		"st":
			return L.t(src) if L.has(src) else src
		"r":
			return L.x(str(KitData.REACTIONS.get(src, {}).get("name", src)))
	if Defs.TALENTS.has(src):
		return L.x(str(Defs.TALENTS[src].get("name", src)))
	return ""


func _name_at(sim: Sim, i: int) -> String:
	var en: Array = sim.st["enemies"]
	if i < 0 or i >= en.size():
		return ""
	return str(en[i]["t"])


func _push(line: Dictionary, clock: String) -> void :
	line["c"] = clock
	lines.append(line)
	if lines.size() > KEEP:
		lines = lines.slice(lines.size() - KEEP)



func feed(sim: Sim, events: Array) -> void :
	if sim == null:
		return
	_meter_time(sim)
	if events.is_empty():
		return
	var clock: = ""
	var tick: int = int(sim.st["tick"])
	var before: int = lines.size() + deaths.size()
	for ev: Dictionary in events:
		var kind: String = str(ev.get("e", ""))
		_meter_event(sim, ev, kind)
		if not (kind in ["skill", "proc", "dot", "thorns", "eatk", "hdot", "miss", "potion", "eheal", "die", "hdie", "spawn", "depth", "lvl", "plvl", "revive", "phoenix"]):
			continue
		if clock == "":
			clock = _clock()
		match kind:
			"skill":
				var hits: Array = ev.get("hits", [])
				var total: = 0
				var crits: = 0
				var n: = 0
				var first: = -1
				for h: Variant in hits:
					if typeof(h) != TYPE_ARRAY or h.size() < 2 or int(h[1]) <= 0:
						continue

					if h.size() > 3 and typeof(h[3]) == TYPE_STRING:
						var pf: PackedStringArray = str(h[3]).split(":", true, 1)
						_push({"k": "proc", "src": proc_name(pf[1] if pf.size() > 1 else "", pf[0]), "to": _name_at(sim, int(h[0])), "d": int(h[1]), 
							"t": str(h[4]) if h.size() > 4 else str(ev.get("k", ""))}, clock)
						continue
					total = Sim.sat_add(total, int(h[1]))
					n += 1
					if h.size() > 2 and bool(h[2]):
						crits += 1
					if first < 0:
						first = int(h[0])
				if n > 0:
					_push({"k": "out", "id": str(ev.get("id", "")), "n": n, "to": _name_at(sim, first), "d": total, "crit": crits, "t": str(ev.get("k", ""))}, clock)
			"proc":
				if int(ev.get("d", 0)) > 0:
					_push({"k": "proc", "src": proc_name(str(ev.get("s", "")), str(ev.get("f", ""))), "to": _name_at(sim, int(ev.get("i", -1))), "d": int(ev["d"]), "t": str(ev.get("k", ""))}, clock)
			"dot":
				if int(ev.get("d", 0)) > 0:
					_push({"k": "dot", "s": str(ev.get("s", "")), "to": _name_at(sim, int(ev.get("i", -1))), "d": int(ev["d"]), "crit": bool(ev.get("c", false))}, clock)
			"thorns":
				if int(ev.get("d", 0)) > 0:
					_push({"k": "thorn", "to": _name_at(sim, int(ev.get("i", -1))), "d": int(ev["d"])}, clock)
			"eatk":
				var by: String = _name_at(sim, int(ev.get("i", -1)))
				if int(ev.get("d", 0)) <= 0:

					_push({"k": "miss", "by": by, "how": "absorb"}, clock)
					continue
				var line: = {"k": "in", "by": by, "ab": str(ev.get("a", "")), "d": int(ev.get("d", 0)), "t": str(ev.get("t", "physical")), "crit": bool(ev.get("c", false)), 
					"x": int(ev.get("x", 0)), "xt": str(ev.get("xt", "")), "zone": bool(ev.get("z", false))}
				_push(line, clock)
				_recent.append({"tick": tick, "by": by, "ab": line["ab"], "d": line["d"], "t": line["t"], "crit": line["crit"], "x": line["x"], "xt": line["xt"], "dot": false})
			"hdot":
				if int(ev.get("d", 0)) > 0:
					var sid: String = str(ev.get("s", ""))
					_push({"k": "hdot", "s": sid, "d": int(ev["d"])}, clock)
					var dt: String = "physical"
					if DeskData.ESTATUS.has(sid) and DeskData.ESTATUS[sid].has("dot"):
						dt = str(DeskData.ESTATUS[sid]["dot"][2])
					_recent.append({"tick": tick, "by": sid, "ab": "", "d": int(ev["d"]), "t": dt, "crit": false, "x": 0, "xt": "", "dot": true})
			"miss":
				_push({"k": "miss", "by": _name_at(sim, int(ev.get("i", -1))), "how": str(ev.get("k", "dodge"))}, clock)
			"potion":
				_push({"k": "heal", "d": int(ev.get("n", 0))}, clock)
			"eheal":
				_push({"k": "eheal", "by": _name_at(sim, int(ev.get("i", -1))), "d": int(ev.get("n", 0))}, clock)
			"die":
				_push({"k": "kill", "to": _name_at(sim, int(ev.get("i", -1))), "lead": 2 if ev.get("boss", false) else (1 if ev.get("mini", false) else 0)}, clock)
			"hdie":
				_push({"k": "died", "by": str(ev.get("by", ""))}, clock)
				_death(sim, str(ev.get("by", "")), tick, clock)
			"spawn":
				_push({"k": "info", "id": "wave", "a": int(sim.st.get("wave", 0)), "b": Defs.stage_waves(int(sim.st["zone"]), int(sim.st["depth"]))}, clock)
			"depth":
				_push({"k": "info", "id": "clear", "a": int(ev.get("zone", 0)), "b": int(ev.get("depth", 0))}, clock)
			"lvl":
				_push({"k": "info", "id": "lvl", "a": int(ev.get("lvl", 0)), "b": 0}, clock)
			"plvl":
				_push({"k": "info", "id": "plvl", "a": int(ev.get("lvl", 0)), "b": 0}, clock)
			"revive":
				_push({"k": "info", "id": "revive", "a": 0, "b": 0}, clock)
			"phoenix":
				_push({"k": "info", "id": "phoenix", "a": 0, "b": 0}, clock)
	while not _recent.is_empty() and int(_recent[0]["tick"]) < tick - RECENT_TICKS * 3:
		_recent.pop_front()
	if lines.size() + deaths.size() != before or clock != "":
		version += 1



func _meter_event(sim: Sim, ev: Dictionary, kind: String) -> void :
	match kind:
		"skill":
			var id: String = str(ev.get("id", ""))
			var key: String = ("ab:" + id) if Defs.ABILITIES.has(id) else ("bf:" + id if Defs.BUFFS.has(id) else "")
			if ev.get("amb", false) and Defs.ABILITIES.has(id):
				key = "amb:" + id
			var type: String = str(ev.get("k", ""))
			if type == "" and Defs.ABILITIES.has(id):
				type = str(Defs.ABILITIES[id].get("type", ""))
			for h: Variant in ev.get("hits", []):
				if typeof(h) == TYPE_ARRAY and h.size() > 3 and typeof(h[3]) == TYPE_STRING:

					var mf: PackedStringArray = str(h[3]).split(":", true, 1)
					_meter_add("px:%s:%s" % [mf[0], mf[1] if mf.size() > 1 else ""], int(h[1]), false, str(h[4]) if h.size() > 4 else type, false)
					continue
				if typeof(h) == TYPE_ARRAY and h.size() >= 2:


					_meter_add(key, int(h[1]), h.size() > 2 and bool(h[2]), type, h.size() < 4)
		"proc":
			_meter_add("px:%s:%s" % [str(ev.get("f", "")), str(ev.get("s", ""))], int(ev.get("d", 0)), false, str(ev.get("k", "")), false)
		"dot":
			var sid: String = str(ev.get("s", ""))
			_meter_add("st:" + sid, int(ev.get("d", 0)), bool(ev.get("c", false)), str(Defs.STATUS.get(sid, {}).get("type", "")))
		"thorns":
			_meter_add("thorns", int(ev.get("d", 0)), false, "physical", false)
		"spawn":

			var at: String = "%d|%d|%d" % [int(sim.st["zone"]), int(sim.st["depth"]), sim.difficulty()]
			if at != _mt_stage or int(sim.st.get("wave", 0)) <= 1:
				_mt_stage = at
				meter_reset("stage")



func _death(sim: Sim, by: String, tick: int, clock: String) -> void :
	var st: Dictionary = sim.st
	var window: Array = _recent.filter( func(r: Dictionary) -> bool: return int(r["tick"]) >= tick - RECENT_TICKS)
	var total: = 0
	var types: = {}
	var srcs: = {}
	for r: Dictionary in window:
		var main: int = int(r["d"]) - int(r["x"])
		total = Sim.sat_add(total, int(r["d"]))
		types[str(r["t"])] = int(types.get(str(r["t"]), 0)) + main
		if int(r["x"]) > 0:
			types[str(r["xt"])] = int(types.get(str(r["xt"]), 0)) + int(r["x"])
		var key: String = "%s|%s|%d" % [str(r["by"]), str(r["ab"]), 1 if r["dot"] else 0]
		var s: Array = srcs.get(key, [0, 0])
		srcs[key] = [Sim.sat_add(int(s[0]), int(r["d"])), int(s[1]) + 1]
	var type_list: Array = []
	for t: String in types:
		if int(types[t]) > 0:
			type_list.append([t, int(types[t])])
	type_list.sort_custom( func(a: Array, b: Array) -> bool: return int(a[1]) > int(b[1]))
	var src_list: Array = []
	for key: String in srcs:
		var p: PackedStringArray = key.split("|")
		src_list.append([p[0], p[1], p[2] == "1", int(srcs[key][0]), int(srcs[key][1])])
	src_list.sort_custom( func(a: Array, b: Array) -> bool: return int(a[3]) > int(b[3]))
	var last: Array = []
	for r: Dictionary in window.slice(maxi(0, window.size() - LAST_HITS)):
		last.append({"s": (tick - int(r["tick"])) * Defs.TICK_MS, "by": str(r["by"]), "ab": str(r["ab"]), "d": int(r["d"]), "t": str(r["t"]), "crit": bool(r["crit"]), 
			"x": int(r["x"]), "xt": str(r["xt"]), "dot": bool(r["dot"])})
	var zone: int = int(st["zone"])
	var depth: int = int(st["depth"])
	var diff: int = sim.difficulty()
	var lvl_e: int = Defs.enemy_level(zone, depth, diff)
	var inf: Array = Defs.infusion(zone, depth, diff)
	var span: int = 0 if window.is_empty() else (tick - int(window[0]["tick"])) * Defs.TICK_MS
	var rec: = {"clock": clock, "at": int(Time.get_unix_time_from_system()), "zone": zone, "depth": depth, "diff": diff, "lvl": int(st["hero"]["lvl"]), "by": by, 
		"hp": int(sim.hs["max_hp"]), "total": total, "span": span, "types": type_list, "srcs": src_list.slice(0, 6), "last": last, 
		"armor_bp": Defs.armor_reduction_bp(int(sim.hs["armor"]), lvl_e), "mres_bp": Defs.armor_reduction_bp(int(sim.hs["mres"]), lvl_e), 
		"inf": [str(inf[0]), int(inf[1])], "res": int(sim.hs.get("res_%s_bp" % str(inf[0]), 0)), "row": int(st.get("deaths_row", 0)), "cor": sim.corrupted()}
	deaths.push_front(rec)
	if deaths.size() > DEATHS_KEEP:
		deaths.resize(DEATHS_KEEP)
	_recent = []
	death_n += 1



func load_deaths(list: Variant) -> void :
	deaths = []
	if typeof(list) == TYPE_ARRAY:
		for d: Variant in list:
			if typeof(d) == TYPE_DICTIONARY and d.has("by") and d.has("types") and d.has("srcs") and d.has("last") and typeof(d["types"]) == TYPE_ARRAY\
			and typeof(d["srcs"]) == TYPE_ARRAY and typeof(d["last"]) == TYPE_ARRAY and typeof(d.get("inf")) == TYPE_ARRAY and d["inf"].size() == 2:
				deaths.append(Sim._ints(d))
	if deaths.size() > DEATHS_KEEP:
		deaths.resize(DEATHS_KEEP)
	version += 1
