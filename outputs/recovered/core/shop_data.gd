class_name ShopData
extends RefCounted

















const PACKS: Array[Dictionary] = [
	{"id": "s1", "stars": 130, "EUR": 199, "USD": 199, "GBP": 179}, 
	{"id": "s2", "stars": 350, "EUR": 499, "USD": 499, "GBP": 449}, 
	{"id": "s3", "stars": 750, "EUR": 999, "USD": 999, "GBP": 899}, 
	{"id": "s4", "stars": 1600, "EUR": 1999, "USD": 1999, "GBP": 1799}, 
	{"id": "s5", "stars": 4200, "EUR": 4999, "USD": 4999, "GBP": 4499}, 
]

const PACK_ITEMID: = {"s1": 101, "s2": 102, "s3": 103, "s4": 104, "s5": 105}

const FREE_CLASSES: Array[String] = ["knight", "ranger", "mage"]
const CLASS_PRICE: = 200

const CLASS_PRICES: = {"doomcaller": 300}


const NOT_SUPPORTER: Array[String] = []


static func class_price(cls: String) -> int:
	return int(CLASS_PRICES.get(cls, CLASS_PRICE))
const SKIN_PRICE: = 180
const SKIN_ULT_PRICE: = 450
const PAGE_PRICE: = 100
const PAGES_MAX: = 9
const BASE_PAGES: = 1
const MARKET_PRICE: = 30
const CHARM_PRICE: = 100

const CHARM_MAX: = 10
const SIGIL_MAX: = 10
const SIGIL_PRICE: = 100

const POUCH_MAX: = 10
const POUCH_PRICE: = 100
const STARS_MAX: = 1000000



const SUPPORTER_PRICE: = 1600


const VET_PRICE: = 600
const VET_MAX: = 9999

const DOOM_PACK: = "pack:doomcaller"
const DOOM_PACK_PRICE: = 750

const NEW_IDS: Array[String] = ["cls:doomcaller", "pack:doomcaller"]


static func vet_count(shop: Dictionary) -> int:
	return clampi(int(shop.get("vet", 0)), 0, VET_MAX)



static func vet_take(shop: Dictionary) -> bool:
	if vet_count(shop) < 1:
		return false
	shop["vet"] = vet_count(shop) - 1
	return true


static func doom_pack_worth() -> int:
	return class_price("doomcaller") + SKIN_ULT_PRICE + VET_PRICE


static func empty() -> Dictionary:
	return {"stars": 0, "bought": 0, "cls": {}, "pages": 0, "charm": 0, "sigil": 0, "pouch": 0, "owe": 0, "market": 0}


static func norm(raw: Variant) -> Dictionary:
	var d: = empty()
	if typeof(raw) != TYPE_DICTIONARY:
		return d
	d["stars"] = clampi(int(raw.get("stars", 0)), 0, STARS_MAX)
	d["bought"] = maxi(0, int(raw.get("bought", 0)))
	d["pages"] = clampi(int(raw.get("pages", 0)), 0, PAGES_MAX)
	d["charm"] = clampi(int(raw.get("charm", 0)), 0, CHARM_MAX)
	d["sigil"] = clampi(int(raw.get("sigil", 0)), 0, SIGIL_MAX)
	d["pouch"] = clampi(int(raw.get("pouch", 0)), 0, POUCH_MAX)
	d["owe"] = clampi(int(raw.get("owe", 0)), 0, STARS_MAX)
	d["market"] = 1 if int(raw.get("market", 0)) > 0 else 0
	if int(raw.get("vet", 0)) > 0:
		d["vet"] = clampi(int(raw["vet"]), 0, VET_MAX)
	if int(raw.get("sup", 0)) > 0:
		d["sup"] = 1
	if typeof(raw.get("cls")) == TYPE_DICTIONARY:
		for k: Variant in raw["cls"]:
			if Defs.CLASSES.has(str(k)):
				d["cls"][str(k)] = 1

	if typeof(raw.get("comp")) == TYPE_DICTIONARY:
		var cp: = {}
		for k: Variant in raw["comp"]:
			if CompData.exists(str(k)):
				cp[str(k)] = 1
		if not cp.is_empty():
			d["comp"] = cp
	if d.has("sup"):
		_fill_shop(d)
	return d



static func _fill_shop(shop: Dictionary) -> void :
	shop["sup"] = 1
	if typeof(shop.get("cls")) != TYPE_DICTIONARY:
		shop["cls"] = {}
	for c: String in Defs.CLASSES:
		if not (c in FREE_CLASSES) and not (c in NOT_SUPPORTER):
			shop["cls"][c] = 1
	if typeof(shop.get("comp")) != TYPE_DICTIONARY:
		shop["comp"] = {}
	for cp: Dictionary in CompData.LIST:
		shop["comp"][str(cp["id"])] = 1
	shop["pages"] = PAGES_MAX
	shop["charm"] = CHARM_MAX
	shop["sigil"] = SIGIL_MAX
	shop["market"] = 1



