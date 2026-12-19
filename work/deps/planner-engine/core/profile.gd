class_name Profile
extends RefCounted












const SKINS: = {
	"knight": [{"id": "default", "name": "Sworn Knight", "shop": false}, {"id": "evil", "name": "Emberbound Knight", "shop": true, "aura": "crimson"}, {"id": "aura", "name": "Wrathborn", "shop": true, "aura": "wrath"}, {"id": "shadow", "name": "Shadow Knight", "shop": true, "aura": "sh_red"}, {"id": "dragon", "name": "Dragonsworn", "shop": true, "fx": "dragon", "ult": true}], 
	"ranger": [{"id": "default", "name": "Woodland Ranger", "shop": false}, {"id": "evil", "name": "Bloodshade Ranger", "shop": true, "fx": "feathers", "aura": "blood"}, {"id": "aura", "name": "Sunfire Hunter", "shop": true, "aura": "amber"}, {"id": "shadow", "name": "Nightshade Ranger", "shop": true, "aura": "sh_green"}, {"id": "thorn", "name": "Thornheart Warden", "shop": true, "fx": "thorn", "aura": "thorn", "ult": true}], 
	"mage": [{"id": "default", "name": "Tower Mage", "shop": false}, {"id": "evil", "name": "Voidcaller", "shop": true, "fx": "shards"}, 
		{"id": "astral", "name": "Astral Archmage", "shop": true}, {"id": "aura", "name": "Azure Ascendant", "shop": true, "aura": "azure"}, {"id": "shadow", "name": "Umbral Magus", "shop": true, "aura": "sh_cyan"}, 
		{"id": "frost", "name": "Frostcrown", "shop": true, "fx": "frost", "aura": "frost", "ult": true}], 
	"assassin": [{"id": "default", "name": "Shadow Assassin", "shop": false}, {"id": "evil", "name": "Crimson Wraith", "shop": true, "fx": "blades"}, {"id": "aura", "name": "Crimson Fury", "shop": true, "aura": "crimson"}, {"id": "shadow", "name": "Hollow Shade", "shop": true, "aura": "sh_violet"}, {"id": "fox", "name": "Ninetail", "shop": true, "fx": "fox", "aura": "fox", "ult": true}], 
	"monk": [{"id": "default", "name": "Wandering Monk", "shop": false}, {"id": "evil", "name": "Ashen Monk", "shop": true, "fx": "stones"}, {"id": "aura", "name": "Golden Sunfist", "shop": true, "aura": "gold"}, {"id": "shadow", "name": "Duskfist Monk", "shop": true, "aura": "sh_amber"}, {"id": "tiger", "name": "Tigerfist", "shop": true, "fx": "tiger", "aura": "tiger", "ult": true}], 
	"elementalist": [{"id": "default", "name": "Elementalist of the Ring", "shop": false}, {"id": "evil", "name": "Cinderwing", "shop": true, "fx": "wings"}, {"id": "aura", "name": "Violet Tempest", "shop": true, "aura": "violet"}, {"id": "shadow", "name": "Umbral Elementalist", "shop": true, "aura": "sh_ice"}, {"id": "prism", "name": "Prism Sovereign", "shop": true, "fx": "prism", "aura": "prism", "ult": true}], 
	"doomcaller": [{"id": "default", "name": "Doomcaller", "shop": false}, {"id": "gilded", "name": "Gilded Doomcaller", "shop": true, "fx": "gilded", "aura": "royal", "ult": true}]
}

const CLASS_ORDER: Array[String] = ["knight", "ranger", "mage", "assassin", "monk", "elementalist", "doomcaller"]


const BOARDS: Array[String] = ["stage", "level", "kills"]

const STAT_KEYS: Array[String] = ["kills", "deaths", "items", "gold", "bosses", "gems", "cor", "leg", "myth", "div"]



static func skin_of(st: Dictionary) -> String:
	var h: Dictionary = st.get("hero", {})
	var sk: String = str(h.get("skin", ""))
	return sk if skin_exists(str(h.get("cls", "")), sk) and sk != "default" else ""


static func skin_exists(cls: String, skin: String) -> bool:
	for e: Dictionary in SKINS.get(cls, []):
		if str(e["id"]) == skin:
			return true
	return false




static func weapon_look(st: Dictionary) -> Dictionary:
	var w: Variant = st.get("hero", {}).get("equip", {}).get("weapon")
	if not (w is Dictionary):
		return {}
	return {"base": str(w.get("base", "")), "wtype": str(w.get("wtype", ""))}


static func sprite_key(cls: String, skin: String = "") -> String:
	if skin == "" or skin == "default" or not skin_exists(cls, skin):
		return str(Defs.CLASSES[cls]["sprite"]) if Defs.CLASSES.has(cls) else "chars/knight"
	return "skins/%s/%s" % [skin, cls]



static func avatar_key(cls: String, skin: String = "") -> String:
	if skin == "" or skin == "default" or not skin_exists(cls, skin):
		return "avatars/" + cls
	return "skins/%s/%s/avatar" % [skin, cls]



static func skin_fx(cls: String, skin: String) -> String:
	for e: Dictionary in SKINS.get(cls, []):
		if str(e["id"]) == skin:
			return str(e.get("fx", ""))
	return ""



static func skin_aura(cls: String, skin: String) -> String:
	for e: Dictionary in SKINS.get(cls, []):
		if str(e["id"]) == skin:
			return str(e.get("aura", ""))
	return ""



static func splash_path(cls: String, skin: String) -> String:
	if skin == "" or skin == "default":
		return ""
	var p: = "res://assets/skins/%s/%s/splash.png" % [skin, cls]
	return p if ResourceLoader.exists(p) else ""


