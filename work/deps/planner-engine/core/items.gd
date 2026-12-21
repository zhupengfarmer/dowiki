class_name Items
extends RefCounted
























static func value_at(key: String, ilvl: int, rar: int, spread: int, q: int = 0, ix: int = 0) -> int:
	if key == "potions":
		return 1
	var st: Array = Defs.ITEM_STATS[key]
	var il: int = ilvl * (Defs.ITEM_LEVELS_PER_LEVEL + q) + ix

	if Defs.CAPPED_STAT_KEYS.has(key):
		il = mini(il, Defs.CAPPED_STAT_IL)
	var num: int = int(st[0]) * il * (100 + int(Defs.RARITY_BONUS_PCT[rar])) * spread
	if str(st[1]) == "bp":

		return maxi(1, Defs.round_div(num, 1000000000)) * 100
	return maxi(1, Defs.round_div(num, 100000000000))




const MINION_NERF_PCT: = 80

static func minion_nerf_walk(v: Variant) -> int:
	var n: = 0
	if typeof(v) == TYPE_DICTIONARY:
		var d: Dictionary = v
		if typeof(d.get("stats")) == TYPE_DICTIONARY and d.has("slot"):
			var st: Dictionary = d["stats"]
			if st.has("minion_bp") and int(st["minion_bp"]) > 0:
				st["minion_bp"] = bp_whole(int(st["minion_bp"]) * MINION_NERF_PCT / 100)
				n += 1
		if typeof(d.get("cube")) == TYPE_DICTIONARY and typeof(d["cube"].get("s")) == TYPE_ARRAY:
			for cs: Variant in d["cube"]["s"]:
				if typeof(cs) == TYPE_DICTIONARY and str(cs.get("k", "")) == "minion_bp" and int(cs.get("v", 0)) > 0:
					cs["v"] = bp_whole(int(cs["v"]) * MINION_NERF_PCT / 100)
					n += 1
		for k: Variant in d:
			if str(k) == "stats" or str(k) == "cube":
				continue
			var c: Variant = d[k]
			if typeof(c) == TYPE_DICTIONARY or typeof(c) == TYPE_ARRAY:
				n += minion_nerf_walk(c)
	elif typeof(v) == TYPE_ARRAY:
		for c: Variant in v:
			if typeof(c) == TYPE_DICTIONARY or typeof(c) == TYPE_ARRAY:
				n += minion_nerf_walk(c)
	return n



static func bp_whole(v: int) -> int:
	if v <= 0:
		return v
	return maxi(100, Defs.round_div(v, 100) * 100)



static func roll_value(rng: DRng, key: String, ilvl: int, rar: int, ancient: bool, q: int = 0, ix: int = 0) -> int:
	return value_at(key, ilvl, rar, Defs.VARIATION_MAX_PM if ancient else rng.range_i(Defs.VARIATION_MIN_PM, Defs.VARIATION_MAX_PM), q, ix)



static func item_level(item: Dictionary) -> int:
	return int(item["ilvl"]) * (Defs.ITEM_LEVELS_PER_LEVEL + int(item.get("q", 0))) + int(item.get("ix", 0))



static func weapon_damage_at(ilvl: int, rar: int, spread: int, speed: int, q: int = 0, ix: int = 0) -> int:
	var num: int = (2 * (ilvl * (Defs.ITEM_LEVELS_PER_LEVEL + q) + ix) + Defs.WEAPON_DMG_FLAT * 10) * (100 + int(Defs.RARITY_BONUS_PCT[rar])) * spread
	return maxi(1, Defs.round_div(num, 10000 * speed))


static func icon_for(rng: DRng, slot: String, cls: String, ilvl: int, top: bool) -> String:
	var per_class: Dictionary = Defs.GEAR_ICONS[slot]
	var icons: Array = per_class[cls] if per_class.has(cls) else per_class["any"]
	var idx: int = (ilvl - 1) * icons.size() / Defs.MAX_LEVEL + rng.range_i(-1, 1)
	if top:
		idx = icons.size() - 1 - rng.range_i(0, mini(1, icons.size() - 1))
	return "g/" + str(icons[clampi(idx, 0, icons.size() - 1)])








static var _pool_cache: Dictionary = {}


static func _shared_mythics() -> Array:
	var out: Array = []
	for e: Array in WikiData.MYTHIC_POOL["knight"]:
		var everywhere: = true
		for c: String in WikiData.MYTHIC_POOL.keys():
			var found: = false
			for f: Array in WikiData.MYTHIC_POOL[c]:
				if str(f[0]) == str(e[0]):
					found = true
			everywhere = everywhere and found
		if everywhere:
			out.append(e)
	return out


static func mythic_pool(cls: String) -> Array:
	if WikiData.MYTHIC_POOL.has(cls):
		return WikiData.MYTHIC_POOL[cls]
	if not _pool_cache.has("m"):
		_pool_cache["m"] = _shared_mythics()
	return _pool_cache["m"]


static func divine_uq_pool(cls: String) -> Array:
	return WikiData.DIVINE_POOL.get(cls, [])


static func legend_slots(n: int, cls: String) -> Array:
	var by_cls: Dictionary = WikiData.LEGEND_POOLS[n]["cls"]
	if by_cls.has(cls):
		return by_cls[cls]
	var key: = "l%d" % n
	if _pool_cache.has(key):
		return _pool_cache[key]
	var wt: Array = Defs.CLASSES[cls]["weapons"] if Defs.CLASSES.has(cls) else []
	var out: Array = []
	for e: Array in by_cls["knight"]:
		if str(e[0]) != "weapon":
			out.append(e)
	var maces: Array = []
	for c: String in by_cls.keys():
		for e: Array in by_cls[c]:
			if str(e[0]) == "weapon":
				for it: Array in e[2]:
					if str(WikiData.UNIQUES[it[0]].get("wtype", "")) in wt and not maces.any( func(x: Array) -> bool: return x[0] == it[0]):
						maces.append([it[0], 1000])
	if not maces.is_empty():
		out.append(["weapon", 1000, maces])
	_pool_cache[key] = out
	return out


static func divine_wtype(cls: String) -> String:
	if DivineData.WEAPON_BASES.has(cls):
		return str(DivineData.WEAPON_BASES[cls]["wtype"])
	return str(Defs.CLASSES[cls]["weapons"][0])


static func pick_unique(rng: DRng, rar: int, cls: String, slot: String, lvl: int) -> String:
	if rar >= Defs.Rarity.MYTHIC:
		var ids: Array = []
		var shares: Array = []
		for e: Array in (divine_uq_pool(cls) if rar >= Defs.Rarity.DIVINE else mythic_pool(cls)):
			if slot == "" or str(WikiData.UNIQUES[e[0]]["slot"]) == slot:
				ids.append(e[0])
				shares.append(int(e[1]))
		if not ids.is_empty():
			return str(ids[rng.weighted(shares)])
	var at: = 0
	for n in WikiData.LEGEND_POOLS.size():
		if int(WikiData.LEGEND_POOLS[n]["min"]) <= lvl:
			at = n

	for n in range(at, WikiData.LEGEND_POOLS.size()):
		var slots: Array = legend_slots(n, cls)
		var entry: Array = []
		if slot == "":
			var shares: Array = []
			for e: Array in slots:
				shares.append(int(e[1]))
			entry = slots[rng.weighted(shares)]
		else:
			for e: Array in slots:
				if str(e[0]) == slot:
					entry = e
		if entry.is_empty():
			continue
		var weights: Array = []
		for it: Array in entry[2]:
			weights.append(int(it[1]))
		return str(entry[2][rng.weighted(weights)][0])
	return ""




