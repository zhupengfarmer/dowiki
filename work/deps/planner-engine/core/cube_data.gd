class_name CubeData
extends RefCounted






const STAGES: = 30



const ULT_STAGES: = 60
const ULT_MAT: = "ult_cube"
const ULT_UP_CUBES: = 10
const ULT_UP_GOLD: = 1000000000


const ULT_GOLD_BASE: = 100000000
const ULT_GOLD_STEP: = 200000000
const ULT_PRIMAL_PCT: = 80

const ULT_TIER_TABLE: Array = [
	[31, [20, 150, 330, 500, 0, 0]], 
	[41, [40, 200, 360, 400, 0, 0]], 
	[51, [70, 260, 370, 300, 0, 0]], 
	[56, [100, 300, 350, 250, 0, 0]], 
]
const MAT: = "cube_taz"
const GOLD_PER_STAGE: = 25000



const RESET_TAZ: = 3
const ULT_RESET_CUBES: = 3


static func reset_mat(ult: bool) -> String:
	return ULT_MAT if ult else MAT


static func reset_n(ult: bool) -> int:
	return ULT_RESET_CUBES if ult else RESET_TAZ
const RESET_MIN: = 2
const SHOP_FLAME: = 5
const ULT_SHOP_FLAME: = 300

const CHARM_STAGES: = {10: 2, 20: 3, 30: -1, 40: 4, 50: 5, 60: -2}
const PRIMAL_PCT: = 30

const IL_BASE: = 40
const IL_PER_STAGE: = 60

const TIER_TABLE: Array = [
	[1, [0, 0, 0, 0, 0, 1000]], 
	[4, [0, 0, 0, 0, 300, 700]], 
	[7, [0, 0, 0, 150, 350, 500]], 
	[11, [0, 0, 80, 220, 350, 350]], 
	[15, [0, 20, 120, 260, 320, 280]], 
	[21, [5, 30, 150, 280, 300, 235]], 
	[26, [8, 30, 180, 300, 282, 200]], 
]


const POUCH_BOSS_PPM: = {"normal": 10000, "dusk": 20000, "bloodmoon": 30000, "endless": 40000, "uber": 30000}
const POUCH_SMALL: = "cube_2"
const POUCH_BIG: = "cube_5"


static func cost(stage: int) -> Dictionary:
	if stage > STAGES:
		var k: int = stage - STAGES
		return {ULT_MAT: k, "gold": ULT_GOLD_BASE + (k - 1) * ULT_GOLD_STEP}
	return {MAT: stage, "gold": stage * GOLD_PER_STAGE}


static func is_ult_stage(stage: int) -> bool:
	return stage > STAGES



const PAGES: = 3
const PAGE_CD_S: = 60


static func is_charm_stage(stage: int) -> bool:
	return CHARM_STAGES.has(stage)


static func stage_il(stage: int) -> int:
	return IL_BASE + IL_PER_STAGE * clampi(stage, 1, ULT_STAGES)



static func tier_weights(stage: int) -> Array:
	var w: Array = TIER_TABLE[0][1]
	for row: Array in (ULT_TIER_TABLE if stage > STAGES else TIER_TABLE):
		if stage >= int(row[0]):
			w = row[1]
	return w



static func best_tier(stage: int) -> int:
	var w: Array = tier_weights(stage)
	for t in 6:
		if int(w[t]) > 0:
			return t
	return ForgeData.TIERS



static func stat_pool(cls: String) -> Array:
	var out: Array = []
	for slot: String in ["weapon", "helm"]:
		var pool: Dictionary = Defs.ITEM_POOLS[slot]
		for group: String in ["primary", "secondary"]:
			for k: String in pool[group]:
				if k == "potions" or k in out or not Defs.stat_allowed(k, cls):
					continue
				out.append(k)
	return out



static func edmg_types(cls: String) -> Array:
	return Defs.CLASS_DMG_TYPES.get(cls, ["physical"])



