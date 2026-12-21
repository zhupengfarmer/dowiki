class_name KitData
extends RefCounted



const ABILITIES: = {
	"k_hew": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"physical"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "E_k_hew", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Hew", 
		"desc": "Chop the target for {weaponDamage} weapon damage. Every fourth Hew comes down overhead for {damage2} and leaves the target Bleeding.", 
		"cast": 10, 
		"nth": 4, 
		"hits": [
			{
				"a": "t", 
				"pm": 850, 
				"lv": 30, 
				"when": "else"
			}, 
			{
				"a": "t", 
				"pm": 1900, 
				"lv": 70, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				8500, 
				300, 
				"%"
			], 
			"damage2": [
				19000, 
				700, 
				"%"
			]
		}
	}, 
	"k_rivet": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"physical"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "E_k_rivet", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Rivet", 
		"desc": "Drive the edge into a seam of the armor: {weaponDamage} weapon damage and one stack of Sundered.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 700, 
				"lv": 25, 
				"st": [
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				250, 
				"%"
			]
		}
	}, 
	"k_arc": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"aoe", 
			"physical"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "E_k_arc", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Wide Arc", 
		"desc": "Sweep through every enemy within 3 m for {weaponDamage} weapon damage. Each enemy beyond the first adds {bonus} to the whole sweep (up to five).", 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 500, 
				"lv": 20, 
				"r": 30, 
				"per_t": [
					1200, 
					5
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5000, 
				200, 
				"%"
			], 
			"bonus": [
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"k_kindle": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"fire"
		], 
		"type": "fire", 
		"reach": 10, 
		"icon": "E_k_kindle", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Kindle", 
		"desc": "A glowing cut for {weaponDamage} weapon damage as fire, with a {chance} chance to set the target Burning. Each Kindle adds a stack of Heat. At 6 stacks your next Power erupts: {eruption} fire damage to everything within 2.5 m of the target.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 30, 
				"st": [
					[
						"burn", 
						3500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			"heat"
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"unbuff", 
						"heat"
					], 
					[
						"dmg", 
						"$eruption", 
						"fire", 
						"splash", 
						25
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:stacks:heat:6"
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				300, 
				"%"
			], 
			"eruption": [
				18000, 
				600, 
				"%"
			], 
			"chance": [
				3500, 
				0, 
				"%"
			]
		}
	}, 
	"k_split": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"physical"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "E_k_split", 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 300, 
		"name": "Skullsplitter", 
		"desc": "A two-handed blow for {weaponDamage} weapon damage to the target and every enemy within 1.5 m. Spends all Resolve: each stack adds {bonus} damage.", 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2200, 
				"lv": 80, 
				"r": 15
			}
		], 
		"spend": [
			"resolve", 
			2000, 
			0
		], 
		"tok": {
			"weaponDamage": [
				22000, 
				800, 
				"%"
			], 
			"bonus": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"k_tremor": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"aoe", 
			"physical"
		], 
		"type": "physical", 
		"reach": 35, 
		"icon": "E_k_tremor", 
		"gain": 0, 
		"cost": 50, 
		"cd": 0, 
		"stand": 300, 
		"name": "Tremor", 
		"desc": "Slam the ground: {weaponDamage} weapon damage to everything within 3.5 m and they are Staggered. Sundered enemies take {bonus} more.", 
		"cast": 25, 
		"hits": [
			{
				"a": "near", 
				"pm": 1700, 
				"lv": 65, 
				"r": 35, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"vs": [
					[
						"e:st:sunder", 
						4000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				17000, 
				650, 
				"%"
			], 
			"bonus": [
				4000, 
				0, 
				"%"
			]
		}
	}, 
	"k_tempest": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"aoe", 
			"physical", 
			"channel"
		], 
		"type": "physical", 
		"reach": 35, 
		"icon": "E_k_tempest", 
		"gain": 0, 
		"cost": 80, 
		"cd": 0, 
		"stand": 0, 
		"name": "Iron Gyre", 
		"desc": "Spin for {duration}, hitting everything within 4 m for {weaponDamage} weapon damage - faster with every turn. The last turn ends in a slam for {damage2} that Staggers.", 
		"cast": 35, 
		"chan": [
			6000, 
			420
		], 
		"ramp": [
			5, 
			240
		], 
		"keep": true, 
		"move": true, 
		"hits": [
			{
				"a": "near", 
				"pm": 850, 
				"lv": 40, 
				"r": 40
			}
		], 
		"end": [
			{
				"a": "near", 
				"pm": 2400, 
				"lv": 100, 
				"r": 45, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8500, 
				400, 
				"%"
			], 
			"damage2": [
				24000, 
				1000, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"k_oath": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"fire", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 70, 
		"icon": "E_k_oath", 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 350, 
		"name": "Oathfire", 
		"desc": "Pour everything into a wave of flame: {weaponDamage} weapon damage as fire to every enemy within 7 m. It spends all your Fury - each point beyond the cost adds {bonus} damage.", 
		"cast": 50, 
		"dump": 120, 
		"hits": [
			{
				"a": "all", 
				"pm": 1500, 
				"lv": 60
			}
		], 
		"tok": {
			"weaponDamage": [
				15000, 
				600, 
				"%"
			], 
			"bonus": [
				120, 
				0, 
				"%"
			]
		}
	}, 
	"k_banner": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"shout"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_k_banner", 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"name": "War Banner", 
		"desc": "Plant your banner for {duration}: Attack Speed increased by {attackSpeed} and you heal {heal} of Max HP every second.", 
		"cast": 60, 
		"buffs": [
			"banner"
		], 
		"tok": {
			"duration": [
				100000, 
				0, 
				"s"
			], 
			"attackSpeed": [
				2000, 
				100, 
				"%"
			], 
			"heal": [
				150, 
				5, 
				"%"
			]
		}
	}, 
	"k_aegis": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 14, 
		"tags": [
			"special", 
			"guard", 
			"fire"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "E_k_aegis", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Aegis", 
		"desc": "Raise a barrier that absorbs {shield} of Max HP for {duration}. When it breaks or fades it detonates in flame: {damage} weapon damage as fire to everything within 3 m, and they are Burning.", 
		"cast": 25, 
		"buffs": [
			"aegis"
		], 
		"tok": {
			"shield": [
				3500, 
				120, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"damage": [
				20000, 
				800, 
				"%"
			]
		}
	}, 
	"k_leash": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"physical"
		], 
		"type": "physical", 
		"reach": 80, 
		"icon": "E_k_leash", 
		"gain": 0, 
		"cost": 0, 
		"cd": 12000, 
		"stand": 0, 
		"name": "Reeling Chain", 
		"desc": "Hurl a barbed chain through every enemy within 8 m and wrench them to you: {weaponDamage} weapon damage, Shackled, Vulnerable and Bleeding.", 
		"cast": 80, 
		"pull": true, 
		"hits": [
			{
				"a": "all", 
				"pm": 700, 
				"lv": 20, 
				"st": [
					[
						"shackle", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"vulnerable", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				200, 
				"%"
			]
		}
	}, 
	"k_leap": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"aoe", 
			"physical"
		], 
		"type": "physical", 
		"reach": 90, 
		"icon": "E_k_leap", 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 400, 
		"name": "Skyfall", 
		"desc": "Leap onto the farthest enemy within 9 m, sweeping everything in your path along, and crash down: {weaponDamage} weapon damage to everything within 3.5 m and they are Stunned.", 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "near", 
				"pm": 3000, 
				"lv": 120, 
				"r": 35, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				30000, 
				1200, 
				"%"
			]
		}
	}, 
	"k_stand": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"guard"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_k_stand", 
		"gain": 0, 
		"cost": 0, 
		"cd": 45000, 
		"stand": 0, 
		"name": "Last Stand", 
		"desc": "Used below 45% Life. For {duration} your Life cannot fall below 1 and you take {value} less damage. When it ends you heal {heal} of Max HP.", 
		"cast": 990, 
		"hp_below": 45, 
		"buffs": [
			"last_stand"
		], 
		"tok": {
			"duration": [
				50000, 
				1000, 
				"s"
			], 
			"value": [
				2000, 
				0, 
				"%"
			], 
			"heal": [
				1500, 
				50, 
				"%"
			]
		}
	}, 
	"k_exec": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"physical"
		], 
		"type": "physical", 
		"reach": 20, 
		"icon": "E_k_exec", 
		"gain": 0, 
		"cost": 0, 
		"cd": 14000, 
		"stand": 350, 
		"name": "Headsman", 
		"desc": "Pick out the weakest enemy within reach: {weaponDamage} weapon damage, {bonus} more if it is below 30% Life. If it dies, {refund} of the cooldown is returned.", 
		"cast": 20, 
		"aim": "low", 
		"kill_cd": 6000, 
		"hits": [
			{
				"a": "t", 
				"pm": 3400, 
				"lv": 120, 
				"vs": [
					[
						"e:hp<:30", 
						15000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				34000, 
				1200, 
				"%"
			], 
			"bonus": [
				15000, 
				0, 
				"%"
			], 
			"refund": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"r_quick": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"physical"
		], 
		"type": "physical", 
		"reach": 100, 
		"icon": "E_r_quick", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Quickshot", 
		"desc": "Loose an arrow for {weaponDamage} weapon damage. {chance} chance to Mark the target.", 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 900, 
				"lv": 30, 
				"st": [
					[
						"mark", 
						3000, 
						100, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9000, 
				300, 
				"%"
			], 
			"chance": [
				3000, 
				100, 
				"%"
			]
		}
	}, 
	"r_split": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 5, 
		"tags": [
			"basic", 
			"physical"
		], 
		"type": "physical", 
		"reach": 100, 
		"icon": "E_r_split", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Splinter Shot", 
		"desc": "The arrow hits for {weaponDamage} weapon damage, splinters, and leaps to up to two more enemies - each leap hits for 60% of the last.", 
		"cast": 100, 
		"hits": [
			{
				"a": "chain", 
				"pm": 700, 
				"lv": 25, 
				"r": 30, 
				"n": 3, 
				"fall": 60
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				250, 
				"%"
			]
		}
	}, 
	"r_thorn": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"poison"
		], 
		"type": "poison", 
		"reach": 100, 
		"icon": "E_r_thorn", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Thornhead", 
		"desc": "A barbed arrow for {weaponDamage} weapon damage as poison that leaves two stacks of Poison.", 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 1000, 
				"lv": 35, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10000, 
				350, 
				"%"
			]
		}
	}, 
	"r_gale": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"aoe", 
			"physical"
		], 
		"type": "physical", 
		"reach": 100, 
		"icon": "E_r_gale", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Gale Arrow", 
		"desc": "A shot that tears through every enemy in its path for {weaponDamage} weapon damage and shoves them back. Enemies farther than 6 m take {bonus} more.", 
		"cast": 100, 
		"knock": [
			60, 
			2
		], 
		"hits": [
			{
				"a": "all", 
				"pm": 550, 
				"lv": 20, 
				"vs": [
					[
						"e:far", 
						2500
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5500, 
				200, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"r_dead": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"physical"
		], 
		"type": "physical", 
		"reach": 110, 
		"icon": "S_r_deadeye", 
		"gain": 0, 
		"cost": 50, 
		"cd": 500, 
		"stand": 400, 
		"name": "Deadeye", 
		"desc": "Take aim and release: {weaponDamage} weapon damage. Consumes the target's Marks - each adds {bonus} damage.", 
		"cast": 110, 
		"hits": [
			{
				"a": "t", 
				"pm": 3200, 
				"lv": 100, 
				"eat": [
					"mark", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				32000, 
				1000, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			]
		}
	}, 
	"r_keg": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"fire", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "E_r_keg", 
		"gain": 0, 
		"cost": 60, 
		"cd": 1000, 
		"stand": 0, 
		"name": "Powder Keg", 
		"desc": "Lob a keg at the target. After {delay} it blows: {weaponDamage} weapon damage as fire to everything within 3 m, and it all burns.", 
		"cast": 100, 
		"zone": [
			1200, 
			1200
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 2400, 
				"lv": 80, 
				"r": 30, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				24000, 
				800, 
				"%"
			], 
			"delay": [
				12000, 
				0, 
				"s"
			]
		}
	}, 
	"r_hail": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"physical"
		], 
		"type": "physical", 
		"reach": 100, 
		"icon": "E_r_hail", 
		"gain": 0, 
		"cost": 70, 
		"cd": 1000, 
		"stand": 0, 
		"name": "Eightfold Volley", 
		"desc": "Eight arrows in a breath, each at a random enemy for {weaponDamage} weapon damage. Every arrow that finds a Marked enemy returns {focus} Focus.", 
		"cast": 100, 
		"hits": [
			{
				"a": "rand", 
				"pm": 620, 
				"lv": 21, 
				"n": 8, 
				"mana": [
					3, 
					"e:st:mark"
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6200, 
				210, 
				"%"
			], 
			"focus": [
				30000, 
				0, 
				"n"
			]
		}
	}, 
	"r_sting": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"poison"
		], 
		"type": "poison", 
		"reach": 100, 
		"icon": "E_r_sting", 
		"gain": 0, 
		"cost": 65, 
		"cd": 750, 
		"stand": 0, 
		"name": "Serpent's Kiss", 
		"desc": "A bolt for {weaponDamage} weapon damage as poison that makes the venom strike at once: the target's Poison is used up, and everything it still had to deal lands immediately, {bonus} stronger. Then the bolt leaves three fresh stacks.", 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 3000, 
				"lv": 95, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						3, 
						""
					]
				], 
				"burst": [
					"poison", 
					16000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				30000, 
				950, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"r_snare": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"trap"
		], 
		"type": "physical", 
		"reach": 120, 
		"icon": "E_r_snare", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"name": "Snare", 
		"desc": "Throw a venom-coated trap at the target: {weaponDamage} weapon damage to everything within 2.5 m; they are Snared, Poisoned and gain two Marks.", 
		"cast": 120, 
		"hits": [
			{
				"a": "splash", 
				"pm": 600, 
				"lv": 15, 
				"r": 25, 
				"st": [
					[
						"snare", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"mark", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6000, 
				150, 
				"%"
			]
		}
	}, 
	"r_hawk": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 14, 
		"tags": [
			"special", 
			"summon"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_r_hawk", 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"name": "Skyhunter", 
		"desc": "Call your sky hunter, a great dusk bat, for {duration}. It dives at a random enemy every 1.4 seconds for {weaponDamage} weapon damage and Marks it.", 
		"cast": 990, 
		"summon": [
			12000, 
			1400
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 700, 
				"lv": 25, 
				"st": [
					[
						"mark", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				250, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}
	}, 
	"r_flip": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_r_flip", 
		"gain": 0, 
		"cost": 0, 
		"cd": 14000, 
		"stand": 0, 
		"name": "Backflip", 
		"desc": "Used when an enemy comes within 3 m. Vault 4 m back and gain Vantage for {duration}: Attack Speed increased by {attackSpeed}, Critical Hit Chance by {critChance}.", 
		"cast": 30, 
		"back": 40, 
		"buffs": [
			"vantage"
		], 
		"tok": {
			"duration": [
				50000, 
				0, 
				"s"
			], 
			"attackSpeed": [
				2500, 
				100, 
				"%"
			], 
			"critChance": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"r_rain": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"poison", 
			"aoe", 
			"trap"
		], 
		"type": "poison", 
		"reach": 115, 
		"icon": "E_r_rain", 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"name": "Thornfall", 
		"desc": "Barbs rain on the target area for {duration}: every half second {weaponDamage} weapon damage as poison within 3 m, and everything there is Poisoned.", 
		"cast": 115, 
		"zone": [
			5000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 700, 
				"lv": 22, 
				"r": 30, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				220, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"r_decoy": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"trap"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "E_r_decoy", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Decoy", 
		"desc": "Set up a straw decoy for {duration}. Enemies waste their blows on it: you take {value} less damage. When it falls it blows up for {damage} weapon damage as fire within 3 m.", 
		"cast": 60, 
		"buffs": [
			"decoy"
		], 
		"tok": {
			"duration": [
				50000, 
				0, 
				"s"
			], 
			"value": [
				5000, 
				0, 
				"%"
			], 
			"damage": [
				20000, 
				700, 
				"%"
			]
		}
	}, 
	"r_kill": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"aoe", 
			"physical"
		], 
		"type": "physical", 
		"reach": 120, 
		"icon": "E_r_kill", 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"name": "Killzone", 
		"desc": "Call the shot: every enemy within 12 m takes {weaponDamage} weapon damage, gains three Marks and is Dazed.", 
		"cast": 120, 
		"hits": [
			{
				"a": "all", 
				"pm": 1000, 
				"lv": 30, 
				"st": [
					[
						"mark", 
						10000, 
						0, 
						3, 
						""
					], 
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10000, 
				300, 
				"%"
			]
		}
	}, 
	"m_cinder": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"fire"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "E_m_cinder", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Cinder", 
		"desc": "Flick a cinder at the target for {weaponDamage} weapon damage as fire. {chance} chance to set it Burning.", 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 27, 
				"st": [
					[
						"burn", 
						4000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				270, 
				"%"
			], 
			"chance": [
				4000, 
				0, 
				"%"
			]
		}
	}, 
	"m_rime": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"cold"
		], 
		"type": "cold", 
		"reach": 85, 
		"icon": "E_m_rime", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Rimeshard", 
		"desc": "A shard of rime for {weaponDamage} weapon damage as cold. {chance} chance to leave the target Chilled.", 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 850, 
				"lv": 30, 
				"st": [
					[
						"chill", 
						5000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8500, 
				300, 
				"%"
			], 
			"chance": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"m_arc": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"lightning"
		], 
		"type": "lightning", 
		"reach": 80, 
		"icon": "E_m_arc", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Arc", 
		"desc": "Lightning strikes the target for {weaponDamage} weapon damage and arcs to up to two more enemies - each arc at 70% of the last. Everything it touches is Charged.", 
		"cast": 80, 
		"hits": [
			{
				"a": "chain", 
				"pm": 650, 
				"lv": 22, 
				"r": 35, 
				"n": 3, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"fall": 70
			}
		], 
		"tok": {
			"weaponDamage": [
				6500, 
				220, 
				"%"
			]
		}
	}, 
	"m_prism": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"fire", 
			"cold", 
			"lightning"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "E_m_prism", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Prism Bolt", 
		"desc": "A bolt for {weaponDamage} weapon damage that turns with every cast: fire, then cold, then lightning - and leaves that element's mark (Burning, Chilled, Charged).", 
		"cast": 85, 
		"cycle": [
			"fire", 
			"cold", 
			"lightning"
		], 
		"hits": [
			{
				"a": "t", 
				"pm": 950, 
				"lv": 32, 
				"st_type": {
					"fire": "burn", 
					"cold": "chill", 
					"lightning": "static"
				}
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				320, 
				"%"
			]
		}
	}, 
	"m_pyre": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"fire", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "E_m_pyre", 
		"gain": 0, 
		"cost": 70, 
		"cd": 1500, 
		"stand": 300, 
		"name": "Pyre", 
		"desc": "A pillar of fire under the target: {weaponDamage} weapon damage as fire within 2.5 m, and everything it touches is Burning.", 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2500, 
				"lv": 84, 
				"r": 25, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				25000, 
				837, 
				"%"
			]
		}
	}, 
	"m_lance": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"cold"
		], 
		"type": "cold", 
		"reach": 100, 
		"icon": "E_m_lance", 
		"gain": 0, 
		"cost": 55, 
		"cd": 1000, 
		"stand": 300, 
		"name": "Glacier Lance", 
		"desc": "A lance of ice through every enemy in a line for {weaponDamage} weapon damage as cold. It Chills - and enemies that were already Chilled are Frozen.", 
		"cast": 100, 
		"hits": [
			{
				"a": "all", 
				"pm": 2000, 
				"lv": 67, 
				"st": [
					[
						"frozen", 
						10000, 
						0, 
						1, 
						"e:st:chill"
					], 
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				20000, 
				670, 
				"%"
			]
		}
	}, 
	"m_clap": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"lightning", 
			"aoe"
		], 
		"type": "lightning", 
		"reach": 80, 
		"icon": "E_m_clap", 
		"gain": 0, 
		"cost": 50, 
		"cd": 0, 
		"stand": 250, 
		"name": "Stormbreak", 
		"desc": "Thunder breaks over the target: {weaponDamage} weapon damage as lightning within 3 m. Everything is Charged, with a {chance} chance to be Staggered.", 
		"cast": 80, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2100, 
				"lv": 77, 
				"r": 30, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				21000, 
				770, 
				"%"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"m_conv": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"fire", 
			"cold", 
			"lightning", 
			"channel"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "E_m_conv", 
		"gain": 0, 
		"cost": 70, 
		"cd": 3000, 
		"stand": 0, 
		"name": "Convergence", 
		"desc": "Channel a beam for {duration} that turns with every pulse - fire, cold, lightning - hitting every enemy in its line for {weaponDamage} weapon damage and leaving that element's mark.", 
		"cast": 100, 
		"chan": [
			2400, 
			300
		], 
		"cycle": [
			"fire", 
			"cold", 
			"lightning"
		], 
		"hits": [
			{
				"a": "all", 
				"pm": 420, 
				"lv": 14, 
				"st_type": {
					"fire": "burn", 
					"cold": "chill", 
					"lightning": "static"
				}
			}
		], 
		"tok": {
			"weaponDamage": [
				4200, 
				140, 
				"%"
			], 
			"duration": [
				24000, 
				0, 
				"s"
			]
		}
	}, 
	"m_ring": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"cold", 
			"aoe"
		], 
		"type": "cold", 
		"reach": 100, 
		"icon": "E_m_ring", 
		"gain": 0, 
		"cost": 0, 
		"cd": 22000, 
		"stand": 0, 
		"name": "Rime Field", 
		"desc": "Frost creeps over the ground at the target for {duration}: every half second {weaponDamage} weapon damage as cold within 3.5 m and Chilled. When the field closes, everything still inside takes {damage2} and is Frozen.", 
		"cast": 100, 
		"zone": [
			4000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 250, 
				"lv": 8, 
				"r": 35, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"zend": [
			{
				"a": "splash", 
				"pm": 600, 
				"lv": 20, 
				"r": 35, 
				"st": [
					[
						"frozen", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				2500, 
				80, 
				"%"
			], 
			"damage2": [
				6000, 
				200, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"m_storm": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 14, 
		"tags": [
			"special", 
			"lightning", 
			"summon"
		], 
		"type": "lightning", 
		"reach": 990, 
		"icon": "E_m_storm", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Stormcell", 
		"desc": "A thundercloud follows you for {duration}. Every second it strikes a random enemy for {weaponDamage} weapon damage as lightning and leaves it Charged.", 
		"cast": 990, 
		"summon": [
			10000, 
			1000
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 500, 
				"lv": 18, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5000, 
				180, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"m_blink": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"lightning", 
			"aoe"
		], 
		"type": "lightning", 
		"reach": 30, 
		"icon": "E_m_blink", 
		"gain": 0, 
		"cost": 0, 
		"cd": 16000, 
		"stand": 0, 
		"name": "Blink", 
		"desc": "Used when an enemy comes within 2.5 m. The spot you leave discharges for {weaponDamage} weapon damage as lightning within 3 m; you reappear 5 m back and nothing can hurt you for 1.5 seconds.", 
		"cast": 25, 
		"back": 50, 
		"buffs": [
			"phase"
		], 
		"hits": [
			{
				"a": "near", 
				"pm": 1600, 
				"lv": 50, 
				"r": 30
			}
		], 
		"tok": {
			"weaponDamage": [
				16000, 
				500, 
				"%"
			]
		}
	}, 
	"m_meteor": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"fire", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "E_m_meteor", 
		"gain": 0, 
		"cost": 0, 
		"cd": 22000, 
		"stand": 0, 
		"name": "Skybreaker", 
		"desc": "Call a burning rock from the sky. After {delay} it lands on the target: {weaponDamage} weapon damage as fire within 3.5 m, and everything burns.", 
		"cast": 100, 
		"zone": [
			1400, 
			1400
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 4200, 
				"lv": 120, 
				"r": 35, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				42000, 
				1200, 
				"%"
			], 
			"delay": [
				14000, 
				0, 
				"s"
			]
		}
	}, 
	"m_ward": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"arcane", 
			"guard"
		], 
		"type": "arcane", 
		"reach": 990, 
		"icon": "E_m_ward", 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"name": "Spellward", 
		"desc": "Used below 75% Life. A barrier absorbs {shield} of Max HP for {duration}; while it holds you regain {mana} Mana every second.", 
		"cast": 990, 
		"hp_below": 75, 
		"buffs": [
			"spellward"
		], 
		"tok": {
			"shield": [
				3000, 
				120, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"mana": [
				60000, 
				0, 
				"n"
			]
		}
	}, 
	"m_cata": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"fire", 
			"cold", 
			"lightning", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "E_m_cata", 
		"gain": 0, 
		"cost": 0, 
		"cd": 34000, 
		"stand": 500, 
		"name": "Trinity Tide", 
		"desc": "Three waves roll over every enemy within 10 m - fire, then cold, then lightning - each for {weaponDamage} weapon damage, each leaving its mark and setting off the one before.", 
		"cast": 100, 
		"hits": [
			{
				"a": "all", 
				"pm": 1100, 
				"lv": 35, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "fire"
			}, 
			{
				"a": "all", 
				"pm": 1100, 
				"lv": 35, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}, 
			{
				"a": "all", 
				"pm": 1100, 
				"lv": 35, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}
		], 
		"tok": {
			"weaponDamage": [
				11000, 
				350, 
				"%"
			]
		}
	}, 
	"a_fang": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"physical", 
			"bleed"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "E_a_fang", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Twin Fang", 
		"desc": "Two quick cuts for {weaponDamage} weapon damage each, each with a {chance} chance to open a Bleeding wound. Grants 1 Combo.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 450, 
				"lv": 15, 
				"n": 2, 
				"st": [
					[
						"bleed", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				4500, 
				150, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"a_open": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"physical"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "E_a_open", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Opener", 
		"desc": "A thrust for {weaponDamage} weapon damage - {bonus} more against enemies above 80% Life. Grants 1 Combo.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 28, 
				"vs": [
					[
						"e:hp>:80", 
						8000
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				280, 
				"%"
			], 
			"bonus": [
				8000, 
				0, 
				"%"
			]
		}
	}, 
	"a_venom": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"poison"
		], 
		"type": "poison", 
		"reach": 12, 
		"icon": "E_a_venom", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Venom Fang", 
		"desc": "A coated blade for {weaponDamage} weapon damage as poison that leaves one stack of Poison. Grants 1 Combo - 2 on a critical hit.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 600, 
				"lv": 20, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"gen": [
					"combo", 
					1, 
					"crit"
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				6000, 
				200, 
				"%"
			]
		}
	}, 
	"a_flurry": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"aoe", 
			"physical"
		], 
		"type": "physical", 
		"reach": 40, 
		"icon": "E_a_flurry", 
		"gain": 5, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Shade Flurry", 
		"desc": "Three cuts out of the dark, each at a random enemy within 4 m for {weaponDamage} weapon damage. Grants 1 Combo.", 
		"cast": 15, 
		"hits": [
			{
				"a": "rand", 
				"pm": 420, 
				"lv": 14, 
				"n": 3
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				4200, 
				140, 
				"%"
			]
		}
	}, 
	"a_evis": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"finisher", 
			"physical"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "E_a_evis", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 250, 
		"name": "Eviscerate", 
		"desc": "Finisher. {weaponDamage} weapon damage, and {bonus} more for each Combo point spent. Enemies within 1.5 m of the target take {splash} of it.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1250, 
				"lv": 44
			}, 
			{
				"a": "others", 
				"pm": 500, 
				"lv": 18, 
				"r": 15
			}
		], 
		"spend": [
			"combo", 
			5000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				12500, 
				440, 
				"%"
			], 
			"bonus": [
				5000, 
				0, 
				"%"
			], 
			"splash": [
				4000, 
				0, 
				"%"
			]
		}
	}, 
	"a_fan": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"finisher", 
			"aoe", 
			"poison"
		], 
		"type": "poison", 
		"reach": 40, 
		"icon": "E_a_fan", 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 250, 
		"name": "Fan of Knives", 
		"desc": "Finisher. Venom-coated knives in every direction: {weaponDamage} weapon damage as poison within 4 m, {bonus} more per Combo point spent. Everything hit is Poisoned.", 
		"cast": 20, 
		"hits": [
			{
				"a": "near", 
				"pm": 700, 
				"lv": 25, 
				"r": 40, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			2800, 
			1
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				250, 
				"%"
			], 
			"bonus": [
				2800, 
				0, 
				"%"
			]
		}
	}, 
	"a_rupture": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"finisher", 
			"bleed", 
			"physical"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "E_a_rupture", 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 250, 
		"name": "Rupture", 
		"desc": "Finisher. Tear the wound open: {weaponDamage} weapon damage, {bonus} more per Combo point spent, and one stack of Ruptured for each point - {damage} weapon damage per stack every second.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 600, 
				"lv": 24, 
				"st": [
					[
						"rupture", 
						10000, 
						0, 
						-1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			1000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				6000, 
				240, 
				"%"
			], 
			"damage": [
				3200, 
				120, 
				"%"
			], 
			"bonus": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"a_coup": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"finisher", 
			"physical"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "E_a_coup", 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 250, 
		"name": "Coup de Grace", 
		"desc": "Finisher. {weaponDamage} weapon damage, {bonus} more per Combo point spent. Afterwards the target dies if it is below 6% Life - 2% more per point (not bosses).", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1400, 
				"lv": 50, 
				"exec": [
					6, 
					2
				]
			}
		], 
		"spend": [
			"combo", 
			4000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				14000, 
				500, 
				"%"
			], 
			"bonus": [
				4000, 
				0, 
				"%"
			]
		}
	}, 
	"a_smoke": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"shadow", 
			"aoe", 
			"poison"
		], 
		"type": "poison", 
		"reach": 40, 
		"icon": "E_a_smoke", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"name": "Smoke Bomb", 
		"desc": "Poisoned smoke bursts around you: {weaponDamage} weapon damage as poison within 4 m; they are Blinded and Poisoned. You are Veiled - your next Strike is an Ambush.", 
		"cast": 20, 
		"hits": [
			{
				"a": "near", 
				"pm": 300, 
				"lv": 10, 
				"r": 40, 
				"st": [
					[
						"blind", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			"veil"
		], 
		"tok": {
			"weaponDamage": [
				3000, 
				100, 
				"%"
			]
		}
	}, 
	"a_step": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 14, 
		"tags": [
			"special", 
			"shadow", 
			"physical"
		], 
		"type": "physical", 
		"reach": 90, 
		"icon": "E_a_step", 
		"gain": 0, 
		"cost": 0, 
		"cd": 8000, 
		"stand": 0, 
		"name": "Shadowstep", 
		"desc": "Step through the dark to the farthest enemy within 9 m, sweeping everything in your path along, and strike it for {weaponDamage} weapon damage. Grants 2 Combo; you arrive Veiled.", 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "t", 
				"pm": 1600, 
				"lv": 55
			}
		], 
		"buffs": [
			"veil", 
			[
				"combo", 
				2
			]
		], 
		"tok": {
			"weaponDamage": [
				16000, 
				550, 
				"%"
			]
		}
	}, 
	"a_cuts": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"aoe", 
			"physical", 
			"bleed", 
			"channel"
		], 
		"type": "physical", 
		"reach": 40, 
		"icon": "E_a_cuts", 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"name": "Thousand Cuts", 
		"desc": "A blur of blades for {duration}: ten cuts, each at a random enemy within 4 m for {weaponDamage} weapon damage, each with a {chance} chance to leave it Bleeding. Grants 3 Combo.", 
		"cast": 20, 
		"chan": [
			2000, 
			200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 380, 
				"lv": 12, 
				"st": [
					[
						"bleed", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				3
			]
		], 
		"tok": {
			"weaponDamage": [
				3800, 
				120, 
				"%"
			], 
			"duration": [
				20000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"a_echo": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"shadow"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_a_echo", 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"name": "Umbral Echo", 
		"desc": "For {duration} a shadow stands beside you and repeats every Finisher at {echo} strength.", 
		"cast": 30, 
		"buffs": [
			"umbral"
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$echo"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:buff:umbral"
				]
			}
		], 
		"tok": {
			"duration": [
				80000, 
				2000, 
				"s"
			], 
			"echo": [
				6000, 
				200, 
				"%"
			]
		}
	}, 
	"a_slip": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"shadow"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_a_slip", 
		"gain": 0, 
		"cost": 0, 
		"cd": 16000, 
		"stand": 0, 
		"name": "Riposte", 
		"desc": "For 3 seconds your Dodge Chance is increased by {dodge}. Every dodge is answered: {damage} weapon damage to the attacker and 1 Combo.", 
		"cast": 20, 
		"buffs": [
			"riposte"
		], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"t", 
						0
					], 
					[
						"buff", 
						"combo", 
						1
					]
				], 
				"if": [
					"h:buff:riposte"
				]
			}
		], 
		"tok": {
			"dodge": [
				6000, 
				0, 
				"%"
			], 
			"damage": [
				14000, 
				500, 
				"%"
			]
		}
	}, 
	"a_reap": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"shadow"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_a_reap", 
		"gain": 0, 
		"cost": 0, 
		"cd": 40000, 
		"stand": 0, 
		"name": "Reaper's Hour", 
		"desc": "For 8 seconds Critical Hit Damage is increased by {critDamage}. Every kill restores {energy} Energy and grants 1 Combo.", 
		"cast": 30, 
		"buffs": [
			"reaper"
		], 
		"rules": [
			{
				"on": "kill", 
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
				"if": [
					"h:buff:reaper"
				]
			}
		], 
		"tok": {
			"critDamage": [
				5000, 
				200, 
				"%"
			], 
			"energy": [
				150000, 
				0, 
				"n"
			]
		}
	}, 
	"mk_fist": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "E_mk_fist", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Stone Fist", 
		"desc": "A punch like a falling rock for {weaponDamage} weapon damage, and the target trembles. Every third Stone Fist cracks the ground: {damage2} to up to three enemies within 2.5 m, and they tremble.", 
		"cast": 10, 
		"nth": 3, 
		"hits": [
			{
				"a": "t", 
				"pm": 960, 
				"lv": 32, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "else"
			}, 
			{
				"a": "near", 
				"pm": 1360, 
				"lv": 52, 
				"max": 3, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				9600, 
				320, 
				"%"
			], 
			"damage2": [
				13600, 
				520, 
				"%"
			]
		}
	}, 
	"mk_stomp": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"aoe", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "E_mk_stomp", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Stomp", 
		"desc": "Stamp the ground: {weaponDamage} weapon damage to everything within 2.5 m. All of it trembles, with a {chance} chance to be Staggered.", 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 650, 
				"lv": 24, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6500, 
				240, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"mk_hurl": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 70, 
		"icon": "E_mk_hurl", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Boulder Toss", 
		"desc": "Tear a boulder from the ground and hurl it at an enemy up to 7 m away: {weaponDamage} weapon damage and two stacks of Trembling. It shatters on impact - the shards hit everything within 2 m for {damage2}, and it trembles.", 
		"cast": 70, 
		"hits": [
			{
				"a": "t", 
				"pm": 1200, 
				"lv": 42, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}, 
			{
				"a": "others", 
				"pm": 500, 
				"lv": 18, 
				"r": 20, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				12000, 
				420, 
				"%"
			], 
			"damage2": [
				5000, 
				180, 
				"%"
			]
		}
	}, 
	"mk_break": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "E_mk_break", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Bonebreaker", 
		"desc": "A crushing blow for {weaponDamage} weapon damage - {bonus} more against an enemy that is Dazed, Staggered or Stunned. It trembles and is Sundered.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 1350, 
				"lv": 48, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"vs": [
					[
						"e:ctl", 
						6000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				13500, 
				480, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"mk_shatter": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"quake", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "E_mk_shatter", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 300, 
		"name": "Earthshatter", 
		"desc": "Drive both fists into the ground at the target: {weaponDamage} weapon damage to it and every enemy within 1.5 m, and they are Staggered. Shatters their Trembling: each stack adds {bonus} damage.", 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2500, 
				"lv": 90, 
				"r": 15, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				25000, 
				900, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"mk_fissure": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 60, 
		"icon": "E_mk_fissure", 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 300, 
		"name": "Fissure", 
		"desc": "Split the earth open: {weaponDamage} weapon damage to every enemy within 6 m, and they are Dazed. Shatters their Trembling: each stack adds {bonus} damage.", 
		"cast": 60, 
		"hits": [
			{
				"a": "all", 
				"pm": 1700, 
				"lv": 65, 
				"st": [
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					2500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				17000, 
				650, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"mk_pillar": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 70, 
		"icon": "E_mk_pillar", 
		"gain": 0, 
		"cost": 55, 
		"cd": 0, 
		"stand": 0, 
		"name": "Stone Pillar", 
		"desc": "A pillar of rock bursts out under the target: {weaponDamage} weapon damage within 3 m, and everything there is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"cast": 70, 
		"zone": [
			700, 
			700
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 3000, 
				"lv": 110, 
				"r": 30, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				30000, 
				1100, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"mk_mountain": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 80, 
		"icon": "E_mk_mountain", 
		"gain": 0, 
		"cost": 70, 
		"cd": 0, 
		"stand": 400, 
		"name": "Mountainfall", 
		"desc": "Rip a peak from the earth and bring it down on the target. After {delay} it lands: {weaponDamage} weapon damage within 4.5 m, and everything is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"cast": 80, 
		"zone": [
			1100, 
			1100
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 4200, 
				"lv": 150, 
				"r": 45, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				42000, 
				1500, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			], 
			"delay": [
				11000, 
				0, 
				"s"
			]
		}
	}, 
	"mk_skin": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"guard", 
			"earth"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_mk_skin", 
		"gain": 0, 
		"cost": 0, 
		"cd": 22000, 
		"stand": 0, 
		"name": "Granite Skin", 
		"desc": "Your skin turns to stone: a barrier of {shield} of Max HP for {duration}. When it breaks or fades it bursts into shards: {damage} weapon damage within 3 m, and everything there trembles.", 
		"cast": 30, 
		"buffs": [
			"granite"
		], 
		"tok": {
			"shield": [
				3200, 
				120, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"damage": [
				18000, 
				700, 
				"%"
			]
		}
	}, 
	"mk_charge": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 14, 
		"tags": [
			"special", 
			"aoe", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 90, 
		"icon": "E_mk_charge", 
		"gain": 0, 
		"cost": 0, 
		"cd": 15000, 
		"stand": 300, 
		"name": "Avalanche Charge", 
		"desc": "Charge the farthest enemy within 9 m like a landslide, sweeping everything in your path along: {weaponDamage} weapon damage within 3 m where you stop. Everything there is Stunned and gains two stacks of Trembling.", 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "near", 
				"pm": 2000, 
				"lv": 75, 
				"r": 30, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				20000, 
				750, 
				"%"
			]
		}
	}, 
	"mk_spikes": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"aoe", 
			"physical", 
			"earth"
		], 
		"type": "physical", 
		"reach": 80, 
		"icon": "E_mk_spikes", 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"name": "Earthspikes", 
		"desc": "Spikes of stone break through the ground at the target for {duration}: every half second {weaponDamage} weapon damage within 3 m and a stack of Trembling. Then the field erupts for {damage2} and Staggers.", 
		"cast": 80, 
		"zone": [
			3000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 500, 
				"lv": 18, 
				"r": 30, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"zend": [
			{
				"a": "splash", 
				"pm": 1600, 
				"lv": 60, 
				"r": 30, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5000, 
				180, 
				"%"
			], 
			"damage2": [
				16000, 
				600, 
				"%"
			], 
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"mk_golem": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"summon", 
			"earth"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_mk_golem", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Stone Sentinel", 
		"desc": "Raise a sentinel of rock beside you for {duration}. Every 1.5 seconds it slams a random enemy for {weaponDamage} weapon damage and leaves two stacks of Trembling.", 
		"cast": 990, 
		"summon": [
			12000, 
			1500
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 1000, 
				"lv": 35, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10000, 
				350, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}
	}, 
	"mk_echo": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"earth"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_mk_echo", 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"name": "Echoing Earth", 
		"desc": "For {duration} the earth answers you: every Quake strikes a second time at {echo} strength.", 
		"cast": 30, 
		"buffs": [
			"echo_earth"
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$echo"
					]
				], 
				"sel": "tag:quake", 
				"if": [
					"h:buff:echo_earth"
				]
			}
		], 
		"tok": {
			"duration": [
				80000, 
				2000, 
				"s"
			], 
			"echo": [
				5000, 
				200, 
				"%"
			]
		}
	}, 
	"mk_titan": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"earth"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_mk_titan", 
		"gain": 0, 
		"cost": 0, 
		"cd": 40000, 
		"stand": 0, 
		"name": "Titan Form", 
		"desc": "Become a titan of stone for {duration}: you deal {value} more damage, move {move} faster, and every Strike adds another stack of Trembling.", 
		"cast": 30, 
		"buffs": [
			"titan"
		], 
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
				"if": [
					"h:buff:titan"
				]
			}
		], 
		"tok": {
			"duration": [
				100000, 
				2000, 
				"s"
			], 
			"value": [
				2500, 
				100, 
				"%"
			], 
			"move": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"el_spark": {
		"cls": "elementalist", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"prism"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "E_el_spark", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Prism Spark", 
		"desc": "A spark for {weaponDamage} weapon damage that turns with every cast - fire, cold, lightning, poison - and leaves that element's mark.", 
		"cast": 85, 
		"cycle": [
			"fire", 
			"cold", 
			"lightning", 
			"poison"
		], 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 27, 
				"st_type": {
					"fire": "burn", 
					"cold": "chill", 
					"lightning": "static", 
					"poison": "poison"
				}
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				270, 
				"%"
			]
		}
	}, 
	"el_frostfire": {
		"cls": "elementalist", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"fire", 
			"cold"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "E_el_frostfire", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Frostfire Bolt", 
		"desc": "A bolt of fire wrapped in frost: {weaponDamage} weapon damage as fire, then {weaponDamage} as cold. Each half has a {chance} chance to leave its mark - and the cold sets off a Burning target's Thermal Shock.", 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 450, 
				"lv": 15, 
				"st": [
					[
						"burn", 
						5000, 
						0, 
						1, 
						""
					]
				], 
				"type": "fire"
			}, 
			{
				"a": "t", 
				"pm": 450, 
				"lv": 15, 
				"st": [
					[
						"chill", 
						5000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}
		], 
		"tok": {
			"weaponDamage": [
				4500, 
				150, 
				"%"
			], 
			"chance": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"el_venomarc": {
		"cls": "elementalist", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"lightning", 
			"poison"
		], 
		"type": "lightning", 
		"reach": 80, 
		"icon": "E_el_venomarc", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Venom Arc", 
		"desc": "Green lightning strikes the target for {weaponDamage} weapon damage and arcs to up to two more - each arc at 70% of the last. Everything it touches is Charged and Poisoned.", 
		"cast": 80, 
		"hits": [
			{
				"a": "chain", 
				"pm": 600, 
				"lv": 20, 
				"r": 35, 
				"n": 3, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"fall": 70
			}
		], 
		"tok": {
			"weaponDamage": [
				6000, 
				200, 
				"%"
			]
		}
	}, 
	"el_orbs": {
		"strikes_all": true, 
		"cls": "elementalist", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"fire", 
			"cold", 
			"lightning", 
			"poison"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "E_el_orbs", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Orbit of Elements", 
		"desc": "The four orbs leave your ring and strike random enemies: fire, cold, lightning and poison, each for {weaponDamage} weapon damage and each with its mark.", 
		"cast": 85, 
		"hits": [
			{
				"a": "rand", 
				"pm": 300, 
				"lv": 10, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "fire"
			}, 
			{
				"a": "rand", 
				"pm": 300, 
				"lv": 10, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}, 
			{
				"a": "rand", 
				"pm": 300, 
				"lv": 10, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}, 
			{
				"a": "rand", 
				"pm": 300, 
				"lv": 10, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "poison"
			}
		], 
		"tok": {
			"weaponDamage": [
				3000, 
				100, 
				"%"
			]
		}
	}, 
	"el_erupt": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"fire", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "E_el_erupt", 
		"gain": 0, 
		"cost": 60, 
		"cd": 1500, 
		"stand": 300, 
		"name": "Magma Burst", 
		"desc": "The ground under the target bursts open: {weaponDamage} weapon damage as fire within 2.5 m, and everything there is Burning.", 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2400, 
				"lv": 81, 
				"r": 25, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				24000, 
				806, 
				"%"
			]
		}
	}, 
	"el_spire": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"cold", 
			"aoe"
		], 
		"type": "cold", 
		"reach": 90, 
		"icon": "E_el_spire", 
		"gain": 0, 
		"cost": 55, 
		"cd": 1200, 
		"stand": 300, 
		"name": "Frost Spire", 
		"desc": "A spire of ice erupts beneath the target: {weaponDamage} weapon damage as cold within 2.5 m. Everything is Chilled - and what already was is Frozen.", 
		"cast": 90, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2200, 
				"lv": 74, 
				"r": 25, 
				"st": [
					[
						"frozen", 
						10000, 
						0, 
						1, 
						"e:st:chill"
					], 
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22000, 
				740, 
				"%"
			]
		}
	}, 
	"el_plague": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"poison", 
			"lightning", 
			"aoe"
		], 
		"type": "poison", 
		"reach": 85, 
		"icon": "E_el_plague", 
		"gain": 0, 
		"cost": 60, 
		"cd": 0, 
		"stand": 300, 
		"name": "Plaguestorm", 
		"desc": "A poisonous storm breaks over the target: {weaponDamage} weapon damage as poison within 3 m with two stacks of Poison, then {weaponDamage} as lightning that leaves everything Charged.", 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 1100, 
				"lv": 38, 
				"r": 30, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						2, 
						""
					]
				], 
				"type": "poison"
			}, 
			{
				"a": "splash", 
				"pm": 1100, 
				"lv": 38, 
				"r": 30, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}
		], 
		"tok": {
			"weaponDamage": [
				11000, 
				380, 
				"%"
			]
		}
	}, 
	"el_conflux": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"fire", 
			"cold", 
			"lightning", 
			"poison", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "E_el_conflux", 
		"gain": 0, 
		"cost": 75, 
		"cd": 3000, 
		"stand": 500, 
		"name": "Elemental Conflux", 
		"desc": "All four elements crash into every enemy within 10 m, one after the other - fire, cold, lightning, poison - each for {weaponDamage} weapon damage and each leaving its mark, setting off every reaction on the way.", 
		"cast": 100, 
		"hits": [
			{
				"a": "all", 
				"pm": 800, 
				"lv": 26, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "fire"
			}, 
			{
				"a": "all", 
				"pm": 800, 
				"lv": 26, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}, 
			{
				"a": "all", 
				"pm": 800, 
				"lv": 26, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}, 
			{
				"a": "all", 
				"pm": 800, 
				"lv": 26, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "poison"
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				260, 
				"%"
			]
		}
	}, 
	"el_ring": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"prism", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 90, 
		"icon": "E_el_ring", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"name": "Ring of Seasons", 
		"desc": "A ring of the seasons turns on the ground at the target for {duration}: every half second {weaponDamage} weapon damage within 3 m, turning with every pulse - fire, cold, lightning, poison - and leaving that element's mark.", 
		"cast": 90, 
		"zone": [
			4000, 
			500
		], 
		"cycle": [
			"fire", 
			"cold", 
			"lightning", 
			"poison"
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 300, 
				"lv": 10, 
				"r": 30, 
				"st_type": {
					"fire": "burn", 
					"cold": "chill", 
					"lightning": "static", 
					"poison": "poison"
				}
			}
		], 
		"tok": {
			"weaponDamage": [
				3000, 
				100, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"el_ward": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 14, 
		"tags": [
			"special", 
			"lightning", 
			"guard"
		], 
		"type": "lightning", 
		"reach": 990, 
		"icon": "E_el_ward", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Prismatic Ward", 
		"desc": "Used below 75% Life. A barrier absorbs {shield} of Max HP for {duration}. When it breaks or fades it discharges for {damage} weapon damage as lightning within 3 m and Charges everything there.", 
		"cast": 990, 
		"hp_below": 75, 
		"buffs": [
			"prism_ward"
		], 
		"tok": {
			"shield": [
				3000, 
				120, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"damage": [
				18000, 
				700, 
				"%"
			]
		}
	}, 
	"el_flame": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"fire", 
			"summon"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "E_el_flame", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Living Flame", 
		"desc": "A flame spirit dances around you for {duration}. Every 1.2 seconds it lashes a random enemy for {weaponDamage} weapon damage as fire and sets it Burning.", 
		"cast": 990, 
		"summon": [
			12000, 
			1200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 750, 
				"lv": 28, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7500, 
				275, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}
	}, 
	"el_shift": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"prism"
		], 
		"type": "cold", 
		"reach": 990, 
		"icon": "E_el_shift", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"name": "Elemental Shift", 
		"desc": "Used when an enemy comes within 3 m. Become wind and reappear 4 m back - tuned to all four elements at once, you turn Prismatic on the spot.", 
		"cast": 30, 
		"back": 40, 
		"buffs": [
			"att_fire", 
			"att_cold", 
			"att_storm", 
			"att_venom"
		], 
		"tok": {}
	}, 
	"el_hail": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"cold", 
			"lightning", 
			"aoe"
		], 
		"type": "cold", 
		"reach": 100, 
		"icon": "E_el_hail", 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"name": "Thunderhail", 
		"desc": "Hail and lightning lash the target area for {duration}: every half second {weaponDamage} weapon damage as cold and {weaponDamage} as lightning within 3.5 m. Everything there is Chilled and Charged - and Shatters.", 
		"cast": 100, 
		"zone": [
			4000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 220, 
				"lv": 8, 
				"r": 35, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}, 
			{
				"a": "splash", 
				"pm": 220, 
				"lv": 8, 
				"r": 35, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}
		], 
		"tok": {
			"weaponDamage": [
				2200, 
				80, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"el_avatar": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"prism"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "E_el_avatar", 
		"gain": 0, 
		"cost": 0, 
		"cd": 40000, 
		"stand": 0, 
		"name": "Avatar of the Elements", 
		"desc": "Become the storm itself for {duration}: you deal {value} more damage, and every second cast tunes you to all four elements.", 
		"cast": 85, 
		"buffs": [
			"avatar"
		], 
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
				"if": [
					"h:buff:avatar"
				], 
				"nth": 20000
			}
		], 
		"tok": {
			"duration": [
				100000, 
				2000, 
				"s"
			], 
			"value": [
				2500, 
				100, 
				"%"
			]
		}
	}, 
	"k_squire": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 6, 
		"tags": [
			"strong", 
			"summon", 
			"physical"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_k_squire", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 0, 
		"name": "Spectral Squires", 
		"desc": "Call a spectral squire to your side for {duration} - up to three at once. Each strikes your target every 1.3 seconds for {weaponDamage} weapon damage.", 
		"cast": 990, 
		"summon": [
			10000, 
			1300
		], 
		"smax": 3, 
		"hits": [
			{
				"a": "t", 
				"pm": 450, 
				"lv": 16
			}
		], 
		"tok": {
			"weaponDamage": [
				4500, 
				160, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"k_legion": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 24, 
		"tags": [
			"special", 
			"summon", 
			"physical"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_k_legion", 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"name": "Phantom Legion", 
		"desc": "A legion of phantom blades fights beside you for {duration}. Every 1.2 seconds three of them strike random enemies for {weaponDamage} weapon damage each.", 
		"cast": 990, 
		"summon": [
			10000, 
			1200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 400, 
				"lv": 14, 
				"n": 3
			}
		], 
		"tok": {
			"weaponDamage": [
				4000, 
				140, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"r_ballista": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 6, 
		"tags": [
			"strong", 
			"summon", 
			"physical"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_r_ballista", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 0, 
		"name": "Ballista", 
		"desc": "Roll out a ballista behind you for {duration} - up to two at once. Each fires a bolt at your target every 1.5 seconds for {weaponDamage} weapon damage that pierces on: {pierce} to everything within 2 m behind it.", 
		"cast": 990, 
		"summon": [
			12000, 
			1500
		], 
		"smax": 2, 
		"hits": [
			{
				"a": "t", 
				"pm": 750, 
				"lv": 26
			}, 
			{
				"a": "others", 
				"pm": 300, 
				"lv": 10, 
				"r": 20
			}
		], 
		"tok": {
			"weaponDamage": [
				7500, 
				260, 
				"%"
			], 
			"pierce": [
				3000, 
				100, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}
	}, 
	"r_bear": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 24, 
		"tags": [
			"special", 
			"summon", 
			"physical", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_r_bear", 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"name": "Treant Guardian", 
		"desc": "An ancient treant walks beside you for {duration}. Every 2 seconds it smashes your target and everything within 2 m for {weaponDamage} weapon damage, with a {chance} chance to Stun.", 
		"cast": 990, 
		"summon": [
			15000, 
			2000
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 1300, 
				"lv": 45, 
				"r": 20, 
				"st": [
					[
						"stun", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				13000, 
				450, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"m_imps": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 6, 
		"tags": [
			"strong", 
			"summon", 
			"fire"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "E_m_imps", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 0, 
		"name": "Ember Imps", 
		"desc": "Conjure an imp for {duration} - up to four at once. Each hurls a bolt at a random enemy every 1.1 seconds for {weaponDamage} weapon damage as fire, with a {chance} chance to leave it Burning.", 
		"cast": 990, 
		"summon": [
			10000, 
			1100
		], 
		"smax": 4, 
		"hits": [
			{
				"a": "rand", 
				"pm": 320, 
				"lv": 11, 
				"st": [
					[
						"burn", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				3200, 
				110, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"m_colossus": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 26, 
		"tags": [
			"special", 
			"summon", 
			"fire", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "E_m_colossus", 
		"gain": 0, 
		"cost": 0, 
		"cd": 32000, 
		"stand": 0, 
		"name": "Ember Colossus", 
		"desc": "Raise a colossus of living stone and flame for {duration}. Every 1.8 seconds it slams your target and everything within 2.5 m for {weaponDamage} weapon damage as fire and sets them Burning.", 
		"cast": 990, 
		"summon": [
			15000, 
			1800
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 1100, 
				"lv": 40, 
				"r": 25, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				11000, 
				400, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			]
		}
	}, 
	"a_shades": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 6, 
		"tags": [
			"strong", 
			"summon", 
			"shadow", 
			"physical"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_a_shades", 
		"gain": 0, 
		"cost": 25, 
		"cd": 0, 
		"stand": 0, 
		"name": "Shade Blades", 
		"desc": "Split off a shade for {duration} - up to three at once. Each stabs your target every 0.9 seconds for {weaponDamage} weapon damage.", 
		"cast": 990, 
		"summon": [
			8000, 
			900
		], 
		"smax": 3, 
		"hits": [
			{
				"a": "t", 
				"pm": 380, 
				"lv": 13
			}
		], 
		"tok": {
			"weaponDamage": [
				3800, 
				130, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"a_ravens": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 20, 
		"tags": [
			"special", 
			"summon", 
			"shadow", 
			"physical"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_a_ravens", 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"name": "Blood Bats", 
		"desc": "A swarm of blood bats circles you for {duration}. Every 0.8 seconds one dives at a random enemy for {weaponDamage} weapon damage, with a {chance} chance to make it Bleed.", 
		"cast": 990, 
		"summon": [
			10000, 
			800
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 350, 
				"lv": 12, 
				"st": [
					[
						"bleed", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				3500, 
				120, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"mk_spirits": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 6, 
		"tags": [
			"strong", 
			"summon", 
			"earth", 
			"physical"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_mk_spirits", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 0, 
		"name": "Stone Spirits", 
		"desc": "Wake a stone spirit for {duration} - up to three at once. Each pounds your target every 1.3 seconds for {weaponDamage} weapon damage and makes it Tremble.", 
		"cast": 990, 
		"summon": [
			12000, 
			1300
		], 
		"smax": 3, 
		"hits": [
			{
				"a": "t", 
				"pm": 450, 
				"lv": 16, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				4500, 
				160, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}
	}, 
	"el_wisps": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 6, 
		"tags": [
			"strong", 
			"summon", 
			"lightning"
		], 
		"type": "lightning", 
		"reach": 990, 
		"icon": "E_el_wisps", 
		"gain": 0, 
		"cost": 28, 
		"cd": 0, 
		"stand": 0, 
		"name": "Aether Oozes", 
		"desc": "Spawn an aether ooze for {duration} - up to four at once. Each zaps a random enemy every second for {weaponDamage} weapon damage as lightning and leaves it Charged.", 
		"cast": 990, 
		"summon": [
			10000, 
			1000
		], 
		"smax": 4, 
		"hits": [
			{
				"a": "rand", 
				"pm": 300, 
				"lv": 11, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				3000, 
				110, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}
}

const CLASS_ABILITIES: = {
	"knight": [
		"k_hew", 
		"k_rivet", 
		"k_arc", 
		"k_kindle", 
		"k_split", 
		"k_tremor", 
		"k_tempest", 
		"k_oath", 
		"k_banner", 
		"k_aegis", 
		"k_leash", 
		"k_leap", 
		"k_stand", 
		"k_exec", 
		"k_squire", 
		"k_legion", 
		"k_guard", 
		"k_windup", 
		"k_knell", 
		"k_skewer"
	], 
	"ranger": [
		"r_quick", 
		"r_split", 
		"r_thorn", 
		"r_gale", 
		"r_dead", 
		"r_keg", 
		"r_hail", 
		"r_sting", 
		"r_snare", 
		"r_hawk", 
		"r_flip", 
		"r_rain", 
		"r_decoy", 
		"r_kill", 
		"r_ballista", 
		"r_bear", 
		"r_quarry"
	], 
	"mage": [
		"m_cinder", 
		"m_rime", 
		"m_arc", 
		"m_prism", 
		"m_pyre", 
		"m_lance", 
		"m_clap", 
		"m_conv", 
		"m_ring", 
		"m_storm", 
		"m_blink", 
		"m_meteor", 
		"m_ward", 
		"m_cata", 
		"m_imps", 
		"m_colossus", 
		"m_surge", 
		"m_sling"
	], 
	"assassin": [
		"a_fang", 
		"a_open", 
		"a_venom", 
		"a_flurry", 
		"a_evis", 
		"a_fan", 
		"a_rupture", 
		"a_coup", 
		"a_smoke", 
		"a_step", 
		"a_cuts", 
		"a_echo", 
		"a_slip", 
		"a_reap", 
		"a_shades", 
		"a_ravens", 
		"a_hemo", 
		"a_dance"
	], 
	"monk": [
		"mk_fist", 
		"mk_stomp", 
		"mk_hurl", 
		"mk_break", 
		"mk_shatter", 
		"mk_fissure", 
		"mk_pillar", 
		"mk_mountain", 
		"mk_skin", 
		"mk_charge", 
		"mk_spikes", 
		"mk_golem", 
		"mk_echo", 
		"mk_titan", 
		"mk_spirits", 
		"mk_rising", 
		"mk_pendulum"
	], 
	"elementalist": [
		"el_spark", 
		"el_frostfire", 
		"el_venomarc", 
		"el_orbs", 
		"el_erupt", 
		"el_spire", 
		"el_plague", 
		"el_conflux", 
		"el_ring", 
		"el_ward", 
		"el_flame", 
		"el_shift", 
		"el_hail", 
		"el_avatar", 
		"el_wisps", 
		"el_release", 
		"el_twin"
	], 
	"doomcaller": [
		"wb_cleave", 
		"wb_talon", 
		"wb_crack", 
		"wb_swing", 
		"wb_thrust", 
		"wb_bite", 
		"wb_bash", 
		"wb_sweep", 
		"wb_claw", 
		"wb_fang", 
		"wb_phoenix", 
		"wb_spiral", 
		"wb_wing", 
		"wb_sky", 
		"wb_rift", 
		"wb_breath", 
		"wb_charge", 
		"wb_cata", 
		"wb_roar", 
		"wb_ward", 
		"wb_brand", 
		"wb_ash", 
		"wb_gale", 
		"wb_form", 
		"wb_bell", 
		"wb_vow"
	]
}

const STATUS: = {
	"quarry": {
		"name": "Quarry", 
		"desc": "Hunted: takes {value} more damage. When it dies, Quarry is ready again.", 
		"kind": "amp", 
		"type": "", 
		"pct": 25, 
		"ms": 10000, 
		"max": 1, 
		"icon": "S_Bow10", 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"knell": {
		"name": "Knell", 
		"desc": "Rung like a bell. At {at} rings it tolls: {toll} weapon damage to it and everything within 2.8 m, and each of them rings once more.", 
		"kind": "amp", 
		"type": "", 
		"pct": 0, 
		"ms": 6000, 
		"max": 3, 
		"icon": "S_Light02", 
		"full": {
			"at": 3, 
			"pm": 650, 
			"r": 28, 
			"type": "physical", 
			"st": "knell", 
			"reset": true
		}, 
		"tok": {
			"at": [
				30000, 
				0, 
				"n"
			], 
			"toll": [
				6500, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"impale": {
		"name": "Impaled", 
		"desc": "Pinned on the spear: takes {value} more physical damage. The next skill yanks it onto its target.", 
		"kind": "amp", 
		"type": "physical", 
		"pct": 5, 
		"ms": 6000, 
		"max": 1, 
		"icon": "S_Sword19", 
		"tok": {
			"value": [
				500, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"vulnerable": {
		"name": "Vulnerable", 
		"desc": "Takes 30% more damage.", 
		"kind": "vuln", 
		"ms": 4000, 
		"pct": 30, 
		"max": 1, 
		"icon": "S_Shadow14", 
		"tok": {
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"bleed": {
		"name": "Bleeding", 
		"desc": "Loses {damage} weapon damage as physical damage every second.", 
		"kind": "dot", 
		"type": "physical", 
		"ms": 5000, 
		"iv": 1000, 
		"pm": 400, 
		"max": 1, 
		"carry": true, 
		"icon": "S_Sword07", 
		"tok": {
			"damage": [
				4000, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"rupture": {
		"name": "Ruptured", 
		"desc": "A torn wound: {damage} weapon damage as physical damage every second for each stack.", 
		"kind": "dot", 
		"type": "physical", 
		"ms": 6000, 
		"iv": 1000, 
		"pm": 320, 
		"pm_lv": 12, 
		"max": 5, 
		"icon": "S_Sword15", 
		"tok": {
			"damage": [
				3200, 
				120, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"burn": {
		"name": "Burning", 
		"desc": "Takes {damage} weapon damage as fire damage twice a second for each stack (up to 3). A cold hit sets off Thermal Shock.", 
		"kind": "dot", 
		"type": "fire", 
		"ms": 4000, 
		"iv": 500, 
		"pm": 220, 
		"max": 3, 
		"icon": "S_Fire03", 
		"react": {
			"cold": "thermal"
		}, 
		"tok": {
			"damage": [
				2200, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"poison": {
		"name": "Poisoned", 
		"desc": "Takes {damage} weapon damage as poison damage every second for each stack (up to 8).", 
		"kind": "dot", 
		"type": "poison", 
		"ms": 6000, 
		"iv": 1000, 
		"pm": 300, 
		"pm_lv": 11, 
		"max": 8, 
		"icon": "S_Poison01", 
		"tok": {
			"damage": [
				3000, 
				110, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"stun": {
		"name": "Stunned", 
		"desc": "Cannot move or act.", 
		"kind": "cc", 
		"ms": 1500, 
		"max": 1, 
		"icon": "S_Physic01", 
		"tok": {
			"duration": [
				15000, 
				0, 
				"s"
			]
		}
	}, 
	"stagger": {
		"name": "Staggered", 
		"desc": "Knocked off balance for a moment: cannot move or act.", 
		"kind": "cc", 
		"ms": 700, 
		"max": 1, 
		"icon": "S_Earth01", 
		"tok": {
			"duration": [
				7000, 
				0, 
				"s"
			]
		}
	}, 
	"frozen": {
		"name": "Frozen", 
		"desc": "Encased in ice: cannot move or act.", 
		"kind": "cc", 
		"ms": 2500, 
		"max": 1, 
		"frozen": true, 
		"icon": "S_Ice07", 
		"tok": {
			"duration": [
				25000, 
				0, 
				"s"
			]
		}
	}, 
	"snare": {
		"name": "Snared", 
		"desc": "Held in place. It can still attack what it reaches.", 
		"kind": "root", 
		"ms": 3000, 
		"max": 1, 
		"aspd": 0, 
		"move": 100, 
		"icon": "S_Poison04", 
		"tok": {
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"shackle": {
		"name": "Shackled", 
		"desc": "Chained to the spot. It can still attack what it reaches.", 
		"kind": "root", 
		"ms": 2500, 
		"max": 1, 
		"aspd": 0, 
		"move": 100, 
		"icon": "S_Light04", 
		"tok": {
			"duration": [
				25000, 
				0, 
				"s"
			]
		}
	}, 
	"chill": {
		"name": "Chilled", 
		"desc": "Attacks {attackSpeed} slower, moves {moveSpeed} slower. A lightning hit sets off Shatter.", 
		"kind": "slow", 
		"ms": 4000, 
		"aspd": 20, 
		"move": 30, 
		"max": 1, 
		"icon": "S_Ice02", 
		"react": {
			"lightning": "shatter"
		}, 
		"tok": {
			"attackSpeed": [
				2000, 
				0, 
				"%"
			], 
			"moveSpeed": [
				3000, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"dazed": {
		"name": "Dazed", 
		"desc": "Attacks {attackSpeed} slower, moves {moveSpeed} slower.", 
		"kind": "slow", 
		"ms": 4000, 
		"aspd": 35, 
		"move": 15, 
		"max": 1, 
		"icon": "S_Wind03", 
		"tok": {
			"attackSpeed": [
				3500, 
				0, 
				"%"
			], 
			"moveSpeed": [
				1500, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"static": {
		"name": "Charged", 
		"desc": "Takes {value} more lightning damage per stack (up to 3). A fire hit sets off Overload.", 
		"kind": "amp", 
		"type": "lightning", 
		"pct": 6, 
		"ms": 5000, 
		"max": 3, 
		"icon": "S_Thunder03", 
		"react": {
			"fire": "overload"
		}, 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"sunder": {
		"name": "Sundered", 
		"desc": "Armor split open: takes {value} more damage per stack (up to 5).", 
		"kind": "amp", 
		"type": "", 
		"pct": 4, 
		"ms": 6000, 
		"max": 5, 
		"icon": "E_Metal07", 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"mark": {
		"name": "Marked", 
		"desc": "Takes {value} more damage per Mark (up to 5). Deadeye consumes the Marks.", 
		"kind": "amp", 
		"type": "", 
		"pct": 8, 
		"ms": 8000, 
		"max": 5, 
		"icon": "S_status_marked", 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"tremor": {
		"name": "Trembling", 
		"desc": "The ground shakes beneath it: takes {value} more physical damage per stack (up to 6). At 6 stacks the ground erupts beneath it - Aftershock: {aftershock} weapon damage to it and everything within 2.5 m, which trembles too. A Quake shatters the Trembling for a heavier blow.", 
		"kind": "amp", 
		"type": "physical", 
		"pct": 4, 
		"ms": 6000, 
		"max": 6, 
		"icon": "I_Rock02", 
		"full": {
			"at": 6, 
			"pm": 1500, 
			"r": 25, 
			"type": "physical", 
			"st": "tremor"
		}, 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			], 
			"aftershock": [
				15000, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"blind": {
		"name": "Blinded", 
		"desc": "Deals {value} less damage.", 
		"kind": "weak", 
		"pct": 30, 
		"ms": 4000, 
		"max": 1, 
		"icon": "S_Shadow09", 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}
}

const REACTIONS: = {
	"thermal": {
		"name": "Thermal Shock", 
		"desc": "Cold on a Burning enemy: one stack of the burn is quenched for {damage} cold damage and the target is left Vulnerable.", 
		"pm": 1300, 
		"type": "cold", 
		"r": 0, 
		"st": "vulnerable", 
		"tok": {
			"damage": [
				13000, 
				0, 
				"%"
			]
		}
	}, 
	"shatter": {
		"name": "Shatter", 
		"desc": "Lightning on a Chilled enemy: the frost bursts for {damage} lightning damage to it and everything within 2 m.", 
		"pm": 900, 
		"type": "lightning", 
		"r": 20, 
		"tok": {
			"damage": [
				9000, 
				0, 
				"%"
			]
		}
	}, 
	"overload": {
		"name": "Overload", 
		"desc": "Fire on a Charged enemy: the charge detonates for {damage} fire damage within 2.5 m and Staggers.", 
		"pm": 1100, 
		"type": "fire", 
		"r": 25, 
		"st": "stagger", 
		"tok": {
			"damage": [
				11000, 
				0, 
				"%"
			]
		}
	}
}

const BUFFS: = {
	"dance": {
		"name": "Blade Dance", 
		"desc": "Every Strike also cuts another enemy and grants 1 more Combo.", 
		"ms": 6000, 
		"mods": [], 
		"icon": "S_Magic08", 
		"tok": {}
	}, 
	"momentum": {
		"name": "Momentum", 
		"desc": "Attack Speed increased by {value} per stack (up to 6).", 
		"ms": 3000, 
		"max": 6, 
		"mods": [
			[
				"aspd_bp", 
				500, 
				0
			]
		], 
		"icon": "W_Fist002", 
		"tok": {
			"value": [
				500, 
				0, 
				"%"
			]
		}
	}, 
	"guard": {
		"name": "Counterguard", 
		"desc": "You take {value} less damage, and every blow against you is answered with a counter.", 
		"ms": 3000, 
		"mods": [
			[
				"dr_bp", 
				2000, 
				0
			]
		], 
		"icon": "S_Holy09", 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			], 
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"windup": {
		"name": "Wind-Up", 
		"desc": "Builds every second in a fight (up to 5). At 5 stacks Wind-Up can be unleashed.", 
		"ms": 0, 
		"max": 5, 
		"res": true, 
		"mods": [], 
		"icon": "S_Sword16", 
		"tok": {}
	}, 
	"resolve": {
		"name": "Resolve", 
		"desc": "Gained when you are hit. Each stack: you take {value} less damage. Skullsplitter spends every stack.", 
		"ms": 0, 
		"max": 5, 
		"res": true, 
		"mods": [
			[
				"dr_bp", 
				300, 
				0
			]
		], 
		"icon": "S_Buff01", 
		"tok": {
			"value": [
				300, 
				0, 
				"%"
			]
		}
	}, 
	"heat": {
		"name": "Heat", 
		"desc": "Each stack grants {value} Fire Damage. At 6 stacks your next Power erupts.", 
		"ms": 8000, 
		"max": 6, 
		"mods": [
			[
				"dmg_fire_bp", 
				600, 
				0
			]
		], 
		"icon": "S_Fire03", 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"banner": {
		"name": "War Banner", 
		"desc": "Attack Speed increased by {attackSpeed}; you heal {heal} of Max HP every second.", 
		"ms": 10000, 
		"mods": [
			[
				"aspd_bp", 
				2000, 
				100
			]
		], 
		"hot": [
			150, 
			5
		], 
		"icon": "S_Buff09", 
		"tok": {
			"attackSpeed": [
				2000, 
				100, 
				"%"
			], 
			"heal": [
				150, 
				5, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"aegis": {
		"name": "Aegis", 
		"desc": "A barrier of {shield} of Max HP. When it breaks or fades it detonates in flame for {damage} weapon damage as fire and sets everything Burning.", 
		"ms": 6000, 
		"shield": [
			3500, 
			120
		], 
		"burst": {
			"pm": 2000, 
			"lv": 80, 
			"type": "fire", 
			"r": 30, 
			"st": "burn"
		}, 
		"icon": "S_Holy09", 
		"tok": {
			"shield": [
				3500, 
				120, 
				"%"
			], 
			"damage": [
				20000, 
				800, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"last_stand": {
		"name": "Last Stand", 
		"desc": "Your Life cannot fall below 1 and you take {value} less damage.", 
		"ms": 5000, 
		"ms_lv": 100, 
		"nodeath": true, 
		"mods": [
			[
				"dr_bp", 
				2000, 
				0
			]
		], 
		"end_heal": [
			1500, 
			50
		], 
		"icon": "S_Buff14", 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				1000, 
				"s"
			]
		}
	}, 
	"bloodrush": {
		"name": "Executioner's Rhythm", 
		"desc": "Each stack grants {value} more damage.", 
		"ms": 6000, 
		"max": 5, 
		"mods": [
			[
				"dmg_all_bp", 
				800, 
				0
			]
		], 
		"icon": "S_Sword19", 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"vantage": {
		"name": "Vantage", 
		"desc": "Attack Speed increased by {attackSpeed}, Critical Hit Chance by {critChance}.", 
		"ms": 5000, 
		"mods": [
			[
				"aspd_bp", 
				2500, 
				100
			], 
			[
				"crit_bp", 
				1000, 
				0
			]
		], 
		"icon": "S_Wind06", 
		"tok": {
			"attackSpeed": [
				2500, 
				100, 
				"%"
			], 
			"critChance": [
				1000, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"decoy": {
		"name": "Decoy", 
		"desc": "Enemies waste their blows on the decoy: you take {value} less damage. It blows up for {damage} fire damage when it falls.", 
		"ms": 5000, 
		"mods": [
			[
				"dr_bp", 
				5000, 
				0
			]
		], 
		"burst": {
			"pm": 2000, 
			"lv": 70, 
			"type": "fire", 
			"r": 30, 
			"st": "burn"
		}, 
		"icon": "S_Buff06", 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			], 
			"damage": [
				20000, 
				700, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"phase": {
		"name": "Phased", 
		"desc": "Out of reach: nothing can hurt you.", 
		"ms": 1500, 
		"invuln": true, 
		"icon": "S_Magic05", 
		"tok": {
			"duration": [
				15000, 
				0, 
				"s"
			]
		}
	}, 
	"spellward": {
		"name": "Spellward", 
		"desc": "A barrier of {shield} of Max HP. While it holds you regain {mana} Mana every second.", 
		"ms": 6000, 
		"shield": [
			3000, 
			120
		], 
		"mods": [
			[
				"manaregen", 
				6, 
				0
			]
		], 
		"icon": "S_Magic04", 
		"tok": {
			"shield": [
				3000, 
				120, 
				"%"
			], 
			"mana": [
				60000, 
				0, 
				"n"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"resonance": {
		"name": "Tempest Mind", 
		"desc": "Each stack grants {value} more damage.", 
		"ms": 6000, 
		"max": 5, 
		"mods": [
			[
				"dmg_all_bp", 
				600, 
				0
			]
		], 
		"icon": "S_Magic02", 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"combo": {
		"name": "Combo", 
		"desc": "Built by Strikes, spent by Finishers.", 
		"ms": 0, 
		"max": 5, 
		"res": true, 
		"icon": "S_Dagger04", 
		"tok": {}
	}, 
	"veil": {
		"name": "Veiled", 
		"desc": "Your next attack is a sure critical hit: one skill with all its hits, or one hit of your summons. A Strike becomes an Ambush and deals {value} more damage. Damage over time doesn't use up the Veil.", 
		"ms": 8000, 
		"uses": "basic", 
		"crit_any": true, 
		"mods": [
			[
				"crit_bp", 
				10000, 
				0
			], 
			[
				"basic_bp", 
				8000, 
				0
			]
		], 
		"icon": "S_Shadow16", 
		"tok": {
			"value": [
				8000, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"umbral": {
		"name": "Umbral Echo", 
		"desc": "A shadow repeats your Finishers.", 
		"ms": 8000, 
		"ms_lv": 200, 
		"icon": "S_Buff12", 
		"tok": {
			"duration": [
				80000, 
				2000, 
				"s"
			]
		}
	}, 
	"riposte": {
		"name": "Riposte", 
		"desc": "Dodge Chance increased by {dodge}. Every dodge is answered with a counter.", 
		"ms": 3000, 
		"mods": [
			[
				"dodge_bp", 
				6000, 
				0
			]
		], 
		"icon": "S_Wind07", 
		"tok": {
			"dodge": [
				6000, 
				0, 
				"%"
			], 
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"reaper": {
		"name": "Reaper's Hour", 
		"desc": "Critical Hit Damage increased by {critDamage}. Every kill restores Energy and grants Combo.", 
		"ms": 8000, 
		"mods": [
			[
				"critdmg_bp", 
				5000, 
				200
			]
		], 
		"icon": "S_Shadow05", 
		"tok": {
			"critDamage": [
				5000, 
				200, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"granite": {
		"name": "Granite Skin", 
		"desc": "A barrier of {shield} of Max HP. When it breaks or fades it bursts into shards: {damage} weapon damage within 3 m, and everything there trembles.", 
		"ms": 6000, 
		"shield": [
			3200, 
			120
		], 
		"burst": {
			"pm": 1800, 
			"lv": 70, 
			"type": "physical", 
			"r": 30, 
			"st": "tremor"
		}, 
		"icon": "E_Metal05", 
		"tok": {
			"shield": [
				3200, 
				120, 
				"%"
			], 
			"damage": [
				18000, 
				700, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"echo_earth": {
		"name": "Echoing Earth", 
		"desc": "Every Quake strikes a second time at {echo} strength.", 
		"ms": 8000, 
		"ms_lv": 200, 
		"icon": "S_Physic01", 
		"tok": {
			"echo": [
				5000, 
				200, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"titan": {
		"name": "Titan Form", 
		"desc": "You deal {value} more damage and move {move} faster; every Strike adds another stack of Trembling.", 
		"ms": 10000, 
		"ms_lv": 200, 
		"mods": [
			[
				"dmg_all_bp", 
				2500, 
				100
			], 
			[
				"move_pct", 
				25, 
				0
			]
		], 
		"icon": "S_Buff10", 
		"tok": {
			"value": [
				2500, 
				100, 
				"%"
			], 
			"move": [
				2500, 
				0, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"bedrock": {
		"name": "Bedrock", 
		"desc": "Each stack: you take {value} less damage.", 
		"ms": 6000, 
		"max": 5, 
		"mods": [
			[
				"dr_bp", 
				300, 
				0
			]
		], 
		"icon": "S_Earth03", 
		"tok": {
			"value": [
				300, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"landslide": {
		"name": "Landslide", 
		"desc": "Your next Power deals {value} more damage.", 
		"ms": 8000, 
		"uses": "strong", 
		"mods": [
			[
				"strong_bp", 
				6000, 
				0
			]
		], 
		"icon": "S_Earth07", 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"juggernaut": {
		"name": "Juggernaut", 
		"desc": "Each stack grants {value} more damage and 3% Movement Speed.", 
		"ms": 6000, 
		"max": 10, 
		"mods": [
			[
				"dmg_all_bp", 
				400, 
				0
			], 
			[
				"move_pct", 
				3, 
				0
			]
		], 
		"icon": "S_Buff13", 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"att_fire": {
		"name": "Attuned: Fire", 
		"desc": "Fire Damage increased by {value}.", 
		"ms": 8000, 
		"mods": [
			[
				"dmg_fire_bp", 
				800, 
				0
			]
		], 
		"icon": "S_Fire07", 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"att_cold": {
		"name": "Attuned: Frost", 
		"desc": "Cold Damage increased by {value}.", 
		"ms": 8000, 
		"mods": [
			[
				"dmg_cold_bp", 
				800, 
				0
			]
		], 
		"icon": "S_Ice03", 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"att_storm": {
		"name": "Attuned: Storm", 
		"desc": "Lightning Damage increased by {value}.", 
		"ms": 8000, 
		"mods": [
			[
				"dmg_lightning_bp", 
				800, 
				0
			]
		], 
		"icon": "S_Thunder04", 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"att_venom": {
		"name": "Attuned: Venom", 
		"desc": "Poison Damage increased by {value}.", 
		"ms": 8000, 
		"mods": [
			[
				"dmg_poison_bp", 
				800, 
				0
			]
		], 
		"icon": "S_Poison03", 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"prismatic": {
		"name": "Prismatic", 
		"desc": "All four elements are in tune: your next Power deals {value} more damage and leaves every element's mark on its target.", 
		"ms": 10000, 
		"uses": "strong", 
		"mods": [
			[
				"strong_bp", 
				10000, 
				0
			]
		], 
		"icon": "S_Light03", 
		"tok": {
			"value": [
				10000, 
				0, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"prism_ward": {
		"name": "Prismatic Ward", 
		"desc": "A barrier of {shield} of Max HP. When it breaks or fades it discharges for {damage} weapon damage as lightning within 3 m and Charges everything there.", 
		"ms": 6000, 
		"shield": [
			3000, 
			120
		], 
		"burst": {
			"pm": 1800, 
			"lv": 70, 
			"type": "lightning", 
			"r": 30, 
			"st": "static"
		}, 
		"icon": "S_Holy07", 
		"tok": {
			"shield": [
				3000, 
				120, 
				"%"
			], 
			"damage": [
				18000, 
				700, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"avatar": {
		"name": "Avatar of the Elements", 
		"desc": "You deal {value} more damage; every second cast tunes you to all four elements.", 
		"ms": 10000, 
		"ms_lv": 200, 
		"mods": [
			[
				"dmg_all_bp", 
				2500, 
				100
			]
		], 
		"icon": "S_Buff11", 
		"tok": {
			"value": [
				2500, 
				100, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"u_lantern": {
		"name": "Lantern Light", 
		"desc": "Attack Speed increased by {value}.", 
		"ms": 6000, 
		"mods": [
			[
				"aspd_bp", 
				2500, 
				0
			]
		], 
		"icon": "S_Light02", 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"u_bulwark": {
		"name": "Wanderer's Guard", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 8000, 
		"shield": [
			1500, 
			0
		], 
		"icon": "S_Holy06", 
		"tok": {
			"shield": [
				1500, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"u_momentum": {
		"name": "Momentum", 
		"desc": "Each stack grants {value} Power Damage. Your next Power spends them.", 
		"ms": 10000, 
		"max": 10, 
		"uses": "strong", 
		"mods": [
			[
				"strong_bp", 
				400, 
				0
			]
		], 
		"icon": "S_Buff02", 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"u_trail": {
		"name": "Trailblazer", 
		"desc": "Your next Strike deals {value} more damage.", 
		"ms": 20000, 
		"uses": "basic", 
		"mods": [
			[
				"basic_bp", 
				30000, 
				0
			]
		], 
		"icon": "S_Wind05", 
		"tok": {
			"value": [
				30000, 
				0, 
				"%"
			], 
			"duration": [
				200000, 
				0, 
				"s"
			]
		}
	}, 
	"u_quickstep": {
		"name": "Quickstep", 
		"desc": "Attack Speed increased by {value}.", 
		"ms": 4000, 
		"mods": [
			[
				"aspd_bp", 
				2000, 
				0
			]
		], 
		"icon": "S_Wind04", 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"u_leviathan": {
		"name": "Leviathan's Draught", 
		"desc": "You deal {value} more damage.", 
		"ms": 6000, 
		"mods": [
			[
				"dmg_all_bp", 
				2500, 
				0
			]
		], 
		"icon": "S_Water03", 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"u_surge": {
		"name": "Rising Surge", 
		"desc": "Each stack grants {value} Critical Hit Damage.", 
		"ms": 5000, 
		"max": 10, 
		"mods": [
			[
				"critdmg_bp", 
				400, 
				0
			]
		], 
		"icon": "S_Thunder04", 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"u_attrition": {
		"name": "Attrition", 
		"desc": "Each stack grants {value} more damage.", 
		"ms": 6000, 
		"max": 8, 
		"mods": [
			[
				"dmg_all_bp", 
				400, 
				0
			]
		], 
		"icon": "S_Buff13", 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"u_afterglow": {
		"name": "Lingering Light", 
		"desc": "Your next Strikes deal {value} more damage - one stack per Strike.", 
		"ms": 10000, 
		"max": 3, 
		"uses": "basic", 
		"use1": true, 
		"mods": [
			[
				"basic_bp", 
				8000, 
				0
			]
		], 
		"icon": "S_Light01", 
		"tok": {
			"value": [
				8000, 
				0, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"u_shadowstride": {
		"name": "Shadowstride", 
		"desc": "Attack Speed increased by {value}.", 
		"ms": 5000, 
		"mods": [
			[
				"aspd_bp", 
				3000, 
				0
			]
		], 
		"icon": "S_Shadow07", 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"u_stormwatch": {
		"name": "Stormwatch", 
		"desc": "Attack Speed increased by {value}.", 
		"ms": 6000, 
		"mods": [
			[
				"aspd_bp", 
				2000, 
				0
			]
		], 
		"icon": "S_Thunder05", 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"u_wardplate": {
		"name": "Warden's Ward", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 8000, 
		"shield": [
			1200, 
			0
		], 
		"icon": "S_Holy09", 
		"tok": {
			"shield": [
				1200, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"u_strider": {
		"name": "Long Stride", 
		"desc": "Attack Speed increased by {value}.", 
		"ms": 4000, 
		"mods": [
			[
				"aspd_bp", 
				1500, 
				0
			]
		], 
		"icon": "S_Wind06", 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"u_longwar": {
		"name": "The Long War", 
		"desc": "Each stack grants {value} more damage. It resets when a new encounter begins.", 
		"ms": 60000, 
		"max": 5, 
		"mods": [
			[
				"dmg_all_bp", 
				600, 
				0
			]
		], 
		"icon": "S_Buff05", 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			], 
			"duration": [
				600000, 
				0, 
				"s"
			]
		}
	}, 
	"u_fleet": {
		"name": "Fleetfoot", 
		"desc": "Movement Speed increased by 30%.", 
		"ms": 4000, 
		"mods": [
			[
				"move_pct", 
				30, 
				0
			]
		], 
		"icon": "S_Wind02", 
		"tok": {
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"u_apoth": {
		"name": "Apothecary's Ward", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 8000, 
		"shield": [
			2000, 
			0
		], 
		"icon": "P_Red03", 
		"tok": {
			"shield": [
				2000, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"u_flask": {
		"name": "Last Drop", 
		"desc": "Your next Power deals {value} more damage.", 
		"ms": 15000, 
		"uses": "strong", 
		"mods": [
			[
				"strong_bp", 
				10000, 
				0
			]
		], 
		"icon": "P_Red03", 
		"tok": {
			"value": [
				10000, 
				0, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			]
		}
	}, 
	"u_vanguard": {
		"name": "Vanguard", 
		"desc": "You deal {value} more damage.", 
		"ms": 5000, 
		"mods": [
			[
				"dmg_all_bp", 
				3500, 
				0
			]
		], 
		"icon": "S_Buff09", 
		"tok": {
			"value": [
				3500, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"u_focuslens": {
		"name": "Marksman's Lens", 
		"desc": "Each stack grants {value} Critical Hit Chance.", 
		"ms": 6000, 
		"max": 5, 
		"mods": [
			[
				"crit_bp", 
				400, 
				0
			]
		], 
		"icon": "I_Eye", 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"u_oathward": {
		"name": "Undying Oath", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 8000, 
		"shield": [
			3000, 
			0
		], 
		"icon": "S_Holy04", 
		"tok": {
			"shield": [
				3000, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"u_frenzy": {
		"name": "Frenzy", 
		"desc": "Each stack grants {value} Attack Speed.", 
		"ms": 3000, 
		"max": 10, 
		"mods": [
			[
				"aspd_bp", 
				200, 
				0
			]
		], 
		"icon": "S_Wind07", 
		"tok": {
			"value": [
				200, 
				0, 
				"%"
			], 
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"u_wrath": {
		"name": "Pent-up Wrath", 
		"desc": "Each stack grants {value} Power Damage. Your next Power spends them.", 
		"ms": 10000, 
		"max": 3, 
		"uses": "strong", 
		"mods": [
			[
				"strong_bp", 
				2500, 
				0
			]
		], 
		"icon": "S_Fire05", 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"u_slaughter": {
		"name": "Slaughter", 
		"desc": "Each stack grants {value} more damage. At 10 stacks you also gain Critical Hit Chance.", 
		"ms": 10000, 
		"max": 10, 
		"mods": [
			[
				"dmg_all_bp", 
				300, 
				0
			]
		], 
		"icon": "S_Shadow05", 
		"tok": {
			"value": [
				300, 
				0, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"u_onslaught": {
		"name": "Onslaught", 
		"desc": "A barrier of {shield} of Max HP, and you deal {value} more damage.", 
		"ms": 3000, 
		"shield": [
			1000, 
			0
		], 
		"mods": [
			[
				"dmg_all_bp", 
				1500, 
				0
			]
		], 
		"icon": "S_Buff14", 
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
			], 
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"m_feast": {
		"name": "Carrion Feast", 
		"desc": "Each stack grants {value} more damage.", 
		"ms": 10000, 
		"max": 5, 
		"mods": [
			[
				"dmg_all_bp", 
				1000, 
				0
			]
		], 
		"icon": "E_Bones02", 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"m_stoneskin": {
		"name": "Stoneskin", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 6000, 
		"shield": [
			1000, 
			0
		], 
		"icon": "E_Metal04", 
		"tok": {
			"shield": [
				1000, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"m_meat": {
		"name": "Meat Shield", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 6000, 
		"shield": [
			1200, 
			0
		], 
		"icon": "E_Bones03", 
		"tok": {
			"shield": [
				1200, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"m_overgrowth": {
		"name": "Overgrowth", 
		"desc": "You heal {heal} of Max HP every second.", 
		"ms": 5000, 
		"hot": [
			400, 
			0
		], 
		"icon": "S_Earth02", 
		"tok": {
			"heal": [
				400, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"m_stalk": {
		"name": "Stalking", 
		"desc": "Your next Strike always hits critically.", 
		"ms": 15000, 
		"uses": "basic", 
		"mods": [
			[
				"crit_bp", 
				10000, 
				0
			]
		], 
		"icon": "S_Shadow08", 
		"tok": {
			"duration": [
				150000, 
				0, 
				"s"
			]
		}
	}, 
	"m_gel": {
		"name": "Gel Coat", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 5000, 
		"shield": [
			800, 
			0
		], 
		"icon": "S_Water02", 
		"tok": {
			"shield": [
				800, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"m_ward": {
		"name": "Bastion Ward", 
		"desc": "You take {value} less damage.", 
		"ms": 4000, 
		"mods": [
			[
				"dr_bp", 
				1500, 
				0
			]
		], 
		"icon": "S_Holy03", 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"m_shell": {
		"name": "Carapace", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 8000, 
		"shield": [
			1000, 
			0
		], 
		"icon": "E_Metal02", 
		"tok": {
			"shield": [
				1000, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"m_devour": {
		"name": "Devoured", 
		"desc": "Each stack grants {value} more damage. At 15 stacks they erupt.", 
		"ms": 30000, 
		"max": 15, 
		"mods": [
			[
				"dmg_all_bp", 
				600, 
				0
			]
		], 
		"icon": "S_Shadow02", 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			], 
			"duration": [
				300000, 
				0, 
				"s"
			]
		}
	}, 
	"b_riposte": {"name": "Riposte", "desc": "Your next attack deals {value} more damage.", "ms": 6000, "uses": "any", "mods": [["dmg_all_bp", 20000, 0]], "icon": "S_Sword09", "tok": {"value": [20000, 0, "%"]}}, 
	"b_first": {
		"name": "First Blood", 
		"desc": "Your next Strike always hits critically and deals {value} more damage.", 
		"ms": 15000, 
		"uses": "basic", 
		"mods": [
			[
				"crit_bp", 
				10000, 
				0
			], 
			[
				"basic_bp", 
				5000, 
				0
			]
		], 
		"icon": "S_Sword09", 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			]
		}
	}, 
	"b_mirage": {
		"name": "Mirage", 
		"desc": "Your next Strike always hits critically.", 
		"ms": 8000, 
		"uses": "basic", 
		"mods": [
			[
				"crit_bp", 
				10000, 
				0
			]
		], 
		"icon": "S_Wind02", 
		"tok": {
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"b_tempo": {
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"ms": 4000, 
		"mods": [
			[
				"aspd_bp", 
				1200, 
				0
			]
		], 
		"icon": "S_Wind01", 
		"tok": {
			"value": [
				1200, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"b_ward": {
		"name": "Runic Ward", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 8000, 
		"shield": [
			800, 
			0
		], 
		"icon": "S_Holy01", 
		"tok": {
			"shield": [
				800, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"b_aegis": {
		"name": "Runic Aegis", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 8000, 
		"shield": [
			1000, 
			0
		], 
		"icon": "S_Holy06", 
		"tok": {
			"shield": [
				1000, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"b_draught": {
		"name": "Draught", 
		"desc": "You deal {value} more damage.", 
		"ms": 6000, 
		"mods": [
			[
				"dmg_all_bp", 
				1500, 
				0
			]
		], 
		"icon": "S_Water01", 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"b_zephyr": {
		"name": "Zephyr", 
		"desc": "Each stack grants {value} Attack Speed and Movement Speed.", 
		"ms": 6000, 
		"max": 5, 
		"mods": [
			[
				"aspd_bp", 
				500, 
				0
			], 
			[
				"move_pct", 
				5, 
				0
			]
		], 
		"icon": "S_Wind03", 
		"tok": {
			"value": [
				500, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"b_momentum": {
		"name": "Momentum", 
		"desc": "Each stack grants {value} Attack Speed.", 
		"ms": 4000, 
		"max": 20, 
		"mods": [
			[
				"aspd_bp", 
				150, 
				0
			]
		], 
		"icon": "S_Wind07", 
		"tok": {
			"value": [
				150, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"b_bloodlust": {
		"name": "Bloodlust", 
		"desc": "Each stack grants {value} more damage.", 
		"ms": 5000, 
		"max": 10, 
		"mods": [
			[
				"dmg_all_bp", 
				300, 
				0
			]
		], 
		"icon": "S_Sword05", 
		"tok": {
			"value": [
				300, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"b_charge": {
		"name": "Courier's Charge", 
		"desc": "You deal {value} more damage.", 
		"ms": 4000, 
		"mods": [
			[
				"dmg_all_bp", 
				2500, 
				0
			]
		], 
		"icon": "S_Buff05", 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"b_phoenix": {
		"name": "Phoenix", 
		"desc": "Reborn in flame: nothing can hurt you.", 
		"ms": 3000, 
		"invuln": true, 
		"icon": "S_Fire07", 
		"tok": {
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"b_hunt": {
		"name": "Wild Hunt", 
		"desc": "Attack Speed increased by {value}.", 
		"ms": 5000, 
		"mods": [
			[
				"aspd_bp", 
				1500, 
				0
			]
		], 
		"icon": "S_Bow05", 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_gravewatch": {
		"name": "Gravewatch", 
		"desc": "Each stack grants 2% Critical Hit Chance. Being hit removes all stacks.", 
		"ms": 8000, 
		"max": 15, 
		"mods": [
			[
				"crit_bp", 
				200, 
				0
			]
		], 
		"icon": "I_Eye", 
		"tok": {
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_lastbreath": {
		"name": "Last Breath", 
		"desc": "Nothing can hurt you.", 
		"ms": 3000, 
		"invuln": true, 
		"icon": "S_Holy04", 
		"tok": {
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_jest_speed": {
		"name": "Jester's Haste", 
		"desc": "Attack Speed increased by 50%.", 
		"ms": 10000, 
		"mods": [
			[
				"aspd_bp", 
				5000, 
				0
			]
		], 
		"icon": "S_Wind04", 
		"tok": {
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_jest_crit": {
		"name": "Jester's Cruelty", 
		"desc": "Critical Hit Damage increased by 80%.", 
		"ms": 10000, 
		"mods": [
			[
				"critdmg_bp", 
				8000, 
				0
			]
		], 
		"icon": "S_Sword09", 
		"tok": {
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_jest_ward": {
		"name": "Jester's Luck", 
		"desc": "A barrier of 30% of Max HP.", 
		"ms": 10000, 
		"shield": [
			3000, 
			0
		], 
		"icon": "S_Holy06", 
		"tok": {
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_bulwark": {
		"name": "Bulwark", 
		"desc": "A barrier of 20% of Max HP.", 
		"ms": 12000, 
		"shield": [
			2000, 
			0
		], 
		"icon": "S_Holy09", 
		"tok": {
			"duration": [
				120000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_rage": {
		"name": "Borne Rage", 
		"desc": "Each stack grants 5% more damage. At 10 stacks you take 15% more damage.", 
		"ms": 5000, 
		"max": 10, 
		"mods": [
			[
				"dmg_all_bp", 
				500, 
				0
			]
		], 
		"icon": "S_Buff13", 
		"tok": {
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_skin": {
		"name": "Second Skin", 
		"desc": "A barrier of 25% of Max HP.", 
		"ms": 10000, 
		"shield": [
			2500, 
			0
		], 
		"icon": "E_Metal04", 
		"tok": {
			"duration": [
				100000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_gamble_bad": {
		"name": "Bad Hand", 
		"desc": "You deal 25% less damage.", 
		"ms": 20000, 
		"mods": [
			[
				"dmg_all_bp", 
				-2500, 
				0
			]
		], 
		"icon": "S_Shadow09", 
		"tok": {
			"duration": [
				200000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_gamble_good": {
		"name": "Winning Hand", 
		"desc": "You deal 75% more damage.", 
		"ms": 20000, 
		"mods": [
			[
				"dmg_all_bp", 
				7500, 
				0
			]
		], 
		"icon": "E_Gold02", 
		"tok": {
			"duration": [
				200000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_tyrant": {
		"name": "Tyrant's Due", 
		"desc": "A barrier that grows by 6% of Max HP with every kill.", 
		"ms": 6000, 
		"shield": [
			600, 
			0
		], 
		"shield_add": true, 
		"icon": "E_Bones03", 
		"tok": {
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_flurry": {
		"name": "Flurry", 
		"desc": "Each stack grants 2.5% Attack Speed.", 
		"ms": 4000, 
		"max": 20, 
		"mods": [
			[
				"aspd_bp", 
				250, 
				0
			]
		], 
		"icon": "S_Wind07", 
		"tok": {
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_reap": {
		"name": "Reaping", 
		"desc": "Each stack grants 4% more damage.", 
		"ms": 6000, 
		"max": 10, 
		"mods": [
			[
				"dmg_all_bp", 
				400, 
				0
			]
		], 
		"icon": "S_Shadow05", 
		"tok": {
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_tonic": {
		"name": "Alchemist's Tonic", 
		"desc": "You deal 30% more damage and attack 20% faster.", 
		"ms": 8000, 
		"mods": [
			[
				"dmg_all_bp", 
				3000, 
				0
			], 
			[
				"aspd_bp", 
				2000, 
				0
			]
		], 
		"icon": "P_Red03", 
		"tok": {
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_trophy": {
		"name": "Trophy Taken", 
		"desc": "You deal 40% more damage.", 
		"ms": 30000, 
		"mods": [
			[
				"dmg_all_bp", 
				4000, 
				0
			]
		], 
		"icon": "E_Bones02", 
		"tok": {
			"duration": [
				300000, 
				0, 
				"s"
			]
		}
	}, 
	"hu_volley": {
		"name": "Volley", 
		"desc": "Attack Speed increased by 40% and you deal 20% more damage.", 
		"ms": 5000, 
		"mods": [
			[
				"aspd_bp", 
				4000, 
				0
			], 
			[
				"dmg_all_bp", 
				2000, 
				0
			]
		], 
		"icon": "S_Bow07", 
		"tok": {
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_runner": {
		"name": "Storm Runner", 
		"desc": "Attack Speed increased by 30%.", 
		"ms": 5000, 
		"mods": [
			[
				"aspd_bp", 
				3000, 
				0
			]
		], 
		"icon": "S_Thunder05", 
		"tok": {
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_stalk_t": {
		"name": "Unseen", 
		"desc": "Gained every second you are not hit. At 3 stacks you deal 50% more damage. Being hit removes all stacks.", 
		"ms": 0, 
		"max": 3, 
		"icon": "S_Shadow07", 
		"tok": {}
	}, 
	"kn_riposte": {
		"name": "Retribution", 
		"desc": "Your next Strike always hits critically and deals 150% more damage.", 
		"ms": 8000, 
		"uses": "basic", 
		"mods": [
			[
				"crit_bp", 
				10000, 
				0
			], 
			[
				"basic_bp", 
				15000, 
				0
			]
		], 
		"icon": "S_Sword05", 
		"tok": {
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_march": {
		"name": "Marching Order", 
		"desc": "You deal 60% more damage.", 
		"ms": 4000, 
		"mods": [
			[
				"dmg_all_bp", 
				6000, 
				0
			]
		], 
		"icon": "S_Buff05", 
		"tok": {
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_acro": {
		"name": "Poise", 
		"desc": "Each stack grants 20% Critical Hit Damage.", 
		"ms": 6000, 
		"max": 5, 
		"mods": [
			[
				"critdmg_bp", 
				2000, 
				0
			]
		], 
		"icon": "S_Wind02", 
		"tok": {
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_stampede": {
		"name": "Stampede", 
		"desc": "Your next hit tramples every enemy within 5 m.", 
		"ms": 60000, 
		"icon": "S_Earth04", 
		"tok": {
			"duration": [
				600000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_firststep": {
		"name": "First Step", 
		"desc": "Nothing can hurt you.", 
		"ms": 2500, 
		"invuln": true, 
		"icon": "S_Light02", 
		"tok": {
			"duration": [
				25000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_dervish": {
		"name": "Dervish", 
		"desc": "Each stack grants 15% Attack Speed.", 
		"ms": 4000, 
		"max": 3, 
		"mods": [
			[
				"aspd_bp", 
				1500, 
				0
			]
		], 
		"icon": "S_Wind06", 
		"tok": {
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_desert": {
		"name": "Deserter's Luck", 
		"desc": "Nothing can hurt you.", 
		"ms": 3000, 
		"invuln": true, 
		"icon": "S_Shadow16", 
		"tok": {
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_hunt": {
		"name": "Long Hunt", 
		"desc": "Each stack grants 8% more damage. It resets when a new encounter begins.", 
		"ms": 60000, 
		"max": 6, 
		"mods": [
			[
				"dmg_all_bp", 
				800, 
				0
			]
		], 
		"icon": "S_Bow05", 
		"tok": {
			"duration": [
				600000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_vulture": {
		"name": "Carrion Rush", 
		"desc": "You deal 15% more damage and move 30% faster.", 
		"ms": 4000, 
		"mods": [
			[
				"dmg_all_bp", 
				1500, 
				0
			], 
			[
				"move_pct", 
				30, 
				0
			]
		], 
		"icon": "I_Feather02", 
		"tok": {
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_scarab": {
		"name": "Scarab Shell", 
		"desc": "A barrier that grows by 4% of Max HP with every hit you take.", 
		"ms": 4000, 
		"shield": [
			400, 
			0
		], 
		"shield_add": true, 
		"icon": "E_Metal02", 
		"tok": {
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_fury": {
		"name": "Frenzy", 
		"desc": "You deal 60% more damage, but you take 20% more damage.", 
		"ms": 6000, 
		"mods": [
			[
				"dmg_all_bp", 
				6000, 
				0
			], 
			[
				"dr_bp", 
				-2000, 
				0
			]
		], 
		"icon": "S_Fire05", 
		"tok": {
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"kn_tempo": {
		"name": "Rising Tempo", 
		"desc": "Each stack grants 5% Attack Speed.", 
		"ms": 3000, 
		"max": 8, 
		"mods": [
			[
				"aspd_bp", 
				500, 
				0
			]
		], 
		"icon": "S_Thunder04", 
		"tok": {
			"duration": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"avenge": {
		"name": "Vengeance", 
		"desc": "Each stack grants {value} more damage.", 
		"ms": 5000, 
		"max": 10, 
		"mods": [
			[
				"dmg_all_bp", 
				300, 
				0
			]
		], 
		"icon": "S_Sword09", 
		"tok": {
			"value": [
				300, 
				0, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}
	}, 
	"warcry": {
		"name": "War Cry", 
		"desc": "You deal {value} more damage and gain {attackSpeed} Attack Speed.", 
		"ms": 8000, 
		"mods": [
			[
				"dmg_all_bp", 
				1500, 
				0
			], 
			[
				"aspd_bp", 
				1000, 
				0
			]
		], 
		"icon": "S_Buff11", 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"attackSpeed": [
				1000, 
				0, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}
	}, 
	"tailwind": {
		"name": "Tailwind", 
		"desc": "Attack Speed increased by {value}.", 
		"ms": 4000, 
		"mods": [
			[
				"aspd_bp", 
				2500, 
				0
			]
		], 
		"icon": "S_Wind02", 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"frenzy": {
		"name": "Frenzy", 
		"desc": "Each stack grants {value} Attack Speed.", 
		"ms": 6000, 
		"max": 5, 
		"mods": [
			[
				"aspd_bp", 
				400, 
				0
			]
		], 
		"icon": "I_WolfFur", 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"tempo": {
		"name": "Tempo", 
		"desc": "Each stack grants {value} Attack Speed.", 
		"ms": 4000, 
		"max": 5, 
		"mods": [
			[
				"aspd_bp", 
				400, 
				0
			]
		], 
		"icon": "S_Wind07", 
		"tok": {
			"value": [
				400, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"aura_ember": {
		"name": "Wrath Aura", 
		"desc": "Burns everything within 2.5 m five times a second. Grows with Zeal.", 
		"ms": 0, 
		"max": 1, 
		"aura": "ember", 
		"aura_mods": [], 
		"pulse": {
			"pm": 400, 
			"lv": 15, 
			"glow": 90, 
			"glow_lv": 3, 
			"type": "fire", 
			"r": 25, 
			"iv": 200
		}, 
		"release": {
			"pm": 500, 
			"lv": 18, 
			"type": "fire", 
			"r": 30, 
			"st": "burn"
		}, 
		"icon": "S_wb_ember", 
		"tok": {}
	}, 
	"aura_scale": {
		"name": "Bulwark Aura", 
		"desc": "More Armor, and melee attackers are hurt. Grows with Zeal.", 
		"ms": 0, 
		"max": 1, 
		"aura": "scale", 
		"aura_mods": [
			[
				"armor_bp", 
				2000, 
				400
			]
		], 
		"release": {
			"shield": 300, 
			"ms": 4000
		}, 
		"icon": "S_wb_scales", 
		"tok": {}
	}, 
	"aura_blood": {
		"name": "Penance Aura", 
		"desc": "More damage, and your hits heal you. Grows with Zeal.", 
		"ms": 0, 
		"max": 1, 
		"aura": "blood", 
		"aura_mods": [
			[
				"dmg_all_bp", 
				800, 
				200
			]
		], 
		"release": {
			"heal": 200
		}, 
		"icon": "S_wb_blood", 
		"tok": {}
	}, 
	"glow": {
		"name": "Zeal", 
		"desc": "Every 3 seconds in a fight your aura burns hotter, up to 5 Zeal. When the aura hands over to the next one, its Zeal is released.", 
		"ms": 0, 
		"max": 5, 
		"res": true, 
		"icon": "S_wb_glow", 
		"tok": {}
	}, 
	"dragonform": {
		"name": "Judgment", 
		"desc": "All equipped auras at full Zeal, {value} more damage and a ring of dark fire every second.", 
		"ms": 8000, 
		"mods": [
			[
				"dmg_all_bp", 
				1500, 
				0
			]
		], 
		"pulse": {
			"pm": 1400, 
			"lv": 50, 
			"type": "fire", 
			"r": 50, 
			"st": "burn"
		}, 
		"icon": "S_wb_form", 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"wb_bashguard": {
		"name": "Penitent Bash", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 4000, 
		"shield": [
			400, 
			0
		], 
		"icon": "S_wb_bash", 
		"tok": {
			"shield": [
				400, 
				0, 
				"%"
			]
		}
	}, 
	"wb_castguard": {
		"name": "Ashen Ward", 
		"desc": "A barrier from an Ashen Ward support.", 
		"ms": 4000, 
		"shield": [
			0, 
			0
		], 
		"icon": "S_wb_sup_scale", 
		"tok": {}
	}, 
	"wb_ward": {
		"name": "Ward of Ash", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 5000, 
		"shield": [
			2000, 
			60
		], 
		"icon": "S_wb_ward", 
		"tok": {
			"shield": [
				2000, 
				60, 
				"%"
			]
		}
	}, 
	"wb_scaleguard": {
		"name": "Bulwark", 
		"desc": "The barrier left behind by a released Bulwark Aura.", 
		"ms": 4000, 
		"shield": [
			0, 
			0
		], 
		"icon": "S_wb_scales", 
		"tok": {}
	}, 
	"wb_frenzy": {
		"name": "Fervor", 
		"desc": "Attack Speed increased by {value}.", 
		"ms": 4000, 
		"mods": [
			[
				"aspd_bp", 
				1500, 
				0
			]
		], 
		"icon": "T_wb_t_frenzy", 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"wb_roarguard": {
		"name": "Tolling Guard", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 5000, 
		"shield": [
			1200, 
			0
		], 
		"icon": "T_wb_t_roar", 
		"tok": {
			"shield": [
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"wb_formguard": {
		"name": "Verdict Bastion", 
		"desc": "A barrier of {shield} of Max HP.", 
		"ms": 8000, 
		"shield": [
			1500, 
			0
		], 
		"icon": "T_wb_t_bastion", 
		"tok": {
			"shield": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"aura_torment": {
		"name": "Torment Aura", 
		"desc": "Blades cut everything near you five times a second. Grows with Zeal.", 
		"ms": 0, 
		"max": 1, 
		"aura": "torment", 
		"aura_mods": [], 
		"pulse": {
			"pm": 190, 
			"lv": 7, 
			"glow": 35, 
			"glow_lv": 1, 
			"type": "physical", 
			"r": 25, 
			"iv": 200
		}, 
		"release": {
			"pm": 350, 
			"lv": 12, 
			"type": "physical", 
			"r": 30, 
			"st": "bleed"
		}, 
		"icon": "S_wb_torment", 
		"tok": {}
	}, 
	"aura_dread": {
		"name": "Dread Aura", 
		"desc": "Sunders everything near you every second. Grows with Zeal.", 
		"ms": 0, 
		"max": 1, 
		"aura": "dread", 
		"aura_mods": [], 
		"pulse": {
			"pm": 90, 
			"lv": 3, 
			"type": "physical", 
			"r": 25, 
			"st": "sunder"
		}, 
		"release": {
			"pm": 300, 
			"lv": 10, 
			"type": "physical", 
			"r": 30, 
			"st": "dazed"
		}, 
		"icon": "S_wb_dread", 
		"tok": {}
	}, 
	"aura_fervor": {
		"name": "Fervor Aura", 
		"desc": "More Critical Hit Chance and Damage. Grows with Zeal.", 
		"ms": 0, 
		"max": 1, 
		"aura": "fervor", 
		"aura_mods": [
			[
				"crit_bp", 
				500, 
				100
			], 
			[
				"critdmg_bp", 
				1500, 
				300
			]
		], 
		"release": {
			"mana": 400
		}, 
		"icon": "S_wb_fervor", 
		"tok": {}
	}, 
	"wb_vow": {
		"name": "Vow of Ruin", 
		"desc": "Faster attacks and more damage for each Zeal you released.", 
		"ms": 6000, 
		"max": 5, 
		"mods": [
			[
				"aspd_bp", 
				800, 
				0
			], 
			[
				"dmg_all_bp", 
				1000, 
				0
			]
		], 
		"icon": "S_wb_vow", 
		"tok": {}
	}, 
	"dc_torc": {
		"name": "Last Toll", 
		"desc": "More damage after an aura switch.", 
		"ms": 6000, 
		"max": 3, 
		"mods": [
			[
				"dmg_all_bp", 
				600, 
				0
			]
		], 
		"icon": "S_wb_roar", 
		"tok": {}
	}
}

const CLASS_KIT: = {
	"knight": {
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"buff", 
						"resolve", 
						1
					]
				], 
				"icd": 8000
			}
		], 
		"tok": {}
	}, 
	"ranger": {}, 
	"mage": {}, 
	"assassin": {
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"heal_spent", 
						"$heal"
					]
				], 
				"sel": "tag:finisher"
			}
		], 
		"tok": {
			"heal": [
				120, 
				0, 
				"%"
			]
		}
	}, 
	"monk": {
		"rules": [
			{
				"on": "eat", 
				"do": [
					[
						"mana", 
						"$ki"
					]
				], 
				"sel": "tag:quake"
			}
		], 
		"tok": {
			"ki": [
				60000, 
				0, 
				"n"
			]
		}
	}, 
	"elementalist": {
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_fire", 
						1
					]
				], 
				"sel": "tag:fire"
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_cold", 
						1
					]
				], 
				"sel": "tag:cold"
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_storm", 
						1
					]
				], 
				"sel": "tag:lightning"
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_venom", 
						1
					]
				], 
				"sel": "tag:poison"
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_fire", 
						1
					]
				], 
				"sel": "tag:prism", 
				"if": [
					"type:fire"
				]
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_cold", 
						1
					]
				], 
				"sel": "tag:prism", 
				"if": [
					"type:cold"
				]
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_storm", 
						1
					]
				], 
				"sel": "tag:prism", 
				"if": [
					"type:lightning"
				]
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_venom", 
						1
					]
				], 
				"sel": "tag:prism", 
				"if": [
					"type:poison"
				]
			}, 
			{
				"on": "pre", 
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
					], 
					[
						"st", 
						"poison", 
						1
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:buff:prismatic"
				]
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"prismatic", 
						1
					], 
					[
						"unbuff", 
						"att_fire"
					], 
					[
						"unbuff", 
						"att_cold"
					], 
					[
						"unbuff", 
						"att_storm"
					], 
					[
						"unbuff", 
						"att_venom"
					]
				], 
				"if": [
					"h:buff:att_fire", 
					"h:buff:att_cold", 
					"h:buff:att_storm", 
					"h:buff:att_venom"
				]
			}
		], 
		"tok": {}
	}, 
	"doomcaller": {
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"glow", 
						1
					]
				], 
				"if": [
					"fight", 
					"h:aura:any"
				], 
				"nth": 30000
			}, 
			{
				"on": "hurt", 
				"do": [
					[
						"dmg_glow", 
						"$scaleDmg", 
						"$scaleGlow", 
						"physical"
					]
				], 
				"if": [
					"h:aura:scale", 
					"melee"
				], 
				"icd": 3000
			}, 
			{
				"on": "hit", 
				"do": [
					[
						"heal_glow", 
						100, 
						40, 
						50
					]
				], 
				"if": [
					"h:aura:blood", 
					"main"
				]
			}
		], 
		"uses": [
			"aura_ember", 
			"aura_scale", 
			"aura_blood", 
			"glow", 
			"wb_scaleguard", 
			"wb_castguard", 
			"dragonform", 
			"aura_torment", 
			"aura_dread", 
			"aura_fervor", 
			"wb_vow", 
			"dc_torc"
		], 
		"tok": {
			"scaleDmg": [
				5000, 
				0, 
				"%"
			], 
			"scaleGlow": [
				800, 
				0, 
				"%"
			]
		}
	}
}

const TALENTS: = {
	"kt_body": {
		"cls": "knight", 
		"name": "Tempered Body", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 290, 
		"icon": "T_kt_body", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"kt_drill": {
		"cls": "knight", 
		"name": "Weapon Drill", 
		"desc": "Your Strikes deal {value} more damage.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_kt_drill", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"kt_hide": {
		"cls": "knight", 
		"name": "Thick Hide", 
		"desc": "Armor increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 710, 
		"icon": "T_kt_hide", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"kt_hunger": {
		"cls": "knight", 
		"name": "Battle Hunger", 
		"desc": "Your Strikes generate {value} more Fury.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 920, 
		"icon": "T_fx_kt_hunger", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"gain", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				10000, 
				10000, 
				"n"
			]
		}
	}, 
	"kt_fast": {
		"cls": "knight", 
		"name": "Stand Fast", 
		"desc": "While you hold 3 or more Resolve you take {value} less damage.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 290, 
		"icon": "T_kt_fast", 
		"path": "Vanguard", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:resolve:3", 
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
				200, 
				200, 
				"%"
			]
		}
	}, 
	"kt_rally": {
		"cls": "knight", 
		"name": "Rallying Presence", 
		"desc": "Your Arts deal {value} more damage.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_kt_rally", 
		"path": "Warlord", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:special", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"kt_bloodied": {
		"cls": "knight", 
		"name": "Bloodied Edge", 
		"desc": "You deal {value} more damage to enemies below 30% Life.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 710, 
		"icon": "T_kt_bloodied", 
		"path": "Reaver", 
		"key": "", 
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
				600, 
				600, 
				"%"
			]
		}
	}, 
	"kt_shield": {
		"cls": "knight", 
		"name": "Shield Discipline", 
		"desc": "Aegis absorbs {value} more and detonates {value} harder.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 290, 
		"icon": "T_kt_shield", 
		"path": "Vanguard", 
		"key": "", 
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
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"kt_cleaver": {
		"cls": "knight", 
		"name": "Armor Cleaver", 
		"desc": "Rivet has a {chance} chance to apply a second stack of Sundered.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 500, 
		"icon": "T_kt_cleaver", 
		"path": "Warlord", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
				"sel": "ab:k_rivet", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1200, 
				1200, 
				"%"
			]
		}
	}, 
	"kt_stoked": {
		"cls": "knight", 
		"name": "Stoked", 
		"desc": "Heat is {value} stronger and lasts {duration} longer.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 710, 
		"icon": "T_fx_kt_stoked", 
		"path": "Reaver", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"heat", 
				"$value", 
				0, 
				"$duration"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			], 
			"duration": [
				10000, 
				10000, 
				"s"
			]
		}
	}, 
	"kt_unbroken": {
		"cls": "knight", 
		"name": "Unbroken", 
		"desc": "A blow that would kill you leaves you at {heal} of Max HP instead. Once every {cooldown}.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 290, 
		"icon": "T_kt_unbroken", 
		"path": "Vanguard", 
		"key": "", 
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
				3000, 
				0, 
				"%"
			], 
			"cooldown": [
				600000, 
				0, 
				"s"
			]
		}
	}, 
	"kt_call": {
		"cls": "knight", 
		"name": "Warlord's Call", 
		"desc": "Using an Art grants 2 Resolve and {fury} Fury.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 500, 
		"icon": "T_kt_call", 
		"path": "Warlord", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"resolve", 
						2
					], 
					[
						"mana", 
						"$fury"
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"fury": [
				150000, 
				0, 
				"n"
			]
		}
	}, 
	"kt_rhythm": {
		"cls": "knight", 
		"name": "Executioner's Rhythm", 
		"desc": "Every kill grants {value} more damage for 6 seconds, stacking up to 5 times.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 710, 
		"icon": "T_kt_rhythm", 
		"path": "Reaver", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"bloodrush", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"kt_retaliate": {
		"cls": "knight", 
		"name": "Retaliation", 
		"desc": "When a melee attack hits you, {chance} chance to strike back for {damage} weapon damage.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 290, 
		"icon": "T_kt_retaliate", 
		"path": "Vanguard", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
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
					"melee"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				600, 
				600, 
				"%"
			], 
			"damage": [
				15000, 
				0, 
				"%"
			]
		}
	}, 
	"kt_wounds": {
		"cls": "knight", 
		"name": "Deep Wounds", 
		"desc": "Your Powers have a {chance} chance to leave what they hit Bleeding.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 500, 
		"icon": "T_kt_wounds", 
		"path": "Warlord", 
		"key": "", 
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
				"sel": "kind:strong", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				1500, 
				"%"
			]
		}
	}, 
	"kt_furnace": {
		"cls": "knight", 
		"name": "Furnace Heart", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 710, 
		"icon": "T_kt_furnace", 
		"path": "Reaver", 
		"key": "", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"kt_fortress": {
		"cls": "knight", 
		"name": "Living Fortress", 
		"desc": "{value} of your Armor is added to your Thorns.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 290, 
		"icon": "T_kt_fortress", 
		"path": "Vanguard", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"conv", 
				"armor", 
				"thorns", 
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
		}
	}, 
	"kt_chain": {
		"cls": "knight", 
		"name": "Chain Commander", 
		"desc": "Your Arts recharge {value} faster, and the first enemy an Art hits is Stunned (at most once every 3 seconds).", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 500, 
		"icon": "T_kt_chain", 
		"path": "Warlord", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:special", 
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
						"stun", 
						1
					]
				], 
				"sel": "kind:special", 
				"if": [
					"main"
				], 
				"icd": 30000
			}
		], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"kt_momentum": {
		"cls": "knight", 
		"name": "Reaper's Momentum", 
		"desc": "A kill with a Power takes {seconds} off the cooldowns of your Arts and grants {fury} Fury.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 710, 
		"icon": "T_kt_momentum", 
		"path": "Reaver", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"cd", 
						"kind:special", 
						"$seconds"
					], 
					[
						"mana", 
						"$fury"
					]
				], 
				"sel": "kind:strong"
			}
		], 
		"tok": {
			"seconds": [
				20000, 
				0, 
				"s"
			], 
			"fury": [
				300000, 
				0, 
				"n"
			]
		}
	}, 
	"kt_will": {
		"cls": "knight", 
		"name": "Iron Will", 
		"desc": "While a barrier protects you, you take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 290, 
		"icon": "T_kt_will", 
		"path": "Vanguard", 
		"key": "", 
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
				300, 
				300, 
				"%"
			]
		}
	}, 
	"kt_crowd": {
		"cls": "knight", 
		"name": "Crowd Breaker", 
		"desc": "While three or more enemies are within 4 m you deal {value} more damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 500, 
		"icon": "T_kt_crowd", 
		"path": "Warlord", 
		"key": "", 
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
				500, 
				500, 
				"%"
			]
		}
	}, 
	"kt_overheat": {
		"cls": "knight", 
		"name": "Overheat", 
		"desc": "You deal {value} more damage to Burning enemies.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 710, 
		"icon": "T_fx_kt_overheat", 
		"path": "Reaver", 
		"key": "", 
		"mods": [], 
		"fx": [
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
				500, 
				500, 
				"%"
			]
		}
	}, 
	"kt_eternal": {
		"cls": "knight", 
		"name": "Bulwark Eternal", 
		"desc": "At 5 Resolve you take {value} less damage, and your Powers Stun the enemy they hit first (at most once every 4 seconds).", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 290, 
		"icon": "T_kt_eternal", 
		"path": "Vanguard", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:resolve:5", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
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
				"sel": "kind:strong", 
				"if": [
					"h:stacks:resolve:5", 
					"main"
				], 
				"icd": 40000
			}
		], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"kt_conquest": {
		"cls": "knight", 
		"name": "Banner of Conquest", 
		"desc": "Your hits have a {chance} chance to send a shockwave: {damage} weapon damage to everything within 3 m of you (at most once every 0.4 seconds).", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 500, 
		"icon": "T_kt_conquest", 
		"path": "Warlord", 
		"key": "", 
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
						"near", 
						30
					]
				], 
				"ch": "$chance", 
				"icd": 4000
			}
		], 
		"tok": {
			"chance": [
				1200, 
				0, 
				"%"
			], 
			"damage": [
				8000, 
				0, 
				"%"
			]
		}
	}, 
	"kt_inferno": {
		"cls": "knight", 
		"name": "Inferno Oath", 
		"desc": "Your Fire skills set everything they hit Burning, and each one you cast returns {value} of your Fury.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 710, 
		"icon": "T_fx_kt_inferno", 
		"path": "Reaver", 
		"key": "", 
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
					]
				], 
				"sel": "tag:fire"
			}, 
			{
				"on": "cast", 
				"do": [
					[
						"mana_pct", 
						"$value"
					]
				], 
				"sel": "tag:fire"
			}
		], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"rt_eye": {
		"cls": "ranger", 
		"name": "Keen Eye", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 290, 
		"icon": "T_rt_eye", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"rt_fletch": {
		"cls": "ranger", 
		"name": "Fletcher", 
		"desc": "Your Strikes deal {value} more damage.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_rt_fletch", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"rt_feet": {
		"cls": "ranger", 
		"name": "Light Feet", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 710, 
		"icon": "T_rt_feet", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"rt_quiver": {
		"cls": "ranger", 
		"name": "Spare Quiver", 
		"desc": "Your Strikes generate {value} more Focus.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 920, 
		"icon": "T_rt_quiver", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"gain", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				10000, 
				10000, 
				"n"
			]
		}
	}, 
	"rt_prey": {
		"cls": "ranger", 
		"name": "Fresh Prey", 
		"desc": "{value} more Critical Hit Chance against enemies above half Life.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 290, 
		"icon": "T_rt_prey", 
		"path": "Marksman", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"ccrit", 
				"e:hp>:50", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"rt_barbs": {
		"cls": "ranger", 
		"name": "Barbed Tips", 
		"desc": "Your Poison deals {value} more damage.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_rt_barbs", 
		"path": "Trapper", 
		"key": "", 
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
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"rt_falconry": {
		"cls": "ranger", 
		"name": "Falconry", 
		"desc": "Your summons attack {value} more often.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 710, 
		"icon": "T_rt_falconry", 
		"path": "Falconer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"sumspd", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"rt_draw": {
		"cls": "ranger", 
		"name": "Far Sight", 
		"desc": "You deal {value} more damage to enemies farther than 6 m.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 290, 
		"icon": "T_rt_draw", 
		"path": "Marksman", 
		"key": "", 
		"mods": [
			[
				"vs_distant_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"rt_trip": {
		"cls": "ranger", 
		"name": "Tripwire", 
		"desc": "Your traps recharge {value} faster.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 500, 
		"icon": "T_rt_trip", 
		"path": "Trapper", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:trap", 
				"cd", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"rt_fleet": {
		"cls": "ranger", 
		"name": "Fleet", 
		"desc": "While no enemy is within 4 m your Attack Speed is increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 710, 
		"icon": "T_rt_fleet", 
		"path": "Falconer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"alone:40", 
				[
					[
						"aspd_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"rt_opening": {
		"cls": "ranger", 
		"name": "Opening Shot", 
		"desc": "Enemies above 90% Life are always hit critically.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 290, 
		"icon": "T_rt_opening", 
		"path": "Marksman", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"ccrit", 
				"e:hp>:90", 
				10000
			]
		], 
		"rules": [], 
		"tok": {}
	}, 
	"rt_bloom": {
		"cls": "ranger", 
		"name": "Venom Bloom", 
		"desc": "When a Poisoned enemy dies, the venom spreads: {stacks} stacks of Poison to every enemy within 2.5 m.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 500, 
		"icon": "T_rt_bloom", 
		"path": "Trapper", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"st_around", 
						"poison", 
						25, 
						2
					]
				], 
				"if": [
					"e:st:poison"
				]
			}
		], 
		"tok": {
			"stacks": [
				20000, 
				0, 
				"n"
			]
		}
	}, 
	"rt_wingmate": {
		"cls": "ranger", 
		"name": "Wingmate", 
		"desc": "Your summons stay {value} longer and hit {damage} harder.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 710, 
		"icon": "T_rt_wingmate", 
		"path": "Falconer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"sumdur", 
				"$value"
			], 
			[
				"amod", 
				"tag:summon", 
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
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"rt_hollow": {
		"cls": "ranger", 
		"name": "Hollow Points", 
		"desc": "Your Powers deal {value} more damage to distant enemies.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 290, 
		"icon": "T_rt_hollow", 
		"path": "Marksman", 
		"key": "", 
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
				"sel": "kind:strong", 
				"if": [
					"e:far"
				]
			}
		], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"rt_caltrops": {
		"cls": "ranger", 
		"name": "Caltrops", 
		"desc": "Your Area skills have a {chance} chance to Daze what they hit.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 500, 
		"icon": "T_rt_caltrops", 
		"path": "Trapper", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"dazed", 
						1
					]
				], 
				"sel": "tag:aoe", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"rt_run": {
		"cls": "ranger", 
		"name": "Hit and Run", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 710, 
		"icon": "T_fx_rt_run", 
		"path": "Falconer", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"rt_double": {
		"cls": "ranger", 
		"name": "Second Arrow", 
		"desc": "Your Powers have a {chance} chance to fire a second time at {value} strength.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 290, 
		"icon": "T_rt_double", 
		"path": "Marksman", 
		"key": "", 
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
				"sel": "kind:strong", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				3000, 
				0, 
				"%"
			], 
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"rt_chain": {
		"cls": "ranger", 
		"name": "Chain Reaction", 
		"desc": "Your Area skills reach {value} wider, and each hit has a {chance} chance to leave its target Vulnerable.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 500, 
		"icon": "T_rt_chain", 
		"path": "Trapper", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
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
				"sel": "tag:aoe", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"rt_pack": {
		"cls": "ranger", 
		"name": "Pack Tactics", 
		"desc": "While no enemy is within 4 m, your Attack Speed is increased by {value}.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 710, 
		"icon": "T_rt_pack", 
		"path": "Falconer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"alone:40", 
				[
					[
						"aspd_bp", 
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
		}
	}, 
	"rt_confirm": {
		"cls": "ranger", 
		"name": "Kill Confirmed", 
		"desc": "Killing a Marked enemy returns {focus} Focus.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 290, 
		"icon": "T_rt_confirm", 
		"path": "Marksman", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"mana", 
						"$focus"
					]
				], 
				"if": [
					"e:st:mark"
				]
			}
		], 
		"tok": {
			"focus": [
				40000, 
				40000, 
				"n"
			]
		}
	}, 
	"rt_neuro": {
		"cls": "ranger", 
		"name": "Neurotoxin", 
		"desc": "You deal {value} more damage to Poisoned enemies.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 500, 
		"icon": "T_rt_neuro", 
		"path": "Trapper", 
		"key": "", 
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
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"rt_updraft": {
		"cls": "ranger", 
		"name": "Updraft", 
		"desc": "Gale Arrow deals {value} more damage and shoves enemies {distance} farther.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 710, 
		"icon": "T_rt_updraft", 
		"path": "Falconer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_gale", 
				"dmg", 
				"$value"
			], 
			[
				"amod", 
				"ab:r_gale", 
				"knock", 
				"$distance"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			], 
			"distance": [
				3000, 
				3000, 
				"m"
			]
		}
	}, 
	"rt_oneshot": {
		"cls": "ranger", 
		"name": "One Shot", 
		"desc": "Your Powers deal {value} more damage to enemies above 80% Life.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 290, 
		"icon": "T_rt_oneshot", 
		"path": "Marksman", 
		"key": "", 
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
				"sel": "kind:strong", 
				"if": [
					"e:hp>:80"
				]
			}
		], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"rt_plague": {
		"cls": "ranger", 
		"name": "Plague Rain", 
		"desc": "Your Poison skills deal {damage} more damage, and Poison Damage is increased by {value}.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 500, 
		"icon": "T_rt_plague", 
		"path": "Trapper", 
		"key": "", 
		"mods": [
			[
				"dmg_poison_bp", 
				"bp", 
				2000, 
				2000
			]
		], 
		"fx": [
			[
				"amod", 
				"tag:poison", 
				"dmg", 
				"$damage"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			], 
			"damage": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"rt_apex": {
		"cls": "ranger", 
		"name": "Apex Predator", 
		"desc": "Your critical hits return {focus} Focus (at most four times a second).", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 710, 
		"icon": "T_rt_apex", 
		"path": "Falconer", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"mana", 
						"$focus"
					]
				], 
				"if": [
					"crit"
				], 
				"icd": 2500
			}
		], 
		"tok": {
			"focus": [
				30000, 
				0, 
				"n"
			]
		}
	}, 
	"mt_attune": {
		"cls": "mage", 
		"name": "Attunement", 
		"desc": "Your reactions (Thermal Shock, Shatter, Overload) deal {value} more damage.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 290, 
		"icon": "T_mt_attune", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"react_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"mt_reserve": {
		"cls": "mage", 
		"name": "Wellspring", 
		"desc": "Max Mana increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_mt_reserve", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mana", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"mt_focus": {
		"cls": "mage", 
		"name": "Focused Mind", 
		"desc": "Your Strikes deal {value} more damage.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 710, 
		"icon": "T_mt_focus", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"mt_warding": {
		"cls": "mage", 
		"name": "Warding", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 920, 
		"icon": "T_mt_warding", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"mt_tinder": {
		"cls": "mage", 
		"name": "Tinder", 
		"desc": "Your Fire skills are {value} more likely to set their target Burning.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 290, 
		"icon": "T_fx_mt_tinder", 
		"path": "Pyromancer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:fire", 
				"stchance", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"mt_biting": {
		"cls": "mage", 
		"name": "Biting Cold", 
		"desc": "Chilled is {value} stronger and lasts {value} longer.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_mt_biting", 
		"path": "Cryomancer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"chill", 
				"$value", 
				"$value", 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"mt_conductor": {
		"cls": "mage", 
		"name": "Conductor", 
		"desc": "Lightning Damage increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 710, 
		"icon": "T_mt_conductor", 
		"path": "Stormcaller", 
		"key": "", 
		"mods": [
			[
				"dmg_lightning_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"mt_wildfire": {
		"cls": "mage", 
		"name": "Wildfire", 
		"desc": "Your Burning deals {value} more damage.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 290, 
		"icon": "T_mt_wildfire", 
		"path": "Pyromancer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"burn", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"mt_frostbite": {
		"cls": "mage", 
		"name": "Frostbite", 
		"desc": "You deal {value} more damage to enemies that are slowed, held or unable to act.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 500, 
		"icon": "T_mt_frostbite", 
		"path": "Cryomancer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:ctl", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"mt_charge": {
		"cls": "mage", 
		"name": "Quick Charge", 
		"desc": "Your lightning abilities gain {value} Critical Hit Chance.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 710, 
		"icon": "T_mt_charge", 
		"path": "Stormcaller", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:lightning", 
				"crit", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				250, 
				250, 
				"%"
			]
		}
	}, 
	"mt_pyroclasm": {
		"cls": "mage", 
		"name": "Pyroclasm", 
		"desc": "Overload leaves every enemy within 2.5 m Burning and hits them for another {damage} weapon damage as fire.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 290, 
		"icon": "T_mt_pyroclasm", 
		"path": "Pyromancer", 
		"key": "", 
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
						"dmg", 
						"$damage", 
						"fire", 
						"splash", 
						25
					]
				], 
				"if": [
					"react:overload"
				]
			}
		], 
		"tok": {
			"damage": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"mt_deepfreeze": {
		"cls": "mage", 
		"name": "Deep Freeze", 
		"desc": "Thermal Shock Freezes its target.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 500, 
		"icon": "T_mt_deepfreeze", 
		"path": "Cryomancer", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"st", 
						"frozen", 
						1
					]
				], 
				"if": [
					"react:thermal"
				]
			}
		], 
		"tok": {}
	}, 
	"mt_overcharge": {
		"cls": "mage", 
		"name": "Overcharge", 
		"desc": "Shatter returns {mana} Mana and takes {seconds} off the cooldown of your Arts (at most twice a second).", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 710, 
		"icon": "T_mt_overcharge", 
		"path": "Stormcaller", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"mana", 
						"$mana"
					], 
					[
						"cd", 
						"kind:special", 
						"$seconds"
					]
				], 
				"if": [
					"react:shatter"
				], 
				"icd": 5000
			}
		], 
		"tok": {
			"mana": [
				80000, 
				0, 
				"n"
			], 
			"seconds": [
				10000, 
				0, 
				"s"
			]
		}
	}, 
	"mt_veil": {
		"cls": "mage", 
		"name": "Ashen Veil", 
		"desc": "When a melee attack hits you, {chance} chance to set the attacker Burning.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 290, 
		"icon": "T_mt_veil", 
		"path": "Pyromancer", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st", 
						"burn", 
						1
					]
				], 
				"if": [
					"melee"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"mt_icearmor": {
		"cls": "mage", 
		"name": "Ice Armor", 
		"desc": "Armor and Magic Resist increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 500, 
		"icon": "T_mt_icearmor", 
		"path": "Cryomancer", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				500, 
				500
			], 
			[
				"mres_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"mt_field": {
		"cls": "mage", 
		"name": "Static Field", 
		"desc": "Enemies that hit you have a {chance} chance to become Charged.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 710, 
		"icon": "T_mt_field", 
		"path": "Stormcaller", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st", 
						"static", 
						1
					]
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				1500, 
				"%"
			]
		}
	}, 
	"mt_twin": {
		"cls": "mage", 
		"name": "Twin Suns", 
		"desc": "Your Powers have a {chance} chance to strike a second time at {value} strength.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 290, 
		"icon": "T_mt_twin", 
		"path": "Pyromancer", 
		"key": "", 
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
				"sel": "kind:strong", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2500, 
				0, 
				"%"
			], 
			"value": [
				6500, 
				0, 
				"%"
			]
		}
	}, 
	"mt_zero": {
		"cls": "mage", 
		"name": "Absolute Zero", 
		"desc": "{value} more Critical Hit Chance against Frozen enemies.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 500, 
		"icon": "T_mt_zero", 
		"path": "Cryomancer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"ccrit", 
				"e:st:frozen", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"mt_eye": {
		"cls": "mage", 
		"name": "Eye of the Storm", 
		"desc": "Your Lightning skills deal {value} more damage, and each hit has a {chance} chance to leave its target Charged.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 710, 
		"icon": "T_mt_eye", 
		"path": "Stormcaller", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:lightning", 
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
						"static", 
						1
					]
				], 
				"sel": "tag:lightning", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"mt_fuel": {
		"cls": "mage", 
		"name": "Fuel", 
		"desc": "Killing a Burning enemy returns {mana} Mana.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 290, 
		"icon": "T_fx_mt_fuel", 
		"path": "Pyromancer", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"mana", 
						"$mana"
					]
				], 
				"if": [
					"e:st:burn"
				]
			}
		], 
		"tok": {
			"mana": [
				30000, 
				30000, 
				"n"
			]
		}
	}, 
	"mt_pace": {
		"cls": "mage", 
		"name": "Glacial Calm", 
		"desc": "While Spellward holds you take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 500, 
		"icon": "T_mt_pace", 
		"path": "Cryomancer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:spellward", 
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
				400, 
				"%"
			]
		}
	}, 
	"mt_surge": {
		"cls": "mage", 
		"name": "Surge", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 710, 
		"icon": "T_mt_surge", 
		"path": "Stormcaller", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"mt_chain": {
		"cls": "mage", 
		"name": "Lingering Embers", 
		"desc": "When a reaction goes off there is a {chance} chance that the mark it consumed stays on the target.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 290, 
		"icon": "T_fx_mt_chain", 
		"path": "Pyromancer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"react_keep"
			]
		], 
		"rules": [], 
		"tok": {
			"chance": [
				3500, 
				0, 
				"%"
			]
		}
	}, 
	"mt_shatter": {
		"cls": "mage", 
		"name": "Shattering Cold", 
		"desc": "Shatter also Freezes everything within 2 m of its target.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 500, 
		"icon": "T_mt_shatter", 
		"path": "Cryomancer", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"st_around", 
						"frozen", 
						20, 
						1
					]
				], 
				"if": [
					"react:shatter"
				]
			}
		], 
		"tok": {}
	}, 
	"mt_tempest": {
		"cls": "mage", 
		"name": "Tempest Mind", 
		"desc": "Every reaction grants {value} more damage for 6 seconds, stacking up to 5 times.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 710, 
		"icon": "T_mt_tempest", 
		"path": "Stormcaller", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"buff", 
						"resonance", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			]
		}
	}, 
	"at_lethal": {
		"cls": "assassin", 
		"name": "Lethality", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 290, 
		"icon": "T_at_lethal", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"at_swift": {
		"cls": "assassin", 
		"name": "Swift Blades", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_at_swift", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"at_elusive": {
		"cls": "assassin", 
		"name": "Elusive", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 710, 
		"icon": "T_at_elusive", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"at_skin": {
		"cls": "assassin", 
		"name": "Second Skin", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 920, 
		"icon": "T_at_skin", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"at_honed": {
		"cls": "assassin", 
		"name": "Razor Focus", 
		"desc": "Your Powers deal {value} more damage.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 290, 
		"icon": "T_at_honed", 
		"path": "Duelist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:strong", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"at_lurker": {
		"cls": "assassin", 
		"name": "Lurker", 
		"desc": "Your Strikes deal {value} more damage.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_at_lurker", 
		"path": "Shade", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"at_coated": {
		"cls": "assassin", 
		"name": "Coated Blades", 
		"desc": "Your Poison deals {value} more damage.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 710, 
		"icon": "T_at_coated", 
		"path": "Toxicologist", 
		"key": "", 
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
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"at_relentless": {
		"cls": "assassin", 
		"name": "Relentless", 
		"desc": "Using a Finisher returns {energy} Energy.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 290, 
		"icon": "T_at_relentless", 
		"path": "Duelist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"mana", 
						"$energy"
					]
				], 
				"sel": "tag:finisher"
			}
		], 
		"tok": {
			"energy": [
				30000, 
				30000, 
				"n"
			]
		}
	}, 
	"at_fade": {
		"cls": "assassin", 
		"name": "Quick Fade", 
		"desc": "Your shadow Arts recharge {value} faster.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 500, 
		"icon": "T_at_fade", 
		"path": "Shade", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:shadow", 
				"cd", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"at_serrated": {
		"cls": "assassin", 
		"name": "Serrated", 
		"desc": "Your Strikes have a {chance} chance to leave the target Bleeding.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 710, 
		"icon": "T_at_serrated", 
		"path": "Toxicologist", 
		"key": "", 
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
				"sel": "kind:basic", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"at_bone": {
		"cls": "assassin", 
		"name": "Cut to the Bone", 
		"desc": "Your Powers always hit critically against enemies below 50% Life.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 290, 
		"icon": "T_at_bone", 
		"path": "Duelist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"crit"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"e:hp<:50"
				]
			}
		], 
		"tok": {}
	}, 
	"at_dance": {
		"cls": "assassin", 
		"name": "Shadow Dance", 
		"desc": "Dodging an attack leaves you Veiled. Once every {cooldown}.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 500, 
		"icon": "T_at_dance", 
		"path": "Shade", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"cooldown": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"at_septic": {
		"cls": "assassin", 
		"name": "Septic", 
		"desc": "Each tick of your Poison has a {chance} chance to add another stack.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 710, 
		"icon": "T_at_septic", 
		"path": "Toxicologist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "dot", 
				"do": [
					[
						"st", 
						"poison", 
						1
					]
				], 
				"sel": "st:poison", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"at_instinct": {
		"cls": "assassin", 
		"name": "Killer Instinct", 
		"desc": "{value} more Critical Hit Chance against enemies below 50% Life.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 290, 
		"icon": "T_at_instinct", 
		"path": "Duelist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"ccrit", 
				"e:hp<:50", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"at_slippery": {
		"cls": "assassin", 
		"name": "Slippery", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 500, 
		"icon": "T_at_slippery", 
		"path": "Shade", 
		"key": "", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"at_scent": {
		"cls": "assassin", 
		"name": "Blood Scent", 
		"desc": "You deal {value} more damage to Bleeding and Ruptured enemies.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 710, 
		"icon": "T_at_scent", 
		"path": "Toxicologist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:bleed", 
				"$value", 
				"", 
				""
			], 
			[
				"cdmg", 
				"e:st:rupture", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"at_flawless": {
		"cls": "assassin", 
		"name": "Flawless", 
		"desc": "A kill with a Power restores {energy} Energy.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 290, 
		"icon": "T_at_flawless", 
		"path": "Duelist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"mana", 
						"$energy"
					]
				], 
				"sel": "kind:strong"
			}
		], 
		"tok": {
			"energy": [
				200000, 
				0, 
				"n"
			]
		}
	}, 
	"at_night": {
		"cls": "assassin", 
		"name": "Night's Embrace", 
		"desc": "While Veiled you take {value} less damage, and your Ambush Stuns its target.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 500, 
		"icon": "T_at_night", 
		"path": "Shade", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:veil", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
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
				"sel": "kind:basic", 
				"if": [
					"h:buff:veil"
				]
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"at_pandemic": {
		"cls": "assassin", 
		"name": "Pandemic", 
		"desc": "Your Poison skills leave a second stack of Poison on everything they hit.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 710, 
		"icon": "T_at_pandemic", 
		"path": "Toxicologist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
				"sel": "tag:poison"
			}
		], 
		"tok": {}
	}, 
	"at_poise": {
		"cls": "assassin", 
		"name": "Poised", 
		"desc": "While you hold 3 or more Combo you deal {value} more damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 290, 
		"icon": "T_at_poise", 
		"path": "Duelist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:combo:3", 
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
				300, 
				300, 
				"%"
			]
		}
	}, 
	"at_ghost": {
		"cls": "assassin", 
		"name": "Ghost", 
		"desc": "Your Arts recharge {value} faster.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 500, 
		"icon": "T_at_ghost", 
		"path": "Shade", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:special", 
				"cd", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"at_virulence": {
		"cls": "assassin", 
		"name": "Virulence", 
		"desc": "Your damage over time is increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 710, 
		"icon": "T_at_virulence", 
		"path": "Toxicologist", 
		"key": "", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"at_deathblow": {
		"cls": "assassin", 
		"name": "Deathblow", 
		"desc": "Your Powers deal {value} more damage to enemies below 35% Life.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 290, 
		"icon": "T_at_deathblow", 
		"path": "Duelist", 
		"key": "", 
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
				"sel": "kind:strong", 
				"if": [
					"e:hp<:35"
				]
			}
		], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"at_living": {
		"cls": "assassin", 
		"name": "Living Shadow", 
		"desc": "Your Strikes have a {chance} chance to strike again at {value} strength.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 500, 
		"icon": "T_at_living", 
		"path": "Shade", 
		"key": "", 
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
				"sel": "kind:basic", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2500, 
				0, 
				"%"
			], 
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"at_exsang": {
		"cls": "assassin", 
		"name": "Exsanguinate", 
		"desc": "Your Powers make {value} of their target's remaining Poison damage land at once.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 710, 
		"icon": "T_at_exsang", 
		"path": "Toxicologist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dot_burst", 
						"$value", 
						"poison"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"main", 
					"e:st:poison"
				]
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"ot_body": {
		"cls": "monk", 
		"name": "Granite Body", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 290, 
		"icon": "T_ot_body", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"ot_heavy": {
		"cls": "monk", 
		"name": "Hands of Granite", 
		"desc": "Your Strikes deal {value} more damage.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_ot_heavy", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"ot_hide": {
		"cls": "monk", 
		"name": "Stone Hide", 
		"desc": "Armor increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 710, 
		"icon": "T_ot_hide", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"ot_breath": {
		"cls": "monk", 
		"name": "Deep Breath", 
		"desc": "Your Strikes generate {value} more Ki.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ot_breath", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"gain", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				10000, 
				10000, 
				"n"
			]
		}
	}, 
	"ot_fault": {
		"cls": "monk", 
		"name": "Fault Lines", 
		"desc": "Your Earth skills deal {value} more damage.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 290, 
		"icon": "T_ot_fault", 
		"path": "Earthbreaker", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:earth", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"ot_stride": {
		"cls": "monk", 
		"name": "Long Stride", 
		"desc": "Movement Speed increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_ot_stride", 
		"path": "Avalanche", 
		"key": "", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"ot_bed": {
		"cls": "monk", 
		"name": "Bedrock", 
		"desc": "Getting hit grants a stack of Bedrock (at most once every 0.8 seconds): you take {value} less damage per stack, up to 5.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 710, 
		"icon": "T_ot_bed", 
		"path": "Bedrock", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"bedrock", 
				"$pot", 
				0, 
				0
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
				75, 
				"%"
			], 
			"pot": [
				0, 
				2500, 
				"%"
			]
		}
	}, 
	"ot_deep": {
		"cls": "monk", 
		"name": "Deep Quake", 
		"desc": "Your Strikes have a {chance} chance to add a second stack of Trembling.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 290, 
		"icon": "T_ot_deep", 
		"path": "Earthbreaker", 
		"key": "", 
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
				800, 
				800, 
				"%"
			]
		}
	}, 
	"ot_roll": {
		"cls": "monk", 
		"name": "Rolling Stone", 
		"desc": "Avalanche Charge recharges {value} faster and hits {value} harder.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 500, 
		"icon": "T_ot_roll", 
		"path": "Avalanche", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_charge", 
				"cd", 
				"$value"
			], 
			[
				"amod", 
				"ab:mk_charge", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"ot_living": {
		"cls": "monk", 
		"name": "Living Rock", 
		"desc": "Granite Skin absorbs {value} more and bursts {value} harder.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 710, 
		"icon": "T_ot_living", 
		"path": "Bedrock", 
		"key": "", 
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
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"ot_epicenter": {
		"cls": "monk", 
		"name": "Epicenter", 
		"desc": "When an Earth skill hits critically, the ground around its target erupts: {damage} weapon damage within 2.5 m (at most once every 0.5 seconds).", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 290, 
		"icon": "T_ot_epicenter", 
		"path": "Earthbreaker", 
		"key": "", 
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
						"splash", 
						25
					]
				], 
				"sel": "tag:earth", 
				"if": [
					"main", 
					"crit"
				], 
				"icd": 5000
			}
		], 
		"tok": {
			"damage": [
				10000, 
				0, 
				"%"
			]
		}
	}, 
	"ot_landslide": {
		"cls": "monk", 
		"name": "Landslide", 
		"desc": "Using an Art makes your next Power deal {value} more damage.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 500, 
		"icon": "T_ot_landslide", 
		"path": "Avalanche", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
				"sel": "kind:special"
			}
		], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"ot_unmoving": {
		"cls": "monk", 
		"name": "Unmoving Mountain", 
		"desc": "While below half Life you take {value} less damage, and your Strikes have a {chance} chance to Daze.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 710, 
		"icon": "T_ot_unmoving", 
		"path": "Bedrock", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:hp<:50", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"dazed", 
						1
					]
				], 
				"sel": "kind:basic", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"chance": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"ot_crush": {
		"cls": "monk", 
		"name": "Crushing Weight", 
		"desc": "Your Earth skills deal {value} more damage to enemies that are slowed, held or unable to act.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 290, 
		"icon": "T_ot_crush", 
		"path": "Earthbreaker", 
		"key": "", 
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
				"sel": "tag:earth", 
				"if": [
					"e:ctl"
				]
			}
		], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"ot_thunder": {
		"cls": "monk", 
		"name": "Rolling Thunder", 
		"desc": "Your Strikes have a {chance} chance to take 1 second off the cooldowns of your Arts.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 500, 
		"icon": "T_ot_thunder", 
		"path": "Avalanche", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"cd", 
						"kind:special", 
						10000
					]
				], 
				"sel": "kind:basic", 
				"if": [
					"main"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"ot_oath": {
		"cls": "monk", 
		"name": "Sentinel's Oath", 
		"desc": "Your summons hit {value} harder.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 710, 
		"icon": "T_ot_oath", 
		"path": "Bedrock", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1200, 
				1200, 
				"%"
			]
		}
	}, 
	"ot_cataclysm": {
		"cls": "monk", 
		"name": "Breaking Point", 
		"desc": "Your Powers always hit critically against enemies that are slowed, held or unable to act.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 290, 
		"icon": "T_ot_cataclysm", 
		"path": "Earthbreaker", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"crit"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"e:ctl"
				]
			}
		], 
		"tok": {}
	}, 
	"ot_quicken": {
		"cls": "monk", 
		"name": "Earthquake Stride", 
		"desc": "Movement Speed increased by {move} and Attack Speed by {value}.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 500, 
		"icon": "T_ot_quicken", 
		"path": "Avalanche", 
		"key": "", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				1500, 
				1500
			], 
			[
				"aspd_bp", 
				"bp", 
				1000, 
				1000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"move": [
				1500, 
				0, 
				"%"
			], 
			"value": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"ot_regrow": {
		"cls": "monk", 
		"name": "Regrowth", 
		"desc": "A kill heals you for {heal} of Max HP (at most once every 2 seconds).", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 710, 
		"icon": "T_ot_regrow", 
		"path": "Bedrock", 
		"key": "", 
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
				], 
				"icd": 20000
			}
		], 
		"tok": {
			"heal": [
				500, 
				0, 
				"%"
			]
		}
	}, 
	"ot_point": {
		"cls": "monk", 
		"name": "Shatterpoint", 
		"desc": "Each stack of Trembling a Quake shatters adds another {value} damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 290, 
		"icon": "T_fx_ot_point", 
		"path": "Earthbreaker", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:quake", 
				"eat", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"ot_boulder": {
		"cls": "monk", 
		"name": "Heavy Boulder", 
		"desc": "Boulder Toss deals {value} more damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 500, 
		"icon": "T_ot_boulder", 
		"path": "Avalanche", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_hurl", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"ot_granite": {
		"cls": "monk", 
		"name": "Granite Plates", 
		"desc": "You take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 710, 
		"icon": "T_fx_ot_granite", 
		"path": "Bedrock", 
		"key": "", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"ot_world": {
		"cls": "monk", 
		"name": "Worldbreaker", 
		"desc": "Your Arts leave everything they hit Staggered.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 290, 
		"icon": "T_ot_world", 
		"path": "Earthbreaker", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
				"sel": "kind:special"
			}
		], 
		"tok": {}
	}, 
	"ot_jugger": {
		"cls": "monk", 
		"name": "Juggernaut", 
		"desc": "Every kill grants a stack of Juggernaut for 6 seconds: {value} more damage and 3% Movement Speed each, up to 10.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 500, 
		"icon": "T_ot_jugger", 
		"path": "Avalanche", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"juggernaut", 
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
		}
	}, 
	"ot_eternal": {
		"cls": "monk", 
		"name": "Eternal Titan", 
		"desc": "Using an Art heals you for {heal} of Max HP.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 710, 
		"icon": "T_ot_eternal", 
		"path": "Bedrock", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"heal": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"et_vessel": {
		"cls": "elementalist", 
		"name": "Elemental Vessel", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 290, 
		"icon": "T_et_vessel", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"et_aether": {
		"cls": "elementalist", 
		"name": "Deep Aether", 
		"desc": "Max Aether increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_et_aether", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mana", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"et_focus": {
		"cls": "elementalist", 
		"name": "Attuned Focus", 
		"desc": "Your Strikes deal {value} more damage.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 710, 
		"icon": "T_et_focus", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"et_bond": {
		"cls": "elementalist", 
		"name": "Elemental Bond", 
		"desc": "Your reactions (Thermal Shock, Shatter, Overload) deal {value} more damage.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 920, 
		"icon": "T_et_bond", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"react_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"et_kindle": {
		"cls": "elementalist", 
		"name": "Kindling", 
		"desc": "Fire and Lightning Damage increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 290, 
		"icon": "T_fx_et_kindle", 
		"path": "Pyrestorm", 
		"key": "", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				400, 
				400
			], 
			[
				"dmg_lightning_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"et_rime": {
		"cls": "elementalist", 
		"name": "Rime and Rot", 
		"desc": "Cold and Poison Damage increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_et_rime", 
		"path": "Frostblight", 
		"key": "", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				400, 
				400
			], 
			[
				"dmg_poison_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"et_spark": {
		"cls": "elementalist", 
		"name": "Bright Spark", 
		"desc": "Your Lightning skills deal {value} more damage.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 710, 
		"icon": "T_et_spark", 
		"path": "Harmonist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:lightning", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"et_static": {
		"cls": "elementalist", 
		"name": "Live Wire", 
		"desc": "Your lightning abilities gain {value} Critical Hit Chance.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 290, 
		"icon": "T_et_static", 
		"path": "Pyrestorm", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:lightning", 
				"crit", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				250, 
				250, 
				"%"
			]
		}
	}, 
	"et_toxin": {
		"cls": "elementalist", 
		"name": "Creeping Toxin", 
		"desc": "Your Poison deals {value} more damage.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 500, 
		"icon": "T_et_toxin", 
		"path": "Frostblight", 
		"key": "", 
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
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"et_harmony": {
		"cls": "elementalist", 
		"name": "Harmony", 
		"desc": "Every attunement you hold grants {value} Attack Speed.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 710, 
		"icon": "T_et_harmony", 
		"path": "Harmonist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:att_fire", 
				[
					[
						"aspd_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:buff:att_cold", 
				[
					[
						"aspd_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:buff:att_storm", 
				[
					[
						"aspd_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:buff:att_venom", 
				[
					[
						"aspd_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"et_firestorm": {
		"cls": "elementalist", 
		"name": "Firestorm", 
		"desc": "Overload sets everything within 2.5 m Burning and burns it for another {damage} weapon damage as fire.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 290, 
		"icon": "T_fx_et_firestorm", 
		"path": "Pyrestorm", 
		"key": "", 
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
						"dmg", 
						"$damage", 
						"fire", 
						"splash", 
						25
					]
				], 
				"if": [
					"react:overload"
				]
			}
		], 
		"tok": {
			"damage": [
				9000, 
				0, 
				"%"
			]
		}
	}, 
	"et_blight": {
		"cls": "elementalist", 
		"name": "Frozen Blight", 
		"desc": "Shatter leaves two stacks of Poison on everything within 2 m of its target.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 500, 
		"icon": "T_et_blight", 
		"path": "Frostblight", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"st_around", 
						"poison", 
						20, 
						2
					]
				], 
				"if": [
					"react:shatter"
				]
			}
		], 
		"tok": {}
	}, 
	"et_surge": {
		"cls": "elementalist", 
		"name": "Prismatic Surge", 
		"desc": "A Prismatic Power restores {mana} Aether and takes {seconds} off the cooldowns of your Arts.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 710, 
		"icon": "T_et_surge", 
		"path": "Harmonist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"mana", 
						"$mana"
					], 
					[
						"cd", 
						"kind:special", 
						"$seconds"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:buff:prismatic"
				]
			}
		], 
		"tok": {
			"mana": [
				250000, 
				0, 
				"n"
			], 
			"seconds": [
				30000, 
				0, 
				"s"
			]
		}
	}, 
	"et_magma": {
		"cls": "elementalist", 
		"name": "Molten Core", 
		"desc": "Your Fire skills deal {value} more damage.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 290, 
		"icon": "T_et_magma", 
		"path": "Pyrestorm", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:fire", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"et_glacier": {
		"cls": "elementalist", 
		"name": "Glacial Heart", 
		"desc": "Your Cold skills deal {value} more damage.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 500, 
		"icon": "T_et_glacier", 
		"path": "Frostblight", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:cold", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"et_orbit": {
		"cls": "elementalist", 
		"name": "Toxic Weave", 
		"desc": "Your Poison skills deal {value} more damage.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 710, 
		"icon": "T_et_orbit", 
		"path": "Harmonist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:poison", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"et_blaze": {
		"cls": "elementalist", 
		"name": "Wildheart", 
		"desc": "Your Powers have a {chance} chance to strike a second time at {value} strength.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 290, 
		"icon": "T_et_blaze", 
		"path": "Pyrestorm", 
		"key": "", 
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
				"sel": "kind:strong", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2500, 
				0, 
				"%"
			], 
			"value": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"et_winter": {
		"cls": "elementalist", 
		"name": "Endless Winter", 
		"desc": "Your Area skills reach {value} wider.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 500, 
		"icon": "T_et_winter", 
		"path": "Frostblight", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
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
		}
	}, 
	"et_bulwark": {
		"cls": "elementalist", 
		"name": "Prismatic Bulwark", 
		"desc": "While Prismatic you take {value} less damage.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 710, 
		"icon": "T_et_bulwark", 
		"path": "Harmonist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:prismatic", 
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
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"et_insight": {
		"cls": "elementalist", 
		"name": "Searing Insight", 
		"desc": "Your fire abilities gain {value} Critical Hit Chance.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 290, 
		"icon": "T_fx_et_insight", 
		"path": "Pyrestorm", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:fire", 
				"crit", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				250, 
				250, 
				"%"
			]
		}
	}, 
	"et_clarity": {
		"cls": "elementalist", 
		"name": "Cold Clarity", 
		"desc": "You deal {value} more damage to enemies that are slowed, held or unable to act.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 500, 
		"icon": "T_et_clarity", 
		"path": "Frostblight", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:ctl", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"et_rhythm": {
		"cls": "elementalist", 
		"name": "Elemental Rhythm", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 710, 
		"icon": "T_et_rhythm", 
		"path": "Harmonist", 
		"key": "", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"et_sun": {
		"cls": "elementalist", 
		"name": "Heart of the Sun", 
		"desc": "A Prismatic Power also calls down the sun: {damage} weapon damage as fire within 3 m of its target.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 290, 
		"icon": "T_et_sun", 
		"path": "Pyrestorm", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"splash", 
						30
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:buff:prismatic"
				]
			}
		], 
		"tok": {
			"damage": [
				25000, 
				0, 
				"%"
			]
		}
	}, 
	"et_eternal": {
		"cls": "elementalist", 
		"name": "Eternal Frost", 
		"desc": "Thermal Shock Freezes its target and leaves two stacks of Poison.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 500, 
		"icon": "T_et_eternal", 
		"path": "Frostblight", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "react", 
				"do": [
					[
						"st", 
						"frozen", 
						1
					], 
					[
						"st", 
						"poison", 
						2
					]
				], 
				"if": [
					"react:thermal"
				]
			}
		], 
		"tok": {}
	}, 
	"et_ascend": {
		"cls": "elementalist", 
		"name": "Ascendance", 
		"desc": "Using an Art makes you Prismatic (at most once every 20 seconds), and while Prismatic you take {value} less damage.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 710, 
		"icon": "T_et_ascend", 
		"path": "Harmonist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:prismatic", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"prismatic", 
						1
					]
				], 
				"sel": "kind:special", 
				"icd": 200000
			}
		], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"kt_wall": {
		"cls": "knight", 
		"name": "Shield Wall", 
		"desc": "While a barrier protects you, your Armor is increased by {value}.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 290, 
		"icon": "T_kt_wall", 
		"path": "Vanguard", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:shield", 
				[
					[
						"armor_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"kt_rallycry": {
		"cls": "knight", 
		"name": "Rallying Cry", 
		"desc": "Raising War Banner heals you for {heal} of Max HP.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 500, 
		"icon": "T_kt_rallycry", 
		"path": "Warlord", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"sel": "ab:k_banner"
			}
		], 
		"tok": {
			"heal": [
				600, 
				400, 
				"%"
			]
		}
	}, 
	"kt_thirst": {
		"cls": "knight", 
		"name": "Bloodthirst", 
		"desc": "Your hits heal you for {heal} of Max HP (at most twice per second).", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 710, 
		"icon": "T_kt_thirst", 
		"path": "Reaver", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"if": [
					"main"
				], 
				"icd": 5000
			}
		], 
		"tok": {
			"heal": [
				40, 
				30, 
				"%"
			]
		}
	}, 
	"kt_bastion": {
		"cls": "knight", 
		"name": "Bastion", 
		"desc": "While three or more enemies are within 4 m you take {value} less damage.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 290, 
		"icon": "T_kt_bastion", 
		"path": "Vanguard", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"crowd:3", 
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
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"kt_command": {
		"cls": "knight", 
		"name": "Field Command", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 500, 
		"icon": "T_kt_command", 
		"path": "Warlord", 
		"key": "", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				1200, 
				1200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"kt_pyre": {
		"cls": "knight", 
		"name": "Executioner's Pyre", 
		"desc": "Your Powers deal {value} more damage and set everything within 3 m of their target Burning.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 710, 
		"icon": "T_fx_kt_pyre", 
		"path": "Reaver", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:strong", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st_around", 
						"burn", 
						30, 
						1
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"main"
				]
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"rt_steady": {
		"cls": "ranger", 
		"name": "Patient Hunter", 
		"desc": "While no enemy is within 4 m your Critical Hit Chance is increased by {value}.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 290, 
		"icon": "T_rt_steady", 
		"path": "Marksman", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"alone:40", 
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
				300, 
				300, 
				"%"
			]
		}
	}, 
	"rt_barbsnare": {
		"cls": "ranger", 
		"name": "Barbed Snares", 
		"desc": "Your traps leave everything they hit Vulnerable.", 
		"max": 1, 
		"req": 58, 
		"cap": "", 
		"x": 500, 
		"icon": "T_rt_barbsnare", 
		"path": "Trapper", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
				"sel": "tag:trap"
			}
		], 
		"tok": {}
	}, 
	"rt_fury": {
		"cls": "ranger", 
		"name": "Hawk's Fury", 
		"desc": "Skyhunter deals {value} more damage.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 710, 
		"icon": "T_fx_rt_fury", 
		"path": "Falconer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:r_hawk", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"rt_head": {
		"cls": "ranger", 
		"name": "Headhunter", 
		"desc": "You deal {value} more damage to enemies below 30% Life.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 290, 
		"icon": "T_rt_head", 
		"path": "Marksman", 
		"key": "", 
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
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"rt_mines": {
		"cls": "ranger", 
		"name": "Minefield", 
		"desc": "Your Area skills deal {value} more damage.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 500, 
		"icon": "T_fx_rt_mines", 
		"path": "Trapper", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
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
		}
	}, 
	"rt_wing": {
		"cls": "ranger", 
		"name": "Wingman", 
		"desc": "While no enemy is within 4 m, you deal {value} more damage.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 710, 
		"icon": "T_rt_wing", 
		"path": "Falconer", 
		"key": "", 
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
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"mt_kindled": {
		"cls": "mage", 
		"name": "Kindled Soul", 
		"desc": "You deal {value} more damage to Burning enemies.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 290, 
		"icon": "T_fx_mt_kindled", 
		"path": "Pyromancer", 
		"key": "", 
		"mods": [], 
		"fx": [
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
				400, 
				400, 
				"%"
			]
		}
	}, 
	"mt_permafrost": {
		"cls": "mage", 
		"name": "Frost Ward", 
		"desc": "When you are hit, everything within 3 m is Chilled (at most once every 2 seconds).", 
		"max": 1, 
		"req": 58, 
		"cap": "", 
		"x": 500, 
		"icon": "T_mt_permafrost", 
		"path": "Cryomancer", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st_near", 
						"chill", 
						30, 
						1
					]
				], 
				"icd": 20000
			}
		], 
		"tok": {}
	}, 
	"mt_overload": {
		"cls": "mage", 
		"name": "Thunderous Break", 
		"desc": "Stormbreak deals {value} more damage.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 710, 
		"icon": "T_mt_overload", 
		"path": "Stormcaller", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:m_clap", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"mt_phoenix": {
		"cls": "mage", 
		"name": "Phoenix Heart", 
		"desc": "Your Fire skills deal {value} more damage and recharge {cd} faster.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 290, 
		"icon": "T_fx_mt_phoenix", 
		"path": "Pyromancer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:fire", 
				"dmg", 
				"$value"
			], 
			[
				"amod", 
				"tag:fire", 
				"cd", 
				"$cd"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			], 
			"cd": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"mt_prison": {
		"cls": "mage", 
		"name": "Glacial Prison", 
		"desc": "You deal {value} more damage to enemies that are slowed, held or unable to act.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 500, 
		"icon": "T_mt_prison", 
		"path": "Cryomancer", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:ctl", 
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
		}
	}, 
	"mt_lord": {
		"cls": "mage", 
		"name": "Storm Lord", 
		"desc": "While more than half your Mana is left, your Attack Speed is increased by {value}.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 710, 
		"icon": "T_mt_lord", 
		"path": "Stormcaller", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:mana>:50", 
				[
					[
						"aspd_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"at_dancer": {
		"cls": "assassin", 
		"name": "Blade Dancer", 
		"desc": "Your Finishers heal you for {heal} of Max HP.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 290, 
		"icon": "T_at_dancer", 
		"path": "Duelist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"sel": "tag:finisher"
			}
		], 
		"tok": {
			"heal": [
				200, 
				150, 
				"%"
			]
		}
	}, 
	"at_veil": {
		"cls": "assassin", 
		"name": "Shadow Veil", 
		"desc": "While Veiled your Dodge Chance is increased by {value}.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 500, 
		"icon": "T_at_veil", 
		"path": "Shade", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:veil", 
				[
					[
						"dodge_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				500, 
				"%"
			]
		}
	}, 
	"at_toxic": {
		"cls": "assassin", 
		"name": "Toxic Blades", 
		"desc": "Your Strikes have a {chance} chance to Poison their target.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 710, 
		"icon": "T_at_toxic", 
		"path": "Toxicologist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
				"sel": "kind:basic", 
				"if": [
					"main"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				1000, 
				"%"
			]
		}
	}, 
	"at_master": {
		"cls": "assassin", 
		"name": "Finishing Master", 
		"desc": "Your Powers deal {value} more damage.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 290, 
		"icon": "T_at_master", 
		"path": "Duelist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:strong", 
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
		}
	}, 
	"at_stalker": {
		"cls": "assassin", 
		"name": "Nightstalker", 
		"desc": "A kill leaves you Veiled (at most once every 6 seconds).", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 500, 
		"icon": "T_at_stalker", 
		"path": "Shade", 
		"key": "", 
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
				"icd": 60000
			}
		], 
		"tok": {}
	}, 
	"at_plague": {
		"cls": "assassin", 
		"name": "Plague Bearer", 
		"desc": "An enemy that dies Poisoned spreads two stacks of Poison to everything within 3 m.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 710, 
		"icon": "T_at_plague", 
		"path": "Toxicologist", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"st_around", 
						"poison", 
						30, 
						2
					]
				], 
				"if": [
					"e:st:poison"
				]
			}
		], 
		"tok": {}
	}, 
	"ot_rift": {
		"cls": "monk", 
		"name": "Tectonic Rift", 
		"desc": "Your Quakes deal {value} more damage.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 290, 
		"icon": "T_ot_rift", 
		"path": "Earthbreaker", 
		"key": "", 
		"mods": [], 
		"fx": [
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
				800, 
				800, 
				"%"
			]
		}
	}, 
	"ot_rolling": {
		"cls": "monk", 
		"name": "Downhill Rush", 
		"desc": "Avalanche Charge recharges {value} faster.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 500, 
		"icon": "T_ot_rolling", 
		"path": "Avalanche", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:mk_charge", 
				"cd", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"ot_blood": {
		"cls": "monk", 
		"name": "Stone Blood", 
		"desc": "Your hits heal you for {heal} of Max HP (at most twice per second).", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 710, 
		"icon": "T_ot_blood", 
		"path": "Bedrock", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"if": [
					"main"
				], 
				"icd": 5000
			}
		], 
		"tok": {
			"heal": [
				40, 
				30, 
				"%"
			]
		}
	}, 
	"ot_seismic": {
		"cls": "monk", 
		"name": "Seismic Core", 
		"desc": "You deal {value} more damage to enemies that are slowed, held or unable to act.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 290, 
		"icon": "T_ot_seismic", 
		"path": "Earthbreaker", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:ctl", 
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
		}
	}, 
	"ot_unstop": {
		"cls": "monk", 
		"name": "Unstoppable", 
		"desc": "While three or more enemies are within 4 m you take {value} less damage.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 500, 
		"icon": "T_ot_unstop", 
		"path": "Avalanche", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"crowd:3", 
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
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"ot_mountain": {
		"cls": "monk", 
		"name": "Living Mountain", 
		"desc": "Armor and Magic Resist increased by {value}.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 710, 
		"icon": "T_ot_mountain", 
		"path": "Bedrock", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				2000, 
				2000
			], 
			[
				"mres_bp", 
				"bp", 
				2000, 
				2000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"et_cauter": {
		"cls": "elementalist", 
		"name": "Cauterize", 
		"desc": "Every kill heals you for {heal} of Max HP.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 290, 
		"icon": "T_et_cauter", 
		"path": "Pyrestorm", 
		"key": "", 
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
				100, 
				100, 
				"%"
			]
		}
	}, 
	"et_frozen": {
		"cls": "elementalist", 
		"name": "Frozen Ground", 
		"desc": "When you are hit, everything within 3 m is Chilled (at most once every 2 seconds).", 
		"max": 1, 
		"req": 58, 
		"cap": "", 
		"x": 500, 
		"icon": "T_et_frozen", 
		"path": "Frostblight", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st_near", 
						"chill", 
						30, 
						1
					]
				], 
				"icd": 20000
			}
		], 
		"tok": {}
	}, 
	"et_resonance": {
		"cls": "elementalist", 
		"name": "Resonance", 
		"desc": "While Prismatic you take {value} less damage.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 710, 
		"icon": "T_et_resonance", 
		"path": "Harmonist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:prismatic", 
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
				400, 
				"%"
			]
		}
	}, 
	"et_wildfire": {
		"cls": "elementalist", 
		"name": "Wildfire Soul", 
		"desc": "You deal {value} more damage to Burning enemies.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 290, 
		"icon": "T_et_wildfire", 
		"path": "Pyrestorm", 
		"key": "", 
		"mods": [], 
		"fx": [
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
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"et_glacial": {
		"cls": "elementalist", 
		"name": "Glacial Armor", 
		"desc": "While attuned to Cold you take {value} less damage.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 500, 
		"icon": "T_et_glacial", 
		"path": "Frostblight", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:att_cold", 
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
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"et_mastery": {
		"cls": "elementalist", 
		"name": "Elemental Mastery", 
		"desc": "While Prismatic you deal {value} more damage.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 710, 
		"icon": "T_et_mastery", 
		"path": "Harmonist", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:prismatic", 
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
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"kb_might": {
		"cls": "knight", 
		"name": "Raw Might", 
		"desc": "Strength increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 80, 
		"icon": "T_kb_might", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"main", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"kb_bramble": {
		"cls": "knight", 
		"name": "Bramble Mail", 
		"desc": "{value} of your Armor is added to your Thorns.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 80, 
		"icon": "T_kb_bramble", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_thorns_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"kb_whet": {
		"cls": "knight", 
		"name": "Whetted Steel", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 920, 
		"icon": "T_kb_whet", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"kb_runed": {
		"cls": "knight", 
		"name": "Runed Plate", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 80, 
		"icon": "T_kb_runed", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"kb_cleave": {
		"cls": "knight", 
		"name": "Cleaving Weight", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 920, 
		"icon": "T_kb_cleave", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"kb_barbs": {
		"cls": "knight", 
		"name": "Barbed Bulwark", 
		"desc": "Your Thorns deal {value} more damage.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 80, 
		"icon": "T_kb_barbs", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				1000, 
				1000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"kb_tempo": {
		"cls": "knight", 
		"name": "War Cadence", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 920, 
		"icon": "T_kb_tempo", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"kb_scarred": {
		"cls": "knight", 
		"name": "Scarred Veteran", 
		"desc": "You take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 80, 
		"icon": "T_kb_scarred", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"kb_titan": {
		"cls": "knight", 
		"name": "Titan's Sinew", 
		"desc": "Strength increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 920, 
		"icon": "T_kb_titan", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"primary_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"rb_steady": {
		"cls": "ranger", 
		"name": "Steady Hands", 
		"desc": "Dexterity increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 80, 
		"icon": "T_rb_steady", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"main", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"rb_padded": {
		"cls": "ranger", 
		"name": "Padded Leathers", 
		"desc": "Armor increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 80, 
		"icon": "T_rb_padded", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"rb_string": {
		"cls": "ranger", 
		"name": "Taut String", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 920, 
		"icon": "T_rb_string", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"rb_rations": {
		"cls": "ranger", 
		"name": "Trail Rations", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 80, 
		"icon": "T_rb_rations", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"rb_cruel": {
		"cls": "ranger", 
		"name": "Cruel Aim", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 920, 
		"icon": "T_rb_cruel", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"rb_woodcraft": {
		"cls": "ranger", 
		"name": "Woodcraft", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 80, 
		"icon": "T_rb_woodcraft", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"rb_bodkin": {
		"cls": "ranger", 
		"name": "Bodkin Points", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 920, 
		"icon": "T_rb_bodkin", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"rb_weathered": {
		"cls": "ranger", 
		"name": "Weathered", 
		"desc": "You take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 80, 
		"icon": "T_rb_weathered", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"rb_poise": {
		"cls": "ranger", 
		"name": "Predator's Poise", 
		"desc": "Dexterity increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 920, 
		"icon": "T_rb_poise", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"primary_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"mb_bright": {
		"cls": "mage", 
		"name": "Bright Mind", 
		"desc": "Intelligence increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 80, 
		"icon": "T_mb_bright", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"main", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"mb_wards": {
		"cls": "mage", 
		"name": "Woven Wards", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 80, 
		"icon": "T_mb_wards", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"mb_lucid": {
		"cls": "mage", 
		"name": "Lucid Aim", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 920, 
		"icon": "T_mb_lucid", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"mb_glyphs": {
		"cls": "mage", 
		"name": "Glyphed Robes", 
		"desc": "Armor increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 80, 
		"icon": "T_fx_mb_glyphs", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"mb_insight": {
		"cls": "mage", 
		"name": "Searing Insight", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 920, 
		"icon": "T_mb_insight", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"mb_stream": {
		"cls": "mage", 
		"name": "Clear Stream", 
		"desc": "Mana per second increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 80, 
		"icon": "T_mb_stream", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"manaregen", 
				"int", 
				10000, 
				10000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				10000, 
				10000, 
				"n"
			]
		}
	}, 
	"mb_incant": {
		"cls": "mage", 
		"name": "Quick Incantation", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 920, 
		"icon": "T_mb_incant", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"mb_shell": {
		"cls": "mage", 
		"name": "Spell Shell", 
		"desc": "You take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 80, 
		"icon": "T_mb_shell", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"mb_vast": {
		"cls": "mage", 
		"name": "Vast Intellect", 
		"desc": "Intelligence increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 920, 
		"icon": "T_mb_vast", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"primary_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"ab_grace": {
		"cls": "assassin", 
		"name": "Cat's Grace", 
		"desc": "Dexterity increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ab_grace", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"main", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"ab_studded": {
		"cls": "assassin", 
		"name": "Studded Leather", 
		"desc": "Armor increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ab_studded", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"ab_keen": {
		"cls": "assassin", 
		"name": "Keen Blades", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ab_keen", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"ab_ward": {
		"cls": "assassin", 
		"name": "Shadow Ward", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ab_ward", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"ab_razor": {
		"cls": "assassin", 
		"name": "Razor Edge", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ab_razor", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"ab_recover": {
		"cls": "assassin", 
		"name": "Quick Recovery", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ab_recover", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"ab_spring": {
		"cls": "assassin", 
		"name": "Coiled Spring", 
		"desc": "Max Energy increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ab_spring", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mana", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"ab_ghost": {
		"cls": "assassin", 
		"name": "Ghost Step", 
		"desc": "You take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ab_ghost", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"ab_pred": {
		"cls": "assassin", 
		"name": "Predatory Grace", 
		"desc": "Dexterity increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ab_pred", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"primary_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"ob_strength": {
		"cls": "monk", 
		"name": "Granite Fists", 
		"desc": "Strength increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ob_strength", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"main", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"ob_wraps": {
		"cls": "monk", 
		"name": "Bound Wraps", 
		"desc": "Armor increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ob_wraps", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"ob_keen": {
		"cls": "monk", 
		"name": "Keen Eye", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ob_keen", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"ob_spirit": {
		"cls": "monk", 
		"name": "Spirit Ward", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ob_spirit", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"ob_harden": {
		"cls": "monk", 
		"name": "Hardened Fists", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ob_harden", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"ob_breath": {
		"cls": "monk", 
		"name": "Steady Breath", 
		"desc": "Ki per second increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ob_breath", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"manaregen", 
				"int", 
				10000, 
				10000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				10000, 
				10000, 
				"n"
			]
		}
	}, 
	"ob_quake": {
		"cls": "monk", 
		"name": "Seismic Force", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ob_quake", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"ob_still": {
		"cls": "monk", 
		"name": "Stillness", 
		"desc": "You take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ob_still", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"ob_master": {
		"cls": "monk", 
		"name": "Grandmaster", 
		"desc": "Strength increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ob_master", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"primary_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"eb_mind": {
		"cls": "elementalist", 
		"name": "Elemental Mind", 
		"desc": "Intelligence increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 80, 
		"icon": "T_eb_mind", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"main", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"eb_wards": {
		"cls": "elementalist", 
		"name": "Prismatic Wards", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 80, 
		"icon": "T_eb_wards", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"eb_eye": {
		"cls": "elementalist", 
		"name": "Storm Eye", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 920, 
		"icon": "T_eb_eye", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"eb_robes": {
		"cls": "elementalist", 
		"name": "Weathered Robes", 
		"desc": "Armor increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 80, 
		"icon": "T_eb_robes", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"eb_fury": {
		"cls": "elementalist", 
		"name": "Fourfold Fury", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 920, 
		"icon": "T_eb_fury", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"eb_flow": {
		"cls": "elementalist", 
		"name": "Aether Flow", 
		"desc": "Aether per second increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 80, 
		"icon": "T_eb_flow", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"manaregen", 
				"int", 
				10000, 
				10000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				10000, 
				10000, 
				"n"
			]
		}
	}, 
	"eb_tempo": {
		"cls": "elementalist", 
		"name": "Quick Weaving", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 920, 
		"icon": "T_fx_eb_tempo", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"eb_shell": {
		"cls": "elementalist", 
		"name": "Storm Shell", 
		"desc": "You take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 80, 
		"icon": "T_eb_shell", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"eb_vast": {
		"cls": "elementalist", 
		"name": "Boundless Mind", 
		"desc": "Intelligence increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 920, 
		"icon": "T_eb_vast", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"primary_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"kb_iron": {
		"cls": "knight", 
		"name": "Unbreakable Frame", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 80, 
		"icon": "T_kb_iron", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"kb_edge": {
		"cls": "knight", 
		"name": "Tempered Edge", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 920, 
		"icon": "T_kb_edge", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"rb_hardy": {
		"cls": "ranger", 
		"name": "Hardy", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 80, 
		"icon": "T_rb_hardy", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"rb_craft": {
		"cls": "ranger", 
		"name": "Fletcher's Craft", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 920, 
		"icon": "T_rb_craft", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"mb_aegis": {
		"cls": "mage", 
		"name": "Arcane Skin", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 80, 
		"icon": "T_mb_aegis", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"mb_focus": {
		"cls": "mage", 
		"name": "Arcane Focus", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 920, 
		"icon": "T_mb_focus", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"ab_tough": {
		"cls": "assassin", 
		"name": "Tanned Hide", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ab_tough", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"ab_lethal": {
		"cls": "assassin", 
		"name": "Mortal Edge", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ab_lethal", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"ob_body": {
		"cls": "monk", 
		"name": "Iron Body", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 80, 
		"icon": "T_ob_body", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"ob_palm": {
		"cls": "monk", 
		"name": "Iron Palm", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 920, 
		"icon": "T_ob_palm", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"eb_vigor": {
		"cls": "elementalist", 
		"name": "Aether Vigor", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 80, 
		"icon": "T_eb_vigor", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"eb_tempest": {
		"cls": "elementalist", 
		"name": "Tempest Weave", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 920, 
		"icon": "T_eb_tempest", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"as_ironclad_0": {
		"cls": "knight", 
		"name": "Unyielding", 
		"desc": "You gain Resolve twice as often. While you hold 5 Resolve, your Melee hits Stagger (at most once every 2 seconds).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_ironclad_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"buff", 
						"resolve", 
						1
					]
				], 
				"icd": 8000
			}, 
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"stagger", 
						1
					]
				], 
				"sel": "tag:melee", 
				"if": [
					"h:stacks:resolve:5", 
					"main"
				], 
				"icd": 20000
			}
		], 
		"tok": {}, 
		"asc": "ironclad", 
		"row": 0, 
		"col": 0
	}, 
	"as_ironclad_1": {
		"cls": "knight", 
		"name": "Plated Skin", 
		"desc": "Armor increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_ironclad_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				3000, 
				3000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "ironclad", 
		"row": 1, 
		"col": 0
	}, 
	"as_ironclad_2": {
		"cls": "knight", 
		"name": "Spiked Plate", 
		"desc": "{value} of your Armor is added to your Thorns.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_ironclad_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"conv", 
				"armor", 
				"thorns", 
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
		"asc": "ironclad", 
		"row": 1, 
		"col": 1
	}, 
	"as_ironclad_3": {
		"cls": "knight", 
		"name": "Phalanx", 
		"desc": "While three or more enemies are within 4 m you take {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_ironclad_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"crowd:3", 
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
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "ironclad", 
		"row": 2, 
		"col": 0
	}, 
	"as_ironclad_4": {
		"cls": "knight", 
		"name": "Retribution", 
		"desc": "When a melee attack hits you, you strike back at everything within 2.5 m for {damage} weapon damage (at most once a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_ironclad_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"near", 
						25
					]
				], 
				"if": [
					"melee"
				], 
				"icd": 10000
			}
		], 
		"tok": {
			"damage": [
				12000, 
				0, 
				"%"
			]
		}, 
		"asc": "ironclad", 
		"row": 2, 
		"col": 1
	}, 
	"as_ironclad_5": {
		"cls": "knight", 
		"name": "Last Bastion", 
		"desc": "A blow that would kill you leaves you at {heal} of Max HP instead. Once every {cooldown}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_ironclad_5", 
		"path": "", 
		"key": "", 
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
				4000, 
				0, 
				"%"
			], 
			"cooldown": [
				600000, 
				0, 
				"s"
			]
		}, 
		"asc": "ironclad", 
		"row": 3, 
		"col": 0
	}, 
	"as_ironclad_6": {
		"cls": "knight", 
		"name": "Iron Recovery", 
		"desc": "While you hold 3 or more Resolve you heal {heal} of Max HP every second.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_ironclad_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"if": [
					"h:stacks:resolve:3"
				]
			}
		], 
		"tok": {
			"heal": [
				100, 
				0, 
				"%"
			]
		}, 
		"asc": "ironclad", 
		"row": 3, 
		"col": 1
	}, 
	"as_ironclad_7": {
		"cls": "knight", 
		"name": "Living Citadel", 
		"desc": "You take {value} less damage and your Thorns deal {thorns} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_ironclad_7", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				1500, 
				1500
			], 
			[
				"thorns_bp", 
				"bp", 
				5000, 
				5000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"thorns": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "ironclad", 
		"row": 4, 
		"col": 0
	}, 
	"as_ironclad_8": {
		"cls": "knight", 
		"name": "Avenger", 
		"desc": "Every hit you take grants Vengeance for 5 seconds: {value} more damage per stack, up to 10 (at most three times a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_ironclad_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"buff", 
						"avenge", 
						1
					]
				], 
				"icd": 3000
			}
		], 
		"tok": {
			"value": [
				300, 
				0, 
				"%"
			]
		}, 
		"asc": "ironclad", 
		"row": 4, 
		"col": 1
	}, 
	"as_warlord_0": {
		"cls": "knight", 
		"name": "Battle Commander", 
		"desc": "Using an Art grants War Cry for 8 seconds: you deal {value} more damage and gain {attackSpeed} Attack Speed.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_warlord_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"warcry", 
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
			], 
			"attackSpeed": [
				1000, 
				0, 
				"%"
			]
		}, 
		"asc": "warlord", 
		"row": 0, 
		"col": 0
	}, 
	"as_warlord_1": {
		"cls": "knight", 
		"name": "Drill Sergeant", 
		"desc": "Your Arts recharge {value} faster.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_warlord_1", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:special", 
				"cd", 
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
		"asc": "warlord", 
		"row": 1, 
		"col": 0
	}, 
	"as_warlord_2": {
		"cls": "knight", 
		"name": "Rallying Shout", 
		"desc": "Using an Art heals you for {heal} of Max HP.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_warlord_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"heal": [
				600, 
				0, 
				"%"
			]
		}, 
		"asc": "warlord", 
		"row": 1, 
		"col": 1
	}, 
	"as_warlord_3": {
		"cls": "knight", 
		"name": "Marching Orders", 
		"desc": "While War Cry lasts you move {value} faster and take {dr} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_warlord_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:warcry", 
				[
					[
						"move_bp", 
						"$value"
					], 
					[
						"dr_bp", 
						"$dr"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"dr": [
				800, 
				0, 
				"%"
			]
		}, 
		"asc": "warlord", 
		"row": 2, 
		"col": 0
	}, 
	"as_warlord_4": {
		"cls": "knight", 
		"name": "Spoils of War", 
		"desc": "A kill grants {fury} Fury.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_warlord_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"mana", 
						"$fury"
					]
				]
			}
		], 
		"tok": {
			"fury": [
				50000, 
				0, 
				"n"
			]
		}, 
		"asc": "warlord", 
		"row": 2, 
		"col": 1
	}, 
	"as_warlord_5": {
		"cls": "knight", 
		"name": "Wide Command", 
		"desc": "Your Arts reach {value} wider.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_warlord_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:special", 
				"splash", 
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
		"asc": "warlord", 
		"row": 3, 
		"col": 0
	}, 
	"as_warlord_6": {
		"cls": "knight", 
		"name": "Relentless", 
		"desc": "A kill with a Power takes {seconds} off the cooldowns of your Arts.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_warlord_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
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
				20000, 
				0, 
				"s"
			]
		}, 
		"asc": "warlord", 
		"row": 3, 
		"col": 1
	}, 
	"as_warlord_7": {
		"cls": "knight", 
		"name": "Warlord's Banner", 
		"desc": "War Cry lasts {duration} longer, and while it lasts you take {dr} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_warlord_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"warcry", 
				0, 
				0, 
				"$duration"
			], 
			[
				"cstat", 
				"h:buff:warcry", 
				[
					[
						"dr_bp", 
						"$dr"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"duration": [
				80000, 
				0, 
				"s"
			], 
			"dr": [
				1000, 
				0, 
				"%"
			]
		}, 
		"asc": "warlord", 
		"row": 4, 
		"col": 0
	}, 
	"as_warlord_8": {
		"cls": "knight", 
		"name": "Endless Assault", 
		"desc": "While War Cry lasts, every Strike takes {seconds} off the cooldowns of your Arts (at most four times a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_warlord_8", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:basic", 
				"if": [
					"h:buff:warcry", 
					"main"
				], 
				"icd": 2500
			}
		], 
		"tok": {
			"seconds": [
				5000, 
				0, 
				"s"
			]
		}, 
		"asc": "warlord", 
		"row": 4, 
		"col": 1
	}, 
	"as_pyreknight_0": {
		"cls": "knight", 
		"name": "Burning Blade", 
		"desc": "Your Melee hits set their target Burning, and you deal {value} more damage to Burning enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_pyreknight_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:burn", 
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
						"burn", 
						1
					]
				], 
				"sel": "tag:melee", 
				"if": [
					"main"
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
		"asc": "pyreknight", 
		"row": 0, 
		"col": 0
	}, 
	"as_pyreknight_1": {
		"cls": "knight", 
		"name": "Kindled Steel", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_pyreknight_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "pyreknight", 
		"row": 1, 
		"col": 0
	}, 
	"as_pyreknight_2": {
		"cls": "knight", 
		"name": "Searing Core", 
		"desc": "Burning is {value} stronger.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_pyreknight_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"burn", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4500, 
				0, 
				"%"
			]
		}, 
		"asc": "pyreknight", 
		"row": 1, 
		"col": 1
	}, 
	"as_pyreknight_3": {
		"cls": "knight", 
		"name": "Cauterize", 
		"desc": "A kill of a Burning enemy heals you for {heal} of Max HP.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_pyreknight_3", 
		"path": "", 
		"key": "", 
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
				], 
				"if": [
					"e:st:burn"
				]
			}
		], 
		"tok": {
			"heal": [
				400, 
				0, 
				"%"
			]
		}, 
		"asc": "pyreknight", 
		"row": 2, 
		"col": 0
	}, 
	"as_pyreknight_4": {
		"cls": "knight", 
		"name": "Wildfire", 
		"desc": "When a Burning enemy dies, everything within 3 m catches fire.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_pyreknight_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"st_around", 
						"burn", 
						30, 
						1
					]
				], 
				"if": [
					"e:st:burn"
				]
			}
		], 
		"tok": {}, 
		"asc": "pyreknight", 
		"row": 2, 
		"col": 1
	}, 
	"as_pyreknight_5": {
		"cls": "knight", 
		"name": "Molten Strikes", 
		"desc": "Every third Strike erupts: {damage} weapon damage as Fire within 2.5 m of its target.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_pyreknight_5", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:basic", 
				"if": [
					"main"
				], 
				"nth": 30000
			}
		], 
		"tok": {
			"damage": [
				12000, 
				0, 
				"%"
			]
		}, 
		"asc": "pyreknight", 
		"row": 3, 
		"col": 0
	}, 
	"as_pyreknight_6": {
		"cls": "knight", 
		"name": "Fire Ward", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_pyreknight_6", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				3000, 
				3000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "pyreknight", 
		"row": 3, 
		"col": 1
	}, 
	"as_pyreknight_7": {
		"cls": "knight", 
		"name": "Inferno", 
		"desc": "Burning enemies take {value} more damage from all your hits.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_pyreknight_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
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
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "pyreknight", 
		"row": 4, 
		"col": 0
	}, 
	"as_pyreknight_8": {
		"cls": "knight", 
		"name": "Pyre Lord", 
		"desc": "Your Powers erupt where they land: {damage} weapon damage as Fire within 3 m of their target.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_pyreknight_8", 
		"path": "", 
		"key": "", 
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
						30
					]
				], 
				"sel": "kind:strong", 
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
		"asc": "pyreknight", 
		"row": 4, 
		"col": 1
	}, 
	"as_windrunner_0": {
		"cls": "ranger", 
		"name": "Threefold Volley", 
		"desc": "Your Projectile skills fire in three directions: every hit sends two more projectiles at random enemies, each for {value} weapon damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_windrunner_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$value", 
						"same", 
						"rand", 
						0
					], 
					[
						"dmg", 
						"$value", 
						"same", 
						"rand", 
						0
					]
				], 
				"sel": "tag:projectile", 
				"if": [
					"main"
				]
			}
		], 
		"tok": {
			"value": [
				4500, 
				0, 
				"%"
			]
		}, 
		"asc": "windrunner", 
		"row": 0, 
		"col": 0
	}, 
	"as_windrunner_1": {
		"cls": "ranger", 
		"name": "Swift Heels", 
		"desc": "Movement Speed increased by {value} and Dodge Chance by {dodge}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_windrunner_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				1500, 
				1500
			], 
			[
				"dodge_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"dodge": [
				600, 
				0, 
				"%"
			]
		}, 
		"asc": "windrunner", 
		"row": 1, 
		"col": 0
	}, 
	"as_windrunner_2": {
		"cls": "ranger", 
		"name": "Tailwind Arrows", 
		"desc": "Your Projectile skills deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_windrunner_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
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
		"asc": "windrunner", 
		"row": 1, 
		"col": 1
	}, 
	"as_windrunner_3": {
		"cls": "ranger", 
		"name": "Far Shot", 
		"desc": "You deal {value} more damage to distant enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_windrunner_3", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"vs_distant_bp", 
				"bp", 
				3000, 
				3000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "windrunner", 
		"row": 2, 
		"col": 0
	}, 
	"as_windrunner_4": {
		"cls": "ranger", 
		"name": "Rapid Nock", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_windrunner_4", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				1500, 
				1500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "windrunner", 
		"row": 2, 
		"col": 1
	}, 
	"as_windrunner_5": {
		"cls": "ranger", 
		"name": "Fourth Wind", 
		"desc": "Your projectiles split once more: every Projectile hit sends another one at a random enemy for {value} weapon damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_windrunner_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$value", 
						"same", 
						"rand", 
						0
					]
				], 
				"sel": "tag:projectile", 
				"if": [
					"main"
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
		"asc": "windrunner", 
		"row": 3, 
		"col": 0
	}, 
	"as_windrunner_6": {
		"cls": "ranger", 
		"name": "Gale Step", 
		"desc": "Dodging an attack grants Tailwind for 4 seconds: {value} Attack Speed.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_windrunner_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"buff", 
						"tailwind", 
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
		"asc": "windrunner", 
		"row": 3, 
		"col": 1
	}, 
	"as_windrunner_7": {
		"cls": "ranger", 
		"name": "Storm of Arrows", 
		"desc": "Your Projectile skills have a {chance} chance to fire again at {value} strength.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_windrunner_7", 
		"path": "", 
		"key": "", 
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
				"sel": "tag:projectile", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				3500, 
				0, 
				"%"
			], 
			"value": [
				7000, 
				0, 
				"%"
			]
		}, 
		"asc": "windrunner", 
		"row": 4, 
		"col": 0
	}, 
	"as_windrunner_8": {
		"cls": "ranger", 
		"name": "Eye of the Gale", 
		"desc": "Your Projectile skills always hit critically against enemies above 80% Life.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_windrunner_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"crit"
					]
				], 
				"sel": "tag:projectile", 
				"if": [
					"e:hp>:80"
				]
			}
		], 
		"tok": {}, 
		"asc": "windrunner", 
		"row": 4, 
		"col": 1
	}, 
	"as_venomstalker_0": {
		"cls": "ranger", 
		"name": "Toxic Arsenal", 
		"desc": "Your hits have a {chance} chance to Poison, and you deal {value} more damage to Poisoned enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_venomstalker_0", 
		"path": "", 
		"key": "", 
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
					"main"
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
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"asc": "venomstalker", 
		"row": 0, 
		"col": 0
	}, 
	"as_venomstalker_1": {
		"cls": "ranger", 
		"name": "Barbed Venom", 
		"desc": "Poison Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_venomstalker_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_poison_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "venomstalker", 
		"row": 1, 
		"col": 0
	}, 
	"as_venomstalker_2": {
		"cls": "ranger", 
		"name": "Patient Venom", 
		"desc": "Poison lasts {value} longer.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_venomstalker_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"poison", 
				0, 
				"$value", 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "venomstalker", 
		"row": 1, 
		"col": 1
	}, 
	"as_venomstalker_3": {
		"cls": "ranger", 
		"name": "Spreading Rot", 
		"desc": "When a Poisoned enemy dies, everything within 3 m is Poisoned twice.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_venomstalker_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"st_around", 
						"poison", 
						30, 
						2
					]
				], 
				"if": [
					"e:st:poison"
				]
			}
		], 
		"tok": {}, 
		"asc": "venomstalker", 
		"row": 2, 
		"col": 0
	}, 
	"as_venomstalker_4": {
		"cls": "ranger", 
		"name": "Toxic Cloud", 
		"desc": "Your Area skills have a {chance} chance to Poison what they hit.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_venomstalker_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
				"sel": "tag:aoe", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "venomstalker", 
		"row": 2, 
		"col": 1
	}, 
	"as_venomstalker_5": {
		"cls": "ranger", 
		"name": "Virulence", 
		"desc": "Each hit against a Poisoned enemy has a {chance} chance to add another stack.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_venomstalker_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
					"e:st:poison", 
					"main"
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
		"asc": "venomstalker", 
		"row": 3, 
		"col": 0
	}, 
	"as_venomstalker_6": {
		"cls": "ranger", 
		"name": "Hunter's Patience", 
		"desc": "Your Duration skills deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_venomstalker_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:duration", 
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
		"asc": "venomstalker", 
		"row": 3, 
		"col": 1
	}, 
	"as_venomstalker_7": {
		"cls": "ranger", 
		"name": "Toxic Bloom", 
		"desc": "Your Powers make {value} of their target's remaining Poison damage land at once.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_venomstalker_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dot_burst", 
						"$value", 
						"poison"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"main", 
					"e:st:poison"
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
		"asc": "venomstalker", 
		"row": 4, 
		"col": 0
	}, 
	"as_venomstalker_8": {
		"cls": "ranger", 
		"name": "Plague Carrier", 
		"desc": "Every second, a random enemy is Poisoned twice. You deal {per} more damage to an enemy for each Poison stack on it.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_venomstalker_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:poison", 
				"$per", 
				"", 
				"poison"
			]
		], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"st_rand", 
						"poison", 
						2
					]
				], 
				"if": [
					"fight"
				]
			}
		], 
		"tok": {
			"per": [
				500, 
				0, 
				"%"
			]
		}, 
		"asc": "venomstalker", 
		"row": 4, 
		"col": 1
	}, 
	"as_beastmaster_0": {
		"cls": "ranger", 
		"name": "Pack Leader", 
		"desc": "Your pet and your summons deal {pet} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_beastmaster_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"dmg", 
				"$pet"
			], 
			[
				"key", 
				"bm_pack"
			]
		], 
		"rules": [], 
		"tok": {
			"pet": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "beastmaster", 
		"row": 0, 
		"col": 0
	}, 
	"as_beastmaster_1": {
		"cls": "ranger", 
		"name": "Thick Hide", 
		"desc": "Max HP increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_beastmaster_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				2000, 
				2000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"asc": "beastmaster", 
		"row": 1, 
		"col": 0
	}, 
	"as_beastmaster_2": {
		"cls": "ranger", 
		"name": "Feral Bond", 
		"desc": "Your summons attack {value} more often.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_beastmaster_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"sumspd", 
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
		"asc": "beastmaster", 
		"row": 1, 
		"col": 1
	}, 
	"as_beastmaster_3": {
		"cls": "ranger", 
		"name": "Hunting Call", 
		"desc": "A kill grants Frenzy for 6 seconds: {value} Attack Speed per stack, up to 5.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_beastmaster_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"frenzy", 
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
		"asc": "beastmaster", 
		"row": 2, 
		"col": 0
	}, 
	"as_beastmaster_4": {
		"cls": "ranger", 
		"name": "Predator", 
		"desc": "You deal {value} more damage to enemies above half Life.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_beastmaster_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:hp>:50", 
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
		"asc": "beastmaster", 
		"row": 2, 
		"col": 1
	}, 
	"as_beastmaster_5": {
		"cls": "ranger", 
		"name": "Wild Instinct", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_beastmaster_5", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				0, 
				"%"
			]
		}, 
		"asc": "beastmaster", 
		"row": 3, 
		"col": 0
	}, 
	"as_beastmaster_6": {
		"cls": "ranger", 
		"name": "Feeding Frenzy", 
		"desc": "A kill heals you for {heal} of Max HP.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_beastmaster_6", 
		"path": "", 
		"key": "", 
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
				300, 
				0, 
				"%"
			]
		}, 
		"asc": "beastmaster", 
		"row": 3, 
		"col": 1
	}, 
	"as_beastmaster_7": {
		"cls": "ranger", 
		"name": "Alpha", 
		"desc": "Your pet deals another {pet} more damage, and your summons last {value} longer.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_beastmaster_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"sumdur", 
				"$value"
			], 
			[
				"key", 
				"bm_alpha"
			]
		], 
		"rules": [], 
		"tok": {
			"pet": [
				7000, 
				0, 
				"%"
			], 
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "beastmaster", 
		"row": 4, 
		"col": 0
	}, 
	"as_beastmaster_8": {
		"cls": "ranger", 
		"name": "Spirit of the Wild", 
		"desc": "Your hits have a {chance} chance to call a spirit beast that strikes a random enemy for {damage} weapon damage (at most twice a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_beastmaster_8", 
		"path": "", 
		"key": "", 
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
						"rand", 
						0
					]
				], 
				"if": [
					"main"
				], 
				"ch": "$chance", 
				"icd": 5000
			}
		], 
		"tok": {
			"chance": [
				2000, 
				0, 
				"%"
			], 
			"damage": [
				20000, 
				0, 
				"%"
			]
		}, 
		"asc": "beastmaster", 
		"row": 4, 
		"col": 1
	}, 
	"as_sunforged_0": {
		"cls": "mage", 
		"name": "Solar Flare", 
		"desc": "Your Spells set what they hit Burning, and hit Burning enemies {value} harder.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_sunforged_0", 
		"path": "", 
		"key": "", 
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
					]
				], 
				"sel": "tag:spell", 
				"if": [
					"main"
				]
			}, 
			{
				"on": "pre", 
				"do": [
					[
						"extra", 
						"$value"
					]
				], 
				"sel": "tag:spell", 
				"if": [
					"e:st:burn"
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
		"asc": "sunforged", 
		"row": 0, 
		"col": 0
	}, 
	"as_sunforged_1": {
		"cls": "mage", 
		"name": "Kindling", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_sunforged_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "sunforged", 
		"row": 1, 
		"col": 0
	}, 
	"as_sunforged_2": {
		"cls": "mage", 
		"name": "Fever Burn", 
		"desc": "Burning is {value} stronger.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_sunforged_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"burn", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				4500, 
				0, 
				"%"
			]
		}, 
		"asc": "sunforged", 
		"row": 1, 
		"col": 1
	}, 
	"as_sunforged_3": {
		"cls": "mage", 
		"name": "Flashpoint", 
		"desc": "Your Area skills reach {value} wider.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_sunforged_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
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
		"asc": "sunforged", 
		"row": 2, 
		"col": 0
	}, 
	"as_sunforged_4": {
		"cls": "mage", 
		"name": "Heat Shield", 
		"desc": "Magic Resist increased by {value}, and while above half Life you take {dr} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_sunforged_4", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [
			[
				"cstat", 
				"h:hp>:50", 
				[
					[
						"dr_bp", 
						"$dr"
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
			], 
			"dr": [
				800, 
				0, 
				"%"
			]
		}, 
		"asc": "sunforged", 
		"row": 2, 
		"col": 1
	}, 
	"as_sunforged_5": {
		"cls": "mage", 
		"name": "Chain Ignition", 
		"desc": "When a Burning enemy dies, everything within 3 m catches fire.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_sunforged_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"st_around", 
						"burn", 
						30, 
						1
					]
				], 
				"if": [
					"e:st:burn"
				]
			}
		], 
		"tok": {}, 
		"asc": "sunforged", 
		"row": 3, 
		"col": 0
	}, 
	"as_sunforged_6": {
		"cls": "mage", 
		"name": "Sunspot", 
		"desc": "Every fourth Spell hit calls down a sunspot: {damage} weapon damage as Fire within 3 m of its target.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_sunforged_6", 
		"path": "", 
		"key": "", 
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
						30
					]
				], 
				"sel": "tag:spell", 
				"if": [
					"main"
				], 
				"nth": 40000
			}
		], 
		"tok": {
			"damage": [
				20000, 
				0, 
				"%"
			]
		}, 
		"asc": "sunforged", 
		"row": 3, 
		"col": 1
	}, 
	"as_sunforged_7": {
		"cls": "mage", 
		"name": "Supernova", 
		"desc": "Using an Art sets off a nova: {damage} weapon damage as Fire to everything within 4 m, and all of it starts Burning.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_sunforged_7", 
		"path": "", 
		"key": "", 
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
						"near", 
						40
					], 
					[
						"st_near", 
						"burn", 
						40, 
						1
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"damage": [
				25000, 
				0, 
				"%"
			]
		}, 
		"asc": "sunforged", 
		"row": 4, 
		"col": 0
	}, 
	"as_sunforged_8": {
		"cls": "mage", 
		"name": "Everburn", 
		"desc": "Burning enemies take {value} more damage from all your hits.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_sunforged_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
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
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "sunforged", 
		"row": 4, 
		"col": 1
	}, 
	"as_rimeheart_0": {
		"cls": "mage", 
		"name": "Frozen Heart", 
		"desc": "Your Spells Chill what they hit, and you deal {value} more damage to Chilled and Frozen enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_rimeheart_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:chill", 
				"$value", 
				"", 
				""
			], 
			[
				"cdmg", 
				"e:st:frozen", 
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
						"chill", 
						1
					]
				], 
				"sel": "tag:spell", 
				"if": [
					"main"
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
		"asc": "rimeheart", 
		"row": 0, 
		"col": 0
	}, 
	"as_rimeheart_1": {
		"cls": "mage", 
		"name": "Cold Snap", 
		"desc": "Cold Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_rimeheart_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "rimeheart", 
		"row": 1, 
		"col": 0
	}, 
	"as_rimeheart_2": {
		"cls": "mage", 
		"name": "Biting Frost", 
		"desc": "Chilled is {value} stronger.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_rimeheart_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"chill", 
				"$value", 
				0, 
				0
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
		"asc": "rimeheart", 
		"row": 1, 
		"col": 1
	}, 
	"as_rimeheart_3": {
		"cls": "mage", 
		"name": "Ice Barrier", 
		"desc": "When you are hit you gain Spellward (at most once every 15 seconds).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_rimeheart_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"buff", 
						"spellward", 
						1
					]
				], 
				"icd": 150000
			}
		], 
		"tok": {}, 
		"asc": "rimeheart", 
		"row": 2, 
		"col": 0
	}, 
	"as_rimeheart_4": {
		"cls": "mage", 
		"name": "Shatter Point", 
		"desc": "Your hits against Frozen enemies are always critical.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_rimeheart_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"crit"
					]
				], 
				"if": [
					"e:st:frozen"
				]
			}
		], 
		"tok": {}, 
		"asc": "rimeheart", 
		"row": 2, 
		"col": 1
	}, 
	"as_rimeheart_5": {
		"cls": "mage", 
		"name": "Hard Freeze", 
		"desc": "Your Powers Freeze their target (at most once every 4 seconds).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_rimeheart_5", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:strong", 
				"if": [
					"main"
				], 
				"icd": 40000
			}
		], 
		"tok": {}, 
		"asc": "rimeheart", 
		"row": 3, 
		"col": 0
	}, 
	"as_rimeheart_6": {
		"cls": "mage", 
		"name": "Hoarfrost", 
		"desc": "Enemies that hit you in melee are Chilled.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_rimeheart_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st", 
						"chill", 
						1
					]
				], 
				"if": [
					"melee"
				]
			}
		], 
		"tok": {}, 
		"asc": "rimeheart", 
		"row": 3, 
		"col": 1
	}, 
	"as_rimeheart_7": {
		"cls": "mage", 
		"name": "Zero Point", 
		"desc": "Frozen enemies take {value} more damage from you.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_rimeheart_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:frozen", 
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
		"asc": "rimeheart", 
		"row": 4, 
		"col": 0
	}, 
	"as_rimeheart_8": {
		"cls": "mage", 
		"name": "Glacial Cascade", 
		"desc": "When a Chilled enemy dies it shatters: {damage} weapon damage as Cold within 3 m.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_rimeheart_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"cold", 
						"splash", 
						30
					]
				], 
				"if": [
					"e:st:chill"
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
		"asc": "rimeheart", 
		"row": 4, 
		"col": 1
	}, 
	"as_tempest_0": {
		"cls": "mage", 
		"name": "Static Mind", 
		"desc": "Your Spells Charge what they hit, and every critical hit restores {mana} Mana (at most five times a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_tempest_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"static", 
						1
					]
				], 
				"sel": "tag:spell", 
				"if": [
					"main"
				]
			}, 
			{
				"on": "hit", 
				"do": [
					[
						"mana", 
						"$mana"
					]
				], 
				"if": [
					"crit"
				], 
				"icd": 2000
			}
		], 
		"tok": {
			"mana": [
				20000, 
				0, 
				"n"
			]
		}, 
		"asc": "tempest", 
		"row": 0, 
		"col": 0
	}, 
	"as_tempest_1": {
		"cls": "mage", 
		"name": "High Voltage", 
		"desc": "Lightning Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_tempest_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_lightning_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "tempest", 
		"row": 1, 
		"col": 0
	}, 
	"as_tempest_2": {
		"cls": "mage", 
		"name": "Quickened Mind", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_tempest_2", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				1500, 
				1500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "tempest", 
		"row": 1, 
		"col": 1
	}, 
	"as_tempest_3": {
		"cls": "mage", 
		"name": "Arc Flash", 
		"desc": "Your Projectile Spells arc to another enemy for {value} weapon damage as Lightning.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_tempest_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$value", 
						"lightning", 
						"rand", 
						0
					]
				], 
				"sel": "tag:projectile", 
				"if": [
					"main"
				]
			}
		], 
		"tok": {
			"value": [
				6500, 
				0, 
				"%"
			]
		}, 
		"asc": "tempest", 
		"row": 2, 
		"col": 0
	}, 
	"as_tempest_4": {
		"cls": "mage", 
		"name": "Mana Spring", 
		"desc": "Mana per second increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_tempest_4", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"manaregen", 
				"int", 
				40000, 
				40000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				50000, 
				0, 
				"n"
			]
		}, 
		"asc": "tempest", 
		"row": 2, 
		"col": 1
	}, 
	"as_tempest_5": {
		"cls": "mage", 
		"name": "Overvolt", 
		"desc": "{value} more Critical Hit Chance against Charged enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_tempest_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"ccrit", 
				"e:st:static", 
				"$value"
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
		"asc": "tempest", 
		"row": 3, 
		"col": 0
	}, 
	"as_tempest_6": {
		"cls": "mage", 
		"name": "Storm Shell", 
		"desc": "While more than half your Mana is left you take {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_tempest_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:mana>:50", 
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
				1200, 
				0, 
				"%"
			]
		}, 
		"asc": "tempest", 
		"row": 3, 
		"col": 1
	}, 
	"as_tempest_7": {
		"cls": "mage", 
		"name": "Thunderlord", 
		"desc": "Every fifth Spell calls lightning down on every enemy: {damage} weapon damage as Lightning.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_tempest_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"all", 
						0
					]
				], 
				"sel": "tag:spell", 
				"nth": 50000
			}
		], 
		"tok": {
			"damage": [
				15000, 
				0, 
				"%"
			]
		}, 
		"asc": "tempest", 
		"row": 4, 
		"col": 0
	}, 
	"as_tempest_8": {
		"cls": "mage", 
		"name": "Storm's Wrath", 
		"desc": "Charged enemies take {value} more damage from you.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_tempest_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:static", 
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
		"asc": "tempest", 
		"row": 4, 
		"col": 1
	}, 
	"as_shadowblade_0": {
		"cls": "assassin", 
		"name": "Veil of Night", 
		"desc": "Every kill and every dodge leaves you Veiled (each at most once every 6 seconds): your next attack is critical, and a Strike becomes an Ambush.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_shadowblade_0", 
		"path": "", 
		"key": "", 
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
				"icd": 60000
			}, 
			{
				"on": "dodge", 
				"do": [
					[
						"buff", 
						"veil", 
						1
					]
				], 
				"icd": 60000
			}
		], 
		"tok": {}, 
		"asc": "shadowblade", 
		"row": 0, 
		"col": 0
	}, 
	"as_shadowblade_1": {
		"cls": "assassin", 
		"name": "Keen Ruin", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_shadowblade_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				3000, 
				3000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "shadowblade", 
		"row": 1, 
		"col": 0
	}, 
	"as_shadowblade_2": {
		"cls": "assassin", 
		"name": "Fleet Shadows", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_shadowblade_2", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			]
		}, 
		"asc": "shadowblade", 
		"row": 1, 
		"col": 1
	}, 
	"as_shadowblade_3": {
		"cls": "assassin", 
		"name": "Ambusher", 
		"desc": "The Ambush of your Veil deals {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_shadowblade_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"veil", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			]
		}, 
		"asc": "shadowblade", 
		"row": 2, 
		"col": 0
	}, 
	"as_shadowblade_4": {
		"cls": "assassin", 
		"name": "Cloak of Night", 
		"desc": "While Veiled you take {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_shadowblade_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:veil", 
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
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "shadowblade", 
		"row": 2, 
		"col": 1
	}, 
	"as_shadowblade_5": {
		"cls": "assassin", 
		"name": "Death Mark", 
		"desc": "Your Powers deal {value} more damage to enemies above 50% Life.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_shadowblade_5", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:strong", 
				"if": [
					"e:hp>:50"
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
		"asc": "shadowblade", 
		"row": 3, 
		"col": 0
	}, 
	"as_shadowblade_6": {
		"cls": "assassin", 
		"name": "Vanish", 
		"desc": "Falling below 30% Life leaves you Veiled (at most once every 20 seconds).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_shadowblade_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"buff", 
						"veil", 
						1
					]
				], 
				"if": [
					"h:hp<:30"
				], 
				"icd": 200000
			}
		], 
		"tok": {}, 
		"asc": "shadowblade", 
		"row": 3, 
		"col": 1
	}, 
	"as_shadowblade_7": {
		"cls": "assassin", 
		"name": "Shadow Clone", 
		"desc": "While Veiled, everything you cast strikes a second time at {value} strength.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_shadowblade_7", 
		"path": "", 
		"key": "", 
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
				"if": [
					"h:buff:veil"
				]
			}
		], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			]
		}, 
		"asc": "shadowblade", 
		"row": 4, 
		"col": 0
	}, 
	"as_shadowblade_8": {
		"cls": "assassin", 
		"name": "Assassinate", 
		"desc": "Your hits finish off enemies below 15% Life (not bosses or mini-bosses).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_shadowblade_8", 
		"path": "", 
		"key": "", 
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
					"e:hp<:15", 
					"main"
				]
			}
		], 
		"tok": {}, 
		"asc": "shadowblade", 
		"row": 4, 
		"col": 1
	}, 
	"as_bloodletter_0": {
		"cls": "assassin", 
		"name": "Open Veins", 
		"desc": "Your Melee hits make their target Bleed, and Bleeding enemies take {value} more damage from you.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodletter_0", 
		"path": "", 
		"key": "", 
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
				"on": "hit", 
				"do": [
					[
						"st", 
						"bleed", 
						1
					]
				], 
				"sel": "tag:melee", 
				"if": [
					"main"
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
		"asc": "bloodletter", 
		"row": 0, 
		"col": 0
	}, 
	"as_bloodletter_1": {
		"cls": "assassin", 
		"name": "Serrated Edge", 
		"desc": "Bleeding is {value} stronger.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodletter_1", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"bleed", 
				"$value", 
				0, 
				0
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
		"asc": "bloodletter", 
		"row": 1, 
		"col": 0
	}, 
	"as_bloodletter_2": {
		"cls": "assassin", 
		"name": "Toxic Coating", 
		"desc": "Your Strikes have a {chance} chance to Poison.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodletter_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
				"sel": "kind:basic", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "bloodletter", 
		"row": 1, 
		"col": 1
	}, 
	"as_bloodletter_3": {
		"cls": "assassin", 
		"name": "Rend", 
		"desc": "Your Powers Rupture their target.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodletter_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"rupture", 
						1
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"main"
				]
			}
		], 
		"tok": {}, 
		"asc": "bloodletter", 
		"row": 2, 
		"col": 0
	}, 
	"as_bloodletter_4": {
		"cls": "assassin", 
		"name": "Bloodflow", 
		"desc": "Damage over time increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodletter_4", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "bloodletter", 
		"row": 2, 
		"col": 1
	}, 
	"as_bloodletter_5": {
		"cls": "assassin", 
		"name": "Bloodburst", 
		"desc": "Your Powers make {value} of their target's remaining Bleeding land at once.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodletter_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dot_burst", 
						"$value", 
						"bleed"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"main", 
					"e:st:bleed"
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
		"asc": "bloodletter", 
		"row": 3, 
		"col": 0
	}, 
	"as_bloodletter_6": {
		"cls": "assassin", 
		"name": "Blood Feast", 
		"desc": "A kill of a Bleeding enemy heals you for {heal} of Max HP.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodletter_6", 
		"path": "", 
		"key": "", 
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
				], 
				"if": [
					"e:st:bleed"
				]
			}
		], 
		"tok": {
			"heal": [
				400, 
				0, 
				"%"
			]
		}, 
		"asc": "bloodletter", 
		"row": 3, 
		"col": 1
	}, 
	"as_bloodletter_7": {
		"cls": "assassin", 
		"name": "Crimson Tide", 
		"desc": "When a Bleeding enemy dies, everything within 3 m starts Bleeding twice.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodletter_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"st_around", 
						"bleed", 
						30, 
						2
					]
				], 
				"if": [
					"e:st:bleed"
				]
			}
		], 
		"tok": {}, 
		"asc": "bloodletter", 
		"row": 4, 
		"col": 0
	}, 
	"as_bloodletter_8": {
		"cls": "assassin", 
		"name": "Thousand Wounds", 
		"desc": "Every hit against a Bleeding enemy has a {chance} chance to add another stack.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodletter_8", 
		"path": "", 
		"key": "", 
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
					"e:st:bleed", 
					"main"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				3500, 
				0, 
				"%"
			]
		}, 
		"asc": "bloodletter", 
		"row": 4, 
		"col": 1
	}, 
	"as_bladedancer_0": {
		"cls": "assassin", 
		"name": "Blade Dance", 
		"desc": "Every Strike grants Tempo for 4 seconds: {value} Attack Speed per stack, up to 5.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bladedancer_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"tempo", 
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
		"asc": "bladedancer", 
		"row": 0, 
		"col": 0
	}, 
	"as_bladedancer_1": {
		"cls": "assassin", 
		"name": "Light Feet", 
		"desc": "Movement Speed increased by {value} and Dodge Chance by {dodge}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bladedancer_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				1500, 
				1500
			], 
			[
				"dodge_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"dodge": [
				500, 
				0, 
				"%"
			]
		}, 
		"asc": "bladedancer", 
		"row": 1, 
		"col": 0
	}, 
	"as_bladedancer_2": {
		"cls": "assassin", 
		"name": "Precision", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bladedancer_2", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				0, 
				"%"
			]
		}, 
		"asc": "bladedancer", 
		"row": 1, 
		"col": 1
	}, 
	"as_bladedancer_3": {
		"cls": "assassin", 
		"name": "Counter", 
		"desc": "Dodging an attack strikes back for {damage} weapon damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bladedancer_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"t", 
						0
					]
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
		"asc": "bladedancer", 
		"row": 2, 
		"col": 0
	}, 
	"as_bladedancer_4": {
		"cls": "assassin", 
		"name": "Flurry", 
		"desc": "Your Strikes have a {chance} chance to strike again at {value} strength.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bladedancer_4", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:basic", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				3500, 
				0, 
				"%"
			], 
			"value": [
				6000, 
				0, 
				"%"
			]
		}, 
		"asc": "bladedancer", 
		"row": 2, 
		"col": 1
	}, 
	"as_bladedancer_5": {
		"cls": "assassin", 
		"name": "In the Flow", 
		"desc": "At 5 Tempo you deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bladedancer_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:tempo:5", 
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
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "bladedancer", 
		"row": 3, 
		"col": 0
	}, 
	"as_bladedancer_6": {
		"cls": "assassin", 
		"name": "Disarm", 
		"desc": "Your Strikes have a {chance} chance to Daze.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bladedancer_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"dazed", 
						1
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
			]
		}, 
		"asc": "bladedancer", 
		"row": 3, 
		"col": 1
	}, 
	"as_bladedancer_7": {
		"cls": "assassin", 
		"name": "Endless Dance", 
		"desc": "At 5 Tempo every Strike takes {seconds} off the cooldowns of your Arts (at most four times a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bladedancer_7", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:basic", 
				"if": [
					"h:stacks:tempo:5", 
					"main"
				], 
				"icd": 2500
			}
		], 
		"tok": {
			"seconds": [
				3000, 
				0, 
				"s"
			]
		}, 
		"asc": "bladedancer", 
		"row": 4, 
		"col": 0
	}, 
	"as_bladedancer_8": {
		"cls": "assassin", 
		"name": "Perfect Form", 
		"desc": "While above 80% Life your Critical Hit Damage is increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bladedancer_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:hp>:80", 
				[
					[
						"critdmg_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				6500, 
				0, 
				"%"
			]
		}, 
		"asc": "bladedancer", 
		"row": 4, 
		"col": 1
	}, 
	"as_earthshaker_0": {
		"cls": "monk", 
		"name": "Seismic Fury", 
		"desc": "Your Area hits have a {chance} chance to make their targets Tremble (at 6 stacks the ground erupts), and you deal {value} more damage to Trembling enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_earthshaker_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:tremor", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [
			{
				"on": "hit", 
				"ch": "$chance", 
				"do": [
					[
						"st", 
						"tremor", 
						1
					]
				], 
				"sel": "tag:aoe"
			}
		], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			], 
			"chance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"asc": "earthshaker", 
		"row": 0, 
		"col": 0
	}, 
	"as_earthshaker_1": {
		"cls": "monk", 
		"name": "Granite Hands", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_earthshaker_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				1500, 
				1500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "earthshaker", 
		"row": 1, 
		"col": 0
	}, 
	"as_earthshaker_2": {
		"cls": "monk", 
		"name": "Wide Stance", 
		"desc": "Your Area skills reach {value} wider.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_earthshaker_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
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
		"asc": "earthshaker", 
		"row": 1, 
		"col": 1
	}, 
	"as_earthshaker_3": {
		"cls": "monk", 
		"name": "Aftershocks", 
		"desc": "Your Area skills have a {chance} chance to strike again at {value} strength.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_earthshaker_3", 
		"path": "", 
		"key": "", 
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
				"sel": "tag:aoe", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				4000, 
				0, 
				"%"
			], 
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "earthshaker", 
		"row": 2, 
		"col": 0
	}, 
	"as_earthshaker_4": {
		"cls": "monk", 
		"name": "Stone Skin", 
		"desc": "Armor increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_earthshaker_4", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				3000, 
				3000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "earthshaker", 
		"row": 2, 
		"col": 1
	}, 
	"as_earthshaker_5": {
		"cls": "monk", 
		"name": "Fault Line", 
		"desc": "Your Powers have a {chance} chance to leave one more stack of Trembling.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_earthshaker_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"ch": "$chance", 
				"do": [
					[
						"st", 
						"tremor", 
						1
					]
				], 
				"sel": "kind:strong"
			}
		], 
		"tok": {
			"chance": [
				6000, 
				0, 
				"%"
			]
		}, 
		"asc": "earthshaker", 
		"row": 3, 
		"col": 0
	}, 
	"as_earthshaker_6": {
		"cls": "monk", 
		"name": "Tectonic Guard", 
		"desc": "While three or more enemies are within 4 m you take {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_earthshaker_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"crowd:3", 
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
				1200, 
				0, 
				"%"
			]
		}, 
		"asc": "earthshaker", 
		"row": 3, 
		"col": 1
	}, 
	"as_earthshaker_7": {
		"cls": "monk", 
		"name": "Breaking Ground", 
		"desc": "Your Powers have a {chance} chance to hit critically against enemies with 5 or more stacks of Trembling.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_earthshaker_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"ch": "$chance", 
				"do": [
					[
						"crit"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"e:stacks:tremor:5"
				]
			}
		], 
		"tok": {
			"chance": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "earthshaker", 
		"row": 4, 
		"col": 0
	}, 
	"as_earthshaker_8": {
		"cls": "monk", 
		"name": "Worldsplitter", 
		"desc": "Using an Art makes everything within 5 m Tremble three times.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_earthshaker_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"st_near", 
						"tremor", 
						50, 
						3
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {}, 
		"asc": "earthshaker", 
		"row": 4, 
		"col": 1
	}, 
	"as_stonefist_0": {
		"cls": "monk", 
		"name": "Hundred Fists", 
		"desc": "Every third Strike hits {value} harder and Staggers.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stonefist_0", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:basic", 
				"nth": 30000
			}, 
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"stagger", 
						1
					]
				], 
				"sel": "kind:basic", 
				"if": [
					"main"
				], 
				"nth": 30000
			}
		], 
		"tok": {
			"value": [
				7000, 
				0, 
				"%"
			]
		}, 
		"asc": "stonefist", 
		"row": 0, 
		"col": 0
	}, 
	"as_stonefist_1": {
		"cls": "monk", 
		"name": "Knuckle Down", 
		"desc": "Your Strikes deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stonefist_1", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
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
		"asc": "stonefist", 
		"row": 1, 
		"col": 0
	}, 
	"as_stonefist_2": {
		"cls": "monk", 
		"name": "Swift Palms", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stonefist_2", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				1200, 
				1200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1200, 
				0, 
				"%"
			]
		}, 
		"asc": "stonefist", 
		"row": 1, 
		"col": 1
	}, 
	"as_stonefist_3": {
		"cls": "monk", 
		"name": "Pressure Points", 
		"desc": "Your critical hits Daze.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stonefist_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"dazed", 
						1
					]
				], 
				"if": [
					"crit", 
					"main"
				]
			}
		], 
		"tok": {}, 
		"asc": "stonefist", 
		"row": 2, 
		"col": 0
	}, 
	"as_stonefist_4": {
		"cls": "monk", 
		"name": "Ki Flow", 
		"desc": "Your Strikes grant {ki} more Ki.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stonefist_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"gain", 
				"$ki"
			]
		], 
		"rules": [], 
		"tok": {
			"ki": [
				20000, 
				0, 
				"n"
			]
		}, 
		"asc": "stonefist", 
		"row": 2, 
		"col": 1
	}, 
	"as_stonefist_5": {
		"cls": "monk", 
		"name": "Shattering Blow", 
		"desc": "You deal {value} more damage to enemies that are slowed, held or unable to act.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stonefist_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:ctl", 
				"$value", 
				"", 
				""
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
		"asc": "stonefist", 
		"row": 3, 
		"col": 0
	}, 
	"as_stonefist_6": {
		"cls": "monk", 
		"name": "Inner Calm", 
		"desc": "In a fight you heal {heal} of Max HP every second.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stonefist_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"if": [
					"fight"
				]
			}
		], 
		"tok": {
			"heal": [
				80, 
				0, 
				"%"
			]
		}, 
		"asc": "stonefist", 
		"row": 3, 
		"col": 1
	}, 
	"as_stonefist_7": {
		"cls": "monk", 
		"name": "Final Strike", 
		"desc": "Every fourth Strike is a Final Strike: it hits {value} harder and always critically.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stonefist_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"extra", 
						"$value"
					], 
					[
						"crit"
					]
				], 
				"sel": "kind:basic", 
				"nth": 40000
			}
		], 
		"tok": {
			"value": [
				8000, 
				0, 
				"%"
			]
		}, 
		"asc": "stonefist", 
		"row": 4, 
		"col": 0
	}, 
	"as_stonefist_8": {
		"cls": "monk", 
		"name": "Unbroken Chain", 
		"desc": "Every Strike takes {seconds} off the cooldowns of your Arts (at most four times a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stonefist_8", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:basic", 
				"if": [
					"main"
				], 
				"icd": 2500
			}
		], 
		"tok": {
			"seconds": [
				2000, 
				0, 
				"s"
			]
		}, 
		"asc": "stonefist", 
		"row": 4, 
		"col": 1
	}, 
	"as_stoneguard_0": {
		"cls": "monk", 
		"name": "Mountain Heart", 
		"desc": "Getting hit grants a stack of Bedrock (at most once every 0.8 seconds, up to 5): each stack, {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stoneguard_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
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
			]
		}, 
		"asc": "stoneguard", 
		"row": 0, 
		"col": 0
	}, 
	"as_stoneguard_1": {
		"cls": "monk", 
		"name": "Stone Body", 
		"desc": "Max HP increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stoneguard_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				2000, 
				2000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"asc": "stoneguard", 
		"row": 1, 
		"col": 0
	}, 
	"as_stoneguard_2": {
		"cls": "monk", 
		"name": "Rooted", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stoneguard_2", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "stoneguard", 
		"row": 1, 
		"col": 1
	}, 
	"as_stoneguard_3": {
		"cls": "monk", 
		"name": "Unstoppable Force", 
		"desc": "A kill grants Juggernaut for 6 seconds: {value} more damage and 3% Movement Speed per stack, up to 10.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stoneguard_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"juggernaut", 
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
		"asc": "stoneguard", 
		"row": 2, 
		"col": 0
	}, 
	"as_stoneguard_4": {
		"cls": "monk", 
		"name": "Bedrock Fury", 
		"desc": "At 5 Bedrock you deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stoneguard_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:bedrock:5", 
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
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "stoneguard", 
		"row": 2, 
		"col": 1
	}, 
	"as_stoneguard_5": {
		"cls": "monk", 
		"name": "Mountain's Patience", 
		"desc": "While below half Life you take {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stoneguard_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:hp<:50", 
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
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "stoneguard", 
		"row": 3, 
		"col": 0
	}, 
	"as_stoneguard_6": {
		"cls": "monk", 
		"name": "Avalanche", 
		"desc": "When you are hit there is a {chance} chance to strike everything within 3 m for {damage} weapon damage (at most twice a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stoneguard_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"near", 
						30
					]
				], 
				"ch": "$chance", 
				"icd": 5000
			}
		], 
		"tok": {
			"chance": [
				2000, 
				0, 
				"%"
			], 
			"damage": [
				12000, 
				0, 
				"%"
			]
		}, 
		"asc": "stoneguard", 
		"row": 3, 
		"col": 1
	}, 
	"as_stoneguard_7": {
		"cls": "monk", 
		"name": "Immovable", 
		"desc": "A blow that would kill you leaves you at {heal} of Max HP with 5 Bedrock instead. Once every {cooldown}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stoneguard_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "fatal", 
				"do": [
					[
						"revive", 
						"$heal"
					], 
					[
						"buff", 
						"bedrock", 
						5
					]
				], 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"heal": [
				3500, 
				0, 
				"%"
			], 
			"cooldown": [
				600000, 
				0, 
				"s"
			]
		}, 
		"asc": "stoneguard", 
		"row": 4, 
		"col": 0
	}, 
	"as_stoneguard_8": {
		"cls": "monk", 
		"name": "Titanic Bulwark", 
		"desc": "Your Thorns deal {thorns} more damage and {value} of your Armor is added to your Thorns.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_stoneguard_8", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				5000, 
				5000
			]
		], 
		"fx": [
			[
				"conv", 
				"armor", 
				"thorns", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"thorns": [
				5000, 
				0, 
				"%"
			], 
			"value": [
				2000, 
				0, 
				"%"
			]
		}, 
		"asc": "stoneguard", 
		"row": 4, 
		"col": 1
	}, 
	"as_prismatist_0": {
		"cls": "elementalist", 
		"name": "Prismatic Soul", 
		"desc": "While Prismatic you deal {value} more damage, and your Spells Burn, Chill, Charge and Poison what they hit.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_prismatist_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:prismatic", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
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
					], 
					[
						"st", 
						"poison", 
						1
					]
				], 
				"sel": "tag:spell", 
				"if": [
					"h:buff:prismatic", 
					"main"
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
		"asc": "prismatist", 
		"row": 0, 
		"col": 0
	}, 
	"as_prismatist_1": {
		"cls": "elementalist", 
		"name": "Attuned Mind", 
		"desc": "Your Spells deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_prismatist_1", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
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
		"asc": "prismatist", 
		"row": 1, 
		"col": 0
	}, 
	"as_prismatist_2": {
		"cls": "elementalist", 
		"name": "Elemental Ward", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_prismatist_2", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "prismatist", 
		"row": 1, 
		"col": 1
	}, 
	"as_prismatist_3": {
		"cls": "elementalist", 
		"name": "Spectrum", 
		"desc": "Your reactions deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_prismatist_3", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"react_bp", 
				"bp", 
				3000, 
				3000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "prismatist", 
		"row": 2, 
		"col": 0
	}, 
	"as_prismatist_4": {
		"cls": "elementalist", 
		"name": "Aether Tide", 
		"desc": "Aether per second increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_prismatist_4", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"manaregen", 
				"int", 
				50000, 
				50000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				50000, 
				0, 
				"n"
			]
		}, 
		"asc": "prismatist", 
		"row": 2, 
		"col": 1
	}, 
	"as_prismatist_5": {
		"cls": "elementalist", 
		"name": "Lingering Prism", 
		"desc": "Prismatic lasts {duration} longer.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_prismatist_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"prismatic", 
				0, 
				0, 
				"$duration"
			]
		], 
		"rules": [], 
		"tok": {
			"duration": [
				30000, 
				0, 
				"s"
			]
		}, 
		"asc": "prismatist", 
		"row": 3, 
		"col": 0
	}, 
	"as_prismatist_6": {
		"cls": "elementalist", 
		"name": "Refraction", 
		"desc": "Your Projectile Spells refract: every hit also strikes a random enemy for {value} weapon damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_prismatist_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$value", 
						"same", 
						"rand", 
						0
					]
				], 
				"sel": "tag:projectile", 
				"if": [
					"main"
				]
			}
		], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			]
		}, 
		"asc": "prismatist", 
		"row": 3, 
		"col": 1
	}, 
	"as_prismatist_7": {
		"cls": "elementalist", 
		"name": "Overflow", 
		"desc": "Using an Art makes you Prismatic (at most once every 20 seconds).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_prismatist_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"prismatic", 
						1
					]
				], 
				"sel": "kind:special", 
				"icd": 200000
			}
		], 
		"tok": {}, 
		"asc": "prismatist", 
		"row": 4, 
		"col": 0
	}, 
	"as_prismatist_8": {
		"cls": "elementalist", 
		"name": "Pure Aether", 
		"desc": "While Prismatic, your Powers strike again at {value} strength.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_prismatist_8", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:strong", 
				"if": [
					"h:buff:prismatic"
				]
			}
		], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			]
		}, 
		"asc": "prismatist", 
		"row": 4, 
		"col": 1
	}, 
	"as_thunderborn_0": {
		"cls": "elementalist", 
		"name": "Living Storm", 
		"desc": "Every fourth Spell releases a storm: {damage} weapon damage as Lightning to three random enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_thunderborn_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"rand", 
						0
					], 
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"rand", 
						0
					], 
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"rand", 
						0
					]
				], 
				"sel": "tag:spell", 
				"nth": 40000
			}
		], 
		"tok": {
			"damage": [
				10000, 
				0, 
				"%"
			]
		}, 
		"asc": "thunderborn", 
		"row": 0, 
		"col": 0
	}, 
	"as_thunderborn_1": {
		"cls": "elementalist", 
		"name": "Voltaic", 
		"desc": "Lightning Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_thunderborn_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_lightning_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "thunderborn", 
		"row": 1, 
		"col": 0
	}, 
	"as_thunderborn_2": {
		"cls": "elementalist", 
		"name": "Surge", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_thunderborn_2", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				1200, 
				1200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1200, 
				0, 
				"%"
			]
		}, 
		"asc": "thunderborn", 
		"row": 1, 
		"col": 1
	}, 
	"as_thunderborn_3": {
		"cls": "elementalist", 
		"name": "Charged Air", 
		"desc": "Your hits have a {chance} chance to Charge.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_thunderborn_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"static", 
						1
					]
				], 
				"if": [
					"main"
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
		"asc": "thunderborn", 
		"row": 2, 
		"col": 0
	}, 
	"as_thunderborn_4": {
		"cls": "elementalist", 
		"name": "Conductive", 
		"desc": "Charged enemies take {value} more damage from you.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_thunderborn_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:static", 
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
		"asc": "thunderborn", 
		"row": 2, 
		"col": 1
	}, 
	"as_thunderborn_5": {
		"cls": "elementalist", 
		"name": "Skyclap", 
		"desc": "Using an Art sends lightning through everything within 4 m: {damage} weapon damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_thunderborn_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"near", 
						40
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"damage": [
				15000, 
				0, 
				"%"
			]
		}, 
		"asc": "thunderborn", 
		"row": 3, 
		"col": 0
	}, 
	"as_thunderborn_6": {
		"cls": "elementalist", 
		"name": "Ion Skin", 
		"desc": "While more than half your Aether is left you take {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_thunderborn_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:mana>:50", 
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
				1000, 
				0, 
				"%"
			]
		}, 
		"asc": "thunderborn", 
		"row": 3, 
		"col": 1
	}, 
	"as_thunderborn_7": {
		"cls": "elementalist", 
		"name": "Storm Herald", 
		"desc": "Your Spells have a {chance} chance to release a smaller storm too: {damage} weapon damage as Lightning to two random enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_thunderborn_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"rand", 
						0
					], 
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"rand", 
						0
					]
				], 
				"sel": "tag:spell", 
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
				8000, 
				0, 
				"%"
			]
		}, 
		"asc": "thunderborn", 
		"row": 4, 
		"col": 0
	}, 
	"as_thunderborn_8": {
		"cls": "elementalist", 
		"name": "Arc Chain", 
		"desc": "Your Lightning hits jump to another enemy for {value} weapon damage (at most six times a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_thunderborn_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$value", 
						"lightning", 
						"rand", 
						0
					]
				], 
				"if": [
					"type:lightning", 
					"main"
				], 
				"icd": 1500
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "thunderborn", 
		"row": 4, 
		"col": 1
	}, 
	"as_blightfrost_0": {
		"cls": "elementalist", 
		"name": "Rimeblight", 
		"desc": "Your Spells Chill and Poison what they hit, and you hit enemies that are both Chilled and Poisoned {value} harder.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_blightfrost_0", 
		"path": "", 
		"key": "", 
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
					], 
					[
						"st", 
						"poison", 
						1
					]
				], 
				"sel": "tag:spell", 
				"if": [
					"main"
				]
			}, 
			{
				"on": "pre", 
				"do": [
					[
						"extra", 
						"$value"
					]
				], 
				"if": [
					"e:st:chill", 
					"e:st:poison"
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
		"asc": "blightfrost", 
		"row": 0, 
		"col": 0
	}, 
	"as_blightfrost_1": {
		"cls": "elementalist", 
		"name": "Toxic Frost", 
		"desc": "Cold Damage and Poison Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_blightfrost_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				1500, 
				1500
			], 
			[
				"dmg_poison_bp", 
				"bp", 
				1500, 
				1500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "blightfrost", 
		"row": 1, 
		"col": 0
	}, 
	"as_blightfrost_2": {
		"cls": "elementalist", 
		"name": "Slow Rot", 
		"desc": "Poison lasts {value} longer.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_blightfrost_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"poison", 
				0, 
				"$value", 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "blightfrost", 
		"row": 1, 
		"col": 1
	}, 
	"as_blightfrost_3": {
		"cls": "elementalist", 
		"name": "Frostbite", 
		"desc": "Chilled is {value} stronger.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_blightfrost_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"chill", 
				"$value", 
				0, 
				0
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
		"asc": "blightfrost", 
		"row": 2, 
		"col": 0
	}, 
	"as_blightfrost_4": {
		"cls": "elementalist", 
		"name": "Miasma", 
		"desc": "In a fight, everything within 4 m of you is Poisoned every second.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_blightfrost_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"st_near", 
						"poison", 
						40, 
						1
					]
				], 
				"if": [
					"fight"
				]
			}
		], 
		"tok": {}, 
		"asc": "blightfrost", 
		"row": 2, 
		"col": 1
	}, 
	"as_blightfrost_5": {
		"cls": "elementalist", 
		"name": "Brittle", 
		"desc": "You deal {value} more damage to enemies that are slowed, held or unable to act.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_blightfrost_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:ctl", 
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
		"asc": "blightfrost", 
		"row": 3, 
		"col": 0
	}, 
	"as_blightfrost_6": {
		"cls": "elementalist", 
		"name": "Winter Veil", 
		"desc": "When you are hit, everything within 3 m is Chilled (at most once every 10 seconds).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_blightfrost_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st_near", 
						"chill", 
						30, 
						1
					]
				], 
				"icd": 100000
			}
		], 
		"tok": {}, 
		"asc": "blightfrost", 
		"row": 3, 
		"col": 1
	}, 
	"as_blightfrost_7": {
		"cls": "elementalist", 
		"name": "Deepwinter", 
		"desc": "Your Powers Freeze Chilled enemies (at most once every 10 seconds).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_blightfrost_7", 
		"path": "", 
		"key": "", 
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
				"sel": "kind:strong", 
				"if": [
					"e:st:chill", 
					"main"
				], 
				"icd": 100000
			}
		], 
		"tok": {}, 
		"asc": "blightfrost", 
		"row": 4, 
		"col": 0
	}, 
	"as_blightfrost_8": {
		"cls": "elementalist", 
		"name": "Plague Nova", 
		"desc": "When a Poisoned enemy dies it bursts: {damage} weapon damage as Poison within 3 m, and everything there is Poisoned.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_blightfrost_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"poison", 
						"splash", 
						30
					], 
					[
						"st_around", 
						"poison", 
						30, 
						1
					]
				], 
				"if": [
					"e:st:poison"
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
		"asc": "blightfrost", 
		"row": 4, 
		"col": 1
	}, 
	"st_titan_0_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_0_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_titan_0_1": {
		"cls": "*", 
		"name": "Greater Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_0_1", 
		"icon_path": "icons/talent/breadth", 
		"path": "titan", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_titan_0_2": {
		"cls": "*", 
		"name": "Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_0_2", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_titan_1_0": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_1_0", 
		"icon_path": "icons/talent/bulwark", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_1_1": {
		"cls": "*", 
		"name": "Stone Heart", 
		"desc": "While above half Life you take {value} less damage.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_titan_1_1", 
		"icon_path": "icons/talent/stone_heart", 
		"path": "titan", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [], 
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
				600, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_1_2": {
		"cls": "*", 
		"name": "Iron", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_1_2", 
		"icon_path": "icons/talent/iron", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_2_0": {
		"cls": "*", 
		"name": "Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_2_0", 
		"icon_path": "icons/talent/breadth", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_2_1": {
		"cls": "*", 
		"name": "Greater Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_2_1", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "titan", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_titan_2_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_2_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_titan_3_0": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_3_0", 
		"icon_path": "icons/talent/heft", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_3_1": {
		"cls": "*", 
		"name": "Bulwark Slam", 
		"desc": "Your Powers have a {chance} chance to Stun.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_3_1", 
		"icon_path": "icons/talent/bulwark_slam", 
		"path": "titan", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [], 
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
				"sel": "kind:strong", 
				"if": [
					"main"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_3_2": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_3_2", 
		"icon_path": "icons/talent/bulwark", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_4_0": {
		"cls": "*", 
		"name": "Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_4_0", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_titan_4_1": {
		"cls": "*", 
		"name": "Greater Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_4_1", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				160, 
				160
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				160, 
				160, 
				"%"
			]
		}
	}, 
	"st_titan_4_2": {
		"cls": "*", 
		"name": "Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_4_2", 
		"icon_path": "icons/talent/breadth", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_5_0": {
		"cls": "*", 
		"name": "Iron", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_5_0", 
		"icon_path": "icons/talent/iron", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_5_1": {
		"cls": "*", 
		"name": "Colossus", 
		"desc": "Max HP increased by {value}.", 
		"max": 1, 
		"req": 15, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_5_1", 
		"icon_path": "icons/talent/colossus", 
		"path": "titan", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				600, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_5_2": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_5_2", 
		"icon_path": "icons/talent/heft", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_6_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_6_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_titan_6_1": {
		"cls": "*", 
		"name": "Greater Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 2, 
		"req": 18, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_6_1", 
		"icon_path": "icons/talent/breadth", 
		"path": "titan", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_titan_6_2": {
		"cls": "*", 
		"name": "Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_6_2", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_titan_7_0": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_7_0", 
		"icon_path": "icons/talent/bulwark", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_7_1": {
		"cls": "*", 
		"name": "Unbreakable", 
		"desc": "While three or more enemies are within 4 m you take {value} less damage.", 
		"max": 1, 
		"req": 21, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_7_1", 
		"icon_path": "icons/talent/unbreakable", 
		"path": "titan", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"crowd:3", 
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
				600, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_7_2": {
		"cls": "*", 
		"name": "Iron", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_7_2", 
		"icon_path": "icons/talent/iron", 
		"path": "titan", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"sp_titan_0": {
		"cls": "*", 
		"name": "Colossus", 
		"desc": "+25% Max HP. Every 3 s in a fight you deal 50% of your Max HP as physical damage to every enemy within 4 m.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/colossus", 
		"path": "titan", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "heart_of_the_colossus", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				2500, 
				0
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"dmg_stat", 
						"max_hp", 
						"$share", 
						"physical", 
						"near", 
						40
					]
				], 
				"if": [
					"fight"
				], 
				"icd": "$seconds"
			}
		], 
		"tok": {
			"hp": [
				2500, 
				0, 
				"%"
			], 
			"seconds": [
				30000, 
				0, 
				"s"
			], 
			"share": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_titan_1": {
		"cls": "*", 
		"name": "Mountain", 
		"desc": "+40% Max HP. -20% Movement Speed and -10% Attack Speed.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/mountain", 
		"path": "titan", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "mountain", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				4000, 
				0
			], 
			[
				"move_bp", 
				"bp", 
				-2000, 
				0
			], 
			[
				"aspd_bp", 
				"bp", 
				-1000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"hp": [
				4000, 
				0, 
				"%"
			], 
			"move": [
				2000, 
				0, 
				"%"
			], 
			"slow": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_titan_2": {
		"cls": "*", 
		"name": "Last Stand", 
		"desc": "Below 35% Life you deal 60% more damage and take 30% less.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/last_stand", 
		"path": "titan", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "last_stand", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:hp<:35", 
				[
					[
						"dmg_all_bp", 
						"$value"
					], 
					[
						"dr_bp", 
						"$dr"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			], 
			"dr": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_titan_3": {
		"cls": "*", 
		"name": "Unbroken", 
		"desc": "No single hit can take more than 25% of your Max HP. Works once every 30 seconds.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/unbroken", 
		"path": "titan", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "charm_of_the_unbroken", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"kon_hitcap"
			]
		], 
		"rules": [], 
		"tok": {
			"cap": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_0_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_juggernaut_0_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_0_1": {
		"cls": "*", 
		"name": "Greater Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_juggernaut_0_1", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_0_2": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_juggernaut_0_2", 
		"icon_path": "icons/talent/bulwark", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_1_0": {
		"cls": "*", 
		"name": "Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_juggernaut_1_0", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_1_1": {
		"cls": "*", 
		"name": "Faultbreaker", 
		"desc": "You deal {value} more damage to enemies that are slowed, held or unable to act.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_juggernaut_1_1", 
		"icon_path": "icons/talent/faultbreaker", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:ctl", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_1_2": {
		"cls": "*", 
		"name": "Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_juggernaut_1_2", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_2_0": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_juggernaut_2_0", 
		"icon_path": "icons/talent/bulwark", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_2_1": {
		"cls": "*", 
		"name": "Greater Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_juggernaut_2_1", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_2_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_juggernaut_2_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_3_0": {
		"cls": "*", 
		"name": "Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_juggernaut_3_0", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_3_1": {
		"cls": "*", 
		"name": "Thornwall", 
		"desc": "When a melee attack hits you, there is a {chance} chance to Stun the attacker.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_juggernaut_3_1", 
		"icon_path": "icons/talent/thornwall", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st", 
						"stun", 
						1
					]
				], 
				"if": [
					"melee"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_3_2": {
		"cls": "*", 
		"name": "Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_juggernaut_3_2", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_4_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_juggernaut_4_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_4_1": {
		"cls": "*", 
		"name": "Greater Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_juggernaut_4_1", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_titan_juggernaut_4_2": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_juggernaut_4_2", 
		"icon_path": "icons/talent/bulwark", 
		"path": "titan_juggernaut", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"sp_titan_juggernaut_0": {
		"cls": "*", 
		"name": "Immovable", 
		"desc": "You take 30% less damage. -25% Movement Speed, and you can no longer dodge.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/immovable", 
		"path": "titan_juggernaut", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "immovable", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				3000, 
				0
			], 
			[
				"move_bp", 
				"bp", 
				-2500, 
				0
			], 
			[
				"dodge_bp", 
				"bp", 
				-20000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"dr": [
				3000, 
				0, 
				"%"
			], 
			"move": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"sp_titan_juggernaut_1": {
		"cls": "*", 
		"name": "Bonecage Helm", 
		"desc": "You take 25% less damage. Healing you receive is 50% weaker.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/bonecage_helm", 
		"path": "titan_juggernaut", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "bonecage", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				2500, 
				0
			], 
			[
				"heal_bp", 
				"bp", 
				-5000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"dr": [
				2500, 
				0, 
				"%"
			], 
			"heal": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_titan_juggernaut_2": {
		"cls": "*", 
		"name": "Stonehide Mantle", 
		"desc": "Below 75% Life you take 12% less damage, below 50% another 12%, below 25% another 12%.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/stonehide_mantle", 
		"path": "titan_juggernaut", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "stonehide", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:hp<:75", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:50", 
				[
					[
						"dr_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:25", 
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
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_0_0": {
		"cls": "*", 
		"name": "Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_earthshaker_0_0", 
		"icon_path": "icons/talent/breadth", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_0_1": {
		"cls": "*", 
		"name": "Greater Reach", 
		"desc": "Area skills reach {value} wider.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_earthshaker_0_1", 
		"icon_path": "icons/talent/reach", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_0_2": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_earthshaker_0_2", 
		"icon_path": "icons/talent/heft", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_1_0": {
		"cls": "*", 
		"name": "Reach", 
		"desc": "Area skills reach {value} wider.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_earthshaker_1_0", 
		"icon_path": "icons/talent/reach", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_1_1": {
		"cls": "*", 
		"name": "Second Skin", 
		"desc": "Getting hit grants a stack of Bedrock (at most once every 2 seconds, up to 5): each stack, 3% less damage.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_earthshaker_1_1", 
		"icon_path": "icons/talent/second_skin", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [], 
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
				"icd": 20000
			}
		], 
		"tok": {}
	}, 
	"st_titan_earthshaker_1_2": {
		"cls": "*", 
		"name": "Iron", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_earthshaker_1_2", 
		"icon_path": "icons/talent/iron", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_2_0": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_earthshaker_2_0", 
		"icon_path": "icons/talent/heft", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_2_1": {
		"cls": "*", 
		"name": "Greater Iron", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_earthshaker_2_1", 
		"icon_path": "icons/talent/iron", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				180, 
				180
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_2_2": {
		"cls": "*", 
		"name": "Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_earthshaker_2_2", 
		"icon_path": "icons/talent/breadth", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_3_0": {
		"cls": "*", 
		"name": "Iron", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_earthshaker_3_0", 
		"icon_path": "icons/talent/iron", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_3_1": {
		"cls": "*", 
		"name": "Titan's Grip", 
		"desc": "Your Powers deal {value} more damage.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_earthshaker_3_1", 
		"icon_path": "icons/talent/titan_s_grip", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:strong", 
				"dmg", 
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
		}
	}, 
	"st_titan_earthshaker_3_2": {
		"cls": "*", 
		"name": "Reach", 
		"desc": "Area skills reach {value} wider.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_earthshaker_3_2", 
		"icon_path": "icons/talent/reach", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_4_0": {
		"cls": "*", 
		"name": "Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_earthshaker_4_0", 
		"icon_path": "icons/talent/breadth", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_4_1": {
		"cls": "*", 
		"name": "Greater Reach", 
		"desc": "Area skills reach {value} wider.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_earthshaker_4_1", 
		"icon_path": "icons/talent/reach", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"st_titan_earthshaker_4_2": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_earthshaker_4_2", 
		"icon_path": "icons/talent/heft", 
		"path": "titan_earthshaker", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"sp_titan_earthshaker_0": {
		"cls": "*", 
		"name": "Giant", 
		"desc": "Every fifth Strike shakes the ground: 180% weapon damage to the target and everything within 3 m, and they are Staggered.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/giant", 
		"path": "titan_earthshaker", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "giant_stompers", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"splash", 
						30
					], 
					[
						"st_around", 
						"stagger", 
						30, 
						1
					]
				], 
				"sel": "kind:basic", 
				"nth": 50000
			}
		], 
		"tok": {
			"damage": [
				18000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_titan_earthshaker_1": {
		"cls": "*", 
		"name": "Stampede", 
		"desc": "Your first hit in every encounter tramples the pack: 250% weapon damage to every enemy within 5 m, and they are Staggered.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/stampede", 
		"path": "titan_earthshaker", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "stampede", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"buff", 
						"kn_stampede", 
						1
					]
				]
			}, 
			{
				"on": "hit", 
				"do": [
					[
						"unbuff", 
						"kn_stampede"
					], 
					[
						"dmg", 
						"$damage", 
						"physical", 
						"near", 
						50
					], 
					[
						"st_near", 
						"stagger", 
						50, 
						1
					]
				], 
				"if": [
					"h:buff:kn_stampede"
				]
			}
		], 
		"tok": {
			"damage": [
				25000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_titan_earthshaker_2": {
		"cls": "*", 
		"name": "Earthshaker Boots", 
		"desc": "When you are hit there is a 30% chance that every enemy within 3 m is Stunned. Once every 6 s.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/earthshaker_boots", 
		"path": "titan_earthshaker", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "earthshakers", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"st_near", 
						"stun", 
						30, 
						1
					]
				], 
				"ch": "$chance", 
				"icd": "$cooldown"
			}
		], 
		"tok": {
			"chance": [
				3000, 
				0, 
				"%"
			], 
			"cooldown": [
				60000, 
				0, 
				"s"
			]
		}
	}, 
	"st_titan_ironhide_0_0": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_ironhide_0_0", 
		"icon_path": "icons/talent/bulwark", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_0_1": {
		"cls": "*", 
		"name": "Greater Warding", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_ironhide_0_1", 
		"icon_path": "icons/talent/warding", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_0_2": {
		"cls": "*", 
		"name": "Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_ironhide_0_2", 
		"icon_path": "icons/talent/spines", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_1_0": {
		"cls": "*", 
		"name": "Warding", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_ironhide_1_0", 
		"icon_path": "icons/talent/warding", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_1_1": {
		"cls": "*", 
		"name": "Living Stone", 
		"desc": "In a fight you heal {heal} of Max HP every second.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_ironhide_1_1", 
		"icon_path": "icons/talent/living_stone", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"if": [
					"fight"
				]
			}
		], 
		"tok": {
			"heal": [
				50, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_1_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_ironhide_1_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_2_0": {
		"cls": "*", 
		"name": "Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_ironhide_2_0", 
		"icon_path": "icons/talent/spines", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_2_1": {
		"cls": "*", 
		"name": "Greater Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_ironhide_2_1", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				160, 
				160
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				160, 
				160, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_2_2": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_ironhide_2_2", 
		"icon_path": "icons/talent/bulwark", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_3_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_ironhide_3_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_3_1": {
		"cls": "*", 
		"name": "Rockfall", 
		"desc": "Your Area hits have a {chance} chance to Daze.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_ironhide_3_1", 
		"icon_path": "icons/talent/rockfall", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "titan", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"dazed", 
						1
					]
				], 
				"sel": "tag:aoe", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_3_2": {
		"cls": "*", 
		"name": "Warding", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_ironhide_3_2", 
		"icon_path": "icons/talent/warding", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_4_0": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_titan_ironhide_4_0", 
		"icon_path": "icons/talent/bulwark", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_4_1": {
		"cls": "*", 
		"name": "Greater Warding", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_titan_ironhide_4_1", 
		"icon_path": "icons/talent/warding", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": false, 
		"star": "titan", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_titan_ironhide_4_2": {
		"cls": "*", 
		"name": "Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_titan_ironhide_4_2", 
		"icon_path": "icons/talent/spines", 
		"path": "titan_ironhide", 
		"key": "", 
		"minor": true, 
		"star": "titan", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"sp_titan_ironhide_0": {
		"cls": "*", 
		"name": "Ten Thousand Needles", 
		"desc": "Your Thorns deal 250% more damage and can hit critically. -20% Max HP.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/ten_thousand_needles", 
		"path": "titan_ironhide", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "ten_thousand_needles", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				25000, 
				0
			], 
			[
				"hp_bp", 
				"bp", 
				-2000, 
				0
			]
		], 
		"fx": [
			[
				"key", 
				"thorn_crit"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				25000, 
				0, 
				"%"
			], 
			"hp": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_titan_ironhide_1": {
		"cls": "*", 
		"name": "Briarheart", 
		"desc": "+15% Max HP. 10% of your Max HP is added to your Thorns.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/briarheart", 
		"path": "titan_ironhide", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "thornheart", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				1500, 
				0
			]
		], 
		"fx": [
			[
				"conv", 
				"max_hp", 
				"thorns", 
				"$share"
			]
		], 
		"rules": [], 
		"tok": {
			"hp": [
				1500, 
				0, 
				"%"
			], 
			"share": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_titan_ironhide_2": {
		"cls": "*", 
		"name": "Giant", 
		"desc": "+15% Max HP. 30% of your Max HP is added to your Armor and to your Magic Resist.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/giant", 
		"path": "titan_ironhide", 
		"key": "", 
		"special": true, 
		"star": "titan", 
		"kon": "girdle_of_the_giant", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				1500, 
				0
			]
		], 
		"fx": [
			[
				"conv", 
				"max_hp", 
				"armor", 
				"$share"
			], 
			[
				"conv", 
				"max_hp", 
				"mres", 
				"$share"
			]
		], 
		"rules": [], 
		"tok": {
			"hp": [
				1500, 
				0, 
				"%"
			], 
			"share": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"st_huntress_0_0": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_0_0", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_0_1": {
		"cls": "*", 
		"name": "Greater Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_0_1", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_huntress_0_2": {
		"cls": "*", 
		"name": "Far Sight", 
		"desc": "Damage vs Distant enemies increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_0_2", 
		"icon_path": "icons/talent/far_sight", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"vs_distant_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_huntress_1_0": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_1_0", 
		"icon_path": "icons/talent/havoc", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_huntress_1_1": {
		"cls": "*", 
		"name": "Hawkeye", 
		"desc": "{value} more Critical Hit Chance against distant enemies.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_1_1", 
		"icon_path": "icons/talent/hawkeye", 
		"path": "huntress", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"ccrit", 
				"e:far", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			]
		}
	}, 
	"st_huntress_1_2": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_1_2", 
		"icon_path": "icons/talent/slipstep", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_2_0": {
		"cls": "*", 
		"name": "Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_2_0", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_huntress_2_1": {
		"cls": "*", 
		"name": "Greater Far Sight", 
		"desc": "Damage vs Distant enemies increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_2_1", 
		"icon_path": "icons/talent/far_sight", 
		"path": "huntress", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [
			[
				"vs_distant_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_huntress_2_2": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_2_2", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_3_0": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_3_0", 
		"icon_path": "icons/talent/tempo", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_huntress_3_1": {
		"cls": "*", 
		"name": "Fletcher", 
		"desc": "Your Projectile skills deal {value} more damage.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_3_1", 
		"icon_path": "icons/talent/fletcher", 
		"path": "huntress", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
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
		}
	}, 
	"st_huntress_3_2": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_3_2", 
		"icon_path": "icons/talent/havoc", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_huntress_4_0": {
		"cls": "*", 
		"name": "Far Sight", 
		"desc": "Damage vs Distant enemies increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_4_0", 
		"icon_path": "icons/talent/far_sight", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"vs_distant_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_huntress_4_1": {
		"cls": "*", 
		"name": "Greater Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_4_1", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_huntress_4_2": {
		"cls": "*", 
		"name": "Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_4_2", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_huntress_5_0": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_5_0", 
		"icon_path": "icons/talent/slipstep", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_5_1": {
		"cls": "*", 
		"name": "Quickstep", 
		"desc": "Dodging an attack grants Tailwind for 4 seconds: 25% Attack Speed.", 
		"max": 1, 
		"req": 15, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_5_1", 
		"icon_path": "icons/talent/quickstep", 
		"path": "huntress", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"buff", 
						"tailwind", 
						1
					]
				]
			}
		], 
		"tok": {}
	}, 
	"st_huntress_5_2": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_5_2", 
		"icon_path": "icons/talent/tempo", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_huntress_6_0": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 230, 
		"icon": "T_fx_st_huntress_6_0", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_6_1": {
		"cls": "*", 
		"name": "Greater Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 2, 
		"req": 18, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_6_1", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_huntress_6_2": {
		"cls": "*", 
		"name": "Far Sight", 
		"desc": "Damage vs Distant enemies increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_6_2", 
		"icon_path": "icons/talent/far_sight", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"vs_distant_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_huntress_7_0": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_7_0", 
		"icon_path": "icons/talent/havoc", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_huntress_7_1": {
		"cls": "*", 
		"name": "Opening Volley", 
		"desc": "When an encounter begins you gain Volley for 5 seconds: 40% Attack Speed and 20% more damage.", 
		"max": 1, 
		"req": 21, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_huntress_7_1", 
		"icon_path": "icons/talent/opening_volley", 
		"path": "huntress", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"buff", 
						"hu_volley", 
						1
					]
				]
			}
		], 
		"tok": {}
	}, 
	"st_huntress_7_2": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_7_2", 
		"icon_path": "icons/talent/slipstep", 
		"path": "huntress", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"sp_huntress_0": {
		"cls": "*", 
		"name": "Unblinking", 
		"desc": "You can no longer dodge. +18% All Damage and +8% Critical Hit Chance.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/k/S_Sword17", 
		"path": "huntress", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "unblinking", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				-20000, 
				0
			], 
			[
				"dmg_bp", 
				"bp", 
				1800, 
				0
			], 
			[
				"crit_bp", 
				"bp", 
				800, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"dmg": [
				1800, 
				0, 
				"%"
			], 
			"crit": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"sp_huntress_1": {
		"cls": "*", 
		"name": "Cardsharp's Gloves", 
		"desc": "+20% Critical Hit Chance and +50% Critical Hit Damage. You deal 20% less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/cardsharp_s_gloves", 
		"path": "huntress", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "cardsharp", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				2000, 
				0
			], 
			[
				"critdmg_bp", 
				"bp", 
				5000, 
				0
			], 
			[
				"dmg_bp", 
				"bp", 
				-2000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"crit": [
				2000, 
				0, 
				"%"
			], 
			"cd": [
				5000, 
				0, 
				"%"
			], 
			"less": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_huntress_2": {
		"cls": "*", 
		"name": "Gale", 
		"desc": "+40% Movement Speed and +12% Attack Speed.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/gale", 
		"path": "huntress", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "boots_of_the_gale", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				4000, 
				0
			], 
			[
				"aspd_bp", 
				"bp", 
				1200, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"move": [
				4000, 
				0, 
				"%"
			], 
			"aspd": [
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"sp_huntress_3": {
		"cls": "*", 
		"name": "First Strike", 
		"desc": "+50% Critical Hit Chance against enemies above 90% Life.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/first_strike", 
		"path": "huntress", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "first_strike", 
		"mods": [], 
		"fx": [
			[
				"ccrit", 
				"e:hp>:90", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_0_0": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_deadeye_0_0", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_0_1": {
		"cls": "*", 
		"name": "Greater Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_deadeye_0_1", 
		"icon_path": "icons/talent/havoc", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				440, 
				440
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				440, 
				440, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_0_2": {
		"cls": "*", 
		"name": "Far Sight", 
		"desc": "Damage vs Distant enemies increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_deadeye_0_2", 
		"icon_path": "icons/talent/far_sight", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"vs_distant_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_1_0": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_deadeye_1_0", 
		"icon_path": "icons/talent/havoc", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_1_1": {
		"cls": "*", 
		"name": "Split Arrow", 
		"desc": "Your Projectile hits have a {chance} chance to strike a random enemy for {damage} weapon damage.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_deadeye_1_1", 
		"icon_path": "icons/talent/split_arrow", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"same", 
						"rand", 
						0
					]
				], 
				"sel": "tag:projectile", 
				"if": [
					"main"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				0, 
				"%"
			], 
			"damage": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_1_2": {
		"cls": "*", 
		"name": "Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_deadeye_1_2", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_2_0": {
		"cls": "*", 
		"name": "Far Sight", 
		"desc": "Damage vs Distant enemies increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_deadeye_2_0", 
		"icon_path": "icons/talent/far_sight", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"vs_distant_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_2_1": {
		"cls": "*", 
		"name": "Greater Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_deadeye_2_1", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_2_2": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_deadeye_2_2", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_3_0": {
		"cls": "*", 
		"name": "Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_deadeye_3_0", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_3_1": {
		"cls": "*", 
		"name": "Clear Sightline", 
		"desc": "While no enemy is within 4 m, Attack Speed is increased by {value}.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_deadeye_3_1", 
		"icon_path": "icons/talent/clear_sightline", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"alone:40", 
				[
					[
						"aspd_bp", 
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
		}
	}, 
	"st_huntress_deadeye_3_2": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_deadeye_3_2", 
		"icon_path": "icons/talent/havoc", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_4_0": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_deadeye_4_0", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_4_1": {
		"cls": "*", 
		"name": "Greater Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_deadeye_4_1", 
		"icon_path": "icons/talent/havoc", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				440, 
				440
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				440, 
				440, 
				"%"
			]
		}
	}, 
	"st_huntress_deadeye_4_2": {
		"cls": "*", 
		"name": "Far Sight", 
		"desc": "Damage vs Distant enemies increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_deadeye_4_2", 
		"icon_path": "icons/talent/far_sight", 
		"path": "huntress_deadeye", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"vs_distant_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"sp_huntress_deadeye_0": {
		"cls": "*", 
		"name": "Ruin", 
		"desc": "+120% Critical Hit Damage. -10% Critical Hit Chance.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/ruin", 
		"path": "huntress_deadeye", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "diadem_of_ruin", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				12000, 
				0
			], 
			[
				"crit_bp", 
				"bp", 
				-1000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"cd": [
				12000, 
				0, 
				"%"
			], 
			"cc": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_huntress_deadeye_1": {
		"cls": "*", 
		"name": "Watcher", 
		"desc": "+15% Critical Hit Chance. Your critical hits Mark their target: it takes 8% more damage per Mark, up to 5.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/watcher", 
		"path": "huntress_deadeye", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "eye_of_the_watcher", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				1500, 
				0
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
			"crit": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"sp_huntress_deadeye_2": {
		"cls": "*", 
		"name": "High Roller", 
		"desc": "Every 1% of your Critical Hit Chance also grants 3% Critical Hit Damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/high_roller", 
		"path": "huntress_deadeye", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "high_roller", 
		"mods": [], 
		"fx": [
			[
				"conv", 
				"crit_bp", 
				"critdmg_bp", 
				"$share"
			]
		], 
		"rules": [], 
		"tok": {
			"n": [
				30000, 
				0, 
				"n"
			], 
			"share": [
				30000, 
				0, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_0_0": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_stalker_0_0", 
		"icon_path": "icons/talent/slipstep", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_0_1": {
		"cls": "*", 
		"name": "Greater Stride", 
		"desc": "Movement Speed increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_stalker_0_1", 
		"icon_path": "icons/talent/stride", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				160, 
				160
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				160, 
				160, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_0_2": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_stalker_0_2", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_1_0": {
		"cls": "*", 
		"name": "Stride", 
		"desc": "Movement Speed increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_stalker_1_0", 
		"icon_path": "icons/talent/stride", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_1_1": {
		"cls": "*", 
		"name": "Lethal Focus", 
		"desc": "Critical hits restore {mana} of your resource (at most twice a second).", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_stalker_1_1", 
		"icon_path": "icons/talent/lethal_focus", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"mana", 
						"$mana"
					]
				], 
				"if": [
					"crit"
				], 
				"icd": 5000
			}
		], 
		"tok": {
			"mana": [
				20000, 
				0, 
				"n"
			]
		}
	}, 
	"st_huntress_stalker_1_2": {
		"cls": "*", 
		"name": "Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_stalker_1_2", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_2_0": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_stalker_2_0", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_2_1": {
		"cls": "*", 
		"name": "Greater Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_stalker_2_1", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_2_2": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_stalker_2_2", 
		"icon_path": "icons/talent/slipstep", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_3_0": {
		"cls": "*", 
		"name": "Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_stalker_3_0", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_3_1": {
		"cls": "*", 
		"name": "Bloodhound", 
		"desc": "You deal {value} more damage to enemies below half Life.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_stalker_3_1", 
		"icon_path": "icons/talent/bloodhound", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:hp<:50", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_3_2": {
		"cls": "*", 
		"name": "Stride", 
		"desc": "Movement Speed increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_stalker_3_2", 
		"icon_path": "icons/talent/stride", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_4_0": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_stalker_4_0", 
		"icon_path": "icons/talent/slipstep", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_4_1": {
		"cls": "*", 
		"name": "Greater Stride", 
		"desc": "Movement Speed increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_stalker_4_1", 
		"icon_path": "icons/talent/stride", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				160, 
				160
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				160, 
				160, 
				"%"
			]
		}
	}, 
	"st_huntress_stalker_4_2": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_stalker_4_2", 
		"icon_path": "icons/talent/precision", 
		"path": "huntress_stalker", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"sp_huntress_stalker_0": {
		"cls": "*", 
		"name": "Stalker's Sash", 
		"desc": "After 3 seconds without being hit you deal 50% more damage. Being hit ends it.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/stalker_s_sash", 
		"path": "huntress_stalker", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "stalkers_sash", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:kn_stalk_t:3", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"buff", 
						"kn_stalk_t", 
						1
					]
				]
			}, 
			{
				"on": "hurt", 
				"do": [
					[
						"unbuff", 
						"kn_stalk_t"
					]
				]
			}
		], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_huntress_stalker_1": {
		"cls": "*", 
		"name": "Retribution", 
		"desc": "+8% Dodge Chance. Dodging an attack makes your next Strike a critical hit that deals 150% more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/retribution", 
		"path": "huntress_stalker", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "retribution", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				800, 
				0
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"buff", 
						"kn_riposte", 
						1
					]
				]
			}
		], 
		"tok": {
			"dodge": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"sp_huntress_stalker_2": {
		"cls": "*", 
		"name": "Acrobat's Hose", 
		"desc": "+10% Dodge Chance. Each dodge grants 20% Critical Hit Damage for 6 seconds, stacking up to 5 times.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/acrobat_s_hose", 
		"path": "huntress_stalker", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "acrobats_hose", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				1000, 
				0
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"buff", 
						"kn_acro", 
						1
					]
				]
			}
		], 
		"tok": {
			"dodge": [
				1000, 
				0, 
				"%"
			], 
			"value": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_0_0": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_windrunner_0_0", 
		"icon_path": "icons/talent/tempo", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_0_1": {
		"cls": "*", 
		"name": "Greater Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_windrunner_0_1", 
		"icon_path": "icons/talent/edge", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_0_2": {
		"cls": "*", 
		"name": "Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_windrunner_0_2", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_1_0": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_windrunner_1_0", 
		"icon_path": "icons/talent/edge", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_1_1": {
		"cls": "*", 
		"name": "Wind Dancer", 
		"desc": "Movement Speed increased by {value} and Dodge Chance by {dodge}.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_windrunner_1_1", 
		"icon_path": "icons/talent/wind_dancer", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				600, 
				0
			], 
			[
				"dodge_bp", 
				"bp", 
				300, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				0, 
				"%"
			], 
			"dodge": [
				300, 
				0, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_1_2": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_windrunner_1_2", 
		"icon_path": "icons/talent/flow", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_2_0": {
		"cls": "*", 
		"name": "Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_windrunner_2_0", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_2_1": {
		"cls": "*", 
		"name": "Greater Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_windrunner_2_1", 
		"icon_path": "icons/talent/flow", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_2_2": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_windrunner_2_2", 
		"icon_path": "icons/talent/tempo", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_3_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_windrunner_3_0", 
		"icon_path": "icons/talent/flow", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_3_1": {
		"cls": "*", 
		"name": "Killshot", 
		"desc": "A kill grants Frenzy for 6 seconds: 4% Attack Speed per stack, up to 5.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_windrunner_3_1", 
		"icon_path": "icons/talent/killshot", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"frenzy", 
						1
					]
				]
			}
		], 
		"tok": {}
	}, 
	"st_huntress_windrunner_3_2": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_windrunner_3_2", 
		"icon_path": "icons/talent/edge", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_4_0": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_huntress_windrunner_4_0", 
		"icon_path": "icons/talent/tempo", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_4_1": {
		"cls": "*", 
		"name": "Greater Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_huntress_windrunner_4_1", 
		"icon_path": "icons/talent/edge", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": false, 
		"star": "huntress", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_huntress_windrunner_4_2": {
		"cls": "*", 
		"name": "Fletching", 
		"desc": "Projectile damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_huntress_windrunner_4_2", 
		"icon_path": "icons/talent/fletching", 
		"path": "huntress_windrunner", 
		"key": "", 
		"minor": true, 
		"star": "huntress", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:projectile", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"sp_huntress_windrunner_0": {
		"cls": "*", 
		"name": "Gale Hands", 
		"desc": "+45% Attack Speed. You deal 15% less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/gale_hands", 
		"path": "huntress_windrunner", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "whirlwind_grips", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				4500, 
				0
			], 
			[
				"dmg_bp", 
				"bp", 
				-1500, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"aspd": [
				4500, 
				0, 
				"%"
			], 
			"less": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"sp_huntress_windrunner_1": {
		"cls": "*", 
		"name": "Momentum", 
		"desc": "Each hit grants 2.5% Attack Speed for 4 seconds, stacking up to 20 times.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/momentum", 
		"path": "huntress_windrunner", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "handwraps_of_momentum", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"buff", 
						"kn_flurry", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				250, 
				0, 
				"%"
			]
		}
	}, 
	"sp_huntress_windrunner_2": {
		"cls": "*", 
		"name": "Rising Tempo", 
		"desc": "Critical hits grant 5% Attack Speed for 3 seconds, stacking up to 8 times.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/rising_tempo", 
		"path": "huntress_windrunner", 
		"key": "", 
		"special": true, 
		"star": "huntress", 
		"kon": "rising_tempo", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"buff", 
						"kn_tempo", 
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
				500, 
				0, 
				"%"
			]
		}
	}, 
	"st_sage_0_0": {
		"cls": "*", 
		"name": "Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_0_0", 
		"icon_path": "icons/talent/arcana", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_0_1": {
		"cls": "*", 
		"name": "Greater Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_0_1", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_sage_0_2": {
		"cls": "*", 
		"name": "Rime", 
		"desc": "Cold Damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_0_2", 
		"icon_path": "icons/talent/rime", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_1_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_1_0", 
		"icon_path": "icons/talent/flow", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_sage_1_1": {
		"cls": "*", 
		"name": "Spellweaver", 
		"desc": "Your Spells deal {value} more damage.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_1_1", 
		"icon_path": "icons/talent/spellweaver", 
		"path": "sage", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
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
		}
	}, 
	"st_sage_1_2": {
		"cls": "*", 
		"name": "Static", 
		"desc": "Lightning Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_1_2", 
		"icon_path": "icons/talent/static", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dmg_lightning_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_2_0": {
		"cls": "*", 
		"name": "Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_fx_st_sage_2_0", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_2_1": {
		"cls": "*", 
		"name": "Greater Rime", 
		"desc": "Cold Damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_2_1", 
		"icon_path": "icons/talent/rime", 
		"path": "sage", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				180, 
				180
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_sage_2_2": {
		"cls": "*", 
		"name": "Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_2_2", 
		"icon_path": "icons/talent/arcana", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_3_0": {
		"cls": "*", 
		"name": "Warding", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_3_0", 
		"icon_path": "icons/talent/warding", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_3_1": {
		"cls": "*", 
		"name": "Clear Mind", 
		"desc": "Using an Art restores {mana} of your resource.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_3_1", 
		"icon_path": "icons/talent/clear_mind", 
		"path": "sage", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"mana", 
						"$mana"
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"mana": [
				100000, 
				0, 
				"n"
			]
		}
	}, 
	"st_sage_3_2": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_3_2", 
		"icon_path": "icons/talent/flow", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_sage_4_0": {
		"cls": "*", 
		"name": "Rime", 
		"desc": "Cold Damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_4_0", 
		"icon_path": "icons/talent/rime", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_4_1": {
		"cls": "*", 
		"name": "Greater Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_4_1", 
		"icon_path": "icons/talent/arcana", 
		"path": "sage", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_sage_4_2": {
		"cls": "*", 
		"name": "Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_4_2", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_5_0": {
		"cls": "*", 
		"name": "Static", 
		"desc": "Lightning Damage increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_5_0", 
		"icon_path": "icons/talent/static", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dmg_lightning_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_5_1": {
		"cls": "*", 
		"name": "Frost Lattice", 
		"desc": "Your Spells have a {chance} chance to Chill.", 
		"max": 1, 
		"req": 15, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_5_1", 
		"icon_path": "icons/talent/frost_lattice", 
		"path": "sage", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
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
				"sel": "tag:spell", 
				"if": [
					"main"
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
		}
	}, 
	"st_sage_5_2": {
		"cls": "*", 
		"name": "Warding", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_5_2", 
		"icon_path": "icons/talent/warding", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_6_0": {
		"cls": "*", 
		"name": "Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_6_0", 
		"icon_path": "icons/talent/arcana", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_6_1": {
		"cls": "*", 
		"name": "Greater Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 2, 
		"req": 18, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_6_1", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_sage_6_2": {
		"cls": "*", 
		"name": "Rime", 
		"desc": "Cold Damage increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_6_2", 
		"icon_path": "icons/talent/rime", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_7_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_7_0", 
		"icon_path": "icons/talent/flow", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_sage_7_1": {
		"cls": "*", 
		"name": "Timeweaver", 
		"desc": "Your Arts recharge {value} faster.", 
		"max": 1, 
		"req": 21, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_7_1", 
		"icon_path": "icons/talent/timeweaver", 
		"path": "sage", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:special", 
				"cd", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"st_sage_7_2": {
		"cls": "*", 
		"name": "Static", 
		"desc": "Lightning Damage increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_7_2", 
		"icon_path": "icons/talent/static", 
		"path": "sage", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dmg_lightning_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"sp_sage_0": {
		"cls": "*", 
		"name": "Patient Mind", 
		"desc": "+25% Cooldown Reduction, and your Arts deal 40% more damage. Your Strikes deal 25% less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/patient_mind", 
		"path": "sage", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "patient_mind", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				2500, 
				0
			], 
			[
				"special_bp", 
				"bp", 
				4000, 
				0
			], 
			[
				"basic_bp", 
				"bp", 
				-2500, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"cdr": [
				2500, 
				0, 
				"%"
			], 
			"arts": [
				4000, 
				0, 
				"%"
			], 
			"less": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"sp_sage_1": {
		"cls": "*", 
		"name": "Infinite", 
		"desc": "+20% Cooldown Reduction. Your abilities cost 20% less and your resource regenerates 3 more per second.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/infinite", 
		"path": "sage", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "loop_of_the_infinite", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				2000, 
				0
			], 
			[
				"mcr_bp", 
				"bp", 
				2000, 
				0
			], 
			[
				"manaregen", 
				"int", 
				30000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"cdr": [
				2000, 
				0, 
				"%"
			], 
			"cost": [
				2000, 
				0, 
				"%"
			], 
			"n": [
				30000, 
				0, 
				"n"
			]
		}
	}, 
	"sp_sage_2": {
		"cls": "*", 
		"name": "Echoes", 
		"desc": "Every fourth ability you use is cast a second time.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/echoes", 
		"path": "sage", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "pendant_of_echoes", 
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
				"sel": "all", 
				"nth": 40000
			}
		], 
		"tok": {}
	}, 
	"sp_sage_3": {
		"cls": "*", 
		"name": "Borrowed Time", 
		"desc": "Every 20 s in a fight the cooldowns of all your abilities are reset.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/borrowed_time", 
		"path": "sage", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "borrowed_time", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"cd", 
						"all", 
						1200000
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
				200000, 
				0, 
				"s"
			]
		}
	}, 
	"st_sage_arcanist_0_0": {
		"cls": "*", 
		"name": "Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_arcanist_0_0", 
		"icon_path": "icons/talent/arcana", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_0_1": {
		"cls": "*", 
		"name": "Greater Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_arcanist_0_1", 
		"icon_path": "icons/talent/flow", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_0_2": {
		"cls": "*", 
		"name": "Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_arcanist_0_2", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_1_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_arcanist_1_0", 
		"icon_path": "icons/talent/flow", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_1_1": {
		"cls": "*", 
		"name": "Static Lore", 
		"desc": "Your Lightning hits have a {chance} chance to Charge.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_sage_arcanist_1_1", 
		"icon_path": "icons/talent/static_lore", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"static", 
						1
					]
				], 
				"if": [
					"type:lightning", 
					"main"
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
		}
	}, 
	"st_sage_arcanist_1_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_arcanist_1_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_2_0": {
		"cls": "*", 
		"name": "Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_arcanist_2_0", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_2_1": {
		"cls": "*", 
		"name": "Greater Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_arcanist_2_1", 
		"icon_path": "icons/talent/hardiness", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				160, 
				160
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				160, 
				160, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_2_2": {
		"cls": "*", 
		"name": "Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_arcanist_2_2", 
		"icon_path": "icons/talent/arcana", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_3_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_arcanist_3_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_3_1": {
		"cls": "*", 
		"name": "Arcane Shell", 
		"desc": "Using an Art grants Spellward (at most once every 20 seconds).", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_arcanist_3_1", 
		"icon_path": "icons/talent/arcane_shell", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"spellward", 
						1
					]
				], 
				"sel": "kind:special", 
				"icd": 200000
			}
		], 
		"tok": {}
	}, 
	"st_sage_arcanist_3_2": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_arcanist_3_2", 
		"icon_path": "icons/talent/flow", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_4_0": {
		"cls": "*", 
		"name": "Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_arcanist_4_0", 
		"icon_path": "icons/talent/arcana", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_4_1": {
		"cls": "*", 
		"name": "Greater Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_arcanist_4_1", 
		"icon_path": "icons/talent/flow", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_sage_arcanist_4_2": {
		"cls": "*", 
		"name": "Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_arcanist_4_2", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage_arcanist", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"sp_sage_arcanist_0": {
		"cls": "*", 
		"name": "Spellthief's Gloves", 
		"desc": "Every critical hit takes 0.5 s off the cooldowns of all your abilities. Once every 0.5 s.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/spellthief_s_gloves", 
		"path": "sage_arcanist", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "spellthief", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"cd", 
						"all", 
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
				5000, 
				0, 
				"s"
			], 
			"cooldown": [
				5000, 
				0, 
				"s"
			]
		}
	}, 
	"sp_sage_arcanist_1": {
		"cls": "*", 
		"name": "Storm", 
		"desc": "Every 3 s in a fight lightning strikes a random enemy for 500% weapon damage and Stuns it.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/storm", 
		"path": "sage_arcanist", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "choker_of_the_storm", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"pick", 
						"rand"
					], 
					[
						"dmg", 
						"$damage", 
						"lightning", 
						"t", 
						0
					], 
					[
						"st", 
						"stun", 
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
				30000, 
				0, 
				"s"
			], 
			"damage": [
				50000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_sage_arcanist_2": {
		"cls": "*", 
		"name": "Tempest", 
		"desc": "Your hits have a 15% chance to call lightning: 160% weapon damage as lightning to the target and everything within 2 m (at most 3 times a second).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/tempest", 
		"path": "sage_arcanist", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "tempest_gauntlets", 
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
				"ch": "$chance", 
				"icd": 3000
			}
		], 
		"tok": {
			"chance": [
				1500, 
				0, 
				"%"
			], 
			"damage": [
				16000, 
				0, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_0_0": {
		"cls": "*", 
		"name": "Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_runebinder_0_0", 
		"icon_path": "icons/talent/decay", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_0_1": {
		"cls": "*", 
		"name": "Greater Patience", 
		"desc": "Duration skill damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_runebinder_0_1", 
		"icon_path": "icons/talent/patience", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:duration", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_0_2": {
		"cls": "*", 
		"name": "Rime", 
		"desc": "Cold Damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_runebinder_0_2", 
		"icon_path": "icons/talent/rime", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_1_0": {
		"cls": "*", 
		"name": "Patience", 
		"desc": "Duration skill damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_runebinder_1_0", 
		"icon_path": "icons/talent/patience", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:duration", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_1_1": {
		"cls": "*", 
		"name": "Long Reach", 
		"desc": "Your Duration skills deal {value} more damage.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_runebinder_1_1", 
		"icon_path": "icons/talent/long_reach", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:duration", 
				"dmg", 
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
		}
	}, 
	"st_sage_runebinder_1_2": {
		"cls": "*", 
		"name": "Warding", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_sage_runebinder_1_2", 
		"icon_path": "icons/talent/warding", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_2_0": {
		"cls": "*", 
		"name": "Rime", 
		"desc": "Cold Damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_runebinder_2_0", 
		"icon_path": "icons/talent/rime", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_2_1": {
		"cls": "*", 
		"name": "Greater Warding", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_sage_runebinder_2_1", 
		"icon_path": "icons/talent/warding", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_2_2": {
		"cls": "*", 
		"name": "Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_runebinder_2_2", 
		"icon_path": "icons/talent/decay", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_3_0": {
		"cls": "*", 
		"name": "Warding", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_runebinder_3_0", 
		"icon_path": "icons/talent/warding", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_3_1": {
		"cls": "*", 
		"name": "Deep Focus", 
		"desc": "While more than half your resource is left you deal {value} more damage.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_runebinder_3_1", 
		"icon_path": "icons/talent/deep_focus", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:mana>:50", 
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
		}
	}, 
	"st_sage_runebinder_3_2": {
		"cls": "*", 
		"name": "Patience", 
		"desc": "Duration skill damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_sage_runebinder_3_2", 
		"icon_path": "icons/talent/patience", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:duration", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_4_0": {
		"cls": "*", 
		"name": "Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_runebinder_4_0", 
		"icon_path": "icons/talent/decay", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_4_1": {
		"cls": "*", 
		"name": "Greater Patience", 
		"desc": "Duration skill damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_runebinder_4_1", 
		"icon_path": "icons/talent/patience", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:duration", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"st_sage_runebinder_4_2": {
		"cls": "*", 
		"name": "Rime", 
		"desc": "Cold Damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_runebinder_4_2", 
		"icon_path": "icons/talent/rime", 
		"path": "sage_runebinder", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"dmg_cold_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"sp_sage_runebinder_0": {
		"cls": "*", 
		"name": "Frostbound Coif", 
		"desc": "Your hits have a 20% chance to Chill. You deal 35% more damage to Chilled enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/frostbound_coif", 
		"path": "sage_runebinder", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "frostbound_coif", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:st:chill", 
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
						"chill", 
						1
					]
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2000, 
				0, 
				"%"
			], 
			"value": [
				3500, 
				0, 
				"%"
			]
		}
	}, 
	"sp_sage_runebinder_1": {
		"cls": "*", 
		"name": "Glacier", 
		"desc": "When you are hit there is a 15% chance to Freeze the attacker. You deal 50% more damage to enemies that cannot act.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/glacier", 
		"path": "sage_runebinder", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "glacier", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:kind:cc", 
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
						"frozen", 
						1
					]
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				0, 
				"%"
			], 
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_sage_runebinder_2": {
		"cls": "*", 
		"name": "Frozen Time", 
		"desc": "Every harmful effect you put on an enemy lasts 60% longer.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/frozen_time", 
		"path": "sage_runebinder", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "frozen_time", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"bleed", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"rupture", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"burn", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"poison", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"chill", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"dazed", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"static", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"sunder", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"mark", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"vulnerable", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"blind", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"stun", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"stagger", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"frozen", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"snare", 
				0, 
				"$value", 
				0
			], 
			[
				"pot", 
				"shackle", 
				0, 
				"$value", 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_0_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_lorekeeper_0_0", 
		"icon_path": "icons/talent/flow", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_0_1": {
		"cls": "*", 
		"name": "Greater Insight", 
		"desc": "Experience increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_lorekeeper_0_1", 
		"icon_path": "icons/talent/insight", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [
			[
				"xp_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_0_2": {
		"cls": "*", 
		"name": "Fortune", 
		"desc": "Magic Find increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_sage_lorekeeper_0_2", 
		"icon_path": "icons/talent/fortune", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"mf_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_1_0": {
		"cls": "*", 
		"name": "Insight", 
		"desc": "Experience increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_lorekeeper_1_0", 
		"icon_path": "icons/talent/insight", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"xp_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_1_1": {
		"cls": "*", 
		"name": "Cold Logic", 
		"desc": "You deal {value} more damage to Chilled enemies.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_lorekeeper_1_1", 
		"icon_path": "icons/talent/cold_logic", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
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
				800, 
				0, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_1_2": {
		"cls": "*", 
		"name": "Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_lorekeeper_1_2", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_2_0": {
		"cls": "*", 
		"name": "Fortune", 
		"desc": "Magic Find increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_lorekeeper_2_0", 
		"icon_path": "icons/talent/fortune", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"mf_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_2_1": {
		"cls": "*", 
		"name": "Greater Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_lorekeeper_2_1", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_2_2": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_lorekeeper_2_2", 
		"icon_path": "icons/talent/flow", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_3_0": {
		"cls": "*", 
		"name": "Incantation", 
		"desc": "Spell damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_lorekeeper_3_0", 
		"icon_path": "icons/talent/incantation", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:spell", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_3_1": {
		"cls": "*", 
		"name": "Echoing Art", 
		"desc": "Your Arts have a {chance} chance to strike again at {value} strength.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_lorekeeper_3_1", 
		"icon_path": "icons/talent/echoing_art", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "sage", 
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
				"sel": "kind:special", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				0, 
				"%"
			], 
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_3_2": {
		"cls": "*", 
		"name": "Insight", 
		"desc": "Experience increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_sage_lorekeeper_3_2", 
		"icon_path": "icons/talent/insight", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"xp_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_4_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_sage_lorekeeper_4_0", 
		"icon_path": "icons/talent/flow", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_4_1": {
		"cls": "*", 
		"name": "Greater Insight", 
		"desc": "Experience increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_sage_lorekeeper_4_1", 
		"icon_path": "icons/talent/insight", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": false, 
		"star": "sage", 
		"mods": [
			[
				"xp_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_sage_lorekeeper_4_2": {
		"cls": "*", 
		"name": "Fortune", 
		"desc": "Magic Find increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_sage_lorekeeper_4_2", 
		"icon_path": "icons/talent/fortune", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"minor": true, 
		"star": "sage", 
		"mods": [
			[
				"mf_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"sp_sage_lorekeeper_0": {
		"cls": "*", 
		"name": "Glutton's Thinking Cap", 
		"desc": "+50% Experience. You deal 15% less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/glutton_s_thinking_cap", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "thinking_cap", 
		"mods": [
			[
				"xp_bp", 
				"bp", 
				5000, 
				0
			], 
			[
				"dmg_bp", 
				"bp", 
				-1500, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"xp": [
				5000, 
				0, 
				"%"
			], 
			"less": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"sp_sage_lorekeeper_1": {
		"cls": "*", 
		"name": "Iron Discipline", 
		"desc": "+30% Cooldown Reduction. Your abilities cost 30% more.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/iron_discipline", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "iron_discipline", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				3000, 
				0
			], 
			[
				"mcr_bp", 
				"bp", 
				-3000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"cdr": [
				3000, 
				0, 
				"%"
			], 
			"cost": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_sage_lorekeeper_2": {
		"cls": "*", 
		"name": "Bone Beads", 
		"desc": "+15% Cooldown Reduction. Using an Art heals you for 8% of Max HP.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/bone_beads", 
		"path": "sage_lorekeeper", 
		"key": "", 
		"special": true, 
		"star": "sage", 
		"kon": "prayer_beads", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				1500, 
				0
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"sel": "kind:special"
			}
		], 
		"tok": {
			"cdr": [
				1500, 
				0, 
				"%"
			], 
			"heal": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"st_conqueror_0_0": {
		"cls": "*", 
		"name": "Might", 
		"desc": "Damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_0_0", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				50, 
				50
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				50, 
				50, 
				"%"
			]
		}
	}, 
	"st_conqueror_0_1": {
		"cls": "*", 
		"name": "Greater Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_0_1", 
		"icon_path": "icons/talent/heft", 
		"path": "conqueror", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_conqueror_0_2": {
		"cls": "*", 
		"name": "Champion's Bane", 
		"desc": "Damage vs Elites increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_0_2", 
		"icon_path": "icons/talent/champion_s_bane", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"elite_bp", 
				"bp", 
				130, 
				130
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				130, 
				130, 
				"%"
			]
		}
	}, 
	"st_conqueror_1_0": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_1_0", 
		"icon_path": "icons/talent/edge", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_1_1": {
		"cls": "*", 
		"name": "Red Rapture", 
		"desc": "A kill grants 8% more damage for 6 seconds, stacking up to 5 times.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_1_1", 
		"icon_path": "icons/talent/red_rapture", 
		"path": "conqueror", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"bloodrush", 
						1
					]
				]
			}
		], 
		"tok": {}
	}, 
	"st_conqueror_1_2": {
		"cls": "*", 
		"name": "Bloodscent", 
		"desc": "Damage vs Bleeding enemies increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_1_2", 
		"icon_path": "icons/talent/bloodscent", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"vs_bleed_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_2_0": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_2_0", 
		"icon_path": "icons/talent/heft", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_2_1": {
		"cls": "*", 
		"name": "Greater Champion's Bane", 
		"desc": "Damage vs Elites increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_2_1", 
		"icon_path": "icons/talent/champion_s_bane", 
		"path": "conqueror", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"elite_bp", 
				"bp", 
				260, 
				260
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				260, 
				260, 
				"%"
			]
		}
	}, 
	"st_conqueror_2_2": {
		"cls": "*", 
		"name": "Might", 
		"desc": "Damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_conqueror_2_2", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				50, 
				50
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				50, 
				50, 
				"%"
			]
		}
	}, 
	"st_conqueror_3_0": {
		"cls": "*", 
		"name": "Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_fx_st_conqueror_3_0", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_conqueror_3_1": {
		"cls": "*", 
		"name": "Wide Swing", 
		"desc": "Your Melee skills deal {value} more damage.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_3_1", 
		"icon_path": "icons/talent/wide_swing", 
		"path": "conqueror", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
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
		}
	}, 
	"st_conqueror_3_2": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_3_2", 
		"icon_path": "icons/talent/edge", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_4_0": {
		"cls": "*", 
		"name": "Champion's Bane", 
		"desc": "Damage vs Elites increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_4_0", 
		"icon_path": "icons/talent/champion_s_bane", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"elite_bp", 
				"bp", 
				130, 
				130
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				130, 
				130, 
				"%"
			]
		}
	}, 
	"st_conqueror_4_1": {
		"cls": "*", 
		"name": "Greater Might", 
		"desc": "Damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_4_1", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"st_conqueror_4_2": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_4_2", 
		"icon_path": "icons/talent/heft", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_5_0": {
		"cls": "*", 
		"name": "Bloodscent", 
		"desc": "Damage vs Bleeding enemies increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_5_0", 
		"icon_path": "icons/talent/bloodscent", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"vs_bleed_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_5_1": {
		"cls": "*", 
		"name": "Executioner", 
		"desc": "You deal {value} more damage to enemies below 30% Life.", 
		"max": 1, 
		"req": 15, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_5_1", 
		"icon_path": "icons/talent/executioner", 
		"path": "conqueror", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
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
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"st_conqueror_5_2": {
		"cls": "*", 
		"name": "Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_5_2", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_conqueror_6_0": {
		"cls": "*", 
		"name": "Might", 
		"desc": "Damage increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_6_0", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				50, 
				50
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				50, 
				50, 
				"%"
			]
		}
	}, 
	"st_conqueror_6_1": {
		"cls": "*", 
		"name": "Greater Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 2, 
		"req": 18, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_6_1", 
		"icon_path": "icons/talent/heft", 
		"path": "conqueror", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_conqueror_6_2": {
		"cls": "*", 
		"name": "Champion's Bane", 
		"desc": "Damage vs Elites increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_6_2", 
		"icon_path": "icons/talent/champion_s_bane", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"elite_bp", 
				"bp", 
				130, 
				130
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				130, 
				130, 
				"%"
			]
		}
	}, 
	"st_conqueror_7_0": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_7_0", 
		"icon_path": "icons/talent/edge", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_7_1": {
		"cls": "*", 
		"name": "Rending Blows", 
		"desc": "Your Strikes have a {chance} chance to make their target Bleed.", 
		"max": 1, 
		"req": 21, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_7_1", 
		"icon_path": "icons/talent/rending_blows", 
		"path": "conqueror", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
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
				"sel": "kind:basic", 
				"if": [
					"main"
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
		}
	}, 
	"st_conqueror_7_2": {
		"cls": "*", 
		"name": "Bloodscent", 
		"desc": "Damage vs Bleeding enemies increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_7_2", 
		"icon_path": "icons/talent/bloodscent", 
		"path": "conqueror", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"vs_bleed_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"sp_conqueror_0": {
		"cls": "*", 
		"name": "Calm Hand", 
		"desc": "Your Critical Hit Chance is reduced by 100%. +60% All Damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/calm_hand", 
		"path": "conqueror", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "calm_hand", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				-10000, 
				0
			], 
			[
				"dmg_bp", 
				"bp", 
				6000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"dmg": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_conqueror_1": {
		"cls": "*", 
		"name": "Reaper", 
		"desc": "Every kill grants 4% more damage for 6 seconds, stacking up to 10 times.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/reaper", 
		"path": "conqueror", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "hands_of_the_reaper", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"kn_reap", 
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
		}
	}, 
	"sp_conqueror_2": {
		"cls": "*", 
		"name": "Headhunter's Helm", 
		"desc": "You deal 15% less damage, but 100% more to elites, mini-bosses and bosses.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/headhunter_s_helm", 
		"path": "conqueror", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "headhunter", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				-1500, 
				0
			]
		], 
		"fx": [
			[
				"cdmg", 
				"e:big", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"less": [
				1500, 
				0, 
				"%"
			], 
			"value": [
				10000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_conqueror_3": {
		"cls": "*", 
		"name": "Oathbound", 
		"desc": "You deal 8% more damage for every 10% of your Life that is missing.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/oathbound", 
		"path": "conqueror", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "oathbound", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:hp<:90", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:80", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:70", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:60", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:50", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:40", 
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
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:20", 
				[
					[
						"dmg_all_bp", 
						"$value"
					]
				]
			], 
			[
				"cstat", 
				"h:hp<:10", 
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
				800, 
				0, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_0_0": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_berserker_0_0", 
		"icon_path": "icons/talent/tempo", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_0_1": {
		"cls": "*", 
		"name": "Greater Might", 
		"desc": "Damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_berserker_0_1", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_0_2": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_berserker_0_2", 
		"icon_path": "icons/talent/havoc", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_1_0": {
		"cls": "*", 
		"name": "Might", 
		"desc": "Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_berserker_1_0", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				50, 
				50
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				50, 
				50, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_1_1": {
		"cls": "*", 
		"name": "Giantslayer", 
		"desc": "You deal {value} more damage to elites, mini-bosses and bosses.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_berserker_1_1", 
		"icon_path": "icons/talent/giantslayer", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:big", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_1_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_berserker_1_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_2_0": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_berserker_2_0", 
		"icon_path": "icons/talent/havoc", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_2_1": {
		"cls": "*", 
		"name": "Greater Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_berserker_2_1", 
		"icon_path": "icons/talent/hardiness", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				160, 
				160
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				160, 
				160, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_2_2": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_berserker_2_2", 
		"icon_path": "icons/talent/tempo", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_3_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_berserker_3_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_3_1": {
		"cls": "*", 
		"name": "Overpower", 
		"desc": "Your Powers have a {chance} chance to strike again at {value} strength.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_berserker_3_1", 
		"icon_path": "icons/talent/overpower", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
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
				"sel": "kind:strong", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				0, 
				"%"
			], 
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_3_2": {
		"cls": "*", 
		"name": "Might", 
		"desc": "Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_berserker_3_2", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				50, 
				50
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				50, 
				50, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_4_0": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_berserker_4_0", 
		"icon_path": "icons/talent/tempo", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_4_1": {
		"cls": "*", 
		"name": "Greater Might", 
		"desc": "Damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_berserker_4_1", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"st_conqueror_berserker_4_2": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_berserker_4_2", 
		"icon_path": "icons/talent/havoc", 
		"path": "conqueror_berserker", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"sp_conqueror_berserker_0": {
		"cls": "*", 
		"name": "Berserker", 
		"desc": "+20% Attack Speed and +20% All Damage. -50% Armor and Magic Resist.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/berserker", 
		"path": "conqueror_berserker", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "berserker_harness", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				2000, 
				0
			], 
			[
				"dmg_bp", 
				"bp", 
				2000, 
				0
			], 
			[
				"armor_bp", 
				"bp", 
				-5000, 
				0
			], 
			[
				"mres_bp", 
				"bp", 
				-5000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"aspd": [
				2000, 
				0, 
				"%"
			], 
			"dmg": [
				2000, 
				0, 
				"%"
			], 
			"less": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_conqueror_berserker_1": {
		"cls": "*", 
		"name": "Ragebearer's Yoke", 
		"desc": "Every hit you take grants 5% more damage for 5 seconds, stacking up to 10 times. At 10 stacks you take 15% more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/ragebearer_s_yoke", 
		"path": "conqueror_berserker", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "ragebearer", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:stacks:kn_rage:10", 
				[
					[
						"dr_bp", 
						"$dr"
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
						"kn_rage", 
						1
					]
				]
			}
		], 
		"tok": {
			"value": [
				500, 
				0, 
				"%"
			], 
			"dr": [
				-1500, 
				0, 
				"%"
			]
		}
	}, 
	"sp_conqueror_berserker_2": {
		"cls": "*", 
		"name": "Bloodprice Hauberk", 
		"desc": "+40% All Damage. You lose 1.5% of your Max HP every second in a fight (never your last point).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/bloodprice_hauberk", 
		"path": "conqueror_berserker", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "bloodprice", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				4000, 
				0
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"drain", 
						"$cost"
					]
				], 
				"if": [
					"fight"
				]
			}
		], 
		"tok": {
			"dmg": [
				4000, 
				0, 
				"%"
			], 
			"cost": [
				150, 
				0, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_0_0": {
		"cls": "*", 
		"name": "Giantsbane", 
		"desc": "Damage vs Bosses increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_duelmaster_0_0", 
		"icon_path": "icons/talent/giantsbane", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"boss_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_0_1": {
		"cls": "*", 
		"name": "Greater Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_duelmaster_0_1", 
		"icon_path": "icons/talent/precision", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_0_2": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_duelmaster_0_2", 
		"icon_path": "icons/talent/edge", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_1_0": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_duelmaster_1_0", 
		"icon_path": "icons/talent/precision", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_1_1": {
		"cls": "*", 
		"name": "Warpath", 
		"desc": "A kill takes {seconds} off the cooldowns of your Arts.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_conqueror_duelmaster_1_1", 
		"icon_path": "icons/talent/warpath", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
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
				10000, 
				0, 
				"s"
			]
		}
	}, 
	"st_conqueror_duelmaster_1_2": {
		"cls": "*", 
		"name": "Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_duelmaster_1_2", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_2_0": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_duelmaster_2_0", 
		"icon_path": "icons/talent/edge", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_2_1": {
		"cls": "*", 
		"name": "Greater Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_duelmaster_2_1", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_2_2": {
		"cls": "*", 
		"name": "Giantsbane", 
		"desc": "Damage vs Bosses increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_duelmaster_2_2", 
		"icon_path": "icons/talent/giantsbane", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"boss_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_3_0": {
		"cls": "*", 
		"name": "Close Quarters", 
		"desc": "Melee damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_duelmaster_3_0", 
		"icon_path": "icons/talent/close_quarters", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:melee", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_3_1": {
		"cls": "*", 
		"name": "Blood Frenzy", 
		"desc": "You deal {value} more damage to Bleeding enemies.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_duelmaster_3_1", 
		"icon_path": "icons/talent/blood_frenzy", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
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
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_3_2": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_duelmaster_3_2", 
		"icon_path": "icons/talent/precision", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_4_0": {
		"cls": "*", 
		"name": "Giantsbane", 
		"desc": "Damage vs Bosses increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_fx_st_conqueror_duelmaster_4_0", 
		"icon_path": "icons/talent/giantsbane", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"boss_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_4_1": {
		"cls": "*", 
		"name": "Greater Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_duelmaster_4_1", 
		"icon_path": "icons/talent/precision", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_conqueror_duelmaster_4_2": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_conqueror_duelmaster_4_2", 
		"icon_path": "icons/talent/edge", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"sp_conqueror_duelmaster_0": {
		"cls": "*", 
		"name": "Duelist", 
		"desc": "While only one enemy is left alive you deal 35% more damage and take 25% less.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/duelist", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "duelist_pauldrons", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"one", 
				[
					[
						"dmg_all_bp", 
						"$value"
					], 
					[
						"dr_bp", 
						"$dr"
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
			], 
			"dr": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"sp_conqueror_duelmaster_1": {
		"cls": "*", 
		"name": "Fencer's Gloves", 
		"desc": "You deal 100% more damage to enemies above 90% Life.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/fencer_s_gloves", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "fencers_gloves", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:hp>:90", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				10000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_conqueror_duelmaster_2": {
		"cls": "*", 
		"name": "Smelter's Mitts", 
		"desc": "Every fourth Strike deals 250% more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/smelter_s_mitts", 
		"path": "conqueror_duelmaster", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "smelters_mitts", 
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
				"sel": "kind:basic", 
				"nth": 40000
			}
		], 
		"tok": {
			"value": [
				25000, 
				0, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_0_0": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_warcaller_0_0", 
		"icon_path": "icons/talent/heft", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_0_1": {
		"cls": "*", 
		"name": "Greater Might", 
		"desc": "Damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_warcaller_0_1", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_0_2": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_warcaller_0_2", 
		"icon_path": "icons/talent/bulwark", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_1_0": {
		"cls": "*", 
		"name": "Might", 
		"desc": "Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_warcaller_1_0", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				50, 
				50
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				50, 
				50, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_1_1": {
		"cls": "*", 
		"name": "Honed Strikes", 
		"desc": "Your Strikes deal {value} more damage.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_warcaller_1_1", 
		"icon_path": "icons/talent/honed_strikes", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"dmg", 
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
		}
	}, 
	"st_conqueror_warcaller_1_2": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_warcaller_1_2", 
		"icon_path": "icons/talent/flow", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_2_0": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_warcaller_2_0", 
		"icon_path": "icons/talent/bulwark", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_2_1": {
		"cls": "*", 
		"name": "Greater Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_warcaller_2_1", 
		"icon_path": "icons/talent/flow", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_2_2": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_warcaller_2_2", 
		"icon_path": "icons/talent/heft", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_3_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_warcaller_3_0", 
		"icon_path": "icons/talent/flow", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_3_1": {
		"cls": "*", 
		"name": "Last Word", 
		"desc": "Your hits finish off enemies below 10% Life (not bosses or mini-bosses).", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_conqueror_warcaller_3_1", 
		"icon_path": "icons/talent/last_word", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "conqueror", 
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
					"e:hp<:10", 
					"main"
				]
			}
		], 
		"tok": {}
	}, 
	"st_conqueror_warcaller_3_2": {
		"cls": "*", 
		"name": "Might", 
		"desc": "Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_warcaller_3_2", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				50, 
				50
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				50, 
				50, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_4_0": {
		"cls": "*", 
		"name": "Heft", 
		"desc": "Power damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_conqueror_warcaller_4_0", 
		"icon_path": "icons/talent/heft", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_4_1": {
		"cls": "*", 
		"name": "Greater Might", 
		"desc": "Damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_conqueror_warcaller_4_1", 
		"icon_path": "icons/talent/might", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": false, 
		"star": "conqueror", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"st_conqueror_warcaller_4_2": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_conqueror_warcaller_4_2", 
		"icon_path": "icons/talent/bulwark", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"minor": true, 
		"star": "conqueror", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"sp_conqueror_warcaller_0": {
		"cls": "*", 
		"name": "Excess", 
		"desc": "Your Powers deal 80% more damage. Your abilities cost 40% more.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/excess", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "buckle_of_excess", 
		"mods": [
			[
				"strong_bp", 
				"bp", 
				8000, 
				0
			], 
			[
				"mcr_bp", 
				"bp", 
				-4000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				8000, 
				0, 
				"%"
			], 
			"cost": [
				4000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_conqueror_warcaller_1": {
		"cls": "*", 
		"name": "Second Swing", 
		"desc": "Every third Power you use is cast a second time.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/second_swing", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "second_swing", 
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
				"nth": 30000
			}
		], 
		"tok": {}
	}, 
	"sp_conqueror_warcaller_2": {
		"cls": "*", 
		"name": "Trophy Belt", 
		"desc": "Killing an elite, a mini-boss or a boss grants 40% more damage for 30 seconds.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/trophy_belt", 
		"path": "conqueror_warcaller", 
		"key": "", 
		"special": true, 
		"star": "conqueror", 
		"kon": "trophy_belt", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"buff", 
						"kn_trophy", 
						1
					]
				], 
				"if": [
					"e:big"
				]
			}
		], 
		"tok": {
			"value": [
				4000, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_0_0": {
		"cls": "*", 
		"name": "Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_0_0", 
		"icon_path": "icons/talent/decay", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_trickster_0_1": {
		"cls": "*", 
		"name": "Greater Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_trickster_0_1", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_trickster_0_2": {
		"cls": "*", 
		"name": "Rot", 
		"desc": "Damage vs Poisoned enemies increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_0_2", 
		"icon_path": "icons/talent/rot", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"vs_poison_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_trickster_1_0": {
		"cls": "*", 
		"name": "Venom", 
		"desc": "Poison Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_1_0", 
		"icon_path": "icons/talent/venom", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dmg_poison_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_trickster_1_1": {
		"cls": "*", 
		"name": "Venom Tips", 
		"desc": "Your hits have a {chance} chance to Poison.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_1_1", 
		"icon_path": "icons/talent/venom_tips", 
		"path": "trickster", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
		"mods": [], 
		"fx": [], 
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
					"main"
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_1_2": {
		"cls": "*", 
		"name": "Greed", 
		"desc": "Gold Find increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_1_2", 
		"icon_path": "icons/talent/greed", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"gf_bp", 
				"bp", 
				190, 
				190
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				190, 
				190, 
				"%"
			]
		}
	}, 
	"st_trickster_2_0": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_2_0", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_2_1": {
		"cls": "*", 
		"name": "Greater Rot", 
		"desc": "Damage vs Poisoned enemies increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_2_1", 
		"icon_path": "icons/talent/rot", 
		"path": "trickster", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"vs_poison_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_trickster_2_2": {
		"cls": "*", 
		"name": "Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_2_2", 
		"icon_path": "icons/talent/decay", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_trickster_3_0": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_3_0", 
		"icon_path": "icons/talent/precision", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_3_1": {
		"cls": "*", 
		"name": "Festering", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_3_1", 
		"icon_path": "icons/talent/festering", 
		"path": "trickster", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				1000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_3_2": {
		"cls": "*", 
		"name": "Venom", 
		"desc": "Poison Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_3_2", 
		"icon_path": "icons/talent/venom", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dmg_poison_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_trickster_4_0": {
		"cls": "*", 
		"name": "Rot", 
		"desc": "Damage vs Poisoned enemies increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_4_0", 
		"icon_path": "icons/talent/rot", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"vs_poison_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_trickster_4_1": {
		"cls": "*", 
		"name": "Greater Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_4_1", 
		"icon_path": "icons/talent/decay", 
		"path": "trickster", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"st_trickster_4_2": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_trickster_4_2", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_5_0": {
		"cls": "*", 
		"name": "Greed", 
		"desc": "Gold Find increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_5_0", 
		"icon_path": "icons/talent/greed", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"gf_bp", 
				"bp", 
				190, 
				190
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				190, 
				190, 
				"%"
			]
		}
	}, 
	"st_trickster_5_1": {
		"cls": "*", 
		"name": "Smoke and Mirrors", 
		"desc": "Dodging an attack leaves you Veiled (at most once every 10 seconds): your next attack is critical.", 
		"max": 1, 
		"req": 15, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_5_1", 
		"icon_path": "icons/talent/smoke_and_mirrors", 
		"path": "trickster", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
		"mods": [], 
		"fx": [], 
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
				"icd": 100000
			}
		], 
		"tok": {}
	}, 
	"st_trickster_5_2": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_5_2", 
		"icon_path": "icons/talent/precision", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_6_0": {
		"cls": "*", 
		"name": "Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_6_0", 
		"icon_path": "icons/talent/decay", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_trickster_6_1": {
		"cls": "*", 
		"name": "Greater Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 2, 
		"req": 18, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_6_1", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_trickster_6_2": {
		"cls": "*", 
		"name": "Rot", 
		"desc": "Damage vs Poisoned enemies increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_6_2", 
		"icon_path": "icons/talent/rot", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"vs_poison_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_trickster_7_0": {
		"cls": "*", 
		"name": "Venom", 
		"desc": "Poison Damage increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_7_0", 
		"icon_path": "icons/talent/venom", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dmg_poison_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_trickster_7_1": {
		"cls": "*", 
		"name": "Weighted Dice", 
		"desc": "Everything you cast has a {chance} chance to strike again at full strength.", 
		"max": 1, 
		"req": 21, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_7_1", 
		"icon_path": "icons/talent/weighted_dice", 
		"path": "trickster", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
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
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				600, 
				0, 
				"%"
			], 
			"value": [
				10000, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_7_2": {
		"cls": "*", 
		"name": "Greed", 
		"desc": "Gold Find increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_trickster_7_2", 
		"icon_path": "icons/talent/greed", 
		"path": "trickster", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"gf_bp", 
				"bp", 
				190, 
				190
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				190, 
				190, 
				"%"
			]
		}
	}, 
	"sp_trickster_0": {
		"cls": "*", 
		"name": "Gambler", 
		"desc": "At the start of every encounter you draw a hand for 20 seconds: a 50% chance to deal 75% more damage, otherwise 25% less.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/gambler", 
		"path": "trickster", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "gamblers_vest", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "wave", 
				"do": [
					[
						"unbuff", 
						"kn_gamble_good"
					], 
					[
						"buff", 
						"kn_gamble_bad", 
						1
					]
				]
			}, 
			{
				"on": "wave", 
				"do": [
					[
						"unbuff", 
						"kn_gamble_bad"
					], 
					[
						"buff", 
						"kn_gamble_good", 
						1
					]
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_trickster_1": {
		"cls": "*", 
		"name": "Loaded Die", 
		"desc": "Every ability you use has a 15% chance to deal 200% more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/loaded_die", 
		"path": "trickster", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "loaded_die", 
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
				"sel": "all", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				0, 
				"%"
			], 
			"value": [
				20000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_trickster_2": {
		"cls": "*", 
		"name": "Open Wound", 
		"desc": "Your hits have a 10% chance each to Poison, to set Burning and to leave a Bleeding wound. Your Poison, Burning and Bleeding deal 30% more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/open_wound", 
		"path": "trickster", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "open_wound", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"poison", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"burn", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"bleed", 
				"$value", 
				0, 
				0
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
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1000, 
				0, 
				"%"
			], 
			"value": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_trickster_3": {
		"cls": "*", 
		"name": "Twin Fates", 
		"desc": "+12% Critical Hit Chance and +12% Dodge Chance. You take 12% more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/twin_fates", 
		"path": "trickster", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "twin_fates", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				1200, 
				0
			], 
			[
				"dodge_bp", 
				"bp", 
				1200, 
				0
			], 
			[
				"dr_bp", 
				"bp", 
				-1200, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1200, 
				0, 
				"%"
			], 
			"dr": [
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_0_0": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_nightblade_0_0", 
		"icon_path": "icons/talent/precision", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_0_1": {
		"cls": "*", 
		"name": "Greater Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_trickster_nightblade_0_1", 
		"icon_path": "icons/talent/havoc", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				440, 
				440
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				440, 
				440, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_0_2": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_nightblade_0_2", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_1_0": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_nightblade_1_0", 
		"icon_path": "icons/talent/havoc", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_1_1": {
		"cls": "*", 
		"name": "Contagion", 
		"desc": "When a Poisoned enemy dies, everything within 3 m is Poisoned.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_nightblade_1_1", 
		"icon_path": "icons/talent/contagion", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"st_around", 
						"poison", 
						30, 
						1
					]
				], 
				"if": [
					"e:st:poison"
				]
			}
		], 
		"tok": {}
	}, 
	"st_trickster_nightblade_1_2": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_trickster_nightblade_1_2", 
		"icon_path": "icons/talent/edge", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_2_0": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_nightblade_2_0", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_2_1": {
		"cls": "*", 
		"name": "Greater Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_nightblade_2_1", 
		"icon_path": "icons/talent/edge", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_2_2": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_nightblade_2_2", 
		"icon_path": "icons/talent/precision", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_3_0": {
		"cls": "*", 
		"name": "Edge", 
		"desc": "Strike damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_nightblade_3_0", 
		"icon_path": "icons/talent/edge", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"basic_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_3_1": {
		"cls": "*", 
		"name": "Snare Wire", 
		"desc": "Your Area hits have a {chance} chance to Snare.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_nightblade_3_1", 
		"icon_path": "icons/talent/snare_wire", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"snare", 
						1
					]
				], 
				"sel": "tag:aoe", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_3_2": {
		"cls": "*", 
		"name": "Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_trickster_nightblade_3_2", 
		"icon_path": "icons/talent/havoc", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_4_0": {
		"cls": "*", 
		"name": "Precision", 
		"desc": "Critical Chance increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_nightblade_4_0", 
		"icon_path": "icons/talent/precision", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_4_1": {
		"cls": "*", 
		"name": "Greater Havoc", 
		"desc": "Critical Damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_nightblade_4_1", 
		"icon_path": "icons/talent/havoc", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				440, 
				440
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				440, 
				440, 
				"%"
			]
		}
	}, 
	"st_trickster_nightblade_4_2": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_nightblade_4_2", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster_nightblade", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"sp_trickster_nightblade_0": {
		"cls": "*", 
		"name": "Clawed Gauntlets", 
		"desc": "Your critical hits leave a Bleeding wound. You deal 30% more damage to Bleeding enemies.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/clawed_gauntlets", 
		"path": "trickster_nightblade", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "clawed_gauntlets", 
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
				]
			}
		], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_trickster_nightblade_1": {
		"cls": "*", 
		"name": "Surgeon's Gloves", 
		"desc": "Your hits slay enemies below 20% Life outright (not mini-bosses or bosses). You deal 10% less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/surgeon_s_gloves", 
		"path": "trickster_nightblade", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "surgeon", 
		"mods": [
			[
				"dmg_bp", 
				"bp", 
				-1000, 
				0
			]
		], 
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
					"e:hp<:20"
				]
			}
		], 
		"tok": {
			"threshold": [
				2000, 
				0, 
				"%"
			], 
			"less": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_trickster_nightblade_2": {
		"cls": "*", 
		"name": "Spikeguard", 
		"desc": "+8% Dodge Chance. When you dodge an attack the attacker takes 300% weapon damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/spikeguard", 
		"path": "trickster_nightblade", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "spikeguard", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				800, 
				0
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"t", 
						0
					]
				]
			}
		], 
		"tok": {
			"dodge": [
				800, 
				0, 
				"%"
			], 
			"damage": [
				30000, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_0_0": {
		"cls": "*", 
		"name": "Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_venomist_0_0", 
		"icon_path": "icons/talent/decay", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_0_1": {
		"cls": "*", 
		"name": "Greater Venom", 
		"desc": "Poison Damage increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_venomist_0_1", 
		"icon_path": "icons/talent/venom", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"dmg_poison_bp", 
				"bp", 
				180, 
				180
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_0_2": {
		"cls": "*", 
		"name": "Rot", 
		"desc": "Damage vs Poisoned enemies increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_venomist_0_2", 
		"icon_path": "icons/talent/rot", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"vs_poison_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_1_0": {
		"cls": "*", 
		"name": "Venom", 
		"desc": "Poison Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_venomist_1_0", 
		"icon_path": "icons/talent/venom", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dmg_poison_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_1_1": {
		"cls": "*", 
		"name": "Cheap Shot", 
		"desc": "You deal {value} more damage to enemies that are slowed, held or unable to act.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_venomist_1_1", 
		"icon_path": "icons/talent/cheap_shot", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
		"mods": [], 
		"fx": [
			[
				"cdmg", 
				"e:ctl", 
				"$value", 
				"", 
				""
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_1_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_venomist_1_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_2_0": {
		"cls": "*", 
		"name": "Rot", 
		"desc": "Damage vs Poisoned enemies increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_venomist_2_0", 
		"icon_path": "icons/talent/rot", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"vs_poison_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_2_1": {
		"cls": "*", 
		"name": "Greater Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_venomist_2_1", 
		"icon_path": "icons/talent/hardiness", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				160, 
				160
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				160, 
				160, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_2_2": {
		"cls": "*", 
		"name": "Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_venomist_2_2", 
		"icon_path": "icons/talent/decay", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_3_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_venomist_3_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_3_1": {
		"cls": "*", 
		"name": "Lucky Break", 
		"desc": "Magic Find and Gold Find increased by {value}.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_venomist_3_1", 
		"icon_path": "icons/talent/lucky_break", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
		"mods": [
			[
				"mf_bp", 
				"bp", 
				800, 
				0
			], 
			[
				"gf_bp", 
				"bp", 
				800, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_3_2": {
		"cls": "*", 
		"name": "Venom", 
		"desc": "Poison Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_venomist_3_2", 
		"icon_path": "icons/talent/venom", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dmg_poison_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_4_0": {
		"cls": "*", 
		"name": "Decay", 
		"desc": "Damage over Time increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_venomist_4_0", 
		"icon_path": "icons/talent/decay", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_4_1": {
		"cls": "*", 
		"name": "Greater Venom", 
		"desc": "Poison Damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_venomist_4_1", 
		"icon_path": "icons/talent/venom", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"dmg_poison_bp", 
				"bp", 
				180, 
				180
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_trickster_venomist_4_2": {
		"cls": "*", 
		"name": "Rot", 
		"desc": "Damage vs Poisoned enemies increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_fx_st_trickster_venomist_4_2", 
		"icon_path": "icons/talent/rot", 
		"path": "trickster_venomist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"vs_poison_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"sp_trickster_venomist_0": {
		"cls": "*", 
		"name": "Venomweave Tunic", 
		"desc": "Your hits have a 20% chance to Poison. Your Poison stacks 4 higher and deals 30% more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/venomweave_tunic", 
		"path": "trickster_venomist", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "venomweave", 
		"mods": [], 
		"fx": [
			[
				"stmax", 
				"poison", 
				4
			], 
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
				"on": "hit", 
				"do": [
					[
						"st", 
						"poison", 
						1
					]
				], 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				2000, 
				0, 
				"%"
			], 
			"n": [
				40000, 
				0, 
				"n"
			], 
			"value": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_trickster_venomist_1": {
		"cls": "*", 
		"name": "Plaguebearer", 
		"desc": "Your hits have a 30% chance to Poison. A Poisoned enemy that dies leaves two stacks of Poison on every enemy within 4 m.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/plaguebearer", 
		"path": "trickster_venomist", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "plaguebearer", 
		"mods": [], 
		"fx": [], 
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
				"ch": "$chance"
			}, 
			{
				"on": "kill", 
				"do": [
					[
						"st_around", 
						"poison", 
						40, 
						2
					]
				], 
				"if": [
					"e:st:poison"
				]
			}
		], 
		"tok": {
			"chance": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_trickster_venomist_2": {
		"cls": "*", 
		"name": "Festering Girdle", 
		"desc": "Your damage over time is increased by 60%.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/festering_girdle", 
		"path": "trickster_venomist", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "festering_girdle", 
		"mods": [
			[
				"dot_bp", 
				"bp", 
				6000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_0_0": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_illusionist_0_0", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_0_1": {
		"cls": "*", 
		"name": "Greater Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_illusionist_0_1", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_0_2": {
		"cls": "*", 
		"name": "Fortune", 
		"desc": "Magic Find increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_illusionist_0_2", 
		"icon_path": "icons/talent/fortune", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"mf_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_1_0": {
		"cls": "*", 
		"name": "Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_illusionist_1_0", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_1_1": {
		"cls": "*", 
		"name": "Blight", 
		"desc": "You deal {value} more damage to Poisoned enemies.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_trickster_illusionist_1_1", 
		"icon_path": "icons/talent/blight", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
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
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_1_2": {
		"cls": "*", 
		"name": "Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_illusionist_1_2", 
		"icon_path": "icons/talent/arcana", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_2_0": {
		"cls": "*", 
		"name": "Fortune", 
		"desc": "Magic Find increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_illusionist_2_0", 
		"icon_path": "icons/talent/fortune", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"mf_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_2_1": {
		"cls": "*", 
		"name": "Greater Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_illusionist_2_1", 
		"icon_path": "icons/talent/arcana", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_2_2": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_illusionist_2_2", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_3_0": {
		"cls": "*", 
		"name": "Arcana", 
		"desc": "Art damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_illusionist_3_0", 
		"icon_path": "icons/talent/arcana", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"special_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_3_1": {
		"cls": "*", 
		"name": "Phantom", 
		"desc": "While Veiled you take {value} less damage.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_illusionist_3_1", 
		"icon_path": "icons/talent/phantom", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "trickster", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:buff:veil", 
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
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_3_2": {
		"cls": "*", 
		"name": "Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_illusionist_3_2", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_4_0": {
		"cls": "*", 
		"name": "Slipstep", 
		"desc": "Dodge Chance increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_trickster_illusionist_4_0", 
		"icon_path": "icons/talent/slipstep", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				20, 
				20
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				20, 
				20, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_4_1": {
		"cls": "*", 
		"name": "Greater Stoneskin", 
		"desc": "You take {value} less damage.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_trickster_illusionist_4_1", 
		"icon_path": "icons/talent/stoneskin", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": false, 
		"star": "trickster", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_trickster_illusionist_4_2": {
		"cls": "*", 
		"name": "Fortune", 
		"desc": "Magic Find increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_trickster_illusionist_4_2", 
		"icon_path": "icons/talent/fortune", 
		"path": "trickster_illusionist", 
		"key": "", 
		"minor": true, 
		"star": "trickster", 
		"mods": [
			[
				"mf_bp", 
				"bp", 
				150, 
				150
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"sp_trickster_illusionist_0": {
		"cls": "*", 
		"name": "Wind", 
		"desc": "+20% Dodge Chance. -15% Max HP.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/wind", 
		"path": "trickster_illusionist", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "leggings_of_the_wind", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				2000, 
				0
			], 
			[
				"hp_bp", 
				"bp", 
				-1500, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"dodge": [
				2000, 
				0, 
				"%"
			], 
			"hp": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"sp_trickster_illusionist_1": {
		"cls": "*", 
		"name": "Lucky Fool", 
		"desc": "+10% Dodge Chance. Whenever you dodge you heal 4% of Max HP.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/lucky_fool", 
		"path": "trickster_illusionist", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "lucky_fool", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				1000, 
				0
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				]
			}
		], 
		"tok": {
			"dodge": [
				1000, 
				0, 
				"%"
			], 
			"heal": [
				400, 
				0, 
				"%"
			]
		}
	}, 
	"sp_trickster_illusionist_2": {
		"cls": "*", 
		"name": "Dervish", 
		"desc": "+10% Dodge Chance. Dodging an attack grants 15% Attack Speed for 4 seconds, stacking up to 3 times.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/dervish", 
		"path": "trickster_illusionist", 
		"key": "", 
		"special": true, 
		"star": "trickster", 
		"kon": "dervish", 
		"mods": [
			[
				"dodge_bp", 
				"bp", 
				1000, 
				0
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"buff", 
						"kn_dervish", 
						1
					]
				]
			}
		], 
		"tok": {
			"dodge": [
				1000, 
				0, 
				"%"
			], 
			"value": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_0_0": {
		"cls": "*", 
		"name": "Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_0_0", 
		"icon_path": "icons/talent/spines", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_artificer_0_1": {
		"cls": "*", 
		"name": "Greater Brewing", 
		"desc": "Potions heal {value} more.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_0_1", 
		"icon_path": "icons/talent/brewing", 
		"path": "artificer", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"potion_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_artificer_0_2": {
		"cls": "*", 
		"name": "Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_0_2", 
		"icon_path": "icons/talent/breadth", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_artificer_1_0": {
		"cls": "*", 
		"name": "Command", 
		"desc": "Summon damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_1_0", 
		"icon_path": "icons/talent/command", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				140, 
				140, 
				"%"
			]
		}
	}, 
	"st_artificer_1_1": {
		"cls": "*", 
		"name": "Clockwork Companion", 
		"desc": "Your summons deal {value} more damage.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_1_1", 
		"icon_path": "icons/talent/clockwork_companion", 
		"path": "artificer", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_1_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_1_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_artificer_2_0": {
		"cls": "*", 
		"name": "Brewing", 
		"desc": "Potions heal {value} more.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_2_0", 
		"icon_path": "icons/talent/brewing", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"potion_bp", 
				"bp", 
				190, 
				190
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				190, 
				190, 
				"%"
			]
		}
	}, 
	"st_artificer_2_1": {
		"cls": "*", 
		"name": "Greater Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_2_1", 
		"icon_path": "icons/talent/breadth", 
		"path": "artificer", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_artificer_2_2": {
		"cls": "*", 
		"name": "Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_2_2", 
		"icon_path": "icons/talent/spines", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_artificer_3_0": {
		"cls": "*", 
		"name": "Embers", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_3_0", 
		"icon_path": "icons/talent/embers", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_artificer_3_1": {
		"cls": "*", 
		"name": "Spring-Loaded", 
		"desc": "Your summons attack {value} more often.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_artificer_3_1", 
		"icon_path": "icons/talent/spring_loaded", 
		"path": "artificer", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"sumspd", 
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
		}
	}, 
	"st_artificer_3_2": {
		"cls": "*", 
		"name": "Command", 
		"desc": "Summon damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_3_2", 
		"icon_path": "icons/talent/command", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				140, 
				140, 
				"%"
			]
		}
	}, 
	"st_artificer_4_0": {
		"cls": "*", 
		"name": "Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_4_0", 
		"icon_path": "icons/talent/breadth", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_artificer_4_1": {
		"cls": "*", 
		"name": "Greater Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_4_1", 
		"icon_path": "icons/talent/spines", 
		"path": "artificer", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				760, 
				760
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				760, 
				760, 
				"%"
			]
		}
	}, 
	"st_artificer_4_2": {
		"cls": "*", 
		"name": "Brewing", 
		"desc": "Potions heal {value} more.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_4_2", 
		"icon_path": "icons/talent/brewing", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"potion_bp", 
				"bp", 
				190, 
				190
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				190, 
				190, 
				"%"
			]
		}
	}, 
	"st_artificer_5_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_5_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_artificer_5_1": {
		"cls": "*", 
		"name": "Overclock", 
		"desc": "Drinking a potion grants Tailwind for 4 seconds: 25% Attack Speed.", 
		"max": 1, 
		"req": 15, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_5_1", 
		"icon_path": "icons/talent/overclock", 
		"path": "artificer", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "potion", 
				"do": [
					[
						"buff", 
						"tailwind", 
						1
					]
				]
			}
		], 
		"tok": {}
	}, 
	"st_artificer_5_2": {
		"cls": "*", 
		"name": "Embers", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 3, 
		"req": 15, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_5_2", 
		"icon_path": "icons/talent/embers", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_artificer_6_0": {
		"cls": "*", 
		"name": "Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_6_0", 
		"icon_path": "icons/talent/spines", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_artificer_6_1": {
		"cls": "*", 
		"name": "Greater Brewing", 
		"desc": "Potions heal {value} more.", 
		"max": 2, 
		"req": 18, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_6_1", 
		"icon_path": "icons/talent/brewing", 
		"path": "artificer", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"potion_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_artificer_6_2": {
		"cls": "*", 
		"name": "Breadth", 
		"desc": "Area damage increased by {value}.", 
		"max": 3, 
		"req": 18, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_6_2", 
		"icon_path": "icons/talent/breadth", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_artificer_7_0": {
		"cls": "*", 
		"name": "Command", 
		"desc": "Summon damage increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_7_0", 
		"icon_path": "icons/talent/command", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				140, 
				140, 
				"%"
			]
		}
	}, 
	"st_artificer_7_1": {
		"cls": "*", 
		"name": "Shrapnel", 
		"desc": "When a melee attack hits you, everything within 2.5 m takes {damage} weapon damage (at most once a second).", 
		"max": 1, 
		"req": 21, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_7_1", 
		"icon_path": "icons/talent/shrapnel", 
		"path": "artificer", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"near", 
						25
					]
				], 
				"if": [
					"melee"
				], 
				"icd": 10000
			}
		], 
		"tok": {
			"damage": [
				6000, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_7_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 21, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_7_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "artificer", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"sp_artificer_0": {
		"cls": "*", 
		"name": "Cinder Moth", 
		"desc": "Every 4 s in a fight you shed embers: 150% weapon damage as fire to every enemy within 4 m, and they are Burning.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/cinder_moth", 
		"path": "artificer", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "cinder_moth", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"near", 
						40
					], 
					[
						"st_near", 
						"burn", 
						40, 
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
				40000, 
				0, 
				"s"
			], 
			"damage": [
				15000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_artificer_1": {
		"cls": "*", 
		"name": "Alchemist", 
		"desc": "Drinking a potion grants 30% more damage and 20% Attack Speed for 8 seconds.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/alchemist", 
		"path": "artificer", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "alchemists_belt", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "potion", 
				"do": [
					[
						"buff", 
						"kn_tonic", 
						1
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
			"aspd": [
				2000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_artificer_2": {
		"cls": "*", 
		"name": "Command", 
		"desc": "Your pet's trick recharges 50% faster and its strikes deal 30% more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/command", 
		"path": "artificer", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "epaulets_of_command", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"kon_pack2"
			]
		], 
		"rules": [], 
		"tok": {
			"haste": [
				5000, 
				0, 
				"%"
			], 
			"damage": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_artificer_3": {
		"cls": "*", 
		"name": "Soulfurnace Plate", 
		"desc": "Enemies you kill explode: 100% weapon damage as fire to everything within 3 m.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/soulfurnace_plate", 
		"path": "artificer", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "soulfurnace", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"others", 
						30
					]
				]
			}
		], 
		"tok": {
			"damage": [
				10000, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_0_0": {
		"cls": "*", 
		"name": "Brewing", 
		"desc": "Potions heal {value} more.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_tinker_0_0", 
		"icon_path": "icons/talent/brewing", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"potion_bp", 
				"bp", 
				190, 
				190
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				190, 
				190, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_0_1": {
		"cls": "*", 
		"name": "Greater Mending", 
		"desc": "Healing you receive increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_tinker_0_1", 
		"icon_path": "icons/talent/mending", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"heal_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_0_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_tinker_0_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_1_0": {
		"cls": "*", 
		"name": "Mending", 
		"desc": "Healing you receive increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_tinker_1_0", 
		"icon_path": "icons/talent/mending", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"heal_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_1_1": {
		"cls": "*", 
		"name": "Incendiary", 
		"desc": "Your Area hits have a {chance} chance to set what they hit Burning.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_tinker_1_1", 
		"icon_path": "icons/talent/incendiary", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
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
					]
				], 
				"sel": "tag:aoe", 
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_1_2": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_tinker_1_2", 
		"icon_path": "icons/talent/flow", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_2_0": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_tinker_2_0", 
		"icon_path": "icons/talent/hardiness", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_2_1": {
		"cls": "*", 
		"name": "Greater Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_tinker_2_1", 
		"icon_path": "icons/talent/flow", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_2_2": {
		"cls": "*", 
		"name": "Brewing", 
		"desc": "Potions heal {value} more.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_tinker_2_2", 
		"icon_path": "icons/talent/brewing", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"potion_bp", 
				"bp", 
				190, 
				190
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				190, 
				190, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_3_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_tinker_3_0", 
		"icon_path": "icons/talent/flow", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_3_1": {
		"cls": "*", 
		"name": "Distillery", 
		"desc": "A kill has a {chance} chance to refill a potion charge.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_tinker_3_1", 
		"icon_path": "icons/talent/distillery", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
		"mods": [], 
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
				"ch": "$chance"
			}
		], 
		"tok": {
			"chance": [
				300, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_3_2": {
		"cls": "*", 
		"name": "Mending", 
		"desc": "Healing you receive increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_tinker_3_2", 
		"icon_path": "icons/talent/mending", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"heal_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_4_0": {
		"cls": "*", 
		"name": "Brewing", 
		"desc": "Potions heal {value} more.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_tinker_4_0", 
		"icon_path": "icons/talent/brewing", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"potion_bp", 
				"bp", 
				190, 
				190
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				190, 
				190, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_4_1": {
		"cls": "*", 
		"name": "Greater Mending", 
		"desc": "Healing you receive increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_tinker_4_1", 
		"icon_path": "icons/talent/mending", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"heal_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_artificer_tinker_4_2": {
		"cls": "*", 
		"name": "Hardiness", 
		"desc": "Max HP increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_tinker_4_2", 
		"icon_path": "icons/talent/hardiness", 
		"path": "artificer_tinker", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"sp_artificer_tinker_0": {
		"cls": "*", 
		"name": "Brewmaster's Bandolier", 
		"desc": "+3 Potion Charges. Potions heal 50% more.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/brewmaster_s_bandolier", 
		"path": "artificer_tinker", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "brewmaster", 
		"mods": [
			[
				"potions", 
				"int", 
				30000, 
				0
			], 
			[
				"potheal_bp", 
				"bp", 
				5000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"n": [
				30000, 
				0, 
				"n"
			], 
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_artificer_tinker_1": {
		"cls": "*", 
		"name": "Fresh Breath", 
		"desc": "Drinking a potion resets the cooldowns of all your abilities and refills your resource.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/fresh_breath", 
		"path": "artificer_tinker", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "second_wind", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "potion", 
				"do": [
					[
						"cd", 
						"all", 
						1200000
					], 
					[
						"mana_pct", 
						10000
					]
				]
			}
		], 
		"tok": {}
	}, 
	"sp_artificer_tinker_2": {
		"cls": "*", 
		"name": "Powderkeg Belt", 
		"desc": "Drinking a potion sets off a blast: 600% weapon damage as fire to every enemy within 5 m, and they are Stunned.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/powderkeg_belt", 
		"path": "artificer_tinker", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "powderkeg_belt", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "potion", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"near", 
						50
					], 
					[
						"st_near", 
						"stun", 
						50, 
						1
					]
				]
			}
		], 
		"tok": {
			"damage": [
				60000, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_0_0": {
		"cls": "*", 
		"name": "Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_siegewright_0_0", 
		"icon_path": "icons/talent/spines", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_0_1": {
		"cls": "*", 
		"name": "Greater Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_siegewright_0_1", 
		"icon_path": "icons/talent/bulwark", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_0_2": {
		"cls": "*", 
		"name": "Reach", 
		"desc": "Area skills reach {value} wider.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_siegewright_0_2", 
		"icon_path": "icons/talent/reach", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_1_0": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_siegewright_1_0", 
		"icon_path": "icons/talent/bulwark", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_1_1": {
		"cls": "*", 
		"name": "Reinforced Plating", 
		"desc": "{value} of your Armor is added to your Thorns.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_siegewright_1_1", 
		"icon_path": "icons/talent/reinforced_plating", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"conv", 
				"armor", 
				"thorns", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_1_2": {
		"cls": "*", 
		"name": "Embers", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_siegewright_1_2", 
		"icon_path": "icons/talent/embers", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_2_0": {
		"cls": "*", 
		"name": "Reach", 
		"desc": "Area skills reach {value} wider.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_siegewright_2_0", 
		"icon_path": "icons/talent/reach", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_2_1": {
		"cls": "*", 
		"name": "Greater Embers", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_siegewright_2_1", 
		"icon_path": "icons/talent/embers", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				180, 
				180
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				180, 
				180, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_2_2": {
		"cls": "*", 
		"name": "Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_siegewright_2_2", 
		"icon_path": "icons/talent/spines", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_3_0": {
		"cls": "*", 
		"name": "Embers", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_siegewright_3_0", 
		"icon_path": "icons/talent/embers", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				90, 
				90
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				90, 
				90, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_3_1": {
		"cls": "*", 
		"name": "Steam Vent", 
		"desc": "In a fight, everything within 3 m takes {damage} weapon damage as Fire every second.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_siegewright_3_1", 
		"icon_path": "icons/talent/steam_vent", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"near", 
						30
					]
				], 
				"if": [
					"fight"
				]
			}
		], 
		"tok": {
			"damage": [
				2500, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_3_2": {
		"cls": "*", 
		"name": "Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_siegewright_3_2", 
		"icon_path": "icons/talent/bulwark", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				110, 
				110
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				110, 
				110, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_4_0": {
		"cls": "*", 
		"name": "Spines", 
		"desc": "Thorns damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_siegewright_4_0", 
		"icon_path": "icons/talent/spines", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				380, 
				380
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				380, 
				380, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_4_1": {
		"cls": "*", 
		"name": "Greater Bulwark", 
		"desc": "Armor increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_fx_st_artificer_siegewright_4_1", 
		"icon_path": "icons/talent/bulwark", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				220, 
				220
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				220, 
				220, 
				"%"
			]
		}
	}, 
	"st_artificer_siegewright_4_2": {
		"cls": "*", 
		"name": "Reach", 
		"desc": "Area skills reach {value} wider.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_siegewright_4_2", 
		"icon_path": "icons/talent/reach", 
		"path": "artificer_siegewright", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:aoe", 
				"splash", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				150, 
				150, 
				"%"
			]
		}
	}, 
	"sp_artificer_siegewright_0": {
		"cls": "*", 
		"name": "Thornmail Collar", 
		"desc": "+50% Thorns damage. Your Thorns also strike every other enemy within 3 m of the attacker.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/thornmail_collar", 
		"path": "artificer_siegewright", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "thornmail_collar", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				5000, 
				0
			]
		], 
		"fx": [
			[
				"key", 
				"thorn_splash"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}
	}, 
	"sp_artificer_siegewright_1": {
		"cls": "*", 
		"name": "Bladed Tassets", 
		"desc": "Every 2 s in a fight your Thorns strike every enemy within 4 m.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/bladed_tassets", 
		"path": "artificer_siegewright", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "bladed_tassets", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"dmg_stat", 
						"thorns", 
						10000, 
						"physical", 
						"near", 
						40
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
				20000, 
				0, 
				"s"
			]
		}
	}, 
	"sp_artificer_siegewright_2": {
		"cls": "*", 
		"name": "Deep", 
		"desc": "All damage you take is thrown back at the attacker as arcane damage, and you take 10% less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/deep", 
		"path": "artificer_siegewright", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "mirror_of_the_deep", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				1000, 
				0
			]
		], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"reflect", 
						10000, 
						"arcane"
					]
				]
			}
		], 
		"tok": {
			"dr": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_0_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_clockmaster_0_0", 
		"icon_path": "icons/talent/flow", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_0_1": {
		"cls": "*", 
		"name": "Greater Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 2, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_clockmaster_0_1", 
		"icon_path": "icons/talent/tempo", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_0_2": {
		"cls": "*", 
		"name": "Command", 
		"desc": "Summon damage increased by {value}.", 
		"max": 3, 
		"req": 0, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_clockmaster_0_2", 
		"icon_path": "icons/talent/command", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				140, 
				140, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_1_0": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 230, 
		"icon": "T_fx_st_artificer_clockmaster_1_0", 
		"icon_path": "icons/talent/tempo", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_1_1": {
		"cls": "*", 
		"name": "Lasting Engines", 
		"desc": "Your summons last {value} longer.", 
		"max": 1, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_clockmaster_1_1", 
		"icon_path": "icons/talent/lasting_engines", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"sumdur", 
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
		}
	}, 
	"st_artificer_clockmaster_1_2": {
		"cls": "*", 
		"name": "Stride", 
		"desc": "Movement Speed increased by {value}.", 
		"max": 3, 
		"req": 3, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_clockmaster_1_2", 
		"icon_path": "icons/talent/stride", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_2_0": {
		"cls": "*", 
		"name": "Command", 
		"desc": "Summon damage increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_clockmaster_2_0", 
		"icon_path": "icons/talent/command", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				140, 
				140, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_2_1": {
		"cls": "*", 
		"name": "Greater Stride", 
		"desc": "Movement Speed increased by {value}.", 
		"max": 2, 
		"req": 6, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_clockmaster_2_1", 
		"icon_path": "icons/talent/stride", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				160, 
				160
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				160, 
				160, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_2_2": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 6, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_clockmaster_2_2", 
		"icon_path": "icons/talent/flow", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_3_0": {
		"cls": "*", 
		"name": "Stride", 
		"desc": "Movement Speed increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_clockmaster_3_0", 
		"icon_path": "icons/talent/stride", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"move_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_3_1": {
		"cls": "*", 
		"name": "Blast Furnace", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 1, 
		"req": 9, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_clockmaster_3_1", 
		"icon_path": "icons/talent/blast_furnace", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": false, 
		"notable": true, 
		"star": "artificer", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				1000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				0, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_3_2": {
		"cls": "*", 
		"name": "Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 3, 
		"req": 9, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_clockmaster_3_2", 
		"icon_path": "icons/talent/tempo", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_4_0": {
		"cls": "*", 
		"name": "Flow", 
		"desc": "Cooldown Reduction increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 230, 
		"icon": "T_st_artificer_clockmaster_4_0", 
		"icon_path": "icons/talent/flow", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				40, 
				40
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				40, 
				40, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_4_1": {
		"cls": "*", 
		"name": "Greater Tempo", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 2, 
		"req": 12, 
		"cap": "", 
		"x": 500, 
		"icon": "T_st_artificer_clockmaster_4_1", 
		"icon_path": "icons/talent/tempo", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": false, 
		"star": "artificer", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				80, 
				80
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				80, 
				80, 
				"%"
			]
		}
	}, 
	"st_artificer_clockmaster_4_2": {
		"cls": "*", 
		"name": "Command", 
		"desc": "Summon damage increased by {value}.", 
		"max": 3, 
		"req": 12, 
		"cap": "", 
		"x": 770, 
		"icon": "T_st_artificer_clockmaster_4_2", 
		"icon_path": "icons/talent/command", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"minor": true, 
		"star": "artificer", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"tag:summon", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				140, 
				140, 
				"%"
			]
		}
	}, 
	"sp_artificer_clockmaster_0": {
		"cls": "*", 
		"name": "Hourglass Buckle", 
		"desc": "Every kill takes 0.6 s off the cooldowns of your Arts.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/hourglass_buckle", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "hourglass_buckle", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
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
				6000, 
				0, 
				"s"
			]
		}
	}, 
	"sp_artificer_clockmaster_1": {
		"cls": "*", 
		"name": "Juggler's Handguards", 
		"desc": "Every third Strike you use is cast a second time.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/juggler_s_handguards", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "jugglers_handguards", 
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
		"tok": {}
	}, 
	"sp_artificer_clockmaster_2": {
		"cls": "*", 
		"name": "Quicksilver Treads", 
		"desc": "+20% Cooldown Reduction and +30% Movement Speed. -30% Armor.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "", 
		"icon_path": "icons/talent/quicksilver_treads", 
		"path": "artificer_clockmaster", 
		"key": "", 
		"special": true, 
		"star": "artificer", 
		"kon": "quicksilver_treads", 
		"mods": [
			[
				"cdr_bp", 
				"bp", 
				2000, 
				0
			], 
			[
				"move_bp", 
				"bp", 
				3000, 
				0
			], 
			[
				"armor_bp", 
				"bp", 
				-3000, 
				0
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"cdr": [
				2000, 
				0, 
				"%"
			], 
			"move": [
				3000, 
				0, 
				"%"
			], 
			"less": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"wt_hide": {
		"cls": "doomcaller", 
		"name": "Ashen Hide", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 290, 
		"icon": "T_wb_t_hide", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"wt_drill": {
		"cls": "doomcaller", 
		"name": "Mace Drill", 
		"desc": "Your Strikes deal {value} more damage.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 500, 
		"icon": "T_wb_t_drill", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"wt_ember": {
		"cls": "doomcaller", 
		"name": "Dark Fire", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 710, 
		"icon": "T_wb_t_ember", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"wt_hunger": {
		"cls": "doomcaller", 
		"name": "Devout Hunger", 
		"desc": "Your Strikes build {value} more Mana.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 920, 
		"icon": "T_wb_t_hunger", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:basic", 
				"gain", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				10000, 
				10000, 
				"n"
			]
		}
	}, 
	"wt_kindling": {
		"cls": "doomcaller", 
		"name": "Kindling", 
		"desc": "Your auras deal {value} more damage.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 290, 
		"icon": "T_wb_t_kindling", 
		"path": "Wrath", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"aura_ember", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"aura_torment", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"aura_dread", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"wt_hard": {
		"cls": "doomcaller", 
		"name": "Iron Vows", 
		"desc": "While an aura holds, Armor is increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 500, 
		"icon": "T_wb_t_hard", 
		"path": "Bulwark", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:aura:any", 
				[
					[
						"armor_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"wt_hot": {
		"cls": "doomcaller", 
		"name": "Fervent Blood", 
		"desc": "While an aura holds, Attack Speed is increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 710, 
		"icon": "T_wb_t_hot", 
		"path": "Penance", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:aura:any", 
				[
					[
						"aspd_bp", 
						"$value"
					]
				]
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"wt_coal": {
		"cls": "doomcaller", 
		"name": "Banked Coals", 
		"desc": "Burning is {value} stronger.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 290, 
		"icon": "T_wb_t_coal", 
		"path": "Wrath", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"burn", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"wt_spike": {
		"cls": "doomcaller", 
		"name": "Spiked Vestments", 
		"desc": "Thorns deal {value} more damage.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 500, 
		"icon": "T_wb_t_spike", 
		"path": "Bulwark", 
		"key": "", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				800, 
				800
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				800, 
				"%"
			]
		}
	}, 
	"wt_shift": {
		"cls": "doomcaller", 
		"name": "Quick Litany", 
		"desc": "Your auras hand over {value} sooner.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 710, 
		"icon": "T_wb_t_shift", 
		"path": "Penance", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"wb_shift"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"wt_smoulder": {
		"cls": "doomcaller", 
		"name": "Smoulder", 
		"desc": "Burning enemies take {value} more damage from your hits.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 290, 
		"icon": "T_wb_t_smoulder", 
		"path": "Wrath", 
		"key": "", 
		"mods": [], 
		"fx": [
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
		}
	}, 
	"wt_unyield": {
		"cls": "doomcaller", 
		"name": "Unyielding", 
		"desc": "At 5 Zeal you take {value} less damage.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 500, 
		"icon": "T_wb_t_unyield", 
		"path": "Bulwark", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:glow:5", 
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
		}
	}, 
	"wt_twin": {
		"cls": "doomcaller", 
		"name": "Lingering Zeal", 
		"desc": "Switching auras keeps up to 2 Zeal.", 
		"max": 1, 
		"req": 15, 
		"cap": "c1", 
		"x": 710, 
		"icon": "T_wb_t_twin", 
		"path": "Penance", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"wb_keep"
			]
		], 
		"rules": [], 
		"tok": {}
	}, 
	"wt_core": {
		"cls": "doomcaller", 
		"name": "Searing Core", 
		"desc": "Your Powers deal {value} more damage.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 290, 
		"icon": "T_wb_t_core", 
		"path": "Wrath", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:strong", 
				"dmg", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"wt_iron": {
		"cls": "doomcaller", 
		"name": "Iron Hide", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 500, 
		"icon": "T_wb_t_iron", 
		"path": "Bulwark", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"wt_rush": {
		"cls": "doomcaller", 
		"name": "Bloodletting", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 710, 
		"icon": "T_wb_t_rush", 
		"path": "Penance", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"wt_furnace": {
		"cls": "doomcaller", 
		"name": "Furnace", 
		"desc": "Your auras deal {value} more damage, and their releases are {value} stronger.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 290, 
		"icon": "T_wb_t_furnace", 
		"path": "Wrath", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"aura_ember", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"aura_torment", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"aura_dread", 
				"$value", 
				0, 
				0
			], 
			[
				"key", 
				"wb_furnace"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}
	}, 
	"wt_roar": {
		"cls": "doomcaller", 
		"name": "Tolling Guard", 
		"desc": "Doom Toll also grants a barrier of {shield} of Max HP.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 500, 
		"icon": "T_wb_t_roar", 
		"path": "Bulwark", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"wb_roarguard"
					]
				], 
				"sel": "ab:wb_roar"
			}
		], 
		"tok": {
			"shield": [
				1200, 
				0, 
				"%"
			]
		}
	}, 
	"wt_frenzy": {
		"cls": "doomcaller", 
		"name": "Fervor", 
		"desc": "Switching auras grants {value} Attack Speed for {duration}.", 
		"max": 1, 
		"req": 30, 
		"cap": "c2", 
		"x": 710, 
		"icon": "T_wb_t_frenzy", 
		"path": "Penance", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "aswitch", 
				"do": [
					[
						"buff", 
						"wb_frenzy"
					]
				]
			}
		], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}
	}, 
	"wt_storm": {
		"cls": "doomcaller", 
		"name": "Ash Storm", 
		"desc": "Ashfall lasts {value} longer.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 290, 
		"icon": "T_wb_t_storm", 
		"path": "Wrath", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:wb_ash", 
				"zonedur", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"wt_plate": {
		"cls": "doomcaller", 
		"name": "Grave Plate", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 500, 
		"icon": "T_wb_t_plate", 
		"path": "Bulwark", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"wt_fang": {
		"cls": "doomcaller", 
		"name": "Leeching Rite", 
		"desc": "Healing you receive is increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 710, 
		"icon": "T_wb_t_fang", 
		"path": "Penance", 
		"key": "", 
		"mods": [
			[
				"heal_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"wt_cinders": {
		"cls": "doomcaller", 
		"name": "Heart of Cinders", 
		"desc": "With 5 Zeal, every second all enemies within 2.5 m start Burning.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 290, 
		"icon": "T_wb_t_cinders", 
		"path": "Wrath", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"st_near", 
						"burn", 
						25, 
						1
					]
				], 
				"if": [
					"fight", 
					"h:aura:any", 
					"h:glow:5"
				]
			}
		], 
		"tok": {}
	}, 
	"wt_fortress": {
		"cls": "doomcaller", 
		"name": "Living Fortress", 
		"desc": "At 5 Zeal your Armor is increased by {value}.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 500, 
		"icon": "T_wb_t_fortress", 
		"path": "Bulwark", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:glow:5", 
				[
					[
						"armor_bp", 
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
		}
	}, 
	"wt_endless": {
		"cls": "doomcaller", 
		"name": "Endless Hunger", 
		"desc": "Switching auras heals you for {heal} of Max HP.", 
		"max": 1, 
		"req": 50, 
		"cap": "c3", 
		"x": 710, 
		"icon": "T_wb_t_endless", 
		"path": "Penance", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "aswitch", 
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
				300, 
				0, 
				"%"
			]
		}
	}, 
	"wt_dfire": {
		"cls": "doomcaller", 
		"name": "Doomfire", 
		"desc": "Judgment burns {value} hotter.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 290, 
		"icon": "T_wb_t_dfire", 
		"path": "Wrath", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"dragonform", 
				"$value", 
				0, 
				0
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				1500, 
				"%"
			]
		}
	}, 
	"wt_deep": {
		"cls": "doomcaller", 
		"name": "Deep Ward", 
		"desc": "Ward of Ash's barrier is {value} stronger.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 500, 
		"icon": "T_wb_t_deep", 
		"path": "Bulwark", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:wb_ward", 
				"buffpot", 
				"$value"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				1500, 
				"%"
			]
		}
	}, 
	"wt_tide": {
		"cls": "doomcaller", 
		"name": "Crimson Tide", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 3, 
		"req": 58, 
		"cap": "", 
		"x": 710, 
		"icon": "T_wb_t_tide", 
		"path": "Penance", 
		"key": "", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"wt_inferno": {
		"cls": "doomcaller", 
		"name": "Inferno Heart", 
		"desc": "Judgment lasts {value} longer.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 290, 
		"icon": "T_wb_t_inferno", 
		"path": "Wrath", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:wb_form", 
				"buffdur", 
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
		}
	}, 
	"wt_bastion": {
		"cls": "doomcaller", 
		"name": "Verdict Bastion", 
		"desc": "Judgment also grants a barrier of {shield} of Max HP.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 500, 
		"icon": "T_wb_t_bastion", 
		"path": "Bulwark", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"wb_formguard"
					]
				], 
				"sel": "ab:wb_form"
			}
		], 
		"tok": {
			"shield": [
				1500, 
				0, 
				"%"
			]
		}
	}, 
	"wt_sovereign": {
		"cls": "doomcaller", 
		"name": "Blood Sovereign", 
		"desc": "In Judgment you heal {heal} of Max HP every second.", 
		"max": 1, 
		"req": 64, 
		"cap": "c4", 
		"x": 710, 
		"icon": "T_wb_t_sovereign", 
		"path": "Penance", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"heal", 
						"$heal"
					]
				], 
				"if": [
					"h:buff:dragonform"
				]
			}
		], 
		"tok": {
			"heal": [
				100, 
				0, 
				"%"
			]
		}
	}, 
	"wbb_might": {
		"cls": "doomcaller", 
		"name": "Grim Strength", 
		"desc": "Strength increased by {value}.", 
		"max": 5, 
		"req": 0, 
		"cap": "", 
		"x": 80, 
		"icon": "T_wb_b_might", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"main", 
				"int", 
				60000, 
				60000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				60000, 
				60000, 
				"n"
			]
		}
	}, 
	"wbb_scale": {
		"cls": "doomcaller", 
		"name": "Ember Vestments", 
		"desc": "{value} of your Armor is added to your Thorns.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 80, 
		"icon": "T_wb_b_scale", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_thorns_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"wbb_eye": {
		"cls": "doomcaller", 
		"name": "Judge's Eye", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 5, 
		"req": 3, 
		"cap": "", 
		"x": 920, 
		"icon": "T_wb_b_eye", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"wbb_ward": {
		"cls": "doomcaller", 
		"name": "Ashen Ward", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 80, 
		"icon": "T_wb_b_ward", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				600, 
				600
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				600, 
				600, 
				"%"
			]
		}
	}, 
	"wbb_weight": {
		"cls": "doomcaller", 
		"name": "Falling Weight", 
		"desc": "Critical Hit Damage increased by {value}.", 
		"max": 5, 
		"req": 8, 
		"cap": "", 
		"x": 920, 
		"icon": "T_wb_b_weight", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"critdmg_bp", 
				"bp", 
				500, 
				500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				500, 
				500, 
				"%"
			]
		}
	}, 
	"wbb_burn": {
		"cls": "doomcaller", 
		"name": "Smoldering Skin", 
		"desc": "Your Thorns deal {value} more damage.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 80, 
		"icon": "T_wb_b_burn", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				1000, 
				1000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1000, 
				1000, 
				"%"
			]
		}
	}, 
	"wbb_beat": {
		"cls": "doomcaller", 
		"name": "Toll Rhythm", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 5, 
		"req": 22, 
		"cap": "", 
		"x": 920, 
		"icon": "T_wb_b_beat", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				200, 
				200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				200, 
				"%"
			]
		}
	}, 
	"wbb_old": {
		"cls": "doomcaller", 
		"name": "Old Grudge", 
		"desc": "You take {value} less damage.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 80, 
		"icon": "T_wb_b_old", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dr_bp", 
				"bp", 
				100, 
				100
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				100, 
				100, 
				"%"
			]
		}
	}, 
	"wbb_sinew": {
		"cls": "doomcaller", 
		"name": "Iron Sinew", 
		"desc": "Strength increased by {value}.", 
		"max": 5, 
		"req": 40, 
		"cap": "", 
		"x": 920, 
		"icon": "T_wb_b_sinew", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"primary_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"wbb_heart": {
		"cls": "doomcaller", 
		"name": "Grave Heart", 
		"desc": "Max HP increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 80, 
		"icon": "T_wb_b_heart", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				300, 
				300
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				300, 
				300, 
				"%"
			]
		}
	}, 
	"wbb_edge": {
		"cls": "doomcaller", 
		"name": "Molten Head", 
		"desc": "Physical Damage increased by {value}.", 
		"max": 5, 
		"req": 58, 
		"cap": "", 
		"x": 920, 
		"icon": "T_wb_b_edge", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				400, 
				400
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				400, 
				400, 
				"%"
			]
		}
	}, 
	"as_emberlord_0": {
		"cls": "doomcaller", 
		"name": "Retribution", 
		"desc": "Whoever attacks you takes an extra pulse of your active aura (at most twice a second). Works with Wrath, Torment and Dread.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_emberlord_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hurt", 
				"do": [
					[
						"aura_retort"
					]
				], 
				"if": [
					"h:aura:any"
				], 
				"icd": 5000
			}
		], 
		"tok": {}, 
		"asc": "emberlord", 
		"row": 0, 
		"col": 0
	}, 
	"as_emberlord_1": {
		"cls": "doomcaller", 
		"name": "Kindled Blood", 
		"desc": "Fire Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_emberlord_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_fire_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "emberlord", 
		"row": 1, 
		"col": 0
	}, 
	"as_emberlord_2": {
		"cls": "doomcaller", 
		"name": "Searing Brand", 
		"desc": "Burning is {value} stronger.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_emberlord_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"burn", 
				"$value", 
				0, 
				0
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
		"asc": "emberlord", 
		"row": 1, 
		"col": 1
	}, 
	"as_emberlord_3": {
		"cls": "doomcaller", 
		"name": "Cinder Kill", 
		"desc": "When a Burning enemy dies, everything within 3 m catches fire.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_emberlord_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"st_around", 
						"burn", 
						30, 
						1
					]
				], 
				"if": [
					"e:st:burn"
				]
			}
		], 
		"tok": {}, 
		"asc": "emberlord", 
		"row": 2, 
		"col": 0
	}, 
	"as_emberlord_4": {
		"cls": "doomcaller", 
		"name": "Cruel Auras", 
		"desc": "Your auras deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_emberlord_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"pot", 
				"aura_ember", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"aura_torment", 
				"$value", 
				0, 
				0
			], 
			[
				"pot", 
				"aura_dread", 
				"$value", 
				0, 
				0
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
		"asc": "emberlord", 
		"row": 2, 
		"col": 1
	}, 
	"as_emberlord_5": {
		"cls": "doomcaller", 
		"name": "Burning Zeal", 
		"desc": "Zeal builds twice as fast.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_emberlord_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"wb_fastglow"
			]
		], 
		"rules": [], 
		"tok": {}, 
		"asc": "emberlord", 
		"row": 3, 
		"col": 0
	}, 
	"as_emberlord_6": {
		"cls": "doomcaller", 
		"name": "Wrath Release", 
		"desc": "Aura releases that deal damage hit {value} harder.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_emberlord_6", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"wb_emberrel"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "emberlord", 
		"row": 3, 
		"col": 1
	}, 
	"as_emberlord_7": {
		"cls": "doomcaller", 
		"name": "Twin Flames", 
		"desc": "Physical and Fire Damage increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_emberlord_7", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"dmg_physical_bp", 
				"bp", 
				1500, 
				1500
			], 
			[
				"dmg_fire_bp", 
				"bp", 
				1500, 
				1500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "emberlord", 
		"row": 4, 
		"col": 0
	}, 
	"as_emberlord_8": {
		"cls": "doomcaller", 
		"name": "Lord of Wrath", 
		"desc": "While an aura holds, every fifth second an eruption deals {damage} weapon damage as fire within 4 m.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_emberlord_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "sec", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"fire", 
						"near", 
						40
					]
				], 
				"if": [
					"fight", 
					"h:aura:any"
				], 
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
		"asc": "emberlord", 
		"row": 4, 
		"col": 1
	}, 
	"as_scaleguard_0": {
		"cls": "doomcaller", 
		"name": "Iron Plating", 
		"desc": "Armor increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_scaleguard_0", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"armor_bp", 
				"bp", 
				2500, 
				2500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				2500, 
				0, 
				"%"
			]
		}, 
		"asc": "scaleguard", 
		"row": 0, 
		"col": 0
	}, 
	"as_scaleguard_1": {
		"cls": "doomcaller", 
		"name": "Lone Vigil", 
		"desc": "With only one aura equipped, you take {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_scaleguard_1", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:auras:1", 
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
				1000, 
				0, 
				"%"
			]
		}, 
		"asc": "scaleguard", 
		"row": 1, 
		"col": 0
	}, 
	"as_scaleguard_2": {
		"cls": "doomcaller", 
		"name": "Thick Blood", 
		"desc": "Max HP increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_scaleguard_2", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"hp_bp", 
				"bp", 
				1500, 
				1500
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1500, 
				0, 
				"%"
			]
		}, 
		"asc": "scaleguard", 
		"row": 1, 
		"col": 1
	}, 
	"as_scaleguard_3": {
		"cls": "doomcaller", 
		"name": "Shed Ward", 
		"desc": "Every aura release leaves a barrier of {value} of Max HP per Zeal (Bulwark's barrier gets 50% stronger instead).", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_scaleguard_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"wb_shed"
			]
		], 
		"rules": [], 
		"tok": {
			"value": [
				200, 
				0, 
				"%"
			]
		}, 
		"asc": "scaleguard", 
		"row": 2, 
		"col": 0
	}, 
	"as_scaleguard_4": {
		"cls": "doomcaller", 
		"name": "Ashen Mail", 
		"desc": "Magic Resist increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_scaleguard_4", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"mres_bp", 
				"bp", 
				3000, 
				3000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				3000, 
				0, 
				"%"
			]
		}, 
		"asc": "scaleguard", 
		"row": 2, 
		"col": 1
	}, 
	"as_scaleguard_5": {
		"cls": "doomcaller", 
		"name": "Unbowed", 
		"desc": "While a barrier protects you, you take {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_scaleguard_5", 
		"path": "", 
		"key": "", 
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
				800, 
				0, 
				"%"
			]
		}, 
		"asc": "scaleguard", 
		"row": 3, 
		"col": 0
	}, 
	"as_scaleguard_6": {
		"cls": "doomcaller", 
		"name": "Barbed Presence", 
		"desc": "Your Thorns deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_scaleguard_6", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"thorns_bp", 
				"bp", 
				5000, 
				5000
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				5000, 
				0, 
				"%"
			]
		}, 
		"asc": "scaleguard", 
		"row": 3, 
		"col": 1
	}, 
	"as_scaleguard_7": {
		"cls": "doomcaller", 
		"name": "Steadfast", 
		"desc": "At 5 Zeal you take {value} less damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_scaleguard_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"cstat", 
				"h:glow:5", 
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
				1000, 
				0, 
				"%"
			]
		}, 
		"asc": "scaleguard", 
		"row": 4, 
		"col": 0
	}, 
	"as_scaleguard_8": {
		"cls": "doomcaller", 
		"name": "Ash Wall", 
		"desc": "Ward of Ash recharges {value} faster and its barrier is {value} stronger.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_scaleguard_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"ab:wb_ward", 
				"cd", 
				"$value"
			], 
			[
				"amod", 
				"ab:wb_ward", 
				"buffpot", 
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
		"asc": "scaleguard", 
		"row": 4, 
		"col": 1
	}, 
	"as_bloodwyrm_0": {
		"cls": "doomcaller", 
		"name": "Restless Blood", 
		"desc": "Your auras hand over {value} sooner.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodwyrm_0", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"wb_shift2"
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
		"asc": "bloodwyrm", 
		"row": 0, 
		"col": 0
	}, 
	"as_bloodwyrm_1": {
		"cls": "doomcaller", 
		"name": "Racing Pulse", 
		"desc": "Attack Speed increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodwyrm_1", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"aspd_bp", 
				"bp", 
				1200, 
				1200
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				1200, 
				0, 
				"%"
			]
		}, 
		"asc": "bloodwyrm", 
		"row": 1, 
		"col": 0
	}, 
	"as_bloodwyrm_2": {
		"cls": "doomcaller", 
		"name": "Violent Release", 
		"desc": "Aura releases are {value} stronger.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodwyrm_2", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"wb_violent"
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
		"asc": "bloodwyrm", 
		"row": 1, 
		"col": 1
	}, 
	"as_bloodwyrm_3": {
		"cls": "doomcaller", 
		"name": "Fresh Zeal", 
		"desc": "A new aura starts with 1 Zeal.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodwyrm_3", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"key", 
				"wb_fresh"
			]
		], 
		"rules": [], 
		"tok": {}, 
		"asc": "bloodwyrm", 
		"row": 2, 
		"col": 0
	}, 
	"as_bloodwyrm_4": {
		"cls": "doomcaller", 
		"name": "Bloodletting", 
		"desc": "Your hits heal you for {value} of the damage. At most 1000 Life per hit.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodwyrm_4", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"heal_dmg", 
						"$value", 
						1000
					]
				], 
				"if": [
					"main"
				]
			}
		], 
		"tok": {
			"value": [
				150, 
				0, 
				"%"
			]
		}, 
		"asc": "bloodwyrm", 
		"row": 2, 
		"col": 1
	}, 
	"as_bloodwyrm_5": {
		"cls": "doomcaller", 
		"name": "Surge", 
		"desc": "Switching auras grants {mana} Mana.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodwyrm_5", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "aswitch", 
				"do": [
					[
						"mana", 
						"$mana"
					]
				]
			}
		], 
		"tok": {
			"mana": [
				150000, 
				0, 
				"n"
			]
		}, 
		"asc": "bloodwyrm", 
		"row": 3, 
		"col": 0
	}, 
	"as_bloodwyrm_6": {
		"cls": "doomcaller", 
		"name": "Crimson Edge", 
		"desc": "Critical Hit Chance increased by {value}.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodwyrm_6", 
		"path": "", 
		"key": "", 
		"mods": [
			[
				"crit_bp", 
				"bp", 
				800, 
				800
			]
		], 
		"fx": [], 
		"rules": [], 
		"tok": {
			"value": [
				800, 
				0, 
				"%"
			]
		}, 
		"asc": "bloodwyrm", 
		"row": 3, 
		"col": 1
	}, 
	"as_bloodwyrm_7": {
		"cls": "doomcaller", 
		"name": "Bloodlust", 
		"desc": "Your Powers deal {value} more damage.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodwyrm_7", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [
			[
				"amod", 
				"kind:strong", 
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
		"asc": "bloodwyrm", 
		"row": 4, 
		"col": 0
	}, 
	"as_bloodwyrm_8": {
		"cls": "doomcaller", 
		"name": "Litany Cycle", 
		"desc": "Every aura switch takes {seconds} off Judgment's cooldown.", 
		"max": 1, 
		"req": 0, 
		"cap": "", 
		"x": 0, 
		"icon": "T_as_bloodwyrm_8", 
		"path": "", 
		"key": "", 
		"mods": [], 
		"fx": [], 
		"rules": [
			{
				"on": "aswitch", 
				"do": [
					[
						"cd", 
						"ab:wb_form", 
						"$seconds"
					]
				]
			}
		], 
		"tok": {
			"seconds": [
				30000, 
				0, 
				"s"
			]
		}, 
		"asc": "bloodwyrm", 
		"row": 4, 
		"col": 1
	}
}

const CLASS_TALENTS: = {
	"knight": [
		"kt_body", 
		"kt_drill", 
		"kt_hide", 
		"kt_hunger", 
		"kt_fast", 
		"kt_rally", 
		"kt_bloodied", 
		"kt_shield", 
		"kt_cleaver", 
		"kt_stoked", 
		"kt_unbroken", 
		"kt_call", 
		"kt_rhythm", 
		"kt_retaliate", 
		"kt_wounds", 
		"kt_furnace", 
		"kt_fortress", 
		"kt_chain", 
		"kt_momentum", 
		"kt_will", 
		"kt_crowd", 
		"kt_overheat", 
		"kt_eternal", 
		"kt_conquest", 
		"kt_inferno", 
		"kt_wall", 
		"kt_rallycry", 
		"kt_thirst", 
		"kt_bastion", 
		"kt_command", 
		"kt_pyre", 
		"kb_might", 
		"kb_bramble", 
		"kb_whet", 
		"kb_runed", 
		"kb_cleave", 
		"kb_barbs", 
		"kb_tempo", 
		"kb_scarred", 
		"kb_titan", 
		"kb_iron", 
		"kb_edge"
	], 
	"ranger": [
		"rt_eye", 
		"rt_fletch", 
		"rt_feet", 
		"rt_quiver", 
		"rt_prey", 
		"rt_barbs", 
		"rt_falconry", 
		"rt_draw", 
		"rt_trip", 
		"rt_fleet", 
		"rt_opening", 
		"rt_bloom", 
		"rt_wingmate", 
		"rt_hollow", 
		"rt_caltrops", 
		"rt_run", 
		"rt_double", 
		"rt_chain", 
		"rt_pack", 
		"rt_confirm", 
		"rt_neuro", 
		"rt_updraft", 
		"rt_oneshot", 
		"rt_plague", 
		"rt_apex", 
		"rt_steady", 
		"rt_barbsnare", 
		"rt_fury", 
		"rt_head", 
		"rt_mines", 
		"rt_wing", 
		"rb_steady", 
		"rb_padded", 
		"rb_string", 
		"rb_rations", 
		"rb_cruel", 
		"rb_woodcraft", 
		"rb_bodkin", 
		"rb_weathered", 
		"rb_poise", 
		"rb_hardy", 
		"rb_craft"
	], 
	"mage": [
		"mt_attune", 
		"mt_reserve", 
		"mt_focus", 
		"mt_warding", 
		"mt_tinder", 
		"mt_biting", 
		"mt_conductor", 
		"mt_wildfire", 
		"mt_frostbite", 
		"mt_charge", 
		"mt_pyroclasm", 
		"mt_deepfreeze", 
		"mt_overcharge", 
		"mt_veil", 
		"mt_icearmor", 
		"mt_field", 
		"mt_twin", 
		"mt_zero", 
		"mt_eye", 
		"mt_fuel", 
		"mt_pace", 
		"mt_surge", 
		"mt_chain", 
		"mt_shatter", 
		"mt_tempest", 
		"mt_kindled", 
		"mt_permafrost", 
		"mt_overload", 
		"mt_phoenix", 
		"mt_prison", 
		"mt_lord", 
		"mb_bright", 
		"mb_wards", 
		"mb_lucid", 
		"mb_glyphs", 
		"mb_insight", 
		"mb_stream", 
		"mb_incant", 
		"mb_shell", 
		"mb_vast", 
		"mb_aegis", 
		"mb_focus"
	], 
	"assassin": [
		"at_lethal", 
		"at_swift", 
		"at_elusive", 
		"at_skin", 
		"at_honed", 
		"at_lurker", 
		"at_coated", 
		"at_relentless", 
		"at_fade", 
		"at_serrated", 
		"at_bone", 
		"at_dance", 
		"at_septic", 
		"at_instinct", 
		"at_slippery", 
		"at_scent", 
		"at_flawless", 
		"at_night", 
		"at_pandemic", 
		"at_poise", 
		"at_ghost", 
		"at_virulence", 
		"at_deathblow", 
		"at_living", 
		"at_exsang", 
		"at_dancer", 
		"at_veil", 
		"at_toxic", 
		"at_master", 
		"at_stalker", 
		"at_plague", 
		"ab_grace", 
		"ab_studded", 
		"ab_keen", 
		"ab_ward", 
		"ab_razor", 
		"ab_recover", 
		"ab_spring", 
		"ab_ghost", 
		"ab_pred", 
		"ab_tough", 
		"ab_lethal"
	], 
	"monk": [
		"ot_body", 
		"ot_heavy", 
		"ot_hide", 
		"ot_breath", 
		"ot_fault", 
		"ot_stride", 
		"ot_bed", 
		"ot_deep", 
		"ot_roll", 
		"ot_living", 
		"ot_epicenter", 
		"ot_landslide", 
		"ot_unmoving", 
		"ot_crush", 
		"ot_thunder", 
		"ot_oath", 
		"ot_cataclysm", 
		"ot_quicken", 
		"ot_regrow", 
		"ot_point", 
		"ot_boulder", 
		"ot_granite", 
		"ot_world", 
		"ot_jugger", 
		"ot_eternal", 
		"ot_rift", 
		"ot_rolling", 
		"ot_blood", 
		"ot_seismic", 
		"ot_unstop", 
		"ot_mountain", 
		"ob_strength", 
		"ob_wraps", 
		"ob_keen", 
		"ob_spirit", 
		"ob_harden", 
		"ob_breath", 
		"ob_quake", 
		"ob_still", 
		"ob_master", 
		"ob_body", 
		"ob_palm"
	], 
	"elementalist": [
		"et_vessel", 
		"et_aether", 
		"et_focus", 
		"et_bond", 
		"et_kindle", 
		"et_rime", 
		"et_spark", 
		"et_static", 
		"et_toxin", 
		"et_harmony", 
		"et_firestorm", 
		"et_blight", 
		"et_surge", 
		"et_magma", 
		"et_glacier", 
		"et_orbit", 
		"et_blaze", 
		"et_winter", 
		"et_bulwark", 
		"et_insight", 
		"et_clarity", 
		"et_rhythm", 
		"et_sun", 
		"et_eternal", 
		"et_ascend", 
		"et_cauter", 
		"et_frozen", 
		"et_resonance", 
		"et_wildfire", 
		"et_glacial", 
		"et_mastery", 
		"eb_mind", 
		"eb_wards", 
		"eb_eye", 
		"eb_robes", 
		"eb_fury", 
		"eb_flow", 
		"eb_tempo", 
		"eb_shell", 
		"eb_vast", 
		"eb_vigor", 
		"eb_tempest"
	], 
	"doomcaller": [
		"wt_hide", 
		"wt_drill", 
		"wt_ember", 
		"wt_hunger", 
		"wt_kindling", 
		"wt_hard", 
		"wt_hot", 
		"wt_coal", 
		"wt_spike", 
		"wt_shift", 
		"wt_smoulder", 
		"wt_unyield", 
		"wt_twin", 
		"wt_core", 
		"wt_iron", 
		"wt_rush", 
		"wt_furnace", 
		"wt_roar", 
		"wt_frenzy", 
		"wt_storm", 
		"wt_plate", 
		"wt_fang", 
		"wt_cinders", 
		"wt_fortress", 
		"wt_endless", 
		"wt_dfire", 
		"wt_deep", 
		"wt_tide", 
		"wt_inferno", 
		"wt_bastion", 
		"wt_sovereign", 
		"wbb_might", 
		"wbb_scale", 
		"wbb_eye", 
		"wbb_ward", 
		"wbb_weight", 
		"wbb_burn", 
		"wbb_beat", 
		"wbb_old", 
		"wbb_sinew", 
		"wbb_heart", 
		"wbb_edge"
	]
}


const ASCENDANCIES: = {
	"ironclad": {
		"cls": "knight", 
		"name": "Ironclad", 
		"desc": "A wall of steel that hits back. Resolve, armor and Thorns.", 
		"icon": "A_Armour03", 
		"col": "8fa6c4", 
		"nodes": [
			"as_ironclad_0", 
			"as_ironclad_1", 
			"as_ironclad_2", 
			"as_ironclad_3", 
			"as_ironclad_4", 
			"as_ironclad_5", 
			"as_ironclad_6", 
			"as_ironclad_7", 
			"as_ironclad_8"
		]
	}, 
	"warlord": {
		"cls": "knight", 
		"name": "Warlord", 
		"desc": "A commander whose Arts drive the battle. Cooldowns, War Cry and Fury.", 
		"icon": "Ac_Medal01", 
		"col": "d9a441", 
		"nodes": [
			"as_warlord_0", 
			"as_warlord_1", 
			"as_warlord_2", 
			"as_warlord_3", 
			"as_warlord_4", 
			"as_warlord_5", 
			"as_warlord_6", 
			"as_warlord_7", 
			"as_warlord_8"
		]
	}, 
	"pyreknight": {
		"cls": "knight", 
		"name": "Pyreknight", 
		"desc": "A blade wreathed in flame. Burning, fire and eruptions.", 
		"icon": "S_Fire07", 
		"col": "ff7a3c", 
		"nodes": [
			"as_pyreknight_0", 
			"as_pyreknight_1", 
			"as_pyreknight_2", 
			"as_pyreknight_3", 
			"as_pyreknight_4", 
			"as_pyreknight_5", 
			"as_pyreknight_6", 
			"as_pyreknight_7", 
			"as_pyreknight_8"
		]
	}, 
	"windrunner": {
		"cls": "ranger", 
		"name": "Windrunner", 
		"desc": "Arrows that never fly alone. Projectiles in three directions, speed and range.", 
		"icon": "S_Bow06", 
		"col": "7fd6a0", 
		"nodes": [
			"as_windrunner_0", 
			"as_windrunner_1", 
			"as_windrunner_2", 
			"as_windrunner_3", 
			"as_windrunner_4", 
			"as_windrunner_5", 
			"as_windrunner_6", 
			"as_windrunner_7", 
			"as_windrunner_8"
		]
	}, 
	"venomstalker": {
		"cls": "ranger", 
		"name": "Venomstalker", 
		"desc": "Patient death in every wound. Poison that spreads and blooms.", 
		"icon": "S_Poison07", 
		"col": "9ccf4a", 
		"nodes": [
			"as_venomstalker_0", 
			"as_venomstalker_1", 
			"as_venomstalker_2", 
			"as_venomstalker_3", 
			"as_venomstalker_4", 
			"as_venomstalker_5", 
			"as_venomstalker_6", 
			"as_venomstalker_7", 
			"as_venomstalker_8"
		]
	}, 
	"beastmaster": {
		"cls": "ranger", 
		"name": "Beastmaster", 
		"desc": "Never hunts alone. Your pet and summons grow fierce.", 
		"icon": "I_WolfFur", 
		"col": "c9a06a", 
		"nodes": [
			"as_beastmaster_0", 
			"as_beastmaster_1", 
			"as_beastmaster_2", 
			"as_beastmaster_3", 
			"as_beastmaster_4", 
			"as_beastmaster_5", 
			"as_beastmaster_6", 
			"as_beastmaster_7", 
			"as_beastmaster_8"
		]
	}, 
	"sunforged": {
		"cls": "mage", 
		"name": "Sunforged", 
		"desc": "Fire made to obey. Spells that ignite, sunspots and novas.", 
		"icon": "S_Fire05", 
		"col": "ff8a3c", 
		"nodes": [
			"as_sunforged_0", 
			"as_sunforged_1", 
			"as_sunforged_2", 
			"as_sunforged_3", 
			"as_sunforged_4", 
			"as_sunforged_5", 
			"as_sunforged_6", 
			"as_sunforged_7", 
			"as_sunforged_8"
		]
	}, 
	"rimeheart": {
		"cls": "mage", 
		"name": "Rimeheart", 
		"desc": "Cold that stops the world. Chill, Freeze and shatter.", 
		"icon": "S_Ice05", 
		"col": "8fd8ff", 
		"nodes": [
			"as_rimeheart_0", 
			"as_rimeheart_1", 
			"as_rimeheart_2", 
			"as_rimeheart_3", 
			"as_rimeheart_4", 
			"as_rimeheart_5", 
			"as_rimeheart_6", 
			"as_rimeheart_7", 
			"as_rimeheart_8"
		]
	}, 
	"tempest": {
		"cls": "mage", 
		"name": "Tempest", 
		"desc": "The storm is a mind. Lightning, speed and Mana.", 
		"icon": "S_Thunder03", 
		"col": "b9a8ff", 
		"nodes": [
			"as_tempest_0", 
			"as_tempest_1", 
			"as_tempest_2", 
			"as_tempest_3", 
			"as_tempest_4", 
			"as_tempest_5", 
			"as_tempest_6", 
			"as_tempest_7", 
			"as_tempest_8"
		]
	}, 
	"shadowblade": {
		"cls": "assassin", 
		"name": "Shadowblade", 
		"desc": "Strike from nothing. The Veil, crits and executions.", 
		"icon": "S_Shadow16", 
		"col": "a58bff", 
		"nodes": [
			"as_shadowblade_0", 
			"as_shadowblade_1", 
			"as_shadowblade_2", 
			"as_shadowblade_3", 
			"as_shadowblade_4", 
			"as_shadowblade_5", 
			"as_shadowblade_6", 
			"as_shadowblade_7", 
			"as_shadowblade_8"
		]
	}, 
	"bloodletter": {
		"cls": "assassin", 
		"name": "Bloodletter", 
		"desc": "Every wound keeps bleeding. Bleed, Rupture and poisoned steel.", 
		"icon": "S_Sword15", 
		"col": "e0505a", 
		"nodes": [
			"as_bloodletter_0", 
			"as_bloodletter_1", 
			"as_bloodletter_2", 
			"as_bloodletter_3", 
			"as_bloodletter_4", 
			"as_bloodletter_5", 
			"as_bloodletter_6", 
			"as_bloodletter_7", 
			"as_bloodletter_8"
		]
	}, 
	"bladedancer": {
		"cls": "assassin", 
		"name": "Bladedancer", 
		"desc": "Never stand still. Tempo, flurries and counters.", 
		"icon": "S_Wind07", 
		"col": "6fe0d0", 
		"nodes": [
			"as_bladedancer_0", 
			"as_bladedancer_1", 
			"as_bladedancer_2", 
			"as_bladedancer_3", 
			"as_bladedancer_4", 
			"as_bladedancer_5", 
			"as_bladedancer_6", 
			"as_bladedancer_7", 
			"as_bladedancer_8"
		]
	}, 
	"earthshaker": {
		"cls": "monk", 
		"name": "Earthshaker", 
		"desc": "The ground answers your fists. Trembling, area and aftershocks.", 
		"icon": "S_Earth04", 
		"col": "c9a46a", 
		"nodes": [
			"as_earthshaker_0", 
			"as_earthshaker_1", 
			"as_earthshaker_2", 
			"as_earthshaker_3", 
			"as_earthshaker_4", 
			"as_earthshaker_5", 
			"as_earthshaker_6", 
			"as_earthshaker_7", 
			"as_earthshaker_8"
		]
	}, 
	"stonefist": {
		"cls": "monk", 
		"name": "Stonefist", 
		"desc": "A hundred blows, each a mountain. Strikes, combos and Ki.", 
		"icon": "E_Bones03", 
		"col": "e8c38a", 
		"nodes": [
			"as_stonefist_0", 
			"as_stonefist_1", 
			"as_stonefist_2", 
			"as_stonefist_3", 
			"as_stonefist_4", 
			"as_stonefist_5", 
			"as_stonefist_6", 
			"as_stonefist_7", 
			"as_stonefist_8"
		]
	}, 
	"stoneguard": {
		"cls": "monk", 
		"name": "Stoneguard", 
		"desc": "Immovable as the mountain. Bedrock, armor and counterblows.", 
		"icon": "I_Rock05", 
		"col": "9aa0a8", 
		"nodes": [
			"as_stoneguard_0", 
			"as_stoneguard_1", 
			"as_stoneguard_2", 
			"as_stoneguard_3", 
			"as_stoneguard_4", 
			"as_stoneguard_5", 
			"as_stoneguard_6", 
			"as_stoneguard_7", 
			"as_stoneguard_8"
		]
	}, 
	"prismatist": {
		"cls": "elementalist", 
		"name": "Prismatist", 
		"desc": "All four elements at once. Prismatic power and reactions.", 
		"icon": "I_Crystal03", 
		"col": "f0c8ff", 
		"nodes": [
			"as_prismatist_0", 
			"as_prismatist_1", 
			"as_prismatist_2", 
			"as_prismatist_3", 
			"as_prismatist_4", 
			"as_prismatist_5", 
			"as_prismatist_6", 
			"as_prismatist_7", 
			"as_prismatist_8"
		]
	}, 
	"thunderborn": {
		"cls": "elementalist", 
		"name": "Thunderborn", 
		"desc": "Born in the eye of the storm. Lightning bursts and Charge.", 
		"icon": "S_Light04", 
		"col": "9fc7ff", 
		"nodes": [
			"as_thunderborn_0", 
			"as_thunderborn_1", 
			"as_thunderborn_2", 
			"as_thunderborn_3", 
			"as_thunderborn_4", 
			"as_thunderborn_5", 
			"as_thunderborn_6", 
			"as_thunderborn_7", 
			"as_thunderborn_8"
		]
	}, 
	"blightfrost": {
		"cls": "elementalist", 
		"name": "Blightfrost", 
		"desc": "Rot that never thaws. Cold and Poison together.", 
		"icon": "S_Poison07", 
		"col": "8fe0c0", 
		"nodes": [
			"as_blightfrost_0", 
			"as_blightfrost_1", 
			"as_blightfrost_2", 
			"as_blightfrost_3", 
			"as_blightfrost_4", 
			"as_blightfrost_5", 
			"as_blightfrost_6", 
			"as_blightfrost_7", 
			"as_blightfrost_8"
		]
	}, 
	"emberlord": {
		"cls": "doomcaller", 
		"name": "Wrathbringer", 
		"desc": "The aura is the weapon. More reach, more aura damage, dark fire.", 
		"icon": "T_wb_asc_emberlord", 
		"col": "ff5a2a", 
		"nodes": [
			"as_emberlord_0", 
			"as_emberlord_1", 
			"as_emberlord_2", 
			"as_emberlord_3", 
			"as_emberlord_4", 
			"as_emberlord_5", 
			"as_emberlord_6", 
			"as_emberlord_7", 
			"as_emberlord_8"
		]
	}, 
	"scaleguard": {
		"cls": "doomcaller", 
		"name": "Bastion", 
		"desc": "Holds the line. Armor, barriers and less damage, best with one aura.", 
		"icon": "T_wb_asc_scaleguard", 
		"col": "c8b48a", 
		"nodes": [
			"as_scaleguard_0", 
			"as_scaleguard_1", 
			"as_scaleguard_2", 
			"as_scaleguard_3", 
			"as_scaleguard_4", 
			"as_scaleguard_5", 
			"as_scaleguard_6", 
			"as_scaleguard_7", 
			"as_scaleguard_8"
		]
	}, 
	"bloodwyrm": {
		"cls": "doomcaller", 
		"name": "Flagellant", 
		"desc": "Never stays still. Fast switches, big releases, healing hits.", 
		"icon": "T_wb_asc_bloodwyrm", 
		"col": "c03060", 
		"nodes": [
			"as_bloodwyrm_0", 
			"as_bloodwyrm_1", 
			"as_bloodwyrm_2", 
			"as_bloodwyrm_3", 
			"as_bloodwyrm_4", 
			"as_bloodwyrm_5", 
			"as_bloodwyrm_6", 
			"as_bloodwyrm_7", 
			"as_bloodwyrm_8"
		]
	}
}

const CLASS_ASC: = {
	"knight": [
		"ironclad", 
		"warlord", 
		"pyreknight"
	], 
	"ranger": [
		"windrunner", 
		"venomstalker", 
		"beastmaster"
	], 
	"mage": [
		"sunforged", 
		"rimeheart", 
		"tempest"
	], 
	"assassin": [
		"shadowblade", 
		"bloodletter", 
		"bladedancer"
	], 
	"monk": [
		"earthshaker", 
		"stonefist", 
		"stoneguard"
	], 
	"elementalist": [
		"prismatist", 
		"thunderborn", 
		"blightfrost"
	], 
	"doomcaller": [
		"emberlord", 
		"scaleguard", 
		"bloodwyrm"
	]
}

const TALENT_ROWS: = [0, 3, 8, 15, 22, 30, 40, 50, 58, 64]

const TALENT_PATHS: = {
	"knight": [
		"Vanguard", 
		"Warlord", 
		"Reaver"
	], 
	"ranger": [
		"Marksman", 
		"Trapper", 
		"Falconer"
	], 
	"mage": [
		"Pyromancer", 
		"Cryomancer", 
		"Stormcaller"
	], 
	"assassin": [
		"Duelist", 
		"Shade", 
		"Toxicologist"
	], 
	"monk": [
		"Earthbreaker", 
		"Avalanche", 
		"Bedrock"
	], 
	"elementalist": [
		"Pyrestorm", 
		"Frostblight", 
		"Harmonist"
	], 
	"doomcaller": [
		"Wrath", 
		"Bulwark", 
		"Penance"
	]
}

const TALENT_SIDES: = ["Mettle", "Prowess"]


const ELEMENTS: = {
	"fire": [
		"burn", 
		"fire"
	], 
	"bleed": [
		"bleed", 
		"physical"
	], 
	"poison": [
		"poison", 
		"poison"
	], 
	"cold": [
		"chill", 
		"cold"
	], 
	"lightning": [
		"static", 
		"lightning"
	]
}

const CLASS_ELEMENTS: = {
	"knight": [
		"fire", 
		"bleed"
	], 
	"ranger": [
		"poison", 
		"fire"
	], 
	"mage": [
		"fire", 
		"cold", 
		"lightning"
	], 
	"assassin": [
		"poison", 
		"bleed"
	], 
	"monk": [], 
	"elementalist": [
		"fire", 
		"cold", 
		"lightning", 
		"poison"
	], 
	"doomcaller": [
		"fire"
	]
}


const CLASS_STATUS: = {
	"knight": [
		"bleed", 
		"burn", 
		"shackle", 
		"stagger", 
		"stun", 
		"sunder", 
		"vulnerable"
	], 
	"ranger": [
		"burn", 
		"dazed", 
		"mark", 
		"poison", 
		"snare", 
		"stun", 
		"vulnerable"
	], 
	"mage": [
		"burn", 
		"chill", 
		"frozen", 
		"stagger", 
		"static", 
		"vulnerable"
	], 
	"assassin": [
		"bleed", 
		"blind", 
		"poison", 
		"rupture", 
		"stun"
	], 
	"monk": [
		"dazed", 
		"stagger", 
		"stun", 
		"sunder", 
		"tremor"
	], 
	"elementalist": [
		"burn", 
		"chill", 
		"frozen", 
		"poison", 
		"stagger", 
		"static", 
		"vulnerable"
	], 
	"doomcaller": [
		"burn", 
		"dazed", 
		"sunder", 
		"stagger"
	]
}

const CLASS_TYPES: = {
	"knight": [
		"fire", 
		"physical"
	], 
	"ranger": [
		"fire", 
		"physical", 
		"poison"
	], 
	"mage": [
		"cold", 
		"fire", 
		"lightning"
	], 
	"assassin": [
		"physical", 
		"poison"
	], 
	"monk": [
		"physical"
	], 
	"elementalist": [
		"cold", 
		"fire", 
		"lightning", 
		"poison"
	], 
	"doomcaller": [
		"fire", 
		"physical"
	]
}

const ICONS: = [
	"A_Armor04", 
	"A_Armour01", 
	"A_Armour02", 
	"A_Armour03", 
	"A_Clothing01", 
	"A_Clothing02", 
	"A_Shoes02", 
	"Ac_Medal01", 
	"E_Bones02", 
	"E_Bones03", 
	"E_Gold01", 
	"E_Gold02", 
	"E_Metal01", 
	"E_Metal02", 
	"E_Metal04", 
	"E_Metal05", 
	"E_Metal06", 
	"E_Metal07", 
	"E_Wood03", 
	"I_Antidote", 
	"I_Bone", 
	"I_Book", 
	"I_C_Meat", 
	"I_Clock", 
	"I_Crystal01", 
	"I_Crystal03", 
	"I_Eye", 
	"I_Fang", 
	"I_Feather01", 
	"I_Feather02", 
	"I_FoxTail", 
	"I_Leaf", 
	"I_Rock01", 
	"I_Rock02", 
	"I_Rock04", 
	"I_Rock05", 
	"I_Sapphire", 
	"I_Scroll", 
	"I_SnailShell", 
	"I_Telescope", 
	"I_WolfFur", 
	"P_Blue01", 
	"P_Blue02", 
	"P_Blue05", 
	"P_Green05", 
	"P_Red01", 
	"P_Red03", 
	"P_Yellow02", 
	"S_Axe03", 
	"S_Bow01", 
	"S_Bow02", 
	"S_Bow03", 
	"S_Bow04", 
	"S_Bow05", 
	"S_Bow06", 
	"S_Bow07", 
	"S_Bow08", 
	"S_Bow09", 
	"S_Bow10", 
	"S_Bow11", 
	"S_Bow12", 
	"S_Bow13", 
	"S_Bow14", 
	"S_Buff01", 
	"S_Buff02", 
	"S_Buff03", 
	"S_Buff04", 
	"S_Buff05", 
	"S_Buff06", 
	"S_Buff08", 
	"S_Buff09", 
	"S_Buff10", 
	"S_Buff11", 
	"S_Buff12", 
	"S_Buff13", 
	"S_Buff14", 
	"S_Dagger02", 
	"S_Dagger03", 
	"S_Dagger04", 
	"S_Dagger05", 
	"S_Dagger06", 
	"S_Earth01", 
	"S_Earth02", 
	"S_Earth03", 
	"S_Earth04", 
	"S_Earth05", 
	"S_Earth06", 
	"S_Earth07", 
	"S_Fire01", 
	"S_Fire02", 
	"S_Fire03", 
	"S_Fire04", 
	"S_Fire05", 
	"S_Fire06", 
	"S_Fire07", 
	"S_Fire08", 
	"S_Holy01", 
	"S_Holy02", 
	"S_Holy03", 
	"S_Holy04", 
	"S_Holy06", 
	"S_Holy07", 
	"S_Holy08", 
	"S_Holy09", 
	"S_Holy10", 
	"S_Ice01", 
	"S_Ice02", 
	"S_Ice03", 
	"S_Ice04", 
	"S_Ice05", 
	"S_Ice06", 
	"S_Ice07", 
	"S_Ice08", 
	"S_Ice09", 
	"S_Light01", 
	"S_Light02", 
	"S_Light03", 
	"S_Light04", 
	"S_Magic01", 
	"S_Magic02", 
	"S_Magic03", 
	"S_Magic04", 
	"S_Magic05", 
	"S_Magic06", 
	"S_Magic08", 
	"S_Physic01", 
	"S_Physic02", 
	"S_Poison01", 
	"S_Poison02", 
	"S_Poison03", 
	"S_Poison04", 
	"S_Poison05", 
	"S_Poison07", 
	"S_Poison08", 
	"S_Shadow02", 
	"S_Shadow03", 
	"S_Shadow05", 
	"S_Shadow06", 
	"S_Shadow07", 
	"S_Shadow08", 
	"S_Shadow09", 
	"S_Shadow10", 
	"S_Shadow12", 
	"S_Shadow13", 
	"S_Shadow14", 
	"S_Shadow16", 
	"S_Sword01", 
	"S_Sword02", 
	"S_Sword04", 
	"S_Sword05", 
	"S_Sword06", 
	"S_Sword07", 
	"S_Sword08", 
	"S_Sword09", 
	"S_Sword10", 
	"S_Sword15", 
	"S_Sword16", 
	"S_Sword19", 
	"S_Thunder01", 
	"S_Thunder02", 
	"S_Thunder03", 
	"S_Thunder04", 
	"S_Thunder05", 
	"S_Thunder06", 
	"S_Thunder07", 
	"S_Water01", 
	"S_Water02", 
	"S_Water03", 
	"S_Water04", 
	"S_Water05", 
	"S_Water06", 
	"S_Water07", 
	"S_Wind01", 
	"S_Wind02", 
	"S_Wind03", 
	"S_Wind04", 
	"S_Wind05", 
	"S_Wind06", 
	"S_Wind07", 
	"W_Axe008", 
	"W_Axe011", 
	"W_Fist001", 
	"W_Fist002", 
	"W_Fist003", 
	"W_Fist004", 
	"W_Fist005", 
	"W_Mace004", 
	"W_Throw003", 
	"W_Throw05"
]




const WYRM_AURA_ORDER: Array[String] = ["ember", "torment", "dread", "scale", "blood", "fervor"]
const WYRM_AURA_SLOT_LVL: Array[int] = [5, 10, 20]
const WYRM_AURA_MS: = 12000
const WYRM_AURAS: = {
	"ember": {
		"name": "Wrath Aura", 
		"lvl": 5, 
		"buff": "aura_ember", 
		"icon": "S_wb_ember", 
		"col": "ff5a2a", 
		"desc": "Dark fire burns everything within 2.5 m five times a second for {weaponDamage} weapon damage, plus {glow} for each Zeal. When it hands over to the next aura it bursts for {release} per Zeal.", 
		"tok": {
			"weaponDamage": [
				4000, 
				150, 
				"%"
			], 
			"glow": [
				900, 
				30, 
				"%"
			], 
			"release": [
				5000, 
				180, 
				"%"
			]
		}
	}, 
	"torment": {
		"name": "Torment Aura", 
		"lvl": 5, 
		"buff": "aura_torment", 
		"icon": "S_wb_torment", 
		"col": "b8c4d8", 
		"desc": "Spectral blades cut everything within 2.5 m five times a second for {weaponDamage} weapon damage, plus {glow} for each Zeal. When it hands over it bursts in blades for {release} per Zeal and leaves them Bleeding.", 
		"tok": {
			"weaponDamage": [
				1900, 
				70, 
				"%"
			], 
			"glow": [
				350, 
				10, 
				"%"
			], 
			"release": [
				3500, 
				120, 
				"%"
			]
		}
	}, 
	"dread": {
		"name": "Dread Aura", 
		"lvl": 5, 
		"buff": "aura_dread", 
		"icon": "S_wb_dread", 
		"col": "8a5cc8", 
		"desc": "Every second it Sunders everything within 2.5 m (each stack: {sunder} more damage taken, up to 5) and deals {weaponDamage} weapon damage. When it hands over it bursts for {release} per Zeal and Dazes them all.", 
		"tok": {
			"sunder": [
				400, 
				0, 
				"%"
			], 
			"weaponDamage": [
				900, 
				30, 
				"%"
			], 
			"release": [
				3000, 
				100, 
				"%"
			]
		}
	}, 
	"scale": {
		"name": "Bulwark Aura", 
		"lvl": 5, 
		"buff": "aura_scale", 
		"icon": "S_wb_scales", 
		"col": "c8b48a", 
		"desc": "Armor increased by {armor}, plus {glowArmor} for each Zeal. Melee attackers take {weaponDamage} weapon damage back, plus {glow} for each Zeal. When it hands over it leaves a barrier of {release} of Max HP per Zeal.", 
		"tok": {
			"armor": [
				2000, 
				0, 
				"%"
			], 
			"glowArmor": [
				400, 
				0, 
				"%"
			], 
			"weaponDamage": [
				5000, 
				0, 
				"%"
			], 
			"glow": [
				800, 
				0, 
				"%"
			], 
			"release": [
				300, 
				0, 
				"%"
			]
		}
	}, 
	"blood": {
		"name": "Penance Aura", 
		"lvl": 5, 
		"buff": "aura_blood", 
		"icon": "S_wb_blood", 
		"col": "c03060", 
		"desc": "You deal {speed} more damage, plus {glowSpeed} for each Zeal, and your hits heal you for {leech} of the damage, plus {glowLeech} for each Zeal (at most 1000 Life per hit). When it hands over it heals {release} of Max HP per Zeal.", 
		"tok": {
			"speed": [
				800, 
				0, 
				"%"
			], 
			"glowSpeed": [
				200, 
				0, 
				"%"
			], 
			"leech": [
				100, 
				0, 
				"%"
			], 
			"glowLeech": [
				40, 
				0, 
				"%"
			], 
			"release": [
				200, 
				0, 
				"%"
			]
		}
	}, 
	"fervor": {
		"name": "Fervor Aura", 
		"lvl": 5, 
		"buff": "aura_fervor", 
		"icon": "S_wb_fervor", 
		"col": "e8c060", 
		"desc": "Critical Hit Chance increased by {crit}, plus {glowCrit} for each Zeal, and Critical Hit Damage by {critdmg}, plus {glowCritdmg} for each Zeal. When it hands over it restores {release} of your Mana per Zeal.", 
		"tok": {
			"crit": [
				500, 
				0, 
				"%"
			], 
			"glowCrit": [
				100, 
				0, 
				"%"
			], 
			"critdmg": [
				1500, 
				0, 
				"%"
			], 
			"glowCritdmg": [
				300, 
				0, 
				"%"
			], 
			"release": [
				400, 
				0, 
				"%"
			]
		}
	}
}