static func generate(rng: DRng, ilvl: int, rar: int, hero_cls: String, slot: String = "", cls: String = "?", 
		ancient_bp: int = Defs.ANCIENT_BP, own_bp: int = Defs.OWN_CLASS_BP, q: int = 0, top_il: int = 0, force_uq: String = "", il_exact: bool = false) -> Dictionary:
	if WikiData.UNIQUES.has(force_uq):
		rar = maxi(rar, int(WikiData.UNIQUES[force_uq]["rar"]))
	var forced_slot: = slot
	if slot == "":
		slot = Defs.SLOTS[rng.weighted(Defs.SLOT_WEIGHTS)]
	var jewelry: bool = slot == "necklace" or slot == "ring"
	if cls == "?":
		cls = hero_cls
		if not rng.chance_bp(own_bp):
			var others: Array = []
			for c: String in Defs.CLASS_KEYS:
				if c != hero_cls:
					others.append(c)
			cls = rng.pick(others)

	if slot == "weapon" and rar >= Defs.Rarity.MYTHIC and not DivineData.WEAPON_BASES.has(cls):
		cls = "knight"
	var ancient: bool = rar >= Defs.Rarity.LEGENDARY and rng.chance_bp(ancient_bp)


	var uq: = ""


	if rar >= Defs.Rarity.DIVINE:
		force_uq = ""
	if rar >= Defs.Rarity.LEGENDARY and rar < Defs.Rarity.DIVINE:

		uq = force_uq if WikiData.UNIQUES.has(force_uq) else pick_unique(rng, rar, cls, forced_slot, ilvl)
		if uq != "":
			slot = str(WikiData.UNIQUES[uq]["slot"])
			jewelry = slot == "necklace" or slot == "ring"


	var ix: = 0
	if top_il > 0:
		ix = maxi(0, top_il - (0 if ancient or il_exact else rng.range_i(0, Defs.DIFF_ITEM_LEVEL_SPREAD)) - ilvl * (Defs.ITEM_LEVELS_PER_LEVEL + q))
	var item: = {"id": 0, "slot": slot, "ilvl": ilvl, "rar": rar, "cls": "" if jewelry else cls, "ancient": ancient, 
		"up": 0, "lock": false, "stats": {}, "affixes": [], "sec": [], "base": "", "wtype": "", "nm": 0, "q": q}
	if ix > 0:
		item["ix"] = ix
	var stats: Dictionary = item["stats"]
	var pool: Dictionary = Defs.ITEM_POOLS[slot]

	for key: String in pool["fixed"]:
		if key == "wdmg":

			var speed: int = rng.range_i(Defs.WEAPON_SPEED_MIN, Defs.WEAPON_SPEED_MAX)
			var spread: int = Defs.VARIATION_MAX_PM if ancient else rng.range_i(Defs.VARIATION_MIN_PM, Defs.VARIATION_MAX_PM)
			stats["wspd"] = speed
			stats["wdmg"] = weapon_damage_at(ilvl, rar, spread, speed, q, ix)
		else:
			stats[key] = roll_value(rng, key, ilvl, rar, ancient, q, ix)
	if uq != "":
		item["uq"] = uq
	if slot == "weapon":
		var wtype: String = rng.pick(Defs.CLASSES[cls]["weapons"])
		if uq != "":
			wtype = str(WikiData.UNIQUES[uq]["wtype"])
		if rar >= Defs.Rarity.DIVINE:
			wtype = divine_wtype(cls)
		item["wtype"] = wtype
		if rar >= Defs.Rarity.DIVINE:
			item["base"] = "w/legend_%s_%d" % [wtype, int(Defs.LEGEND_ICONS[wtype])]
		elif rar >= Defs.Rarity.LEGENDARY:
			item["base"] = "w/legend_%s_%d" % [wtype, rng.range_i(1, int(Defs.LEGEND_ICONS[wtype]))]
		else:
			var n: int = 1 + (ilvl - 1) * (Defs.WEAPON_ICONS - 1) / (Defs.MAX_LEVEL - 1) + rng.range_i(-1, 1)
			item["base"] = "w/%s_%d" % [wtype, clampi(n, 1, Defs.WEAPON_ICONS)]
	else:
		item["base"] = icon_for(rng, slot, cls, ilvl, rar >= Defs.Rarity.LEGENDARY)


	var stat_cls: String = cls




	var pick: DRng = null
	for group: Array in [["primary", int(Defs.RARITY_PRIMARY[rar])], ["secondary", int(Defs.RARITY_SECONDARY[rar])]]:
		for i in int(group[1]):
			if not _roll_affix(rng, item, str(group[0]), stat_cls, [], ForgeData.TIERS, pick):
				break

	var cap: int = int(Defs.GREATER_MAX[rar])
	if cap > 0:
		var prim: Array = primary_keys(item)
		if cap >= prim.size():
			for key: String in prim:
				if rng.chance_bp(int(Defs.GREATER_BP[rar])):
					make_greater(item, key)
		else:
			for n in cap:
				if rng.chance_bp(int(Defs.GREATER_BP[rar])):
					var free: Array = []
					for key: String in prim:
						if not is_greater(item, key):
							free.append(key)
					if not free.is_empty():
						make_greater(item, str(rng.pick(free)))
	item["nm"] = rng.range_i(0, Defs.LEGEND_NAMES - 1)
	if rar >= Defs.Rarity.DIVINE:
		item["dv"] = ""
	return item





static func _roll_affix(rng: DRng, item: Dictionary, group: String, stat_cls: String, family: Array = [], floor_t: int = ForgeData.TIERS, pick_rng: DRng = null) -> bool:
	var pr: DRng = pick_rng if pick_rng != null else rng
	var stats: Dictionary = item["stats"]
	var pool: Dictionary = Defs.ITEM_POOLS[str(item["slot"]).trim_suffix("2")]
	var keys: Array = []
	var weights: Array = []
	for key: String in pool[group]:
		if not Defs.stat_allowed(key, stat_cls):
			continue
		if not family.is_empty() and not (key in family):
			continue
		if key == "potions" and (item.has("uq") or item.get("aby", false)):
			continue
		if key == "edmg":
			if not _free_dmg_types(stats, stat_cls).is_empty():
				keys.append(key)
				weights.append(Defs.EDMG_WEIGHT)
		elif not stats.has(_stat_key(key, stat_cls)):
			keys.append(key)
			weights.append(1)
	if keys.is_empty() and group == "secondary" and family.is_empty():
		for key: String in Defs.SECONDARY_FALLBACK:
			if not stats.has(key):
				keys.append(key)
				weights.append(1)
	if keys.is_empty():
		return false
	var key: String = keys[pr.weighted(weights)]
	var stat_key: String = _stat_key(key, stat_cls)
	if key == "edmg":
		stat_key = "dmg_%s_bp" % str(pr.pick(_free_dmg_types(stats, stat_cls)))
	if item.get("aby", false):


		var lspread: int = Defs.VARIATION_MAX_PM if bool(item.get("ancient", false)) else rng.range_i(900, Defs.VARIATION_MAX_PM)
		stats[stat_key] = value_at(key, int(item["ilvl"]), int(item["rar"]), lspread, int(item.get("q", 0)), int(item.get("ix", 0)))
		item["affixes"].append(stat_key)
		if group == "secondary":
			item["sec"].append(stat_key)
		return true

	var shiny: bool = ForgeData.is_shiny(item)
	var t: int = ForgeData.roll_tier(rng, item_level(item), floor_t, shiny)
	var spread: int = ForgeData.roll_spread(rng, t)
	if bool(item.get("ancient", false)):
		t = 1
		spread = Defs.VARIATION_MAX_PM
	stats[stat_key] = value_at(key, int(item["ilvl"]), int(item["rar"]), spread, int(item.get("q", 0)), int(item.get("ix", 0)))
	if not item.has("tr"):
		item["tr"] = {}
	item["tr"][stat_key] = t
	item["affixes"].append(stat_key)
	if group == "secondary":
		item["sec"].append(stat_key)
	return true



static func reforge_error(item: Dictionary, key: String, hero_cls: String) -> String:
	if is_fixed(item):
		return "bless_fixed"
	if is_blank(item):
		return "divine_unknown" if int(item["rar"]) == Defs.Rarity.DIVINE else "mythic_unknown"
	if is_kon(item):
		return "kon_fixed"
	if corrupted(item):
		return "corrupted"
	if item.get("aby", false):
		return "reforge_abyssal"
	if int(item["rar"]) < Defs.REFORGE_MIN_RAR:
		return "reforge_rarity"
	if not (key in item["affixes"]) or not item["stats"].has(key):
		return "reforge_no_value"
	if is_greater(item, key):
		return "reforge_greater"
	if str(item.get("rf", key)) != key:
		return "reforge_locked"
	if _reforge_pool(item, key, hero_cls).is_empty():
		return "reforge_none"
	return ""



static func reforge_keys(item: Dictionary, hero_cls: String) -> Array:
	var out: Array = []
	if is_fixed(item) or not item.has("affixes"):
		return out
	for key: String in item["affixes"]:
		if reforge_error(item, key, hero_cls) == "":
			out.append(key)
	return out




static func _reforge_cls(item: Dictionary, hero_cls: String) -> String:
	if Defs.CLASSES.has(hero_cls):
		return hero_cls
	return str(item.get("cls", "")) if str(item.get("cls", "")) != "" else hero_cls




static func _without(stats: Dictionary, key: String) -> Dictionary:
	var d: Dictionary = stats.duplicate()
	d.erase(key)
	return d


static func _has_main(stats: Dictionary) -> bool:
	for c: String in Defs.CLASSES:
		if stats.has(str(Defs.CLASSES[c]["primary"])):
			return true
	return false




