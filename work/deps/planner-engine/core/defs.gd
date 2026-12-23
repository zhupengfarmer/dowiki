class_name Defs
extends RefCounted




const TICKS_PER_SEC: = 10
const TICK_MS: = 100



const DEPTHS_PER_ZONE: = 7
const ZONE_COUNT: = 10
const MINI_DEPTH: = 4
const MAX_WAVES: = 12



const MELEE_SLOTS: = DeskData.LANES

const NAME_MAX: = 14

const MAX_LEVEL: = 70

const INV_BASE: = 40
const INV_CAP: = 60
const MAX_UPGRADE: = 12

const UPG_CHANCE_PCT: Array[int] = [100, 90, 80, 70, 60, 45, 40, 40, 30, 20, 20, 20]
const UPG_FLAME: Array[int] = [1, 2, 4, 5, 7, 10, 15, 18, 22, 26, 30, 35]
const UPG_PCT: = 5

const PRIMARY_DMG_BP: = 100


const OFFLINE_BASE_HOURS: = 8
const OFFLINE_NOTE_S: = 1800

const OFFLINE_MOBS: Array = [[5, 70], [20, 470], [40, 470], [60, 690]]
const OFFLINE_MOBS_PER_GOLD_ROLL: = 4

const CATCHUP_TICKS: = 60 * TICKS_PER_SEC

const TRAVEL_TICKS: = 16





const SPAWN_DIST: = DeskData.SPAWN_DM
const COLUMN_DM: = DeskData.COLUMN_DM

const WAVE_INITIAL_MS: = 2000
const WAVE_BETWEEN_MS: = 2500
const WAVE_RANDOM_MS: = 300
const HERO_MOVE_DM: = DeskData.HERO_MOVE_DM
const HERO_SIZE_DM: = DeskData.HERO_SIZE_DM

const ENGAGE_PCT: = 105
const HIT_RANGE_PCT: = 110

const DISTANT_DM: = 60

const GLOBAL_COOLDOWN_MS: = DeskData.GLOBAL_COOLDOWN_MS

const HIT_SPREAD_PM: = 100

const VULNERABLE_PCT: = 30


const DEAD_TICKS: = (DeskData.DEATH_DELAY_MS + DeskData.REVIVE_MS) / TICK_MS
const DEAD_MIN_TICKS: = (DeskData.DEATH_DELAY_MS + 1000) / TICK_MS


const RERUN_TICKS: = 40

const LOOT_CAP: = 14

const LOOT_CAP_MAX: = 26

const BULK_SELL_MAX_RAR: = 2

const RARE_ONLY_MULT_BP: = 15000

const GEAR_DROP_PCT: = 75
const RARE_DROP_PCT: = 65

const BULK_BTN_MAX_RAR: = 2
const SELL_KEEP_IL_MAX: = 14000
const SELL_KEEP_STATS_MAX: = 8
const SELL_KEEP_RULES_MAX: = 10
const DEATHS_BEFORE_RETREAT: = 0



const SLOTS: Array[String] = ["weapon", "helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring"]
const ARMOR_SLOTS: Array[String] = ["helm", "shoulders", "chest", "gloves", "belt", "pants", "boots"]

const EQUIP_SLOTS: Array[String] = ["weapon", "helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring", "ring2"]

const SLOT_WEIGHTS: = [10, 10, 10, 10, 10, 10, 10, 10, 10, 10]


enum Rarity{COMMON, UNCOMMON, RARE, LEGENDARY, MYTHIC, DIVINE}
const RARITY_KEYS: Array[String] = ["common", "uncommon", "rare", "legendary", "mythic", "divine"]
















const RARITY_PRIMARY: = [1, 2, 4, 4, 4, 4]
const RARITY_SECONDARY: = [0, 0, 3, 1, 2, 3]

const SECONDARY_FALLBACK: Array[String] = ["xp_bp", "gf_bp", "mf_bp", "potion_bp"]




const GREATER_PCT: = 150
const GREATER_MAX: = [0, 0, 0, 0, 1, 4]
const GREATER_BP: = [0, 0, 0, 0, 1500, 2500]




const RARITY_BONUS_PCT: = [20, 40, 50, 60, 60, 90]
const VARIATION_MIN_PM: = 850
const VARIATION_MAX_PM: = 1150

const ITEM_LEVELS_PER_LEVEL: = 10


const WEAPON_SPEED_MIN: = 80
const WEAPON_SPEED_MAX: = 120
const WEAPON_DMG_FLAT: = 5

const HIT_SPREAD_PCT: = 10


const ANCIENT_BP: = 1000
const ANCIENT_MIN_LEVEL: = 70
const MIN_LEGENDARY_LEVEL: = 10


const MIN_DIVINE_DIFFICULTY: = 2



const DIVINE_NPC_DIFFICULTY: = 2
const DIVINE_RESEARCH_GOLD: = 0
const DIVINE_RESEARCH_MAT: = "ash"
const DIVINE_RESEARCH_MAT_N: = 0


const MIN_MYTHIC_DIFFICULTY: = 1
static var MYTHIC_BP: = [0, 32, 48]

const MYTHIC_NORMAL_MULT: = 5





const ABYSSAL_PPM: = 2000
const ABYSSAL_MIN_LEVEL: = 70
const MIN_ABYSSAL_DIFFICULTY: = 2
const ABYSSAL_ITEM_LEVEL: = 850
const ABYSSAL_SEALS: = 7
const ABYSSAL_PRIMARY: = 5


const OWN_CLASS_BP: = 7000






const UPGRADE_CHANCE_PCT: Array[int] = WikiData.UPGRADE_CHANCE_PCT
const UPGRADE_MATS: Array = WikiData.UPGRADE_MATS








const BLESS_MIN_LEVEL: = 10
const BLESS_SLOT_LEVELS: Array[int] = [10, 40, 55, 70]
static var BLESS_PPM: = {"normal": 200, "elite": 2000, "mini": 15000, "boss": 30000}


const BLESS_RARITY: Array = [[17200, 1400], [15600, 1600, 600], [14000, 1850, 900, 250]]
const BLESS_OLD_SUM: = 10000


static func bless_ppm(kind: String, diff: int) -> int:
	var w: Array = BLESS_RARITY[clampi(diff, 0, BLESS_RARITY.size() - 1)]
	var sum: = 0
	for x: int in w:
		sum += x
	return int(BLESS_PPM[kind]) * sum / (2 * BLESS_OLD_SUM)
const BLESS_SELL: Array[int] = [0, 0, 2000, 10000, 50000, 250000]






static var KON_PPM: = {"normal": 42, "elite": 50, "mini": 333, "boss": 667}








const RARE_STAGE_BP: = [4000, 10000]



static func rare_stage_bp(zone: int, depth: int) -> int:
	var last: int = ZONE_COUNT * DEPTHS_PER_ZONE - 1
	var idx: int = clampi((zone - 1) * DEPTHS_PER_ZONE + depth - 1, 0, last)
	return int(RARE_STAGE_BP[0]) + (int(RARE_STAGE_BP[1]) - int(RARE_STAGE_BP[0])) * idx / last
const KON_SELL: = 250



const MINION_SELL: Array[int] = [0, 25, 100, 10000]







const AUCTION_MAX: = 100


const TH_STARS_ON: = true



const TH_CUR2_MAT: = "dawnflame"
const TH_MAX: = 10

const TH_TOTAL_MAX: = 120000
const TH_RELIST_S: = 27 * 3600



const TH_FIX_DURS: = [[2 * 86400, 100], [7 * 86400, 300]]
const TH_AUC_DURS: = [[24 * 3600, 100], [48 * 3600, 200], [3 * 86400, 400]]
const TH_LIST_MIN_GOLD: = 100
const TH_LIST_MIN_STARS: = 1
const TH_BID_STEP_BP: = 500
const TH_SNIPE_S: = 120
const TH_HIST_KEEP: = 60







const TH_MIN_LEVEL: = 20
const TH_HOLD_S: = 3600
const TH_SETTLE_S: = 60

const TH_ODD_X: = 10
const TH_ODD_MIN_N: = 3
const TH_BIG_GOLD: = 50000000
const TH_BIG_STARS: = 5000
const TH_PAIR_N: = 6
const TH_OPS_PER_MIN: = 30
const TH_MIN_PRICE_GOLD: = 10000
const TH_MAX_PRICE_GOLD: = 999000000000000
const GOLD_MAX: = 999000000000000
const TH_MIN_PRICE_STARS: = 10
const TH_MAX_PRICE_STARS: = 1000000
const AUCTION_COOLDOWN_S: = 60
const MAIL_KEEP: = 20
const MAIL_ITEMS: = 10

const MAIL_BUNDLE: = 100

const WITHDRAW_BATCH: = 20
const STEAM_APPID: = 5639130




const BUILD: = "0.53.182"


const TERMS_VER: = 3

const TERMS_PT_VER: = 1

const CHAR_SLOTS: = 7



