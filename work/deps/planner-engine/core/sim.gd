class_name Sim
extends RefCounted




















const VERSION: = 14
const OLDEST_LOADABLE: = 3


static var dev_enabled: = false

static var drop_cap: = true


static var minion_drops: = true


static var cov_on: = false
static var cov: Dictionary = {}
var _cv_am: Dictionary = {}
var _cv_pot: Dictionary = {}
var _cv_key: Dictionary = {}
var _cv_max: Dictionary = {}
static var kon_drops: = true
static var stone_ppm_mult: = 1
static var stone_drops: = true



static var cap_level: = Defs.MAX_LEVEL
static var cap_zone: = Defs.ZONE_COUNT
static var cap_diff: = Defs.DIFFICULTIES.size() - 1
static var cap_classes: Array = []



static func set_caps(c: Dictionary) -> void :
	cap_level = clampi(int(c.get("lvl", Defs.MAX_LEVEL)), 1, Defs.MAX_LEVEL)
	cap_zone = clampi(int(c.get("zone", Defs.ZONE_COUNT)), 1, Defs.ZONE_COUNT)
	cap_diff = clampi(int(c.get("diff", Defs.DIFFICULTIES.size() - 1)), 0, Defs.DIFFICULTIES.size() - 1)
	cap_classes = []
	Profile.free_skins = bool(c.get("skins", false))
	if typeof(c.get("cls")) in [TYPE_ARRAY, TYPE_PACKED_STRING_ARRAY]:
		for k: Variant in c["cls"]:
			if Defs.CLASSES.has(str(k)) and not (str(k) in cap_classes):
				cap_classes.append(str(k))



static func class_open(cls: String) -> bool:
	return cap_classes.is_empty() or cls in cap_classes


static func capped() -> bool:
	return cap_level < Defs.MAX_LEVEL or cap_zone < Defs.ZONE_COUNT or cap_diff < Defs.DIFFICULTIES.size() - 1 or not cap_classes.is_empty() or Profile.free_skins

var qa_aura_path: bool = false
var qa_rows: Array = []
var qa_pending: Dictionary = {}
var qa_scope: String = "skill"
var qa_dot: Dictionary = {}
var qa_buffs: Dictionary = {}
var qa_on: bool = true
var qa_compact: bool = false
var qa_aggregates: Dictionary = {}

var st: Dictionary = {}
var hs: Dictionary = {}
var lf: Dictionary = {}

var tl: Dictionary = {}
var am: Dictionary = {}
var tcd: Array = []
var aam: Dictionary = {}
var tcc: Array = []
var tpot: Dictionary = {}
var tcs: Array = []
var tconv: Array = []
var tmods: Dictionary = {}
var rules: Dictionary = {}
var bf: Dictionary = {}


var bf_use: Dictionary = {}
static var use_crit_strict: = true
var _depth: = 0
var _cast_id: = ""






var events: Array = []
var rng: = DRng.new()


var rng2: = DRng.new()

var rng3: = DRng.new()
var tsm: Dictionary = {}
var tbm: Dictionary = {}
var bok: Dictionary = {}
var _bok_key: = ""







var rare_mode: = "local"
var secret: DRng = DRng.new()




const RESEED_TICKS: = 150
var seed_fn: Callable
var grants: Array = []
var th_out: Dictionary = {}
var th_took: = 0
var found_trade: Array = []

var last_fuse: Dictionary = {}
var last_forge: = ""
var last_upgrade: = {}
var last_roll: = 0














var ledger: = false
var rec_claims: = false
var claims: Array = []
var lt: = 0

var dead_at: = -1

var claim_note: = ""


var rv_at: = -1000000
var _win: = -1


const T_KEYS: Array[String] = ["rng", "rng3", "phase_t", "wt", "h_ch", "mana", "cd", "gcd", "lock", "potions", "pot_cd", "pot_hot", "pot_tick", "pot_acc", 
	"tr_acc", "hrun", "hfx", "ezones", "buffs", "sh", "shield", "chan", "zones", "sum", "twin", "nth", "tc", "slain", "vhit", "jx", 
	"wba"]

const T_OPTIONAL: = {"pot_acc": TYPE_INT, "tr_acc": TYPE_INT, "hrun": TYPE_BOOL, "slain": TYPE_STRING, "vhit": TYPE_BOOL, "jx": TYPE_INT, 
	"wba": TYPE_INT}


const ENEMY_KEYS: Array[String] = ["t", "boss", "mini", "elite", "lvl", "hp", "mhp", "dmg", "dmin", "dmax", "armor", "mres", "aspd", "ch", "ab", "cds", 
	"lock", "ph", "bf", "dist", "lane", "size", "sp", "ranged", "dt", "mvp", "crit", "critdmg", "dodge", "xp", "big", "cor", "cb", "tr", "dead", "rev", 
	"fx", "chan", "ten", "ts", "ten_t", "lsw", "mv", "wait", "lc", "sm", "sl", "sv"]
const ROSTER_KEYS: Array[String] = ["t", "boss", "mini", "elite", "lvl", "mhp", "dmg", "dmin", "dmax", "armor", "mres", "aspd", "size", "sp", "ranged", 
	"dt", "mvp", "crit", "critdmg", "dodge", "xp", "big", "cor", "cb", "tr", "sm"]






const ACT_NOROLL: Array[String] = ["cube_reset"]
const ACT_INTENTS: Array[String] = ["upgrade", "reforge", "research", "forge", "pet_pull", "sigil_buy", "tool_use", "sigil_fuse", "cube_up", "cube_roll", "cube_reset", "cube_ult", "uprint_open"]
const CLIENT_INTENTS: Array[String] = ["tool_buy", "tool_use", "minion", "stash_name", "corrupt", "research", "socket_add", "gem_set", "gem_remove", "gem_craft", "gem_buy", "gem_sell", "seal", 
	"equip", "bless_equip", "minion_use", "bless_unequip", "unequip", "sell", "sell_all", "sort", "lock", "goto", "auto", "rerun", "next", "salvage", 
	"salvagefilter", "sellfilter", "take", "take_all", "loot_sell", "loot_sell_all", "loot_salvage_all", "life", "slot", "skill", "unskill", "paragon", "paragon_reset", 
	"respec", "stash", "unstash", "stash_all", "stash_move", "upgrade", "salvage_all", "potion_at", "potion_use", "potion_up", "reforge", "brew", "adv", 
	"mail_delete", "mail_delete_read", "uber", "skin", "forge", "quench", "star_slot", "trait", "stone_put", "stone_take", "stone_move", "stone_get", "aura_set", "stone_del", "stone_lock", "stone_redeem", "mat_pack", "mat_unpack", "asc", "asc_node", "pet_pull", "taz_up", "pouch_open", "endless", "sigil_bind", "sigil_buy", "sigil_fuse", "auto_stash", "stash_seen", "lf", "sell_ids", "salvage_ids", "cube_up", "cube_roll", "cube_reset", "cube_ult", "pouch_open_all", "sell_trade", "uprint_open", "unstash_pocket", "cube_page"]




const INTENT_KEYS: = {"a": "s", "id": "x", "to": "x", "slot": "x", "gem": "s", "n": "i", "idx": "i", "pick": "i", "zone": "i", "depth": "i", 
	"diff": "i", "rar": "i", "max_rar": "i", "pct": "i", "on": "b", "other": "b", 
	"keep_il": "i", "keep_tier": "i", "keep_on": "b", "keep_up": "b", "rule_set": "i", "rule_del": "i", "rs": "s", "rk": "s", "rt": "i", "ri": "i", "keep_stat": "s", "keep_clear": "b", "reset": "b", "dur": "i", "page": "i", "name": "s", "pay": "s", "ids": "a", "rc": "s", "code": "s"}
const INTENT_STR_MAX: = 40

const INTENT_STR_LONG: = {"rc": LootFilter.RULE_CODE_MAX, "code": LootFilter.CODE_MAX}
const INTENT_INT_MAX: = 2147483647
const INTENT_N_MAX: = 100000




static func intent_ok(it: Variant, act: bool = false) -> bool:
	if typeof(it) != TYPE_DICTIONARY or it.size() > 6 or not (str(it.get("a", "")) in CLIENT_INTENTS) or (str(it.get("a", "")) in ACT_INTENTS) != act:
		return false
	for k: Variant in it:
		if typeof(k) != TYPE_STRING or not INTENT_KEYS.has(k):
			return false
		var v: Variant = it[k]
		var kind: String = INTENT_KEYS[k]
		match typeof(v):
			TYPE_STRING:
				if not (kind in ["s", "x"]) or v.length() > int(INTENT_STR_LONG.get(k, INTENT_STR_MAX)):
					return false
			TYPE_INT:
				if not (kind in ["i", "x"]) or v < - INTENT_INT_MAX or v > INTENT_INT_MAX or (k == "n" and (v < 1 or v > INTENT_N_MAX)):
					return false
			TYPE_BOOL:
				if kind != "b":
					return false
			TYPE_ARRAY:

				if kind != "a" or v.is_empty() or v.size() > Defs.FUSE_N:
					return false
				for x: Variant in v:
					if typeof(x) != TYPE_INT or x < 0 or x > INTENT_INT_MAX:
						return false
			_:
				return false
	return true




const SERVER_INTENTS: Array[String] = ["dev", "offline", "packet", "auction_upload", "auction_confirm", "auction_fail", "auction_withdraw", "steam_sync", "mail_claim", "mail_take", "mail_claim_all", 
	"th_list", "th_pay", "th_take"]
static var odd_intents: Array = []

static func note_ui_intent(d: Dictionary) -> void :
	if str(d.get("a", "")) in SERVER_INTENTS:
		return
	var clean: Variant = _ints(JSON.parse_string(JSON.stringify(d)))
	if not intent_ok(clean) and not intent_ok(clean, true):
		odd_intents.append(d)



const HASH_SKIP: Array[String] = ["kit_reset", "life_refund", "last_off"]


var now: = 0


static func new_state(seed_value: int, cls: String, hero_name: String = "") -> Dictionary:
	var unlocked: Array = []
	for i in Defs.ZONE_COUNT:
		unlocked.append(1 if i == 0 else 0)
	var s: = {
		"v": VERSION, "rng": seed_value & DRng.MASK, "rng2": (seed_value * 2654435761 + 12345) & DRng.MASK, 
		"rng3": (seed_value * 40503 + 977) & DRng.MASK, "tick": 0, "next_id": 1, 

		"minions": {}, "minion": "", "pet_pity": 0, 
		"hero": {
			"cls": cls, "name": hero_name, "lvl": 1, "xp": 0, "hp": 1, "gold": 0, 
			"plvl": 0, "pxp": 0, "pg": {}, 
			"equip": {}, "sk": {}, "tv": 3, 
			"ab": {"slots": [], "xp": {}, "lv": {}}, 

			"bless": [null, null, null, null], 
			"cube": {"lv": 0, "s": [], "c": 0}, 
		}, 
		"inv": [], "stash": [], 
		"zone": 1, "depth": 1, "wave": 0, "unlocked": unlocked, 

		"diff": 0, "unl2": _locked_difficulties(), 
		"auto": true, "sellf": [false, false, false, false], "sellk": {"on": true, "il": 0, "stats": [], "tier": 5}, "lf": {"rules": []}, "sellx": false, "salv": false, "mats": {}, "loot": [], "life": {}, "lseed": 0, 

		"phase": "travel", "phase_t": Defs.TRAVEL_TICKS, "wt": Defs.WAVE_INITIAL_MS, 
		"enemies": [], "h_ch": 0, "deaths_row": 0, 

		"mana": 0, "cd": {}, "gcd": 0, "lock": 0, "potions": Defs.POTION_BASE, "pot_cd": 0, 


		"hfx": {}, "ezones": [], "elw": [], 



		"pot_tier": 0, "pot_at": Defs.POTION_AT_DEFAULT, "pot_hot": 0, "pot_tick": 0, "elixir": {}, 
		"keys": [0, 0, 0], "xpf": 0, "enc": "normal", 

		"buffs": {}, "sh": {}, "shield": 0, 


		"chan": {}, "zones": [], "sum": {}, "twin": 0, "nth": {}, "tc": {}, 
		"stats": {"kills": 0, "deaths": 0, "items": 0, "gold": 0, "bosses": 0, "xp": 0}, 

		"gems": {}, 


		"cor": 0, "shards": {}, "best": {}, 


		"rec": {}, "run": {"t0": 0, "gold": 0, "xp": 0, "items": 0, "kills": 0}, "last": {}, 


		"mail": [], "mail_n": 1, "auction": {"list": [], "recv": [], "n": 1}, 
	}
	var w: = Items.starter_weapon(cls)
	w["id"] = 1
	s["next_id"] = 2
	s["hero"]["equip"]["weapon"] = w

	s["hero"]["gems"] = empty_gems()
	if SkillData.START.has(cls):
		var g: = Items.make_stone(str(SkillData.START[cls]))
		g["id"] = 2
		s["next_id"] = 3
		s["hero"]["gems"][0]["g"] = g
	return s



static func empty_gems() -> Array:
	var out: Array = []
	for i in Defs.ABILITY_SLOTS:
		var socks: Array = []
		for j in Defs.STONE_SOCKETS:
			socks.append(null)
		out.append({"g": null, "s": socks})
	return out



static func _locked_difficulties() -> Array:
	var out: Array = []
	for d in range(1, Defs.DIFFICULTIES.size()):
		var zones: Array = []
		for i in Defs.ZONE_COUNT:
			zones.append(0)
		out.append(zones)
	return out


func _init(state: Dictionary = {}) -> void :
	if not state.is_empty():
		load_state(state)


func load_state(state: Dictionary) -> void :
	st = _ints(state)
	var from_v: int = int(st.get("v", VERSION))
	if not st.has("life"):
		st["life"] = {}
	if not st.has("stash"):
		st["stash"] = []
	if not st["hero"].has("sk"):
		st["hero"]["sk"] = {}
	if not st["hero"].has("ab"):
		st["hero"]["ab"] = {"slots": [], "xp": {}, "lv": {}}

	var bl_slots: Array = st["hero"].get("bless", []) if typeof(st["hero"].get("bless")) == TYPE_ARRAY else []
	bl_slots.resize(Defs.BLESS_SLOT_LEVELS.size())
	for bi in bl_slots.size():
		if typeof(bl_slots[bi]) != TYPE_DICTIONARY or not BlessData.BLESSINGS.has(str(bl_slots[bi].get("bl", ""))):
			bl_slots[bi] = null
	st["hero"]["bless"] = bl_slots
	_cube_clean()
	_cube_pages_clean()
	for key: String in ["mana", "shield", "pot_cd", "twin"]:
		if not st.has(key):
			st[key] = 0
	for key: String in ["cd", "buffs", "sh", "chan", "sum", "nth", "tc"]:
		if not st.has(key):
			st[key] = {}
	if not st.has("zones"):
		st["zones"] = []
	if not st.has("shards"):
		st["shards"] = {}
	if not st.has("cor"):
		st["cor"] = 0
	if not st.has("potions"):
		st["potions"] = Defs.POTION_BASE
	st.erase("s_ch")
	for key: String in ["pot_tier", "pot_hot", "pot_tick", "xpf"]:
		if not st.has(key):
			st[key] = 0
	if not st.has("pot_at"):
		st["pot_at"] = Defs.POTION_AT_DEFAULT
	if not st.has("elixir"):
		st["elixir"] = {}
	if typeof(st.get("best")) != TYPE_DICTIONARY:
		st["best"] = {}
	if not st.has("keys"):
		st["keys"] = [0, 0, 0]
	if not st.has("enc"):
		st["enc"] = "normal"

	if not st.has("uber"):
		st["uber"] = ""
	if not st.has("urec"):
		st["urec"] = {}

	if not st.has("endless"):
		st["endless"] = 0
	if not st.has("eb"):
		st["eb"] = 0

	if typeof(st.get("ukill")) != TYPE_DICTIONARY:
		st["ukill"] = {}
	if not st["hero"].has("name"):
		st["hero"]["name"] = ""

	if typeof(st["hero"].get("skin")) != TYPE_STRING:
		st["hero"]["skin"] = ""
	if typeof(st.get("skins")) != TYPE_DICTIONARY:
		st["skins"] = {}
	for key: String in ["gcd", "lock", "wt"]:
		if not st.has(key):
			st[key] = 0
	if not st.has("hfx"):
		st["hfx"] = {}
	for key: String in ["ezones", "elw"]:
		if not st.has(key):
			st[key] = []
	if from_v < 8:


		st["enemies"] = []
		st["wave"] = 0
		st["phase"] = "travel"
		st["wt"] = Defs.WAVE_INITIAL_MS
		st["chan"] = {}
		st["zones"] = []
		st["sum"] = {}
		st["cd"] = {}
		st["h_ch"] = 0
		st["deaths_row"] = 0
		st["phase_t"] = 0
		st["hero"]["hp"] = maxi(1, int(st["hero"].get("hp", 1)))
		if st.has("keys") and str(st.get("uber", "")) == "" and Defs.stage_needs_key(int(st["zone"]), int(st["depth"])) and int(st["keys"][int(st.get("diff", 0))]) < 1:
			st["depth"] = Defs.MINI_DEPTH
	if not st.has("mats"):
		st["mats"] = {}
	if int(st.get("v", 0)) < 6:
		_migrate_world()

	var hero: Dictionary = st["hero"]
	if int(st.get("v", 0)) < 5:


		hero["sk"] = {}
		hero["ab"] = {"slots": [], "xp": {}, "lv": {}}
		st["cd"] = {}
		st["buffs"] = {}
		st["shield"] = 0
		st.erase("buff")
		st.erase("riposte")
		st.erase("phoenix")
	if from_v < 12:
		_migrate_rarity()
	if from_v < 10:
		_migrate_kit()
	if from_v < 11:
		_migrate_elements()
	if from_v < 14:
		_migrate_divine()


	_migrate_sigils()
	_migrate_nocor()

	_check_gates()
	for id: String in st["cd"].keys():
		if not Defs.ABILITIES.has(id):
			st["cd"].erase(id)
	for sid: String in st["buffs"].keys():
		if not Defs.BUFFS.has(sid):
			st["buffs"].erase(sid)
	if int(hero["lvl"]) > Defs.MAX_LEVEL:
		hero["lvl"] = Defs.MAX_LEVEL
		hero["xp"] = 0
	for key: String in ["plvl", "pxp"]:
		if not hero.has(key):
			hero[key] = 0
	if not hero.has("pg"):
		hero["pg"] = {}
	for key: String in hero["pg"].keys():
		if not Defs.PARAGON.has(key):
			hero["pg"].erase(key)
	st["v"] = VERSION
	if not st.has("diff"):
		st["diff"] = 0
	if not st.has("unl2"):
		st["unl2"] = _locked_difficulties()

	for e: Variant in st.get("enemies", []):
		if not Defs.MOBS.has(str(e.get("t", ""))):
			st["enemies"] = []
			st["wave"] = 0
			st["phase"] = "travel"
			st["wt"] = Defs.WAVE_INITIAL_MS
			break
	if not st.has("gems"):
		st["gems"] = {}

	st["sellx"] = false
	if not st.has("salv"):
		st["salv"] = false
	if not st.has("mats"):
		st["mats"] = {}



	for k: String in ["gems", "shards"]:
		if typeof(st.get(k)) != TYPE_DICTIONARY:
			st[k] = {}
	if typeof(st.get("keys")) != TYPE_ARRAY or st["keys"].size() < 3:
		st["keys"] = [0, 0, 0]
	for r_list: String in ["inv", "stash", "loot"]:
		if typeof(st.get(r_list)) != TYPE_ARRAY:
			continue
		var r_keep: Array = []
		for r_it: Variant in st[r_list]:
			if typeof(r_it) != TYPE_DICTIONARY:
				continue
			if str(r_it.get("slot", "")) == "res":
				var r_kind: String = str(r_it.get("res", ""))
				var r_id: String = str(r_it.get("rid", ""))
				var r_n: int = maxi(1, int(r_it.get("n", 1)))
				match r_kind:
					"mat":
						st["mats"][r_id] = int(st["mats"].get(r_id, 0)) + r_n
					"gem":
						st["gems"][r_id] = int(st["gems"].get(r_id, 0)) + r_n
					"shard":
						st["shards"][r_id] = int(st["shards"].get(r_id, 0)) + r_n
					"key":
						if r_id == "key":
							var r_d: int = clampi(int(r_it.get("d", 0)), 0, 2)
							st["keys"][r_d] = int(st["keys"][r_d]) + r_n
				continue
			r_it.erase("ch")
			r_keep.append(r_it)
		st[r_list] = r_keep
	st.erase("blue_ch")
	st.erase("stars")


	if st.has("hero") and typeof(st["hero"]) == TYPE_DICTIONARY:
		if int(st["hero"].get("tv", 1)) < 3:
			st["hero"]["sk"] = {}
			st["hero"]["tv"] = 3
		st["hero"].erase("pt")


	if from_v < 7:
		var refund: = 0
		for id: String in st["life"]:
			refund += Defs.life_old_refund(id, int(st["life"][id]))
		st["life"] = {}
		st["hero"]["gold"] = int(st["hero"]["gold"]) + refund

		st["sellf"] = [false, false, false]
		st["sellx"] = false
		st["salv"] = false


	if from_v >= 7 and from_v < 9:
		var back: = 0
		for id: String in st["life"]:
			back += int(LifeData.OLD_COST.get(id, 0))
		st["life"] = {}
		st["hero"]["gold"] = int(st["hero"]["gold"]) + back
		st["life_refund"] = back
		st["sellf"] = [false, false, false]
		st["sellx"] = false
		st["salv"] = false
	for id: String in st["life"].keys():
		if not Defs.LIFE.has(id):

			st["hero"]["gold"] = int(st["hero"]["gold"]) + int(LifeData.REMOVED.get(id, 0))
			st["life"].erase(id)


	if not st.has("lseed"):
		st["lseed"] = 0



	if int(st["lseed"]) == 0:
		st["lseed"] = Sim.life_seed_from(int(st.get("rng", 1)))
	for id: String in st["hero"]["sk"].keys():

		if not Defs.TALENTS.has(id) or not (str(Defs.TALENTS[id]["cls"]) in [str(st["hero"]["cls"]), "*"]):
			st["hero"]["sk"].erase(id)
	_enforce_star_slots()
	rng.set_state(int(st["rng"]))
	if not st.has("rng2"):
		st["rng2"] = (int(st["rng"]) * 2654435761 + 12345) & DRng.MASK
	rng2.set_state(int(st["rng2"]))
	if not st.has("rng3"):
		st["rng3"] = (int(st["rng"]) * 40503 + 977) & DRng.MASK
	rng3.set_state(int(st["rng3"]))

	_win = (int(st["tick"]) + RESEED_TICKS - 1) / RESEED_TICKS - 1
	lt = int(st["tick"])
	if not st.has("minions"):
		st["minions"] = {}
	if not st.has("pet_pity"):
		st["pet_pity"] = 0


	if typeof(st["hero"].get("an")) != TYPE_ARRAY:
		st["hero"]["an"] = []
	if not st["hero"].has("stars"):
		st["hero"]["stars"] = ["", "", "", ""]
	if typeof(st.get("sbag")) != TYPE_ARRAY:
		st["sbag"] = []
	if typeof(st["hero"].get("gems")) != TYPE_ARRAY:
		st["hero"]["gems"] = empty_gems()

	if typeof(st.get("mats")) == TYPE_DICTIONARY:
		var taz: = 0
		for om: String in ForgeData.OLD_MATS:
			if st["mats"].has(om):
				taz += maxi(0, int(st["mats"][om])) * ForgeData.OLD_MAT_TAZ
				st["mats"].erase(om)
		if taz > 0:
			_add_mats({ForgeData.SMALL_TAZ: taz})
	if not MinionData.MINIONS.has(str(st.get("minion", ""))) or minion_count(str(st["minion"])) <= 0:
		st["minion"] = ""
	if not st.has("mail") or typeof(st["mail"]) != TYPE_ARRAY:
		st["mail"] = []
	if not st.has("mail_n"):
		st["mail_n"] = 1
	if not st.has("auction") or typeof(st["auction"]) != TYPE_DICTIONARY:
		st["auction"] = {"list": [], "recv": [], "n": 1}
	if from_v < 13:
		_migrate_items25()
	_unbind_runes()
	_migrate_stones()
	_auto_slot()

	for tid: String in st["hero"].get("sk", {}).keys():
		if Defs.TALENTS.has(tid) and int(st["hero"]["sk"][tid]) > int(Defs.TALENTS[tid]["max"]):
			st["hero"]["sk"][tid] = int(Defs.TALENTS[tid]["max"])
	recompute()
	if not st.has("loot"):
		st["loot"] = []
	if not st.has("sellf"):

		var upto: int = int(st.get("autosell", -1))
		st["sellf"] = [upto >= 0, upto >= 1, upto >= 2]
	st.erase("autosell")

	while st["sellf"].size() < 4:
		st["sellf"].append(false)
	if typeof(st.get("sellk")) != TYPE_DICTIONARY:
		st["sellk"] = {"il": 0, "stats": [], "tier": 5}
	for kk: String in ["il", "tier"]:
		st["sellk"][kk] = int(st["sellk"].get(kk, 0 if kk == "il" else 5))
	if typeof(st["sellk"].get("stats")) != TYPE_ARRAY:
		st["sellk"]["stats"] = []
	st["sellk"]["on"] = bool(st["sellk"].get("on", true))


	if typeof(st["sellk"].get("rules")) != TYPE_ARRAY:
		var rl: Array = []
		for sk: Variant in st["sellk"]["stats"]:
			if rl.size() < Defs.SELL_KEEP_RULES_MAX:
				rl.append(["", str(sk), int(st["sellk"]["tier"]), 0])
		st["sellk"]["rules"] = rl
		st["sellk"]["stats"] = []


	var so_open: bool = sigil_open()
	var co_open: bool = charm_open()
	var po_open: bool = pouch_open()
	if typeof(st.get("stash")) == TYPE_ARRAY and ( not so_open or not co_open or not po_open):
		for s_it: Variant in st["stash"]:
			if typeof(s_it) == TYPE_DICTIONARY and not s_it.has("sw")\
			and ((Items.is_sigil(s_it) and not so_open) or (Items.is_bless(s_it) and not co_open) or (Items.is_pouch(s_it) and not po_open)):
				s_it["sw"] = "g"

	if typeof(st.get("lf")) != TYPE_DICTIONARY:
		st["lf"] = LootFilter.from_old(st["sellk"])
	else:
		st["lf"] = LootFilter.norm(st["lf"])
	if not st["stats"].has("xp"):
		st["stats"]["xp"] = 0
	if not st.has("rec"):
		st["rec"] = {}
		_rec_from_unlocked()
	if not st.has("run"):
		_run_start()
	if not st.has("last"):
		st["last"] = {}
	if int(st["hero"]["hp"]) <= 1 and int(st["tick"]) == 0:
		st["hero"]["hp"] = hs["max_hp"]






func _unbind_runes() -> void :
	var lists: Array = [st["inv"], st.get("loot", []), st.get("stash", []), st["hero"]["bless"]]
	for m: Dictionary in st["mail"]:
		lists.append(m.get("items", []))
	for list: Array in lists:
		for item: Variant in list:
			if item != null and Items.is_bless(item):
				item.erase("bound")


func _migrate_items25() -> void :
	var spare: Array = []
	var gold: = 0
	for mid: String in st["minions"].keys():
		var n: int = int(st["minions"][mid])
		if not MinionData.MINIONS.has(mid) or n <= 0:
			st["minions"].erase(mid)
			continue
		for k in n - 1:
			if int(MinionData.MINIONS[mid]["rar"]) >= Defs.Rarity.LEGENDARY:
				spare.append(_new_item(Items.make_minion(mid)))
			else:
				gold += Defs.sell_price(Items.make_minion(mid))
		st["minions"][mid] = 1
	if gold > 0 or not spare.is_empty():
		_send_mail("system", "mail_spare_minions", [], spare.slice(0, Defs.MAIL_ITEMS), gold)
		spare = spare.slice(Defs.MAIL_ITEMS)
	while not spare.is_empty():
		_send_mail("system", "mail_spare_minions", [], spare.slice(0, Defs.MAIL_ITEMS))
		spare = spare.slice(Defs.MAIL_ITEMS)








func _migrate_rarity() -> void :
	var hero: Dictionary = st["hero"]
	for list: Array in [st.get("inv", []), st.get("stash", []), st.get("loot", []), hero["equip"].values()]:
		for item: Variant in list:
			if item != null and item.has("rar") and int(item["rar"]) == 4:
				item["rar"] = Defs.Rarity.DIVINE
				if item.has("stats") and item.has("affixes") and item.has("slot") and Defs.ITEM_POOLS.has(str(item["slot"]).trim_suffix("2")):
					Items.fill_secondaries(item, str(hero["cls"]))




func _migrate_divine() -> void :
	var hero: Dictionary = st["hero"]
	var lists: Array = [st.get("inv", []), st.get("stash", []), st.get("loot", []), hero["equip"].values()]
	for m: Variant in st.get("mail", []):
		if typeof(m) == TYPE_DICTIONARY:
			lists.append(m.get("items", []))
	for list: Array in lists:
		for item: Variant in list:
			if item == null or typeof(item) != TYPE_DICTIONARY or int(item.get("rar", 0)) < Defs.Rarity.DIVINE or not Items.is_divine(item):
				continue
			if item.has("uq") and WikiData.UNIQUES.has(str(item["uq"])):
				item["rar"] = mini(int(item["rar"]), int(WikiData.UNIQUES[str(item["uq"])]["rar"]))
			elif not item.has("dv"):
				item["dv"] = ""








func _migrate_nocor() -> void :
	st["cor"] = 0
	st["shards"] = {}
	var salt: int = int(st["mats"].get("tool_purify", 0))
	if salt > 0:
		st["mats"][ForgeData.FLAME_TAZ] = mat(ForgeData.FLAME_TAZ) + salt * Defs.TOOL_FLAME
	st["mats"].erase("tool_purify")
	var lists: Array = [st.get("inv", []), st.get("stash", []), st.get("loot", []), st["hero"]["equip"].values()]
	for m: Variant in st.get("mail", []):
		if typeof(m) == TYPE_DICTIONARY and typeof(m.get("items")) == TYPE_ARRAY:
			lists.append(m["items"])
	for list: Array in lists:
		for it: Variant in list:
			if it != null and typeof(it) == TYPE_DICTIONARY:
				it.erase("cor")


func _migrate_sigils() -> void :
	var hero: Dictionary = st["hero"]
	var equip: Dictionary = hero["equip"]
	for slot: String in equip.keys():
		var e: Variant = equip[slot]
		if e != null and typeof(e) == TYPE_DICTIONARY and _old_gear(e):
			_old_to_rare(e)
	var lists: Array = [st.get("inv", []), st.get("stash", []), st.get("loot", [])]
	for m: Variant in st.get("mail", []):
		if typeof(m) == TYPE_DICTIONARY and typeof(m.get("items")) == TYPE_ARRAY:
			lists.append(m["items"])
	for list: Array in lists:
		for i in list.size():
			var it: Variant = list[i]
			if it == null or typeof(it) != TYPE_DICTIONARY or not _old_gear(it):
				continue
			var sid: String = ""
			if Items.is_blank(it):
				sid = _blank_sigil(it)
			elif not it.get("aby", false):
				sid = Items.sigil_for_old(it)
			if sid == "":
				_old_to_rare(it)
				continue
			var sg: Dictionary = Items.make_sigil(sid)
			sg["id"] = int(it.get("id", 0))
			sg["lock"] = bool(it.get("lock", false))
			list[i] = sg


static func _old_gear(item: Dictionary) -> bool:
	if Items.is_fixed(item) or Items.is_kon(item) or not Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")):
		return false
	return int(item.get("rar", 0)) >= Defs.Rarity.LEGENDARY or item.get("aby", false)


func _old_to_rare(item: Dictionary) -> void :
	var sid: String = "" if item.get("aby", false) or Items.is_blank(item) else Items.sigil_for_old(item)
	for k: String in ["aby", "seals", "seed", "pb", "ancient"]:
		item.erase(k)
	item["rar"] = Defs.Rarity.RARE
	item.erase("uq")
	item.erase("dv")
	if sid != "":
		Items.bind_sigil(item, sid)


func _migrate_elements() -> void :
	var hero: Dictionary = st["hero"]
	var cls: String = str(hero["cls"])
	var lists: Array = [st.get("inv", []), st.get("stash", []), st.get("loot", []), hero["equip"].values()]
	for list: Array in lists:
		for item: Variant in list:
			if item != null and item.has("stats"):
				Items.remap_stats(item, cls)
	for e: Dictionary in st.get("enemies", []):
		e.erase("fx")
	st["zones"] = []
	st["chan"] = {}









func _migrate_kit() -> void :
	var hero: Dictionary = st["hero"]
	var was: Dictionary = hero["ab"]
	var now: = {"slots": [], "xp": {}, "lv": {}}
	for part: String in ["xp", "lv"]:
		for id: String in was.get(part, {}):
			if OLD_ABILITY.has(id):
				now[part][OLD_ABILITY[id]] = was[part][id]
	for id: Variant in was.get("slots", []):
		now["slots"].append(str(OLD_ABILITY.get(str(id), "")))
	hero["ab"] = now
	var freed: = 0
	for id: String in hero["sk"]:
		freed += int(hero["sk"][id])
	hero["sk"] = {}
	for key: String in ["cd", "buffs", "sh", "chan", "sum", "nth", "tc"]:
		st[key] = {}
	st["zones"] = []
	st["twin"] = 0
	st["shield"] = 0
	var renamed: = 0
	var lists: Array = [st.get("inv", []), st.get("stash", []), st.get("loot", []), hero["equip"].values()]
	for list: Array in lists:
		for item: Variant in list:
			if item != null and item.has("uq") and not WikiData.UNIQUES.has(str(item["uq"])):
				_migrate_relic(item, str(hero["cls"]))
				renamed += 1
	st["kit_reset"] = [freed, renamed]




func _migrate_relic(item: Dictionary, hero_cls: String) -> void :
	var cls: String = str(item.get("cls", ""))
	if not Defs.CLASSES.has(cls):
		cls = hero_cls
	var slot: String = item["slot"]
	var ids: Array = []
	if int(item["rar"]) >= Defs.Rarity.DIVINE:
		for e: Array in Items.divine_uq_pool(cls):
			if str(WikiData.UNIQUES[e[0]]["slot"]) == slot:
				ids.append(str(e[0]))
	if ids.is_empty():
		for e: Array in Items.legend_slots(WikiData.LEGEND_POOLS.size() - 1, cls):
			if str(e[0]) == slot:
				for it: Array in e[2]:
					ids.append(str(it[0]))
	if ids.is_empty():
		item.erase("uq")
		return
	var h: = 0
	for ch: int in str(item["uq"]).to_utf8_buffer():
		h = (h * 31 + ch) % 1000003
	var uq: String = ids[h % ids.size()]
	item["uq"] = uq
	if slot == "weapon":
		var wtype: String = str(WikiData.UNIQUES[uq]["wtype"])
		if str(item.get("wtype", "")) != wtype:
			item["wtype"] = wtype
			item["base"] = "w/legend_%s_%d" % [wtype, 1 + h % int(Defs.LEGEND_ICONS[wtype])]



const OLD_ABILITY: = {"valiant_strike": "k_hew", "cleave": "k_rivet", "bloodblade": "k_arc", "steady_blow": "k_kindle", "flame_strike": "k_split", "half_moon": "k_tremor", "whirlwind": "k_tempest", "rending": "k_oath", "rage_shout": "k_banner", "rage_shield": "k_aegis", "deadly_hook": "k_leash", "earthstrike": "k_leap", "iron_thorn": "k_stand", "molten_might": "k_exec", "poison_shot": "r_quick", "arcane_bomb": "r_split", "knife_barrage": "r_thorn", "twin_arrows": "r_gale", "steady_shot": "r_dead", "multishot": "r_keg", "rapid_fire": "r_hail", "venom_bolt": "r_sting", "poison_trap": "r_snare", "shockwave": "r_hawk", "flare": "r_flip", "arrowstorm": "r_rain", "phantom_form": "r_decoy", "frost_trap": "r_kill", "fire_ball": "m_cinder", "ice_shards": "m_rime", "electrocute": "m_arc", "flame_lightning": "m_prism", "flame_breath": "m_pyre", "ice_meteor": "m_lance", "lightning_storm": "m_clap", "frost_beam": "m_conv", "ice_nova": "m_ring", "fire_elemental": "m_storm", "ice_block": "m_blink", "fire_meteor": "m_meteor", "flame_aura": "m_ward", "lightning_cloud": "m_cata", "threefold": "a_fang", "furious_fist": "a_open", "seismic": "a_venom", "chi_bolt": "a_flurry", "sacred_judgment": "a_evis", "piercing_lunge": "a_fan", "whirlwind_staff": "a_rupture", "golden_palms": "a_coup", "sacred_orbs": "a_smoke", "spirit_stream": "a_step", "charge": "a_cuts", "spirit_twin": "a_echo", "wind_steps": "a_slip", "divine_thunder": "a_reap"}



func _rec_from_unlocked() -> void :
	for z in Defs.ZONE_COUNT:
		for d in range(1, int(st["unlocked"][z])):
			if not st["rec"].has("%d-%d" % [z + 1, d]):
				st["rec"]["%d-%d" % [z + 1, d]] = [1, 0]
		if z + 1 < Defs.ZONE_COUNT and int(st["unlocked"][z + 1]) > 0 and not st["rec"].has("%d-%d" % [z + 1, Defs.DEPTHS_PER_ZONE]):
			st["rec"]["%d-%d" % [z + 1, Defs.DEPTHS_PER_ZONE]] = [1, 0]





func _migrate_world() -> void :
	var old: Array = st.get("unlocked", [1])
	var best: = 1
	for z in old.size():
		if int(old[z]) > 0:
			best = maxi(best, z * 10 + int(old[z]))
	var best_lvl: int = 1 + (best - 1) * (Defs.MAX_LEVEL - 1) / 79
	var unlocked: Array = []
	var open: = true
	for z in Defs.ZONE_COUNT:
		var n: = 0
		for d in range(1, Defs.DEPTHS_PER_ZONE + 1):
			if open and (int(Defs.stage(z + 1, d)["lvl"][0]) <= best_lvl or (z == 0 and d == 1)):
				n = d
			else:
				open = false
		unlocked.append(n)
	st["unlocked"] = unlocked

	var old2: Array = st.get("unl2", [])
	var unl2: Array = _locked_difficulties()
	for d in unl2.size():
		if d < old2.size() and not old2[d].is_empty() and int(old2[d][0]) > 0:
			for z in Defs.ZONE_COUNT:
				unl2[d][z] = 1
	st["unl2"] = unl2
	st["diff"] = 0
	st["rec"] = {}
	_rec_from_unlocked()
	st["last"] = {}
	st["mats"].erase("shard")

	var zone: = 1
	for z in Defs.ZONE_COUNT:
		if int(unlocked[z]) > 0:
			zone = z + 1
	st["zone"] = zone
	st["depth"] = clampi(int(unlocked[zone - 1]), 1, Defs.DEPTHS_PER_ZONE - 1)
	st["enemies"] = []
	st["wave"] = 0
	st["phase"] = "travel"
	st["wt"] = Defs.WAVE_INITIAL_MS


func save_state() -> Dictionary:
	st["rng"] = rng.s
	st["rng2"] = rng2.s
	st["rng3"] = rng3.s
	return st.duplicate(true)






func state_hash() -> String:
	st["rng"] = rng.s
	st["rng2"] = rng2.s
	st["rng3"] = rng3.s
	var view: Dictionary = st.duplicate()
	for k: String in HASH_SKIP:
		view.erase(k)
	var mails: Array = []
	for m: Dictionary in st["mail"]:
		var mm: Dictionary = m.duplicate()
		mm.erase("at")
		mm["done"] = 1 if int(m["done"]) != 0 else 0
		mails.append(mm)
	view["mail"] = mails
	return JSON.stringify(view, "", true).sha256_text()




func _claim(c: Array) -> void :
	if rec_claims:
		claims.append([int(st["tick"]), c])




func ledger_at(tick: int) -> void :
	st["tick"] = tick
	_elixir_check()
	var w: int = (tick - 1) / RESEED_TICKS if tick >= 1 else -1
	if w != _win:
		_win = w
		if w >= 0 and seed_fn.is_valid():
			var sv: int = int(seed_fn.call(w))
			if sv != 0:
				rng2.set_state(mix32(sv ^ 2654435769))









func claim(c: Variant) -> String:
	if typeof(c) != TYPE_ARRAY or c.is_empty() or c.size() > 2 or typeof(c[0]) != TYPE_STRING or (c.size() == 2 and typeof(c[1]) != TYPE_INT):
		return "form"
	claim_note = ""
	if is_uber():
		return "uber"
	var tick: int = int(st["tick"])
	var phase: String = str(st["phase"])
	var enemies: Array = st["enemies"]
	match str(c[0]):
		"sp":
			if c.size() != 1 or phase != "travel":
				return "phase"
			if tick - lt < (Defs.WAVE_INITIAL_MS if int(st["wave"]) == 0 else Defs.WAVE_BETWEEN_MS - Defs.WAVE_RANDOM_MS) / Defs.TICK_MS:
				return "early"
			_spawn_wave()
			st["phase"] = "fight"
			rv_at = -1000000
		"k":
			if c.size() != 2 or not (phase == "fight" or (phase == "dead" and tick == lt)):
				return "phase"
			if c[1] < 0 or c[1] >= enemies.size():
				return "index"
			var e: Dictionary = enemies[c[1]]


			if e.get("dead", false):
				return "twice"
			e["hp"] = 0
			e["dead"] = true
			_kill(c[1])
		"rv":
			if c.size() != 2 or phase != "fight":
				return "phase"
			if c[1] < 0 or c[1] >= enemies.size():
				return "index"
			var o: Dictionary = enemies[c[1]]

			var reviver: = false
			var rv_cd: = 0
			for b: Dictionary in enemies:
				if not b.get("dead", false):
					for aid: String in b["ab"]:
						for f: Array in DeskData.EABIL[aid].get("fx", []):
							if str(f[0]) == "revive":
								reviver = true
								rv_cd = int(DeskData.EABIL[aid]["cd"]) if rv_cd == 0 else mini(rv_cd, int(DeskData.EABIL[aid]["cd"]))
			if not reviver or int(o["hp"]) > 0 or o["boss"] or o.get("mini", false):
				return "revive"


			if tick != rv_at and tick - rv_at < rv_cd / Defs.TICK_MS - 2:
				return "early"
			rv_at = tick
			o["hp"] = o["mhp"]
			o["dead"] = false
			o["rev"] = true
		"wc":
			if c.size() != 1 or phase != "fight" or enemies.is_empty() or _alive_count() != 0:
				return "phase"
			_wave_cleared()
		"hd":
			if c.size() != 1 or phase == "dead":
				return "phase"
			_hero_die()
		"hr":
			if c.size() != 1 or phase != "dead":
				return "phase"



			var since: int = tick - (dead_at if dead_at >= 0 and dead_at <= tick else lt)
			claim_note = "%d/%d Ticks (lt %d)" % [since, dead_ticks(), tick - lt]

			if since < Defs.DEAD_MIN_TICKS - 2:
				return "early"
			_revive()
		"rr":
			if c.size() != 1 or phase != "done" or not st["auto"] or (key_blocked() and not _advance_ok()):
				return "phase"
			if tick - lt < Defs.RERUN_TICKS:
				return "early"
			_advance()
			_restart_depth()
		_:
			return "form"
	return ""




func transient() -> Dictionary:
	st["rng"] = rng.s
	st["rng3"] = rng3.s
	var t: = {}
	for k: String in T_KEYS:
		if st.has(k):
			t[k] = st[k]
	t["hp"] = int(st["hero"]["hp"])
	t["en"] = st["enemies"]
	return t.duplicate(true)








func canon_transient() -> void :
	var t: Dictionary = _ints(JSON.parse_string(JSON.stringify(transient(), "", true)))
	for k: String in T_KEYS:
		if t.has(k):
			st[k] = t[k]
	st["enemies"] = t["en"]



static func _tsafe(v: Variant, depth: int = 0) -> bool:
	match typeof(v):
		TYPE_INT:


			return v >= -10000000000000000 and v <= 10000000000000000
		TYPE_BOOL:
			return true
		TYPE_STRING:
			return v.length() <= 48
		TYPE_ARRAY:
			if depth >= 5 or v.size() > 64:
				return false
			for x: Variant in v:
				if not _tsafe(x, depth + 1):
					return false
			return true
		TYPE_DICTIONARY:
			if depth >= 5 or v.size() > 64:
				return false
			for k: Variant in v:
				if typeof(k) != TYPE_STRING or k.length() > 48 or not _tsafe(v[k], depth + 1):
					return false
			return true
	return false



static func _t_ints(v: Variant, n: int) -> bool:
	if typeof(v) != TYPE_ARRAY or v.size() != n:
		return false
	for x: Variant in v:
		if typeof(x) != TYPE_INT:
			return false
	return true



static func _t_fields(d: Dictionary, need: Array, opt: Array) -> bool:
	for k: String in need:
		if typeof(d.get(k)) != TYPE_INT:
			return false
	for k: String in opt:
		if d.has(k) and typeof(d[k]) != TYPE_INT:
			return false
	return true





var t_why: = ""



var t_fixed: = 0


func _tno(why: String) -> bool:
	t_why = why
	return false


func set_transient(t: Variant) -> bool:
	if typeof(t) != TYPE_DICTIONARY or not _tsafe(t) or typeof(t.get("hp")) != TYPE_INT or typeof(t.get("en")) != TYPE_ARRAY:
		return _tno("set1")
	var mine: Array = st["enemies"]
	if t["en"].size() != mine.size():
		return _tno("set2")
	for k: String in T_KEYS:
		if T_OPTIONAL.has(k):
			if t.has(k) and typeof(t[k]) != int(T_OPTIONAL[k]):
				return _tno("set3")
		elif not t.has(k) or not st.has(k) or typeof(st[k]) != typeof(t[k]):
			return _tno("set4")

	if t.has("wba") and (int(t["wba"]) < - AURA_HOLD_MS - Defs.TICK_MS or int(t["wba"]) > KitData.WYRM_AURA_MS + Defs.TICK_MS):
		return _tno("set4w")

	for sid: String in t["buffs"]:
		if not Defs.BUFFS.has(sid):
			return _tno("set5")
	for sid: String in t["hfx"]:
		if not DeskData.ESTATUS.has(sid) or typeof(t["hfx"][sid]) != TYPE_ARRAY or t["hfx"][sid].size() != 5:
			return _tno("set6")
	for aid: String in t["cd"]:
		if not Defs.ABILITIES.has(aid):
			return _tno("set7")
	for aid: String in t["sum"]:
		if not Defs.ABILITIES.has(aid):
			return _tno("set8")
	if t["chan"].has("id") and not Defs.ABILITIES.has(str(t["chan"]["id"])):
		return _tno("set9")


	for sid: String in t["buffs"]:
		if not _t_ints(t["buffs"][sid], 3):
			return _tno("set10")
	for aid: String in t["sum"]:
		if not (_t_ints(t["sum"][aid], 2) or _t_ints(t["sum"][aid], 3)):
			return _tno("set11")
	for k: String in ["cd", "sh", "nth", "tc"]:
		for id: Variant in t[k]:
			if typeof(t[k][id]) != TYPE_INT:
				return _tno("set12")
	if not t["chan"].is_empty() and not _t_fields(t["chan"], ["t", "acc", "iv", "extra"], ["n"]):
		return _tno("set13")
	for z: Variant in t["zones"]:
		if typeof(z) != TYPE_DICTIONARY or not Defs.ABILITIES.has(str(z.get("id", ""))) or not _t_fields(z, ["t", "acc", "iv", "at"], ["extra"]):
			return _tno("set14")
	for z: Variant in t["ezones"]:
		if typeof(z) != TYPE_DICTIONARY or not _t_fields(z, ["i", "t", "n", "iv", "pm", "dmg", "lvl"], []) or not (z.get("dt") in Defs.DMG_TYPES) or int(z["i"]) < 0:
			return _tno("set15")
	var list: Array = []
	for i in mine.size():
		var e: Variant = t["en"][i]
		var own: Dictionary = mine[i]
		if typeof(e) != TYPE_DICTIONARY or typeof(e.get("hp")) != TYPE_INT or typeof(e.get("ab")) != TYPE_ARRAY or typeof(e.get("cds")) != TYPE_DICTIONARY\
		or typeof(e.get("bf")) != TYPE_DICTIONARY:
			return _tno("set16")
		for aid: Variant in e["ab"]:
			if not DeskData.EABIL.has(aid):
				return _tno("set17")
		for sid: String in e["bf"]:
			if not DeskData.ESTATUS.has(sid) or not _t_ints(e["bf"][sid], 3):
				return _tno("set18")
		for k: String in ["ch", "lock", "ph", "dist", "lane"]:
			if typeof(e.get(k)) != TYPE_INT:
				return _tno("set19")
		for k: String in ["ten", "ts", "ten_t", "lsw", "mv", "wait", "lc"]:
			if e.has(k) and typeof(e[k]) != TYPE_INT:
				return _tno("set20")
		for aid: String in e["cds"]:
			if not DeskData.EABIL.has(aid) or typeof(e["cds"][aid]) != TYPE_INT:
				return _tno("set21")
		if e.has("fx"):
			if typeof(e["fx"]) != TYPE_DICTIONARY:
				return _tno("set22")
			for sid: String in e["fx"]:
				if not Defs.STATUS.has(sid) or not _t_ints(e["fx"][sid], 4):
					return _tno("set23")
		if e.has("chan") and (typeof(e["chan"]) != TYPE_ARRAY or e["chan"].size() != 3 or not DeskData.EABIL.has(e["chan"][0])
				or typeof(e["chan"][1]) != TYPE_INT or typeof(e["chan"][2]) != TYPE_INT):
			return _tno("set24")
		if e["ab"].is_empty():
			return _tno("set25")
		var out: Dictionary = e.duplicate(true)
		for k: String in ROSTER_KEYS + ["dead", "rev"]:
			if own.has(k):
				out[k] = own[k]
			else:
				out.erase(k)




		var gone: bool = own.get("dead", false)
		out["hp"] = 0 if gone else mini(int(e["hp"]), int(own["mhp"]))

		var o_sm: int = int(own.get("sm", 0))
		out["sm"] = o_sm
		if o_sm > 0 and not gone and typeof(e.get("sl")) == TYPE_INT and typeof(e.get("sv")) == TYPE_INT:
			out["sl"] = clampi(int(e["sl"]), 0, o_sm)
			out["sv"] = clampi(int(e["sv"]), 1, EndlessData.SH_LAYER) if int(out["sl"]) > 0 else 0
		else:
			out["sl"] = 0 if gone or o_sm <= 0 else o_sm
			out["sv"] = EndlessData.SH_LAYER if int(out["sl"]) > 0 else 0

		for k: String in out.keys():
			if not (k in ENEMY_KEYS):
				out.erase(k)
		out["lane"] = clampi(int(e["lane"]), 0, DeskData.LANES - 1)
		list.append(out)
	t_fixed = 0
	if not _t_legal(t, mine):
		return _tno("set26/" + t_why)
	if t_fixed > 0:

		for fi in list.size():
			if list[fi].has("fx"):
				list[fi]["fx"] = t["en"][fi].get("fx", {}).duplicate(true)
	for k: String in T_KEYS:
		if t.has(k):
			st[k] = t[k].duplicate(true) if typeof(t[k]) in [TYPE_DICTIONARY, TYPE_ARRAY] else t[k]
		else:
			st.erase(k)
	st["enemies"] = list
	rng.set_state(int(st["rng"]))
	rng3.set_state(int(st["rng3"]))
	st["potions"] = clampi(int(st["potions"]), 0, max_potions())
	st["hero"]["hp"] = clampi(int(t["hp"]), 0 if str(st["phase"]) == "dead" else 1, int(hs["max_hp"]))
	st["mana"] = clampi(int(st["mana"]), 0, int(hs["max_mana"]))
	_buffs_changed()
	return true







func reset_transient(charge_key: bool = true) -> void :
	var h: Dictionary = st["hero"]
	st["buffs"] = {}
	st["sh"] = {}
	st["sum"] = {}
	st["hfx"] = {}
	st["twin"] = 0
	st["shield"] = 0
	st["cd"] = {}
	st["gcd"] = 0
	st["lock"] = 0
	st["h_ch"] = 0
	st["nth"] = {}
	st["tc"] = {}
	st["pot_cd"] = 0
	st["pot_hot"] = 0
	st["pot_tick"] = 0
	st["ezones"] = []
	st["chan"] = {}
	st["zones"] = []
	for k: String in T_OPTIONAL:
		st.erase(k)
	_buffs_changed()
	recompute()
	h["hp"] = hs["max_hp"]
	st["mana"] = hs["max_mana"]
	st["potions"] = max_potions()
	lt = int(st["tick"])
	match str(st["phase"]):
		"travel", "fight":


			var begun: bool = int(st["wave"]) > 0
			st["enemies"] = []
			st["wave"] = 0
			st["phase"] = "travel"
			st["phase_t"] = Defs.TRAVEL_TICKS
			st["wt"] = Defs.WAVE_INITIAL_MS
			if begun and cur_needs_key() and charge_key:
				st["cor"] = 0
				if keys() < 1:
					if int(unlocked_arr()[int(st["zone"]) - 1]) >= Defs.MINI_DEPTH:
						st["depth"] = Defs.MINI_DEPTH
					else:
						st["phase"] = "nokey"
						st["phase_t"] = 0
				else:
					st["keys"][difficulty()] = keys() - 1
		"dead":
			h["hp"] = 0
			st["enemies"] = []
			st["phase_t"] = dead_ticks()
		"done":
			st["enemies"] = []
			st["phase_t"] = Defs.RERUN_TICKS
		_:
			st["enemies"] = []
			st["phase_t"] = 0



func _econ_view() -> Dictionary:
	st["rng2"] = rng2.s
	var view: Dictionary = st.duplicate()
	for k: String in T_KEYS:
		view.erase(k)
	for k: String in HASH_SKIP:
		view.erase(k)
	var hero: Dictionary = st["hero"].duplicate()
	hero.erase("hp")
	view["hero"] = hero
	var roster: Array = []
	for e: Dictionary in st["enemies"]:
		roster.append([str(e["t"]), int(e["lvl"]), int(e["mhp"]), int(e["xp"]), 1 if e.get("dead", false) else 0, 1 if e.get("rev", false) else 0])
	view["enemies"] = roster
	var mails: Array = []
	for m: Dictionary in st["mail"]:
		var mm: Dictionary = m.duplicate()
		mm.erase("at")
		mm["done"] = 1 if int(m["done"]) != 0 else 0
		mails.append(mm)
	view["mail"] = mails
	return view



func econ_hash() -> String:
	return JSON.stringify(_econ_view(), "", true).sha256_text()




func econ_digest() -> String:
	var h: Dictionary = st["hero"]
	var ids: = 0
	var n: = 0
	for list: Array in [st["inv"], st["loot"], st["stash"]]:
		for item: Dictionary in list:
			ids = (ids * 31 + int(item.get("id", 0)) * 7 + int(item.get("rar", 0)) + int(item.get("up", 0)) * 13 + int(item.get("rfn", 0)) * 131) & 281474976710655
			n += 1
	for slot: String in h["equip"]:
		var worn: Variant = h["equip"][slot]
		if worn != null:
			ids = (ids * 31 + int(worn.get("id", 0)) * 7 + int(worn.get("up", 0)) * 13 + int(worn.get("rfn", 0)) * 131 + slot.hash()) & 281474976710655
	var alive: = 0
	for e: Dictionary in st["enemies"]:
		if not e.get("dead", false):
			alive += 1
	return "%d.%d.%d.%d.%d.%d.%d.%d.%x.%d.%d.%d.%d.%s.%d.%d.%d.%d.%d.%d.%x.%x.%x" % [int(st["tick"]), int(h["lvl"]), int(h["xp"]), int(h["plvl"]), int(h["pxp"]), 
		int(h["gold"]), int(st["next_id"]), n, ids, int(st["zone"]), int(st["depth"]), int(st.get("diff", 0)), int(st["wave"]), str(st["phase"]), 
		st["enemies"].size(), alive, int(st.get("cor", 0)), int(st["deaths_row"]), int(st["stats"]["kills"]), int(st["stats"]["gold"]), 
		JSON.stringify([st["mats"], st["gems"], st["shards"], st["keys"], st["unlocked"], st.get("unl2", []), st["minions"], st["minion"]], "", true).hash(), 
		JSON.stringify([h["ab"], h["sk"], h["pg"], h["bless"], st["life"], st["rec"].size(), st["mail"].size(), st["auction"]["list"].size(), st["auction"]["recv"].size(), 
			st["auto"], st["sellf"], st.get("sellk", {}), st.get("lf", {}), st["sellx"], st["salv"], int(st["pot_tier"]), int(st["pot_at"]), st.get("elixir", {})], "", true).hash(), rng2.s]






func seal_parts() -> Dictionary:
	var h: Dictionary = st["hero"]
	var en: = 0
	for e: Dictionary in st["enemies"]:
		en = (en * 33 + int(e["hp"]) + int(e["mhp"]) * 5 + int(e.get("lvl", 0)) * 3) & 281474976710655
		if int(e.get("sm", 0)) > 0:
			en = (en * 33 + int(e.get("sl", 0)) * 7 + int(e.get("sv", 0)) % 1000000007) & 281474976710655
	return {"hp": int(h["hp"]), "mana": int(st.get("mana", 0)), "potions": int(st.get("potions", 0)), "gold": int(h["gold"]), 
		"xp": int(h["xp"]), "lvl": int(h["lvl"]), "plvl": int(h.get("plvl", 0)), "stats": hs.hash(), 
		"elixir": str(st.get("elixir", {})).hash(), "enemies": en}



const DIGEST_FIELDS: Array[String] = ["tick", "lvl", "xp", "plvl", "pxp", "gold", "next_id", "items", "item_ids", "zone", "depth", 
	"diff", "wave", "phase", "enemies", "alive", "corruption", "deaths_row", "kills", "gold_total", "mats_gems_keys_pets", "skills_settings", "rng"]



static func digest_diff(client_h: String, server_h: String) -> Dictionary:
	var a: PackedStringArray = client_h.split(".")
	var b: PackedStringArray = server_h.split(".")
	var out: = {}
	for i in maxi(a.size(), b.size()):
		var va: String = a[i] if i < a.size() else "-"
		var vb: String = b[i] if i < b.size() else "-"
		if va != vb:
			out[DIGEST_FIELDS[i] if i < DIGEST_FIELDS.size() else "f%d" % i] = "%s>%s" % [va.left(16), vb.left(16)]
	return out




func econ_parts() -> Dictionary:
	var view: Dictionary = _econ_view()
	var out: = {}
	for k: String in view:
		if k == "hero":
			for hk: String in view["hero"]:
				out["hero." + hk] = JSON.stringify(view["hero"][hk], "", true).hash()
		else:
			out[k] = JSON.stringify(view[k], "", true).hash()
	return out


static func parts_diff(client_p: Dictionary, server_p: Dictionary) -> Array:
	var out: Array = []
	for k: String in server_p:
		if not client_p.has(k) or int(client_p[k]) != int(server_p[k]):
			out.append(k)
	for k: String in client_p:
		if not server_p.has(k):
			out.append(k)
	out.sort()
	return out


func seal() -> int:
	var h: Dictionary = st["hero"]
	var x: int = int(st["tick"]) * 1000003 + int(h["hp"]) * 8191 + int(st.get("mana", 0)) * 131 + int(st.get("potions", 0)) * 17\
	+ int(h["gold"]) * 7 + int(h["xp"]) * 3 + int(h["lvl"]) * 524287 + int(h.get("plvl", 0)) * 65537 + hs.hash()

	x += int(st.get("elixir", {}).get("t", 0)) * 11 + str(st.get("elixir", {}).get("id", "")).hash()
	for e: Dictionary in st["enemies"]:
		x = (x * 33 + int(e["hp"]) + int(e["mhp"]) * 5 + int(e.get("lvl", 0)) * 3) & 281474976710655
		if int(e.get("sm", 0)) > 0:
			x = (x * 33 + int(e.get("sl", 0)) * 7 + int(e.get("sv", 0)) % 1000000007) & 281474976710655
	return x



static func _ints(v: Variant) -> Variant:
	match typeof(v):
		TYPE_FLOAT:
			return int(v)
		TYPE_DICTIONARY:
			var d: = {}
			for k: Variant in v:
				d[k] = _ints(v[k])
			return d
		TYPE_ARRAY:
			var a: Array = []
			for x: Variant in v:
				a.append(_ints(x))
			return a
	return v






func compute_stats(equip_override: Dictionary = {}) -> Dictionary:
	var h: Dictionary = st["hero"]
	var c: Dictionary = Defs.CLASSES[h["cls"]]
	var equip: Dictionary = h["equip"] if equip_override.is_empty() else equip_override
	var tot: = {}
	var fx_seen: = {}
	for slot: String in Defs.EQUIP_SLOTS:
		if equip.has(slot) and equip[slot] != null:
			var item: Dictionary = equip[slot]
			var fkey: String = Items.effect_key(item)
			var fx_twice: bool = fkey != "" and fx_seen.has(fkey)
			fx_seen[fkey] = true
			for k: String in item["stats"]:
				tot[k] = int(tot.get(k, 0)) + Items.stat_of(item, k)

			if Items.is_kon(item):
				for m: Array in Items.kon_mods(item):
					var kkey: String = str(c["primary"]) if str(m[0]) == "main" else str(m[0])
					tot[kkey] = int(tot.get(kkey, 0)) + int(m[1])

			for m: Array in Items.corrupt_mods(item):
				tot[m[0]] = int(tot.get(m[0], 0)) + int(m[1])

			for m: Array in ([] if fx_twice else unique_of(item).get("mods", [])):
				tot[m[0]] = int(tot.get(m[0], 0)) + int(m[1])

			for m: Array in Items.gem_mods(item):
				tot[m[0]] = int(tot.get(m[0], 0)) + int(m[1])


			for m: Array in Items.sigil_mods(item):
				var skey: String = str(c["primary"]) if str(m[0]) == "main" else str(m[0])
				tot[skey] = int(tot.get(skey, 0)) + int(m[1])

			var ufx: Array = Items.uber_fx(item)
			if ufx.size() == 2 and str(ufx[0]) == "s":
				for m: Array in Items.sigil_def(str(ufx[1])).get("mods", []):
					var ukey: String = str(c["primary"]) if str(m[0]) == "main" else str(m[0])
					tot[ukey] = int(tot.get(ukey, 0)) + int(m[1])

	for m: Array in (pet_def(str(st["minion"]), pet_stars(str(st["minion"]))).get("mods", []) if MinionData.MINIONS.has(str(st.get("minion", ""))) else []):
		var mkey: String = str(c["primary"]) if str(m[0]) == "main" else str(m[0])
		tot[mkey] = int(tot.get(mkey, 0)) + int(m[1])

	var worn_bl: = {}
	for bl: Variant in h.get("bless", []):
		if bl != null:
			worn_bl[str(bl.get("bl", ""))] = true
			for m: Array in BlessData.BLESSINGS.get(str(bl.get("bl", "")), {}).get("mods", []):
				var bkey: String = str(c["primary"]) if str(m[0]) == "main" else str(m[0])
				tot[bkey] = int(tot.get(bkey, 0)) + int(m[1])


	if st.get("ecurse", "") != "" and is_endless():
		for cu: Array in EndlessData.curse_mods(str(st["ecurse"]), int(st.get("endless", 0))):
			tot[cu[0]] = int(tot.get(cu[0], 0)) + int(cu[1])


	if h.has("cube"):
		for cm: Array in cube_mods():
			tot[cm[0]] = int(tot.get(cm[0], 0)) + int(cm[1])
		for cbid: String in cube_charms():
			if worn_bl.has(cbid):
				continue
			worn_bl[cbid] = true
			for m: Array in BlessData.BLESSINGS[cbid].get("mods", []):
				var ckey: String = str(c["primary"]) if str(m[0]) == "main" else str(m[0])
				tot[ckey] = int(tot.get(ckey, 0)) + int(m[1])

	for ubid: String in uber_charms():
		if worn_bl.has(ubid):
			continue
		worn_bl[ubid] = true
		for m: Array in BlessData.BLESSINGS[ubid].get("mods", []):
			var ubkey: String = str(c["primary"]) if str(m[0]) == "main" else str(m[0])
			tot[ubkey] = int(tot.get(ubkey, 0)) + int(m[1])

	for m: Array in Defs.ELIXIRS.get(elixir_id(), {}).get("mods", []):
		tot[m[0]] = int(tot.get(m[0], 0)) + int(m[1])

	for bm: Array in best_mods():
		tot[bm[0]] = int(tot.get(bm[0], 0)) + int(bm[1])


	var lvl: int = h["lvl"]
	for k: String in LIFE_GEAR_KEYS:
		if lf.has(k):
			tot[k] = int(tot.get(k, 0)) + int(lf[k])

	var pg: Dictionary = h.get("pg", {})
	for key: String in pg:
		var node: Dictionary = Defs.PARAGON[key]
		var stat: String = str(c["primary"]) if str(node["stat"]) == "main" else str(node["stat"])
		tot[stat] = int(tot.get(stat, 0)) + int(pg[key]) * int(node["per"])

	for stat: String in tmods:
		var key: String = str(c["primary"]) if stat == "main" else stat
		tot[key] = int(tot.get(key, 0)) + int(tmods[stat])
	var o: = {}
	o["max_mana"] = Defs.BASE_MANA + int(tot.get("mana", 0))


	var primary: int = DeskData.HERO_PRIMARY + int(tot.get(str(c["primary"]), 0)) + _conv(o, "primary")
	primary = Sim.mulq(primary, (10000 + int(tot.get("primary_bp", 0))), 10000)
	o["primary"] = primary

	o["max_hp"] = maxi(1, (int(c["hp"]) + int(c["hp_lvl"]) * (lvl - 1) + int(tot.get("hp", 0))) * (10000 + maxi(-9000, int(tot.get("hp_bp", 0)))) / 10000)

	if int(tot.get("hp_more_bp", 0)) != 0:
		o["max_hp"] = maxi(1, int(o["max_hp"]) * (10000 + int(tot["hp_more_bp"])) / 10000)
	o["max_hp"] = int(o["max_hp"]) + _conv(o, "max_hp")



	o["atk"] = int(tot.get("wdmg", 1)) + int(tot.get("dmg_flat", 0))
	o["hit"] = maxi(1, int(o["atk"]) * (100 + primary) / 100 * Defs.class_dmg_pct(str(h["cls"]), int(h["lvl"])) / 100)
	o["dmg_bp"] = int(tot.get("dmg_bp", 0))
	var shown: int = Sim.mulq(int(o["hit"]), (10000 + int(o["dmg_bp"])), 10000)
	o["dmg_min"] = maxi(1, shown * (1000 - Defs.HIT_SPREAD_PM) / 1000)
	o["dmg_max"] = maxi(int(o["dmg_min"]), shown * (1000 + Defs.HIT_SPREAD_PM) / 1000)

	o["wspd"] = int(tot.get("wspd", 100))
	o["aspd_bp"] = int(tot.get("aspd_bp", 0))
	o["aspd"] = maxi(1000, (10000 + int(o["aspd_bp"])) * int(o["wspd"]) / 100)
	o["atk_need"] = int(c["atk_ms"]) * 100
	o["crit_bp"] = clampi(DeskData.HERO_CRIT_BP + int(tot.get("crit_bp", 0)), 0, Defs.CAP_CRIT_BP)
	o["shield_bp"] = int(tot.get("shield_bp", 0))
	o["ablvl"] = int(tot.get("ablvl", 0))
	o["react_bp"] = int(tot.get("react_bp", 0))



	var attr: String = str(c["primary"])
	var a_str: int = primary if attr == "str" else int(tot.get("str", 0))
	var a_int: int = primary if attr == "int" else int(tot.get("int", 0))
	var a_dex: int = primary if attr == "dex" else int(tot.get("dex", 0))
	o["armor"] = (int(tot.get("armor", 0)) + a_str) * (10000 + int(tot.get("armor_bp", 0))) / 10000
	o["mres"] = (int(tot.get("mres", 0)) + a_int) * (10000 + int(tot.get("mres_bp", 0))) / 10000
	o["armor"] = int(o["armor"]) + _conv(o, "armor")
	o["mres"] = int(o["mres"]) + _conv(o, "mres")

	o["regen"] = int(tot.get("regen", 0)) + int(o["max_hp"]) * int(tot.get("regen_mhp_bp", 0)) / 10000
	o["loh"] = int(tot.get("loh", 0)) + int(o["max_hp"]) * int(tot.get("loh_mhp_bp", 0)) / 10000

	o["dodge_bp"] = clampi(DeskData.HERO_DODGE_BP + int(Defs.CLASS_DODGE_BP.get(str(h["cls"]), 0)) + int(tot.get("dodge_bp", 0)), 0, Defs.CAP_DODGE_BP)

	o["critdmg_bp"] = DeskData.HERO_CRITDMG_BP + int(tot.get("critdmg_bp", 0)) + _conv(o, "critdmg_bp")
	for dt: String in Defs.DMG_TYPES:
		o["dmg_%s_bp" % dt] = int(tot.get("dmg_%s_bp" % dt, 0))
		o["res_%s_bp" % dt] = clampi(int(tot.get("res_%s_bp" % dt, 0)), 0, Defs.CAP_RES_BP)
		o["res_%s_raw" % dt] = int(tot.get("res_%s_bp" % dt, 0))



	var thorns_flat: int = int(tot.get("thorns", 0))
	if Defs.THORNS_MAIN:
		thorns_flat = thorns_flat * (100 + primary) / 100 * Defs.class_dmg_pct(str(h["cls"]), int(h["lvl"])) / 100
	var thorns: int = thorns_flat + int(o["armor"]) * int(tot.get("armor_thorns_bp", 0)) / 10000 + _conv(o, "thorns")
	o["thorns"] = Sim.mulq(thorns, (10000 + int(tot.get("thorns_bp", 0)) + int(o["dmg_physical_bp"]) + int(o["dmg_bp"])), 10000)
	o["thorns"] = int(o["thorns"]) * (10000 + int(tot.get("thorns_more_bp", 0))) / 10000


	o["cdr_bp"] = clampi(int(tot.get("cdr_bp", 0)), 0, Defs.CAP_CDR_BP)
	o["cd_rate_bp"] = 100000000 / (10000 - int(o["cdr_bp"]))
	o["skill_rate"] = int(o["cd_rate_bp"]) / 100
	o["gf_bp"] = int(tot.get("gf_bp", 0))
	o["mf_bp"] = int(tot.get("mf_bp", 0))
	o["dq_bp"] = int(tot.get("dq_bp", 0))
	o["xp_bp"] = int(tot.get("xp_bp", 0))
	o["boss_bp"] = int(tot.get("boss_bp", 0)) + int(Defs.CLASS_BOSS_BP.get(str(h["cls"]), 0))
	o["drop_bp"] = lfv("drop_bp")
	o["mana_regen"] = int(tot.get("manaregen", 0))
	o["lok"] = int(tot.get("lok", 0))
	o["mok"] = int(tot.get("mok", 0))
	o["dot_bp"] = int(tot.get("dot_bp", 0))
	o["heal_bp"] = int(tot.get("heal_bp", 0))

	if int(tot.get("dodge_pdr_bp", 0)) > 0:
		o["res_physical_bp"] = mini(Defs.CAP_RES_BP, int(o["res_physical_bp"]) + int(o["dodge_bp"]) * int(tot["dodge_pdr_bp"]) / 10000)
	o["dr_bp"] = int(tot.get("dr_bp", 0)) + Defs.class_guard_bp(str(h["cls"]), lvl)

	for k: String in COND_KEYS + ["basic_bp", "strong_bp", "special_bp", "vuln_bp"]:
		o[k] = int(tot.get(k, 0))
	o["mcr_bp"] = mini(Defs.CAP_MCR_BP, int(tot.get("mcr_bp", 0)))
	o["critres_bp"] = mini(10000, int(tot.get("critres_bp", 0)) + (a_dex * 10000 / (a_dex + Defs.DEX_CRITRES) if a_dex > 0 else 0))
	o["potions"] = int(tot.get("potions", 0))
	o["potion_bp"] = int(tot.get("potion_bp", 0)) + lfv("potion_bp")
	o["potheal_bp"] = int(tot.get("potheal_bp", 0))
	o["move_bp"] = int(tot.get("move_bp", 0))

	o["revive_bp"] = mini(Defs.CAP_REVIVE_BP, int(tot.get("revive_bp", 0)))
	o["potcd_bp"] = mini(Defs.CAP_POTCD_BP, int(tot.get("potcd_bp", 0)))
	o["minion_bp"] = int(tot.get("minion_bp", 0))
	o["minion_more_bp"] = int(tot.get("minion_more_bp", 0))
	o["lodge"] = int(tot.get("lodge", 0))
	o["bigdr_bp"] = mini(Defs.CAP_BIGDR_BP, int(tot.get("bigdr_bp", 0)))
	o["moc"] = int(tot.get("moc", 0))
	o["dps10"] = _estimate_dps10(o, c)
	return o




func _conv(o: Dictionary, dst: String) -> int:
	var v: = 0
	for c: Array in tconv:
		if str(c[1]) == dst and o.has(c[0]):
			v += int(o[c[0]]) * int(c[2]) / 10000
			if cov_on and c.size() > 3 and int(o[c[0]]) * int(c[2]) / 10000 != 0:
				cov[c[3]][0] += 1
	return v




func ability_pm(id: String) -> int:
	var ab: Dictionary = Defs.ABILITIES[id]
	var lv: int = ability_level(id)
	var total: = 0
	var once: = 0
	var first: = true
	for key: String in ["hits", "end", "zend"]:
		for g: Dictionary in ab.get(key, []):
			if str(g.get("when", "")) == "nth":
				continue
			var n: int = int(g.get("n", 1))
			if first or bool(ab.get("strikes_all", false)):
				n += amv(id, "strikes") / 10000
				first = false

			if str(g["a"]) in ["multi", "chain"] and not g.get("rep", false):
				n = mini(n, 2)
			var v: int = (int(g["pm"]) + int(g["lv"]) * (lv - 1)) * n
			v = v * (10000 + amv(id, "twin")) / 10000
			if str(g["a"]) in ["near", "all", "splash"]:
				v = v * 3 / 2
			if key == "hits":
				total += v
			else:
				once += v
	if ab.has("chan") and int(ab["chan"][1]) > 0:

		var iv: int = int(ab["chan"][1])
		if ab.has("ramp"):
			iv = (iv + int(ab["ramp"][1])) / 2
		total = total * (int(ab["chan"][0]) / maxi(1, iv))
	elif ab.has("zone"):
		total = total * maxi(1, int(ab["zone"][0]) / int(ab["zone"][1]))
	elif ab.has("summon"):
		total = total * (int(ab["summon"][0]) / int(ab["summon"][1]))
	total += once
	if ab.has("spend"):
		total = Sim.mulq(total, (10000 + 3 * int(ab["spend"][1])), 10000)
	return Sim.mulq(Sim.mulq(total, (10000 + amv(id, "dmg")), 10000), maxi(0, 10000 + amv(id, "more")), 10000)







func _estimate_dps10(o: Dictionary, c: Dictionary) -> int:
	var hit: int = (int(o["dmg_min"]) + int(o["dmg_max"])) / 2
	hit = Sim.mulq(hit, (10000 + int(o["crit_bp"]) * int(o["critdmg_bp"]) / 10000), 10000)

	var actions: int = 1000 * int(o["aspd"]) / int(o["atk_need"])
	var slots: Array = st["hero"]["ab"]["slots"]
	var total: = 0
	var used: = 0
	var per_action: = {}
	var bid: = ""
	var sid: = ""
	for i in slots.size():
		var id: String = str(slots[i])
		if id == "" or not Defs.ABILITIES.has(id):
			continue
		var ab: Dictionary = Defs.ABILITIES[id]
		var kind: String = ab["kind"]
		var dmg: int = Sim.mulq(hit, ability_pm(id), 1000)
		dmg = Sim.mulq(Sim.mulq(dmg, (10000 + int(o["dmg_%s_bp" % str(ab["type"])])), 10000), (10000 + int(o["%s_bp" % kind])), 10000)
		if kind == "special":
			var cd: int = maxi(1000, ability_cd_total(id))
			var n: int = mini(actions - used, 1000 * int(o["cd_rate_bp"]) / cd / 100)
			if n > 0 and dmg > 0:
				used += n
				total = Sim.sat_add(total, Sim.mulq(dmg, n, 1))
		else:
			if kind == "basic" and bid == "":
				bid = id
				per_action[0] = dmg
			elif kind == "strong" and sid == "":
				sid = id
				per_action[1] = dmg
	var rest: int = maxi(0, actions - used)
	var strong_n: = 0
	if sid != "" and Defs.ABILITIES.has(sid) and rest > 0:

		var gain: int = (ability_gain(bid) if bid != "" and Defs.ABILITIES.has(bid) else 0) * 100 + int(o["mana_regen"]) * 10000 / maxi(1, actions)
		var cost: int = maxi(1, int(Defs.ABILITIES[sid]["cost"]) * (10000 + amv(sid, "cost")) / 10000 * (10000 - int(o["mcr_bp"])) / 10000) * 100
		strong_n = mini(rest, rest * gain / (cost + gain))
		var chan: Array = Defs.ABILITIES[sid].get("chan", [0, 0])
		if int(chan[0]) > 0:

			var busy: int = maxi(1, int(chan[0]) * int(o["aspd"]) / int(o["atk_need"]) / 100)
			strong_n = mini(strong_n, rest / busy)
			rest -= strong_n * (busy - 1)
	total = Sim.sat_add(total, Sim.sat_add(Sim.mulq(int(per_action.get(1, 0)), strong_n, 1), Sim.mulq(int(per_action.get(0, 0)), maxi(0, rest - strong_n), 1)))
	var cond: int = int(o["vs_healthy_bp"]) * 30 + int(o["vs_injured_bp"]) * 30 + int(o["boss_bp"]) * 15 + int(o["vs_distant_bp"]) * (40 if c["ranged"] else 10)
	var can: Dictionary = Defs.CLASS_STATUS[st["hero"]["cls"]]
	for pair: Array in COND_STATUS + [["vulnerable", "vuln_bp"]]:
		if can.has(pair[0]):
			cond += int(o[pair[1]]) * 25
	var dps: int = Sim.mulq(total / 10, 1000000 + cond, 1000000)
	return Sim.mulq(dps, 2, 1) if hound_x2() else dps



const COND_STATUS: Array = [["chill", "vs_slowed_bp"], ["stun", "vs_stunned_bp"], ["bleed", "vs_bleed_bp"], ["poison", "vs_poison_bp"], 
	["burn", "vs_burn_bp"], ["static", "vs_static_bp"]]

const COND_KEYS: Array[String] = ["vs_healthy_bp", "vs_injured_bp", "vs_slowed_bp", "vs_stunned_bp", "vs_bleed_bp", "vs_poison_bp", 
	"vs_burn_bp", "vs_static_bp", "vs_distant_bp"]



func power(stats: Dictionary) -> int:
	return Sim.mulq(int(stats["dps10"]), toughness(stats) / 10, 1)





func toughness(stats: Dictionary) -> int:
	var lvl: int = Defs.enemy_level(int(st["zone"]), int(st["depth"]), difficulty())
	var pool: Array = Defs.stage_mobs(int(st["zone"]), int(st["depth"]))
	var ra: int = Defs.armor_reduction_bp(int(stats["armor"]), lvl)
	var rm: int = Defs.armor_reduction_bp(int(stats["mres"]), lvl)
	var inf: Array = Defs.infusion(int(st["zone"]), int(st["depth"]), difficulty())




	var drf: int = 10000 - clampi(int(stats.get("dr_bp", 0)), -10000, Defs.CAP_DR_BP)
	var part_sum: = 0
	for t: String in pool:
		var dt: String = str(Defs.MOBS[t]["dt"])
		var rest: int = (10000 - (ra if dt == "physical" else rm)) * (10000 - clampi(int(stats.get("res_%s_bp" % dt, 0)), 0, Defs.CAP_RES_BP)) / 10000 * drf / 10000
		var part: int = Defs.dmg_after_floor_bp(rest)
		if dt == "physical" and int(inf[1]) > 0:
			var rest2: int = (10000 - rm) * (10000 - clampi(int(stats.get("res_%s_bp" % str(inf[0]), 0)), 0, Defs.CAP_RES_BP)) / 10000 * drf / 10000
			part += Defs.dmg_after_floor_bp(rest2) * int(inf[1]) / 100
		part_sum += part
	var part_avg: int = maxi(100, part_sum / pool.size())
	return int(stats["max_hp"]) * 10000 / part_avg * 10000 / (10000 - clampi(int(stats["dodge_bp"]), 0, Defs.CAP_DODGE_BP))



func is_upgrade(item: Dictionary) -> bool:
	var h: Dictionary = st["hero"]
	if Items.is_fixed(item):
		return false
	if Items.equip_error(item, str(h["cls"]), int(h["lvl"])) != "":
		return false
	var eq: Dictionary = h["equip"].duplicate()
	eq[equip_target(item)] = item
	return power(stats_with(eq)) > power(hs)






func stats_with(eq: Dictionary) -> Dictionary:
	var h: Dictionary = st["hero"]
	var o: Dictionary = compute_stats(eq)
	var same: = int(o.get("ablvl", 0)) == int(hs.get("ablvl", 0))
	if same:
		var now: = {}
		var then: = {}
		for slot: String in Defs.EQUIP_SLOTS:
			var a: Variant = h["equip"].get(slot)
			var b: Variant = eq.get(slot)
			if a != null and Items.effect_key(a) != "":
				now[Items.effect_key(a)] = true
			if b != null and Items.effect_key(b) != "":
				then[Items.effect_key(b)] = true
		same = now.size() == then.size() and now.has_all(then.keys())
	if same:

		var wa: Variant = h["equip"].get("weapon")
		var wb: Variant = eq.get("weapon")
		same = (str(wa.get("wtype", "")) if wa != null else "") == (str(wb.get("wtype", "")) if wb != null else "")
	if same:
		return o
	var keep_eq: Dictionary = h["equip"]
	var keep_hs: Dictionary = hs
	h["equip"] = eq
	_auto_slot()
	_talent_recalc()
	o = compute_stats()
	if int(o.get("ablvl", 0)) != int(hs.get("ablvl", 0)):
		hs = o
		_talent_recalc()
		o = compute_stats()
	h["equip"] = keep_eq
	hs = keep_hs
	_auto_slot()
	_talent_recalc()
	return o



func slots_for(item: Dictionary) -> Array:
	return ["ring", "ring2"] if str(item["slot"]) == "ring" else [str(item["slot"])]




func equip_target(item: Dictionary) -> String:
	var opts: Array = slots_for(item)
	var equip: Dictionary = st["hero"]["equip"]

	if item.has("uq"):
		for slot: String in opts:
			var worn: Variant = equip.get(slot)
			if worn != null and str(worn.get("uq", "")) == str(item["uq"]):
				return slot
	for slot: String in opts:
		if not equip.has(slot) or equip[slot] == null:
			return slot
	var best: String = opts[0]
	if opts.size() > 1:
		var best_power: = -1
		for slot: String in opts:
			var eq: Dictionary = equip.duplicate()
			eq[slot] = item
			var p: int = power(stats_with(eq))
			if p > best_power:
				best_power = p
				best = slot
	return best




func kon_worn() -> Array:
	var out: Array = []
	var equip: Dictionary = st["hero"]["equip"]
	for slot: String in Defs.EQUIP_SLOTS:
		var worn: Variant = equip.get(slot)
		if worn != null and Items.is_kon(worn):
			out.append(worn)
	return out



func equip_slot_of(item: Dictionary) -> String:
	var equip: Dictionary = st["hero"]["equip"]
	for slot: String in Defs.EQUIP_SLOTS:
		if equip.has(slot) and equip[slot] != null and int(equip[slot]["id"]) == int(item["id"]):
			return slot
	return ""


func recompute() -> void :
	_auto_slot()
	_life_recalc()
	_talent_recalc()
	_unique_recalc()
	_kit_scan()
	var first: bool = hs.is_empty()
	var lv_before: int = int(hs.get("ablvl", 0))
	hs = compute_stats()
	if first or int(hs.get("ablvl", 0)) != lv_before:

		_talent_recalc()
		hs = compute_stats()
	_buffs_changed()
	var h: Dictionary = st["hero"]
	h["hp"] = mini(int(h["hp"]), int(hs["max_hp"]))


	if st.has("mana"):
		st["mana"] = mini(int(st["mana"]), int(hs["max_mana"]))
	if st.has("potions"):
		st["potions"] = mini(int(st["potions"]), max_potions())








func _kit_scan() -> void :
	var h: Dictionary = st["hero"]
	var cls: String = str(h["cls"])
	var slots: Array = h["ab"]["slots"]
	var ascs: Array = asc_active()
	var key: String = "%s|%s|%s|%s|%s" % [cls, JSON.stringify(h["sk"]), JSON.stringify(slots), JSON.stringify(tl.keys()), JSON.stringify(ascs)]

	for src: String in tl:
		if src.length() > 2 and src[1] == ":":
			key += "|%d" % (tl[src][0] as Dictionary).hash()
	if key != _bok_key:
		_bok_key = key

		_cache_mx.lock()
		var hit: Variant = _bok_cache.get(key)
		_cache_mx.unlock()
		if hit != null:
			bok = (hit as Dictionary).duplicate()
		else:
			_bok_build(cls, h, slots, ascs)
			_cache_mx.lock()
			if _bok_cache.size() > 2048:
				_bok_cache.clear()
			_bok_cache[key] = bok.duplicate()
			_cache_mx.unlock()
	if not st.has("buffs"):
		return
	for sid: String in st["buffs"].keys():
		if not bok.has(sid):
			st["buffs"].erase(sid)
			st["sh"].erase(sid)
	for aid: String in st["sum"].keys():

		if not (aid in slots) or not Defs.ABILITIES.has(aid) or not Defs.ABILITIES[aid].has("summon"):
			st["sum"].erase(aid)
	if not st["chan"].is_empty() and not (str(st["chan"].get("id", "")) in slots):
		st["chan"] = {}
	if not st["zones"].is_empty():
		var keep: Array = []
		for z: Dictionary in st["zones"]:
			if str(z.get("id", "")) in slots:
				keep.append(z)
		st["zones"] = keep





func _bok_build(cls: String, h: Dictionary, slots: Array, ascs: Array) -> void :
	var parts: Array = [KitData.CLASS_KIT.get(cls, {})]
	for id: String in h["sk"]:
		if Defs.TALENTS.has(id) and int(h["sk"][id]) >= 1:
			parts.append(Defs.TALENTS[id])

	for aid: Variant in ascs:
		if Defs.TALENTS.has(str(aid)):
			parts.append(Defs.TALENTS[str(aid)])
	for id: Variant in slots:
		if Defs.ABILITIES.has(str(id)):
			parts.append(Defs.ABILITIES[str(id)])
	for src: String in tl:
		if src.length() > 2 and src[1] == ":":
			parts.append(tl[src][0])


	var text: String = JSON.stringify(parts.duplicate(true))
	bok = {}
	var grew: = true
	while grew:
		grew = false
		for sid: String in Defs.BUFFS:
			if not bok.has(sid) and text.contains("\"" + sid + "\""):
				bok[sid] = true
				grew = true
				text += JSON.stringify((Defs.BUFFS[sid] as Dictionary).duplicate(true))

func _extra_cap(id: String) -> int:
	var ab: Dictionary = Defs.ABILITIES[id]
	var cap: = 60000
	if ab.has("dump"):
		cap += int(hs["max_mana"]) * int(ab["dump"])
	if ab.has("drain"):
		cap += 100 * int(ab["drain"][1])
	if ab.has("spend"):
		cap += buff_max(str(ab["spend"][0])) * (int(ab["spend"][1]) + maxi(0, amv(id, "spend")))
	return cap









func _free_cast_ids() -> Dictionary:
	var out: = {}
	for on: String in rules:
		for r: Dictionary in rules[on]:
			for a: Variant in r.get("do", []):
				if typeof(a) == TYPE_ARRAY and a.size() >= 2 and str(a[0]) == "cast":
					out[str(a[1])] = true
	return out


func _t_legal(t: Dictionary, mine: Array) -> bool:
	var slots: Array = st["hero"]["ab"]["slots"]
	var max_hp: int = int(hs["max_hp"])
	for sid: String in t["buffs"]:
		if not bok.has(sid):
			return _tno("legal1")
		var b: Dictionary = Defs.BUFFS[sid]
		var cur: Array = t["buffs"][sid]
		var lv: int = int(cur[2])
		if lv < 1 or lv > 40 or int(cur[1]) < 1 or int(cur[1]) > buff_max(sid):
			return _tno("legal2")
		if int(b["ms"]) <= 0:
			if int(cur[0]) != -1:
				return _tno("legal3")
		else:
			var dur: int = int(b["ms"]) + int(b.get("ms_lv", 0)) * (lv - 1)
			if cov_on and _cv_pot.has(sid):
				for ck: String in _cv_pot[sid]:
					cov[ck][0] += 1
			if tpot.has(sid):
				dur = dur * (10000 + int(tpot[sid][1])) / 10000 + int(tpot[sid][2])


			dur = Sim.mulq(dur, (10000 + _buffdur_bp(sid)), 10000)
			if sid == "dragonform" and _tlh("wb_jext"):
				dur += 4000
			if int(cur[0]) > dur + Defs.TICK_MS:


				cur[0] = dur
				t_fixed += 1
			if int(cur[0]) < 1:
				return _tno("legal4")
	for sid: String in t["sh"]:

		var sh_cap: int = max_hp * 3 * (10000 + maxi(0, int(hs.get("shield_bp", 0)))) / 10000
		if tpot.has(sid):
			sh_cap = Sim.mulq(sh_cap, (10000 + maxi(0, int(tpot[sid][0]))), 10000)
		if t["buffs"].has(sid) and Defs.BUFFS[sid].has("shield") and int(t["sh"][sid]) > sh_cap:
			t["sh"][sid] = sh_cap
			t_fixed += 1
		if not t["buffs"].has(sid) or not Defs.BUFFS[sid].has("shield") or int(t["sh"][sid]) < 1:
			return _tno("legal5")
	for aid: String in t["cd"]:
		if int(t["cd"][aid]) < 0 or int(t["cd"][aid]) > (int(Defs.ABILITIES[aid]["cd"]) + 600000) * 100:
			return _tno("legal6")

	if int(t["gcd"]) > Defs.GLOBAL_COOLDOWN_MS + Defs.TICK_MS or int(t["lock"]) > 60000 or int(t["pot_cd"]) > 6000 or int(t["pot_cd"]) < -1\
	or int(t["pot_hot"]) < 0 or int(t["pot_hot"]) > 600 or int(t["pot_tick"]) < 0 or int(t["pot_tick"]) > max_hp * 4\
	or int(t["h_ch"]) < 0 or int(t["h_ch"]) > int(hs["atk_need"]) * 2 + 2000000 or int(t["shield"]) < 0:
		return _tno("legal7")
	for k: String in t["tc"]:
		if int(t["tc"][k]) < 0 or int(t["tc"][k]) > 3600000:
			return _tno("legal8")
	for k: String in t["nth"]:
		if int(t["nth"][k]) < 0 or int(t["nth"][k]) > 100000:
			return _tno("legal9")
	var c: Dictionary = t["chan"]
	if not c.is_empty():
		var cid: String = str(c.get("id", ""))
		if not (cid in slots) or not Defs.ABILITIES[cid].has("chan"):
			return _tno("legal10")
		if int(c["iv"]) < 0 or (int(c["iv"]) > 0 and int(c["iv"]) < 20) or int(c["acc"]) < 0 or int(c["acc"]) > maxi(int(c["iv"]), 0) + Defs.TICK_MS\
		or int(c["t"]) > 600000 or int(c["extra"]) < 0 or int(c["extra"]) > _extra_cap(cid) or int(c.get("n", 0)) < 0 or int(c.get("n", 0)) > 100000:
			return _tno("legal11")
	if t["zones"].size() > 24:
		return _tno("legal12")
	var freec: Dictionary = _free_cast_ids() if not t["zones"].is_empty() else {}
	for z: Dictionary in t["zones"]:
		var zid: String = str(z["id"])

		if not (zid in slots or freec.has(zid)) or not Defs.ABILITIES.has(zid) or not Defs.ABILITIES[zid].has("zone"):
			return _tno("legal13")
		if int(z["iv"]) < 20 or int(z["acc"]) < 0 or int(z["acc"]) > int(z["iv"]) + Defs.TICK_MS or int(z["t"]) > 600000 or int(z["at"]) < -1\
		or int(z["at"]) > Defs.SPAWN_DIST or int(z.get("extra", 0)) < 0 or int(z.get("extra", 0)) > _extra_cap(zid):
			return _tno("legal14")
	for aid: String in t["sum"]:
		if not (aid in slots) or not Defs.ABILITIES[aid].has("summon") or int(t["sum"][aid][0]) < 1 or int(t["sum"][aid][0]) > 3600000\
		or int(t["sum"][aid][1]) < 0 or int(t["sum"][aid][1]) > 600000\
		or (t["sum"][aid].size() > 2 and (int(t["sum"][aid][2]) < 1 or int(t["sum"][aid][2]) > summon_max(aid))):
			return _tno("legal15")
	for z: Dictionary in t["ezones"]:
		if int(z["i"]) >= mine.size() or int(z["iv"]) < 20 or int(z["n"]) < 0 or int(z["n"]) > 1000 or int(z["t"]) > 600000:
			return _tno("legal16")
	var hit_cap: int = maxi(1, int(hs["hit"])) * 150
	for i in mine.size():
		var e: Dictionary = t["en"][i]
		var mob: Dictionary = Defs.MOBS[str(mine[i]["t"])]

		var ph: int = int(e["ph"])
		var phases: Array = mob.get("phases", [])

		var extra: Array = []
		for aid: Variant in mine[i].get("ab", []):
			if str(aid).begins_with("Dk"):
				extra.append(aid)
		if ph < -1 or ph >= phases.size() or e["ab"] != (mob["abil"] if ph < 0 else phases[ph][1]) + extra:
			return _tno("legal17")
		if int(e["lock"]) > 60000 or int(e["ch"]) < - ENEMY_READY or int(e["ch"]) > ENEMY_READY * 3 or int(e["dist"]) < 0 or int(e["dist"]) > Defs.SPAWN_DIST * 2:
			return _tno("legal18")
		for aid: String in e["cds"]:
			if int(e["cds"][aid]) < - Defs.TICK_MS or int(e["cds"][aid]) > int(DeskData.EABIL[aid]["cd"]) + 1000:
				return _tno("legal19")
		for sid: String in e["bf"]:
			var es: Dictionary = DeskData.ESTATUS[sid]
			if int(e["bf"][sid][0]) > int(es["ms"]) + Defs.TICK_MS or int(e["bf"][sid][1]) < 0 or int(e["bf"][sid][1]) > int(es["max"]):
				return _tno("legal20")
		for sid: String in e.get("fx", {}):
			var s: Dictionary = Defs.STATUS[sid]
			var cur: Array = e["fx"][sid]
			var dur: int = (int(s["ms"]) + int(s.get("ms_lv", 0)) * 39) * 4 + 60000
			if int(cur[0]) > dur or int(cur[1]) < 0 or int(cur[1]) > status_max(sid):
				return _tno("legal21")
			if str(s["kind"]) == "dot":

				var dot_cap: int = hit_cap * (10000 + maxi(0, type_bonus(str(s["type"]))) + maxi(0, int(hs["dot_bp"]))) / 10000 * 4
				if int(cur[2]) > dot_cap:
					cur[2] = dot_cap
					t_fixed += 1
				if int(cur[2]) < 0 or int(cur[3]) < - Defs.TICK_MS or int(cur[3]) > int(s["iv"]) + Defs.TICK_MS:
					return _tno("legal22")
			elif int(cur[2]) < 0 or int(cur[2]) > 1000000:
				return _tno("legal23")
	return true



func minion_count(id: String) -> int:
	return 1 if int(st["minions"].get(id, 0)) > 0 else 0



func pet_stars(id: String) -> int:
	return clampi(int(st["minions"].get(id, 0)), 0, Defs.PET_MAX_STARS)



func pet_legend_bp() -> int:
	return mini(10000, Defs.PET_LEG_BASE_BP + Defs.PET_LEG_STEP_BP * (int(st.get("pet_pity", 0)) / Defs.PET_LEG_STEP_PULLS))



func pet_pity_left() -> int:
	return Defs.PET_LEG_STEP_PULLS - int(st.get("pet_pity", 0)) % Defs.PET_LEG_STEP_PULLS



func taz_up_error(n: int, pay: String = "taz") -> String:
	if n < 1 or n > Sim.INTENT_N_MAX:
		return "unknown"
	if pay == "gold":
		if int(st["hero"]["gold"]) < n * Defs.TAZ_GOLD:
			return "no_gold"
	elif mat("small_taz") < n * Defs.TAZ_RATE:
		return "no_small_taz"
	return ""


func pet_pull_error(n: int, pay: String = "stone") -> String:
	if pay == "gold":
		if int(st["hero"]["gold"]) < n * Defs.PET_PULL_GOLD:
			return "no_gold"
	elif mat(Defs.PET_STONE) < n:
		return "no_pet_stone"
	if inv_cap() - st["inv"].size() < n:
		return "pet_no_space"
	return ""


func _pet_roll(rr: DRng) -> String:
	var rar: = 1
	if rr.range_i(1, 10000) <= pet_legend_bp():
		rar = Defs.Rarity.LEGENDARY
		st["pet_pity"] = 0
	else:
		st["pet_pity"] = int(st.get("pet_pity", 0)) + 1
		rar = Defs.Rarity.RARE if rr.range_i(1, 10000) <= Defs.PET_RARE_BP else Defs.Rarity.UNCOMMON
	var pool: Array = []
	for mid: String in MinionData.ORDER:
		if int(MinionData.MINIONS[mid]["rar"]) == rar and not MinionData.is_ult(mid):
			pool.append(mid)
	return str(pool[rr.range_i(0, pool.size() - 1)])


static var _pet_cache: = {}
static var _cache_mx: = Mutex.new()



static func warm_caches() -> void :
	Defs.stage_norm_pct(1, 1, 0)
	sell_keep_keys()
	for id: String in MinionData.MINIONS:
		for st in range(1, Defs.PET_MAX_STARS + 1):
			pet_def(id, st)



static func pet_def(id: String, stars: int) -> Dictionary:
	stars = clampi(stars, 1, Defs.PET_MAX_STARS)
	var key: = "%s/%d" % [id, stars]
	_cache_mx.lock()
	var have: Variant = _pet_cache.get(key)
	_cache_mx.unlock()
	if have != null:
		return have
	var d: Dictionary = MinionData.MINIONS[id].duplicate(true)
	var k: int = stars - 1
	if k > 0:
		var tok: Dictionary = d.get("tok", {})
		for tk: String in tok:
			tok[tk][0] = pet_tok_value(id, tk, tok[tk], stars)
		for m: Array in d.get("mods", []):
			m[1] = int(m[1]) * (10000 + k * Defs.PET_STAR_POWER_BP) / 10000
		for r: Dictionary in d.get("rules", []):
			if typeof(r.get("nth", 0)) == TYPE_INT and int(r.get("nth", 0)) >= 50000:
				r["nth"] = maxi(40000, int(r["nth"]) - (k / 2) * 10000)
			for act: Array in r.get("do", []):
				var ri: = -1
				if str(act[0]) in ["st_around", "st_near"]:
					ri = 2
				elif str(act[0]) == "dmg" and act.size() > 4 and str(act[3]) in ["near", "splash", "others"]:
					ri = 4
				if ri >= 0 and typeof(act[ri]) == TYPE_INT and int(act[ri]) > 0:
					act[ri] = int(act[ri]) * (10000 + k * Defs.PET_STAR_AREA_BP) / 10000
	_cache_mx.lock()
	_pet_cache[key] = d
	_cache_mx.unlock()
	return d


static func pet_tok_down(id: String, key: String, unit: String) -> bool:
	return (unit == "s" and key != "seconds") or (id == "hollow_warlock" and key == "amount")


static func pet_tok_value(id: String, key: String, t: Array, stars: int) -> int:
	var k: int = clampi(stars, 1, Defs.PET_MAX_STARS) - 1
	var base: int = int(t[0])
	if pet_tok_down(id, key, str(t[2])):

		var hb: int = int(MinionData.MINIONS[id].get("star_haste_bp", Defs.PET_STAR_HASTE_BP)) if MinionData.MINIONS.has(id) else Defs.PET_STAR_HASTE_BP
		return base * (10000 - k * hb) / 10000
	var v: int = base * (10000 + k * Defs.PET_STAR_POWER_BP) / 10000
	return mini(v, 10000) if key == "chance" else v



static func minion_of(mob: String) -> String:
	var id: String = str(MinionData.SHARED.get(mob, mob))
	return id if MinionData.MINIONS.has(id) else ""




func _grant_minion(id: String, idx: int = -1) -> void :
	var item: Dictionary = _new_item(Items.make_minion(id))
	_rare_find(item, idx)
	events.append({"e": "minion", "i": idx, "id": id, "new": minion_count(id) == 0})




const ULT_HOARD_PPM: = 5000



static func ult_hoard_pouches() -> Array:
	var out: Array = []
	for pid: String in ForgeData.POUCH_ORDER:
		if not ForgeData.POUCHES[pid].get("retired", false) and not ForgeData.POUCHES[pid].get("ult", false):
			out.append(pid)
	return out



const ULT_HOARD_ULT_PPM: = 20000


static func ult_hoard_pick(r: int, ult_ok: bool = true) -> String:
	var rr: int = clampi(r, 0, 999999)
	if not ult_ok:

		var pool0: Array = ult_hoard_pouches()
		return str(pool0[rr * pool0.size() / 1000000])
	if rr < ULT_HOARD_ULT_PPM:

		var ul: Array = ["ult_gold", "ult_flame", CubeData.ULT_POUCH_BIG]
		return str(ul[rr * ul.size() / ULT_HOARD_ULT_PPM])
	var pool: Array = ult_hoard_pouches()
	return str(pool[(rr - ULT_HOARD_ULT_PPM) * pool.size() / (1000000 - ULT_HOARD_ULT_PPM)])



func ult_pet_chance(mult: int) -> int:
	return ForgeData.p100m("gold_1m") * mult * ForgeData.pouch_factor(int(st["zone"]), int(st["depth"]), difficulty()) / 100





static func uber_drop_range() -> int:
	return 1000000000 * EndlessData.UBER_ODDS / EndlessData.ULT_PET_ODDS_BASE





const DMG_LIM: = 9000000000000000000


static func mulq(a: int, m: int, den: int) -> int:
	if a < 3000000000 and a > -3000000000 and m < 3000000000 and m > -3000000000:
		return a * m / den
	var q: int = a / den
	var r: int = a % den
	if q != 0 and m != 0 and absi(m) > DMG_LIM / absi(q):
		return DMG_LIM if (q > 0) == (m > 0) else - DMG_LIM
	var r_m: int = mulq(r, m, 1) / den if absi(r) >= 3000000000 or absi(m) >= 3000000000 else r * m / den
	return sat_add(q * m, r_m)



static func sat_add(a: int, b: int) -> int:
	if b > 0 and a > DMG_LIM - b:
		return DMG_LIM
	if b < 0 and a < - DMG_LIM - b:
		return - DMG_LIM
	return a + b


static func ult_pet_range(n: int) -> int:
	return 1000000000 * EndlessData.ult_pet_odds(n) / EndlessData.ULT_PET_ODDS_BASE



func _hoard_ult_ok() -> bool:
	return is_endless() and int(st["endless"]) >= EndlessData.ULT_PET_FROM



func drop_qty_bp() -> int:
	var v: int = int(hs.get("dq_bp", 0))
	if is_endless():
		v += EndlessData.dq_bonus_bp(int(st["endless"]))
	return v


static func ult_pouch_range(n: int) -> int:
	return ult_pet_range(n) * EndlessData.ULT_POUCH_ODDS_500 / EndlessData.ULT_PET_ODDS_BASE


static func _ult_pouch_pick(roll: int, c: int) -> String:
	if roll <= c:
		return "ult_gold"
	if roll <= c * 2:
		return "ult_flame"
	if roll <= c * 3:
		return CubeData.ULT_POUCH_BIG
	return ""


static func _ult_pet_pick(roll: int, c: int) -> String:
	if roll <= c:
		return "ult_frost_dragon"
	if roll <= c * 2:
		return "ult_skeleton_lord"
	if roll <= c * 3:
		return "ult_colossus"
	if roll <= c * 4:
		return MinionData.ULT_HOUND
	return ""


func _unlock_minion(id: String) -> void :
	st["minions"][id] = mini(MinionData.max_stars(id), pet_stars(id) + 1)
	if str(st["minion"]) == "":
		st["minion"] = id
	recompute()



func _new_item(item: Dictionary) -> Dictionary:
	item["id"] = int(st["next_id"])
	st["next_id"] = int(st["next_id"]) + 1

	if Items.is_blank(item):
		var sid: String = _blank_sigil(item)
		if sid != "":
			var sg: Dictionary = Items.make_sigil(sid)
			sg["id"] = int(item["id"])
			return sg
	return item


func _blank_sigil(it: Dictionary) -> String:
	var r: = DRng.new(mix32(int(it.get("id", 0)) * 2654435761 + int(it["rar"])))
	var bslot: String = str(it["slot"]).trim_suffix("2")
	var bcls: String = str(it.get("cls", "")) if bslot == "weapon" else ""
	return Items.roll_sigil(r, int(it["rar"]), bcls, bslot)







func _lf_trade_sell(item: Dictionary, idx: int) -> bool:
	if lfv("f_autosell") <= 0 or not (Items.is_sigil(item) or Items.is_bless(item)) or Items.is_ultimate(item):
		return false
	var d: Array = LootFilter.decide(st.get("lf", {}), item)
	if int(d[0]) != LootFilter.ACT_SELL and int(d[0]) != LootFilter.ACT_SALV:
		return false
	_add_gold(sell_price(item), false)
	events.append({"e": "loot", "i": idx, "item": item, "sold": true, "salv": false, "auto": true})
	return true


func _rare_find(item: Dictionary, idx: int, mail_ok: bool = false) -> void :
	if Items.is_bless(item) and _lf_trade_sell(item, idx):
		return
	var placed: = true
	if (Items.is_bless(item) or Items.is_pouch(item)) and _auto_stash(item):

		if Items.tradable(item):
			found_trade.append(int(item["id"]))
		events.append({"e": "loot", "i": idx, "item": item, "sold": false, "salv": false, "stash": true})
		return
	if Items.is_minion(item) or Items.is_kon(item) or Items.is_stone(item) or Items.is_pouch(item):
		if st["loot"].size() < loot_cap():
			st["loot"].append(item)
		elif lfv("f_fill") > 0 and st["inv"].size() < inv_cap():
			st["inv"].append(item)
		else:
			placed = false
	elif st["inv"].size() < inv_cap():
		st["inv"].append(item)
	elif st["loot"].size() < loot_cap():
		st["loot"].append(item)
	else:
		placed = false
	if placed and Items.tradable(item):
		found_trade.append(int(item["id"]))
	if not placed and Items.is_ultimate(item):

		_send_mail("system", "mail_pouch_full" if Items.is_pouch(item) else "mail_returned", [], [item])
		events.append({"e": "loot", "i": idx, "item": item, "sold": false, "salv": false, "mail": true})
		return
	if not placed and Items.is_pouch(item):


		if mail_ok:
			_send_mail("system", "mail_pouch_full", [], [item])
			events.append({"e": "loot", "i": idx, "item": item, "sold": false, "salv": false, "mail": true})
		else:
			events.append({"e": "loot", "i": idx, "item": item, "sold": false, "salv": false, "lost": true})
		return
	if not placed:
		_add_gold(sell_price(item), false)
	events.append({"e": "loot", "i": idx, "item": item, "sold": not placed, "salv": false})







func _send_mail(from: String, sub: String, arg: Array, items: Array, gold: int = 0) -> void :
	var m: = {"id": int(st["mail_n"]), "from": from, "sub": sub, "arg": arg, "at": now, "items": items, "gold": gold, "done": 0}
	st["mail_n"] = int(st["mail_n"]) + 1
	st["mail"].append(m)
	events.append({"e": "mail", "id": int(m["id"])})






func _steam_back_mail(item: Dictionary) -> void :
	for i in range(st["mail"].size() - 1, -1, -1):
		var m: Dictionary = st["mail"][i]
		if str(m.get("sub", "")) == "mail_steam_back" and int(m["done"]) == 0 and int(m.get("gold", 0)) <= 0 and m["items"].size() < Defs.MAIL_BUNDLE:
			m["items"].append(item)
			m["at"] = now
			events.append({"e": "mail", "id": int(m["id"])})
			return
	_send_mail("auction", "mail_steam_back", [], [item])



func _mail_claim_one(mail: Dictionary, at: int) -> void :
	for m_item: Dictionary in mail["items"]:
		st["inv"].append(m_item)
	if int(mail["gold"]) > 0:
		_add_gold(int(mail["gold"]), false)
	mail["done"] = maxi(1, at)
	var done_n: = 0
	for m2: Dictionary in st["mail"]:
		if int(m2["done"]) != 0:
			done_n += 1
	var mi: = 0
	while done_n > Defs.MAIL_KEEP and mi < st["mail"].size():
		if int(st["mail"][mi]["done"]) != 0 and st["mail"][mi] != mail:
			st["mail"].remove_at(mi)
			done_n -= 1
		else:
			mi += 1




func auction_ready(at: int = -1) -> Array:
	var out: Array = []
	for l: Dictionary in st["auction"]["list"]:
		if auction_wait(l, at) == 0:
			out.append({"lid": int(l["lid"])})
	for r: Dictionary in st["auction"]["recv"]:
		if not Items.from_game_id(str(r["gid"])).is_empty():
			out.append({"iid": str(r["iid"])})
	return out


static func mail_read(m: Dictionary) -> bool:
	return int(m["done"]) != 0 or (m["items"].is_empty() and int(m["gold"]) <= 0)




const MAIL_KEEP_READ_MS: = 86400000

static func mail_gone_at(m: Dictionary) -> int:
	if not mail_read(m):
		return 0
	var d: int = int(m.get("done", 0))
	var base: int = int(m.get("at", 0)) * 1000
	if d > 100000000000:
		base = d
	elif d > 1:
		base = d * 1000
	return base + MAIL_KEEP_READ_MS


static func mail_expired(m: Dictionary, now_ms: int) -> bool:
	var g: int = mail_gone_at(m)
	return g > 0 and now_ms >= g



static func prune_mail(list: Array, now_ms: int) -> Array:
	var gone: Array = []
	for i in range(list.size() - 1, -1, -1):
		if typeof(list[i]) == TYPE_DICTIONARY and mail_expired(list[i], now_ms):
			gone.append(list[i])
			list.remove_at(i)
	return gone


func mail_unclaimed() -> int:
	var n: = 0
	for m: Dictionary in st["mail"]:
		if int(m["done"]) == 0:
			n += 1
	return n


func mail_by_id(id: int) -> Variant:
	for m: Dictionary in st["mail"]:
		if int(m["id"]) == id:
			return m
	return null


func auction_listing(lid: int) -> Variant:
	for l: Dictionary in st["auction"]["list"]:
		if int(l["lid"]) == lid:
			return l
	return null



func auction_error(item: Dictionary) -> String:

	if not Items.steam_tradable(item):
		return "auction_not_tradable"
	if item.get("lock", false):
		return "item_locked"
	if st["auction"]["list"].size() >= Defs.AUCTION_MAX:
		return "auction_full"
	return ""



func auction_wait(l: Dictionary, at: int = -1) -> int:
	if str(l.get("iid", "")) == "":
		return -1
	return maxi(0, int(l["at"]) + Defs.AUCTION_COOLDOWN_S - (now if at < 0 else at))



func _unique_recalc() -> void :
	pass



static func unique_of(item: Dictionary) -> Dictionary:
	if Items.is_divine(item) or (Items.bound_sigil(item) != "" and item.has("dv")):
		return Items.divine_effect(item)
	if item.has("kon"):
		return KonData.ITEMS.get(str(item["kon"]), {})
	if not item.has("uq"):
		return {}
	return WikiData.UNIQUES.get(str(item["uq"]), {})





const LIFE_GEAR_KEYS: Array[String] = ["dmg_bp", "crit_bp", "critdmg_bp", "aspd_bp", "skill_bp", "cdr_bp", "hp_bp", "dodge_bp", 
	"gf_bp", "mf_bp", "xp_bp", "boss_bp"]


func life_level(id: String) -> int:
	return int(st["life"].get(id, 0))



func lfv(key: String) -> int:
	return int(lf.get(key, 0))






static var _lmix: = {}
static var _bok_cache: = {}
static var life_mix: = true

static func life_seed_from(n: int) -> int:
	return maxi(1, (n * 2654435761 + 524114809) & 2147483647)


static func life_fx(id: String, seed_n: int) -> Dictionary:
	var base: Dictionary = Defs.LIFE[id]
	if not life_mix or str(base["kind"]) == "camp":
		return base
	if seed_n == 0:

		var first0: String = str(LifeData.PATHS["Pack"][0])
		var fill0: = ""
		for k: String in Defs.LIFE_KEYS:
			if str(Defs.LIFE[k]["stat"]) == "f_fill":
				fill0 = k
		var src0: String = fill0 if id == first0 else (first0 if id == fill0 else id)
		if src0 == id:
			return base
		var out0: Dictionary = base.duplicate()
		for k: String in ["name", "desc", "note", "stat", "per", "live", "icon"]:
			out0[k] = Defs.LIFE[src0][k]
		return out0
	_cache_mx.lock()
	var mix_have: Variant = _lmix.get(seed_n)
	_cache_mx.unlock()
	if mix_have == null:
		var mix: = {}
		for kind: String in ["small", "notable"]:
			var ids: Array = []
			for k: String in Defs.LIFE_KEYS:
				if str(Defs.LIFE[k]["kind"]) == kind:
					ids.append(k)
			var src: Array = ids.duplicate()
			var r: = DRng.new(seed_n + (0 if kind == "small" else 7919))
			for i in range(src.size() - 1, 0, -1):
				var j: int = r.range_i(0, i)
				var t: Variant = src[i]
				src[i] = src[j]
				src[j] = t
			for i in ids.size():
				mix[ids[i]] = src[i]



		var first: String = str(LifeData.PATHS["Pack"][0])
		for k: String in mix:
			if str(Defs.LIFE[str(mix[k])]["stat"]) == "f_fill" and k != first:
				var t: Variant = mix[first]
				mix[first] = mix[k]
				mix[k] = t
				break
		_cache_mx.lock()
		if _lmix.size() > 64:
			_lmix.clear()
		_lmix[seed_n] = mix
		_cache_mx.unlock()
		mix_have = mix
	var from: Dictionary = Defs.LIFE[str((mix_have as Dictionary).get(id, id))]
	var out: Dictionary = base.duplicate()
	for k: String in ["name", "desc", "note", "stat", "per", "live", "icon"]:
		out[k] = from[k]
	return out



func lnode(id: String) -> Dictionary:
	return Sim.life_fx(id, int(st.get("lseed", 0)))


func _life_recalc() -> void :

	lf = {"f_autosell": 1, "f_salvage": 1}
	for id: String in st["life"]:
		if not Defs.LIFE.has(id):
			continue
		var node: Dictionary = lnode(id)
		var key: String = node["stat"]
		if node["live"]:
			lf[key] = int(lf.get(key, 0)) + int(st["life"][id]) * int(node["per"])





func ability_learned(id: String) -> bool:
	if not Defs.ABILITIES.has(id):
		return false
	return stone_slot_of(id) >= 0 and stone_usable_error(id) == ""



func stone_usable_error(id: String) -> String:
	var ab: Dictionary = Defs.ABILITIES[id]
	if not SkillData.cls_ok(id, str(st["hero"]["cls"])):
		return "stone_class"
	if int(st["hero"]["lvl"]) < int(ab["lvl"]):
		return "level"
	if not weapon_fits(id):
		return "weapon"
	return ""



func weapon_fits(id: String) -> bool:
	var w: Variant = st["hero"]["equip"].get("weapon")
	if w == null:
		return false
	return str(w.get("wtype", "")) in Defs.ABILITIES[id].get("wt", [])



func gems() -> Array:
	var h: Dictionary = st["hero"]
	if typeof(h.get("gems")) != TYPE_ARRAY:
		h["gems"] = empty_gems()
	return h["gems"]



func stone_at(slot: int) -> Variant:
	var g: Array = gems()
	return g[slot]["g"] if slot >= 0 and slot < g.size() else null



func stone_slot_of(id: String) -> int:
	var g: Array = gems()
	for i in g.size():
		if g[i]["g"] != null and str(g[i]["g"]["sg"]) == id:
			return i
	return -1



static func stone_sockets(_gl: int) -> int:
	return Defs.STONE_SOCKETS



static func support_fits(sup_id: String, skill_id: String) -> bool:
	if not SkillData.SUPPORTS.has(sup_id) or not Defs.ABILITIES.has(skill_id):
		return false
	return str(SkillData.SUPPORTS[sup_id]["for"]) == str(Defs.ABILITIES[skill_id].get("src", skill_id))



func support_owned(sup_id: String) -> bool:
	for b: Dictionary in stone_bag():
		if str(b["sg"]) == sup_id:
			return true
	for place: Dictionary in gems():
		for sp: Variant in place["s"]:
			if sp != null and str(sp["sg"]) == sup_id:
				return true
	return false



static func support_mod(m: Array, gl: int) -> int:
	return int(m[1]) + int(m[2]) * (gl - 1)



func stone_put_error(stone: Dictionary, slot: int, pick: int) -> String:
	if not Items.is_stone(stone):
		return "stone_not"
	if slot < 0 or slot >= Defs.ABILITY_SLOTS or pick < -1 or pick >= Defs.STONE_SOCKETS:
		return "unknown"
	var sg: String = str(stone["sg"])
	var place: Dictionary = gems()[slot]
	if not slot_open(slot):
		return "stone_slot_locked"
	if not SkillData.cls_ok(sg, str(st["hero"]["cls"])):
		return "stone_class"
	if pick < 0:
		if not Defs.ABILITIES.has(sg):
			return "stone_support"
		if str(Defs.ABILITIES[sg]["kind"]) != Defs.SLOT_KINDS[slot]:
			return "stone_kind"
		if int(st["hero"]["lvl"]) < int(Defs.ABILITIES[sg]["lvl"]):
			return "stone_level"
		var other: int = stone_slot_of(sg)
		if other >= 0 and other != slot:
			return "stone_dupe"
		return ""
	if not SkillData.SUPPORTS.has(sg):
		return "stone_skill"
	if place["g"] == null:
		return "stone_no_skill"
	if pick >= stone_sockets(int(place["g"]["gl"])):
		return "stone_socket"
	if not support_fits(sg, str(place["g"]["sg"])):
		return "stone_fit"
	for j in Defs.STONE_SOCKETS:
		if j != pick and place["s"][j] != null and str(place["s"][j]["sg"]) == sg:
			return "stone_dupe"
	return ""



func stone_bag() -> Array:
	if typeof(st.get("sbag")) != TYPE_ARRAY:
		st["sbag"] = []
	return st["sbag"]



func best_in_bag(sg: String, skills_unq_only: bool = false) -> Variant:
	var best: Variant = null
	for b: Dictionary in stone_bag():
		if str(b["sg"]) != sg or (skills_unq_only and int(b.get("gq", 0)) != 0):
			continue
		if best == null or int(b.get("gl", 1)) > int(best.get("gl", 1)) or (int(b.get("gl", 1)) == int(best.get("gl", 1)) and int(b.get("gx", 0)) > int(best.get("gx", 0))):
			best = b
	return best


func _sbag_index(id: int) -> int:
	var b: Array = stone_bag()
	for i in b.size():
		if int(b[i]["id"]) == id:
			return i
	return -1


func sbag_item(id: int) -> Variant:
	var i: = _sbag_index(id)
	return stone_bag()[i] if i >= 0 else null



func slot_open(slot: int) -> bool:
	return slot >= 0 and slot < Defs.ABILITY_SLOTS and int(st["hero"]["lvl"]) >= int(Defs.STONE_SLOT_LVL[slot])




func stone_get_error(sid: String) -> String:
	if not Defs.ABILITIES.has(sid) and not SkillData.SUPPORTS.has(sid):
		return "unknown"
	if not SkillData.cls_ok(sid, str(st["hero"]["cls"])):
		return "stone_class"
	if SkillData.SUPPORTS.has(sid):
		return "stone_owned" if support_owned(sid) else "stone_drop_only"
	for b: Dictionary in stone_bag():
		if str(b["sg"]) == sid and int(b.get("gq", 0)) == 0:
			return "stone_owned"
	if Defs.ABILITIES.has(sid) and stone_slot_of(sid) >= 0 and int(stone_at(stone_slot_of(sid)).get("gq", 0)) == 0:
		return "stone_owned"
	if stone_bag().size() >= Defs.STONE_BAG:
		return "stone_bag_full"
	return ""



func stone_auto_target(stone: Dictionary, first: int = -1) -> Array:
	var g: Array = gems()
	if not Items.is_support(stone):
		var sg: String = str(stone["sg"])
		if stone_slot_of(sg) >= 0 or not Defs.ABILITIES.has(sg):
			return []
		var kind: String = str(Defs.ABILITIES[sg]["kind"])
		if kind == "basic":
			return [0, -1]
		if first >= 0 and first < g.size() and Defs.SLOT_KINDS[first] == kind:
			return [first, -1]
		for i in g.size():
			if g[i]["g"] == null and Defs.SLOT_KINDS[i] == kind:
				return [i, -1]
		return []
	var order: Array = [first] if first >= 0 and first < g.size() else []
	for i in g.size():
		if not (i in order):
			order.append(i)
	for i: int in order:
		if g[i]["g"] == null:
			continue
		for j in mini(stone_sockets(int(g[i]["g"]["gl"])), Defs.STONE_SOCKETS):
			if g[i]["s"][j] == null and stone_put_error(stone, i, j) == "":
				return [i, j]
	return []



func ability_base_level(id: String) -> int:
	var i: = stone_slot_of(id)
	return int(gems()[i]["g"]["gl"]) if i >= 0 else 1



func ability_level(id: String) -> int:
	return 1 + (ability_base_level(id) - 1) * 9 / 19 + int(hs.get("ablvl", 0))


func ability_xp(id: String) -> int:
	var i: = stone_slot_of(id)
	return int(gems()[i]["g"].get("gx", 0)) if i >= 0 else 0



func ability_slots() -> Array:
	var slots: Array = st["hero"]["ab"]["slots"]
	while slots.size() < Defs.ABILITY_SLOTS:
		slots.append("")
	return slots



func amv(id: String, mod: String) -> int:
	if not am.has(id):
		return 0
	if cov_on and _cv_am.has(id + "|" + mod):
		for ck: String in _cv_am[id + "|" + mod]:
			cov[ck][0] += 1
	return int(am[id].get(mod, 0))



func ability_tok(id: String, tok: String) -> int:
	var t: Array = Defs.ABILITIES[id]["tok"][tok]
	return int(t[0]) + int(t[1]) * (ability_level(id) - 1)



func ability_cost(id: String) -> int:
	var cost: int = int(Defs.ABILITIES[id]["cost"])
	if cost <= 0:
		return 0
	if str(Defs.ABILITIES[id]["kind"]) == "strong" and _tlh("u_power"):
		return 0
	cost = Sim.mulq(cost, (10000 + amv(id, "cost")), 10000)
	var mcr: int = mini(Defs.CAP_MCR_BP, int(hs["mcr_bp"]) + bfv("mcr_bp"))
	return maxi(0, cost * (10000 - mcr) / 10000)



func ability_gain(id: String) -> int:
	return maxi(0, (int(Defs.ABILITIES[id]["gain"]) + amv(id, "gain") / 10000) * (10000 + amv(id, "gainpct")) / 10000)



func ability_cd_total(id: String) -> int:
	var ab: Dictionary = Defs.ABILITIES[id]
	var cd: int = int(ab["cd"]) + int(ab.get("cd_lv", 0)) * (ability_level(id) - 1)


	var cdr: int = int(hs.get("cdr_bp", 0))
	var cap: int = Defs.CAP_SAFE_CDR_BP if Defs.safe_ability(id) else Defs.CAP_CDR_BP
	return maxi(0, cd * (10000 - mini(cap, cdr + amv(id, "cd"))) / (10000 - cdr))



func ability_reach(id: String) -> int:
	return int(Defs.ABILITIES[id]["reach"]) * (10000 + amv(id, "range")) / 10000



func ability_cast_range(id: String) -> int:
	return int(Defs.ABILITIES[id].get("cast", Defs.ABILITIES[id]["reach"])) * (10000 + amv(id, "range")) / 10000




func in_range(e: Dictionary, r: int, pct: int = Defs.HIT_RANGE_PCT) -> bool:
	return int(e["dist"]) <= (r + Defs.HERO_SIZE_DM + int(e.get("size", 4))) * pct / 100



func max_potions() -> int:
	return maxi(0, Defs.POTION_BASE + int(hs.get("potions", 0)))



func potion_def(tier: int = -1) -> Array:
	if tier < 0:
		tier = int(st["pot_tier"])
	return Defs.POTIONS[clampi(tier, 0, Defs.POTIONS.size() - 1)]



func potion_heal(tier: int = -1) -> int:
	var p: Array = potion_def(tier)
	return (int(p[2]) + int(hs["max_hp"]) * int(p[3]) / 10000) * (10000 + int(hs.get("potheal_bp", 0))) / 10000




func elixir_id() -> String:
	var e: Variant = st.get("elixir", {})
	return str(e.get("id", "")) if typeof(e) == TYPE_DICTIONARY and Defs.ELIXIRS.has(str(e.get("id", ""))) else ""



func elixir_left() -> int:
	return maxi(0, int(st["elixir"].get("t", 0)) - int(st["tick"])) if elixir_id() != "" else 0



func elixir_total() -> int:
	return maxi(1, int(st["elixir"].get("d", Defs.ELIXIR_TICKS))) if elixir_id() != "" else Defs.ELIXIR_TICKS


func brew_gold(id: String) -> int:
	return Defs.elixir_gold(id, int(st["hero"]["lvl"]))



func brew_error(id: String, dur: int = 0) -> String:
	if not Defs.ELIXIRS.has(id):
		return "no_elixir"
	if int(st["hero"]["lvl"]) < Defs.ELIXIR_MIN_LEVEL:
		return "elixir_level"
	if str(st["phase"]) == "dead":
		return "elixir_dead"
	if dur < 0 or dur >= Defs.ELIXIR_DURS.size():
		return "unknown"
	if not has_mats(Defs.elixir_mats(id, dur)):
		return _mats_short(Defs.elixir_mats(id, dur))
	return ""



func _mats_short(cost: Dictionary) -> String:
	for mid: String in Defs.HERBS:
		if cost.has(mid) and mat(mid) < int(cost[mid]):
			return "no_herbs"
	return "no_mats"



func _elixir_check() -> void :
	var e: Dictionary = st.get("elixir", {})
	if not e.is_empty() and int(st["tick"]) >= int(e.get("t", 0)):
		_elixir_end("time")


func _elixir_end(why: String) -> void :
	var e: Dictionary = st.get("elixir", {})
	if e.is_empty():
		return
	var id: String = str(e.get("id", ""))
	st["elixir"] = {}
	recompute()
	events.append({"e": "elixir", "id": id, "on": false, "why": why})


func potion_up_error() -> String:
	var next: int = int(st["pot_tier"]) + 1
	if next >= Defs.POTIONS.size():
		return "max_level"
	if int(st["hero"]["lvl"]) < int(Defs.POTIONS[next][0]):
		return "level"
	if not has_mats(potion_herbs(next)):
		return _mats_short(potion_herbs(next))
	return ""



static func potion_herbs(tier: int) -> Dictionary:
	return Defs.POTION_HERBS[tier] if tier >= 0 and tier < Defs.POTION_HERBS.size() else {}




func keys(d: int = -1) -> int:
	if d < 0:
		d = difficulty()
	return int(st["keys"][d])



func difficulty() -> int:
	return int(st.get("diff", 0))



func unlocked_arr(d: int = -1) -> Array:
	if d < 0:
		d = difficulty()
	return st["unlocked"] if d == 0 else st["unl2"][d - 1]




func reliquary_open() -> bool:
	return true



func research_error(item: Dictionary) -> String:
	if Items.is_mythic_blank(item):
		if not diff_open(Items.research_difficulty(Defs.Rarity.MYTHIC)):
			return "research_dusk"
	elif not Items.is_divine(item):
		return "not_divine"
	elif Items.divine_known(item):
		return "researched"
	elif Items.divine_pool(item).is_empty():
		return "not_divine"
	elif not diff_open(Items.research_difficulty(Defs.Rarity.DIVINE)):
		return "research_bloodmoon"
	if int(st["hero"]["gold"]) < Defs.DIVINE_RESEARCH_GOLD:
		return "no_gold"
	if mat(Defs.DIVINE_RESEARCH_MAT) < Defs.DIVINE_RESEARCH_MAT_N:
		return "no_mats"
	return ""



func diff_open(d: int) -> bool:
	if d > cap_diff:
		return false
	return d == 0 or (d > 0 and d < Defs.DIFFICULTIES.size() and int(unlocked_arr(d)[0]) > 0)


func _rec_key(zone: int, depth: int, d: int) -> String:
	if d < 0:
		d = difficulty()
	return "%d-%d" % [zone, depth] if d == 0 else "d%d:%d-%d" % [d, zone, depth]




func ability_cd(id: String) -> int:
	return (int(st["cd"].get(id, 0)) + 99) / 100





func _auto_slot() -> void :
	var book0: Dictionary = st["hero"]["ab"]
	for key: String in ["slots", "sync"]:

		var raw: Array = book0.get(key, [])
		if raw.size() == 5:
			book0[key] = [raw[0], raw[1], raw[2], raw[4]]
	var slots: = ability_slots()
	slots.resize(Defs.ABILITY_SLOTS)
	var g: Array = gems()
	var book: Dictionary = st["hero"]["ab"]
	var sync: Array = book.get("sync", [])
	for i in Defs.ABILITY_SLOTS:
		var want: String = str(slots[i]) if slots[i] != null else ""
		var had: String = str(sync[i]) if i < sync.size() else ""
		if want == had:
			continue
		if want == "":
			if g[i]["g"] != null and str(g[i]["g"]["sg"]) == had:
				g[i]["g"] = null
			continue
		if not Defs.ABILITIES.has(want) or str(Defs.ABILITIES[want]["kind"]) != Defs.SLOT_KINDS[i]:
			continue
		for j in Defs.ABILITY_SLOTS:
			if j != i and g[j]["g"] != null and str(g[j]["g"]["sg"]) == want:
				g[j]["g"] = null
		var old_lv: int = 1 + int(book.get("lv", {}).get(want, 0))
		g[i]["g"] = _new_item(Items.make_stone(want, stone_level_for(old_lv)))
		g[i]["g"]["gx"] = int(book.get("xp", {}).get(want, 0))
	for i in Defs.ABILITY_SLOTS:
		var id: = ""
		if g[i]["g"] != null:
			var sid: String = str(g[i]["g"]["sg"])
			if Defs.ABILITIES.has(sid) and stone_usable_error(sid) == "" and slot_open(i):
				id = sid
		slots[i] = id
	book["sync"] = slots.duplicate()



static func stone_level_for(lv: int) -> int:
	if lv <= 1:
		return 1
	return mini(Defs.MAX_ABILITY_LEVEL, 1 + ((lv - 1) * 19 + 8) / 9)




func fill_class_stones() -> void :
	var g: Array = gems()
	var kinds: Array = Defs.SLOT_KINDS
	var book: Dictionary = st["hero"]["ab"]
	for i in kinds.size():
		if g[i]["g"] != null:
			continue
		for id: String in Defs.CLASS_ABILITIES[str(st["hero"]["cls"])]:
			var ab: Dictionary = Defs.ABILITIES[id]
			if str(ab["kind"]) == kinds[i] and int(st["hero"]["lvl"]) >= int(ab["lvl"]) and stone_slot_of(id) < 0:
				g[i]["g"] = _new_item(Items.make_stone(id, stone_level_for(1 + int(book.get("lv", {}).get(id, 0)))))
				break
	_auto_slot()




func _migrate_stones() -> void :
	_migrate_stones_inner()
	_merge_skill_stones()
	for k in range(stone_bag().size() - 1, -1, -1):
		var bs: Dictionary = stone_bag()[k]
		if not Defs.ABILITIES.has(str(bs["sg"])) and not SkillData.SUPPORTS.has(str(bs["sg"])):
			stone_bag().remove_at(k)

	for list: Array in [st["inv"], st.get("loot", []), st.get("stash", [])]:
		for k in range(list.size() - 1, -1, -1):
			var it: Dictionary = list[k]
			if Items.is_stone(it) and not Defs.ABILITIES.has(str(it["sg"])) and not SkillData.SUPPORTS.has(str(it["sg"])):
				list.remove_at(k)
				continue
			if Items.is_stone(it) and int(it.get("gq", 0)) == 0 and not Items.is_support(it):
				list.remove_at(k)
				if stone_bag().size() < Defs.STONE_BAG and stone_get_error(str(it["sg"])) != "stone_owned":
					it["bd"] = true
					stone_bag().append(it)
	_sort_stone_kinds()







func _merge_skill_stones() -> void :
	var bag: Array = stone_bag()
	for list: Array in [st["inv"], st.get("loot", []), st.get("stash", [])]:
		for k in range(list.size() - 1, -1, -1):
			var it: Dictionary = list[k]
			if Items.is_stone(it) and not Items.is_support(it) and Defs.ABILITIES.has(str(it.get("sg", ""))):
				list.remove_at(k)
				if int(it.get("gq", 0)) != 0:
					it["gq"] = 0
				it["bd"] = true
				it["lock"] = false
				bag.append(it)
	var best: = {}
	var g: Array = gems()
	var all: Array = []
	for i in g.size():
		if g[i]["g"] != null:
			all.append(g[i]["g"])
	all.append_array(bag)
	for it: Dictionary in all:
		if Items.is_support(it) or not Defs.ABILITIES.has(str(it.get("sg", ""))):
			continue
		if int(it.get("gq", 0)) != 0:
			it["gq"] = 0
		var sg: String = str(it["sg"])
		var lv: Array = [int(it.get("gl", 1)), int(it.get("gx", 0))]
		if not best.has(sg) or lv[0] > int(best[sg][0]) or (lv[0] == int(best[sg][0]) and lv[1] > int(best[sg][1])):
			best[sg] = lv
	var kept: = {}
	for i in g.size():
		var gem: Variant = g[i]["g"]
		if gem != null and best.has(str(gem["sg"])):
			gem["gl"] = int(best[str(gem["sg"])][0])
			gem["gx"] = int(best[str(gem["sg"])][1])
			kept[str(gem["sg"])] = true
	for k in range(bag.size() - 1, -1, -1):
		var it2: Dictionary = bag[k]
		if Items.is_support(it2) or not Defs.ABILITIES.has(str(it2.get("sg", ""))):
			continue
		var sg2: String = str(it2["sg"])
		if kept.has(sg2):
			bag.remove_at(k)
			continue
		it2["gl"] = int(best[sg2][0])
		it2["gx"] = int(best[sg2][1])
		kept[sg2] = true


static func _empty_socks() -> Array:
	var out: Array = []
	out.resize(Defs.STONE_SOCKETS)
	return out


func _sort_stone_kinds() -> void :
	var g: Array = gems()
	var loose: Array = []
	for i in g.size():
		var gem: Variant = g[i]["g"]
		if gem != null and Defs.ABILITIES.has(str(gem["sg"])) and str(Defs.ABILITIES[str(gem["sg"])]["kind"]) != Defs.SLOT_KINDS[i]:
			loose.append(g[i])
			g[i] = {"g": null, "s": _empty_socks()}
	for place: Dictionary in loose:
		var kind: String = str(Defs.ABILITIES[str(place["g"]["sg"])]["kind"])
		var put: = false
		for i in g.size():
			if Defs.SLOT_KINDS[i] == kind and g[i]["g"] == null:
				g[i]["g"] = place["g"]
				for j in Defs.STONE_SOCKETS:
					if g[i]["s"][j] == null:
						g[i]["s"][j] = place["s"][j]
					elif place["s"][j] != null:
						stone_bag().append(place["s"][j])
				put = true
				break
		if not put:
			stone_bag().append(place["g"])
			for sp: Variant in place["s"]:
				if sp != null:
					stone_bag().append(sp)
	if g[0]["g"] == null:
		for k in stone_bag().size():
			var it: Dictionary = stone_bag()[k]
			if Defs.ABILITIES.has(str(it["sg"])) and str(Defs.ABILITIES[str(it["sg"])]["kind"]) == "basic":
				g[0]["g"] = it
				stone_bag().remove_at(k)
				break
	var cls: String = str(st["hero"]["cls"])
	if g[0]["g"] == null and SkillData.START.has(cls):
		g[0]["g"] = _new_item(Items.make_stone(str(SkillData.START[cls])))


func _migrate_stones_inner() -> void :
	var h: Dictionary = st["hero"]
	if typeof(h.get("gems")) == TYPE_ARRAY and h["gems"].size() == 5 and Defs.ABILITY_SLOTS == 4:


		var old5: Array = h["gems"]
		var gone: Dictionary = old5[3]
		h["gems"] = [old5[0], old5[1], old5[2], old5[4]]
		for it: Variant in [gone.get("g")] + Array(gone.get("s", [])):
			if it != null:
				stone_bag().append(it)
	if typeof(h.get("gems")) == TYPE_ARRAY and h["gems"].size() == Defs.ABILITY_SLOTS:
		for slot: Dictionary in h["gems"]:
			for key: String in ["g"]:
				if slot[key] != null and not Defs.ABILITIES.has(str(slot[key].get("sg", ""))):
					slot[key] = null
			var socks: Array = slot.get("s", [])
			socks.resize(Defs.STONE_SOCKETS)
			for j in socks.size():
				if socks[j] != null and not SkillData.SUPPORTS.has(str(socks[j].get("sg", ""))):
					socks[j] = null
			slot["s"] = socks
		return
	h["gems"] = empty_gems()
	var old: Dictionary = h.get("ab", {})
	var n: = 0
	for id: Variant in old.get("slots", []):
		var aid: String = str(id)
		if aid == "" or not Defs.ABILITIES.has(aid):
			continue
		var lv: int = 1 + int(old.get("lv", {}).get(aid, 0))
		for i in Defs.ABILITY_SLOTS:
			if h["gems"][i]["g"] == null and Defs.SLOT_KINDS[i] == str(Defs.ABILITIES[aid]["kind"]):
				h["gems"][i]["g"] = _new_item(Items.make_stone(aid, mini(Defs.MAX_ABILITY_LEVEL, lv * 2 - 1)))
				n += 1
				break
	var cls: String = str(h["cls"])
	if n == 0 and SkillData.START.has(cls):
		h["gems"][0]["g"] = _new_item(Items.make_stone(str(SkillData.START[cls])))
	h["ab"] = {"slots": [], "xp": {}, "lv": {}}




func skill_rank(id: String) -> int:
	return int(st["hero"]["sk"].get(id, 0))


func skill_points_spent() -> int:
	var n: = 0
	for id: String in st["hero"]["sk"]:
		if Defs.TALENTS.has(id) and Defs.is_special(id):
			continue
		n += int(st["hero"]["sk"][id])
	return n



func skill_points_free() -> int:
	return int(st["hero"]["lvl"]) - skill_points_spent()




func talent_row_open(req: int) -> bool:
	return skill_points_spent() >= req



func star_slots() -> Array:
	if not st["hero"].has("stars"):
		st["hero"]["stars"] = ["", "", "", ""]
	return st["hero"]["stars"]



func star_slot_need(idx: int) -> int:
	return int(Defs.STAR_SLOT_REQ[idx]) if idx >= 0 and idx < Defs.STAR_SLOT_REQ.size() else 0




func star_slot_have(idx: int) -> int:
	if idx == 1:
		var main: String = str(star_slots()[0])
		return board_points(main) if main != "" else 0
	var own: String = str(star_slots()[idx]) if idx < star_slots().size() else ""
	return skill_points_spent() - (board_points(own) if own != "" else 0)


func star_slot_open(idx: int) -> bool:
	return idx <= 0 or star_slot_have(idx) >= star_slot_need(idx)



func _enforce_star_slots() -> void :
	var slots: Array = star_slots()
	for idx in range(1, slots.size()):
		if str(slots[idx]) != "" and not star_slot_open(idx):
			var old: String = str(slots[idx])
			for id: String in st["hero"]["sk"].keys():
				if Defs.TALENTS.has(id) and Defs.talent_board(id) == old:
					st["hero"]["sk"].erase(id)
			slots[idx] = ""


func board_points(board: String) -> int:
	var n: = 0
	for id: String in st["hero"]["sk"]:
		if Defs.TALENTS.has(id) and Defs.talent_board(id) == board and not Defs.is_special(id):
			n += int(st["hero"]["sk"][id])
	return n



static func special_cap(board: String, pts: int) -> int:
	if not StarData.BOARDS.has(board):
		return 0
	var at: Array = StarData.SPECIAL_AT_MAIN if bool(StarData.BOARDS[board]["main"]) else StarData.SPECIAL_AT_SUB
	var n: = 0
	for need: int in at:
		if pts >= need:
			n += 1
	return n


func special_count(board: String) -> int:
	var n: = 0
	for id: String in st["hero"]["sk"]:
		if Defs.TALENTS.has(id) and Defs.talent_board(id) == board and Defs.is_special(id):
			n += 1
	return n



func set_star_slot(idx: int, to: String) -> String:
	if idx < 0 or idx >= StarData.SLOTS:
		return "unknown"
	var slots: Array = star_slots()
	if to != "":
		if not StarData.BOARDS.has(to):
			return "unknown"
		if bool(StarData.BOARDS[to]["main"]) != (idx == 0):
			return "slot_kind"
		if not star_slot_open(idx):
			return "star_slot_locked"
		if to in slots and str(slots[idx]) != to:
			return "slot_taken"
	var old: String = str(slots[idx])
	if old == to:
		return ""
	if old != "":


		var keep_sk: Dictionary = st["hero"]["sk"].duplicate()
		for id: String in st["hero"]["sk"].keys():
			if Defs.TALENTS.has(id) and Defs.talent_board(id) == old:
				st["hero"]["sk"].erase(id)
		slots[idx] = ""
		for j in range(1, slots.size()):
			if j != idx and str(slots[j]) != "" and not star_slot_open(j):
				st["hero"]["sk"] = keep_sk
				slots[idx] = old
				return "star_slot_dep"
	slots[idx] = to
	_talent_recalc()
	recompute()
	return ""



func asc_id() -> String:
	var a: String = str(st["hero"].get("asc", ""))
	return a if Defs.ASCENDANCIES.has(a) and str(Defs.ASCENDANCIES[a]["cls"]) == str(st["hero"]["cls"]) else ""


func asc_nodes() -> Array:
	if typeof(st["hero"].get("an")) != TYPE_ARRAY:
		st["hero"]["an"] = []
	return st["hero"]["an"]



func asc_active() -> Array:
	var a: String = asc_id()
	if a == "" or int(st["hero"]["lvl"]) < Defs.ASC_LVL[0]:
		return []
	return [str(Defs.ASCENDANCIES[a]["nodes"][0])] + asc_nodes()


func asc_points_free() -> int:
	return Defs.asc_points(int(st["hero"]["lvl"])) - asc_nodes().size()



func asc_node_error(nid: String) -> String:
	var a: String = asc_id()
	if a == "" or not Defs.TALENTS.has(nid) or str(Defs.TALENTS[nid].get("asc", "")) != a:
		return "unknown"
	var row: int = int(Defs.TALENTS[nid]["row"])
	if row < 1 or nid in asc_nodes():
		return "unknown"
	if asc_points_free() <= 0:
		return "asc_points"
	if row > 1:
		var prev: = false
		for o: String in Defs.asc_row(a, row - 1):
			prev = prev or o in asc_nodes()
		if not prev:
			return "asc_prev"
	if row == Defs.ASC_ROWS:
		for o: String in Defs.asc_row(a, row):
			if o in asc_nodes():
				return "asc_one"
	return ""



func _asc_drop(nid: String) -> void :
	var an: Array = asc_nodes()
	an.erase(nid)
	var a: String = asc_id()
	for row in range(2, Defs.ASC_ROWS + 1):
		var prev: = false
		for o: String in Defs.asc_row(a, row - 1):
			prev = prev or o in an
		if not prev:
			for o: String in Defs.asc_row(a, row):
				an.erase(o)


func set_asc(aid: String) -> String:
	if aid != "" and not (aid in Defs.asc_list(str(st["hero"]["cls"]))):
		return "unknown"
	if aid != "" and int(st["hero"]["lvl"]) < Defs.ASC_LVL[0]:
		return "level"
	if aid != str(st["hero"].get("asc", "")):
		st["hero"]["asc"] = aid
		st["hero"]["an"] = []
	_talent_recalc()
	recompute()
	return ""


func set_asc_node(nid: String, on: bool) -> String:
	if on:
		var e: String = asc_node_error(nid)
		if e != "":
			return e
		asc_nodes().append(nid)
	else:
		if not (nid in asc_nodes()):
			return "unknown"
		_asc_drop(nid)
	_talent_recalc()
	recompute()
	return ""



func hero_traits() -> Dictionary:
	if not st["hero"].has("ht"):
		st["hero"]["ht"] = {}
	return st["hero"]["ht"]


func set_trait(tier: int, id: String) -> String:
	if tier < 0 or tier >= Defs.HERO_TIER_LVL.size():
		return "unknown"
	if int(st["hero"]["lvl"]) < int(Defs.HERO_TIER_LVL[tier]):
		return "level"
	if id == "":
		hero_traits().erase(str(tier))
	elif not (id in Defs.hero_tier_choices(str(st["hero"]["cls"]), tier)):
		return "unknown"
	else:
		hero_traits()[str(tier)] = id
	_talent_recalc()
	recompute()
	return ""



func talent_capstone(cap: String) -> String:
	for id: String in st["hero"]["sk"]:
		if str(Defs.TALENTS[id]["cap"]) == cap and int(st["hero"]["sk"][id]) > 0:
			return id
	return ""





func skill_error(id: String) -> String:

	if not Defs.TALENTS.has(id) or str(Defs.TALENTS[id]["cls"]) != "*":
		return "unknown"
	var node: Dictionary = Defs.TALENTS[id]
	var board: String = Defs.talent_board(id)
	if not (board in star_slots()):
		return "need_slot"
	if skill_rank(id) >= int(node["max"]):
		return "max_level"
	if Defs.is_special(id):
		var cap: int = special_cap(board, board_points(board))
		if cap == 0:
			return "need_points"
		if special_count(board) >= cap:
			return "special_full"
		return ""
	if board_points(board) < Defs.board_req(id):
		return "need_points"
	if skill_points_free() < 1:
		return "no_points"
	return ""



func talent_refund_cost() -> int:
	return Defs.talent_refund_cost(skill_points_spent())




func _tree_reqs_hold_without(drop: String) -> bool:


	if Defs.is_special(drop):
		return true
	var board: String = Defs.talent_board(drop)
	var spent: int = board_points(board) - 1
	for other: String in st["hero"]["sk"]:
		if not Defs.TALENTS.has(other) or Defs.talent_board(other) != board or Defs.is_special(other):
			continue
		var rank: int = int(st["hero"]["sk"][other]) - (1 if other == drop else 0)
		var req: int = Defs.board_req(other)
		if rank > 0 and req > 0 and spent - rank < req:
			return false
	return special_count(board) <= special_cap(board, spent)



func refund_error(id: String) -> String:
	if skill_rank(id) < 1:
		return "no_points"
	if not _tree_reqs_hold_without(id):
		return "depends"
	if not Defs.is_special(id):

		var slots: Array = star_slots()
		for idx in range(1, slots.size()):
			if str(slots[idx]) == "" or Defs.talent_board(id) == str(slots[idx]):
				continue
			var have: int = star_slot_have(idx) - (1 if (idx != 1 or Defs.talent_board(id) == str(slots[0])) else 0)
			if have < star_slot_need(idx):
				return "star_slot_needs"
	if int(st["hero"]["gold"]) < talent_refund_cost():
		return "no_gold"
	return ""


func skill_any_learnable() -> bool:
	if skill_points_free() < 1:
		return false
	for id: String in Defs.CLASS_TALENTS[st["hero"]["cls"]]:
		if skill_error(id) == "":
			return true
	return false



func _tlh(key: String) -> bool:
	if cov_on and _cv_key.has(key):
		cov[_cv_key[key]][0] += 1
	return tl.has(key)



func tk(key: String) -> int:
	if cov_on and _cv_key.has(key):
		cov[_cv_key[key]][0] += 1
	return int(tl[key][1]) if tl.has(key) else 0



func tv(key: String, tok: String) -> int:
	if not tl.has(key):
		return 0
	if cov_on and _cv_key.has(key):
		cov[_cv_key[key]][0] += 1
	var t: Array = tl[key][0]["tok"][tok]
	return int(t[0]) + int(t[1]) * (int(tl[key][1]) - 1)



static func talent_tok(id: String, tok: String, rank: int) -> int:
	var t: Array = Defs.TALENTS[id]["tok"][tok]
	return int(t[0]) + int(t[1]) * (maxi(1, rank) - 1)




static func _sel(sel: String, id: String) -> bool:
	if sel.begins_with("st:"):
		return sel.substr(3) == id
	if not Defs.ABILITIES.has(id):
		return false
	if sel == "all":
		return true
	if sel.begins_with("ab:"):
		return sel.substr(3) == id or sel.substr(3) == str(Defs.ABILITIES[id].get("src", ""))
	if sel.begins_with("kind:"):
		return sel.substr(5) == str(Defs.ABILITIES[id]["kind"])
	return sel.substr(4) in Defs.ABILITIES[id]["tags"]









func _talent_recalc() -> void :
	tl = {}
	am = {}
	aam = {}
	tcd = []
	tcc = []
	tpot = {}
	tcs = []
	tconv = []
	tmods = {}
	rules = {}
	tsm = {}
	tbm = {}
	_cv_am = {}
	_cv_pot = {}
	_cv_key = {}
	_cv_max = {}
	var h: Dictionary = st["hero"]
	var cls: String = h["cls"]
	var sums: = {}
	var kinds: = {}

	var innate: Dictionary = KitData.CLASS_KIT.get(cls, {})
	if not innate.is_empty():
		_add_source("c:" + cls, innate, 1, cls)

	var sk: Dictionary = h["sk"]
	for id: String in sk:
		if not Defs.TALENTS.has(id):
			continue
		var t: Dictionary = Defs.TALENTS[id]
		var r: int = int(sk[id])
		if r < 1:
			continue
		for m: Array in t["mods"]:
			sums[m[0]] = int(sums.get(m[0], 0)) + int(m[2]) + int(m[3]) * (r - 1)
			kinds[m[0]] = m[1]
		_add_source("t:" + id, t, r, cls)

	for aid2: String in asc_active():
		if not Defs.TALENTS.has(aid2) or sk.has(aid2):
			continue
		var at2: Dictionary = Defs.TALENTS[aid2]
		for m: Array in at2["mods"]:
			sums[m[0]] = int(sums.get(m[0], 0)) + int(m[2])
			kinds[m[0]] = m[1]
		_add_source("t:" + aid2, at2, 1, cls)

	var ht: Dictionary = {}
	for tier: String in ht:
		var tid: String = str(ht[tier])
		if not Defs.TALENTS.has(tid) or str(Defs.TALENTS[tid]["cls"]) != cls or sk.has(tid):
			continue
		var tt: Dictionary = Defs.TALENTS[tid]
		var tr: int = Defs.hero_rank(tid)
		for m: Array in tt["mods"]:
			sums[m[0]] = int(sums.get(m[0], 0)) + int(m[2]) + int(m[3]) * (tr - 1)
			kinds[m[0]] = m[1]
		_add_source("t:" + tid, tt, tr, cls)
	for stat: String in sums:
		tmods[stat] = int(sums[stat]) / 10000 if str(kinds[stat]) == "int" else int(sums[stat])

	for id: String in h["ab"]["slots"]:
		if id != "" and Defs.ABILITIES.has(id) and Defs.ABILITIES[id].has("rules"):
			_add_rules("a:" + id, Defs.ABILITIES[id]["rules"], Defs.ABILITIES[id]["tok"], ability_level(id))

	var equip: Dictionary = h["equip"]
	for slot: String in Defs.EQUIP_SLOTS:
		var item: Variant = equip.get(slot)
		if item == null or not item.has("uq"):
			continue
		var u: Variant = WikiData.UNIQUES.get(str(item["uq"]))
		if u != null and not tl.has("u:" + str(item["uq"])):
			tl["u:" + str(item["uq"])] = [u, 1]
			_add_source("u:" + str(item["uq"]), u, 1, cls)

	for slot: String in Defs.EQUIP_SLOTS:
		var kitem: Variant = equip.get(slot)
		if kitem != null and kitem.has("kon") and KonData.ITEMS.has(str(kitem["kon"])) and not tl.has("k:" + str(kitem["kon"])):
			tl["k:" + str(kitem["kon"])] = [KonData.ITEMS[str(kitem["kon"])], 1]
			_add_source("k:" + str(kitem["kon"]), KonData.ITEMS[str(kitem["kon"])], 1, cls)

	for slot: String in Defs.EQUIP_SLOTS:
		var ditem: Variant = equip.get(slot)
		if ditem == null or not (Items.is_divine(ditem) or Items.bound_sigil(ditem) != "") or not Items.divine_known(ditem):
			continue
		var dkey: String = Items.effect_key(ditem)
		var deff: Dictionary = Items.divine_effect(ditem)
		if dkey != "" and not deff.is_empty() and not tl.has(dkey):
			tl[dkey] = [deff, 1]
			_add_source(dkey, deff, 1, cls)

	for bl: Variant in h.get("bless", []):
		if bl == null:
			continue
		var bid: String = str(bl.get("bl", ""))
		var bd: Variant = BlessData.BLESSINGS.get(bid)
		if bd != null and not tl.has("b:" + bid):
			tl["b:" + bid] = [bd, 1]
			_add_source("b:" + bid, bd, 1, cls)


	if h.has("cube"):
		for cbid2: String in cube_charms():
			if not tl.has("b:" + cbid2):
				tl["b:" + cbid2] = [BlessData.BLESSINGS[cbid2], 1]
				_add_source("b:" + cbid2, BlessData.BLESSINGS[cbid2], 1, cls)

	for ubid2: String in uber_charms():
		if not tl.has("b:" + ubid2):
			tl["b:" + ubid2] = [BlessData.BLESSINGS[ubid2], 1]
			_add_source("b:" + ubid2, BlessData.BLESSINGS[ubid2], 1, cls)
	for usid: String in uber_sigils():
		var use: Array = Items.sigil_effect(usid)
		if use.size() == 2 and not tl.has(str(use[0])):
			tl[str(use[0])] = [use[1], 1]
			_add_source(str(use[0]), use[1], 1, cls)

	var mid: String = str(st.get("minion", ""))
	if MinionData.MINIONS.has(mid):
		var pdef: Dictionary = pet_def(mid, pet_stars(mid))
		tl["m:" + mid] = [pdef, 1]
		_add_source("m:" + mid, pdef, 1, cls)

		var ppot: int = (maxi(1, pet_stars(mid)) - 1) * Defs.PET_STAR_POWER_BP
		if ppot > 0:
			for pr: Dictionary in pdef.get("rules", []):
				for pa: Array in pr.get("do", []):
					if str(pa[0]) == "buff":
						var pcur: Array = tpot.get(str(pa[1]), [0, 0, 0])
						tpot[str(pa[1])] = [int(pcur[0]) + ppot, int(pcur[1]), int(pcur[2])]

	_stone_mods()




func _buffdur_bp(sid: String) -> int:
	var best: = 0
	for id: Variant in ability_slots():
		var aid: String = str(id)
		if aid == "" or not Defs.ABILITIES.has(aid):
			continue
		for b: Variant in Defs.ABILITIES[aid].get("buffs", []):
			if (str(b[0]) if typeof(b) == TYPE_ARRAY else str(b)) == sid:
				best = maxi(best, amv(aid, "buffdur"))
	return best


func _amod_targets(cls: String) -> Array:
	var out: Array = Defs.CLASS_ABILITIES.get(cls, []).duplicate()
	for id: Variant in ability_slots():
		if str(id) != "" and not (str(id) in out):
			out.append(str(id))
	return out




func _stone_mods() -> void :
	var g: Array = gems()
	var slots: = ability_slots()
	for i in g.size():
		var id: String = str(slots[i]) if i < slots.size() else ""
		if id == "" or g[i]["g"] == null:
			continue
		var gem: Dictionary = g[i]["g"]
		if not am.has(id):
			am[id] = {}
		var ad: Dictionary = am[id]
		ad["dmg"] = int(ad.get("dmg", 0)) + (int(gem["gl"]) - 1) * Defs.STONE_LVL_DMG_BP
		if int(gem.get("gq", 0)) > 0:
			ad["more"] = int(ad.get("more", 0)) + int(gem["gq"])
		for j in mini(stone_sockets(int(gem["gl"])), Defs.STONE_SOCKETS):
			var sup: Variant = g[i]["s"][j]
			if sup == null or not support_fits(str(sup["sg"]), id):
				continue
			for m: Array in SkillData.SUPPORTS[str(sup["sg"])]["mods"]:

				var mv: int = support_mod(m, int(sup["gl"]))
				if int(sup.get("gq", 0)) > 0 and mv > 0:
					mv = Sim.mulq(mv, (10000 + int(sup["gq"])), 10000)
				ad[str(m[0])] = int(ad.get(str(m[0]), 0)) + mv



func _add_source(src: String, d: Dictionary, r: int, cls: String) -> void :
	var tok: Dictionary = d.get("tok", {})
	var fxn: = -1
	for f: Array in d.get("fx", []):
		fxn += 1
		var ck: = ""
		if cov_on:
			ck = "F|%s|%d|%s" % [src, fxn, str(f)]
			if not cov.has(ck):
				cov[ck] = [0, 0]
		match str(f[0]):
			"key":
				tl[str(f[1])] = [d, r]
				if cov_on:
					_cv_key[str(f[1])] = ck
			"amod":
				var v: int = int(_rv(f[3], tok, r))
				if str(f[1]) in AURA_SELS and str(f[2]) in ["dmg", "more"]:
					aam[f[2]] = int(aam.get(f[2], 0)) + v
				for ab: String in _amod_targets(cls):
					if _sel(str(f[1]), ab):
						if not am.has(ab):
							am[ab] = {}
						am[ab][f[2]] = int(am[ab].get(f[2], 0)) + v
						if cov_on:
							if not _cv_am.has(ab + "|" + str(f[2])):
								_cv_am[ab + "|" + str(f[2])] = []
							_cv_am[ab + "|" + str(f[2])].append(ck)
			"cdmg":

				tcd.append([str(f[1]).split(":"), int(_rv(f[2], tok, r)), str(f[3]) if f.size() > 3 else "", str(f[4]) if f.size() > 4 else "", ck])
			"ccrit":
				tcc.append([str(f[1]).split(":"), int(_rv(f[2], tok, r)), ck])
			"pot":

				var cur: Array = tpot.get(f[1], [0, 0, 0])
				tpot[f[1]] = [int(cur[0]) + int(_rv(f[2], tok, r)), int(cur[1]) + (int(_rv(f[3], tok, r)) if f.size() > 3 else 0), 
					int(cur[2]) + (int(_rv(f[4], tok, r)) / 10 if f.size() > 4 else 0)]
				if cov_on:
					if not _cv_pot.has(f[1]):
						_cv_pot[f[1]] = []
					_cv_pot[f[1]].append(ck)
			"cstat":

				var mods: Array = []
				for m: Array in f[2]:
					mods.append([m[0], int(_rv(m[1], tok, r))])
				tcs.append([str(f[1]).split(":"), mods, ck, src])
			"conv":
				tconv.append([str(f[1]), str(f[2]), int(_rv(f[3], tok, r)), ck])
			"stmax":
				tsm[str(f[1])] = int(tsm.get(str(f[1]), 0)) + int(f[2])
				if cov_on:
					if not _cv_max.has("st:" + str(f[1])):
						_cv_max["st:" + str(f[1])] = []
					_cv_max["st:" + str(f[1])].append(ck)
			"bmax":
				tbm[str(f[1])] = int(tbm.get(str(f[1]), 0)) + int(f[2])
				if cov_on:
					if not _cv_max.has("b:" + str(f[1])):
						_cv_max["b:" + str(f[1])] = []
					_cv_max["b:" + str(f[1])].append(ck)
	if d.has("rules"):
		_add_rules(src, d["rules"], tok, r)



func _add_rules(src: String, defs: Array, tok: Dictionary, rank: int) -> void :
	for n in defs.size():
		var d: Dictionary = defs[n]
		var conds: Array = []
		for c: String in d.get("if", []):
			conds.append(c.split(":"))
		var acts: Array = []
		for a: Array in d["do"]:
			var act: Array = []
			for v: Variant in a:
				act.append(_rv(v, tok, rank))
			acts.append(act)
		var r: = {"k": "%s#%d" % [src, n], "src": src.substr(2), "from": src.substr(0, 1), "sel": str(d.get("sel", "")), "if": conds, 
			"ch": int(_rv(d.get("ch", 10000), tok, rank)), "nth": int(_rv(d.get("nth", 0), tok, rank)) / 10000, 
			"icd": int(_rv(d.get("icd", 0), tok, rank)) / 10, "per": int(_rv(d.get("per", 0), tok, rank)) / 10000, "do": acts, "lv": rank}
		for act: Array in acts:
			if str(act[0]) == "gold":
				r["econ"] = true
		if src.begins_with("m:") and int(r["icd"]) > 0 and minion_haste_bp() > 0:
			r["icd"] = maxi(100, int(r["icd"]) * (10000 - mini(9000, minion_haste_bp())) / 10000)
		var on: String = d["on"]
		if not rules.has(on):
			rules[on] = []
		rules[on].append(r)
		if cov_on:
			if not cov.has("R|" + str(r["k"]) + "|" + on):
				cov["R|" + str(r["k"]) + "|" + on] = [0, 0]
			for ai in acts.size():
				var ak: = "A|%s|%d|%s" % [str(r["k"]), ai, str(acts[ai])]
				if not cov.has(ak):
					cov[ak] = [0, 0]





func _is_summon(id: String) -> bool:
	return id != "" and Defs.ABILITIES.has(id) and "summon" in Defs.ABILITIES[id].get("props", [])


func minion_haste_bp() -> int:
	return tv("pack_l", "haste") + tv("pack_d", "haste") + tv("kon_pack", "haste") + tv("kon_pack2", "haste")


func minion_dmg_bp() -> int:
	return tv("pack_l", "damage") + tv("pack_d", "damage") + tv("kon_pack", "damage") + tv("kon_pack2", "damage")\
	+ tv("bm_pack", "pet") + tv("bm_alpha", "pet") + int(hs.get("minion_bp", 0))



static func _rv(v: Variant, tok: Dictionary, rank: int) -> Variant:
	if typeof(v) == TYPE_STRING and str(v).begins_with("$"):
		var t: Array = tok[str(v).substr(1)]
		return int(t[0]) + int(t[1]) * (rank - 1)
	return v


















func _fire(on: String, id: String, ctx: Dictionary) -> void :
	if not rules.has(on) or _depth > 3:
		return
	_depth += 1
	var tc: Dictionary = st["tc"]
	var counts: Dictionary = st["nth"]
	for r: Dictionary in rules[on]:
		var sel: String = r["sel"]
		if sel != "" and not _sel(sel, id):
			continue
		if rare_mode != "local" and r.get("econ", false):
			continue
		if not r["if"].is_empty() and not _rcond(r["if"], ctx, id):
			continue
		var key: String = r["k"]
		if int(r["icd"]) > 0 and tc.has(key):
			continue
		if int(r["per"]) > 0:
			var acc: int = int(counts.get(key, 0)) + int(ctx.get("n", 1))
			if acc < int(r["per"]):
				counts[key] = acc
				continue
			counts[key] = acc % int(r["per"])
		elif int(r["nth"]) > 1:
			var c: int = int(counts.get(key, 0)) + 1
			if c < int(r["nth"]):
				counts[key] = c
				continue
			counts[key] = 0
		if int(r["ch"]) < 10000 and not rng.chance_bp(int(r["ch"])):
			continue
		if int(r["icd"]) > 0:
			tc[key] = int(r["icd"])
		if cov_on:
			cov["R|" + key + "|" + on][0] += 1
			for ai in r["do"].size():
				var ak: = "A|%s|%d|%s" % [key, ai, str(r["do"][ai])]
				var before: int = hash([st, ctx, events.size()])
				_rdo(r["do"][ai], r, id, ctx)
				cov[ak][0] += 1
				if hash([st, ctx, events.size()]) != before:
					cov[ak][1] += 1
		else:
			for act: Array in r["do"]:
				_rdo(act, r, id, ctx)
		ctx.erase("pe")
		var saved_now: bool = on == "fatal" and ctx.get("saved", false)
		if str(r["from"]) == "m":
			events.append({"e": "trick", "id": str(r["src"])})
			if on != "trick" and rules.has("trick"):
				_fire("trick", "", {})
		elif str(r["from"]) in ["b", "u", "k", "d"]:

			events.append({"e": "rproc", "s": str(r["src"]), "f": str(r["from"]), "i": st["enemies"].find(ctx["e"]) if ctx.has("e") else -1})
		if saved_now:
			break
	_depth -= 1


func _rcond(conds: Array, ctx: Dictionary, id: String) -> bool:
	for c: PackedStringArray in conds:
		if not _rc(c, ctx, id):
			return false
	return true









func _rc(c: PackedStringArray, ctx: Dictionary, id: String) -> bool:
	match c[0]:
		"crit":
			return bool(ctx.get("crit", false))
		"melee":
			return not bool(ctx.get("ranged", false))
		"ranged":
			return bool(ctx.get("ranged", false))
		"main":
			return bool(ctx.get("main", true))
		"fight":
			return str(st["phase"]) == "fight"
		"travel":
			return str(st["phase"]) == "travel"
		"one":
			return _alive_count() == 1
		"crowd":
			return _count_within(40) >= int(c[1])
		"alone":
			return _count_within(int(c[1])) == 0
		"type":
			return str(ctx.get("type", "")) == c[1]
		"kind":
			return Defs.ABILITIES.has(id) and str(Defs.ABILITIES[id]["kind"]) == c[1]
		"spent":
			return int(ctx.get("spent", 0)) >= int(c[1])
		"react":
			return str(ctx.get("react", "")) == c[1]
		"cor":

			return difficulty() >= 1
		"shbreak":
			return bool(ctx.get("sh", false))
		"h":
			var h: Dictionary = st["hero"]
			match c[1]:
				"hp<":
					return int(h["hp"]) * 100 < int(hs["max_hp"]) * int(c[2])
				"hp>":
					return int(h["hp"]) * 100 > int(hs["max_hp"]) * int(c[2])
				"buff":
					return st["buffs"].has(c[2])
				"nobuff":
					return not st["buffs"].has(c[2])
				"stacks":
					return buff_stacks(c[2]) >= int(c[3])
				"shield":
					return int(st["shield"]) > 0
				"sum":
					return st["sum"].has(c[2])
				"mana>":
					return int(st["mana"]) * 100 > int(hs["max_mana"]) * int(c[2])
				"mana<":
					return int(st["mana"]) * 100 < int(hs["max_mana"]) * int(c[2])
				"pot0":
					return int(st["potions"]) <= 0
				"ail":
					return not st["hfx"].is_empty()
				"aura":

					if c[2] == "any":
						return aura_cur() != "" or st["buffs"].has("dragonform")
					return aura_on(c[2])
				"glow":
					return glow_eff() >= int(c[2])
				"auras":

					return aura_list().size() == int(c[2])
		"e":
			var e: Variant = ctx.get("e")
			return e != null and _ec(e, c)
	return false





func _ec(e: Dictionary, c: PackedStringArray) -> bool:
	var fx: Dictionary = e.get("fx", {})
	match c[1]:
		"st":
			return fx.has(c[2])
		"nost":
			return not fx.has(c[2])
		"kind":
			return _fx_kind(fx, c[2])
		"ctl":
			return _fx_kind(fx, "cc") or _fx_kind(fx, "slow") or _fx_kind(fx, "root")
		"boss":
			return bool(e["boss"]) or bool(e.get("mini", false))
		"big":
			return big(e)
		"hp<":
			return int(e["hp"]) * 100 < int(e["mhp"]) * int(c[2])
		"hp>":
			return int(e["hp"]) * 100 > int(e["mhp"]) * int(c[2])
		"far":
			return int(e["dist"]) > Defs.DISTANT_DM
		"near":
			return int(e["dist"]) <= Defs.DISTANT_DM
		"stacks":
			return fx.has(c[2]) and int(fx[c[2]][1]) >= int(c[3])
	return false
















func _rdo(a: Array, r: Dictionary, id: String, ctx: Dictionary) -> void:
	var saved: String = qa_scope
	qa_scope = str(r.get("from", "")) + ":" + str(r.get("src", ""))
	_rdo_impl(a, r, id, ctx)
	qa_scope = saved

func _rdo_impl(a: Array, r: Dictionary, id: String, ctx: Dictionary) -> void :
	var enemies: Array = st["enemies"]
	var e: Variant = ctx.get("pe", ctx.get("e"))
	var lv: int = r["lv"]
	if e == null and str(a[0]) in ["st", "st_around", "dmg", "edmg", "knock", "dot_burst", "cull", "dmg_stat"]:

		var cur: int = _target()
		if cur >= 0:
			e = enemies[cur]
	match str(a[0]):
		"pick":

			var best: Variant = null
			var pool: Array = []
			for o: Dictionary in enemies:
				if int(o["hp"]) > 0:
					pool.append(o)
			if not pool.is_empty():
				match str(a[1]):
					"rand":
						best = rng.pick(pool)
					"far":
						best = pool[0]
						for o: Dictionary in pool:
							if int(o["dist"]) > int(best["dist"]):
								best = o
					"low":
						best = pool[0]
						for o: Dictionary in pool:
							if int(o["hp"]) < int(best["hp"]):
								best = o
					"high":
						best = pool[0]
						for o: Dictionary in pool:
							if int(o["mhp"]) > int(best["mhp"]):
								best = o
					_:
						var cur2: int = _target()
						best = enemies[cur2] if cur2 >= 0 else pool[0]
			if best != null:
				ctx["pe"] = best
			else:
				ctx.erase("pe")
		"buff":
			_buff(str(a[1]), lv, int(a[2]) if a.size() > 2 else 1)
		"unbuff":
			_unbuff(str(a[1]))
		"st":
			if e != null:
				_apply_status(e, str(a[1]), int(a[2]) if a.size() > 2 else 1, lv)
		"st_near":
			for o: Dictionary in enemies:
				if int(o["hp"]) > 0 and in_range(o, int(a[2])):
					_apply_status(o, str(a[1]), int(a[3]) if a.size() > 3 else 1, lv)
		"st_all":
			for o: Dictionary in enemies:
				if int(o["hp"]) > 0:
					_apply_status(o, str(a[1]), int(a[2]) if a.size() > 2 else 1, lv)
		"st_around":

			if e != null:
				for o: Dictionary in enemies:
					if int(o["hp"]) > 0 and _gap(o, e) <= int(a[2]) + int(o.get("size", 4)):
						_apply_status(o, str(a[1]), int(a[3]) if a.size() > 3 else 1, lv)
		"st_rand":
			var pool: Array = []
			for o: Dictionary in enemies:
				if int(o["hp"]) > 0:
					pool.append(o)
			if not pool.is_empty():
				_apply_status(rng.pick(pool), str(a[1]), int(a[2]) if a.size() > 2 else 1, lv)
		"reflect":

			if e != null and int(e["hp"]) > 0:
				var back: int = _proc_flat(enemies.find(e), Sim.mulq(int(ctx.get("dmg", 0)), int(a[1]), 10000), str(a[2]) if a.size() > 2 else "arcane")
				if back > 0:
					events.append({"e": "proc", "i": enemies.find(e), "d": back, "k": str(a[2]) if a.size() > 2 else "arcane", "s": str(r["src"]), "f": str(r["from"])})
		"dmg", "edmg":
			var pmv: int = int(a[1]) / 10
			if str(r["from"]) == "m" and minion_dmg_bp() > 0:
				pmv = Sim.mulq(pmv, (10000 + minion_dmg_bp()), 10000)
			if str(r["from"]) == "m" and int(hs.get("minion_more_bp", 0)) > 0:
				pmv = Sim.mulq(pmv, (10000 + int(hs["minion_more_bp"])), 10000)
			var type: String = a[2]
			if type == "same":
				type = str(ctx.get("type", "physical"))
				if not (type in Defs.DMG_TYPES):
					type = "physical"
			var area: String = str(a[3]) if a.size() > 3 else "t"
			var rad: int = int(a[4]) if a.size() > 4 else 0
			var list: Array = []
			match area:
				"t":
					if e != null:
						list.append(enemies.find(e))
				"other":
					list = _area(e, "other", rad)
				"splash", "others":
					if e != null:
						for i in enemies.size():
							if int(enemies[i]["hp"]) > 0 and _gap(enemies[i], e) <= rad + int(enemies[i].get("size", 4)) and not (area == "others" and is_same(enemies[i], e)):
								list.append(i)
				"near":
					for i in enemies.size():
						if int(enemies[i]["hp"]) > 0 and in_range(enemies[i], rad):
							list.append(i)
				"all":
					for i in enemies.size():
						if int(enemies[i]["hp"]) > 0:
							list.append(i)
				"rand":
					var alive: Array = []
					for i in enemies.size():
						if int(enemies[i]["hp"]) > 0:
							alive.append(i)
					if not alive.is_empty():
						list.append(int(rng.pick(alive)))
			for i: int in list:
				if i < 0:
					continue
				var d: int = _proc(i, pmv, type)
				if d > 0:


					if ctx.has("hits") and str(r["from"]) != "t":

						ctx["hits"].append([i, d, false, str(r["from"]) + ":" + str(r["src"]), type])
					else:
						events.append({"e": "proc", "i": i, "d": d, "k": type, "s": str(r["src"]), "f": str(r["from"])})

				if str(a[0]) == "edmg" and int(enemies[i]["hp"]) > 0 and enemies[i].has("fx"):
					var rc: = {"hits": ctx["hits"] if ctx.has("hits") else [], "id": id}
					_react(enemies[i], i, type, rc)
					if not ctx.has("hits"):
						for rh: Array in rc["hits"]:
							events.append({"e": "proc", "i": int(rh[0]), "d": int(rh[1]), "k": type, "s": str(r["src"]), "f": str(r["from"])})
		"counter":

			if e != null and int(e["hp"]) > 0:
				var ci: int = enemies.find(e)
				var cd: int = _proc(ci, int(a[1]) / 10, str(a[2]))
				if cd > 0:
					events.append({"e": "proc", "i": ci, "d": cd, "k": str(a[2]), "s": str(r["src"]), "f": str(r["from"])})
		"skewer":

			if id != "k_skewer" and id != "" and Defs.ABILITIES.has(id):
				var pinned: Array = []
				for i in enemies.size():
					var o: Dictionary = enemies[i]
					if int(o["hp"]) > 0 and o.get("fx", {}).has("impale"):
						pinned.append(i)
				if not pinned.is_empty():
					var cur3: int = _target()
					var at_d: int = int(enemies[cur3]["dist"]) if cur3 >= 0 else int(enemies[pinned[0]]["dist"])
					var pulled: Array = []
					for i: int in pinned:
						var o2: Dictionary = enemies[i]
						o2["fx"].erase("impale")
						if not o2["boss"] and not o2.get("mini", false):
							o2["dist"] = at_d
						pulled.append(i)
						var bd: int = _proc(i, int(a[1]) / 10, str(a[2]))
						if bd > 0:
							events.append({"e": "proc", "i": i, "d": bd, "k": str(a[2]), "s": "k_skewer", "f": "a"})
					events.append({"e": "skewer", "n": pulled, "at": at_d})
		"gold":

			if e != null and not no_kill_loot():
				var pile: int = _add_gold(maxi(1, int(a[1]) * int(e["lvl"]) / 10000), true)
				events.append({"e": "gold", "i": enemies.find(e), "n": pile})
		"cull":

			if e != null and int(e["hp"]) > 0 and not e["boss"] and not e.get("mini", false) and int(e.get("sl", 0)) <= 0 and int(e["hp"]) * 100 < int(e["mhp"]) * int(a[1]):
				e["hp"] = 0
				events.append({"e": "exec", "i": enemies.find(e)})
		"cleanse":
			st["hfx"] = {}
		"reflect_all":

			var back_all: int = Sim.mulq(int(ctx.get("dmg", 0)), int(a[1]), 10000)
			if back_all > 0:
				for i in enemies.size():
					if int(enemies[i]["hp"]) > 0 and in_range(enemies[i], int(a[3])):
						var rd: int = _proc_flat(i, back_all, str(a[2]))
						if rd > 0:
							events.append({"e": "proc", "i": i, "d": rd, "k": str(a[2]), "s": str(r["src"]), "f": str(r["from"])})
		"dmg_stat":


			var s_key: String = str(a[1])
			var s_amount: int = (cur_thorns() if s_key == "thorns" else int(hs.get(s_key, 0))) * int(a[2]) / 10000
			if s_key != "thorns":

				s_amount = _typed(s_amount, str(a[3]))
				var s_crit: int = crit_nohit()
				s_amount = Sim.mulq(s_amount, (10000 + s_crit * (int(hs["critdmg_bp"]) + bfv("critdmg_bp")) / 10000), 10000)
			if s_amount > 0:
				for i: int in _area(e, str(a[4]) if a.size() > 4 else "t", int(a[5]) if a.size() > 5 else 0):
					var sd: int = _proc_flat(i, s_amount, str(a[3]))
					if sd > 0:
						if ctx.has("hits"):
							ctx["hits"].append([i, sd, false, str(r["from"]) + ":" + str(r["src"]), str(a[3])])
						else:
							events.append({"e": "proc", "i": i, "d": sd, "k": str(a[3]), "s": str(r["src"]), "f": str(r["from"])})
		"buff_rand":

			if a.size() > 1:
				_buff(str(a[1 + rng.range_i(0, a.size() - 2)]), lv)
		"wither":

			for i in enemies.size():
				var w: Dictionary = enemies[i]
				if int(w["hp"]) > 1 and in_range(w, int(a[3])) and not w.get("bf", {}).has("immune"):
					var loss: int = mini(int(w["hp"]) - 1, int(w["hp"]) * (int(a[2]) if (w["boss"] or w.get("mini", false)) else int(a[1])) / 10000)
					if loss > 0:
						w["hp"] = int(w["hp"]) - loss
						events.append({"e": "proc", "i": i, "d": loss, "k": "arcane", "s": str(r["src"]), "f": str(r["from"])})
		"drain":

			var hh: Dictionary = st["hero"]
			if int(hh["hp"]) > 1:
				hh["hp"] = maxi(1, int(hh["hp"]) - maxi(1, int(hs["max_hp"]) * int(a[1]) / 10000))
		"heal":
			_heal(int(hs["max_hp"]) * int(a[1]) / 10000)
		"heal_dmg":

			var hd: int = Sim.mulq(int(ctx.get("dmg", 0)), int(a[1]), 10000)
			if a.size() > 2 and int(a[2]) > 0:
				hd = mini(hd, int(a[2]))
			_heal(hd)
		"aura_echo":

			var x_cur: String = aura_cur()
			if x_cur != "" and buff_stacks("glow") > 0 and not st["buffs"].has("dragonform"):
				_aura_release(x_cur, buff_stacks("glow"), int(st["buffs"][AURA_BUFFS[x_cur]][2]), int(a[1]) if a.size() > 1 else 5000)
		"jext":

			if st["buffs"].has("dragonform") and int(st["buffs"]["dragonform"][0]) > 0 and int(st.get("jx", 0)) < int(a[2]):
				var jadd: int = mini(int(a[1]), int(a[2]) - int(st.get("jx", 0)))
				st["buffs"]["dragonform"][0] = int(st["buffs"]["dragonform"][0]) + jadd
				st["jx"] = int(st.get("jx", 0)) + jadd
		"aura_retort":

			var r_cur: String = aura_cur()
			if r_cur != "" and e != null and int(e["hp"]) > 0:
				var r_pulse: Dictionary = Defs.BUFFS[AURA_BUFFS[r_cur]].get("pulse", {})
				var r_i: int = st["enemies"].find(e)
				if not r_pulse.is_empty() and int(r_pulse.get("pm", 0)) > 0 and r_i >= 0:
					var r_lv: int = int(st["buffs"][AURA_BUFFS[r_cur]][2])
					var r_pm: int = int(r_pulse["pm"]) + int(r_pulse.get("lv", 0)) * (r_lv - 1)
					if r_pulse.has("glow"):
						r_pm += (int(r_pulse["glow"]) + int(r_pulse.get("glow_lv", 0)) * (r_lv - 1)) * glow_eff()
					if tpot.has(AURA_BUFFS[r_cur]):
						r_pm = Sim.mulq(r_pm, (10000 + int(tpot[AURA_BUFFS[r_cur]][0])), 10000)
					var r_d: int = _proc(r_i, r_pm, str(r_pulse["type"]))
					if r_pulse.has("st") and int(e["hp"]) > 0:
						_apply_status(e, str(r_pulse["st"]), 1, r_lv)
					events.append({"e": "skill", "id": AURA_BUFFS[r_cur], "hits": [[r_i, r_d, false]], "tick": true})
		"aura_unleash":

			var u_cur: String = aura_cur()
			var u_g: int = buff_stacks("glow")
			if u_cur != "" and u_g > 0 and not st["buffs"].has("dragonform"):
				_aura_release(u_cur, u_g, int(st["buffs"][AURA_BUFFS[u_cur]][2]))
				_unbuff("glow")
				_buff("wb_vow", lv, u_g)
				_buffs_changed()
		"glow":

			if aura_cur() != "" and not st["buffs"].has("dragonform"):
				_buff("glow", lv, int(a[1]) * (2 if _tlh("wb_fastglow") else 1))
		"dmg_glow":

			if e != null and int(e["hp"]) > 0:
				var gpm: int = (int(a[1]) + int(a[2]) * glow_eff()) / 10
				if _tlh("wb_barbed"):
					gpm = Sim.mulq(gpm, 15000, 10000)
				var gl: Array = [enemies.find(e)]
				if _tlh("wb_splashback"):
					gl = []
					for gi in enemies.size():
						if int(enemies[gi]["hp"]) > 0 and _gap(enemies[gi], e) <= 15 + int(enemies[gi].get("size", 4)):
							gl.append(gi)
				for gi: int in gl:
					var gd: int = _proc(gi, gpm, str(a[3]))
					if gd > 0:
						events.append({"e": "proc", "i": gi, "d": gd, "k": str(a[3]), "s": str(r["src"]), "f": str(r["from"])})
		"heal_glow":

			var hbp: int = int(a[1]) + int(a[2]) * glow_eff()
			if _tlh("wb_vein"):
				hbp = Sim.mulq(hbp, 15000, 10000)
			_heal(mini(Sim.mulq(int(ctx.get("dmg", 0)), hbp, 10000), int(hs["max_hp"]) * int(a[3]) / 10000))
		"heal_spent":

			_heal(int(hs["max_hp"]) * int(a[1]) / 10000 * int(ctx.get("spent", 0)))
		"mana_spent":

			_add_mana(int(a[1]) / 10000 * int(ctx.get("spent", 0)))
		"mana":
			_add_mana(int(a[1]) / 10000)
		"mana_pct":
			_add_mana(int(hs["max_mana"]) * int(a[1]) / 10000)
		"cd":
			for other: String in ability_slots():
				if other == "":
					continue
				var which: String = a[1]
				if which == "all" or (which == "self" and other == id) or (which != "self" and _sel(which, other)):
					_cut_cd(other, int(a[2]) / 10)
		"potion":
			st["potions"] = mini(max_potions(), int(st["potions"]) + int(a[1]) / 10000)
		"kill":
			if e != null and int(e["hp"]) > 0 and not e["boss"] and not e.get("mini", false) and int(e.get("sl", 0)) <= 0:
				e["hp"] = 0
		"knock":
			if e != null:
				_knock(e, int(a[1]))
		"extra":
			ctx["extra"] = int(ctx.get("extra", 0)) + int(a[1])
		"crit":
			ctx["sure"] = true
		"recast":
			ctx["recast"] = maxi(int(ctx.get("recast", 0)), int(a[1]))
		"cast":
			_free_cast(str(a[1]), e, a.size() > 2 and str(a[2]) == "leap")
		"onkill":
			if e != null:
				_on_kill(e)
		"revive":
			ctx["saved"] = true
			st["hero"]["hp"] = maxi(1, int(hs["max_hp"]) * int(a[1]) / 10000)
			events.append({"e": "phoenix"})
		"dot_burst":
			if e != null and int(e["hp"]) > 0:
				var i: int = enemies.find(e)
				var d: int = _dot_burst(e, i, int(a[1]), str(a[2]) if a.size() > 2 else "", a.size() > 3 and str(a[3]) == "eat")
				if d > 0:
					if ctx.has("hits"):
						ctx["hits"].append([i, d, false, str(r["from"]) + ":" + str(r["src"]), "physical"])
					else:
						events.append({"e": "proc", "i": i, "d": d, "k": "physical", "s": str(r["src"]), "f": str(r["from"])})




func _area(e: Variant, area: String, rad: int) -> Array:
	var enemies: Array = st["enemies"]
	var list: Array = []
	match area:
		"t":
			if e != null and int(e["hp"]) > 0:
				list.append(enemies.find(e))
		"splash", "others":
			if e != null:
				for i in enemies.size():
					if int(enemies[i]["hp"]) > 0 and _gap(enemies[i], e) <= rad + int(enemies[i].get("size", 4)) and not (area == "others" and is_same(enemies[i], e)):
						list.append(i)
		"near":
			for i in enemies.size():
				if int(enemies[i]["hp"]) > 0 and in_range(enemies[i], rad):
					list.append(i)
		"all":
			for i in enemies.size():
				if int(enemies[i]["hp"]) > 0:
					list.append(i)
		"rand":
			var alive: Array = []
			for i in enemies.size():
				if int(enemies[i]["hp"]) > 0:
					alive.append(i)
			if not alive.is_empty():
				list.append(int(rng.pick(alive)))
		"other":

			var others: Array = []
			for i in enemies.size():
				if int(enemies[i]["hp"]) > 0 and not (e != null and is_same(enemies[i], e)):
					others.append(i)
			if not others.is_empty():
				list.append(int(rng.pick(others)))
			elif e != null and int(e["hp"]) > 0:
				list.append(enemies.find(e))
	return list



func _aim_target(id: String, t: int) -> int:
	var ab: Dictionary = Defs.ABILITIES[id]
	var enemies: Array = st["enemies"]
	var best: = -1
	for i in enemies.size():
		var o: Dictionary = enemies[i]
		if int(o["hp"]) <= 0 or not in_range(o, ability_cast_range(id)):
			continue
		if best < 0 or (str(ab["aim"]) == "low" and int(o["hp"]) * int(enemies[best]["mhp"]) < int(enemies[best]["hp"]) * int(o["mhp"]))\
		or (str(ab["aim"]) == "far" and int(o["dist"]) > int(enemies[best]["dist"])):
			best = i
	return best if best >= 0 else t



func _dash_to(t: int) -> void :
	var enemies: Array = st["enemies"]
	var shift: int = maxi(0, int(enemies[t]["dist"]) - _touch(enemies[t]))
	for e: Dictionary in enemies:
		e["dist"] = maxi(_touch(e), int(e["dist"]) - shift)
	for z: Dictionary in st["zones"]:
		if int(z["at"]) >= 0:
			z["at"] = maxi(0, int(z["at"]) - shift)






func _free_cast(aid: String, e: Variant, leap: bool = false) -> void :
	if not Defs.ABILITIES.has(aid):
		return
	var ab: Dictionary = Defs.ABILITIES[aid]
	var enemies: Array = st["enemies"]
	var t: int = enemies.find(e) if e != null else -1
	if t < 0 or int(enemies[t]["hp"]) <= 0:
		t = _target()
	if leap and ab.has("aim"):
		t = _aim_target(aid, -1)
	if t < 0:
		return
	if leap and ab.has("dash"):
		_dash_to(t)
	if ab.has("zone"):
		st["zones"].append({"id": aid, "t": int(ab["zone"][0]), "acc": 0, "iv": int(ab["zone"][1]), "at": -1 if ab.get("orbit", false) else int(enemies[t]["dist"])})
		events.append({"e": "skill", "id": aid, "hits": [[t, 0, false]], "tick": false, "free": true})
		return
	if not ab.has("hits"):
		return
	var c: = _ctx(aid)
	var keep: = _cast_id
	_cast_id = aid
	_do_hits(c, ab["hits"], t, -1)
	_cast_id = keep
	if keep == "":
		_veil_end()
	if not c["hits"].is_empty():
		events.append({"e": "skill", "id": aid, "hits": c["hits"], "tick": true, "free": true})




func _dot_burst(e: Dictionary, idx: int, bp: int, only: String, eat: bool) -> int:
	var fx: Dictionary = e.get("fx", {})
	var total: = 0
	var type: = "physical"
	for sid: String in fx.keys():
		var s: Dictionary = Defs.STATUS[sid]
		if str(s["kind"]) != "dot" or (only != "" and sid != only):
			continue
		var cur: Array = fx[sid]
		total += int(cur[2]) * int(cur[1]) * maxi(1, int(cur[0]) / int(s["iv"]))
		type = s["type"]
		if eat:
			fx.erase(sid)
	if total <= 0 or idx < 0:
		return 0
	return _proc_flat(idx, Sim.mulq(total, bp, 10000), type)



func bfv(key: String) -> int:
	return int(bf.get(key, 0))




func crit_nohit() -> int:
	return clampi(int(hs["crit_bp"]) + bfv("crit_bp") - bfv("veil_crit"), 0, Defs.CAP_CRIT_BP)



func buff_stacks(sid: String) -> int:
	var b: Variant = st["buffs"].get(sid)
	return int(b[1]) if b != null else 0



const AURA_BUFFS: = {"ember": "aura_ember", "scale": "aura_scale", "blood": "aura_blood", "torment": "aura_torment", 
	"dread": "aura_dread", "fervor": "aura_fervor"}



func aura_cur() -> String:
	for ak: String in AURA_BUFFS:
		if st["buffs"].has(AURA_BUFFS[ak]):
			return ak
	return ""



func aura_on(ak: String) -> bool:
	if st["buffs"].has("dragonform") and ak in aura_list():
		return true
	return AURA_BUFFS.has(ak) and st["buffs"].has(AURA_BUFFS[ak])


func glow_eff() -> int:
	return buff_max("glow") if st["buffs"].has("dragonform") else buff_stacks("glow")



func _aura_switch(ak: String, lv: int) -> int:
	var old: String = aura_cur()
	if old == ak:
		return -1
	var g: int = buff_stacks("glow")
	if old != "":
		_aura_release(old, g, int(st["buffs"][AURA_BUFFS[old]][2]))
		_unbuff(AURA_BUFFS[old])
	_unbuff("glow")
	var start: int = mini(2, g) if _tlh("wb_keep") else 0
	if _tlh("wb_halfkeep"):
		start = maxi(start, g / 2)
	if _tlh("wb_fresh"):
		start += 1
	return start


func _aura_release(ak: String, g: int, lv: int, scale: int = 10000) -> void:
	var saved: String = qa_scope
	var saved_aura: bool = qa_aura_path
	qa_aura_path = true
	qa_scope = "aura:auto-release:" + AURA_BUFFS[ak] if saved == "aura:handover" else "release:" + AURA_BUFFS[ak]
	_aura_release_impl(ak,g,lv,scale)
	qa_aura_path = saved_aura
	qa_scope = saved

func _aura_release_impl(ak: String, g: int, lv: int, scale: int = 10000) -> void :
	if g <= 0:
		return
	var rel: Dictionary = Defs.BUFFS[AURA_BUFFS[ak]].get("release", {})
	var boost: int = (10000 + (3000 if _tlh("wb_violent") else 0)) * scale / 10000
	if rel.has("pm"):

		boost += (5000 if _tlh("wb_emberrel") else 0) + (3000 if _tlh("wb_furnace") else 0)
		var pmv: int = aura_dmg((int(rel["pm"]) + int(rel.get("lv", 0)) * (lv - 1)) * g * boost / 10000)
		var hits: Array = []
		for i in st["enemies"].size():
			var e: Dictionary = st["enemies"][i]
			if int(e["hp"]) > 0 and in_range(e, int(rel["r"])):
				hits.append([i, _proc(i, pmv, str(rel["type"])), false])
				if int(e["hp"]) > 0 and rel.has("st"):
					_apply_status(e, str(rel["st"]), 1, lv)
		if not hits.is_empty():
			events.append({"e": "skill", "id": AURA_BUFFS[ak], "hits": hits, "tick": true, "burst": true})
	if rel.has("shield"):
		boost += 5000 if _tlh("wb_shed") else 0
		_buff("wb_scaleguard", lv)
		st["sh"]["wb_scaleguard"] = mini(int(hs["max_hp"]), int(hs["max_hp"]) * int(rel["shield"]) * g / 10000 * boost / 10000)
		_buffs_changed()
	elif _tlh("wb_shed"):

		_buff("wb_scaleguard", lv)
		st["sh"]["wb_scaleguard"] = mini(int(hs["max_hp"]), int(hs["max_hp"]) * 200 * g / 10000)
		_buffs_changed()
	if rel.has("heal"):
		_heal(int(hs["max_hp"]) * int(rel["heal"]) * g / 10000 * boost / 10000)
	if rel.has("mana"):
		_add_mana(int(hs["max_mana"]) * int(rel["mana"]) * g / 10000 * boost / 10000)
	events.append({"e": "aura_rel", "k": ak, "g": g})






func is_wyrm() -> bool:
	return str(st["hero"]["cls"]) == "doomcaller"


func aura_slot_open(i: int) -> bool:
	return is_wyrm() and i >= 0 and i < KitData.WYRM_AURA_SLOT_LVL.size() and int(st["hero"]["lvl"]) >= KitData.WYRM_AURA_SLOT_LVL[i]


func aura_unlocked(ak: String) -> bool:
	return KitData.WYRM_AURAS.has(ak) and int(st["hero"]["lvl"]) >= int(KitData.WYRM_AURAS[ak]["lvl"])


func aura_slots() -> Array:
	var h: Dictionary = st["hero"]
	if typeof(h.get("auras")) != TYPE_ARRAY:
		h["auras"] = ["ember", "", ""] if is_wyrm() else []
	var a: Array = h["auras"]
	while is_wyrm() and a.size() < KitData.WYRM_AURA_SLOT_LVL.size():
		a.append("")
	return a



func aura_list() -> Array:
	var out: Array = []
	if not is_wyrm():
		return out
	var a: Array = aura_slots()
	for i in a.size():
		var ak: String = str(a[i])
		if ak != "" and aura_slot_open(i) and aura_unlocked(ak) and not (ak in out):
			out.append(ak)
	return out


func aura_level() -> int:
	return stone_level_for(int(st["hero"]["lvl"]))


func aura_ms() -> int:
	var cut: int = mini(6000, tv("wb_shift", "value") + tv("wb_shift2", "value"))
	var ms: int = KitData.WYRM_AURA_MS * (10000 - cut) / 10000
	if _tlh("wb_quick"):
		ms = ms * 2 / 3
	return ms



func aura_left() -> int:
	return int(st.get("wba", 0)) if aura_list().size() > 1 else -1


func aura_set_error(slot: int, ak: String) -> String:
	if not is_wyrm() or slot < 0 or slot >= KitData.WYRM_AURA_SLOT_LVL.size():
		return "unknown"
	if not aura_slot_open(slot):
		return "aura_slot_locked"
	if ak != "" and not KitData.WYRM_AURAS.has(ak):
		return "unknown"
	if ak != "" and not aura_unlocked(ak):
		return "aura_level"
	return ""



func _aura_sync() -> void :
	if not is_wyrm():
		return
	var list: Array = aura_list()
	var cur: String = aura_cur()
	if cur != "" and not (cur in list):
		_unbuff(AURA_BUFFS[cur])
		_unbuff("glow")
		cur = ""
	if cur == "" and not list.is_empty():
		_buff(AURA_BUFFS[str(list[0])], aura_level())
		st["wba"] = aura_ms()
	_buffs_changed()




func _aura_pulse(psid: String, pulse: Dictionary, blv: int, scale: int = 10000) -> void:
	var saved: String = qa_scope
	var saved_aura: bool = qa_aura_path
	qa_aura_path = true
	qa_scope = "aura:" + psid if Defs.BUFFS[psid].has("aura") else str(qa_buffs.get(psid,"buff:" + psid))
	_aura_pulse_impl(psid,pulse,blv,scale)
	qa_aura_path = saved_aura
	qa_scope = saved

func _aura_pulse_impl(psid: String, pulse: Dictionary, blv: int, scale: int = 10000) -> void :
	var pmv: int = int(pulse["pm"]) + int(pulse.get("lv", 0)) * (blv - 1)
	if pulse.has("glow"):
		pmv += (int(pulse["glow"]) + int(pulse.get("glow_lv", 0)) * (blv - 1)) * glow_eff()
	if tpot.has(psid):
		pmv = Sim.mulq(pmv, (10000 + int(tpot[psid][0])), 10000)
	pmv = Sim.mulq(pmv, scale, 10000)
	pmv = aura_dmg(pmv)
	var bleed_up: bool = _tlh("wb_bleedaura")
	var prad: int = int(pulse["r"])
	var hits: Array = []
	for i in st["enemies"].size():
		var e: Dictionary = st["enemies"][i]
		if int(e["hp"]) > 0 and in_range(e, prad):
			var epm: int = pmv * 12 / 10 if bleed_up and (e.get("fx", {}) as Dictionary).has("bleed") else pmv
			var d: int = _proc(i, epm, str(pulse["type"])) if epm > 0 else 0
			if pulse.get("thorns", false):
				d += _proc_flat(i, cur_thorns(), "physical")
			hits.append([i, d, false])
			if pulse.has("st") and int(e["hp"]) > 0 and int((e.get("fx", {}) as Dictionary).get(str(pulse["st"]), [0])[0]) < int(pulse.get("st_max", 99)):
				_apply_status(e, str(pulse["st"]), 1, blv)
			if pulse.has("st5") and glow_eff() >= 5 and int(e["hp"]) > 0:
				_apply_status(e, str(pulse["st5"]), 1, blv)
	if not hits.is_empty():
		events.append({"e": "skill", "id": psid, "hits": hits, "tick": true})




const AURA_SELS: Array[String] = ["kind:special", "tag:aoe"]


func aura_dmg(pmv: int) -> int:
	if pmv <= 0:
		return pmv
	var bonus: int = int(hs.get("special_bp", 0)) + bfv("special_bp") + int(aam.get("dmg", 0))
	if bonus != 0:
		pmv = Sim.mulq(pmv, maxi(0, 10000 + bonus), 10000)
	var more: int = int(aam.get("more", 0))
	if more != 0:
		pmv = Sim.mulq(pmv, maxi(0, 10000 + more), 10000)
	return pmv


func _aura_next(list: Array) -> void:
	var saved: String = qa_scope
	qa_scope = "aura:handover"
	_aura_next_impl(list)
	qa_scope = saved

func _aura_next_impl(list: Array) -> void :
	var cur: String = aura_cur()
	var nxt: String = str(list[(list.find(cur) + 1) % list.size()])
	var lv: int = aura_level()
	var g0: int = _aura_switch(nxt, lv)
	_buff(AURA_BUFFS[nxt], lv)
	if g0 > 0:
		_buff("glow", lv, g0)
	st["wba"] = aura_ms()
	_buffs_changed()
	events.append({"e": "aura_sw", "k": nxt})
	_fire("aswitch", nxt, {})


func _aura_tick(fight: bool) -> void :
	if st["buffs"].has("dragonform"):
		return
	var list: Array = aura_list()
	if list.is_empty():
		if aura_cur() != "":
			_aura_sync()
		return
	if aura_cur() == "" or not (aura_cur() in list):
		_aura_sync()
		return
	if list.size() > 1 and fight:
		st["wba"] = int(st.get("wba", aura_ms())) - 1000 / Defs.TICKS_PER_SEC


		if int(st["wba"]) <= 0 and (int(st["wba"]) <= - AURA_HOLD_MS or _aura_release_ready()):
			_aura_next(list)


const AURA_HOLD_MS: = 6000
const PENANCE_LEECH_BP: = 100
const PENANCE_LEECH_GLOW_BP: = 40
const PENANCE_LEECH_CAP: = 1000

func _penance_leech_bp() -> int:
	if st["buffs"].has("dragonform") and not aura_on("blood"):
		return 0
	var a_f: = 10000 if aura_on("blood") else 4000
	var pot: int = 10000 + (int(tpot["aura_blood"][0]) if tpot.has("aura_blood") else 0)
	return (PENANCE_LEECH_BP + PENANCE_LEECH_GLOW_BP * glow_eff()) * pot / 10000 * a_f / 10000

func _aura_release_ready() -> bool:
	var rel: Dictionary = Defs.BUFFS[AURA_BUFFS[aura_cur()]].get("release", {})
	if not (rel.has("pm") or rel.has("st")):
		return true
	var r: int = int(rel.get("r", 30))
	for e: Dictionary in st["enemies"]:
		if int(e["hp"]) > 0 and in_range(e, r):
			return true
	return false




func _buffs_changed() -> void :
	bf = {}
	bf_use = {}
	var buffs: Dictionary = st["buffs"]
	for sid: String in buffs:
		var b: Dictionary = Defs.BUFFS[sid]
		if b.get("invuln", false):
			bf["invuln"] = 1
		if b.get("nodeath", false):
			bf["nodeath"] = 1
		if not b.has("mods"):
			continue
		var cur: Array = buffs[sid]
		if cov_on and _cv_pot.has(sid):
			for ck: String in _cv_pot[sid]:
				cov[ck][0] += 1
		var potency: int = 10000 + (int(tpot[sid][0]) if tpot.has(sid) else 0)
		for m: Array in b["mods"]:

			var mv: int = (int(m[1]) + int(m[2]) * (int(cur[2]) - 1)) * (1 if b.get("use1", false) else int(cur[1])) * potency / 10000
			if use_crit_strict and str(m[0]) == "crit_bp" and str(b.get("uses", "")) != "" and not b.get("crit_any", false):
				bf_use[str(b["uses"])] = int(bf_use.get(str(b["uses"]), 0)) + mv
				continue
			bf[m[0]] = int(bf.get(m[0], 0)) + mv
			if sid == "veil" and str(m[0]) == "crit_bp":
				bf["veil_crit"] = int(bf.get("veil_crit", 0)) + mv
	if is_wyrm() and (buffs.has("dragonform") or aura_cur() != ""):

		var g: int = glow_eff()
		for ak: String in AURA_BUFFS:
			var a_f: = 10000
			if not aura_on(ak):
				if not _tlh("u_six"):
					continue
				a_f = 4000
			var apot: int = (10000 + (int(tpot[AURA_BUFFS[ak]][0]) if tpot.has(AURA_BUFFS[ak]) else 0)) * a_f / 10000
			for am2: Array in Defs.BUFFS[AURA_BUFFS[ak]].get("aura_mods", []):
				bf[am2[0]] = int(bf.get(am2[0], 0)) + (int(am2[1]) + int(am2[2]) * g) * apot / 10000
		if _tlh("wb_faith"):
			bf["dmg_all_bp"] = int(bf.get("dmg_all_bp", 0)) + 500 * g
	if _tlh("u_resolve_dmg") and buffs.has("resolve"):
		bf["dmg_all_bp"] = int(bf.get("dmg_all_bp", 0)) + 400 * int(buffs["resolve"][1])
	var total: = 0
	for sid: String in st["sh"]:
		total += int(st["sh"][sid])
	st["shield"] = total



func buff_max(sid: String) -> int:
	if cov_on and _cv_max.has("b:" + sid):
		for ck: String in _cv_max["b:" + sid]:
			cov[ck][0] += 1
	return int(Defs.BUFFS[sid].get("max", 1)) + int(tbm.get(sid, 0))



func status_max(sid: String) -> int:
	if cov_on and _cv_max.has("st:" + sid):
		for ck: String in _cv_max["st:" + sid]:
			cov[ck][0] += 1
	return int(Defs.STATUS[sid]["max"]) + int(tsm.get(sid, 0))



func _buff(sid: String, lv: int, stacks: int = 1) -> void:
	qa_buffs[sid] = qa_scope
	_buff_impl(sid, lv, stacks)

func _buff_impl(sid: String, lv: int, stacks: int = 1) -> void :
	var b: Dictionary = Defs.BUFFS[sid]
	if sid == "veil" and not st["buffs"].has("veil"):
		st.erase("vhit")
	var cur: Array = st["buffs"].get(sid, [0, 0, lv])
	var dur: int = int(b["ms"]) + int(b.get("ms_lv", 0)) * (lv - 1)
	if cov_on and _cv_pot.has(sid):
		for ck: String in _cv_pot[sid]:
			cov[ck][0] += 1
	var dur0: int = dur
	if tpot.has(sid):
		dur = dur * (10000 + int(tpot[sid][1])) / 10000 + int(tpot[sid][2])
	if Defs.safe_buff(sid):
		dur = mini(dur, dur0 * Defs.SAFE_DUR_MAX_PCT / 100)
	cur[0] = dur if int(b["ms"]) > 0 else -1
	cur[1] = mini(buff_max(sid), int(cur[1]) + stacks)
	if sid == "dragonform":
		st["jx"] = 0
	cur[2] = lv
	st["buffs"][sid] = cur
	if b.has("shield"):
		var amount: int = int(hs["max_hp"]) * (int(b["shield"][0]) + int(b["shield"][1]) * (lv - 1)) / 10000
		amount = Sim.mulq(amount, (10000 + int(hs.get("shield_bp", 0))), 10000)
		if cov_on and _cv_pot.has(sid):
			for ck: String in _cv_pot[sid]:
				cov[ck][0] += 1
		if tpot.has(sid):
			amount = Sim.mulq(amount, (10000 + int(tpot[sid][0])), 10000)
		if b.get("shield_add", false):
			amount = mini(int(hs["max_hp"]), int(st["sh"].get(sid, 0)) + amount)
		st["sh"][sid] = amount
	_buffs_changed()




func _unbuff(sid: String, ended: bool = false) -> void :
	if not st["buffs"].has(sid):
		return
	var cur: Array = st["buffs"][sid]
	st["buffs"].erase(sid)
	st["sh"].erase(sid)
	_buffs_changed()
	if not ended:
		return
	var b: Dictionary = Defs.BUFFS[sid]
	if rules.has("bufend"):
		_fire("bufend", sid, {"sh": b.has("shield")})
	if b.has("end_heal"):
		_heal(int(hs["max_hp"]) * (int(b["end_heal"][0]) + int(b["end_heal"][1]) * (int(cur[2]) - 1)) / 10000)
	if b.has("burst") and str(st["phase"]) == "fight":
		var bu: Dictionary = b["burst"]
		var pmv: int = int(bu["pm"]) + int(bu.get("lv", 0)) * (int(cur[2]) - 1)
		if cov_on and _cv_pot.has(sid):
			for ck: String in _cv_pot[sid]:
				cov[ck][0] += 1
		if tpot.has(sid):
			pmv = Sim.mulq(pmv, (10000 + int(tpot[sid][0])), 10000)
		var hits: Array = []
		for i in st["enemies"].size():
			var e: Dictionary = st["enemies"][i]
			if int(e["hp"]) > 0 and in_range(e, int(bu["r"])):
				hits.append([i, _proc(i, pmv, str(bu["type"])), false])
				if bu.has("st") and int(e["hp"]) > 0:
					_apply_status(e, str(bu["st"]), 1, int(cur[2]))
		if not hits.is_empty():
			events.append({"e": "skill", "id": sid, "hits": hits, "tick": true, "burst": true})
			_resolve_kills()



func cond_stat(key: String) -> int:
	var v: = 0
	for c: Array in tcs:
		for m: Array in c[1]:
			if str(m[0]) == key and _rc(c[0], {}, ""):
				v += int(m[1])
				if cov_on:
					cov[c[2]][0] += 1
	return v




func live_conds() -> Dictionary:
	var out: = {}
	for c: Array in tcs:
		var s: String = str(c[3]) if c.size() > 3 else ""
		if s == "" or out.get(s, false):
			continue
		out[s] = _rc(c[0], {}, "")
	return out



func _cond(cond: String, r: int) -> bool:
	return _rc(("%s:%d" % [cond, r]).split(":"), {}, "")



func _count_within(r: int) -> int:
	var n: = 0
	for e: Dictionary in st["enemies"]:
		if int(e["hp"]) > 0 and in_range(e, r):
			n += 1
	return n




func type_bonus(type: String) -> int:
	var key: String = "dmg_%s_bp" % type
	var v: int = int(hs[key]) + bfv(key) + int(hs["dmg_bp"])
	if not tcs.is_empty():
		v += cond_stat(key)
	if not more_sep:
		v += more_bp()
	return v





static var more_sep: = true


func more_bp() -> int:
	var v: int = bfv("dmg_all_bp")
	if not tcs.is_empty():
		v += cond_stat("dmg_all_bp")
	return maxi(-9000, v)



func _typed(d: int, type: String, extra: = 0) -> int:
	d = Sim.mulq(d, (10000 + type_bonus(type) + extra), 10000)
	if more_sep:
		d = Sim.mulq(d, (10000 + more_bp()), 10000)
	return d



func cur_aspd() -> int:
	var bonus: int = bfv("aspd_bp")
	if not tcs.is_empty():
		bonus += cond_stat("aspd_bp")
	var v: int = int(hs["aspd"])
	if bonus != 0:
		v = maxi(1000, (10000 + int(hs["aspd_bp"]) + bonus) * int(hs["wspd"]) / 100)
	if st["hfx"].has("e_chill"):
		v = Sim.mulq(v, (10000 + int(DeskData.ESTATUS["e_chill"]["aspd_mult_bp"])), 10000)
	return v



func cur_dodge() -> int:
	var v: int = int(hs["dodge_bp"]) + bfv("dodge_bp")
	if not tcs.is_empty():
		v += cond_stat("dodge_bp")
	return clampi(v, 0, Defs.CAP_DODGE_BP)



func cur_thorns() -> int:
	return int(hs["thorns"]) * (10000 + bfv("thorns_bp")) / 10000




func paragon_level() -> int:
	return int(st["hero"].get("plvl", 0))


func paragon_rank(key: String) -> int:
	return int(st["hero"]["pg"].get(key, 0))


func paragon_points_spent() -> int:
	var n: = 0
	for key: String in st["hero"]["pg"]:
		n += int(st["hero"]["pg"][key])
	return n


func paragon_points_free() -> int:
	return paragon_level() * Defs.PARAGON_POINTS - paragon_points_spent()



func paragon_error(key: String, n: int = 1) -> String:
	if not Defs.PARAGON.has(key) or n < 1:
		return "unknown"
	var cap: int = Defs.PARAGON[key]["max"]
	if cap > 0 and paragon_rank(key) + n > cap:
		return "max_level"
	if paragon_points_free() < n:
		return "no_points"
	return ""


func move_pct() -> int:

	return lfv("travel_pct") + int(hs["move_bp"]) / 100 + bfv("move_pct") + int(Defs.CLASSES[str(st["hero"]["cls"])].get("move_pct", 0))




func hero_speed() -> int:

	var v: int = Defs.HERO_MOVE_DM * 10 * (100 + maxi(-75, move_pct())) / 100
	var hfx: Dictionary = st["hfx"]
	if hfx.has("e_slow"):
		v = Sim.mulq(v, (10000 + int(DeskData.ESTATUS["e_slow"]["move_bp"])), 10000)
	if hfx.has("e_chill"):
		v = Sim.mulq(v, (10000 + int(DeskData.ESTATUS["e_chill"]["move_mult_bp"])), 10000)
	return maxi(0, v)








func life_vis(id: String) -> int:
	if not Defs.LIFE.has(id):
		return 0
	var node: Dictionary = Defs.LIFE[id]
	if life_level(id) > 0 or str(node["pre"]) == "" or life_level(str(node["pre"])) > 0:
		return 2
	return 1 if str(node["kind"]) == "notable" else 0


func life_visible(id: String) -> bool:
	return life_vis(id) == 2



func life_error(id: String) -> String:
	if not Defs.LIFE.has(id):
		return "unknown"
	var node: Dictionary = Defs.LIFE[id]
	if life_level(id) >= int(node["max"]):
		return "max_level"
	if str(node["pre"]) != "" and life_level(str(node["pre"])) < 1:
		return "need_skill"
	if int(st["hero"]["gold"]) < Defs.life_cost(id):
		return "no_gold"
	return ""


func life_any_learnable() -> bool:
	for id: String in Defs.LIFE_KEYS:
		if life_error(id) == "":
			return true
	return false



func can_next() -> bool:
	if is_uber():
		return false
	if is_endless():
		return int(st["endless"]) < endless_pick_max()
	var nz: int = st["zone"]
	var nd: int = int(st["depth"]) + 1
	if nd > Defs.DEPTHS_PER_ZONE:
		nz += 1
		nd = 1
	return nz <= Defs.ZONE_COUNT and nd <= int(unlocked_arr()[nz - 1])



func stage_clears(zone: int, depth: int, d: int = -1) -> int:
	var r: Variant = st["rec"].get(_rec_key(zone, depth, d))
	return int(r[0]) if r != null else 0



func stage_best(zone: int, depth: int, d: int = -1) -> int:
	var r: Variant = st["rec"].get(_rec_key(zone, depth, d))
	return int(r[1]) if r != null else 0




func corrupted() -> bool:
	return int(st.get("cor", 0)) > 0


func shard_count(id: String) -> int:
	return int(st["shards"].get(id, 0))


func mat(id: String) -> int:
	return int(st["mats"].get(id, 0))


func _add_mats(d: Dictionary) -> void :
	for id: String in d:
		st["mats"][id] = mat(id) + int(d[id])
		if id == ForgeData.SMALL_TAZ:
			st["mats"][id] = mini(int(st["mats"][id]), ForgeData.SMALL_TAZ_MAX)



func gem_count(id: String) -> int:
	return int(st["gems"].get(id, 0))


func _add_gem(id: String, n: int) -> void :
	var left: int = gem_count(id) + n
	if left > 0:
		st["gems"][id] = left
	else:
		st["gems"].erase(id)



static func gem_sell_price(id: String) -> int:
	return maxi(1, (int(GemData.GEMS[id]["value"]) * GemData.SELL_PCT + 50) / 100)




func _sigil_at(id: int) -> Array:
	for list: Array in [st["inv"], st["loot"], st["stash"]]:
		for i in list.size():
			if typeof(list[i]) == TYPE_DICTIONARY and int(list[i].get("id", -1)) == id and Items.is_sigil(list[i]):
				return [list, i]
	return []


func sigil_bind_cost(sid: String) -> Dictionary:
	var t: int = int(Items.sigil_def(sid).get("t", Defs.Rarity.LEGENDARY))
	return {ForgeData.SMALL_TAZ: int(Defs.SIGIL_BIND_TAZ[clampi(t - Defs.Rarity.LEGENDARY, 0, 2)])}




func fuse_pool(t: int, src: String = "all") -> Array:
	var out: Array = []
	var lists: Array = []
	if src != "stash":
		lists.append(st["inv"])
	if src != "inv":
		lists.append(st["stash"])
	for l: Array in lists:
		for x: Variant in l:
			if typeof(x) == TYPE_DICTIONARY and Items.is_sigil(x) and int(x.get("rar", 0)) == t and not x.get("lock", false):
				out.append(x)
	return out



func sigil_fuse_error(t: int, ids: Array) -> String:
	if not Defs.FUSE_NEXT.has(t):
		return "fuse_bad_tier"
	if ids.size() != Defs.FUSE_N:
		return "fuse_need"
	var seen: = {}
	for v: Variant in ids:
		if typeof(v) != TYPE_INT or seen.has(int(v)):
			return "fuse_bad"
		seen[int(v)] = true
	var found: = 0
	for l: Array in [st["inv"], st["stash"]]:
		for x: Variant in l:
			if typeof(x) != TYPE_DICTIONARY or not seen.has(int(x.get("id", -1))):
				continue
			if not Items.is_sigil(x) or int(x.get("rar", 0)) != t:
				return "fuse_bad"
			if x.get("lock", false):
				return "item_locked"
			found += 1
	if found != Defs.FUSE_N:
		return "no_item"
	return ""


func sigil_buy_error() -> String:
	if mat(ForgeData.FLAME_TAZ) < Defs.SIGIL_BUY_FLAME:
		return "no_flame"
	if st["inv"].size() >= inv_cap():
		return "inv_full"
	return ""


func _intent_item(it: Dictionary) -> Variant:
	if it.has("id"):
		return find_item(int(it["id"]))
	var slot: String = str(it.get("slot", ""))
	var equip: Dictionary = st["hero"]["equip"]
	return equip[slot] if equip.has(slot) and equip[slot] != null else null



func salvage_yield(item: Dictionary) -> Dictionary:

	var il: int = Items.item_level(item)
	var rar: int = int(item["rar"])
	var sig: bool = Items.bound_sigil(item) != ""
	if sig or str(item.get("slot", "")) in Defs.SLOTS:
		rar = mini(rar, Defs.Rarity.RARE)
	var out: Dictionary = Defs.salvage_yield(rar, il)
	if rar >= Defs.Rarity.RARE:
		out["small_taz"] = int(out.get("small_taz", 0)) + il * il * ForgeData.SALVAGE_TAZ_Q / 1000000
	var up: int = int(item.get("up", 0))
	if up > 0:
		out["small_taz"] = int(out.get("small_taz", 0)) + up * up * ForgeData.SALVAGE_UP_TAZ
	if out.has("small_taz") and int(out["small_taz"]) <= 0:
		out.erase("small_taz")
	if sig and ForgeData.SALVAGE_SIGIL_FLAME > 0:
		out["dawnflame"] = ForgeData.SALVAGE_SIGIL_FLAME

	var more: int = lfv("matfind_pct")
	if more > 0:
		for id: String in out:
			out[id] = int(out[id]) * (100 + more) / 100
	return out



func loot_cap() -> int:
	return mini(Defs.LOOT_CAP_MAX, Defs.LOOT_CAP + lfv("cap"))



func upgrade_mats(item: Dictionary) -> Dictionary:
	var up: int = int(item.get("up", 0))
	var table: Array = Defs.UPGRADE_MATS[clampi(int(item["rar"]), 0, Defs.UPGRADE_MATS.size() - 1)]
	return table[up] if up < table.size() else {}



func has_mats(need: Dictionary) -> bool:
	for id: String in need:
		if mat(id) < int(need[id]):
			return false
	return true


func inv_cap() -> int:
	return mini(Defs.INV_CAP, Defs.INV_BASE + lfv("inv_slots"))


func stash_cap() -> int:

	return ShopData.stash_pages(st.get("shop", {})) * Defs.STASH_PAGE



func stash_name(page: int) -> String:
	var names: Array = st.get("stash_names", [])
	return str(names[page]) if page >= 0 and page < names.size() else ""


static func clean_stash_name(raw: String) -> String:


	var out: = ""
	var w: = 0
	for i in raw.length():
		var c: int = raw.unicode_at(i)
		if not (NameFilter.letter_ok(c) or c == 32 or " -'.,:!?&#+()/".contains(char(c))):
			continue
		if c == 32 and (out == "" or out.ends_with(" ")):
			continue
		var cw: int = 2 if NameFilter.wide(c) else 1
		if w + cw > Defs.STASH_NAME_MAX:
			break
		out += char(c)
		w += cw
	return out.strip_edges()






func stash_layout() -> Array:
	var per: int = Defs.STASH_PAGE
	var n_cap: int = maxi(1, stash_cap() / per)
	var pages: Array = []
	for i in n_cap:
		pages.append([])
	var rest: Array = []
	for sit: Dictionary in st["stash"]:
		if stash_kind(sit) != "gear":
			continue
		var sp: int = int(sit.get("sp", -1))
		if sp >= 0 and sp < n_cap and pages[sp].size() < per:
			pages[sp].append(sit)
		else:
			rest.append(sit)
	for sit2: Dictionary in rest:
		var put: = false
		for pg: Array in pages:
			if pg.size() < per:
				pg.append(sit2)
				put = true
				break
		if not put:
			if pages[pages.size() - 1].size() >= per:
				pages.append([])
			pages[pages.size() - 1].append(sit2)
	return pages



func _pin_stash_pages() -> Array:
	var lay: Array = stash_layout()
	for i in lay.size():
		for sit: Dictionary in lay[i]:
			if int(sit.get("sp", -1)) != i:
				sit["sp"] = i
	return lay



func _stash_target(lay: Array, want: int) -> int:
	var n_cap: int = maxi(1, stash_cap() / Defs.STASH_PAGE)
	if want >= 0 and want < n_cap and want < lay.size() and lay[want].size() < Defs.STASH_PAGE:
		return want
	for i in mini(n_cap, lay.size()):
		if lay[i].size() < Defs.STASH_PAGE:
			return i
	return 0





func stash_kind(item: Dictionary) -> String:
	if str(item.get("sw", "")) == "g":
		return "gear"
	if Items.is_bless(item):
		return "charm"
	if Items.is_sigil(item) and sigil_open():
		return "sigil"
	if Items.is_pouch(item) and pouch_open():
		return "pouch"
	return "gear"



func stash_pocket_of(item: Dictionary) -> String:
	if Items.is_bless(item) and charm_open():
		return "charm"
	if Items.is_sigil(item) and sigil_open():
		return "sigil"
	if Items.is_pouch(item) and pouch_open():
		return "pouch"
	return ""


func _pocket_room(kind: String) -> bool:
	match kind:
		"charm":
			return charm_open() and stash_charm_n() < charm_cap()
		"sigil":
			return sigil_open() and stash_sigil_n() < sigil_cap()
		"pouch":
			return pouch_open() and stash_pouch_n() < pouch_cap()
	return false




func _stash_put(item: Dictionary) -> bool:
	if _pocket_room(stash_pocket_of(item)):
		item.erase("sw")
		st["stash"].append(item)
		return true
	if stash_gear_n() < stash_cap():
		_stash_to_page(item, _pin_stash_pages(), -1)
		st["stash"].append(item)
		return true
	return false



func _stash_to_page(item: Dictionary, lay: Array, want: int) -> void :
	if Items.is_bless(item) or Items.is_sigil(item) or Items.is_pouch(item):
		item["sw"] = "g"
	else:
		item.erase("sw")
	item["sp"] = _stash_target(lay, want)
	if int(item["sp"]) < lay.size():
		lay[int(item["sp"])].append(item)


func stash_gear_n() -> int:
	var n: = 0
	for it: Dictionary in st["stash"]:
		if stash_kind(it) == "gear":
			n += 1
	return n



func charm_open() -> bool:
	return ShopData.charm_open(st.get("shop", {}))


func sigil_open() -> bool:
	return ShopData.sigil_open(st.get("shop", {}))


func charm_cap() -> int:
	return ShopData.charm_pages(st.get("shop", {})) * Defs.CHARM_STASH



func pouch_open() -> bool:
	return ShopData.pouch_open(st.get("shop", {}))


func pouch_cap() -> int:
	return ShopData.pouch_pages(st.get("shop", {})) * Defs.POUCH_STASH


func stash_pouch_n() -> int:
	var n: = 0
	for it: Dictionary in st["stash"]:
		if stash_kind(it) == "pouch":
			n += 1
	return n


func sigil_cap() -> int:
	return ShopData.sigil_pages(st.get("shop", {})) * Defs.SIGIL_STASH


func stash_charm_n() -> int:
	var n: = 0
	for it: Dictionary in st["stash"]:
		if stash_kind(it) == "charm":
			n += 1
	return n


func stash_sigil_n() -> int:
	var n: = 0
	for it: Dictionary in st["stash"]:
		if stash_kind(it) == "sigil":
			n += 1
	return n



func stash_room(item: Dictionary) -> bool:
	return _pocket_room(stash_pocket_of(item)) or stash_gear_n() < stash_cap()




func auto_stash_on(kind: String) -> bool:
	var o: Variant = st.get("astash", {})
	return bool(o.get(kind, true)) if typeof(o) == TYPE_DICTIONARY else true




func stash_new_n(kind: String, page: int = -1) -> int:
	var per: int = Defs.CHARM_STASH if kind == "charm" else (Defs.POUCH_STASH if kind == "pouch" else Defs.SIGIL_STASH)
	var n: = 0
	var i: = 0
	for it: Dictionary in st["stash"]:
		if stash_kind(it) != kind:
			continue
		if it.has("nw") and (page < 0 or i / per == page):
			n += 1
		i += 1
	return n


func _auto_stash(item: Dictionary) -> bool:
	var kind: = ""
	if Items.is_sigil(item) and sigil_open():
		kind = "sigil"
	elif Items.is_bless(item) and charm_open():
		kind = "charm"
	elif Items.is_pouch(item) and pouch_open():
		kind = "pouch"
	if kind == "" or not auto_stash_on(kind) or not _pocket_room(kind):
		return false
	item.erase("sw")
	item["nw"] = 1
	st["stash"].append(item)
	return true


func sell_price(item: Dictionary) -> int:
	return Defs.sell_price(item) * (100 + lfv("sell_pct")) / 100


func upgrade_cost(item: Dictionary) -> int:
	return Defs.upgrade_cost(item) * maxi(25, 100 - lfv("upcost_pct")) / 100



func reforge_cost(item: Dictionary) -> int:
	return Defs.reforge_cost(item) * maxi(25, 100 - lfv("upcost_pct")) / 100



func upgrade_chance(item: Dictionary) -> int:
	return mini(1000, int(Defs.UPGRADE_CHANCE_PCT[int(item.get("up", 0))]) * 10 + lfv("upchance"))


func dead_ticks() -> int:
	var t: int = Defs.DEAD_TICKS - lfv("revive_ticks")
	if int(hs.get("revive_bp", 0)) > 0:
		t = Sim.mulq(t, (10000 - int(hs["revive_bp"])), 10000)
	return maxi(Defs.DEAD_MIN_TICKS, t)




func xp2_active() -> bool:
	return int(st.get("xp2", 0)) == 1 and int(st["hero"]["lvl"]) < Defs.MAX_LEVEL



func _xp_to_max() -> int:
	var h: Dictionary = st["hero"]
	var n: int = - int(h["xp"])
	for l in range(int(h["lvl"]), Defs.MAX_LEVEL):
		n += Defs.xp_need(l)
	return maxi(0, n)


func offline_cap_ticks() -> int:
	return (Defs.OFFLINE_BASE_HOURS + lfv("offline_h")) * 3600 * Defs.TICKS_PER_SEC











func offline_reward(secs: int) -> Dictionary:
	var minutes: int = mini(secs / 60, (Defs.OFFLINE_BASE_HOURS + lfv("offline_h")) * 60)
	if minutes <= 0:
		return {}
	var h: Dictionary = st["hero"]
	var unlocked: Array = unlocked_arr()
	var zone: = 1
	for z in Defs.ZONE_COUNT:
		if int(unlocked[z]) > 0:
			zone = z + 1
	var depth: int = clampi(int(unlocked[zone - 1]), 1, Defs.DEPTHS_PER_ZONE)
	var lvl_e: int = int(Defs.enemy_levels(zone, depth, difficulty())[1])

	var knots: Array = Defs.OFFLINE_MOBS
	var mph: int = int(knots[knots.size() - 1][1]) * 1000
	if lvl_e <= int(knots[0][0]):
		mph = int(knots[0][1]) * 1000
	else:
		for k in range(1, knots.size()):
			if lvl_e <= int(knots[k][0]):
				var a: Array = knots[k - 1]
				var b: Array = knots[k]
				mph = int(a[1]) * 1000 + (lvl_e - int(a[0])) * (int(b[1]) - int(a[1])) * 1000 / (int(b[0]) - int(a[0]))
				break
	var mobs_k: int = minutes * mph / 60
	var mobs_all: int = mobs_k / 1000
	var df: Dictionary = Defs.DIFFICULTIES[difficulty()]
	var drop: Dictionary = Defs.DROPS["normal"]
	var map_lvl: int = int(Defs.stage(zone, depth)["lvl"][0])
	var gold: int = Defs.round_even(lvl_e * int(drop["gold_bp"]) * int(drop["gold_mult"]) * mobs_k / 1000 * (10000 + int(df["gold_bp"]) * map_lvl), 
		10000 * Defs.OFFLINE_MOBS_PER_GOLD_ROLL * 10000)
	gold = Sim.mulq(gold, int(df.get("gold_pct", 100)), 100)

	var ref_xp: int = 100 + 10 * (lvl_e - 1)
	var total: = 0
	var lvl: int = h["lvl"]
	var into: int = h["xp"]
	while mobs_k > 0:
		var per: int = maxi(1, Defs.round_even(ref_xp * Defs.xp_level_sixths(lvl, lvl_e) * int(df["xp_pct"]) * Defs.early_xp_pct(lvl), Defs.XP_PENALTY_LEVELS * 100 * 100))
		if lvl >= Defs.MAX_LEVEL:
			total += per * mobs_k / 1000
			break
		var need: int = Defs.xp_need(lvl) - into
		if need > 0:
			var k: int = (need + per - 1) / per
			if k * 1000 > mobs_k:
				total += per * mobs_k / 1000
				break
			total += k * per
			mobs_k -= k * 1000
			into = k * per - need
		else:
			into = 0
		lvl += 1

	var off_bp: int = CompData.bonus_bp(st.get("shop"), "offline")
	if off_bp > 0:
		gold = Sim.mulq(gold, (10000 + off_bp), 10000)
		total = Sim.mulq(total, (10000 + off_bp), 10000)
	if gold <= 0 and total <= 0:
		return {}
	var lvl0: int = h["lvl"]
	var plvl0: int = h["plvl"]
	_add_gold(gold, false)
	_gain_xp(total)
	h["hp"] = hs["max_hp"]


	return {"minutes": minutes, "zone": zone, "depth": depth, "gold": gold, "xp": total, "lvl": int(h["lvl"]) - lvl0, "plvl": int(h["plvl"]) - plvl0, 
		"away": secs, "cap": (Defs.OFFLINE_BASE_HOURS + lfv("offline_h")) * 60, "mobs": mobs_all}








const KIT_INTENTS: Array[String] = ["slot", "minion", "equip", "unequip", "bless_equip", "bless_unequip", "skill", "unskill", "respec", "gem_set", "gem_remove", 
	"stone_put", "stone_take", "stone_move", "stone_get", "aura_set", "star_slot", "trait"]



func _icd_rules() -> Dictionary:
	var out: = {}
	for on: String in rules:
		for r: Dictionary in rules[on]:
			if int(r["icd"]) > 0:
				out[str(r["k"])] = int(r["icd"])
	return out


func apply_intent(it: Dictionary) -> String:








	var watch: bool = str(it.get("a", "")) in KIT_INTENTS and st.has("tc") and st.has("cd")
	var icd_before: = {}
	var slots_before: Array = []
	if watch:
		icd_before = _icd_rules()
		slots_before = st["hero"]["ab"]["slots"].duplicate()
	var err: String = _intent_do(it)
	if watch and err == "":
		var icd_now: Dictionary = _icd_rules()
		for key: String in icd_now:
			if not icd_before.has(key) and not st["tc"].has(key):
				st["tc"][key] = int(icd_now[key])
		for id: Variant in st["hero"]["ab"]["slots"]:
			var aid: String = str(id)
			if aid != "" and not (aid in slots_before) and Defs.ABILITIES.has(aid) and str(Defs.ABILITIES[aid]["kind"]) != "basic":
				var cd: int = ability_cd_total(aid)
				if cd > 0 and not st["cd"].has(aid):
					st["cd"][aid] = cd * 100
	return err


func _intent_do(it: Dictionary) -> String:
	var h: Dictionary = st["hero"]
	var inv: Array = st["inv"]
	match str(it.get("a", "")):
		"minion":

			var mid: String = str(it.get("id", ""))
			if mid != "" and minion_count(mid) <= 0:
				return "no_minion"
			st["minion"] = mid
			recompute()
			return ""
		"corrupt":
			return "removed"
		"research":

			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var r_item: Variant = _intent_item(it)
			if r_item == null:
				return "no_item"
			var r_err: String = research_error(r_item)
			if r_err != "":
				return r_err
			h["gold"] = int(h["gold"]) - Defs.DIVINE_RESEARCH_GOLD
			st["mats"][Defs.DIVINE_RESEARCH_MAT] = mat(Defs.DIVINE_RESEARCH_MAT) - Defs.DIVINE_RESEARCH_MAT_N
			var r_rng: DRng = _act_rng(it)
			if Items.is_blank(r_item):


				var r_full: Dictionary = Items.research_blank(r_rng, r_item, str(h["cls"]))


				for r_keep: String in ["tl", "tid"]:
					if r_item.has(r_keep):
						r_full[r_keep] = r_item[r_keep]
				r_item.clear()
				r_item.merge(r_full)
			if Items.is_divine(r_item):
				var r_pool: Array = Items.divine_pool(r_item)
				r_item["dv"] = str(r_pool[r_rng.range_i(0, r_pool.size() - 1)])
			recompute()
			events.append({"e": "researched", "id": int(r_item["id"]), "dv": str(r_item.get("dv", "")), "uq": str(r_item.get("uq", ""))})
			return ""
		"socket_add":

			var s_item: Variant = _intent_item(it)
			if s_item == null:
				return "no_item"
			var s_err: String = Items.socket_error(s_item)
			if s_err != "":
				return s_err
			if int(h["gold"]) < Items.socket_gold(s_item):
				return "no_gold"
			if mat(GemData.SOCKET_MAT) < GemData.SOCKET_MAT_AMOUNT:
				return "no_mats"
			h["gold"] = int(h["gold"]) - Items.socket_gold(s_item)
			st["mats"][GemData.SOCKET_MAT] = mat(GemData.SOCKET_MAT) - GemData.SOCKET_MAT_AMOUNT
			if not s_item.has("soc"):
				s_item["soc"] = []
			s_item["soc"].append("")
			return ""
		"gem_set":

			var g_item: Variant = _intent_item(it)
			var g_id: String = str(it.get("gem", ""))
			if g_item == null:
				return "no_item"
			if not GemData.GEMS.has(g_id) or gem_count(g_id) < 1:
				return "no_gem"
			if Items.corrupted(g_item):
				return "corrupted"
			var free: int = Items.free_socket(g_item)
			if free < 0:
				return "no_socket"
			g_item["soc"][free] = g_id
			_add_gem(g_id, -1)
			recompute()
			return ""
		"gem_remove":

			var r_item: Variant = _intent_item(it)
			if r_item == null:
				return "no_item"
			if Items.corrupted(r_item):
				return "corrupted"
			var r_idx: int = int(it.get("idx", -1))
			var r_soc: Array = Items.sockets(r_item)
			if r_idx < 0 or r_idx >= r_soc.size() or str(r_soc[r_idx]) == "":
				return "no_gem"
			if int(h["gold"]) < GemData.REMOVE_GOLD:
				return "no_gold"
			h["gold"] = int(h["gold"]) - GemData.REMOVE_GOLD
			r_soc[r_idx] = ""
			recompute()
			return ""
		"gem_craft":

			var c_id: String = str(it.get("gem", ""))
			var c_n: int = clampi(int(it.get("n", 1)), 1, INTENT_N_MAX)
			if not GemData.GEMS.has(c_id) or int(GemData.GEMS[c_id]["tier"]) < 2:
				return "unknown"
			var c_tier: int = GemData.GEMS[c_id]["tier"]
			var c_from: String = "%s%d" % [str(GemData.GEMS[c_id]["type"]), c_tier - 1]
			if gem_count(c_from) < GemData.CRAFT_COUNT * c_n:
				return "no_gem"
			var c_gold: int = GemData.CRAFT_GOLD[c_tier - 2] * c_n
			if int(h["gold"]) < c_gold:
				return "no_gold"
			h["gold"] = int(h["gold"]) - c_gold
			_add_gem(c_from, - GemData.CRAFT_COUNT * c_n)
			_add_gem(c_id, c_n)
			return ""
		"gem_buy":

			var b_id: String = str(it.get("gem", ""))
			var b_n: int = clampi(int(it.get("n", 1)), 1, INTENT_N_MAX)
			if not GemData.GEMS.has(b_id) or int(GemData.GEMS[b_id]["tier"]) != GemData.SHOP_TIER:
				return "unknown"
			var b_gold: int = int(GemData.GEMS[b_id]["value"]) * b_n
			if int(h["gold"]) < b_gold:
				return "no_gold"
			h["gold"] = int(h["gold"]) - b_gold
			_add_gem(b_id, b_n)
			return ""
		"gem_sell":
			var v_id: String = str(it.get("gem", ""))
			var v_n: int = clampi(int(it.get("n", 1)), 1, INTENT_N_MAX)
			if not GemData.GEMS.has(v_id) or gem_count(v_id) < v_n:
				return "no_gem"
			_add_gem(v_id, - v_n)
			_add_gold(gem_sell_price(v_id) * v_n, false)
			return ""
		"seal":

			var sealed: Variant = find_item(int(it.get("id", -1)))
			if sealed == null:
				return "no_item"
			if not Items.break_seal(sealed, str(h["cls"]), int(it.get("pick", -1))):
				return "no_seal"
			recompute()
			return ""
		"equip", "bless_equip":
			var idx: = _inv_index(int(it.get("id", -1)))
			if idx < 0:
				return "no_item"
			var item: Dictionary = inv[idx]
			if Items.is_res(item) and str(item.get("res", "")) == "mat":
				return _intent_do({"a": "mat_unpack", "id": int(item["id"])})
			if Items.is_bless(item):

				var b_to: int = int(it.get("to", -1))
				var b_err: String = bless_error(item, b_to)
				if b_err != "":
					return b_err
				if b_to < 0:
					for bi in bless_slots():
						if bless_at(bi) == null:
							b_to = bi
							break
				inv.remove_at(idx)
				if h["bless"][b_to] != null:
					inv.insert(idx, h["bless"][b_to])
				h["bless"][b_to] = item
				recompute()
				return ""
			if Items.is_stone(item):
				return _intent_do({"a": "stone_redeem", "id": int(item["id"])})
			if str(it.get("a", "")) == "bless_equip":
				return "no_item"
			if Items.is_minion(item):
				return "minion_item"
			if Items.is_pouch(item):
				return _intent_do({"a": "pouch_open", "id": int(item["id"])})
			if Items.is_sigil(item):
				return "sigil_equip"

			var err: = Items.equip_error(item, str(h["cls"]), int(h["lvl"]))
			if err != "":
				return err

			var slot: String = str(it.get("to", ""))
			if not (slot in slots_for(item)):
				slot = equip_target(item)



			var e_key: String = Items.effect_key(item)
			if e_key != "":
				for other: String in Defs.EQUIP_SLOTS:
					var worn: Variant = h["equip"].get(other)
					if other != slot and worn != null and Items.effect_key(worn) == e_key:
						return "same_unique"
			inv.remove_at(idx)
			if h["equip"].has(slot) and h["equip"][slot] != null:
				inv.insert(idx, h["equip"][slot])
			h["equip"][slot] = item
			recompute()
			return ""
		"packet":





			var to_mail: Array = []
			for gid: Variant in it.get("gids", []):
				var parts: PackedStringArray = str(gid).split(":")
				if parts.size() == 3 and parts[0] == "mail":

					var m_item: Dictionary = Items.from_game_id(parts[1] + ":" + parts[2])
					if not m_item.is_empty():
						to_mail.append(_new_item(m_item))
					continue
				if typeof(st.get("shop")) != TYPE_DICTIONARY:
					st["shop"] = ShopData.empty()
				if typeof(st.get("skins")) != TYPE_DICTIONARY:
					st["skins"] = {}
				if parts.size() == 2 and parts[0] == "stars" and parts[1].is_valid_int():

					ShopData.gift(st["shop"], clampi(int(parts[1]), 1, 100000))
					continue
				if parts.size() == 2 and parts[0] == "xp2" and parts[1].is_valid_int():

					st["xp2"] = clampi(int(parts[1]), 0, 1)
					events.append({"e": "xp2", "on": int(st["xp2"])})
					continue
				if parts.size() == 2 and parts[0] == "gold" and parts[1].is_valid_int():
					st["hero"]["gold"] = int(st["hero"]["gold"]) + clampi(int(parts[1]), 1, 1000000000)
					continue
				if str(gid).begins_with("unlock:"):
					ShopData.grant(st["shop"], st["skins"], str(gid).substr(7))
					continue
				if str(gid) == "vettake:1":
					ShopData.vet_take(st["shop"])
					continue
				if parts.size() == 3 and parts[0] == "mats" and parts[1] in Defs.ALL_MATS and parts[2].is_valid_int():

					var gm: int = clampi(int(parts[2]), 1, 99999)
					_add_mats({parts[1]: gm})
					events.append({"e": "mat", "i": -1, "id": parts[1], "n": gm})
				elif parts.size() == 2 and parts[0] == "petstone":
					_add_mats({Defs.PET_STONE: 1})
					events.append({"e": "mat", "i": -1, "id": Defs.PET_STONE, "n": 1})
				elif parts.size() == 2 and parts[0] == "minion" and MinionData.MINIONS.has(parts[1]):
					_grant_minion(parts[1], -1)
				elif parts.size() == 2 and parts[0] == "bless" and BlessData.BLESSINGS.has(parts[1]):
					_give_bless(parts[1], -1)
				elif parts.size() == 2 and parts[0] == "stone" and bool(SkillData.SUPPORTS.get(parts[1], {}).get("ult", false)):
					_give_ult_sup(parts[1], -1)
				elif parts.size() == 2 and parts[0] == "kon" and KonData.ITEMS.has(parts[1]):
					_give_kon(parts[1], -1)
				elif parts.size() == 2 and parts[0] == "pouch" and ForgeData.POUCHES.has(parts[1]):
					_give_pouch(parts[1], -1)
				elif parts.size() == 2 and parts[0] == "sigil" and SigilData.SIGILS.has(parts[1]):

					var sg_item: Dictionary = _new_item(Items.make_sigil(parts[1]))
					if st["inv"].size() < inv_cap():
						st["inv"].append(sg_item)
					else:
						to_mail.append(sg_item)
				elif parts.size() >= 4 and parts[0] == "item" and parts[1].is_valid_int() and parts[2].is_valid_int() and parts[3].is_valid_int():
					_grant_item(int(parts[1]), int(parts[2]), int(parts[3]), parts[4] if parts.size() > 4 else "", false, _origin_of(parts[5] if parts.size() > 5 else ""))
				elif parts.size() >= 6 and parts[0] == "ebonus" and parts[1].is_valid_int() and parts[2].is_valid_int() and parts[3].is_valid_int()\
				and parts[4].is_valid_int() and parts[5].is_valid_int():

					_grant_item(Defs.Rarity.RARE, int(parts[1]), int(parts[2]), "", false, _origin_of(parts[6] if parts.size() > 6 else ""), 
						[clampi(int(parts[3]), 0, EndlessData.BONUS_UP_W.size()), clampi(int(parts[4]), 0, 1), clampi(int(parts[5]), 0, EndlessData.MAX)])
				elif parts.size() >= 3 and parts[0] == "aby" and parts[1].is_valid_int() and parts[2].is_valid_int():
					_grant_item(Defs.Rarity.LEGENDARY, int(parts[1]), int(parts[2]), "", true, _origin_of(parts[3] if parts.size() > 3 else ""))
			while not to_mail.is_empty():
				_send_mail("system", "mail_returned", [], to_mail.slice(0, Defs.MAIL_ITEMS))
				to_mail = to_mail.slice(Defs.MAIL_ITEMS)
			return ""
		"minion_use":


			var m_list: Array = inv
			var m_idx: = _inv_index(int(it.get("id", -1)))
			for other: Array in [st["loot"], st["stash"]]:
				if m_idx >= 0:
					break
				for si in other.size():
					if int(other[si].get("id", -1)) == int(it.get("id", -1)):
						m_list = other
						m_idx = si
			if m_idx < 0 or not Items.is_minion(m_list[m_idx]):
				return "no_item"
			var m_id: String = str(m_list[m_idx]["mn"])
			if not MinionData.MINIONS.has(m_id):
				return "no_item"
			if pet_stars(m_id) >= MinionData.max_stars(m_id):
				return "minion_ult_have" if MinionData.is_ult(m_id) else "minion_max"
			m_list.remove_at(m_idx)
			_unlock_minion(m_id)
			events.append({"e": "minion_unlock", "id": m_id, "stars": pet_stars(m_id)})
			return ""
		"sigil_bind":

			var b_found: Variant = _intent_item(it)
			if b_found == null:
				return "no_item"
			var b_item: Dictionary = b_found
			var b_where: Array = _sigil_at(int(it.get("pick", -1)))
			if b_where.is_empty():
				return "no_sigil"
			var b_sig: Dictionary = b_where[0][b_where[1]]
			if b_sig.get("lock", false):
				return "item_locked"
			var b_sid: String = str(b_sig["sig"])
			var b_err: String = Items.sigil_error(b_item, b_sid, str(h["cls"]))
			if b_err != "":
				return b_err
			var b_cost: Dictionary = sigil_bind_cost(b_sid)
			if not has_mats(b_cost):
				return ForgeData.missing_error(b_cost, mat)
			for bm: String in b_cost:
				st["mats"][bm] = mat(bm) - int(b_cost[bm])
			b_where[0].remove_at(b_where[1])
			var b_old: String = Items.bound_sigil(b_item)
			Items.bind_sigil(b_item, b_sid)
			st["stats"]["sigil_bind"] = int(st["stats"].get("sigil_bind", 0)) + 1
			recompute()
			events.append({"e": "sigil_bound", "id": int(b_item["id"]), "sig": b_sid, "old": b_old})
			return ""
		"tool_buy":

			var tb_id: String = str(it.get("to", ""))

			if not (tb_id in Defs.TOOLS) and tb_id != CubeData.MAT and tb_id != CubeData.ULT_MAT:
				return "tool_unknown"
			var tb_price: int = CubeData.SHOP_FLAME if tb_id == CubeData.MAT else (CubeData.ULT_SHOP_FLAME if tb_id == CubeData.ULT_MAT else Defs.TOOL_FLAME)
			if mat(ForgeData.FLAME_TAZ) < tb_price:
				return "no_flame"
			st["mats"][ForgeData.FLAME_TAZ] = mat(ForgeData.FLAME_TAZ) - tb_price
			st["mats"][tb_id] = mat(tb_id) + 1
			st["stats"]["tool_buy"] = int(st["stats"].get("tool_buy", 0)) + 1
			events.append({"e": "tool_bought", "id": tb_id})
			return ""
		"tool_use":

			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var tu_id: String = str(it.get("to", ""))
			var tu_item: Variant = _intent_item(it)
			if tu_item == null:
				return "no_item"
			var tu_err: String = Items.tool_error(tu_item, tu_id)
			if tu_err != "":
				return tu_err
			if mat(tu_id) < 1:
				return "no_tool"
			var tu_rng: DRng = _act_rng(it)
			st["mats"][tu_id] = mat(tu_id) - 1
			match tu_id:
				"tool_reroll":
					Items.reroll_values(tu_rng, tu_item)
				"tool_unbind":
					Items.unbind_sigil(tu_item)
			recompute()
			events.append({"e": "tool_used", "id": int(tu_item["id"]), "tool": tu_id})
			return ""
		"sigil_buy":

			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var y_err: String = sigil_buy_error()
			if y_err != "":
				return y_err
			var y_rng: DRng = _act_rng(it)
			st["mats"][ForgeData.FLAME_TAZ] = mat(ForgeData.FLAME_TAZ) - Defs.SIGIL_BUY_FLAME
			var y_tier: int = Defs.Rarity.LEGENDARY
			var y_cls: String = str(h["cls"]) if y_rng.chance_bp(Defs.OWN_CLASS_BP) else ""
			var y_sid: String = Items.roll_sigil(y_rng, y_tier, y_cls)
			var y_item: Dictionary = Items.make_sigil(y_sid)
			y_item["id"] = int(st["next_id"])
			st["next_id"] = int(st["next_id"]) + 1
			inv.append(y_item)
			st["stats"]["sigil_buy"] = int(st["stats"].get("sigil_buy", 0)) + 1
			events.append({"e": "sigil_bought", "id": int(y_item["id"]), "sig": y_sid})
			return ""
		"lf":


			if lfv("f_autosell") < 1:
				return "need_life_autosell"
			var lfr: Array = st["lf"]["rules"]
			var li: int = int(it.get("idx", -1))
			match str(it.get("gem", "")):
				"set":
					var nr: Variant = LootFilter.parse_rule(str(it.get("rc", "")))
					if nr == null:
						return "lf_bad"
					if li < 0:
						if lfr.size() >= LootFilter.MAX_RULES:
							return "lf_max"
						lfr.append(nr)
					elif li < lfr.size():
						lfr[li] = nr
					else:
						return "unknown"
				"del":
					if li < 0 or li >= lfr.size():
						return "unknown"
					lfr.remove_at(li)
				"move":
					var lt: int = int(it.get("to", -1)) if typeof(it.get("to")) == TYPE_INT else -1
					if li < 0 or li >= lfr.size() or lt < 0 or lt >= lfr.size():
						return "unknown"
					var mv: Variant = lfr[li]
					lfr.remove_at(li)
					lfr.insert(lt, mv)
				"on":
					if li < 0 or li >= lfr.size():
						return "unknown"
					lfr[li]["on"] = bool(it.get("on", true))
				"load":
					var nf: Variant = LootFilter.import_code(str(it.get("code", "")))
					if nf == null:
						return "lf_bad"
					st["lf"] = nf
				"clear":
					st["lf"] = LootFilter.empty()
				_:
					return "unknown"
			return ""
		"auto_stash":

			var as_k: String = str(it.get("name", ""))
			if not (as_k in ["sigil", "charm", "pouch"]):
				return "bad"
			if typeof(st.get("astash")) != TYPE_DICTIONARY:
				st["astash"] = {}
			st["astash"][as_k] = bool(it.get("on", true))
			return ""
		"stash_seen":

			var ss_k: String = str(it.get("name", ""))
			if not (ss_k in ["sigil", "charm", "pouch"]):
				return "bad"
			st.erase("stash_new")

			var ss_pg: int = int(it.get("page", -1))
			var ss_per: int = Defs.CHARM_STASH if ss_k == "charm" else (Defs.POUCH_STASH if ss_k == "pouch" else Defs.SIGIL_STASH)
			var ss_i: = 0
			for ss_it: Dictionary in st["stash"]:
				if stash_kind(ss_it) != ss_k:
					continue
				if ss_pg < 0 or ss_i / ss_per == ss_pg:
					ss_it.erase("nw")
				ss_i += 1
			return ""
		"sigil_fuse":


			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var f_t: int = int(it.get("rar", -1))
			var f_ids: Array = it.get("ids", []) if typeof(it.get("ids")) == TYPE_ARRAY else []
			var f_err: String = sigil_fuse_error(f_t, f_ids)
			if f_err != "":
				return f_err
			var f_set: = {}
			for v: Variant in f_ids:
				f_set[int(v)] = true

			var f_tl: = 0
			for f_li in 2:
				var l: Array = inv if f_li == 0 else st["stash"]
				for k in range(l.size() - 1, -1, -1):
					var fx: Variant = l[k]
					if typeof(fx) == TYPE_DICTIONARY and f_set.has(int(fx.get("id", -1))):
						f_tl = maxi(f_tl, int(fx.get("tl", 0)))
						l.remove_at(k)
			var f_rng: DRng = _act_rng(it)
			var f_to: int = int(Defs.FUSE_NEXT[f_t])
			var f_cls: String = str(h["cls"]) if f_rng.chance_bp(Defs.OWN_CLASS_BP) else ""
			var f_sid: String = Items.roll_sigil(f_rng, f_to, f_cls)
			if f_sid == "":
				f_sid = Items.roll_sigil(f_rng, f_to, "")
			var f_item: Dictionary = Items.make_sigil(f_sid)
			f_item["id"] = int(st["next_id"])
			st["next_id"] = int(st["next_id"]) + 1
			if f_tl > 0:
				f_item["tl"] = f_tl

			if inv.size() < inv_cap():
				inv.append(f_item)
			elif not _stash_put(f_item):

				f_item["sw"] = "g"
				st["stash"].append(f_item)
			last_fuse = {"id": int(f_item["id"]), "from": f_ids.duplicate()}
			st["stats"]["sigil_fuse"] = int(st["stats"].get("sigil_fuse", 0)) + 1
			events.append({"e": "sigil_fused", "id": int(f_item["id"]), "sig": f_sid, "from": f_t})
			return ""
		"pouch_open":

			var p_list: Array = inv
			var p_idx: = _inv_index(int(it.get("id", -1)))
			for other: Array in [st["loot"], st["stash"]]:
				if p_idx >= 0:
					break
				for si in other.size():
					if int(other[si].get("id", -1)) == int(it.get("id", -1)):
						p_list = other
						p_idx = si
			if p_idx < 0 or not Items.is_pouch(p_list[p_idx]):
				return "no_item"
			var pitem: Dictionary = p_list[p_idx]
			if pitem.get("lock", false):
				return "item_locked"
			var perr: String = pouch_error(pitem)
			if perr != "":
				return perr
			var pd: Dictionary = Items.pouch_info(pitem)
			p_list.remove_at(p_idx)
			if str(pd["mat"]) == "gold":
				st["hero"]["gold"] = int(st["hero"]["gold"]) + int(pd["n"])
			else:
				_add_mats({str(pd["mat"]): int(pd["n"])})
			st["stats"]["pouch_open"] = int(st["stats"].get("pouch_open", 0)) + 1
			events.append({"e": "pouch_open", "id": str(pitem["pouch"]), "mat": str(pd["mat"]), "n": int(pd["n"])})
			return ""
		"uprint_open":



			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var u_id: int = int(it.get("id", -1))
			var u_list: Array = []
			var u_idx: = -1
			for ul: Array in [inv, st["loot"], st["stash"]]:
				for ui in ul.size():
					if typeof(ul[ui]) == TYPE_DICTIONARY and int(ul[ui].get("id", -1)) == u_id:
						u_list = ul
						u_idx = ui
				if u_idx >= 0:
					break
			if u_idx < 0 or not Items.is_uprint(u_list[u_idx]):
				return "no_item"
			if u_list[u_idx].get("lock", false):
				return "item_locked"
			if u_list != inv and inv.size() >= inv_cap():
				return "inv_full"
			var upd: Dictionary = Items.pouch_info(u_list[u_idx])
			var u_rng: DRng = _act_rng(it)
			var u_item: Dictionary = Items.make_uber_rare(u_rng, str(upd["urp"]), int(upd["b"]), str(h["cls"]))
			u_item["id"] = int(st["next_id"])
			st["next_id"] = int(st["next_id"]) + 1
			if u_list == inv:
				inv[u_idx] = u_item
			else:
				u_list.remove_at(u_idx)
				inv.append(u_item)
			st["stats"]["uprint"] = int(st["stats"].get("uprint", 0)) + 1
			events.append({"e": "uprint", "id": int(u_item["id"])})
			return ""
		"cube_page":


			var cp_n: int = int(it.get("n", 0)) - 1
			if cp_n < 0 or cp_n >= CubeData.PAGES:
				return "unknown"
			if cp_n == cube_page():
				return ""
			if cube_page_wait() > 0:
				return "cube_page_cd"
			var cp_pg: Array = h["cpg"]
			cp_pg[cube_page()] = h["cube"]
			h["cube"] = cp_pg[cp_n]
			cp_pg[cp_n] = null
			h["cpi"] = cp_n
			h["cpt"] = int(st["tick"]) + 1
			_cube_clean()
			recompute()
			events.append({"e": "cube_page", "n": cp_n})
			return ""
		"unstash_pocket":

			var up_k: String = str(it.get("name", ""))
			if up_k != "pouch":
				return "unknown"
			var up_keep: Array = []
			var up_n: = 0
			for sx: Dictionary in st["stash"]:
				if stash_kind(sx) == up_k and inv.size() < inv_cap():
					sx.erase("sw")
					sx.erase("nw")
					inv.append(sx)
					up_n += 1
				else:
					up_keep.append(sx)
			if up_n == 0:
				return "inv_full" if inv.size() >= inv_cap() else "no_item"
			st["stash"] = up_keep
			return ""
		"pet_pull":

			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var pn: int = 10 if int(it.get("n", 1)) >= 10 else 1

			var ppay: String = "gold" if str(it.get("pay", "")) == "gold" else "stone"
			var p_err: String = pet_pull_error(pn, ppay)
			if p_err != "":
				return p_err
			var prng: DRng = _act_rng(it)
			if ppay == "gold":
				st["hero"]["gold"] = int(st["hero"]["gold"]) - pn * Defs.PET_PULL_GOLD
				st["stats"]["pet_pull_gold"] = int(st["stats"].get("pet_pull_gold", 0)) + pn * Defs.PET_PULL_GOLD
			else:
				st["mats"][Defs.PET_STONE] = mat(Defs.PET_STONE) - pn
			var p_got: Array = []
			for pi in pn:
				var pmid: String = _pet_roll(prng)
				st["inv"].append(_new_item(Items.make_minion(pmid)))
				p_got.append(pmid)
			st["stats"]["pet_pulls"] = int(st["stats"].get("pet_pulls", 0)) + pn
			events.append({"e": "pet_pull", "ids": p_got})
			return ""
		"auction_upload":


			var a_idx: = _inv_index(int(it.get("id", -1)))
			if a_idx < 0:
				return "no_item"
			var a_err: String = auction_error(inv[a_idx])
			if a_err != "":
				return a_err
			var a_item: Dictionary = inv[a_idx]
			inv.remove_at(a_idx)
			var auc: Dictionary = st["auction"]
			auc["list"].append({"lid": int(auc["n"]), "gid": Items.game_id(a_item), "item": a_item, "at": int(it.get("now", now)), "iid": ""})
			auc["n"] = int(auc["n"]) + 1
			return ""
		"auction_confirm":
			var c_l: Variant = auction_listing(int(it.get("lid", -1)))
			if c_l == null or str(it.get("iid", "")) == "":
				return "auction_gone"
			c_l["iid"] = str(it["iid"])
			return ""
		"auction_fail":

			var f_l: Variant = auction_listing(int(it.get("lid", -1)))
			if f_l == null or str(f_l["iid"]) != "":
				return "auction_gone"
			st["auction"]["list"].erase(f_l)
			_send_mail("auction", "mail_upload_failed", [], [f_l["item"]])
			return ""
		"auction_withdraw":


			var w_now: int = int(it.get("now", now))
			if it.has("lid"):
				var w_l: Variant = auction_listing(int(it["lid"]))
				if w_l == null:
					return "auction_gone"
				if str(w_l["iid"]) == "":
					return "auction_pending"
				if auction_wait(w_l, w_now) > 0:
					return "auction_cooldown"
				st["auction"]["list"].erase(w_l)
				_steam_back_mail(w_l["item"])
				return ""
			var w_iid: String = str(it.get("iid", ""))
			for r: Dictionary in st["auction"]["recv"]:
				if str(r["iid"]) == w_iid:
					var r_item: Dictionary = Items.from_game_id(str(r["gid"]))
					if r_item.is_empty():
						return "auction_gone"
					st["auction"]["recv"].erase(r)
					_steam_back_mail(_new_item(r_item))
					return ""
			return "auction_gone"
		"steam_sync":


			var mine: = {}
			var have: = {}
			for x: Variant in it.get("inv", []):
				have[str(x["iid"])] = str(x["gid"])
			var sold: = 0
			var keep_l: Array = []
			for l: Dictionary in st["auction"]["list"]:
				if str(l["iid"]) != "" and not have.has(str(l["iid"])):
					sold += 1
				else:
					keep_l.append(l)
					mine[str(l["iid"])] = true
			st["auction"]["list"] = keep_l
			var was: = {}
			for r: Dictionary in st["auction"]["recv"]:
				was[str(r["iid"])] = true
			var recv: Array = []
			var fresh: = 0
			for iid: String in have:
				if not mine.has(iid) and not Items.from_game_id(str(have[iid])).is_empty():
					recv.append({"iid": iid, "gid": str(have[iid])})
					if not was.has(iid):
						fresh += 1
			st["auction"]["recv"] = recv
			if sold > 0 or fresh > 0:
				events.append({"e": "steam_sync", "sold": sold, "recv": fresh})
			return ""
		"th_list":





			var tid: int = int(it.get("id", -1))
			var price: int = int(it.get("price", 0))
			var cur: String = str(it.get("cur", "gold"))
			var ttype: String = str(it.get("type", "fix"))
			var tdur: int = int(it.get("dur", 0))
			var tstart: int = int(it.get("start", 0))
			var p_err: String = TradeHouse.offer_error(ttype, tdur, price, tstart, cur)
			if p_err != "":
				return p_err
			var from: Array = inv
			var ti: int = _inv_index(tid)
			if ti < 0:
				from = st["stash"]
				ti = -1
				for k in from.size():
					if from[k] != null and typeof(from[k]) == TYPE_DICTIONARY and int(from[k]["id"]) == tid:
						ti = k
				if ti < 0:
					return "no_item"
			var titem: Dictionary = from[ti]
			if titem.get("lock", false):
				return "th_locked"
			if Items.is_uber_rare(titem):
				return "th_ur"
			if bool(titem.get("ue", false)):
				return "th_ue"
			if Items.is_ultimate(titem):
				return "th_ult"
			if int(titem.get("tl", 0)) > int(it.get("now", 0)):
				return "th_relist"
			if int(it.get("count", 0)) >= Defs.TH_MAX:
				return "th_full"
			var fee: int = TradeHouse.list_fee(tstart if ttype == "auc" else price, cur, ttype, tdur)
			if cur == "stars":

				if mat(Defs.TH_CUR2_MAT) < fee:
					return "no_stars"
				_add_mats({Defs.TH_CUR2_MAT: - fee})
			else:
				if int(h["gold"]) < fee:
					return "no_gold"
				h["gold"] = int(h["gold"]) - fee
			from.remove_at(ti)
			titem.erase("tl")
			th_out = titem
			return ""
		"th_pay":

			var amount: int = int(it.get("n", 0))
			var pcur: String = str(it.get("cur", "gold"))
			if amount <= 0 or not (pcur in ["gold", "stars"]):
				return "unknown"
			if pcur == "stars":

				if mat(Defs.TH_CUR2_MAT) < amount:
					return "no_stars"
				_add_mats({Defs.TH_CUR2_MAT: - amount})
				return ""
			if int(h["gold"]) < amount:
				return "no_gold"
			h["gold"] = int(h["gold"]) - amount
			return ""
		"th_take":


			h["gold"] = int(h["gold"]) + maxi(0, int(it.get("gold", 0)))
			if int(it.get("stars", 0)) > 0:
				_add_mats({Defs.TH_CUR2_MAT: int(it["stars"])})
			th_took = 0
			for t_item: Variant in it.get("items", []):
				if typeof(t_item) == TYPE_DICTIONARY and Items.is_res(t_item) and str(t_item.get("res", "")) == "mat":

					_add_mats({str(t_item.get("rid", "")): maxi(1, int(t_item.get("n", 1)))})
					th_took += 1
					continue
				if typeof(t_item) != TYPE_DICTIONARY or inv.size() >= inv_cap():
					break
				var ni: Dictionary = t_item.duplicate(true)
				ni["id"] = int(st["next_id"])
				st["next_id"] = int(st["next_id"]) + 1
				inv.append(ni)
				th_took += 1
			if int(it.get("gold", 0)) > 0 or th_took > 0 or int(it.get("stars", 0)) > 0:
				events.append({"e": "th_take", "gold": int(it.get("gold", 0)), "stars": maxi(0, int(it.get("stars", 0))), "n": th_took})
			return ""
		"mail_claim":

			var mail: Variant = mail_by_id(int(it.get("id", -1)))
			if mail == null:
				return "no_mail"
			if int(mail["done"]) != 0:
				return "mail_claimed"
			if inv.size() + mail["items"].size() > inv_cap():


				var room: int = inv_cap() - inv.size()
				if room <= 0:
					return "inv_full"
				for _r in room:
					inv.append(mail["items"].pop_front())
				if int(mail["gold"]) > 0:
					_add_gold(int(mail["gold"]), false)
					mail["gold"] = 0
				return ""
			_mail_claim_one(mail, int(it.get("now", now)))
			return ""
		"mail_claim_all":

			var open_m: Array = []
			var need: = 0
			for ma: Dictionary in st["mail"]:
				if int(ma["done"]) == 0:
					open_m.append(ma)
					need += ma["items"].size()
			if open_m.is_empty():
				return "no_mail"
			if inv.size() + need > inv_cap():
				return "mail_space_all"
			for ma2: Dictionary in open_m:
				_mail_claim_one(ma2, int(it.get("now", now)))
			return ""
		"mail_take":

			var mt: Variant = mail_by_id(int(it.get("id", -1)))
			if mt == null:
				return "no_mail"
			if int(mt["done"]) != 0:
				return "mail_claimed"
			var t_id: int = int(it.get("item", -1))
			var t_at: = -1

			var t_ix: int = int(it.get("idx", -1))
			if t_ix >= 0 and t_ix < mt["items"].size() and typeof(mt["items"][t_ix]) == TYPE_DICTIONARY and int(mt["items"][t_ix].get("id", -1)) == t_id:
				t_at = t_ix
			for ti in (mt["items"].size() if t_at < 0 else 0):
				if typeof(mt["items"][ti]) == TYPE_DICTIONARY and int(mt["items"][ti].get("id", -2)) == t_id:
					t_at = ti
					break
			if t_at < 0:
				return "no_item"
			if inv.size() + 1 > inv_cap():
				return "inv_full"
			inv.append(mt["items"][t_at])
			mt["items"].remove_at(t_at)
			if mt["items"].is_empty():
				_mail_claim_one(mt, int(it.get("now", now)))
			return ""
		"mail_delete":

			var md: Variant = mail_by_id(int(it.get("id", -1)))
			if md == null:
				return "no_mail"
			if not mail_read(md):
				return "mail_has_items"
			st["mail"].erase(md)
			return ""
		"mail_delete_read":

			var keep: Array = []
			for m3: Dictionary in st["mail"]:
				if not mail_read(m3):
					keep.append(m3)
			if keep.size() == st["mail"].size():
				return "no_mail"
			st["mail"] = keep
			return ""
		"bless_unequip":
			var b_slot: int = int(it.get("slot", -1))
			if bless_at(b_slot) == null:
				return "no_item"
			if inv.size() >= inv_cap():
				return "inv_full"
			inv.append(h["bless"][b_slot])
			h["bless"][b_slot] = null
			recompute()
			return ""
		"unequip":
			var slot: String = str(it.get("slot", ""))
			if not h["equip"].has(slot) or h["equip"][slot] == null:
				return "no_item"
			if inv.size() >= inv_cap():
				return "inv_full"
			inv.append(h["equip"][slot])
			h["equip"].erase(slot)
			recompute()
			return ""
		"sell":
			var idx: = _inv_index(int(it.get("id", -1)))
			if idx < 0:
				return "no_item"
			if inv[idx].get("lock", false):
				return "item_locked"
			if Items.is_res(inv[idx]):
				return _intent_do({"a": "mat_unpack", "id": int(inv[idx]["id"])})
			if Items.is_pouch(inv[idx]):
				return "pouch_no_sell"
			_add_gold(sell_price(inv[idx]), false)
			inv.remove_at(idx)
			return ""
		"sell_ids", "salvage_ids":


			var salv: bool = str(it.get("a", "")) == "salvage_ids"
			var want: Array = it.get("ids", []) if typeof(it.get("ids")) == TYPE_ARRAY else []
			if want.is_empty():
				return "no_item"
			var pick: = {}
			for v: Variant in want:
				pick[int(v)] = true
			if pick.size() != want.size():
				return "unknown"
			var hit: = 0
			for item: Dictionary in inv:
				if not pick.has(int(item["id"])):
					continue
				hit += 1
				if item.get("lock", false):
					return "item_locked"


				if Items.is_res(item) or Items.is_pouch(item):
					return "bless_fixed"
				if salv and Items.is_fixed(item):
					return "bless_fixed"
				if salv and Items.is_kon(item):
					return "kon_fixed"
				if salv and Items.is_blank(item):
					return "divine_unknown" if int(item["rar"]) == Defs.Rarity.DIVINE else "mythic_unknown"
			if hit != pick.size():
				return "no_item"
			var rest: Array = []
			for item: Dictionary in inv:
				if not pick.has(int(item["id"])):
					rest.append(item)
				elif salv:
					_add_mats(salvage_yield(item))
				else:
					_add_gold(sell_price(item), false)
			st["inv"] = rest
			return ""
		"pouch_open_all":


			var po_ids: Array = []
			var po_lists: Array = [inv]
			if str(it.get("name", "")) == "stash":
				po_lists = [st["stash"]]
			for po_list: Array in po_lists:
				for po: Dictionary in po_list:

					if Items.is_uprint(po) or Items.is_uber_key(po):
						continue
					if Items.is_pouch(po) and not po.get("lock", false) and (po_list != st["stash"] or stash_kind(po) == "pouch"):
						po_ids.append(int(po["id"]))
			var po_n: = 0
			var po_ev0: int = events.size()
			for po_id: int in po_ids:
				if _intent_do({"a": "pouch_open", "id": po_id}) == "":
					po_n += 1

			var po_got: = {}
			var po_keep: Array = events.slice(0, po_ev0)
			for k in range(po_ev0, events.size()):
				var pe: Dictionary = events[k]
				if str(pe.get("e", "")) == "pouch_open":
					po_got[str(pe["mat"])] = int(po_got.get(str(pe["mat"]), 0)) + int(pe["n"])
				else:
					po_keep.append(pe)
			events = po_keep
			if po_n > 0:
				events.append({"e": "pouch_sum", "n": po_n, "got": po_got})
			return "" if po_n > 0 else "no_item"
		"sell_trade":

			var stk: String = str(it.get("to", ""))
			var str_r: int = int(it.get("rar", -1))
			if stk != "bless" and stk != "sigil":
				return "unknown"
			if str_r >= Defs.Rarity.DIVINE:
				return "unknown"
			var st_keep: Array = []
			var st_n: = 0
			for item: Dictionary in inv:
				var is_k: bool = Items.is_bless(item) if stk == "bless" else Items.is_sigil(item)
				if is_k and int(item["rar"]) == str_r and not item.get("lock", false) and not Items.is_blank(item) and not Items.is_ultimate(item):
					_add_gold(sell_price(item), false)
					st_n += 1
				else:
					st_keep.append(item)
			if st_n == 0:
				return "no_item"
			st["inv"] = st_keep
			return ""
		"sell_all":


			var max_rar: int = clampi(int(it.get("max_rar", 0)), 0, Defs.BULK_BTN_MAX_RAR)
			var keep: Array = []
			for item: Dictionary in inv:

				if int(item["rar"]) <= max_rar and not item.get("lock", false) and not Items.is_fixed(item) and not Items.is_sigil(item) and not Items.is_res(item) and not Items.is_pouch(item):
					_add_gold(sell_price(item), false)
				else:
					keep.append(item)
			st["inv"] = keep
			return ""
		"sort":


			var sort_list: Array = st["stash"] if str(it.get("to", "")) == "stash" else inv
			sort_list.sort_custom( func(a: Dictionary, b: Dictionary) -> bool:

				var ka: Array = [(100 if Items.is_minion(a) else 99) if Items.is_fixed(a) else Defs.SLOTS.find(str(a["slot"])), - int(a["rar"]), - Items.item_level(a), int(a["id"])]
				var kb: Array = [(100 if Items.is_minion(b) else 99) if Items.is_fixed(b) else Defs.SLOTS.find(str(b["slot"])), - int(b["rar"]), - Items.item_level(b), int(b["id"])]
				for i in ka.size():
					if int(ka[i]) != int(kb[i]):
						return int(ka[i]) < int(kb[i])
				return false)
			return ""
		"lock":

			var id: int = int(it.get("id", -1))
			for list: Array in [inv, st["loot"], st["stash"], h["equip"].values()]:
				for item: Variant in list:
					if item != null and int(item["id"]) == id:
						item["lock"] = not item.get("lock", false)
						return ""
			return "no_item"
		"goto":
			var z: int = int(it.get("zone", 0))
			var d: int = int(it.get("depth", 0))
			var dd: int = int(it.get("diff", difficulty()))
			if not diff_open(dd):
				return "locked"
			if z > cap_zone:
				return "locked"
			if z < 1 or z > Defs.ZONE_COUNT or d < 1 or d > int(unlocked_arr(dd)[z - 1]):
				return "locked"
			if Defs.stage_needs_key(z, d) and keys(dd) < 1:
				return "no_key"
			st["diff"] = dd
			st["zone"] = z
			st["depth"] = d
			st["deaths_row"] = 0
			st["uber"] = ""
			st["endless"] = 0
			if str(st["phase"]) == "dead":
				return ""
			_restart_depth()
			return ""
		"uber":

			var uid: String = str(it.get("id", ""))
			var u_err: String = uber_error(uid)
			if u_err != "":
				return u_err
			var at: Array = UberData.BOSSES[uid]["at"]
			if not is_uber():
				st["ubf"] = [int(st["zone"]), int(st["depth"]), difficulty()]
			st["uber"] = uid
			st["endless"] = 0
			st["diff"] = int(at[2])
			st["zone"] = int(at[0])
			st["depth"] = int(at[1])
			st["deaths_row"] = 0
			st["adv"] = false
			if str(st["phase"]) == "dead":
				return ""


			reset_transient()
			_restart_depth()
			return ""
		"endless":

			if not endless_open():
				return "locked"
			var en: int = int(it.get("n", 0))
			if en <= 0:
				if not is_endless():
					return ""
				var back: Array = st.get("ef", [Defs.ZONE_COUNT, Defs.DEPTHS_PER_ZONE, EndlessData.DIFF])
				st["endless"] = 0
				st["diff"] = clampi(int(back[2]), 0, Defs.DIFFICULTIES.size() - 1)
				st["zone"] = clampi(int(back[0]), 1, Defs.ZONE_COUNT)
				st["depth"] = clampi(int(back[1]), 1, Defs.DEPTHS_PER_ZONE)
			else:
				if en > endless_pick_max():
					return "locked"
				if not is_endless():
					st["ef"] = [int(st["zone"]), int(st["depth"]), difficulty()]
				st["uber"] = ""
				_endless_set(en)
			st["deaths_row"] = 0
			st["adv_hold"] = 0
			st["adv_fail"] = 0
			st.erase("adv_at")
			if str(st["phase"]) == "dead":
				return ""
			reset_transient()
			_restart_depth()
			return ""
		"adv":

			st["adv"] = bool(it.get("on", true))
			st["adv_hold"] = 0
			st["adv_fail"] = 0
			st.erase("adv_at")
			if st["adv"] and not st["auto"]:
				st["auto"] = true
				if str(st["phase"]) == "done":
					st["phase_t"] = Defs.RERUN_TICKS
					lt = int(st["tick"])
			return ""
		"auto":

			st["auto"] = bool(it.get("on", true))
			if not st["auto"]:
				st["adv"] = false
			if str(st["phase"]) == "done":
				st["phase_t"] = Defs.RERUN_TICKS
				lt = int(st["tick"])
			return ""
		"rerun":
			if str(st["phase"]) == "dead":
				return "dead"
			if cur_needs_key() and keys() < 1:
				return "no_key"
			_restart_depth()
			return ""
		"next":
			if is_endless():
				var nn: int = int(st["endless"]) + 1
				if nn > endless_pick_max():
					return "locked"
				_endless_set(nn)
				st["deaths_row"] = 0
				if str(st["phase"]) == "dead":
					return ""
				_restart_depth()
				return ""
			var nz: int = st["zone"]
			var nd: int = int(st["depth"]) + 1
			if nd > Defs.DEPTHS_PER_ZONE:
				nz += 1
				nd = 1
			if nz > Defs.ZONE_COUNT or nd > int(unlocked_arr()[nz - 1]):
				return "locked"
			if Defs.stage_needs_key(nz, nd) and keys() < 1:
				return "no_key"
			st["zone"] = nz
			st["depth"] = nd
			st["deaths_row"] = 0
			if str(st["phase"]) == "dead":
				return ""
			_restart_depth()
			return ""
		"salvage":

			var id: int = int(it.get("id", -1))
			for list: Array in [inv, st["loot"]]:
				for i in list.size():
					if int(list[i]["id"]) == id:
						if list[i].get("lock", false):
							return "item_locked"
						if Items.is_fixed(list[i]):
							return "bless_fixed"
						if Items.is_kon(list[i]):
							return "kon_fixed"
						if Items.is_blank(list[i]):
							return "divine_unknown" if int(list[i]["rar"]) == Defs.Rarity.DIVINE else "mythic_unknown"
						_add_mats(salvage_yield(list[i]))
						list.remove_at(i)
						return ""
			return "no_item"
		"salvagefilter":

			if lfv("f_salvage") < 1:
				return "need_life_salvage"
			st["salv"] = bool(it.get("on", true))
			return ""
		"sellfilter":

			if lfv("f_autosell") < 1:
				return "need_life_autosell"

			if it.has("other"):
				st["sellx"] = false
				return ""

			if it.has("keep_on"):
				st["sellk"]["on"] = bool(it["keep_on"])
				return ""

			if it.has("reset"):
				st["sellf"] = [false, false, false, false]
				st["sellx"] = false
				st["salv"] = false
				st["sellk"] = {"on": true, "il": 0, "stats": [], "tier": ForgeData.TIERS, "up": false, "rules": []}
				st["lf"] = LootFilter.empty()
				return ""

			if it.has("rule_del"):
				var rls: Array = st["sellk"]["rules"]
				var di: int = int(it["rule_del"])
				if di < 0 or di >= rls.size():
					return "unknown"
				rls.remove_at(di)
				return ""
			if it.has("rule_set"):
				var rlz: Array = st["sellk"]["rules"]
				var ri0: int = int(it["rule_set"])
				var rsl: String = str(it.get("rs", ""))
				var rk: String = str(it.get("rk", ""))
				var rt: int = clampi(int(it.get("rt", ForgeData.TIERS)), 0, ForgeData.TIERS)
				var ril: int = clampi(int(it.get("ri", 0)), 0, Defs.SELL_KEEP_IL_MAX)
				if rsl != "" and not (rsl in Defs.SLOTS) and not (rsl.begins_with("w:") and rsl.substr(2) in Defs.WEAPON_TYPES):
					return "unknown"
				if rk != "" and not (rk in sell_keep_keys()):
					return "unknown"
				if rsl == "" and rk == "" and ril <= 0:
					return "sell_rule_empty"
				var rule: = [rsl, rk, rt, ril]
				if ri0 < 0:
					if rlz.size() >= Defs.SELL_KEEP_RULES_MAX:
						return "sell_keep_max"
					rlz.append(rule)
				elif ri0 < rlz.size():
					rlz[ri0] = rule
				else:
					return "unknown"
				return ""

			if it.has("keep_up"):
				st["sellk"]["up"] = bool(it["keep_up"])
				return ""
			if it.has("keep_il"):
				st["sellk"]["il"] = clampi(int(it["keep_il"]), 0, Defs.SELL_KEEP_IL_MAX)
				return ""
			if it.has("keep_tier"):
				st["sellk"]["tier"] = clampi(int(it["keep_tier"]), 0, ForgeData.TIERS)
				return ""
			if it.has("keep_clear"):
				st["sellk"]["stats"] = []
				return ""
			if it.has("keep_stat"):
				var ksk: String = str(it["keep_stat"])
				if not (ksk in sell_keep_keys()):
					return "unknown"
				var ks: Array = st["sellk"]["stats"]
				if bool(it.get("on", true)):
					if ksk in ks:
						return ""
					if ks.size() >= Defs.SELL_KEEP_STATS_MAX:
						return "sell_keep_max"
					ks.append(ksk)
				else:
					ks.erase(ksk)
				return ""

			var rar: int = int(it.get("rar", -1))
			if rar < 0 or rar > Defs.Rarity.LEGENDARY:
				return "unknown"
			st["sellf"][rar] = bool(it.get("on", true))
			return ""
		"take":
			var id: int = int(it.get("id", -1))
			var loot: Array = st["loot"]
			for i in loot.size():
				if int(loot[i]["id"]) == id:
					if inv.size() >= inv_cap():
						return "inv_full"
					inv.append(loot[i])
					loot.remove_at(i)
					return ""
			return "no_item"
		"take_all":
			var loot: Array = st["loot"]
			while not loot.is_empty() and inv.size() < inv_cap():
				inv.append(loot.pop_front())
			return "" if loot.is_empty() else "inv_full"
		"loot_sell":
			var id: int = int(it.get("id", -1))
			var loot: Array = st["loot"]
			for i in loot.size():
				if int(loot[i]["id"]) == id:
					if loot[i].get("lock", false):
						return "item_locked"
					_add_gold(sell_price(loot[i]), false)
					loot.remove_at(i)
					return ""
			return "no_item"
		"loot_sell_all":

			var keep: Array = []
			for item: Dictionary in st["loot"]:
				if int(item["rar"]) > Defs.BULK_SELL_MAX_RAR or item.get("lock", false) or Items.is_fixed(item) or Items.tradable(item):
					keep.append(item)
				else:
					_add_gold(sell_price(item), false)
			st["loot"] = keep
			return ""
		"loot_salvage_all":

			var keep_s: Array = []
			var ns: = 0
			for item: Dictionary in st["loot"]:
				if int(item["rar"]) > Defs.BULK_SELL_MAX_RAR or item.get("lock", false) or Items.is_fixed(item) or Items.tradable(item)\
				or Items.is_kon(item) or not (str(item.get("slot", "")) in Defs.SLOTS) or not Items.bulk_ok(item):
					keep_s.append(item)
				else:
					_add_mats(salvage_yield(item))
					ns += 1
			st["loot"] = keep_s
			return "" if ns > 0 else "no_item"
		"life":
			var id: String = str(it.get("id", ""))
			var err: = life_error(id)
			if err != "":
				return err
			h["gold"] = int(h["gold"]) - Defs.life_cost(id)
			st["life"][id] = life_level(id) + 1
			recompute()
			return ""
		"slot":
			return "removed"
		"mat_pack":


			var pk: String = str(it.get("gem", ""))
			var pn: int = int(it.get("n", 0))
			if not (pk in Defs.ALL_MATS) or pk == "keys" or pk in Defs.BOUND_MATS:
				return "unknown"
			if pn < 1 or mat(pk) < pn:
				return "no_mats"
			if inv.size() >= inv_cap():
				return "inv_full"
			_add_mats({pk: - pn})
			inv.append(_new_item(Items.make_res(pk, pn)))
			return ""
		"mat_unpack":
			var ux: = _inv_index(int(it.get("id", -1)))
			if ux < 0 or not Items.is_res(inv[ux]) or str(inv[ux].get("res", "")) != "mat":
				return "no_item"
			_add_mats({str(inv[ux]["rid"]): maxi(1, int(inv[ux].get("n", 1)))})
			inv.remove_at(ux)
			return ""
		"stone_put":

			var sbag: Array = stone_bag()
			var sidx: = _sbag_index(int(it.get("id", -1)))
			if sidx < 0:
				return "no_item"
			var stone: Dictionary = sbag[sidx]
			var sslot: int = int(it.get("slot", -1))
			var spick: int = int(it.get("pick", -1))
			var serr: String = stone_put_error(stone, sslot, spick)
			if serr != "":
				return serr
			var place: Dictionary = gems()[sslot]
			sbag.remove_at(sidx)
			var old_stone: Variant = place["g"] if spick < 0 else place["s"][spick]
			if old_stone != null:
				sbag.insert(sidx, old_stone)
			if spick < 0:
				place["g"] = stone

				for j in Defs.STONE_SOCKETS:
					var old_sup: Variant = place["s"][j]
					if old_sup != null and not support_fits(str(old_sup["sg"]), str(stone["sg"])):
						sbag.append(old_sup)
						place["s"][j] = null
			else:
				place["s"][spick] = stone
			recompute()
			return ""
		"stone_get":

			var gid: String = str(it.get("id", ""))
			var gerr: String = stone_get_error(gid)
			if gerr == "stone_owned" and it.has("slot"):


				var ob: Variant = best_in_bag(gid)
				if ob != null:
					return _intent_do({"a": "stone_put", "id": int(ob["id"]), "slot": int(it.get("slot", -1)), "pick": int(it.get("pick", -1))})
			if gerr != "":
				return gerr
			var got: Dictionary = _new_item(Items.make_stone(gid))
			got["bd"] = true
			if it.has("slot"):
				var perr: String = stone_put_error(got, int(it.get("slot", -1)), int(it.get("pick", -1)))
				if perr != "":
					return perr
			stone_bag().append(got)
			if it.has("slot"):
				return _intent_do({"a": "stone_put", "id": int(got["id"]), "slot": int(it.get("slot", -1)), "pick": int(it.get("pick", -1))})
			return ""
		"stone_del":

			var didx: = _sbag_index(int(it.get("id", -1)))
			if didx < 0:
				return "no_item"
			if stone_bag()[didx].get("lock", false):
				return "item_locked"
			if not Items.is_support(stone_bag()[didx]):
				return "stone_keep"
			stone_bag().remove_at(didx)
			return ""
		"stone_lock":
			var lidx: = _sbag_index(int(it.get("id", -1)))
			if lidx < 0:
				return "no_item"
			var lst: Dictionary = stone_bag()[lidx]
			lst["lock"] = not bool(lst.get("lock", false))
			return ""
		"stone_redeem":


			var r_list: Array = inv
			var ridx: = _inv_index(int(it.get("id", -1)))
			for r_other: Array in [st["loot"], st["stash"]]:
				if ridx >= 0:
					break
				for ri in r_other.size():
					if int(r_other[ri].get("id", -1)) == int(it.get("id", -1)):
						r_list = r_other
						ridx = ri
			if ridx < 0:
				return "no_item"
			if not Items.is_stone(r_list[ridx]):
				return "stone_not"
			if Items.is_support(r_list[ridx]) and support_owned(str(r_list[ridx]["sg"])):
				return "stone_have_sup"
			if stone_bag().size() >= Defs.STONE_BAG:
				return "stone_bag_full"
			var red: Dictionary = r_list[ridx]
			r_list.remove_at(ridx)
			red["bd"] = true
			red["lock"] = true
			stone_bag().append(red)
			if not Items.is_support(red):
				_merge_skill_stones()
			events.append({"e": "redeem", "id": str(red["sg"])})
			return ""
		"stone_take":
			var tslot: int = int(it.get("slot", -1))
			var tpick: int = int(it.get("pick", -1))
			if tslot < 0 or tslot >= Defs.ABILITY_SLOTS or tpick < -1 or tpick >= Defs.STONE_SOCKETS:
				return "unknown"
			var tplace: Dictionary = gems()[tslot]
			var took: Variant = tplace["g"] if tpick < 0 else tplace["s"][tpick]
			if took == null:
				return "no_item"
			if tpick < 0 and Defs.SLOT_KINDS[tslot] == "basic":
				return "stone_main"
			if stone_bag().size() >= Defs.STONE_BAG:
				return "stone_bag_full"
			stone_bag().append(took)
			if tpick < 0:
				tplace["g"] = null
			else:
				tplace["s"][tpick] = null
			recompute()
			return ""
		"aura_set":

			var aslot: int = int(it.get("slot", -1))
			var aid: String = str(it.get("id", ""))
			var aerr: String = aura_set_error(aslot, aid)
			if aerr != "":
				return aerr
			var aa: Array = aura_slots()
			if aid != "":
				for j in aa.size():
					if j != aslot and str(aa[j]) == aid:
						aa[j] = aa[aslot]
			aa[aslot] = aid
			_aura_sync()
			return ""
		"stone_move":

			var mfrom: int = int(it.get("slot", -1))
			var mto: int = int(it.get("idx", -1))
			if mfrom < 0 or mto < 0 or mfrom >= Defs.ABILITY_SLOTS or mto >= Defs.ABILITY_SLOTS or mfrom == mto:
				return "unknown"
			if Defs.SLOT_KINDS[mfrom] != Defs.SLOT_KINDS[mto]:
				return "stone_kind"


			if not slot_open(mfrom) or not slot_open(mto):
				return "stone_slot_locked"
			var gg: Array = gems()
			var tmp: Dictionary = gg[mfrom]
			gg[mfrom] = gg[mto]
			gg[mto] = tmp
			recompute()
			return ""
		"skill":
			var id: String = str(it.get("id", ""))
			var err: = skill_error(id)
			if err == "replace":

				var old: String = talent_capstone(str(Defs.TALENTS[id]["cap"]))
				h["gold"] = int(h["gold"]) - talent_refund_cost()
				h["sk"].erase(old)
				h["sk"][id] = 1
				recompute()
				return ""
			if err != "":
				return err
			h["sk"][id] = skill_rank(id) + 1
			recompute()
			return ""
		"unskill":

			var id: String = str(it.get("id", ""))
			if not Defs.TALENTS.has(id):
				return "unknown"
			var err: = refund_error(id)
			if err != "":
				return err
			h["gold"] = int(h["gold"]) - talent_refund_cost()
			if skill_rank(id) <= 1:
				h["sk"].erase(id)
			else:
				h["sk"][id] = skill_rank(id) - 1
			recompute()
			return ""
		"paragon":

			var key: String = str(it.get("id", ""))
			var n: int = maxi(1, int(it.get("n", 1)))
			if Defs.PARAGON.has(key):
				n = mini(n, paragon_points_free())
				var cap: int = Defs.PARAGON[key]["max"]
				if cap > 0:
					n = mini(n, cap - paragon_rank(key))
				if n < 1:
					return "max_level" if cap > 0 and paragon_rank(key) >= cap else "no_points"
			var err: = paragon_error(key, n)
			if err != "":
				return err
			h["pg"][key] = paragon_rank(key) + n
			recompute()
			return ""
		"paragon_reset":
			if paragon_points_spent() == 0:
				return "no_points"
			h["pg"] = {}
			recompute()
			return ""
		"respec":
			if skill_points_spent() == 0:
				return "no_points"
			var cost: int = Defs.talent_reset_cost(skill_points_spent())
			if int(h["gold"]) < cost:
				return "no_gold"
			h["gold"] = int(h["gold"]) - cost
			h["sk"] = {}
			_enforce_star_slots()
			recompute()
			return ""
		"stash_name":
			var pg: int = int(it.get("page", -1))
			if pg < 0 or pg >= stash_cap() / Defs.STASH_PAGE:
				return "bad_page"
			var nm: String = clean_stash_name(str(it.get("name", "")))
			var names: Array = st.get("stash_names", [])
			while names.size() <= pg:
				names.append("")
			names[pg] = nm
			st["stash_names"] = names
			return ""
		"stash":
			var idx: = _inv_index(int(it.get("id", -1)))
			if idx < 0:
				return "no_item"

			var s_item: Dictionary = inv[idx]
			var pk: String = stash_pocket_of(s_item)
			var want_pocket: bool = str(it.get("to", "")) == "pocket"
			if want_pocket:
				if pk == "":
					return "charm_locked" if Items.is_bless(s_item) else "no_item"
				if not _pocket_room(pk):
					return "charm_stash_full" if pk == "charm" else ("pouch_stash_full" if pk == "pouch" else "sigil_stash_full")
				s_item.erase("sw")
			elif stash_gear_n() < stash_cap():

				_stash_to_page(s_item, _pin_stash_pages(), int(it.get("page", -1)))
			elif _pocket_room(pk):
				s_item.erase("sw")
			elif pk != "":
				return "charm_stash_full" if pk == "charm" else ("pouch_stash_full" if pk == "pouch" else "sigil_stash_full")
			else:
				return "stash_full"
			st["stash"].append(s_item)
			inv.remove_at(idx)
			return ""
		"stash_move":

			var mid: int = int(it.get("id", -1))
			var mpg: int = int(it.get("page", -1))
			if mpg < 0 or mpg >= stash_cap() / Defs.STASH_PAGE:
				return "bad_page"
			var lay2: Array = _pin_stash_pages()
			for sit: Dictionary in st["stash"]:
				if int(sit["id"]) != mid:
					continue
				var from_pocket: bool = stash_kind(sit) != "gear"
				if not from_pocket and int(sit.get("sp", -1)) == mpg:
					return ""
				if lay2[mpg].size() >= Defs.STASH_PAGE:
					return "stash_page_full"
				if from_pocket:

					if stash_gear_n() >= stash_cap():
						return "stash_full"
					sit["sw"] = "g"
					sit.erase("nw")
				sit["sp"] = mpg
				return ""
			return "no_item"
		"unstash":
			var id: int = int(it.get("id", -1))
			var stash: Array = st["stash"]
			for i in stash.size():
				if int(stash[i]["id"]) == id:
					if inv.size() >= inv_cap():
						return "inv_full"
					stash[i].erase("sw")
					stash[i].erase("nw")
					inv.append(stash[i])
					stash.remove_at(i)
					return ""
			return "no_item"
		"stash_all":


			var stay: Array = []
			var left: = false
			var lay3: Array = _pin_stash_pages()
			for item: Dictionary in inv:
				if item.get("lock", false):
					stay.append(item)
				elif _pocket_room(stash_pocket_of(item)):

					item.erase("sw")
					st["stash"].append(item)
				elif stash_gear_n() < stash_cap():
					_stash_to_page(item, lay3, int(it.get("page", -1)))
					st["stash"].append(item)
				else:
					stay.append(item)
					left = true
			st["inv"] = stay
			return "stash_full" if left else ""
		"forge":

			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var f_found: Variant = _intent_item(it)
			if f_found == null:
				return "no_item"
			var f_item: Dictionary = f_found
			var op: String = str(it.get("gem", ""))
			if not (op in ForgeData.CRAFT_OPS):
				return "unknown"
			var f_key: String = str(it.get("to", ""))
			var f_err: String = Items.craft_error(f_item, op, f_key, str(h["cls"]))
			if f_err != "":
				return f_err
			var f_cost: Dictionary = ForgeData.craft_cost(f_item, op)
			if not has_mats(f_cost):
				return ForgeData.missing_error(f_cost, mat)
			for fm: String in f_cost:
				st["mats"][fm] = mat(fm) - int(f_cost[fm])
			last_forge = Items.craft(_act_rng(it), f_item, op, f_key, str(h["cls"]))
			recompute()
			return ""
		"cube_up", "cube_roll":



			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var c_op: String = "up" if str(it["a"]) == "cube_up" else "roll"
			var c_lv: int = cube_level()
			var c_stage: int = c_lv + 1 if c_op == "up" else c_lv
			if it.has("n") and int(it["n"]) != c_stage:
				return "cube_changed"
			var c_err: String = cube_error(c_op)
			if c_err != "":
				return c_err
			var c_cost: Dictionary = CubeData.cost(c_stage)
			for ck: String in c_cost:
				if ck == "gold":
					h["gold"] = int(h["gold"]) - int(c_cost["gold"])
				else:
					st["mats"][ck] = mat(ck) - int(c_cost[ck])
			var c_list: Array = cube()["s"]
			var c_before: Dictionary = c_list[c_stage - 1] if c_op == "roll" else {}
			var c_new: Dictionary = _cube_roll(_act_rng(it), c_stage, c_before)
			if c_op == "up":
				c_list.append(c_new)
				cube()["lv"] = c_list.size()
			else:
				c_list[c_stage - 1] = c_new
			cube()["c"] = int(cube().get("c", 0)) + 1
			events.append({"e": "cube", "op": c_op, "n": c_stage, "r": c_new.duplicate()})
			recompute()
			return ""
		"cube_reset":


			if it.has("n") and int(it["n"]) != cube_level():
				return "cube_changed"
			var r_err: String = cube_error("reset")
			if r_err != "":
				return r_err
			var r_mat: String = CubeData.reset_mat(cube_ult())
			st["mats"][r_mat] = mat(r_mat) - CubeData.reset_n(cube_ult())
			var r_lv: int = cube_level()

			cube()["s"] = (cube()["s"] as Array).slice(0, CubeData.STAGES) if cube_ult() else []
			cube()["lv"] = (cube()["s"] as Array).size()
			cube()["c"] = int(cube().get("c", 0)) + 1
			events.append({"e": "cube", "op": "reset", "n": r_lv, "r": {}})
			recompute()
			return ""
		"cube_ult":

			if it.has("n") and int(it["n"]) != cube_level():
				return "cube_changed"
			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var u_err: String = cube_error("ult")
			if u_err != "":
				return u_err
			st["mats"][CubeData.ULT_MAT] = mat(CubeData.ULT_MAT) - CubeData.ULT_UP_CUBES
			h["gold"] = int(h["gold"]) - CubeData.ULT_UP_GOLD
			cube()["u"] = true

			var u_new: Dictionary = _cube_roll(_act_rng(it), CubeData.STAGES + 1, {})
			cube()["s"].append(u_new)
			cube()["lv"] = (cube()["s"] as Array).size()
			cube()["c"] = int(cube().get("c", 0)) + 1
			events.append({"e": "cube", "op": "ult", "n": cube_level(), "r": u_new.duplicate()})
			recompute()
			return ""
		"quench":
			return "removed"
		"star_slot":

			return set_star_slot(int(it.get("idx", -1)), str(it.get("to", "")))
		"trait":
			return "removed"
		"asc":

			return set_asc(str(it.get("to", "")))
		"asc_node":

			return set_asc_node(str(it.get("id", "")), bool(it.get("on", true)))
		"upgrade":

			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var u_item: Variant = _intent_item(it)
			if u_item == null:
				return "no_item"
			var u_err: String = Items.upgrade_error(u_item)
			if u_err != "":
				return u_err
			var u_cost: int = Items.upgrade_cost(u_item)
			if mat(ForgeData.FLAME_TAZ) < u_cost:
				return "no_flame"
			st["mats"][ForgeData.FLAME_TAZ] = mat(ForgeData.FLAME_TAZ) - u_cost
			var u_ok: bool = _act_rng(it).range_i(1, 100) <= Items.upgrade_chance(u_item)
			if u_ok:
				u_item["up"] = int(u_item.get("up", 0)) + 1
			u_item["fn"] = int(u_item.get("fn", 0)) + 1
			last_upgrade = {"id": int(u_item["id"]), "ok": u_ok, "up": int(u_item.get("up", 0))}
			st["stats"]["upg_try"] = int(st["stats"].get("upg_try", 0)) + 1
			recompute()
			events.append({"e": "upgraded", "id": int(u_item["id"]), "ok": u_ok, "up": int(u_item.get("up", 0))})
			return ""
		"upgrade_old":

			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var item: Dictionary = {}
			if it.has("id"):
				var found: Variant = find_item(int(it["id"]))
				if found == null:
					return "no_item"
				item = found
			else:
				var slot: String = str(it.get("slot", ""))
				if not h["equip"].has(slot) or h["equip"][slot] == null:
					return "no_item"
				item = h["equip"][slot]
			if Items.is_fixed(item):
				return "bless_fixed"
			if Items.is_kon(item):
				return "kon_fixed"
			if Items.is_blank(item):
				return "divine_unknown" if int(item["rar"]) == Defs.Rarity.DIVINE else "mythic_unknown"
			if Items.corrupted(item):
				return "corrupted"
			if int(item.get("up", 0)) >= Defs.MAX_UPGRADE:
				return "max_level"
			var cost: int = upgrade_cost(item)
			if int(h["gold"]) < cost:
				return "no_gold"
			var need: Dictionary = upgrade_mats(item)
			if not has_mats(need):
				return "no_mats"
			h["gold"] = int(h["gold"]) - cost
			for id: String in need:
				st["mats"][id] = mat(id) - int(need[id])

			if _act_rng(it).range_i(1, 1000) > upgrade_chance(item):
				if lfv("f_refund") > 0:
					h["gold"] = int(h["gold"]) + cost / 2
				return "upgrade_failed"
			item["up"] = int(item.get("up", 0)) + 1
			recompute()
			return ""
		"reforge":
			return "removed"
		"reforge_old":

			if rare_mode == "client" and not it.has("roll"):
				return "need_roll"
			var r_item: Dictionary = {}
			if it.has("id"):
				var r_found: Variant = find_item(int(it["id"]))
				if r_found == null:
					return "no_item"
				r_item = r_found
			else:
				var r_slot: String = str(it.get("slot", ""))
				if not h["equip"].has(r_slot) or h["equip"][r_slot] == null:
					return "no_item"
				r_item = h["equip"][r_slot]
			var r_key: String = str(it.get("to", ""))
			var r_err: String = Items.reforge_error(r_item, r_key, str(h["cls"]))
			if r_err != "":
				return r_err
			var r_cost: int = reforge_cost(r_item)
			if int(h["gold"]) < r_cost:
				return "no_gold"
			var r_need: Dictionary = Defs.reforge_mats(r_item)
			if not has_mats(r_need):
				return "no_mats"
			h["gold"] = int(h["gold"]) - r_cost
			for id: String in r_need:
				st["mats"][id] = mat(id) - int(r_need[id])
			Items.reforge(_act_rng(it), r_item, r_key, str(h["cls"]))
			recompute()
			return ""
		"salvage_all":

			var max_rar: int = clampi(int(it.get("max_rar", 0)), 0, Defs.BULK_BTN_MAX_RAR)
			var keep: Array = []
			var n: = 0
			for item: Dictionary in inv:

				if int(item["rar"]) <= max_rar and not item.get("lock", false) and not Items.is_fixed(item) and not Items.is_kon(item) and not Items.is_sigil(item) and not Items.is_res(item) and not Items.is_pouch(item):
					_add_mats(salvage_yield(item))
					n += 1
				else:
					keep.append(item)
			st["inv"] = keep
			return "" if n > 0 else "no_item"
		"potion_at":

			st["pot_at"] = clampi(int(it.get("pct", Defs.POTION_AT_DEFAULT)), 0, 95)
			return ""
		"potion_use":
			if int(st["potions"]) < 1:
				return "no_potion"
			if int(st["pot_cd"]) > 0 or int(h["hp"]) <= 0:
				return "not_ready"
			_use_potion()
			return ""
		"potion_up":
			var err: = potion_up_error()
			if err != "":
				return err
			st["pot_tier"] = int(st["pot_tier"]) + 1
			var p_need: Dictionary = potion_herbs(int(st["pot_tier"]))
			for pm: String in p_need:
				st["mats"][pm] = mat(pm) - int(p_need[pm])
			return ""
		"skin":

			var sk: String = str(it.get("id", ""))
			if sk == "default":
				sk = ""
			if not (sk == "" or Profile.skin_exists(str(h["cls"]), sk)):
				return "unknown"
			if not Profile.skin_owned(st["skins"], str(h["cls"]), sk):
				return "skin_locked"
			if str(h.get("skin", "")) == sk:
				return "same"
			h["skin"] = sk
			events.append({"e": "skin", "id": sk})
			return ""
		"taz_up":


			var tn: int = int(it.get("n", 1))
			if tn < 1 or tn > 100000:
				return "unknown"
			var tpay: String = "gold" if str(it.get("pay", "")) == "gold" else "taz"
			var terr: String = taz_up_error(tn, tpay)
			if terr != "":
				return terr
			if tpay == "gold":
				st["hero"]["gold"] = int(st["hero"]["gold"]) - tn * Defs.TAZ_GOLD
				st["stats"]["taz_gold"] = int(st["stats"].get("taz_gold", 0)) + tn * Defs.TAZ_GOLD
			else:
				st["mats"]["small_taz"] = mat("small_taz") - tn * Defs.TAZ_RATE
			st["mats"]["dawnflame"] = mat("dawnflame") + tn
			events.append({"e": "taz_up", "n": tn})
			return ""
		"brew":

			var eid: String = str(it.get("id", ""))
			var bdur: int = int(it.get("dur", 0))
			var b_err: = brew_error(eid, bdur)
			if b_err != "":
				return b_err
			var b_need: Dictionary = Defs.elixir_mats(eid, bdur)
			for mid: String in b_need:
				st["mats"][mid] = mat(mid) - int(b_need[mid])
			st["elixir"] = {"id": eid, "t": int(st["tick"]) + Defs.elixir_ticks(bdur), "d": Defs.elixir_ticks(bdur)}
			recompute()
			events.append({"e": "elixir", "id": eid, "on": true, "why": "brew", "h": int(Defs.ELIXIR_DURS[bdur][0])})
			return ""
		"offline":

			var res: Dictionary = offline_reward(maxi(0, int(it.get("secs", 0))))
			if res.is_empty():
				return "no_offline"
			st["last_off"] = res
			return ""
		"dev":
			if not dev_enabled:
				return "unknown"
			return _dev(it)
	return "unknown"



func find_item(id: int) -> Variant:
	for item: Variant in st["hero"]["equip"].values():
		if item != null and int(item["id"]) == id:
			return item
	for item: Dictionary in st["inv"]:
		if int(item["id"]) == id:
			return item
	return null





const KIT_SLOTS: Array[String] = ["weapon", "helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring"]

func _dev_kit() -> String:
	var h: Dictionary = st["hero"]
	_dev({"c": "level", "n": Defs.MAX_LEVEL})
	_dev({"c": "unlock"})
	_dev({"c": "gold", "n": 10000000})
	for id: String in Defs.ALL_MATS:
		var want: int = 50 if id in Defs.TOOLS else 20000
		if id != "keys":
			st["mats"][id] = maxi(mat(id), want)
	var made: Array = []
	var cls: String = str(h["cls"])

	for slot: String in KIT_SLOTS + ["ring"]:
		var spec: = {"c": "item", "rar": Defs.Rarity.RARE, "sh": true, "il": 1100, "lvl": Defs.MAX_LEVEL, "slot": slot}
		if slot == "helm":
			spec["ga"] = 2
		made.append(_kit_item(spec))
	for k_it: Variant in made:
		if k_it != null:
			_kit_t1(k_it, 2)

	for k_il: int in [60, 330, 620, 880, 1300]:
		_kit_item({"c": "item", "rar": Defs.Rarity.RARE, "il": k_il, "lvl": Defs.MAX_LEVEL, "slot": "gloves"})

	var k_bnd: Variant = _kit_item({"c": "item", "rar": Defs.Rarity.RARE, "il": 1000, "lvl": Defs.MAX_LEVEL, "slot": "chest"})
	if k_bnd != null:
		var k_sid: String = Items.roll_sigil(rng, Defs.Rarity.MYTHIC, "", "chest")
		if k_sid != "":
			Items.bind_sigil(k_bnd, k_sid)

	_dev_sigils({})
	recompute()
	h["hp"] = hs["max_hp"]
	return ""



func _dev_sigils(it: Dictionary) -> String:
	var made: = 0
	var room: = true
	if it.has("n"):

		var n_t: int = int(it.get("t", Defs.Rarity.LEGENDARY))
		for i in clampi(int(it["n"]), 1, 500):
			var n_sid: String = Items.roll_sigil(rng, n_t)
			if n_sid == "":
				break
			var n_sg: Dictionary = Items.make_sigil(n_sid)
			n_sg["id"] = int(st["next_id"])
			if _stash_put(n_sg):
				pass
			elif st["inv"].size() < inv_cap():
				st["inv"].append(n_sg)
			else:
				room = false
				break
			st["next_id"] = int(st["next_id"]) + 1
			made += 1
		return "inv_full" if made == 0 and not room else ""
	for slot: String in KIT_SLOTS:
		if it.has("slot") and str(it["slot"]) != slot:
			continue
		for t: int in [Defs.Rarity.LEGENDARY, Defs.Rarity.MYTHIC, Defs.Rarity.DIVINE]:
			if it.has("t") and int(it["t"]) != t:
				continue
			var sid: String = Items.roll_sigil(rng, t, "", slot)
			if sid == "":
				continue
			var sg: Dictionary = Items.make_sigil(sid)
			sg["id"] = int(st["next_id"])
			if _stash_put(sg):
				pass
			elif st["inv"].size() < inv_cap():
				st["inv"].append(sg)
			else:
				room = false
				continue
			st["next_id"] = int(st["next_id"]) + 1
			made += 1
	if made == 0 and not room:
		return "inv_full"
	return ""


func _kit_item(spec: Dictionary) -> Variant:
	var before: int = st["inv"].size()
	_dev(spec)
	return st["inv"][-1] if st["inv"].size() > before else null


func _kit_t1(item: Dictionary, n: int) -> void :
	if not item.has("tr"):
		item["tr"] = {}
	var done: = 0
	for k: String in item.get("affixes", []):
		if done >= n:
			break
		if k == "potions" or Items.is_greater(item, k) or not item["stats"].has(k):
			continue
		var t: int = ForgeData.tier(item, k)
		if t < 1:
			continue
		item["tr"][k] = 1
		item["stats"][k] = Items.value_at(Items.pool_key(k), int(item["ilvl"]), int(item["rar"]), ForgeData.roll_spread(rng, 1), int(item.get("q", 0)), int(item.get("ix", 0)))
		done += 1


func _dev(it: Dictionary) -> String:
	var h: Dictionary = st["hero"]
	match str(it.get("c", "")):
		"bestiary":

			var n: int = int(it.get("n", 0))
			st["best"] = {}
			if n != 0:
				for t: String in Defs.MOBS:
					var k: int = maxi(1, best_need(t)) if n < 0 else n
					st["best"][t] = k
			recompute()
		"level":
			h["lvl"] = clampi(int(it.get("n", Defs.MAX_LEVEL)), 1, Defs.MAX_LEVEL)
			h["xp"] = 0
			_check_gates()
			if int(h["lvl"]) < Defs.MAX_LEVEL:
				h["plvl"] = 0
				h["pxp"] = 0
				h["pg"] = {}

			if skill_points_free() < 0:
				h["sk"] = {}
			_auto_slot()
			recompute()
			h["hp"] = hs["max_hp"]
		"xp":
			_gain_xp(maxi(0, int(it.get("n", 0))))
		"paragon":
			h["lvl"] = Defs.MAX_LEVEL
			h["xp"] = 0
			h["plvl"] = clampi(int(it.get("n", 0)), 0, 100000)
			h["pxp"] = 0
			if paragon_points_free() < 0:
				h["pg"] = {}
			_auto_slot()
			recompute()
		"gold":
			h["gold"] = maxi(0, int(h["gold"]) + int(it.get("n", 0)))
		"setgold":
			h["gold"] = maxi(0, int(it.get("n", 0)))
		"stars":

			if typeof(st.get("shop")) != TYPE_DICTIONARY:
				st["shop"] = ShopData.empty()
			st["shop"]["stars"] = clampi(int(st["shop"].get("stars", 0)) + int(it.get("n", 0)), 0, ShopData.STARS_MAX)
		"mats":
			for id: String in Defs.ALL_MATS:
				st["mats"][id] = maxi(0, mat(id) + int(it.get("n", 0)))
		"petstones":

			st["mats"][Defs.PET_STONE] = maxi(0, mat(Defs.PET_STONE) + int(it.get("n", 0)))
		"petpity":
			st["pet_pity"] = maxi(0, int(it.get("n", 0)))
		"keys":
			for d in st["keys"].size():
				st["keys"][d] = maxi(0, int(st["keys"][d]) + int(it.get("n", 0)))
		"shards", "corrupt":
			return "removed"
		"potions":
			st["potions"] = clampi(int(it.get("n", max_potions())), 0, max_potions())
			st["pot_cd"] = 0
		"potion_tier":
			st["pot_tier"] = clampi(int(it.get("n", 0)), 0, Defs.POTIONS.size() - 1)
		"item":


			var n: int = clampi(int(it.get("n", 1)), 1, 40)
			var made: = 0
			for i in n:
				if st["inv"].size() >= inv_cap():
					break
				var lvl: int = clampi(int(it.get("lvl", h["lvl"])), 1, Defs.MAX_LEVEL)
				var cls: String = str(it.get("cls", h["cls"]))
				if not Defs.CLASSES.has(cls):
					cls = str(h["cls"])
				var item: Dictionary = Items.generate(rng, lvl, clampi(int(it.get("rar", 2)), 0, Defs.Rarity.DIVINE), str(h["cls"]), str(it.get("slot", "")), cls, 
					10000 if it.get("ancient", false) else 0, 10000, 0, int(it.get("il", 0)), str(it.get("uq", "")))
				if Items.BLANK_KIND.has(int(item["rar"])) and (Items.is_divine(item) or not it.has("uq")):
					item = Items.make_blank(int(item["rar"]), Items.blank_key(item))
					if bool(it.get("res", false)):

						item = Items.research_blank(rng, item, str(h["cls"]))
						if Items.is_divine(item):
							var d_pool: Array = Items.divine_pool(item)
							if not d_pool.is_empty():
								item["dv"] = str(d_pool[rng.range_i(0, d_pool.size() - 1)])
				item["id"] = int(st["next_id"])
				st["next_id"] = int(st["next_id"]) + 1
				if bool(it.get("sh", false)) and Defs.ITEM_POOLS.has(str(item["slot"]).trim_suffix("2")):
					item["sh"] = true

				if _old_gear(item):
					var o_rar: int = int(item["rar"])
					_old_to_rare(item)
					if Items.bound_sigil(item) == "":
						var o_slot: String = str(item["slot"]).trim_suffix("2")
						var o_sid: String = Items.roll_sigil(rng, mini(o_rar, Defs.Rarity.DIVINE), str(h["cls"]), o_slot)
						if o_sid != "" and Items.sigil_error(item, o_sid, str(h["cls"])) == "":
							Items.bind_sigil(item, o_sid)
					if it.has("ga"):
						item["sh"] = true
				if it.has("ga"):
					var ga_want: int = clampi(int(it["ga"]), 0, ForgeData.SHINY_T0_MAX if ForgeData.is_shiny(item) else int(Defs.GREATER_MAX[int(item["rar"])]))
					for gkey: String in Items.primary_keys(item):
						if Items.greater_count(item) < ga_want:
							Items.make_greater(item, gkey)
				if int(it.get("up", 0)) > 0:
					item["up"] = clampi(int(it["up"]), 0, Defs.MAX_UPGRADE)
				st["inv"].append(item)
				made += 1
			if made == 0:
				return "inv_full"
		"gems":

			var gn: int = maxi(1, int(it.get("n", 10)))
			var gid: String = str(it.get("id", ""))
			if gid != "" and not GemData.GEMS.has(gid):
				return "unknown"
			for one: String in GemData.GEMS:
				if gid == "" or gid == one:
					_add_gem(one, gn)
		"sockets":

			for worn: Variant in h["equip"].values():
				if worn != null and Items.socket_error(worn) != "socket_level" and not worn.get("aby", false):
					var have: Array = Items.sockets(worn).duplicate()
					while have.size() < Items.max_sockets(worn):
						have.append("")
					if not have.is_empty():
						worn["soc"] = have
		"minion":

			var want: String = str(it.get("id", ""))
			if want == "all":
				for mid: String in MinionData.ORDER:
					_unlock_minion(mid)
			elif MinionData.MINIONS.has(want):
				if bool(it.get("item", false)):

					if st["inv"].size() >= inv_cap():
						return "inv_full"
					st["inv"].append(_new_item(Items.make_minion(want)))
				else:
					_unlock_minion(want)
			else:
				return "unknown"
		"abyssal":
			if st["inv"].size() >= inv_cap():
				return "inv_full"
			var acls: String = str(it.get("cls", h["cls"]))
			var aby: Dictionary = Items.generate_abyssal(rng2, str(h["cls"]), str(it.get("slot", "")), acls if Defs.CLASSES.has(acls) else str(h["cls"]))
			_old_to_rare(aby)
			aby["id"] = int(st["next_id"])
			st["next_id"] = int(st["next_id"]) + 1
			st["inv"].append(aby)
		"kit":
			return _dev_kit()
		"sigils":
			return _dev_sigils(it)
		"unlock":

			for z in Defs.ZONE_COUNT:
				st["unlocked"][z] = Defs.DEPTHS_PER_ZONE
				for d in st["unl2"].size():
					st["unl2"][d][z] = Defs.DEPTHS_PER_ZONE
			for mid: String in MinionData.ORDER:
				if minion_count(mid) <= 0:
					_unlock_minion(mid)

			var e_key: = _rec_key(Defs.ZONE_COUNT, Defs.DEPTHS_PER_ZONE, EndlessData.DIFF)
			if not st["rec"].has(e_key) or int(st["rec"][e_key][0]) <= 0:
				st["rec"][e_key] = [1, 0]

			st["eb"] = EndlessData.MAX

			for u_cls: String in Profile.SKINS:
				for u_e: Dictionary in Profile.SKINS[u_cls]:
					if str(u_e["id"]) != "default":
						st["skins"][u_cls + "/" + str(u_e["id"])] = 1
		"ultimate":


			for u_mid: String in MinionData.ORDER:
				if MinionData.is_ult(u_mid):
					if minion_count(u_mid) <= 0:
						_unlock_minion(u_mid)
					if st["inv"].size() < inv_cap():
						st["inv"].append(_new_item(Items.make_minion(u_mid)))
			for u_pid: String in ForgeData.POUCHES:
				if bool(ForgeData.POUCHES[u_pid].get("ult", false)) and not bool(ForgeData.POUCHES[u_pid].get("retired", false)):
					for k in 3:
						var u_pi: Dictionary = _new_item(Items.make_pouch(u_pid))
						if not _stash_put(u_pi) and st["inv"].size() < inv_cap():
							st["inv"].append(u_pi)
			st["mats"][CubeData.ULT_MAT] = mat(CubeData.ULT_MAT) + 100
			h["gold"] = mini(Defs.GOLD_MAX, int(h["gold"]) + 100000000000)
			_dev_ult_cube(rng3)
			recompute()
		"ucharm":

			var uc_id: String = str(it.get("id", ""))
			if not BlessData.BLESSINGS.has(uc_id) or not bool(BlessData.BLESSINGS[uc_id].get("ult", false)):
				return "unknown"
			_dev_ult_cube(rng3)
			var uc_s: Array = cube()["s"]
			uc_s[CubeData.ULT_STAGES - 1] = {"b": uc_id, "r": Defs.Rarity.DIVINE, "u": 1}
			recompute()
		"endless":

			st["eb"] = clampi(int(it.get("n", 0)), 0, EndlessData.MAX)
		"mail":

			var d_items: Array = []
			var d_item: Dictionary = Items.from_game_id(str(it.get("gid", "")))
			if not d_item.is_empty():
				d_items.append(_new_item(d_item))
			_send_mail("system", "mail_test", [], d_items, maxi(0, int(it.get("gold", 0))))
		"pouch":

			var p_ids: Array = [str(it.get("id", ""))] if str(it.get("id", "")) != "" else ForgeData.POUCH_ORDER.duplicate()
			for pid: String in p_ids:
				if not ForgeData.POUCHES.has(pid):
					return "unknown"
				for n in clampi(int(it.get("n", 1)), 1, 20):
					if st["inv"].size() >= inv_cap():
						return "inv_full"
					st["inv"].append(_new_item(Items.make_pouch(pid)))
		"kon":

			var k_pool: Array = []
			var k_id: String = str(it.get("id", ""))
			if k_id != "":
				if not KonData.ITEMS.has(k_id):
					return "unknown"
				k_pool = [k_id]
			else:
				for kid: String in KonData.ORDER:
					if str(it.get("slot", "")) == "" or str(KonData.ITEMS[kid]["slot"]) == str(it["slot"]):
						k_pool.append(kid)
			if k_pool.is_empty():
				return "unknown"
			for n in clampi(int(it.get("n", 1)), 1, 40):
				if st["inv"].size() >= inv_cap():
					return "inv_full"
				st["inv"].append(_new_item(Items.make_kon(str(k_pool[rng3.range_i(0, k_pool.size() - 1)] if k_pool.size() > 1 else k_pool[0]))))
		"sigil":

			for n in clampi(int(it.get("n", 1)), 1, 40):
				if st["inv"].size() >= inv_cap():
					return "inv_full"
				var g_sid: String = str(it.get("id", ""))
				if not SigilData.SIGILS.has(g_sid):
					g_sid = Items.roll_sigil(rng3, clampi(int(it.get("rar", 3 + n % 3)), 3, 5), str(h["cls"]))
				st["inv"].append(_new_item(Items.make_sigil(g_sid)))
		"bless":


			var b_ids: Array = []
			var b_id: String = str(it.get("id", ""))
			var b_rar: int = int(it.get("rar", -1))
			for n in clampi(int(it.get("n", 1)), 1, 40):
				if b_id != "":
					if not BlessData.BLESSINGS.has(b_id):
						return "unknown"
					b_ids.append(b_id)
				elif b_rar >= Defs.Rarity.RARE and b_rar <= Defs.Rarity.DIVINE:
					b_ids.append(Items.pick_bless(rng3, b_rar, str(h["cls"])))
				else:
					for r in range(Defs.Rarity.RARE, Defs.Rarity.DIVINE + 1):
						b_ids.append(Items.pick_bless(rng3, r, str(h["cls"])))
			for one: String in b_ids:
				if st["inv"].size() >= inv_cap():
					return "inv_full"
				var b_item: Dictionary = Items.make_bless(one)
				b_item["id"] = int(st["next_id"])
				st["next_id"] = int(st["next_id"]) + 1
				st["inv"].append(b_item)
		"goto":
			var z: int = clampi(int(it.get("zone", 1)), 1, Defs.ZONE_COUNT)
			var d: int = clampi(int(it.get("depth", 1)), 1, Defs.DEPTHS_PER_ZONE)
			var dd: int = clampi(int(it.get("diff", difficulty())), 0, Defs.DIFFICULTIES.size() - 1)
			var arr: Array = unlocked_arr(dd)
			for zz in z:
				arr[zz] = maxi(int(arr[zz]), Defs.DEPTHS_PER_ZONE if zz < z - 1 else d)
			if dd > 0:
				for zz in Defs.ZONE_COUNT:
					arr[zz] = maxi(int(arr[zz]), 1)
			if Defs.stage_needs_key(z, d) and keys(dd) < 1:
				st["keys"][dd] = 1
			st["diff"] = dd
			st["zone"] = z
			st["depth"] = d
			st["uber"] = ""
			_restart_depth()
		"skins":

			for s_cls: String in Profile.SKINS:
				for s_e: Dictionary in Profile.SKINS[s_cls]:
					if str(s_e["id"]) != "default":
						st["skins"][s_cls + "/" + str(s_e["id"])] = 1
		"uber":


			st["ukill"] = {}
			for u_id: String in UberData.BOSSES:
				var ul: Array = UberData.BOSSES[u_id]["unlock"]
				var uk: = _rec_key(int(ul[0]), int(ul[1]), int(ul[2]))
				if int(st["rec"].get(uk, [0, 0])[0]) < 1:
					st["rec"][uk] = [1, 0]
		"kill":

			if not st["enemies"].is_empty():
				for e: Dictionary in st["enemies"]:
					if int(e["hp"]) > 0:
						e["hp"] = 0
				st["phase"] = "fight"
				_resolve_kills()
				if _alive_count() == 0:
					_wave_cleared()
		"clear":

			st["enemies"] = []
			st["wave"] = cur_waves()
			st["phase"] = "fight"
			_wave_cleared()
		"heal":
			if str(st["phase"]) == "dead":
				_revive()
			h["hp"] = hs["max_hp"]
			st["mana"] = hs["max_mana"]
			st["cd"] = {}
		"beast":
			st["beast"] = bool(it.get("on", not st.get("beast", false)))
		"shift":

			if not is_uber() or st["enemies"].is_empty() or not st["enemies"][0].has("ssp"):
				return "no_shift"
			var sb: Dictionary = st["enemies"][0]
			match int(sb["ssp"]):
				1:
					sb["hp"] = int(sb.get("ufl", 1))
				2:
					for se: Dictionary in st["enemies"]:
						if int(se.get("ug", -1)) == int(sb["ssc"]) and int(se["hp"]) > 0:
							se["hp"] = 1
				3:
					if int(sb.get("ssh", 0)) > 0:
						sb["ssh"] = 1
					else:
						sb["hp"] = int(sb.get("ufl", 1))
				4:
					sb["hp"] = 1
		"talents":
			h["sk"] = {}
			recompute()
		"life":

			st["life"] = {}
			if bool(it.get("on", true)):
				for id: String in Defs.LIFE_KEYS:
					st["life"][id] = int(Defs.LIFE[id]["max"])
			recompute()
		"abilities":

			for slot: Dictionary in gems():
				for gem: Variant in [slot["g"]] + slot["s"]:
					if gem != null:
						gem["gl"] = clampi(int(it.get("n", Defs.MAX_ABILITY_LEVEL)), 1, Defs.MAX_ABILITY_LEVEL)
						gem["gx"] = 0
			recompute()
		"stone":

			var sg: String = str(it.get("id", ""))
			if not Defs.ABILITIES.has(sg) and not SkillData.SUPPORTS.has(sg):
				return "unknown"
			st["inv"].append(_new_item(Items.make_stone(sg, int(it.get("n", 1)), maxi(0, int(it.get("pick", 0))))))
		"clearinv":
			st["inv"] = []
			st["loot"] = []
		_:
			return "unknown"
	return ""


func _inv_index(id: int) -> int:
	var inv: Array = st["inv"]
	for i in inv.size():
		if int(inv[i]["id"]) == id:
			return i
	return -1







func step() -> Array:
	events = []
	if rare_mode != "local" and int(st["tick"]) % RESEED_TICKS == 0 and seed_fn.is_valid():
		var sv: int = int(seed_fn.call(int(st["tick"]) / RESEED_TICKS))
		if sv != 0:
			rng.set_state(sv)
			rng2.set_state(mix32(sv ^ 2654435769))
		_win = int(st["tick"]) / RESEED_TICKS
	st["tick"] = int(st["tick"]) + 1
	var tick: int = st["tick"]
	_elixir_check()
	if int(st["hero"]["hp"]) <= 0 and str(st["phase"]) != "dead":
		_hero_die()
		return events
	match str(st["phase"]):
		"travel":
			_tick_hero()
			if tick % Defs.TICKS_PER_SEC == 0:
				_heal(int(hs["regen"]) + bfv("regen"))
			if str(st["phase"]) != "travel":
				return events
			if not st["chan"].is_empty():
				_tick_channel()
			st["wt"] = int(st.get("wt", 0)) - Defs.TICK_MS
			if int(st["wt"]) <= 0:
				_spawn_wave()
				st["phase"] = "fight"
				st["h_ch"] = hs["atk_need"]
		"fight":
			_tick_hero()
			if tick % Defs.TICKS_PER_SEC == 0:
				_heal(int(hs["regen"]) + bfv("regen"))
			if str(st["phase"]) == "fight":
				_hero_move()
				_hero_turn()
			if str(st["phase"]) == "fight":
				_tick_effects()
			if str(st["phase"]) == "fight":
				_enemy_turn()
			if str(st["phase"]) == "fight" and is_uber():
				_uber_tick()
			if str(st["phase"]) == "fight" and _alive_count() == 0:
				_wave_cleared()
		"dead":
			st["phase_t"] = int(st["phase_t"]) - 1
			if int(st["phase_t"]) <= 0:
				_revive()
		"done":

			_tick_hero()
			if not st["chan"].is_empty():
				_tick_channel()
			if tick % Defs.TICKS_PER_SEC == 0:
				_heal(int(hs["regen"]) + bfv("regen"))

			if st["auto"] and ( not key_blocked() or _advance_ok()):
				st["phase_t"] = int(st["phase_t"]) - 1
				if int(st["phase_t"]) <= 0:
					_claim(["rr"])
					_advance()
					_restart_depth()
					events.append({"e": "rerun"})
		"nokey":

			if not is_uber() and not is_endless() and int(unlocked_arr()[int(st["zone"]) - 1]) >= Defs.MINI_DEPTH:
				_restart_depth(false)
				return events
			_tick_hero()
			if tick % Defs.TICKS_PER_SEC == 0:
				_heal(int(hs["regen"]) + bfv("regen"))
	return events




func run(ticks: int) -> Dictionary:
	var h: Dictionary = st["hero"]
	var before: = {"lvl": int(h["lvl"]), "gold": int(st["stats"]["gold"]), "kills": int(st["stats"]["kills"]), 
		"items": int(st["stats"]["items"]), "deaths": int(st["stats"]["deaths"])}
	for i in ticks:
		step()
	return {"ticks": ticks, "lvl": int(h["lvl"]) - int(before["lvl"]), "gold": int(st["stats"]["gold"]) - int(before["gold"]), 
		"kills": int(st["stats"]["kills"]) - int(before["kills"]), "items": int(st["stats"]["items"]) - int(before["items"]), 
		"deaths": int(st["stats"]["deaths"]) - int(before["deaths"])}


func _alive_count() -> int:
	var n: = 0
	for e: Dictionary in st["enemies"]:
		if int(e["hp"]) > 0:
			n += 1
	return n



func _heal(amount: int) -> void :
	var h: Dictionary = st["hero"]
	if amount > 0 and int(h["hp"]) > 0:
		if int(hs["heal_bp"]) != 0:
			amount = Sim.mulq(amount, (10000 + int(hs["heal_bp"])), 10000)
		if is_uber() and str(st["phase"]) == "fight":
			amount = maxi(1, Sim.mulq(amount, (100 - int(uber_def()["hunger_pct"])), 100))
		h["hp"] = mini(int(hs["max_hp"]), int(h["hp"]) + amount)



var hero_step: = 0



func engage_reach() -> int:
	var basic: String = str(ability_slots()[0])
	if basic == "" or not Defs.ABILITIES.has(basic):
		return 10
	return ability_cast_range(basic)




func _hero_move() -> void :
	st["hrun"] = false
	hero_step = 0
	if int(st["lock"]) > 0 or st["hfx"].has("e_stun"):
		return

	if not st["chan"].is_empty() and not Defs.ABILITIES[str(st["chan"]["id"])].get("move", false):
		return
	var reach: int = engage_reach()
	var enemies: Array = st["enemies"]
	var any: = false
	for e: Dictionary in enemies:
		if int(e["hp"]) > 0:
			any = true
			if in_range(e, reach, Defs.ENGAGE_PCT):
				return
	if not any:
		return
	st["tr_acc"] = int(st.get("tr_acc", 0)) + hero_speed()
	var close: int = int(st["tr_acc"]) / 100
	st["tr_acc"] = int(st["tr_acc"]) % 100
	if close <= 0:
		return
	st["hrun"] = true
	hero_step = close
	for z: Dictionary in st["zones"]:
		if int(z["at"]) >= 0:
			z["at"] = maxi(0, int(z["at"]) - close)
	for e: Dictionary in enemies:

		e["dist"] = maxi(mini(int(e["dist"]), Defs.HERO_SIZE_DM + int(e.get("size", 4))), int(e["dist"]) - close)










func _spawn_wave() -> void :


	var wr: DRng = rng if rare_mode == "local" else DRng.new(mix32(rng2.next() ^ 5744613))
	_claim(["sp"])
	lt = int(st["tick"])


	st["wf"] = [int(hs["mf_bp"]), int(hs["gf_bp"]), int(hs["xp_bp"])]
	var zone: int = st["zone"]
	var depth: int = st["depth"]
	var stage: Dictionary = Defs.stage(zone, depth)
	var lvls: Array = Defs.enemy_levels(zone, depth, difficulty())
	if is_endless():
		lvls = Defs.enemy_levels(Defs.ZONE_COUNT, Defs.DEPTHS_PER_ZONE, EndlessData.DIFF)
	var top: int = lvls[1]
	if is_uber():
		_uber_spawn(top)
		return
	st["wave"] = int(st["wave"]) + 1
	var wave: int = st["wave"]
	var has_boss: bool = not stage["boss"].is_empty()
	var total: int = stage["enc"]
	if wave == 1:
		var elw: Array = []
		var elite_bp: int = int(stage["elite_bp"]) + lfv("elite_bp")
		if elite_bp > 0:
			for w in range(1, total - (1 if has_boss else 0) + 1):
				if wr.chance_bp(elite_bp):
					elw.append(w)
		st["elw"] = elw
	var entries: Array = []
	var last: bool = wave >= total and has_boss
	var kind: = "normal"
	if last:
		entries = stage["boss"]
		kind = "mini" if stage["mini"] else "boss"
	else:
		var weights: Array = []
		for p: Array in stage["pool"]:
			weights.append(int(p[0]))
		entries = stage["pool"][wr.weighted(weights)][1]
		if wave in st.get("elw", []):
			kind = "elite"

		if corrupted() and wave >= total:
			kind = "elite"

	var rows: Dictionary = {}
	for entry: Array in entries:
		var row: int = int(entry[2])
		if not rows.has(row):
			rows[row] = []
		for n in int(entry[1]):
			rows[row].append(str(entry[0]))
	var keys_sorted: Array = rows.keys()
	keys_sorted.sort()
	var list: Array = []
	var col_off: = 0
	for row: int in keys_sorted:
		var mobs: Array = rows[row]
		var lanes: Array = _pick_lanes(mobs.size(), wr)
		for i in mobs.size():
			var mob: String = mobs[i]
			var lead: int = int(Defs.MOBS[mob]["lead"]) if last else 0
			var lvl: int = top if kind != "normal" else wr.range_i(int(lvls[0]), top)
			var e: Dictionary = _make_enemy(mob, lvl, list.size(), row, kind == "elite", lead)
			e["lane"] = lanes[i % lanes.size()]
			e["dist"] = Defs.SPAWN_DIST + (col_off + i / lanes.size()) * Defs.COLUMN_DM + wr.range_i(-1, 1)
			e["big"] = kind != "normal"
			list.append(e)
		col_off += (mobs.size() + lanes.size() - 1) / lanes.size()

	if kind == "normal" and champions and top >= Defs.CHAMP_MIN_LEVEL and not list.is_empty() and not (corrupted() and wave >= total)\
	and wr.chance_bp(Defs.champ_bp(top, difficulty())):
		_make_champion(list[wr.range_i(0, list.size() - 1)], str(wr.pick(Defs.traits_at(top))), top)
	elif force_trait != "" and kind == "normal" and not list.is_empty() and rare_mode == "local":
		_make_champion(list[0], force_trait, top)
	if corrupted() and wave >= total and not list.is_empty():


		var cb: = 0
		for i in list.size():
			var cand: Dictionary = list[i]
			var best: Dictionary = list[cb]
			var rank: int = (2 if cand["boss"] else (1 if cand["mini"] else 0))
			var best_rank: int = (2 if best["boss"] else (1 if best["mini"] else 0))
			if rank > best_rank or (rank == best_rank and int(cand["mhp"]) > int(best["mhp"])):
				cb = i
		var champ: Dictionary = list[cb]
		champ["cb"] = true
		if not has_boss:
			champ["hp"] = int(champ["hp"]) * Defs.CORRUPT_CHAMP_HP_PCT / 100
			champ["mhp"] = champ["hp"]
			champ["size"] = int(champ["size"]) * 12 / 10


	if is_endless() and int(st["endless"]) >= EndlessData.AFFIX_FROM:
		for ae: Dictionary in list:
			if ae.has("tr"):
				continue
			var a_bp: int = int(EndlessData.AFFIX_BP["big" if (ae["boss"] or ae.get("mini", false)) else ("elite" if ae.get("elite", false) else "normal")])
			if wr.chance_bp(a_bp):
				var aid: String = Defs.ULT_TRAIT_IDS[wr.range_i(0, Defs.ULT_TRAIT_IDS.size() - 1)]
				var atr: Dictionary = Defs.TRAITS[aid]
				ae["tr"] = aid
				if atr.has("hp"):
					ae["mhp"] = int(ae["mhp"]) * int(atr["hp"]) / 100
					ae["hp"] = ae["mhp"]
				if atr.has("move"):
					ae["mvp"] = int(ae["mvp"]) * int(atr["move"]) / 100
	st["enemies"] = list
	st["enc"] = kind
	st["ezones"] = []
	st["wl"] = false
	events.append({"e": "spawn"})
	if rules.has("wave") and not ledger:
		_fire("wave", "", {})



static var champions: = true
static var endless_weak: = false
static var force_trait: = ""



func _make_champion(e: Dictionary, trait_id: String, lvl: int) -> void :
	var tr: Dictionary = Defs.TRAITS[trait_id]
	var hp: int = maxi(1, int(e["mhp"]) * Defs.CHAMP_HP_PCT / 100 * int(tr.get("hp", 100)) / 100)
	var dmg: int = maxi(1, int(e["dmg"]) * Defs.CHAMP_DMG_PCT / 100 * int(tr.get("dmg", 100)) / 100)
	e["tr"] = trait_id
	e["lvl"] = lvl
	e["hp"] = hp
	e["mhp"] = hp
	e["dmg"] = dmg
	e["dmin"] = maxi(1, dmg * 9 / 10)
	e["dmax"] = maxi(1, dmg * 11 / 10)
	e["aspd"] = int(e["aspd"]) * int(tr.get("aspd", 100)) / 100
	e["mvp"] = int(e["mvp"]) * int(tr.get("move", 100)) / 100
	e["size"] = int(e["size"]) * Defs.CHAMP_SIZE_PCT / 100
	e["xp"] = int(e["xp"]) * Defs.CHAMP_XP_MULT
	e["big"] = true




func _pick_lanes(k: int, wr: DRng) -> Array:
	var n: int = DeskData.LANES
	if k <= 1:
		return [n / 2]
	var all: Array = []
	for i in n:
		all.append(i)
	if k == 2:
		var a: int = wr.range_i(0, n - 1)
		var opts: Array = []
		for i in n:
			if absi(i - a) > 1:
				opts.append(i)
		var b: int = int(wr.pick(opts))
		return [a, b]

	for i in range(n - 1, 0, -1):
		var j: int = wr.range_i(0, i)
		var tmp: int = all[i]
		all[i] = all[j]
		all[j] = tmp
	return all.slice(0, mini(k, n))









func _make_enemy(type: String, lvl: int, _index: int, _row: int = 0, elite: bool = false, lead: int = 0) -> Dictionary:
	var d: Dictionary = Defs.MOBS[type]

	var sz: int = Defs.ZONE_COUNT if is_endless() else int(st["zone"])
	var sd: int = Defs.DEPTHS_PER_ZONE if is_endless() else int(st["depth"])
	var hp: int = Defs.enemy_hp(type, lvl, difficulty()) * Defs.diff_pct(difficulty(), 0, sz, sd) / 100
	var dmg: int = Defs.enemy_dmg(type, lvl, difficulty()) * Defs.diff_pct(difficulty(), 1, sz, sd) / 100
	var xp: int = Defs.mob_xp(type, lvl, difficulty())
	if difficulty() > 0 and int(d["lead"]) == 0:


		var n_hp: int = Defs.stage_norm_pct(int(st["zone"]), int(st["depth"]), 0)
		hp = maxi(1, hp * n_hp / 100)
		dmg = maxi(1, Sim.mulq(dmg, Defs.stage_norm_pct(int(st["zone"]), int(st["depth"]), 1), 100))
		xp = maxi(1, xp * n_hp / 100)
	if elite:
		hp *= Defs.ELITE_HP_MULT
		dmg = Sim.mulq(dmg, Defs.ELITE_DMG_PCT, 100)
	if lead > 0:
		hp = maxi(1, hp * (Defs.BOSS_HP_PCT if difficulty() == 0 else int(Defs.NBOSS_PCT[0])) / 100)
		dmg = maxi(1, Sim.mulq(dmg, (Defs.BOSS_DMG_PCT if difficulty() == 0 else int(Defs.NBOSS_PCT[1])), 100))
	if corrupted():

		hp = maxi(1, hp * Defs.CORRUPT_STAT_PCT / 100)
		dmg = maxi(1, Sim.mulq(dmg, Defs.CORRUPT_STAT_PCT, 100))
	var aspd: int = int(d["aspd"])
	var move: int = int(d["move"])
	if is_endless():
		var en: int = int(st["endless"])

		hp = maxi(1, int(minf(float(hp) * EndlessData.hp_pct(en) / 100.0, float(EndlessData.HP_CAP))))
		dmg = maxi(1, int(minf(float(dmg) * EndlessData.dmg_pct(en) / 100.0, float(Sim.DMG_LIM) / 1000.0)))
		xp = maxi(1, xp * EndlessData.XP_PCT / 100)
		if endless_weak:
			hp = 1
		for m: String in endless_mods():
			var tr: Dictionary = Defs.TRAITS[m]
			hp = maxi(1, hp * int(tr.get("hp", 100)) / 100)
			dmg = maxi(1, Sim.mulq(dmg, int(tr.get("dmg", 100)), 100))
			aspd = Sim.mulq(aspd, int(tr.get("aspd", 100)), 100)
			move = Sim.mulq(move, int(tr.get("move", 100)), 100)
		hp = mini(hp, EndlessData.HP_CAP)
	var sh_n: = 0
	if is_endless() and not endless_weak:

		sh_n = EndlessData.shield_layers(int(st["endless"]), "boss" if lead == 2 else ("mini" if lead == 1 else ("elite" if elite else "normal")))
	var ab: Array = _extra_abil(d, lead, elite, lvl, _index, _row)
	return {
		"t": type, "boss": lead == 2, "mini": lead == 1, "elite": elite, "lvl": lvl, "hp": hp, "mhp": hp, 
		"dmg": dmg, "dmin": maxi(1, dmg * 9 / 10), "dmax": maxi(1, dmg * 11 / 10), 
		"armor": 0, "mres": 0, "aspd": aspd, "ch": ENEMY_READY, "ab": ab, "cds": {}, "lock": 0, "ph": -1, "bf": {}, 
		"dist": Defs.SPAWN_DIST, "lane": 0, "size": int(d["size"]) * (11 if elite else 10) / 10, "sp": int(d["sp"]), 
		"ranged": bool(d["ranged"]), "dt": str(d["dt"]), "mvp": move, "crit": int(d["crit_bp"]), "critdmg": int(d["critdmg_bp"]), 
		"dodge": int(d["dodge_bp"]), "xp": xp, "big": false, "cor": corrupted(), 
		"sm": sh_n, "sl": sh_n, "sv": EndlessData.SH_LAYER if sh_n > 0 else 0, 
	}






func _extra_abil(d: Dictionary, lead: int, elite: bool, lvl: int, index: int, row: int) -> Array:
	var ab: Array = d["abil"].duplicate()
	if is_uber():
		return ab
	var first_range: int = int(DeskData.EABIL[str(ab[0])]["range"])
	var reach: = 0
	for aid: String in ab:
		reach = maxi(reach, int(DeskData.EABIL[aid]["range"]))
	var diff: int = difficulty()
	var zone: int = int(st["zone"])
	var roll: int = (lvl * 31 + index * 17 + row * 7 + zone * 13 + int(st["depth"]) * 5 + diff * 11) % 100
	if lead > 0:
		if reach < 60:
			ab.append("DkBossHurl" if str(d["dt"]) == "physical" else "DkBossBolt")
		if first_range < 30:
			ab.append("DkLunge")
		return ab
	if first_range >= 30:
		return ab
	var lunge: int = Defs.lunge_pct(diff, zone) + (Defs.LUNGE_ELITE_PCT if elite else 0)
	if roll < lunge:
		ab.append("DkLunge")
	elif diff > 0 and roll >= 100 - Defs.THROW_PCT[diff]:
		ab.append("DkThrow")
	return ab



const ENEMY_READY: = 1000000




static func big(e: Dictionary) -> bool:
	return bool(e.get("big", false)) or bool(e["boss"]) or bool(e["elite"]) or bool(e.get("mini", false))







func _pick_target(reach: int) -> int:
	var enemies: Array = st["enemies"]
	var idxs: Array = []
	var weights: Array = []
	for i in enemies.size():
		var e: Dictionary = enemies[i]
		if int(e["hp"]) <= 0 or not in_range(e, reach):
			continue
		var lane: int = int(e.get("lane", 2))
		idxs.append(i)
		weights.append(1000 + 1000000 * (int(e["mhp"]) - int(e["hp"])) / maxi(1, int(e["mhp"])) + (3000 if lane > 0 and lane < DeskData.LANES - 1 else 0))
	if idxs.is_empty():
		return -1
	if idxs.size() == 1 or det_target:
		return idxs[0]
	return idxs[rng.weighted(weights)]




func _target() -> int:
	var best: = -1
	var best_d: = 1 << 30
	var enemies: Array = st["enemies"]
	var reach: int = engage_reach()
	var hurt: = -1
	var hurt_frac: = 1 << 30
	for i in enemies.size():
		var e: Dictionary = enemies[i]
		if int(e["hp"]) <= 0:
			continue
		if int(e["dist"]) < best_d:
			best = i
			best_d = int(e["dist"])
		if in_range(e, reach):
			var frac: int = int(e["hp"]) * 1000 / maxi(1, int(e["mhp"]))
			if frac < hurt_frac:
				hurt = i
				hurt_frac = frac
	return hurt if hurt >= 0 else best


func _add_mana(n: int) -> void :
	st["mana"] = clampi(int(st["mana"]) + n, 0, int(hs["max_mana"]))



func _tick_hero() -> void :
	var second: bool = int(st["tick"]) % Defs.TICKS_PER_SEC == 0
	if is_wyrm():
		_aura_tick(str(st["phase"]) == "fight")

		if str(st["phase"]) == "fight":

			var twice: bool = _tlh("wb_twicepulse") and aura_list().size() == 1 and not st["buffs"].has("dragonform")
			for fk: String in AURA_BUFFS:
				var fb: String = AURA_BUFFS[fk]
				if not aura_on(fk) or not Defs.BUFFS[fb].has("pulse"):
					continue
				var p_iv: int = int(Defs.BUFFS[fb]["pulse"].get("iv", 1000))
				var flv: int = int(st["buffs"][fb][2]) if st["buffs"].has(fb) else aura_level()
				if p_iv >= 1000:

					if twice and int(st["tick"]) % Defs.TICKS_PER_SEC == Defs.TICKS_PER_SEC / 2:
						_aura_pulse(fb, Defs.BUFFS[fb]["pulse"], flv)
					continue
				var p_step: int = maxi(1, p_iv * Defs.TICKS_PER_SEC / 1000)
				if int(st["tick"]) % p_step != 0:
					continue
				_aura_pulse(fb, Defs.BUFFS[fb]["pulse"], flv)
				if twice:
					_aura_pulse(fb, Defs.BUFFS[fb]["pulse"], flv)
	var buffs: Dictionary = st["buffs"]
	if str(st["phase"]) == "fight":
		_ult_perma()
	if second:
		var regen: int = int(hs["mana_regen"]) + bfv("manaregen")
		if not tcs.is_empty():
			regen += cond_stat("manaregen") / 10000
		_add_mana(regen)
		var fight: bool = str(st["phase"]) == "fight"

		for sid: String in buffs.keys():
			if not buffs.has(sid):
				continue
			var b: Dictionary = Defs.BUFFS[sid]
			var blv: int = int(buffs[sid][2])
			if b.has("hot"):

				var hot: int = int(b["hot"][0]) + int(b["hot"][1]) * (blv - 1)
				if cov_on and _cv_pot.has(sid):
					for ck: String in _cv_pot[sid]:
						cov[ck][0] += 1
				if tpot.has(sid):
					hot = Sim.mulq(hot, (10000 + int(tpot[sid][0])), 10000)
				_heal(int(hs["max_hp"]) * hot / 10000)
			var pulses: Array = []
			if b.has("pulse") and fight and int(b["pulse"].get("iv", 1000)) >= 1000:
				pulses.append([sid, b["pulse"], 10000])
			if fight and is_wyrm() and b.has("aura") and (_tlh("wb_six") or _tlh("u_six")) and not buffs.has("dragonform"):


				for sak: Variant in (AURA_BUFFS.keys() if _tlh("u_six") else aura_list()):
					var sb: String = AURA_BUFFS[str(sak)]
					if sb != sid and not buffs.has(sb) and Defs.BUFFS[sb].has("pulse"):
						pulses.append([sb, Defs.BUFFS[sb]["pulse"], 4000])
			if sid == "dragonform" and fight:

				var jlist: Array = aura_list()
				for jak: String in AURA_BUFFS:
					var jb: String = AURA_BUFFS[jak]
					if buffs.has(jb) or not Defs.BUFFS[jb].has("pulse"):
						continue
					if jak in jlist and int(Defs.BUFFS[jb]["pulse"].get("iv", 1000)) >= 1000:
						pulses.append([jb, Defs.BUFFS[jb]["pulse"], 10000])
					elif not (jak in jlist) and _tlh("wb_choir"):
						pulses.append([jb, Defs.BUFFS[jb]["pulse"], 5000])
			for pp: Array in pulses:
				_aura_pulse(str(pp[0]), pp[1], blv, int(pp[2]))
		if rules.has("sec"):
			_fire("sec", "", {})
		if fight:
			_resolve_kills()
	var cds: Dictionary = st["cd"]
	for id: String in cds.keys():
		cds[id] = int(cds[id]) - int(hs["cd_rate_bp"])
		if int(cds[id]) <= 0:
			cds.erase(id)

	if int(st["lock"]) > 0:
		st["lock"] = int(st["lock"]) - Defs.TICK_MS
	if int(st["gcd"]) > 0:
		st["gcd"] = int(st["gcd"]) - Defs.TICK_MS
	if not st["hfx"].is_empty():
		_tick_hfx()
		if int(st["hero"]["hp"]) <= 0:
			return
	for sid: String in buffs.keys():
		if not buffs.has(sid):
			continue
		var cur: Array = buffs[sid]
		if int(cur[0]) < 0:
			continue
		cur[0] = int(cur[0]) - Defs.TICK_MS
		if int(cur[0]) <= 0:
			_unbuff(sid, true)

	var tc: Dictionary = st["tc"]
	if not tc.is_empty():
		for key: String in tc.keys():
			tc[key] = int(tc[key]) - Defs.TICK_MS
			if int(tc[key]) <= 0:
				tc.erase(key)
	if int(st["pot_cd"]) > 0:
		st["pot_cd"] = int(st["pot_cd"]) - 1


	if int(st["pot_hot"]) > 0:
		st["pot_acc"] = int(st.get("pot_acc", 0)) + Defs.TICK_MS
		if int(st["pot_acc"]) >= 1000:
			st["pot_acc"] = int(st["pot_acc"]) - 1000
			st["pot_hot"] = int(st["pot_hot"]) - 1
			_heal(int(st["pot_tick"]))
	_potion_auto()




func _potion_auto() -> void :
	var h: Dictionary = st["hero"]
	if int(st["pot_at"]) > 0 and int(st["potions"]) > 0 and int(st["pot_cd"]) <= 0 and int(h["hp"]) > 0\
	and int(h["hp"]) * 100 < int(hs["max_hp"]) * int(st["pot_at"]):
		_use_potion()



func _use_potion() -> void :
	var p: Array = potion_def()
	st["potions"] = int(st["potions"]) - 1
	st["pot_cd"] = int(p[5]) * (10000 - int(hs.get("potcd_bp", 0))) / 10000 / Defs.TICK_MS
	var ticks: int = maxi(1, Defs.round_div(int(p[4]), 1000))
	st["pot_hot"] = ticks
	st["pot_acc"] = 0
	var more: int = 10000 + int(hs.get("potheal_bp", 0))
	st["pot_tick"] = maxi(1, int(hs["max_hp"]) * int(p[3]) / 10000 * more / 10000 / ticks)
	var now_heal: int = int(p[2]) * more / 10000
	_heal(now_heal)
	events.append({"e": "potion", "n": now_heal + int(st["pot_tick"]) * ticks})
	if rules.has("potion"):
		_fire("potion", "", {})






func summon_max(id: String) -> int:
	if not Defs.ABILITIES.has(id):
		return 1
	return maxi(1, int(Defs.ABILITIES[id].get("smax", 1)) + amv(id, "summax") / 10000)



func summon_count(id: String) -> int:
	if not st["sum"].has(id):
		return 0
	return int(st["sum"][id][2]) if st["sum"][id].size() > 2 else 1


func _can_cast(id: String) -> bool:
	if id == "" or not Defs.ABILITIES.has(id):
		return false
	var ab: Dictionary = Defs.ABILITIES[id]
	if int(st["gcd"]) > 0 or int(st["mana"]) < ability_cost(id):
		return false
	if not _ult_kind_ok(str(ab["kind"])):
		return false
	if str(ab["kind"]) == "basic":
		if int(st["h_ch"]) < int(hs["atk_need"]):
			return false
	elif ability_cd(id) > 0:
		return false
	if st["tc"].has("safe:" + id):
		return false
	if ab.has("hp_below") and int(st["hero"]["hp"]) * 100 >= int(hs["max_hp"]) * int(ab["hp_below"]):
		return false
	if ab.has("need") and buff_stacks(str(ab["need"][0])) < int(ab["need"][1]):
		return false
	if ab.has("spend") and buff_stacks(str(ab["spend"][0])) < int(ab["spend"][2]):
		return false
	if ab.has("smax") and st["sum"].has(id) and st["sum"][id].size() > 2 and int(st["sum"][id][2]) >= summon_max(id)\
	and int(st["sum"][id][0]) * 10 > int(ab["summon"][0]) * 4:
		return false


	var reach: int = ability_cast_range(id)
	for e: Dictionary in st["enemies"]:
		if int(e["hp"]) > 0 and in_range(e, reach):
			return true


	if THREAT_CAST.has(id):
		return _threatened()
	return false




const THREAT_CAST: = {"r_decoy": true, "k_guard": true, "k_aegis": true, "mk_skin": true, "a_slip": true, "k_banner": true, 
	"a_echo": true, "a_reap": true, "mk_echo": true, "mk_titan": true, "el_avatar": true}




func _threatened() -> bool:
	for e: Dictionary in st["enemies"]:
		if int(e["hp"]) <= 0:
			continue
		for aid: String in e["ab"]:
			var ead: Dictionary = DeskData.EABIL[aid]
			if not ead.get("death", false) and in_range(e, int(ead["range"])):
				return true
	return false






func _hero_turn() -> void :
	if not st["chan"].is_empty():
		if not st["hfx"].has("e_stun"):
			_tick_channel()
		return


	var gain: int = cur_aspd()
	st["h_ch"] = mini(int(hs["atk_need"]) + gain - 1, int(st["h_ch"]) + gain)
	if int(st["lock"]) > 0 or st["hfx"].has("e_stun") or _target() < 0:
		return
	var slots: = ability_slots()
	var order: Array = _cast_order(slots)
	if st["buffs"].has("veil"):


		var chans: Array = []
		var strikes: Array = []
		var rest: Array = []
		for i2: int in order:
			var ab2: Dictionary = Defs.ABILITIES[str(slots[i2])]
			if ab2.has("chan"):
				chans.append(i2)
			elif str(ab2["kind"]) == "basic":
				strikes.append(i2)
			else:
				rest.append(i2)
		order = chans + strikes + rest
	for i: int in order:
		var id: String = str(slots[i])
		if not _can_cast(id):
			continue
		var ab: Dictionary = Defs.ABILITIES[id]
		var stand: int = int(ab.get("stand", 0))
		if str(ab["kind"]) == "basic":
			st["h_ch"] = int(st["h_ch"]) - int(hs["atk_need"])
			stand = stand * 10000 / maxi(1000, cur_aspd())
		else:
			st["gcd"] = Defs.GLOBAL_COOLDOWN_MS * (10000 - int(hs["cdr_bp"])) / 10000
		if stand > 0:
			st["lock"] = stand
		_cast(id)
		return





func _ult_kind_ok(kind: String) -> bool:
	if _tlh("u_power") and kind != "strong":
		return false
	if _tlh("u_strike") and kind != "basic":
		return false
	return true



const ULT_PERMA: = [["u_veil", "veil", "a_smoke"], ["u_titanform", "titan", "mk_titan"], ["u_avatarform", "avatar", "el_avatar"]]


func _ult_perma() -> void :
	for p: Array in ULT_PERMA:
		if not st["buffs"].has(str(p[1])) and _tlh(str(p[0])):
			_buff(str(p[1]), maxi(1, ability_level(str(p[2]))) if Defs.ABILITIES.has(str(p[2])) else 1)


static func _cast_order(slots: Array) -> Array:
	var out: Array = []
	for kind: String in ["special", "strong", "basic"]:
		for i in range(slots.size() - 1, -1, -1):
			var id: String = str(slots[i])
			if id != "" and Defs.ABILITIES.has(id) and str(Defs.ABILITIES[id]["kind"]) == kind:
				out.append(i)
	return out


func _ctx(id: String) -> Dictionary:
	return {"id": id, "ab": Defs.ABILITIES[id], "lv": ability_level(id), "nth": false, "extra": 0, "hits": [], "spent": 0}


func _cast(id: String) -> void :
	var ab: Dictionary = Defs.ABILITIES[id]
	var kind: String = ab["kind"]
	var ctx: = _ctx(id)
	var lv: int = ctx["lv"]
	var enemies: Array = st["enemies"]
	var t: int = _pick_target(ability_cast_range(id))
	if t < 0:
		t = _target()

	if ab.has("aim"):
		t = _aim_target(id, t)
	_cast_id = id
	if t >= 0:
		ctx["e"] = enemies[t]

	var cost: int = ability_cost(id)
	if ab.has("dump"):
		var over: int = maxi(0, int(st["mana"]) - cost)
		ctx["extra"] = int(ctx["extra"]) + over * int(ab["dump"])
		cost += over
	st["mana"] = int(st["mana"]) - cost
	if cost > 0 and rules.has("spend"):
		_fire("spend", id, {"n": cost})
	if ab.has("hp_cost"):
		st["hero"]["hp"] = maxi(1, int(st["hero"]["hp"]) - int(hs["max_hp"]) * int(ab["hp_cost"]) / 10000)

	if ab.has("spend"):
		var sp: Array = ab["spend"]
		var stacks: int = buff_stacks(str(sp[0]))
		if stacks > 0:
			ctx["spent"] = stacks
			ctx["extra"] = int(ctx["extra"]) + stacks * (int(sp[1]) + amv(id, "spend"))
			_unbuff(str(sp[0]))
	if ab.has("drain"):

		var dr: Array = ab["drain"]
		var mm: int = maxi(1, int(hs["max_mana"]))
		var over: int = int(st["mana"]) - mm * int(dr[0]) / 10000
		if over > 0:
			st["mana"] = int(st["mana"]) - over
			var pct: int = over * 100 / mm
			ctx["spent"] = pct
			ctx["extra"] = int(ctx["extra"]) + pct * int(dr[1])
	var cd: int = ability_cd_total(id)
	if cd > 0:
		st["cd"][id] = cd * 100
	if Defs.safe_ability(id):

		st["tc"]["safe:" + id] = (int(ab["cd"]) + int(ab.get("cd_lv", 0)) * (ability_level(id) - 1)) * (10000 - Defs.CAP_SAFE_CDR_BP) / 10000
	if ab.has("nth"):
		var count: int = int(st["nth"].get(id, 0)) + 1
		if count >= int(ab["nth"]):
			ctx["nth"] = true
			count = 0
		st["nth"][id] = count
	if ab.has("cycle") and not ab.has("chan") and not ab.has("zone"):
		ctx["type"] = _cycle_type(id, ab)
	if rules.has("pre"):
		_fire("pre", id, ctx)
	if ab.has("dash") and t >= 0:
		_dash_to(t)



	var later: int = (int(ctx.get("recast", 0)) + _uses_bonus(kind)) if (ab.has("chan") or ab.has("zone")) else 0
	if ab.has("chan"):
		var dur: int = (int(ab["chan"][0]) + int(ab.get("chan_lv", 0)) * (lv - 1)) * (10000 + amv(id, "chandur")) / 10000
		var iv: int = int(ab["chan"][1]) * 10000 / (10000 + amv(id, "chanspd"))
		st["chan"] = {"id": id, "t": dur, "acc": 0, "iv": iv, "extra": int(ctx["extra"]) + later, "n": 0}
	elif ab.has("zone"):
		var zdur: int = int(ab["zone"][0]) * (10000 + amv(id, "zonedur")) / 10000
		var ziv: int = int(ab["zone"][1]) * 10000 / (10000 + amv(id, "speed"))
		var at: int = -1 if ab.get("orbit", false) or t < 0 else int(enemies[t]["dist"])
		for n in 1 + amv(id, "zones") / 10000:
			st["zones"].append({"id": id, "t": zdur, "acc": n * ziv / 3, "iv": ziv, "at": at, "extra": int(ctx["extra"]) + later})
	elif ab.has("summon"):
		var sdur: int = (int(ab["summon"][0]) + int(ab.get("summon_lv", 0)) * (lv - 1)) * (10000 + amv(id, "sumdur")) / 10000
		if ab.has("smax"):

			var have: int = int(st["sum"][id][2]) if st["sum"].has(id) and st["sum"][id].size() > 2 else 0
			st["sum"][id] = [sdur, int(st["sum"][id][1]) if st["sum"].has(id) else 0, mini(summon_max(id), have + 1)]
		else:
			st["sum"][id] = [sdur, 0]
	if ab.has("hits") and not ab.has("chan") and not ab.has("zone") and not ab.has("summon"):
		_do_hits(ctx, ab["hits"], t, -1)
		if int(ctx.get("recast", 0)) > 0:

			var again: = _ctx(id)
			again["extra"] = int(ctx["extra"])
			again["mult"] = int(ctx["recast"])
			again["spent"] = int(ctx["spent"])
			again["nth"] = ctx["nth"]
			if ctx.has("type"):
				again["type"] = ctx["type"]
			_do_hits(again, ab["hits"], _target(), -1)
			ctx["hits"].append_array(again["hits"])
	if ab.has("pull"):
		for hit: Array in ctx["hits"]:
			enemies[int(hit[0])]["dist"] = _touch(enemies[int(hit[0])])
	if ab.has("knock"):

		var units: int = (int(ab["knock"][0]) + int(ab["knock"][1]) * (lv - 1) + amv(id, "knock") / 100) * Defs.UNITS_PER_METER_X10 / 1000
		for hit: Array in ctx["hits"]:
			_knock(enemies[int(hit[0])], units)
	if ab.has("back"):

		for e: Dictionary in enemies:
			if int(e["hp"]) > 0:
				e["dist"] = mini(Defs.SPAWN_DIST, int(e["dist"]) + int(ab["back"]))

		for z: Dictionary in st["zones"]:
			if int(z["at"]) >= 0:
				z["at"] = mini(Defs.SPAWN_DIST, int(z["at"]) + int(ab["back"]))
	var amb: bool = st["buffs"].has("veil") and str(Defs.BUFFS["veil"].get("uses", "")) == kind and bool(st.get("vhit", false))
	_veil_end()
	for b: Variant in ab.get("buffs", []):
		var bid2: String = str(b[0]) if typeof(b) == TYPE_ARRAY else str(b)
		if typeof(b) == TYPE_ARRAY:
			_buff(bid2, lv, int(b[1]) + amv(id, "gen") / 10000)
		else:
			_buff(bid2, lv)

		if amv(id, "buffdur") > 0 and st["buffs"].has(bid2) and int(st["buffs"][bid2][0]) > 0:
			st["buffs"][bid2][0] = int(st["buffs"][bid2][0]) * (10000 + amv(id, "buffdur")) / 10000
		if amv(id, "buffpot") > 0 and st["sh"].has(bid2):
			st["sh"][bid2] = mini(int(hs["max_hp"]) * 2, int(st["sh"][bid2]) * (10000 + amv(id, "buffpot")) / 10000)
	if amv(id, "glowcast") > 0:
		_rdo(["glow", amv(id, "glowcast") / 10000], {"src": id, "from": "a", "lv": lv}, id, {})
	if amv(id, "castguard") > 0:

		_buff("wb_castguard", lv)
		st["sh"]["wb_castguard"] = mini(int(hs["max_hp"]), int(st["sh"].get("wb_castguard", 0)) + int(hs["max_hp"]) * amv(id, "castguard") / 10000)
		_buffs_changed()
	if amv(id, "castheal") > 0:
		_heal(int(hs["max_hp"]) * amv(id, "castheal") / 10000)
	if ab.has("mana_pct"):
		_add_mana(int(hs["max_mana"]) * (int(ab["mana_pct"][0]) + int(ab["mana_pct"][1]) * (lv - 1)) / 10000)
	if ab.has("heal"):
		_heal(int(hs["max_hp"]) * (int(ab["heal"][0]) + int(ab["heal"][1]) * (lv - 1) + amv(id, "heal")) / 10000)
	if ctx["nth"] and ab.has("heal_nth"):
		_heal(int(hs["max_hp"]) * (int(ab["heal_nth"][0]) + int(ab["heal_nth"][1]) * (lv - 1) + amv(id, "heal")) / 10000)
	_add_mana(ability_gain(id))
	if rules.has("cast"):


		var peek: bool = ab.has("cycle") and not ctx.has("type")
		if peek:
			ctx["type"] = str(ab["cycle"][int(st["nth"].get(id + "#c", 0)) % ab["cycle"].size()])
		_fire("cast", id, ctx)
		if peek:
			ctx.erase("type")


	for sid: String in st["buffs"].keys():
		var bd: Dictionary = Defs.BUFFS[sid]
		if str(bd.get("uses", "")) != kind and str(bd.get("uses", "")) != "any":
			continue
		if bd.get("use1", false) and int(st["buffs"][sid][1]) > 1:
			st["buffs"][sid][1] = int(st["buffs"][sid][1]) - 1
			_buffs_changed()
		else:
			_unbuff(sid)
	events.append({"e": "skill", "id": id, "hits": ctx["hits"], "spent": int(ctx["spent"]), "k": str(ctx.get("type", "")), "nth": bool(ctx["nth"]), 
		"again": int(ctx.get("recast", 0)) > 0, "amb": amb})

	if ab.has("kill_cd"):
		for hit: Array in ctx["hits"]:
			if int(enemies[int(hit[0])]["hp"]) <= 0:
				_cut_cd(id, ability_cd_total(id) * int(ab["kill_cd"]) / 10000)
				break
	_resolve_kills()
	_cast_id = ""



func _veil_end(chan_done: bool = false) -> void :

	if not chan_done and not st["chan"].is_empty():
		return
	if bool(st.get("vhit", false)):
		st.erase("vhit")
		_unbuff("veil")


func _uses_bonus(kind: String) -> int:
	var v: = 0
	var key: String = kind + "_bp"
	for sid: String in st["buffs"]:
		var b: Dictionary = Defs.BUFFS[sid]
		if str(b.get("uses", "")) != kind:
			continue
		var cur: Array = st["buffs"][sid]
		if cov_on and _cv_pot.has(sid):
			for ck: String in _cv_pot[sid]:
				cov[ck][0] += 1
		var potency: int = 10000 + (int(tpot[sid][0]) if tpot.has(sid) else 0)
		for m: Array in b.get("mods", []):
			if str(m[0]) == key:
				v += (int(m[1]) + int(m[2]) * (int(cur[2]) - 1)) * (1 if b.get("use1", false) else int(cur[1])) * potency / 10000
	return v



func _cycle_type(id: String, ab: Dictionary) -> String:
	var key: String = id + "#c"
	var k: int = int(st["nth"].get(key, 0))
	st["nth"][key] = (k + 1) % ab["cycle"].size()
	return str(ab["cycle"][k % ab["cycle"].size()])





const DOT_SPREAD_DM: = 30


func _dot_spread(e: Dictionary, idx: int) -> void :
	var fx: Dictionary = e.get("fx", {})
	if fx.is_empty():
		return
	var enemies: Array = st["enemies"]
	var near: = -1
	var near_gap: = 1000000
	for i in enemies.size():
		var o: Dictionary = enemies[i]
		if i == idx or int(o["hp"]) <= 0 or o.get("dead", false):
			continue
		var g: int = _gap(o, e) - int(o.get("size", 4))
		if g <= DOT_SPREAD_DM and g < near_gap:
			near_gap = g
			near = i
	if near < 0:
		return
	var t: Dictionary = enemies[near]
	if not t.has("fx"):
		t["fx"] = {}
	for sid: String in fx:
		var s: Dictionary = Defs.STATUS[sid]
		var cur: Array = fx[sid]
		if str(s["kind"]) != "dot" or int(cur[0]) <= 0 or int(cur[1]) <= 0:
			continue
		var tc: Array = t["fx"].get(sid, [0, 0, 0, 0])
		if int(tc[0]) <= 0:
			tc[3] = Defs.TICK_MS
		tc[0] = maxi(int(tc[0]), int(cur[0]))
		tc[1] = mini(status_max(sid), int(tc[1]) + int(cur[1]))
		tc[2] = maxi(int(tc[2]), int(cur[2]))
		t["fx"][sid] = tc
		events.append({"e": "dspread", "i": idx, "t": near, "s": sid})



func _on_kill(e: Dictionary) -> void :
	_heal(int(hs["lok"]))
	if int(hs["mok"]) > 0:
		_add_mana(int(hs["mok"]))
	if rules.has("kill"):
		_fire("kill", _cast_id, {"e": e})



func _cut_cd(id: String, cut_ms: int) -> void :
	if st["cd"].has(id):
		st["cd"][id] = int(st["cd"][id]) - cut_ms * 100
		if int(st["cd"][id]) <= 0:
			st["cd"].erase(id)


func _knock(e: Dictionary, units: int) -> void :
	if int(e["hp"]) > 0 and units > 0 and not e["boss"] and not e.get("mini", false):
		e["dist"] = mini(Defs.SPAWN_DIST, int(e["dist"]) + units)




func _tick_channel() -> void :
	var c: Dictionary = st["chan"]
	var id: String = c["id"]
	var ab: Dictionary = Defs.ABILITIES[id]
	c["t"] = int(c["t"]) - Defs.TICK_MS
	if int(c["iv"]) > 0:
		c["acc"] = int(c["acc"]) + Defs.TICK_MS
		var guard: = 0
		while int(c["acc"]) >= int(c["iv"]) and _target() >= 0 and guard < 8:
			guard += 1
			c["acc"] = int(c["acc"]) - int(c["iv"])
			c["n"] = int(c.get("n", 0)) + 1
			if ab.has("ramp"):
				c["iv"] = maxi(int(ab["ramp"][1]), int(c["iv"]) * (100 - int(ab["ramp"][0])) / 100)
			var ctx: = _ctx(id)
			ctx["extra"] = int(c["extra"])
			ctx["e"] = st["enemies"][_target()]
			if ab.has("cycle"):
				ctx["type"] = _cycle_type(id, ab)
			_cast_id = id
			_do_hits(ctx, ab["hits"], _target(), -1)
			events.append({"e": "skill", "id": id, "hits": ctx["hits"], "tick": true, "k": str(ctx.get("type", "")), "n": int(c["n"])})

			_resolve_kills()
			_cast_id = ""

		c["acc"] = mini(int(c["acc"]), int(c["iv"]))

	if int(c["t"]) <= 0 or (int(c["iv"]) > 0 and _target() < 0 and not ab.get("keep", false)):
		if ab.has("end") and _target() >= 0:
			var ctx: = _ctx(id)
			ctx["extra"] = int(c["extra"])
			_cast_id = id
			_do_hits(ctx, ab["end"], _target(), -1)
			events.append({"e": "skill", "id": id, "hits": ctx["hits"], "tick": true, "end": true})
			_resolve_kills()
			_cast_id = ""
		_veil_end(true)
		st["chan"] = {}





func _tick_effects() -> void :
	var zones: Array = st["zones"]
	if not zones.is_empty():
		var keep: Array = []
		for z: Dictionary in zones:
			var id: String = z["id"]
			var ab: Dictionary = Defs.ABILITIES[id]
			z["t"] = int(z["t"]) - Defs.TICK_MS
			z["acc"] = int(z["acc"]) + Defs.TICK_MS
			if int(z["acc"]) >= int(z["iv"]):
				z["acc"] = int(z["acc"]) - int(z["iv"])
				var ctx: = _ctx(id)
				ctx["extra"] = int(z.get("extra", 0))
				if ab.has("cycle"):
					ctx["type"] = _cycle_type(id, ab)
				_cast_id = id
				_do_hits(ctx, ab["hits"], _target(), int(z["at"]))
				if not ctx["hits"].is_empty():
					events.append({"e": "skill", "id": id, "hits": ctx["hits"], "tick": true})
				_veil_end()
				_resolve_kills()
				_cast_id = ""
			if int(z["t"]) > 0:
				keep.append(z)
			elif ab.has("zend"):
				var ctx: = _ctx(id)
				ctx["extra"] = int(z.get("extra", 0))
				_cast_id = id
				_do_hits(ctx, ab["zend"], _target(), int(z["at"]))
				if not ctx["hits"].is_empty():
					events.append({"e": "skill", "id": id, "hits": ctx["hits"], "tick": true, "end": true})
				_veil_end()
				_resolve_kills()
				_cast_id = ""
		st["zones"] = keep
	var sums: Dictionary = st["sum"]
	for id: String in sums.keys():
		var s: Array = sums[id]
		var ab: Dictionary = Defs.ABILITIES[id]
		s[0] = int(s[0]) - Defs.TICK_MS
		s[1] = int(s[1]) + Defs.TICK_MS
		var iv: int = int(ab["summon"][1]) * 10000 / (10000 + amv(id, "sumspd"))
		if int(s[1]) >= iv and _target() >= 0:
			s[1] = 0
			var ctx: = _ctx(id)
			_cast_id = id
			for n in (1 + amv(id, "summons") / 10000) * (int(s[2]) if s.size() > 2 else 1):
				_do_hits(ctx, ab["hits"], _target(), -1)
				_veil_end()
			events.append({"e": "skill", "id": id, "hits": ctx["hits"], "tick": true})
			_resolve_kills()
			_cast_id = ""
		if int(s[0]) <= 0:
			sums.erase(id)











func _do_hits(ctx: Dictionary, groups: Array, t: int, anchor: int) -> void :
	ctx["tgt"] = t
	var id: String = ctx["id"]
	var enemies: Array = st["enemies"]
	var reach: int = ability_reach(id)
	var last: = -1
	var first: = true
	for g: Dictionary in groups:
		var when : String = g.get("when", "")
		if ( when == "nth" and not ctx["nth"]) or ( when == "else" and ctx["nth"]):
			continue
		if g.has("if_spent") and int(ctx["spent"]) < int(g["if_spent"]):
			continue
		var n: int = int(g.get("n", 1))
		if first or bool(Defs.ABILITIES[id].get("strikes_all", false)):
			n += amv(id, "strikes") / 10000
			first = false

		var tw: int = amv(id, "twin")
		if tw > 0:
			var extra: = 0
			for k in n:
				if rng.chance_bp(tw):
					extra += 1
			n += extra
		var r: int = int(g.get("r", 0))
		var area: String = g["a"]
		if area == "splash" or area == "others" or area == "near":
			r = Sim.mulq(r, (10000 + amv(id, "splash")), 10000)
		var targets: Array = []
		var falls: Array = []
		match area:
			"t":
				if t >= 0 and int(enemies[t]["hp"]) > 0:
					for k in n:
						targets.append(t)
			"same":
				if last >= 0:
					targets.append(last)
			"near", "all":
				var lim: int = r if area == "near" else reach
				var list: Array = []
				for i in enemies.size():
					if int(enemies[i]["hp"]) > 0 and in_range(enemies[i], lim):
						list.append(i)
				list.sort_custom( func(a: int, b: int) -> bool: return int(enemies[a]["dist"]) < int(enemies[b]["dist"]) or (int(enemies[a]["dist"]) == int(enemies[b]["dist"]) and a < b))
				if int(g.get("max", 0)) > 0:
					list = list.slice(0, int(g["max"]))
				for k in n:
					targets.append_array(list)
			"splash", "others":
				var center: int = anchor
				if center < 0:
					if t < 0:
						continue
					center = int(enemies[t]["dist"])

				var lane: int = int(enemies[t]["lane"]) if anchor < 0 and t >= 0 else -1
				for k in n:
					for i in enemies.size():
						if int(enemies[i]["hp"]) <= 0 or (area == "others" and i == t):
							continue
						var dz: int = absi(int(enemies[i]["lane"]) - lane) * LANE_GAP_DM if lane >= 0 else 0
						var dx: int = absi(int(enemies[i]["dist"]) - center)
						var lim2: int = (r + int(enemies[i].get("size", 4))) * Defs.HIT_RANGE_PCT / 100
						if dx * dx + dz * dz <= lim2 * lim2:
							targets.append(i)
			"multi":
				var list: Array = []
				for i in enemies.size():
					if int(enemies[i]["hp"]) > 0 and in_range(enemies[i], reach):
						list.append(i)
				list.sort_custom( func(a: int, b: int) -> bool: return int(enemies[a]["dist"]) < int(enemies[b]["dist"]) or (int(enemies[a]["dist"]) == int(enemies[b]["dist"]) and a < b))
				for k in n:
					if k < list.size():
						targets.append(list[k])
					elif g.get("rep", false) and not list.is_empty():
						targets.append(list[k % list.size()])
			"other":

				for k in n:
					var others: Array = []
					for i in enemies.size():
						if i != t and int(enemies[i]["hp"]) > 0 and in_range(enemies[i], reach):
							others.append(i)
					if not others.is_empty():
						targets.append(int(rng.pick(others)))
					elif t >= 0 and int(enemies[t]["hp"]) > 0:
						targets.append(t)
			"rand":
				for k in n:
					var alive: Array = []
					for i in enemies.size():
						if int(enemies[i]["hp"]) > 0 and in_range(enemies[i], reach):
							alive.append(i)
					if alive.is_empty():
						break
					targets.append(int(rng.pick(alive)))
			"chain":
				if t >= 0 and int(enemies[t]["hp"]) > 0:
					var cur: int = t
					var pct: = 100
					var jump: int = r if r > 0 else 60
					targets.append(cur)
					falls.append(pct)
					for k in n - 1 + amv(id, "jumps") / 10000:
						var nxt: = -1
						for i in enemies.size():
							if int(enemies[i]["hp"]) <= 0 or i in targets:
								continue
							var gap: int = _gap(enemies[i], enemies[cur])
							if gap <= jump + int(enemies[i].get("size", 4)) and (nxt < 0 or gap < _gap(enemies[nxt], enemies[cur])):
								nxt = i
						if nxt < 0:
							break
						pct = Sim.mulq(pct, int(g.get("fall", 100)), 100)
						targets.append(nxt)
						falls.append(pct)
						cur = nxt
		var uniq: = {}
		for i: int in targets:
			uniq[i] = true
		ctx["tcount"] = uniq.size()
		for k in targets.size():
			var i: int = targets[k]
			if int(enemies[i]["hp"]) <= 0:
				continue
			ctx["fall"] = int(falls[k]) if k < falls.size() else 100
			ctx["hits"].append(_hero_hit(i, g, ctx))
			last = i
		ctx["fall"] = 100




func _enemy_reduction_bp(e: Dictionary, type: String) -> int:
	var def: int = int(e["armor"]) if type == "physical" else int(e.get("mres", 0))
	return Defs.armor_reduction_bp(def, int(st["hero"]["lvl"]))



static func _fx_kind(fx: Dictionary, kind: String) -> bool:
	for sid: String in fx:
		if str(Defs.STATUS[sid]["kind"]) == kind:
			return true
	return false






func _cond_bp(e: Dictionary, id: String) -> int:
	var fx: Dictionary = e.get("fx", {})
	var cond: = 0
	if int(e["hp"]) * 100 > int(e["mhp"]) * Defs.HEALTHY_ABOVE_PCT:
		cond += int(hs["vs_healthy_bp"])
	elif int(e["hp"]) * 100 < int(e["mhp"]) * Defs.INJURED_BELOW_PCT:
		cond += int(hs["vs_injured_bp"])
	if int(e["dist"]) > Defs.DISTANT_DM:
		cond += int(hs["vs_distant_bp"])
	if big(e):
		cond += int(hs["boss_bp"])
	if not fx.is_empty():
		if fx.has("vulnerable"):
			cond += int(hs["vuln_bp"])
		if fx.has("bleed"):
			cond += int(hs["vs_bleed_bp"])
		if fx.has("poison"):
			cond += int(hs["vs_poison_bp"])
		if fx.has("burn"):
			cond += int(hs["vs_burn_bp"])
		if fx.has("static"):
			cond += int(hs["vs_static_bp"])
		if _fx_kind(fx, "cc"):
			cond += int(hs["vs_stunned_bp"])
		if _fx_kind(fx, "slow") or _fx_kind(fx, "root"):
			cond += int(hs["vs_slowed_bp"])
	for c: Array in tcd:
		if str(c[2]) != "" and str(c[2]) != id:
			continue
		if _ec(e, c[0]):
			cond += int(c[1]) * (int(fx[c[3]][1]) if str(c[3]) != "" and fx.has(c[3]) else 1)
			if cov_on:
				cov[c[4]][0] += 1
	return cond













func _hero_hit(idx: int, g: Dictionary, ctx: Dictionary) -> Array:
	var e: Dictionary = st["enemies"][idx]
	var id: String = ctx["id"]
	var ab: Dictionary = ctx["ab"]
	var kind: String = ab["kind"]
	var type: String = str(ctx["type"]) if ctx.has("type") else str(g.get("type", ab["type"]))
	var pmv: int = (int(g["pm"]) + int(g["lv"]) * (int(ctx["lv"]) - 1)) * int(ctx.get("fall", 100)) / 100
	var hc: = {"e": e, "type": type, "hits": ctx["hits"], "crit": false, "dmg": 0, "spent": int(ctx.get("spent", 0)), "main": idx == int(ctx.get("tgt", idx))}
	if pmv <= 0:
		_hit_effects(e, g, ctx, hc)
		return [idx, 0, false]

	if e.get("bf", {}).has("immune"):
		return [idx, 0, false, true]
	if int(e.get("dodge", 0)) > 0 and rng.chance_bp(int(e["dodge"])):
		_heal(int(hs["loh"]))
		return [idx, 0, false, true]


	qa_pending = qa_packet("direct", type, float(hs["hit"]), float(pmv) / 1000.0)
	qa_pending.skill = id
	var d: int = _typed(Sim.mulq(int(hs["hit"]), pmv, 1000), type)
	if int(ctx.get("spent", 0)) > 0 and _tlh("u_combo15") and "finisher" in ab.get("tags", []):
		d = Sim.mulq(d, (10000 + 1500 * int(ctx["spent"])), 10000)
	var fx: Dictionary = e.get("fx", {})
	var crit_bp: int = int(hs["crit_bp"]) + bfv("crit_bp") + int(bf_use.get(kind, 0)) + amv(id, "crit") + int(g.get("crit", 0))
	var critdmg_bp: int = int(hs["critdmg_bp"]) + bfv("critdmg_bp") + amv(id, "critdmg")
	for c: Array in tcc:
		if _ec(e, c[0]):
			crit_bp += int(c[1])
			if cov_on:
				cov[c[2]][0] += 1
	if not tcs.is_empty():
		crit_bp += cond_stat("crit_bp")
		critdmg_bp += cond_stat("critdmg_bp")

	var crit: bool = rng.chance_bp(clampi(crit_bp, 0, Defs.CAP_CRIT_BP))


	if crit_bp - int(hs["crit_bp"]) >= 10000 or ctx.get("sure", false) or (g.has("sure") and _ec(e, str(g["sure"]).split(":"))):
		crit = true
	if crit:
		d = Sim.mulq(d, (10000 + critdmg_bp), 10000)
		if int(hs.get("moc", 0)) > 0:
			_add_mana(int(hs.get("moc", 0)))

	qa_pending.factors.critical = 1.0 + (float(critdmg_bp) / 10000.0 if crit else 0.0)
	qa_pending.critChance = crit_bp
	qa_pending.critBonus = critdmg_bp
	d = Sim.mulq(d, _spread(), 1000)

	var cond: int = _cond_bp(e, id)
	if cond > 0:
		d = Sim.mulq(d, (10000 + cond), 10000)

	qa_pending.factors.condition = 1.0 + float(maxi(0, cond)) / 10000.0
	var kind_key: String = "%s_bp" % kind
	var bonus: int = int(hs[kind_key]) + bfv(kind_key) + amv(id, "dmg")
	if int(hs.get("minion_bp", 0)) > 0 and _is_summon(id):
		bonus += int(hs.get("minion_bp", 0))
	if bonus != 0:
		d = Sim.mulq(d, (10000 + bonus), 10000)
	qa_pending.factors.summonMore = 1.0 + (float(int(hs.get("minion_more_bp",0))) / 10000.0 if _is_summon(id) else 0.0)
	if int(hs.get("minion_more_bp", 0)) > 0 and _is_summon(id):
		d = Sim.mulq(d, (10000 + int(hs["minion_more_bp"])), 10000)

	qa_pending.factors.skill = 1.0 + float(bonus) / 10000.0
	var own: int = int(ctx["extra"])
	for v: Array in g.get("vs", []):
		if _ec(e, str(v[0]).split(":")):
			own += int(v[1]) + amv(id, "vs")
	if g.has("per_t"):
		own += int(g["per_t"][0]) * clampi(int(ctx.get("tcount", 1)) - 1, 0, int(g["per_t"][1]))
	if g.has("eat") and fx.has(g["eat"][0]):
		var eaten: int = int(fx[g["eat"][0]][1])
		own += (int(g["eat"][1]) + amv(id, "eat")) * eaten
		fx.erase(g["eat"][0])
		hc["n"] = eaten
		if rules.has("eat"):
			_fire("eat", id, hc)
	if own != 0:
		d = Sim.mulq(d, (10000 + own), 10000)

	qa_pending.factors.own = 1.0 + float(own) / 10000.0
	var more: int = amv(id, "more")
	if more != 0:
		d = Sim.mulq(d, maxi(0, 10000 + more), 10000)
	qa_pending.factors.skillMore = float(maxi(0, 10000 + more)) / 10000.0
	qa_pending.factors.repeat = float(ctx.get("mult", 10000)) / 10000.0
	if ctx.has("mult"):
		d = Sim.mulq(d, int(ctx["mult"]), 10000)

	for sid: String in fx:
		var s: Dictionary = Defs.STATUS[sid]
		if str(s["kind"]) == "amp" and (str(s.get("type", "")) == "" or str(s["type"]) == type):
			d = Sim.mulq(d, (100 + int(s["pct"]) * int(fx[sid][1])), 100)
	d = _enemy_take(e, d, type)
	hc["crit"] = crit
	hc["dmg"] = d
	if d > 0 and st["buffs"].has("veil"):
		st["vhit"] = true
	_heal(int(hs["loh"]))
	if g.has("leech"):
		_heal(Sim.mulq(d, int(g["leech"]), 10000))

	if d > 0 and is_wyrm() and (aura_on("blood") or _tlh("u_six")):
		var pl: int = _penance_leech_bp()
		if pl > 0:
			_heal(mini(PENANCE_LEECH_CAP, Sim.mulq(d, pl, 10000)))
	if g.has("gen") and (g["gen"].size() < 3 or crit):
		_buff(str(g["gen"][0]), int(ctx["lv"]), int(g["gen"][1]))
	if g.has("mana") and (g["mana"].size() < 2 or _ec(e, str(g["mana"][1]).split(":"))):
		_add_mana(int(g["mana"][0]))
	if g.has("burst") and int(e["hp"]) > 0:
		var bd: int = _dot_burst(e, idx, int(g["burst"][1]) + amv(id, "burst"), str(g["burst"][0]), true)
		if bd > 0:
			ctx["hits"].append([idx, bd, false, 1])
	if int(e["hp"]) > 0 and not fx.is_empty():
		_react(e, idx, type, ctx)
	_hit_effects(e, g, ctx, hc)
	if g.has("exec") and int(e["hp"]) > 0 and not e["boss"] and not e.get("mini", false) and int(e.get("sl", 0)) <= 0\
	and int(e["hp"]) * 100 < int(e["mhp"]) * (int(g["exec"][0]) + int(g["exec"][1]) * int(ctx.get("spent", 0))):
		e["hp"] = 0
		events.append({"e": "exec", "i": idx})
	return [idx, d, crit]




func _react(e: Dictionary, idx: int, type: String, ctx: Dictionary) -> void :
	var fx: Dictionary = e["fx"]
	for sid: String in fx.keys():
		var s: Dictionary = Defs.STATUS[sid]
		if not s.has("react") or not s["react"].has(type):
			continue
		var rid: String = s["react"][type]
		var rd: Dictionary = KitData.REACTIONS[rid]
		var keep_bp: int = tv("react_keep", "chance") + tv("react_keep2", "chance")
		if not (keep_bp > 0 and rng.chance_bp(keep_bp)):
			if str(Defs.STATUS[sid]["kind"]) == "dot" and int(fx[sid][1]) > 1:
				fx[sid][1] = int(fx[sid][1]) - 1
			else:
				fx.erase(sid)
		var pmv: int = int(rd["pm"]) * (10000 + int(hs.get("react_bp", 0))) / 10000
		var enemies: Array = st["enemies"]
		for i in enemies.size():
			var o: Dictionary = enemies[i]
			if int(o["hp"]) <= 0:
				continue
			if i != idx and (int(rd.get("r", 0)) <= 0 or _gap(o, e) > int(rd["r"]) + int(o.get("size", 4))):
				continue
			var scope_before: String = qa_scope
			qa_scope = scope_before + ":reaction:" + rid if scope_before.begins_with("aura:") else "reaction:" + rid
			var d: int = _proc(i, pmv, str(rd["type"]))
			qa_scope = scope_before
			if d > 0:

				ctx["hits"].append([i, d, false, "r:" + rid, str(rd["type"])])
				if _tlh("u_react2") and int(o["hp"]) > 0:

					var d2: int = _proc(i, pmv * 6 / 10, str(rd["type"]))
					if d2 > 0:
						ctx["hits"].append([i, d2, false, "r:" + rid, str(rd["type"])])
			if rd.has("st") and int(o["hp"]) > 0:
				_apply_status(o, str(rd["st"]), 1, 1)
		events.append({"e": "react", "i": idx, "k": rid})
		if rules.has("react"):
			_fire("react", str(ctx["id"]), {"e": e, "hits": ctx["hits"], "react": rid})
		return





func _hit_effects(e: Dictionary, g: Dictionary, ctx: Dictionary, hc: Dictionary) -> void :
	var id: String = ctx["id"]
	var lv: int = ctx["lv"]
	for s: Array in g.get("st", []):
		if s.size() > 4 and str(s[4]) != "" and not _ec(e, str(s[4]).split(":")):
			continue
		var chance: int = int(s[1]) + int(s[2]) * (lv - 1) + amv(id, "stchance")
		if chance >= 10000 or rng.chance_bp(chance):
			_apply_status(e, str(s[0]), int(s[3]) if int(s[3]) > 0 else maxi(1, int(ctx.get("spent", 1))), lv)
	if g.has("st_type") and g["st_type"].has(hc["type"]):
		_apply_status(e, str(g["st_type"][hc["type"]]), 1, lv)
	if rules.has("hit"):
		_fire("hit", id, hc)




func _proc(idx: int, pmv: int, type: String) -> int:
	var saved: Dictionary = qa_pending
	qa_pending = qa_packet("proc", type, float(hs["hit"]), float(pmv) / 1000.0)
	if qa_aura_path:
		var askill: float = float(maxi(0,10000 + int(hs.get("special_bp",0)) + bfv("special_bp") + int(aam.get("dmg",0)))) / 10000.0
		var amore: float = float(maxi(0,10000 + int(aam.get("more",0)))) / 10000.0
		qa_pending.factors.coefficient /= maxf(0.000001,askill * amore)
		qa_pending.factors.skill = askill
		qa_pending.factors.skillMore = amore
	qa_pending.factors.critical = float(10000 + crit_nohit() * (int(hs["critdmg_bp"]) + bfv("critdmg_bp")) / 10000) / 10000.0
	if idx >= 0:
		qa_pending.factors.condition = 1.0 + float(maxi(0, _cond_bp(st["enemies"][idx], ""))) / 10000.0
	var result: int = _proc_impl(idx, pmv, type)
	qa_pending = saved
	return result

func _proc_impl(idx: int, pmv: int, type: String) -> int:
	if idx < 0:
		return 0
	var d: int = _typed(Sim.mulq(int(hs["hit"]), pmv, 1000), type)




	var e: Dictionary = st["enemies"][idx]
	if int(e["hp"]) <= 0 or d <= 0:
		return 0
	var crit_bp: int = crit_nohit()
	if crit_bp > 0:
		d = Sim.mulq(d, (10000 + crit_bp * (int(hs["critdmg_bp"]) + bfv("critdmg_bp")) / 10000), 10000)
	var cond: int = _cond_bp(e, "")
	if cond > 0:
		d = Sim.mulq(d, (10000 + cond), 10000)
	var fx: Dictionary = e.get("fx", {})
	for sid: String in fx:
		var sdef: Dictionary = Defs.STATUS[sid]
		if str(sdef["kind"]) == "amp" and (str(sdef.get("type", "")) == "" or str(sdef["type"]) == type):
			d = Sim.mulq(d, (100 + int(sdef["pct"]) * int(fx[sid][1])), 100)
	return _proc_flat(idx, d, type)



func _proc_flat(idx: int, d: int, type: String) -> int:
	var saved: Dictionary = qa_pending
	if qa_pending.is_empty():
		qa_pending = {"path":"flat", "type":type, "source":qa_scope, "base":d, "factors":{}}
	var result: int = _proc_flat_impl(idx, d, type)
	qa_pending = saved
	return result

func _proc_flat_impl(idx: int, d: int, type: String) -> int:
	var e: Dictionary = st["enemies"][idx]
	if int(e["hp"]) <= 0 or d <= 0:
		return 0
	return _enemy_take(e, d, type)




func _enemy_take(e: Dictionary, d: int, type: String) -> int:
	var out_damage: int = _qa_enemy_take(e, d, type)
	_qa_record(e, out_damage, type)
	return out_damage

func _qa_enemy_take(e: Dictionary, d: int, type: String) -> int:
	if e.get("bf", {}).has("immune"):
		return 0
	if hound_x2():
		d = Sim.mulq(d, 2, 1)
	if e.get("fx", {}).has("vulnerable"):
		d = Sim.mulq(d, (100 + Defs.VULNERABLE_PCT), 100)
	d = maxi(1, Sim.mulq(d, (10000 - _enemy_reduction_bp(e, type)), 10000))
	if type != "physical" and str(e.get("tr", "")) == "u_resist":
		d = maxi(1, Sim.mulq(d, (10000 - int(Defs.TRAITS["u_resist"]["eres"])), 10000))

	var wtr: Dictionary = _trait_with(e, "ward_at")
	if not wtr.is_empty() and int(e["hp"]) * 100 > int(e["mhp"]) * int(wtr["ward_at"]):
		if not qa_pending.is_empty(): qa_pending.factors.ward = float(100 - int(wtr["ward_pct"])) / 100.0
		d = maxi(1, Sim.mulq(d, (100 - int(wtr["ward_pct"])), 100))
	if e.has("stk"):
		d = maxi(1, Sim.mulq(d, int(e["stk"]), 10000))
	if int(e.get("sl", 0)) > 0:
		return _abyss_shield_take(e, d)
	if int(e.get("ssh", 0)) > 0:

		e["ssh"] = maxi(0, int(e["ssh"]) - d)
		if int(e["ssh"]) == 0:
			e.erase("hold")
			events.append({"e": "ss", "k": "aegis_break"})
		return d
	e["hp"] = int(e["hp"]) - d
	if e.has("ufl") and int(e["hp"]) < int(e["ufl"]):
		e["hp"] = int(e["ufl"])
	return d






func _abyss_shield_take(e: Dictionary, d: int) -> int:
	var sl: int = int(e["sl"])
	var sv: int = int(e.get("sv", EndlessData.SH_LAYER))
	if d < sv:
		e["sv"] = sv - d
		return d
	var rest: int = d - sv
	var broke: int = 1
	sl -= 1
	if sl > 0 and rest > 0:
		var more: int = mini(sl, rest / EndlessData.SH_LAYER)
		broke += more
		sl -= more
		rest -= more * EndlessData.SH_LAYER
	if sl > 0:
		e["sl"] = sl
		e["sv"] = maxi(1, EndlessData.SH_LAYER - rest)
		rest = 0
	else:
		e["sl"] = 0
		e["sv"] = 0
	events.append({"e": "shb", "i": st["enemies"].find(e), "n": broke, "l": sl})
	if rest > 0:
		e["hp"] = int(e["hp"]) - rest
	return d


static var det_hits: = false

static var det_target: = false
func _spread() -> int:
	return 1000 if det_hits else rng.range_i(1000 - Defs.HIT_SPREAD_PM, 1000 + Defs.HIT_SPREAD_PM)



func _touch(e: Dictionary) -> int:
	return Defs.HERO_SIZE_DM + int(e.get("size", 4))



const LANE_GAP_DM: = 5
func _gap(a: Dictionary, b: Dictionary) -> int:
	var dx: int = absi(int(a["dist"]) - int(b["dist"]))
	var dz: int = absi(int(a.get("lane", 0)) - int(b.get("lane", 0))) * LANE_GAP_DM
	return int(sqrt(float(dx * dx + dz * dz)))











var _ash_depth: = 0
func _aftershock(e: Dictionary, sid: String, lv: int) -> void :
	if _ash_depth > 8:
		return
	_ash_depth += 1
	var full: Dictionary = Defs.STATUS[sid]["full"]
	var enemies: Array = st["enemies"]
	var at: int = enemies.find(e)
	events.append({"e": "ash", "i": at, "s": sid})
	var near: Array = []
	for i in enemies.size():
		var o: Dictionary = enemies[i]
		if int(o["hp"]) > 0 and (o == e or _gap(o, e) <= int(full["r"]) + int(o.get("size", 4))):
			near.append(i)
	for i: int in near:
		var scope_before: String = qa_scope
		qa_scope = scope_before + ":aftershock:" + sid if scope_before.begins_with("aura:") else "aftershock:" + sid
		var d: int = _proc(i, int(full["pm"]), str(full["type"]))
		qa_scope = scope_before
		if d > 0:
			events.append({"e": "proc", "i": i, "d": d, "k": str(full["type"]), "s": "aftershock", "f": "st"})
		if enemies[i] != e and full.has("st") and int(enemies[i]["hp"]) > 0:
			_apply_status(enemies[i], str(full["st"]), 1, lv)

	if full.get("reset", false) and e.has("fx"):
		e["fx"].erase(sid)
	_ash_depth -= 1


func _apply_status(e: Dictionary, sid: String, stacks: int, lv: int) -> void:
	qa_dot[str(st["enemies"].find(e)) + ":" + sid] = qa_scope
	_apply_status_impl(e, sid, stacks, lv)

func _apply_status_impl(e: Dictionary, sid: String, stacks: int, lv: int) -> void :
	if int(e["hp"]) <= 0:
		return
	var s: Dictionary = Defs.STATUS[sid]
	if not e.has("fx"):
		e["fx"] = {}
	var cur: Array = e["fx"].get(sid, [0, 0, 0, 0])
	var kind: String = s["kind"]
	var dur: int = int(s["ms"]) + int(s.get("ms_lv", 0)) * (lv - 1)
	var potency: = 10000
	if cov_on and _cv_pot.has(sid):
		for ck: String in _cv_pot[sid]:
			cov[ck][0] += 1
	if tpot.has(sid):
		potency += int(tpot[sid][0])
		dur = dur * (10000 + int(tpot[sid][1])) / 10000 + int(tpot[sid][2])
	if (kind == "cc" or kind == "slow" or kind == "root") and str(e.get("tr", "")) == "u_unstop":
		return
	if (kind == "cc" or kind == "root") and int(e.get("sl", 0)) > 0 and _amod("a_unstop"):
		return
	if kind == "cc" or kind == "slow" or kind == "root":





		var tier: int = 2 if (e["boss"] or e.get("mini", false)) else (1 if (e.get("elite", false) or e.has("tr")) else 0)
		var soft: bool = kind == "slow" or sid == "stagger"
		var key: String = "ts" if soft else "ten"
		var steps: Array = (Defs.TENACITY_SOFT_PCT if soft else Defs.TENACITY_PCT)[tier]
		var n_ten: int = int(e.get(key, 0))
		var pct: int = int(steps[mini(n_ten, steps.size() - 1)])
		if pct <= 0:
			return
		dur = Sim.mulq(dur, pct, 100)
		e[key] = n_ten + 1
		e["ten_t"] = Defs.TENACITY_TICKS
	match kind:
		"dot":

			var per: int = Sim.mulq(int(hs["hit"]), (int(s["pm"]) + int(s.get("pm_lv", 0)) * (lv - 1)), 1000)
			per = _typed(per, str(s["type"]), int(hs["dot_bp"])) * potency / 10000
			per = maxi(1, per)
			if sid == "bleed" and _tlh("u_bleed3"):
				per *= 3
			if sid == "poison" and _tlh("u_maxpoison"):
				stacks = status_max(sid)
			var ticks: int = maxi(1, dur / int(s["iv"]))
			if s.get("carry", false):

				per += int(cur[2]) * (int(cur[0]) / int(s["iv"])) / ticks
				cur[2] = per
			else:
				cur[2] = maxi(int(cur[2]), per)
			if int(cur[0]) <= 0:


				cur[3] = Defs.TICK_MS
			cur[1] = mini(status_max(sid), int(cur[1]) + stacks)
		"slow", "weak", "root":
			cur[1] = 1
			cur[2] = potency
		_:
			var had: int = int(cur[1])
			cur[1] = mini(status_max(sid), int(cur[1]) + stacks)
			if s.has("full") and had < int(s["full"]["at"]) and int(cur[1]) >= int(s["full"]["at"]):
				e["fx"][sid] = cur
				cur[0] = maxi(int(cur[0]), dur)
				_aftershock(e, sid, lv)

				if s["full"].get("reset", false):
					if rules.has("status"):
						_fire("status", sid, {"e": e})
					return
	cur[0] = maxi(int(cur[0]), dur)
	e["fx"][sid] = cur
	if rules.has("status"):
		_fire("status", sid, {"e": e})



func _tick_status(e: Dictionary, idx: int) -> void :
	var fx: Dictionary = e["fx"]
	for sid: String in fx.keys():
		var cur: Array = fx[sid]
		var s: Dictionary = Defs.STATUS[sid]
		if str(s["kind"]) == "dot":
			cur[3] = int(cur[3]) - Defs.TICK_MS
			if int(cur[3]) <= 0:
				cur[3] = int(cur[3]) + int(s["iv"])

				var tick_d: int = int(cur[2]) * int(cur[1])
				var cond: int = _cond_bp(e, "")
				if cond > 0:
					tick_d = Sim.mulq(tick_d, (10000 + cond), 10000)
				var dot_crit: bool = rng.chance_bp(crit_nohit())
				if dot_crit:
					tick_d = Sim.mulq(tick_d, (10000 + int(hs["critdmg_bp"]) + bfv("critdmg_bp")), 10000)
				for aid: String in fx:
					var asx: Dictionary = Defs.STATUS[aid]
					if str(asx["kind"]) == "amp" and (str(asx.get("type", "")) == "" or str(asx["type"]) == str(s["type"])):
						tick_d = Sim.mulq(tick_d, (100 + int(asx["pct"]) * int(fx[aid][1])), 100)
				qa_pending = {"path":"dot", "type":str(s["type"]), "source":qa_dot.get(str(idx) + ":" + sid, "baseline"), "status":sid, "base":int(cur[2]) * int(cur[1]), "factors":{"condition":1.0 + float(maxi(0, cond)) / 10000.0, "critical":1.0 + (float(int(hs["critdmg_bp"]) + bfv("critdmg_bp")) / 10000.0 if dot_crit else 0.0)}}
				var d: int = _enemy_take(e, tick_d, str(s["type"]))
				events.append({"e": "dot", "i": idx, "d": d, "s": sid, "c": dot_crit})
				if rules.has("dot"):
					_fire("dot", sid, {"e": e, "dmg": d, "crit": dot_crit})
		cur[0] = int(cur[0]) - Defs.TICK_MS
		if int(cur[0]) <= 0:
			fx.erase(sid)
	if fx.is_empty():
		e.erase("fx")







var _resolving: = false

func _resolve_kills() -> void :
	if _resolving:
		return
	_resolving = true
	var again: = true
	while again:
		again = false
		var enemies: Array = st["enemies"]
		for i in enemies.size():
			var e: Dictionary = enemies[i]
			if int(e["hp"]) <= 0 and not e.get("dead", false):
				e["dead"] = true
				e["hp"] = 0
				_kill(i)

				again = true
	_resolving = false


func _kill(idx: int) -> void :
	var h: Dictionary = st["hero"]
	var e: Dictionary = st["enemies"][idx]
	var lvl: int = e["lvl"]
	var df: Dictionary = Defs.DIFFICULTIES[difficulty()]




	var sixths: int = Defs.xp_level_sixths(int(h["lvl"]), lvl)
	var xp: int = maxi(1, Defs.round_even(int(e.get("xp", 1)) * sixths * (10000 + _find("xp_bp", 2) + CompData.bonus_bp(st.get("shop"), "xp")) * int(df["xp_pct"]) * Defs.early_xp_pct(int(h["lvl"])), 
		Defs.XP_PENALTY_LEVELS * 10000 * 100 * 100))
	if xp2_active():
		xp += mini(xp, _xp_to_max())
	if e.get("rev", false):
		xp = 0
	if e["boss"]:
		st["stats"]["bosses"] = int(st["stats"]["bosses"]) + 1

	if false and e.get("cb", false) and int(st.get("cor", 0)) == 1:
		var shard: String = Defs.stage_shard(int(st["zone"]), int(st["depth"]), difficulty())
		st["shards"][shard] = shard_count(shard) + (2 if _tlh("shard_plus") else 1)
		st["cor"] = 2
		st["run"]["shard"] = shard
		events.append({"e": "shard", "id": shard, "i": idx})
	_claim(["k", idx])
	if not ledger:
		_dot_spread(e, idx)
		_on_kill(e)
	var again: bool = e.get("rev", false)
	if not again:
		_ability_xp()
		st["stats"]["kills"] = int(st["stats"]["kills"]) + 1
		_best_kill(str(e["t"]))
	events.append({"e": "die", "i": idx, "xp": xp, "boss": e["boss"], "elite": e["elite"], "mini": e.get("mini", false)})

	for aid: String in ([] if ledger else e["ab"]):
		var ead: Dictionary = DeskData.EABIL[aid]
		if ead.get("death", false) and int(h["hp"]) > 0 and in_range(e, int(ead["range"])):
			_enemy_fx(idx, e, aid)



	var nl: bool = no_kill_loot()
	if not nl:

		if e["boss"] and not e.get("rev", false) and not again:
			if rare_mode == "local":
				if DRng.new(mix32(int(rng2.s) ^ mix32(int(st["stats"]["kills"]) * 3266489917 + idx * 668265263 + 374761393))).range_i(1, 1000000) <= Defs.PET_STONE_BOSS_PPM:
					_add_mats({Defs.PET_STONE: 1})
					events.append({"e": "mat", "i": idx, "id": Defs.PET_STONE, "n": 1})
			elif rare_mode == "server" and secret.range_i(1, 1000000) <= Defs.PET_STONE_BOSS_PPM:
				grants.append("petstone:1")

		if lvl >= Defs.BLESS_MIN_LEVEL and not e.get("rev", false):
			var bkind: String = "boss" if e["boss"] else ("mini" if e.get("mini", false) else ("elite" if e["elite"] else "normal"))
			if rare_mode == "local":
				if rng3.range_i(1, 1000000) <= Defs.bless_ppm(bkind, difficulty()):
					_drop_bless(idx)
			elif rare_mode == "server" and secret.range_i(1, 1000000) <= Defs.bless_ppm(bkind, difficulty()):
				grants.append("bless:" + _roll_bless(secret))

		if not e.get("rev", false):
			var kkind: String = "boss" if e["boss"] else ("mini" if e.get("mini", false) else ("elite" if e["elite"] else "normal"))
			if rare_mode == "local":


				var kroll: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["tick"]) * 2654435761 + idx * 7919 + 4935502)))
				if kon_drops and kroll.range_i(1, 1000000) <= _rare_scaled(int(Defs.KON_PPM[kkind])):
					_give_kon(_roll_kon(kroll), idx)
			elif rare_mode == "server" and secret.range_i(1, 1000000) <= _rare_scaled(int(Defs.KON_PPM[kkind])):
				grants.append("kon:" + _roll_kon(secret))


		if not again and lvl >= 20:
			var pmult: int = int(Defs.MAT_DROP_MULT["boss" if e["boss"] else ("mini" if e.get("mini", false) else ("elite" if e["elite"] else "normal"))])
			if rare_mode == "local":
				var proll: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["kills"]) * 2246822519 + idx * 1597334677 + 912367)))
				var ppid: String = ForgeData.roll_pouch(proll.range_i(1, 100000000), lvl, pmult, ForgeData.pouch_factor(int(st["zone"]), int(st["depth"]), difficulty()))
				if ppid != "":
					_give_pouch(ppid, idx)
			elif rare_mode == "server":
				var spid: String = ForgeData.roll_pouch(secret.range_i(1, 100000000), lvl, pmult, ForgeData.pouch_factor(int(st["zone"]), int(st["depth"]), difficulty()))
				if spid != "":
					grants.append("pouch:" + spid)

		if not again and e["boss"] and not e.get("mini", false):
			var pscale: int = ForgeData.pet_pouch_scale(int(st["zone"]), int(st["depth"]), difficulty())
			if rare_mode == "local":
				var bproll: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["bosses"]) * 3266489917 + idx * 2654435761 + 5521)))
				var bpid: String = ForgeData.roll_pet_pouch(bproll.range_i(1, 100000000), pscale)
				if bpid != "":
					_give_pouch(bpid, idx)
			elif rare_mode == "server":
				var sbpid: String = ForgeData.roll_pet_pouch(secret.range_i(1, 100000000), pscale)
				if sbpid != "":
					grants.append("pouch:" + sbpid)


		if not again and is_endless() and int(st["endless"]) >= EndlessData.ULT_PET_FROM:
			var upmult: int = int(Defs.MAT_DROP_MULT["boss" if e["boss"] else ("mini" if e.get("mini", false) else ("elite" if e["elite"] else "normal"))])
			var uc: int = ult_pet_chance(upmult)
			var urange: int = ult_pet_range(int(st["endless"]))
			if rare_mode == "local":
				var uroll: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["kills"]) * 3266489917 + idx * 2246822519 + 60617)))
				var uid: String = _ult_pet_pick(uroll.range_i(1, urange), uc)
				if uid != "":
					_grant_minion(uid, idx)
			elif rare_mode == "server":
				var suid: String = _ult_pet_pick(secret.range_i(1, urange), uc)
				if suid != "":
					grants.append("minion:" + suid)

			if rare_mode == "local":
				var usr: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["kills"]) * 2654435761 + idx * 3266489917 + 50951)))
				if usr.range_i(1, urange) <= uc:
					_give_ult_sup(Items.pick_ult_sup(usr, str(st["hero"]["cls"])), idx)
			elif rare_mode == "server" and secret.range_i(1, urange) <= uc:
				grants.append("stone:" + Items.pick_ult_sup(secret, str(st["hero"]["cls"])))

			var prange: int = ult_pouch_range(int(st["endless"]))
			if rare_mode == "local":
				var proll: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["kills"]) * 2654435761 + idx * 40503 + 90917)))
				var ppid: String = _ult_pouch_pick(proll.range_i(1, prange), uc)
				if ppid != "":
					_give_pouch(ppid, idx)
			elif rare_mode == "server":
				var sppid: String = _ult_pouch_pick(secret.range_i(1, prange), uc)
				if sppid != "":
					grants.append("pouch:" + sppid)


			if rare_mode == "local":
				var ucr: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["kills"]) * 2246822519 + idx * 3266489917 + 70423)))
				if ucr.range_i(1, urange) <= uc:
					_give_bless(Items.pick_ult_bless(ucr, str(st["hero"]["cls"])), idx)
			elif rare_mode == "server" and secret.range_i(1, urange) <= uc:
				grants.append("bless:" + Items.pick_ult_bless(secret, str(st["hero"]["cls"])))


			if EndlessData.is_uber(int(st["endless"])):
				var ubr: int = uber_drop_range()
				var ustep: int = ForgeData.uprint_step(int(st["endless"]))
				if rare_mode == "local":
					var urr: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["kills"]) * 2654435761 + idx * 2246822519 + 40961)))
					if urr.range_i(1, ubr) <= uc:
						_give_pouch(ForgeData.uprint_id(ForgeData.UPRINT_SLOTS[urr.range_i(0, ForgeData.UPRINT_SLOTS.size() - 1)], ustep), idx)
					var ukr: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["kills"]) * 3266489917 + idx * 2654435761 + 40993)))
					if ukr.range_i(1, ubr) <= uc:
						_give_pouch("uber_key", idx)
				elif rare_mode == "server":
					if secret.range_i(1, ubr) <= uc:
						grants.append("pouch:" + ForgeData.uprint_id(ForgeData.UPRINT_SLOTS[secret.range_i(0, ForgeData.UPRINT_SLOTS.size() - 1)], ustep))
					if secret.range_i(1, ubr) <= uc:
						grants.append("pouch:uber_key")

		if not again and str(st.get("minion", "")) == "ult_frost_dragon":
			if rare_mode == "local":
				var hroll: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["kills"]) * 2654435761 + idx * 3266489917 + 80021)))
				if hroll.range_i(1, 1000000) <= ULT_HOARD_PPM:
					_give_pouch(ult_hoard_pick(hroll.range_i(0, 1000000), _hoard_ult_ok()), idx)
			elif rare_mode == "server" and secret.range_i(1, 1000000) <= ULT_HOARD_PPM:
				grants.append("pouch:" + ult_hoard_pick(secret.range_i(0, 1000000), _hoard_ult_ok()))

		if not again and e["boss"]:
			var ckind: String = cube_drop_kind()
			if rare_mode == "local":
				var croll: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["bosses"]) * 2246822519 + idx * 3266489917 + 7741)))
				var cpid: String = CubeData.roll_pouch(croll.range_i(1, 1000000), ckind, e.get("mini", false))
				if cpid != "":
					_give_pouch(cpid, idx)
			elif rare_mode == "server":
				var scpid: String = CubeData.roll_pouch(secret.range_i(1, 1000000), ckind, e.get("mini", false))
				if scpid != "":
					grants.append("pouch:" + scpid)

			if is_endless():
				var un: int = int(st.get("endless", 0))
				if rare_mode == "local":
					var ucroll: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["stats"]["bosses"]) * 3266489917 + idx * 2246822519 + 91913)))
					var ucpid: String = CubeData.roll_ult_pouch(ucroll.range_i(1, 1000000), un, e.get("mini", false))
					if ucpid != "":
						_give_pouch(ucpid, idx)
				elif rare_mode == "server":
					var sucpid: String = CubeData.roll_ult_pouch(secret.range_i(1, 1000000), un, e.get("mini", false))
					if sucpid != "":
						grants.append("pouch:" + sucpid)





		if not again:
			var mkind: String = "boss" if e["boss"] else ("mini" if e.get("mini", false) else ("elite" if e["elite"] else "normal"))
			var mroll: = DRng.new(mix32(int(rng2.s) ^ mix32(int(st["stats"]["kills"]) * 2246822519 + idx * 3266489917 + 1296127059)))
			for md: Array in Defs.MAT_DROPS:
				if lvl >= int(md[1]) and mroll.range_i(1, 1000000) <= int(md[2]) * int(Defs.MAT_DROP_MULT[mkind]):
					_add_mats({str(md[0]): 1})
					events.append({"e": "mat", "i": idx, "id": str(md[0]), "n": 1})

			var sroll: = DRng.new(mix32(int(rng2.s) ^ mix32(int(st["stats"]["kills"]) * 2654435769 + idx * 2246822507 + 1398034254)))

			var sppm: int = Defs.STONE_PPM * int(Defs.MAT_DROP_MULT[mkind]) * stone_ppm_mult

			if Defs.SKILL_STONE_DROPS and stone_drops and difficulty() >= Defs.STONE_GLEAM_DIFF and sroll.range_i(1, 1000000) <= sppm:
				var sg: String = _roll_stone(sroll, lvl)
				if sg != "":
					var sup_d: bool = SkillData.SUPPORTS.has(sg)
					var gq: int = sroll.range_i(Defs.STONE_SUP_GLEAM_MIN, Defs.STONE_SUP_GLEAM_MAX) if sup_d else sroll.range_i(Defs.STONE_GLEAM_MIN, Defs.STONE_GLEAM_MAX)
					for k in difficulty() - Defs.STONE_GLEAM_DIFF:
						gq = Sim.mulq(gq, Defs.STONE_GLEAM_DIFF_MULT, 100)
					var stone: Dictionary = _new_item(Items.make_stone(sg, 1, gq))
					st["stats"]["stones"] = int(st["stats"].get("stones", 0)) + 1
					_rare_find(stone, idx)
					events.append({"e": "stone", "i": idx, "id": sg, "gq": gq})

			var supp: int = Defs.STONE_SUP_PPM_BOSS if e["boss"] else (Defs.STONE_SUP_PPM_MINI if e.get("mini", false) else 0)
			if stone_drops and supp > 0 and lvl >= Defs.STONE_SUP_LVL and sroll.range_i(1, 1000000) <= supp * stone_ppm_mult:
				var sup_id: String = _roll_support(sroll, lvl)
				if sup_id != "":
					var sstone: Dictionary = _new_item(Items.make_stone(sup_id, 1, 0))
					st["stats"]["stones"] = int(st["stats"].get("stones", 0)) + 1
					_rare_find(sstone, idx)
					events.append({"e": "stone", "i": idx, "id": sup_id, "gq": 0})
	var fate: Array = _loot_begin()
	if rare_mode != "local" and not again and not nl:
		_fire_econ(e, idx)

	if not again and not nl:
		_roll_sigil_drop(e, idx, lvl)
	if false and e["boss"] and Defs.MOBS[e["t"]].has("drop"):
		if rare_mode == "local":
			if rng.range_i(1, 1000000) <= DeskData.BOSS_DROP_PPM:
				_drop_item(idx, lvl, Defs.Rarity.LEGENDARY, str(Defs.MOBS[e["t"]]["drop"]))
		elif rare_mode == "server" and secret.range_i(1, 1000000) <= DeskData.BOSS_DROP_PPM:
			grants.append("item:%d:%d:%d:%s:%s" % [Defs.Rarity.LEGENDARY, lvl, secret.next(), str(Defs.MOBS[e["t"]]["drop"]), _origin()])





	var wave_done: = true
	for other: Dictionary in st["enemies"]:
		if (int(other["hp"]) > 0) if rare_mode == "local" else ( not other.get("dead", false)):
			wave_done = false
	if wave_done and not st.get("wl", false):
		st["wl"] = true
		if not nl:
			_wave_loot(idx)
	_loot_end(fate)
	if xp > 0:
		_gain_xp(xp)







func _loot_begin() -> Array:
	if rare_mode == "local":
		return []
	var keep: Array = [rng, rng2]
	var one: = DRng.new(mix32(rng2.next()))
	rng = one
	rng2 = one
	return keep


func _loot_end(keep: Array) -> void :
	if not keep.is_empty():
		rng = keep[0]
		rng2 = keep[1]





func _fire_econ(e: Dictionary, idx: int) -> void :
	for r: Dictionary in rules.get("kill", []):
		if not r.get("econ", false):
			continue
		if not r["if"].is_empty() and not _rcond(r["if"], {"e": e}, ""):
			continue
		if int(r["ch"]) < 10000 and not rng.chance_bp(int(r["ch"])):
			continue
		for act: Array in r["do"]:
			if str(act[0]) == "gold":
				var pile: int = _add_gold(maxi(1, int(act[1]) * int(e["lvl"]) / 10000), true)
				events.append({"e": "gold", "i": idx, "n": pile})




static func mix32(v: int) -> int:
	var x: int = v & DRng.MASK
	x ^= x >> 16
	x = (x * 2246822507) & DRng.MASK
	x ^= x >> 13
	x = (x * 3266489909) & DRng.MASK
	x ^= x >> 16
	return x





func _act_rng(it: Dictionary) -> DRng:
	match rare_mode:
		"server":
			last_roll = maxi(1, secret.next())
			return DRng.new(mix32(last_roll))
		"client":
			return DRng.new(mix32(int(it.get("roll", 1))))
	return rng









func _wave_loot(idx: int) -> void :
	var df: Dictionary = Defs.DIFFICULTIES[difficulty()]
	var kind: String = str(st.get("enc", "normal"))
	var lvl: = 1
	for e: Dictionary in st["enemies"]:
		lvl = maxi(lvl, int(e["lvl"]))
	var drop: Dictionary = Defs.DROPS[kind]


	if kind == "mini":
		st["keys"][difficulty()] = keys() + 1
		st["run"]["keys"] = int(st["run"].get("keys", 0)) + 1
		events.append({"e": "key", "i": idx, "n": 1})



	var pot_bp: int = mini(10000, int(drop["potion_bp"]) * (10000 + int(hs["potion_bp"])) / 10000)
	var pot_hit: bool = rng.chance_bp(pot_bp) if rare_mode != "local" else (int(st["potions"]) < max_potions() and rng.chance_bp(pot_bp))
	if pot_hit and int(st["potions"]) < max_potions():
		st["potions"] = int(st["potions"]) + 1
		events.append({"e": "potdrop", "i": idx})


	if rng.chance_bp(int(drop["gold_bp"])):
		var last_lvl: int = int(st["enemies"][idx]["lvl"])
		var map_lvl: int = int(Defs.stage(int(st["zone"]), int(st["depth"]))["lvl"][0])
		var gold: int = Defs.round_div(int(drop["gold_mult"]) * rng.range_i(last_lvl * 800, last_lvl * 1200) * (10000 + int(df["gold_bp"]) * map_lvl), 1000 * 10000)
		gold = Sim.mulq(gold, int(df.get("gold_pct", 100)), 100)
		if is_endless():
			gold = Sim.mulq(gold, EndlessData.GOLD_MULT_PCT, 100)
		gold = gold * (10000 + drop_qty_bp()) / 10000
		gold = _add_gold(maxi(1, gold), true)
		events.append({"e": "gold", "i": idx, "n": gold})



	if false and rng2.chance_bp(mini(10000, int(GemData.DROP_BP[kind]) * (EndlessData.GEM_MULT_PCT if is_endless() else 100) / 100)):
		var g_lvl: int = int(st["enemies"][idx]["lvl"])
		var g_pool: Array = []
		for gid: String in GemData.GEMS:
			var g: Dictionary = GemData.GEMS[gid]
			if g_lvl >= int(g["min"]) and (int(g["max"]) <= 0 or g_lvl <= int(g["max"])):
				g_pool.append(gid)
		if not g_pool.is_empty():
			var found: String = str(rng2.pick(g_pool))
			_add_gem(found, 1)
			st["stats"]["gems"] = int(st["stats"].get("gems", 0)) + 1
			events.append({"e": "gem", "i": idx, "id": found})

	var rolls: int = drop["rolls"]
	var weights: Array = loot_weights(kind, lvl)



	if rare_mode != "local" and kind in ["boss", "mini"]:
		if rare_mode == "server":
			if lfv("bossdrop_bp") > 0:
				rolls += lfv("bossdrop_bp") / 10000
				if lfv("bossdrop_bp") % 10000 > 0 and secret.chance_bp(lfv("bossdrop_bp") % 10000):
					rolls += 1
			rolls = mini(rolls, 1)
			for n in rolls:
				var s_pick: int = secret.weighted(weights)
				if s_pick == 0:
					continue
				var s_rar: int = s_pick - 1
				if s_rar == Defs.Rarity.LEGENDARY and difficulty() >= Defs.MIN_MYTHIC_DIFFICULTY and secret.chance_bp(_rare_scaled(_mythic_bp(kind), 10000)):
					s_rar = Defs.Rarity.MYTHIC
				if s_rar == Defs.Rarity.LEGENDARY and _abyssal_possible(lvl) and secret.range_i(1, 1000000) <= Defs.ABYSSAL_PPM:
					grants.append("aby:%d:%d:%s" % [lvl, secret.next(), _origin()])
				else:
					grants.append("item:%d:%d:%d::%s" % [s_rar, lvl, secret.next(), _origin()])
		return

	if kind != "normal" and lfv("bossdrop_bp") > 0:
		rolls += lfv("bossdrop_bp") / 10000
		if lfv("bossdrop_bp") % 10000 > 0 and rng.chance_bp(lfv("bossdrop_bp") % 10000):
			rolls += 1


	rolls = mini(rolls, 1)
	if drop_qty_bp() > 0 and rng.chance_bp(mini(10000, drop_qty_bp())):
		rolls += 1
	for n in rolls:
		var pick: int = rng.weighted(weights)
		if pick == 0:
			continue
		var rar: int = pick - 1
		if rare_mode == "local":

			if rar == Defs.Rarity.LEGENDARY and difficulty() >= Defs.MIN_MYTHIC_DIFFICULTY and rng2.chance_bp(_rare_scaled(_mythic_bp(kind), 10000)):
				rar = Defs.Rarity.MYTHIC
		elif rare_mode == "server":


			var top: = -1
			if rar == Defs.Rarity.LEGENDARY and difficulty() >= Defs.MIN_MYTHIC_DIFFICULTY and secret.chance_bp(_rare_scaled(_mythic_bp(kind), 10000)):
				top = Defs.Rarity.MYTHIC
			if top >= 0:
				grants.append("item:%d:%d:%d::%s" % [top, lvl, secret.next(), _origin()])
		_drop_item(idx, lvl, rar)




func _roll_sigil_drop(e: Dictionary, idx: int, lvl: int) -> void :
	if rare_mode == "client":
		return
	var kind: String = "boss" if e["boss"] else ("mini" if e.get("mini", false) else ("elite" if e["elite"] else "normal"))
	var en: int = int(st.get("endless", 0)) if is_endless() else 0
	for tier: int in [Defs.Rarity.DIVINE, Defs.Rarity.MYTHIC, Defs.Rarity.LEGENDARY]:
		var p: int = Defs.sigil_ppm(kind, tier, difficulty(), int(st["zone"]), int(st["depth"]), en)
		if p <= 0:
			continue
		if rare_mode == "local":
			if rng2.range_i(1, 1000000) <= p:
				_drop_item(idx, lvl, tier, "sig")
				return
		elif secret.range_i(1, 1000000) <= p:
			grants.append("item:%d:%d:%d:sig:%s" % [tier, lvl, secret.next(), _origin()])
			return


func _abyssal_possible(_lvl: int) -> bool:
	return false




func _grant_item(rar: int, lvl: int, seed_v: int, uq_id: String = "", abyssal: bool = false, origin: Array = [], bonus: Array = []) -> void :
	var keep: Array = [rng, rng2]
	var one: = DRng.new(mix32(seed_v))
	rng = one
	rng2 = one
	_drop_item(-1, clampi(lvl, 1, 999), clampi(rar, 0, Defs.Rarity.DIVINE), uq_id, "aby" if abyssal else "top", origin, bonus)
	rng = keep[0]
	rng2 = keep[1]



func _origin() -> String:
	return "%d.%d.%d" % [int(st["zone"]), int(st["depth"]), difficulty()]



static func _origin_of(text: String) -> Array:
	var p: PackedStringArray = text.split(".")
	if p.size() != 3 or not (p[0].is_valid_int() and p[1].is_valid_int() and p[2].is_valid_int()):
		return []
	var z: int = int(p[0])
	var d: int = int(p[1])
	var df: int = int(p[2])
	if z < 1 or z > Defs.ZONE_COUNT or d < 1 or d > Defs.DEPTHS_PER_ZONE or df < 0 or df >= Defs.DIFFICULTIES.size():
		return []
	return [z, d, df]






func _drop_sigil(idx: int, sid: String) -> void :
	var sg: Dictionary = Items.make_sigil(sid)
	sg["id"] = int(st["next_id"])
	st["next_id"] = int(st["next_id"]) + 1
	st["stats"]["items"] = int(st["stats"]["items"]) + 1
	var t: int = int(sg["rar"])
	var sk: String = "leg" if t == Defs.Rarity.LEGENDARY else ("myth" if t == Defs.Rarity.MYTHIC else "div")
	st["stats"][sk] = int(st["stats"].get(sk, 0)) + 1
	if _lf_trade_sell(sg, idx):
		return
	var to_stash: bool = _auto_stash(sg)
	if to_stash:
		pass
	elif st["loot"].size() < loot_cap():
		st["loot"].append(sg)
	elif st["inv"].size() < inv_cap():
		st["inv"].append(sg)
	else:

		events.append({"e": "loot", "i": idx, "item": sg, "sold": false, "salv": false, "lost": true})
		return
	found_trade.append(int(sg["id"]))
	events.append({"e": "loot", "i": idx, "item": sg, "sold": false, "salv": false, "auto": false, "stash": to_stash})


func _drop_item(idx: int, lvl: int, rar: int, uq_id: String = "", forced: String = "", origin: Array = [], bonus: Array = []) -> void :
	var h: Dictionary = st["hero"]

	var o_zone: int = int(origin[0]) if origin.size() == 3 else int(st["zone"])
	var o_depth: int = int(origin[1]) if origin.size() == 3 else int(st["depth"])
	var o_diff: int = int(origin[2]) if origin.size() == 3 else difficulty()
	var ancient_bp: int = mini(10000, Defs.ANCIENT_BP * (100 + lfv("anc_pct")) / 100) if lvl >= Defs.ANCIENT_MIN_LEVEL else 0
	var own_bp: int = mini(9500, Defs.OWN_CLASS_BP + lfv("own_bp"))



	var top_il: int = Defs.stage_item_level(o_zone, o_depth, o_diff)

	if bonus.size() == 3 and int(bonus[2]) > 0 and top_il > 0:
		top_il += EndlessData.il_bonus(int(bonus[2]))
	elif is_endless() and top_il > 0:
		top_il += EndlessData.il_bonus(int(st.get("endless", 0)))


	if rar >= Defs.Rarity.LEGENDARY:
		var s_tier: int = mini(rar, Defs.Rarity.DIVINE)
		var s_id: = ""

		if uq_id == "sig":
			var s_cls: String = str(h["cls"]) if rng2.chance_bp(own_bp) else ""
			s_id = Items.roll_sigil(rng2, s_tier, s_cls, "", lvl)
		if s_id != "":
			_drop_sigil(idx, s_id)
			return
		rar = Defs.Rarity.RARE
		uq_id = ""
		forced = ""
	var item: Dictionary = Items.generate(rng, Defs.MAX_LEVEL if top_il > 0 else clampi(mini(lvl - rng.range_i(0, 2), int(h["lvl"]) if drop_cap else Defs.MAX_LEVEL), 1, Defs.MAX_LEVEL), rar, str(h["cls"]), "", "?", ancient_bp, own_bp, 0, top_il, uq_id)




	var ue_n: int = int(bonus[2]) if bonus.size() == 3 and int(bonus[2]) > 0 else (int(st.get("endless", 0)) if is_endless() else 0)
	if top_il > 0 and EndlessData.is_uber(ue_n) and int(item["rar"]) == Defs.Rarity.RARE and not item.has("uq"):
		item["ue"] = true

	if int(item["rar"]) == Defs.Rarity.RARE and not item.has("uq") and Items.item_level(item) >= ForgeData.SHINY_MIN_IL\
	and rng2.range_i(1, 10000) <= ForgeData.SHINY_BP:
		item["sh"] = true

	Items.roll_sockets(rng2, item)
	if bonus.size() == 3:


		var b_t0: bool = int(bonus[1]) == 1 and ForgeData.is_shiny(item)
		if int(item["rar"]) != Defs.Rarity.RARE or item.has("uq") or (int(bonus[0]) <= 0 and not b_t0):
			return
		_apply_endless_bonus(item, int(bonus[0]), b_t0)
	if o_diff > 0:
		item["dq"] = o_diff
	item["id"] = int(st["next_id"])
	st["next_id"] = int(st["next_id"]) + 1
	st["stats"]["items"] = int(st["stats"]["items"]) + 1

	if int(item["rar"]) >= Defs.Rarity.LEGENDARY:
		st["stats"]["leg"] = int(st["stats"].get("leg", 0)) + 1
	if int(item["rar"]) == Defs.Rarity.MYTHIC:
		st["stats"]["myth"] = int(st["stats"].get("myth", 0)) + 1
	if int(item["rar"]) >= Defs.Rarity.DIVINE:
		st["stats"]["div"] = int(st["stats"].get("div", 0)) + 1


	var filters: bool = lfv("f_autosell") > 0

	var lf_act: int = -1
	var lf_idx: int = -1
	if filters:
		var lf_d: Array = LootFilter.decide(st.get("lf", {}), item)
		lf_act = int(lf_d[0])
		lf_idx = int(lf_d[1])
	var sold: bool = filters and ((lf_act == LootFilter.ACT_SELL or lf_act == LootFilter.ACT_SALV)
		or (lf_act < 0 and rar <= Defs.Rarity.LEGENDARY and bool(st["sellf"][rar]) and not _keep_rare_il(item)))


	var kon_ok: bool = Items.is_kon(item) and lf_act == LootFilter.ACT_SELL

	var shiny_ok: bool = lf_idx >= 0 and (lf_act == LootFilter.ACT_SELL or lf_act == LootFilter.ACT_SALV)\
	and LootFilter.shiny_sell_ok(st["lf"]["rules"][lf_idx], item)
	if sold and (int(item["rar"]) >= Defs.Rarity.MYTHIC or item.get("aby", false) or (Items.is_kon(item) and not kon_ok) or ( not Items.bulk_ok(item) and not shiny_ok)):
		sold = false
	var auto_sold: bool = sold
	if lf_act == LootFilter.ACT_KEEP and lf_idx >= 0:
		item["lfk"] = lf_idx + 1

	var salvaged: bool = sold and lfv("f_salvage") > 0 and (lf_act == LootFilter.ACT_SALV or (lf_act < 0 and bool(st["salv"])))
	if not sold:
		if st["loot"].size() < loot_cap():
			st["loot"].append(item)
		elif lfv("f_fill") > 0 and st["inv"].size() < inv_cap():
			st["inv"].append(item)
		elif (forced != "" or int(item["rar"]) >= Defs.Rarity.MYTHIC) and st["inv"].size() < inv_cap():



			st["inv"].append(item)
		elif (lf_act == LootFilter.ACT_KEEP or not Items.bulk_ok(item)) and _lf_make_room():



			st["loot"].append(item)
		else:
			sold = true
	if salvaged:
		_add_mats(salvage_yield(item))
	elif sold:
		_add_gold(sell_price(item), false)
	elif Items.tradable(item):
		found_trade.append(int(item["id"]))
	events.append({"e": "loot", "i": idx, "item": item, "sold": sold, "salv": salvaged, "auto": auto_sold})

	if bonus.is_empty() and forced == "" and is_endless() and int(item["rar"]) == Defs.Rarity.RARE and not item.has("uq")\
	and Defs.ITEM_POOLS.has(str(item["slot"]).trim_suffix("2")):
		var en_n: int = int(st.get("endless", 0))
		if rare_mode == "local":
			var er: = DRng.new(mix32(int(rng3.s) ^ mix32(int(item["id"]) * 2654435761 + 7741)))
			var lb: Array = EndlessData.bonus_roll(er.range_i(1, 1000000), er.range_i(1, 1000000), er.range_i(1, 1000000), en_n)
			if int(lb[0]) > 0 or bool(lb[1]):
				_grant_item(Defs.Rarity.RARE, lvl, er.next(), "", false, _origin_of(_origin()), [int(lb[0]), 1 if bool(lb[1]) else 0, en_n])
		elif rare_mode == "server":
			var sb: Array = EndlessData.bonus_roll(secret.range_i(1, 1000000), secret.range_i(1, 1000000), secret.range_i(1, 1000000), en_n)
			if int(sb[0]) > 0 or bool(sb[1]):
				grants.append("ebonus:%d:%d:%d:%d:%d:%s" % [lvl, secret.next(), int(sb[0]), 1 if bool(sb[1]) else 0, en_n, _origin()])






func _apply_endless_bonus(item: Dictionary, up: int, t0: bool) -> void :
	if up > 0:
		item["up"] = clampi(up, 0, Defs.MAX_UPGRADE)
	if t0:
		var keys: Array = []
		for k: String in Items.primary_keys(item):
			if item["stats"].has(k) and not Items.is_greater(item, k):
				keys.append(k)
		if not keys.is_empty():
			var gk: String = str(keys[rng.range_i(0, keys.size() - 1)])
			Items.make_greater(item, gk)
			if item.has("tr"):
				item["tr"].erase(gk)





func _lf_make_room() -> bool:
	var loot: Array = st["loot"]
	for i in loot.size():
		var o: Dictionary = loot[i]
		if o.get("lock", false) or not LootFilter.is_gear(o) or Items.is_kon(o) or int(o.get("rar", 0)) >= Defs.Rarity.MYTHIC\
		or o.get("aby", false) or not Items.bulk_ok(o):
			continue
		if int(LootFilter.decide(st.get("lf", {}), o)[0]) == LootFilter.ACT_KEEP:
			continue
		_add_gold(sell_price(o), false)
		loot.remove_at(i)
		events.append({"e": "loot_out", "id": int(o["id"])})
		return true
	return false



static var _keep_keys: Array = []
static func sell_keep_keys() -> Array:
	if _keep_keys.is_empty():
		for slot: String in Defs.ITEM_POOLS:
			for g: String in ["primary", "secondary"]:
				for k: String in Defs.ITEM_POOLS[slot][g]:
					var ks: Array = []
					if k == "edmg":
						for dt: String in Defs.DMG_TYPES:
							ks.append("dmg_%s_bp" % dt)
					else:
						ks.append(k)
					for k2: String in ks:
						if not (k2 in _keep_keys):
							_keep_keys.append(k2)
	return _keep_keys




func _keep_rare_il(item: Dictionary) -> bool:
	var il: int = int(st.get("sellk", {}).get("il", 0))
	return il > 0 and int(item.get("rar", 0)) == Defs.Rarity.RARE and Items.item_level(item) >= il



func keep_rule(item: Dictionary) -> bool:
	var k: Dictionary = st.get("sellk", {})

	if k.is_empty() or not Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")):
		return false
	if int(k.get("il", 0)) > 0 and int(item.get("rar", 0)) == Defs.Rarity.RARE and Items.item_level(item) >= int(k["il"]):
		return true
	var want: Array = k.get("stats", [])
	if not want.is_empty() and _keep_stat_hit(item, want, int(k.get("tier", ForgeData.TIERS))):
		return true

	var slot: String = str(item.get("slot", "")).trim_suffix("2")
	for r: Variant in k.get("rules", []):
		if typeof(r) != TYPE_ARRAY or r.size() < 4:
			continue
		var rsl: String = str(r[0])
		if rsl.begins_with("w:"):

			if slot != "weapon" or str(item.get("wtype", "")) != rsl.substr(2):
				continue
		elif rsl != "" and rsl != slot:
			continue
		if int(r[3]) > 0 and Items.item_level(item) < int(r[3]):
			continue
		if str(r[1]) != "" and not _keep_stat_hit(item, [str(r[1])], int(r[2])):
			continue
		return true
	return false


func _keep_stat_hit(item: Dictionary, want: Array, top: int) -> bool:
	for key: String in item.get("affixes", []) + item.get("sec", []):
		var wk: String = "main" if key in ["str", "dex", "int"] else key
		if wk in want or key in want:
			var t: int = ForgeData.tier(item, key)
			if t < 0:
				t = ForgeData.TIERS
			if t <= top:
				return true
	return false


func _drop_bless(idx: int) -> void :
	_give_bless(_roll_bless(rng3), idx)



func _roll_bless(r: DRng) -> String:
	var weights: Array = Defs.BLESS_RARITY[difficulty()]
	var rar: int = Defs.Rarity.RARE + r.weighted(weights)
	return Items.pick_bless(r, rar, str(st["hero"]["cls"]))




func _roll_support(r: DRng, lvl: int) -> String:
	var own: Array = []
	for sid: String in ability_slots():
		if sid != "" and Defs.ABILITIES.has(sid):
			own += Defs.ABILITIES[sid].get("sups", [])
	if not own.is_empty() and r.range_i(1, 100) <= Defs.STONE_SUP_OWN_PCT:
		return str(own[r.range_i(0, own.size() - 1)])
	var ids: Array = []
	var scls: String = str(st["hero"]["cls"])
	for sp: String in SkillData.SUP_ORDER:
		if int(SkillData.SUPPORTS[sp]["lvl"]) <= maxi(lvl, Defs.STONE_SUP_LVL) and SkillData.cls_ok(sp, scls):
			ids.append(sp)
	return str(ids[r.range_i(0, ids.size() - 1)]) if not ids.is_empty() else ""




func _roll_stone(r: DRng, lvl: int) -> String:
	var ids: Array = []
	var ws: Array = []
	var cls: String = str(st["hero"]["cls"])
	for sid: String in SkillData.ORDER:
		var ab: Dictionary = SkillData.SKILLS[sid]
		if int(ab["lvl"]) <= lvl and SkillData.cls_ok(sid, cls):
			ids.append(sid)
			ws.append(Defs.STONE_OWN_W if str(ab["fam"]) == cls else 1)
	if ids.is_empty():
		return ""
	return str(ids[r.weighted(ws)])




func _give_ult_sup(sid: String, idx: int) -> void :
	var item: Dictionary = _new_item(Items.make_stone(sid, 1, 0))
	st["stats"]["stones"] = int(st["stats"].get("stones", 0)) + 1
	_rare_find(item, idx)
	events.append({"e": "stone", "i": idx, "id": sid, "gq": 0})


func _give_bless(bid: String, idx: int) -> void :
	var item: Dictionary = _new_item(Items.make_bless(bid))
	st["stats"]["bless"] = int(st["stats"].get("bless", 0)) + 1
	st["run"]["bless"] = int(st["run"].get("bless", 0)) + 1
	var n_ev: int = events.size()
	_rare_find(item, idx)
	var b_st: = false
	for k in range(n_ev, events.size()):
		b_st = b_st or bool(events[k].get("stash", false))
	events.append({"e": "bless", "i": idx, "id": bid, "rar": int(item["rar"]), "stash": b_st})



func _roll_kon(r: DRng) -> String:
	return str(KonData.ORDER[r.range_i(0, KonData.ORDER.size() - 1)])



func _give_kon(kid: String, idx: int) -> void :
	var item: Dictionary = _new_item(Items.make_kon(kid))
	st["stats"]["kon"] = int(st["stats"].get("kon", 0)) + 1

	if lfv("f_autosell") > 0 and int(LootFilter.decide(st.get("lf", {}), item)[0]) == LootFilter.ACT_SELL:
		_add_gold(sell_price(item), false)
		events.append({"e": "loot", "i": idx, "item": item, "sold": true, "salv": false, "auto": true})
		return
	_rare_find(item, idx)
	events.append({"e": "kon", "i": idx, "id": kid})



func _give_pouch(pid: String, idx: int, mail_ok: bool = false) -> void :
	var item: Dictionary = _new_item(Items.make_pouch(pid))
	st["stats"]["pouches"] = int(st["stats"].get("pouches", 0)) + 1
	var n_ev: int = events.size()
	_rare_find(item, idx, mail_ok)
	for k in range(n_ev, events.size()):
		if bool(events[k].get("lost", false)):
			return
	events.append({"e": "pouch", "i": idx, "id": pid, "rar": int(item["rar"])})



func pouch_error(item: Dictionary) -> String:
	var d: Dictionary = Items.pouch_info(item)
	if d.is_empty():
		return "no_item"
	if bool(d.get("print", false)):
		return "use_print"
	if str(d["mat"]) == ForgeData.SMALL_TAZ and mat(ForgeData.SMALL_TAZ) + int(d["n"]) > ForgeData.SMALL_TAZ_MAX:
		return "pouch_taz_full"
	return ""










func _cube_pages_clean() -> void :
	var h: Dictionary = st["hero"]
	var cpi: int = clampi(int(h.get("cpi", 0)), 0, CubeData.PAGES - 1)
	var pg: Array = h.get("cpg", []) if typeof(h.get("cpg")) == TYPE_ARRAY else []
	var out: Array = []
	for i in CubeData.PAGES:
		if i == cpi:
			out.append(null)
			continue
		var c: Variant = pg[i] if i < pg.size() else null
		if typeof(c) != TYPE_DICTIONARY:
			c = {"lv": 0, "s": [], "c": 0}
		var keep: Variant = h.get("cube")
		h["cube"] = c
		_cube_clean()
		out.append(h["cube"])
		h["cube"] = keep
	h["cpi"] = cpi
	h["cpg"] = out
	h["cpt"] = int(h.get("cpt", 0))


func cube_page() -> int:
	return int(st["hero"].get("cpi", 0))



func cube_page_wait() -> int:
	var cpt: int = int(st["hero"].get("cpt", 0))
	var tk: int = int(st["tick"])
	if cpt <= 0 or cpt - 1 > tk:
		return 0
	var left: int = cpt - 1 + CubeData.PAGE_CD_S * Defs.TICKS_PER_SEC - tk
	return maxi(0, (left + Defs.TICKS_PER_SEC - 1) / Defs.TICKS_PER_SEC)



func cube_page_data(i: int) -> Dictionary:
	if i == cube_page():
		return cube()
	var pg: Array = st["hero"].get("cpg", [])
	return pg[i] if i >= 0 and i < pg.size() and typeof(pg[i]) == TYPE_DICTIONARY else {"lv": 0, "s": [], "c": 0}


func _cube_clean() -> void :
	var c: Variant = st["hero"].get("cube")
	if typeof(c) != TYPE_DICTIONARY or typeof(c.get("s")) != TYPE_ARRAY:
		st["hero"]["cube"] = {"lv": 0, "s": [], "c": 0}
		return
	var keep: Array = []
	var ult: bool = bool(c.get("u", false))
	for e: Variant in c["s"]:
		if keep.size() >= (CubeData.ULT_STAGES if ult else CubeData.STAGES) or typeof(e) != TYPE_DICTIONARY:
			break
		var stage: int = keep.size() + 1
		if CubeData.is_charm_stage(stage):
			if not BlessData.BLESSINGS.has(str(e.get("b", ""))):
				break
		elif str(e.get("k", "")) == "" or not Defs.ITEM_STATS.has(str(e.get("p", ""))) or int(e.get("v", 0)) <= 0:
			break
		keep.append(e)
	st["hero"]["cube"] = {"lv": keep.size(), "s": keep, "c": maxi(0, int(c.get("c", 0)))}
	if ult and keep.size() >= CubeData.STAGES:
		st["hero"]["cube"]["u"] = true



func cube_drop_kind() -> String:
	if is_uber():
		return "uber"
	if is_endless():
		return "endless"
	return ["normal", "dusk", "bloodmoon"][clampi(difficulty(), 0, 2)]


func cube() -> Dictionary:
	return st["hero"]["cube"]


func cube_ult() -> bool:
	return bool(cube().get("u", false))


func cube_level() -> int:
	return int(cube()["lv"])



func cube_error(op: String) -> String:
	var lv: int = cube_level()
	if op == "ult":

		if cube_ult():
			return "cube_ult_have"
		if lv < CubeData.STAGES:
			return "cube_ult_need"
		if mat(CubeData.ULT_MAT) < CubeData.ULT_UP_CUBES:
			return "no_ult_cube"
		if int(st["hero"]["gold"]) < CubeData.ULT_UP_GOLD:
			return "no_gold"
		return ""
	if op == "reset":
		if cube_ult() and lv <= CubeData.STAGES:
			return "cube_reset_low"
		if lv < CubeData.RESET_MIN:
			return "cube_reset_low"
		if mat(CubeData.reset_mat(cube_ult())) < CubeData.reset_n(cube_ult()):
			return "no_ult_cube" if cube_ult() else "no_cube_taz"
		return ""
	var stage: int = lv + 1 if op == "up" else lv
	if op == "up" and lv >= (CubeData.ULT_STAGES if cube_ult() else CubeData.STAGES):
		return "cube_max"
	if op == "roll" and lv <= 0:
		return "cube_none"
	if op == "roll" and cube_ult() and lv <= CubeData.STAGES:
		return "cube_none"
	var c: Dictionary = CubeData.cost(stage)
	if mat(CubeData.MAT) < int(c.get(CubeData.MAT, 0)):
		return "no_cube_taz"
	if mat(CubeData.ULT_MAT) < int(c.get(CubeData.ULT_MAT, 0)):
		return "no_ult_cube"
	if int(st["hero"]["gold"]) < int(c["gold"]):
		return "no_gold"
	return ""



func _dev_ult_cube(r: DRng) -> void :
	var c: Dictionary = cube()
	var s: Array = c["s"]
	while s.size() < CubeData.ULT_STAGES:
		s.append(_cube_roll(r, s.size() + 1, {}))
	c["lv"] = s.size()
	c["u"] = true
	st["hero"]["cube"] = c


func _cube_roll(r: DRng, stage: int, before: Dictionary) -> Dictionary:
	var cls: String = str(st["hero"]["cls"])
	if CubeData.is_charm_stage(stage):
		return CubeData.roll_charm(r, stage, cls, str(before.get("b", "")))
	return CubeData.roll_stat(r, stage, cls)



func cube_mods() -> Array:
	var out: Array = []
	for e: Dictionary in cube()["s"]:
		if e.has("k"):
			out.append([str(e["k"]), int(e["v"])])
	return out



func uber_charms() -> Array:
	var out: Array = []
	var cls: String = str(st["hero"]["cls"])
	for slot: String in Defs.EQUIP_SLOTS:
		var it: Variant = st["hero"]["equip"].get(slot)
		if it == null or not Items.is_uber_rare(it):
			continue
		var f: Array = Items.uber_fx(it)
		if f.size() == 2 and str(f[0]) == "b" and BlessData.BLESSINGS.has(str(f[1])):
			var bc: String = str(BlessData.BLESSINGS[str(f[1])].get("cls", ""))
			if (bc == "" or bc == cls) and not (str(f[1]) in out):
				out.append(str(f[1]))
	return out



func uber_sigils() -> Array:
	var out: Array = []
	for slot: String in Defs.EQUIP_SLOTS:
		var it: Variant = st["hero"]["equip"].get(slot)
		if it == null or not Items.is_uber_rare(it):
			continue
		var f: Array = Items.uber_fx(it)
		if f.size() == 2 and str(f[0]) == "s" and SigilData.SIGILS.has(str(f[1])) and not (str(f[1]) in out):
			out.append(str(f[1]))
	return out



func cube_charms() -> Array:
	var out: Array = []
	var cls: String = str(st["hero"]["cls"])
	for e: Dictionary in cube()["s"]:
		if e.has("b") and BlessData.BLESSINGS.has(str(e["b"])):
			var bc: String = str(BlessData.BLESSINGS[str(e["b"])].get("cls", ""))
			if bc == "" or bc == cls:
				out.append(str(e["b"]))
	return out


func bless_slots() -> int:
	var n: = 0
	for need: int in Defs.BLESS_SLOT_LEVELS:
		if int(st["hero"]["lvl"]) >= need:
			n += 1
	return n



func bless_at(slot: int) -> Variant:
	var arr: Array = st["hero"]["bless"]
	return arr[slot] if slot >= 0 and slot < arr.size() else null



func bless_slot_of(bid: String) -> int:
	var arr: Array = st["hero"]["bless"]
	for i in arr.size():
		if arr[i] != null and str(arr[i]["bl"]) == bid:
			return i
	return -1



func bless_error(item: Dictionary, to: int = -1) -> String:
	var bd: Dictionary = BlessData.BLESSINGS.get(str(item.get("bl", "")), {})
	if bd.is_empty():
		return "no_item"
	if str(bd["cls"]) != "" and str(bd["cls"]) != str(st["hero"]["cls"]):
		return "bless_class"
	if bless_slots() <= 0:
		return "bless_level"
	var at: int = bless_slot_of(str(item["bl"]))
	if at >= 0 and at != to:
		return "bless_same"
	if to >= bless_slots():
		return "bless_locked"
	if to < 0:
		for i in bless_slots():
			if bless_at(i) == null:
				return ""
		return "bless_full"
	return ""








func best_kills(type: String) -> int:
	var b: Variant = st.get("best")
	return int(b.get(type, 0)) if typeof(b) == TYPE_DICTIONARY else 0


static func best_lead(type: String) -> int:
	return clampi(int(Defs.MOBS.get(type, {}).get("lead", 0)), 0, 2)


static func best_need(type: String) -> int:
	return int(Defs.BEST_KILLS[best_lead(type)])


func best_done(type: String) -> bool:
	var need: int = best_need(type)
	return need > 0 and best_kills(type) >= need



func best_mods() -> Array:
	var sum: = {}
	var b: Variant = st.get("best")
	if typeof(b) != TYPE_DICTIONARY:
		return []
	for type: String in b:
		if not Defs.MOBS.has(type) or not best_done(type) or Defs.MOBS[type].get("nobest", false):
			continue
		for m: Array in Defs.BEST_MODS[best_lead(type)]:
			sum[str(m[0])] = int(sum.get(str(m[0]), 0)) + int(m[1])
	var out: Array = []
	for k: String in sum:
		out.append([k, int(sum[k])])
	out.sort_custom( func(a: Array, c: Array) -> bool: return str(a[0]) < str(c[0]))
	return out


func _best_kill(type: String) -> void :
	if not Defs.MOBS.has(type) or Defs.MOBS[type].get("nobest", false):
		return
	if typeof(st.get("best")) != TYPE_DICTIONARY:
		st["best"] = {}
	var n: int = best_kills(type) + 1
	st["best"][type] = n
	if n == 1:
		events.append({"e": "best_new", "t": type})
	if n == best_need(type):
		events.append({"e": "best_done", "t": type})
		recompute()


func _find(key: String, n: int) -> int:
	var v: int = int(hs[key])
	var wf: Variant = st.get("wf")
	if typeof(wf) == TYPE_ARRAY and wf.size() == 3 and str(st.get("phase", "")) in ["fight", "dead"]:
		v = mini(v, int(wf[n]))
	return v



func _mythic_bp(kind: String) -> int:
	return mini(10000, int(Defs.MYTHIC_BP[difficulty()]) * (Defs.MYTHIC_NORMAL_MULT if kind == "normal" else 1))





func _rare_scaled(chance: int, full: int = 1000000) -> int:
	if chance >= full:
		return chance
	if is_endless():

		return mini(full, chance * Defs.rare_stage_bp(Defs.ZONE_COUNT, Defs.DEPTHS_PER_ZONE) / 10000 * EndlessData.RARE_MULT_PCT / 100)
	return chance * Defs.rare_stage_bp(int(st["zone"]), int(st["depth"])) / 10000


func loot_weights(kind: String, lvl: int) -> Array:
	return loot_weights_at(kind, lvl, difficulty())


func loot_weights_at(kind: String, lvl: int, diff: int) -> Array:
	var drop: Dictionary = Defs.DROPS[kind]
	var t: int = clampi(lvl - 1, 0, Defs.MAX_LEVEL - 1)
	var w: Array = []
	for i in 5:
		w.append(int(drop["min"][i]) + (int(drop["max"][i]) - int(drop["min"][i])) * t / (Defs.MAX_LEVEL - 1))
	if lvl < Defs.MIN_LEGENDARY_LEVEL:
		w[3] = int(w[3]) + int(w[4])
		w[4] = 0
	var before: int = int(w[1]) + int(w[2]) + int(w[3]) + int(w[4])
	var more: int = 10000 + int(hs["drop_bp"]) + int(Defs.DIFFICULTIES[diff]["loot_bp"]) * lvl
	w[1] = int(w[1]) * more / 10000
	for i in [2, 3, 4]:
		w[i] = int(w[i]) * more / 10000 * (10000 + _find("mf_bp", 0)) / 10000
	w[0] = maxi(0, int(w[0]) - (int(w[1]) + int(w[2]) + int(w[3]) + int(w[4]) - before))
	if diff >= 1:


		var gone: int = int(w[1]) + int(w[2])
		var add3: int = int(w[3]) * (Defs.RARE_ONLY_MULT_BP - 10000) / 10000
		w[0] = maxi(0, int(w[0]) + gone - add3)
		w[1] = 0
		w[2] = 0
		w[3] = int(w[3]) + add3
	if is_endless() and diff == EndlessData.DIFF:

		w[1] = 0
		w[2] = 0
		w[3] = (int(w[3]) + int(w[4])) * EndlessData.LEG_MULT
		w[4] = int(w[4]) * EndlessData.LEG_MULT


	w[3] = int(w[3]) + int(w[4]) * 7 / 10
	w[0] = int(w[0]) + int(w[4]) - int(w[4]) * 7 / 10
	w[4] = 0

	var cut: int = 0
	for i in [1, 2, 3]:
		var keep: int = int(w[i]) * (Defs.RARE_DROP_PCT if i == 3 else Defs.GEAR_DROP_PCT) / 100
		cut += int(w[i]) - keep
		w[i] = keep
	w[0] = int(w[0]) + cut
	return w


func _add_gold(n: int, with_bonus: bool) -> int:
	if with_bonus:
		n = Sim.mulq(n, (10000 + _find("gf_bp", 1) + CompData.bonus_bp(st.get("shop"), "gold")), 10000)
	st["hero"]["gold"] = int(st["hero"]["gold"]) + n
	st["stats"]["gold"] = int(st["stats"]["gold"]) + n
	return n


func _gain_xp(xp: int) -> void :
	var h: Dictionary = st["hero"]
	st["stats"]["xp"] = int(st["stats"]["xp"]) + xp
	var top: int = mini(cap_level, Defs.MAX_LEVEL)
	if int(h["lvl"]) < Defs.MAX_LEVEL:
		if int(h["lvl"]) >= top:
			h["xp"] = 0
			return
		h["xp"] = int(h["xp"]) + xp
		xp = 0
		while int(h["lvl"]) < top and int(h["xp"]) >= Defs.xp_need(int(h["lvl"])):
			h["xp"] = int(h["xp"]) - Defs.xp_need(int(h["lvl"]))
			h["lvl"] = int(h["lvl"]) + 1
			_auto_slot()
			recompute()

			h["hp"] = hs["max_hp"]
			st["mana"] = hs["max_mana"]
			st["potions"] = max_potions()
			events.append({"e": "lvl", "lvl": h["lvl"]})
			_check_gates()
		if int(h["lvl"]) < Defs.MAX_LEVEL:
			if int(h["lvl"]) >= top:
				h["xp"] = 0
			return

		xp = int(h["xp"])
		h["xp"] = 0

	h["pxp"] = int(h["pxp"]) + xp
	while int(h["pxp"]) >= Defs.paragon_xp_need(int(h["plvl"])):
		h["pxp"] = int(h["pxp"]) - Defs.paragon_xp_need(int(h["plvl"]))
		h["plvl"] = int(h["plvl"]) + 1
		events.append({"e": "plvl", "lvl": h["plvl"]})


func _enemy_turn() -> void :
	var h: Dictionary = st["hero"]
	var enemies: Array = st["enemies"]
	_tick_ezones()
	if int(h["hp"]) <= 0:
		return
	for i in enemies.size():
		var e: Dictionary = enemies[i]
		if int(e["hp"]) <= 0 or e.get("dorm", false) or e.get("hold", false):
			continue
		if e.has("ten_t"):
			e["ten_t"] = int(e["ten_t"]) - 1
			if int(e["ten_t"]) <= 0:
				e.erase("ten_t")
				e.erase("ten")
				e.erase("ts")
		var fx: Dictionary = e.get("fx", {})
		var stunned: = false
		var slow_aspd: = 0
		var slow_move: = 0
		for sid: String in fx:
			var s: Dictionary = Defs.STATUS[sid]
			match str(s["kind"]):
				"cc":
					stunned = true
				"root":
					slow_move = 100
				"slow":
					slow_aspd = maxi(slow_aspd, int(s["aspd"]) * int(fx[sid][2]) / 10000)
					slow_move = maxi(slow_move, int(s["move"]) * int(fx[sid][2]) / 10000)
		if not fx.is_empty():
			_tick_status(e, i)
			if int(e["hp"]) <= 0:
				continue

		var bf: Dictionary = e["bf"]
		if not bf.is_empty():
			for sid: String in bf.keys():
				var cur: Array = bf[sid]
				cur[0] = int(cur[0]) - Defs.TICK_MS
				if sid == "regen":
					cur[2] = int(cur[2]) + Defs.TICK_MS
					if int(cur[2]) >= 1000:
						cur[2] = 0
						e["hp"] = mini(int(e["mhp"]), int(e["hp"]) + int(e["mhp"]) * int(DeskData.ESTATUS["regen"]["regen_bp"]) / 10000)
				if int(cur[0]) <= 0:
					bf.erase(sid)
		_enemy_phase(e)
		var cds: Dictionary = e["cds"]
		for aid: String in cds.keys():
			cds[aid] = int(cds[aid]) - Defs.TICK_MS
			if int(cds[aid]) <= 0:
				cds.erase(aid)
		if stunned:
			continue

		var aspd: int = int(e["aspd"]) + (int(DeskData.ESTATUS["howl"]["aspd"]) if bf.has("howl") else 0)
		var ch_gain: int = aspd * Defs.TICK_MS * (100 - mini(90, slow_aspd)) / 100
		e["ch"] = mini(ENEMY_READY + ch_gain - 1, int(e["ch"]) + ch_gain)

		if e.has("chan"):
			var ch: Array = e["chan"]
			var cad: Dictionary = DeskData.EABIL[str(ch[0])]
			ch[1] = int(ch[1]) - Defs.TICK_MS
			ch[2] = int(ch[2]) + Defs.TICK_MS
			if int(ch[2]) >= int(cad["chan"][1]):
				ch[2] = int(ch[2]) - int(cad["chan"][1])
				_enemy_fx(i, e, str(ch[0]))
				if int(h["hp"]) <= 0:
					return
			if int(ch[1]) <= 0:
				e.erase("chan")
		if int(e["lock"]) > 0:
			e["lock"] = int(e["lock"]) - Defs.TICK_MS
			continue

		var cast: = ""
		for aid: String in e["ab"]:
			var ead: Dictionary = DeskData.EABIL[aid]
			if ead.get("death", false):
				continue
			if ead["basic"]:
				if int(e["ch"]) < ENEMY_READY:
					continue
			elif cds.has(aid):
				continue
			if not in_range(e, int(ead["range"])):
				continue
			cast = aid
			break
		if cast != "":
			_enemy_cast(i, e, cast, aspd)
			if int(h["hp"]) <= 0:
				return
			continue

		if slow_move < 100 and not in_range(e, int(DeskData.EABIL[str(e["ab"][0])]["range"]), Defs.ENGAGE_PCT):
			_enemy_move(i, e, slow_move)
	_resolve_kills()





func _enemy_move(i: int, e: Dictionary, slow_move: int) -> void :
	var enemies: Array = st["enemies"]
	var stop: int = (int(DeskData.EABIL[str(e["ab"][0])]["range"]) + _touch(e)) * Defs.ENGAGE_PCT / 100
	if int(e.get("lsw", 0)) > 0:
		e["lsw"] = int(e["lsw"]) - Defs.TICK_MS
	e["mv"] = int(e.get("mv", 0)) + int(e["mvp"]) * (100 - mini(90, slow_move)) / 100
	var steps: int = int(e["mv"]) / 100
	e["mv"] = int(e["mv"]) % 100
	var limit: int = maxi(stop, _lane_front(i, e, int(e["lane"])))
	var want: int = maxi(limit, int(e["dist"]) - steps)
	if want < int(e["dist"]):
		e["dist"] = want
		e.erase("wait")
		return
	if int(e["dist"]) <= stop:
		return

	if not e.has("wait"):
		e["wait"] = rng.range_i(10, 25) * 100
	e["wait"] = int(e["wait"]) - Defs.TICK_MS
	if int(e["wait"]) > 0 or int(e.get("lsw", 0)) > 0:
		return
	var best: = -1
	var best_front: int = int(e["dist"]) - 10
	for lane in DeskData.LANES:
		if lane == int(e["lane"]):
			continue
		var front: int = maxi(stop, _lane_front(i, e, lane))
		if front <= best_front and (best < 0 or front < best_front or absi(lane - int(e["lane"])) < absi(best - int(e["lane"]))):
			best = lane
			best_front = front
	if best >= 0:
		e["lane"] = best
		e["lsw"] = 1000
		e.erase("wait")
	else:
		e["wait"] = rng.range_i(10, 25) * 100




func _lane_front(i: int, e: Dictionary, lane: int) -> int:
	var enemies: Array = st["enemies"]
	var front: = 0
	for j in enemies.size():
		var o: Dictionary = enemies[j]
		if j == i or int(o["hp"]) <= 0 or int(o["lane"]) != lane or int(o["dist"]) > int(e["dist"]):
			continue
		if int(o["dist"]) == int(e["dist"]) and j > i:
			continue
		front = maxi(front, int(o["dist"]) + (int(e.get("sp", 10)) + int(e["size"]) + int(o["size"])) * 8 / 10)
	return front




func _enemy_phase(e: Dictionary) -> void :
	var phases: Array = Defs.MOBS[e["t"]]["phases"]
	if phases.is_empty():
		return
	var idx: int = phases.size() - 1
	for k in phases.size():
		if int(e["hp"]) * 100 >= int(e["mhp"]) * int(phases[k][0]):
			idx = k
			break
	if idx > int(e["ph"]):
		e["ph"] = idx
		var keep: Array = []
		for aid: String in e["ab"]:
			if aid.begins_with("Dk"):
				keep.append(aid)
		e["ab"] = phases[idx][1] + keep
		e["cds"] = {}



func _enemy_dmg(e: Dictionary) -> int:
	var d: int = e["dmg"]
	var bf: Dictionary = e["bf"]
	if int(e.get("ur", 0)) > 0:
		d = Sim.mulq(d, (100 + int(e["ur"]) * int(uber_def().get("rage_pct", 0))), 100)
	if bf.has("scaleup"):
		d = Sim.mulq(d, (100 + int(DeskData.ESTATUS["scaleup"]["dmg_pct"]) * int(bf["scaleup"][1])), 100)

	var rtr: Dictionary = _trait_with(e, "rage_at")
	if not rtr.is_empty() and int(e["hp"]) * 100 < int(e["mhp"]) * int(rtr["rage_at"]):
		d = Sim.mulq(d, int(rtr["rage_dmg"]), 100)
	if int(e.get("sl", 0)) > 0:
		d = Sim.mulq(d, EndlessData.SH_DMG_PCT, 100)
	return d




func _enemy_cast(i: int, e: Dictionary, aid: String, aspd: int) -> void :
	var ead: Dictionary = DeskData.EABIL[aid]
	var stand: int = ead["stand"]
	if ead["basic"]:
		e["ch"] = int(e["ch"]) - ENEMY_READY
		stand = stand * 1000 / maxi(100, aspd)
	else:
		e["cds"][aid] = int(ead["cd"])
		events.append({"e": "ecast", "i": i, "id": aid})
	if stand > 0:
		e["lock"] = stand
	if ead.has("self"):
		_enemy_buff(e, str(ead["self"]))
	if ead.has("chan"):
		e["chan"] = [aid, int(ead["chan"][0]), 0]
		return
	_enemy_fx(i, e, aid)




func _enemy_fx(i: int, e: Dictionary, aid: String) -> void :
	var ead: Dictionary = DeskData.EABIL[aid]
	var h: Dictionary = st["hero"]
	var enemies: Array = st["enemies"]
	var landed: = true
	var had_dmg: = false
	for f: Array in ead["fx"]:
		if str(f[0]) == "dmg":
			had_dmg = true
			if not _enemy_hit(i, e, int(f[1]), str(f[2]), bool(f[3]), int(f[4]), true, bool(ead.get("proj", false)), aid):
				landed = false
			if int(h["hp"]) <= 0:
				return
	for f: Array in ead["fx"]:
		match str(f[0]):
			"st":
				var sid: String = f[1]
				if str(DeskData.ESTATUS[sid]["on"]) == "self":
					_enemy_buff(e, sid)
				elif (landed or not had_dmg) and (int(f[2]) >= 10000 or rng.chance_bp(int(f[2]))):
					_hero_status(sid, e)
			"heal":
				var target: Dictionary = e
				if str(f[2]) == "ally":
					var allies: Array = []
					for j in enemies.size():
						if j != i and int(enemies[j]["hp"]) > 0:
							allies.append(j)
					if not allies.is_empty():
						target = enemies[int(rng.pick(allies))]
				var amount: int = int(target["mhp"]) * int(f[1]) / 10000
				target["hp"] = mini(int(target["mhp"]), int(target["hp"]) + amount)
				events.append({"e": "eheal", "i": enemies.find(target), "n": amount})
			"zone":
				st["ezones"].append({"i": i, "t": int(f[1]), "n": int(f[2]), "iv": int(f[3]), "pm": int(f[4]), "dt": str(f[5]), 
					"dmg": _enemy_dmg(e), "lvl": int(e["lvl"])})
			"revive":

				for j in enemies.size():
					var o: Dictionary = enemies[j]
					if j != i and int(o["hp"]) <= 0 and not o["boss"] and not o.get("mini", false):
						o["hp"] = o["mhp"]
						o["dead"] = false
						o["rev"] = true
						_claim(["rv", j])
						o["dist"] = int(e["dist"])
						o["ch"] = 0
						o["cds"] = {}
						o["lock"] = 0
						o.erase("fx")
						events.append({"e": "erevive", "i": j})
			"dash":
				e["dist"] = mini(int(e["dist"]), (int(DeskData.EABIL[str(e["ab"][0])]["range"]) + _touch(e)) * Defs.ENGAGE_PCT / 100)






func _enemy_hit(i: int, e: Dictionary, pm: int, type: String, can_crit: bool, base: int, direct: bool, proj: bool, aid: String = "") -> bool:
	var h: Dictionary = st["hero"]
	if bfv("invuln") > 0:
		events.append({"e": "miss", "i": i, "k": "block"})
		return false
	if direct and not _amod("a_sure"):
		var dodge: int = cur_dodge()
		if dodge > 0 and rng.chance_bp(dodge):
			events.append({"e": "miss", "i": i, "k": "dodge"})
			if int(hs.get("lodge", 0)) > 0:
				_heal(int(hs.get("lodge", 0)))
			if rules.has("dodge"):
				var dc: = {"e": e, "ranged": bool(e["ranged"]), "hits": []}
				_fire("dodge", "", dc)
				if not dc["hits"].is_empty():
					events.append({"e": "skill", "id": "", "hits": dc["hits"], "tick": true})
			return false
	var d: int = base + _enemy_dmg(e) * pm / 1000

	var fx: Dictionary = e.get("fx", {})
	var pre_bp: = 10000
	for sid: String in fx:
		if str(Defs.STATUS[sid]["kind"]) == "weak":
			var wk: int = mini(90, int(Defs.STATUS[sid]["pct"]) * int(fx[sid][2]) / 10000)
			d = maxi(1, Sim.mulq(d, (100 - wk), 100))
			pre_bp = Sim.mulq(pre_bp, (100 - wk), 100)
	var crit_bp: int = int(e.get("crit", 0))
	if e["bf"].has("frenzy"):
		crit_bp += int(DeskData.ESTATUS["frenzy"]["crit_bp"]) * int(e["bf"]["frenzy"][1])
	var ecrit: bool = can_crit and crit_bp > 0 and rng.chance_bp(mini(Defs.CAP_CRIT_BP, crit_bp))
	if ecrit:
		d = Sim.mulq(d, (10000 + int(e.get("critdmg", 15000)) * (10000 - int(hs["critres_bp"])) / 10000), 10000)
	d = Sim.mulq(d, _spread(), 1000)
	if int(hs.get("bigdr_bp", 0)) > 0 and big(e):
		d = maxi(1, Sim.mulq(d, (10000 - int(hs.get("bigdr_bp", 0))), 10000))
		pre_bp = Sim.mulq(pre_bp, (10000 - int(hs.get("bigdr_bp", 0))), 10000)
	_pierce = str(e.get("tr", "")) == "u_pierce" or _amod("a_pierce")
	var dealt: int = _hero_take(d, type, int(e["lvl"]), -1, pre_bp)
	_pierce = false
	if dealt > 0 and int(st["hero"]["hp"]) > 0 and _amod("a_crush"):

		var cr: int = maxi(1, int(hs["max_hp"]) / 10000 * EndlessData.A_CRUSH_BP + int(hs["max_hp"]) % 10000 * EndlessData.A_CRUSH_BP / 10000)
		if cr >= int(st["hero"]["hp"]) and bfv("nodeath") > 0:
			cr = int(st["hero"]["hp"]) - 1
		if st.get("beast", false):
			cr = 0
		st["hero"]["hp"] = int(st["hero"]["hp"]) - cr
		dealt += cr
	if dealt > 0 and int(st["hero"]["hp"]) > 0 and _amod("a_venom"):
		for _vi in EndlessData.A_VENOM_STACKS:
			_hero_status("e_poison", e)
	if dealt > 0 and str(e.get("tr", "")) == "u_prism" and int(st["hero"]["hp"]) > 0:

		for psid: String in ["e_burn", "e_chill", "e_poison"]:
			_hero_status(psid, e)
	var hc_first: int = _hc_last


	var extra: = 0
	var extra_t: = ""
	if type == "physical" and int(h["hp"]) > 0:
		var inf: Array = Defs.infusion(int(st["zone"]), int(st["depth"]), difficulty())
		if int(inf[1]) > 0:
			extra_t = str(inf[0])

			var hc_left: = -1
			if _tlh("kon_hitcap") and _hc_armed:
				hc_left = maxi(0, maxi(1, int(hs["max_hp"]) * tv("kon_hitcap", "cap") / 10000) - hc_first)
			if hc_left != 0:
				extra = _hero_take(maxi(1, Sim.mulq(d, int(inf[1]), 100)), extra_t, int(e["lvl"]), hc_left, pre_bp)
			dealt += extra
	var hit_ev: = {"e": "eatk", "i": i, "d": dealt, "c": ecrit, "t": type, "p": proj, "a": aid}
	if extra > 0:
		hit_ev["x"] = extra
		hit_ev["xt"] = extra_t
	events.append(hit_ev)

	var ltr: Dictionary = _trait_with(e, "leech") if dealt > 0 else {}
	if not ltr.is_empty() and int(e["hp"]) > 0 and int(e["hp"]) < int(e["mhp"])\
	and int(e.get("lc", 0)) < int(ltr["leech_max"]):
		var back: int = mini(int(e["mhp"]) - int(e["hp"]), maxi(1, int(e["mhp"]) * int(ltr["leech"]) / 100))
		e["hp"] = int(e["hp"]) + back
		e["lc"] = int(e.get("lc", 0)) + 1
		events.append({"e": "eheal", "i": i, "n": back})

	var thorns: int = cur_thorns() if direct else 0
	if thorns > 0 and int(e["hp"]) > 0:
		if _tlh("thorn_crit") and rng.chance_bp(crit_nohit()):
			thorns = Sim.mulq(thorns, (10000 + int(hs["critdmg_bp"]) + bfv("critdmg_bp")), 10000)
		if _tlh("u_thorns3") and rng.chance_bp(3000):
			thorns *= 3
		events.append({"e": "thorns", "i": i, "d": _enemy_take(e, thorns, "physical")})

		if _tlh("thorn_splash"):
			for j in st["enemies"].size():
				var near_e: Dictionary = st["enemies"][j]
				if j != i and int(near_e["hp"]) > 0 and _gap(near_e, e) <= 30 + int(near_e.get("size", 4)):
					events.append({"e": "thorns", "i": j, "d": _enemy_take(near_e, thorns, "physical")})
	if int(h["hp"]) > 0 and rules.has("hurt"):
		var hc: = {"e": e, "ranged": bool(e["ranged"]), "crit": ecrit, "dmg": dealt, "hits": []}
		_fire("hurt", "", hc)
		if not hc["hits"].is_empty():
			events.append({"e": "skill", "id": "", "hits": hc["hits"], "tick": true})
	if int(h["hp"]) <= 0:
		_hero_die(str(e["t"]))
	return true







var _hc_last: = 0

var _hc_armed: = false




var _pierce: = false


func _hero_take(d: int, type: String, attacker_lvl: int, cap_left: int = -1, pre_bp: int = 10000) -> int:
	var h: Dictionary = st["hero"]
	var tc: Dictionary = st["tc"]
	if st["hfx"].has("e_vuln"):
		d = Sim.mulq(d, (100 + Defs.VULNERABLE_PCT), 100)
	var raw: int = d * 10000 / maxi(1, pre_bp)
	var def: int = int(hs["mres"]) * (10000 + bfv("mres_bp")) / 10000
	if type == "physical":
		def = int(hs["armor"]) * (10000 + bfv("armor_bp")) / 10000
	var arm: int = Defs.armor_reduction_bp(def, attacker_lvl)
	d = Sim.mulq(d, (10000 - arm), 10000)
	var res: int = clampi(int(hs.get("res_%s_bp" % type, 0)), 0, Defs.CAP_RES_BP)
	if res > 0:
		d = Sim.mulq(d, (10000 - res), 10000)

	var dr: int = bfv("dr_bp") + int(hs.get("dr_bp", 0))
	if not tcs.is_empty():
		dr += cond_stat("dr_bp")
	if dr != 0:

		d = Sim.mulq(d, (10000 - clampi(dr, -10000, Defs.CAP_DR_BP)), 10000)

	var rest: int = maxi(1, pre_bp) * (10000 - arm) / 10000 * (10000 - res) / 10000 * (10000 - clampi(dr, -10000, Defs.CAP_DR_BP)) / 10000
	if rest < Defs.DMG_KNEE_BP:
		d = maxi(d, Sim.mulq(raw, Defs.dmg_after_floor_bp(rest), 10000))
	d = maxi(1, d)



	var hc_on: bool = _tlh("kon_hitcap") and (cap_left >= 0 or not tc.has("kon_hitcap"))
	if cap_left < 0:
		_hc_armed = hc_on
	if hc_on:
		var lim: int = maxi(1, int(hs["max_hp"]) * tv("kon_hitcap", "cap") / 10000) if cap_left < 0 else cap_left
		if d > lim:
			d = lim
			tc["kon_hitcap"] = Defs.HITCAP_ICD_MS
	_hc_last = d

	if int(st["shield"]) > 0 and not _pierce:
		var order: Array = st["sh"].keys()
		order.reverse()
		for sid: String in order:


			if not st["sh"].has(sid):
				continue
			var soak: int = mini(int(st["sh"][sid]), d)
			st["sh"][sid] = int(st["sh"][sid]) - soak
			d -= soak
			if int(st["sh"][sid]) <= 0:
				st["sh"].erase(sid)


				_unbuff(sid, true)
		var left: = 0
		for sid: String in st["sh"]:
			left += int(st["sh"][sid])
		st["shield"] = left
	if d >= int(h["hp"]):

		if bfv("nodeath") > 0:
			d = int(h["hp"]) - 1
		elif rules.has("fatal") and not st["tc"].has("fatal_any"):
			var fc: = {"saved": false}
			_fire("fatal", "", fc)
			if fc["saved"]:
				d = 0
				st["tc"]["fatal_any"] = Defs.FATAL_SHARED_MS
	if st.get("beast", false):
		d = 0
	h["hp"] = int(h["hp"]) - d
	if d > 0 and int(h["hp"]) > 0:
		_potion_auto()
	return d




func _hero_die(by: String = "") -> void :
	if str(st["phase"]) == "dead":
		return
	_claim(["hd"])
	lt = int(st["tick"])
	dead_at = lt
	st["slain"] = by
	st["hero"]["hp"] = 0
	st["phase"] = "dead"
	st["phase_t"] = dead_ticks()
	st["hfx"] = {}
	st["ezones"] = []
	st["stats"]["deaths"] = int(st["stats"]["deaths"]) + 1
	st["deaths_row"] = int(st["deaths_row"]) + 1
	events.append({"e": "hdie", "by": by, "row": int(st["deaths_row"])})

	_elixir_end("death")





func _hero_status(sid: String, e: Dictionary) -> void :
	var es: Dictionary = DeskData.ESTATUS[sid]
	var hfx: Dictionary = st["hfx"]
	var cur: Array = hfx.get(sid, [0, 0, 0, 0, 1])
	if es.has("dot"):
		var per: int = maxi(1, _enemy_dmg(e) * int(es["dot"][0]) / 1000)
		if es["dot"][3]:
			if int(cur[1]) <= 0:
				cur[2] = per
				cur[3] = int(es["dot"][1])
			cur[1] = mini(int(es["max"]), int(cur[1]) + 1)
		else:
			if int(cur[1]) > 0 and per < int(cur[2]):
				return
			if int(cur[1]) <= 0:
				cur[3] = int(es["dot"][1])
			cur[1] = 1
			cur[2] = per
		cur[4] = int(e["lvl"])
	else:
		cur[1] = 1
	cur[0] = int(es["ms"])
	hfx[sid] = cur
	events.append({"e": "hfx", "s": sid})




func _tick_hfx() -> void :
	var hfx: Dictionary = st["hfx"]
	for sid: String in hfx.keys():
		var cur: Array = hfx[sid]
		var es: Dictionary = DeskData.ESTATUS[sid]
		if es.has("dot"):
			cur[3] = int(cur[3]) - Defs.TICK_MS
			if int(cur[3]) <= 0:
				cur[3] = int(cur[3]) + int(es["dot"][1])
				var d: int = _hero_take(int(cur[2]) * int(cur[1]), str(es["dot"][2]), int(cur[4]))
				events.append({"e": "hdot", "d": d, "s": sid})
				if int(st["hero"]["hp"]) <= 0:
					_hero_die(sid)
					return
		cur[0] = int(cur[0]) - Defs.TICK_MS
		if int(cur[0]) <= 0:
			hfx.erase(sid)



func _enemy_buff(e: Dictionary, sid: String) -> void :
	var es: Dictionary = DeskData.ESTATUS[sid]
	var cur: Array = e["bf"].get(sid, [0, 0, 0])
	cur[0] = int(es["ms"])
	cur[1] = mini(int(es["max"]), int(cur[1]) + 1)
	e["bf"][sid] = cur




func _tick_ezones() -> void :
	var zones: Array = st["ezones"]
	if zones.is_empty():
		return
	var keep: Array = []
	for z: Dictionary in zones:
		z["t"] = int(z["t"]) - Defs.TICK_MS
		if int(z["t"]) <= 0 and int(z["n"]) > 0 and int(st["hero"]["hp"]) > 0:
			z["n"] = int(z["n"]) - 1
			z["t"] = int(z["t"]) + int(z["iv"])
			if bfv("invuln") > 0:
				events.append({"e": "miss", "i": int(z["i"]), "k": "block"})
			else:
				var d: int = int(z["dmg"]) * int(z["pm"]) / 1000 * _spread() / 1000
				var dealt: int = _hero_take(d, str(z["dt"]), int(z["lvl"]))
				events.append({"e": "eatk", "i": int(z["i"]), "d": dealt, "c": false, "t": str(z["dt"]), "z": true})
				if int(st["hero"]["hp"]) <= 0:
					_hero_die(str(st["enemies"][int(z["i"])]["t"]) if int(z["i"]) < st["enemies"].size() else "")
					return
		if int(z["n"]) > 0:
			keep.append(z)
	st["ezones"] = keep



func _ability_xp() -> void :
	var up: = false
	var g: Array = gems()
	var slots: = ability_slots()
	for i in g.size():
		if str(slots[i]) == "":
			continue
		var stones: Array = [g[i]["g"]]
		for j in mini(stone_sockets(int(g[i]["g"]["gl"])), Defs.STONE_SOCKETS):
			if g[i]["s"][j] != null:
				stones.append(g[i]["s"][j])
		for it: Dictionary in stones:
			if Items.is_support(it):
				continue
			var gl: int = int(it["gl"])
			if gl >= Defs.MAX_ABILITY_LEVEL:
				continue
			it["gx"] = int(it.get("gx", 0)) + 1
			if int(it["gx"]) >= Defs.ability_xp_need(gl):
				it["gx"] = 0
				it["gl"] = gl + 1
				events.append({"e": "ablvl", "id": str(it["sg"]), "lvl": gl + 1})
				up = true
	if up:
		recompute()




func _end_effects(spin: bool = false) -> void :
	if not (spin and not st["chan"].is_empty() and Defs.ABILITIES.has(str(st["chan"]["id"])) and Defs.ABILITIES[str(st["chan"]["id"])].get("keep", false)):
		st["chan"] = {}
	st["zones"] = []


func _wave_cleared() -> void :
	_claim(["wc"])
	lt = int(st["tick"])
	st["enemies"] = []
	st["ezones"] = []
	_end_effects(true)
	st["phase"] = "travel"
	st["phase_t"] = Defs.TRAVEL_TICKS

	st["wt"] = maxi(0, Defs.WAVE_BETWEEN_MS + rng.range_i( - Defs.WAVE_RANDOM_MS / 100, Defs.WAVE_RANDOM_MS / 100) * 100)
	if int(st["wave"]) < cur_waves():
		events.append({"e": "wave"})
		return
	if is_uber():
		_uber_done()
		return
	if is_endless():
		_endless_done()
		return

	var zone: int = st["zone"]
	var depth: int = st["depth"]
	st["wave"] = 0
	st["deaths_row"] = 0
	if st.has("adv_at") and zone * 10 + depth >= int(st["adv_at"]):

		st.erase("adv_at")
		st["adv_fail"] = 0

	if lfv("f_recover") > 0:
		st["hero"]["hp"] = hs["max_hp"]
	var unlocked: Array = unlocked_arr()
	if depth < Defs.DEPTHS_PER_ZONE:
		unlocked[zone - 1] = maxi(int(unlocked[zone - 1]), depth + 1)

	var key: = _rec_key(zone, depth, -1)
	var rec: Array = st["rec"].get(key, [0, 0])
	var first: bool = int(rec[0]) == 0
	var took: int = int(st["tick"]) - int(st["run"]["t0"])
	var best: bool = int(rec[1]) == 0 or took < int(rec[1])
	st["rec"][key] = [int(rec[0]) + 1, took if best else int(rec[1])]



	if depth == Defs.DEPTHS_PER_ZONE:
		_check_gates()
		var need: int = next_gate()
		if need > 0 and first:
			events.append({"e": "gate", "lvl": need})
	var s: Dictionary = st["stats"]
	var run: Dictionary = st["run"]
	st["last"] = {"t": took, "gold": int(s["gold"]) - int(run["gold"]), "xp": int(s["xp"]) - int(run["xp"]), 
		"items": int(s["items"]) - int(run["items"]), "kills": int(s["kills"]) - int(run["kills"]), 
		"first": first, "best": best and not first, "n": int(rec[0]) + 1, "keys": int(run.get("keys", 0)), 
		"cor": corrupted(), "shard": str(run.get("shard", ""))}
	if corrupted():

		st["stats"]["cor"] = int(st["stats"].get("cor", 0)) + 1
		st["cor"] = 0
		events.append({"e": "cleansed"})
	events.append({"e": "depth", "zone": zone, "depth": depth, "first": first, "best": best and not first})
	st["phase"] = "done"
	st["phase_t"] = Defs.RERUN_TICKS

	if key_blocked():
		events.append({"e": "nokey"})








const ADV_DEATHS: = 3
const ADV_HOLD: Array[int] = [5, 10, 20]



func _stage_after() -> Array:
	var nz: int = int(st["zone"])
	var nd: int = int(st["depth"]) + 1
	if nd > Defs.DEPTHS_PER_ZONE:
		nz += 1
		nd = 1
	if nz > Defs.ZONE_COUNT or nd > int(unlocked_arr()[nz - 1]):
		return []
	return [nz, nd]



func _advance_ok() -> bool:
	if is_uber():
		return false
	if is_endless():
		return st.get("adv", false) and int(st.get("adv_hold", 0)) <= 0 and int(st["endless"]) < endless_pick_max()
	if not st.get("adv", false) or int(st.get("adv_hold", 0)) > 0:

		if not (st.get("adv", false) and Defs.stage_needs_key(int(st["zone"]), int(st["depth"])) and keys() < 1):
			return false
	var nx: Array = _stage_after()
	if not nx.is_empty() and not (Defs.stage_needs_key(int(nx[0]), int(nx[1])) and keys() < 1):
		return true

	var needs_here: bool = Defs.stage_needs_key(int(st["zone"]), int(st["depth"])) and keys() < 1
	var needs_next: bool = not nx.is_empty() and Defs.stage_needs_key(int(nx[0]), int(nx[1])) and keys() < 1
	return (needs_here or needs_next) and int(st["depth"]) != Defs.MINI_DEPTH and int(unlocked_arr()[int(st["zone"]) - 1]) >= Defs.MINI_DEPTH



func advance_target() -> Array:
	if not _advance_ok():
		return []
	if is_endless():
		return EndlessData.zd(int(st["endless"]) + 1)
	var nx: Array = _stage_after()
	if not nx.is_empty() and not (Defs.stage_needs_key(int(nx[0]), int(nx[1])) and keys() < 1):
		return nx
	return [int(st["zone"]), Defs.MINI_DEPTH]




func _advance() -> void :
	if not st.get("adv", false):
		return
	if not _advance_ok():
		if int(st.get("adv_hold", 0)) > 0:
			st["adv_hold"] = int(st["adv_hold"]) - 1
		return
	if int(st.get("adv_hold", 0)) > 0:
		st["adv_hold"] = 0
	if is_endless():
		_endless_set(int(st["endless"]) + 1)
		st["deaths_row"] = 0
		events.append({"e": "adv", "zone": int(st["zone"]), "depth": int(st["depth"]), "back": false, "why": "next", "en": int(st["endless"])})
		return
	var to: Array = advance_target()
	var for_key: bool = int(to[0]) == int(st["zone"]) and int(to[1]) == Defs.MINI_DEPTH and int(to[1]) != int(st["depth"]) + 1
	st["zone"] = int(to[0])
	st["depth"] = int(to[1])
	st["deaths_row"] = 0
	events.append({"e": "adv", "zone": int(st["zone"]), "depth": int(st["depth"]), "back": for_key, "why": "key" if for_key else "next"})



func _retreat() -> void :
	if not st.get("adv", false) or not st["auto"]:
		return
	if is_endless():

		if int(st["deaths_row"]) < ADV_DEATHS or int(st["endless"]) <= 1:
			return
		var en_at: int = int(st["endless"])
		_endless_set(en_at - 1)
		var en_f: int = mini(ADV_HOLD.size(), int(st.get("adv_fail", 0)) + 1)
		st["adv_fail"] = en_f
		st["adv_hold"] = ADV_HOLD[en_f - 1]
		st["deaths_row"] = 0
		events.append({"e": "adv", "zone": int(st["zone"]), "depth": int(st["depth"]), "back": true, "why": "deaths", "en": int(st["endless"])})
		return
	var z: int = int(st["zone"])
	var d: int = int(st["depth"])
	var why: = "deaths"
	if Defs.stage_needs_key(z, d) and keys() < 1 and int(unlocked_arr()[z - 1]) >= Defs.MINI_DEPTH:
		st["depth"] = Defs.MINI_DEPTH
		why = "key"
	elif int(st["deaths_row"]) >= ADV_DEATHS and (d > 1 or z > 1):
		if d > 1:
			st["depth"] = d - 1
		else:
			st["zone"] = z - 1
			st["depth"] = Defs.DEPTHS_PER_ZONE - 1
		var fails: int = mini(ADV_HOLD.size(), int(st.get("adv_fail", 0)) + 1)
		st["adv_fail"] = fails
		st["adv_hold"] = ADV_HOLD[fails - 1]
		st["adv_at"] = z * 10 + d
	else:
		return
	st["deaths_row"] = 0
	events.append({"e": "adv", "zone": int(st["zone"]), "depth": int(st["depth"]), "back": true, "why": why})


func _run_start() -> void :
	var s: Dictionary = st["stats"]
	st["run"] = {"t0": int(st["tick"]), "gold": int(s["gold"]), "xp": int(s.get("xp", 0)), "items": int(s["items"]), "kills": int(s["kills"]), "keys": 0}





func _check_gates() -> void :
	var lvl: int = int(st["hero"]["lvl"])
	for d in Defs.DIFFICULTIES.size():
		if not diff_open(d):
			continue
		var arr: Array = unlocked_arr(d)
		for z in range(1, mini(Defs.ZONE_COUNT, cap_zone)):
			if int(arr[z]) < 1 and stage_clears(z, Defs.DEPTHS_PER_ZONE, d) > 0 and lvl >= Defs.zone_req_level(z + 1, d):
				arr[z] = 1
				events.append({"e": "unlock", "zone": z + 1, "d": d})
		if d + 1 <= cap_diff and d + 1 < Defs.DIFFICULTIES.size() and not diff_open(d + 1) and stage_clears(Defs.ZONE_COUNT, Defs.DEPTHS_PER_ZONE, d) > 0\
		and lvl >= Defs.zone_req_level(1, d + 1):
			unlocked_arr(d + 1)[0] = 1
			events.append({"e": "diff", "d": d + 1})







func veteran_boost(at_s: int = 0) -> void :
	var h: Dictionary = st["hero"]
	h["lvl"] = Defs.MAX_LEVEL
	h["xp"] = 0
	h["plvl"] = 0
	h["pxp"] = 0
	_check_gates()
	_auto_slot()
	recompute()
	h["hp"] = hs["max_hp"]
	st["vet"] = maxi(1, at_s)


func next_gate(zone: int = -1, d: int = -1) -> int:
	if zone < 0:
		zone = int(st["zone"])
	if d < 0:
		d = difficulty()
	if stage_clears(zone, Defs.DEPTHS_PER_ZONE, d) < 1:
		return 0
	var need: = 0
	if zone >= cap_zone and (zone < Defs.ZONE_COUNT or d >= cap_diff):
		return 0
	if zone < Defs.ZONE_COUNT:
		if int(unlocked_arr(d)[zone]) < 1:
			need = Defs.zone_req_level(zone + 1, d)
	elif d + 1 < Defs.DIFFICULTIES.size() and not diff_open(d + 1):
		need = Defs.zone_req_level(1, d + 1)
	return need if need > int(st["hero"]["lvl"]) else 0




func key_blocked() -> bool:
	return not is_uber() and not is_endless() and Defs.stage_needs_key(int(st["zone"]), int(st["depth"])) and keys() < 1 and (str(st["phase"]) == "done" or str(st["phase"]) == "nokey")






func _restart_depth(roll_corruption: bool = true) -> void :
	if is_uber() and uber_killed_today(str(st["uber"])):
		_uber_leave()
	elif is_uber() and uber_key_missing(str(st["uber"])):

		_uber_leave()
		events.append({"e": "ukey_out"})


	if not (str(st["phase"]) in ["done", "nokey"]):
		roll_corruption = false
	lt = int(st["tick"])
	st["cor"] = 0


	st["potions"] = max_potions()
	if is_uber() or is_endless():
		roll_corruption = false
	if cur_needs_key() and keys() < 1 and int(unlocked_arr()[int(st["zone"]) - 1]) >= Defs.MINI_DEPTH:


		st["depth"] = Defs.MINI_DEPTH
		st["deaths_row"] = 0
		events.append({"e": "nokey_back"})
	if cur_needs_key():
		if keys() < 1:
			st["enemies"] = []
			st["ezones"] = []
			st["wave"] = 0
			st["phase"] = "nokey"
			st["phase_t"] = 0
			st["h_ch"] = 0
			st["lock"] = 0
			st["gcd"] = 0
			_end_effects()
			events.append({"e": "nokey"})
			return
		st["keys"][difficulty()] = keys() - 1
		events.append({"e": "keyuse"})
	_roll_curse()
	st["enemies"] = []
	st["ezones"] = []
	st["wave"] = 0
	st["phase"] = "travel"
	st["phase_t"] = Defs.TRAVEL_TICKS
	st["wt"] = Defs.WAVE_INITIAL_MS
	st["h_ch"] = 0
	st["lock"] = 0
	st["gcd"] = 0
	_end_effects()

	if is_wyrm() and st["buffs"].has("glow"):
		_unbuff("glow")
		_buffs_changed()
	_run_start()









func is_uber() -> bool:
	return str(st.get("uber", "")) != "" and UberData.BOSSES.has(str(st["uber"]))



func is_endless() -> bool:
	return int(st.get("endless", 0)) > 0 and not is_uber()



func endless_open() -> bool:
	return Sim.cap_zone >= Defs.ZONE_COUNT and stage_clears(Defs.ZONE_COUNT, Defs.DEPTHS_PER_ZONE, EndlessData.DIFF) > 0


func endless_best() -> int:
	return int(st.get("eb", 0))



func endless_pick_max() -> int:
	return mini(EndlessData.MAX, endless_best() + 1)



func _roll_curse() -> void :
	var old: String = str(st.get("ecurse", ""))
	var nw: = ""
	if is_endless() and int(st.get("endless", 0)) >= EndlessData.CURSE_FROM:
		nw = EndlessData.curse_pick(mix32(int(st["tick"]) * 2654435761 ^ int(st["endless"]) * 7919))
	if nw == "":
		st.erase("ecurse")
	else:
		st["ecurse"] = nw
	if nw != old:
		recompute()


func endless_curse() -> String:
	return str(st.get("ecurse", "")) if is_endless() else ""


func endless_mods() -> Array:
	return EndlessData.mods(int(st.get("endless", 0))) if is_endless() else []



var _am_n: = -1
var _am: Array = []
func abyss_mods() -> Array:
	var n: int = int(st.get("endless", 0)) if is_endless() else 0
	if n != _am_n:
		_am_n = n
		_am = EndlessData.abyss_mods(n)
	return _am


func _amod(k: String) -> bool:
	return int(st.get("endless", 0)) >= EndlessData.ABYSS_FROM and is_endless() and abyss_mods().has(k)


func _endless_set(n: int) -> void :
	var z: Array = EndlessData.zd(n)
	st["endless"] = n
	st["diff"] = EndlessData.DIFF
	st["zone"] = int(z[0])
	st["depth"] = int(z[1])



func _trait_with(e: Dictionary, key: String) -> Dictionary:
	if e.has("tr") and Defs.TRAITS.has(str(e["tr"])) and Defs.TRAITS[str(e["tr"])].has(key):
		return Defs.TRAITS[str(e["tr"])]
	if is_endless():
		for m: String in endless_mods():
			if Defs.TRAITS[m].has(key):
				return Defs.TRAITS[m]
	return {}



func _endless_done() -> void :
	var n: int = int(st["endless"])
	st["wave"] = 0
	st["deaths_row"] = 0
	if lfv("f_recover") > 0:
		st["hero"]["hp"] = hs["max_hp"]
	var first: bool = n > endless_best()
	if first:
		st["eb"] = n
	var took: int = int(st["tick"]) - int(st["run"]["t0"])
	var s: Dictionary = st["stats"]
	var run: Dictionary = st["run"]
	st["last"] = {"t": took, "gold": int(s["gold"]) - int(run["gold"]), "xp": int(s["xp"]) - int(run["xp"]), 
		"items": int(s["items"]) - int(run["items"]), "kills": int(s["kills"]) - int(run["kills"]), 
		"first": first, "best": false, "n": 1, "keys": int(run.get("keys", 0)), "cor": false, "shard": "", "en": n}
	events.append({"e": "depth", "zone": int(st["zone"]), "depth": int(st["depth"]), "first": first, "best": false, "en": n})
	st["phase"] = "done"
	st["phase_t"] = Defs.RERUN_TICKS



func uber_def() -> Dictionary:
	var d: Dictionary = UberData.BOSSES.get(str(st.get("uber", "")), {})
	if uber_tune.is_empty() or d.is_empty():
		return d
	d = d.duplicate()
	d.merge(uber_tune, true)
	return d



static var uber_tune: = {}



func cur_needs_key() -> bool:
	return not is_uber() and not is_endless() and Defs.stage_needs_key(int(st["zone"]), int(st["depth"]))



func cur_waves() -> int:
	return 1 if is_uber() else Defs.stage_waves(int(st["zone"]), int(st["depth"]))



func uber_open(id: String) -> bool:
	if not UberData.shown(id) or cap_zone < Defs.ZONE_COUNT:
		return false
	var ul: Array = UberData.BOSSES[id]["unlock"]
	return stage_clears(int(ul[0]), int(ul[1]), int(ul[2])) > 0


func uber_error(id: String) -> String:
	if not UberData.BOSSES.has(id):
		return "unknown"
	if not uber_open(id):
		return "locked"
	if uber_killed_today(id):
		return "uber_today"
	var ukey: String = str(UberData.BOSSES[id].get("key", ""))
	if ukey != "" and mat(ukey) < 1:
		return "need_uber_key"
	return ""





func uber_key_missing(id: String) -> bool:
	var ukey: String = str(UberData.BOSSES.get(id, {}).get("key", ""))
	return ukey != "" and mat(ukey) < 1


func uber_day() -> int:
	return floori(float(now - UberData.RESET_UTC_S) / 86400.0)



func uber_reset_in() -> int:
	return (uber_day() + 1) * 86400 + UberData.RESET_UTC_S - now





func hound_x2() -> bool:
	return str(st.get("minion", "")) == MinionData.ULT_HOUND and is_endless() and int(st.get("endless", 0)) <= MinionData.ULT_HOUND_MAX


func no_kill_loot() -> bool:
	return is_uber() and str(UberData.BOSSES.get(str(st.get("uber", "")), {}).get("key", "")) != ""


func uber_killed_today(id: String) -> bool:
	if not UberData.DAILY_LOCK or bool(UberData.BOSSES.get(id, {}).get("test", false)) or str(UberData.BOSSES.get(id, {}).get("key", "")) != "":
		return false
	return st["ukill"].has(id) and int(st["ukill"][id]) == uber_day()




func uber_clean() -> bool:
	if not is_uber() or str(st["phase"]) != "travel" or int(st["wave"]) != 0 or not st["enemies"].is_empty():
		return false
	for k: String in ["buffs", "sh", "sum", "hfx", "cd", "nth", "tc", "chan"]:
		if not st[k].is_empty():
			return false
	if not st["zones"].is_empty() or not st["ezones"].is_empty() or int(st["shield"]) != 0 or int(st["twin"]) != 0:
		return false
	return int(st["hero"]["hp"]) == int(hs["max_hp"]) and int(st["mana"]) == int(hs["max_mana"])



func _uber_leave() -> void :
	var back: Array = st.get("ubf", [])
	st["uber"] = ""
	if back.size() == 3 and int(back[0]) >= 1 and int(back[0]) <= Defs.ZONE_COUNT and diff_open(int(back[2])):
		st["zone"] = int(back[0])
		st["depth"] = clampi(int(back[1]), 1, maxi(1, int(unlocked_arr(int(back[2]))[int(back[0]) - 1])))
		st["diff"] = int(back[2])
	st.erase("ubf")



func uber_rec(id: String) -> Array:
	var r: Variant = st["urec"].get(id)
	return [int(r[0]), int(r[1])] if typeof(r) == TYPE_ARRAY and r.size() >= 2 else [0, 0]


const UBER_FAR: = 100000





func _uber_spawn(top: int) -> void :
	var u: Dictionary = uber_def()
	if str(u.get("kind", "")) == "shift":
		_shift_spawn(top)
		return
	st["wave"] = int(st["wave"]) + 1
	st["elw"] = []
	var boss: Dictionary = _make_enemy(str(u["mob"]), top, 0, 0, false, 2)
	boss["hp"] = maxi(1, int(boss["hp"]) * int(u["hp_pct"]) / 100 / maxi(1, int(u.get("hp_div", 1))))
	boss["mhp"] = boss["hp"]
	boss["dmg"] = maxi(1, int(boss["dmg"]) * int(u["dmg_pct"]) / 100)
	boss["dmin"] = maxi(1, int(boss["dmg"]) * 9 / 10)
	boss["dmax"] = maxi(1, int(boss["dmg"]) * 11 / 10)
	boss["ub"] = str(st["uber"])
	boss["lane"] = DeskData.LANES / 2
	boss["big"] = true
	boss["ush"] = 0
	boss["ur"] = 0
	var shells: Array = u["shells"]
	if not shells.is_empty():
		boss["ufl"] = int(boss["mhp"]) * int(shells[0]) / 100
	var list: Array = [boss]
	var lanes: Array = [1, 3, 2, 0, 4]
	for g in shells.size():
		for k in int(u["adds"]):
			var a: Dictionary = _make_enemy(str(u["add"]), top, list.size(), 1, false, 0)
			a["hp"] = maxi(1, int(a["hp"]) * int(u["add_hp_pct"]) / 100 / maxi(1, int(u.get("hp_div", 1))))
			a["mhp"] = a["hp"]
			a["dmg"] = maxi(1, int(a["dmg"]) * int(u["add_dmg_pct"]) / 100)
			a["dmin"] = maxi(1, int(a["dmg"]) * 9 / 10)
			a["dmax"] = maxi(1, int(a["dmg"]) * 11 / 10)
			a["dorm"] = true
			a["ug"] = g
			a["lane"] = lanes[k % lanes.size()]
			a["dist"] = UBER_FAR
			a["big"] = true
			a["bf"]["immune"] = [3600000, 1, 0]
			list.append(a)
	st["enemies"] = list
	st["enc"] = "boss"
	st["ezones"] = []
	st["wl"] = false
	st["ut"] = 0
	events.append({"e": "spawn"})
	if rules.has("wave") and not ledger:
		_fire("wave", "", {})






func _uber_tick() -> void :
	var enemies: Array = st["enemies"]
	if enemies.is_empty() or not enemies[0].has("ub"):
		return
	var boss: Dictionary = enemies[0]
	if int(boss["hp"]) <= 0:
		return
	var u: Dictionary = uber_def()
	if str(u.get("kind", "")) == "shift":
		_shift_tick()
		return
	st["ut"] = int(st.get("ut", 0)) + 1
	var ut: int = int(st["ut"])
	var iv: int = int(u["rage_iv_s"]) * Defs.TICKS_PER_SEC
	var shells: Array = u["shells"]
	var n: int = int(boss["ush"])
	if boss.get("ushell", false):
		boss["bf"]["immune"] = [3600000, 1, 0]
		var left: = 0
		for e: Dictionary in enemies:
			if int(e.get("ug", -1)) == n - 1 and int(e["hp"]) > 0:
				left += 1
		if left == 0:
			boss["bf"].erase("immune")
			boss["ushell"] = false
			events.append({"e": "uber", "k": "break", "n": n})
		else:
			var held: int = ut - int(boss["ush_t"]) - int(u["shell_rage_s"]) * Defs.TICKS_PER_SEC
			if held > 0 and held % iv == 0:
				boss["ur"] = int(boss["ur"]) + 1
				events.append({"e": "uber", "k": "rage", "n": int(boss["ur"])})
	elif n < shells.size() and boss.has("ufl") and int(boss["hp"]) <= int(boss["ufl"]):
		boss["bf"]["immune"] = [3600000, 1, 0]
		boss["ushell"] = true
		boss["ush"] = n + 1
		boss["ush_t"] = ut
		if n + 1 < shells.size():
			boss["ufl"] = int(boss["mhp"]) * int(shells[n + 1]) / 100
		else:
			boss.erase("ufl")
		var woke: Array = []
		var k: = 0
		for i in enemies.size():
			var a: Dictionary = enemies[i]
			if int(a.get("ug", -1)) == n and a.get("dorm", false):
				a["dorm"] = false
				a["bf"].erase("immune")
				a["dist"] = maxi(Defs.SPAWN_DIST / 2, int(boss["dist"]) - 6 + k * 5)
				a["ch"] = 0
				woke.append(i)
				k += 1
		events.append({"e": "uber", "k": "shell", "n": n + 1, "ids": woke})
	var ens: int = int(u["enrage_s"]) * Defs.TICKS_PER_SEC
	if ut >= ens and (ut - ens) % iv == 0:
		boss["ur"] = int(boss["ur"]) + 1
		events.append({"e": "uber", "k": "enrage" if ut == ens else "rage", "n": int(boss["ur"])})







const SHIFT_KEEP: Array[String] = ["stk", "hp", "mhp", "ub", "lane", "dist", "ur", "ssp", "ssh", "sshm", "ssa_t", "ssc", "ufl", "big", "bf", "fx", 
	"xp", "lvl", "boss", "mini", "elite", "dorm", "hold", "dead"]


func _shift_scale(e: Dictionary, hp_pct: int, dmg_pct: int) -> void :
	var en: int = int(uber_def().get("endless", 0))
	var hf: float = float(hp_pct) / 100.0 * (float(EndlessData.hp_pct(en)) / 100.0 if en > 0 else 1.0)
	e["hp"] = clampi(int(minf(float(e["hp"]) * hf, float(EndlessData.HP_CAP))), 1, EndlessData.HP_CAP)
	e["mhp"] = e["hp"]
	e["dmg"] = maxi(1, int(e["dmg"]) * _shift_dmg_pct(dmg_pct) / 100)
	e["dmin"] = maxi(1, int(e["dmg"]) * 9 / 10)
	e["dmax"] = maxi(1, int(e["dmg"]) * 11 / 10)


func _shift_dmg_pct(dmg_pct: int) -> int:
	var en: int = int(uber_def().get("endless", 0))
	return dmg_pct * (EndlessData.dmg_pct(en) if en > 0 else 100) / 100


func _shift_spawn(top: int) -> void :
	var u: Dictionary = uber_def()
	st["wave"] = int(st["wave"]) + 1
	st["elw"] = []
	var forms: Array = u["forms"]
	var boss: Dictionary = _make_enemy(str(forms[0]), top, 0, 0, false, 2)
	_shift_scale(boss, int(u["hp_pct"]), int(u["dmg_pct"]))
	boss["ub"] = str(st["uber"])
	boss["lane"] = DeskData.LANES / 2
	boss["big"] = true
	boss["ur"] = 0
	boss["ssp"] = 1
	boss["ssc"] = -1
	if int(u.get("take_bp", 10000)) < 10000:
		boss["stk"] = int(u["take_bp"])
	boss["ufl"] = int(boss["mhp"]) * int(u["leave_at"]) / 100
	var list: Array = [boss]
	var lanes: Array = [2, 1, 3, 2]
	var champs: Array = u["champs"]
	for g in champs.size():
		var a: Dictionary = _make_enemy(str(champs[g]), top, list.size(), 1, false, 2)
		_shift_scale(a, int(u["champ_hp_pct"]), int(u["champ_dmg_pct"]))
		a["dorm"] = true
		a["ug"] = g
		a["lane"] = lanes[g % lanes.size()]
		a["dist"] = UBER_FAR
		a["big"] = true
		a["sshd"] = true
		a["bf"]["immune"] = [3600000, 1, 0]
		list.append(a)
	st["enemies"] = list
	st["enc"] = "boss"
	st["ezones"] = []
	st["wl"] = false
	st["ut"] = 0
	events.append({"e": "spawn"})
	events.append({"e": "ss", "k": "intro"})
	if rules.has("wave") and not ledger:
		_fire("wave", "", {})


func _shift_form(boss: Dictionary, mob: String) -> void :
	var u: Dictionary = uber_def()
	var n: Dictionary = _make_enemy(mob, int(boss["lvl"]), 0, 0, false, 2)
	n["dmg"] = maxi(1, int(n["dmg"]) * _shift_dmg_pct(int(u["dmg_pct"])) / 100)
	n["dmin"] = maxi(1, int(n["dmg"]) * 9 / 10)
	n["dmax"] = maxi(1, int(n["dmg"]) * 11 / 10)
	for k: String in n:
		if not (k in SHIFT_KEEP):
			boss[k] = n[k]
	boss["cds"] = {}
	boss["lock"] = 0
	boss["ch"] = 0
	boss.erase("chan")
	events.append({"e": "ss", "k": "form", "m": mob})


func _shift_wake(g: int) -> void :
	var enemies: Array = st["enemies"]
	var boss: Dictionary = enemies[0]
	boss["ssc"] = g
	for i in enemies.size():
		var a: Dictionary = enemies[i]
		if int(a.get("ug", -1)) == g and a.get("dorm", false):
			a["dorm"] = false
			a["bf"].erase("immune")
			a["dist"] = Defs.SPAWN_DIST / 2
			a["ch"] = 0
			events.append({"e": "ss", "k": "champ", "n": g + 1, "of": int(uber_def()["champs"].size()), "ids": [i]})


func _shift_tick() -> void :
	var enemies: Array = st["enemies"]
	var boss: Dictionary = enemies[0]
	var u: Dictionary = uber_def()
	st["ut"] = int(st.get("ut", 0)) + 1
	var ut: int = int(st["ut"])
	var tps: int = Defs.TICKS_PER_SEC
	match int(boss["ssp"]):
		1:
			if int(boss["hp"]) <= int(boss.get("ufl", 0)):
				boss["ssp"] = 2
				boss.erase("ufl")
				boss["bf"]["immune"] = [3600000, 1, 0]
				boss["dorm"] = true
				boss["dist"] = UBER_FAR
				boss.erase("chan")
				events.append({"e": "ss", "k": "leave"})
				_shift_wake(0)
		2:
			var g: int = int(boss["ssc"])
			var cur_alive: = false
			for a: Dictionary in enemies:
				if int(a.get("ug", -1)) == g and int(a["hp"]) > 0:
					cur_alive = true
			if not cur_alive:
				if g + 1 < int(u["champs"].size()):
					_shift_wake(g + 1)
				else:
					boss["ssp"] = 3
					boss["dorm"] = false
					boss["bf"].erase("immune")
					boss["dist"] = Defs.SPAWN_DIST / 2
					_shift_form(boss, str(u["forms"][1]))
					boss["ssh"] = maxi(1, int(boss["mhp"]) * int(u["aegis_pct"]) / 100)
					boss["sshm"] = boss["ssh"]
					boss["ssa_t"] = ut
					boss["hold"] = true
					boss["ufl"] = int(boss["mhp"]) * int(u["final_at"]) / 100
					events.append({"e": "ss", "k": "aegis", "s": int(u["aegis_s"])})
		3:
			if int(boss.get("ssh", 0)) > 0:
				if ut - int(boss["ssa_t"]) >= int(u["aegis_s"]) * tps:
					boss.erase("ssh")
					boss.erase("hold")
					events.append({"e": "ss", "k": "doom"})
					_hero_die("ss_aegis")
					return
			elif int(boss["hp"]) <= int(boss.get("ufl", 0)):
				boss["ssp"] = 4
				boss.erase("ufl")
				_shift_form(boss, str(u["forms"][2]))
				events.append({"e": "ss", "k": "final"})
	var iv: int = int(u["rage_iv_s"]) * tps
	var ens: int = int(u["enrage_s"]) * tps
	if ut >= ens and (ut - ens) % iv == 0:
		boss["ur"] = int(boss["ur"]) + 1
		events.append({"e": "uber", "k": "enrage" if ut == ens else "rage", "n": int(boss["ur"])})



func shift_aegis_left() -> float:
	var enemies: Array = st["enemies"]
	if enemies.is_empty() or int(enemies[0].get("ssh", 0)) <= 0:
		return -1.0
	var u: Dictionary = uber_def()
	return maxf(0.0, float(int(u["aegis_s"]) * Defs.TICKS_PER_SEC - (int(st.get("ut", 0)) - int(enemies[0]["ssa_t"]))) / float(Defs.TICKS_PER_SEC))



func _uber_done() -> void :
	var id: String = str(st["uber"])
	st["wave"] = 0
	st["deaths_row"] = 0
	if lfv("f_recover") > 0:
		st["hero"]["hp"] = hs["max_hp"]
	var rec: Array = uber_rec(id)
	var first: bool = int(rec[0]) == 0
	var took: int = int(st["tick"]) - int(st["run"]["t0"])
	var best: bool = int(rec[1]) == 0 or took < int(rec[1])
	st["urec"][id] = [int(rec[0]) + 1, took if best else int(rec[1])]
	st["ukill"][id] = uber_day()

	var u_lvl: = 1
	for e: Dictionary in st["enemies"]:
		u_lvl = maxi(u_lvl, int(e.get("lvl", 1)))
	if u_lvl <= 1:
		u_lvl = Defs.MAX_LEVEL
	var ud: Dictionary = UberData.BOSSES.get(id, {})
	if str(ud.get("key", "")) != "":

		_add_mats({str(ud["key"]): -1})
		for lpid: String in ud.get("loot", []):
			if rare_mode == "local":
				_give_pouch(lpid, -1)
			elif rare_mode == "server":
				grants.append("pouch:" + lpid)
		var pin: int = int(ud.get("print_in", 0))
		if pin > 0:
			var pstep: int = ForgeData.uprint_step(maxi(EndlessData.OLD_MAX, endless_best()))
			if rare_mode == "local":
				var prr: = DRng.new(mix32(int(rng3.s) ^ mix32(int(st["urec"][id][0]) * 2654435761 + 70001)))
				if prr.range_i(1, pin) == 1:
					_give_pouch(ForgeData.uprint_id(ForgeData.UPRINT_SLOTS[prr.range_i(0, ForgeData.UPRINT_SLOTS.size() - 1)], pstep), -1)
			elif rare_mode == "server" and secret.range_i(1, pin) == 1:
				grants.append("pouch:" + ForgeData.uprint_id(ForgeData.UPRINT_SLOTS[secret.range_i(0, ForgeData.UPRINT_SLOTS.size() - 1)], pstep))
	elif rare_mode == "local":
		_drop_item(-1, u_lvl, Defs.Rarity.DIVINE, "sig")
	elif rare_mode == "server":
		grants.append("item:%d:%d:%d:sig:%s" % [Defs.Rarity.DIVINE, u_lvl, secret.next(), _origin()])
	var s: Dictionary = st["stats"]
	var run: Dictionary = st["run"]
	st["last"] = {"t": took, "gold": int(s["gold"]) - int(run["gold"]), "xp": int(s["xp"]) - int(run["xp"]), 
		"items": int(s["items"]) - int(run["items"]), "kills": int(s["kills"]) - int(run["kills"]), 
		"first": first, "best": best and not first, "n": int(rec[0]) + 1, "keys": 0, "cor": false, "shard": "", "uber": id}
	events.append({"e": "depth", "zone": int(st["zone"]), "depth": int(st["depth"]), "first": first, "best": best and not first, "uber": id})
	st["phase"] = "done"
	st["phase_t"] = Defs.RERUN_TICKS




func _revive() -> void :
	_claim(["hr"])
	var h: Dictionary = st["hero"]
	h["hp"] = hs["max_hp"]
	st["mana"] = hs["max_mana"]
	st["buffs"] = {}
	st["sh"] = {}
	st["sum"] = {}
	st["hfx"] = {}
	st["twin"] = 0
	_buffs_changed()
	_retreat()
	_restart_depth(false)
	_aura_sync()
	events.append({"e": "revive"})





func zone_mobs(zone: int, kind: String, upto: int = Defs.DEPTHS_PER_ZONE, from: int = 1) -> Array:
	var out: Array = []
	for d in range(maxi(1, from), mini(upto, Defs.DEPTHS_PER_ZONE) + 1):
		var stg: Dictionary = Defs.stage(zone, d)
		var lists: Array = []
		match kind:
			"normal":
				for pe: Array in stg["pool"]:
					lists.append(pe[1])
			"elite":
				if int(stg.get("elite_bp", 0)) > 0:
					for pe2: Array in stg["pool"]:
						lists.append(pe2[1])
			"mini":
				if bool(stg.get("mini", false)):
					lists.append(stg["boss"])
			"boss":
				if not bool(stg.get("mini", false)) and not stg["boss"].is_empty():
					lists.append(stg["boss"])
		for l: Array in lists:
			for m: Array in l:
				var mid: String = str(m[0])

				if kind in ["mini", "boss"] and int(Defs.MOBS.get(mid, {}).get("lead", 0)) <= 0:
					continue
				if Defs.MOBS.has(mid) and not (mid in out):
					out.append(mid)
	return out


func _zone_depths(zone: int, kind: String) -> Array:
	var out: Array = []
	for d in range(1, Defs.DEPTHS_PER_ZONE + 1):
		var stg: Dictionary = Defs.stage(zone, d)
		var ok: = true
		match kind:
			"elite":
				ok = int(stg.get("elite_bp", 0)) > 0
			"mini":
				ok = bool(stg.get("mini", false))
			"boss":
				ok = not bool(stg.get("mini", false)) and not stg["boss"].is_empty()
		if ok:
			out.append(d)
	return out




func endless_drops(n: int, kind: String) -> Array:
	var zd: Array = EndlessData.zd(n)
	var z: int = int(zd[0])
	var d: int = int(zd[1])
	var top_il: int = Defs.stage_item_level(z, d, EndlessData.DIFF) + EndlessData.il_bonus(n)
	var out: Array = []
	for e: Dictionary in zone_drops(z, EndlessData.DIFF, kind, d, d):
		var id: String = str(e["id"])
		if id in ["rar_common", "rar_uncommon", "sig_legendary", "key"]:
			continue
		var x: Dictionary = e.duplicate()
		if id == "rar_rare":
			var mult: int = 1 if is_endless() else EndlessData.LEG_MULT
			x["lo"] = mini(1000000, int(x["lo"]) * mult)
			x["hi"] = mini(1000000, int(x["hi"]) * mult)
			x["il"] = [top_il - Defs.DIFF_ITEM_LEVEL_SPREAD, top_il]
		elif id == "sig_mythic" or id == "sig_primal":
			var p: int = Defs.sigil_ppm(kind, Defs.Rarity.MYTHIC if id == "sig_mythic" else Defs.Rarity.DIVINE, EndlessData.DIFF, z, d, n)
			x["lo"] = p
			x["hi"] = p
		out.append(x)

	if EndlessData.is_uber(n):
		var um: int = int(Defs.MAT_DROP_MULT.get(kind, 1)) if Defs.MAT_DROP_MULT.has(kind) else 1
		var uppm: int = maxi(1, int(1000000.0 * float(ForgeData.p100m("gold_1m")) * float(um) * float(ForgeData.pouch_factor(z, d, EndlessData.DIFF)) / 100.0 / float(uber_drop_range())))
		out.append({"id": "uprint", "icon": "ui/pouch_urp_any", "col": "uber", "per": "kill", "lo": uppm, "hi": uppm})
		out.append({"id": "uber_key", "icon": "ui/pouch_uber_key", "col": "uber", "per": "kill", "lo": uppm, "hi": uppm})
	return out


func zone_drops(zone: int, diff: int, kind: String, upto: int = Defs.DEPTHS_PER_ZONE, from: int = 1) -> Array:
	var depths: Array = _zone_depths(zone, kind).filter( func(dd: int) -> bool: return dd <= upto and dd >= from)
	if depths.is_empty():
		return []
	var drop: Dictionary = Defs.DROPS[kind]
	var rolls: int = int(drop["rolls"])
	var acc: = {}
	var order: Array = []
	var il_lo: = 99999
	var il_hi: = 0
	var put: = func(id: String, icon: String, col: String, per: String, ppm: int) -> void :
		ppm = clampi(ppm, 0, 1000000)
		if not acc.has(id):
			acc[id] = {"id": id, "icon": icon, "col": col, "per": per, "lo": ppm, "hi": ppm}
			order.append(id)
		else:
			acc[id]["lo"] = mini(int(acc[id]["lo"]), ppm)
			acc[id]["hi"] = maxi(int(acc[id]["hi"]), ppm)
	var any_n: = func(p: float, n: int) -> int:
		return roundi((1.0 - pow(1.0 - clampf(p, 0.0, 1.0), n)) * 1000000.0)
	var mkind: String = kind
	for d: int in depths:
		var stg: Dictionary = Defs.stage(zone, d)
		var lvl: int = Defs.MAX_LEVEL if diff > 0 else int(stg["lvl"][1])
		var rsb: int = Defs.rare_stage_bp(zone, d)
		var scaled: = func(ppm: int) -> int:
			return ppm if ppm >= 1000000 else ppm * rsb / 10000

		var top_il: int = Defs.stage_item_level(zone, d, diff)
		if top_il > 0:
			il_lo = mini(il_lo, top_il - Defs.DIFF_ITEM_LEVEL_SPREAD)
			il_hi = maxi(il_hi, top_il)
		else:
			il_lo = mini(il_lo, maxi(1, int(stg["lvl"][0]) - 2) * Defs.ITEM_LEVELS_PER_LEVEL)
			il_hi = maxi(il_hi, int(stg["lvl"][1]) * Defs.ITEM_LEVELS_PER_LEVEL)

		var w: Array = loot_weights_at(kind, lvl, diff)
		var sum: = 0
		for x: int in w:
			sum += x
		sum = maxi(1, sum)

		var names: = ["common", "uncommon", "rare"]
		var icons: = ["g/A_Clothing01", "g/A_Armour02", "g/A_Armor05"]
		for r in 3:
			var wr: float = float(w[r + 1])
			if wr > 0.0:
				put.call("rar_" + names[r], icons[r], Defs.RARITY_KEYS[r], "wave", any_n.call(wr / sum, rolls))
		for sg_t: Array in [[Defs.Rarity.LEGENDARY, "sig_legendary", "legendary"], [Defs.Rarity.MYTHIC, "sig_mythic", "mythic"], [Defs.Rarity.DIVINE, "sig_primal", "divine"]]:
			var sg_p: int = Defs.sigil_ppm(mkind, int(sg_t[0]), diff, zone, d)
			if sg_p > 0:
				put.call(str(sg_t[1]), "ui/" + str(sg_t[1]).replace("sig_", "sigil_"), str(sg_t[2]), "kill", sg_p)
		if int(drop["gold_bp"]) > 0:
			put.call("gold", "ui/gold", "gold", "wave", int(drop["gold_bp"]) * 100)
		var pot: int = mini(10000, int(drop["potion_bp"]) * (10000 + int(hs.get("potion_bp", 0))) / 10000)
		put.call("potion", "ui/potion", "potion", "wave", pot * 100)
		var gem_ok: = false
		for gid: String in GemData.GEMS:
			var g: Dictionary = GemData.GEMS[gid]
			if lvl >= int(g["min"]) and (int(g["max"]) <= 0 or lvl <= int(g["max"])):
				gem_ok = true
		if false and gem_ok:
			put.call("gem", "gems/ruby2", "gem", "wave", int(GemData.DROP_BP[kind]) * 100)
		if kind == "mini":
			put.call("key", "ui/key", "key", "wave", 1000000)

		for md: Array in Defs.MAT_DROPS:
			if lvl >= int(md[1]):
				put.call("mat_" + str(md[0]), "ui/mat_" + str(md[0]), "mat", "kill", int(md[2]) * int(Defs.MAT_DROP_MULT[mkind]))

		for pk: String in ["small", "flame", "gold"]:
			var p_sum: = 0
			for pid: String in ForgeData.POUCH_ORDER:
				if pid.begins_with(pk + "_") and lvl >= int(ForgeData.POUCHES[pid]["lvl"]):
					p_sum += ForgeData.p100m(pid)
			if p_sum > 0:
				put.call("pouch_" + pk, "ui/pouch_" + ("small_5000" if pk == "small" else ("flame_6" if pk == "flame" else "gold_100k")), "pouch", "kill", maxi(1, roundi(p_sum * int(Defs.MAT_DROP_MULT[mkind]) / 100.0 * ForgeData.pouch_factor(zone, d, diff) / 100.0 / ForgeData.DROP_DIV)))
		if kind == "boss":
			var pp_sum: = 0
			for pid: String in ForgeData.POUCH_ORDER:
				if ForgeData.POUCHES[pid].has("boss_ppm"):
					pp_sum += int(ForgeData.POUCHES[pid]["boss_ppm"])
			put.call("pouch_pet", "ui/pouch_pet_5", "pouch", "kill", maxi(1, pp_sum * ForgeData.pet_pouch_scale(zone, d, diff) / 10000 / ForgeData.DROP_DIV))

		if kind in ["boss", "mini"]:
			var c_kind: String = ["normal", "dusk", "bloodmoon"][clampi(diff, 0, 2)]
			var c_p: int = int(CubeData.POUCH_BOSS_PPM[c_kind]) / ForgeData.DROP_DIV / (2 if kind == "mini" else 1)
			put.call("pouch_cube", "ui/pouch_cube_2", "pouch", "kill", c_p + (0 if c_kind == "normal" else c_p / 2))
		if lvl >= Defs.BLESS_MIN_LEVEL:
			put.call("charm", "bless/aegis", "charm", "kill", Defs.bless_ppm(mkind, diff))
		put.call("kon", "kon/amulet_of_greed", "kon", "kill", scaled.call(int(Defs.KON_PPM[mkind])))
		if kind == "boss":
			put.call("pet_stone", "ui/mat_pet_stone", "mat", "kill", Defs.PET_STONE_BOSS_PPM)
		var supp: int = Defs.STONE_SUP_PPM_BOSS if kind == "boss" else (Defs.STONE_SUP_PPM_MINI if kind == "mini" else 0)
		if supp > 0 and lvl >= Defs.STONE_SUP_LVL:
			put.call("support", "k/S_Buff01", "support", "kill", supp)
		if kind in ["boss", "mini"]:
			for b: Array in stg["boss"]:
				var bm: Dictionary = Defs.MOBS.get(str(b[0]), {})
				if int(bm.get("lead", 0)) <= 0:
					continue
				if false and bm.has("drop") and WikiData.UNIQUES.has(str(bm["drop"])):
					var u_id: String = str(bm["drop"])
					var u_my: bool = SigilData.SIGILS.has("m_" + u_id)
					put.call("uq:" + u_id, "ui/sigil_mythic" if u_my else "ui/sigil_legendary", "mythic" if u_my else "legendary", "kill", DeskData.BOSS_DROP_PPM)
	var out: Array = []
	for id: String in order:
		var e: Dictionary = acc[id]
		if id in ["rar_common", "rar_uncommon", "rar_rare"]:
			e["il"] = [il_lo, il_hi]
		out.append(e)
	return out

func _qa_record(e: Dictionary, d: int, type: String) -> int:
	if qa_on and not qa_pending.is_empty() and (qa_compact or qa_rows.size() < 12000):
		var group_key: String = str([qa_pending.source,qa_pending.path,qa_pending.type,qa_pending.get("status",""),qa_pending.get("skill","")])
		if qa_compact and qa_aggregates.has(group_key):
			qa_aggregates[group_key].total += d
			qa_aggregates[group_key].count += 1
			if st["enemies"].find(e) == 0: qa_aggregates[group_key].primary += d
			qa_pending = {}
			return d
		var row: Dictionary = qa_pending.duplicate(true)
		row.damage = d
		row.target = st["enemies"].find(e)
		row.at = int(st["tick"]) * Defs.TICK_MS
		row.factors.hound = 2.0 if hound_x2() else 1.0
		row.factors.vulnerable = 1.3 if e.get("fx", {}).has("vulnerable") else 1.0
		row.factors.defense = 1.0 - float(_enemy_reduction_bp(e, type)) / 10000.0
		var amp: float = 1.0
		for sid: String in e.get("fx", {}):
			var sd: Dictionary = Defs.STATUS[sid]
			if str(sd["kind"]) == "amp" and (str(sd.get("type", "")) == "" or str(sd["type"]) == type):
				amp *= float(100 + int(sd["pct"]) * int(e["fx"][sid][1])) / 100.0
		row.factors.status = amp
		if qa_compact:
			qa_aggregates[group_key] = {"source":row.source,"path":row.path,"type":row.type,"status":row.get("status",""),"skill":row.get("skill",""),"total":d,"primary":d if row.target==0 else 0,"count":1,"example":row}
		else:
			qa_rows.append(row)
	qa_pending = {}
	return d

func qa_packet(path: String, type: String, base_value: float, coefficient: float) -> Dictionary:
	var key: String = "dmg_%s_bp" % type
	return {"path":path, "type":type, "source":qa_scope, "base":base_value, "factors":{"coefficient":coefficient, "typed":1.0 + float(int(hs["dmg_bp"]) + int(hs.get(key, 0)) + bfv(key) + cond_stat(key)) / 10000.0, "allMore":1.0 + float(more_bp()) / 10000.0}}

