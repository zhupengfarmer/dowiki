class_name ForgeData
extends RefCounted


















const PREFIX_MAX: = 4
const SUFFIX_MAX: = 3
const TIERS: = 5

const TIER_BANDS: Array = [[1150, 1150], [1100, 1150], [1040, 1099], [970, 1039], [910, 969], [850, 909]]

const TIER_MIN_IL: Array = [0, 500, 350, 200, 80, 0]



const SHINY_MIN_LVL: = 40

const SHINY_MIN_IL: = 520
const SHINY_BP: = 300
const SHINY_SUN: = 1

const BASE_BANDS: Array = [[0, "Rough"], [80, "Sturdy"], [200, "Fine"], [350, "Superior"], [500, "Masterwork"], [650, "Exalted"], [800, "Starforged"], 
	[900, "Bloodforged"], [1000, "Ashborn"], [1200, "Voidforged"], [1450, "Abyssal"], [1700, "Worldbreaker"]]

const TIER_WEIGHTS: Array = [0, 6, 14, 30, 30, 20]

const ASH_COST: = 2



const ASH: = "ash"
const ASH_SMALL_BASE: = 1
const ASH_SMALL_DIV: = 150
const ASH_FLAME_BASE: = 5
const ASH_FLAME_DIV: = 60
const ASH_T0: = 2000
const QUENCH_MAX: = 5

const HEAT_MAX: Array = [8, 10, 12, 14, 14, 16]



const SMALL_TAZ: = "small_taz"
const FLAME_TAZ: = "dawnflame"
const SMALL_TAZ_COST: = 5
const FLAME_TAZ_COST: = 1
const SMALL_TAZ_MAX: = 9999999
const T0_COST: = 30

const SHINY_TAZ_MULT: = 2






const UBER_BAND: = "Uberforged"
const UBER_BAND_IDX: = 12
const UBER_CRAFT_MULT: = 3

const UPRINT_SLOTS: Array[String] = ["helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring", "weapon"]
const UPRINT_STEPS: Array[int] = [4000, 4500, 5000, 5500, 6000, 6500, 7000, 7500, 8000, 8500, 9000, 9500, 10000, 10500, 11000, 11500, 12000]


const UBER_FX_SIGIL_PCT: = 50
const UBER_CHARM_W: Array = [45, 30, 18, 7]


static func uprint_step(endless_n: int) -> int:
	return clampi(endless_n / 500 * 500, UPRINT_STEPS[0], UPRINT_STEPS[-1])


static func uprint_id(slot: String, step: int) -> String:
	return "urp_%s_%d" % [slot, uprint_step(step)]


const BAND_TAZ: Array = [2, 3, 5, 6, 8, 10, 12, 14, 16, 20, 24, 28]
const BAND_ASH: Array = [1, 2, 3, 4, 5, 7, 9, 11, 13, 16, 19, 22]

const SHINY_T0_MAX: = 4
const T0_BP: = 3000
const CRAFT_OPS: Array[String] = ["add_p", "add_s", "reroll", "t0"]

const CURRENCIES: Array[String] = ["ash", "small_taz", "dawnflame"]

const OLD_MATS: Array[String] = ["sunsteel", "c_raw", "c_fury", "c_ward", "c_gale", "c_prism", "c_crown", 
	"e_unmake", "e_shift", "e_rise", "e_chaos", "e_bind", "e_hone", "e_focus", "e_cool"]
const OLD_MAT_TAZ: = 5

const COLORS: = {"ash": "b7aea4", "small_taz": "ffb35a", "dawnflame": "ff6a2a", "gold": "ffd04f", "cube_taz": "b48cff", "ult_cube": "ff3b30", "uber_key": "b04dff"}





