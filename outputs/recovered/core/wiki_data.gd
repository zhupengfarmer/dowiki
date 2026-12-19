class_name WikiData
extends RefCounted




const XP_TO_NEXT: Array[int] = [0, 200, 450, 1004, 2225, 4900, 7264, 10721, 15760, 23089, 33722, 49114, 71353, 103426, 149607, 216000, 245845, 279367, 316990, 359186, 406480, 459454, 518754, 585099, 659285, 742195, 834808, 938211, 1053609, 1182337, 1325872, 1485856, 1664103, 1862625, 2083647, 2329636, 2603320, 2907719, 3246177, 3622390, 4040449, 4504880, 5020686, 5593400, 6229139, 6934666, 7717455, 8585767, 9548729, 10616426, 11800000, 12562563, 13370690, 14226979, 15134168, 16095148, 17112969, 18190848, 19332179, 20540543, 21819716, 23173682, 24606642, 26123027, 27727509, 29425017, 31220745, 33120173, 35129076, 37253545, 0]


const XP_RUN: Array[int] = [0, 432, 489, 647, 840, 1122, 1290, 1590, 2018, 2768, 3428, 4668, 5776, 6734, 7876, 9753, 11507, 13907, 14094, 14094, 14094, 14094, 14094, 16048, 19492, 24040, 26023, 26023, 26023, 26023, 26023, 26023, 27748, 29530, 32130, 34033, 38274, 38274, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 39444, 40781, 47004, 61180, 75396, 89093, 93249, 99591, 101910, 102460, 102460, 102460, 102460, 102460, 102460, 102460, 109206, 124708]


const XP_BOSS: Array[int] = [0, 171, 342, 513, 684, 855, 1026, 1197, 1368, 1539, 1710, 2764, 3819, 4873, 5928, 6982, 8037, 9091, 10146, 11200, 12422, 13644, 14867, 16089, 17311, 18533, 19756, 20978, 22200, 22800, 23400, 24000, 24600, 25200, 25800, 26400, 27000, 27600, 28200, 28800, 29400, 30000, 30600, 31200, 31800, 32400, 33000, 34108, 35217, 36325, 37433, 38542, 39650, 40858, 42067, 43275, 44483, 45692, 46900, 46383, 45867, 45350, 44833, 44317, 43800, 49667, 55533, 61400, 67267, 73133, 79000]
const XP_MINI: Array[int] = [0, 137, 274, 411, 548, 685, 822, 960, 1103, 1247, 1390, 1533, 1677, 1820, 1963, 2107, 2250, 3511, 4772, 6033, 7294, 8556, 9817, 11078, 12339, 13600, 13531, 13463, 13394, 13326, 13257, 13189, 13120, 16808, 20497, 24185, 27873, 31562, 35250, 32025, 28800, 25575, 22350, 19125, 15900, 20133, 24367, 28600, 32833, 37067, 41300, 40592, 39883, 39175, 38467, 37758, 37050, 38448, 39847, 41245, 42643, 44042, 45440, 45567, 45693, 45820, 45947, 46073, 46200, 46200, 46200]


const UPGRADE_CHANCE_PCT: Array[int] = [100, 100, 100, 100, 75, 50, 40, 30, 20, 10]
const UPGRADE_MATS: = [[{"iron": 1}, {"iron": 4}, {"iron": 9}, {"iron": 16}, {"iron": 25}, {"iron": 36}, {"iron": 49}, {"iron": 64}, {"iron": 81}, {"iron": 100}], [{"iron": 1}, {"iron": 4}, {"iron": 9}, {"iron": 16}, {"iron": 25}, {"iron": 36}, {"iron": 49}, {"iron": 64}, {"iron": 81}, {"iron": 100}], [{"iron": 2, "gold_ore": 1}, {"iron": 8, "gold_ore": 4}, {"iron": 18, "gold_ore": 9}, {"iron": 32, "gold_ore": 16}, {"iron": 50, "gold_ore": 25}, {"iron": 72, "gold_ore": 36}, {"iron": 98, "gold_ore": 49}, {"iron": 128, "gold_ore": 64}, {"iron": 162, "gold_ore": 81}, {"iron": 200, "gold_ore": 100}], [{"iron": 3, "gold_ore": 2, "essence": 1}, {"iron": 12, "gold_ore": 8, "essence": 4}, {"iron": 27, "gold_ore": 18, "essence": 9}, {"iron": 48, "gold_ore": 32, "essence": 16}, {"iron": 75, "gold_ore": 50, "essence": 25}, {"iron": 108, "gold_ore": 72, "essence": 36}, {"iron": 147, "gold_ore": 98, "essence": 49}, {"iron": 192, "gold_ore": 128, "essence": 64}, {"iron": 243, "gold_ore": 162, "essence": 81}, {"iron": 300, "gold_ore": 200, "essence": 100}], [{"iron": 4, "gold_ore": 3, "essence": 2}, {"iron": 16, "gold_ore": 10, "essence": 6}, {"iron": 36, "gold_ore": 23, "essence": 14}, {"iron": 64, "gold_ore": 40, "essence": 24}, {"iron": 100, "gold_ore": 63, "essence": 38}, {"iron": 144, "gold_ore": 90, "essence": 54}, {"iron": 196, "gold_ore": 123, "essence": 74}, {"iron": 256, "gold_ore": 160, "essence": 96}, {"iron": 324, "gold_ore": 203, "essence": 122}, {"iron": 400, "gold_ore": 250, "essence": 150}], [{"iron": 5, "gold_ore": 3, "essence": 2}, {"iron": 20, "gold_ore": 12, "essence": 8}, {"iron": 45, "gold_ore": 27, "essence": 18}, {"iron": 80, "gold_ore": 48, "essence": 32}, {"iron": 125, "gold_ore": 75, "essence": 50}, {"iron": 180, "gold_ore": 108, "essence": 72}, {"iron": 245, "gold_ore": 147, "essence": 98}, {"iron": 320, "gold_ore": 192, "essence": 128}, {"iron": 405, "gold_ore": 243, "essence": 162}, {"iron": 500, "gold_ore": 300, "essence": 200}]]