static func value_of(pk: String, stage: int, t: int, spread: int) -> int:
	var il: int = stage_il(stage)
	if t <= 0:
		var top: int = Items.value_at(pk, 0, Defs.Rarity.RARE, Defs.VARIATION_MAX_PM, 0, il)
		var v: int = top * Defs.GREATER_PCT / 100
		return Items.bp_whole(v) if str(Defs.ITEM_STATS[pk][1]) == "bp" else maxi(1, v)
	return Items.value_at(pk, 0, Defs.Rarity.RARE, spread, 0, il)



static func value_span(pk: String, stage: int) -> Array:
	var lo: int = value_of(pk, stage, ForgeData.TIERS, int(ForgeData.TIER_BANDS[ForgeData.TIERS][0]))
	var bt: int = best_tier(stage)
	var hi: int = value_of(pk, stage, bt, int(ForgeData.TIER_BANDS[maxi(1, bt)][1]))
	return [mini(lo, hi), maxi(lo, hi)]




static func roll_stat(rng: DRng, stage: int, cls: String) -> Dictionary:
	var pool: Array = stat_pool(cls)
	var w: Array = []
	for k: String in pool:
		w.append(Defs.EDMG_WEIGHT if k == "edmg" else 1)
	var pk: String = str(pool[rng.weighted(w)])
	var t: int = rng.weighted(tier_weights(stage))
	var spread: int = ForgeData.roll_spread(rng, maxi(1, t))
	var key: String = Items._stat_key(pk, cls)
	if pk == "edmg":
		key = "dmg_%s_bp" % str(rng.pick(edmg_types(cls)))
	return {"k": key, "p": pk, "v": value_of(pk, stage, t, spread), "t": t}



static func charm_pool(rar: int, cls: String, ult: bool = false) -> Array:
	var out: Array = []
	for bid: String in (BlessData.ULT_ORDER if ult else BlessData.ORDER):
		var d: Dictionary = BlessData.BLESSINGS[bid]
		if bool(d.get("ult", false)) != ult:
			continue
		if int(d["rar"]) == rar and (str(d.get("cls", "")) == "" or str(d.get("cls", "")) == cls):
			out.append(bid)
	return out



static func roll_charm(rng: DRng, stage: int, cls: String, before: String = "") -> Dictionary:
	var rar: int = int(CHARM_STAGES.get(stage, 2))
	var ult: = false
	if rar == -2:
		ult = rng.range_i(1, 100) > ULT_PRIMAL_PCT
		rar = Defs.Rarity.DIVINE
	elif rar < 0:
		rar = Defs.Rarity.DIVINE if rng.range_i(1, 100) <= PRIMAL_PCT else Defs.Rarity.MYTHIC
	var pool: Array = charm_pool(rar, cls, ult)
	if pool.is_empty():
		pool = charm_pool(rar, cls)
	if pool.size() > 1:
		pool.erase(before)
	var pick: String = str(pool[rng.range_i(0, pool.size() - 1)])
	var out: = {"b": pick, "r": rar}
	if bool(BlessData.BLESSINGS[pick].get("ult", false)):
		out["u"] = 1
	return out




const ULT_POUCH_PPM: = 3000
const ULT_LATE: = 2000
const ULT_POUCH_SMALL: = "ult_cube_1"
const ULT_POUCH_BIG: = "ult_cube_3"


static func roll_ult_pouch(roll: int, endless_n: int, mini: bool) -> String:
	if endless_n <= 0:
		return ""
	var p: int = ULT_POUCH_PPM * (2 if endless_n >= ULT_LATE else 1)
	if mini:
		p /= 2

	if roll <= p * 2 / 3:
		return ULT_POUCH_BIG
	return ""



static func roll_pouch(roll: int, kind: String, mini: bool) -> String:
	var p: int = int(POUCH_BOSS_PPM.get(kind, 0)) / ForgeData.DROP_DIV
	if mini:
		p /= 2
	var big: int = 0 if kind == "normal" else p / 2
	if roll <= big:
		return POUCH_BIG
	if roll <= big + p:
		return POUCH_SMALL
	return ""