static func _reforge_pool(item: Dictionary, key: String, hero_cls: String) -> Array:
	var stats: Dictionary = item["stats"]
	var cls: String = _reforge_cls(item, hero_cls)
	var pool: Dictionary = Defs.ITEM_POOLS[str(item["slot"]).trim_suffix("2")]
	var group: String = "secondary" if key in secondary_keys(item) else "primary"
	var out: Array = []
	for k: String in pool[group]:
		if not Defs.stat_allowed(k, cls):
			continue
		if k == "main" and _has_main(_without(stats, key)):
			continue
		if k == "edmg":
			if not _free_craft_dmg(stats, item, hero_cls).is_empty():
				out.append([k, Defs.EDMG_WEIGHT])
		elif not stats.has(_stat_key(k, cls)):
			out.append([k, 1])
	if out.is_empty() and group == "secondary":
		for k: String in Defs.SECONDARY_FALLBACK:
			if not stats.has(k):
				out.append([k, 1])
	return out




static func reforge(rng: DRng, item: Dictionary, key: String, hero_cls: String) -> String:
	if reforge_error(item, key, hero_cls) != "":
		return ""
	var cls: String = _reforge_cls(item, hero_cls)
	var cand: Array = _reforge_pool(item, key, hero_cls)
	var weights: Array = []
	for c: Array in cand:
		weights.append(int(c[1]))
	var pk: String = str(cand[rng.weighted(weights)][0])
	var new_key: String = _stat_key(pk, cls)
	if pk == "edmg":
		new_key = "dmg_%s_bp" % str(rng.pick(_free_craft_dmg(item["stats"], item, hero_cls)))
	var v: int = roll_value(rng, pk, int(item["ilvl"]), int(item["rar"]), bool(item.get("ancient", false)), int(item.get("q", 0)), int(item.get("ix", 0)))

	var stats: = {}
	for k: String in item["stats"]:
		if k == key:
			stats[new_key] = v
		else:
			stats[k] = item["stats"][k]
	item["stats"] = stats
	item["affixes"][item["affixes"].find(key)] = new_key
	if item.has("sec") and key in item["sec"]:
		item["sec"][item["sec"].find(key)] = new_key
	item["rf"] = new_key
	item["rfn"] = int(item.get("rfn", 0)) + 1
	return new_key



static func primary_keys(item: Dictionary) -> Array:
	var sec: Array = secondary_keys(item)
	var out: Array = []
	for key: String in item["affixes"]:
		if not (key in sec):
			out.append(key)
	return out



static func pool_key(stat_key: String) -> String:
	if Defs.ITEM_STATS.has(stat_key) or stat_key == "potions":
		return stat_key
	if stat_key.begins_with("dmg_") and stat_key.ends_with("_bp"):
		return "edmg"
	return "main"


static func is_greater(item: Dictionary, key: String) -> bool:
	return key in item.get("ga", [])



static func greater_count(item: Dictionary) -> int:
	return item.get("ga", []).size()



static func make_greater(item: Dictionary, key: String) -> void :
	if is_greater(item, key) or not item["stats"].has(key):
		return
	var top: int = value_at(pool_key(key), int(item["ilvl"]), int(item["rar"]), Defs.VARIATION_MAX_PM, int(item.get("q", 0)), int(item.get("ix", 0)))
	var v: int = top * Defs.GREATER_PCT / 100
	if key.ends_with("_bp"):
		v = bp_whole(v)
	elif key == "potions":
		v = 2
	item["stats"][key] = maxi(v, int(item["stats"][key]))
	if not item.has("ga"):
		item["ga"] = []
	item["ga"].append(key)




static func fill_secondaries(item: Dictionary, hero_cls: String) -> bool:
	if item.get("aby", false):
		return false
	var want: int = int(Defs.RARITY_SECONDARY[clampi(int(item["rar"]), 0, Defs.RARITY_SECONDARY.size() - 1)])
	if not item.has("sec"):
		item["sec"] = secondary_keys(item).duplicate()
	var cls: String = str(item["cls"]) if str(item.get("cls", "")) != "" else hero_cls
	var r: = DRng.new(int(item.get("id", 0)) * 7919 + 22)
	var added: = false
	while item["sec"].size() < want:
		if not _roll_affix(r, item, "secondary", cls):
			break
		added = true
	return added




static func generate_abyssal(rng: DRng, hero_cls: String, slot: String = "", cls: String = "?", own_bp: int = Defs.OWN_CLASS_BP) -> Dictionary:
	if slot == "":
		slot = Defs.SLOTS[rng.weighted(Defs.SLOT_WEIGHTS)]
	var jewelry: bool = slot == "necklace" or slot == "ring"
	if cls == "?":
		cls = hero_cls
		if not rng.chance_bp(own_bp):
			var others: Array = []
			for c: String in Defs.CLASS_KEYS:
				if c != hero_cls:
					others.append(c)
			cls = rng.pick(others)
	var rar: int = Defs.Rarity.LEGENDARY
	var ilvl: int = Defs.MAX_LEVEL
	var ix: int = Defs.ABYSSAL_ITEM_LEVEL - ilvl * Defs.ITEM_LEVELS_PER_LEVEL
	var item: = {"id": 0, "slot": slot, "ilvl": ilvl, "rar": rar, "cls": "" if jewelry else cls, "ancient": false, 
		"up": 0, "lock": true, "stats": {}, "affixes": [], "sec": [], "base": "", "wtype": "", "nm": 0, "q": 0, "ix": ix, 
		"aby": true, "seals": Defs.ABYSSAL_SEALS, "seed": rng.next()}
	var stats: Dictionary = item["stats"]
	for key: String in Defs.ITEM_POOLS[slot]["fixed"]:
		if key == "wdmg":
			var speed: int = rng.range_i(Defs.WEAPON_SPEED_MIN, Defs.WEAPON_SPEED_MAX)
			stats["wspd"] = speed
			stats["wdmg"] = weapon_damage_at(ilvl, rar, Defs.VARIATION_MAX_PM, speed, 0, ix)
		else:
			stats[key] = value_at(key, ilvl, rar, Defs.VARIATION_MAX_PM, 0, ix)
	if slot == "weapon":
		var wtype: String = rng.pick(Defs.CLASSES[cls]["weapons"])
		item["wtype"] = wtype
		item["base"] = "w/legend_%s_%d" % [wtype, rng.range_i(1, int(Defs.LEGEND_ICONS[wtype]))]
	else:
		item["base"] = icon_for(rng, slot, cls, ilvl, true)
	return item






static func seal_options(item: Dictionary, hero_cls: String) -> Array:
	var left: int = int(item.get("seals", 0))
	if not item.get("aby", false) or left <= 0:
		return []
	var done: int = Defs.ABYSSAL_SEALS - left
	var r: = DRng.new(int(item["seed"]) + 7919 * (done + 1))
	var cls: String = str(item["cls"]) if str(item.get("cls", "")) != "" else hero_cls
	var pool: Dictionary = Defs.ITEM_POOLS[str(item["slot"])]
	var stats: Dictionary = item["stats"]
	var out: Array = []
	var taken: Array = []
	for group: String in (["secondary", "primary"] if done >= Defs.ABYSSAL_PRIMARY else ["primary"]):
		var keys: Array = []
		for key: String in pool[group]:
			if not Defs.stat_allowed(key, cls):
				continue
			if key == "edmg":
				if not _free_dmg_types(stats, cls).is_empty():
					keys.append(key)
			elif not stats.has(_stat_key(key, cls)) and not (_stat_key(key, cls) in taken):
				keys.append(key)
		while out.size() < 2 and not keys.is_empty():
			var key: String = keys.pop_at(r.next() % keys.size())
			var stat_key: String = _stat_key(key, cls)
			if key == "edmg":
				stat_key = "dmg_%s_bp" % str(r.pick(_free_dmg_types(stats, cls)))
			taken.append(stat_key)
			out.append([stat_key, value_at(key, int(item["ilvl"]), int(item["rar"]), Defs.VARIATION_MAX_PM, int(item.get("q", 0)), int(item.get("ix", 0))), group == "secondary"])
	return out



static func break_seal(item: Dictionary, hero_cls: String, pick: int) -> bool:
	var opts: Array = seal_options(item, hero_cls)
	if pick < 0 or pick >= opts.size():
		return false
	var o: Array = opts[pick]
	item["stats"][str(o[0])] = int(o[1])
	if not item.has("tr"):
		item["tr"] = {}
	item["tr"][str(o[0])] = 1
	item["affixes"].append(str(o[0]))
	if bool(o[2]):
		item["sec"].append(str(o[0]))
	item["seals"] = int(item["seals"]) - 1
	return true








static func tradable(item: Dictionary) -> bool:
	if is_bless(item) or is_kon(item) or is_blank(item) or is_stone(item) or is_res(item) or is_pouch(item) or is_sigil(item):
		return true
	if is_minion(item):
		return bool(MinionData.MINIONS.get(str(item.get("mn", "")), {}).get("trade", false))
	return false