static func supporter_fill(shop: Dictionary, skins: Dictionary) -> bool:
	if int(shop.get("sup", 0)) <= 0:
		return false
	var changed: = false
	for c: String in Defs.CLASSES:
		for e: Dictionary in Profile.SKINS.get(c, []):
			if bool(e.get("shop", false)):
				var k: String = "%s/%s" % [c, str(e["id"])]
				if not skins.has(k):
					skins[k] = 1
					changed = true
	return changed


static func is_supporter(shop: Dictionary) -> bool:
	return int(shop.get("sup", 0)) > 0





const SUPPORTER_MIN: = 400


static func supporter_credit(shop: Dictionary, skins: Dictionary) -> int:
	if typeof(shop) != TYPE_DICTIONARY:
		return 0
	var n: int = extra_pages(shop) * PAGE_PRICE + clampi(int(shop.get("charm", 0)), 0, CHARM_MAX) * CHARM_PRICE\
	+ clampi(int(shop.get("sigil", 0)), 0, SIGIL_MAX) * SIGIL_PRICE + (MARKET_PRICE if int(shop.get("market", 0)) > 0 else 0)
	if typeof(shop.get("cls")) == TYPE_DICTIONARY:
		for c: Variant in shop["cls"]:
			if Defs.CLASSES.has(str(c)) and not (str(c) in FREE_CLASSES) and not (str(c) in NOT_SUPPORTER):
				n += class_price(str(c))
	if typeof(shop.get("comp")) == TYPE_DICTIONARY:
		for cp: Variant in shop["comp"]:
			if CompData.exists(str(cp)):
				n += CompData.PRICE
	if typeof(skins) == TYPE_DICTIONARY:
		for c2: String in Defs.CLASSES:
			for e: Dictionary in Profile.SKINS.get(c2, []):
				if bool(e.get("shop", false)) and skins.has("%s/%s" % [c2, str(e["id"])]):
					n += SKIN_ULT_PRICE if bool(e.get("ult", false)) else SKIN_PRICE
	return n




static func supporter_have(shop: Dictionary, skins: Dictionary) -> Array:
	var cls: Array = []
	if typeof(shop.get("cls")) == TYPE_DICTIONARY:
		for c: String in Defs.CLASSES:
			if shop["cls"].has(c) and not (c in FREE_CLASSES) and not (c in NOT_SUPPORTER):
				cls.append(c)
	var sk: = 0
	var sk_all: = 0
	for c2: String in Defs.CLASSES:
		for e: Dictionary in Profile.SKINS.get(c2, []):
			if bool(e.get("shop", false)):
				sk_all += 1
				if typeof(skins) == TYPE_DICTIONARY and skins.has("%s/%s" % [c2, str(e["id"])]):
					sk += 1
	var cp: = 0
	if typeof(shop.get("comp")) == TYPE_DICTIONARY:
		for k: Variant in shop["comp"]:
			if CompData.exists(str(k)):
				cp += 1
	var pg: int = extra_pages(shop)
	var po: int = clampi(int(shop.get("charm", 0)), 0, CHARM_MAX) + clampi(int(shop.get("sigil", 0)), 0, SIGIL_MAX)
	return [cls, "%d/%d" % [sk, sk_all] if sk > 0 else "", "%d/%d" % [cp, CompData.LIST.size()] if cp > 0 else "", 
		"%d/%d" % [pg, PAGES_MAX] if pg > 0 else "", "%d/%d" % [po, CHARM_MAX + SIGIL_MAX] if po > 0 else "", int(shop.get("market", 0)) > 0]


static func supporter_price(shop: Dictionary, skins: Dictionary) -> int:
	return maxi(SUPPORTER_MIN, SUPPORTER_PRICE - supporter_credit(shop, skins))



static func supporter_worth() -> int:
	var n: int = PAGES_MAX * PAGE_PRICE + CHARM_MAX * CHARM_PRICE + SIGIL_MAX * SIGIL_PRICE + MARKET_PRICE
	for c: String in Defs.CLASSES:
		if not (c in FREE_CLASSES) and not (c in NOT_SUPPORTER):
			n += class_price(c)
		for e: Dictionary in Profile.SKINS.get(c, []):
			if bool(e.get("shop", false)):
				n += SKIN_ULT_PRICE if bool(e.get("ult", false)) else SKIN_PRICE
	n += CompData.LIST.size() * CompData.PRICE
	return n



static func active() -> bool:
	return not Profile.free_skins