static func empty_slots(v: Variant = null) -> Array:
	var out: Array = []
	out.resize(CHAR_SLOTS)
	out.fill(v)
	return out




const SERVER_URL: = "https://api.dungekon.com"
const SERVER_URL_FALLBACK: = "https://dungekon-steam-server-production.up.railway.app"

const PLAYTEST_URL: = "https://dungekon-server-production.up.railway.app"
const STEAM_IDENTITY: = "dungekon"

const STEAM_TICKET_HEX: = 5120




const UPGRADE_STEP_PCT: = 5


const UNIQUE_NEAR: = 30

const REMNANT_LEVELS: = 10
const UPGRADE_STEPS: = [1, 1, 2, 2, 2, 3]




const MATERIALS: Array[String] = ["ash", "small_taz"]

const HERBS: Array[String] = ["bloodroot", "moonpetal", "duskcap"]


const PET_STONE: = "pet_stone"
const PET_STONE_BOSS_PPM: = 50000
const PET_LEG_BASE_BP: = 100
const PET_LEG_STEP_BP: = 200
const PET_LEG_STEP_PULLS: = 10
const PET_PULL_GOLD: = 500000
const PET_RARE_BP: = 2000
const PET_MAX_STARS: = 5
const PET_STAR_POWER_BP: = 1000
const PET_STAR_HASTE_BP: = 500
const PET_STAR_AREA_BP: = 1000
const ALL_MATS: Array[String] = ["ash", "small_taz", "dawnflame", "bloodroot", "moonpetal", "duskcap", "pet_stone", "tool_reroll", "tool_unbind", "cube_taz", "ult_cube", "uber_key"]

const BOUND_MATS: Array[String] = ["uber_key"]


const TOOLS: Array[String] = ["tool_reroll", "tool_unbind"]
const TOOL_FLAME: = 5




const MAT_DROPS: Array = [
	["bloodroot", 1, 20000], ["moonpetal", 20, 12500], ["duskcap", 45, 7500], 
	["ash", 1, 8000], ["small_taz", 1, 100000], ["dawnflame", 20, 120], 
]

const TAZ_RATE: = 500
const TAZ_GOLD: = 300000
const MAT_DROP_MULT: = {"normal": 1, "elite": 3, "mini": 12, "boss": 12}


const POTION_HERBS: Array = [{}, {"bloodroot": 6}, {"bloodroot": 12}, {"bloodroot": 16, "moonpetal": 5}, {"bloodroot": 20, "moonpetal": 10}, 
	{"bloodroot": 24, "moonpetal": 14, "duskcap": 4}, {"bloodroot": 28, "moonpetal": 18, "duskcap": 8}, {"bloodroot": 32, "moonpetal": 22, "duskcap": 14}]

const SALVAGE: Array = ForgeData.SALVAGE






const CAPPED_STAT_IL: = 1000
const CAPPED_STAT_KEYS: = {"crit_bp": true, "dodge_bp": true, "cdr_bp": true, "mcr_bp": true, "dr_bp": true, "bigdr_bp": true, "potcd_bp": true, 
	"revive_bp": true, "critres_bp": true, "res_physical_bp": true, "res_fire_bp": true, "res_cold_bp": true, "res_lightning_bp": true, 
	"res_poison_bp": true, "res_arcane_bp": true}
const ITEM_STATS: = {
	"main": [50000, "int"], "dmg_flat": [30000, "int"], 
	"crit_bp": [45, "bp"], "critdmg_bp": [600, "bp"], "aspd_bp": [150, "bp"], 
	"hp": [450000, "int"], "armor": [500000, "int"], "mres": [500000, "int"], 
	"loh": [20000, "int"], "lok": [60000, "int"], "cdr_bp": [60, "bp"], "mana": [50000, "int"], 
	"gf_bp": [200, "bp"], "mf_bp": [200, "bp"], "potion_bp": [200, "bp"], "dodge_bp": [25, "bp"], 
	"edmg": [800, "bp"], 
	"vs_healthy_bp": [1000, "bp"], "vs_injured_bp": [1000, "bp"], "vs_slowed_bp": [1000, "bp"], "boss_bp": [1000, "bp"], 
	"basic_bp": [700, "bp"], "strong_bp": [700, "bp"], "special_bp": [800, "bp"], 
	"mok": [10000, "int"], "regen": [20000, "int"], "mcr_bp": [70, "bp"], 
	"thorns": [100000, "int"], "vuln_bp": [1000, "bp"], "xp_bp": [200, "bp"], "hp_bp": [200, "bp"], "armor_bp": [200, "bp"], 
	"vs_stunned_bp": [1000, "bp"], "vs_bleed_bp": [1000, "bp"], "vs_poison_bp": [1000, "bp"], "vs_distant_bp": [700, "bp"], 
	"vs_burn_bp": [1000, "bp"], "vs_static_bp": [1000, "bp"], 
	"res_poison_bp": [100, "bp"], "res_physical_bp": [100, "bp"], "res_fire_bp": [100, "bp"], "res_cold_bp": [100, "bp"], 
	"res_lightning_bp": [100, "bp"], "res_arcane_bp": [100, "bp"], 
	"move_bp": [100, "bp"], "critres_bp": [200, "bp"], "dot_bp": [1000, "bp"], "dmg_bp": [400, "bp"], 

	"manaregen": [3000, "int"], "heal_bp": [150, "bp"], "shield_bp": [200, "bp"], "potheal_bp": [200, "bp"], "thorns_bp": [300, "bp"], 
	"mres_bp": [150, "bp"], "dr_bp": [30, "bp"], "revive_bp": [120, "bp"], "potcd_bp": [70, "bp"], "minion_bp": [240, "bp"], 
	"lodge": [64000, "int"], "bigdr_bp": [50, "bp"], "moc": [4000, "int"], 
}

const CAP_REVIVE_BP: = 6000
const CAP_POTCD_BP: = 5000
const CAP_BIGDR_BP: = 4000

const EDMG_WEIGHT: = 2