static func steam_tradable(item: Dictionary) -> bool:
	return tradable(item) and game_id(item) != ""




static func is_fixed(item: Dictionary) -> bool:
	return is_bless(item) or is_minion(item) or is_stone(item) or is_res(item) or is_pouch(item) or is_sigil(item)




static func game_id(item: Dictionary) -> String:
	if is_kon(item):
		return "kon:" + str(item["kon"])
	if is_bless(item):
		return "bless:" + str(item["bl"])
	if is_stone(item):

		if is_support(item) and not item.get("bd", false) and int(item.get("gl", 1)) == 1 and int(item.get("gq", 0)) == 0 and int(item.get("gx", 0)) == 0:
			return "stone:" + str(item["sg"])
		return ""
	if is_minion(item):
		return "minion:" + str(item["mn"])
	if is_pouch(item):
		return "pouch:" + str(item["pouch"])
	if is_sigil(item):
		return "sigil:" + str(item["sig"])
	if is_blank(item):
		return "%s:%s" % [str(BLANK_KIND[int(item["rar"])]), blank_key(item)]
	return ""



static func from_game_id(gid: String) -> Dictionary:
	var parts: = gid.split(":")
	if parts.size() != 2:
		return {}
	if parts[0] == "bless" and BlessData.BLESSINGS.has(parts[1]):
		return make_bless(parts[1])
	if parts[0] == "minion" and MinionData.MINIONS.has(parts[1]) and bool(MinionData.MINIONS[parts[1]]["trade"]):
		return make_minion(parts[1])
	if parts[0] == "kon" and KonData.ITEMS.has(parts[1]):
		return make_kon(parts[1])
	if parts[0] == "pouch" and ForgeData.POUCHES.has(parts[1]):
		return make_pouch(parts[1])
	if parts[0] == "sigil" and SigilData.SIGILS.has(parts[1]):
		return make_sigil(parts[1])
	if parts[0] == "primal" and BLANK_KEYS.has(parts[1]):
		return make_primal(parts[1])
	if parts[0] == "mythic" and BLANK_KEYS.has(parts[1]):
		return make_mythic(parts[1])

	if parts[0] == "stone" and SkillData.SUPPORTS.has(parts[1]):
		return make_stone(parts[1])
	return {}













static func is_kon(item: Dictionary) -> bool:
	return item.has("kon")



static func make_kon(kid: String) -> Dictionary:
	var d: Dictionary = KonData.ITEMS[kid]
	return {"id": 0, "slot": str(d["slot"]), "kon": kid, "ilvl": 1, "rar": Defs.Rarity.LEGENDARY, "cls": "", "ancient": false, "up": 0, 
		"lock": false, "base": "kon/" + kid, "wtype": "", "stats": {}, "affixes": [], "sec": [], "nm": 0, "q": 0}




static func kon_mods(item: Dictionary) -> Array:
	return KonData.ITEMS.get(str(item.get("kon", "")), {}).get("sec", [])



static func is_sealed(item: Dictionary) -> bool:
	return is_fixed(item) or is_kon(item) or is_blank(item)













static func is_stone(item: Dictionary) -> bool:
	return str(item.get("slot", "")) == "stone"


static func is_support(item: Dictionary) -> bool:
	return is_stone(item) and SkillData.SUPPORTS.has(str(item.get("sg", "")))



static func stone_rarity(sid: String, gq: int) -> int:
	if bool(SkillData.SUPPORTS.get(sid, {}).get("ult", false)):
		return Defs.Rarity.DIVINE
	if gq > 0 or SkillData.SUPPORTS.has(sid):
		return Defs.Rarity.LEGENDARY
	if SkillData.SKILLS.has(sid) and str(SkillData.SKILLS[sid]["kind"]) == "basic":
		return Defs.Rarity.UNCOMMON
	return Defs.Rarity.RARE


static func make_stone(sid: String, gl: int = 1, gq: int = 0) -> Dictionary:
	var lvl: int = int(SkillData.SKILLS[sid]["lvl"]) if SkillData.SKILLS.has(sid) else int(SkillData.SUPPORTS[sid]["lvl"])
	return {"id": 0, "slot": "stone", "sg": sid, "gl": clampi(gl, 1, Defs.MAX_ABILITY_LEVEL), "gx": 0, "gq": gq, "ilvl": maxi(1, lvl), 
		"rar": stone_rarity(sid, gq), "cls": "", "ancient": false, "up": 0, "lock": false, "base": "stone/" + sid, "stats": {}, "affixes": [], 
		"sec": [], "nm": 0}


static func is_res(item: Dictionary) -> bool:
	return str(item.get("slot", "")) == "res"



static func make_res(rid: String, n: int) -> Dictionary:
	var rar: = Defs.Rarity.UNCOMMON
	if rid in ["dawnflame"]:
		rar = Defs.Rarity.RARE
	return {"id": 0, "slot": "res", "res": "mat", "rid": rid, "n": maxi(1, n), "ilvl": 1, "rar": rar, "cls": "", "ancient": false, "up": 0, 
		"lock": false, "base": "ui/mat_" + rid, "stats": {}, "affixes": [], "sec": [], "nm": 0}


static func is_pouch(item: Dictionary) -> bool:
	return str(item.get("slot", "")) == "pouch"


static func make_pouch(pid: String) -> Dictionary:
	var d: Dictionary = ForgeData.POUCHES[pid]
	var base: String = ("ui/pouch_urp_" + str(d["urp"])) if d.has("urp") else ("ui/pouch_" + pid)
	return {"id": 0, "slot": "pouch", "pouch": pid, "ilvl": 1, "rar": int(d["rar"]), "cls": "", "ancient": false, "up": 0, 
		"lock": false, "base": base, "stats": {}, "affixes": [], "sec": [], "nm": 0}


static func pouch_info(item: Dictionary) -> Dictionary:
	return ForgeData.POUCHES.get(str(item.get("pouch", "")), {})








static func is_uber_rare(item: Dictionary) -> bool:
	return bool(item.get("ur", false))


static func is_uprint(item: Dictionary) -> bool:
	return is_pouch(item) and bool(pouch_info(item).get("print", false))


static func is_uber_key(item: Dictionary) -> bool:
	return is_pouch(item) and str(item.get("pouch", "")) == "uber_key"



static func uprint_il(step: int) -> int:
	return Defs.stage_item_level(Defs.ZONE_COUNT, Defs.DEPTHS_PER_ZONE, EndlessData.DIFF) + EndlessData.il_bonus(step)



static func roll_uber_fx(rng: DRng, slot: String, cls: String) -> String:
	if rng.range_i(1, 100) <= ForgeData.UBER_FX_SIGIL_PCT:
		var sids: Array = []
		for sid: String in SigilData.ORDER:
			var d: Dictionary = SigilData.SIGILS[sid]
			var dc: Array = d.get("cls", [])
			if str(d["slot"]) == slot and (dc.is_empty() or cls in dc):
				sids.append(sid)
		if not sids.is_empty():
			return "s:" + str(sids[rng.range_i(0, sids.size() - 1)])
	var tier: int = rng.weighted(ForgeData.UBER_CHARM_W)
	var bids: Array = []
	if tier == 3:
		for ub: String in BlessData.ULT_ORDER:
			var ucl: String = str(BlessData.BLESSINGS[ub].get("cls", ""))
			if ucl == "" or ucl == cls:
				bids.append(ub)
	else:
		for bid: String in BlessData.ORDER:
			var bd: Dictionary = BlessData.BLESSINGS[bid]
			if int(bd["rar"]) == Defs.Rarity.LEGENDARY + tier and not bd.get("ult", false) and (str(bd.get("cls", "")) == "" or str(bd.get("cls", "")) == cls):
				bids.append(bid)
	if bids.is_empty():
		bids = BlessData.ULT_ORDER.duplicate()
	return "b:" + str(bids[rng.range_i(0, bids.size() - 1)])



static func make_uber_rare(rng: DRng, slot: String, step: int, cls: String) -> Dictionary:
	var il: int = uprint_il(step)
	var item: Dictionary = generate(rng, Defs.MAX_LEVEL, Defs.Rarity.RARE, cls, slot, cls, 0, 10000, 0, il, "", true)
	item["sh"] = true
	item["ur"] = true
	item["ue"] = true
	item["bd"] = true
	item["ups"] = step
	item["uf"] = roll_uber_fx(rng, slot, cls)
	roll_sockets(rng, item)
	return item



static func uber_fx(item: Dictionary) -> Array:
	var f: String = str(item.get("uf", ""))
	if f.length() < 3 or f[1] != ":":
		return []
	return [f.substr(0, 1), f.substr(2)]