static func pack(id: String) -> Dictionary:
	for p: Dictionary in PACKS:
		if str(p["id"]) == id:
			return p
	return {}



static func pack_price(p: Dictionary, currency: String) -> Array:
	var cur: String = currency.to_upper()
	if p.has(cur):
		return [cur, int(p[cur])]
	return ["USD", int(p["USD"])]


static func class_owned(shop: Dictionary, cls: String) -> bool:
	return not active() or cls in FREE_CLASSES or (typeof(shop.get("cls")) == TYPE_DICTIONARY and shop["cls"].has(cls))


static func charm_open(shop: Dictionary) -> bool:
	return charm_pages(shop) > 0



static func charm_pages(shop: Dictionary) -> int:
	return CHARM_MAX if not active() else clampi(int(shop.get("charm", 0)), 0, CHARM_MAX)


static func sigil_pages(shop: Dictionary) -> int:
	return SIGIL_MAX if not active() else clampi(int(shop.get("sigil", 0)), 0, SIGIL_MAX)


static func pouch_pages(shop: Dictionary) -> int:
	return POUCH_MAX if not active() else clampi(int(shop.get("pouch", 0)), 0, POUCH_MAX)


static func pouch_open(shop: Dictionary) -> bool:
	return pouch_pages(shop) > 0


static func sigil_open(shop: Dictionary) -> bool:
	return sigil_pages(shop) > 0



static func base_pages() -> int:
	return BASE_PAGES if active() else Defs.STASH_FREE_PAGES



static func stash_pages(shop: Dictionary) -> int:
	return base_pages() + (extra_pages(shop) if active() else 0)



static func market_open(shop: Dictionary) -> bool:
	return not active() or int(shop.get("market", 0)) > 0


static func extra_pages(shop: Dictionary) -> int:
	return clampi(int(shop.get("pages", 0)), 0, PAGES_MAX)


static func topped_up(shop: Dictionary) -> bool:
	return int(shop.get("bought", 0)) > 0


static func skin_ultimate(cls: String, skin: String) -> bool:
	for e: Dictionary in Profile.SKINS.get(cls, []):
		if str(e["id"]) == skin:
			return bool(e.get("ult", false))
	return false



static func price(id: String) -> int:
	if id == "supporter":
		return SUPPORTER_PRICE
	if id == "page":
		return PAGE_PRICE
	if id == "charm":
		return CHARM_PRICE
	if id == "sigil":
		return SIGIL_PRICE
	if id == "pouch":
		return POUCH_PRICE
	if id == "market":
		return MARKET_PRICE
	if id == "vet":
		return VET_PRICE
	if id == DOOM_PACK:
		return DOOM_PACK_PRICE
	if id.begins_with("comp:"):
		return CompData.PRICE if CompData.exists(id.substr(5)) else -1
	if id.begins_with("cls:"):
		var cls: String = id.substr(4)
		return class_price(cls) if Defs.CLASSES.has(cls) and not (cls in FREE_CLASSES) else -1
	if id.begins_with("skin:"):
		var p: PackedStringArray = id.substr(5).split("/")
		if p.size() != 2 or p[1] == "default" or not Profile.skin_exists(p[0], p[1]):
			return -1
		for e: Dictionary in Profile.SKINS.get(p[0], []):
			if str(e["id"]) == p[1] and not bool(e.get("shop", false)):
				return -1
		return SKIN_ULT_PRICE if skin_ultimate(p[0], p[1]) else SKIN_PRICE
	return -1



static func owned(shop: Dictionary, skins: Dictionary, id: String) -> bool:
	if id == "supporter":
		return is_supporter(shop)
	if id == "page":
		return extra_pages(shop) >= PAGES_MAX
	if id == "charm":
		return int(shop.get("charm", 0)) >= CHARM_MAX
	if id == "sigil":
		return int(shop.get("sigil", 0)) >= SIGIL_MAX
	if id == "pouch":
		return int(shop.get("pouch", 0)) >= POUCH_MAX
	if id == "market":
		return int(shop.get("market", 0)) > 0
	if id == "vet":
		return vet_count(shop) >= VET_MAX
	if id == DOOM_PACK:
		return class_owned(shop, "doomcaller")
	if id.begins_with("comp:"):
		return CompData.owned(shop, id.substr(5))
	if id.begins_with("cls:"):
		return class_owned(shop, id.substr(4))
	if id.begins_with("skin:"):
		return skins.has(id.substr(5))
	return false



static func skin_needs_class(shop: Dictionary, id: String) -> bool:
	if not id.begins_with("skin:"):
		return false
	var p: PackedStringArray = id.substr(5).split("/")
	return p.size() == 2 and not class_owned(shop, p[0])