const POUCHES: = {

	"small_500": {"mat": SMALL_TAZ, "n": 500, "rar": 2, "p10m": 0, "lvl": 20, "retired": true}, 
	"small_1000": {"mat": SMALL_TAZ, "n": 1000, "rar": 3, "p10m": 0, "lvl": 20, "retired": true}, 
	"small_5000": {"mat": SMALL_TAZ, "n": 5000, "rar": 4, "p10m": 15, "lvl": 30}, 
	"flame_3": {"mat": FLAME_TAZ, "n": 3, "rar": 3, "p10m": 60, "lvl": 40}, 
	"flame_6": {"mat": FLAME_TAZ, "n": 6, "rar": 3, "p10m": 25, "lvl": 40}, 
	"flame_9": {"mat": FLAME_TAZ, "n": 9, "rar": 4, "p10m": 12, "lvl": 50}, 
	"flame_15": {"mat": FLAME_TAZ, "n": 15, "rar": 5, "p10m": 5, "lvl": 60}, 

	"gold_25k": {"mat": "gold", "n": 25000, "rar": 3, "p10m": 60, "lvl": 20}, 
	"gold_100k": {"mat": "gold", "n": 100000, "rar": 4, "p10m": 30, "lvl": 30}, 
	"gold_500k": {"mat": "gold", "n": 500000, "rar": 4, "p100m": 120, "lvl": 45}, 
	"gold_1m": {"mat": "gold", "n": 1000000, "rar": 5, "p100m": 67, "lvl": 60}, 


	"pet_5": {"mat": "pet_stone", "n": 5, "rar": 4, "boss_ppm": 3000, "lvl": 1}, 
	"pet_10": {"mat": "pet_stone", "n": 10, "rar": 5, "boss_ppm": 1000, "lvl": 1}, 

	"cube_2": {"mat": "cube_taz", "n": 2, "rar": 4, "cube": true, "lvl": 1}, 
	"cube_5": {"mat": "cube_taz", "n": 5, "rar": 5, "cube": true, "lvl": 1}, 



	"ult_cube_1": {"mat": "ult_cube", "n": 1, "rar": 5, "cube": true, "ult": true, "lvl": 1, "retired": true}, 
	"ult_cube_3": {"mat": "ult_cube", "n": 3, "rar": 5, "cube": true, "ult": true, "lvl": 1}, 


	"ult_gold": {"mat": "gold", "n": 100000000, "rar": 5, "ult": true, "ultdrop": true, "lvl": 1}, 
	"ult_flame": {"mat": FLAME_TAZ, "n": 500, "rar": 5, "ult": true, "ultdrop": true, "lvl": 1}, 


	"uber_key": {"mat": "uber_key", "n": 1, "rar": 5, "ult": true, "uber": true, "lvl": 1}, 



	"urp_helm_4000": {"mat": "", "urp": "helm", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_4500": {"mat": "", "urp": "helm", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_5000": {"mat": "", "urp": "helm", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_5500": {"mat": "", "urp": "helm", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_6000": {"mat": "", "urp": "helm", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_6500": {"mat": "", "urp": "helm", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_7000": {"mat": "", "urp": "helm", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_7500": {"mat": "", "urp": "helm", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_8000": {"mat": "", "urp": "helm", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_8500": {"mat": "", "urp": "helm", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_9000": {"mat": "", "urp": "helm", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_9500": {"mat": "", "urp": "helm", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_10000": {"mat": "", "urp": "helm", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_10500": {"mat": "", "urp": "helm", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_11000": {"mat": "", "urp": "helm", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_11500": {"mat": "", "urp": "helm", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_helm_12000": {"mat": "", "urp": "helm", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_4000": {"mat": "", "urp": "shoulders", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_4500": {"mat": "", "urp": "shoulders", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_5000": {"mat": "", "urp": "shoulders", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_5500": {"mat": "", "urp": "shoulders", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_6000": {"mat": "", "urp": "shoulders", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_6500": {"mat": "", "urp": "shoulders", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_7000": {"mat": "", "urp": "shoulders", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_7500": {"mat": "", "urp": "shoulders", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_8000": {"mat": "", "urp": "shoulders", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_8500": {"mat": "", "urp": "shoulders", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_9000": {"mat": "", "urp": "shoulders", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_9500": {"mat": "", "urp": "shoulders", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_10000": {"mat": "", "urp": "shoulders", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_10500": {"mat": "", "urp": "shoulders", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_11000": {"mat": "", "urp": "shoulders", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_11500": {"mat": "", "urp": "shoulders", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_shoulders_12000": {"mat": "", "urp": "shoulders", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_4000": {"mat": "", "urp": "chest", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_4500": {"mat": "", "urp": "chest", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_5000": {"mat": "", "urp": "chest", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_5500": {"mat": "", "urp": "chest", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_6000": {"mat": "", "urp": "chest", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_6500": {"mat": "", "urp": "chest", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_7000": {"mat": "", "urp": "chest", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_7500": {"mat": "", "urp": "chest", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_8000": {"mat": "", "urp": "chest", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_8500": {"mat": "", "urp": "chest", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_9000": {"mat": "", "urp": "chest", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_9500": {"mat": "", "urp": "chest", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_10000": {"mat": "", "urp": "chest", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_10500": {"mat": "", "urp": "chest", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_11000": {"mat": "", "urp": "chest", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_11500": {"mat": "", "urp": "chest", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_chest_12000": {"mat": "", "urp": "chest", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_4000": {"mat": "", "urp": "gloves", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_4500": {"mat": "", "urp": "gloves", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_5000": {"mat": "", "urp": "gloves", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_5500": {"mat": "", "urp": "gloves", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_6000": {"mat": "", "urp": "gloves", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_6500": {"mat": "", "urp": "gloves", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_7000": {"mat": "", "urp": "gloves", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_7500": {"mat": "", "urp": "gloves", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_8000": {"mat": "", "urp": "gloves", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_8500": {"mat": "", "urp": "gloves", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_9000": {"mat": "", "urp": "gloves", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_9500": {"mat": "", "urp": "gloves", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_10000": {"mat": "", "urp": "gloves", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_10500": {"mat": "", "urp": "gloves", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_11000": {"mat": "", "urp": "gloves", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_11500": {"mat": "", "urp": "gloves", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_gloves_12000": {"mat": "", "urp": "gloves", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_4000": {"mat": "", "urp": "belt", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_4500": {"mat": "", "urp": "belt", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_5000": {"mat": "", "urp": "belt", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_5500": {"mat": "", "urp": "belt", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_6000": {"mat": "", "urp": "belt", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_6500": {"mat": "", "urp": "belt", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_7000": {"mat": "", "urp": "belt", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_7500": {"mat": "", "urp": "belt", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_8000": {"mat": "", "urp": "belt", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_8500": {"mat": "", "urp": "belt", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_9000": {"mat": "", "urp": "belt", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_9500": {"mat": "", "urp": "belt", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_10000": {"mat": "", "urp": "belt", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_10500": {"mat": "", "urp": "belt", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_11000": {"mat": "", "urp": "belt", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_11500": {"mat": "", "urp": "belt", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_belt_12000": {"mat": "", "urp": "belt", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_4000": {"mat": "", "urp": "pants", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_4500": {"mat": "", "urp": "pants", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_5000": {"mat": "", "urp": "pants", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_5500": {"mat": "", "urp": "pants", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_6000": {"mat": "", "urp": "pants", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_6500": {"mat": "", "urp": "pants", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_7000": {"mat": "", "urp": "pants", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_7500": {"mat": "", "urp": "pants", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_8000": {"mat": "", "urp": "pants", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_8500": {"mat": "", "urp": "pants", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_9000": {"mat": "", "urp": "pants", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_9500": {"mat": "", "urp": "pants", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_10000": {"mat": "", "urp": "pants", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_10500": {"mat": "", "urp": "pants", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_11000": {"mat": "", "urp": "pants", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_11500": {"mat": "", "urp": "pants", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_pants_12000": {"mat": "", "urp": "pants", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_4000": {"mat": "", "urp": "boots", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_4500": {"mat": "", "urp": "boots", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_5000": {"mat": "", "urp": "boots", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_5500": {"mat": "", "urp": "boots", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_6000": {"mat": "", "urp": "boots", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_6500": {"mat": "", "urp": "boots", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_7000": {"mat": "", "urp": "boots", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_7500": {"mat": "", "urp": "boots", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_8000": {"mat": "", "urp": "boots", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_8500": {"mat": "", "urp": "boots", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_9000": {"mat": "", "urp": "boots", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_9500": {"mat": "", "urp": "boots", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_10000": {"mat": "", "urp": "boots", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_10500": {"mat": "", "urp": "boots", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_11000": {"mat": "", "urp": "boots", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_11500": {"mat": "", "urp": "boots", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_boots_12000": {"mat": "", "urp": "boots", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_4000": {"mat": "", "urp": "necklace", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_4500": {"mat": "", "urp": "necklace", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_5000": {"mat": "", "urp": "necklace", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_5500": {"mat": "", "urp": "necklace", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_6000": {"mat": "", "urp": "necklace", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_6500": {"mat": "", "urp": "necklace", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_7000": {"mat": "", "urp": "necklace", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_7500": {"mat": "", "urp": "necklace", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_8000": {"mat": "", "urp": "necklace", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_8500": {"mat": "", "urp": "necklace", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_9000": {"mat": "", "urp": "necklace", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_9500": {"mat": "", "urp": "necklace", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_10000": {"mat": "", "urp": "necklace", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_10500": {"mat": "", "urp": "necklace", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_11000": {"mat": "", "urp": "necklace", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_11500": {"mat": "", "urp": "necklace", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_necklace_12000": {"mat": "", "urp": "necklace", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_4000": {"mat": "", "urp": "ring", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_4500": {"mat": "", "urp": "ring", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_5000": {"mat": "", "urp": "ring", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_5500": {"mat": "", "urp": "ring", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_6000": {"mat": "", "urp": "ring", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_6500": {"mat": "", "urp": "ring", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_7000": {"mat": "", "urp": "ring", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_7500": {"mat": "", "urp": "ring", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_8000": {"mat": "", "urp": "ring", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_8500": {"mat": "", "urp": "ring", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_9000": {"mat": "", "urp": "ring", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_9500": {"mat": "", "urp": "ring", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_10000": {"mat": "", "urp": "ring", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_10500": {"mat": "", "urp": "ring", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_11000": {"mat": "", "urp": "ring", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_11500": {"mat": "", "urp": "ring", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_ring_12000": {"mat": "", "urp": "ring", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_4000": {"mat": "", "urp": "weapon", "b": 4000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_4500": {"mat": "", "urp": "weapon", "b": 4500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_5000": {"mat": "", "urp": "weapon", "b": 5000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_5500": {"mat": "", "urp": "weapon", "b": 5500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_6000": {"mat": "", "urp": "weapon", "b": 6000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_6500": {"mat": "", "urp": "weapon", "b": 6500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_7000": {"mat": "", "urp": "weapon", "b": 7000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_7500": {"mat": "", "urp": "weapon", "b": 7500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_8000": {"mat": "", "urp": "weapon", "b": 8000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_8500": {"mat": "", "urp": "weapon", "b": 8500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_9000": {"mat": "", "urp": "weapon", "b": 9000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_9500": {"mat": "", "urp": "weapon", "b": 9500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_10000": {"mat": "", "urp": "weapon", "b": 10000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_10500": {"mat": "", "urp": "weapon", "b": 10500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_11000": {"mat": "", "urp": "weapon", "b": 11000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_11500": {"mat": "", "urp": "weapon", "b": 11500, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
	"urp_weapon_12000": {"mat": "", "urp": "weapon", "b": 12000, "rar": 5, "ult": true, "uber": true, "print": true, "lvl": 1}, 
}
const POUCH_ORDER: Array[String] = ["small_500", "small_1000", "small_5000", "flame_3", "flame_6", "flame_9", "flame_15", "gold_25k", "gold_100k", "gold_500k", "gold_1m", "pet_5", "pet_10", "cube_2", "cube_5", "ult_cube_1", "ult_cube_3", "ult_gold", "ult_flame", "uber_key", "urp_helm_4000", "urp_helm_4500", "urp_helm_5000", "urp_helm_5500", "urp_helm_6000", "urp_helm_6500", "urp_helm_7000", "urp_helm_7500", "urp_helm_8000", "urp_helm_8500", "urp_helm_9000", "urp_helm_9500", "urp_helm_10000", "urp_helm_10500", "urp_helm_11000", "urp_helm_11500", "urp_helm_12000", "urp_shoulders_4000", "urp_shoulders_4500", "urp_shoulders_5000", "urp_shoulders_5500", "urp_shoulders_6000", "urp_shoulders_6500", "urp_shoulders_7000", "urp_shoulders_7500", "urp_shoulders_8000", "urp_shoulders_8500", "urp_shoulders_9000", "urp_shoulders_9500", "urp_shoulders_10000", "urp_shoulders_10500", "urp_shoulders_11000", "urp_shoulders_11500", "urp_shoulders_12000", "urp_chest_4000", "urp_chest_4500", "urp_chest_5000", "urp_chest_5500", "urp_chest_6000", "urp_chest_6500", "urp_chest_7000", "urp_chest_7500", "urp_chest_8000", "urp_chest_8500", "urp_chest_9000", "urp_chest_9500", "urp_chest_10000", "urp_chest_10500", "urp_chest_11000", "urp_chest_11500", "urp_chest_12000", "urp_gloves_4000", "urp_gloves_4500", "urp_gloves_5000", "urp_gloves_5500", "urp_gloves_6000", "urp_gloves_6500", "urp_gloves_7000", "urp_gloves_7500", "urp_gloves_8000", "urp_gloves_8500", "urp_gloves_9000", "urp_gloves_9500", "urp_gloves_10000", "urp_gloves_10500", "urp_gloves_11000", "urp_gloves_11500", "urp_gloves_12000", "urp_belt_4000", "urp_belt_4500", "urp_belt_5000", "urp_belt_5500", "urp_belt_6000", "urp_belt_6500", "urp_belt_7000", "urp_belt_7500", "urp_belt_8000", "urp_belt_8500", "urp_belt_9000", "urp_belt_9500", "urp_belt_10000", "urp_belt_10500", "urp_belt_11000", "urp_belt_11500", "urp_belt_12000", "urp_pants_4000", "urp_pants_4500", "urp_pants_5000", "urp_pants_5500", "urp_pants_6000", "urp_pants_6500", "urp_pants_7000", "urp_pants_7500", "urp_pants_8000", "urp_pants_8500", "urp_pants_9000", "urp_pants_9500", "urp_pants_10000", "urp_pants_10500", "urp_pants_11000", "urp_pants_11500", "urp_pants_12000", "urp_boots_4000", "urp_boots_4500", "urp_boots_5000", "urp_boots_5500", "urp_boots_6000", "urp_boots_6500", "urp_boots_7000", "urp_boots_7500", "urp_boots_8000", "urp_boots_8500", "urp_boots_9000", "urp_boots_9500", "urp_boots_10000", "urp_boots_10500", "urp_boots_11000", "urp_boots_11500", "urp_boots_12000", "urp_necklace_4000", "urp_necklace_4500", "urp_necklace_5000", "urp_necklace_5500", "urp_necklace_6000", "urp_necklace_6500", "urp_necklace_7000", "urp_necklace_7500", "urp_necklace_8000", "urp_necklace_8500", "urp_necklace_9000", "urp_necklace_9500", "urp_necklace_10000", "urp_necklace_10500", "urp_necklace_11000", "urp_necklace_11500", "urp_necklace_12000", "urp_ring_4000", "urp_ring_4500", "urp_ring_5000", "urp_ring_5500", "urp_ring_6000", "urp_ring_6500", "urp_ring_7000", "urp_ring_7500", "urp_ring_8000", "urp_ring_8500", "urp_ring_9000", "urp_ring_9500", "urp_ring_10000", "urp_ring_10500", "urp_ring_11000", "urp_ring_11500", "urp_ring_12000", "urp_weapon_4000", "urp_weapon_4500", "urp_weapon_5000", "urp_weapon_5500", "urp_weapon_6000", "urp_weapon_6500", "urp_weapon_7000", "urp_weapon_7500", "urp_weapon_8000", "urp_weapon_8500", "urp_weapon_9000", "urp_weapon_9500", "urp_weapon_10000", "urp_weapon_10500", "urp_weapon_11000", "urp_weapon_11500", "urp_weapon_12000"]
const PET_POUCH_MIN_BP: = 2000

const DROP_DIV: = 2


const POUCH_F_MIN: = 480
const POUCH_F_MAX: = 2400




static func pet_pouch_scale(zone: int, depth: int, diff: int) -> int:
	var per_diff: int = Defs.ZONE_COUNT * Defs.DEPTHS_PER_ZONE
	var top: int = per_diff * Defs.DIFFICULTIES.size() - 1
	var at: int = clampi(diff, 0, Defs.DIFFICULTIES.size() - 1) * per_diff + clampi((zone - 1) * Defs.DEPTHS_PER_ZONE + depth - 1, 0, per_diff - 1)
	return PET_POUCH_MIN_BP + (10000 - PET_POUCH_MIN_BP) * at / maxi(1, top)



static func roll_pet_pouch(roll: int, scale_bp: int) -> String:
	var at: = 0
	for pid: String in POUCH_ORDER:
		var d: Dictionary = POUCHES[pid]
		if not d.has("boss_ppm"):
			continue
		at += int(d["boss_ppm"]) * scale_bp / 100 / DROP_DIV
		if roll <= at:
			return pid
	return ""



static func p100m(pid: String) -> int:
	var d: Dictionary = POUCHES[pid]
	return int(d["p100m"]) if d.has("p100m") else int(d.get("p10m", 0)) * 10



static func pouch_factor(zone: int, depth: int, diff: int) -> int:
	var per_diff: int = Defs.ZONE_COUNT * Defs.DEPTHS_PER_ZONE
	var top: int = per_diff * Defs.DIFFICULTIES.size() - 1
	var at: int = clampi(diff, 0, Defs.DIFFICULTIES.size() - 1) * per_diff + clampi((zone - 1) * Defs.DEPTHS_PER_ZONE + depth - 1, 0, per_diff - 1)
	return POUCH_F_MIN + (POUCH_F_MAX - POUCH_F_MIN) * at / maxi(1, top)



static func roll_pouch(roll: int, lvl: int, mult: int, f_pct: int = 100) -> String:
	var at: = 0
	for pid: String in POUCH_ORDER:
		var d: Dictionary = POUCHES[pid]
		if lvl < int(d["lvl"]) or d.has("boss_ppm") or d.has("cube") or d.has("ultdrop"):
			continue
		at += p100m(pid) * mult * f_pct / 100 / DROP_DIV
		if roll <= at:
			return pid
	return ""

const SALVAGE: Array = [
	[["ash", 1, 5]], 
	[["ash", 1, 8]], 
	[["ash", 2, 12], ["small_taz", 0, 0]], 
	[["ash", 4, 20], ["small_taz", 5, 10]], 
	[["ash", 6, 30], ["small_taz", 10, 15]], 
	[["ash", 10, 40], ["small_taz", 15, 25]], 
]



const SALVAGE_TAZ_Q: = 8

const SALVAGE_UP_TAZ: = 2



const SALVAGE_SIGIL_FLAME: = 0


static func is_currency(id: String) -> bool:
	return id in CURRENCIES


static func heat_max(item: Dictionary) -> int:
	return int(HEAT_MAX[clampi(int(item.get("rar", 0)), 0, HEAT_MAX.size() - 1)])


static func heat(item: Dictionary) -> int:
	return int(item.get("ht", 0))


static func quenches(item: Dictionary) -> int:
	return int(item.get("qn", 0))



static func quench_cost(item: Dictionary) -> int:
	return 1 + quenches(item) * 2 + maxi(0, int(item.get("rar", 0)) - 2)



static func best_tier(item_level: int, shiny: bool = false) -> int:
	if shiny:
		return 1
	for t in range(2, TIERS + 1):
		if item_level >= int(TIER_MIN_IL[t]):
			return t
	return TIERS


static func is_shiny(item: Dictionary) -> bool:
	return bool(item.get("sh", false))



static func base_band(item_level: int) -> String:
	return str(BASE_BANDS[base_band_idx(item_level)][1])



static func base_band_idx(item_level: int) -> int:
	var out: = 0
	for i: int in BASE_BANDS.size():
		if item_level >= int(BASE_BANDS[i][0]):
			out = i
	return out



static func roll_tier(rng: DRng, item_level: int, floor_t: int = TIERS, shiny: bool = false) -> int:
	var best: int = best_tier(item_level, shiny)
	var ts: Array = []
	var ws: Array = []
	for t in range(best, mini(TIERS, floor_t) + 1):
		ts.append(t)
		ws.append(int(TIER_WEIGHTS[t]))
	if ts.is_empty():
		return best
	return int(ts[rng.weighted(ws)])



static func roll_spread(rng: DRng, t: int) -> int:
	var b: Array = TIER_BANDS[clampi(t, 0, TIERS)]
	return rng.range_i(int(b[0]), int(b[1]))



static func tier_of_spread(spread: int) -> int:
	for t in range(1, TIERS + 1):
		if spread >= int(TIER_BANDS[t][0]):
			return t
	return TIERS



static func tier(item: Dictionary, key: String) -> int:
	if key in item.get("ga", []):
		return 0
	var t: int = int(item.get("tr", {}).get(key, -1))
	if t < 0 and int(item.get("rar", 0)) >= Defs.Rarity.LEGENDARY and item.get("stats", {}).has(key) and key != "potions"\
	and Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")) and key in item.get("affixes", []):
		return inferred_tier(item, key)
	return t



static func inferred_tier(item: Dictionary, key: String) -> int:
	var pk: String = Items.pool_key(key)
	if not Defs.ITEM_STATS.has(pk):
		return TIERS
	var v: int = int(item["stats"][key])
	for t in range(1, TIERS + 1):
		if v >= Items.value_at(pk, int(item["ilvl"]), int(item["rar"]), int(TIER_BANDS[t][0]), int(item.get("q", 0)), int(item.get("ix", 0))):
			return t
	return TIERS





static func tier_range(item: Dictionary, key: String) -> Array:
	var t: int = tier(item, key)
	if t < 1 or t > TIERS or not item.get("stats", {}).has(key) or key == "potions":
		return []
	var pk: String = Items.pool_key(key)
	if not Defs.ITEM_STATS.has(pk) or not item.has("ilvl"):
		return []
	var args: Array = [int(item["ilvl"]), clampi(int(item.get("rar", 0)), 0, Defs.Rarity.DIVINE), int(item.get("q", 0)), int(item.get("ix", 0))]
	var lo: int = Items.value_at(pk, args[0], args[1], int(TIER_BANDS[t][0]), args[2], args[3])
	var hi: int = Items.value_at(pk, args[0], args[1], int(TIER_BANDS[t][1]), args[2], args[3])
	var raw: int = int(item["stats"][key])
	var shown: int = Items.stat_of(item, key)
	if raw > 0 and shown != raw:
		lo = lo * shown / raw
		hi = hi * shown / raw
	if key.ends_with("_bp"):
		lo = Items.bp_whole(lo)
		hi = Items.bp_whole(hi)
	return [mini(lo, hi), maxi(lo, hi)]



static func craft_best(item: Dictionary) -> int:
	if is_shiny(item) or int(item.get("rar", 0)) >= Defs.Rarity.LEGENDARY:
		return 1
	return best_tier(int(item["ilvl"]) * (Defs.ITEM_LEVELS_PER_LEVEL + int(item.get("q", 0))) + int(item.get("ix", 0)))



static func craft_cost(item: Dictionary, op: String = "") -> Dictionary:
	var il: int = Items.item_level(item)

	var um: int = UBER_CRAFT_MULT if bool(item.get("ue", false)) or bool(item.get("ur", false)) else 1
	if op == "t0":
		return {FLAME_TAZ: T0_COST * um, ASH: ASH_T0 * um}


	var b: int = clampi(base_band_idx(il), 0, BAND_TAZ.size() - 1)
	var m: int = SHINY_TAZ_MULT if is_shiny(item) else 1
	return {SMALL_TAZ: int(BAND_TAZ[b]) * m * um, ASH: int(BAND_ASH[b]) * m * um}



static func missing_error(cost: Dictionary, have: Callable) -> String:
	for m: String in cost:
		if int(have.call(m)) < int(cost[m]):
			return "no_ash" if m == ASH else "no_taz"
	return ""


static func roll_tier_best(rng: DRng, best: int) -> int:
	var ts: Array = []
	var ws: Array = []
	for t in range(clampi(best, 1, TIERS), TIERS + 1):
		ts.append(t)
		ws.append(int(TIER_WEIGHTS[t]))
	return int(ts[rng.weighted(ws)])



static func craft_odds(best: int) -> Array:
	var out: Array = []
	var sum: = 0
	for t in range(clampi(best, 1, TIERS), TIERS + 1):
		sum += int(TIER_WEIGHTS[t])
	for t in range(clampi(best, 1, TIERS), TIERS + 1):
		out.append([t, 100.0 * int(TIER_WEIGHTS[t]) / maxf(1.0, sum)])
	return out