const UNIQUES: = {
	"emberwake": {
		"name": "Emberwake", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your Strikes have a 20% chance to ignite the target: it is Burning and takes 50% weapon damage as fire.", 
		"wtype": "greatsword", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"burn", 
						1
					], 
					[
						"dmg", 
						"$damage", 
						"fire", 
						"t", 
						0
					]
				], 
				"sel": "kind:basic", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2000, 
				0, 
				"%"
			], 
			"damage": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"oathkeeper": {
		"name": "Oathkeeper", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "While you hold 3 or more Resolve you deal 25% more damage.", 
		"wtype": "sword", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:resolve:3", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"gravemaul": {
		"name": "Gravemaul", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Hits against enemies that cannot act have a 50% chance to send a shockwave: 80% weapon damage to everything else within 2.5 m.", 
		"wtype": "mace", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"others", 
						25
					]
				], 
				"if": [
					"e:kind:cc"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				5000, 
				0, 
				"%"
			], 
			"damage": [
				8000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"widowstring": {
		"name": "Widowstring", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Hits on Marked enemies have a 25% chance to loose a second arrow for 70% weapon damage.", 
		"wtype": "bow", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"t", 
						0
					]
				], 
				"if": [
					"e:st:mark"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2500, 
				0, 
				"%"
			], 
			"damage": [
				7000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"stormreach": {
		"name": "Flintreach", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Every fifth Strike strikes sparks from the target: 200% weapon damage as fire to it and everything within 2 m.", 
		"wtype": "bow", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"splash", 
						20
					]
				], 
				"sel": "kind:basic", 
				"nth": 50000
			}
		], 
		"tok": {
			"damage": [
				20000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"greenfang": {
		"name": "Greenfang", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your Poison deals 30% more damage. A Poisoned enemy that dies releases a cloud: 120% weapon damage as poison to everything within 2.5 m.", 
		"wtype": "bow", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"poison", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"poison", 
						"others", 
						25
					]
				], 
				"if": [
					"e:st:poison"
				]
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"damage": [
				12000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"prism_of_seasons": {
		"name": "Prism of Seasons", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your reactions (Thermal Shock, Shatter, Overload) deal 40% more damage.", 
		"wtype": "staff", 
		"mods": [
			[
				"react_bp", 
				4000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"cinderbloom": {
		"name": "Cinderbloom", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Overload leaves everything within 2.5 m Burning and returns 6 Mana (at most twice a second).", 
		"wtype": "wand", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"st_around", 
						"burn", 
						25, 
						1
					], 
					[
						"mana", 
						"$mana"
					]
				], 
				"if": [
					"react:overload"
				], 
				"icd": 5000
			}
		], 
		"tok": {
			"mana": [
				60000, 
				0, 
				"n"
			]
		}, 
		"key": ""
	}, 
	"winterglass": {
		"name": "Winterglass Rod", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your cold hits against Chilled enemies have a 20% chance to Freeze them.", 
		"wtype": "staff", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"frozen", 
						1
					]
				], 
				"if": [
					"type:cold", 
					"e:st:chill"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"whisperfang": {
		"name": "Whisperfang", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your Ambush cuts twice: the second cut deals 150% weapon damage.", 
		"wtype": "dagger", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"t", 
						0
					]
				], 
				"sel": "kind:basic", 
				"if": [
					"h:buff:veil"
				], 
				"icd": 1000
			}
		], 
		"tok": {
			"damage": [
				15000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"last_word": {
		"name": "The Last Word", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "A Finisher that spends 5 Combo returns 20 Energy and leaves you with 1 Combo.", 
		"wtype": "dagger", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"mana", 
						"$energy"
					], 
					[
						"buff", 
						"combo", 
						1
					]
				], 
				"sel": "tag:finisher", 
				"if": [
					"spent:5"
				]
			}
		], 
		"tok": {
			"energy": [
				200000, 
				0, 
				"n"
			]
		}, 
		"key": ""
	}, 
	"marrowsaw": {
		"name": "Marrowsaw", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your Bleeding and Ruptured wounds last 2 s longer. Critical hits against enemies that suffer damage over time cut again for 60% weapon damage.", 
		"wtype": "dagger", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"bleed", 
				0, 
				0, 
				"$duration"
			], 
			[
				"pot", 
				"rupture", 
				0, 
				0, 
				"$duration"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"t", 
						0
					]
				], 
				"if": [
					"crit", 
					"e:kind:dot"
				]
			}
		], 
		"tok": {
			"duration": [
				20000, 
				0, 
				"s"
			], 
			"damage": [
				6000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"dawnbreaker": {
		"name": "Dawnbreaker", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "+25% All Damage. Your hits have a 10% chance to erupt in flame: 300% weapon damage as fire to everything within 3 m of the target (at most twice a second).", 
		"wtype": "greatsword", 
		"mods": [
			[
				"dmg_bp", 
				2500
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"splash", 
						30
					]
				], 
				"ch": "$chance", 
				"icd": 5000
			}
		], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			], 
			"chance": [
				1000, 
				0, 
				"%"
			], 
			"damage": [
				30000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"heavenpiercer": {
		"name": "Skypiercer", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "+100% Critical Hit Damage. Your critical hits leave a Mark.", 
		"wtype": "bow", 
		"mods": [
			[
				"critdmg_bp", 
				10000
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"mark", 
						1
					]
				], 
				"if": [
					"crit"
				]
			}
		], 
		"tok": {
			"value": [
				10000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"zenith": {
		"name": "Zenith", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "Your reactions deal 100% more damage and return 5 Mana (at most twice a second).", 
		"wtype": "staff", 
		"mods": [
			[
				"react_bp", 
				10000
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"mana", 
						"$mana"
					]
				], 
				"icd": 5000
			}
		], 
		"tok": {
			"value": [
				10000, 
				0, 
				"%"
			], 
			"mana": [
				50000, 
				0, 
				"n"
			]
		}, 
		"key": ""
	}, 
	"nightfall": {
		"name": "Nightfall", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "+10% Critical Hit Chance. Kills leave you Veiled (at most once every 3 seconds).", 
		"wtype": "dagger", 
		"mods": [
			[
				"crit_bp", 
				1000
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"veil", 
						1
					]
				], 
				"icd": 30000
			}
		], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"lantern_helm": {
		"name": "Lantern Helm", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "At the start of every encounter you gain 25% Attack Speed for 6 seconds.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"buff", 
						"u_lantern", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"warcallers_crest": {
		"name": "Warcaller's Crest", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "While War Banner stands, every second all enemies within 4 m gain a stack of Sundered.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"st_near", 
						"sunder", 
						40, 
						1
					]
				], 
				"if": [
					"fight", 
					"h:buff:banner"
				]
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"hood_of_the_long_watch": {
		"name": "Hood of the Long Watch", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "Skyhunter's dives leave two Marks instead of one.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"mark", 
						1
					]
				], 
				"sel": "ab:r_hawk"
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"veilwalkers_cowl": {
		"name": "Veilwalker's Cowl", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "A kill leaves you Veiled. Once every 6 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"veil", 
						1
					]
				], 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"cooldown": [
				60000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"crown_of_three_storms": {
		"name": "Crown of Three Storms", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "Arc leaps to two more enemies.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_arc", 
				"jumps", 
				20000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"skullcap_of_hunger": {
		"name": "Skullcap of Hunger", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "Every kill heals you for 2% of Max HP.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				]
			}
		], 
		"tok": {
			"heal": [
				200, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"diadem_of_the_first_king": {
		"name": "Diadem of the First King", 
		"slot": "helm", 
		"rar": 4, 
		"desc": "+25% to your main attribute and +10% Max HP.", 
		"wtype": "", 
		"mods": [
			[
				"primary_bp", 
				2500
			], 
			[
				"hp_bp", 
				1000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"mirrorplate": {
		"name": "Mirrorplate", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "35% of the damage you take is thrown back at the attacker as arcane damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"reflect", 
						"$value", 
						"arcane"
					]
				]
			}
		], 
		"tok": {
			"value": [
				3500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"aegisplate": {
		"name": "Aegisplate", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "Aegis is 50% stronger - barrier and detonation - and the detonation Stuns.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"aegis", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [
			{
				"on": "bufend", 
				"do": [
					[
						"st_near", 
						"stun", 
						30, 
						1
					]
				], 
				"sel": "st:aegis", 
				"if": [
					"fight"
				]
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"heartstone_cuirass": {
		"name": "Heartstone Cuirass", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "Above 80% Life you deal 30% more damage. Below 30% Life you take 30% less.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:hp>:80", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:30", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"stormcoat": {
		"name": "Stormcoat", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "While Spellward holds, lightning strikes a random enemy every second for 120% weapon damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"rand", 
						0
					]
				], 
				"if": [
					"fight", 
					"h:buff:spellward"
				]
			}
		], 
		"tok": {
			"damage": [
				12000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"nightsilk_wrap": {
		"name": "Nightsilk Wrap", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "Riposte lasts 2 s longer and every counter leaves you Veiled.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"riposte", 
				0, 
				0, 
				"$duration"
			]
		], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"buff", 
						"veil", 
						1
					]
				], 
				"if": [
					"h:buff:riposte"
				]
			}
		], 
		"tok": {
			"duration": [
				20000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"quiverback_jerkin": {
		"name": "Quiverback Jerkin", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "Eightfold Volley looses four more arrows.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_hail", 
				"strikes", 
				40000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"mantle_of_the_unseen_hand": {
		"name": "Mantle of the Unseen Hand", 
		"slot": "chest", 
		"rar": 4, 
		"desc": "You take 10% less damage and gain +5% Dodge Chance.", 
		"wtype": "", 
		"mods": [
			[
				"dr_bp", 
				1000
			], 
			[
				"dodge_bp", 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"wanderers_leggings": {
		"name": "Wanderer's Leggings", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "If you enter an encounter above 95% Life you gain a barrier of 15% of Max HP.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"buff", 
						"u_bulwark", 
						1
					]
				], 
				"if": [
					"h:hp>:95"
				]
			}
		], 
		"tok": {
			"shield": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"legwraps_of_the_tide": {
		"name": "Legwraps of the Tide", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "For every 100 of your resource you spend, the cooldowns of your Arts drop by 2 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "spend", 
				"do": [
					[
						"cd", 
						"kind:special", 
						"$seconds"
					]
				], 
				"per": "$amount"
			}
		], 
		"tok": {
			"amount": [
				1000000, 
				0, 
				"n"
			], 
			"seconds": [
				20000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"greaves_of_momentum": {
		"name": "Greaves of Momentum", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "Each Strike grants 4% Power Damage, stacking up to 10 times. Your next Power spends the stacks.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"u_momentum", 
						1
					]
				], 
				"sel": "kind:basic"
			}
		], 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"trailblazers": {
		"name": "Trailblazers", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "The first Strike of every encounter deals 300% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"buff", 
						"u_trail", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				30000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"skirmishers_treads": {
		"name": "Skirmisher's Treads", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "Dodging an attack grants 20% Attack Speed for 4 seconds.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"buff", 
						"u_quickstep", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"quakestompers": {
		"name": "Quakestompers", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "Skyfall recharges 30% faster and leaves three stacks of Sundered on everything it hits.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:k_leap", 
				"cd", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"sunder", 
						3
					]
				], 
				"sel": "ab:k_leap"
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"brewers_girdle": {
		"name": "Brewer's Girdle", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "+2 Potion Charges. Potions heal 30% more.", 
		"wtype": "", 
		"mods": [
			[
				"potions", 
				2
			], 
			[
				"potheal_bp", 
				3000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"belt_of_second_winds": {
		"name": "Belt of Second Winds", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Drinking a Health Potion takes 5 s off the cooldown of your Arts.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "potion", 
				"do": [
					[
						"cd", 
						"kind:special", 
						"$seconds"
					]
				]
			}
		], 
		"tok": {
			"seconds": [
				50000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"coil_of_the_leviathan": {
		"name": "Coil of the Leviathan", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Drinking a Health Potion refills your resource and grants 25% more damage for 6 seconds.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "potion", 
				"do": [
					[
						"mana_pct", 
						10000
					], 
					[
						"buff", 
						"u_leviathan", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"loop_of_echoes": {
		"name": "Loop of Echoes", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "Every sixth ability you use is repeated at 50% strength.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$value"
					]
				], 
				"sel": "all", 
				"nth": 60000
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"duelists_signet": {
		"name": "Duelist's Signet", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "While only one enemy is left alive you deal 30% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"one", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"hollow_band": {
		"name": "Hollow Band", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "While your resource is below 30% you deal 40% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:mana<:30", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"bloodknot": {
		"name": "Bloodknot", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "A kill with Skullsplitter returns 2 Resolve.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"resolve", 
						2
					]
				], 
				"sel": "ab:k_split"
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"hawkeye_loop": {
		"name": "Hawkeye Loop", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "Deadeye leaves a fresh Mark on its target.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"mark", 
						1
					]
				], 
				"sel": "ab:r_dead"
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"trinity_seal": {
		"name": "Trinity Seal", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "Prism Bolt strikes twice.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_prism", 
				"strikes", 
				10000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"coilfang_ring": {
		"name": "Coilfang Ring", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "Venom Fang leaves a second stack of Poison, and you deal 15% more damage to Poisoned enemies.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:poison", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"poison", 
						1
					]
				], 
				"sel": "ab:a_venom"
			}
		], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"band_of_the_drowned": {
		"name": "Band of the Drowned", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "Your damage over time is increased by 60%.", 
		"wtype": "", 
		"mods": [
			[
				"dot_bp", 
				6000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"echo_of_the_founder": {
		"name": "Echo of the Founder", 
		"slot": "ring", 
		"rar": 4, 
		"desc": "All ability levels +5. +10% Cooldown Reduction.", 
		"wtype": "", 
		"mods": [
			[
				"ablvl", 
				5
			], 
			[
				"cdr_bp", 
				1000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"torc_of_embers": {
		"name": "Torc of Embers", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "When you are hit there is a 25% chance to scorch the attacker: 120% weapon damage as fire, and it is Burning.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"t", 
						0
					], 
					[
						"st", 
						"burn", 
						1
					]
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2500, 
				0, 
				"%"
			], 
			"damage": [
				12000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"choker_of_the_surge": {
		"name": "Choker of the Surge", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "Critical hits grant 4% Critical Hit Damage for 5 seconds, stacking up to 10 times.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"buff", 
						"u_surge", 
						1
					]
				], 
				"if": [
					"crit"
				]
			}
		], 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"banner_chain": {
		"name": "Banner Chain", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "War Banner recharges 30% faster, and while it stands you take 15% less damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:k_banner", 
				"cd", 
				"$value"
			], 
			[
				"cstat", 
				"h:buff:banner", 
				[
					[
						"dr_bp", 
						"$reduction"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"reduction": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"stillwater_pendant": {
		"name": "Stillwater Pendant", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "While no enemy is within 4 m you deal 40% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"alone:40", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"brawlers_chain": {
		"name": "Brawler's Chain", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "While three or more enemies are within 4 m you deal 35% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"crowd:3", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"locket_of_the_long_winter": {
		"name": "Locket of the Long Winter", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "Rime Field lasts 50% longer, and each of its pulses has a 10% chance to Freeze.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_ring", 
				"zonedur", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"frozen", 
						1
					]
				], 
				"sel": "ab:m_ring", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			], 
			"chance": [
				1000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"gauntlets_of_attrition": {
		"name": "Gauntlets of Attrition", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Every hit you take grants 4% more damage for 6 seconds, stacking up to 8 times.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"buff", 
						"u_attrition", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"grips_of_the_avalanche": {
		"name": "Grips of the Avalanche", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Tremor reaches 50% farther and costs 20% less Fury.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:k_tremor", 
				"splash", 
				"$value"
			], 
			[
				"amod", 
				"ab:k_tremor", 
				"cost", 
				-2000
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			], 
			"cost": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"fletchers_fingerguards": {
		"name": "Fletcher's Fingerguards", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Splinter Shot leaps to two more enemies.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_split", 
				"jumps", 
				20000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"ashen_handwraps": {
		"name": "Ashen Handwraps", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Cinder always sets its target Burning.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_cinder", 
				"stchance", 
				10000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"cutpurse_gloves": {
		"name": "Cutpurse Gloves", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Twin Fang cuts a third time.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:a_fang", 
				"strikes", 
				10000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"executioners_mitts": {
		"name": "Executioner's Mitts", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Your hits slay enemies below 12% Life outright (not mini-bosses or bosses).", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"kill"
					]
				], 
				"if": [
					"e:hp<:12"
				]
			}
		], 
		"tok": {
			"threshold": [
				1200, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"pauldrons_of_reprisal": {
		"name": "Pauldrons of Reprisal", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "Your Thorns deal 100% more damage and can hit critically.", 
		"wtype": "", 
		"mods": [
			[
				"thorns_bp", 
				10000
			]
		], 
		"fx": [
			[
				"key", 
				"thorn_crit"
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"mantle_of_afterglow": {
		"name": "Mantle of Afterglow", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "After using an Art your next three Strikes deal 80% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"u_afterglow", 
						3
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"value": [
				8000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"yoke_of_the_colossus": {
		"name": "Yoke of the Colossus", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "+20% Max HP, and you take 5% less damage.", 
		"wtype": "", 
		"mods": [
			[
				"hp_bp", 
				2000
			], 
			[
				"dr_bp", 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"skyrender": {
		"name": "Skyrender", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "Every sixth Strike you crash down on your target with Skyfall.", 
		"wtype": "greatsword", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"cast", 
						"k_leap"
					]
				], 
				"sel": "kind:basic", 
				"nth": 60000
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"cleavers_verdict": {
		"name": "Cleaver's Verdict", 
		"slot": "gloves", 
		"rar": 4, 
		"desc": "Skullsplitter carries through: everything else within 3 m takes 150% weapon damage, and all of them are left Bleeding.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"others", 
						30
					], 
					[
						"st_around", 
						"bleed", 
						30, 
						1
					]
				], 
				"sel": "ab:k_split", 
				"if": [
					"main"
				]
			}
		], 
		"tok": {
			"damage": [
				15000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"pyreheart_plate": {
		"name": "Pyreheart Plate", 
		"slot": "chest", 
		"rar": 4, 
		"desc": "Every 8 s in a fight a wave of Oathfire bursts from you. It costs no Fury.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"cast", 
						"k_oath"
					]
				], 
				"if": [
					"fight"
				], 
				"icd": "$seconds"
			}
		], 
		"tok": {
			"seconds": [
				80000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"briarsong": {
		"name": "Briarsong", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "Deadeye calls Thornfall down on its target. Once every 6 s.", 
		"wtype": "bow", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"cast", 
						"r_rain"
					]
				], 
				"sel": "ab:r_dead", 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"cooldown": [
				60000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"sappers_bandolier": {
		"name": "Sapper's Bandolier", 
		"slot": "belt", 
		"rar": 4, 
		"desc": "Powder Keg throws a second keg.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_keg", 
				"zones", 
				10000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"tallymans_leggings": {
		"name": "Tallyman's Leggings", 
		"slot": "pants", 
		"rar": 4, 
		"desc": "Every Mark you place also leaves a stack of Poison. You deal 35% more damage to Poisoned enemies.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:poison", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [
			{
				"on": "status", 
				"do": [
					[
						"st", 
						"poison", 
						1
					]
				], 
				"sel": "st:mark"
			}
		], 
		"tok": {
			"value": [
				3500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"twinfall": {
		"name": "Twinfall", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "Skybreaker calls a second burning rock.", 
		"wtype": "staff", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_meteor", 
				"zones", 
				10000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"thunderhead_circlet": {
		"name": "Thunderhead Circlet", 
		"slot": "helm", 
		"rar": 4, 
		"desc": "Your reactions call Stormbreak down on the target. Once every 1.5 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"cast", 
						"m_clap"
					]
				], 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"cooldown": [
				15000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"resonance_mantle": {
		"name": "Resonance Mantle", 
		"slot": "shoulders", 
		"rar": 4, 
		"desc": "Every third Strike you cast is cast a second time.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						10000
					]
				], 
				"sel": "kind:basic", 
				"nth": 30000
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"razorbloom": {
		"name": "Razorbloom", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "Fan of Knives is thrown twice.", 
		"wtype": "dagger", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						10000
					]
				], 
				"sel": "ab:a_fan"
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"smokestep_treads": {
		"name": "Smokestep Treads", 
		"slot": "boots", 
		"rar": 4, 
		"desc": "Dodging an attack sets off a Smoke Bomb and leaves you Veiled. Once every 8 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"cast", 
						"a_smoke"
					], 
					[
						"buff", 
						"veil", 
						1
					]
				], 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"cooldown": [
				80000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"gamblers_knot": {
		"name": "Gambler's Knot", 
		"slot": "ring", 
		"rar": 4, 
		"desc": "A critical hit with a Strike grants 1 more Combo (at most 3 times a second), and Finishers return 2 Energy for each Combo point they spend.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"buff", 
						"combo", 
						1
					]
				], 
				"sel": "kind:basic", 
				"if": [
					"crit"
				], 
				"icd": 3000
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"mana_spent", 
						"$energy"
					]
				], 
				"sel": "tag:finisher"
			}
		], 
		"tok": {
			"energy": [
				20000, 
				0, 
				"n"
			]
		}, 
		"key": ""
	}, 
	"cinder_of_the_second_dawn": {
		"name": "Cinder of the Second Dawn", 
		"slot": "necklace", 
		"rar": 4, 
		"desc": "A blow that would kill you restores you to 50% of Max HP instead. Once every 90 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "fatal", 
				"do": [
					[
						"revive", 
						"$heal"
					]
				], 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"heal": [
				5000, 
				0, 
				"%"
			], 
			"cooldown": [
				900000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"hourglass_crown": {
		"name": "Hourglass Crown", 
		"slot": "helm", 
		"rar": 4, 
		"desc": "Killing an elite or a boss resets the cooldowns of all your abilities.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"cd", 
						"all", 
						1200000
					]
				], 
				"if": [
					"e:big"
				]
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"harbingers_tread": {
		"name": "Harbinger's Tread", 
		"slot": "boots", 
		"rar": 4, 
		"desc": "At the start of every encounter every enemy is Vulnerable and Dazed.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"st_all", 
						"vulnerable", 
						1
					], 
					[
						"st_all", 
						"dazed", 
						1
					]
				]
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"hands_of_the_tithe": {
		"name": "Hands of the Tithe", 
		"slot": "gloves", 
		"rar": 4, 
		"desc": "Critical hits take 0.3 s off the cooldowns of your Arts. Once every 0.5 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"cd", 
						"kind:special", 
						"$seconds"
					]
				], 
				"if": [
					"crit"
				], 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"seconds": [
				3000, 
				0, 
				"s"
			], 
			"cooldown": [
				5000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"ironbriar": {
		"name": "Ironbriar", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Rivet leaves a second stack of Sundered, and you deal 12% more damage to Sundered enemies.", 
		"wtype": "spear", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:sunder", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"sunder", 
						1
					]
				], 
				"sel": "ab:k_rivet"
			}
		], 
		"tok": {
			"value": [
				1200, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"ashen_verdict": {
		"name": "Ashen Verdict", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your hits against Burning enemies have a 25% chance to erupt: 140% weapon damage as fire to everything within 2.5 m (at most twice a second).", 
		"wtype": "mace", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"splash", 
						25
					]
				], 
				"if": [
					"e:st:burn"
				], 
				"ch": "$chance", 
				"icd": 5000
			}
		], 
		"tok": {
			"chance": [
				2500, 
				0, 
				"%"
			], 
			"damage": [
				14000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"quillstorm": {
		"name": "Quillstorm", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Quickshot always Marks its target.", 
		"wtype": "bow", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_quick", 
				"stchance", 
				10000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"venomspur": {
		"name": "Venomspur", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your critical hits leave a stack of Poison (at most once every half second). You deal 15% more damage to Poisoned enemies.", 
		"wtype": "bow", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:poison", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"poison", 
						1
					]
				], 
				"if": [
					"crit"
				], 
				"icd": 5000
			}
		], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"emberglass": {
		"name": "Emberglass", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Pyre erupts a second time at 50% strength.", 
		"wtype": "wand", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$value"
					]
				], 
				"sel": "ab:m_pyre"
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"tempest_rod": {
		"name": "Tempest Rod", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your lightning hits have a 30% chance to strike again for 90% weapon damage as lightning (at most 3 times a second).", 
		"wtype": "staff", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"t", 
						0
					]
				], 
				"if": [
					"type:lightning"
				], 
				"ch": "$chance", 
				"icd": 3000
			}
		], 
		"tok": {
			"chance": [
				3000, 
				0, 
				"%"
			], 
			"damage": [
				9000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"mercys_edge": {
		"name": "Mercy's Edge", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your critical Strikes leave a Bleeding wound (at most once every 3 seconds). Strikes against Bleeding enemies have a 15% chance to grant 1 more Combo.", 
		"wtype": "dagger", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"buff", 
						"combo", 
						1
					]
				], 
				"sel": "kind:basic", 
				"if": [
					"e:st:bleed"
				], 
				"ch": "$chance"
			}, 
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"bleed", 
						1
					]
				], 
				"sel": "kind:basic", 
				"if": [
					"crit"
				], 
				"icd": 30000
			}
		], 
		"tok": {
			"chance": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"duskneedle": {
		"name": "Duskneedle", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Shadowstep strikes for 60% more damage and recharges 25% faster.", 
		"wtype": "dagger", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:a_step", 
				"dmg", 
				"$value"
			], 
			[
				"amod", 
				"ab:a_step", 
				"cd", 
				"$faster"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			], 
			"faster": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"greaves_of_the_gyre": {
		"name": "Greaves of the Gyre", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "Iron Gyre lasts 30% longer and deals 40% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:k_tempest", 
				"chandur", 
				"$value"
			], 
			[
				"amod", 
				"ab:k_tempest", 
				"dmg", 
				"$damage"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"damage": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"oathbinders_girdle": {
		"name": "Oathbinder's Girdle", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Oathfire leaves everything it hits Burning and returns 4 Fury for every enemy it hits.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"burn", 
						1
					], 
					[
						"mana", 
						"$fury"
					]
				], 
				"sel": "ab:k_oath"
			}
		], 
		"tok": {
			"fury": [
				40000, 
				0, 
				"n"
			]
		}, 
		"key": ""
	}, 
	"chainwardens_mantle": {
		"name": "Chainwarden's Mantle", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "Reeling Chain recharges 30% faster and leaves two stacks of Sundered on everything it hits.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:k_leash", 
				"cd", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"sunder", 
						2
					]
				], 
				"sel": "ab:k_leash"
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"headsmans_hood": {
		"name": "Headsman's Hood", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "Headsman deals 80% more damage. A kill with it heals you for 10% of Max HP.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:k_exec", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"sel": "ab:k_exec"
			}
		], 
		"tok": {
			"value": [
				8000, 
				0, 
				"%"
			], 
			"heal": [
				1000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"ring_of_the_last_oath": {
		"name": "Ring of the Last Oath", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "While Last Stand holds you deal 50% more damage, and Last Stand recharges 50% faster.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:last_stand", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"amod", 
				"ab:k_stand", 
				"cd", 
				"$faster"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			], 
			"faster": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"kindlers_grasp": {
		"name": "Kindler's Grasp", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Kindle always sets its target Burning, and you deal 15% more damage to Burning enemies.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:k_kindle", 
				"stchance", 
				10000
			], 
			[
				"cdmg", 
				"e:st:burn", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"trappers_leggings": {
		"name": "Trapper's Leggings", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "Your traps recharge 20% faster, and Snare leaves a third Mark.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:trap", 
				"cd", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"mark", 
						1
					]
				], 
				"sel": "ab:r_snare"
			}
		], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"vaulters_boots": {
		"name": "Vaulter's Boots", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "Backflip recharges 50% faster and heals you for 12% of Max HP.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_flip", 
				"cd", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"sel": "ab:r_flip"
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			], 
			"heal": [
				1200, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"rainmakers_sash": {
		"name": "Rainmaker's Sash", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Thornfall lasts 40% longer and its barbs deal 25% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_rain", 
				"zonedur", 
				"$value"
			], 
			[
				"amod", 
				"ab:r_rain", 
				"dmg", 
				"$damage"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			], 
			"damage": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"falconers_mantle": {
		"name": "Falconer's Mantle", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "Skyhunter stays 30% longer and dives 25% faster.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_hawk", 
				"sumdur", 
				"$value"
			], 
			[
				"amod", 
				"ab:r_hawk", 
				"sumspd", 
				"$faster"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"faster": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"serpents_tooth": {
		"name": "Serpent's Tooth", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "Serpent's Kiss deals 30% more damage and leaves a third fresh stack of Poison.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_sting", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"poison", 
						1
					]
				], 
				"sel": "ab:r_sting"
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"strawmans_coat": {
		"name": "Strawman's Coat", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "While your Decoy stands you deal 30% more damage, and Decoy recharges 25% faster.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:decoy", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"amod", 
				"ab:r_decoy", 
				"cd", 
				"$faster"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"faster": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"frostweave_leggings": {
		"name": "Frostweave Leggings", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "Rimeshard always Chills, and you deal 15% more damage to Chilled enemies.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_rime", 
				"stchance", 
				10000
			], 
			[
				"cdmg", 
				"e:st:chill", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"blinkstep_slippers": {
		"name": "Blinkstep Slippers", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "Blink recharges 50% faster and its discharge deals 100% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_blink", 
				"cd", 
				"$value"
			], 
			[
				"amod", 
				"ab:m_blink", 
				"dmg", 
				"$damage"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			], 
			"damage": [
				10000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"sash_of_the_stormcell": {
		"name": "Sash of the Stormcell", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Stormcell lasts 30% longer and strikes 25% faster.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_storm", 
				"sumdur", 
				"$value"
			], 
			[
				"amod", 
				"ab:m_storm", 
				"sumspd", 
				"$faster"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"faster": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"icebound_mantle": {
		"name": "Icebound Mantle", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "Glacier Lance deals 30% more damage, and enemies it hits while Frozen are left Vulnerable.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_lance", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"vulnerable", 
						1
					]
				], 
				"sel": "ab:m_lance", 
				"if": [
					"e:st:frozen"
				]
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"band_of_convergence": {
		"name": "Band of Convergence", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "Convergence pulses 30% faster and costs 25% less Mana.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_conv", 
				"chanspd", 
				"$value"
			], 
			[
				"amod", 
				"ab:m_conv", 
				"cost", 
				-2500
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"cost": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"skybreakers_reach": {
		"name": "Skybreaker's Reach", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Skybreaker recharges 25% faster and leaves everything it hits Vulnerable.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_meteor", 
				"cd", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"vulnerable", 
						1
					]
				], 
				"sel": "ab:m_meteor"
			}
		], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"bladedancers_leggings": {
		"name": "Bladedancer's Leggings", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "Thousand Cuts recharges 25% faster, and its cuts are 30% more likely to leave a Bleeding wound.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:a_cuts", 
				"cd", 
				"$value"
			], 
			[
				"amod", 
				"ab:a_cuts", 
				"stchance", 
				"$chance"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"shadowstriders": {
		"name": "Shadowstriders", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "Arriving with Shadowstep grants 30% Attack Speed for 5 seconds.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"u_shadowstride", 
						1
					]
				], 
				"sel": "ab:a_step"
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"venomers_sash": {
		"name": "Venomer's Sash", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Fan of Knives costs 25% less Energy and leaves a second stack of Poison.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:a_fan", 
				"cost", 
				-2500
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"poison", 
						1
					]
				], 
				"sel": "ab:a_fan"
			}
		], 
		"tok": {
			"cost": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"mantle_of_the_second_shadow": {
		"name": "Mantle of the Second Shadow", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "Umbral Echo lasts 3 s longer and recharges 25% faster.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"umbral", 
				0, 
				0, 
				"$duration"
			], 
			[
				"amod", 
				"ab:a_echo", 
				"cd", 
				"$faster"
			]
		], 
		"rules": [], 
		"tok": {
			"duration": [
				30000, 
				0, 
				"s"
			], 
			"faster": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"reapers_token": {
		"name": "Reaper's Token", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "Reaper's Hour lasts 3 s longer, and while it lasts you deal 20% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"reaper", 
				0, 
				0, 
				"$duration"
			], 
			[
				"cstat", 
				"h:buff:reaper", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"duration": [
				30000, 
				0, 
				"s"
			], 
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"gutting_wraps": {
		"name": "Gutting Wraps", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Eviscerate deals 10% more damage for every Combo point it spends.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:a_evis", 
				"spend", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"crown_of_the_vigil": {
		"name": "Crown of the Vigil", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "While you are above 90% Life you gain 12% Critical Hit Chance.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:hp>:90", 
				[
					[
						"crit_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1200, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"stormwatch_helm": {
		"name": "Stormwatch Helm", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "Using an Art grants 20% Attack Speed for 6 seconds.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"u_stormwatch", 
						1
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"helm_of_the_tactician": {
		"name": "Helm of the Tactician", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "+10% Cooldown Reduction. Your Arts deal 25% more damage.", 
		"wtype": "", 
		"mods": [
			[
				"cdr_bp", 
				1000
			], 
			[
				"special_bp", 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"bramblehide": {
		"name": "Bramblehide", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "Enemies that hit you start Bleeding, and you deal 15% more damage to Bleeding enemies.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:bleed", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st", 
						"bleed", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"wardens_plate": {
		"name": "Warden's Plate", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "Every 10 s in a fight you gain a barrier of 12% of Max HP.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"buff", 
						"u_wardplate", 
						1
					]
				], 
				"if": [
					"fight"
				], 
				"icd": "$seconds"
			}
		], 
		"tok": {
			"seconds": [
				100000, 
				0, 
				"s"
			], 
			"shield": [
				1200, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"battlescarred_harness": {
		"name": "Battlescarred Harness", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "Below 50% Life you gain 30% Attack Speed and take 10% less damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:hp<:50", 
				[
					[
						"aspd_bp", 
						"$value"
					], 
					[
						"dr_bp", 
						"$reduction"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"reduction": [
				1000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"robe_of_the_quiet_mind": {
		"name": "Robe of the Quiet Mind", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "Your resource regenerates 2 more per second, and your abilities cost 15% less.", 
		"wtype": "", 
		"mods": [
			[
				"manaregen", 
				2
			], 
			[
				"mcr_bp", 
				1500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"striders_greaves": {
		"name": "Strider's Greaves", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "+15% Movement Speed. A kill grants 15% Attack Speed for 4 seconds.", 
		"wtype": "", 
		"mods": [
			[
				"move_bp", 
				1500
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"u_strider", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"bloodletters_breeches": {
		"name": "Bloodletter's Breeches", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "Your critical hits leave a Bleeding wound. Once every 1 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"bleed", 
						1
					]
				], 
				"if": [
					"crit"
				], 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"cooldown": [
				10000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"greaves_of_the_bulwark": {
		"name": "Greaves of the Bulwark", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "While a barrier protects you, you take 20% less damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:shield", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"leggings_of_the_long_war": {
		"name": "Leggings of the Long War", 
		"slot": "pants", 
		"rar": 3, 
		"desc": "Every 5 seconds in a fight you gain 6% more damage, up to 5 times. It resets when a new encounter begins.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"unbuff", 
						"u_longwar"
					]
				]
			}, 
			{
				"on": "sec", 
				"do": [
					[
						"buff", 
						"u_longwar", 
						1
					]
				], 
				"if": [
					"fight"
				], 
				"icd": 50000
			}
		], 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"windrunners": {
		"name": "Windrunners", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "+20% Movement Speed and +5% Dodge Chance.", 
		"wtype": "", 
		"mods": [
			[
				"move_bp", 
				2000
			], 
			[
				"dodge_bp", 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"fleetfoot_boots": {
		"name": "Fleetfoot Boots", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "A kill grants 30% Movement Speed for 4 seconds and restores 4 of your resource.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"u_fleet", 
						1
					], 
					[
						"mana", 
						"$amount"
					]
				]
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"amount": [
				40000, 
				0, 
				"n"
			]
		}, 
		"key": ""
	}, 
	"rootwalkers": {
		"name": "Rootwalkers", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "You take 4% less damage for every enemy within 4 m, up to four.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"crowd:1", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"crowd:2", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"crowd:3", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"crowd:4", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"apothecarys_belt": {
		"name": "Apothecary's Belt", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Drinking a Health Potion also grants a barrier of 20% of Max HP.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "potion", 
				"do": [
					[
						"buff", 
						"u_apoth", 
						1
					]
				]
			}
		], 
		"tok": {
			"shield": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"sash_of_the_last_drop": {
		"name": "Sash of the Last Drop", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Drinking a Health Potion makes your next Power deal 100% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "potion", 
				"do": [
					[
						"buff", 
						"u_flask", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				10000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"quartermasters_belt": {
		"name": "Quartermaster's Belt", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "+1 Potion Charge. Killing an elite, a mini-boss or a boss restores a potion charge.", 
		"wtype": "", 
		"mods": [
			[
				"potions", 
				1
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"potion", 
						10000
					]
				], 
				"if": [
					"e:big"
				]
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"cinch_of_focus": {
		"name": "Cinch of Focus", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "While your resource is above 80% you gain 10% Critical Hit Chance and 30% Critical Hit Damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:mana>:80", 
				[
					[
						"crit_bp", 
						"$value"
					], 
					[
						"critdmg_bp", 
						"$damage"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			], 
			"damage": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"ring_of_first_blood": {
		"name": "Ring of First Blood", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "You deal 30% more damage to enemies above 80% Life.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:hp>:80", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"cullers_band": {
		"name": "Culler's Band", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "You deal 40% more damage to enemies below 30% Life.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:hp<:30", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"signet_of_storms": {
		"name": "Signet of Storms", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "Your critical hits have a 30% chance to call lightning: 120% weapon damage to the target and everything within 2 m (at most twice a second).", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"splash", 
						20
					]
				], 
				"if": [
					"crit"
				], 
				"ch": "$chance", 
				"icd": 5000
			}
		], 
		"tok": {
			"chance": [
				3000, 
				0, 
				"%"
			], 
			"damage": [
				12000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"band_of_patience": {
		"name": "Band of Patience", 
		"slot": "ring", 
		"rar": 3, 
		"desc": "Your Powers deal 25% more damage, and your Strikes restore 2 more of your resource.", 
		"wtype": "", 
		"mods": [
			[
				"strong_bp", 
				2500
			]
		], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"gain", 
				"$amount"
			]
		], 
		"rules": [], 
		"tok": {
			"amount": [
				20000, 
				0, 
				"n"
			]
		}, 
		"key": ""
	}, 
	"amulet_of_the_vanguard": {
		"name": "Amulet of the Vanguard", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "For 5 seconds after an encounter begins you deal 35% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"buff", 
						"u_vanguard", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				3500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"talisman_of_wounds": {
		"name": "Talisman of Wounds", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "You deal 20% more damage to enemies that suffer damage over time.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:kind:dot", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"lens_of_the_marksman": {
		"name": "Lens of the Marksman", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "Using a Power grants 4% Critical Hit Chance for 6 seconds, stacking up to 5 times.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"u_focuslens", 
						1
					]
				], 
				"sel": "kind:strong"
			}
		], 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"chain_of_the_undying_oath": {
		"name": "Chain of the Undying Oath", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "When a hit leaves you below 35% Life you gain a barrier of 30% of Max HP. Once every 30 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"buff", 
						"u_oathward", 
						1
					]
				], 
				"if": [
					"h:hp<:35"
				], 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"shield": [
				3000, 
				0, 
				"%"
			], 
			"cooldown": [
				300000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"grips_of_frenzy": {
		"name": "Grips of Frenzy", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Each hit grants 2% Attack Speed for 3 seconds, stacking up to 10 times (at most 5 stacks a second).", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"buff", 
						"u_frenzy", 
						1
					]
				], 
				"icd": 2000
			}
		], 
		"tok": {
			"value": [
				200, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"echoing_gauntlets": {
		"name": "Echoing Gauntlets", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Your Powers have a 20% chance to be cast a second time.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						10000
					]
				], 
				"sel": "kind:strong", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"giantslayers_grips": {
		"name": "Giantslayer's Grips", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "+40% Critical Hit Damage and +30% damage to elites, mini-bosses and bosses.", 
		"wtype": "", 
		"mods": [
			[
				"critdmg_bp", 
				4000
			], 
			[
				"boss_bp", 
				3000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"stormguard_pauldrons": {
		"name": "Stormguard Pauldrons", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "When you are hit there is a 30% chance to Daze the attacker and everything within 3 m of it.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st_around", 
						"dazed", 
						30, 
						1
					]
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"spaulders_of_wrath": {
		"name": "Spaulders of Wrath", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "Every hit you take makes your next Power deal 25% more damage, stacking up to 3 times (at most 2 stacks a second).", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"buff", 
						"u_wrath", 
						1
					]
				], 
				"icd": 5000
			}
		], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"shoulders_of_the_sentinel": {
		"name": "Shoulders of the Sentinel", 
		"slot": "shoulders", 
		"rar": 3, 
		"desc": "+30% Armor and +30% Magic Resist. Above 50% Life you take 8% less damage.", 
		"wtype": "", 
		"mods": [
			[
				"armor_bp", 
				3000
			], 
			[
				"mres_bp", 
				3000
			]
		], 
		"fx": [
			[
				"cstat", 
				"h:hp>:50", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"bannerlords_helm": {
		"name": "Bannerlord's Helm", 
		"slot": "helm", 
		"rar": 4, 
		"desc": "Planting War Banner brings Skyfall down on the farthest enemy.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"cast", 
						"k_leap", 
						"leap"
					]
				], 
				"sel": "ab:k_banner"
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"quakeheart_girdle": {
		"name": "Quakeheart Girdle", 
		"slot": "belt", 
		"rar": 4, 
		"desc": "Tremor is cast a second time.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						10000
					]
				], 
				"sel": "ab:k_tremor"
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"oathbrand": {
		"name": "Oathbrand", 
		"slot": "ring", 
		"rar": 4, 
		"desc": "Each point of Resolve you hold grants 6% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:resolve:1", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:stacks:resolve:2", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:stacks:resolve:3", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:stacks:resolve:4", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:stacks:resolve:5", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"twiceforged_pauldrons": {
		"name": "Twiceforged Pauldrons", 
		"slot": "shoulders", 
		"rar": 4, 
		"desc": "When Aegis breaks or fades it is raised again. Once every 20 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "bufend", 
				"do": [
					[
						"buff", 
						"aegis", 
						1
					]
				], 
				"sel": "st:aegis", 
				"if": [
					"fight"
				], 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"cooldown": [
				200000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"hawklords_crest": {
		"name": "Hawklord's Crest", 
		"slot": "helm", 
		"rar": 4, 
		"desc": "A second hawk hunts beside Skyhunter's.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_hawk", 
				"summons", 
				10000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"marksmans_verdict": {
		"name": "Marksman's Verdict", 
		"slot": "gloves", 
		"rar": 4, 
		"desc": "Deadeye is followed by a second shot at 100% strength.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$value"
					]
				], 
				"sel": "ab:r_dead"
			}
		], 
		"tok": {
			"value": [
				10000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"stormquiver_mantle": {
		"name": "Stormquiver Mantle", 
		"slot": "shoulders", 
		"rar": 4, 
		"desc": "Every eighth Strike looses an Eightfold Volley.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"cast", 
						"r_hail"
					]
				], 
				"sel": "kind:basic", 
				"nth": 80000
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"ring_of_the_serpent": {
		"name": "Ring of the Serpent", 
		"slot": "ring", 
		"rar": 4, 
		"desc": "You deal 8% more damage to an enemy for every stack of Poison on it.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:poison", 
				"$value", 
				"", 
				"poison"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"frostfall_gloves": {
		"name": "Frostfall Gloves", 
		"slot": "gloves", 
		"rar": 4, 
		"desc": "Glacier Lance leaves a Rime Field under its target. Once every 8 s.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"cast", 
						"m_ring"
					]
				], 
				"sel": "ab:m_lance", 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"cooldown": [
				80000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"pyreclasm_cord": {
		"name": "Pyreclasm Cord", 
		"slot": "belt", 
		"rar": 4, 
		"desc": "Pyre has a 25% chance to call Skybreaker onto its target.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"cast", 
						"m_meteor"
					]
				], 
				"sel": "ab:m_pyre", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"prismatic_band": {
		"name": "Prismatic Band", 
		"slot": "ring", 
		"rar": 4, 
		"desc": "Prism Bolt leaves all three marks at once: Burning, Chilled and Charged. Your reactions deal 50% more damage.", 
		"wtype": "", 
		"mods": [
			[
				"react_bp", 
				5000
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"burn", 
						1
					], 
					[
						"st", 
						"chill", 
						1
					], 
					[
						"st", 
						"static", 
						1
					]
				], 
				"sel": "ab:m_prism"
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"stormweavers_treads": {
		"name": "Stormweaver's Treads", 
		"slot": "boots", 
		"rar": 4, 
		"desc": "Stormbreak deals 100% more damage. Every 3 s in a fight it strikes your target on its own, at no cost.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_clap", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"cast", 
						"m_clap"
					]
				], 
				"if": [
					"fight"
				], 
				"icd": "$seconds"
			}
		], 
		"tok": {
			"seconds": [
				30000, 
				0, 
				"s"
			], 
			"value": [
				10000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"deathdealers_mask": {
		"name": "Deathdealer's Mask", 
		"slot": "helm", 
		"rar": 4, 
		"desc": "A kill with a Finisher grants 3 Combo.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"combo", 
						3
					]
				], 
				"sel": "tag:finisher"
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"shadowtwin_mantle": {
		"name": "Shadowtwin Mantle", 
		"slot": "shoulders", 
		"rar": 4, 
		"desc": "Shadowstep is followed by a second strike at 70% strength.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$value"
					]
				], 
				"sel": "ab:a_step"
			}
		], 
		"tok": {
			"value": [
				7000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"bloodletters_cord": {
		"name": "Bloodletter's Cord", 
		"slot": "belt", 
		"rar": 4, 
		"desc": "Rupture spreads: everything within 3 m of the target gains 2 stacks of Ruptured.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st_around", 
						"rupture", 
						30, 
						2
					]
				], 
				"sel": "ab:a_rupture"
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"thousandfold_grips": {
		"name": "Thousandfold Grips", 
		"slot": "gloves", 
		"rar": 4, 
		"desc": "Thousand Cuts cuts twice as fast.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:a_cuts", 
				"chanspd", 
				10000
			]
		], 
		"rules": [], 
		"tok": {}, 
		"key": ""
	}, 
	"twinned_signet": {
		"name": "Twinned Signet", 
		"slot": "ring", 
		"rar": 4, 
		"desc": "Your Arts are cast a second time at 50% strength.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$value"
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"heart_of_the_storm": {
		"name": "Heart of the Storm", 
		"slot": "chest", 
		"rar": 4, 
		"desc": "Every 5 s in a fight lightning strikes every enemy for 200% weapon damage and leaves them Charged.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"all", 
						0
					], 
					[
						"st_all", 
						"static", 
						1
					]
				], 
				"if": [
					"fight"
				], 
				"icd": "$seconds"
			}
		], 
		"tok": {
			"seconds": [
				50000, 
				0, 
				"s"
			], 
			"damage": [
				20000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"mantle_of_the_avalanche": {
		"name": "Mantle of the Avalanche", 
		"slot": "shoulders", 
		"rar": 4, 
		"desc": "Your hits have a 10% chance to Stagger (at most once every 4 seconds). You deal 50% more damage to enemies that cannot act, and your Stuns, Staggers and Freezes last 50% longer.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:kind:cc", 
				"$value", 
				"", 
				""
			], 
			[
				"pot", 
				"stun", 
				0, 
				"$longer", 
				0
			], 
			[
				"pot", 
				"stagger", 
				0, 
				"$longer", 
				0
			], 
			[
				"pot", 
				"frozen", 
				0, 
				"$longer", 
				0
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"stagger", 
						1
					]
				], 
				"ch": "$chance", 
				"icd": 40000
			}
		], 
		"tok": {
			"chance": [
				1000, 
				0, 
				"%"
			], 
			"value": [
				5000, 
				0, 
				"%"
			], 
			"longer": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"girdle_of_endless_war": {
		"name": "Girdle of Endless War", 
		"slot": "belt", 
		"rar": 4, 
		"desc": "Using a Power takes 1 s off the cooldowns of your Arts.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"cd", 
						"kind:special", 
						"$seconds"
					]
				], 
				"sel": "kind:strong"
			}
		], 
		"tok": {
			"seconds": [
				10000, 
				0, 
				"s"
			]
		}, 
		"key": ""
	}, 
	"legplates_of_slaughter": {
		"name": "Legplates of Slaughter", 
		"slot": "pants", 
		"rar": 4, 
		"desc": "Every kill grants 3% more damage for 10 seconds, stacking up to 10 times. At 10 stacks you also gain 30% Critical Hit Chance.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:u_slaughter:10", 
				[
					[
						"crit_bp", 
						"$crit"
					]
				]
			]
		], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"u_slaughter", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				300, 
				0, 
				"%"
			], 
			"crit": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"cleaving_band": {
		"name": "Cleaving Band", 
		"slot": "ring", 
		"rar": 4, 
		"desc": "Your Strikes cleave: everything else within 2.5 m of the target takes 60% weapon damage. At most 3 times a second.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"others", 
						25
					]
				], 
				"sel": "kind:basic", 
				"icd": 3300
			}
		], 
		"tok": {
			"damage": [
				6000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"locket_of_borrowed_power": {
		"name": "Locket of Borrowed Power", 
		"slot": "necklace", 
		"rar": 4, 
		"desc": "All ability levels +3. Your Strikes restore 3 more of your resource.", 
		"wtype": "", 
		"mods": [
			[
				"ablvl", 
				3
			]
		], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"gain", 
				"$amount"
			]
		], 
		"rules": [], 
		"tok": {
			"amount": [
				30000, 
				0, 
				"n"
			]
		}, 
		"key": ""
	}, 
	"vanguards_sabatons": {
		"name": "Vanguard's Sabatons", 
		"slot": "boots", 
		"rar": 4, 
		"desc": "At the start of every encounter you gain a barrier of 10% of Max HP and deal 15% more damage for 3 seconds.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"buff", 
						"u_onslaught", 
						1
					]
				]
			}
		], 
		"tok": {
			"shield": [
				1000, 
				0, 
				"%"
			], 
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"stonefist_wraps": {
		"name": "Quarrystone Wraps", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your Strikes have a 30% chance to add a second stack of Trembling.", 
		"wtype": "knuckle", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"tremor", 
						1
					]
				], 
				"sel": "kind:basic", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"tigers_claw": {
		"name": "Rockbiter", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Every third Stone Fist hits 40% harder and Staggers everything it cracks.", 
		"wtype": "knuckle", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_fist", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"stagger", 
						1
					]
				], 
				"sel": "ab:mk_fist", 
				"nth": 30000
			}
		], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"iron_lotus": {
		"name": "Faultmaker", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Your Quakes deal 35% more damage to enemies with 3 or more stacks of Trembling.", 
		"wtype": "knuckle", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"extra", 
						"$value"
					]
				], 
				"sel": "tag:quake", 
				"if": [
					"e:stacks:tremor:3"
				]
			}
		], 
		"tok": {
			"value": [
				3500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"quarry_breakers": {
		"name": "Quarrybreakers", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Boulder Toss deals 40% more damage and splinters: 60% weapon damage to everything within 2 m of the target.", 
		"wtype": "knuckle", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_hurl", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"others", 
						20
					]
				], 
				"sel": "ab:mk_hurl"
			}
		], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			], 
			"damage": [
				6000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"tectonic_gauntlets": {
		"name": "Tectonic Gauntlets", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Fissure reaches 35% farther and deals 50% more damage.", 
		"wtype": "knuckle", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_fissure", 
				"dmg", 
				"$value"
			], 
			[
				"amod", 
				"ab:mk_fissure", 
				"range", 
				"$range"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			], 
			"range": [
				3500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"dragonbone_knuckles": {
		"name": "Peakbreaker", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Earthshatter deals 60% more damage, and each stack of Trembling it shatters adds another 10%.", 
		"wtype": "knuckle", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_shatter", 
				"dmg", 
				"$value"
			], 
			[
				"amod", 
				"ab:mk_shatter", 
				"eat", 
				"$more"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			], 
			"more": [
				1000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"windcutter": {
		"name": "Landslide Knuckles", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Avalanche Charge recharges 30% faster, and your next Quake after it deals 60% more damage.", 
		"wtype": "knuckle", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_charge", 
				"cd", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"landslide", 
						1
					]
				], 
				"sel": "ab:mk_charge"
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"more": [
				6000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"fist_of_heaven": {
		"name": "Fist of the Fallen Peak", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "Every fifth Strike brings Mountainfall down on its own.", 
		"wtype": "knuckle", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"cast", 
						"mk_mountain"
					]
				], 
				"sel": "kind:basic", 
				"nth": 50000
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"hundred_hands": {
		"name": "Heart of the Mountain", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "Trembling stacks up to 8 instead of 5, and your Quakes deal 25% more damage.", 
		"wtype": "knuckle", 
		"mods": [], 
		"fx": [
			[
				"stmax", 
				"tremor", 
				3
			], 
			[
				"amod", 
				"tag:quake", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"topknot_of_stillness": {
		"name": "Circlet of the Quarry", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "Granite Skin recharges 30% faster.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_skin", 
				"cd", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"saffron_robe": {
		"name": "Robe of Living Stone", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "While Granite Skin holds you deal 25% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:granite", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"wrapped_fists": {
		"name": "Shalebound Fists", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Bonebreaker deals 40% more damage and adds two more stacks of Trembling.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_break", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"tremor", 
						2
					]
				], 
				"sel": "ab:mk_break"
			}
		], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"cloudstep_sandals": {
		"name": "Rockslide Treads", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "Movement Speed increased by 15%. Avalanche Charge hits 50% harder.", 
		"wtype": "", 
		"mods": [
			[
				"move_bp", 
				1500
			]
		], 
		"fx": [
			[
				"amod", 
				"ab:mk_charge", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"move": [
				1500, 
				0, 
				"%"
			], 
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"sash_of_seven_points": {
		"name": "Cord of the Deep Vein", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Stone Pillar deals 40% more damage and its pillar bursts 30% wider.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_pillar", 
				"dmg", 
				"$value"
			], 
			[
				"amod", 
				"ab:mk_pillar", 
				"splash", 
				"$wide"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			], 
			"radius": [
				3000, 
				0, 
				"%"
			], 
			"wide": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"prayer_beads": {
		"name": "Pebble Rosary", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "Whenever a Quake shatters Trembling you heal 3% of Max HP (at most once a second).", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "eat", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"sel": "tag:quake", 
				"icd": 10000
			}
		], 
		"tok": {
			"heal": [
				300, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"mantle_of_the_mountain": {
		"name": "Mantle of the Mountain", 
		"slot": "shoulders", 
		"rar": 4, 
		"desc": "Getting hit grants Bedrock (at most once every 0.8 seconds): you take 3% less damage per stack, up to 5. At 5 stacks your Strikes hit 50% harder.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:bedrock:5", 
				[
					[
						"basic_bp", 
						"$more"
					]
				]
			]
		], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"buff", 
						"bedrock", 
						1
					]
				], 
				"icd": 8000
			}
		], 
		"tok": {
			"value": [
				300, 
				0, 
				"%"
			], 
			"more": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"grandmasters_grips": {
		"name": "Grips of the Seismic Fist", 
		"slot": "gloves", 
		"rar": 4, 
		"desc": "A Quake that shatters 5 stacks of Trembling strikes a second time at 70% strength.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$value"
					]
				], 
				"sel": "tag:quake", 
				"if": [
					"e:stacks:tremor:5"
				]
			}
		], 
		"tok": {
			"value": [
				7000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"cord_of_endless_ki": {
		"name": "Belt of the Unbroken Earth", 
		"slot": "belt", 
		"rar": 4, 
		"desc": "Your Quakes cost 30% less Ki and deal 30% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:quake", 
				"cost", 
				"$cut"
			], 
			[
				"amod", 
				"tag:quake", 
				"dmg", 
				"$more"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"cut": [
				-3000, 
				0, 
				"%"
			], 
			"more": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"crown_of_the_sunken_temple": {
		"name": "Crown of the Titan", 
		"slot": "helm", 
		"rar": 4, 
		"desc": "Titan Form recharges 30% faster, and while it lasts you deal 30% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_titan", 
				"cd", 
				"$value"
			], 
			[
				"cstat", 
				"h:buff:titan", 
				[
					[
						"dmg_all_bp", 
						"$more"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"more": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"robe_of_the_still_lake": {
		"name": "Bulwark of the Quarry", 
		"slot": "chest", 
		"rar": 4, 
		"desc": "Granite Skin absorbs 50% more, and when it bursts it leaves five stacks of Trembling on everything it hits.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"granite", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [
			{
				"on": "bufend", 
				"do": [
					[
						"st_near", 
						"tremor", 
						30, 
						5
					]
				], 
				"sel": "st:granite"
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"ring_of_the_open_hand": {
		"name": "Ring of the Sentinel", 
		"slot": "ring", 
		"rar": 4, 
		"desc": "Stone Sentinel hits 60% harder, and every one of its slams has a 25% chance to Stun.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_golem", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"stun", 
						1
					]
				], 
				"sel": "ab:mk_golem", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_cinderwand": {
		"name": "Cinderwand of Seasons", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Prism Spark has a 40% chance to leave a second element's mark on its target.", 
		"wtype": "wand", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"chill", 
						1
					]
				], 
				"sel": "ab:el_spark", 
				"if": [
					"e:st:burn"
				], 
				"ch": "$chance"
			}, 
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"burn", 
						1
					]
				], 
				"sel": "ab:el_spark", 
				"if": [
					"e:st:chill"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_stormroot": {
		"name": "Stormroot Staff", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Venom Arc jumps to one more enemy and deals 30% more damage.", 
		"wtype": "staff", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_venomarc", 
				"jumps", 
				10000
			], 
			[
				"amod", 
				"ab:el_venomarc", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_twinflame": {
		"name": "Frostfire Scepter", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Frostfire Bolt always leaves both its marks and deals 30% more damage.", 
		"wtype": "staff", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_frostfire", 
				"stchance", 
				10000
			], 
			[
				"amod", 
				"ab:el_frostfire", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_magmacore": {
		"name": "Magmacore Rod", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Magma Burst deals 40% more damage and bursts 30% wider.", 
		"wtype": "wand", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_erupt", 
				"dmg", 
				"$value"
			], 
			[
				"amod", 
				"ab:el_erupt", 
				"splash", 
				"$wide"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			], 
			"radius": [
				3000, 
				0, 
				"%"
			], 
			"wide": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_rimespire": {
		"name": "Rimespire Staff", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Frost Spire deals 40% more damage, and Frozen enemies it hits are left Vulnerable.", 
		"wtype": "staff", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_spire", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"vulnerable", 
						1
					]
				], 
				"sel": "ab:el_spire", 
				"if": [
					"e:st:frozen"
				]
			}
		], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_plaguebloom": {
		"name": "Plaguebloom Wand", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Plaguestorm leaves two more stacks of Poison and deals 35% more damage.", 
		"wtype": "wand", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_plague", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"poison", 
						2
					]
				], 
				"sel": "ab:el_plague"
			}
		], 
		"tok": {
			"value": [
				3500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_quadrant": {
		"name": "Quadrant of the Four Winds", 
		"slot": "weapon", 
		"rar": 3, 
		"desc": "Orbit of Elements launches every orb twice and deals 20% more damage.", 
		"wtype": "staff", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_orbs", 
				"strikes", 
				10000
			], 
			[
				"amod", 
				"ab:el_orbs", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_axis": {
		"name": "Axis of the World", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "Every fourth Strike tunes you to all four elements at once.", 
		"wtype": "staff", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_fire", 
						1
					], 
					[
						"buff", 
						"att_cold", 
						1
					], 
					[
						"buff", 
						"att_storm", 
						1
					], 
					[
						"buff", 
						"att_venom", 
						1
					]
				], 
				"sel": "kind:basic", 
				"nth": 40000
			}
		], 
		"tok": {}, 
		"key": ""
	}, 
	"el_eclipse": {
		"name": "Eclipse Scepter", 
		"slot": "weapon", 
		"rar": 4, 
		"desc": "Every Prismatic Power calls Thunderhail on its target, and Prismatic Powers deal 30% more damage.", 
		"wtype": "wand", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"prismatic", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"cast", 
						"el_hail"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:buff:prismatic"
				]
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_circlet": {
		"name": "Circlet of Seasons", 
		"slot": "helm", 
		"rar": 3, 
		"desc": "Ring of Seasons recharges 30% faster.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_ring", 
				"cd", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_robe": {
		"name": "Robe of the Four Winds", 
		"slot": "chest", 
		"rar": 3, 
		"desc": "While Prismatic Ward holds you deal 25% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:prism_ward", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_gloves": {
		"name": "Kindling Gloves", 
		"slot": "gloves", 
		"rar": 3, 
		"desc": "Living Flame burns 40% hotter and lasts 30% longer.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_flame", 
				"dmg", 
				"$value"
			], 
			[
				"amod", 
				"ab:el_flame", 
				"sumdur", 
				"$more"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			], 
			"more": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_boots": {
		"name": "Windborne Slippers", 
		"slot": "boots", 
		"rar": 3, 
		"desc": "Movement Speed increased by 12%. Elemental Shift recharges 30% faster.", 
		"wtype": "", 
		"mods": [
			[
				"move_bp", 
				1200
			]
		], 
		"fx": [
			[
				"amod", 
				"ab:el_shift", 
				"cd", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"move": [
				1200, 
				0, 
				"%"
			], 
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_belt": {
		"name": "Sash of Rime and Ash", 
		"slot": "belt", 
		"rar": 3, 
		"desc": "Thermal Shock and Overload deal 40% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"extra", 
						"$value"
					]
				], 
				"if": [
					"react:thermal"
				]
			}, 
			{
				"on": "react", 
				"do": [
					[
						"extra", 
						"$value"
					]
				], 
				"if": [
					"react:overload"
				]
			}
		], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_amulet": {
		"name": "Amulet of Attunement", 
		"slot": "necklace", 
		"rar": 3, 
		"desc": "Becoming Prismatic heals you for 6% of Max HP.", 
		"wtype": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:buff:prismatic"
				]
			}
		], 
		"tok": {
			"heal": [
				600, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_mantle": {
		"name": "Mantle of the Storm Eye", 
		"slot": "shoulders", 
		"rar": 4, 
		"desc": "Thunderhail lasts 50% longer, and every Shatter returns 3 Aether (at most once every 0.3 seconds).", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_hail", 
				"zonedur", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"mana", 
						"$mana"
					]
				], 
				"if": [
					"react:shatter"
				], 
				"icd": 3000
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			], 
			"mana": [
				30000, 
				0, 
				"n"
			]
		}, 
		"key": ""
	}, 
	"el_grips": {
		"name": "Grips of the Conflux", 
		"slot": "gloves", 
		"rar": 4, 
		"desc": "Elemental Conflux deals 40% more damage and costs 30% less Aether.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_conflux", 
				"dmg", 
				"$value"
			], 
			[
				"amod", 
				"ab:el_conflux", 
				"cost", 
				"$cut"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			], 
			"less": [
				3000, 
				0, 
				"%"
			], 
			"cut": [
				-3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_cord": {
		"name": "Cord of Four Seasons", 
		"slot": "belt", 
		"rar": 4, 
		"desc": "Your attunements grant 100% more damage of their element.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"att_fire", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"att_cold", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"att_storm", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"att_venom", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				10000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_crown": {
		"name": "Crown of the Avatar", 
		"slot": "helm", 
		"rar": 4, 
		"desc": "Avatar of the Elements recharges 30% faster, and while it lasts you deal 30% more damage.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_avatar", 
				"cd", 
				"$value"
			], 
			[
				"cstat", 
				"h:buff:avatar", 
				[
					[
						"dmg_all_bp", 
						"$more"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"more": [
				3000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_vestment": {
		"name": "Vestment of the Prism", 
		"slot": "chest", 
		"rar": 4, 
		"desc": "Prismatic Ward absorbs 50% more, and when it breaks it leaves every element's mark on everything within 3 m.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"prism_ward", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [
			{
				"on": "bufend", 
				"do": [
					[
						"st_near", 
						"burn", 
						30, 
						1
					], 
					[
						"st_near", 
						"chill", 
						30, 
						1
					], 
					[
						"st_near", 
						"poison", 
						30, 
						1
					]
				], 
				"sel": "st:prism_ward"
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"el_ring": {
		"name": "Ring of the Living Flame", 
		"slot": "ring", 
		"rar": 4, 
		"desc": "Living Flame hits 60% harder, and every lash has a 20% chance to Stagger.", 
		"wtype": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:el_flame", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"stagger", 
						1
					]
				], 
				"sel": "ab:el_flame", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"key": ""
	}, 
	"dc_tollbreaker": {"name": "Tollbreaker", "slot": "weapon", "rar": 3, "desc": "Doom Toll recharges {cd} faster and deals {value} more damage.", "wtype": "mace", "mods": [], "fx": [["amod", "ab:wb_roar", "cd", "$cd"], ["amod", "ab:wb_roar", "dmg", "$value"]], "rules": [], "tok": {"cd": [3000, 0, "%"], "value": [3000, 0, "%"]}, "key": ""}, 
	"dc_zealots_rod": {"name": "Zealot's Rod", "slot": "weapon", "rar": 3, "desc": "Your Strikes have a {chance} chance to give your aura 1 Zeal.", "wtype": "mace", "mods": [], "fx": [], "rules": [{"on": "cast", "do": [["glow", 1]], "sel": "kind:basic", "ch": "$chance"}], "tok": {"chance": [2500, 0, "%"]}, "key": ""}, 
	"dc_hermits_maul": {"name": "Hermit's Maul", "slot": "weapon", "rar": 3, "desc": "With only one aura equipped, it gains Zeal {value} faster.", "wtype": "mace", "mods": [], "fx": [], "rules": [{"on": "sec", "do": [["glow", 1]], "if": ["fight", "h:auras:1"], "nth": 60000}], "tok": {"value": [5000, 0, "%"]}, "key": ""}, 
	"dc_gravebell": {"name": "Gravebell", "slot": "weapon", "rar": 3, "desc": "Every aura switch rings Doom Toll at your target (at most once every 10 s).", "wtype": "mace", "mods": [], "fx": [], "rules": [{"on": "aswitch", "do": [["cast", "wb_roar"]], "icd": 100000}], "tok": {}, "key": ""}, 
	"dc_ashmonger": {"name": "Ashmonger", "slot": "weapon", "rar": 3, "desc": "Ashfall lasts {value} longer and deals {more} more damage.", "wtype": "mace", "mods": [], "fx": [["amod", "ab:wb_ash", "zonedur", "$value"], ["amod", "ab:wb_ash", "dmg", "$more"]], "rules": [], "tok": {"value": [4000, 0, "%"], "more": [2500, 0, "%"]}, "key": ""}, 
	"dc_penitents_flail": {"name": "Penitent's Flail", "slot": "weapon", "rar": 3, "desc": "Flagellate deals {value} more damage, and with 5 Zeal its hits make enemies Bleed.", "wtype": "mace", "mods": [], "fx": [["amod", "ab:wb_claw", "dmg", "$value"]], "rules": [{"on": "hit", "do": [["st", "bleed", 1]], "sel": "ab:wb_claw", "if": ["h:glow:5"]}], "tok": {"value": [4000, 0, "%"]}, "key": ""}, 
	"dc_censerhead": {"name": "Censerhead", "slot": "weapon", "rar": 3, "desc": "Censer Swing and Whirling Censer set everything they hit Burning, and Burning deals {value} more damage.", "wtype": "mace", "mods": [], "fx": [["pot", "burn", "$value", 0, 0]], "rules": [{"on": "hit", "do": [["st", "burn", 1]], "sel": "ab:wb_swing"}, {"on": "hit", "do": [["st", "burn", 1]], "sel": "ab:wb_spiral"}], "tok": {"value": [2500, 0, "%"]}, "key": ""}, 
	"dc_doomsayer_hood": {"name": "Hood of the Doomsayer", "slot": "helm", "rar": 3, "desc": "Judgment lasts {value} longer.", "wtype": "", "mods": [], "fx": [["amod", "ab:wb_form", "buffdur", "$value"]], "rules": [], "tok": {"value": [4000, 0, "%"]}, "key": ""}, 
	"dc_branding_grips": {"name": "Branding Grips", "slot": "gloves", "rar": 3, "desc": "Brand of Sin recharges {cd} faster, and its eruption covers a {value} larger area.", "wtype": "", "mods": [], "fx": [["amod", "ab:wb_brand", "cd", "$cd"], ["amod", "ab:wb_brand", "splash", "$value"]], "rules": [], "tok": {"cd": [2500, 0, "%"], "value": [3000, 0, "%"]}, "key": ""}, 
	"dc_penitents_shroud": {"name": "Penitent's Shroud", "slot": "chest", "rar": 3, "desc": "While Penance burns, you take {value} less damage.", "wtype": "", "mods": [], "fx": [["cstat", "h:aura:blood", [["dr_bp", "$value"]]]], "rules": [], "tok": {"value": [1000, 0, "%"]}, "key": ""}, 
	"dc_ashwalkers": {"name": "Ashwalkers", "slot": "boots", "rar": 3, "desc": "Doom Leap leaves Cursed Ground where you land.", "wtype": "", "mods": [], "fx": [], "rules": [{"on": "cast", "do": [["cast", "wb_rift"]], "sel": "ab:wb_wing"}], "tok": {}, "key": ""}, 
	"dc_chain_girdle": {"name": "Girdle of Chains", "slot": "belt", "rar": 3, "desc": "Every aura switch casts Chains of Penance and pulls enemies to you (at most once every 15 s).", "wtype": "", "mods": [], "fx": [], "rules": [{"on": "aswitch", "do": [["cast", "wb_gale"]], "icd": 150000}], "tok": {}, "key": ""}, 
	"dc_doomsayer_torc": {"name": "Torc of the Last Toll", "slot": "necklace", "rar": 3, "desc": "Every aura switch gives you {value} more damage for 6 s, up to 3 times.", "wtype": "", "mods": [], "fx": [], "rules": [{"on": "aswitch", "do": [["buff", "dc_torc", 1]]}], "tok": {"value": [600, 0, "%"]}, "key": ""}, 
	"dc_doombringer": {"name": "Doombringer", "slot": "weapon", "rar": 4, "desc": "Every eighth Strike releases your active aura at half strength, and it keeps its Zeal.", "wtype": "mace", "mods": [], "fx": [], "rules": [{"on": "cast", "do": [["aura_echo", 5000]], "sel": "kind:basic", "nth": 80000}], "tok": {}, "key": ""}, 
	"dc_last_toll": {"name": "The Last Toll", "slot": "weapon", "rar": 4, "desc": "Final Verdict deals {value} more damage and rings Doom Toll at its target.", "wtype": "mace", "mods": [], "fx": [["amod", "ab:wb_cata", "dmg", "$value"]], "rules": [{"on": "cast", "do": [["cast", "wb_roar"]], "sel": "ab:wb_cata"}], "tok": {"value": [4000, 0, "%"]}, "key": ""}, 
	"dc_restless_mantle": {"name": "Restless Mantle", "slot": "shoulders", "rar": 4, "desc": "Your auras take turns every 8 s instead of every 12 s.", "wtype": "", "mods": [], "fx": [["key", "wb_quick"]], "rules": [], "tok": {}, "key": ""}, 
	"dc_hands_of_judgment": {"name": "Hands of Judgment", "slot": "gloves", "rar": 4, "desc": "Judgment recharges {cd} faster, and while it lasts your Powers deal {value} more damage.", "wtype": "", "mods": [], "fx": [["amod", "ab:wb_form", "cd", "$cd"], ["cstat", "h:buff:dragonform", [["strong_bp", "$value"]]]], "rules": [], "tok": {"cd": [3000, 0, "%"], "value": [3000, 0, "%"]}, "key": ""}, 
	"dc_cord_of_zeal": {"name": "Cord of Endless Zeal", "slot": "belt", "rar": 4, "desc": "Your aura holds up to 7 Zeal instead of 5.", "wtype": "", "mods": [], "fx": [["bmax", "glow", 2]], "rules": [], "tok": {}, "key": ""}, 
	"dc_judges_mask": {"name": "Mask of the Judge", "slot": "helm", "rar": 4, "desc": "While Judgment lasts, you take {value} less damage and heal {heal} of Max HP every second.", "wtype": "", "mods": [], "fx": [["cstat", "h:buff:dragonform", [["dr_bp", "$value"]]]], "rules": [{"on": "sec", "do": [["heal", 200]], "if": ["h:buff:dragonform"]}], "tok": {"value": [2000, 0, "%"], "heal": [200, 0, "%"]}, "key": ""}, 
	"dc_vigil_robe": {"name": "Robe of the Lone Vigil", "slot": "chest", "rar": 4, "desc": "With only one aura equipped, it pulses twice as often.", "wtype": "", "mods": [], "fx": [["key", "wb_twicepulse"]], "rules": [], "tok": {}, "key": ""}, 
	"dc_bleeding_seal": {"name": "Seal of Open Wounds", "slot": "ring", "rar": 4, "desc": "Your aura pulses deal {value} more damage to Bleeding enemies, and your Strikes have a {chance} chance to make them Bleed.", "wtype": "", "mods": [], "fx": [["key", "wb_bleedaura"]], "rules": [{"on": "hit", "do": [["st", "bleed", 1]], "sel": "kind:basic", "ch": "$chance"}], "tok": {"value": [2000, 0, "%"], "chance": [2000, 0, "%"]}, "key": ""}, 
}


const LEGEND_POOLS: = [{"min": 10, "cls": {"knight": [["weapon", 1000, [["emberwake", 10000]]], ["helm", 1000, [["lantern_helm", 10000]]], ["chest", 1000, [["mirrorplate", 10000]]], ["pants", 1000, [["wanderers_leggings", 10000]]], ["boots", 1000, [["trailblazers", 10000]]], ["belt", 1000, [["brewers_girdle", 10000]]], ["ring", 1000, [["loop_of_echoes", 10000]]], ["necklace", 1000, [["torc_of_embers", 10000]]], ["gloves", 1000, [["gauntlets_of_attrition", 10000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 10000]]]], "ranger": [["weapon", 1000, [["widowstring", 10000]]], ["helm", 1000, [["lantern_helm", 10000]]], ["chest", 1000, [["mirrorplate", 10000]]], ["pants", 1000, [["wanderers_leggings", 10000]]], ["boots", 1000, [["trailblazers", 10000]]], ["belt", 1000, [["brewers_girdle", 10000]]], ["ring", 1000, [["loop_of_echoes", 10000]]], ["necklace", 1000, [["torc_of_embers", 10000]]], ["gloves", 1000, [["gauntlets_of_attrition", 10000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 10000]]]], "mage": [["weapon", 1000, [["prism_of_seasons", 10000]]], ["helm", 1000, [["lantern_helm", 10000]]], ["chest", 1000, [["mirrorplate", 10000]]], ["pants", 1000, [["wanderers_leggings", 10000]]], ["boots", 1000, [["trailblazers", 10000]]], ["belt", 1000, [["brewers_girdle", 10000]]], ["ring", 1000, [["loop_of_echoes", 10000]]], ["necklace", 1000, [["torc_of_embers", 10000]]], ["gloves", 1000, [["gauntlets_of_attrition", 10000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 10000]]]], "assassin": [["weapon", 1000, [["whisperfang", 10000]]], ["helm", 1000, [["lantern_helm", 10000]]], ["chest", 1000, [["mirrorplate", 10000]]], ["pants", 1000, [["wanderers_leggings", 10000]]], ["boots", 1000, [["trailblazers", 10000]]], ["belt", 1000, [["brewers_girdle", 10000]]], ["ring", 1000, [["loop_of_echoes", 10000]]], ["necklace", 1000, [["torc_of_embers", 10000]]], ["gloves", 1000, [["gauntlets_of_attrition", 10000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 10000]]]], "monk": [["weapon", 1000, [["stonefist_wraps", 10000]]], ["helm", 1000, [["lantern_helm", 10000]]], ["chest", 1000, [["mirrorplate", 10000]]], ["pants", 1000, [["wanderers_leggings", 10000]]], ["boots", 1000, [["trailblazers", 10000]]], ["belt", 1000, [["brewers_girdle", 10000]]], ["ring", 1000, [["loop_of_echoes", 10000]]], ["necklace", 1000, [["torc_of_embers", 10000]]], ["gloves", 1000, [["gauntlets_of_attrition", 10000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 10000]]]], "elementalist": [["weapon", 1000, [["el_cinderwand", 10000]]], ["helm", 1000, [["lantern_helm", 10000]]], ["chest", 1000, [["mirrorplate", 10000]]], ["pants", 1000, [["wanderers_leggings", 10000]]], ["boots", 1000, [["trailblazers", 10000]]], ["belt", 1000, [["brewers_girdle", 10000]]], ["ring", 1000, [["loop_of_echoes", 10000]]], ["necklace", 1000, [["torc_of_embers", 10000]]], ["gloves", 1000, [["gauntlets_of_attrition", 10000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 10000]]]], "doomcaller": [["weapon", 1000, [["dc_tollbreaker", 10000]]], ["helm", 1000, [["lantern_helm", 10000]]], ["chest", 1000, [["mirrorplate", 10000]]], ["pants", 1000, [["wanderers_leggings", 10000]]], ["boots", 1000, [["trailblazers", 10000]]], ["belt", 1000, [["brewers_girdle", 10000]]], ["ring", 1000, [["loop_of_echoes", 10000]]], ["necklace", 1000, [["torc_of_embers", 10000]]], ["gloves", 1000, [["gauntlets_of_attrition", 10000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 10000]]]]}}, {"min": 20, "cls": {"knight": [["weapon", 1000, [["emberwake", 5000], ["ironbriar", 5000]]], ["helm", 1000, [["lantern_helm", 3333], ["warcallers_crest", 3333], ["crown_of_the_vigil", 3333]]], ["chest", 1000, [["mirrorplate", 3333], ["aegisplate", 3333], ["bramblehide", 3333]]], ["pants", 1000, [["wanderers_leggings", 5000], ["striders_greaves", 5000]]], ["boots", 1000, [["trailblazers", 5000], ["windrunners", 5000]]], ["belt", 1000, [["brewers_girdle", 5000], ["apothecarys_belt", 5000]]], ["ring", 1000, [["loop_of_echoes", 3333], ["duelists_signet", 3333], ["ring_of_first_blood", 3333]]], ["necklace", 1000, [["torc_of_embers", 5000], ["amulet_of_the_vanguard", 5000]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["grips_of_the_avalanche", 3333], ["grips_of_frenzy", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 5000], ["stormguard_pauldrons", 5000]]]], "ranger": [["weapon", 1000, [["widowstring", 5000], ["quillstorm", 5000]]], ["helm", 1000, [["lantern_helm", 3333], ["hood_of_the_long_watch", 3333], ["crown_of_the_vigil", 3333]]], ["chest", 1000, [["mirrorplate", 5000], ["bramblehide", 5000]]], ["pants", 1000, [["wanderers_leggings", 3333], ["trappers_leggings", 3333], ["striders_greaves", 3333]]], ["boots", 1000, [["trailblazers", 5000], ["windrunners", 5000]]], ["belt", 1000, [["brewers_girdle", 5000], ["apothecarys_belt", 5000]]], ["ring", 1000, [["loop_of_echoes", 3333], ["duelists_signet", 3333], ["ring_of_first_blood", 3333]]], ["necklace", 1000, [["torc_of_embers", 5000], ["amulet_of_the_vanguard", 5000]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["fletchers_fingerguards", 3333], ["grips_of_frenzy", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 5000], ["stormguard_pauldrons", 5000]]]], "mage": [["weapon", 1000, [["prism_of_seasons", 5000], ["emberglass", 5000]]], ["helm", 1000, [["lantern_helm", 3333], ["crown_of_three_storms", 3333], ["crown_of_the_vigil", 3333]]], ["chest", 1000, [["mirrorplate", 5000], ["bramblehide", 5000]]], ["pants", 1000, [["wanderers_leggings", 3333], ["frostweave_leggings", 3333], ["striders_greaves", 3333]]], ["boots", 1000, [["trailblazers", 5000], ["windrunners", 5000]]], ["belt", 1000, [["brewers_girdle", 5000], ["apothecarys_belt", 5000]]], ["ring", 1000, [["loop_of_echoes", 3333], ["duelists_signet", 3333], ["ring_of_first_blood", 3333]]], ["necklace", 1000, [["torc_of_embers", 5000], ["amulet_of_the_vanguard", 5000]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["ashen_handwraps", 3333], ["grips_of_frenzy", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 5000], ["stormguard_pauldrons", 5000]]]], "assassin": [["weapon", 1000, [["whisperfang", 5000], ["mercys_edge", 5000]]], ["helm", 1000, [["lantern_helm", 3333], ["veilwalkers_cowl", 3333], ["crown_of_the_vigil", 3333]]], ["chest", 1000, [["mirrorplate", 5000], ["bramblehide", 5000]]], ["pants", 1000, [["wanderers_leggings", 3333], ["bladedancers_leggings", 3333], ["striders_greaves", 3333]]], ["boots", 1000, [["trailblazers", 5000], ["windrunners", 5000]]], ["belt", 1000, [["brewers_girdle", 5000], ["apothecarys_belt", 5000]]], ["ring", 1000, [["loop_of_echoes", 3333], ["duelists_signet", 3333], ["ring_of_first_blood", 3333]]], ["necklace", 1000, [["torc_of_embers", 5000], ["amulet_of_the_vanguard", 5000]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["cutpurse_gloves", 3333], ["grips_of_frenzy", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 5000], ["stormguard_pauldrons", 5000]]]], "monk": [["weapon", 1000, [["stonefist_wraps", 5000], ["tigers_claw", 5000]]], ["helm", 1000, [["lantern_helm", 3333], ["crown_of_the_vigil", 3333], ["topknot_of_stillness", 3333]]], ["chest", 1000, [["mirrorplate", 5000], ["bramblehide", 5000]]], ["pants", 1000, [["wanderers_leggings", 5000], ["striders_greaves", 5000]]], ["boots", 1000, [["trailblazers", 5000], ["windrunners", 5000]]], ["belt", 1000, [["brewers_girdle", 5000], ["apothecarys_belt", 5000]]], ["ring", 1000, [["loop_of_echoes", 3333], ["duelists_signet", 3333], ["ring_of_first_blood", 3333]]], ["necklace", 1000, [["torc_of_embers", 5000], ["amulet_of_the_vanguard", 5000]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["grips_of_frenzy", 3333], ["wrapped_fists", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 5000], ["stormguard_pauldrons", 5000]]]], "elementalist": [["weapon", 1000, [["el_cinderwand", 5000], ["el_stormroot", 5000]]], ["helm", 1000, [["lantern_helm", 3333], ["crown_of_the_vigil", 3333], ["el_circlet", 3333]]], ["chest", 1000, [["mirrorplate", 5000], ["bramblehide", 5000]]], ["pants", 1000, [["wanderers_leggings", 5000], ["striders_greaves", 5000]]], ["boots", 1000, [["trailblazers", 5000], ["windrunners", 5000]]], ["belt", 1000, [["brewers_girdle", 5000], ["apothecarys_belt", 5000]]], ["ring", 1000, [["loop_of_echoes", 3333], ["duelists_signet", 3333], ["ring_of_first_blood", 3333]]], ["necklace", 1000, [["torc_of_embers", 5000], ["amulet_of_the_vanguard", 5000]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["grips_of_frenzy", 3333], ["el_gloves", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 5000], ["stormguard_pauldrons", 5000]]]], "doomcaller": [["weapon", 1000, [["dc_tollbreaker", 5000], ["dc_zealots_rod", 5000]]], ["helm", 1000, [["lantern_helm", 3333], ["crown_of_the_vigil", 3333], ["dc_doomsayer_hood", 3333]]], ["chest", 1000, [["mirrorplate", 5000], ["bramblehide", 5000]]], ["pants", 1000, [["wanderers_leggings", 5000], ["striders_greaves", 5000]]], ["boots", 1000, [["trailblazers", 5000], ["windrunners", 5000]]], ["belt", 1000, [["brewers_girdle", 5000], ["apothecarys_belt", 5000]]], ["ring", 1000, [["loop_of_echoes", 3333], ["duelists_signet", 3333], ["ring_of_first_blood", 3333]]], ["necklace", 1000, [["torc_of_embers", 5000], ["amulet_of_the_vanguard", 5000]]], ["gloves", 1000, [["gauntlets_of_attrition", 5000], ["grips_of_frenzy", 5000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 5000], ["stormguard_pauldrons", 5000]]]]}}, {"min": 30, "cls": {"knight": [["weapon", 1000, [["emberwake", 3333], ["oathkeeper", 3333], ["ironbriar", 3333]]], ["helm", 1000, [["lantern_helm", 3333], ["warcallers_crest", 3333], ["crown_of_the_vigil", 3333]]], ["chest", 1000, [["mirrorplate", 2500], ["aegisplate", 2500], ["heartstone_cuirass", 2500], ["bramblehide", 2500]]], ["pants", 1000, [["wanderers_leggings", 3333], ["legwraps_of_the_tide", 3333], ["striders_greaves", 3333]]], ["boots", 1000, [["trailblazers", 3333], ["skirmishers_treads", 3333], ["windrunners", 3333]]], ["belt", 1000, [["brewers_girdle", 3333], ["belt_of_second_winds", 3333], ["apothecarys_belt", 3333]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2500], ["choker_of_the_surge", 2500], ["amulet_of_the_vanguard", 2500], ["talisman_of_wounds", 2500]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["grips_of_the_avalanche", 3333], ["grips_of_frenzy", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2500], ["mantle_of_afterglow", 2500], ["chainwardens_mantle", 2500], ["stormguard_pauldrons", 2500]]]], "ranger": [["weapon", 1000, [["widowstring", 3333], ["stormreach", 3333], ["quillstorm", 3333]]], ["helm", 1000, [["lantern_helm", 3333], ["hood_of_the_long_watch", 3333], ["crown_of_the_vigil", 3333]]], ["chest", 1000, [["mirrorplate", 3333], ["heartstone_cuirass", 3333], ["bramblehide", 3333]]], ["pants", 1000, [["wanderers_leggings", 2500], ["legwraps_of_the_tide", 2500], ["trappers_leggings", 2500], ["striders_greaves", 2500]]], ["boots", 1000, [["trailblazers", 3333], ["skirmishers_treads", 3333], ["windrunners", 3333]]], ["belt", 1000, [["brewers_girdle", 3333], ["belt_of_second_winds", 3333], ["apothecarys_belt", 3333]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2500], ["choker_of_the_surge", 2500], ["amulet_of_the_vanguard", 2500], ["talisman_of_wounds", 2500]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["fletchers_fingerguards", 3333], ["grips_of_frenzy", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2500], ["mantle_of_afterglow", 2500], ["falconers_mantle", 2500], ["stormguard_pauldrons", 2500]]]], "mage": [["weapon", 1000, [["prism_of_seasons", 3333], ["cinderbloom", 3333], ["emberglass", 3333]]], ["helm", 1000, [["lantern_helm", 3333], ["crown_of_three_storms", 3333], ["crown_of_the_vigil", 3333]]], ["chest", 1000, [["mirrorplate", 3333], ["heartstone_cuirass", 3333], ["bramblehide", 3333]]], ["pants", 1000, [["wanderers_leggings", 2500], ["legwraps_of_the_tide", 2500], ["frostweave_leggings", 2500], ["striders_greaves", 2500]]], ["boots", 1000, [["trailblazers", 2500], ["skirmishers_treads", 2500], ["blinkstep_slippers", 2500], ["windrunners", 2500]]], ["belt", 1000, [["brewers_girdle", 3333], ["belt_of_second_winds", 3333], ["apothecarys_belt", 3333]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2500], ["choker_of_the_surge", 2500], ["amulet_of_the_vanguard", 2500], ["talisman_of_wounds", 2500]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["ashen_handwraps", 3333], ["grips_of_frenzy", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 3333], ["mantle_of_afterglow", 3333], ["stormguard_pauldrons", 3333]]]], "assassin": [["weapon", 1000, [["whisperfang", 3333], ["last_word", 3333], ["mercys_edge", 3333]]], ["helm", 1000, [["lantern_helm", 3333], ["veilwalkers_cowl", 3333], ["crown_of_the_vigil", 3333]]], ["chest", 1000, [["mirrorplate", 3333], ["heartstone_cuirass", 3333], ["bramblehide", 3333]]], ["pants", 1000, [["wanderers_leggings", 2500], ["legwraps_of_the_tide", 2500], ["bladedancers_leggings", 2500], ["striders_greaves", 2500]]], ["boots", 1000, [["trailblazers", 2500], ["skirmishers_treads", 2500], ["shadowstriders", 2500], ["windrunners", 2500]]], ["belt", 1000, [["brewers_girdle", 3333], ["belt_of_second_winds", 3333], ["apothecarys_belt", 3333]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2500], ["choker_of_the_surge", 2500], ["amulet_of_the_vanguard", 2500], ["talisman_of_wounds", 2500]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["cutpurse_gloves", 3333], ["grips_of_frenzy", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 3333], ["mantle_of_afterglow", 3333], ["stormguard_pauldrons", 3333]]]], "monk": [["weapon", 1000, [["stonefist_wraps", 3333], ["tigers_claw", 3333], ["iron_lotus", 3333]]], ["helm", 1000, [["lantern_helm", 3333], ["crown_of_the_vigil", 3333], ["topknot_of_stillness", 3333]]], ["chest", 1000, [["mirrorplate", 3333], ["heartstone_cuirass", 3333], ["bramblehide", 3333]]], ["pants", 1000, [["wanderers_leggings", 3333], ["legwraps_of_the_tide", 3333], ["striders_greaves", 3333]]], ["boots", 1000, [["trailblazers", 2500], ["skirmishers_treads", 2500], ["windrunners", 2500], ["cloudstep_sandals", 2500]]], ["belt", 1000, [["brewers_girdle", 3333], ["belt_of_second_winds", 3333], ["apothecarys_belt", 3333]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2500], ["choker_of_the_surge", 2500], ["amulet_of_the_vanguard", 2500], ["talisman_of_wounds", 2500]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["grips_of_frenzy", 3333], ["wrapped_fists", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 3333], ["mantle_of_afterglow", 3333], ["stormguard_pauldrons", 3333]]]], "elementalist": [["weapon", 1000, [["el_cinderwand", 3333], ["el_stormroot", 3333], ["el_twinflame", 3333]]], ["helm", 1000, [["lantern_helm", 3333], ["crown_of_the_vigil", 3333], ["el_circlet", 3333]]], ["chest", 1000, [["mirrorplate", 3333], ["heartstone_cuirass", 3333], ["bramblehide", 3333]]], ["pants", 1000, [["wanderers_leggings", 3333], ["legwraps_of_the_tide", 3333], ["striders_greaves", 3333]]], ["boots", 1000, [["trailblazers", 2500], ["skirmishers_treads", 2500], ["windrunners", 2500], ["el_boots", 2500]]], ["belt", 1000, [["brewers_girdle", 3333], ["belt_of_second_winds", 3333], ["apothecarys_belt", 3333]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2500], ["choker_of_the_surge", 2500], ["amulet_of_the_vanguard", 2500], ["talisman_of_wounds", 2500]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["grips_of_frenzy", 3333], ["el_gloves", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 3333], ["mantle_of_afterglow", 3333], ["stormguard_pauldrons", 3333]]]], "doomcaller": [["weapon", 1000, [["dc_tollbreaker", 3333], ["dc_zealots_rod", 3333], ["dc_hermits_maul", 3333]]], ["helm", 1000, [["lantern_helm", 3333], ["crown_of_the_vigil", 3333], ["dc_doomsayer_hood", 3333]]], ["chest", 1000, [["mirrorplate", 2500], ["heartstone_cuirass", 2500], ["bramblehide", 2500], ["dc_penitents_shroud", 2500]]], ["pants", 1000, [["wanderers_leggings", 3333], ["legwraps_of_the_tide", 3333], ["striders_greaves", 3333]]], ["boots", 1000, [["trailblazers", 3333], ["skirmishers_treads", 3333], ["windrunners", 3333]]], ["belt", 1000, [["brewers_girdle", 3333], ["belt_of_second_winds", 3333], ["apothecarys_belt", 3333]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2500], ["choker_of_the_surge", 2500], ["amulet_of_the_vanguard", 2500], ["talisman_of_wounds", 2500]]], ["gloves", 1000, [["gauntlets_of_attrition", 3333], ["grips_of_frenzy", 3333], ["dc_branding_grips", 3333]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 3333], ["mantle_of_afterglow", 3333], ["stormguard_pauldrons", 3333]]]]}}, {"min": 35, "cls": {"knight": [["weapon", 1000, [["emberwake", 3333], ["oathkeeper", 3333], ["ironbriar", 3333]]], ["helm", 1000, [["lantern_helm", 2500], ["warcallers_crest", 2500], ["skullcap_of_hunger", 2500], ["crown_of_the_vigil", 2500]]], ["chest", 1000, [["mirrorplate", 2000], ["aegisplate", 2000], ["heartstone_cuirass", 2000], ["bramblehide", 2000], ["wardens_plate", 2000]]], ["pants", 1000, [["wanderers_leggings", 2000], ["legwraps_of_the_tide", 2000], ["greaves_of_the_gyre", 2000], ["striders_greaves", 2000], ["bloodletters_breeches", 2000]]], ["boots", 1000, [["trailblazers", 2500], ["skirmishers_treads", 2500], ["windrunners", 2500], ["fleetfoot_boots", 2500]]], ["belt", 1000, [["brewers_girdle", 2500], ["belt_of_second_winds", 2500], ["apothecarys_belt", 2500], ["sash_of_the_last_drop", 2500]]], ["ring", 1000, [["loop_of_echoes", 1666], ["duelists_signet", 1666], ["hollow_band", 1666], ["bloodknot", 1666], ["ring_of_first_blood", 1666], ["cullers_band", 1666]]], ["necklace", 1000, [["torc_of_embers", 1666], ["choker_of_the_surge", 1666], ["banner_chain", 1666], ["amulet_of_the_vanguard", 1666], ["talisman_of_wounds", 1666], ["lens_of_the_marksman", 1666]]], ["gloves", 1000, [["gauntlets_of_attrition", 2500], ["grips_of_the_avalanche", 2500], ["grips_of_frenzy", 2500], ["echoing_gauntlets", 2500]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2000], ["mantle_of_afterglow", 2000], ["chainwardens_mantle", 2000], ["stormguard_pauldrons", 2000], ["spaulders_of_wrath", 2000]]]], "ranger": [["weapon", 1000, [["widowstring", 3333], ["stormreach", 3333], ["quillstorm", 3333]]], ["helm", 1000, [["lantern_helm", 2500], ["hood_of_the_long_watch", 2500], ["skullcap_of_hunger", 2500], ["crown_of_the_vigil", 2500]]], ["chest", 1000, [["mirrorplate", 2000], ["heartstone_cuirass", 2000], ["quiverback_jerkin", 2000], ["bramblehide", 2000], ["wardens_plate", 2000]]], ["pants", 1000, [["wanderers_leggings", 2000], ["legwraps_of_the_tide", 2000], ["trappers_leggings", 2000], ["striders_greaves", 2000], ["bloodletters_breeches", 2000]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["vaulters_boots", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000]]], ["belt", 1000, [["brewers_girdle", 2500], ["belt_of_second_winds", 2500], ["apothecarys_belt", 2500], ["sash_of_the_last_drop", 2500]]], ["ring", 1000, [["loop_of_echoes", 1666], ["duelists_signet", 1666], ["hollow_band", 1666], ["hawkeye_loop", 1666], ["ring_of_first_blood", 1666], ["cullers_band", 1666]]], ["necklace", 1000, [["torc_of_embers", 2000], ["choker_of_the_surge", 2000], ["amulet_of_the_vanguard", 2000], ["talisman_of_wounds", 2000], ["lens_of_the_marksman", 2000]]], ["gloves", 1000, [["gauntlets_of_attrition", 2500], ["fletchers_fingerguards", 2500], ["grips_of_frenzy", 2500], ["echoing_gauntlets", 2500]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2000], ["mantle_of_afterglow", 2000], ["falconers_mantle", 2000], ["stormguard_pauldrons", 2000], ["spaulders_of_wrath", 2000]]]], "mage": [["weapon", 1000, [["prism_of_seasons", 3333], ["cinderbloom", 3333], ["emberglass", 3333]]], ["helm", 1000, [["lantern_helm", 2500], ["crown_of_three_storms", 2500], ["skullcap_of_hunger", 2500], ["crown_of_the_vigil", 2500]]], ["chest", 1000, [["mirrorplate", 2000], ["heartstone_cuirass", 2000], ["stormcoat", 2000], ["bramblehide", 2000], ["wardens_plate", 2000]]], ["pants", 1000, [["wanderers_leggings", 2000], ["legwraps_of_the_tide", 2000], ["frostweave_leggings", 2000], ["striders_greaves", 2000], ["bloodletters_breeches", 2000]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["blinkstep_slippers", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000]]], ["belt", 1000, [["brewers_girdle", 2000], ["belt_of_second_winds", 2000], ["sash_of_the_stormcell", 2000], ["apothecarys_belt", 2000], ["sash_of_the_last_drop", 2000]]], ["ring", 1000, [["loop_of_echoes", 1666], ["duelists_signet", 1666], ["hollow_band", 1666], ["trinity_seal", 1666], ["ring_of_first_blood", 1666], ["cullers_band", 1666]]], ["necklace", 1000, [["torc_of_embers", 2000], ["choker_of_the_surge", 2000], ["amulet_of_the_vanguard", 2000], ["talisman_of_wounds", 2000], ["lens_of_the_marksman", 2000]]], ["gloves", 1000, [["gauntlets_of_attrition", 2500], ["ashen_handwraps", 2500], ["grips_of_frenzy", 2500], ["echoing_gauntlets", 2500]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2500], ["mantle_of_afterglow", 2500], ["stormguard_pauldrons", 2500], ["spaulders_of_wrath", 2500]]]], "assassin": [["weapon", 1000, [["whisperfang", 3333], ["last_word", 3333], ["mercys_edge", 3333]]], ["helm", 1000, [["lantern_helm", 2500], ["veilwalkers_cowl", 2500], ["skullcap_of_hunger", 2500], ["crown_of_the_vigil", 2500]]], ["chest", 1000, [["mirrorplate", 2000], ["heartstone_cuirass", 2000], ["nightsilk_wrap", 2000], ["bramblehide", 2000], ["wardens_plate", 2000]]], ["pants", 1000, [["wanderers_leggings", 2000], ["legwraps_of_the_tide", 2000], ["bladedancers_leggings", 2000], ["striders_greaves", 2000], ["bloodletters_breeches", 2000]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["shadowstriders", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000]]], ["belt", 1000, [["brewers_girdle", 2000], ["belt_of_second_winds", 2000], ["venomers_sash", 2000], ["apothecarys_belt", 2000], ["sash_of_the_last_drop", 2000]]], ["ring", 1000, [["loop_of_echoes", 1666], ["duelists_signet", 1666], ["hollow_band", 1666], ["coilfang_ring", 1666], ["ring_of_first_blood", 1666], ["cullers_band", 1666]]], ["necklace", 1000, [["torc_of_embers", 2000], ["choker_of_the_surge", 2000], ["amulet_of_the_vanguard", 2000], ["talisman_of_wounds", 2000], ["lens_of_the_marksman", 2000]]], ["gloves", 1000, [["gauntlets_of_attrition", 2500], ["cutpurse_gloves", 2500], ["grips_of_frenzy", 2500], ["echoing_gauntlets", 2500]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2500], ["mantle_of_afterglow", 2500], ["stormguard_pauldrons", 2500], ["spaulders_of_wrath", 2500]]]], "monk": [["weapon", 1000, [["stonefist_wraps", 2500], ["tigers_claw", 2500], ["iron_lotus", 2500], ["quarry_breakers", 2500]]], ["helm", 1000, [["lantern_helm", 2500], ["skullcap_of_hunger", 2500], ["crown_of_the_vigil", 2500], ["topknot_of_stillness", 2500]]], ["chest", 1000, [["mirrorplate", 2000], ["heartstone_cuirass", 2000], ["bramblehide", 2000], ["wardens_plate", 2000], ["saffron_robe", 2000]]], ["pants", 1000, [["wanderers_leggings", 2500], ["legwraps_of_the_tide", 2500], ["striders_greaves", 2500], ["bloodletters_breeches", 2500]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000], ["cloudstep_sandals", 2000]]], ["belt", 1000, [["brewers_girdle", 2000], ["belt_of_second_winds", 2000], ["apothecarys_belt", 2000], ["sash_of_the_last_drop", 2000], ["sash_of_seven_points", 2000]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2000], ["choker_of_the_surge", 2000], ["amulet_of_the_vanguard", 2000], ["talisman_of_wounds", 2000], ["lens_of_the_marksman", 2000]]], ["gloves", 1000, [["gauntlets_of_attrition", 2500], ["grips_of_frenzy", 2500], ["echoing_gauntlets", 2500], ["wrapped_fists", 2500]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2500], ["mantle_of_afterglow", 2500], ["stormguard_pauldrons", 2500], ["spaulders_of_wrath", 2500]]]], "elementalist": [["weapon", 1000, [["el_cinderwand", 2500], ["el_stormroot", 2500], ["el_twinflame", 2500], ["el_magmacore", 2500]]], ["helm", 1000, [["lantern_helm", 2500], ["skullcap_of_hunger", 2500], ["crown_of_the_vigil", 2500], ["el_circlet", 2500]]], ["chest", 1000, [["mirrorplate", 2000], ["heartstone_cuirass", 2000], ["bramblehide", 2000], ["wardens_plate", 2000], ["el_robe", 2000]]], ["pants", 1000, [["wanderers_leggings", 2500], ["legwraps_of_the_tide", 2500], ["striders_greaves", 2500], ["bloodletters_breeches", 2500]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000], ["el_boots", 2000]]], ["belt", 1000, [["brewers_girdle", 2000], ["belt_of_second_winds", 2000], ["apothecarys_belt", 2000], ["sash_of_the_last_drop", 2000], ["el_belt", 2000]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2000], ["choker_of_the_surge", 2000], ["amulet_of_the_vanguard", 2000], ["talisman_of_wounds", 2000], ["lens_of_the_marksman", 2000]]], ["gloves", 1000, [["gauntlets_of_attrition", 2500], ["grips_of_frenzy", 2500], ["echoing_gauntlets", 2500], ["el_gloves", 2500]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2500], ["mantle_of_afterglow", 2500], ["stormguard_pauldrons", 2500], ["spaulders_of_wrath", 2500]]]], "doomcaller": [["weapon", 1000, [["dc_tollbreaker", 3333], ["dc_zealots_rod", 3333], ["dc_hermits_maul", 3333]]], ["helm", 1000, [["lantern_helm", 2500], ["skullcap_of_hunger", 2500], ["crown_of_the_vigil", 2500], ["dc_doomsayer_hood", 2500]]], ["chest", 1000, [["mirrorplate", 2000], ["heartstone_cuirass", 2000], ["bramblehide", 2000], ["wardens_plate", 2000], ["dc_penitents_shroud", 2000]]], ["pants", 1000, [["wanderers_leggings", 2500], ["legwraps_of_the_tide", 2500], ["striders_greaves", 2500], ["bloodletters_breeches", 2500]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000], ["dc_ashwalkers", 2000]]], ["belt", 1000, [["brewers_girdle", 2500], ["belt_of_second_winds", 2500], ["apothecarys_belt", 2500], ["sash_of_the_last_drop", 2500]]], ["ring", 1000, [["loop_of_echoes", 2000], ["duelists_signet", 2000], ["hollow_band", 2000], ["ring_of_first_blood", 2000], ["cullers_band", 2000]]], ["necklace", 1000, [["torc_of_embers", 2000], ["choker_of_the_surge", 2000], ["amulet_of_the_vanguard", 2000], ["talisman_of_wounds", 2000], ["lens_of_the_marksman", 2000]]], ["gloves", 1000, [["gauntlets_of_attrition", 2500], ["grips_of_frenzy", 2500], ["echoing_gauntlets", 2500], ["dc_branding_grips", 2500]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2500], ["mantle_of_afterglow", 2500], ["stormguard_pauldrons", 2500], ["spaulders_of_wrath", 2500]]]]}}, {"min": 45, "cls": {"knight": [["weapon", 1000, [["emberwake", 2500], ["oathkeeper", 2500], ["gravemaul", 2500], ["ironbriar", 2500]]], ["helm", 1000, [["lantern_helm", 2000], ["warcallers_crest", 2000], ["skullcap_of_hunger", 2000], ["crown_of_the_vigil", 2000], ["stormwatch_helm", 2000]]], ["chest", 1000, [["mirrorplate", 1666], ["aegisplate", 1666], ["heartstone_cuirass", 1666], ["bramblehide", 1666], ["wardens_plate", 1666], ["battlescarred_harness", 1666]]], ["pants", 1000, [["wanderers_leggings", 1428], ["legwraps_of_the_tide", 1428], ["greaves_of_momentum", 1428], ["greaves_of_the_gyre", 1428], ["striders_greaves", 1428], ["bloodletters_breeches", 1428], ["greaves_of_the_bulwark", 1428]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["quakestompers", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000]]], ["belt", 1000, [["brewers_girdle", 1666], ["belt_of_second_winds", 1666], ["coil_of_the_leviathan", 1666], ["apothecarys_belt", 1666], ["sash_of_the_last_drop", 1666], ["quartermasters_belt", 1666]]], ["ring", 1000, [["loop_of_echoes", 1250], ["duelists_signet", 1250], ["hollow_band", 1250], ["bloodknot", 1250], ["ring_of_the_last_oath", 1250], ["ring_of_first_blood", 1250], ["cullers_band", 1250], ["signet_of_storms", 1250]]], ["necklace", 1000, [["torc_of_embers", 1250], ["choker_of_the_surge", 1250], ["banner_chain", 1250], ["stillwater_pendant", 1250], ["brawlers_chain", 1250], ["amulet_of_the_vanguard", 1250], ["talisman_of_wounds", 1250], ["lens_of_the_marksman", 1250]]], ["gloves", 1000, [["gauntlets_of_attrition", 1666], ["grips_of_the_avalanche", 1666], ["executioners_mitts", 1666], ["kindlers_grasp", 1666], ["grips_of_frenzy", 1666], ["echoing_gauntlets", 1666]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1666], ["mantle_of_afterglow", 1666], ["yoke_of_the_colossus", 1666], ["chainwardens_mantle", 1666], ["stormguard_pauldrons", 1666], ["spaulders_of_wrath", 1666]]]], "ranger": [["weapon", 1000, [["widowstring", 2500], ["stormreach", 2500], ["greenfang", 2500], ["quillstorm", 2500]]], ["helm", 1000, [["lantern_helm", 2000], ["hood_of_the_long_watch", 2000], ["skullcap_of_hunger", 2000], ["crown_of_the_vigil", 2000], ["stormwatch_helm", 2000]]], ["chest", 1000, [["mirrorplate", 1428], ["heartstone_cuirass", 1428], ["quiverback_jerkin", 1428], ["strawmans_coat", 1428], ["bramblehide", 1428], ["wardens_plate", 1428], ["battlescarred_harness", 1428]]], ["pants", 1000, [["wanderers_leggings", 1428], ["legwraps_of_the_tide", 1428], ["greaves_of_momentum", 1428], ["trappers_leggings", 1428], ["striders_greaves", 1428], ["bloodletters_breeches", 1428], ["greaves_of_the_bulwark", 1428]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["vaulters_boots", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000]]], ["belt", 1000, [["brewers_girdle", 1428], ["belt_of_second_winds", 1428], ["coil_of_the_leviathan", 1428], ["rainmakers_sash", 1428], ["apothecarys_belt", 1428], ["sash_of_the_last_drop", 1428], ["quartermasters_belt", 1428]]], ["ring", 1000, [["loop_of_echoes", 1428], ["duelists_signet", 1428], ["hollow_band", 1428], ["hawkeye_loop", 1428], ["ring_of_first_blood", 1428], ["cullers_band", 1428], ["signet_of_storms", 1428]]], ["necklace", 1000, [["torc_of_embers", 1428], ["choker_of_the_surge", 1428], ["stillwater_pendant", 1428], ["brawlers_chain", 1428], ["amulet_of_the_vanguard", 1428], ["talisman_of_wounds", 1428], ["lens_of_the_marksman", 1428]]], ["gloves", 1000, [["gauntlets_of_attrition", 2000], ["fletchers_fingerguards", 2000], ["executioners_mitts", 2000], ["grips_of_frenzy", 2000], ["echoing_gauntlets", 2000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1666], ["mantle_of_afterglow", 1666], ["yoke_of_the_colossus", 1666], ["falconers_mantle", 1666], ["stormguard_pauldrons", 1666], ["spaulders_of_wrath", 1666]]]], "mage": [["weapon", 1000, [["prism_of_seasons", 2500], ["cinderbloom", 2500], ["winterglass", 2500], ["emberglass", 2500]]], ["helm", 1000, [["lantern_helm", 2000], ["crown_of_three_storms", 2000], ["skullcap_of_hunger", 2000], ["crown_of_the_vigil", 2000], ["stormwatch_helm", 2000]]], ["chest", 1000, [["mirrorplate", 1666], ["heartstone_cuirass", 1666], ["stormcoat", 1666], ["bramblehide", 1666], ["wardens_plate", 1666], ["battlescarred_harness", 1666]]], ["pants", 1000, [["wanderers_leggings", 1428], ["legwraps_of_the_tide", 1428], ["greaves_of_momentum", 1428], ["frostweave_leggings", 1428], ["striders_greaves", 1428], ["bloodletters_breeches", 1428], ["greaves_of_the_bulwark", 1428]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["blinkstep_slippers", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000]]], ["belt", 1000, [["brewers_girdle", 1428], ["belt_of_second_winds", 1428], ["coil_of_the_leviathan", 1428], ["sash_of_the_stormcell", 1428], ["apothecarys_belt", 1428], ["sash_of_the_last_drop", 1428], ["quartermasters_belt", 1428]]], ["ring", 1000, [["loop_of_echoes", 1428], ["duelists_signet", 1428], ["hollow_band", 1428], ["trinity_seal", 1428], ["ring_of_first_blood", 1428], ["cullers_band", 1428], ["signet_of_storms", 1428]]], ["necklace", 1000, [["torc_of_embers", 1250], ["choker_of_the_surge", 1250], ["stillwater_pendant", 1250], ["brawlers_chain", 1250], ["locket_of_the_long_winter", 1250], ["amulet_of_the_vanguard", 1250], ["talisman_of_wounds", 1250], ["lens_of_the_marksman", 1250]]], ["gloves", 1000, [["gauntlets_of_attrition", 1666], ["ashen_handwraps", 1666], ["executioners_mitts", 1666], ["skybreakers_reach", 1666], ["grips_of_frenzy", 1666], ["echoing_gauntlets", 1666]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1666], ["mantle_of_afterglow", 1666], ["yoke_of_the_colossus", 1666], ["icebound_mantle", 1666], ["stormguard_pauldrons", 1666], ["spaulders_of_wrath", 1666]]]], "assassin": [["weapon", 1000, [["whisperfang", 2500], ["last_word", 2500], ["marrowsaw", 2500], ["mercys_edge", 2500]]], ["helm", 1000, [["lantern_helm", 2000], ["veilwalkers_cowl", 2000], ["skullcap_of_hunger", 2000], ["crown_of_the_vigil", 2000], ["stormwatch_helm", 2000]]], ["chest", 1000, [["mirrorplate", 1666], ["heartstone_cuirass", 1666], ["nightsilk_wrap", 1666], ["bramblehide", 1666], ["wardens_plate", 1666], ["battlescarred_harness", 1666]]], ["pants", 1000, [["wanderers_leggings", 1428], ["legwraps_of_the_tide", 1428], ["greaves_of_momentum", 1428], ["bladedancers_leggings", 1428], ["striders_greaves", 1428], ["bloodletters_breeches", 1428], ["greaves_of_the_bulwark", 1428]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["shadowstriders", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000]]], ["belt", 1000, [["brewers_girdle", 1428], ["belt_of_second_winds", 1428], ["coil_of_the_leviathan", 1428], ["venomers_sash", 1428], ["apothecarys_belt", 1428], ["sash_of_the_last_drop", 1428], ["quartermasters_belt", 1428]]], ["ring", 1000, [["loop_of_echoes", 1428], ["duelists_signet", 1428], ["hollow_band", 1428], ["coilfang_ring", 1428], ["ring_of_first_blood", 1428], ["cullers_band", 1428], ["signet_of_storms", 1428]]], ["necklace", 1000, [["torc_of_embers", 1428], ["choker_of_the_surge", 1428], ["stillwater_pendant", 1428], ["brawlers_chain", 1428], ["amulet_of_the_vanguard", 1428], ["talisman_of_wounds", 1428], ["lens_of_the_marksman", 1428]]], ["gloves", 1000, [["gauntlets_of_attrition", 1666], ["cutpurse_gloves", 1666], ["executioners_mitts", 1666], ["gutting_wraps", 1666], ["grips_of_frenzy", 1666], ["echoing_gauntlets", 1666]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1666], ["mantle_of_afterglow", 1666], ["yoke_of_the_colossus", 1666], ["mantle_of_the_second_shadow", 1666], ["stormguard_pauldrons", 1666], ["spaulders_of_wrath", 1666]]]], "monk": [["weapon", 1000, [["stonefist_wraps", 1666], ["tigers_claw", 1666], ["iron_lotus", 1666], ["quarry_breakers", 1666], ["tectonic_gauntlets", 1666], ["dragonbone_knuckles", 1666]]], ["helm", 1000, [["lantern_helm", 2000], ["skullcap_of_hunger", 2000], ["crown_of_the_vigil", 2000], ["stormwatch_helm", 2000], ["topknot_of_stillness", 2000]]], ["chest", 1000, [["mirrorplate", 1666], ["heartstone_cuirass", 1666], ["bramblehide", 1666], ["wardens_plate", 1666], ["battlescarred_harness", 1666], ["saffron_robe", 1666]]], ["pants", 1000, [["wanderers_leggings", 1666], ["legwraps_of_the_tide", 1666], ["greaves_of_momentum", 1666], ["striders_greaves", 1666], ["bloodletters_breeches", 1666], ["greaves_of_the_bulwark", 1666]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000], ["cloudstep_sandals", 2000]]], ["belt", 1000, [["brewers_girdle", 1428], ["belt_of_second_winds", 1428], ["coil_of_the_leviathan", 1428], ["apothecarys_belt", 1428], ["sash_of_the_last_drop", 1428], ["quartermasters_belt", 1428], ["sash_of_seven_points", 1428]]], ["ring", 1000, [["loop_of_echoes", 1666], ["duelists_signet", 1666], ["hollow_band", 1666], ["ring_of_first_blood", 1666], ["cullers_band", 1666], ["signet_of_storms", 1666]]], ["necklace", 1000, [["torc_of_embers", 1428], ["choker_of_the_surge", 1428], ["stillwater_pendant", 1428], ["brawlers_chain", 1428], ["amulet_of_the_vanguard", 1428], ["talisman_of_wounds", 1428], ["lens_of_the_marksman", 1428]]], ["gloves", 1000, [["gauntlets_of_attrition", 2000], ["executioners_mitts", 2000], ["grips_of_frenzy", 2000], ["echoing_gauntlets", 2000], ["wrapped_fists", 2000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2000], ["mantle_of_afterglow", 2000], ["yoke_of_the_colossus", 2000], ["stormguard_pauldrons", 2000], ["spaulders_of_wrath", 2000]]]], "elementalist": [["weapon", 1000, [["el_cinderwand", 1666], ["el_stormroot", 1666], ["el_twinflame", 1666], ["el_magmacore", 1666], ["el_rimespire", 1666], ["el_plaguebloom", 1666]]], ["helm", 1000, [["lantern_helm", 2000], ["skullcap_of_hunger", 2000], ["crown_of_the_vigil", 2000], ["stormwatch_helm", 2000], ["el_circlet", 2000]]], ["chest", 1000, [["mirrorplate", 1666], ["heartstone_cuirass", 1666], ["bramblehide", 1666], ["wardens_plate", 1666], ["battlescarred_harness", 1666], ["el_robe", 1666]]], ["pants", 1000, [["wanderers_leggings", 1666], ["legwraps_of_the_tide", 1666], ["greaves_of_momentum", 1666], ["striders_greaves", 1666], ["bloodletters_breeches", 1666], ["greaves_of_the_bulwark", 1666]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000], ["el_boots", 2000]]], ["belt", 1000, [["brewers_girdle", 1428], ["belt_of_second_winds", 1428], ["coil_of_the_leviathan", 1428], ["apothecarys_belt", 1428], ["sash_of_the_last_drop", 1428], ["quartermasters_belt", 1428], ["el_belt", 1428]]], ["ring", 1000, [["loop_of_echoes", 1666], ["duelists_signet", 1666], ["hollow_band", 1666], ["ring_of_first_blood", 1666], ["cullers_band", 1666], ["signet_of_storms", 1666]]], ["necklace", 1000, [["torc_of_embers", 1428], ["choker_of_the_surge", 1428], ["stillwater_pendant", 1428], ["brawlers_chain", 1428], ["amulet_of_the_vanguard", 1428], ["talisman_of_wounds", 1428], ["lens_of_the_marksman", 1428]]], ["gloves", 1000, [["gauntlets_of_attrition", 2000], ["executioners_mitts", 2000], ["grips_of_frenzy", 2000], ["echoing_gauntlets", 2000], ["el_gloves", 2000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2000], ["mantle_of_afterglow", 2000], ["yoke_of_the_colossus", 2000], ["stormguard_pauldrons", 2000], ["spaulders_of_wrath", 2000]]]], "doomcaller": [["weapon", 1000, [["dc_tollbreaker", 2000], ["dc_zealots_rod", 2000], ["dc_hermits_maul", 2000], ["dc_gravebell", 2000], ["dc_ashmonger", 2000]]], ["helm", 1000, [["lantern_helm", 2000], ["skullcap_of_hunger", 2000], ["crown_of_the_vigil", 2000], ["stormwatch_helm", 2000], ["dc_doomsayer_hood", 2000]]], ["chest", 1000, [["mirrorplate", 1666], ["heartstone_cuirass", 1666], ["bramblehide", 1666], ["wardens_plate", 1666], ["battlescarred_harness", 1666], ["dc_penitents_shroud", 1666]]], ["pants", 1000, [["wanderers_leggings", 1666], ["legwraps_of_the_tide", 1666], ["greaves_of_momentum", 1666], ["striders_greaves", 1666], ["bloodletters_breeches", 1666], ["greaves_of_the_bulwark", 1666]]], ["boots", 1000, [["trailblazers", 2000], ["skirmishers_treads", 2000], ["windrunners", 2000], ["fleetfoot_boots", 2000], ["dc_ashwalkers", 2000]]], ["belt", 1000, [["brewers_girdle", 1428], ["belt_of_second_winds", 1428], ["coil_of_the_leviathan", 1428], ["apothecarys_belt", 1428], ["sash_of_the_last_drop", 1428], ["quartermasters_belt", 1428], ["dc_chain_girdle", 1428]]], ["ring", 1000, [["loop_of_echoes", 1666], ["duelists_signet", 1666], ["hollow_band", 1666], ["ring_of_first_blood", 1666], ["cullers_band", 1666], ["signet_of_storms", 1666]]], ["necklace", 1000, [["torc_of_embers", 1428], ["choker_of_the_surge", 1428], ["stillwater_pendant", 1428], ["brawlers_chain", 1428], ["amulet_of_the_vanguard", 1428], ["talisman_of_wounds", 1428], ["lens_of_the_marksman", 1428]]], ["gloves", 1000, [["gauntlets_of_attrition", 2000], ["executioners_mitts", 2000], ["grips_of_frenzy", 2000], ["echoing_gauntlets", 2000], ["dc_branding_grips", 2000]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 2000], ["mantle_of_afterglow", 2000], ["yoke_of_the_colossus", 2000], ["stormguard_pauldrons", 2000], ["spaulders_of_wrath", 2000]]]]}}, {"min": 50, "cls": {"knight": [["weapon", 1000, [["emberwake", 2000], ["oathkeeper", 2000], ["gravemaul", 2000], ["ironbriar", 2000], ["ashen_verdict", 2000]]], ["helm", 1000, [["lantern_helm", 1428], ["warcallers_crest", 1428], ["skullcap_of_hunger", 1428], ["headsmans_hood", 1428], ["crown_of_the_vigil", 1428], ["stormwatch_helm", 1428], ["helm_of_the_tactician", 1428]]], ["chest", 1000, [["mirrorplate", 1428], ["aegisplate", 1428], ["heartstone_cuirass", 1428], ["bramblehide", 1428], ["wardens_plate", 1428], ["battlescarred_harness", 1428], ["robe_of_the_quiet_mind", 1428]]], ["pants", 1000, [["wanderers_leggings", 1250], ["legwraps_of_the_tide", 1250], ["greaves_of_momentum", 1250], ["greaves_of_the_gyre", 1250], ["striders_greaves", 1250], ["bloodletters_breeches", 1250], ["greaves_of_the_bulwark", 1250], ["leggings_of_the_long_war", 1250]]], ["boots", 1000, [["trailblazers", 1666], ["skirmishers_treads", 1666], ["quakestompers", 1666], ["windrunners", 1666], ["fleetfoot_boots", 1666], ["rootwalkers", 1666]]], ["belt", 1000, [["brewers_girdle", 1250], ["belt_of_second_winds", 1250], ["coil_of_the_leviathan", 1250], ["oathbinders_girdle", 1250], ["apothecarys_belt", 1250], ["sash_of_the_last_drop", 1250], ["quartermasters_belt", 1250], ["cinch_of_focus", 1250]]], ["ring", 1000, [["loop_of_echoes", 1000], ["duelists_signet", 1000], ["hollow_band", 1000], ["bloodknot", 1000], ["band_of_the_drowned", 1000], ["ring_of_the_last_oath", 1000], ["ring_of_first_blood", 1000], ["cullers_band", 1000], ["signet_of_storms", 1000], ["band_of_patience", 1000]]], ["necklace", 1000, [["torc_of_embers", 1111], ["choker_of_the_surge", 1111], ["banner_chain", 1111], ["stillwater_pendant", 1111], ["brawlers_chain", 1111], ["amulet_of_the_vanguard", 1111], ["talisman_of_wounds", 1111], ["lens_of_the_marksman", 1111], ["chain_of_the_undying_oath", 1111]]], ["gloves", 1000, [["gauntlets_of_attrition", 1428], ["grips_of_the_avalanche", 1428], ["executioners_mitts", 1428], ["kindlers_grasp", 1428], ["grips_of_frenzy", 1428], ["echoing_gauntlets", 1428], ["giantslayers_grips", 1428]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1428], ["mantle_of_afterglow", 1428], ["yoke_of_the_colossus", 1428], ["chainwardens_mantle", 1428], ["stormguard_pauldrons", 1428], ["spaulders_of_wrath", 1428], ["shoulders_of_the_sentinel", 1428]]]], "ranger": [["weapon", 1000, [["widowstring", 2000], ["stormreach", 2000], ["greenfang", 2000], ["quillstorm", 2000], ["venomspur", 2000]]], ["helm", 1000, [["lantern_helm", 1666], ["hood_of_the_long_watch", 1666], ["skullcap_of_hunger", 1666], ["crown_of_the_vigil", 1666], ["stormwatch_helm", 1666], ["helm_of_the_tactician", 1666]]], ["chest", 1000, [["mirrorplate", 1250], ["heartstone_cuirass", 1250], ["quiverback_jerkin", 1250], ["strawmans_coat", 1250], ["bramblehide", 1250], ["wardens_plate", 1250], ["battlescarred_harness", 1250], ["robe_of_the_quiet_mind", 1250]]], ["pants", 1000, [["wanderers_leggings", 1250], ["legwraps_of_the_tide", 1250], ["greaves_of_momentum", 1250], ["trappers_leggings", 1250], ["striders_greaves", 1250], ["bloodletters_breeches", 1250], ["greaves_of_the_bulwark", 1250], ["leggings_of_the_long_war", 1250]]], ["boots", 1000, [["trailblazers", 1666], ["skirmishers_treads", 1666], ["vaulters_boots", 1666], ["windrunners", 1666], ["fleetfoot_boots", 1666], ["rootwalkers", 1666]]], ["belt", 1000, [["brewers_girdle", 1250], ["belt_of_second_winds", 1250], ["coil_of_the_leviathan", 1250], ["rainmakers_sash", 1250], ["apothecarys_belt", 1250], ["sash_of_the_last_drop", 1250], ["quartermasters_belt", 1250], ["cinch_of_focus", 1250]]], ["ring", 1000, [["loop_of_echoes", 1111], ["duelists_signet", 1111], ["hollow_band", 1111], ["hawkeye_loop", 1111], ["band_of_the_drowned", 1111], ["ring_of_first_blood", 1111], ["cullers_band", 1111], ["signet_of_storms", 1111], ["band_of_patience", 1111]]], ["necklace", 1000, [["torc_of_embers", 1111], ["choker_of_the_surge", 1111], ["stillwater_pendant", 1111], ["brawlers_chain", 1111], ["serpents_tooth", 1111], ["amulet_of_the_vanguard", 1111], ["talisman_of_wounds", 1111], ["lens_of_the_marksman", 1111], ["chain_of_the_undying_oath", 1111]]], ["gloves", 1000, [["gauntlets_of_attrition", 1666], ["fletchers_fingerguards", 1666], ["executioners_mitts", 1666], ["grips_of_frenzy", 1666], ["echoing_gauntlets", 1666], ["giantslayers_grips", 1666]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1428], ["mantle_of_afterglow", 1428], ["yoke_of_the_colossus", 1428], ["falconers_mantle", 1428], ["stormguard_pauldrons", 1428], ["spaulders_of_wrath", 1428], ["shoulders_of_the_sentinel", 1428]]]], "mage": [["weapon", 1000, [["prism_of_seasons", 2000], ["cinderbloom", 2000], ["winterglass", 2000], ["emberglass", 2000], ["tempest_rod", 2000]]], ["helm", 1000, [["lantern_helm", 1666], ["crown_of_three_storms", 1666], ["skullcap_of_hunger", 1666], ["crown_of_the_vigil", 1666], ["stormwatch_helm", 1666], ["helm_of_the_tactician", 1666]]], ["chest", 1000, [["mirrorplate", 1428], ["heartstone_cuirass", 1428], ["stormcoat", 1428], ["bramblehide", 1428], ["wardens_plate", 1428], ["battlescarred_harness", 1428], ["robe_of_the_quiet_mind", 1428]]], ["pants", 1000, [["wanderers_leggings", 1250], ["legwraps_of_the_tide", 1250], ["greaves_of_momentum", 1250], ["frostweave_leggings", 1250], ["striders_greaves", 1250], ["bloodletters_breeches", 1250], ["greaves_of_the_bulwark", 1250], ["leggings_of_the_long_war", 1250]]], ["boots", 1000, [["trailblazers", 1666], ["skirmishers_treads", 1666], ["blinkstep_slippers", 1666], ["windrunners", 1666], ["fleetfoot_boots", 1666], ["rootwalkers", 1666]]], ["belt", 1000, [["brewers_girdle", 1250], ["belt_of_second_winds", 1250], ["coil_of_the_leviathan", 1250], ["sash_of_the_stormcell", 1250], ["apothecarys_belt", 1250], ["sash_of_the_last_drop", 1250], ["quartermasters_belt", 1250], ["cinch_of_focus", 1250]]], ["ring", 1000, [["loop_of_echoes", 1000], ["duelists_signet", 1000], ["hollow_band", 1000], ["trinity_seal", 1000], ["band_of_the_drowned", 1000], ["band_of_convergence", 1000], ["ring_of_first_blood", 1000], ["cullers_band", 1000], ["signet_of_storms", 1000], ["band_of_patience", 1000]]], ["necklace", 1000, [["torc_of_embers", 1111], ["choker_of_the_surge", 1111], ["stillwater_pendant", 1111], ["brawlers_chain", 1111], ["locket_of_the_long_winter", 1111], ["amulet_of_the_vanguard", 1111], ["talisman_of_wounds", 1111], ["lens_of_the_marksman", 1111], ["chain_of_the_undying_oath", 1111]]], ["gloves", 1000, [["gauntlets_of_attrition", 1428], ["ashen_handwraps", 1428], ["executioners_mitts", 1428], ["skybreakers_reach", 1428], ["grips_of_frenzy", 1428], ["echoing_gauntlets", 1428], ["giantslayers_grips", 1428]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1428], ["mantle_of_afterglow", 1428], ["yoke_of_the_colossus", 1428], ["icebound_mantle", 1428], ["stormguard_pauldrons", 1428], ["spaulders_of_wrath", 1428], ["shoulders_of_the_sentinel", 1428]]]], "assassin": [["weapon", 1000, [["whisperfang", 2000], ["last_word", 2000], ["marrowsaw", 2000], ["mercys_edge", 2000], ["duskneedle", 2000]]], ["helm", 1000, [["lantern_helm", 1666], ["veilwalkers_cowl", 1666], ["skullcap_of_hunger", 1666], ["crown_of_the_vigil", 1666], ["stormwatch_helm", 1666], ["helm_of_the_tactician", 1666]]], ["chest", 1000, [["mirrorplate", 1428], ["heartstone_cuirass", 1428], ["nightsilk_wrap", 1428], ["bramblehide", 1428], ["wardens_plate", 1428], ["battlescarred_harness", 1428], ["robe_of_the_quiet_mind", 1428]]], ["pants", 1000, [["wanderers_leggings", 1250], ["legwraps_of_the_tide", 1250], ["greaves_of_momentum", 1250], ["bladedancers_leggings", 1250], ["striders_greaves", 1250], ["bloodletters_breeches", 1250], ["greaves_of_the_bulwark", 1250], ["leggings_of_the_long_war", 1250]]], ["boots", 1000, [["trailblazers", 1666], ["skirmishers_treads", 1666], ["shadowstriders", 1666], ["windrunners", 1666], ["fleetfoot_boots", 1666], ["rootwalkers", 1666]]], ["belt", 1000, [["brewers_girdle", 1250], ["belt_of_second_winds", 1250], ["coil_of_the_leviathan", 1250], ["venomers_sash", 1250], ["apothecarys_belt", 1250], ["sash_of_the_last_drop", 1250], ["quartermasters_belt", 1250], ["cinch_of_focus", 1250]]], ["ring", 1000, [["loop_of_echoes", 1111], ["duelists_signet", 1111], ["hollow_band", 1111], ["coilfang_ring", 1111], ["band_of_the_drowned", 1111], ["ring_of_first_blood", 1111], ["cullers_band", 1111], ["signet_of_storms", 1111], ["band_of_patience", 1111]]], ["necklace", 1000, [["torc_of_embers", 1111], ["choker_of_the_surge", 1111], ["stillwater_pendant", 1111], ["brawlers_chain", 1111], ["reapers_token", 1111], ["amulet_of_the_vanguard", 1111], ["talisman_of_wounds", 1111], ["lens_of_the_marksman", 1111], ["chain_of_the_undying_oath", 1111]]], ["gloves", 1000, [["gauntlets_of_attrition", 1428], ["cutpurse_gloves", 1428], ["executioners_mitts", 1428], ["gutting_wraps", 1428], ["grips_of_frenzy", 1428], ["echoing_gauntlets", 1428], ["giantslayers_grips", 1428]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1428], ["mantle_of_afterglow", 1428], ["yoke_of_the_colossus", 1428], ["mantle_of_the_second_shadow", 1428], ["stormguard_pauldrons", 1428], ["spaulders_of_wrath", 1428], ["shoulders_of_the_sentinel", 1428]]]], "monk": [["weapon", 1000, [["stonefist_wraps", 1428], ["tigers_claw", 1428], ["iron_lotus", 1428], ["quarry_breakers", 1428], ["tectonic_gauntlets", 1428], ["dragonbone_knuckles", 1428], ["windcutter", 1428]]], ["helm", 1000, [["lantern_helm", 1666], ["skullcap_of_hunger", 1666], ["crown_of_the_vigil", 1666], ["stormwatch_helm", 1666], ["helm_of_the_tactician", 1666], ["topknot_of_stillness", 1666]]], ["chest", 1000, [["mirrorplate", 1428], ["heartstone_cuirass", 1428], ["bramblehide", 1428], ["wardens_plate", 1428], ["battlescarred_harness", 1428], ["robe_of_the_quiet_mind", 1428], ["saffron_robe", 1428]]], ["pants", 1000, [["wanderers_leggings", 1428], ["legwraps_of_the_tide", 1428], ["greaves_of_momentum", 1428], ["striders_greaves", 1428], ["bloodletters_breeches", 1428], ["greaves_of_the_bulwark", 1428], ["leggings_of_the_long_war", 1428]]], ["boots", 1000, [["trailblazers", 1666], ["skirmishers_treads", 1666], ["windrunners", 1666], ["fleetfoot_boots", 1666], ["rootwalkers", 1666], ["cloudstep_sandals", 1666]]], ["belt", 1000, [["brewers_girdle", 1250], ["belt_of_second_winds", 1250], ["coil_of_the_leviathan", 1250], ["apothecarys_belt", 1250], ["sash_of_the_last_drop", 1250], ["quartermasters_belt", 1250], ["cinch_of_focus", 1250], ["sash_of_seven_points", 1250]]], ["ring", 1000, [["loop_of_echoes", 1250], ["duelists_signet", 1250], ["hollow_band", 1250], ["band_of_the_drowned", 1250], ["ring_of_first_blood", 1250], ["cullers_band", 1250], ["signet_of_storms", 1250], ["band_of_patience", 1250]]], ["necklace", 1000, [["torc_of_embers", 1111], ["choker_of_the_surge", 1111], ["stillwater_pendant", 1111], ["brawlers_chain", 1111], ["amulet_of_the_vanguard", 1111], ["talisman_of_wounds", 1111], ["lens_of_the_marksman", 1111], ["chain_of_the_undying_oath", 1111], ["prayer_beads", 1111]]], ["gloves", 1000, [["gauntlets_of_attrition", 1666], ["executioners_mitts", 1666], ["grips_of_frenzy", 1666], ["echoing_gauntlets", 1666], ["giantslayers_grips", 1666], ["wrapped_fists", 1666]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1666], ["mantle_of_afterglow", 1666], ["yoke_of_the_colossus", 1666], ["stormguard_pauldrons", 1666], ["spaulders_of_wrath", 1666], ["shoulders_of_the_sentinel", 1666]]]], "elementalist": [["weapon", 1000, [["el_cinderwand", 1428], ["el_stormroot", 1428], ["el_twinflame", 1428], ["el_magmacore", 1428], ["el_rimespire", 1428], ["el_plaguebloom", 1428], ["el_quadrant", 1428]]], ["helm", 1000, [["lantern_helm", 1666], ["skullcap_of_hunger", 1666], ["crown_of_the_vigil", 1666], ["stormwatch_helm", 1666], ["helm_of_the_tactician", 1666], ["el_circlet", 1666]]], ["chest", 1000, [["mirrorplate", 1428], ["heartstone_cuirass", 1428], ["bramblehide", 1428], ["wardens_plate", 1428], ["battlescarred_harness", 1428], ["robe_of_the_quiet_mind", 1428], ["el_robe", 1428]]], ["pants", 1000, [["wanderers_leggings", 1428], ["legwraps_of_the_tide", 1428], ["greaves_of_momentum", 1428], ["striders_greaves", 1428], ["bloodletters_breeches", 1428], ["greaves_of_the_bulwark", 1428], ["leggings_of_the_long_war", 1428]]], ["boots", 1000, [["trailblazers", 1666], ["skirmishers_treads", 1666], ["windrunners", 1666], ["fleetfoot_boots", 1666], ["rootwalkers", 1666], ["el_boots", 1666]]], ["belt", 1000, [["brewers_girdle", 1250], ["belt_of_second_winds", 1250], ["coil_of_the_leviathan", 1250], ["apothecarys_belt", 1250], ["sash_of_the_last_drop", 1250], ["quartermasters_belt", 1250], ["cinch_of_focus", 1250], ["el_belt", 1250]]], ["ring", 1000, [["loop_of_echoes", 1250], ["duelists_signet", 1250], ["hollow_band", 1250], ["band_of_the_drowned", 1250], ["ring_of_first_blood", 1250], ["cullers_band", 1250], ["signet_of_storms", 1250], ["band_of_patience", 1250]]], ["necklace", 1000, [["torc_of_embers", 1111], ["choker_of_the_surge", 1111], ["stillwater_pendant", 1111], ["brawlers_chain", 1111], ["amulet_of_the_vanguard", 1111], ["talisman_of_wounds", 1111], ["lens_of_the_marksman", 1111], ["chain_of_the_undying_oath", 1111], ["el_amulet", 1111]]], ["gloves", 1000, [["gauntlets_of_attrition", 1666], ["executioners_mitts", 1666], ["grips_of_frenzy", 1666], ["echoing_gauntlets", 1666], ["giantslayers_grips", 1666], ["el_gloves", 1666]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1666], ["mantle_of_afterglow", 1666], ["yoke_of_the_colossus", 1666], ["stormguard_pauldrons", 1666], ["spaulders_of_wrath", 1666], ["shoulders_of_the_sentinel", 1666]]]], "doomcaller": [["weapon", 1000, [["dc_tollbreaker", 1428], ["dc_zealots_rod", 1428], ["dc_hermits_maul", 1428], ["dc_gravebell", 1428], ["dc_ashmonger", 1428], ["dc_penitents_flail", 1428], ["dc_censerhead", 1428]]], ["helm", 1000, [["lantern_helm", 1666], ["skullcap_of_hunger", 1666], ["crown_of_the_vigil", 1666], ["stormwatch_helm", 1666], ["helm_of_the_tactician", 1666], ["dc_doomsayer_hood", 1666]]], ["chest", 1000, [["mirrorplate", 1428], ["heartstone_cuirass", 1428], ["bramblehide", 1428], ["wardens_plate", 1428], ["battlescarred_harness", 1428], ["robe_of_the_quiet_mind", 1428], ["dc_penitents_shroud", 1428]]], ["pants", 1000, [["wanderers_leggings", 1428], ["legwraps_of_the_tide", 1428], ["greaves_of_momentum", 1428], ["striders_greaves", 1428], ["bloodletters_breeches", 1428], ["greaves_of_the_bulwark", 1428], ["leggings_of_the_long_war", 1428]]], ["boots", 1000, [["trailblazers", 1666], ["skirmishers_treads", 1666], ["windrunners", 1666], ["fleetfoot_boots", 1666], ["rootwalkers", 1666], ["dc_ashwalkers", 1666]]], ["belt", 1000, [["brewers_girdle", 1250], ["belt_of_second_winds", 1250], ["coil_of_the_leviathan", 1250], ["apothecarys_belt", 1250], ["sash_of_the_last_drop", 1250], ["quartermasters_belt", 1250], ["cinch_of_focus", 1250], ["dc_chain_girdle", 1250]]], ["ring", 1000, [["loop_of_echoes", 1250], ["duelists_signet", 1250], ["hollow_band", 1250], ["band_of_the_drowned", 1250], ["ring_of_first_blood", 1250], ["cullers_band", 1250], ["signet_of_storms", 1250], ["band_of_patience", 1250]]], ["necklace", 1000, [["torc_of_embers", 1111], ["choker_of_the_surge", 1111], ["stillwater_pendant", 1111], ["brawlers_chain", 1111], ["amulet_of_the_vanguard", 1111], ["talisman_of_wounds", 1111], ["lens_of_the_marksman", 1111], ["chain_of_the_undying_oath", 1111], ["dc_doomsayer_torc", 1111]]], ["gloves", 1000, [["gauntlets_of_attrition", 1666], ["executioners_mitts", 1666], ["grips_of_frenzy", 1666], ["echoing_gauntlets", 1666], ["giantslayers_grips", 1666], ["dc_branding_grips", 1666]]], ["shoulders", 1000, [["pauldrons_of_reprisal", 1666], ["mantle_of_afterglow", 1666], ["yoke_of_the_colossus", 1666], ["stormguard_pauldrons", 1666], ["spaulders_of_wrath", 1666], ["shoulders_of_the_sentinel", 1666]]]]}}]


