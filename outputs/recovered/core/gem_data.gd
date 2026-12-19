class_name GemData
extends RefCounted







const TYPES: Array[String] = ["ruby", "sapphire", "emerald", "topaz", "diamond", "amethyst"]
const TIERS: = 6
const GEMS: = {
	"ruby1": {"type": "ruby", "tier": 1, "value": 2000, "min": 30, "max": 34, "weapon": ["dmg_fire_bp", 1000], "armor": ["str", 5], "acc": ["res_fire_bp", 500]}, 
	"ruby2": {"type": "ruby", "tier": 2, "value": 4000, "min": 35, "max": 39, "weapon": ["dmg_fire_bp", 1500], "armor": ["str", 10], "acc": ["res_fire_bp", 700]}, 
	"ruby3": {"type": "ruby", "tier": 3, "value": 6000, "min": 40, "max": 44, "weapon": ["dmg_fire_bp", 2000], "armor": ["str", 15], "acc": ["res_fire_bp", 900]}, 
	"ruby4": {"type": "ruby", "tier": 4, "value": 8000, "min": 45, "max": 0, "weapon": ["dmg_fire_bp", 2500], "armor": ["str", 20], "acc": ["res_fire_bp", 1100]}, 
	"ruby5": {"type": "ruby", "tier": 5, "value": 10000, "min": 999, "max": 0, "weapon": ["dmg_fire_bp", 3500], "armor": ["str", 25], "acc": ["res_fire_bp", 1300]}, 
	"ruby6": {"type": "ruby", "tier": 6, "value": 12000, "min": 999, "max": 0, "weapon": ["dmg_fire_bp", 5000], "armor": ["str", 30], "acc": ["res_fire_bp", 1500]}, 
	"sapphire1": {"type": "sapphire", "tier": 1, "value": 2000, "min": 30, "max": 34, "weapon": ["dmg_cold_bp", 1000], "armor": ["hp_bp", 500], "acc": ["res_cold_bp", 500]}, 
	"sapphire2": {"type": "sapphire", "tier": 2, "value": 4000, "min": 35, "max": 39, "weapon": ["dmg_cold_bp", 1500], "armor": ["hp_bp", 800], "acc": ["res_cold_bp", 700]}, 
	"sapphire3": {"type": "sapphire", "tier": 3, "value": 6000, "min": 40, "max": 44, "weapon": ["dmg_cold_bp", 2000], "armor": ["hp_bp", 1000], "acc": ["res_cold_bp", 900]}, 
	"sapphire4": {"type": "sapphire", "tier": 4, "value": 8000, "min": 45, "max": 0, "weapon": ["dmg_cold_bp", 2500], "armor": ["hp_bp", 1200], "acc": ["res_cold_bp", 1100]}, 
	"sapphire5": {"type": "sapphire", "tier": 5, "value": 10000, "min": 999, "max": 0, "weapon": ["dmg_cold_bp", 3500], "armor": ["hp_bp", 1500], "acc": ["res_cold_bp", 1300]}, 
	"sapphire6": {"type": "sapphire", "tier": 6, "value": 12000, "min": 999, "max": 0, "weapon": ["dmg_cold_bp", 5000], "armor": ["hp_bp", 1800], "acc": ["res_cold_bp", 1500]}, 
	"emerald1": {"type": "emerald", "tier": 1, "value": 2000, "min": 30, "max": 34, "weapon": ["dmg_poison_bp", 1000], "armor": ["armor_thorns_bp", 300], "acc": ["res_poison_bp", 500]}, 
	"emerald2": {"type": "emerald", "tier": 2, "value": 4000, "min": 35, "max": 39, "weapon": ["dmg_poison_bp", 1500], "armor": ["armor_thorns_bp", 500], "acc": ["res_poison_bp", 700]}, 
	"emerald3": {"type": "emerald", "tier": 3, "value": 6000, "min": 40, "max": 44, "weapon": ["dmg_poison_bp", 2000], "armor": ["armor_thorns_bp", 700], "acc": ["res_poison_bp", 900]}, 
	"emerald4": {"type": "emerald", "tier": 4, "value": 8000, "min": 45, "max": 0, "weapon": ["dmg_poison_bp", 2500], "armor": ["armor_thorns_bp", 900], "acc": ["res_poison_bp", 1100]}, 
	"emerald5": {"type": "emerald", "tier": 5, "value": 10000, "min": 999, "max": 0, "weapon": ["dmg_poison_bp", 3500], "armor": ["armor_thorns_bp", 1200], "acc": ["res_poison_bp", 1300]}, 
	"emerald6": {"type": "emerald", "tier": 6, "value": 12000, "min": 999, "max": 0, "weapon": ["dmg_poison_bp", 5000], "armor": ["armor_thorns_bp", 1500], "acc": ["res_poison_bp", 1500]}, 
	"topaz1": {"type": "topaz", "tier": 1, "value": 2000, "min": 30, "max": 34, "weapon": ["dmg_lightning_bp", 1000], "armor": ["dex", 5], "acc": ["res_lightning_bp", 500]}, 
	"topaz2": {"type": "topaz", "tier": 2, "value": 4000, "min": 35, "max": 39, "weapon": ["dmg_lightning_bp", 1500], "armor": ["dex", 10], "acc": ["res_lightning_bp", 700]}, 
	"topaz3": {"type": "topaz", "tier": 3, "value": 6000, "min": 40, "max": 44, "weapon": ["dmg_lightning_bp", 2000], "armor": ["dex", 15], "acc": ["res_lightning_bp", 900]}, 
	"topaz4": {"type": "topaz", "tier": 4, "value": 8000, "min": 45, "max": 0, "weapon": ["dmg_lightning_bp", 2500], "armor": ["dex", 20], "acc": ["res_lightning_bp", 1100]}, 
	"topaz5": {"type": "topaz", "tier": 5, "value": 10000, "min": 999, "max": 0, "weapon": ["dmg_lightning_bp", 3500], "armor": ["dex", 25], "acc": ["res_lightning_bp", 1300]}, 
	"topaz6": {"type": "topaz", "tier": 6, "value": 12000, "min": 999, "max": 0, "weapon": ["dmg_lightning_bp", 5000], "armor": ["dex", 30], "acc": ["res_lightning_bp", 1500]}, 
	"diamond1": {"type": "diamond", "tier": 1, "value": 2000, "min": 30, "max": 34, "weapon": ["dmg_physical_bp", 1000], "armor": ["cdr_bp", 100], "acc": ["res_physical_bp", 400]}, 
	"diamond2": {"type": "diamond", "tier": 2, "value": 4000, "min": 35, "max": 39, "weapon": ["dmg_physical_bp", 1500], "armor": ["cdr_bp", 150], "acc": ["res_physical_bp", 550]}, 
	"diamond3": {"type": "diamond", "tier": 3, "value": 6000, "min": 40, "max": 44, "weapon": ["dmg_physical_bp", 2000], "armor": ["cdr_bp", 200], "acc": ["res_physical_bp", 700]}, 
	"diamond4": {"type": "diamond", "tier": 4, "value": 8000, "min": 45, "max": 0, "weapon": ["dmg_physical_bp", 2500], "armor": ["cdr_bp", 250], "acc": ["res_physical_bp", 850]}, 
	"diamond5": {"type": "diamond", "tier": 5, "value": 10000, "min": 999, "max": 0, "weapon": ["dmg_physical_bp", 3500], "armor": ["cdr_bp", 300], "acc": ["res_physical_bp", 1000]}, 
	"diamond6": {"type": "diamond", "tier": 6, "value": 12000, "min": 999, "max": 0, "weapon": ["dmg_physical_bp", 5000], "armor": ["cdr_bp", 400], "acc": ["res_physical_bp", 1150]}, 
	"amethyst1": {"type": "amethyst", "tier": 1, "value": 2000, "min": 30, "max": 34, "weapon": ["critdmg_bp", 2000], "armor": ["int", 5], "acc": ["res_arcane_bp", 500]}, 
	"amethyst2": {"type": "amethyst", "tier": 2, "value": 4000, "min": 35, "max": 39, "weapon": ["critdmg_bp", 3000], "armor": ["int", 10], "acc": ["res_arcane_bp", 700]}, 
	"amethyst3": {"type": "amethyst", "tier": 3, "value": 6000, "min": 40, "max": 44, "weapon": ["critdmg_bp", 4000], "armor": ["int", 15], "acc": ["res_arcane_bp", 900]}, 
	"amethyst4": {"type": "amethyst", "tier": 4, "value": 8000, "min": 45, "max": 0, "weapon": ["critdmg_bp", 5000], "armor": ["int", 20], "acc": ["res_arcane_bp", 1100]}, 
	"amethyst5": {"type": "amethyst", "tier": 5, "value": 10000, "min": 999, "max": 0, "weapon": ["critdmg_bp", 7000], "armor": ["int", 25], "acc": ["res_arcane_bp", 1300]}, 
	"amethyst6": {"type": "amethyst", "tier": 6, "value": 12000, "min": 999, "max": 0, "weapon": ["critdmg_bp", 10000], "armor": ["int", 30], "acc": ["res_arcane_bp", 1500]}, 
}


const CRAFT_COUNT: = 10
const CRAFT_GOLD: Array[int] = [300, 1300, 5500, 23000, 100000]

const SOCKETS: = {"weapon": 3, "helm": 1, "chest": 2, "pants": 2, "ring": 1, "necklace": 1}
const MIN_SOCKET_LEVEL: = 30

const SOCKET_MAT: = "ash"
const SOCKET_MAT_AMOUNT: = 40
const SOCKET_GOLD_PER_ITEM_LEVEL: = 400

const REMOVE_GOLD: = 10000

const DROP_BP: = {"normal": 100, "elite": 600, "mini": 1000, "boss": 1200}

const SELL_PCT: = 25

const SHOP_TIER: = 1