static func buy(shop: Dictionary, skins: Dictionary, id: String) -> String:
	if not active():
		return "shop_closed"
	var cost: int = price(id)
	if id == "supporter":
		cost = supporter_price(shop, skins)
	if cost < 0:
		return "unknown"
	if owned(shop, skins, id):
		return "shop_owned"
	if skin_needs_class(shop, id):
		return "shop_class_first"
	if int(shop.get("stars", 0)) < cost:
		return "shop_no_stars"
	shop["stars"] = int(shop["stars"]) - cost
	_unlock(shop, skins, id)
	return ""



static func _unlock(shop: Dictionary, skins: Dictionary, id: String) -> void :
	if id == "supporter":
		_fill_shop(shop)
		supporter_fill(shop, skins)
	elif id == "page":
		shop["pages"] = extra_pages(shop) + 1
	elif id == "charm":
		shop["charm"] = mini(CHARM_MAX, int(shop.get("charm", 0)) + 1)
	elif id == "sigil":
		shop["sigil"] = mini(SIGIL_MAX, int(shop.get("sigil", 0)) + 1)
	elif id == "pouch":
		shop["pouch"] = mini(POUCH_MAX, int(shop.get("pouch", 0)) + 1)
	elif id == "market":
		shop["market"] = 1
	elif id == "vet":
		shop["vet"] = mini(VET_MAX, vet_count(shop) + 1)
	elif id == DOOM_PACK:
		if typeof(shop.get("cls")) != TYPE_DICTIONARY:
			shop["cls"] = {}
		shop["cls"]["doomcaller"] = 1
		skins["doomcaller/gilded"] = 1
		shop["vet"] = mini(VET_MAX, vet_count(shop) + 1)
	elif id.begins_with("comp:"):
		if typeof(shop.get("comp")) != TYPE_DICTIONARY:
			shop["comp"] = {}
		shop["comp"][id.substr(5)] = 1
	elif id.begins_with("cls:"):
		if typeof(shop.get("cls")) != TYPE_DICTIONARY:
			shop["cls"] = {}
		shop["cls"][id.substr(4)] = 1
	elif id.begins_with("skin:"):
		skins[id.substr(5)] = 1



static func grant(shop: Dictionary, skins: Dictionary, id: String) -> String:
	if price(id) < 0:
		return "unknown"
	if owned(shop, skins, id):
		return "shop_owned"
	_unlock(shop, skins, id)
	return ""




static func gift(shop: Dictionary, stars: int) -> void :
	shop["stars"] = mini(STARS_MAX, int(shop.get("stars", 0)) + clampi(stars, 0, STARS_MAX))



static func catalog() -> Array:
	var out: Array = []
	for c: String in Defs.CLASSES:
		if not (c in FREE_CLASSES):
			out.append(["cls:" + c, "Klasse " + c.capitalize()])
	for c: String in Defs.CLASSES:
		for e: Dictionary in Profile.SKINS.get(c, []):
			if bool(e.get("shop", false)):
				out.append(["skin:%s/%s" % [c, str(e["id"])], "Skin " + str(e["name"]) + " (" + c.capitalize() + ")"])
	for cp: Dictionary in CompData.LIST:
		out.append(["comp:" + str(cp["id"]), "Companion " + str(cp["name"])])
	out.append(["page", "Truhenseite (+1)"])
	out.append(["charm", "Charm-Fach (+1)"])
	out.append(["sigil", "Sigil-Fach (+1)"])
	out.append(["pouch", "Beutel-Fach (+1)"])
	out.append(["market", "Steam-Handelslizenz"])
	out.append(["supporter", "Supporter-Paket (alles frei)"])
	out.append(["vet", "Veteran's Tome (+1, neuer Held auf Level 70)"])
	out.append([DOOM_PACK, "Doomcaller-Paket (Klasse, Gilded Doomcaller, 1 Veteran's Tome)"])
	return out



static func credit(shop: Dictionary, stars: int) -> void :
	var n: int = maxi(0, stars)
	var pay: int = mini(n, int(shop.get("owe", 0)))
	shop["owe"] = int(shop.get("owe", 0)) - pay
	shop["stars"] = mini(STARS_MAX, int(shop.get("stars", 0)) + n - pay)
	shop["bought"] = int(shop.get("bought", 0)) + n




static func revoke(shop: Dictionary, stars: int) -> int:
	var n: int = maxi(0, stars)
	var take: int = mini(n, int(shop.get("stars", 0)))
	shop["stars"] = int(shop.get("stars", 0)) - take
	shop["owe"] = mini(STARS_MAX, int(shop.get("owe", 0)) + n - take)
	shop["bought"] = maxi(0, int(shop.get("bought", 0)) - n)
	return int(shop["owe"])