const MYTHIC_POOL: = {"knight": [["dawnbreaker", 434], ["diadem_of_the_first_king", 434], ["mantle_of_the_unseen_hand", 434], ["echo_of_the_founder", 434], ["skyrender", 434], ["cleavers_verdict", 434], ["pyreheart_plate", 434], ["cinder_of_the_second_dawn", 434], ["hourglass_crown", 434], ["harbingers_tread", 434], ["hands_of_the_tithe", 434], ["bannerlords_helm", 434], ["quakeheart_girdle", 434], ["oathbrand", 434], ["twiceforged_pauldrons", 434], ["twinned_signet", 434], ["heart_of_the_storm", 434], ["mantle_of_the_avalanche", 434], ["girdle_of_endless_war", 434], ["legplates_of_slaughter", 434], ["cleaving_band", 434], ["locket_of_borrowed_power", 434], ["vanguards_sabatons", 434]], "ranger": [["heavenpiercer", 434], ["diadem_of_the_first_king", 434], ["mantle_of_the_unseen_hand", 434], ["echo_of_the_founder", 434], ["briarsong", 434], ["sappers_bandolier", 434], ["tallymans_leggings", 434], ["cinder_of_the_second_dawn", 434], ["hourglass_crown", 434], ["harbingers_tread", 434], ["hands_of_the_tithe", 434], ["hawklords_crest", 434], ["marksmans_verdict", 434], ["stormquiver_mantle", 434], ["ring_of_the_serpent", 434], ["twinned_signet", 434], ["heart_of_the_storm", 434], ["mantle_of_the_avalanche", 434], ["girdle_of_endless_war", 434], ["legplates_of_slaughter", 434], ["cleaving_band", 434], ["locket_of_borrowed_power", 434], ["vanguards_sabatons", 434]], "mage": [["zenith", 434], ["diadem_of_the_first_king", 434], ["mantle_of_the_unseen_hand", 434], ["echo_of_the_founder", 434], ["twinfall", 434], ["thunderhead_circlet", 434], ["resonance_mantle", 434], ["cinder_of_the_second_dawn", 434], ["hourglass_crown", 434], ["harbingers_tread", 434], ["hands_of_the_tithe", 434], ["frostfall_gloves", 434], ["pyreclasm_cord", 434], ["prismatic_band", 434], ["stormweavers_treads", 434], ["twinned_signet", 434], ["heart_of_the_storm", 434], ["mantle_of_the_avalanche", 434], ["girdle_of_endless_war", 434], ["legplates_of_slaughter", 434], ["cleaving_band", 434], ["locket_of_borrowed_power", 434], ["vanguards_sabatons", 434]], "assassin": [["nightfall", 434], ["diadem_of_the_first_king", 434], ["mantle_of_the_unseen_hand", 434], ["echo_of_the_founder", 434], ["razorbloom", 434], ["smokestep_treads", 434], ["gamblers_knot", 434], ["cinder_of_the_second_dawn", 434], ["hourglass_crown", 434], ["harbingers_tread", 434], ["hands_of_the_tithe", 434], ["deathdealers_mask", 434], ["shadowtwin_mantle", 434], ["bloodletters_cord", 434], ["thousandfold_grips", 434], ["twinned_signet", 434], ["heart_of_the_storm", 434], ["mantle_of_the_avalanche", 434], ["girdle_of_endless_war", 434], ["legplates_of_slaughter", 434], ["cleaving_band", 434], ["locket_of_borrowed_power", 434], ["vanguards_sabatons", 434]], "monk": [["diadem_of_the_first_king", 434], ["mantle_of_the_unseen_hand", 434], ["echo_of_the_founder", 434], ["cinder_of_the_second_dawn", 434], ["hourglass_crown", 434], ["harbingers_tread", 434], ["hands_of_the_tithe", 434], ["twinned_signet", 434], ["heart_of_the_storm", 434], ["mantle_of_the_avalanche", 434], ["girdle_of_endless_war", 434], ["legplates_of_slaughter", 434], ["cleaving_band", 434], ["locket_of_borrowed_power", 434], ["vanguards_sabatons", 434], ["fist_of_heaven", 434], ["hundred_hands", 434], ["mantle_of_the_mountain", 434], ["grandmasters_grips", 434], ["cord_of_endless_ki", 434], ["crown_of_the_sunken_temple", 434], ["robe_of_the_still_lake", 434], ["ring_of_the_open_hand", 434]], "elementalist": [["diadem_of_the_first_king", 434], ["mantle_of_the_unseen_hand", 434], ["echo_of_the_founder", 434], ["cinder_of_the_second_dawn", 434], ["hourglass_crown", 434], ["harbingers_tread", 434], ["hands_of_the_tithe", 434], ["twinned_signet", 434], ["heart_of_the_storm", 434], ["mantle_of_the_avalanche", 434], ["girdle_of_endless_war", 434], ["legplates_of_slaughter", 434], ["cleaving_band", 434], ["locket_of_borrowed_power", 434], ["vanguards_sabatons", 434], ["el_axis", 434], ["el_eclipse", 434], ["el_mantle", 434], ["el_grips", 434], ["el_cord", 434], ["el_crown", 434], ["el_vestment", 434], ["el_ring", 434]], "doomcaller": [["diadem_of_the_first_king", 434], ["mantle_of_the_unseen_hand", 434], ["echo_of_the_founder", 434], ["cinder_of_the_second_dawn", 434], ["hourglass_crown", 434], ["harbingers_tread", 434], ["hands_of_the_tithe", 434], ["twinned_signet", 434], ["heart_of_the_storm", 434], ["mantle_of_the_avalanche", 434], ["girdle_of_endless_war", 434], ["legplates_of_slaughter", 434], ["cleaving_band", 434], ["locket_of_borrowed_power", 434], ["vanguards_sabatons", 434], ["dc_doombringer", 434], ["dc_last_toll", 434], ["dc_restless_mantle", 434], ["dc_hands_of_judgment", 434], ["dc_cord_of_zeal", 434], ["dc_judges_mask", 434], ["dc_vigil_robe", 434], ["dc_bleeding_seal", 434]]}
const DIVINE_POOL: = {"knight": [], "ranger": [], "mage": [], "assassin": [], "monk": [], "elementalist": [], "doomcaller": []}