static func is_ultimate(item: Dictionary) -> bool:
	if bool(item.get("ult", false)):
		return true
	if is_uber_rare(item):
		return true
	if str(item.get("slot", "")) == "bless" and bool(BlessData.BLESSINGS.get(str(item.get("bl", "")), {}).get("ult", false)):
		return true
	if str(item.get("slot", "")) == "pouch" and bool(ForgeData.POUCHES.get(str(item.get("pouch", "")), {}).get("ult", false)):
		return true
	if str(item.get("slot", "")) == "stone" and bool(SkillData.SUPPORTS.get(str(item.get("sg", "")), {}).get("ult", false)):
		return true
	return str(item.get("slot", "")) == "minion" and MinionData.is_ult(str(item.get("mn", "")))


static func is_minion(item: Dictionary) -> bool:
	return str(item.get("slot", "")) == "minion"


static func make_minion(mid: String) -> Dictionary:
	var d: Dictionary = MinionData.MINIONS[mid]
	return {"id": 0, "slot": "minion", "mn": mid, "ilvl": 1, "rar": int(d["rar"]), "cls": "", "ancient": false, "up": 0, 
		"lock": false, "base": "minion/" + mid, "stats": {}, "affixes": [], "sec": [], "nm": 0}






static func is_bless(item: Dictionary) -> bool:
	return str(item.get("slot", "")) == "bless"




const BLESS_ILVL: = 30


static func make_bless(bid: String) -> Dictionary:
	var d: Dictionary = BlessData.BLESSINGS[bid]
	return {"id": 0, "slot": "bless", "bl": bid, "ilvl": BLESS_ILVL, "rar": int(d["rar"]), "cls": str(d["cls"]), "ancient": false, "up": 0, 
		"lock": false, "base": "bless/" + bid, "stats": {}, "affixes": [], "sec": [], "nm": 0}




static func pick_ult_sup(rng: DRng, _hero_cls: String) -> String:
	return str(SkillData.ULT_SUPS[rng.range_i(0, SkillData.ULT_SUPS.size() - 1)])



static func pick_ult_bless(rng: DRng, _hero_cls: String) -> String:
	return str(BlessData.ULT_ORDER[rng.range_i(0, BlessData.ULT_ORDER.size() - 1)])


static func pick_bless(rng: DRng, rar: int, hero_cls: String) -> String:
	var ids: Array = []
	var weights: Array = []
	for bid: String in BlessData.ORDER:
		var d: Dictionary = BlessData.BLESSINGS[bid]
		if int(d["rar"]) != rar:
			continue
		ids.append(bid)
		weights.append(2 if str(d["cls"]) == "" else (3 if str(d["cls"]) == hero_cls else 1))
	return str(ids[rng.weighted(weights)])







static func sockets(item: Dictionary) -> Array:
	return item.get("soc", [])



static func max_sockets(item: Dictionary) -> int:
	if int(item["ilvl"]) < GemData.MIN_SOCKET_LEVEL:
		return 0
	return int(GemData.SOCKETS.get(str(item["slot"]), 0))



static func gem_kind(slot: String) -> String:
	if slot == "weapon":
		return "weapon"
	return "acc" if slot == "ring" or slot == "ring2" or slot == "necklace" else "armor"



static func gem_bonus(gem: String, slot: String) -> Array:
	return GemData.GEMS[gem][gem_kind(slot)]



static func gem_mods(item: Dictionary) -> Array:
	var out: Array = []
	for gem: Variant in sockets(item):
		if GemData.GEMS.has(str(gem)):
			out.append(gem_bonus(str(gem), str(item["slot"])))
	return out



static func free_socket(item: Dictionary) -> int:
	var soc: Array = sockets(item)
	for i in soc.size():
		if str(soc[i]) == "":
			return i
	return -1




static func socket_error(item: Dictionary) -> String:
	if is_blank(item):
		return "divine_unknown" if int(item["rar"]) == Defs.Rarity.DIVINE else "mythic_unknown"
	if is_kon(item):
		return "kon_fixed"
	if corrupted(item):
		return "corrupted"
	if int(item["ilvl"]) < GemData.MIN_SOCKET_LEVEL:
		return "socket_level"
	if sockets(item).size() >= max_sockets(item):
		return "socket_max"
	if item.get("aby", false) and int(item.get("seals", 0)) > 0:
		return "socket_sealed"
	return ""



static func socket_gold(item: Dictionary) -> int:
	return maxi(1, item_level(item)) * GemData.SOCKET_GOLD_PER_ITEM_LEVEL




static func roll_sockets(rng: DRng, item: Dictionary) -> void :
	var cap: int = max_sockets(item)
	if cap <= 0 or int(item["rar"]) >= Defs.Rarity.MYTHIC or item.get("aby", false):
		return
	var n: int = cap if item.get("ancient", false) else rng.range_i(0, cap)
	if n > 0:
		var soc: Array = []
		for i in n:
			soc.append("")
		item["soc"] = soc


static func _stat_key(key: String, cls: String) -> String:
	return str(Defs.CLASSES[cls]["primary"]) if key == "main" else key





static func craft_dmg_types(item: Dictionary, hero_cls: String) -> Array:
	var out: Array = []
	var cl: Array = [_reforge_cls(item, hero_cls)]
	if str(item.get("cls", "")) != "" and Defs.CLASS_DMG_TYPES.has(str(item["cls"])):
		cl.append(str(item["cls"]))
	for c: String in cl:
		for t: String in Defs.CLASS_DMG_TYPES.get(c, []):
			if not (t in out):
				out.append(t)
	return out


static func _free_craft_dmg(stats: Dictionary, item: Dictionary, hero_cls: String) -> Array:
	var out: Array = []
	for t: String in craft_dmg_types(item, hero_cls):
		if not stats.has("dmg_%s_bp" % t):
			out.append(t)
	return out


static func _free_dmg_types(stats: Dictionary, cls: String) -> Array:
	var out: Array = []
	for t: String in Defs.CLASS_DMG_TYPES[cls]:
		if not stats.has("dmg_%s_bp" % t):
			out.append(t)
	return out






static func remap_stats(item: Dictionary, hero_cls: String) -> bool:
	var cls: String = str(item["cls"]) if str(item.get("cls", "")) != "" else hero_cls
	var stats: Dictionary = item["stats"]
	var changed: = false

	var keys: Array = []
	for key: String in stats.keys():
		if key in Defs.ELEMENT_VS.values():
			keys.push_front(key)
		else:
			keys.append(key)
	for key: String in keys:
		if Defs.stat_allowed(key, cls):
			continue
		var to: = ""
		for cand: String in Defs.stat_family(key, cls):
			if cand != key and not stats.has(cand) and Defs.stat_allowed(cand, cls):
				to = cand
				break
		if to == "":
			continue
		stats[to] = stats[key]
		stats.erase(key)
		for list_key: String in ["affixes", "sec"]:
			if item.has(list_key):
				var at: int = item[list_key].find(key)
				if at >= 0:
					item[list_key][at] = to
		if item.has("cor") and str(item["cor"].get("k", "")) == key and int(item["cor"].get("o", 0)) == 1:
			item["cor"]["k"] = to
		changed = true

	if item.has("cor") and int(item["cor"].get("o", 0)) == 2 and not Defs.stat_allowed(str(item["cor"]["k"]), cls):
		for cand: String in Defs.stat_family(str(item["cor"]["k"]), cls):
			if Defs.stat_allowed(cand, cls):
				item["cor"]["k"] = cand
				changed = true
				break
	return changed




static func secondary_keys(item: Dictionary) -> Array:
	if item.has("sec"):
		return item["sec"]
	var n: int = mini(int(Defs.RARITY_SECONDARY[int(item["rar"])]), item["affixes"].size() - int(Defs.RARITY_PRIMARY[int(item["rar"])]))
	return item["affixes"].slice(item["affixes"].size() - n) if n > 0 else []



const IMPLICIT: Array[String] = ["armor", "wdmg", "wspd"]




static func upgrade_order(item: Dictionary) -> Array:
	var out: Array = []
	for key: String in IMPLICIT:
		if item["stats"].has(key) and not (key in item["affixes"]):
			out.append(key)
	for key: String in item["affixes"]:
		if item["stats"].has(key) and not (key in out):
			out.append(key)
	for key: String in item["stats"]:
		if not (key in out):
			out.append(key)
	return out



static func upgrade_steps(item: Dictionary, key: String) -> int:
	var up: int = int(item.get("up", 0))
	if up <= 0:
		return 0
	var order: Array = upgrade_order(item)
	var at: int = order.find(key)
	if at < 0:
		return 0
	var k: int = up * int(Defs.UPGRADE_STEPS[clampi(int(item["rar"]), 0, Defs.UPGRADE_STEPS.size() - 1)])
	return k / order.size() + (1 if at < k % order.size() else 0)




