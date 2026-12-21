class_name UberData
extends RefCounted

















const RESET_UTC_S: = 6 * 3600


static var DAILY_LOCK: = true


static var TEST_ON: = false


static func shown(id: String) -> bool:
	return BOSSES.has(id) and ( not bool(BOSSES[id].get("test", false)) or TEST_ON)

const BOSSES: = {
	"void_devourer": {
		"name": "Uber Void Devourer", 
		"mob": "void_devourer", 
		"sprite": "bosses/void_devourer_uber", 
		"at": [10, 7, 2], 
		"unlock": [10, 7, 2], 
		"hp_pct": 275, 
		"dmg_pct": 127, 
		"shells": [70, 35], 
		"adds": 3, 
		"add": "void_stalker", 
		"add_hp_pct": 300, 
		"add_dmg_pct": 130, 
		"shell_rage_s": 20, 
		"enrage_s": 240, 
		"rage_iv_s": 10, 
		"rage_pct": 25, 
		"hunger_pct": 30, 
	}, 








	"shapeshifter": {
		"name": "Shapeshifter", 
		"kind": "shift", 
		"endless": 2000, 
		"mob": "ss_knight", 
		"sprite": "bosses/ss_knight", 
		"at": [10, 7, 2], 
		"unlock": [10, 7, 2], 
		"hp_pct": 1500, 
		"dmg_pct": 173, 
		"take_bp": 1900, 
		"forms": ["ss_knight", "ss_mage", "ss_assassin"], 
		"leave_at": 60, 
		"champs": ["hollow_king", "frost_dragon", "thunder_titan", "lava_colossus"], 
		"champ_hp_pct": 300, 
		"champ_dmg_pct": 150, 
		"aegis_pct": 25, 
		"aegis_s": 60, 
		"final_at": 30, 
		"shells": [], 
		"adds": 0, 
		"enrage_s": 420, 
		"rage_iv_s": 10, 
		"rage_pct": 25, 
		"hunger_pct": 0, 


		"key": "uber_key", 


		"loot": ["ult_gold", "ult_flame"], 
		"print_in": 10, 
	}, 
}
const ORDER: Array[String] = ["void_devourer", "shapeshifter"]