const ITEM_POOLS: = {

	"weapon": {"fixed": ["wdmg"], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
	"helm": {"fixed": ["armor"], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp", "hp", "mana", "cdr_bp", "mres", "dodge_bp", "armor_bp", "thorns", 
			"hp_bp", "mcr_bp", "critres_bp", "potions", "crit_bp", 
			"dmg_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
	"chest": {"fixed": ["armor"], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp", "hp", "mana", "cdr_bp", "mres", "dodge_bp", "armor_bp", "thorns", 
			"hp_bp", "mcr_bp", "critres_bp", "potions", "crit_bp", 
			"dmg_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
	"pants": {"fixed": ["armor"], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp", "hp", "mana", "cdr_bp", "mres", "dodge_bp", "armor_bp", "thorns", 
			"hp_bp", "mcr_bp", "critres_bp", "potions", "crit_bp", 
			"dmg_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
	"boots": {"fixed": ["armor"], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp", "hp", "mana", "cdr_bp", "mres", "dodge_bp", "armor_bp", "thorns", 
			"hp_bp", "mcr_bp", "critres_bp", "potions", "crit_bp", 
			"dmg_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
	"belt": {"fixed": [], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp", "hp", "mana", "cdr_bp", "mres", "dodge_bp", "armor_bp", "thorns", 
			"hp_bp", "mcr_bp", "critres_bp", "potions", "crit_bp", 
			"dmg_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
	"ring": {"fixed": [], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp", "hp", "mana", "cdr_bp", "mres", "dodge_bp", "armor_bp", "thorns", 
			"hp_bp", "mcr_bp", "critres_bp", "potions", "crit_bp", 
			"dmg_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
	"necklace": {"fixed": [], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp", "hp", "mana", "cdr_bp", "mres", "dodge_bp", "armor_bp", "thorns", 
			"hp_bp", "mcr_bp", "critres_bp", "potions", "crit_bp", 
			"dmg_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
	"gloves": {"fixed": ["armor"], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp", "hp", "mana", "cdr_bp", "mres", "dodge_bp", "armor_bp", "thorns", 
			"hp_bp", "mcr_bp", "critres_bp", "potions", "crit_bp", 
			"dmg_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
	"shoulders": {"fixed": ["armor"], 
		"primary": ["main", "dmg_flat", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", "special_bp", "edmg", "vs_healthy_bp", "vs_injured_bp", 
			"vs_slowed_bp", "vs_stunned_bp", "boss_bp", "vs_bleed_bp", "vs_distant_bp", "vs_poison_bp", "dot_bp", "vs_burn_bp", 
			"vs_static_bp", "vuln_bp", "hp", "mana", "cdr_bp", "mres", "dodge_bp", "armor_bp", "thorns", 
			"hp_bp", "mcr_bp", "critres_bp", "potions", "crit_bp", 
			"dmg_bp"], 
		"secondary": ["loh", "lok", "mok", "moc", "minion_bp", "manaregen", "regen", "mf_bp", "gf_bp", "potion_bp", "xp_bp", "revive_bp", "dr_bp", 
			"shield_bp", "thorns_bp", "mres_bp", "heal_bp", "move_bp", "lodge", "potcd_bp", "potheal_bp", "bigdr_bp", "res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp"]}, 
}


























const DROPS: = {
	"normal": {"potion_bp": 3000, "gold_bp": 3000, "gold_mult": 2, "rolls": 1, 
		"min": [8710, 900, 300, 60, 30], "max": [9580, 80, 180, 130, 30], "divine_ppm": 1000}, 
	"elite": {"potion_bp": 10000, "gold_bp": 10000, "gold_mult": 2, "rolls": 1, 
		"min": [0, 6950, 2300, 650, 100], "max": [1500, 1500, 4000, 2900, 100], "divine_ppm": 500}, 
	"mini": {"potion_bp": 10000, "gold_bp": 10000, "gold_mult": 4, "rolls": 1, 
		"min": [3520, 3380, 2250, 700, 150], "max": [2500, 1000, 3550, 2800, 150], "divine_ppm": 1500}, 
	"boss": {"potion_bp": 10000, "gold_bp": 10000, "gold_mult": 5, "rolls": 1, 
		"min": [0, 6000, 3000, 800, 200], "max": [0, 1200, 4500, 4100, 200], "divine_ppm": 2500}, 
}









const DIFFICULTIES: = [

	{"id": "normal", "hp_pct": 100, "dmg_pct": 100, "xp_pct": 100, "loot_bp": 0, "gold_bp": 0, "gold_pct": 100}, 
	{"id": "nightmare", "hp_pct": 350, "dmg_pct": 135, "xp_pct": 150, "loot_bp": 50, "gold_bp": 50, "gold_pct": 116}, 
	{"id": "inferno", "hp_pct": 600, "dmg_pct": 180, "xp_pct": 200, "loot_bp": 100, "gold_bp": 100, "gold_pct": 118}, 
]



const GOLD_BASE_NUM: = 5
const GOLD_BASE_DEN: = 3







const CLASSES: = {
	"knight": {
		"sprite": "chars/knight", "ranged": false, "primary": "str", "armor_pct": 100, 
		"hp": DeskData.HERO_HP, "hp_lvl": DeskData.HERO_HP_PER_LEVEL, "atk_ms": 1000, "mana_regen": 0, 
		"weapons": ["sword", "greatsword", "mace", "spear"], 
	}, 
	"ranger": {
		"sprite": "chars/ranger", "ranged": true, "primary": "dex", "armor_pct": 100, 
		"hp": DeskData.HERO_HP, "hp_lvl": DeskData.HERO_HP_PER_LEVEL, "atk_ms": 1000, "mana_regen": 0, 
		"weapons": ["bow"], 
	}, 
	"mage": {
		"sprite": "chars/mage", "ranged": true, "primary": "int", "armor_pct": 100, 
		"hp": DeskData.HERO_HP, "hp_lvl": DeskData.HERO_HP_PER_LEVEL, "atk_ms": 1000, "mana_regen": 0, 
		"weapons": ["staff", "wand"], 
	}, 
	"assassin": {
		"sprite": "chars/assassin", "ranged": false, "primary": "dex", "armor_pct": 100, 
		"hp": DeskData.HERO_HP, "hp_lvl": DeskData.HERO_HP_PER_LEVEL, "atk_ms": 1000, "mana_regen": 0, 
		"weapons": ["dagger"], 
	}, 

	"monk": {
		"sprite": "chars/monk", "ranged": false, "primary": "str", "armor_pct": 100, 

		"hp": DeskData.HERO_HP, "hp_lvl": DeskData.HERO_HP_PER_LEVEL, "atk_ms": 1150, "mana_regen": 0, "move_pct": 20, 
		"weapons": ["knuckle"], 
	}, 


	"elementalist": {
		"sprite": "chars/elementalist", "ranged": true, "primary": "int", "armor_pct": 100, 
		"hp": DeskData.HERO_HP, "hp_lvl": DeskData.HERO_HP_PER_LEVEL, "atk_ms": 1000, "mana_regen": 0, 
		"weapons": ["staff", "wand"], 
	}, 

	"doomcaller": {
		"sprite": "chars/doomcaller", "ranged": false, "primary": "str", "armor_pct": 100, 
		"hp": DeskData.HERO_HP, "hp_lvl": DeskData.HERO_HP_PER_LEVEL, "atk_ms": 1100, "mana_regen": 0, 
		"weapons": ["mace"], 
	}, 
}
const CLASS_KEYS: Array[String] = ["knight", "ranger", "mage", "assassin", "monk", "elementalist", "doomcaller"]










const ABILITY_SLOTS: = 4
const SLOT_KINDS: Array[String] = ["basic", "strong", "special", "special"]
const STONE_SLOT_LVL: Array = [1, 5, 10, 20]
const STONE_SOCKETS: = 1
const STONE_SOCKET_AT: Array = [1]



const STONE_SUP_LVL: = 40

const STONE_SUP_PPM_MINI: = 2000
const STONE_SUP_PPM_BOSS: = 2500
const STONE_SUP_OWN_PCT: = 40

const STONE_BAG: = 400


const STONE_LVL_DMG_BP: = 100






const SKILL_STONE_DROPS: = false


const STAR_SLOT_REQ: Array = [0, 15, 30, 50]
const STONE_PPM: = 400
const STONE_OWN_W: = 3
const STONE_GLEAM_DIFF: = 1
const STONE_GLEAM_MIN: = 300
const STONE_GLEAM_MAX: = 1000
const STONE_SUP_GLEAM_MIN: = 1000
const STONE_SUP_GLEAM_MAX: = 2500
const STONE_GLEAM_DIFF_MULT: = 150
const STONE_SELL: = 40



const MAX_ABILITY_LEVEL: = 20
const ABILITY_XP_BASE: = 135
const BASE_MANA: = DeskData.HERO_MANA
const DMG_TYPES: Array[String] = ["physical", "fire", "cold", "lightning", "poison", "arcane"]










const ZONE_ELEMENT: Array[String] = ["poison", "fire", "arcane", "poison", "fire", "lightning", "arcane", "cold", "poison", "arcane"]
const INFUSE_PCT: Array[int] = [10, 20, 30]
const INFUSE_NORMAL_ZONE: = 6


static func infusion(zone: int, _depth: int, diff: int) -> Array:
	var el: String = ZONE_ELEMENT[clampi(zone, 1, ZONE_ELEMENT.size()) - 1]
	if diff <= 0 and zone < INFUSE_NORMAL_ZONE:
		return [el, 0]
	return [el, int(INFUSE_PCT[clampi(diff, 0, INFUSE_PCT.size() - 1)])]
const ABILITIES: Dictionary = SkillData.SKILLS
const CLASS_ABILITIES: Dictionary = KitData.CLASS_ABILITIES

const STATUS: Dictionary = KitData.STATUS
const BUFFS: Dictionary = KitData.BUFFS

static var CLASS_STATUS: Dictionary = {}

const UNITS_PER_METER_X10: = 100


const TENACITY_TICKS: = 120


const TENACITY_PCT: Array = [[100, 70, 45, 25, 0], [75, 45, 20, 0], [50, 25, 0]]

const TENACITY_SOFT_PCT: Array = [[100, 85, 70, 55, 40], [85, 65, 45, 35], [65, 45, 30]]



const LUNGE_PCT: = [0, 35, 50]
const LUNGE_ELITE_PCT: = 30
const THROW_PCT: = [0, 20, 30]
static func lunge_pct(diff: int, zone: int) -> int:
	if diff > 0:
		return int(LUNGE_PCT[diff])
	return clampi((zone - 2) * 4, 0, 30)






const POTION_BASE: = 3
const POTIONS: Array = DeskData.POTIONS
const POTION_AT_DEFAULT: = 50


const WEAPON_TYPES: Array[String] = ["sword", "greatsword", "mace", "spear", "bow", "dagger", "staff", "wand", "knuckle"]



const MOBS: Dictionary = DeskData.MOBS
const STAGES: Array = DeskData.STAGES
const ZONES: Array = DeskData.ZONES


















const BALANCE: = {




	"xp": 62, "pen": 10, 


	"xpl": [[50, 100], [60, 68], [70, 44]], 




	"ehp": [[10, 72], [20, 76], [30, 78], [45, 92], [60, 124], [70, 260]], 
	"edmg": [[10, 62], [20, 68], [30, 70], [45, 96], [60, 122], [70, 175]], 
	"boss_hp": 60, "boss_dmg": 80, 
	"guard": {"knight": 3400, "ranger": 2200, "mage": 1000, "assassin": 3800, "monk": 3400, "elementalist": 1800, "doomcaller": 3400}, 






	"guard_end": {"knight": 4000, "ranger": 3600, "mage": 1900, "assassin": 7000, "monk": 4400, "elementalist": 3300, "doomcaller": 4000}, 
	"cdmg": {"knight": 205, "ranger": 112, "mage": 98, "assassin": 188, "monk": 110, "elementalist": 126, "doomcaller": 205}, 



	"cdmg_end": {"knight": 230, "ranger": 128, "mage": 134, "assassin": 228, "monk": 138, "elementalist": 145, "doomcaller": 230}, 



	"ramp": [[100, 100, 100, 100], 







		{"hp": [1350, 1500, 1665, 1855, 2065, 2300, 2560, 2840, 3165, 3515, 3915], "dmg": [285, 305, 330, 360, 385, 410, 440, 475, 515, 555, 590]}, 
		{"hp": [4320, 5265, 6480, 7900, 9650, 11800, 14200, 17550, 21600, 26300, 32400], "dmg": [625, 695, 775, 860, 955, 1065, 1185, 1300, 1495, 1625, 1820]}], 
	"nboss": [40, 50], 
	"zone_gap": 6, 
	"dodge": {"knight": 0, "ranger": 0, "mage": 0, "assassin": 1500, "monk": 0, "elementalist": 0, "doomcaller": 0}, 

	"boss": {"knight": 0, "ranger": 2500, "mage": 2000, "assassin": 0, "monk": 0, "elementalist": 3500, "doomcaller": 0}, 
	"norm": true, 



	"thorns_main": true, 
}

const BALANCE_DESKRAWL: = {
	"xp": 100, "pen": 6, "xpl": [[1, 100], [70, 100]], 
	"ehp": [[15, 100], [70, 100]], "edmg": [[15, 100], [70, 100]], 
	"boss_hp": 100, "boss_dmg": 100, 
	"guard": {"knight": 0, "ranger": 0, "mage": 0, "assassin": 0, "monk": 0, "elementalist": 0, "doomcaller": 0}, 
	"guard_end": {"knight": 0, "ranger": 0, "mage": 0, "assassin": 0, "monk": 0, "elementalist": 0, "doomcaller": 0}, 
	"cdmg": {"knight": 100, "ranger": 100, "mage": 100, "assassin": 100, "monk": 100, "elementalist": 100, "doomcaller": 100}, 
	"ramp": [[100, 100, 100, 100], [350, 350, 135, 135], [600, 600, 180, 180]], 
	"nboss": [100, 100], 
	"zone_gap": 99, 
	"dodge": {"knight": 0, "ranger": 0, "mage": 0, "assassin": 0, "monk": 0, "elementalist": 0, "doomcaller": 0}, 
	"boss": {}, 
	"norm": false, 
	"thorns_main": false, 
}
static var XP_RATE_PCT: int = BALANCE["xp"]
static var XP_PENALTY_LEVELS: int = BALANCE["pen"]
static var XP_EASE: Array = BALANCE["xpl"]
static var ENEMY_HP_EASE: Array = BALANCE["ehp"]
static var ENEMY_DMG_EASE: Array = BALANCE["edmg"]
static var BOSS_HP_PCT: int = BALANCE["boss_hp"]
static var BOSS_DMG_PCT: int = BALANCE["boss_dmg"]
static var CLASS_GUARD_BP: Dictionary = BALANCE["guard"].duplicate()
static var CLASS_GUARD_END_BP: Dictionary = BALANCE["guard_end"].duplicate()
const GUARD_FROM_LEVEL: = 50




static func class_guard_bp(cls: String, lvl: int) -> int:
	var base: int = int(CLASS_GUARD_BP.get(cls, 0))
	var last: int = int(CLASS_GUARD_END_BP.get(cls, base))
	return base + (last - base) * clampi(lvl - GUARD_FROM_LEVEL, 0, MAX_LEVEL - GUARD_FROM_LEVEL) / (MAX_LEVEL - GUARD_FROM_LEVEL)
static var CLASS_DMG_PCT: Dictionary = BALANCE["cdmg"].duplicate()
static var CLASS_DMG_END_PCT: Dictionary = BALANCE.get("cdmg_end", BALANCE["cdmg"]).duplicate()



static func class_dmg_pct(cls: String, lvl: int) -> int:
	var base: int = int(CLASS_DMG_PCT.get(cls, 100))
	var last: int = int(CLASS_DMG_END_PCT.get(cls, base))
	return base + (last - base) * clampi(lvl - GUARD_FROM_LEVEL, 0, MAX_LEVEL - GUARD_FROM_LEVEL) / (MAX_LEVEL - GUARD_FROM_LEVEL)
static var ZONE_REQ_GAP: int = BALANCE["zone_gap"]


static var CLASS_DODGE_BP: Dictionary = BALANCE["dodge"].duplicate()

static var CLASS_BOSS_BP: Dictionary = BALANCE["boss"].duplicate()





static var ZONE_NORM: bool = BALANCE["norm"]
static var THORNS_MAIN: bool = BALANCE["thorns_main"]
static var _norm_cache: Array = []




static func class_dmg_shown(cls: String) -> int:
	var low: = 1 << 30
	for c: String in CLASS_DMG_PCT:
		low = mini(low, int(CLASS_DMG_PCT[c]))
	return (int(CLASS_DMG_PCT.get(cls, low)) * 100 + low / 2) / maxi(1, low)
static var DIFF_RAMP: Array = BALANCE["ramp"].duplicate(true)
static var NBOSS_PCT: Array = BALANCE["nboss"].duplicate()



static func set_balance(b: Dictionary) -> void :
	XP_RATE_PCT = int(b["xp"])
	XP_PENALTY_LEVELS = int(b["pen"])
	XP_EASE = b.get("xpl", [[1, 100], [70, 100]])
	ENEMY_HP_EASE = b["ehp"]
	ENEMY_DMG_EASE = b["edmg"]
	BOSS_HP_PCT = int(b["boss_hp"])
	BOSS_DMG_PCT = int(b["boss_dmg"])
	CLASS_GUARD_BP = b["guard"].duplicate()
	CLASS_GUARD_END_BP = b.get("guard_end", b["guard"]).duplicate()
	CLASS_DMG_PCT = b["cdmg"].duplicate()
	CLASS_DMG_END_PCT = b.get("cdmg_end", b["cdmg"]).duplicate()
	ZONE_REQ_GAP = int(b.get("zone_gap", 99))
	CLASS_DODGE_BP = b.get("dodge", {}).duplicate()
	CLASS_BOSS_BP = b.get("boss", {}).duplicate()
	ZONE_NORM = bool(b.get("norm", false))
	THORNS_MAIN = bool(b.get("thorns_main", false))
	DIFF_RAMP = b["ramp"].duplicate(true)
	NBOSS_PCT = b["nboss"].duplicate()






const UPG_DIFF_HP: Array = [[100, 100], [150, 400], [400, 800]]

static func upg_hp_pct(diff: int, zone: int, depth: int) -> int:
	if diff <= 0 or diff >= UPG_DIFF_HP.size():
		return 100
	var a: float = float(UPG_DIFF_HP[diff][0])
	var b: float = float(UPG_DIFF_HP[diff][1])
	var last: int = ZONE_COUNT * DEPTHS_PER_ZONE - 1
	var idx: int = clampi((zone - 1) * DEPTHS_PER_ZONE + depth - 1, 0, last)
	return int(round(a * pow(b / a, float(idx) / float(last))))


static func diff_pct(diff: int, what: int, zone: int, depth: int) -> int:
	if diff > 0 and what == 0:
		return diff_pct_base(diff, what, zone, depth) * upg_hp_pct(diff, zone, depth) / 100
	return diff_pct_base(diff, what, zone, depth)


static func diff_pct_base(diff: int, what: int, zone: int, depth: int) -> int:
	if diff <= 0:
		return int(DIFFICULTIES[0]["hp_pct" if what == 0 else "dmg_pct"])
	var ramp: Variant = DIFF_RAMP[diff]
	if typeof(ramp) == TYPE_DICTIONARY:


		var pts: Array = ramp["hp" if what == 0 else "dmg"]
		var z: int = clampi(zone, 1, pts.size() - 1)
		var d: int = clampi(depth, 1, DEPTHS_PER_ZONE)
		return int(pts[z - 1]) + (int(pts[z]) - int(pts[z - 1])) * (d - 1) / DEPTHS_PER_ZONE
	var last: int = ZONE_COUNT * DEPTHS_PER_ZONE - 1
	var idx: int = clampi((zone - 1) * DEPTHS_PER_ZONE + depth - 1, 0, last)
	var a: int = int(ramp[what * 2])
	var b: int = int(ramp[what * 2 + 1])
	return a + (b - a) * idx / last




static func ramp_points(a: int, b: int) -> Array:
	var out: Array = []
	for i in ZONE_COUNT + 1:
		out.append(int(round(float(a) * pow(float(b) / float(a), float(i) / float(ZONE_COUNT)))))
	return out






static func stage_norm_pct(zone: int, depth: int, what: int) -> int:
	if not ZONE_NORM:
		return 100
	if _norm_cache.is_empty():
		var avgs: Array = []
		for z in range(1, ZONE_COUNT + 1):
			for d in range(1, DEPTHS_PER_ZONE + 1):
				var hp: = 0
				var dmg: = 0
				var n: = 0
				for mob: String in stage_mobs(z, d):
					if int(MOBS[mob]["lead"]) > 0:
						continue
					hp += _mob_base(mob, "hp", 1)

					dmg += _mob_base(mob, "dmg", 1) * int(MOBS[mob]["aspd"]) / 10
					n += 1
				avgs.append([hp * 100 / maxi(1, n), dmg * 100 / maxi(1, n)])
		var ref_hp: = 0
		var ref_dmg: = 0
		for d in DEPTHS_PER_ZONE:
			ref_hp += int(avgs[avgs.size() - 1 - d][0])
			ref_dmg += int(avgs[avgs.size() - 1 - d][1])
		for a: Array in avgs:
			_norm_cache.append([ref_hp * 100 / DEPTHS_PER_ZONE / maxi(1, int(a[0])), ref_dmg * 100 / DEPTHS_PER_ZONE / maxi(1, int(a[1]))])
	var idx: int = clampi((zone - 1) * DEPTHS_PER_ZONE + depth - 1, 0, _norm_cache.size() - 1)
	return int(_norm_cache[idx][what])







static func zone_req_level(_zone: int, _diff: int = 0) -> int:
	return 1




static func enemy_ease(pts: Array, lvl: int, diff: int = 0) -> int:
	if diff >= 1:
		return 100
	var pct: int = int(pts[pts.size() - 1][1])
	if lvl <= int(pts[0][0]):
		pct = int(pts[0][1])
	else:
		for i in range(1, pts.size()):
			var a: Array = pts[i - 1]
			var b: Array = pts[i]
			if lvl <= int(b[0]):
				pct = int(a[1]) + (int(b[1]) - int(a[1])) * (lvl - int(a[0])) / (int(b[0]) - int(a[0]))
				break
	return pct



const ELITE_HP_MULT: = 3




const BEST_KILLS: = [1000, 500, 200]
const BEST_MODS: = [[["gf_bp", 200], ["xp_bp", 100]], [["mf_bp", 300]], [["dmg_bp", 200], ["hp_bp", 200]]]
const ELITE_DMG_PCT: = 150








const REFORGE_MIN_RAR: = 2
const REFORGE_GOLD_MULT: = 40
const REFORGE_STEP_PCT: = 50
const REFORGE_MAX_STEPS: = 10
const REFORGE_MATS_AT: = 2


static func reforge_cost(item: Dictionary) -> int:
	var base: int = 3 * maxi(1, Items.item_level(item)) * (2 if item.get("ancient", false) else 1) * REFORGE_GOLD_MULT
	return base * (100 + REFORGE_STEP_PCT * mini(REFORGE_MAX_STEPS, int(item.get("rfn", 0)))) / 100


static func reforge_mats(item: Dictionary) -> Dictionary:
	var table: Array = UPGRADE_MATS[clampi(int(item["rar"]), 0, UPGRADE_MATS.size() - 1)]
	return table[mini(REFORGE_MATS_AT, table.size() - 1)]











const ELIXIR_TICKS: = 36000
const ELIXIR_MIN_LEVEL: = 10


const ELIXIRS: = {
	"insight": {"mods": [["xp_bp", 500]], "gold": 0, "mats": {"bloodroot": 10}, "col": "6fa8ff", "group": "fortune"}, 
	"fortune": {"mods": [["gf_bp", 1000]], "gold": 0, "mats": {"bloodroot": 6, "moonpetal": 2, "duskcap": 2}, "col": "f2c84b", "group": "fortune"}, 
	"plunder": {"mods": [["mf_bp", 500]], "gold": 0, "mats": {"bloodroot": 6, "moonpetal": 4, "duskcap": 3}, "col": "6fd97a", "group": "fortune"}, 
	"vigor": {"mods": [["hp_bp", 500]], "gold": 0, "mats": {"bloodroot": 8, "moonpetal": 4}, "col": "ff7aa8", "group": "battle"}, 
	"wrath": {"mods": [["dmg_bp", 400]], "gold": 0, "mats": {"bloodroot": 8, "moonpetal": 4}, "col": "ff8a3d", "group": "battle"}, 
	"swiftness": {"mods": [["move_bp", 600]], "gold": 0, "mats": {"bloodroot": 6}, "col": "dfeaf2", "group": "battle"}, 
	"ward_fire": {"mods": [["res_fire_bp", 1000]], "gold": 0, "mats": {"bloodroot": 6, "moonpetal": 3}, "col": "ff6a3a", "group": "ward"}, 
	"ward_cold": {"mods": [["res_cold_bp", 1000]], "gold": 0, "mats": {"bloodroot": 6, "moonpetal": 3}, "col": "7fd4ff", "group": "ward"}, 
	"ward_lightning": {"mods": [["res_lightning_bp", 1000]], "gold": 0, "mats": {"bloodroot": 6, "moonpetal": 3}, "col": "f4e05a", "group": "ward"}, 
	"ward_poison": {"mods": [["res_poison_bp", 1000]], "gold": 0, "mats": {"bloodroot": 6, "moonpetal": 2, "duskcap": 1}, "col": "8ee05a", "group": "ward"}, 
	"ward_arcane": {"mods": [["res_arcane_bp", 1000]], "gold": 0, "mats": {"bloodroot": 6, "moonpetal": 2, "duskcap": 1}, "col": "c48cff", "group": "ward"}, 
	"ward_physical": {"mods": [["res_physical_bp", 600]], "gold": 0, "mats": {"bloodroot": 8, "moonpetal": 3, "duskcap": 1}, "col": "c9b99a", "group": "ward"}, 
}
const ELIXIR_ORDER: Array[String] = ["insight", "fortune", "plunder", "vigor", "wrath", "swiftness", 
	"ward_fire", "ward_cold", "ward_lightning", "ward_poison", "ward_arcane", "ward_physical"]
const ELIXIR_GROUPS: Array[String] = ["fortune", "battle", "ward"]

const ELIXIR_DURS: Array = [[1, 100], [3, 250], [8, 600]]


static func elixir_mats(id: String, dur: int) -> Dictionary:
	var out: = {}
	if not ELIXIRS.has(id):
		return out
	var pct: int = int(ELIXIR_DURS[clampi(dur, 0, ELIXIR_DURS.size() - 1)][1])
	for m: String in ELIXIRS[id]["mats"]:
		out[m] = (int(ELIXIRS[id]["mats"][m]) * pct + 99) / 100
	return out


static func elixir_ticks(dur: int) -> int:
	return int(ELIXIR_DURS[clampi(dur, 0, ELIXIR_DURS.size() - 1)][0]) * ELIXIR_TICKS



static func elixir_gold(id: String, lvl: int) -> int:
	return int(ELIXIRS[id]["gold"]) if ELIXIRS.has(id) else 0












const CHAMP_MIN_LEVEL: = 30
const CHAMP_HP_PCT: = 220
const CHAMP_DMG_PCT: = 120
const CHAMP_XP_MULT: = 3
const CHAMP_SIZE_PCT: = 118

const CHAMP_BP: = [[800, 1800], [2000, 2000], [2300, 2300]]
const TRAITS: = {
	"swift": {"col": "6fd3ff", "from": 30, "aspd": 135, "move": 135}, 
	"brutal": {"col": "ff5a48", "from": 30, "dmg": 130}, 
	"ironhide": {"col": "c3ccd6", "from": 30, "hp": 150}, 
	"leeching": {"col": "d0407a", "from": 40, "leech": 5, "leech_max": 12}, 
	"enraged": {"col": "ff9a3c", "from": 40, "rage_at": 40, "rage_dmg": 150}, 
	"warded": {"col": "a58bff", "from": 50, "ward_at": 50, "ward_pct": 40}, 

	"u_pierce": {"col": "ff3b30", "ult": true, "pierce": true}, 
	"u_unstop": {"col": "ffb347", "ult": true, "ccimm": true}, 
	"u_rush": {"col": "ff7a3c", "ult": true, "move": 300}, 
	"u_aegis": {"col": "ff9a8a", "ult": true, "hp": 160}, 
	"u_resist": {"col": "d06aff", "ult": true, "eres": 5000}, 
	"u_prism": {"col": "ff5ad0", "ult": true, "prism": true}, 
}
const ULT_TRAIT_IDS: Array[String] = ["u_pierce", "u_unstop", "u_rush", "u_aegis", "u_resist", "u_prism"]
const TRAIT_IDS: Array[String] = ["swift", "brutal", "ironhide", "leeching", "enraged", "warded"]


static func champ_bp(lvl: int, diff: int) -> int:
	if lvl < CHAMP_MIN_LEVEL:
		return 0
	var r: Array = CHAMP_BP[clampi(diff, 0, CHAMP_BP.size() - 1)]
	return int(r[0]) + (int(r[1]) - int(r[0])) * clampi(lvl - CHAMP_MIN_LEVEL, 0, MAX_LEVEL - CHAMP_MIN_LEVEL) / (MAX_LEVEL - CHAMP_MIN_LEVEL)



static func traits_at(lvl: int) -> Array:
	var out: Array = []
	for id: String in TRAIT_IDS:
		if lvl >= int(TRAITS[id]["from"]):
			out.append(id)
	return out



const CORRUPT_STAGE_BP: = 0

const CORRUPT_STAT_PCT: = 120



const CORRUPT_CHAMP_HP_PCT: = 200



const SHARDS: Array = [
	{"id": "tainted", "min": 1, "max": 200, "col": "c9605a"}, 
	{"id": "blighted", "min": 201, "max": 400, "col": "e0453a"}, 
	{"id": "defiled", "min": 401, "max": 600, "col": "d02a6a"}, 
	{"id": "dread", "min": 601, "max": 900, "col": "a83ad6"}, 
	{"id": "void", "min": 901, "max": 99999, "col": "7a4dff"}, 
]

const CORRUPT_SHARD_COST: = 1


const CORRUPT_OUTCOMES: Array = [34, 33, 33]
const CORRUPT_BUFF_PCT: = 20



static func shard_for(item_level: int) -> String:
	for sh: Dictionary in SHARDS:
		if item_level <= int(sh["max"]):
			return str(sh["id"])
	return str(SHARDS[-1]["id"])


static func shard_def(id: String) -> Dictionary:
	for sh: Dictionary in SHARDS:
		if str(sh["id"]) == id:
			return sh
	return SHARDS[0]



static func stage_shard(zone: int, depth: int, diff: int) -> String:
	if diff > 0:
		return shard_for(stage_item_level(zone, depth, diff))
	return shard_for(int(enemy_levels(zone, depth, 0)[1]) * ITEM_LEVELS_PER_LEVEL)






const CLASS_DMG_TYPES: = {"knight": ["physical", "fire"], "ranger": ["physical", "poison", "fire"], "mage": ["fire", "cold", "lightning"], 
	"assassin": ["physical", "poison"], "monk": ["physical"], "elementalist": ["fire", "cold", "lightning", "poison"], "doomcaller": ["physical", "fire"]}



const STAT_NEEDS: = {
	"vs_burn_bp": ["burn"], "vs_bleed_bp": ["bleed", "rupture"], "vs_poison_bp": ["poison"], "vs_static_bp": ["static"], 
	"vuln_bp": ["vulnerable"], "vs_slowed_bp": ["kind:slow", "kind:root"], "vs_stunned_bp": ["kind:cc"], "dot_bp": ["kind:dot"], 
}





static func stat_allowed(key: String, cls: String) -> bool:
	if not CLASS_STATUS.has(cls):
		return true
	if key.begins_with("dmg_") and key.ends_with("_bp") and key.trim_prefix("dmg_").trim_suffix("_bp") in DMG_TYPES:
		return key.trim_prefix("dmg_").trim_suffix("_bp") in CLASS_DMG_TYPES[cls]


	if key == "vs_distant_bp":
		return bool(CLASSES[cls]["ranged"]) if CLASSES.has(cls) else true
	if not STAT_NEEDS.has(key):
		return true
	var can: Dictionary = CLASS_STATUS[cls]
	for need: String in STAT_NEEDS[key]:
		if need.begins_with("kind:"):
			for sid: String in can:
				if str(STATUS[sid]["kind"]) == need.trim_prefix("kind:"):
					return true
		elif can.has(need):
			return true
	return false





const ELEMENT_VS: = {"fire": "vs_burn_bp", "bleed": "vs_bleed_bp", "poison": "vs_poison_bp", "cold": "vs_slowed_bp", "lightning": "vs_static_bp"}

static func stat_family(key: String, cls: String) -> Array:
	if key.begins_with("dmg_") and key.ends_with("_bp") and key.trim_prefix("dmg_").trim_suffix("_bp") in DMG_TYPES:
		var out: Array = []
		for el: String in KitData.CLASS_ELEMENTS.get(cls, []):
			out.append("dmg_%s_bp" % str(KitData.ELEMENTS[el][1]))
		for t: String in CLASS_DMG_TYPES.get(cls, []):
			out.append("dmg_%s_bp" % t)

		return out + ["boss_bp", "vs_healthy_bp", "vs_injured_bp"]
	if key == "dot_bp":
		return ["strong_bp", "special_bp", "basic_bp", "boss_bp"]
	if STAT_NEEDS.has(key):
		var out2: Array = []
		for el: String in KitData.CLASS_ELEMENTS.get(cls, []):
			out2.append(str(ELEMENT_VS[el]))
		return out2 + ["vs_slowed_bp", "vs_stunned_bp", "vuln_bp", "boss_bp", "vs_healthy_bp", "vs_injured_bp"]
	return []




const WEAPON_ICONS: = 24
const LEGEND_ICONS: = {"bow": 18, "dagger": 23, "greatsword": 18, "mace": 24, "spear": 24, "staff": 24, "sword": 18, "wand": 24, "knuckle": 24}
const GEAR_ICONS: = {
	"helm": {
		"knight": ["C_Elm03", "sk_barbute", "sk_crosshelm", "C_Elm04"], 
		"doomcaller": ["C_Elm03", "sk_barbute", "C_Elm04"], 
		"ranger": ["C_Elm01", "sk_leatherhelm", "sk_hood"], 
		"mage": ["C_Hat01", "C_Hat02"], 
		"assassin": ["sk_hood", "C_Elm01", "sk_leatherhelm"], 
		"monk": ["C_Hat01", "sk_hood", "C_Elm01"], 
		"elementalist": ["C_Hat02", "C_Hat01"], 
	}, 
	"chest": {
		"knight": ["sk_ironarmor", "A_Armor04", "sk_steelarmor", "A_Armour02", "sk_platearmor", "A_Armor05", "A_Armour03"], 
		"doomcaller": ["sk_ironarmor", "A_Armor04", "sk_steelarmor", "A_Armour02", "sk_platearmor", "A_Armor05", "A_Armour03"], 
		"ranger": ["A_Armour01", "sk_leatherarmor", "sk_greentunic"], 
		"mage": ["A_Clothing01", "A_Clothing02", "sk_bluetunic"], 
		"assassin": ["sk_leatherarmor", "A_Armour01", "sk_greentunic"], 
		"monk": ["A_Clothing02", "A_Clothing01", "sk_greentunic"], 
		"elementalist": ["A_Clothing02", "sk_bluetunic", "A_Clothing01"], 
	}, 
	"boots": {
		"knight": ["A_Shoes04", "sk_steelboots", "A_Shoes05"], 
		"doomcaller": ["A_Shoes04", "sk_steelboots", "A_Shoes05"], 
		"ranger": ["A_Shoes01", "sk_leatherboots", "A_Shoes03"], 
		"mage": ["A_Shoes02", "A_Shoes06", "A_Shoes07"], 
		"assassin": ["sk_leatherboots", "A_Shoes01", "A_Shoes03"], 
		"monk": ["A_Shoes02", "A_Shoes01", "sk_leatherboots"], 
		"elementalist": ["A_Shoes06", "A_Shoes02", "A_Shoes07"], 
	}, 
	"gloves": {
		"knight": ["sk_glove_m_0", "sk_glove_m_1", "sk_glove_m_2", "sk_glove_m_3", "sk_glove_m_4"], 
		"doomcaller": ["sk_glove_m_0", "sk_glove_m_1", "sk_glove_m_2", "sk_glove_m_3", "sk_glove_m_4"], 
		"any": ["sk_glove_l_0", "sk_glove_l_1", "sk_glove_l_2", "sk_glove_l_3", "sk_glove_l_4"], 
	}, 
	"shoulders": {"any": ["sk_cloak_1", "sk_cloak_0", "sk_cloak_3", "sk_cloak_2", "sk_cloak_4"]}, 
	"belt": {"any": ["sk_belt_0", "sk_belt_1", "sk_belt_3", "sk_belt_2", "sk_belt_4"]}, 
	"pants": {
		"knight": ["sk_trousers_0", "sk_trousers_1", "sk_trousers_3", "sk_trousers_2", "sk_trousers_4"], 
		"doomcaller": ["sk_trousers_0", "sk_trousers_1", "sk_trousers_3", "sk_trousers_2", "sk_trousers_4"], 
		"any": ["sk_shorts_0", "sk_shorts_1", "sk_trousers_0", "sk_shorts_3", "sk_shorts_2", "sk_shorts_4"], 
	}, 
	"ring": {"any": ["Ac_Ring01", "sk_ring", "Ac_Ring02", "sk_diamondring"]}, 
	"necklace": {"any": ["sk_beads", "sk_tribal", "Ac_Necklace01", "Ac_Necklace02", "Ac_Necklace03", "sk_goldnecklace", "Ac_Necklace04", 
		"Ac_Necklace05", "Ac_Necklace06", "Ac_Necklace07", "Ac_Necklace08", "Ac_Medal01", "Ac_Medal02", "Ac_Medal03", "Ac_Medal04"]}, 
}
const LEGEND_NAMES: = 8







const LIFE: Dictionary = LifeData.NODES
const LIFE_KEYS: Array[String] = LifeData.KEYS

const LIFE_OLD_RING_COST: Array[int] = [25, 40, 120, 400, 1000, 2500, 6000, 15000, 30000, 60000, 120000, 250000]





const TALENTS: Dictionary = KitData.TALENTS
const CLASS_TALENTS: Dictionary = KitData.CLASS_TALENTS
const TALENT_ROWS: Array[int] = [0, 3, 8, 15, 22, 30, 40, 50, 58, 64]



const HERO_TIER_LVL: Array[int] = [1, 10, 25, 40, 55, 70]

const HERO_TIER_SRC: Array = [[3, false], [15, true], [22, false], [30, true], [50, true], [64, true]]



static func talent_board(id: String) -> String:
	return str(TALENTS[id].get("path", "")) if str(TALENTS[id].get("cls", "")) == "*" else ""



static func board_req(id: String) -> int:
	return int(TALENTS[id]["req"])


static func is_special(id: String) -> bool:
	return bool(TALENTS[id].get("special", false))




const ASC_LVL: Array[int] = [10, 20, 30, 40, 55, 70]
const ASCENDANCIES: Dictionary = KitData.ASCENDANCIES
const ASC_ROWS: = 4


static func asc_list(cls: String) -> Array:
	return KitData.CLASS_ASC.get(cls, [])



static func asc_row(aid: String, row: int) -> Array:
	var out: Array = []
	if not ASCENDANCIES.has(aid):
		return out
	for nid: String in ASCENDANCIES[aid]["nodes"]:
		if int(TALENTS[nid]["row"]) == row:
			out.append(nid)
	return out



static func asc_points(lvl: int) -> int:
	var n: = 0
	for k in range(1, ASC_LVL.size()):
		if lvl >= ASC_LVL[k]:
			n += 1
	return n




static func hero_rank(id: String) -> int:
	return maxi(1, (int(TALENTS[id]["max"]) + 1) / 2)



static func hero_tier_choices(cls: String, tier: int) -> Array:
	var out: Array = []
	if tier < 0 or tier >= HERO_TIER_SRC.size():
		return out
	var want: Array = HERO_TIER_SRC[tier]
	for path: String in KitData.TALENT_PATHS.get(cls, []):
		for id: String in CLASS_TALENTS.get(cls, []):
			var t: Dictionary = TALENTS[id]
			if str(t["path"]) == path and int(t["req"]) == int(want[0]) and (str(t["cap"]) != "") == bool(want[1]) and not t.get("minor", false):
				out.append(id)
				break
	return out


const TALENT_REFUND_GOLD: = 0








const PARAGON_POINTS: = 1
const PARAGON: = {
	"main": {"cat": "core", "stat": "main", "per": 1, "max": 0}, 
	"move": {"cat": "core", "stat": "move_bp", "per": 50, "max": 50}, 
	"mana": {"cat": "core", "stat": "mana", "per": 2, "max": 50}, 
	"crit": {"cat": "offense", "stat": "crit_bp", "per": 10, "max": 0}, 
	"critdmg": {"cat": "offense", "stat": "critdmg_bp", "per": 200, "max": 0}, 
	"aspd": {"cat": "offense", "stat": "aspd_bp", "per": 40, "max": 50}, 
	"cdr": {"cat": "offense", "stat": "cdr_bp", "per": 20, "max": 50}, 
	"armor": {"cat": "defense", "stat": "armor_bp", "per": 100, "max": 0}, 
	"mres": {"cat": "defense", "stat": "mres_bp", "per": 100, "max": 0}, 
	"hp": {"cat": "defense", "stat": "hp_bp", "per": 50, "max": 0}, 
	"regen": {"cat": "defense", "stat": "regen_mhp_bp", "per": 5, "max": 50}, 
	"loh": {"cat": "utility", "stat": "loh_mhp_bp", "per": 1, "max": 25}, 
	"potion": {"cat": "utility", "stat": "potion_bp", "per": 500, "max": 0}, 
}
const PARAGON_KEYS: Array[String] = ["main", "move", "mana", "crit", "critdmg", "aspd", "cdr", "armor", "mres", "hp", "regen", "loh", "potion"]
const PARAGON_CATS: Array[String] = ["core", "offense", "defense", "utility"]




const PARAGON_KNOTS: = [[1, 56063], [10, 63212], [20, 184023], [50, 242191], [200, 242191], [300, 568377], [400, 779240], [475, 1745254]]
const PARAGON_GROWTH: = 12880
const PARAGON_REF: = 50000


const STASH_BASE: = 40
const STASH_PAGE: = 40
const STASH_FREE_PAGES: = 10
const STASH_CAP: = STASH_FREE_PAGES * 40
const STASH_NAME_MAX: = 14
const CHARM_STASH: = 50
const POUCH_STASH: = 50
const SIGIL_STASH: = 50


static func _static_init() -> void :

	for cls_key: String in KitData.CLASS_STATUS:
		CLASS_STATUS[cls_key] = {}
		for sid: String in KitData.CLASS_STATUS[cls_key]:
			CLASS_STATUS[cls_key][sid] = true





const CAP_CRIT_BP: = 7000
const CAP_ASPD_BP: = 1000000


const SIGIL_LEG_BP: = 3000





const SIGIL_BASE_PPM: Dictionary = {"normal": 400, "elite": 2000, "mini": 2000, "boss": 6000}
const SIGIL_STEP_PPM: = 40

const SIGIL_CAP_PPM: Dictionary = {"normal": 8000, "elite": 20000, "mini": 20000, "boss": 30000}
const SIGIL_START: Dictionary = {3: 7, 4: 70, 5: 140}

const SIGIL_TIER_PCT: Dictionary = {3: 100, 4: 20, 5: 5}
const SIGIL_DROP_DIV: = 2

static func stage_index(diff: int, zone: int, depth: int) -> int:
	return diff * ZONE_COUNT * DEPTHS_PER_ZONE + (zone - 1) * DEPTHS_PER_ZONE + depth - 1



static func sigil_ppm(kind: String, tier: int, diff: int, zone: int, depth: int, endless_stage: int = 0) -> int:
	if not SIGIL_START.has(tier) or not SIGIL_BASE_PPM.has(kind):
		return 0
	var g: int
	if endless_stage > 0:
		if tier == Rarity.LEGENDARY:
			return 0
		g = stage_index(2, ZONE_COUNT, DEPTHS_PER_ZONE) + endless_stage
	else:
		g = stage_index(diff, zone, depth)
	var start: int = int(SIGIL_START[tier])
	if g < start:
		return 0
	var base: int = int(SIGIL_BASE_PPM[kind])
	return mini(int(SIGIL_CAP_PPM[kind]), base + SIGIL_STEP_PPM * (g - start)) * int(SIGIL_TIER_PCT[tier]) / 100 / SIGIL_DROP_DIV

const ENDLESS_IL_PER_STAGE: = 3

const SIGIL_BUY_FLAME: = 2


const FUSE_N: = 100
const FUSE_NEXT: = {3: 4, 4: 5}
const SIGIL_BUY_ODDS: Array = [10000, 0, 0]

const SIGIL_BIND_TAZ: Array = [50, 150, 400]

const HITCAP_ICD_MS: = 30000
const CAP_DODGE_BP: = 4500
const CAP_ARMOR_RED_BP: = 10000
const CAP_CDR_BP: = 8500



const CAP_SAFE_CDR_BP: = 4000
const SAFE_DUR_MAX_PCT: = 150


const FATAL_SHARED_MS: = 30000


static func safe_buff(sid: String) -> bool:
	var b: Dictionary = BUFFS.get(sid, {})
	return bool(b.get("invuln", false)) or bool(b.get("nodeath", false))

static var _safe_ab: = {}

static func safe_ability(id: String) -> bool:
	if _safe_ab.has(id):
		return bool(_safe_ab[id])
	var out: = false
	for b: Variant in ABILITIES.get(id, {}).get("buffs", []):
		var sid: String = str(b[0]) if typeof(b) == TYPE_ARRAY else str(b)
		if safe_buff(sid):
			out = true
	_safe_ab[id] = out
	return out
const CAP_RES_BP: = 7000
const CAP_MCR_BP: = 8500
const CAP_DR_BP: = 6500




const DMG_FLOOR_BP: = 700
const DMG_KNEE_BP: = 1500


static func dmg_after_floor_bp(rest_bp: int) -> int:
	if rest_bp >= DMG_KNEE_BP:
		return rest_bp
	return DMG_FLOOR_BP + (DMG_KNEE_BP - DMG_FLOOR_BP) * maxi(0, rest_bp) / DMG_KNEE_BP

const DEX_CRITRES: = 1500

const HEALTHY_ABOVE_PCT: = 80
const INJURED_BELOW_PCT: = 30




static func early_xp_pct(hero_lvl: int) -> int:
	return maxi(1, XP_RATE_PCT * enemy_ease(XP_EASE, hero_lvl) / 100) if hero_lvl < MAX_LEVEL else 100



static func stage(zone: int, depth: int) -> Dictionary:
	return STAGES[clampi((zone - 1) * DEPTHS_PER_ZONE + depth - 1, 0, STAGES.size() - 1)]



static func stage_waves(zone: int, depth: int) -> int:
	return int(stage(zone, depth)["enc"])



static func stage_needs_key(zone: int, depth: int) -> bool:
	return bool(stage(zone, depth)["key"])




static func enemy_levels(zone: int, depth: int, diff: int = 0) -> Array:
	if diff > 0:
		return [MAX_LEVEL, MAX_LEVEL]
	return stage(zone, depth)["lvl"]


static func enemy_level(zone: int, depth: int, diff: int = 0) -> int:
	return int(enemy_levels(zone, depth, diff)[0])







const DIFF_ITEM_LEVEL: = [[0, 0], [800, 900], [900, 1000]]
const DIFF_ITEM_LEVEL_SPREAD: = 10

static func stage_item_level(zone: int, depth: int, diff: int) -> int:
	if diff <= 0:
		return 0
	var r: Array = DIFF_ITEM_LEVEL[clampi(diff, 1, DIFF_ITEM_LEVEL.size() - 1)]
	var lvl: int = clampi(int(stage(zone, depth)["lvl"][0]), 1, MAX_LEVEL)
	return int(r[0]) + round_div((int(r[1]) - int(r[0])) * (lvl - 1), MAX_LEVEL - 1)







static func xp_level_sixths(hero_lvl: int, enemy_lvl: int) -> int:
	return clampi(XP_PENALTY_LEVELS - (hero_lvl - enemy_lvl), 0, XP_PENALTY_LEVELS)



static func xp_level_pct(hero_lvl: int, enemy_lvl: int) -> int:
	return xp_level_sixths(hero_lvl, enemy_lvl) * 100 / XP_PENALTY_LEVELS




static func _mob_base(mob: String, key: String, diff: int) -> int:
	var d: Dictionary = MOBS[mob]
	if diff > 0 and int(d["hd_" + key]) > 0:
		return int(d["hd_" + key])
	return int(d[key])




static func enemy_hp(mob: String, lvl: int, diff: int = 0) -> int:
	return maxi(1, _mob_base(mob, "hp", diff) * DeskData.HP_GROWTH[clampi(lvl, 1, MAX_LEVEL)] / 1000 * enemy_ease(ENEMY_HP_EASE, lvl, diff) / 100)



static func enemy_dmg(mob: String, lvl: int, diff: int = 0) -> int:
	return maxi(1, _mob_base(mob, "dmg", diff) * DeskData.DMG_GROWTH[clampi(lvl, 1, MAX_LEVEL)] / 1000 * enemy_ease(ENEMY_DMG_EASE, lvl, diff) / 100)





static func mob_xp10(mob: String, lvl: int, diff: int = 0) -> int:
	return _mob_xp_base(mob, diff) * (9 + lvl)




static func _mob_xp_base(mob: String, diff: int) -> int:
	var d: Dictionary = MOBS[mob]
	if diff > 0 and int(d["hd_hp"]) > 0:
		return int(d["hd_hp"])
	return int(d.get("xp_hp", d["hp"]))






static func mob_xp(mob: String, lvl: int, diff: int = 0) -> int:
	return maxi(1, round_even(_mob_xp_base(mob, diff) * (9 + lvl), 10))



static func round_even(num: int, den: int) -> int:
	var q: int = num / den
	var r2: int = (num % den) * 2
	if r2 > den or (r2 == den and q % 2 == 1):
		q += 1
	return q




static func stage_xp(zone: int, depth: int, diff: int = 0) -> int:
	var s: Dictionary = stage(zone, depth)
	var lvls: Array = enemy_levels(zone, depth, diff)
	var normal: int = int(s["enc"]) - (0 if s["boss"].is_empty() else 1)
	var wsum: = 0
	var total: = 0
	for p: Array in s["pool"]:
		wsum += int(p[0])
		for e: Array in p[1]:
			total += (mob_xp10(str(e[0]), int(lvls[0]), diff) + mob_xp10(str(e[0]), int(lvls[1]), diff)) * int(e[1]) * int(p[0])
	var xp10: int = total * normal / maxi(1, wsum * 2)
	for e: Array in s["boss"]:
		xp10 += mob_xp10(str(e[0]), int(lvls[1]), diff) * int(e[1])
	return (xp10 + 5) / 10 * int(DIFFICULTIES[diff]["xp_pct"]) / 100



static func stage_mobs(zone: int, depth: int) -> Array:
	var out: Array = []
	for p: Array in stage(zone, depth)["pool"]:
		for e: Array in p[1]:
			if not (str(e[0]) in out):
				out.append(str(e[0]))
	return out



static func stage_boss(zone: int, depth: int) -> String:
	for e: Array in stage(zone, depth)["boss"]:
		if int(MOBS[str(e[0])]["lead"]) > 0:
			return str(e[0])
	return ""



static func salvage_yield(rar: int, item_level: int) -> Dictionary:
	var out: = {}
	for row: Array in SALVAGE[clampi(rar, 0, SALVAGE.size() - 1)]:
		out[row[0]] = int(row[1]) + item_level * int(row[2]) / 1000
	return out


static func enemy_armor(lvl: int) -> int:
	return lvl * 2


static func enemy_gold(lvl: int) -> int:
	return 1 + lvl / 2




static func xp_need(lvl: int) -> int:
	return WikiData.XP_TO_NEXT[clampi(lvl, 1, MAX_LEVEL - 1)]



static func paragon_xp_need(plvl: int) -> int:
	var n: int = plvl + 1
	var last: Array = PARAGON_KNOTS[PARAGON_KNOTS.size() - 1]
	var mobs: int = int(PARAGON_KNOTS[0][1])
	if n >= int(last[0]):
		mobs = int(last[1]) + (n - int(last[0])) * PARAGON_GROWTH
	else:
		for i in range(1, PARAGON_KNOTS.size()):
			var a: Array = PARAGON_KNOTS[i - 1]
			var b: Array = PARAGON_KNOTS[i]
			if n <= int(b[0]):
				mobs = int(a[1]) + (int(b[1]) - int(a[1])) * maxi(0, n - int(a[0])) / (int(b[0]) - int(a[0]))
				break
	return xp_need(MAX_LEVEL - 1) * mobs / PARAGON_REF



static func round_div(num: int, den: int) -> int:
	return (num + den / 2) / den




static func armor_reduction_bp(armor: int, attacker_lvl: int) -> int:
	if armor <= 0:
		return 0
	return armor * 10000 / (armor + 50 * maxi(1, attacker_lvl))



static func item_slot(equip_slot: String) -> String:
	return "ring" if equip_slot == "ring2" else equip_slot




static func sell_price(item: Dictionary) -> int:
	if str(item.get("slot", "")) == "stone":
		return STONE_SELL * (1 + int(item.get("gl", 1)) / 5) * (3 if int(item.get("gq", 0)) > 0 else 1)
	if str(item.get("slot", "")) == "bless":
		return int(BLESS_SELL[clampi(int(item["rar"]), 0, BLESS_SELL.size() - 1)])
	if str(item.get("slot", "")) == "minion":
		return int(MINION_SELL[clampi(int(item["rar"]), 0, MINION_SELL.size() - 1)])
	if item.has("kon"):
		return KON_SELL
	var num: int = Items.item_level(item) * 25 * (130 if str(item["slot"]) in ["weapon", "ring", "necklace"] else 100) * (10 + 3 * int(item["rar"]))
	if item.get("ancient", false) or item.get("aby", false):
		num *= 2
	return maxi(1, round_div(num, 100000))



static func upgrade_cost(item: Dictionary) -> int:
	var up: int = int(item.get("up", 0)) + 1
	return 3 * up * up * maxi(1, Items.item_level(item)) * (2 if item.get("ancient", false) else 1)



static func life_cost(id: String, _level: int = 0) -> int:
	return int(LIFE[id]["cost"])




static func life_old_refund(id: String, level: int) -> int:
	if id == "camp":
		return LIFE_OLD_RING_COST[0]
	var tail: String = id.substr(id.rfind("_") + 1)
	var ring: int = 10 if tail == "x" else int(tail.trim_suffix("l").trim_suffix("r"))
	if ring < 1 or ring > 11:
		return 0
	var base: int = LIFE_OLD_RING_COST[ring]
	if ring == 3 or ring == 7:
		return base * 5
	if ring == 11:
		return base * 10
	var sum: = 0
	for k in range(1, level + 1):
		sum += base * k * k
	return sum



static func talent_refund_cost(spent: int) -> int:
	return TALENT_REFUND_GOLD * spent



static func talent_reset_cost(spent: int) -> int:
	return TALENT_REFUND_GOLD * spent * (spent + 1) / 2




static func ability_xp_need(level: int) -> int:
	var v: int = ABILITY_XP_BASE * 1000
	for i in range(1, level):
		v = v * 13 / 10
	return round_even(v, 1000)



static func meters_fp_to_units(fp: int) -> int:
	return fp * UNITS_PER_METER_X10 / 100000


static func enemy_mres(lvl: int) -> int:
	return lvl
