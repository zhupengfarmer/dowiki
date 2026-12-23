class_name PatchNotes
extends RefCounted









const PATCHES: Array = [
	{
		"ver": "0.53.182", 
		"head": "The Abyss", 
		"art": "ui/splash/elementalist", 
		"cards": [
			{"cat": "new", "img": "icons/ui/crown", "title": "The Abyss", "lines": [
				"Endless now goes up to Endless-12000. From Endless-6001 on you enter the Abyss and everything glows turquoise.", 
				"Every Abyss monster carries shield layers in front of its life, each one holds 1 Qa of damage. Big hits break several at once, and elites, mini-bosses and bosses carry many more.", 
			]}, 
			{"cat": "fix", "img": "icons/ui/dock_npc", "title": "Fixes", "lines": [
				"Auto Craft now only stops when one of the values you picked reaches its target tier. A T1 on another value no longer stops it.", 
			]}, 
		]
	}, 
	{
		"ver": "0.53.181", 
		"head": "Uber Endless", 
		"art": "ui/splash/elementalist", 
		"cards": [
			{"cat": "new", "img": "icons/ui/dock_bestiary", "title": "Uber Endless", "lines": [
				"Endless now goes up to Endless-6000. From Endless-4001 on it turns into Uber Endless: the monsters glow purple, hit a little harder and keep growing.", 
				"Rare gear from Uber Endless is Uberforged, the new top tier. It's self-found only and can't go to the Trading House.", 
			]}, 
			{"cat": "new", "img": "icons/ui/pouch_urp_any", "title": "Uber Rares", "lines": [
				"The rarest gear in the game. It drops as a locked Print in Uber Endless and from the Shapeshifter, and the Print can be sold on the Steam Market.", 
				"Activate the Print to get the item: always Shiny, with a fixed 4th suffix that holds a Sigil effect for its slot or a Charm effect from Legendary to Ultimate.", 
				"You can still bind a Sigil into it. It can never go to the Trading House, but you can sell or salvage it like any Rare.", 
			]}, 
			{"cat": "new", "img": "icons/ui/pouch_uber_key", "title": "The Shapeshifter", "lines": [
				"The new Uber boss is open: three phases, four shadow bosses and a shield you have to break within 60 seconds.", 
				"You need an Uber Key to go in. It drops in Uber Endless and is only used up when you win.", 
				"Every win drops an Ultimate Gold Pouch and an Ultimate Flame Taz Pouch, and 1 in 10 times an Uber Rare Print. He has his own World First list.", 
			]}, 
			{"cat": "new", "img": "pet:ult_thunderhound", "title": "Ultimate Thunderhound", "lines": [
				"A fourth Ultimate Pet: the Ultimate Thunderhound.", 
				"In Endless 1 to 4000 your hero deals double damage. Anywhere else, including Uber Endless, it does nothing.", 
				"It drops in Endless from stage 500 on, like the other Ultimate Pets, and only trades on the Steam Market.", 
			]}, 
			{"cat": "new", "img": "icons/ui/mat_cube_taz", "title": "Cube pages", "lines": [
				"Every hero now has up to 3 Cube pages, all free. Build a different Cube on each and switch with 1 2 3 at the top, once a minute.", 
			]}, 
			{"cat": "balance", "img": "icons/bless/leech", "title": "Life Leech and big numbers", "lines": [
				"Every Life Leech now heals up to 1000 Life per hit instead of 500.", 
				"Leechfinger Gloves and their Sigil no longer make potions heal less.", 
				"Crafting on Uberforged items and Uber Rares costs three times as much, T0 too (90 Flame Taz instead of 30).", 
				"Very big hits no longer turn into 1 or into negative numbers, and the DPS on the character sheet no longer goes negative. Numbers keep going with Qa and Qi.", 
			]}, 
			{"cat": "qol", "img": "icons/ui/dock_inv", "title": "Loot Filter and Stash", "lines": [
				"The loot filter now goes up to item level 8,000 and has two new options: Uberforged, and a number of values at a tier (for example 3 values at T1 or better).", 
				"Hover an item in the loot window to see which rule kept it.", 
				"The Pouch pocket in your stash has Open all and To backpack.", 
				"The tooltip of Shiny gear now says what Shiny does: values reach T1 and can be raised to T0. The ranges per tier are the same.", 
			]}, 
		]
	}, 
	{
		"ver": "0.53.180", 
		"head": "Balance Patch", 
		"art": "ui/splash/elementalist", 
		"cards": [
			{"cat": "balance", "img": "icons/minion/stone_golem", "title": "Stone Golem", "lines": [
				"The barrier now comes at the start of every encounter and every 30 seconds in a fight (25 seconds at 5 stars).", 
				"It holds 10% of your Max HP, 14% at 5 stars. Armor and Physical Resistance stay the same.", 
			]}, 
			{"cat": "balance", "img": "icons/ui/dock_minion", "title": "Pet & Minion Damage", "lines": [
				"Pet & Minion Damage on gear and in the Cube is 20% lower.", 
				"Gear and Cube stages you already own were lowered too, so the numbers look smaller now.", 
			]}, 
			{"cat": "balance", "img": "icons/bless/leech", "title": "Life Leech", "lines": [
				"Every Life Leech now heals at most 500 Life per hit, just like the Void Bat.", 
				"That counts for Leech Glyph, Leechfinger Gloves, Ouroboros Band, Band of the Blood Pact, their Sigils and Bloodletting.", 
			]}, 
			{"cat": "balance", "img": "icons/bless/wild_hunt", "title": "Gear and Charms", "lines": [
				"Vanguard's Sabatons: a barrier of 10% instead of 25%, and 15% more damage for 3 seconds instead of 25% for 8 seconds.", 
				"Talisman of the Unbroken and the Unbroken talent now work once every 30 seconds instead of every 5.", 
				"Elder Charm of the Wild Hunt: your Pet's trick recharges 25% faster instead of 50%.", 
			]}, 
			{"cat": "balance", "img": "ui/hero_bust/elementalist", "cls": "elementalist", "bal": [
				["as_blightfrost_7", "3 s", "10 s"], ["as_blightfrost_6", "2 s", "10 s"], 
			]}, 
			{"cat": "balance", "img": "ui/hero_bust/doomcaller", "cls": "doomcaller", "lines": [
				"Wrath Aura and Torment Aura now pulse five times a second instead of twice. That's 2.5 times their damage.", 
				"Penance Aura now really heals as its text says: 1% of the damage plus 0.4% for each Zeal, at most 500 Life per hit.", 
			]}, 
			{"cat": "balance", "img": "icons/ui/dock_bestiary", "title": "Endless", "lines": [
				"We adjusted monster damage in Endless from Endless-1 to Endless-4000, as players asked.", 
			]}, 
			{"cat": "qol", "img": "icons/ui/anvil", "title": "Workbench and Steam", "lines": [
				"Small Taz now stacks up to 9,999,999 instead of 99,999, so nothing gets lost at the limit anymore.", 
				"Workbench: damage types now come from your class and from the class the item dropped for. A Knight can roll Cold or Lightning on a Mage staff.", 
				"Auto Craft: your hero keeps fighting between rolls, so your stage keeps moving.", 
				"Withdraw all from Steam is much faster now. Click it again to stop, and the game keeps running between rounds.", 
				"If you close Steam, Dungekon Online now saves and closes too.", 
			]}, 
		]
	}, 
	{
		"ver": "0.53.179", 
		"head": "The Ultimate Cube", 
		"art": "ui/splash/ultimate_cube", 
		"cards": [
			{"cat": "change", "img": "icons/ui/dock_inv", "title": "Lock your gear!", "lines": [
				"Sell all and Salvage all in the bag take everything that isn't locked, Shiny and Plus gear too.", 
				"Lock everything you want to keep before you use them.", 
			]}, 
			{"cat": "new", "img": "icons/ui/mat_ult_cube", "title": "The Ultimate Cube", "lines": [
				"Unlock all 30 Cube stages, then upgrade to The Ultimate Cube for 10 Ultimate Cubes and 1 billion gold.", 
				"30 new red stages open, stage 31 right away. They cost Ultimate Cubes, only T3 to T0 roll there, and the values keep climbing.", 
				"Stage 40 rolls a Mythic charm effect, stage 50 a Primal one, and stage 60 can roll an Ultimate Charm.", 
				"Your 30 old stages stay for good. A reset costs 3 Ultimate Cubes and only takes the red ones.", 
			]}, 
			{"cat": "new", "img": "icons/bless/u_eternity", "title": "Ultimate Charms", "grid": "ult_charms", "lines": [
				"39 Ultimate Charm effects, far stronger than anything before.", 
				"Some change how you fight: only Powers for free, only Strikes that are cast twice with 300% more damage, or Titan Form and Avatar for good.", 
				"One of them brings a new stat: Drop Quantity.", 
				"You get them on stage 60 of the Ultimate Cube (only the ones your class can use), and from Endless-500 on monsters can drop them as items. Those can only be traded on the Steam Market.", 
				"Hover the charms below to see what each one does.", 
			]}, 
			{"cat": "new", "img": "icons/ui/pouch_ult_gold", "title": "Ultimate Pouches", "grid": ["pouch:ult_gold", "pouch:ult_flame", "pouch:ult_cube_3"], "lines": [
				"Ultimate Cube Pouches always hold 3 Ultimate Cubes and drop just like the other Ultimate Pouches. Hadrik's Crafting Shop also sells single Ultimate Cubes for 300 Flame Taz.", 
				"From Endless-500 on every monster can drop an Ultimate Gold Pouch (100,000,000 gold), an Ultimate Flame Taz Pouch (500 Flame Taz) or an Ultimate Cube Pouch (3 Ultimate Cubes).", 
				"The Ultimate Dragon can find every Ultimate Pouch too, but only in Endless from stage 500 on.", 
				"Ultimate items can only be traded on the Steam Market, not in the Trading House.", 
			]}, 
			{"cat": "new", "img": "pet:ult_colossus", "title": "Ultimate Colossus", "lines": [
				"A third Ultimate Pet joins the Dragon and the Bone Lord: the Ultimate Colossus.", 
				"Your hero gets 100% more Experience, 100% more Gold Find and 2% Drop Quantity.", 
				"It drops in Endless from stage 500 on and only trades on the Steam Market.", 
			]}, 
			{"cat": "new", "img": "icons/k/S_Buff01", "title": "Ultimate Ruin", "lines": [
				"Every skill that can take Ruin now has an Ultimate Ruin too: 70% more damage instead of 35%.", 
				"Ultimate Ruin stones drop in Endless from stage 500 on.", 
				"Like every Ultimate item they only trade on the Steam Market. Once you own one, it shows up in its skill's socket.", 
			]}, 
			{"cat": "change", "img": "icons/ui/dock_world", "title": "Endless goes to 4000", "lines": [
				"Endless now has 4,000 stages.", 
				"From Endless-2000 on every monster glows red and carries all six modifiers.", 
				"Every run there puts a curse on you, a new one each time the stage starts.", 
				"Some monsters there carry Ultimate traits: they pierce your barrier, shrug off crowd control, rush at you, wear a barrier, resist elements or hit with all elements.", 
				"From Endless-2000 on, every 50 stages give you more Drop Quantity while you run Endless.", 
			]}, 
			{"cat": "new", "img": "icons/ui/loot_chest", "title": "Pouch Pockets", "grid": ["pouch:gold_1m", "pouch:flame_15", "pouch:cube_5", "pouch:ult_gold"], "lines": [
				"The Star Shop now sells Pouch Pockets, just like the Charm and Sigil Pockets: up to 10, with 50 places each.", 
				"New pouches go straight in, so you can farm pouches while you are away.", 
				"Pouches in your stash and pockets stay closed. Take them back to your bag and use More there to open them all.", 
			]}, 
			{"cat": "qol", "img": "icons/ui/dock_loot", "title": "A sharper loot filter", "lines": [
				"Up to 150 rules.", 
				"Plus gear gets its own switch and a range, so you can keep Shiny gear from +4 up and sell everything up to +3.", 
				"Sigil and Charm rules work by rarity or with a list where you click the single Sigils and Charms you want to keep or sell.", 
			]}, 
			{"cat": "qol", "img": "icons/ui/dock_stash", "title": "Smaller things", "lines": [
				"Big numbers are shortened: 2.4M, 1.2B, 1.2T.", 
				"Vessa sells gems in packs of 1, 10 and 100.", 
				"New Sigils and Charms in your stash get a red dot until you look at them.", 
				"The workbench rolls for the hero who crafts, with only one main attribute per item.", 
				"Reactions and bonus hits from Charms get their own line in the combat log and damage meter.", 
				"The bag has a new More button: open all pouches in your bag at once, or sell all Charms or Sigils of one rarity. Pouches anywhere else stay closed.", 
				"Legendary, Mythic and Primal pouches, all Sigils, Charms from Legendary up and KON items now drop half as often. (So their prices should go up again.)", 
				"Trading House prices now go up to 999T.", 
			]}, 
			{"cat": "fix", "img": "icons/ui/dock_npc", "title": "Fixes", "lines": [
				"The Cube no longer rolls by itself when you open it.", 
				"Bonus hits from Charms no longer show up as Dodged.", 
				"Doomcaller Charms can go to Steam now, and all Doomcaller texts are translated.", 
				"Sigil tooltips show their numbers again.", 
				"Fixed a crash with the OpenGL renderer on some graphics cards.", 
				"Far fewer false anti-cheat resets, above all for Doomcallers and big shield or bleed builds.", 
				"Fixed an error in the Trading House search.", 
				"Leaving the workbench during an upgrade or fusion no longer locks the workbench until a restart.", 
				"Fixed a boss sometimes vanishing in the middle of a fight so the fight started over. If the server ever has to reset a fight, it no longer costs another Boss Key.", 
			]}, 
		], 
	}, 
	{
		"ver": "0.53.178", 
		"head": "The Doomcaller arrives", 
		"art": "ui/splash/doomcaller", 
		"cards": [
			{"cat": "new", "img": "ui/hero_card/doomcaller", "title": "New class: Doomcaller", "lines": [
				"A grim priest of doom with his own 26 skills and his own Support Stones.", 
				"Three Dark Aura slots under his skills, with six auras to pick from: Wrath, Torment, Dread, Bulwark, Penance and Fervor.", 
				"Auras grow stronger with Zeal in a fight and burst when they hand over to the next one. Wrath, Torment and Dread count as Arts and Area skills.", 
				"He only wields maces. Unlock him once in the Star Shop for your whole account.", 
			]}, 
			{"cat": "new", "img": "draw:sigil", "title": "His own Sigils and Charms", "lines": [
				"13 Legendary, 8 Mythic and 6 Primal Sigils made for his auras, Zeal and Judgment.", 
				"5 Charms that only the Doomcaller can wear.", 
			]}, 
			{"cat": "skin", "img": "skins/gilded/doomcaller/bust", "title": "Skin: Gilded Doomcaller", "lines": [
				"A royal look in white and gold: golden hands and boots, light flowing over the robe and a starry cape lining.", 
				"Golden lightning flashes around him now and then, and a golden seal glows under his feet.", 
				"On the leaderboard your row glows in gold, with sun rays, liquid gold and golden lightning.", 
			]}, 
			{"cat": "new", "img": "pet:ult_frost_dragon", "title": "Ultimate Pets", "lines": [
				"Two new pets that glow red: the Ultimate Dragon and the Ultimate Bone Lord.", 
				"They only drop in Endless and are the rarest pets in the game.", 
				"You can't pull them. They drop as a print that you can trade in the Trading House and on the Steam Market. They only have one star.", 
				"Ultimate Dragon: every kill has a 0.5% chance to drop a random pouch, and you move 20% faster.", 
				"Ultimate Bone Lord: strikes along with every one of your Strikes for 50% weapon damage, every fifth Strike twice.", 
			]}, 
			{"cat": "new", "img": "icons/ui/vet_tome", "title": "Star Shop: Doomcaller Pack and Veteran's Tome", "lines": [
				"Doomcaller Pack for 750 Stars: the Doomcaller, his Ultimate outfit Gilded Doomcaller and one Veteran's Tome. Worth 1,350 Stars on their own.", 
				"Veteran's Tome for 600 Stars under Special: a new hero starts right at level 70. Gear, zones and Zenith start fresh.", 
				"Pack and tome are only for accounts that already have a level 70 hero. Buy as many tomes as you like.", 
			]}, 
			{"cat": "change", "img": "icons/k/S_Wind06", "title": "Support Stones on the Steam Market", "lines": [
				"Support Stones you haven't claimed yet can now go to the Steam Market, just like pets and pouches.", 
				"Once you claim one, it is bound to your account like before.", 
			]}, 
			{"cat": "change", "img": "icons/ui/dock_trade", "title": "Trading House: no more trade locks", "lines": [
				"Everything you find can go into the Trading House right away.", 
				"No more 72 hour locks and no more held gold. Sales pay out like normal.", 
				"Items going to your Steam Inventory still wait 1 hour after they drop.", 
			]}, 
			{"cat": "qol", "img": "icons/ui/dock_world", "title": "Back in the game by itself", "lines": [
				"If the connection drops or the server restarts, the game keeps trying on its own and puts you back with your hero.", 
				"AFK during a server restart? You no longer get kicked out to the menu, your hero keeps farming.", 
			]}, 
			{"cat": "balance", "img": "ui/hero_bust/ranger", "cls": "ranger", "bal": [
				["as_beastmaster_8", "12%", "20%"], ["as_beastmaster_4"], ["as_beastmaster_7", "60%", "70%"], 
				["as_venomstalker_8"], ["as_windrunner_7", "30%", "35%"], 
			]}, 
			{"cat": "balance", "img": "ui/hero_bust/monk", "cls": "monk", "bal": [
				["as_earthshaker_5", "40%", "60%"], ["as_earthshaker_3", "25%", "40%"], ["as_stonefist_1", "20%", "30%"], 
				["as_stonefist_7"], 
			]}, 
			{"cat": "balance", "img": "ui/hero_bust/assassin", "cls": "assassin", "bal": [
				["as_shadowblade_3", "50%", "60%"], ["as_shadowblade_5"], ["as_shadowblade_7", "50%", "60%"], 
				["as_bloodletter_0", "15%", "20%"], ["as_bloodletter_2", "30%", "50%"], ["as_bloodletter_4", "25%", "30%"], 
				["as_bladedancer_4", "30%", "35%"], ["as_bladedancer_6", "15%", "20%"], ["as_bladedancer_8", "60%", "65%"], 
			]}, 
			{"cat": "balance", "img": "ui/hero_bust/mage", "cls": "mage", "bal": [
				["as_sunforged_2", "40%", "45%"], ["as_sunforged_8", "25%", "30%"], ["as_rimeheart_0", "15%", "20%"], 
				["as_tempest_1", "25%", "30%"], ["as_tempest_3", "60%", "65%"], ["as_tempest_4", "4", "5"], 
				["as_tempest_7", "120%", "150%"], 
			]}, 
			{"cat": "balance", "img": "ui/hero_bust/knight", "cls": "knight", "bal": [
				["as_warlord_1", "15%", "20%"], ["as_warlord_0", "15%", "20%"], ["as_pyreknight_2", "40%", "45%"], 
				["as_pyreknight_5", "100%", "120%"], 
			]}, 
			{"cat": "fix", "img": "icons/ui/dock_npc", "title": "Fixes", "lines": [
				"Very deep Endless stages no longer trigger a false cheat warning.", 
				"Long lasting buffs from Support Stones and gear no longer trigger a false cheat warning.", 
				"The server no longer runs out of memory after many hours.", 
			]}, 
		], 
	}, 
]


const CAT_COL: = {"new": "f0b44a", "skin": "e8c25a", "change": "6fb8ff", "qol": "7fd08a", "balance": "c08cff", "fix": "ff8a6a"}


static func latest() -> String:
	return str(PATCHES[0]["ver"]) if not PATCHES.is_empty() else ""


static func find(ver: String) -> Dictionary:
	for p: Dictionary in PATCHES:
		if str(p["ver"]) == ver:
			return p
	return {}



static func all_texts() -> Array:
	var out: Array = []
	for p: Dictionary in PATCHES:
		out.append(str(p["head"]))
		for c: Dictionary in p["cards"]:
			if c.has("title"):
				out.append(str(c["title"]))
			for l: Variant in c.get("lines", []):
				out.append(str(l))
	return out