static func stat_of(item: Dictionary, key: String) -> int:
	var v: int = int(item["stats"].get(key, 0))
	var up_n: int = clampi(int(item.get("up", 0)), 0, Defs.MAX_UPGRADE)
	if up_n > 0 and key != "wspd" and key != "potions":

		v = Defs.round_div(v * (100 + Defs.UPG_PCT * up_n), 100)
	if key.ends_with("_bp"):
		v = bp_whole(v)
	return v











static func corrupted(_item: Dictionary) -> bool:
	return false



static func corrupt_error(item: Dictionary) -> String:
	if is_fixed(item):
		return "bless_fixed"
	if is_blank(item):
		return "divine_unknown" if int(item["rar"]) == Defs.Rarity.DIVINE else "mythic_unknown"
	if is_kon(item):
		return "kon_fixed"
	if corrupted(item):
		return "cor_done"
	if item.get("aby", false) and int(item.get("seals", 0)) > 0:
		return "cor_sealed"
	return ""



static func shard_of(item: Dictionary) -> String:
	return Defs.shard_for(item_level(item))




static func corrupt_buffed(key: String, v: int) -> int:
	if v <= 0:
		return v
	var up: int = v * (100 + Defs.CORRUPT_BUFF_PCT) / 100
	if key.ends_with("_bp"):
		return maxi(v + 100, bp_whole(up))
	return maxi(v + 1, up)





static func corrupt_pool(item: Dictionary, hero_cls: String) -> Array:
	var cls: String = str(item["cls"]) if str(item.get("cls", "")) != "" else hero_cls
	var pool: Dictionary = Defs.ITEM_POOLS[str(item["slot"]).trim_suffix("2")]
	var out: Array = []
	var seen: = {}
	for group: String in ["primary", "secondary"]:
		for key: String in pool[group]:
			if not Defs.stat_allowed(key, cls):
				continue

			if key == "potions" and (item.has("uq") or item.get("aby", false)):
				continue
			if key == "edmg":
				for t: String in Defs.CLASS_DMG_TYPES[cls]:
					if not seen.has("dmg_%s_bp" % t):
						seen["dmg_%s_bp" % t] = true
						out.append([key, "dmg_%s_bp" % t])
			elif not seen.has(_stat_key(key, cls)):
				seen[_stat_key(key, cls)] = true
				out.append([key, _stat_key(key, cls)])
	return out



static func corrupt(rng: DRng, item: Dictionary, hero_cls: String) -> int:
	var o: int = rng.weighted(Defs.CORRUPT_OUTCOMES)
	var cor: = {"o": o}
	if o == 1:
		var keys: Array = []
		for key: String in upgrade_order(item):
			if int(item["stats"].get(key, 0)) > 0:
				keys.append(key)
		if keys.is_empty():
			cor["o"] = 0
		else:
			cor["k"] = str(rng.pick(keys))
	elif o == 2:
		var pool: Array = corrupt_pool(item, hero_cls)
		if pool.is_empty():
			cor["o"] = 0
		else:
			var pick: Array = rng.pick(pool)
			cor["k"] = str(pick[1])

			var ct: int = ForgeData.roll_tier(rng, item_level(item), ForgeData.TIERS, ForgeData.is_shiny(item))
			var cspread: int = ForgeData.roll_spread(rng, ct)
			if bool(item.get("ancient", false)):
				ct = 1
				cspread = Defs.VARIATION_MAX_PM
			cor["t"] = ct
			cor["v"] = value_at(str(pick[0]), int(item["ilvl"]), int(item["rar"]), cspread, int(item.get("q", 0)), int(item.get("ix", 0)))
	item["cor"] = cor
	return int(cor["o"])



static func corrupt_mods(item: Dictionary) -> Array:
	if false and item.has("cor") and int(item["cor"].get("o", 0)) == 2:
		var c_k: String = str(item["cor"]["k"])
		var c_v: int = int(item["cor"]["v"])
		return [[c_k, bp_whole(c_v) if c_k.ends_with("_bp") else c_v]]
	return []



static func equip_error(item: Dictionary, cls: String, lvl: int) -> String:

	if is_divine(item) and not divine_known(item):
		return "divine_unknown"
	if is_mythic_blank(item):
		return "mythic_unknown"


	if int(item["ilvl"]) > lvl:
		return "level"

	if cls == "doomcaller" and str(item.get("slot", "")) == "weapon" and str(item.get("wtype", "")) != "mace":
		return "class_weapon"
	return ""



static func starter_weapon(cls: String) -> Dictionary:
	var wtype: String = Defs.CLASSES[cls]["weapons"][0]
	var dmg: int = weapon_damage_at(1, 0, 1000, 100)
	return {"id": 0, "slot": "weapon", "ilvl": 1, "rar": 0, "cls": cls, "ancient": false, "up": 0, "lock": false, 
		"base": "w/%s_1" % wtype, "wtype": wtype, "stats": {"wdmg": dmg, "wspd": 100}, "affixes": [], "nm": 0}




static func is_divine(item: Dictionary) -> bool:
	return int(item.get("rar", 0)) >= Defs.Rarity.DIVINE and Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2"))\
	and not item.has("kon") and not item.has("bl") and not item.has("mn")









const BLANK_KEYS: Array[String] = ["helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring", 
	"weapon_knight", "weapon_ranger", "weapon_mage", "weapon_assassin", "weapon_monk", "weapon_elementalist"]
const PRIMAL_KEYS: = BLANK_KEYS
const BLANK_KIND: = {Defs.Rarity.MYTHIC: "mythic", Defs.Rarity.DIVINE: "primal"}



static func blank_il(rar: int) -> int:
	return Defs.stage_item_level(Defs.ZONE_COUNT, Defs.DEPTHS_PER_ZONE, 1 if rar == Defs.Rarity.MYTHIC else Defs.DIFFICULTIES.size() - 1)


static func primal_il() -> int:
	return blank_il(Defs.Rarity.DIVINE)



static func research_difficulty(rar: int) -> int:
	return 1 if rar == Defs.Rarity.MYTHIC else Defs.DIVINE_NPC_DIFFICULTY



static func is_blank(item: Dictionary) -> bool:
	return bool(item.get("pb", false)) and BLANK_KIND.has(int(item.get("rar", 0)))


static func is_primal_blank(item: Dictionary) -> bool:
	return is_blank(item) and int(item["rar"]) == Defs.Rarity.DIVINE


static func is_mythic_blank(item: Dictionary) -> bool:
	return is_blank(item) and int(item["rar"]) == Defs.Rarity.MYTHIC



static func blank_key(item: Dictionary) -> String:
	var slot: String = str(item["slot"]).trim_suffix("2")
	return "weapon_" + str(item.get("cls", "")) if slot == "weapon" else slot


static func primal_key(item: Dictionary) -> String:
	return blank_key(item)



static func make_blank(rar: int, key: String) -> Dictionary:
	var slot: String = "weapon" if key.begins_with("weapon_") else key
	var cls: String = key.trim_prefix("weapon_") if slot == "weapon" else ""
	var diff: int = research_difficulty(rar) if rar == Defs.Rarity.MYTHIC else Defs.DIFFICULTIES.size() - 1
	var item: = {"id": 0, "slot": slot, "pb": true, "ilvl": Defs.MAX_LEVEL, "rar": rar, "cls": cls, "ancient": false, "up": 0, 
		"lock": false, "stats": {}, "affixes": [], "sec": [], "base": "", "wtype": "", "nm": 0, "q": 0, "dq": diff}
	if rar == Defs.Rarity.DIVINE:
		item["dv"] = ""
	var ix: int = blank_il(rar) - Defs.MAX_LEVEL * Defs.ITEM_LEVELS_PER_LEVEL
	if ix > 0:
		item["ix"] = ix
	if slot == "weapon":
		var wtype: String = divine_wtype(cls)
		item["wtype"] = wtype
		item["base"] = "w/legend_%s_%d" % [wtype, int(Defs.LEGEND_ICONS[wtype]) if rar == Defs.Rarity.DIVINE else maxi(1, int(Defs.LEGEND_ICONS[wtype]) - 1)]
	else:
		var per_class: Dictionary = Defs.GEAR_ICONS[slot]
		var icons: Array = per_class["any"] if per_class.has("any") else per_class[Defs.CLASS_KEYS[0]]
		item["base"] = "g/" + str(icons[icons.size() - (1 if rar == Defs.Rarity.DIVINE else mini(2, icons.size()))])
	return item


static func make_primal(key: String) -> Dictionary:
	return make_blank(Defs.Rarity.DIVINE, key)


