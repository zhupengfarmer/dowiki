class_name UberData
extends RefCounted

















const RESET_UTC_S: = 6 * 3600


static var DAILY_LOCK: = true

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
}
const ORDER: Array[String] = ["void_devourer"]