static func skin_name(cls: String, skin: String) -> String:
	for e: Dictionary in SKINS.get(cls, []):
		if str(e["id"]) == (skin if skin != "" else "default"):
			return str(e["name"])
	return ""




static var free_skins: = false


static func skin_owned(owned: Dictionary, cls: String, skin: String) -> bool:
	if free_skins and skin_exists(cls, skin):
		return true
	return skin == "" or skin == "default" or (skin_exists(cls, skin) and owned.has(cls + "/" + skin))



static func furthest(st: Dictionary) -> Array:

	if int(st.get("eb", 0)) > 0:
		return [ENDLESS_D, int(st["eb"]), 0]
	var rec: Dictionary = st.get("rec", {})
	for d: int in range(Defs.DIFFICULTIES.size() - 1, -1, -1):
		for idx: int in range(Defs.ZONE_COUNT * Defs.DEPTHS_PER_ZONE - 1, -1, -1):
			var zone: int = idx / Defs.DEPTHS_PER_ZONE + 1
			var depth: int = idx % Defs.DEPTHS_PER_ZONE + 1
			var key: String = "%d-%d" % [zone, depth] if d == 0 else "d%d:%d-%d" % [d, zone, depth]
			if rec.has(key) and int(rec[key][0]) > 0:
				return [d, zone, depth]
	return [0, 0, 0]



static func furthest_on(st: Dictionary, d: int) -> Array:
	var rec: Dictionary = st.get("rec", {})
	var far: = [0, 0, 0]
	for idx: int in Defs.ZONE_COUNT * Defs.DEPTHS_PER_ZONE:
		var zone: int = idx / Defs.DEPTHS_PER_ZONE + 1
		var depth: int = idx % Defs.DEPTHS_PER_ZONE + 1
		var key: String = "%d-%d" % [zone, depth] if d == 0 else "d%d:%d-%d" % [d, zone, depth]
		if rec.has(key) and int(rec[key][0]) > 0:
			far = [zone, depth, int(far[2]) + 1]
	return far


const ENDLESS_D: = 3



static func diff_open(st: Dictionary, d: int) -> bool:
	if d == 0:
		return true
	var unl2: Array = st.get("unl2", [])
	return d - 1 < unl2.size() and int(unl2[d - 1][0]) > 0



static func stage_score(f: Array) -> int:
	if int(f[1]) <= 0:
		return 0
	return int(f[0]) * 100 + (int(f[1]) - 1) * Defs.DEPTHS_PER_ZONE + int(f[2])



static func hero_entry(st: Dictionary, slot: int = -1) -> Dictionary:
	var h: Dictionary = st["hero"]
	var stats: Dictionary = st.get("stats", {})
	var f: Array = furthest(st)
	return {"slot": slot, "name": str(h.get("name", "")), "cls": str(h["cls"]), "skin": skin_of(st), "lvl": int(h["lvl"]), "plvl": int(h.get("plvl", 0)), 
		"far": f, "stage": stage_score(f), "ticks": int(st.get("tick", 0)), "kills": int(stats.get("kills", 0)), 
		"deaths": int(stats.get("deaths", 0))}



static func score(entry: Dictionary, board: String) -> int:
	match board:
		"level":
			return int(entry["lvl"]) * 100000 + int(entry["plvl"])
		"kills":
			return int(entry["kills"])
	return int(entry["stage"])




static func ranking(chars: Array, board: String, cls: String = "") -> Array:
	var rows: Array = []
	for i in chars.size():
		if typeof(chars[i]) != TYPE_DICTIONARY:
			continue
		var e: Dictionary = hero_entry(chars[i], i)
		if cls != "" and str(e["cls"]) != cls:
			continue
		e["score"] = score(e, board)
		rows.append(e)
	rows.sort_custom( func(a: Dictionary, b: Dictionary) -> bool:
		if int(a["score"]) != int(b["score"]):
			return int(a["score"]) > int(b["score"])
		if int(a["ticks"]) != int(b["ticks"]):
			return int(a["ticks"]) < int(b["ticks"])
		return int(a["slot"]) < int(b["slot"]))
	for i in rows.size():
		rows[i]["rank"] = i + 1
	return rows




static func totals(chars: Array) -> Dictionary:
	var out: = {"heroes": 0, "ticks": 0, "lvl": 0, "plvl": 0, "far": [0, 0, 0], "stage": 0, "best": -1, "runs": 0, "classes": {}}
	for key: String in STAT_KEYS:
		out[key] = 0
	var best_ticks: = 0
	for i in chars.size():
		if typeof(chars[i]) != TYPE_DICTIONARY:
			continue
		var st: Dictionary = chars[i]
		var e: Dictionary = hero_entry(st, i)
		out["heroes"] = int(out["heroes"]) + 1
		out["ticks"] = int(out["ticks"]) + int(e["ticks"])
		out["lvl"] = maxi(int(out["lvl"]), int(e["lvl"]))
		out["plvl"] = maxi(int(out["plvl"]), int(e["plvl"]))
		out["classes"][str(e["cls"])] = true

		if int(out["best"]) < 0 or int(e["stage"]) > int(out["stage"]) or (int(e["stage"]) == int(out["stage"]) and int(e["ticks"]) < best_ticks):
			out["stage"] = int(e["stage"])
			out["far"] = e["far"]
			out["best"] = i
			best_ticks = int(e["ticks"])
		var stats: Dictionary = st.get("stats", {})
		for key: String in STAT_KEYS:
			out[key] = int(out[key]) + int(stats.get(key, 0))
		for rk: String in st.get("rec", {}):
			out["runs"] = int(out["runs"]) + int(st["rec"][rk][0])
	return out