static func make_mythic(key: String) -> Dictionary:
	return make_blank(Defs.Rarity.MYTHIC, key)





static func research_blank(rng: DRng, blank: Dictionary, cls: String) -> Dictionary:
	var rar: int = int(blank["rar"])
	var slot: String = str(blank["slot"]).trim_suffix("2")
	var item_cls: String = str(blank.get("cls", "")) if slot == "weapon" and Defs.CLASSES.has(str(blank.get("cls", ""))) else cls
	var uq: = ""
	if rar == Defs.Rarity.MYTHIC:
		uq = pick_unique(rng, rar, item_cls, slot, Defs.MAX_LEVEL)
	var full: Dictionary = generate(rng, Defs.MAX_LEVEL, rar, cls, slot, item_cls, Defs.ANCIENT_BP, 10000, 0, blank_il(rar), uq)
	full["id"] = int(blank["id"])
	full["lock"] = bool(blank.get("lock", false))
	full["dq"] = int(blank.get("dq", Defs.DIFFICULTIES.size() - 1))
	return full


static func research_primal(rng: DRng, blank: Dictionary, cls: String) -> Dictionary:
	return research_blank(rng, blank, cls)



static func divine_known(item: Dictionary) -> bool:
	return str(item.get("dv", "")) != ""




static func divine_pool(item: Dictionary) -> Array:
	var out: Array = []
	var slot: String = str(item["slot"]).trim_suffix("2")
	if slot == "weapon":
		for wid: String in DivineData.ORDER:
			if str(DivineData.WEAPON[wid]["cls"]) == str(item.get("cls", "")):
				out.append("w:" + wid)
	else:
		for kid: String in KonData.ORDER:
			if str(KonData.ITEMS[kid]["slot"]) == slot:
				out.append("k:" + kid)
	return out



static func divine_effect(item: Dictionary) -> Dictionary:
	var dv: String = str(item.get("dv", ""))
	if dv.begins_with("k:"):
		return KonData.ITEMS.get(dv.substr(2), {})
	if dv.begins_with("w:"):
		return DivineData.WEAPON.get(dv.substr(2), {})
	return {}




static func effect_key(item: Dictionary) -> String:
	if bound_sigil(item) != "":
		var se: Array = sigil_effect(bound_sigil(item))
		return "" if se.is_empty() else str(se[0])
	if item.has("kon"):
		return "k:" + str(item["kon"])
	if is_divine(item) and divine_known(item):
		var dv: String = str(item["dv"])
		return dv if dv.begins_with("k:") else "d:" + dv.substr(2)
	if item.has("uq"):
		return "u:" + str(item["uq"])
	return ""



static func divine_name(item: Dictionary) -> String:
	var slot: String = str(item["slot"]).trim_suffix("2")
	if slot == "weapon":
		return str(DivineData.WEAPON_BASES.get(str(item.get("cls", "")), {}).get("name", "Primal Weapon"))
	return str(DivineData.BASES.get(slot, {}).get("name", "Primal Relic"))




static func prefix_count(item: Dictionary) -> int:
	return primary_keys(item).size()


static func suffix_count(item: Dictionary) -> int:
	return secondary_keys(item).size()



static func forge_free(item: Dictionary, key: String) -> bool:
	return not is_greater(item, key) and str(item.get("bd", "")) != key


static func forge_free_keys(item: Dictionary) -> Array:
	var out: Array = []
	for key: String in item["affixes"]:
		if item["stats"].has(key) and forge_free(item, key):
			out.append(key)
	return out



static func forge_item_error(item: Dictionary) -> String:
	if is_fixed(item):
		return "bless_fixed"
	if is_blank(item):
		return "divine_unknown" if int(item["rar"]) == Defs.Rarity.DIVINE else "mythic_unknown"
	if is_kon(item):
		return "kon_fixed"
	if corrupted(item):
		return "corrupted"
	if item.get("aby", false) and int(item.get("seals", 0)) > 0:
		return "forge_sealed"
	if not Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")):
		return "forge_cant"

	if item.get("aby", false):
		return "forge_legendary"
	return ""




static func bench_item_error(item: Dictionary) -> String:
	var e: String = forge_item_error(item)
	return "" if e == "corrupted" else e




static func craft_pool(item: Dictionary, group: String, hero_cls: String, replacing: String = "") -> Array:
	var cls: String = _reforge_cls(item, hero_cls)
	var stats: Dictionary = item["stats"].duplicate()
	if replacing != "":
		stats.erase(replacing)
	var pool: Dictionary = Defs.ITEM_POOLS[str(item["slot"]).trim_suffix("2")]
	var out: Array = []
	for k: String in pool[group]:
		if not Defs.stat_allowed(k, cls):
			continue
		if k == "potions" and (item.has("uq") or item.get("aby", false)):
			continue
		if k == "main" and _has_main(stats):
			continue
		if k == "edmg":
			if not _free_craft_dmg(stats, item, hero_cls).is_empty():
				out.append([k, Defs.EDMG_WEIGHT])
		elif not stats.has(_stat_key(k, cls)):
			out.append([k, 1])
	if out.is_empty() and group == "secondary":
		for k: String in Defs.SECONDARY_FALLBACK:
			if not stats.has(k):
				out.append([k, 1])
	return out



static func craft_list(item: Dictionary, group: String, hero_cls: String, replacing: String = "") -> Array:
	var cls: String = _reforge_cls(item, hero_cls)
	var free: = {}
	for c: Array in craft_pool(item, group, hero_cls, replacing):
		free[str(c[0])] = true
	var pool: Dictionary = Defs.ITEM_POOLS[str(item["slot"]).trim_suffix("2")]
	var keys: Array = []
	for k: String in pool[group]:
		if Defs.stat_allowed(k, cls) and not (k == "potions" and (item.has("uq") or item.get("aby", false))):
			keys.append(k)
	for k: String in free:
		if not (k in keys):
			keys.append(k)
	var out: Array = []
	for k: String in keys:
		out.append([k, "" if free.has(k) else "have"])
	return out


static func craft_group(item: Dictionary, key: String) -> String:
	return "secondary" if key in secondary_keys(item) else "primary"


static func craft_error(item: Dictionary, op: String, key: String, hero_cls: String) -> String:
	var e: String = forge_item_error(item)
	if e != "":
		return e
	match op:
		"add_p":
			if prefix_count(item) >= ForgeData.PREFIX_MAX:
				return "forge_full"
			if craft_pool(item, "primary", hero_cls).is_empty():
				return "forge_no_family"
		"add_s":
			if suffix_count(item) >= ForgeData.SUFFIX_MAX:
				return "forge_full"
			if craft_pool(item, "secondary", hero_cls).is_empty():
				return "forge_no_family"
		"reroll":
			if key == "" or not (key in item["affixes"]) or not item["stats"].has(key):
				return "forge_pick"
			if craft_pool(item, craft_group(item, key), hero_cls, key).is_empty():
				return "forge_no_family"
		"t0":

			if int(item["rar"]) != Defs.Rarity.RARE or not ForgeData.is_shiny(item):
				return "craft_t0_shiny"
			if key == "" or not (key in item["affixes"]) or not item["stats"].has(key):
				return "forge_pick"
			if is_greater(item, key):
				return "craft_t0_already"
			if ForgeData.tier(item, key) != 1:
				return "craft_t0_need_t1"
			if greater_count(item) >= ForgeData.SHINY_T0_MAX:
				return "craft_t0_max"
		_:
			return "unknown"
	return ""


static func _forge_rarity(item: Dictionary, n: int) -> void :
	if bound_sigil(item) != "":
		return
	if int(item["rar"]) >= Defs.Rarity.LEGENDARY or item.has("uq") or item.get("aby", false):
		return
	item["rar"] = Defs.Rarity.COMMON if n <= 1 else (Defs.Rarity.UNCOMMON if n == 2 else Defs.Rarity.RARE)


static func _forge_remove(item: Dictionary, key: String) -> void :
	item["stats"].erase(key)
	item["affixes"].erase(key)
	if item.has("sec"):
		item["sec"].erase(key)
	if item.has("tr"):
		item["tr"].erase(key)
	if item.has("ga"):
		item["ga"].erase(key)



static func tool_error(item: Dictionary, tool: String) -> String:
	if not (tool in Defs.TOOLS):
		return "tool_unknown"
	if is_sigil(item) or is_fixed(item) or is_kon(item) or is_blank(item) or not Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")):
		return "tool_not_gear"
	match tool:
		"tool_reroll":
			for k: String in item.get("affixes", []):
				var t: int = ForgeData.tier(item, k)
				if k != "potions" and t >= 1 and t <= ForgeData.TIERS and not is_greater(item, k):
					return ""
			return "tool_nothing"
		"tool_unbind":
			return "" if bound_sigil(item) != "" else "tool_no_sigil"
	return "tool_unknown"



