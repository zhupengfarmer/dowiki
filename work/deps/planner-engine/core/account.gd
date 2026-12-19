class_name Account
extends RefCounted














const KEYS: Array[String] = ["mats", "gems", "shards", "keys", "stash", "life", "mail", "mail_n", "auction", "next_id", "lseed", "ukill", "skins", "minions", "pet_pity", "stash_names", "shop"]


static func empty() -> Dictionary:
	return {"gold": 0, "mats": {}, "gems": {}, "shards": {}, "keys": [0, 0, 0], "stash": [], "life": {}, "lseed": 0, 
		"mail": [], "mail_n": 1, "auction": {"list": [], "recv": [], "n": 1}, "next_id": 1, "ukill": {}, "skins": {}, "minions": {}, "pet_pity": 0, "stash_names": [], "shop": ShopData.empty(), 

		"steam": {"n": 1, "items": []}}



static func normalize(raw: Dictionary) -> Dictionary:
	var acct: Dictionary = Sim._ints(raw)
	var base: = empty()
	for k: String in base:
		if not acct.has(k) or typeof(acct[k]) != typeof(base[k]):
			acct[k] = base[k]
	for k: String in ["list", "recv"]:
		if typeof(acct["auction"].get(k)) != TYPE_ARRAY:
			acct["auction"][k] = []
	if not acct["auction"].has("n"):
		acct["auction"]["n"] = 1
	if typeof(acct["steam"].get("items")) != TYPE_ARRAY:
		acct["steam"] = {"n": 1, "items": []}
	acct["shop"] = ShopData.norm(acct.get("shop"))
	while acct["keys"].size() < 3:
		acct["keys"].append(0)
	return acct




static func adopt_minions(acct: Dictionary, chars: Array) -> void :
	if typeof(acct.get("minions")) != TYPE_DICTIONARY:
		acct["minions"] = {}
	for c: Variant in chars:
		if typeof(c) == TYPE_DICTIONARY:
			_merge_minions(acct, c)


static func _merge_minions(acct: Dictionary, state: Dictionary) -> void :
	var own: Variant = state.get("minions")
	if typeof(own) == TYPE_DICTIONARY:
		for mid: Variant in own:
			if int(own[mid]) > 0:
				acct["minions"][str(mid)] = maxi(int(acct["minions"].get(str(mid), 0)), clampi(int(own[mid]), 1, 5))
	state.erase("minions")



static func inject(acct: Dictionary, state: Dictionary) -> void :
	if typeof(acct.get("minions")) != TYPE_DICTIONARY:
		acct["minions"] = {}
	_merge_minions(acct, state)
	var base: = {}
	for k: String in KEYS:
		if not acct.has(k):
			if base.is_empty():
				base = empty()
			acct[k] = base[k]
		state[k] = acct[k].duplicate(true) if typeof(acct[k]) in [TYPE_DICTIONARY, TYPE_ARRAY] else acct[k]
	state["hero"]["gold"] = int(acct["gold"])



static func inject_new(acct: Dictionary, state: Dictionary) -> void :
	var first: int = int(acct["next_id"])
	for item: Variant in state["hero"]["equip"].values():
		if item != null:
			item["id"] = first
			first += 1
	acct["next_id"] = first


	if int(acct.get("lseed", 0)) == 0:
		acct["lseed"] = Sim.life_seed_from(int(state.get("rng", 1)))
	inject(acct, state)



static func extract(acct: Dictionary, state: Dictionary) -> void :
	for k: String in KEYS:
		if state.has(k):
			acct[k] = state[k].duplicate(true) if typeof(state[k]) in [TYPE_DICTIONARY, TYPE_ARRAY] else state[k]
	acct["gold"] = int(state["hero"].get("gold", 0))



static func strip(state: Dictionary) -> Dictionary:
	var out: Dictionary = state.duplicate()
	for k: String in KEYS:
		out.erase(k)
	out["hero"] = state["hero"].duplicate()
	out["hero"].erase("gold")
	return out






static func from_chars(chars: Array) -> Dictionary:
	var acct: = empty()
	var next: = 1
	var stash: Array = []
	for i in chars.size():
		if typeof(chars[i]) != TYPE_DICTIONARY:
			continue
		var ver: int = int(chars[i].get("v", 0))
		if ver < Sim.OLDEST_LOADABLE or ver > Sim.VERSION:
			continue

		var st: Dictionary = Sim.new(chars[i]).save_state()
		var h: Dictionary = st["hero"]
		for list: Array in [h["equip"].values(), h["bless"], st["inv"], st["loot"], st["stash"]]:
			for item: Variant in list:
				if item != null:
					item["id"] = next
					next += 1
		for m: Dictionary in st["mail"]:
			for item: Dictionary in m["items"]:
				item["id"] = next
				next += 1
			m["id"] = int(acct["mail_n"])
			acct["mail_n"] = int(acct["mail_n"]) + 1
			acct["mail"].append(m)
		acct["gold"] = int(acct["gold"]) + int(h.get("gold", 0))
		for k: String in ["mats", "gems", "shards"]:
			for id: String in st[k]:
				acct[k][id] = int(acct[k].get(id, 0)) + int(st[k][id])
		for d in mini(3, st["keys"].size()):
			acct["keys"][d] = int(acct["keys"][d]) + int(st["keys"][d])
		for id: String in st["life"]:
			acct["life"][id] = maxi(int(acct["life"].get(id, 0)), int(st["life"][id]))
		stash.append_array(st["stash"])
		_merge_minions(acct, st)
		chars[i] = strip(st)

	var pages: = 0
	for id: String in acct["life"]:
		var node: Dictionary = Sim.life_fx(id, int(acct.get("lseed", 0))) if Defs.LIFE.has(id) else {}
		if str(node.get("stat", "")) == "stash_pages" and bool(node.get("live", true)):
			pages += int(node.get("per", 1)) * int(acct["life"][id])
	var cap: int = Defs.STASH_CAP

	var gear_l: Array = []
	var charm_l: Array = []
	for sit: Dictionary in stash:
		if Items.is_bless(sit):
			charm_l.append(sit)
		else:
			gear_l.append(sit)
	acct["stash"] = gear_l.slice(0, cap) + charm_l.slice(0, Defs.CHARM_STASH)
	var rest: Array = gear_l.slice(cap) + charm_l.slice(Defs.CHARM_STASH)
	while not rest.is_empty():
		acct["mail"].append({"id": int(acct["mail_n"]), "from": "system", "sub": "mail_stash_merge", "arg": [], "at": 0, 
			"items": rest.slice(0, Defs.MAIL_ITEMS), "gold": 0, "done": 0})
		acct["mail_n"] = int(acct["mail_n"]) + 1
		rest = rest.slice(Defs.MAIL_ITEMS)
	acct["next_id"] = next
	return acct