static func upgrade_error(item: Dictionary) -> String:
	if is_sigil(item) or is_fixed(item) or is_kon(item) or is_blank(item) or not Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")):
		return "upg_not_gear"
	if int(item.get("up", 0)) >= Defs.MAX_UPGRADE:
		return "max_level"
	return ""


static func upgrade_cost(item: Dictionary) -> int:
	return int(Defs.UPG_FLAME[clampi(int(item.get("up", 0)), 0, Defs.MAX_UPGRADE - 1)])


static func upgrade_chance(item: Dictionary) -> int:
	return int(Defs.UPG_CHANCE_PCT[clampi(int(item.get("up", 0)), 0, Defs.MAX_UPGRADE - 1)])



static func reroll_values(rng: DRng, item: Dictionary) -> int:
	if not item.has("tr"):
		item["tr"] = {}
	var n: = 0
	for k: String in item.get("affixes", []):
		if k == "potions" or is_greater(item, k) or not item["stats"].has(k):
			continue
		var t: int = ForgeData.tier(item, k)
		if t < 1 or t > ForgeData.TIERS:
			continue
		item["tr"][k] = t
		item["stats"][k] = value_at(pool_key(k), int(item["ilvl"]), int(item["rar"]), ForgeData.roll_spread(rng, t), int(item.get("q", 0)), int(item.get("ix", 0)))
		n += 1
	item["fn"] = int(item.get("fn", 0)) + 1
	return n



static func unbind_sigil(item: Dictionary) -> void :
	item.erase("bsg")
	item.erase("uq")
	item.erase("dv")
	item["fn"] = int(item.get("fn", 0)) + 1



static func craft(rng: DRng, item: Dictionary, op: String, key: String, hero_cls: String) -> String:
	if craft_error(item, op, key, hero_cls) != "":
		return ""
	if not item.has("tr"):
		item["tr"] = {}
	for tk: String in item["affixes"]:
		if item["stats"].has(tk) and not item["tr"].has(tk) and not is_greater(item, tk):
			item["tr"][tk] = ForgeData.tier(item, tk)
	if not item.has("sec"):
		item["sec"] = secondary_keys(item).duplicate()
	item["fn"] = int(item.get("fn", 0)) + 1
	if op == "t0":
		if rng.chance_bp(ForgeData.T0_BP):
			make_greater(item, key)
			item["tr"].erase(key)
			return key
		return "!" + key
	var cls: String = _reforge_cls(item, hero_cls)
	var group: String = "primary" if op == "add_p" else ("secondary" if op == "add_s" else craft_group(item, key))
	var cand: Array = craft_pool(item, group, hero_cls, key if op == "reroll" else "")
	var w: Array = []
	for c: Array in cand:
		w.append(int(c[1]))
	var pk: String = str(cand[rng.weighted(w)][0])
	var pos: int = -1
	var spos: int = -1
	if op == "reroll":
		pos = item["affixes"].find(key)

		spos = item["sec"].find(key)
		_forge_remove(item, key)
	var new_key: String = _stat_key(pk, cls)
	if pk == "edmg":
		new_key = "dmg_%s_bp" % str(rng.pick(_free_craft_dmg(item["stats"], item, hero_cls)))
	var t: int = ForgeData.roll_tier_best(rng, ForgeData.craft_best(item))
	if op != "reroll":
		_forge_rarity(item, item["affixes"].size() + 1)
	item["stats"][new_key] = value_at(pk, int(item["ilvl"]), int(item["rar"]), ForgeData.roll_spread(rng, t), int(item.get("q", 0)), int(item.get("ix", 0)))
	item["tr"][new_key] = t
	if pos >= 0 and pos <= item["affixes"].size():
		item["affixes"].insert(pos, new_key)
	elif group == "primary":
		item["affixes"].insert(prefix_count(item), new_key)
	else:
		item["affixes"].append(new_key)
	if group == "secondary":
		if spos >= 0 and spos <= item["sec"].size():
			item["sec"].insert(spos, new_key)
		else:
			item["sec"].append(new_key)
	return new_key









const SIGIL_TIERS: = {3: "legendary", 4: "mythic", 5: "primal"}




static func shown_rar(item: Dictionary) -> int:
	var r: int = int(item.get("rar", 0))
	if r == Defs.Rarity.RARE and item.has("bsg"):
		var d: Dictionary = SigilData.SIGILS.get(str(item["bsg"]), {})
		if not d.is_empty():
			return int(d["t"])
	return r




static func bulk_ok(item: Dictionary) -> bool:
	if is_sigil(item):
		return false
	if not Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")):
		return true
	return not ForgeData.is_shiny(item) and bound_sigil(item) == "" and int(item.get("up", 0)) == 0 and greater_count(item) == 0\
	and not is_uber_rare(item)


static func is_sigil(item: Dictionary) -> bool:
	return str(item.get("slot", "")) == "sigil"


static func sigil_def(sid: String) -> Dictionary:
	return SigilData.SIGILS.get(sid, {})


static func make_sigil(sid: String) -> Dictionary:
	var d: Dictionary = sigil_def(sid)
	var t: int = int(d.get("t", 3))
	return {"id": 0, "slot": "sigil", "sig": sid, "ilvl": 1, "rar": t, "cls": "", "ancient": false, "up": 0, 
		"lock": false, "base": "ui/sigil_" + str(SIGIL_TIERS.get(t, "legendary")), "stats": {}, "affixes": [], "sec": [], "nm": 0}



static func bound_sigil(item: Dictionary) -> String:
	return str(item.get("bsg", ""))



static func sigil_effect(sid: String) -> Array:
	var fx: String = str(sigil_def(sid).get("fx", ""))
	if fx.begins_with("u:"):
		var u: Variant = WikiData.UNIQUES.get(fx.substr(2))
		return [] if u == null else [fx, u]
	if fx.begins_with("w:"):
		var w: Variant = DivineData.WEAPON.get(fx.substr(2))
		return [] if w == null else ["d:" + fx.substr(2), w]
	if fx.begins_with("k:"):
		var k: Variant = KonData.ITEMS.get(fx.substr(2))
		return [] if k == null else [fx, k]
	return []



static func sigil_name(sid: String) -> String:
	var e: Array = sigil_effect(sid)
	return "" if e.is_empty() else str(e[1].get("name", ""))


static func sigil_mods(item: Dictionary) -> Array:
	var sid: String = bound_sigil(item)
	return [] if sid == "" else sigil_def(sid).get("mods", [])



static func sigil_error(item: Dictionary, sid: String, hero_cls: String) -> String:
	var d: Dictionary = sigil_def(sid)
	if d.is_empty():
		return "sigil_unknown"
	if is_fixed(item) or is_kon(item) or is_blank(item) or not Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")):
		return "sigil_not_gear"
	if int(item.get("rar", 0)) != Defs.Rarity.RARE:
		return "sigil_need_rare"
	if str(item["slot"]).trim_suffix("2") != str(d["slot"]):
		return "sigil_wrong_slot"

	if bound_sigil(item) == sid:
		return "sigil_same"
	return ""



static func bind_sigil(item: Dictionary, sid: String) -> void :
	item["bsg"] = sid
	var fx: String = str(sigil_def(sid).get("fx", ""))
	item.erase("uq")
	item.erase("dv")
	if fx.begins_with("u:"):
		item["uq"] = fx.substr(2)
	else:
		item["dv"] = fx



static func sigil_for_old(item: Dictionary) -> String:
	if item.has("uq"):
		var uid: String = str(item["uq"])
		for pre: String in ["m_", "l_"]:
			if SigilData.SIGILS.has(pre + uid):
				return pre + uid
	var dv: String = str(item.get("dv", ""))
	if dv.begins_with("w:") and SigilData.SIGILS.has("p_" + dv.substr(5)):
		return "p_" + dv.substr(5)
	if dv.begins_with("k:") and SigilData.SIGILS.has("pk_" + dv.substr(2)):
		return "pk_" + dv.substr(2)
	return ""



static func roll_sigil(rng: DRng, t: int, cls: String = "", slot: String = "", lvl: int = Defs.MAX_LEVEL) -> String:
	var ids: Array = []
	for sid: String in SigilData.ORDER:
		var d: Dictionary = SigilData.SIGILS[sid]
		if int(d["t"]) != t or int(d.get("min", 1)) > lvl:
			continue
		if slot != "" and str(d["slot"]) != slot:
			continue
		var dc: Array = d.get("cls", [])
		if cls != "" and not dc.is_empty() and not (cls in dc):
			continue
		ids.append(sid)
	if ids.is_empty():
		return ""
	return str(ids[rng.range_i(0, ids.size() - 1)])
