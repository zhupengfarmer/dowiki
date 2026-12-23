class_name L
extends RefCounted



const LANGS: Array = [["en", "English"], ["de", "Deutsch"], ["es", "Español-España"], ["fr", "Français"], 
	["pl", "Polski"], ["pt-BR", "Português-Brasil"], ["ru", "Русский"], ["tr", "Türkçe"], 
	["es-419", "Español-Latinoamérica"], ["zh-CN", "简体中文"], ["zh-TW", "繁體中文"], ["ja", "日本語"], 
	["ko", "한국어"], ["th", "ภาษาไทย"], ["vi", "Tiếng Việt"], ["id", "Bahasa Indonesia"]]

const DEC_COMMA: = {"de": ".", "es": ".", "es-419": ",", "fr": " ", "pl": " ", "pt-BR": ".", "ru": " ", "tr": ".", "vi": ".", "id": "."}

static var lang: = "en"

static var _ui: Dictionary = {}
static var _src: Dictionary = {}


static func set_lang(code: String) -> void :
	lang = "en"
	_ui = {}
	_src = {}
	for l: Array in LANGS:
		if str(l[0]) == code:
			lang = code
	if lang == "en":
		return
	var path: = "res://lang/%s.json" % lang
	if not FileAccess.file_exists(path):
		return
	var d: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	if d is Dictionary:
		_ui = d.get("ui", {})
		_src = d.get("src", {})





static var _tables: Dictionary = {}
static var _all_mx: = Mutex.new()


static func in_all_langs(fn: Callable) -> String:
	_all_mx.lock()
	var keep: Array = [lang, _ui, _src]
	var seen: = {}
	var out: PackedStringArray = []
	for l: Array in LANGS:
		var code: String = str(l[0])
		if code == "en":
			lang = "en"
			_ui = {}
			_src = {}
		else:
			if not _tables.has(code):
				var path: = "res://lang/%s.json" % code
				var d: Variant = JSON.parse_string(FileAccess.get_file_as_string(path)) if FileAccess.file_exists(path) else null
				_tables[code] = [d.get("ui", {}), d.get("src", {})] if d is Dictionary else [{}, {}]
			lang = code
			_ui = _tables[code][0]
			_src = _tables[code][1]
		var txt: String = str(fn.call())
		if not seen.has(txt):
			seen[txt] = true
			out.append(txt)
	lang = keep[0]
	_ui = keep[1]
	_src = keep[2]
	_all_mx.unlock()
	return " ".join(out)



static func t_in(code: String, key: String) -> String:
	var path: = "res://lang/%s.json" % code
	if code != "en" and FileAccess.file_exists(path):
		var d: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
		if d is Dictionary and d.get("ui", {}).has(key):
			return str(d["ui"][key])
	return str(EN.get(key, key))



static func xl(s: String) -> String:
	if _src.is_empty():
		return s
	var out: PackedStringArray = []
	for line: String in s.split("\n"):
		if audit and not _src.has(line):
			_miss("xl", line)
		out.append(str(_src.get(line, line)))
	return "\n".join(out)


static func lang_name(code: String) -> String:
	for l: Array in LANGS:
		if str(l[0]) == code:
			return str(l[1])
	return "English"



static func x(s: String) -> String:
	if _src.is_empty():
		return s
	if audit and not _src.has(s):
		_miss("x", s)
	return str(_src.get(s, s))



static var audit: = false
static var misses: = {}


static func _miss(kind: String, s: String) -> void :
	if lang == "en" or s.strip_edges() == "":
		return
	var letters: = 0
	for ch in s:
		if (ch >= "a" and ch <= "z") or (ch >= "A" and ch <= "Z"):
			letters += 1
			if letters >= 2:
				break
	if letters >= 2:
		misses[kind + "|" + s] = int(misses.get(kind + "|" + s, 0)) + 1

const EN: = {
	"title": "Dungekon Online", 
	"cls_knight": "Knight", "cls_ranger": "Ranger", "cls_mage": "Mage", "cls_assassin": "Assassin", "cls_monk": "Monk", "cls_elementalist": "Elementalist", 
	"cls_monk_d": "Fists of stone and the might of the earth. Physical damage only: Strikes make the ground tremble beneath his foes, Quakes shatter it for crushing blows. Quick on his feet.", 
	"cls_elementalist_d": "Fire, frost, lightning and poison. The only one who commands all four, and at his deadliest when he weaves them together.", 
	"cls_assassin_d": "Quick blades, venom and open wounds. Dodges, strikes from the shadows and fights beside a shadow double, but wears only leather.", 
	"cls_knight_d": "Greatsword, heavy plate and fury. Makes enemies bleed and burn, and stands behind barriers and thorns while they break on him.", 
	"cls_ranger_d": "Bow, snares, venom and powder. Strongest while the enemy is still on its way. Fragile once it arrives.", 
	"cls_mage_d": "Fire, frost and lightning: a master of three elements. Frail, but each element sets off the next across whole packs.", 
	"choose_class": "Choose your class", 
	"lang_restart": "The new language is used from the next start. Quit the game now?", "lang_quit_now": "Quit now", "lang_later": "Later", 
	"choose": "Choose", 

	"abs_basic": "Strike", "abs_strong": "Power", "abs_special": "Art", 
	"abk_basic": "Strike", "abk_strong": "Power", "abk_special": "Art", 
	"dt_physical": "Physical", "dt_fire": "Fire", "dt_cold": "Cold", "dt_lightning": "Lightning", "dt_poison": "Poison", "dt_arcane": "Arcane", 
	"ab_cost": "Cost: %d %s", "ab_cd": "Cooldown: %s s", "ab_gain": "Builds %d %s", 
	"res_knight": "Mana", "res_ranger": "Mana", "res_mage": "Mana", "res_assassin": "Mana", "res_monk": "Mana", "res_elementalist": "Mana", 
	"core_knight": "Resolve  %d / %d\nYou gain a stack whenever you are hit. Each stack: 3%% less damage taken. Skullsplitter spends every stack for a heavier blow.", 

	"cls_doomcaller": "Doomcaller", "res_doomcaller": "Mana", 
	"cls_doomcaller_d": "A grim priest of doom with a burning censer for a mace. He fights with skills nobody else has and carries up to three of six dark auras that take turns.", 
	"core_doomcaller": "Zeal  %d / %d\nEvery 3 seconds in a fight your aura burns hotter, up to 5 Zeal. When the next aura takes over, the old one is released with all its Zeal.", 
	"sel_core_doomcaller": "Six dark auras, up to three at once. The longer one burns, the stronger it gets, and it bursts out when the next one takes over.", 
	"sel_how_doomcaller": "Maces only, his own 26 skills and six dark auras: three that hurt, one that protects, two that empower.|Keep one aura burning, or let two or three take turns and burst out. Judgment burns them all at once.|Best if you like heavy blows and a fight that keeps building.", 
	"sel_tag_doomcaller": "Your end has been called.", 
	"wb_release": "Release · %d Zeal", 
	"abil_hint_wyrm": "The Doomcaller wields only maces and fights with his own 26 skills. Nobody else can use them, and he uses no others. Slot 1 holds your main Strike, slot 2 a Power, slots 3 and 4 Arts. They open at hero level 5, 10 and 20.\n\nBelow them sit your Dark Auras. The first slot opens at level 5, the others at 10 and 20. Each Skill Stone has up to three sockets for Support Stones, and the Doomcaller finds his own.", 
	"nt_aura": "Aura slot %d unlocked", "nt_aura_tip": "Pick a Dark Aura in your Abilities.", 
	"aura_help": "The Doomcaller carries up to three of his six Dark Auras. The slots open at level 5, 10 and 20, and every aura can be chosen from level 5.\n\nWrath burns everything around you in dark fire. Torment cuts it with blades twice a second. Dread Sunders it, and Dazes it when it hands over. Bulwark raises your Armor and hurts melee attackers. Penance makes you hit harder and heals you. Fervor raises your Critical Hit Chance and Damage.\n\nIn a fight the active aura gains 1 Zeal every 3 seconds, up to 5, and every Zeal makes it stronger. Zeal starts over at 0 with every new stage.\n\nOne aura stays on for good and keeps its Zeal. With two or three they take turns every 12 s in the order of the slots. Each switch releases the old aura with all its Zeal, and if no enemy is close the switch waits a moment so the release is not wasted.\n\nClick a slot to choose an aura, right click to empty it.", 
	"aura_choose": "Choose aura", "aura_bar": "Dark Auras", "aura_pick": "Aura for slot %d", "aura_slot_n": "Aura slot %d", "aura_clear": "Empty", 
	"aura_in_slot": "In rotation", "aura_live": "Burning now", "aura_kind": "Aura", "pn_notes": "Patch Notes", "opt_news": "Patch Notes", "tab_news": "What's New", "pn_title": "What's New", "pn_patch": "Patch %s", "pn_now": "Now:", "pn_cat_new": "New", "pn_cat_skin": "Skin", "pn_cat_change": "Change", "pn_cat_qol": "Quality of life", "pn_cat_balance": "Balance", "pn_cat_fix": "Fixes", "aura_counts": "Counts as an Art and an Area skill: everything that raises Art or Area damage raises its damage too.", 
	"rar_ultimate": "Ultimate", "err_minion_ult_have": "You already have this Ultimate Pet. Keep the print and trade it.", 
	"ult_pet_tip": "Ultimate Pet: only drops in Endless and stays at one star.", 
	"ult_pet_unknown": "An Ultimate Pet. It only drops in Endless. You can't pull it with Pet Stones.", 
	"ult_pet_info": "Ultimate Pets\nThey glow red and are the rarest pets in the game. You can't pull them, they only drop in Endless.", 
	"stone_sup_trade": "Until you claim it, you can trade it in the Trading House or on the Steam Market.", 
	"stone_support_ult": "Ultimate Support Stone", "stone_sup_drop_ult": "Only drops in Endless from stage 500 on. Claim it to use it.", 
	"stone_sup_trade_ult": "Until you claim it, you can trade it on the Steam Market (not in the Trading House).", 
	"shop_tab_doompack": "Doomcaller Pack", "shop_tab_special": "Special", "shop_new": "NEW", "shop_have_it": "OWNED", 
	"shop_foot_doompack": "Bought once for your whole account. The tome waits in your account until you use it.", 
	"shop_foot_special": "Buy as many as you like. Every hero you start with a tome uses one tome.", 
	"shop_doom_title": "Doomcaller Pack", "shop_doom_sub": "The new class, his Ultimate outfit and a head start.", 
	"shop_doom_cls": "Doomcaller class for your account", "shop_doom_skin": "Gilded Doomcaller (Ultimate outfit)", "shop_doom_vet": "1 Veteran's Tome", 
	"shop_doom_note1": "With the tome a new hero starts at level 70.", "shop_doom_note2": "Only for accounts with a level 70 hero.", 
	"shop_doom_have": "You already own the Doomcaller. The tome is under Special.", 
	"vet_name": "Veteran's Tome", "vet_sub": "Start a new hero right at level 70.", 
	"vet_l1": "Use it when you create a hero: he starts at level 70.", "vet_l2": "Gear, zones, difficulties and Zenith start fresh.", 
	"vet_l3": "Only for accounts with a level 70 hero.", "vet_l4": "A used tome is gone, even if you delete the hero later.", 
	"vet_have": "In your account: %d", "vet_locked": "Needs a level 70 hero", "vet_each": "Buy as many as you like", 
	"vet_start": "Start at level 70", "vet_need70": "You need a level 70 hero on your account", 
	"err_vet_none": "You have no Veteran's Tome. Get one in the Star Shop under Special.", 
	"err_vet_need70": "You need a level 70 hero on your account to use a Veteran's Tome.", 
	"err_shop_need70": "Only accounts with a level 70 hero can buy this.", 
	"aura_hint": "Your auras take turns every 12 s, in the order of their slots. Each switch releases the old aura with all its Zeal. With just one aura it stays on and keeps its Zeal. Right click empties a slot.", 
	"err_aura_slot_locked": "This aura slot opens at a higher level", "err_aura_level": "Your hero hasn't reached the level for this aura yet", 
	"err_class_weapon": "The Doomcaller can only wield maces", "err_stone_class": "Only the Doomcaller can use this skill, and he can't use any other", 
	"b_helm_doomcaller": "Hood", "b_shoulders_doomcaller": "Mantle", "b_chest_doomcaller": "Robe", "b_gloves_doomcaller": "Gloves", 
	"b_belt_doomcaller": "Sash", "b_pants_doomcaller": "Leggings", "b_boots_doomcaller": "Boots", 
	"aby_title_doomcaller": "of the Last Toll", 
	"core_elementalist": "Attunement  ·  Fire · Frost · Storm · Venom\nEvery element you cast tunes you to it for 8 s (+8% damage of that element). Tuned to all four you turn Prismatic: your next Power deals double damage and leaves every element's mark.", 
	"core_assassin": "Combo  %d / %d\nStrikes build Combo, Finishers spend all of it - the more, the harder they hit. Every point spent heals you for 1.2%% of Max HP.", 
	"tab_abil": "Abilities", "tip_abil": "Abilities  ·  key A", "tip_potion": "%s  ·  %d / %d charges\nUsed automatically below %d%% life  ·  key Q drinks one\nClick: auto-use  ·  key H", 
	"tip_potion_off": "%s  ·  %d / %d charges\nAuto-use is off  ·  key Q drinks one\nClick: auto-use  ·  key H", 
	"abil_locked": "Unlocks at level %d", "abil_level": "Level %d / %d", "abil_xp": "%d / %d kills to next level", "abil_max": "Maximum level", 
	"abil_bar": "Ability bar", "abil_basic": "Strikes", "abil_strong": "Powers", "abil_special": "Arts", 
	"abil_equip": "Equip", "abil_equip_tip": "Starts on its cooldown (%s s). An ability is never ready sooner by swapping it in.", "abil_equip_slot": "Equip in Art slot %d  ·  %s", "abil_empty": "empty", "abil_remove": "Remove from bar", 
	"abil_equipped": "On the bar", "abil_resting": "Not on the bar", "abil_kills": "%s / %s kills", 
	"abil_xp_tip": "Every enemy slain counts while this ability sits on the bar.", "abil_xp_tip_rest": "Resting: only abilities on the bar gain experience.", 
	"abil_xp_tip_max": "This ability has reached its maximum level.", 
	"abil_hint": "Every hero can use every skill. A skill is bound to weapon types, not to your class. Each slot takes one kind: slot 1 holds your main skill, a Strike. That is your basic attack, and it builds Mana. It always stays; you can only replace it with another Strike. Slot 2 takes a Power (it spends Mana), slots 3 and 4 Arts (long cooldowns). Slots 2–4 unlock at hero level 5, 10 and 20.\n\nClick a slot or a socket: you see every skill or support that fits. Every skill is unlocked from the start, it only needs its hero level and the right weapon. Each Skill Stone has up to three sockets for Support Stones; they open at stone level 1, 5 and 10. Stones in your slots slowly gain experience with every kill, up to level 20. Skills can't be deleted and keep their level for good.\n\nSupport Stones are the only stones that drop, from mini-bosses and bosses.", 
	"msg_ablvl": "%s is now level %d", "msg_new_ab": "New ability: %s", "msg_new_ab_slot": "New ability: %s  ·  press A to put it on your bar", "msg_potion": "Potion", 
	"cooldown": "Cooldown: %s s", 
	"level": "Level %d", "lvl_short": "Lv. %d", 
	"depth_wave": "%s %d-%d  ·  Wave %d/%d", "stage": "Stage", "boss": "BOSS", "elite": "Elite", 
	"tab_inv": "Character", "nav_inv": "Hero", "nav_skills": "Talents", "nav_abil": "Abilities", "nav_npc": "Workbench", "nav_minion": "Pets", "nav_stash": "Stash", "nav_world": "World", "nav_trade": "Trade", "sel_preview": "In action", "sel_asc_head": "How it plays", "sel_tag_knight": "The wall that never breaks.", "sel_how_knight": "Charge into the crowd and trade blows. Heavy plate soaks up the hits.|Every hit you take builds Resolve. Spend it all on one crushing Skullsplitter.|Best if you like to stand your ground and outlast everything.", "sel_tag_ranger": "Death from a distance.", "sel_how_ranger": "Kill them before they reach you. Arrows, snares, venom and powder.|Your arrows Mark the prey, and Deadeye cashes every Mark in.|Best if you like range and keeping the enemy at arm's length.", "sel_tag_mage": "Raw power, paper skin.", "sel_how_mage": "Lives and dies by spells. Fire, frost and lightning set each other off.|Melts whole packs at once, but can't take many hits.|Best if you want big numbers and flashy spells.", "sel_tag_monk": "Fists of stone, quick feet.", "sel_how_monk": "Pure physical damage. Strikes make the ground tremble under the enemy.|Quakes shatter it all for a heavy blow and give your Ki back.|Best if you like fast fights up close.", "sel_tag_assassin": "Strike first, strike last.", "sel_how_assassin": "Quick blades, venom and open wounds, with a shadow double at your side.|Strikes build Combo, Finishers spend it and heal you for every point.|Best if you like risk, dodges and huge hits.", "sel_tag_elementalist": "Master of all four.", "sel_how_elementalist": "Fire, frost, lightning and poison, and the only one who commands them all.|Cast all four to turn Prismatic: your next Power hits twice as hard.|Best if you love combos and want the highest ceiling.", "sel_rate_off": "Offense", "sel_rate_def": "Defense", "sel_rate_diff": "Difficulty", "nav_life": "Life Skills", "nav_paragon": "Zenith", "nav_log": "Log", "nav_loot": "Loot", "nav_rank": "Ranking", "nav_bestiary": "Bestiary", "nav_guide": "Guide", "nav_opt": "Settings", "tab_char": "Character Details", "details": "DETAILS", "details_tip": "All character values  ·  key C", 
	"inv_health": "Health", "inv_attack": "Attack", "inv_toughness": "Toughness", "inv_recovery": "Recovery", 
	"inv_stats_tip": "Attack: damage per second.\nToughness: your life after armor, magic resist and dodge against the enemies of this zone.\nRecovery: life per second.", 
	"itip_inv": "Double-click: equip", "itip_equip": "Click: select  ·  Double-click: unequip", "itip_smith": "Click: place on the anvil", "itip_gem": "Click: put it on the workbench", 
	"itip_sell": "X: sell (%s)", "itip_craft": "E: open in Crafting", "tip_wfit": "%s  ·  fits %d skills", "tip_wmiss_1": "1 skill on your bar needs another weapon", "tip_wmiss_n": "%d skills on your bar need another weapon", "tip_il_cap": "ITEM LVL", "itip_salvage": "Z: salvage  →  %s", "itip_lock": "L: lock", "itip_unlock": "L: unlock", "itip_locked": "Locked: cannot be sold", 
	"itip_loot": "Click: take", "itip_stash": "Click: move to the stash", "itip_chest": "Click: move to the backpack", 
	"sell_all_tip": "Sell every unlocked item in the backpack up to %s", "tab_life": "Life Skills", "tab_world": "World", "tab_opt": "Options", 
	"bless_type": "%s Charm", "bless_only": "%s only", "itip_bless_inv": "Click: choose a Charm slot", 
	"itip_bless_slot": "Click: select  ·  Double-click: take it out", 
	"bless_slot_locked": "Charm slot, opens at level %d", "bless_slot_empty": "Empty Charm slot  ·  click a charm in your backpack to place it here", 
	"bless_slot_n": "Slot %d", "bless_at_level": "Level %d", 
	"bless_choose": "Equip…", "bless_choose_tip": "Shows your Charm slots: pick the one this charm goes into", "bless_remove": "Take out", 
	"bless_pick_head": "CHOOSE A SLOT", "pick_empty": "Empty", "pick_swap": "Replace", "pick_no": "Not here", "pick_bless_same": "Worn elsewhere", "pick_bless_class": "Other class", 
	"pick_tip_empty": "Place the charm in this slot", "pick_tip_swap": "Swap with %s: it goes back to the backpack", 
	"ask_minion_use_any": "%s is a tradable item. Unlocking the pet consumes it for good. It can no longer be sold on the Steam Market.\nUnlock anyway?", 
	"ask_minion_use": "%s is a precious, tradable item. Unlocking the pet consumes it for good. It can no longer be sold on the Steam Market.\nUnlock anyway?", 
	"ask_sell_tradable": "%s is a valuable tradable item. Sell it for %s gold anyway?", 
	"ask_sell_gear": "%s is a rare find. Sell it for %s gold anyway?", "ask_salvage_gear": "%s is a rare find. Salvage it for %s anyway?", "ask_sell": "Sell", "ask_cancel": "Cancel", 

	"minion_type": "%s Pet Print", "pet_print": "%s Print", "min_unlock": "Unlock pet", "min_unlock_tip": "Uses the Print up and adds the pet to your collection", 
	"min_known": "Already unlocked", "min_known_tip": "Your account has already unlocked this pet.", "min_unlocked": "Unlocked", 
	"itip_minion_inv": "Double-click: claim this Print", "err_minion_known": "Your account has already unlocked that pet", "err_minion_item": "Claim the Print to unlock the pet", 
	"msg_minion_unlock": "Pet unlocked: %s", "msg_minion_star": "%s now has %d stars", 
	"pet_stars_tip": "Stars: %d / %d\nClaim another Print of this pet to add a star.", "pet_star_head": "Star bonuses", 
	"pet_star_note": "From 1 to 5 stars, your current star in gold. Every star after the first: +10% trick damage, healing, barriers, chances and stats, cooldowns 5% shorter, areas 10% wider.", 
	"pet_star_max": "Maximum stars reached", "pet_star_next": "Claim another Print of this pet for star %d.", 
	"pet_pull_title": "Pet Summoning", "pet_pull_1": "Pull ×1", "pet_pull_10": "Pull ×10", "pet_chance_line": "Legendary chance  [color=#%s][b]%s%%[/b][/color]", "pet_pity_line": "+2%% Legendary chance in %d pulls", 
	"pet_pull_tip": "Uses %d Pet Stone(s) and needs as many free inventory slots. Pets arrive as Prints in your inventory.", 
	"pet_pull_gold_tip": "Costs %s gold instead of Pet Stones and needs %d free inventory slot(s). Pets arrive as Prints in your inventory.", 
	"pet_pull_empty": "Your pulled pets show up here.", 
	"pet_odds": "Legendary chance: %s%%   ·   +2%% in %d pulls", 
	"pet_odds_tip": "Each pull: Legendary at the chance shown, Rare 20%, otherwise Uncommon.\nEvery 10 pulls without a Legendary add 2%. A Legendary sets it back to 1%.\nThe count is shared by all heroes on your account.", 
	"mat_pet_stone": "Pet Stone", "mat_pet_stone_tip": "Pet Stone\nPull a pet with it in the Pets window. Bosses have a 5% chance to drop one.", 
	"err_no_pet_stone": "Not enough Pet Stones: bosses drop them", "err_pet_no_space": "Not enough free inventory slots for the pets", 
	"err_minion_max": "This pet already has the maximum of 5 stars", 
	"ask_minion_star": "Claim %s? Your pet goes from %d to %d stars. The Print is used up for good. It can no longer be sold or traded.", 
	"min_claim": "Claim", "min_maxed": "Max stars", "min_claim_star_tip": "Uses the Print: your pet goes from %d to %d stars", 
	"min_star_have": "You own this pet: %d / %d stars. Claiming adds a star.", 
	"pk_cooldown": "Cooldown", "pk_damage": "Damage", "pk_shield": "Barrier", "pk_chance": "Chance", "pk_heal": "Healing", "pk_value": "Strength", 
	"pk_amount": "Resource", "pk_kill": "Heal", "pk_pool": "Magma", "pk_spores": "Spores every", "pk_fourth": "Freeze every", "pk_bite": "Bite", 
	"pk_art": "Heal per Art", "pk_big": "vs. big foes", "pk_res": "Resource back", "pk_seconds": "Cooldown cut", 

	"tab_auction": "Auction House", "tab_mail": "Mailbox", 

	"tab_trade": "Trading House", "npc_trading": "Trading House", "npc_trading_d": "Buy and sell items with other players", 
	"th_tab_market": "Market", "th_tab_mine": "My Listings", "th_tab_box": "Collect", "th_list_item": "List Item", 
	"th_search": "Search name, value, Sigil or seller", "th_kind_all": "All types", "th_rar_all": "All rarities", 
	"opt_discord": "Join our Discord", "opt_discord_tip": "News, help and other players. Come say hi!", "th_none_hint": "Try another category or clear the search.", "th_clear": "Clear filters", "th_cat_all": "All", "th_cat_weapon": "Weapons", "th_cat_armor": "Armor", "th_cat_jewelry": "Jewelry", "th_cat_sigil": "Sigils", "th_cat_pet": "Pets", "th_cat_pouch": "Pouches", "th_cat_rune": "Charms", "th_cat_gem": "Gems", "th_cat_mat": "Materials", "th_cat_key": "Keys", "th_cat_stone": "Stones", "th_sub_all": "Any slot", "th_collect_ready": "%d ready to collect", "th_kind_pet": "Pet Print", "th_kind_rune": "Rune", "th_kind_gem": "Gem", "th_kind_key": "Key", "th_kind_other": "Other", "th_kind_currency": "Currency", 
	"th_type_all": "All offers", "th_type_fix": "Fixed price", "th_type_auc": "Auction", 
	"th_cur_any": "Any currency", "th_cur_gold": "Gold", "th_cur_stars": "Flame Taz", 
	"th_sort_new": "Newest first", "th_sort_cheap": "Lowest price", "th_sort_dear": "Highest price", "th_sort_end": "Ending soon", 
	"th_results": "%d of %s results", "th_ilvl": "iLvl %d", "th_none": "Nothing here right now", 
	"th_offline": "The Trading House is not reachable right now.", 
	"th_sec_active": "Active listings  %d / %d", "th_sec_bids": "Auctions you lead", "th_sec_ended": "Recently sold", 
	"th_none_active": "Nothing on sale yet. Use List Item to sell something.", "th_none_bids": "You are not leading any auction.", 
	"th_none_ended": "Nothing sold yet.", "th_sold_tag": "Sold", 
	"th_d_buy": "Buy", "th_d_bid": "Place a bid", "th_d_mine": "Your listing", "th_by": "Sold by %s", "th_recent": "Recent sales", 
	"th_no_sales": "No sales yet.", "th_left": "Time left", "th_price": "Price", "th_start_bid": "Starting bid", "th_cur_bid": "Current bid", 
	"th_no_bids": "No bids yet", "th_min_bid": "Minimum bid", "th_buyout": "Buyout", "th_min": "Minimum", 
	"th_buy_for": "Buy for %s", "th_confirm_buy": "Confirm: %s", "th_buy_now": "Buy now · %s", "th_place_bid": "Place bid", 
	"th_cancel_listing": "Withdraw listing", 
	"th_note_relist": "A bought item can be listed again after 27 hours.", "th_note_has_bids": "Someone already bid, so this auction can't be withdrawn.", 
	"th_note_mine": "Withdrawn items go to your Collect box. The listing fee is kept.", "th_note_top": "You have the highest bid.", 
	"th_note_bid": "Your bid is paid now. If someone outbids you (by at least %d%%), it comes back to your Collect box.", 
	"th_avg": "Typical price (7 days)", "th_avg_none": "No sales in the last 7 days", "th_avg_btn": "Average", "th_optional": "optional", 
	"th_chart_none": "Not enough sales for a price history yet.", "th_chart_wait": "Loading prices…", "th_chart_pick": "Choose an item to see its prices.", 
	"th_l_type": "Type", "th_l_dur": "Duration", "th_l_cur": "Currency", "th_days": "%d days", "th_hours": "%dh", 
	"th_sell_none": "No item chosen", "th_sell_hint": "Pick one from your backpack or stash.", 
	"th_src_all": "Backpack and stash", "th_src_bag": "Only backpack", "th_src_stash": "Only stash", "th_pick_none": "Nothing here to list.", "th_pick_hint": "Backpack and stash · locked items can't be listed", 
	"th_fee_line": "Listing fee: %d%% of the %s (not refunded)", "th_fee_of_price": "price", "th_fee_of_start": "starting bid", "th_list_fee": "List Item  ·  fee %s %s", "th_steam": "Steam", "th_steam_tip": "Steam Market: list tradable items in your Steam Inventory, and your mailbox  ·  key U", 
	"th_box_gold_note": "Sales, refunds and returned bids land here.", "th_collect_btn": "Collect all", "th_box_head": "Ready to collect", "th_box_more": "…and %d more", "th_log_head": "Recent activity", 
	"th_log_none": "Nothing has happened yet.", "th_log_sold": "Sold", "th_log_bought": "Bought", "th_log_won": "Auction won", 
	"th_log_bid": "Bid placed", "th_log_outbid": "Outbid, bid returned", "th_log_refund": "Auction cancelled, bid returned", 
	"th_log_expired": "Expired", "th_log_held": "Sold, payment on hold", "th_log_reversed": "Sale reversed, item returned", "th_log_recalled": "Purchase recalled, refunded", "th_owe": "Owed from a reversed sale:", "th_log_released": "Payment released", 
	"th_held": "Being checked · paid out in %s", "th_log_reversed_lost": "Sale reversed, the buyer cheated", "th_log_owe_paid": "Debt paid from a sale", "err_th_level": "The Trading House opens at level 20.", "th_locked_note": "Buying and selling open at level 20. Until then you can look around.", "th_log_cancel": "Withdrawn", 
	"itip_th": "On the Trading House", "itip_th_sell": "Click: choose it to sell", "th_ok_list": "%s is now on sale.", "th_ok_cancel": "Listing withdrawn. Pick the item up under Collect.", 
	"th_ok_buy": "Bought! Pick it up under Collect.", "th_ok_bid": "Bid placed.", "th_ok_collect": "Collected.", 
	"err_th_gone": "That listing is no longer available.", "err_th_own": "That is your own listing.", 
	"err_th_not_yours": "That listing is not yours.", "err_th_locked": "Unlock the item first.", 
	"err_th_relist": "Bought items can be listed again after 27 hours.", "err_th_full": "You already have 10 listings.", "err_th_house_full": "The Trading House is packed right now. Try again in a little while.", 
	"err_th_price_low": "Prices start at 10,000 Gold or 10 Flame Taz.", "th_min_price": "%s or higher", "err_th_price_high": "The price is too high.", "err_th_currency": "The Trading House only takes Gold.", 
	"err_th_empty": "There is nothing to collect.", "err_th_bag_full": "Your backpack is full: the rest stays in the box.", 
	"err_th_has_bids": "Someone has already bid on it.", "err_th_no_buyout": "This auction has no buyout.", 
	"err_th_not_auction": "There are no auctions in the Trading House.", "err_th_bid_top": "You already have the highest bid.", 
	"err_th_bid_low": "Your bid is below the minimum.", "err_th_bid_buyout": "That is the buyout price or more. Buy it now instead.", 
	"err_th_buyout_low": "The buyout must be higher than the starting bid.", "err_th_type": "The Trading House only takes fixed prices.", 
	"err_th_dur": "Choose a duration.", "err_th_pick": "Choose an item.", "err_th_need_price": "Enter a price.", 
	"msg_th_take": "Collected from the Trading House", 
	"npc_auction_n": "Orlen", "npc_auction_role": "Auctioneer", "npc_auction_say": "Charms and beasts change hands here. What leaves my counter waits in your Steam Inventory.", 
	"npc_auction": "Auction House", "npc_auction_d": "List items on Steam", "npc_mail": "Mailbox", "npc_mail_d": "Collect your mail", 
	"auc_upload_head": "UPLOAD", "auc_upload": "Upload", "auc_place": "Place a tradable item to upload it.", "auc_ready": "Uploading takes the item out of your backpack.", 
	"auc_full": "Your auction house is full.", "auc_listed": "LISTED ITEMS  ·  %d / %d", "auc_received": "RECEIVED ITEMS  ·  %d", "auc_received_more": "RECEIVED ITEMS  ·  %d OF %d SHOWN", "auc_backpack": "BACKPACK  ·  %d TRADABLE", 
	"auc_select": "Select a listing to withdraw it.", "auc_withdraw": "Withdraw", "auc_withdraw_tip": "Takes the item out of your Steam Inventory and sends it to your mailbox", 
	"auc_pending": "Waiting for Steam to confirm this listing.", "auc_cooldown": "Can be withdrawn in %s", "auc_withdrawable": "Ready to withdraw.", 
	"auc_recv_ready": "Received via Steam: withdraw it to your mailbox.", "auc_uploaded": "%s uploaded to the auction house.", "auc_withdrawn": "Withdrawn: the item is waiting in your mailbox.", 
	"auc_my_inv": "My Inventory", "auc_my_inv_tip": "Opens your Steam Inventory", "auc_buy": "Buy Items", "auc_buy_tip": "Opens the Steam Community Market for this game", 
	"auc_no_steam": "This opens Steam once the game has its store page.", 
	"auc_help": "Listed items leave the game and sit in your Steam Inventory, where you can trade or sell them. Place a tradable item in the slot and press Upload, up to %d at a time. Items traded to you appear under Received Items. Withdrawing sends the item to your mailbox after a short cooldown.\n\nOnly items marked Tradable can be uploaded: Charms (take a worn one out of its slot first) and pets of every rarity.\n\nWithdraw all brings back everything that is ready at once, in one letter.", 
	"auc_proto": "Prototype: Steam is not connected yet. Uploads are kept in a local test inventory inside your save.", 
	"itip_auction": "Click or drag: place it in the upload slot", "itip_auction_no": "Not tradable", "itip_mail": "Collect the letter to take this", "itip_listed": "Listed in the Auction House", 
	"err_auction_not_tradable": "This item cannot be traded.", "err_auction_full": "Your auction house is full.", 
	"err_auction_gone": "That listing is no longer yours.", "err_auction_pending": "Steam has not confirmed this listing yet.", "err_auction_cooldown": "It cannot be withdrawn yet.", 
	"err_auction_failed": "The auction house did not respond. Try again.", 
	"err_trade_hold": "This item was found recently and can't be listed yet.", "err_trade_hold_t": "Freshly found: it can be listed in %s.", 
	"err_trade_review": "Listing is paused for a few minutes while your recent play is checked.", "tip_trade_hold": "Tradable in %s", 
	"auc_withdraw_all": "Withdraw all (%d)", "auc_withdraw_busy": "Withdrawing %d/%d", "auc_withdraw_busy_stop": "Withdrawing %d/%d · Stop", "auc_withdraw_stopping": "Stopping…", "auc_withdrawn_n": "Back in your mailbox: %d", "err_auction_none": "Nothing is ready to withdraw.", "mail_claim_all": "Claim all", "err_mail_space_all": "Not enough room: %d items, %d free slots. Claim one letter to take what fits.", "mail_took_part": "Backpack full. %d items are still in this letter.", "mail_take_hint": "Click an item to take just that one.", "mail_steam_back": "Back from Steam", "mail_steam_back_d": "Everything you took back from Steam, in one letter. Claim it all, or click an item to take just that one.", 
	"bench_cube": "The Cube", "bench_cube_d": "Roll lasting power, stage by stage", "npc_cube": "The Cube", "cube_stage": "Stage %d", "cube_stage_of": "Stage %d of %d", "cube_start": "Unlock stage 1 to start", "cube_charm_stage": "Charm effect", "cube_rolling": "The Cube is turning…", "cube_next": "Unlock this stage to roll it.", "cube_later": "Opens after the stages before it.", "cube_fixed": "Locked forever", "cube_open": "You can reroll this stage", "cube_roll": "Reroll", "cube_roll_tip": "Rolls stage %d again: a new stat with a new value replaces the old one.", "cube_up": "Unlock stage %d", "cube_maxed": "All stages unlocked", "cube_have": "You have", "cube_list_stats": "What stage %d can roll", "cube_list_charms": "Charm effects stage %d can roll", "cube_charm_once": "The same effect only counts once", "ask_cube_up": "Unlock stage %d? Stage %d is then locked forever and can't be rerolled anymore:\n%s", "ask_cube_reroll": "Reroll %s? It's gone for good if you do.", "err_no_cube_taz": "Not enough Cube Taz. Bosses and mini-bosses drop them in pouches.", "err_cube_max": "All 30 stages are unlocked.", "err_cube_none": "Unlock stage 1 first.", "err_cube_reset_low": "You can reset the Cube from stage 2 on. On stage 1 just reroll.", "err_cube_changed": "The Cube changed in the meantime. Take another look.", "mat_cube_taz": "Cube Taz", "mat_cube_taz_tip": """Cube Taz
Unlocks and rerolls the stages of the Cube at Hadrik. Bosses and mini-bosses drop them in pouches, and Hadrik's Crafting Shop sells them for 5 Flame Taz each.""", "pouch_cube_2": "Pouch of 2 Cube Taz", "pouch_cube_5": "Pouch of 5 Cube Taz", "wd_pouch_cube": "Cube Taz Pouch", "wd_pouch_cube_tip": "Holds 2 or 5 Cube Taz (the one with 5 from Dusk on). Bosses and mini-bosses drop it. Tradable on the Steam Market.", 
	"cube_new_value": "New random stat", "cube_new_charm": "New charm effect", "cube_lock_t": "Stage %d is locked forever", "cube_lock_d": "You keep this value forever. It can't be rerolled anymore.", "cube_cost": "Cost", "cube_info": "How The Cube works", "cube_info_d": "• Every hero has his own Cube with 30 stages.\n• Each stage rolls a random stat with a random value. Stages 10, 20 and 30 roll a charm effect.\n• You can reroll the newest stage as often as you like. Each reroll gives a new stat and a new value.\n• Unlocking the next stage locks every stage before it forever.\n• Higher stages roll stronger values and better tiers.\n• From stage 2 you can reset the whole Cube for 3 Cube Taz. All stages are gone and you start again at stage 1.", "cube_reset": "Reset", "cube_reset_tip": "Reset the whole Cube for %d Cube Taz. Possible from stage %d.", "cube_reset_t": "Reset the whole Cube?", "cube_reset_d": "All %d stages and their values are gone for good. You start again at stage 1.", "cube_reset_warn": "This can't be undone!", "cube_reset_done": "The Cube was reset.", "xp2_badge": "2× XP", "xp2_tip": "Double XP Event: you get double XP while playing until you reach level 70.", "xp2_msg": "Double XP Event! Double XP until level 70.", "mail_empty": "There is no mail.", "mail_claim": "Claim", "mail_claimed": "Claimed", "mail_delete": "Delete", "mail_delete_sure": "Really delete?", 
	"mail_delete_tip": "Remove this letter from your mailbox.", "err_mail_has_items": "Claim the items first. Then you can delete this letter.", "mail_gone_in": "deleted in %s", "mail_delete_tip_full": "This letter still holds items or gold. Deleting it throws them away. Click twice to delete.", 
	"mail_delete_read": "Delete read", "mail_delete_read_tip": "Remove every letter you have already claimed, and letters with nothing attached.", 
	"err_mail_space": "Not enough backpack space to claim this mail.", 
	"err_no_mail": "Couldn't claim the mail. Please try again.", "err_mail_claimed": "Already claimed", 
	"mail_from_auction": "Auction House", "mail_from_system": "Dungekon Online", "tip_mail": "You've got mail", 
	"mail_withdrawn": "Withdrawn listing", "mail_withdrawn_d": "Your item is back from your Steam Inventory. Claim it to put it in your backpack.", 
	"mail_received": "Item received", "mail_received_d": "An item from your Steam Inventory has arrived. Claim it to put it in your backpack.", 
	"mail_upload_failed": "Upload failed", "mail_upload_failed_d": "Steam did not accept the item. Here it is back.", 
	"mail_overflow": "A find for you", "mail_overflow_d": "Your backpack and your loot pile were full, so this find was sent here instead.", 
	"mail_spare_minions": "Spare pets", "mail_returned": "Returned items", "mail_returned_d": "These items were sent back to you. Claim them to put them in your backpack.", "mail_spare_minions_d": "Pets are items now: using one unlocks the pet. These are the extra copies a hero of yours had found. Legendary ones come as items, ordinary ones as their worth in gold.", 
	"mail_stash_merge": "From your stashes", "mail_stash_merge_d": "All your heroes share one stash now. These items did not fit into it.", 
	"mail_test": "A test letter", "mail_test_d": "Sent from the developer console.", 
	"msg_mail": "You've got mail", "msg_mail_n": "%d items are waiting in your mailbox.", "msg_auction_sold": "An item you listed in the auction house was sold or traded.", 
	"msg_auction_sold_n": "%d items you listed in the auction house were sold or traded.", "msg_auction_recv": "Received items are waiting to be claimed at the auction house.", 
	"msg_account_merged": "Your heroes now share gold, materials, keys, the stash, Life Skills and the mailbox.", 
	"err_bless_class": "This Charm belongs to another class", "err_bless_level": "Charm slots open at level 10", 
	"err_bless_same": "You already wear this Charm", "err_bless_locked": "This slot is still locked", 
	"err_bless_full": "All slots are taken: pick the slot to replace", "err_bless_fixed": "Charms and pets can't be upgraded, socketed, salvaged or corrupted", 
	"msg_bless": "Charm found: %s", "msg_bless_big": "RUNE!", 
	"rar_kon": "KON", "msg_kon": "KON item found: %s", "msg_kon_big": "KON!", "tip_kon": "KON Effect", 
	"tip_kon_rules": "Tradable  ·  stays as it is:\ncan't be upgraded, socketed or salvaged", 
	"tip_kon_req": "No level required", 
	"err_kon_fixed": "KON items stay as they are: they can't be upgraded, socketed, reforged, corrupted or salvaged", 
	"tut_count": "Step %d of %d", "tut_skip": "Skip tour", "tut_next": "Next", "tut_lets_go": "Show me", "tut_start_btn": "Start the adventure", "tut_do_it": "Your turn!", 
	"tut_name": "Mira", "guide_search": "Search the guide…", "guide_none": "Nothing found.", "tut_role": "Your guide", "guide_mira_hi": "Pick a topic and I'll explain it. Or let me show you around again.", "guide_mira_btn": "Start the tour", 
	"tut_skipped": "Tour skipped. Mira is waiting in Options if you want it later.", "tut_restart": "Take the tour with Mira", "tut_restart_tip": "Mira shows you around again", 
	"tut_welcome_t": "Hi, I'm Mira!", "tut_welcome_d": "Welcome to Dungekon. Your hero fights on their own, right here on your taskbar. Every stage has a few [b]waves[/b] of monsters and a [b]boss[/b] at the end.\nBefore we head out, let me show you around. It only takes a minute.", 
	"tut_open_talents_t": "Your Talents", "tut_open_talents_d": "Every level gives you a talent point. Click [b]Talents[/b] down there (or press [b]T[/b]).", 
	"tut_pick_board_t": "Pick your first board", "tut_pick_board_d": "Talents sit on star boards. Your first slot holds a [b]Main Board[/b]. Click one to have a look, each plays a bit differently.", 
	"tut_take_board_t": "Take it", "tut_take_board_d": "Like it? Click [b]Take this board[/b]. Want a different one? Go back and pick again, you can change it later anyway.", 
	"tut_spend_point_t": "Your first point", "tut_spend_point_d": "Now click one of the talents in the first row. Right-click takes a point back. The next rows open up as you spend more points.", 
	"tut_open_abil_t": "Your abilities", "tut_open_abil_d": "Nice! Next up, click [b]Abilities[/b] (or press [b]A[/b]).", 
	"tut_abil_info_t": "Skills", "tut_abil_info_d": "Your hero casts these on their own. Your first skill is already slotted. New skills and slots unlock as you level up, double-click a skill to slot it. Later you can add supports to make a skill stronger.", 
	"tut_open_inv_t": "Your gear", "tut_open_inv_d": "Monsters drop gear all the time. Click [b]Character[/b] (or press [b]I[/b]).", 
	"tut_inv_info_t": "Equip and clean up", "tut_inv_info_d": "[b]Double-click[/b] an item to equip it. Click it for more, like [b]Sell[/b] or [b]Salvage[/b]. Salvaging gives Ash and Small Taz for crafting. The border color shows how rare an item is.", 
	"tut_open_map_t": "The world map", "tut_open_map_d": "Click [b]World map[/b] (or press [b]W[/b]).", 
	"tut_map_info_t": "Where to fight", "tut_map_info_d": "Pick any stage you have unlocked. Each one shows what drops there. Later you unlock harder difficulties with better loot.", 
	"tut_open_bench_t": "Workbench", "tut_open_bench_d": "Now click the [b]Workbench[/b] down there. This is where your gear gets better.", 
	"tut_bench_info_t": "Your Workbench", "tut_bench_info_d": "All your tools sit in here. Crafting, upgrades, gems, alchemy and Sigils. Let's start with the one you'll use the most.", 
	"tut_open_craft_t": "Crafting", "tut_open_craft_d": "Click [b]Crafting[/b] at the Blacksmith.", 
	"tut_craft_info_t": "Make your gear stronger", "tut_craft_info_d": "Put your weapon or any gear piece in here. You can craft new values onto it or reroll the ones you don't like.\nEvery craft costs [b]Small Taz[/b] and [b]Ash Dust[/b]. Small Taz drops from monsters. Ash Dust drops too, and you get lots of it by salvaging gear you don't need.", 
	"tut_tour_minion_t": "Pets", "tut_tour_minion_d": "Pets fight at your side. Collect them with Pet Stones and pick the one you want to take along.", 
	"tut_tour_stash_t": "Stash", "tut_tour_stash_d": "Extra room for everything you want to keep. The search finds things fast.", 
	"tut_tour_trade_t": "Trading House", "tut_tour_trade_d": "Buy and sell with other players, from level 20. The Steam Market is in here too, for tradable items like pouches, from level 1. Selling there needs the Steam Trading License from the Star Shop.", 
	"tut_guide_t": "If you ever get stuck", "tut_guide_d": "Open [b]Options[/b] and click the [b]Game Guide[/b]. I explain every system in there, and I can show you this tour again.", 
	"tut_start_t": "You're ready!", "tut_start_d": "That's all you need for now. Your hero is itching to go. Good luck out there!", 
	"pouch_small_500": "Pouch of 500 Small Taz", "pouch_small_1000": "Pouch of 1,000 Small Taz", "pouch_small_5000": "Pouch of 5,000 Small Taz", 
	"pouch_flame_3": "Pouch of 3 Flame Taz", "pouch_flame_6": "Pouch of 6 Flame Taz", "pouch_flame_9": "Pouch of 9 Flame Taz", "pouch_flame_15": "Pouch of 15 Flame Taz", "pouch_pet_5": "Pouch of 5 Pet Stones", "pouch_pet_10": "Pouch of 10 Pet Stones", 
	"sigil_name": "%s Sigil", "slot_sigil": "Sigil", "tip_sigil_bound": "Sigil: %s (%s)", "sigil_type": "%s Sigil · %s", "sigil_for": "Made for %s, every class can use it", "sigil_for_all": "For every class", "sigil_tip": "Bind it to a Rare item of this slot at the workbench. The item keeps all its values, gets this effect and takes the Sigil's rarity. A new Sigil replaces the old one.", "sigil_cost": "Binding: %s Small Taz", "sigil_hint": "Double-click to bind it.", "npc_sigil": "Bind Sigils", "bench_sigil": "Sigil Binding", "bench_sigil_d": "Bind a Sigil into a Rare item", "sigil_inv": "Backpack: pick a Rare item and a Sigil", "sigil_btn": "Bind Sigil", "sigil_place": "Pick a Rare item", "sigil_place_sigil": "Now pick a Sigil", "sigil_cost_have": "%s Small Taz (you have %s)", "sigil_fits": "Fits into: %s", "sigil_say_idle": "Bring me a Rare item and a Sigil. I'll bind them for good.", "sigil_say_ready": "A fine match. Shall I bind it?", "sigil_say_poor": "I need more Small Taz for this one.", "sigil_say_wrong": "Those two don't belong together. Look at the slot.", "sigil_say_replace": "This item already carries a Sigil. The old one breaks when I bind the new one.", "sigil_say_done": "Done. Feel that? It's part of the item now.", "sigil_what": "How Sigils work", "sigil_what_d": "Sigils are rare: every kill has its own small chance, elites and bosses a bigger one. Legendary from Normal zone 2, Mythic from Dusk, Primal from Bloodmoon. Each one holds one special effect. Bind it into a Rare item of the same slot: the item gets that effect and the Sigil's rarity. Mythic and Primal Sigils also add fixed values on top. Sigils can be traded in the Trading House and on the Steam Market.", "sigil_buy_title": "Random Sigil", "sigil_buy_desc": "Legendary %s · Mythic %s · Primal %s", "sigil_buy_btn": "%s Flame Taz", "msg_sigil_bought": "You got the %s", "msg_sigil_bound": "%s bound", "msg_sigil_find": "Sigil found: %s", "mail_sigil_full": "Sigil", "mail_sigil_full_d": "Your bags were full when this Sigil dropped, so we kept it safe for you here. Claim it to put it in your backpack.", "err_sigil_unknown": "Unknown Sigil", "err_sigil_not_gear": "Sigils only go into gear", "err_sigil_need_rare": "A Sigil only binds into a Rare item", "err_sigil_wrong_slot": "This Sigil is for another slot", "err_sigil_wrong_class": "This Sigil is for another class", "err_sigil_same": "That item already carries this Sigil", "err_no_sigil": "Pick a Sigil first", "err_sigil_equip": "Sigils aren't worn. Bind one into a Rare item at the workbench", "err_no_flame": "Not enough Flame Taz", "err_craft_t0_shiny": "Only Shiny Rare items can get T0 values", 
	"wd_sig_legendary": "Legendary Sigil", "wd_sig_mythic": "Mythic Sigil", "wd_sig_primal": "Primal Sigil", "wd_sig_tip": "Bind it to a Rare item of the same slot at the Workbench. Sigils are tradable.", 
	"cr_tab_tools": "Tools", "tool_head": "Hadrik's tools. Each one is used up on this item.", "tool_have": "You have %s", "tool_use": "Use", "tool_buy_btn": "%s Flame Taz", "mat_tool_reroll": "Fate Stone", "mat_tool_purify": "Purifying Salt", "mat_tool_unbind": "Sigil Breaker", "mat_tool_reroll_tip": "Fate Stone\nRerolls every value on an item inside its tier. Which values it has, their tiers and T0 values stay. Hadrik sells it in his Crafting Shop for 5 Flame Taz. Use it at the Workbench under Crafting, tab Tools.", "mat_tool_purify_tip": "Purifying Salt\nRemoves a corruption from an item, so you can corrupt it again and try for something better. Hadrik sells it for 5 Flame Taz. Use it at the Workbench under Crafting, tab Tools.", "mat_tool_unbind_tip": "Sigil Breaker\nTakes the Sigil off an item. The Sigil breaks and is gone, the item is a plain Rare again. Hadrik sells it in his Crafting Shop for 5 Flame Taz. Use it at the Workbench under Crafting, tab Tools.", "tool_tool_reroll_d": "Rerolls every value inside its tier. Which values it has, their tiers and T0 values stay.", "tool_tool_purify_d": "Removes the corruption, good or bad. You can corrupt the item again afterwards.", "tool_tool_unbind_d": "Takes the Sigil off. The Sigil breaks and is gone, the item is a plain Rare again.", "tool_tool_reroll_ask": "Reroll every value on %s inside its tier? The old values are gone.", "tool_tool_purify_ask": "Remove the corruption from %s? Its corrupted bonus goes with it.", "tool_tool_unbind_ask": "Take the Sigil off %s? %s breaks and is gone for good.", "tool_done_tool_reroll": "Values rerolled", "tool_done_tool_purify": "Corruption removed", "tool_done_tool_unbind": "Sigil broken off", "msg_tool_bought": "%s bought", "err_tool_unknown": "Unknown tool", "err_tool_not_gear": "Tools only work on gear", "err_tool_nothing": "Nothing on this item can be rerolled", "err_tool_not_corrupt": "This item isn't corrupted", "err_tool_no_sigil": "This item carries no Sigil", "err_no_tool": "You don't have this tool. Hadrik sells it in his Crafting Shop for 5 Flame Taz", "sigil_ask": "Bind %s into %s?\n\nThe Sigil is used up and stays on this item for good. The item keeps all its values and takes the Sigil's rarity. Only a Sigil Breaker from Hadrik takes it off again, and then the Sigil breaks.", "sigil_ask_replace": "This item already carries %s. It breaks when the new Sigil goes in.", 
	"err_tool_corrupted": "Remove the corruption first", "err_craft_t0_none": "No T1 value yet. Craft a value up to T1 first.", 
	"cr_tab_up": "Upgrade", "cr_up_btn": "Upgrade", "cr_up_text": "Every level makes the base value and all values %d%% stronger. If it fails, only the Flame Taz are gone.", "cr_up_max": "This item is fully upgraded to +12.", "err_upg_not_gear": "Only gear can be upgraded", "rit_continue": "Continue", "rit_wait": "No answer from the server yet", "rit_chance": "Chance: %s", "rit_ok": "Success!", "rit_fail": "Failed", "rit_up_ok": "The item is now +%d", "rit_up_fail": "The Flame Taz are gone. The item stays +%d.", "rit_t0_fail": "The value stays T1 and the Flame Taz are gone.", 
	"rit_greater": "Greater value", "rit_before": "before: %s", "rit_up_stay": "The item stays +%d", "rit_t0_stay": "The value stays T1", "tip_up_cap": "UPGRADE", 
	"cr_up_whole": "Upgrading strengthens the whole item: its base value and every value on it. You don't pick a single value here.", "cr_tools_whole": "Tools work on the whole item, not on a single value.", 
	"bench_cshop": "Crafting Shop", "bench_cshop_d": "Sigils and tools for Flame Taz", "npc_cshop": "Crafting Shop", "npc_cshop_d": "Sigils and tools for Flame Taz", "cshop_sub": "Hadrik's wares: a random Legendary Sigil and his two tools. Everything costs Flame Taz.", "cshop_sigil_d": "A random Legendary Sigil for any slot.", "filter_all": "All", "cr_filter_none": "No %s in your gear or backpack.", "sigil_filter": "Show only:", "sigil_filter_n": "%s: %d Rare items, %d Sigils", "sigil_filter_hint": "Pick a slot to see only its gear and Sigils.", "sigil_slot_for": "For %s", 
	"cshop_leg_only": "Always Legendary", 
	"cshop_leg_note": "Mythic and Primal only drop from monsters", 
	"stash_sigils": "Sigils", "stash_buy_pocket": "Buy pocket", "shop_sigil": "Sigil pocket", "shop_sigil_d": "%d places just for Sigils, on top of your stash pages.", "err_sigil_stash_full": "Your Sigil pockets are full", "cshop_sigil_name": "Random Legendary Sigil", "cshop_sigil_info": "A random Legendary Sigil for any slot. Bind it at Tobin or sell it to other players. Mythic and Primal Sigils only drop from monsters.", 
	"th_f_value": "Any value", "th_f_up_any": "Any upgrade", "th_f_up": "+%d or higher", 
	"st_capped": "%s (max %s)", "shop_tab_supporter": "Supporter", "shop_sup_title": "Supporter Pack", "shop_sup_sub": "Everything the Star Shop sells, unlocked at once and for good.", "shop_sup_cls": "All %d classes", "shop_sup_skins": "All %d outfits for every class", "shop_sup_comps": "All %d Companions", "shop_sup_pages": "%d extra stash pages", "shop_sup_pockets": "%d Charm pockets and %d Sigil pockets", "shop_sup_market": "Steam Trading License", "shop_sup_worth": "Worth %s Stars on their own", "shop_sup_credit": "−%d%% for what you already own", "shop_sup_thanks": "Thank you for supporting Dungekon Online!", "shop_foot_supporter": "Once per account, for every hero. Classes, outfits and Companions that come later are yours too.", 
	"endless_top": "To furthest stage", "endless_box_hp": "Monster life", "endless_box_dmg": "Monster damage", "endless_box_il": "Item level", "endless_progress": "Furthest: Endless-%d of %d", "uber_also": "The boss also drops", "uber_drop_note": "Like the Bloodmoon boss of 10-7", "endless_drop_note": "Endless-%d  ·  only Rare gear, Mythic and Primal Sigils", "uber_reward_head": "Daily reward", "uber_reward_sure": "Sure drop, once a day per account", "uber_reward_ready": "Ready today", "uber_reward_done": "Taken today, back in %s", 
	"th_f_pick": "Choose value %d", "th_g_attr": "Attributes", "th_g_dmg": "Damage", "th_g_vs": "Damage vs", "th_g_def": "Defense", "th_g_sus": "Sustain", "th_g_util": "Utility", 
	"loot_salvage_all_btn": "Salvage all", 
	"sigil_becomes": "Becomes %s", 
	"sigil_lock_t": "Can't be traded anymore", 
	"sigil_lock_d": "The Sigil is locked to this item for good.", 
	"sigil_breaker_note": "Only a Sigil Breaker from Hadrik takes it off again, and then the Sigil breaks.", 
	"th_src_mats": "Materials", 
	"th_search_short": "Search", 
	"diff_locked2": "Unlocks when you defeat the last boss (stage %d-%d) on %s.", 
	"loot_keep_better": "Better than what you wear", 
	"loot_sum_none": "Nothing is sold on its own.", 
	"loot_sum_sell": "Sold:", 
	"loot_sum_salv": "Salvaged:", 
	"loot_sum_other": "other classes' gear", 
	"loot_sum_keep": "Kept anyway:", 
	"loot_sum_better": "better than your gear", 
	"loot_sum_il": "item level %d+", 
	"loot_sum_vals": "%d chosen values", 
	"loot_sum_warn": "Careful: every Rare gets sold. Set something under Never auto-sell.", 
	"loot_keep_head2": "Always keep", 
	"loot_up_short": "Upgrades", 
	"loot_vals": "Values …", 
	"loot_vals_n": "Values (%d)", 
	"loot_below": "below", 
	"loot_all": "all", 
	"loot_adv_head": "Advanced settings", 
	"loot_rules_btn": "Loot filter …", 
	"loot_rules_btn_n": "Loot filter (%d rules)", 
"cr_edmg2": "+(%s)%% Damage: %s (random)", "th_il_tile": "iLvl %s", "th_sub_weapon": "Every weapon", "th_more": "More filters", "th_more_il": "Item level", "th_more_price": "Price", "th_more_gold": "Gold, from / to", "th_more_vals": "More stats", "th_more_need": "Needs", "th_more_all": "All stats", "th_more_min": "At least %d", "th_more_special": "Special", "th_more_fl_sh": "Shiny", "th_more_fl_t0": "With T0", "th_more_fl_sig": "With Sigil", "th_more_fl_aby": "Abyssal", "th_more_soc": "Sockets", "th_more_any": "Any", "th_more_from": "From %s", "th_more_clear": "Clear these filters", "th_more_done": "Done", "th_more_gear_only": "Item level, stats, special and sockets only work for weapons, armor and jewelry.", "th_sort_il_hi": "Highest item level", "th_sort_il_lo": "Lowest item level", "opt_wiki": "Wiki", "opt_wiki_tip": "Items, skills, Sigils and the build planner", "multi_ask_more": "and %d more", "multi_salv_no": "Charms, Sigils and pets can only be sold", "err_multi_no": "Pouches, stones and material packs can't be selected", "lf_for": "For", "lf_k_gear": "Gear", "inv_more": "More", "inv_more_tip": "Open all pouches, or sell Charms and Sigils of one rarity from your bag.", "inv_open_pouches": "Open all pouches (%d)", "inv_sell_bless": "Sell %s Charms (%d, %s gold)", "inv_sell_sigil": "Sell %s Sigils (%d, %s gold)", "ask_sell_bless": "Sell %d %s Charms from your bag for %s gold?\nCharms in your stash stay.", "ask_sell_sigil": "Sell %d %s Sigils from your bag for %s gold?\nSigils in your stash stay.", "lf_trade_items": "Items", "lf_trade_pick": "%d picked (none picked = all of the rarity)", "lf_trade_clear": "Clear", "cube_ult_reset_tip": "Reset the red stages for %d Ultimate Cubes. Your 30 stages stay.", "lf_k_sigil": "Sigils", "lf_k_charm": "Charms", "lf_trade_note": "Only for new drops. Sigils and Charms already in your bag or stash stay where they are.", "lf_plus": "Plus (+ / T0)", "lf_plus_note": "Plus gear is upgraded or has a T0 value. It is only sold by a rule with Plus: Yes or with a + range, for example +4 and up.", "lf_sum_plus": "only Plus", "lf_sum_notplus": "no Plus", "lf_k_kon": "KON items", "lf_kon_salv": "KON items can't be salvaged", "lf_kon_items": "KON items", "lf_kon_slot_hint": "This rule covers every KON item here. Pick one slot above to choose single KON items.", "lf_kon_pick": "Click KON items to pick them. None picked = every KON item on this slot. Picked: %d", "lf_sum_kon_all": "all", "lf_sum_kon_n": "%d picked", "lf_help_title": "How the loot filter works", "lf_help_1": "Every new piece of gear is checked against your rules from top to bottom.", "lf_help_2": "The first rule that fits decides: Keep, Sell or Salvage. The rules below it don't count for that piece.", "lf_help_3": "So put Keep rules for good gear at the top and broad Sell or Salvage rules below them.", "lf_help_4": "Gear no rule fits follows the rarity switches in the loot window.", "lf_help_5": "Upgraded gear and anything with T0 is never sold or salvaged. Shiny gear and KON items only go if a rule made for them says so (Shiny: Yes, or a KON rule).", "lf_help_6": "If the loot window is full, gear a Keep rule wants pushes out the oldest piece that no Keep rule protects.", "lf_help_7": "Copy code shares your whole filter. The saved filters on the right stay on this PC.", "lf_help_ex": "Example: 1. Keep · Ring · Crit Chance T2. 2. Sell · All jewelry. A ring with Crit Chance T1 stays, every other ring and necklace is sold.", "lf_help_close": "Click anywhere to close", "th_cat_support": "Support Skills", "lf_protect": "Upgraded gear and anything with T0 is never sold or salvaged. Shiny gear and KON items only go if a rule made for them says so (Shiny: Yes, or a KON rule).", "lf_tier_hint": "Tier or better", "lf_stat_bad": "Red values never roll on this slot, so this rule can't match them.", "lf_no_values": "Optional: only items with these values", "lf_preview": "Fits %d of the %d items in your backpack and loot right now", "multi_btn_sub": "Sell or salvage many at once", "shop_sup_have": "yours: %s", "shop_sup_have_x": "already yours", "multi_btn": "Select", "multi_done": "Done", "multi_none": "Click items to select them", "multi_n": "%d selected", "multi_sell": "Sell (%s gold)", "multi_salv": "Salvage", "multi_ask_sell": "Sell %d items for %s gold?", "multi_ask_salv": "Salvage %d items?\nYou get: %s", "multi_ask_rare": "Careful, %d of them are valuable:", "tab_lfilter": "Loot Filter", "lf_count": "%d / %d rules", "lf_new": "+ New rule", "lf_copy": "Copy code", "lf_paste": "Paste code", "lf_clear": "Delete all", "lf_clear_ask": "Delete all rules of this filter?", "lf_hint": "Checked from top to bottom: the first rule that fits a new item decides. Items no rule fits follow the rarity switches.", "lf_empty": "No rules yet. Add one, or paste a code someone shared.", "lf_act_0": "Keep", "lf_act_1": "Sell", "lf_act_2": "Salvage", "lf_action": "Action", "lf_slot": "Slot", "lf_any_slot": "Any slot", "lf_armor": "All armor", "lf_jewelry": "All jewelry", "lf_rarity": "Rarity", "lf_any": "Any", "lf_il": "Item level", "lf_il_from": "from", "lf_il_to": "to", "lf_off": "Off", "lf_sock": "Sockets", "lf_none": "None", "lf_shiny": "Shiny", "lf_sigil": "Sigil", "lf_yes": "Yes", "lf_no": "No", "lf_better": "Only if better than what you wear", "lf_values": "Values", "lf_pick": "Choose value", "lf_need": "Needs", "lf_need_all": "all", "lf_need_n": "at least %d", "lf_save": "Save rule", "lf_cancel": "Cancel", "lf_delete": "Delete rule", "lf_new_title": "New rule", "lf_edit_title": "Rule %d", "lf_saved": "Saved filters", "lf_saved_hint": "Save: keeps the current filter here.", "lf_saved_hint2": "Load: switches to it right away.", "lf_load": "Load", "lf_store": "Save", "lf_slot_empty": "Empty", "lf_slot_name": "Filter %d", "lf_copied": "Code copied", "lf_loaded": "Filter loaded", "lf_stored": "Filter saved", "lf_bad_code": "That code doesn't work", "lf_salv_note": "Without the Salvage life skill this sells instead", "lf_sum_all": "(all)", "lf_sum_n": "(%d of %d)", "lf_sum_nosock": "no sockets", "lf_sum_sock": "%d+ sockets", "lf_sum_shiny": "shiny", "lf_sum_notshiny": "not shiny", "lf_sum_sigil": "with Sigil", "lf_sum_nosigil": "without Sigil", "lf_sum_better": "better than worn", "err_lf_bad": "That rule doesn't work", "err_lf_max": "A filter holds up to 100 rules", 
	"loot_rule_any_slot": "Any slot", 
	"loot_rule_any_val": "Any value", 
	"loot_rule_any_tier": "Any tier", 
	"loot_rule_any_il": "Any level", 
	"loot_rule_add": "Add rule", 
	"loot_rule_none": "No rules yet. Pick a slot, a value or an item level above and add it.", 
	"err_sell_rule_empty": "Pick a slot, a value or an item level first.", 
	"loot_rule_pick_val": "Pick a value", 
	"bench_fuse": "Sigil Fusion", "bench_fuse_d": "Fuse 100 Sigils into a rarer one", "npc_fuse": "Fuse Sigils", "fuse_full": "You already picked %s Sigils", "fuse_not_enough": "Only %s here. You need %s", "fuse_ask": "Fuse %s %s Sigils into one random %s Sigil?\nThe Sigils you put in are gone for good.", "fuse_go": "Fuse", "fuse_rit_sub": "%s %s Sigils", "fuse_ok": "Fused!", "fuse_info": "Put %s Sigils of the same rarity into the circle and Tobin fuses them into one random Sigil of the next rarity. Legendary becomes Mythic, Mythic becomes Primal. Locked Sigils stay out. Auto-fill uses the Sigils you have the most copies of first.", "fuse_say_few": "Bring me more %s Sigils. With a hundred of them I can make something rarer.", "fuse_say_idle": "Fill the circle with %s Sigils. Pick them yourself or let me choose.", "fuse_say_ready": "A full circle. Let's see which %s Sigil comes out.", "fuse_result": "Random %s Sigil", "fuse_owned": "You have %s", "fuse_auto": "Auto-fill", "fuse_clear": "Clear", "fuse_where": "Backpack %s · Stash %s", "fuse_from": "From", "fuse_sel": "Picked %s / %s · %s here", "fuse_empty": "No %s Sigils here. Locked Sigils don't show up.", "fuse_kept": "Nothing was used up. Your Sigils are still there.", "err_fuse_need": "Pick exactly 100 Sigils", "err_fuse_bad": "These Sigils can't be fused together", "err_fuse_bad_tier": "Primal Sigils can't be fused any further", 
	"msg_loot_lost": "Loot is full: %s is gone", "fuse_locked": "%s locked", 
	"shop_pouch": "Pouch pocket", "shop_pouch_d": "%d places just for pouches, on top of your stash pages.", "shop_pouch_auto": "New pouches go straight in.", "stash_pouches": "Pouches", "stash_auto_pouch": "New pouches go here", "stash_open_pouches": "Open all", "ask_open_pouches": "Open all %d pouches in your bag? Pouches in your stash and loot stay closed.", "ask_open_pouches_st": "Open all %d pouches in this pocket?", "pouch_sum_title": "%d pouches opened", "stash_only_pouch": "Only pouches go in here. Open a stash page for this item.", "stash_none_pouch": "No pouches in your backpack.", "err_pouch_stash_full": "Your pouch pockets are full", "stash_auto_sigil": "New Sigils go here", "stash_auto_charm": "New Charms go here", "stash_auto_tip": "When on, what you find for this pocket skips your loot bag and lands here. If the pocket is full, it drops like before.", "msg_to_stash": "Into your stash: %s", "shop_charm_auto": "New Charms go straight in.", "shop_sigil_auto": "New Sigils go straight in.", "shop_auto_off": "You can switch this off in the stash.", 
	"tool_res_title": "Last Fate Stone", "tool_res_up": "%d higher", "tool_res_down": "%d lower", "tool_res_same": "%d same", "tool_res_was": "Before: %s", "tool_row_same": "same", 
	"pouch_type": "%s Pouch", "pouch_holds": "Holds %s %s", "pouch_open_tip": "Open it to add what's inside to your account. You can also sell it to other players on the Steam Market or in the Trading House.", 
	"pouch_open": "Open", "pouch_open_n": "Open: +%s %s", "msg_pouch": "Pouch found: %s", "msg_pouch_big": "POUCH!", "msg_pouch_open": "+%s %s", 
	"err_pouch_taz_full": "Too much Small Taz for this pouch. You can hold 9,999,999, spend some first", "err_pouch_no_sell": "Pouches can't be sold to the vendor. Open it or trade it", 
	"mail_pouch_full": "Pouch", "mail_pouch_full_d": "Your bags were full when this pouch dropped, so we kept it safe for you here. Claim it to put it in your backpack.", 
	"slot_pouch": "Pouch", "mat_pet_stone_pl": "Pet Stones", "pouch_hint": "Double-click to open it.", 
	"ask_pouch_open": "Open %s? Once it's open the contents can't be traded anymore.", 
	"hint_pouch": "Tip: a Pouch. Double-click it in the backpack (I) to open it, or keep it and trade it", 
	"wd_pouch_small": "Small Taz Pouch", "wd_pouch_flame": "Flame Taz Pouch", "wd_pouch_pet": "Pet Stone Pouch", 
	"pouch_gold_25k": "Pouch of 25,000 Gold", "pouch_gold_100k": "Pouch of 100,000 Gold", "pouch_gold_500k": "Pouch of 500,000 Gold", "pouch_gold_1m": "Pouch of 1,000,000 Gold", 
	"wd_pouch_gold": "Gold Pouch", "wd_pouch_gold_tip": "Holds 25,000, 100,000, 500,000 or (very rarely) 1,000,000 gold. Tradable on the Steam Market.", "mat_gold": "Gold", 
	"wd_pouch_pet_tip": "Holds 5 or 10 Pet Stones. Only bosses drop it and it's very rare, a little less rare the further you get and on higher difficulties. Tradable on the Steam Market.", 
	"wd_pouch_small_tip": "Holds 500, 1,000 or (very rarely) 5,000 Small Taz. Tradable on the Steam Market.", 
	"wd_pouch_flame_tip": "Holds 3, 6, 9 or 15 Flame Taz. Even rarer than the Small Taz ones. Tradable on the Steam Market.", 
	"hint_kon": "Tip: a KON item. A unique piece every class can wear at any level (I)", 
	"bless_school_ember": "Ember charm", "bless_school_frost": "Frost charm", "bless_school_storm": "Storm charm", "bless_school_venom": "Venom charm", 
	"bless_school_blood": "Blood charm", "bless_school_stone": "Stone charm", "bless_school_wind": "Wind charm", "bless_school_sun": "Sun charm", 
	"bless_school_moon": "Moon charm", "bless_school_fortune": "Fortune charm", "bless_school_void": "Void charm", "bless_school_beast": "Beast charm", 
	"bless_school_war": "War charm", "bless_school_hunt": "Hunt charm", "bless_school_arcane": "Arcane charm", "bless_school_shade": "Shade charm", 
	"tab_profile": "Profile", "tab_rank": "Leaderboard", "tip_profile": "Profile & leaderboard  ·  key F", "tip_rank": "Leaderboard  ·  key Y", 
	"prof_rank_btn": "Leaderboard", 
	"prof_tab_overview": "Overview", "prof_tab_skins": "Skins", 
	"prof_level": "Level %d", "prof_level_p": "Level %d  ·  Zenith %d", "prof_avatar_tip": "Your avatar comes with the skin you wear. Click to see your skins", 
	"prof_title_new": "New adventurer", "prof_title_0": "Explorer of the Old World", "prof_title_1": "Duskwalker", "prof_title_2": "Bloodmoon Hunter", 
	"prof_heroes": "Heroes", "prof_far": "Furthest stage", "prof_best_lvl": "Highest level", "prof_skins": "Skins owned", 
	"prof_h_stats": "STATISTICS", "prof_h_heroes": "HEROES", "prof_h_progress": "PROGRESS", "prof_hero": "Hero", "prof_lvl": "Level", 
	"prof_stage_n": "Stage %d-%d", "prof_cleared": "%d of %d stages cleared", "prof_pets_sub": "Unlocked for this hero", "prof_empty": "Empty slot", "prof_playing": "playing now", 
	"prof_h_skins": "SKINS", "prof_h_skins_cls": "%s SKINS", 
	"skin_wear": "Click to wear", "skin_shop": "Coming to the shop", "skin_tip_wear": "Click to wear this skin. Your avatar changes with it.", 
	"skin_tip_shop": "Not owned yet: skins will come to the shop.", 
	"skin_d_default": "The look this class starts with.", "skin_d_gilded": "Robed in gold and light: a golden seal under his feet, rays of sun behind him, gold dust and glints all around, and his whole figure shimmers.", "skin_d_evil": "Corrupted by the Void: blackened, blood-red, with a burning aura.", 
	"skin_d_astral": "Woven from the night sky: nebulae drift and stars glitter inside a cosmic aura. Animated avatar.", 
	"err_skin_locked": "You don't own this skin yet", "err_name_taken": "This name is already taken. Choose another one", 
	"err_name_bad": "This name is not allowed. Choose another one", 
	"av_locked": "Locked", 
	"skin_on": "Equipped", "skin_soon": "More with the shop", "skin_note": "Skins change how your hero looks, and your avatar with it. Never how strong it is. Every hero of your account can wear the skins you own.", 
	"stat_ticks": "Play time", "stat_kills": "Monsters slain", "stat_bosses": "Bosses slain", "stat_deaths": "Deaths", "stat_runs": "Stages cleared", 
	"stat_items": "Items found", "stat_leg": "Legendaries", "stat_myth": "Mythics", "stat_div": "Primals", "stat_gold": "Gold earned", 
	"stat_gems": "Gems found", "stat_cor": "Corrupted stages", 
	"rank_board_stage": "Furthest Stage", "rank_board_level": "Highest Level", "rank_board_kills": "Monsters Slain", 
	"rank_board_stage_tip": "The furthest stage a hero has cleared. Bloodmoon beats Dusk beats Normal.", 
	"rank_board_level_tip": "Level first, then Zenith.", "rank_board_kills_tip": "Every monster a hero has slain.", 
	"rank_all": "All", "rank_filter": "Ties go to the hero with less play time.", "rank_free": "open", 
	"rank_col_rank": "Rank", "rank_col_hero": "Hero", "rank_col_cls": "Class", "rank_col_level": "Level", "rank_col_stage": "Stage", 
	"rank_col_kills": "Kills", "rank_col_time": "Play time", 
	"rank_scope_world": "Worldwide", "rank_scope_mine": "My heroes", "rank_loading": "Loading the leaderboard …", "rank_offline": "The worldwide leaderboard needs the game server.", 
	"rank_empty": "Nobody here yet: be the first.", "rank_you": "You", "rank_your_best": "Your best hero: #%d of %d", "rank_unranked": "None of your heroes is on this board yet.", "rank_min": "Heroes join from level %d", 
	"rank_of": "%d heroes ranked", "rank_page": "Page %d / %d", "rank_find_me": "My rank", 
	"rank_updated": "Updated %d min ago · next in %d min", "rank_updating": "New standings any moment …", 
	"tip_inv": "Character & inventory  ·  key I", "tip_life": "Life Skills  ·  key L", "tip_world": "World map  ·  key W", "tip_opt": "Options  ·  key O", 
	"backpack_n": "Backpack  %d / %d", 

	"lv_dmg_bp": "+%s%% damage", "lv_crit_bp": "+%s%% crit chance", "lv_critdmg_bp": "+%s%% crit damage", 
	"lv_aspd_bp": "+%s%% attack speed", "lv_skill_bp": "+%s%% ability damage", "lv_cdr_bp": "+%s%% cooldown reduction", 
	"lv_primary_pct": "+%s%% main attribute", "lv_boss_bp": "+%s%% damage to elites and bosses", "lv_hp_bp": "+%s%% life", 
	"lv_armor_pct": "+%s%% armor", "lv_dodge_bp": "+%s%% dodge", "lv_thorns_pct": "%s%% of your armor as thorns", 
	"lv_regen_pct": "+%s%% life regeneration", "lv_loh_bp": "Heal %s%% of max life on hit", 
	"lv_exec_pct": "+%s%% damage to enemies below {x}%% life", "lv_opening_pct": "Your first hit on every enemy deals +%s%% damage", 
	"lv_overwhelm_pct": "Critical hits ignore %s%% of enemy armor", "lv_double_bp": "%s%% chance to strike twice", 
	"lv_echo_bp": "%s%% chance that an ability is ready again at once", 
	"lv_onslaught_pct": "After an ability, your next {x} basic attacks deal +%s%% damage", 
	"lv_veteran": "+1 main attribute for every {x} hero levels", "lv_laststand_pct": "Below {x}%% life you take %s%% less damage", 
	"lv_block_bp": "%s%% chance to block a hit completely", "lv_riposte_pct": "After a dodge your next hit crits for +%s%% damage", 
	"lv_thornsdmg_pct": "+%s%% thorns damage", "lv_bloodthirst_bp": "Every kill heals %s%% of your max life", 
	"lv_phoenix": "Once per stage you cheat death and rise again with half your life", "lv_skill_hits": "Volley fires +%s arrows", 
	"lv_gf_bp": "+%s%% gold find", "lv_bossgold_pct": "+%s%% gold from elites and bosses", "lv_xp_bp": "+%s%% experience", 
	"lv_bossxp_pct": "+%s%% experience from elites and bosses", "lv_mf_bp": "+%s%% magic find", 
	"lv_anc_pct": "+%s%% chance for Ancient items", "lv_drop_bp": "+%s%% item drops", 
	"lv_bossdrop_bp": "+%s%% chance for an extra item from elites and bosses", "lv_own_bp": "+%s%% of gear drops for your own class", 
	"lv_sell_pct": "+%s%% sell price", "lv_inv_slots": "+%s backpack slots", "lv_stash_slots": "+%s stash slots", 
	"lv_offline_h": "+%s h offline progress", "lv_revive_ticks": "Revive %s s faster", "lv_rest_pct": "+%s%% recovery between waves", 
	"lv_upcost_pct": "-%s%% upgrade cost", "lv_upchance": "+%s%% upgrade success", "lv_travel_pct": "+%s%% movement speed", 
	"lv_elite_bp": "+%s%% chance that an elite leads a wave", "lv_stagegold": "Clearing a stage pays the gold of %s extra kills", 
	"lv_f_camp": "Your base in the wilds. Opens the paths around it. After every cleared stage you are fully healed.", 
	"lv_f_offline": "Your hero keeps fighting while the game is closed. Unlocks offline rewards for up to {x} hours.", 
	"lv_f_autosell": "A carriage follows you: loot goes straight into your backpack while there is room.", 
	"lv_f_refund": "A failed upgrade gives back half of its gold.", 


	"diff_normal": "Normal", "diff_nightmare": "Dusk", "diff_inferno": "Bloodmoon", "diff_label": "Difficulty", 
	"diff_tip_normal": "The world as you know it.", 
	"diff_tip": "Every enemy is level 70 and grows with every stage:\nLife %d%% → %d%%, damage %d%% → %d%% (stage 1-1 → 10-7)\nExperience: %d%%\nLoot and gold: +%s%% per enemy level\nItem Level up to %d. Stronger gear at level 70", 
	"diff_locked": "Unlocks when you defeat the last boss (stage %d-%d) on %s and reach level %d.", "diff_locked_head": "%s is locked", 
	"msg_diff": "%s unlocked: choose it on the world map  (key W)", 
	"loot_other": "Other classes' gear", "loot_other_tip": "Sell loot that only another class can wear (up to Rare). Legendary and better is always kept.", 

	"tab_paragon": "Zenith", "tip_paragon": "Zenith  ·  key P", 
	"paragon_locked_tip": "Zenith unlocks at level %d", 
	"err_paragon_locked": "Zenith unlocks after reaching the max level with this character", 
	"pg_level": "Zenith level %d", "pg_xp": "%s / %s XP to the next level", "pg_points": "Points: %d", "pg_spent": "%d spent", 
	"pg_locked": "Reach level %d to unlock Zenith. From then on every bit of experience fills Zenith levels. Each one gives a point to spend here.", 
	"pg_hint": "Click +: one point  ·  Shift-click: ten", 
	"pg_reset": "Reset points", "pg_rank": "%d / %d", "pg_rank_open": "%d", 
	"pgc_core": "Core", "pgc_offense": "Offense", "pgc_defense": "Defense", "pgc_utility": "Utility", 
	"pg_main": "%s", "pg_move": "Movement Speed", "pg_mana": "Max Resource", "pg_crit": "Crit Chance", "pg_critdmg": "Crit Damage", 
	"pg_aspd": "Attack Speed", "pg_cdr": "Cooldown Reduction", "pg_armor": "Armor", "pg_mres": "Magic Resist", "pg_hp": "Life", 
	"pg_regen": "Life/sec", "pg_loh": "Life on Hit", "pg_potion": "Potion Find", 
	"msg_plvl": "Zenith %d!", "msg_max_level": "Level %d reached: Zenith unlocked  (key P)", "lvl_paragon": "Lv. %d  ·  Z %d", 
	"level_paragon": "Level %d  ·  Zenith %d", "item_bonus": "Bonus", 
	"tab_skills": "Talents", "tab_stash": "Stash", "tip_skills": "Talents  ·  key T", "tip_stash": "Stash  ·  key S", 
	"tree_star": "Star", "tree_start": "%s: starting point", "tree_start_own": "Your class starts here.", "tree_start_other": "The starting point of another class. You can take it like any star.", 
	"tree_keystone": "Keystone: a big bonus with a price", "tree_notable": "Notable star", "tree_far": "Take a star next to it first", 
	"tree_other_class": "Belongs to another class's constellation", "tree_refund_blocked": "Other stars are only connected through this one", 
	"tree_revive": "Revive %s s faster after falling", "tree_offline": "+%d h Night Watch (offline hunting)", 
	"tree_found": "%d found", "tree_search": "Search stars (e.g. dex, crit, life)", 
	"tree_home": "Center", "tree_home_tip": "Back to your class's starting point", "tree_reset_tip": "Refund all points of the Passive Tree. Free, any time", 
	"tree_controls": "Drag to move  ·  Mouse wheel to zoom  ·  Left-click: take a star  ·  Right-click: refund", 
	"err_key_max": "You already hold two Keystones. Refund one first", "tree_key_rule": "You can hold two Keystones at a time.", "err_other_class": "That star belongs to another class", "err_far": "Take a star next to it first", 
	"tal_tab_combat": "Combat Talents", "tal_tab_life": "Life Skills", "tal_tab_paragon": "Zenith", 
	"tal_cap1": "KEYSTONE I  ·  CHOOSE ONE", "tal_cap2": "KEYSTONE II  ·  CHOOSE ONE", "tal_cap3": "KEYSTONE III  ·  CHOOSE ONE", "tal_cap4": "KEYSTONE IV  ·  CHOOSE ONE", 
	"tal_cap_choice": "Keystone: you can hold one per keystone row. Each row is its own choice.", 
	"tal_base": "FOUNDATION", "tal_path": "Path of the %s", "tal_points": "%d of %d points free", 
	"tal_reset": "Reset", "tal_lv": "Lv. %d/%d", "tal_next": "Next level:", 
	"tal_learn": "Left-click to spend a point", "tal_need": "Requires %d points spent", "tal_no_points": "No talent points left", 
	"tal_refund": "Right-click to refund  (%s gold)", "tal_refund_blocked": "Other talents depend on this point", 
	"tal_replace": "Left-click to swap out %s for %s gold.", 
	"err_need_points": "Spend more talent points first", "err_depends": "Other talents depend on this point", 
	"stash_title": "Stash", "market_locked_tip": "Auction House\nComes with the Steam release.", "trade_locked_tip": "Trading House\nClosed on this server.", "err_trade_locked": "The Trading House is closed on this server.", "err_trade_closed": "The Trading House is closed on this server.", "err_market_locked": "The Auction House comes with the Steam release.", "stash_shared": "Account-wide stash: every hero on your account shares it. Store gear here to pass it to your other heroes.", "stash_search": "Search the stash: name, type or stat", "stash_search_clear": "Clear search", "stash_found": "%d found", "stash_found_1": "1 found", "stash_search_title": "Search", "stash_tab_tip": "Click to open. Double click to rename it.", "act_craft": "Craft", "act_craft_tip": "Open this item at the Workbench", "act_stash": "Stash", "act_stash_tip": "Put it in the stash (on the page you have open)", "err_stash_page_full": "This page is full", "stash_only_charm": "Only charms go in here. Open a stash page for this item.", "stash_only_sigil": "Only Sigils go in here. Open a stash page for this item.", "stash_none_charm": "No charms in your backpack.", "stash_none_sigil": "No Sigils in your backpack.", "act_sell": "Sell", "act_locked_tip": "Locked. Unlock it first.", "stash_rename_tip": "Rename this page (up to %d letters). Double click the name works too.", "stash_found_more": "showing the first %d", "stash_count": "%d / %d", "stash_page": "Page %d", "stash_all": "Store backpack", 
	"stash_hint": "Click an item to move it between backpack and stash. Locked items stay in the backpack on \"Store backpack\". More space: Life Skills, path Pack.", 
	"err_no_points": "No talent points left", "err_replace": "Not enough gold to replace the capstone", "err_stash_full": "Stash is full", "err_charm_stash_full": "Your charm pocket is full", "stash_charms": "Charms", "stash_charms_tip": "Charm pocket: %d slots just for charms, on top of your stash pages.", 
	"life_kind_small": "Skill", "life_kind_notable": "Key skill", "life_kind_keystone": "Mastery", "life_kind_camp": "Start", 
	"life_path": "Path of %s", "life_level": "Level %d / %d", "life_now": "Now:  %s", "life_next": "Next:  %s", "life_none": "nothing yet", 
	"life_req": "Requires the previous skill", "life_learn": "Learn  (%s gold)", "life_levelup": "Level up  (%s gold)", "life_maxed": "Mastered", 
	"life_learned": "Learned", "life_spent": "Skill points: %d / %d", "life_totals": "Your bonuses", 
	"life_summary": "Summary", "life_progress": "%d / %d nodes (%d%%)", "life_features": "Unlocked", "life_cost": "Cost: %s gold", 
	"life_click": "Click to learn", 
	"zone_tag_cemetery": "Where the dead refuse to rest", "zone_tag_town": "Its people left. Something else stayed.", 
	"zone_tag_grotto": "The crystals hum when blood is near", "zone_tag_caves": "Breathe slowly. The spores are listening.", 
	"zone_tag_ashfields": "Nothing grows here but embers", "zone_tag_stormspire": "The sky itself is hunting you", 
	"zone_tag_sanctum": "Its walls fell. Its guards did not.", "zone_tag_frostreach": "Cold enough to stop a heartbeat", 
	"zone_tag_keep": "Black stone, older than kings", "zone_tag_void": "Beyond this, there is nothing", 
	"hud_log_tip": "Combat Log (B)", "hud_loot_tip": "Loot (G): what drops, and what gets sold right away", "hud_rank_tip": "Leaderboard (Y)", 
	"uber": "Uber", "uber_void_devourer": "Uber Void Devourer", "uber_done": "%s defeated", 
	"uber_shell": "Void Shell: slay its servants!", "uber_break": "The Void Shell shatters", "uber_enrage": "Enraged!", "uber_rage": "Rage: +%d%% damage", 
	"uber_tab_tip": "Uber bosses: known bosses in evil form. Far harder than anything before. Unlocked by defeating the Void Devourer on Bloodmoon.", 
	"uber_locked": "Unlocks once you defeat the final boss on Bloodmoon.", "uber_tab_tip_locked": "Uber: unlocks once you defeat the final boss on Bloodmoon. You can already see the World First list.", "endless": "Endless", "endless_stage": "Endless-%d", "endless_wave": "Endless-%d  ·  Wave %d/%d", "endless_done": "Endless-%d cleared", 
	"endless_wait_adv": "On to Endless-%d in %d s", "endless_wait_new": "Endless-%d unlocked  ·  next run in %d s", 
	"endless_choose_new": "Endless-%d unlocked. Go on, or run this one again?", "endless_last": "That was Endless-12000, the very last stage. Nothing left to beat.", 
	"msg_endless_back": "Too dangerous here, back to Endless-%d for %d runs", "endless_mods_tip": "Every monster in this stage is:", 
	"endless_locked": "Unlocks once you defeat the final boss on Bloodmoon.", "endless_tab_tip": "Endless: 12000 stages, each one harder than the last. The real endgame.", 
	"endless_tab_tip_locked": "Endless unlocks once you defeat the final boss on Bloodmoon.", 
	"endless_desc": "The monsters and bosses you know, back in their Endless form. Every stage is harder than the one before, all the way to Endless-12000. How far can you get?", 
	"endless_best": "Furthest: Endless-%d", "endless_none": "No Endless stage cleared yet", "endless_enter": "Enter", "endless_here": "You're here", 
	"endless_power": "Monsters have %d%% life and %d%% damage of the last Bloodmoon stage", "endless_mods": "Stage modifiers", 
	"endless_loot": "Only Rare gear drops here, far more often than on Bloodmoon, and the item level climbs with every stage. Sigils: only Mythic and Primal.", 
	"endless_leave": "Leave", "endless_leave_tip": "Back to where you were before Endless", "endless_pick_tip": "Pick any stage up to one past your furthest", 
	"endless_sub": "Level %d  ·  Stage %d of %d", "endless_boss": "Boss stage", "endless_mini": "Mini-boss stage", 
	"uber_fight": "Fight", "uber_here": "Fighting", 
	"uber_wins": "Victories: %d", "uber_best": "Best time: %s", "uber_none": "Not defeated yet", 
	"uber_void_devourer_d": "The Void Devourer, unbound. Stronger than anything on Bloodmoon, and it does not fight alone.", 
	"uber_mech_shell": "Void Shell: at 70% and 35% life it becomes untouchable and wakes three servants. The shell shatters when they fall; the longer it holds, the angrier it grows.", 
	"uber_mech_hunger": "Void Hunger: all your healing is 30% weaker while it lives.", 
	"uber_mech_rage": "Enrage: after 4 minutes it grows stronger every 10 seconds until you fall.", 
	"uber_reward": "Reward: a random Primal Sigil. Each Uber boss falls once a day per account.", 
	"uber_today": "Defeated today", "uber_reset": "Daily reset in %s", "uber_reset_tip": "All Uber bosses reset at the same time for everyone: every day at 06:00 UTC.", 
	"uber_wf": "World First", "uber_wf_tip": "World First: the first heroes to defeat this Uber boss", "uber_wf_title": "World First: %s", 
	"uber_wf_none": "Nobody has defeated it yet. Be the first.", "uber_arena": "The Maw: where the void feeds", 
	"uber_shapeshifter": "Shapeshifter", "uber_arena_shapeshifter": "The Hall of Mirrors: every form is his", 
	"uber_shapeshifter_d": "A being without a shape of its own. It wears the forms of heroes, made of pure shadow, and it knows every trick they ever learned.", 
	"uber_ss_mech_forms": "Forms: he fights as a Shadow Knight, comes back as a Shadow Mage and ends as a Shadow Assassin.", 
	"uber_ss_mech_champs": "Shadow Champions: at 60% Life he leaves the arena. Four shadow bosses come for you, one after another.", 
	"uber_ss_mech_aegis": "Aegis of Forms: back as a Shadow Mage he hides behind a huge shield with its own Life bar. Break it within 60 seconds or you die.", 
	"uber_ss_mech_final": "Final Form: at 30% Life he turns into a Shadow Assassin with two new skills, Formless Eclipse and Mirror Dance.", 
	"ss_leave": "The Shapeshifter melts into the shadows", "ss_champ": "Shadow Champion %d/%d: %s", 
	"ss_aegis": "Aegis of Forms! Break it within %d seconds", "ss_aegis_bar": "Aegis of Forms  ·  %d s left", 
	"ss_aegis_broken": "The Aegis shatters!", "ss_doom": "Too slow. The Aegis crushes you", "ss_final": "Final Form", "uber_wf_offline": "World First needs the online game.", "uber_wf_loading": "Loading…", 
	"uber_wf_col_rank": "#", "uber_wf_col_hero": "Hero", "uber_wf_col_cls": "Class", "uber_wf_col_when": "Defeated", "uber_wf_col_time": "Fight", 
	"uber_wf_you": "Your first kill: #%d", "err_uber_today": "Already defeated today: it returns at the daily reset", 
	"life_unknown": "Unknown Skill", "life_unknown_big": "Unknown Great Skill", "life_unknown_d": "What it gives is revealed once the skill next to it is learned. Great skills give more.", 
	"lsn_gf_bp": "Gold Find", "lsn_mf_bp": "Item Find", "lsn_xp_bp": "XP Gain", "lsn_potion_bp": "Potion Find", "lsn_matfind_pct": "Material Find", 
	"lsn_cap": "Loot Pile", "lsn_offline_h": "Night Watch", "lsn_revive_ticks": "Revive Time", "lsn_stash_pages": "Stash Pages", 
	"lsn_soul_cap": "Soul Shard Cap", "lsn_fish_bp": "Fishing Success", "lsn_fishtime_bp": "Fishing Time", 
	"loot_need_autosell": "Requires the life skill Loot Filter", "loot_need_salvage": "Salvaging is not available yet", 
	"err_need_life_autosell": "Requires the life skill Loot Filter", "err_need_life_salvage": "Salvaging is not available yet", 
	"life_hint_old": "Everything starts at the Base Camp. New skills only show up once you have learned a skill next to them.\n\nDrag: move  ·  Wheel: zoom\nClick: select  ·  Double-click: learn", 
	"life_center": "Center", "life_hint": "Drag: move  ·  Wheel: zoom  ·  Click a glowing skill to learn it", "life_hidden": "%d skills still hidden", 
	"msg_phoenix": "Iron Constitution! Death cheated.", 
	"offline_locked": "No offline progress yet: learn the life skill Night Watch.", 
	"auto": "Auto", "auto_adv": "Advance", "auto_rerun": "Rerun", 
	"auto_tip": "What the hero does after a stage is cleared  ·  key R\nAdvance: he moves on to the next stage. Without a Boss Key he fetches one from the mini-boss; after three deaths in a row he falls back one stage for a while.\nRerun: he runs this stage again and again.\nOff: he waits for you.", 
	"clear_wait_adv": "On to stage %d-%d in %d s", "clear_wait_key": "No Boss Key  ·  back to the mini-boss (%d-%d) in %d s", "clear_wait_hold": "Holding here for %d more runs  ·  next run in %d s", 
	"msg_adv_key": "No Boss Key: off to the mini-boss (%d-%d) to fetch one", "msg_adv_back": "Too dangerous: back to stage %d-%d for %d runs", 
	"clear_title": "Stage %d-%d cleared", "clear_next": "Next stage", "clear_rerun": "Rerun", "clear_next_tip": "Go on to the next stage  ·  key N", "clear_wait": "Next run in %d s", 
	"clear_choose": "Next stage, or run this one again?", "clear_last": "This was the last stage. Run it again?", 
	"sort": "Sort", "sort_tip": "Sort the backpack by slot, best items first", "stash_sort_tip": "Sort the stash by slot, best items first", 
	"clear_last_diff": "The last stage is cleared: %s awaits on the world map  (key W)", 
	"tab_loot": "Loot", "tip_loot": "Loot  ·  key G", "loot_take_all": "Take all", "loot_sell_all": "Sell all  (%s)", 
	"loot_filter": "Auto-sell:", "loot_keep_head": "Never auto-sell", "loot_keep_on_tip": "On: the rules below protect gear from the filters.\nOff: the filters sell everything they match. Your rules are kept for later.", 
	"loot_keep_off_note": "Off: the filters ignore these rules (they stay saved).", "loot_reset": "Reset", "loot_reset_tip": "Turn every filter off and clear the Never auto-sell rules", 
	"loot_reset_ask": "Reset all loot filters? Auto-sell, other classes' gear and salvage go off, and the Never auto-sell rules are cleared.", "loot_keep_il": "Item level", "loot_keep_il_off": "Off", 
	"loot_keep_il_tip": "Gear from this item level up is always kept.\n+ / − or mouse wheel: 10 at a time (Shift: 50)  ·  Right-click: off", 
	"loot_keep_il_hint": "and higher are kept", "loot_keep_stats_l": "With", "loot_keep_stats_none": "Choose values …", "loot_keep_stats_btn": "%d of %d values chosen", 
	"loot_keep_stats_tip": "Gear with one of these values is always kept. Pick up to 8.", "loot_keep_any": "Any tier", "loot_keep_t0": "T0 only", 
	"loot_keep_tn": "T%d or better", "loot_keep_tier_tip": "How good the value must be to keep the item.\nClick: stricter  ·  Right-click: looser", 
	"loot_keep_list": "Kept with: %s", "loot_keep_list_none": "Gear with chosen values or a high item level is kept even if its rarity is sold.", 
	"loot_keep_pick": "Keep gear with …", "loot_keep_done": "Done", "loot_keep_clear": "Clear", "loot_keep_note": "%d / %d chosen", 
	"loot_keep_main": "Main attribute (Str / Dex / Int)", "err_sell_keep_max": "You can keep up to 8 values.", 
	"loot_count": "%d / %d", 
	"loot_hint": "Click: take  ·  X: sell  ·  Z: salvage  ·  L: lock (item under the mouse). Up to %d items wait here. When the pile is full, new loot is sold. Sell all keeps Legendary and locked items.", 
	"opt_winreset": "Reset window positions", "msg_winreset": "Windows are back above the strip", 
	"msg_loot_full": "Loot pile is full: new loot is sold", 
	"ring_pick": "Pick a ring slot", "ring_pick_tip": "Click Ring 1 or Ring 2. The ring goes there (the one worn there goes to your bag). Esc or a second click cancels.", 
	"equip": "Equip", "unequip": "Unequip", "sell": "Sell (%d)", "lock": "Lock", "unlock": "Unlock", 
	"upgrade": "Upgrade  (%s gold · %s%%)", "upgrade_max": "Fully upgraded", 
	"upgrade_needs": "Needs %s gold and: %s\nOn a failure gold and materials are lost.", "upgrade_have": "%d %s (you have %d)", 
	"salvage": "Salvage", "salvage_tip": "Break it down into materials: %s", 
	"mat_iron": "Iron Ore", "mat_gold_ore": "Gold Ore", "mat_essence": "Earth Essence", 
	"mat_bloodroot": "Bloodroot", "mat_moonpetal": "Moonpetal", "mat_duskcap": "Duskcap", 
	"mat_bloodroot_tip": "Bloodroot\nA herb for elixirs and health potions (Workbench › Alchemy). Monsters of every level drop it now and then.", 
	"mat_moonpetal_tip": "Moonpetal\nA herb for stronger health potions. Dropped by monsters from level 20.", 
	"mat_duskcap_tip": "Duskcap\nA rare herb for the strongest health potions. Dropped by monsters from level 45.", 
	"mat_iron_tip": "Iron Ore\nFrom salvaging gear, and now and then a monster drops some. Every upgrade needs it.", 
	"mat_gold_ore_tip": "Gold Ore\nFrom salvaging Rare gear and better. Rarely dropped by monsters from level 15. Needed to upgrade Rare, Legendary and Primal gear.", 
	"mat_essence_tip": "Earth Essence\nReleased when Legendary equipment is salvaged. Very rarely dropped by monsters from level 30. Needed to upgrade Legendary and Primal gear.", 
	"loot_salvage": "Filtered gear", "loot_salvage_sell": "Sell", "loot_salvage_mats": "Salvage", 
	"loot_salvage_tip": "What the filters sort out is either sold for gold or broken down into materials.", 
	"err_no_mats": "Not enough materials: salvage gear (Z on an item)", "err_salvage_worn": "Unequip it first", "err_salvage_chest": "Move it to the backpack first", 
	"sell_all": "Sell:", "off": "Off", 
	"inv_count": "%d / %d", "equipped": "Equipped", "inventory": "Backpack", 
	"empty_slot": "Empty", "hover_hint": "Hover an item:  X sells  ·  Z salvages  ·  L locks  ·  Double-click: equip", 
	"item_level": "Item Level %d", 
	"vs_equipped": "Compared to equipped:", 
	"tip_equipped": "Equipped", "tip_damage": "%s Damage", "tip_armor": "%s Armor", "tip_speed": "%s Speed", "tip_dps": "%s DPS", 

	"mat_ash": "Ash Dust", "mat_sunsteel": "Sunsteel", "mat_dawnflame": "Flame Taz", 
	"mat_dawnflame_tip": "Flame Taz\nThe trading currency and the fuel for the very best: upgrading gear from +1 to +12 costs 1 to 35, raising a T1 value of a Shiny Rare to T0 costs 30, a random Sigil or one of Hadrik's tools costs 5. Rare from monsters from level 20, bosses drop it more often, and you earn it by selling to other players.", 
	"mat_small_taz": "Small Taz", "mat_small_taz_tip": "Small Taz\nEmber grains for crafting: one craft roll costs 2 Small Taz on the weakest gear and up to 28 on the strongest, twice as much on Shiny gear. Every monster drops it (10 %, elites and bosses more often). Stacks up to 9,999,999.", 
	"mat_c_raw": "Raw Cinder", "mat_c_fury": "Fury Cinder", "mat_c_ward": "Ward Cinder", "mat_c_gale": "Gale Cinder", "mat_c_prism": "Prism Cinder", "mat_c_crown": "Crown Cinder", 
	"mat_e_unmake": "Unmaking Echo", "mat_e_shift": "Shifting Echo", "mat_e_rise": "Rising Echo", "mat_e_chaos": "Chaos Echo", "mat_e_bind": "Binding Echo", 
	"mat_ash_tip": "Ash Dust\nEvery crafting roll costs some, more on higher item levels. Also needed to add sockets. Salvage gear to get it, monsters drop it now and then.", 
	"mat_sunsteel_tip": "Sunsteel\nQuenches an overheated item so it can be forged again. Rare, from salvaging Legendary gear and better, and from monsters from level 15.", 
	"mat_c_raw_tip": "Raw Cinder\nAdds one random value: prefix or suffix, any kind. To an item with room for it.", 
	"mat_c_fury_tip": "Fury Cinder\nAdds an offensive value: main attribute, damage, crit damage, damage vs …", 
	"mat_c_ward_tip": "Ward Cinder\nAdds a defensive value: main attribute, life, armor, resist, dodge, regen, thorns …", 
	"mat_c_gale_tip": "Gale Cinder\nAdds a speed or utility value: attack speed, cooldowns, crit chance, movement, potions, find …", 
	"mat_c_prism_tip": "Prism Cinder\nAdds an elemental value: element damage, damage over time, vs Burning/Static/…, elemental resists.", 
	"mat_c_crown_tip": "Crown Cinder\nAdds one random value at tier T1 or T2 (as high as the item level allows). Very rare.", 
	"mat_e_unmake_tip": "Unmaking Echo\nRemoves one random value. Never the bound one or a Greater value.", 
	"mat_e_shift_tip": "Shifting Echo\nRerolls the numbers of all values inside their tiers.", 
	"mat_e_rise_tip": "Rising Echo\nOne random value climbs a tier, up to the best tier the item level allows.", 
	"mat_e_chaos_tip": "Chaos Echo\nRerolls every value from scratch: same number of prefixes and suffixes, new values and tiers.", 
	"mat_e_bind_tip": "Binding Echo\nBinds the value you pick. Echoes leave it alone from then on. One bound value per item.", 
	"mat_e_hone": "Honing Echo", "mat_e_focus": "Focusing Echo", "mat_e_cool": "Frost Echo", 
	"mat_e_hone_tip": "Honing Echo\nRerolls the number of the value you pick, inside its tier.", 
	"mat_e_focus_tip": "Focusing Echo\nThe value you pick climbs a tier, up to the best tier the item level allows. Rare.", 
	"mat_e_cool_tip": "Frost Echo\nCools the item by 4 heat. Even an overheated one, without using up a quench.", 
	"err_forge_focus_top": "That value is already at the best tier this item level allows", 
	"forge_odds": "Chances", "forge_odds_add": "Adds a %s: %d possible values", "forge_odds_tiers": "Tier: %s", 
	"forge_odds_prefix": "prefix", "forge_odds_suffix": "suffix", "forge_odds_either": "prefix or suffix", 
	"forge_odds_unmake": "Removes one of %d values: %s each", "forge_odds_shift": "Rerolls the numbers of %d values in their tiers", 
	"forge_odds_rise": "One of %d values climbs a tier: %s each", "forge_odds_chaos": "%d prefixes and %d suffixes come new · %s", 
	"forge_odds_bind": "Binds the picked value for good", "forge_odds_hone": "%s: a new number in %s (%s to %s)", 
	"forge_odds_focus": "%s: %s → %s", "forge_odds_pick": "Pick a value below", "forge_odds_cool": "Heat %d → %d", 
	"forge_log": "Recent steps", "forge_log_none": "Nothing forged on this item yet.", "forge_log_all": "all values", 
	"forge_log_heat": "heat %d", "cur_tab": "Currency", "cur_tab_hint": "Click a currency to sell it in the Trading House", 
	"cur_have": "You have %s", "cur_stack": "Stack of %s", "cur_tradable": "Tradable", 
	"cur_hint_tile": "Click: sell some in the Trading House", "res_stack_hint": "Right-click: back into your Currency tab. List it in the Trading House to sell it.", 
	"th_amount": "Amount", "err_th_amount": "Enter an amount you have.", "th_ok_list_cur": "%s listed.", 
	"prop_attack": "Attack", "prop_spell": "Spell", "prop_melee": "Melee", "prop_projectile": "Projectile", "prop_aoe": "Area", 
	"prop_duration": "Duration", "prop_summon": "Minion", "prop_channel": "Channelling", 
	"asc_change": "Change", "asc_change_tip": "Pick another Ascendancy. It's free and its points come back.", "asc_core": "Ascendancy core", 
	"asc_capstone": "Capstone", "asc_row": "Row %d", "asc_row_short": "Tier %d", "asc_core_hint": "Always active once you chose this Ascendancy.", 
	"asc_drop": "Right-click to take it back (the nodes below it go too)", "asc_take": "Left-click to take it (1 point)", 
	"asc_need_pts": "No free point. The next one comes at level %d", "asc_all_pts": "All points are spent", "asc_need_prev": "Needs a node of the tier above", 
	"asc_only_one": "Only one Capstone", "asc_points_head": "Points at level", "asc_free": "Points free: %d of %d", "asc_next": "Next point at level %d", 
	"asc_pick": "Choose this Ascendancy", "asc_locked": "Unlocks at level %d", "asc_info_pick": "Choose one of three Ascendancies at level %d. Free, and you can change it any time.", 
	"asc_info": "Your Ascendancy: the core is always active; spend a point per tier from the top down. Right-click takes a node back.", 
	"err_asc_points": "No Ascendancy point free.", "err_asc_prev": "Take a node of the tier above first.", "err_asc_one": "Only one Capstone.", 
	"brd_notable": "Notable", "stone_for_skill": "%s (and its elemental variants)", "stone_its_sups": "Supports: %s", "stone_sup_drop": "Dropped by mini-bosses and bosses from level %d. Claim it to use it.", 
	"err_stone_drop_only": "Supports can't be taken for free - they drop from mini-bosses and bosses (level 40+).", 
	"stone_sup_locked": "Not found yet - bosses, level %d+", "stone_sup_have": "In your Skill Backpack", 
	"cur_group_forge": "Crafting", "cur_group_cinders": "Cinders", "cur_group_echoes": "Echoes", "cur_group_trade": "Trade", "cur_group_herbs": "Herbs", 
	"shiny": "Shiny", "name_pattern": "{band} {base} {sfx}", "name_shiny": "{a} {n}", "band_0": "Rough", "band_1": "Sturdy", "band_2": "Fine", "band_3": "Superior", "band_4": "Masterwork", "band_5": "Exalted", "band_6": "Starforged", "band_7": "Bloodforged", "band_8": "Ashborn", "band_9": "Voidforged", "band_10": "Abyssal", "band_11": "Worldbreaker", "tip_base": "Item level %d  ·  crafts up to T%d", "tip_shiny": "Shiny: crafting reaches T1 on it, and T0 at the Workbench. Every craft roll on it costs twice as much.", "tip_legend_fixed": "Abyssal items can't be crafted.", 
	"err_forge_legendary": "Abyssal items can't be crafted", 
	"tip_heat": "Forge heat %d / %d  ·  quenched %d / %d", "tip_forge_bound": "Bound value (violet): Echoes leave it alone", 
	"forge_title": "Forge", "forge_head": "THE FORGE", "forge_cinders": "Cinders", "forge_echoes": "Echoes", "forge_btn": "Forge", "forge_quench": "Quench", 
	"forge_quench_tip": "Cools the item down to heat 0 for %d Sunsteel.\nAn item can be quenched %d times. After that, an overheated item is final.", 
	"forge_heat": "HEAT  %d / %d", "forge_counts": "Prefixes %d / %d   ·   Suffixes %d / %d", 
	"forge_pick_value": "Binding Echo: click a value below to choose it", "forge_cost": "Costs", "forge_done": "Forged!", "forge_bound_tag": "bound", "forge_quenched": "Quenched!", 
	"forge_hint": "Click an item below to put it into the forge.", "forge_none_left": "You have none: monsters and bosses drop them.", 
	"forge_heat_tip": "Every forge step heats the item up. At full heat nothing more can be done until it is quenched with Sunsteel.", 
	"cr_pick_title": "Select the gear to put in", "cr_altar_hint": "Re-roll affixes on gear", "cr_altar_sub": "Click a piece of gear on the right", 
	"cr_ilvl_slot": "Item Level: %s  |  %s", "cr_prefix": "Prefix (%d/%d)", "cr_suffix": "Suffix (%d/%d)", "cr_empty": "Empty affix", 
	"cr_tab_craft": "Affix Craft", "cr_tab_t0": "T0 Ascension", "cr_add": "Add 1 random affix at this location", "cr_replace": "Replace this affix with a random one", 
	"cr_pick_slot": "Choose an affix slot on the left", "cr_possible": "Possible Affixes", "cr_highest": "Highest Tier", "cr_target": "Target Tier", 
	"cr_have": "(The same type of affix already exists)", "cr_cost": "Cost", "cr_success": "Success Rate: %s", "cr_craft": "Craft", "cr_auto": "Auto Craft", 
	"cr_auto_start": "Start Auto Crafting", "cr_auto_stop": "Stop", "cr_none": "None", "cr_change": "Choose another item", "cr_odds": "Tier odds: %s", 
	"cr_edmg": "+(%s)%% Elemental Damage (random element)", "cr_t0_title": "Raise a T1 value to T0", "cr_t0_text": "Only Shiny Rare items can carry T0 values, up to 4. Pick a T1 value on the left. With a 30% chance it becomes a Greater value (T0, 1.5 × the highest roll). If it fails, the value stays T1 and the Flame Taz is spent.", 
	"cr_t0_btn": "Ascend to T0", "cr_t0_only": "T0 Ascension works on Shiny Rare items only.", "cr_t0_left": "T0 values: %d / %d", 
	"cr_warn_title": "Reroll a %s value?", "cr_warn_text": "%s is a %s value. Rerolling replaces it with a random affix and a random tier. It can't be undone.", "cr_warn_ok": "Reroll it", "cr_warn_cancel": "Keep it", 
	"cr_auto_t1": "Auto Craft stopped: a %s value rolled. Keep it or reroll by hand.", "cr_auto_hit": "Auto Craft done: %s", "cr_auto_out": "Auto Craft stopped: not enough Taz or Ash Dust.", 
	"cr_auto_pick": "Pick at least one target tier", "cr_t0_ok": "Ascended: %s is now T0!", "cr_t0_fail": "The ascension failed: the value stays T1.", 
	"cr_cant": "This item can't be crafted", "cr_rolls": "%d rolls", 
	"err_no_taz": "Not enough Taz", "err_craft_t0_primal": "Only Primal gear can get T0 values", "err_craft_t0_already": "That value is already T0", "err_craft_t0_need_t1": "Only a T1 value can ascend to T0", "err_craft_t0_max": "This item can't hold more T0 values", 
	"wd_gear": "%s Gear", "wd_gold": "Gold", "wd_potion": "Potion charge", "wd_gem": "Gem", "wd_key": "Boss Key", "wd_charm": "Charm", "wd_kon": "KON item", 
	"wd_pet_stone": "Pet Stone", "wd_support": "Support stone", "wd_abyssal": "Abyssal Legendary", "wd_monsters": "Monsters in this zone", 
	"wd_kind_normal": "Monsters", "wd_kind_elite": "Elites", "wd_kind_mini": "Mini-Boss", "wd_kind_boss": "Zone Boss", "wd_kinds_n": "%d kinds", 
	"wd_drops": "Drops · %s", "wd_travel": "Travel there", "wd_here": "You are here", "wd_locked": "Locked", "wd_stage": "Stage %s", "wd_monsters_at": "Monsters on %s", "wd_reach": "Reach %s to find out", "wd_hidden": "Unknown: reach stage %s to see who lives here and what they drop.", "wd_il": "Item Level %s", "wd_sealed": "Drops sealed", "wd_note": "Gear: %d roll(s) per wave · %s", "wd_wave": "per wave", "wd_kill": "per kill", 
	"wd_per_wave": "once per wave of these enemies", "wd_per_kill": "for every enemy killed", "wd_range": "Deeper stages of the zone give the higher chance.", 
	"wd_rar_mythic_tip": "Drops sealed: research it at the Workbench.", "wd_rar_divine_tip": "Drops sealed: research it at the Workbench.", 
	"wd_kon_tip": "A unique KON armor or jewelry piece.", "wd_charm_tip": "A charm for your charm slots.", 
	"star_browse": "Browse boards", "star_browse_tip": "Look at every board without changing yours", "star_back_mine": "Back to my board", "star_back_list": "Back to the boards", "star_back_slot": "Back", 
	"star_take": "Take this board", "star_list_main": "Main boards", "star_list_sub": "Sub boards", "star_yours": "Your board", 
	"star_peek_info": "Preview: %s. Look around, nothing changes", "star_browse_info": "Browsing: click a board to look at it. Your own board stays as it is.", 
	"star_peek_tag": "PREVIEW: no points are spent here", 
	"bench_forge": "Crafting", "bench_forge_d": "Small Taz & Flame Taz", 
	"err_forge_hot": "Overheated: quench it with Sunsteel first", "err_forge_full": "No free slot of that kind", 
	"err_forge_no_family": "Nothing left that could roll here", "err_forge_no_value": "No value it could change", 
	"err_forge_rise_none": "Every value is already at the best tier this item level allows", "err_forge_bound": "This item already has a bound value", 
	"err_forge_pick": "Pick an affix slot first", "err_forge_sealed": "Break all seals first", "err_forge_cant": "This can't be crafted", 
	"err_forge_cold": "It isn't hot", "err_forge_quench_max": "It can't be quenched again", "err_no_ash": "Not enough Ash Dust", 
	"err_no_sunsteel": "Not enough Sunsteel", "err_no_stars": "Not enough Flame Taz", "err_removed": "That no longer exists. Use Crafting at the Workbench.", "err_need_main": "Make this your Main Board to go deeper", 
	"err_board_deep": "Refund the deep rows of your current Main Board first", 

	"stone_skill": "Skill Stone", "stone_support": "Support Stone", "stone_gleam": "Gleaming %s", "stone_lvl": "Stone level %d / %d", 
	"stone_xp": "%d / %d kills to the next level", "stone_xp_max": "Maximum level", "stone_weapons": "Weapons: %s", 
	"stone_needs_w": "Not usable with your current weapon. Needs a %s", "stone_needs_lvl": "Needs hero level %d", "stone_more": "+%s more damage (Gleaming)", 
	"stone_lvl_dmg": "+%s damage from its stone level", "stone_socks": "Support sockets: %d / %d", "stone_socks_next": "Next socket at stone level %d", 
	"stone_fits": "Links to: %s", "stone_any": "any skill", "stone_linked": "Linked to %s", "stone_unfit": "Doesn't fit %s: no effect", 
	"stone_closed": "Opens at stone level %d", "stone_from": "Variant of %s", "stone_drag": "Click a stone in your backpack, then a slot or socket.", 
	"stone_put_hint": "Click: put into the selected slot", "stone_take_hint": "Right-click: take out", "stone_slot_n": "Skill slot %d", 
	"stone_bar": "Skill Slots", "stone_bag": "Skill Backpack", "stone_bag_none": "No skill matches: every skill is unlocked from the start.", 
	"sf_all": "All", "sf_weapon": "Weapon", "sf_kind": "Skill", "sf_elem": "Element", "sf_type": "Type", "sf_none": "No skill matches this filter.", "stone_filter_all": "All", "stone_filter_skill": "Skills", "stone_filter_sup": "Supports", "stone_cast_order": "Main Strike · Power · Art · Art", 
	"stone_unusable": "Not usable right now", "stone_found": "%s found", 
	"ft_hits": "hits", "ft_area": "area hits", "ft_chain": "chains", "ft_zone": "fields", "ft_summon": "allies", "ft_chan": "channels", "ft_knock": "knockback", 
	"ft_spend": "spent stacks", "ft_buff": "buffs", "ft_heal": "healing", "ft_eat": "consumed conditions", "ft_burst": "bursts", "ft_cd": "a cooldown", 
	"ft_cost": "a Mana cost", "ft_gain": "Mana gain", "ft_damage": "damage", "ft_status": "conditions", 
	"err_stone_support": "Support Stones go into a socket", "err_stone_skill": "Skill Stones go into a slot", "err_stone_dupe": "That one is already slotted", 
	"err_stone_no_skill": "Put a Skill Stone into this slot first", "err_stone_socket": "That socket opens at a higher stone level", 
	"err_stone_fit": "This support doesn't fit that skill", "err_stone_not": "That isn't a stone", "stone_to_bag": "Backpack", "stone_filter_usable": "My weapon", "stone_filter_fits": "Found", 
	"stone_shop_slot": "Skills for slot %d · %s", "stone_shop_sup": "Supports for %s", "stone_shop_none": "Nothing fits here.", 
	"stone_slot_locked_at": "This slot unlocks at hero level %d.", "stone_slot_pick": "Pick a skill below: every skill in the game is free. Click one for details, double-click to take it and put it here.", 

	"claim_title_pet": "New Pet", "claim_title_star": "New Star", "claim_title_sup": "Support Stone", "claim_title_pouch": "Open Pouch", "claim_star_btn": "Add Star", "claim_new_pet": "Unlocks this pet for every hero on your account.", "claim_star_up": "From %d to %d stars", "claim_sup_goes": "Goes into your Skill Backpack and fits the socket of %s.", "claim_bound_steam": "Once claimed it is bound to your account: no more trading and no Steam Market.", "claim_bound": "Once claimed it is bound to your account and can't be traded anymore.", "claim_bound_pouch": "Once opened, the contents are bound to your account and can't be traded anymore.", "claim_sup_new": "Not redeemed yet", "claim_sup_have": "You already own this support", "claim_have": "You have: %s", "claim_to_bag": "To backpack", "err_stone_have_sup": "You already own this support.", "msg_support_big": "Support Stone!", "stone_sup_full": "Full strength, no levels", "clear_gate_lv": "%s needs level %d. You are level %d.", "map_board_title": "Zone locked", "map_board_boss": "Defeat the boss of zone %d", "map_board_lvl": "Reach level %d (now %d)", 
	"stone_owned": "In your backpack", "stone_free": "Unlocked", "stone_get_equip": "Get & equip", "stone_get": "To backpack", 
	"stone_shop_hint": "Every skill is unlocked: it only needs its hero level and the right weapon. Double-click in the list to put it straight into the slot. A skill keeps its level for good.", "stone_need_lvl": "Needs level %d", "stone_need_weapon": "Needs another weapon", 
	"stone_delete": "Delete", "stone_bag_hint": "Skills stay in your backpack with their level. They can't be deleted. Support stones: L lock, X delete.", 
	"err_stone_owned": "You already have that one in your Skill Backpack", "err_stone_bag_full": "Your Skill Backpack is full. Delete some support stones first", 
	"err_stone_slot_locked": "This slot isn't unlocked yet", "stone_redeemed": "%s redeemed: it is in your Skill Backpack now", "stone_redeem": "Redeem", 
	"ask_stone_redeem": "Redeem %s? It moves into your Skill Backpack and is bound to you. It can no longer be traded or sold.", "err_stone_kind": "Each slot takes its own kind: slot 1 the main Strike, slot 2 a Power, slots 3 and 4 Arts", "stone_bag_count": "%d · %d sup.", "star_slot_closed": "Slot closed", "star_slot_locked_2": "Slot 2 opens when you have spent %d points in the board of Slot 1.", "star_slot_locked_n": "This slot opens when you have spent %d points in total (not counting this slot).", "err_star_slot_locked": "This slot is still closed. Spend more Combat Talent points first", "err_star_slot_needs": "Another slot needs that point to stay open", "err_star_slot_dep": "Empty the later slots first: they need these points to stay open", "warn_weapon": "Can't cast %s: needs %s", "err_stone_level": "Your hero hasn't reached the level for this skill yet", "err_stone_keep": "Skills can't be deleted: they keep their level", 
	"err_stone_main": "Your main skill always stays. Replace it with another Strike instead", "stone_slot_main": "Main", "stone_main_note": "Main skill: your basic attack. It can't be taken out, only replaced by another Strike.", "itip_stone_inv": "Click to redeem. It moves into your Skill Backpack, bound to you (no longer tradable)", "err_stone_full": "No free slot of this kind. Right-click one to free it", 
	"star_hero": "Ascendancy", "star_empty": "Slot %d", "star_change": "Change board", "star_change_tip": "Takes this board off its slot. Its points come back for free.", 
	"star_main_board": "Main board", "star_sub_board": "Sub board", "star_values": "Values:", "star_specials": "Special nodes", "star_specials_n": "%d special nodes", 
	"star_pick": "Click to put it on this slot", "err_slot_taken": "Already on another slot", "err_slot_kind": "Slot 1 takes a main board, slots 2–4 sub boards", 
	"err_need_slot": "Put this board on a slot first", "err_special_full": "All special slots of this board are taken", 
	"star_hero_lvl": "Hero level %d", "star_hero_locked": "Unlocks at level %d", "star_hero_chosen": "Chosen: right-click to clear", "star_hero_pick": "Left-click to choose (free)", 
	"star_special_on": "Active", "star_special_ready": "Click to take", "star_special_locked": "Needs more points", "star_special_full_short": "Slots full", "star_special_take": "Left-click to take it (free)", 
	"star_special_need": "Needs %d points in this board", "star_special_full": "All special slots are taken. Remove one first", "star_special_drop": "Click again to remove it", 
	"star_special_slots": "%d of %d taken", "star_special_pts": "%d points in this board", 
	"star_sp_help_main": "Spend points in this board. At 15 and 30 points you can pick a special node below. They cost nothing.", 
	"star_sp_help_sub": "Spend points in this board. At 15 points you can pick one special node below. It costs nothing.", 
	"star_special_at": "Opens at %d points", "tt_pts_head": "Points", 
	"shop_tab_comps": "Companions", "shop_foot_comps": "Bought once for your whole account. Every Companion you own gives its bonus, the one that follows you is just for looks.", "comp_name_finch": "Gilded Finch", "comp_name_owl": "Lore Owl", "comp_name_moth": "Dream Moth", "comp_b_gold": "+%d%% Gold", "comp_b_xp": "+%d%% XP", "comp_b_offline": "+%d%% offline rewards", "comp_d_gold": "More gold from every monster, on every hero.", "comp_d_xp": "More experience from every monster, on every hero.", "comp_d_offline": "More gold and experience while you are away.", "comp_follow": "Follow me", "comp_following": "Following", "comp_active": "Bonus active", 
	"tt_controls": "Left-click a node to learn it, right-click to get the point back.", 
	"star_taken": "On a slot", "star_pick_main": "", "star_pick_sub": "", 
	"star_hero_info": "Your class's own talents: one pick per tier, no points. They make your class's skills stronger.", 
	"star_slot_main_info": "Slot 1: choose a constellation's main board. It holds two special nodes (at 15 and 30 points).", 
	"star_slot_sub_info": "Slots 2–4: choose any sub board of any constellation. Each holds one special node (at 15 points).", 
	"star_main_info": "Main board: special nodes at 15 and 30 points", "star_sub_info": "Sub board: a special node at 15 points", 
	"brd_origin": "Origin", "brd_minor": "Minor node", "brd_major": "Talent", "brd_core": "Core talent", "brd_core_row": "CORE %d  ·  CHOOSE ONE", 
	"brd_make_main": "Make Main Board", "brd_make_main_tip": "Your Main Board goes all the way down and gives Mastery for every point in it.\nThe other paths stop after row %d.", 
	"brd_need": "Requires %d points in %s", "brd_need_main": "Only on your Main Board. Make this path your Main Board first", 
	"brd_side_veil": "MAIN BOARD ONLY", "brd_origin_info": "Your class's foundation: always open, no limit.", 
	"brd_main_info": "Main Board  ·  Mastery: +%s%% damage, +%s%% life", "brd_pick_info": "Pick a path as your Main Board to unlock its deep rows and Mastery.", 
	"brd_side_info": "Side board: rows up to %d points", 
	"tip_primary": "Prefixes", "tip_secondary": "Suffixes", "tip_lost": "Stats lost when equipped", "tip_effect": "When equipped:", 
	"tip_req_level": "Required Level: %d", "tip_item_level": "Item Level: %d", 
	"rar_common": "Common", "rar_uncommon": "Uncommon", "rar_rare": "Rare", "rar_legendary": "Legendary", "rar_mythic": "Mythic", "rar_divine": "Primal", 
	"msg_mythic": "MYTHIC!", "msg_divine": "PRIMAL!", "tip_greater_1": "T0 Greater Affix", "tip_greater_n": "%d T0 Greater Affixes", "a_potions_n": "+%s Potion Charges", 
	"slot_weapon": "Weapon", "slot_helm": "Helm", "slot_shoulders": "Shoulders", "slot_chest": "Chest", "slot_gloves": "Gloves", 
	"slot_belt": "Belt", "slot_pants": "Pants", "slot_boots": "Boots", "slot_necklace": "Necklace", "slot_ring": "Ring", 
	"b_helm_knight": "Helm", "b_helm_ranger": "Hood", "b_helm_mage": "Hat", "b_helm_assassin": "Cowl", 
	"b_shoulders_assassin": "Shroud", "b_chest_assassin": "Leathers", "b_gloves_assassin": "Grips", "b_belt_assassin": "Strap", 
	"b_pants_assassin": "Breeches", "b_boots_assassin": "Treads", 
	"b_helm_monk": "Headband", "b_shoulders_monk": "Shoulderwraps", "b_chest_monk": "Gi", "b_gloves_monk": "Handwraps", "b_belt_monk": "Sash", 
	"b_pants_monk": "Trousers", "b_boots_monk": "Sandals", 
	"b_helm_elementalist": "Circlet", "b_shoulders_elementalist": "Stole", "b_chest_elementalist": "Vestment", "b_gloves_elementalist": "Handwraps", 
	"b_belt_elementalist": "Cord", "b_pants_elementalist": "Leggings", "b_boots_elementalist": "Slippers", 
	"b_shoulders_knight": "Pauldrons", "b_shoulders_ranger": "Mantle", "b_shoulders_mage": "Shawl", 
	"b_chest_knight": "Plate", "b_chest_ranger": "Jerkin", "b_chest_mage": "Robe", 
	"b_gloves_knight": "Gauntlets", "b_gloves_ranger": "Gloves", "b_gloves_mage": "Wraps", 
	"b_belt_knight": "Girdle", "b_belt_ranger": "Belt", "b_belt_mage": "Sash", 
	"b_pants_knight": "Greaves", "b_pants_ranger": "Leggings", "b_pants_mage": "Trousers", 
	"b_boots_knight": "Sabatons", "b_boots_ranger": "Boots", "b_boots_mage": "Slippers", 
	"b_necklace": "Amulet", "b_ring": "Ring", 
	"w_sword": "Sword", "w_greatsword": "Greatsword", "w_mace": "Mace", "w_spear": "Spear", 
	"w_bow": "Bow", "w_dagger": "Dagger", "w_staff": "Staff", "w_wand": "Wand", "w_knuckle": "Knuckles", 
	"st_guard": "Class guard", "st_cdmg": "Class damage", "cls_trait_guard": "%d%% less damage taken", "cls_trait_dodge": "+%d%% Dodge", "cls_trait_boss": "+%d%% vs bosses", "cls_trait_dmg": "%d%% damage", 
	"cls_trait_elements": "%s & %s", "cls_trait_physical": "Physical only", "cls_trait_elements3": "%s, %s & %s", "cls_trait_elements4": "All four elements", "el_fire": "Fire", "el_bleed": "Bleeding", "el_poison": "Poison", "el_cold": "Frost", "el_lightning": "Lightning", 
	"st_elements": "Elements", "st_elements_tip": "Every class masters two elements. The Mage three, the Elementalist all four. Gear only rolls damage types and \"Damage vs ...\" values its class can use.", 
	"st_damage": "Damage", "st_dps": "Damage/sec", "st_hp": "Life", "st_armor": "Armor", "st_reduction": "Damage reduction", 
	"st_aspd": "Attacks/sec", "st_crit": "Crit chance", "st_critdmg": "Crit damage", "st_regen": "Life/sec", 
	"st_loh": "Life on hit", "st_dodge": "Dodge", "st_thorns": "Thorns", "st_cdr": "Cooldown reduction", "st_skill": "Ability damage", 
	"st_mana": "Max resource", "st_manaregen": "Resource/sec", "st_mres": "Magic resist", "st_mreduction": "Magic reduction", "st_lok": "Life on kill", 
	"st_dot": "Damage over time", "st_boss": "Damage vs elites", "st_tdmg": "%s damage", 
	"a_mres": "+%s Magic Resist", "a_mana": "+%s Max Resource", "a_manaregen": "+%s Resource/sec", "a_lok": "+%s Life on Kill", 
	"a_dot_bp": "+%s%% Damage over Time", "a_boss_bp": "+%s%% Damage vs Elites", 
	"a_dmg_physical_bp": "+%s%% Physical Damage", "a_dmg_fire_bp": "+%s%% Fire Damage", "a_dmg_cold_bp": "+%s%% Cold Damage", 
	"a_dmg_lightning_bp": "+%s%% Lightning Damage", "a_dmg_poison_bp": "+%s%% Poison Damage", "a_dmg_arcane_bp": "+%s%% Arcane Damage", 
	"sfx_mres": "of Warding", "sfx_mana": "of the Mind", "sfx_manaregen": "of Clarity", "sfx_lok": "of the Vampire", 
	"sfx_dot_bp": "of Decay", "sfx_boss_bp": "of Slaying", "sfx_dmg_physical_bp": "of Force", "sfx_dmg_fire_bp": "of Flames", 
	"sfx_dmg_cold_bp": "of Frost", "sfx_dmg_lightning_bp": "of Storms", "sfx_dmg_poison_bp": "of Venom", "sfx_dmg_arcane_bp": "of the Arcane", "st_gf": "Gold find", "st_mf": "Magic find", "st_xp": "Experience", 
	"a_dmg_bp": "+%s%% Damage", "a_hp": "+%s Life", "a_hp_bp": "+%s%% Life", "a_armor": "+%s Armor", 
	"a_crit_bp": "+%s%% Crit Chance", "a_critdmg_bp": "+%s%% Crit Damage", "a_aspd_bp": "%s%% Attack Speed", 
	"a_loh": "+%s Life on Hit", "a_regen": "+%s Life/sec", "a_str": "+%s Strength", "a_dex": "+%s Dexterity", 
	"a_int": "+%s Intelligence", "a_dodge_bp": "+%s%% Dodge", "a_thorns": "+%s Thorns", "a_armor_thorns_bp": "+%s%% of Armor as Thorns", "a_cdr_bp": "+%s%% Cooldown Reduction", 
	"a_skill_bp": "+%s%% Ability Damage", "a_gf_bp": "+%s%% Gold Find", "a_mf_bp": "+%s%% Magic Find", "a_dq_bp": "+%s%% Drop Quantity", "st_dq": "Drop quantity", "a_xp_bp": "+%s%% Experience", 
	"a_wdmg": "Weapon Damage: %s", "a_wspd": "Weapon Speed: %s", "a_dmg_flat": "+%s Damage", "a_potion_bp": "+%s%% Potion Find", 
	"a_vs_healthy_bp": "+%s%% Damage vs Healthy", "a_vs_injured_bp": "+%s%% Damage vs Injured", "a_vs_slowed_bp": "+%s%% Damage vs Slowed", 
	"a_vs_stunned_bp": "+%s%% Damage vs Stunned", "a_vs_bleed_bp": "+%s%% Damage vs Bleeding", "a_vs_poison_bp": "+%s%% Damage vs Poisoned", 
	"a_vs_burn_bp": "+%s%% Damage vs Burning", "a_vs_static_bp": "+%s%% Damage vs Charged", "a_vs_distant_bp": "+%s%% Damage vs Distant", "a_vuln_bp": "+%s%% Damage vs Vulnerable", 
	"a_basic_bp": "+%s%% Strike Damage", "a_strong_bp": "+%s%% Power Damage", "a_special_bp": "+%s%% Art Damage", 
	"a_mok": "+%s Resource on Kill", "a_mcr_bp": "+%s%% Resource Cost Reduction", "a_potions": "+%s Potion Charge", "a_armor_bp": "+%s%% Armor", 
	"a_res_physical_bp": "+%s%% Physical Resistance", "a_res_fire_bp": "+%s%% Fire Resistance", 
	"a_res_cold_bp": "+%s%% Cold Resistance", "a_res_lightning_bp": "+%s%% Lightning Resistance", 
	"a_res_poison_bp": "+%s%% Poison Resistance", "a_res_arcane_bp": "+%s%% Arcane Resistance", 
	"a_move_bp": "+%s%% Movement Speed", "a_heal_bp": "+%s%% Healing Received", "a_mres_bp": "+%s%% Magic Resist", "a_thorns_bp": "+%s%% Thorns Damage", "a_shield_bp": "+%s%% Barrier Strength", "a_potheal_bp": "+%s%% Potion Healing", "a_dr_bp": "%s%% Less Damage Taken", 
	"a_revive_bp": "+%s%% Faster Revive", "a_potcd_bp": "+%s%% Faster Potion Cooldown", "a_minion_bp": "+%s%% Pet & Minion Damage", 
	"a_lodge": "+%s Life on Dodge", "a_bigdr_bp": "%s%% Less Damage from Elites & Bosses", "a_moc": "+%s Resource on Crit", 
	"st_lessdmg": "Less damage taken", "st_bigdr": "Less damage from elites & bosses", "st_healrec": "Healing received", "st_barrier": "Barrier strength", 
	"st_lodge": "Life on dodge", "st_potheal": "Potion healing", "st_potcd": "Faster potion cooldown", "st_revive": "Faster revive", 
	"st_minion": "Pet & minion damage", "st_res_crit": "%s on crit", "st_head_resist2": "Resists & Recovery", 
	"a_critres_bp": "+%s%% Crit Damage Reduction", 
	"sfx_dmg_flat": "of Wounding", "sfx_potion_bp": "of the Flask", "sfx_vs_healthy_bp": "of Ambush", "sfx_vs_injured_bp": "of Culling", 
	"sfx_vs_slowed_bp": "of the Hunt", "sfx_vs_stunned_bp": "of Shackles", "sfx_vs_bleed_bp": "of Blood", "sfx_vs_poison_bp": "of Blight", 
	"sfx_vs_burn_bp": "of Cinders", "sfx_vs_static_bp": "of the Tempest", "sfx_vs_distant_bp": "of the Marksman", "sfx_vuln_bp": "of Exposure", "sfx_basic_bp": "of Strikes", 
	"sfx_strong_bp": "of Impact", "sfx_special_bp": "of Mastery", "sfx_mok": "of the Siphon", "sfx_mcr_bp": "of Thrift", 
	"sfx_potions": "of the Alchemist", "sfx_armor_bp": "of the Bulwark", "sfx_res_physical_bp": "of Iron Skin", 
	"sfx_res_fire_bp": "of Fire Warding", "sfx_res_cold_bp": "of Frost Warding", "sfx_res_lightning_bp": "of Grounding", 
	"sfx_res_poison_bp": "of Antivenom", "sfx_res_arcane_bp": "of Spell Warding", "sfx_move_bp": "of Swiftness", "sfx_critres_bp": "of Resilience", 
	"st_basic": "Strike damage", "st_strong": "Power damage", "st_special": "Art damage", 
	"st_vuln": "vs Vulnerable", "st_vs_healthy": "vs Healthy", "st_vs_injured": "vs Injured", "st_vs_slowed": "vs Slowed", 
	"st_vs_stunned": "vs Stunned", "st_vs_bleed": "vs Bleeding", "st_vs_poison": "vs Poisoned", "st_vs_burn": "vs Burning", "st_vs_static": "vs Charged", 
	"st_vs_distant": "vs Distant", "st_mcr": "Resource cost reduction", "st_mok": "Resource on kill", "st_potions": "Potion charges", 
	"st_potionfind": "Potion find", "st_move": "Movement speed", "st_critres": "Crit damage reduction", "st_tres": "%s reduction", 
	"st_wdmg": "Weapon damage", "st_wspd": "Weapon speed", "st_head_off": "Offense", "st_head_bonus": "Damage bonuses", "st_head_def": "Defense & utility", 
	"sfx_dmg_bp": "of Fury", "sfx_hp": "of the Bear", "sfx_hp_bp": "of the Giant", "sfx_armor": "of the Fortress", 
	"sfx_crit_bp": "of the Falcon", "sfx_critdmg_bp": "of Ruin", "sfx_aspd_bp": "of Haste", "sfx_loh": "of the Leech", 
	"sfx_regen": "of Renewal", "sfx_str": "of Might", "sfx_dex": "of Grace", "sfx_int": "of Wisdom", 
	"sfx_dodge_bp": "of Evasion", "sfx_thorns": "of Thorns", "sfx_cdr_bp": "of Focus", 
	"sfx_skill_bp": "of Power", "sfx_gf_bp": "of Greed", "sfx_mf_bp": "of Fortune", "sfx_xp_bp": "of the Student", 
	"leg_w": "Dawnbreaker|Soulreaper|Stormcall|Ashfang|Nightsong|Bloodmoon|Oathbreaker|Frostbite", 
	"leg_a": "Bulwark of the Ancients|Warden's Vow|Dragonhide|Ironwill|Last Watch|Mantle of the Deep|Starplate|Gravechill", 
	"leg_j": "Eye of the Void|Heart of the Titan|Moontear|Serpent's Kiss|King's Seal|Whisper of the Dead|Embercore|Thread of Fate", 
	"attr_str": "Strength", "attr_dex": "Dexterity", "attr_int": "Intelligence", 
	"primary_d": "Main attribute of the %s. Every point adds 1%% damage. It comes from gear, talents and Zenith.", 
	"gear_note": "Your hero gains almost nothing from levels alone. Levels unlock stronger gear: gear is your power.", 
	"st_head_attack": "Attack", "st_no_bonus": "No damage bonuses yet.\nGear, gems and talents add them.", "st_head_protect": "Protection", 
	"st_head_resist": "Resistances", "st_head_resource": "Resource", "st_head_finds": "Finds & travel", 
	"st_res_max": "Max %s", "st_res_sec": "%s per second", "st_res_kill": "%s on kill", "st_per_hit": "per hit", 
	"st_regen_n": "+%s per second", "st_less_phys": "%s %% less physical damage", "st_less_magic": "%s %% less magic damage", 
	"st_tab_off": "Offense", "st_tab_def": "Defense", "st_tab_util": "Utility", 
	"req_level": "Requires Level %d", "class_only": "Class: %s", "class_all": "All classes", "ancient": "Ancient", 
	"travel": "Travel", "here": "Here", "locked": "Locked", "zone_lvl": "Level %d–%d", "progress": "Stage %d / %d", 
	"clear_first": "First clear!", "clear_record": "New record!", 
	"clear_best": "best %s", "clear_new_best": "new best time", "clear_gold": "Gold", "clear_xp": "Experience", "clear_item": "Item", "clear_items": "Items", 
	"clear_keys": "Boss Key", 
	"clear_sum": "%s  (best %s)   ·   +%s gold   ·   +%s XP   ·   %s", 
	"n_items": "%d items", "n_item": "1 item", "depth_done": "%s %d-%d  ·  cleared", 
	"msg_dodge": "Dodge", "msg_block": "Block", "msg_miss": "Miss", 
	"revive_in": "Revive in %d s", "slain_by": "Slain by %s  ·  revive in %d s", "msg_too_hard": "Fallen again: an earlier stage may give more per hour  (key W)", "clear_wait_new": "Stage %d-%d unlocked  ·  next run in %d s", "clear_choose_new": "Stage %d-%d unlocked: go on, or run this one again?", 
	"map_new": "Not cleared yet", "map_legend": "Legendaries can drop here", "map_best": "Best time %s  ·  cleared %d×", 
	"opt_volume": "Master volume", "opt_combat": "Combat sounds", "opt_shake": "Screen shake & flashes", "opt_names": "Ability names in combat", "opt_anim": "Ambient animation", "opt_ontop": "Always on top", "opt_ontop_tip": "On: the game stays above every other program and game on your desktop.\nOff: other windows can cover it.", "opt_names_tip": "Shows the name of every ability, reaction and enemy spell above the fight. Bosses always announce theirs.", "opt_fps": "Frame rate", 
	"opt_fps_n": "%d fps", "opt_fps_mon": "Monitor", "opt_h_display": "Display", "opt_h_sound": "Sound", "opt_h_fx": "Effects", "opt_h_game": "Game", 
	"opt_lang": "Language", "opt_scale": "Interface size", "opt_ui_volume": "UI sounds", "opt_drums": "Music volume", "opt_music_menu": "Music on start screen", "opt_music_game": "Music in game", "music_tip_on": "Music on. Click to mute", "music_tip_off": "Music off. Click to turn on", "opt_width": "Strip width", "opt_reset": "Delete save", 
	"opt_reset2": "Really delete? Click again", "opt_quit": "Quit", "home_start": "Start", "home_options": "Options", "home_quit": "Quit", "opt_full": "Full", 
	"opt_credits": "Art: Dark Fantasy Pixel Pack (willYEE), Gothicvania / Warped Caves / Super Grotto Escape (ansimuz), 496 RPG Icons (7Soul1), all CC0. Some gear icons: Shikashi's Fantasy Icons by Matt Firth (shikashipx), based on game-icons.net (CC BY 4.0). Fonts: Cinzel, Alegreya Sans, Noto Sans (SIL OFL). Sounds: Kenney, artisticdude, rubberduck (CC0). Gear, item and interface art: elie automata (Elie Studio).", 
	"btag_spells": "Spells", 
	"btag_arts": "Arts", 
	"btag_strikes": "Strikes", 
	"btag_powers": "Powers", 
	"btag_crit": "Crit", 
	"btag_dodge": "Dodge", 
	"btag_aspd": "Attack Speed", 
	"btag_life": "Life", 
	"btag_defense": "Defense", 
	"btag_thorns": "Thorns", 
	"btag_cold": "Cold", 
	"btag_lightning": "Lightning", 
	"btag_fire": "Fire", 
	"btag_poison": "Poison", 
	"btag_bleed": "Bleed", 
	"btag_projectile": "Projectiles", 
	"btag_area": "Area", 
	"btag_melee": "Melee", 
	"btag_summons": "Summons", 
	"btag_potions": "Potions", 
	"btag_cooldown": "Cooldowns", 
	"btag_speed": "Speed", 
	"btag_loot": "Loot & XP", 
	"btag_dot": "Over Time", 
	"btag_bosses": "Bosses", 
	"opt_version": "Version %s", "opt_credits_head": "Credits", 
	"opt_proto": "Online build 0.34: your heroes live on the game server, not in a local save.", 
	"msg_retreat": "Retreat! One stage back.", "msg_unlock": "New zone: %s", "msg_depth": "Stage %d-%d cleared", 
	"msg_lvl": "Level %d!", "msg_dead": "Fallen …", "msg_inv_full": "Backpack full: loot is sold", 
	"offline_title": "Welcome back", "offline_calc": "Calculating offline progress …", 
	"offline_sum": "Away for %s\nExpedition in %s (%d-%d)\n+%s gold  ·  +%s experience%s", 
	"offline_lvl": "\n%d level(s) gained", "offline_plvl": "\n%d zenith level(s) gained", 
	"ok": "Continue", 
	"err_no_gold": "Not enough gold", "err_no_small_taz": "Not enough Small Taz", "err_level": "Your level is too low", "err_upgrade_failed": "Upgrade failed, the gold is lost", "err_inv_full": "Backpack full", "err_wrong_class": "Another class wears this", 

	"net_connecting": "Connecting …", "net_connecting_sub": "Signing in to the game server.", "net_local": "Local test server: your heroes are stored on this PC.", 
	"net_loading": "Loading hero …", "net_saving": "Saving …", "net_retry": "Retry", "net_play_here": "Play here", "net_replaced": "Signed in elsewhere", 
	"net_err_session_replaced": "This account was signed in from another window or computer, so this one stopped. Your hero is saved.", "net_reconnect": "Reconnecting …", "net_auto_retry": "Trying again by itself in %d s.", "net_failed": "No connection", 
	"net_resync": "Out of sync with the server. Your hero was set back a few seconds.", "rm_title": "Item removed", "rm_title_n": "Items removed", "rm_text": "This didn't match the server, so it was taken back. Your hero was set back a few seconds and keeps playing.", "rm_text_n": "These didn't match the server, so they were taken back. Your hero was set back a few seconds and keeps playing.", "rm_more": "and %d more", "rm_ok": "OK", 
	"stand_title": "Account flagged", "stand_text": "Our anti-cheat noticed something unusual on your account. Until it is cleared:", "stand_rank": "Your heroes are hidden from the leaderboard for %s.", "stand_rank_rev": "Your heroes are hidden from the leaderboard until we have checked your account.", "stand_trade": "Items you found recently can't be traded or sent to Steam for %s.", "stand_trade_rev": "Trading is paused until we have checked your account.", "stand_strikes": "Bans in the last 90 days: %d. The next one would last %s.", "stand_next": "If it keeps happening, the account gets banned, the first time for %s.", "stand_warn": "Cheating gets you nothing here, and every ban lasts longer than the one before. If you think this is a mistake, open a ticket on our Discord and we will look into it.", "stand_ok": "Got it", "stand_appeal": "Ticket on Discord", "stand_appeal_tip": "Opens our Discord. Write to us in the open-a-ticket channel.", "stand_days": "%d d %d h", "stand_days_only": "%d days", "stand_hours": "%d hours", 
	"net_err_network": "There is no connection to the game server right now. It may be offline or down for maintenance. Check your internet connection and try again in a moment.", 
	"net_offline": "Server offline", "net_update": "Update available", "home_online": "Ready to play", 
	"net_err_no_server": "This build has no game server address.", 
	"net_err_client_outdated": "A new version of Dungekon Online is out. Update the game on Steam and start it again.", 
	"net_err_client_outdated_itch": "This playtest version is out of date. Download the latest version from itch.io. Your heroes are safe on the server.", 
	"net_err_banned": "This account is suspended.", 
	"net_err_terms": "Please accept the Terms of Service to play.", 
	"opt_account": "Playtest account: %s", "net_err_guest_limit": "Too many new playtest accounts from your connection today. Try again tomorrow.", 
	"shop_title": "Star Shop", "shop_sub": "Stars are bought through Steam. Spend them on classes, outfits, Companions and storage.", "shop_get": "Get Stars", "shop_tab_stars": "Stars", "shop_tab_classes": "Classes", "shop_tab_skins": "Outfits", "shop_tab_storage": "Storage", "shop_stars_word": "Stars", "shop_bonus": "+%d%% extra", "shop_foot_stars": "You pay through Steam. The final price and taxes are shown in the Steam window.", "shop_foot_classes": "A class is unlocked for your whole account, on every hero slot.", "shop_foot_skins": "Outfits only change how your hero looks. They work for every hero of that class.", "shop_foot_storage": "Storage is shared by all heroes on your account.", "shop_wait": "Confirm the purchase in the Steam window…", "shop_owned": "Owned", "shop_buy": "Buy", "shop_ult": "ULTIMATE", "shop_page": "Stash page", "shop_page_d": "A new stash page with %d places.", "shop_page_n": "%d / %d bought", "shop_charm": "Charm pocket", "shop_charm_d": "%d places just for charms, on top of your stash pages.", "shop_need_more": "You need %s more Stars.", "ask_shop_buy": "Buy %s for %s Stars?", "shop_bought": "%s unlocked!", "shop_thanks": "%s Stars added. Thank you for your support!", "shop_star_tip": "Your Stars  ·  click to open the shop (key K)", "nav_shop": "Shop", "tip_shop": "Star Shop: classes, outfits, Companions and storage  ·  key K", "navtip_shop": "Star Shop  ·  key K", "outfit_buy": "Click to buy for %s Stars", "outfit_price": "%s STARS", "stash_buy_page": "Buy page", "stash_charms_locked": "Unlock the charm pocket in the Star Shop (%s Stars)", "sel_cls_price": "%s STARS", "sel_cls_shop_tip": "Unlock this class in the Star Shop.", "sel_cls_unlock": "Unlock in the shop · %s Stars", "err_shop_closed": "The shop isn't available here.", "shop_locked_tip": "Star Shop\nComes with the full release.", "err_shop_soon": "The Star Shop comes with the full release.", "err_shop_no_stars": "Not enough Stars.", "err_shop_owned": "You already own that.", "err_txn_failed": "Steam couldn't complete the purchase.", "err_txn_wait": "Steam hasn't confirmed the purchase yet. Your Stars arrive as soon as it does.", "err_txn_cancel": "Purchase cancelled.", "err_txn_locked": "Your Steam account can't make purchases right now.", "err_txn_many": "Too many open purchases. Please try again in a few minutes.", "err_txn_unknown": "That purchase wasn't found.", "err_market_topup": "Sending items to Steam unlocks after your first Star purchase. This keeps bots off the market.", "err_class_shop": "Unlock this class in the Star Shop first.", "err_charm_locked": "Unlock the charm pocket in the Star Shop first.", "err_in_game": "Please try that again.", "shop_cls_first": "Unlock the class first", "err_shop_class_first": "Unlock this class first, then its outfits.", "shop_skins_for": "Outfits for %s", "shop_in_game": "In game", "shop_rank_fx": "In the leaderboard", "shop_rank_you": "Your hero", "shop_tab_trade": "Steam trading", "shop_foot_trade": "The license keeps bots away from the Steam market.", "shop_mkt_t": "Steam Trading License", "shop_mkt_d": "Sell your loot on Steam.", "shop_mkt_1": "Send tradable items to your Steam inventory and sell them on the Steam Community Market.", "shop_mkt_2": "Buying on Steam needs no license. Bought items come into the game from level 20.", "shop_mkt_3": "Bought once, it works for every hero on your account.", "shop_mkt_4": "Trading opens at level 20, in the game and on Steam. The Trading House in the game needs no license.", "shop_mkt_have": "You can trade on Steam", "auc_license_need": "Selling on Steam needs the Steam Trading License from the Star Shop (%s Stars).", "auc_license_btn": "Unlock · %s Stars", "err_market_license": "To sell on Steam, unlock the Steam Trading License in the Star Shop first.", "trade_lvl_tip": "Trading House\nUnlocks at level %d.", "ask_shop_test": "Test server: %s Stars for %s. In the Steam version the Steam payment window opens here. No money is charged.", 
	"sel_cls_locked": "Available in the full version on Steam.", "sel_cls_full": "FULL VERSION", "sel_cls_steam": "Full version only", 
	"err_class_locked": "This class is available in the full version on Steam.", 
	"map_playtest_zone": "Not part of the playtest", "diff_playtest": "Not part of the playtest - coming with the full game on Steam.", 
	"msg_playtest_cap": "Level %d reached - that is the limit of the playtest. Thank you for playing!", "playtest_badge": "PLAYTEST", 
	"net_err_guest": "Your playtest account could not be created. Restart the game and try again.", 
	"net_err_terms_version": "The Terms of Service have changed. Update the game on Steam and start it again.", 
	"terms_head": "TERMS OF SERVICE & PRIVACY POLICY", "terms_sub": "Please read and accept them to play online  ·  Version %d, %s", 
	"terms_accept": "Accept & Play", "terms_decline": "Decline", "terms_decline_tip": "Without accepting, Dungekon Online cannot be played. The game closes.", 
	"terms_saving": "Saving your choice …", "tab_terms": "Terms & Privacy", "opt_terms": "Terms of Service & Privacy Policy", 
	"net_err_banned_for": "This account is suspended. Time left: %s.\nEvery further violation is suspended for longer.", 
	"net_err_banned_perm": "This account is permanently suspended.", 
	"net_ban_case": "Case number: %s (mention it if you contact us)", 
	"net_banned_head": "Account suspended", "ban_short_perm": "This account was permanently suspended.", "ban_short_time": "This account is suspended for now. Press Start for details.", 
	"ban_title_perm": "Account permanently suspended", "ban_title_time": "Account suspended", 
	"ban_body_perm": "Your account has been [b]permanently suspended[/b] for breaking the game rules. You can't play with it anymore.", 
	"ban_appeal": "Think this was a mistake? Join our Discord, go to [b]#open-a-ticket[/b] and press [b]Ban Appeal[/b]. Add your case number and we'll take another look.", 
	"ban_discord": "Open Discord", "ban_close": "Close", 
	"net_err_family_shared": "Dungekon Online cannot be played through Steam Family Sharing.", 
	"net_err_steam_ticket": "Steam did not confirm your login. Start the game from your Steam library, or restart Steam and try again.", 
	"net_err_steam_missing": "The Steam files are missing next to the game (steam_api64.dll). Verify the game files in Steam.", 
	"net_err_steam_no_app": "This build is not linked to a Steam app yet.", 
	"net_err_steam_off": "Steam is not running. Start Steam and try again.", 
	"net_err_steam_init": "Steam did not accept the game. Start it from your Steam library.", 
	"net_err_steam_old": "Your Steam is out of date. Update Steam (Steam → Check for Steam Client Updates) and restart it.", 
	"net_err_steam_offline": "Steam is in offline mode. Go online in Steam and try again.", 
	"net_err_steam_no_ticket": "Steam did not issue a login ticket. Check your connection to Steam and try again.", 
	"steam_check": "Checking Steam …", "steam_check_sub": "Looking for the running Steam client.", 
	"steam_check_bad": "Steam check failed", "steam_check_ok": "Steam works", 
	"steam_check_ok_sub": "Signed in as %s  ·  app %d  ·  login ticket %d bytes.\nYou can close the game now.", 
	"net_err_steam_not_configured": "The game server is not set up for Steam logins yet.", 
	"net_err_busy": "The server is busy. Try again in a moment.", "net_busy_wait": "Many players are signing in. Trying again in %d s …", "net_steam_down_wait": "Steam is not answering right now. Trying again in %d s …", "net_err_steam_down": "Steam is not answering right now, so we can't confirm your login. Try again in a few minutes.", "net_err_rate": "Too many attempts. Wait a minute and try again.", 
	"net_err_session": "Your session has ended. Sign in again.", 
	"net_queue_head": "Server is full", "net_queue_sub": "You are number %d in line and get in automatically. About %s left.", "net_queue_min": "%d min", "net_queue_soon": "less than a minute", "net_queue_leave": "Leave queue", 
	"err_busy": "Waiting for the server …", "err_network": "The server did not answer. Try again.", "err_out_of_sync": "Out of sync: try again.", 
	"err_auction_closed": "The auction house is closed for now.", "err_server_storage": "The server could not save. Try again later.", 
	"err_session": "Your session has ended.", "err_rate": "Too many requests: slow down.", "err_no_char": "No hero is active.", 
	"err_bad_char": "This hero cannot be created. Check the name.", "err_need_roll": "Waiting for the server …", 
	"err_bad_intent": "Not possible", "err_bad_request": "Not possible", 
	"err_locked": "Locked", "err_need_skill": "Requires the previous skill", "err_unknown": "Not possible", "err_nothing_better": "Nothing better in the backpack", "err_no_item": "Item not found", "err_max_level": "Maximum reached", 
	"map_stage": "Stage %d-%d", "map_diff": "Enemy life %d%%  ·  damage %d%%", "map_enemy_lvl": "Monster level %s", "map_monsters": "Monsters: %s", "map_boss": "Boss: %s (Lv. %d)", 
	"map_elite": "Elite encounter (Lv. %d)", "map_xp": "Experience per run: %s  (%d%% at your level)", 
	"tip_unique": "Unique Effect", "tip_unique_mythic": "Mythic Effect", "tip_unique_divine": "Primal Effect", "tip_divine_unknown": "Unresearched: its power is still sealed. Research it at the Workbench (V) under Primal Research.", 
	"tip_divine_known": "Primal Effect · %s", "tip_primal_blank": "Unresearched, so it has no stats yet. The research at the Workbench rolls everything: its stats for your class (a weapon keeps its own), its item level and its Primal effect.", 
	"tip_primal_trade": "Tradeable on the Steam Market until it is researched.", "tip_market": "Steam Market", "tip_market_sealed": "Tradable until researched", "err_divine_unknown": "Sealed Primal item. Research it at the Workbench (V) first", "err_same_unique": "Can't equip two of the same unique item", 
	"clear_gate": "%s opens at level %d", "map_zone_req": "requires level %d", "map_zone_need": "Defeat the boss of the zone before it and reach level %d.", 
	"map_zone_need_lvl": "Opens at level %d.", "map_zone_need_boss": "Defeat the boss of the zone before it.", 
	"mob_tag": "%s  ·  Lv. %d", "mob_elite": "Elite %s", "err_item_locked": "Locked: press L on it to unlock", "err_sell_worn": "Unequip it first", "err_sell_chest": "Move it to the backpack first", 
	"map_click": "Click: see its drops below  ·  Double-click: travel there", "map_here": "You are here", "map_locked": "Locked", "map_cleared": "Cleared", 
	"zone_n": "Zone %d", "zone_levels": "Level %d–%d", "zone_level_one": "Level %d", "map_item_level": "Item Level %d–%d", 
	"map_cap_mini": "MINI-BOSS", "map_cap_boss": "BOSS", "map_legend_mini": "Mini-boss  ·  drops Boss Keys", "map_legend_boss": "Boss  ·  costs a Boss Key", 
	"map_boss_name": "Boss: %s", "map_mini_name": "Mini-boss: %s", 
	"map_need_key": "No Boss Key: the mini-boss on stage %d-%d drops one with every kill.", "map_need_key_go": "Click here to travel to the mini-boss.", 
	"diff_tip_hard": "Far stronger enemies that grow with every stage, and better loot.\nIt has its own map and its own Boss Keys.", 

	"lvl_cls": "Lv. %d  ·  %s", "tip_mana": "%s  %d / %d\nStrikes build it, Powers spend it.", "tip_xp": "Experience  %s", "clear_key": "+%d Boss Key", "miniboss": "MINI-BOSS", "tip_keys": "Boss Keys\nThe mini-boss in the middle of every zone (stage 4) drops one with every kill.\nEntering the boss stage (7) costs one key - every attempt, also after a death.\nWithout a key you have to travel to another stage.", 
	"msg_key": "Boss Key!", "msg_life_refund": "New life skill paths: %s gold returned  (key L)", "msg_elite": "Elite pack", "msg_champion": "%s Champion", 
	"trait_swift": "Swift", "trait_brutal": "Brutal", "trait_ironhide": "Ironhide", "trait_leeching": "Leeching", "trait_enraged": "Enraged", "trait_warded": "Warded", 
	"trait_swift_tip": "Attacks and moves 35% faster.", "trait_u_pierce": "Piercing", "trait_u_pierce_tip": "Its hits ignore your barrier and go straight to your Life.", "trait_u_unstop": "Unstoppable", "trait_u_unstop_tip": "Immune to stuns, freezes, slows and roots.", "trait_u_rush": "Rushing", "trait_u_rush_tip": "Runs at you three times as fast.", "trait_u_aegis": "Aegis", "trait_u_aegis_tip": "Wrapped in a barrier: 60% more Life.", "trait_u_resist": "Resistant", "trait_u_resist_tip": "Takes half damage from fire, cold, lightning and poison.", "trait_u_prism": "Prismatic", "trait_u_prism_tip": "Its hits burn, chill and poison you all at once.", "pouch_ult_gold": "Ultimate Gold Pouch", "pouch_ult_flame": "Ultimate Flame Taz Pouch", "trait_brutal_tip": "Hits 30% harder.", "trait_ironhide_tip": "Has 50% more life.", 
	"trait_leeching_tip": "Heals 5% of its life with every hit it lands (up to 12 times).", "trait_enraged_tip": "Below 40% life it deals 50% more damage.", 
	"trait_warded_tip": "Takes 40% less damage while above half life.", "msg_potdrop": "+1 potion", "msg_keyuse": "Boss Key used  ·  %d left", "msg_nokey": "No Boss Keys left: travel to another stage", "msg_nokey_back": "No Boss Key left. Back to the mini boss to farm more.", 
	"nokey_title": "No Boss Keys left", "nokey_sum": "Every attempt at the boss costs a Boss Key. This one is spent.", 
	"nokey_info": "Travel to another stage: the mini-boss on %d-%d drops keys  (key W)", 
	"nokey_done": "No Boss Keys left: travel to another stage  (%d-%d drops keys)", 
	"nokey_mini": "To %d-%d", "nokey_mini_tip": "Travel to the mini-boss of this zone. It drops a Boss Key with every kill", 
	"err_dead": "Your hero has fallen: the stage restarts with the revive", "err_no_key": "You need a Boss Key. The mini-boss on stage 4 drops them", "err_no_potion": "No potion charges left", "err_not_ready": "The potion is not ready yet", 
	"clear_next_key": "Fight the boss", "clear_next_key_tip": "Entering the boss stage costs a Boss Key (you have %d)  ·  key N", 
	"map_waves": "%d encounters", "map_elites": "%s%% elite chance", "map_mini": "Mini-boss: %s (Lv. %d)", 
	"map_key_drop": "Drops a Boss Key with every kill", "map_key_cost": "Entering costs 1 Boss Key  (you have %d)", 
	"map_boss_drop": "Boss drop: %s  (%s%%)", 

	"tab_potion": "Health Potion", "tab_alchemist": "Alchemy", 

	"npc_alchemist": "Corvin, the Alchemist", "npc_alchemist_n": "Corvin", "npc_alchemist_role": "Alchemist", "npc_alchemist_say": "A pinch of this, a drop of that. Careful, it bites.", 
	"npc_brew": "Brew Elixir", "npc_brew_d": "A boon for 1, 3 or 8 hours", "npc_potion": "Health Potion", "npc_potion_d": "Upgrade your potion", 
	"elixir_insight": "Elixir of Insight", "elixir_fortune": "Elixir of Fortune", "elixir_plunder": "Elixir of Plunder", 
	"elixir_vigor": "Elixir of Vigor", "elixir_wrath": "Elixir of Wrath", "elixir_swiftness": "Elixir of Swiftness", 
	"elixir_ward_fire": "Elixir of the Ember Ward", "elixir_ward_cold": "Elixir of the Frost Ward", "elixir_ward_lightning": "Elixir of the Storm Ward", 
	"elixir_ward_poison": "Elixir of the Venom Ward", "elixir_ward_arcane": "Elixir of the Arcane Ward", "elixir_ward_physical": "Elixir of Stoneskin", 
	"elixir_s_ward_fire": "Ember Ward", "elixir_s_ward_cold": "Frost Ward", "elixir_s_ward_lightning": "Storm Ward", "elixir_s_ward_poison": "Venom Ward", 
	"elixir_s_ward_arcane": "Arcane Ward", "elixir_s_ward_physical": "Stoneskin", 
	"alc_fx_insight": "+5% XP", "alc_fx_fortune": "+10% Gold", "alc_fx_plunder": "+5% Magic", "alc_fx_vigor": "+5% Life", 
	"alc_fx_wrath": "+4% Damage", "alc_fx_swiftness": "+6% Speed", "alc_fx_ward_fire": "+10% Fire", "alc_fx_ward_cold": "+10% Cold", 
	"alc_fx_ward_lightning": "+10% Lightning", "alc_fx_ward_poison": "+10% Poison", "alc_fx_ward_arcane": "+10% Arcane", "alc_fx_ward_physical": "+6% Physical", 
	"alc_group_fortune": "Fortune", "alc_group_battle": "Battle", "alc_group_ward": "Wards", 
	"alc_d_fortune": "More of what monsters leave behind. One elixir at a time. Lost when you die.", 
	"alc_d_battle": "Stronger in every fight. One elixir at a time. Lost when you die.", 
	"alc_d_ward": "Less damage of one kind. Brew it for the zone you farm. Lost when you die.", 
	"alc_role": "Herbs in, elixirs out. No gold needed", "alc_stock": "YOUR HERBS", "alc_herb_tip": "Herbs drop from monsters. Elites 3×, bosses 12× as often.", 
	"alc_left": "%s left", "alc_dur": "DURATION", "alc_hours": "%d h", "alc_herbs_x": "×%s herbs", "alc_base": "base cost", 
	"alc_brew_h": "Brew  ·  %d h", "alc_short": "Not enough herbs for this duration.", "pot_upgrade_herbs": "Upgrade", 
	"elixir_s_insight": "Insight", "elixir_s_fortune": "Fortune", "elixir_s_plunder": "Plunder", "elixir_s_vigor": "Vigor", "elixir_s_wrath": "Wrath", 
	"elixir_s_swiftness": "Swiftness", 
	"alc_rule": "Only one elixir works at a time, and you lose it when you die.", 
	"alc_none": "No elixir active", "alc_brew": "Brew", "alc_brew_tip": "Brewed and drunk at once", "alc_replaces": "Replaces %s.", 
	"alc_renews": "Starts its time anew.", "alc_lost_tip": "Lost when you die.", 
	"ask_brew_replace": "%s still works for %s. A new elixir replaces it.\nBrew anyway?", 
	"err_no_elixir": "That elixir is unknown", "err_elixir_level": "Your level is too low for elixirs", "alc_level": "Alchemy opens at level %d.", "err_elixir_dead": "Not while you are down", 
	"msg_elixir_on": "%s  ·  %d h", "msg_elixir_time": "%s has worn off", "msg_elixir_death": "%s is lost", 
	"tip_elixir": "%s\n%s\n%s left  ·  lost when you die", "pot_tier": "Potion tier %d / %d", "pot_charges": "Charges: %d / %d", 
	"pot_desc": "Heals %s + %s%% of max life over %s s  (≈ %s)  ·  %s s cooldown", 
	"pot_use": "Drink now  (Q)", "pot_use_cd": "Ready in %s s", "pot_use_tip": "Drink one charge by hand  ·  key Q", 
	"pot_auto": "Health Potion Auto-Use", "pot_auto_off": "Off", "pot_auto_at": "below %d%% HP", 
	"pot_auto_hint": "Your Health Potion is used automatically when your HP drops below this percentage of your maximum HP. Slide to the far left to turn it off.", 
	"pot_next": "Next: %s  ·  %s + %s%%  ·  level %d", 
	"adv_potion_up": "A stronger potion can be brewed now: %s. Bring the herbs and the gold to the Workbench (V), under Alchemy.", 
	"adv_research": "Your %s can be researched now. At the Workbench (V), to unseal its power.", 
	"adv_uber": "The Uber boss is waiting. Today's kill is still open. You find it in the World window, under Uber.", 
	"adv_elixir": "Elixirs are open now: one hour of more experience, gold, loot, life or damage. Brew them at the Workbench (V), under Alchemy. Monsters drop the herbs.", 
	"adv_herbs": "Herbs! Monsters drop Bloodroot, Moonpetal and Duskcap. Alchemy at the Workbench (V) needs them to upgrade your health potion and to brew elixirs.", 
	"nt_special": "%d special node to pick", "nt_specials": "%d special nodes to pick", 
	"nt_special_tip": "You can pick a special node on your talent board. It's free and very strong, don't skip it. Talents (T).", 
	"nt_talent": "%d Combat Talent point available", "nt_talents": "%d Combat Talent points available", "nt_talent_tip": "Spend it on a constellation board. Talents (T).", "nt_asc": "%d Ascendancy point available", "nt_asc_pick": "Choose your Ascendancy", "nt_asc_tip": "Talents (T), first tab: pick a direction for your class and spend its points.", "nt_paragon": "%d Paragon points available", "nt_star_slot": "Talent slot %d opened", "nt_star_slot_tip": "Put a sub board into it. Talents (T).", "nt_slot": "Skill slot %d unlocked (%s)", "nt_slot_tip": "Put a skill into it. Abilities (A).", "nt_skills": "Level %d: %d new skills unlocked", "nt_skills_tip": "Look at them in your Skill Backpack. Abilities (A).", "nt_potion_up": "Stronger potion available", "nt_research": "An item can be researched", "nt_uber": "The Uber boss is waiting", "nt_elixir": "Elixirs are open", "nt_herbs": "Herbs found", "adv_go": "Click to go there", "adv_tip_do": "Something to do: click for a hint", "adv_tip_know": "Something new: click for a hint", 
	"pot_upgrade": "Upgrade  (%s gold)", "pot_herbs": "Also needs %s: herbs drop from monsters.", 
	"err_no_herbs": "Not enough herbs: monsters drop them while you fight", "pot_max": "Your potion has reached the highest tier.", 
	"pot_drop": "Monsters drop charges: %s%% per normal encounter, always from elites, mini-bosses and bosses.", 

	"tab_minion": "Pets", "tip_minion": "Pets: your collection and the one at your side  ·  key M", 
	"min_progress": "Collection  %d / %d", "min_active": "At your side: %s", "min_none": "No pet at your side", 
	"min_summon": "Summon", "min_dismiss": "Dismiss", "min_unknown": "Not found yet", "min_unknown_how": "Pull it with Pet Stones and claim its Print to reveal its name and its trick.", 
	"min_source": "Dropped by %s", "min_chance": "%s%% per kill", "min_tradable": "Tradable", "min_bound": "Not tradable", 
	"min_hint": "Pull pets with Pet Stones (bosses drop them). Claim a Print to unlock the pet for every hero on your account. Claim the same pet again for more stars (up to 5). One pet follows you and fights with its own trick.", "msg_exec": "Executed", "msg_counter": "Counter", "msg_toll": "Toll", "msg_yank": "Yank", "msg_kit_reset": "New abilities, talents and relics: %d talent points are free again  (keys A and T)", 
	"fam_beast": "Beast", "fam_undead": "Undead", "fam_humanoid": "Humanoid", "fam_elemental": "Elemental", "fam_demon": "Demon", "fam_dragon": "Dragon", 
	"msg_minion": "Print: %s!", "msg_minion_toast": "Pet Print found: %s", "msg_minion_dup": "Pet Print found: %s", 
	"err_no_minion": "You have not found this pet", "err_no_seal": "No seal left to break", 

	"rar_abyssal": "Abyssal", "aby_name": "Abyssal %s %s", "msg_abyssal": "ABYSSAL!", 
	"aby_title_knight": "of the Drowned King", "aby_title_ranger": "of the Hollow Hunt", "aby_title_mage": "of the Black Star", 
	"aby_title_assassin": "of the Silent Deep", "aby_title_monk": "of the Sunken Temple", "aby_title_elementalist": "of the Four Winds", "aby_title_any": "of the Endless Depth", 
	"verify_head": "Checking with the server…", "verify_sub": "Locked for a moment. Then it's yours.", "err_verify_wait": "Still being checked by the server. One moment.", "verify_ok_1": "Checked: %s is yours", "verify_ok_n": "Checked: %d finds are yours", "tip_sealed": "Sealed", "tip_seal_line": "◆ Sealed stat", "tip_seal_how": "Click the item and pick Break seal.\nEach seal shows two top stats, you keep one. It's free.", "seal_act": "Break seal", "seal_act_tip": "Shows two top stats, you keep one. Free, but final.", "seal_primary": "Main stat", "seal_secondary": "Utility stat", "seal_left": "%d of %d seals left", 
	"tip_tradable": "Tradable", "tip_bound": "Not tradable", 
	"seal_btn": "Break seal (%d)", "seal_title": "Seal %d of %d: pick one stat", "seal_cancel": "Later", 
	"seal_note": "The choice is final.", 



	"navtip_profile": "Profile  ·  key F", "navtip_rank": "Leaderboard  ·  key Y", "navtip_mail": "Mailbox", "navtip_log": "Combat log  ·  key B", 
	"tab_outfit": "Outfits", "outfit_btn": "Outfit", "outfit_btn_sub": "Change how your hero looks", "outfit_btn_tip": "Outfits: choose a skin for your hero", "outfit_head": "%s skins", "outfit_sub": "Change how your hero looks. Skins only change the look, never your power.", 
	"outfit_default": "Default", "outfit_worn": "Wearing", "outfit_soon": "Coming soon", "outfit_locked_tip": "More skins are on the way", 
	"outfit_foot": "A skin works for every %s hero on your account.", 
	"outfit_owned": "Click to wear", "outfit_click": "Click the card to wear it", "outfit_shop": "Coming to the shop soon", "outfit_shop_short": "Shop soon", 
	"tab_bestiary": "Bestiary", "navtip_bestiary": "Bestiary  ·  key E", "best_act": "Act %d", 
	"best_mastered": "Mastered %d / %d", "best_rule": "Master a monster with %d kills, a mini-boss with %d and an act boss with %d. Every mastery is a bonus for this hero.", 
	"best_bonus": "BESTIARY BONUS", "best_none": "Nothing mastered yet", "best_empty": "No monsters here.", 
	"best_kind_normal": "Monster", "best_kind_mini": "Mini-boss", "best_kind_boss": "Act boss", "best_kills_n": "%s kills", "best_kills_1": "1 kill", 
	"best_no_bonus": "Counted - no bonus", "best_mod_gf_bp": "+%s Gold Find", "best_mod_xp_bp": "+%s XP", "best_mod_dmg_bp": "+%s Damage", 
	"best_mod_hp_bp": "+%s Life", "best_mod_mf_bp": "+%s Magic Find", "msg_best_done": "Bestiary: %s mastered!  %s", 
	"navtip_guide": "Guide", "navtip_opt": "Settings  ·  key O", "tip_menu": "Menu: character, inventory and everything else  ·  key I", 
	"tip_auto_btn": "Auto: %s  ·  key R", "tip_map_btn": "World map  ·  key W", 
	"tab_bench": "Workbench", "tip_auction": "Market: auction house and mailbox  ·  key U", "tip_trade": "Trading House: buy and sell with other players from level 20. The Steam market is inside too, from level 1  ·  key J", "bench_hub_hint": "Pick a workshop and click a tool to open it", "bench_back": "Back to the workbench overview", "bench_locked_relic": "Opens with Bloodmoon", 
	"bench_upgrade": "Crafting", "bench_upgrade_d": "Add or reroll values on gear", "bench_reforge": "Crafting", "bench_reforge_d": "Add or reroll values on gear", 
	"bench_socket": "Add Socket", "bench_socket_d": "Open a socket on an item", "bench_remove": "Remove Gems", "bench_remove_d": "Break gems out of an item", 
	"bench_cut": "Gem Crafting", "bench_cut_d": "Combine gems into better ones", "bench_trade": "Gem Trade", "bench_trade_d": "Buy and sell gems", 
	"bench_corrupt": "Corruption", "bench_corrupt_d": "Spend a shard to corrupt an item", "bench_exchange": "Taz Exchange", "bench_exchange_d": "Turn Small Taz or gold into Flame Taz", "exc_rate": "%s : 1", "exc_max": "Max", "exc_go": "Exchange", "exc_sub": "Melt %s Small Taz into one Flame Taz. It only works this way round.", "exc_short": "Needs %s Small Taz: you have %s.", "exc_tab_taz": "Small Taz", "exc_tab_gold": "Gold", "exc_sub_gold": "Pay %s gold for one Flame Taz. Handy when you run low on Small Taz.", "exc_short_gold": "Needs %s gold: you have %s.", "msg_taz_up": "+%d Flame Taz", "bench_alchemy": "Alchemy", "bench_alchemy_d": "Elixirs and potion upgrades", 
	"bench_mythic": "Mythic Research", "bench_mythic_d": "Unseal a Mythic item", "bench_primal": "Primal Research", "bench_primal_d": "Unseal a Primal item", 
	"tab_npc": "Workbench", "tip_npc": "Workbench: crafting, upgrades, gems, alchemy and Sigils  ·  key V", 
	"npc_smith": "Hadrik, the Blacksmith", "npc_smith_n": "Hadrik", "npc_smith_role": "Blacksmith", "npc_smith_say": "Steel remembers every blow. What shall it be?", 
	"npc_gem": "Vessa, the Gemcutter", "npc_gem_n": "Vessa", "npc_gem_role": "Gemcutter", "npc_gem_say": "Every stone hides a better one. Show me yours.", 
	"npc_upgrade": "Crafting", "npc_salvage": "Salvage", "npc_reforge": "Reforge", "npc_reforge_d": "Reroll one value of an item", 
	"smith_reforge": "Reforge", "smith_reforge_d": "Rerolls the chosen value into a different one. Once a value is chosen, only that one can be reforged on this item.", 
	"smith_reforge_pick": "Click to choose this value", "smith_reforged": "Reforged!", 
	"err_reforge_rarity": "Only Rare or better gear can be reforged", "err_reforge_abyssal": "Abyssal gear can't be reforged", "err_reforge_no_value": "Pick a rolled value", 
	"err_reforge_greater": "Greater Affixes can't be reforged", "err_reforge_locked": "Another value of this item was already reforged", "err_reforge_none": "Nothing else can roll here", "npc_trade": "Trade", "npc_socket": "Add Socket", "npc_remove": "Remove Gems", "npc_cut": "Gem Crafting", 
	"npc_upgrade_d": "Add or reroll values on an item", "npc_exchange": "Taz Exchange", "npc_exchange_d": "Small Taz or gold into Flame Taz", "npc_salvage_d": "Break gear into materials", "npc_trade_d": "Buy and sell gems", 
	"npc_socket_d": "Open a socket, set a gem", "npc_remove_d": "Free a socket again", "npc_cut_d": "Ten gems make a finer one", 

	"npc_relic": "Tobin, the Artificer", "npc_relic_n": "Tobin", "npc_relic_role": "Artificer", "npc_relic_say": "Old things whisper if you listen. Bring me something ancient.", "npc_relic_locked_role": "Not yet arrived", 
	"npc_relic_locked": "Someone will wait here once you reach Bloodmoon.", "npc_research": "Research", "npc_research_d": "Unlock a Mythic (from Dusk) or Primal item (from Bloodmoon)", 
	"npc_research_mythic": "Mythic Research", "npc_research_mythic_d": "Unlock a Mythic item (from Dusk)", "npc_research_primal_d": "Unlock a Primal item (from Bloodmoon)", "tab_shop": "Star Shop", "npc_research_primal": "Primal Research", "tab_relic_mythic": "Mythic Workbench", "tab_relic_primal": "Primal Workbench", 
	"rel_place_mythic": "Place a sealed Mythic item on the workbench", 
	"rel_what_mythic": "Mythic items fall sealed on Dusk and Bloodmoon, without any stats. Tradeable while they stay so. Once you reach Dusk they can be researched here: each becomes one of the Mythic items of your class for its slot (a weapon keeps its own class).", 
	"err_relic_wrong_mythic": "That is no sealed Mythic item. Primal items go to the Primal Workbench", "err_relic_wrong_primal": "That is no Primal item. Sealed Mythics go to the Mythic Workbench", 
	"tab_relic": "Workbench", "itip_relic": "Click: place it on the workbench", "itip_divine_research": "Sealed. Research it before wearing it:\nWorkbench (V)  ›  Primal Research", "rel_btn": "Research", "rel_place": "Place a Primal item on the workbench", 
	"rel_what": "What lies sealed", 
	"rel_what_d": "Primal items fall sealed on Bloodmoon, without any stats. Tradeable while they stay so. Once you reach Bloodmoon they can be researched here: armor and jewelry awaken with the power of a KON item of the same slot, weapons with a primal power of their own.", 
	"rel_known": "Researched", "rel_free": "Free of charge", "rel_cost": "%s gold  ·  %d Earth Essence (you have %d)", "rel_can": "What it may become", 
	"rel_can_armor": "One of %d powers: those of the KON items for the %s slot. Which one is decided by the research.", 
	"rel_can_weapon": "One of %d primal weapon powers of its class. Which one is decided by the research.", 
	"rel_say_idle": "Place a sealed item to research it.", "rel_say_ready": "Ready: research it to wake its power.", "rel_say_poor": "Not enough gold or materials.", 
	"rel_say_known": "Its power is already awake.", "rel_say_done": "Research complete: its power is yours.", 
	"msg_researched": "%s awakens: %s", "msg_divine_find": "Primal item found: %s. Research it at the Workbench (V)", "msg_mythic_find": "Mythic item found: %s. Research it at the Workbench (V)", 
	"mythic_blank_name": "Sealed Mythic %s", "tip_mythic_blank": "Unresearched, so it has no stats yet. The research at the Workbench rolls everything (from Dusk on): which Mythic of your class it becomes for this slot (a weapon keeps its own class), its stats and its item level.", 
	"tip_mythic_trade": "Tradeable on the Steam Market until it is researched.", "itip_mythic_research": "Sealed. Research it before wearing it:\nWorkbench (V)  ›  Mythic Research", 
	"err_mythic_unknown": "Sealed Mythic item: research it at the Workbench (V) first", "err_research_dusk": "Reach Dusk to research Mythic items", 
	"err_research_bloodmoon": "Reach Bloodmoon to research Primal items", 
	"rel_can_mythic": "One of %d Mythic items for the %s, %s slot. Which one is decided by the research.", "rel_say_later": "Not yet: go further into the world first.", 
	"err_reliquary_closed": "Reach Bloodmoon to unlock research at the Workbench", "err_not_divine": "Only sealed Mythic and Primal items can be researched", "err_researched": "Already researched", 
	"npc_corrupt_n": "Maren", "npc_corrupt_role": "Rotseer", "npc_corrupt_say": "Everything rots in the end, dear. Let me show you how lovely it can be.", 
	"npc_corrupt": "Corrupt Item", "npc_corrupt_d": "Spend a shard on an item", "cor_shards_camp": "Corruption Shards", 

	"tab_corrupt": "Corruption", "itip_corrupt": "Click: place it on the altar", 
	"depth_corrupt": "%s %d-%d  ·  Wave %d/%d  ·  Corrupted", 
	"corrupt_stage_tip": """This run is corrupted.
Every enemy has %d%% more life and damage, and a corrupted boss waits at the end.
If you die, the corruption fades.""", 
	"mob_corrupted": "Corrupted %s", "msg_corrupt_stage": "CORRUPTED", "msg_corrupt": "The stage is corrupted: enemies are %d%% stronger", 
	"msg_shard": "+1 %s", "clear_corrupt": "Corruption cleansed", 
	"shard_tainted": "Tainted Shard", "shard_blighted": "Blighted Shard", "shard_defiled": "Defiled Shard", "shard_dread": "Dread Shard", "shard_void": "Void Shard", 
	"shard_band": "Corrupts items of Item Level %d–%d", "shard_band_up": "Corrupts items of Item Level %d and above", 
	"shard_from": "Left behind by the boss of a corrupted stage", 
	"cor_head": "CORRUPT AN ITEM", "cor_place": "Place an item to corrupt it", "cor_btn": "Corrupt", "cor_items_hint": "Left-click: place the item", 
	"cor_shards": "Corruption Shards  ·  each one works on a range of item levels", "cor_pouch": "Corruption Shards", 
	"cor_card_tainted": "Tainted", "cor_card_tainted_d": "It is corrupted: nothing else changes.", "cor_card_tainted_tip": "The item is only corrupted.", 
	"cor_card_empowered": "Empowered", "cor_card_empowered_d": "One of its values rises by %d%%.", "cor_card_empowered_tip": "A random value of the item rises by %d%%.", 
	"cor_card_twisted": "Twisted", "cor_card_twisted_d": "It gains an extra corrupted value.", 
	"cor_card_twisted_tip": "The item gains an extra value. Any that can roll on its slot, even one it already has.", 
	"cor_say_idle": "Place an item you are willing to risk.", "cor_say_ready": "Needs a %s. There is no way back.", 
	"cor_say_none": "No %s: the bosses of corrupted stages drop them.", "cor_say_already": "This item is already corrupted.", 
	"cor_say_done_0": "Corrupted: nothing more, nothing less.", "cor_say_done_1": "Corrupted: a stat grew stronger.", "cor_say_done_2": "Corrupted: a new stat crept in.", 
	"cor_cost": "%d × %s  (you have %d)", 
	"cor_out_head": "One of three things happens:", "cor_out_0": "nothing else: it is only corrupted", "cor_out_1": "one of its values rises by %d%%", 
	"cor_out_2": "it gains an extra corrupted value. Any that can roll on this slot", 
	"cor_warn": "Corrupted items can never be upgraded, get no more sockets, and gems go neither in nor out. Only once per item.", 
	"cor_res_0": "Corrupted: nothing else changed.", "cor_res_1": "Corrupted: %s  (+%d%%)", "cor_res_2": "Corrupted value: %s", 
	"cor_done": "This item is already corrupted.", "cor_sealed": "Break all seals first.", 
	"tip_corrupted": "Corrupted", "tip_cor_extra": "Corrupted", "tip_cor_note": "No upgrades, no socket or gem changes", 
	"smith_corrupted": "Corrupted items can't be upgraded.", "gem_corrupted": "Corrupted: its sockets and gems can't be changed.", 
	"err_corrupted": "Corrupted items can't be changed", "err_cor_done": "This item is already corrupted", "err_cor_sealed": "Break all seals first", 
	"err_no_shard": "No matching Corruption Shard", 
	"stash_page_locked": "Locked", 

	"tab_gem": "Gems", 
	"gem_ruby": "Ruby", "gem_sapphire": "Sapphire", "gem_emerald": "Emerald", "gem_topaz": "Topaz", "gem_diamond": "Diamond", "gem_amethyst": "Amethyst", 
	"gem_tier_1": "Cracked", "gem_tier_2": "Dull", "gem_tier_3": "Clear", "gem_tier_4": "Fine", "gem_tier_5": "Pristine", "gem_tier_6": "Royal", 
	"gem_in_weapon": "Weapon", "gem_in_armor": "Armor", "gem_in_acc": "Ring or necklace", 
	"gem_owned": "In your pouch: %d", "gem_tier": "Tier %d gem", 
	"gem_drops": "Dropped by enemies of level %d–%d", "gem_drops_up": "Dropped by enemies of level %d and above", "gem_no_drop": "Never drops: craft it from ten %s", "gem_buy_vessa": "Never drops: buy it from Vessa for gold", "err_th_ult": "Ultimate items can only be traded on the Steam Market.", "mat_ult_cube": "Ultimate Cube", "mat_ult_cube_pl": "Ultimate Cubes", "mat_ult_cube_tip": "Ultimate Cube\nUpgrades your Cube to The Ultimate Cube (10 needed). Bosses and mini-bosses in Endless drop them in pouches, and Hadrik's Crafting Shop sells them for 300 Flame Taz.", "pouch_ult_cube_1": "Ultimate Cube Pouch", "pouch_ult_cube_3": "Pouch of 3 Ultimate Cubes", "err_no_ult_cube": "Not enough Ultimate Cubes. Bosses in Endless drop them in pouches.", "err_cube_ult_need": "Unlock all 30 stages first.", "err_cube_ult_have": "Your Cube is already The Ultimate Cube.", "cube_ult_btn": "Ultimate Cube", "cube_ult_title": "The Ultimate Cube", "cube_ult_from": "The Cube", "cube_ult_l1": "Your 30 stages stay for good and can't be rerolled anymore.", "cube_ult_l2": "Stage 31 opens right away, 30 new red stages in total.", "cube_ult_l3": "Red stages cost Ultimate Cubes and only roll T3 to T0.", "cube_ult_info": "How The Ultimate Cube works", "cube_ult_info_d": "• Your 30 old stages stay for good. Hover the small bar under the Cube to see what each of them holds.\n• Stages 31 to 60 are the red stages. Only T3 to T0 roll there, and the values keep climbing.\n• Stage 31 costs 1 Ultimate Cube and 100,000,000 gold. Every further stage costs 1 Ultimate Cube and 200,000,000 gold more.\n• A reroll costs as much as its stage.\n• Stage 40 rolls a Mythic charm effect, stage 50 a Primal one, stage 60 a Primal (80%) or an Ultimate charm effect (20%).\n• Resetting takes only the red stages and costs 3 Ultimate Cubes.\n• Bosses and mini-bosses in Endless drop Ultimate Cubes in pouches.", "cube_ult_tip": "Upgrade to The Ultimate Cube: your 30 stages stay, and 30 new red stages open.", "ask_cube_ult": "Upgrade to The Ultimate Cube for %d Ultimate Cubes and %s gold?\nYour 30 stages stay for good and can't be rerolled anymore. 30 new red stages open, and only T3 to T0 roll there.", "cube_ult_stage_of": "Ultimate stage %d of %d", "cube_ult_mini_tip": "Your 30 Cube stages. They stay for good.", "curse_tip": "Curse on this run: %s. A new one each time the stage starts.", "curse_res_all": "-%s%% to all resistances", "curse_c_frail": "Frailty", "curse_c_weak": "Weakness", "curse_c_wither": "Withering", "curse_c_exposed": "Exposure", "curse_c_slow": "Sluggishness", "curse_c_dull": "Dullness", 

	"uber_endless": "Uber Endless", "uber_endless_stage": "Uber Endless-%d", "uber_endless_desc": "Past Endless-4000 it becomes Uber Endless: the monsters glow purple, hit a little harder and keep growing up to Endless-6000. Only here drop Uberforged Rares, Uber Rare Prints and Uber Keys.", "band_12": "Uberforged", "rar_uber_rare": "Uber Rare", "rar_uber": "Uber", "uprint_name": "Uber Rare Print: %s (E-%d)", "uprint_type": "Uber Rare Print · %s", "uprint_open": "Activate", "claim_title_uprint": "Activate Uber Rare Print", "uprint_becomes": "Becomes an Uber Rare %s for your %s.", "uprint_il": "Item level %s (Endless %s)", "uprint_shiny": "Always Shiny: values reach T1 and can be raised to T0.", "uprint_fx": "4th suffix, fixed: a random Sigil effect for this slot or a random Charm effect (Legendary to Ultimate). It can never be rerolled.", "uprint_how": "Activate it to get the item. All other values can be crafted as usual, and you can still bind a Sigil into it.", "uprint_steam_only": "Steam Market only", "claim_bound_uprint": "Once activated it can't go to the Steam Market or the Trading House anymore. You can still sell or salvage it like any Rare.", "pouch_uber_key": "Uber Key", "mat_uber_key": "Uber Key", "mat_uber_key_pl": "Uber Keys", "mat_uber_key_tip": "Uber Key\nOpens the Shapeshifter. You need at least one to go in, and it is only used up when he falls. Dying costs nothing. Drops in Uber Endless (from Endless-4001).", "uber_key_tip": "Open it to put the key into your currency bag. You need one for the Shapeshifter, and it is only used up when you beat him. Once opened it can't be traded anymore.", "uber_key_have": "Uber Keys: %d · used up only when you win", "uber_key_none": "No Uber Key · they drop in Uber Endless", "uber_key_need_btn": "Needs an Uber Key", "err_need_uber_key": "You need an Uber Key for this. They drop in Uber Endless (from Endless-4001).", "wd_uprint": "Uber Rare Print", "wd_uber_key": "Uber Key", "wd_uprint_tip": "A random slot. Its item level follows the stage it drops on. Activate it for an Uber Rare: always Shiny, with a fixed 4th suffix (a Sigil or Charm effect).", "wd_uber_key_tip": "You need one for the Shapeshifter.", "tip_uber_fx": "Uber suffix (fixed)", "tip_uber_charm": "Charm effect: %s", "tip_uber_charm_cls": "Only works for the %s", "tip_uber_bound": "Can't go to the Trading House. Sells and salvages like any Rare.", "tip_uberforged": "Uberforged: found in Uber Endless. Self-found only, it can't go to the Trading House.", "tip_shiny_d": "Values reach T1 (others stop at T2), and up to %d can be raised to T0. Same ranges per tier. Crafting costs twice as much.", "tip_lf_kept": "Kept by loot filter rule %d", "err_th_ur": "Uber Rares can't go to the Trading House.", "err_th_ue": "Uberforged items are self-found only and can't go to the Trading House.", "err_ur_bound": "Uber Rares are bound to your account. You can't sell or salvage them.", "err_use_print": "Activate this Print instead of opening it.", "err_cube_page_cd": "You can switch Cube pages again in a moment.", "cube_page_tip": "Cube pages: up to %d builds, all free. Only one page is active. After a switch the next one waits %d s.", "cube_page_wait": "Next switch in %d s", "stash_open_pouches_tip": "Opens every pouch in this pocket. Uber Rare Prints and Uber Keys stay.", "stash_take_pouches": "To backpack", "stash_take_pouches_tip": "Moves the pouches of this pocket into your backpack, as many as fit.", "lf_ue": "Uberforged", "lf_tn": "Values at", "lf_both_note": "Shiny: Yes and Plus: Yes together means only items that are Shiny and Plus at the same time.", "lf_sum_ue": "Uberforged", "lf_sum_notue": "not Uberforged", "lf_sum_tn": "%d+ values T%d+", "uber_reward_win": "Every win", "uber_key_nothing_h": "Nothing else drops", "uber_key_nothing": "In this fight only the win reward drops. No gold, gear or materials.", "msg_ukey_out": "No Uber Key left. Back to your last stage.", "cube_page_ask": "Switch to Cube page %d?\nThe values and charms of page %d stop working, and those of page %d take over. Your next switch waits %d s.", "cube_page_ok": "Use page %d", "tip_uber_craft": "Crafting on it costs three times as much.", "msg_uprint": "Uber Rare activated: %s", "abyss_endless": "Abyss", "abyss_desc": "Past Endless-6000 lies the Abyss, down to Endless-12000. Every monster carries shield layers of 1 Qa in front of its life, and big hits break several at once. Drop chances stay like on Endless-6000.", "endless_box_shield": "Shield layers", "abyss_shield_bar": "Shield x%s · %s each", "msg_shield_broken": "Shield broken!", "trait_a_pierce": "Abyss Piercing", "trait_a_pierce_tip": "Every hit ignores your barrier and goes straight to your Life.", "trait_a_sure": "Sure Strike", "trait_a_sure_tip": "You can't dodge its attacks.", "trait_a_venom": "Abyss Venom", "trait_a_venom_tip": "Every hit poisons you twice. The poison stacks up fast.", "trait_a_crush": "Crushing", "trait_a_crush_tip": "Every hit also takes 1.5% of your max Life, past armor, resistances and barriers.", "trait_a_unstop": "Unbreakable", "trait_a_unstop_tip": "Can't be stunned, frozen or rooted while its shield holds.", 
	"gem_desc": "Fits any empty socket. Ten of a kind can be crafted into one of the next tier.", 
	"gem_pouch": "Gem pouch", "tab_pouch": "Currency", "pouch_btn": "Currency Bag", "bag_title": "Backpack", "pouch_btn_tip": "Currency Bag: your currencies, Boss Keys and the gem pouch", "gem_pouch_hint": "Click a gem to select it", 
	"gem_pouch_socket": "YOUR GEMS", "gem_pouch_remove": "YOUR GEMS", "gem_pouch_trade": "YOUR GEMS", 
	"gem_pouch_cut": "YOUR GEMS  ·  click the grade to craft from", "gem_shop": "VESSA'S STOCK  ·  Cracked gems only", 
	"gem_short_weapon": "Weapon", "gem_short_armor": "Armor", "gem_short_acc": "Jewelry", "gem_have": "Owned: %d", 
	"gem_buy_n": "Buy %d", "gem_buy_tip": "Buy %d × %s for %s gold", "gem_sell_sub": "Owned: %d  ·  sells for %s gold each", 
	"gem_craft_note": "Crafting turns %d gems of the same kind and grade, plus the gold shown above each grade, into 1 gem of the next grade. The number on a gem is how many you own. A gold corner marks gems you own enough of.", 
	"gem_head_socket": "ADD SOCKET", "gem_head_remove": "REMOVE GEMS", "gem_head_cut": "GEM CRAFTING", "gem_head_trade": "TRADE", 
	"gem_place_socket": "Place an item to add a socket or set a gem", "gem_place_remove": "Place a socketed item", 
	"gem_pick_cut": "Pick a gem on the right.\n\n%d of that gem plus gold become 1 gem of the next grade.", "gem_pick_trade": "Click a gem in your pouch to sell it. Higher grades are not for sale. They are made in Gem Crafting.", 
	"gem_items_hint": "Left-click: place the item", 
	"gem_sockets": "Sockets: %d / %d", "gem_level_low": "Only items requiring level %d+ can have sockets.", "gem_no_sockets": "This item can't hold sockets.", 
	"gem_sockets_max": "This item can't hold more sockets.", "gem_sealed": "Break all seals first.", 
	"gem_add_btn": "Add Socket", "gem_set_btn": "Set %s", "gem_set_none": "Set gem", "gem_set_tip": "Pick a gem in the pouch, then set it into the first empty socket. It costs nothing.", 
	"gem_set_here": "Here it gives: %s", "gem_no_empty": "No empty socket", 
	"gem_bind": "A socket makes this item untradable forever.", "gem_destroy": "The gem is destroyed when it is removed. The socket stays.", 
	"gem_remove_btn": "Remove Gem", "gem_none_set": "No gems socketed", "gem_pick_pip": "Click a gem on the item to select it.", 
	"gem_empty": "Empty Socket", "gem_cut_one": "Craft 1", "gem_cut_all": "Craft max (%d)", "gem_cut_need": "%d × %s + %s gold", "gem_cut_cost": "For one gem you need:", "gem_cut_have": "(you have %s)", "gem_cut_top": "This is the highest tier.", 
	"gem_buy_btn": "Buy 1  (%s)", "gem_buy_only": "Only Cracked gems can be bought.", "gem_not_sold": "Not for sale: cut it from %d × %s.", "gem_go_cut": "Gem Crafting…", "gem_sell_btn": "Sell 1  (%s)", "gem_sell_all": "Sell all  (%s)", 
	"gem_done_socket": "Socket added!", "gem_done_set": "Gem set!", "gem_done_remove": "Gem removed", "gem_done_cut": "Crafted %d × %s", "gem_done_buy": "Bought %d × %s", "gem_done_sell": "Sold for %s gold", 
	"gem_pouch_empty": "No gems yet: buy them at the Workbench (V) under Gem Trade", 
	"gem_pouch_armed": "Click a glowing item to set it · right-click cancels", 
	"gem_pouch_nofree": "No free socket: add one at the Workbench (V)", 
	"gem_pouch_tip": "Click it, then click an item with a free socket, or drag it there. Setting a gem costs nothing; taking it out at the Workbench breaks it.", 
	"err_gem_no_sockets": "This item has no sockets. Add them at the Workbench (V)", 
	"msg_gem": "+1 %s", "tip_sockets": "Sockets", "gems_btn": "Gems…", "gems_btn_tip": "Open the Workbench: sockets and gems", 
	"err_no_gem": "You don't have that gem", "err_no_socket": "No empty socket", "err_socket_level": "Only items requiring level 30+ can have sockets", 
	"err_socket_max": "This item can't hold more sockets", "err_socket_sealed": "Break all seals first", 

	"tab_smith": "Upgrade", "tip_smith": "Workbench: upgrade and salvage gear", 
	"smith_upgrade": "UPGRADE", "smith_place": "Click an item below to place it on the anvil.", "smith_place_short": "Place an item on the anvil", "smith_stock": "Materials", "smith_btn": "Upgrade", 
	"smith_anvil": "ANVIL", "smith_table": "REFORGING TABLE", "smith_title_up": "Blacksmith · Upgrade", "smith_title_rf": "Blacksmith · Reforge", 
	"gem_title_trade": "Gemcutter · Trade", "gem_title_socket": "Gemcutter · Add Socket", "gem_title_remove": "Gemcutter · Remove Gems", "gem_title_cut": "Gemcutter · Gem Crafting", "smith_salvage": "SALVAGE", "smith_salvage_btn": "Salvage", "smith_have": "You have %s  ·  needed %s", 
	"smith_upgrade_d": "Each upgrade raises one or two values of the item by 5 %.", "smith_salvage_d": "Breaks the item on the anvil into materials.", 
	"smith_salvage_worn": "Take it off first to salvage it.", "smith_salvage_locked": "Locked items can't be salvaged.", 
	"smith_salvage_btn_tip": "The item is destroyed and turns into these materials.", 
	"smith_hint": "Click: place on the anvil", 
	"smith_chance": "Success chance", "smith_gold": "Gold", "smith_ok": "Upgrade successful!", "smith_fail": "Upgrade failed", 
	"smith_fail_tip": "On a failure gold and materials are lost. The item keeps its level.", 
	"smith_salvage_all": "Salvage all", "smith_salvage_tip": "Salvage all %s (and below) in the backpack: %d items  →  %s\nLocked items are kept.", 
	"smith_result": "Salvage Result:", "upgrade_at_smith": "Upgrade…", "upgrade_at_smith_tip": "Upgrade it at the Workbench under Crafting", 

	"sel_new_title": "New Hero", "sel_slot": "Slot %d", "sel_empty": "Empty slot", 
	"sel_new": "New hero", "sel_play": "Play", "sel_continue": "Continue", "sel_delete": "Delete this hero", "sel_delete2": "Really delete? Click again", "sel_delete_cancel": "Keep this hero", 
	"sel_delete_q": "Delete %s for good?", "sel_delete_yes": "Delete", "sel_delete_no": "Keep", 
	"sel_level": "Level %d  ·  %s", "sel_level_s": "Lv %d  ·  %s", "sel_stage": "Stage %s", "sel_level_xs": "Lv %d", "sel_level_pxs": "Lv %d  ·  Z %d", "sel_level_p": "Level %d  ·  Zenith %d  ·  %s", "sel_played": "Played %s", "sel_level_ps": "Lv %d  ·  Z %d  ·  %s", 
	"sel_name": "Name", "sel_name_hint": "Name of your hero", "sel_create": "Create %s", "sel_back": "Back", 
	"sel_pick": "Choose your hero", "sel_pick_cls": "Choose a class", "sel_move_tip": "Drag to move the strip", 
	"sel_core_knight": "Resolve: every hit you take hardens you, so you take less damage per stack. Skullsplitter spends it all for a heavier blow.", 
	"sel_core_ranger": "Marks: your arrows mark the prey, and every Mark makes it take more damage. Deadeye cashes them in.", 
	"sel_core_mage": "Reactions: fire, frost and lightning set each other off. Thermal Shock, Shatter and Overload.", 
	"sel_core_monk": "Trembling: Strikes make the ground shake under the enemy. Quakes shatter every stack for a heavier blow and return Ki.", 
	"sel_core_elementalist": "Attunement: every element you cast tunes you to it. Hold all four and you turn Prismatic, so your next Power hits twice as hard and leaves every mark.", 
	"sel_core_assassin": "Combo: Strikes build it, Finishers spend all of it and heal you for every point.", 
	"sel_note": "Click a class, enter a name (2–%d characters) and create your hero.", "err_name": "Enter a name with at least 2 characters", 
	"opt_menu": "Character select", "opt_menu_tip": "Save and return to the main menu. Create, switch or delete characters there.", 
	"opt_dev": "Console (F1)", "opt_dev_tip": "Developer console for testing: level, gold, items, keys …", 

	"tab_dev": "Developer Console", "dev_placeholder": "command :  e.g.  level 70   ·   gold 1000000   ·   item legendary weapon 70   ·   help", 
	"h": "h", "m": "min", "on": "On", "move_tip": "Hold and drag to move the game", "keys_hint": "Hover an icon to see its key  ·  Esc closes  ·  F1 console", 
	"hint_loot": "Tip: drops wait in Loot (G). Take them, then double-click to equip", 
	"hint_talent": "Tip: each level grants a talent point. Spend them under Talents (T)", 
	"hint_death": "Tip: stuck? Better gear, talent points or an earlier stage (W) get you further", 
	"hint_key": "Tip: a Boss Key. Every attempt at a zone boss costs one", 
	"hint_gem": "Tip: a gem. The Workbench (V) sets it into a socket", 
	"hint_bless": "Tip: a Charm. Double-click it in the backpack (I); the first slot opens at level %d", 
	"hint_auto": "Tip: R switches Auto. Advance moves on after a clear, Rerun farms this stage", 
	"tab_offline": "Welcome Back", "off_hello": "Welcome back, %s", "off_away": "You were away for %s", "off_rested": "Your hero rested while you were gone.", 
	"off_watch": "The Night Watch hunted for %s in %s", "off_watch_cap": "The Night Watch hunted for %s, its full limit, in %s", 
	"off_gold": "Gold", "off_xp": "Experience", "off_mobs": "Monsters slain", "off_level": "Level %d", "off_level_up": "Level %d  →  %d", "off_zenith": "Zenith %d", 
	"off_zenith_up": "Zenith %d  →  %d", "off_continue": "Continue", 
	"off_tip_locked": "Learn Night Watch (Life Skills) and your hero keeps hunting while the game is closed, up to %d hours of gold and experience are waiting when you return.", 
	"off_tip_longer": "The watch lasts %d hours. Long Watch and Endless Watch (Life Skills) stretch it to %d.", 
	"off_tip_max": "The watch lasts %d hours. That is as long as it gets.", "off_tip_rule": "Gold and experience come from the furthest stage you have reached. Items only drop while you play.", 
	"tab_guide": "Guide", "opt_guide": "Game Guide", "opt_guide_tip": "Every mechanic, stat and item rarity explained", 
	"tab_log": "Combat Log", "log_tab_combat": "Combat", "buff_left": "%s s left", "buff_more": "%d more effects", "aftershock": "Aftershock", "log_tab_damage": "Damage", "meter_stage": "This Stage", "meter_all": "Overall", "meter_reset": "Reset", 
	"meter_reset_tip": "Start counting from zero", "meter_total": "Damage", "meter_dps": "DPS", "meter_time": "Fight time", 
	"meter_empty": "No damage yet - it shows up here as soon as you fight.", "meter_col_hits": "Hits", "meter_col_crit": "Crit", 
	"meter_col_dps": "DPS", "meter_col_dmg": "Damage", "meter_col_share": "Share", "log_tab_deaths": "Deaths  ·  %d", "log_filter_all": "All", "log_filter_out": "Dealt", "log_filter_in": "Taken", 
	"log_clear": "Clear", "log_empty": "Nothing yet: the log fills as soon as your hero fights.", "log_no_deaths": "No deaths so far. Long may it last.", 
	"log_paused": "Scrolled up: wheel down to follow", "log_effect": "Effect", "log_ambush": "Ambush (%s)", "log_thorns": "Thorns", "log_unknown": "something", 
	"log_hits": "hits", "log_crits": "crits", "log_for": "for", "log_n_enemies": "%d enemies", "log_n_crits": "(%d crits)", "log_ticks": "burns into", "log_hits_you": "hits you for", 
	"log_crits_you": "crits you for", "log_ticks_you": "costs you", "log_dodged": "You dodge %s", "log_blocked": "%s cannot touch you", "log_absorbed": "Your shield absorbs %s's hit", "log_potion": "Your potion restores %s Life", 
	"log_eheal": "%s heals for %s", "log_kill": "%s falls", "log_died": "You were slain by %s", "log_wave": "Wave %d/%d", "log_clear_stage": "Stage %d-%d cleared", 
	"log_lvl": "Level %d reached", "log_plvl": "Zenith level %d reached", "log_revive": "You are back on your feet", 
	"log_slain_by": "Slain by %s", "log_level": "Level %d", "log_corrupted": "Corrupted", "log_no_detail": "Nothing was recorded before this death.", 
	"log_blow": "Killing blow", "log_critical": "critical", "log_total": "The last %s s: %s damage, %d%% of your Life (%s)", "hp_log_tip": "Life\nClick: combat log (B)", "log_total_one": "One blow: %s damage, %d%% of your Life (%s)", 
	"log_h_sources": "Who hit you", "log_h_defense": "Your defenses there", "log_h_last": "The last hits", 
	"log_def_armor": "Armor stops %d%% of Physical", "log_def_mres": "Magic Resist stops %d%% of everything else", 
	"log_def_inf": "Infused zone: physical hits carry +%d%% %s.", "log_def_res": "Your %s Resistance: %d%%", 
	"dead_log": "Death log  ·  B", "dead_log_tip": "What killed your hero: the killing blow, the damage in the seconds before, and what your defenses stopped.", 
	"map_infused": "Infused: +%d%% %s", "map_infused_tip": "Infused: physical hits deal +%d%% %s damage here", 
	"inf_tip": "Infused zone: every physical hit of an enemy also deals %d%% of its damage as %s.\nMagic Resist and %s Resistance lower that part. Armor does not.", 
	"hint_infuse": "Tip: enemies here also deal %s damage. Magic Resist and %s Resistance help", 
	"keys_hint_live": "Hover an icon to see its key  ·  Esc closes a window  ·  N next stage  ·  R auto mode  ·  B combat log", 
	"salvage_all_lbl": "Salvage:", "salvage_all_tip": "Salvage every unlocked item in the backpack up to %s", "ask_salvage_all": "Salvage %d items (up to %s)?\nYou get: %s", "ask_sell_leg": "Sell %d items, %d of them legendary?\nYou get %s gold. Locked items stay.", "ask_salvage_leg": "%d of them are legendary!", "equip_best": "Equip best", "nothing_better": "Nothing better in the backpack", 
}



static func zone(z: int) -> String:
	return x(str(Defs.ZONES[clampi(z, 1, Defs.ZONE_COUNT) - 1]["name"]))


static func mob(type: String) -> String:
	return x(str(Defs.MOBS[type]["name"])) if Defs.MOBS.has(type) else type



static func enemy(e: Dictionary) -> String:
	if e.has("ub") and UberData.BOSSES.has(str(e["ub"])):
		return x(str(UberData.BOSSES[str(e["ub"])]["name"]))
	return mob(str(e["t"]))


static func has(key: String) -> bool:
	return EN.has(key)


static func t(key: String, args: Array = []) -> String:
	if audit and not _ui.has(key):
		_miss("t", key)
	var s: String = _ui.get(key, EN.get(key, key))
	if args.is_empty():
		return s
	return s % args




static func num(n: int) -> String:
	if absi(n) >= 1000000:
		return short(n)
	return num_full(n)


static func num_full(n: int) -> String:
	var s: = str(absi(n))
	var out: = ""
	while s.length() > 3:
		out = str(DEC_COMMA.get(lang, ",")) + s.substr(s.length() - 3) + out
		s = s.substr(0, s.length() - 3)
	return ("-" if n < 0 else "") + s + out



const SHORT_UNITS: = [[1000000000000000000, "Qi"], [1000000000000000, "Qa"], [1000000000000, "T"], [1000000000, "B"], [1000000, "M"], [1000, "K"]]



static func short(n: int) -> String:
	var a: int = absi(n)
	if a < 10000:
		return num_full(n)
	for u: Array in SHORT_UNITS:
		var b: int = int(u[0])
		if a >= b:
			var tenths: int = a / (b / 10)
			var txt: String = str(a / b) if tenths >= 1000 else dec(tenths, 1)
			return ("-" if n < 0 else "") + txt + str(u[1])
	return num_full(n)



static func dec(tenths: int, digits: int = 1) -> String:
	var whole: = absi(tenths) / 10
	var frac: = absi(tenths) % 10
	var s: = str(whole)
	if digits > 0 and frac != 0:
		s += ("," if DEC_COMMA.has(lang) and lang != "es-419" else ".") + str(frac)
	return ("-" if tenths < 0 else "") + s



static func pct(bp: int) -> String:
	return dec(bp / 10)



static func clock(seconds: int) -> String:
	return "%d:%02d" % [seconds / 60, seconds % 60]


static func duration(seconds: int) -> String:
	var h: = seconds / 3600
	var m: = (seconds % 3600) / 60
	if h > 0:
		return "%d %s %d %s" % [h, t("h"), m, t("m")]
	return "%d %s" % [m, t("m")]


static func life_name(id: String) -> String:
	return x(str(Defs.LIFE[id]["name"]))




const EABIL_NAME: = {"AirWarlordDamageUp": "Swelling Fury", "BeachCrabBossRevive": "Raise the Fallen", "BeachSquidExplode": "Death Burst", 
	"BeachTurtleBossSpit": "Frost Spit", "DefiledKeepDragonSpew": "Caustic Spew", "DefiledKeepDragonUndying": "Everliving Blood", 
	"DefiledKeepReaperStorm": "Storm Call", "DefiledKeepScarabBurst": "Carrion Burst", "DefiledKeepSuccubusHeal": "Dark Communion", 
	"EnemyBigHeal": "Mend", "EnemyHowl": "Bloodmoon Howl", "HobgoblinBloodFrenzy": "Blood Frenzy", "ManticoraPoisonSting": "Poison Sting", 
	"RaptorBleedAttack": "Rending Bite", "RedForestDragonDashAbility": "Dash", "RedForestDragonEarthAbility": "Earth Spikes", 
	"SnowhillFrostDragonIcebolt": "Ice Bolt", "SnowhillIceHoundCharge": "Charge", "SnowhillIceHoundLightningAttk": "Thunder Bite", 
	"SnowhillRockElementalLightingAttk": "Lightning Strike", "VolcanoDemonLordFireLaser": "Searing Ray", 
	"VolcanoDemonLordFlyingLaser": "Skyfire Ray", "VolcanoDemonLordWingSlam": "Wing Slam", "VolcanoDragonMeteor": "Magma Burst"}


static func eab(id: String) -> String:
	if EABIL_NAME.has(id):
		return x(EABIL_NAME[id])
	return x(str(DeskData.EABIL.get(id, {}).get("name", id)))



static func estatus(sid: String) -> String:
	return x(str(DeskData.ESTATUS.get(sid, {}).get("name", sid)))



static func estatus_tip(sid: String) -> String:
	var es: Dictionary = DeskData.ESTATUS.get(sid, {})
	var what: = ""
	if es.has("dot"):
		what = "%s damage every %s s" % [str(es["dot"][2]).capitalize(), dec(int(es["dot"][1]) / 100)]
		if es["dot"][3]:
			what += ", stacks"
	elif es.has("stun"):
		what = "cannot move or act"
	elif es.has("vuln"):
		what = "takes %d%% more damage" % Defs.VULNERABLE_PCT
	elif es.has("move_mult_bp"):
		what = "%d%% slower movement, %d%% slower attacks" % [ - int(es["move_mult_bp"]) / 100, - int(es.get("aspd_mult_bp", 0)) / 100]
	elif es.has("move_bp"):
		what = "%d%% slower movement" % ( - int(es["move_bp"]) / 100)
	return "%s: %s" % [estatus(sid), what] if what != "" else estatus(sid)


static func ab(id: String) -> String:
	return x(str(Defs.ABILITIES[id]["name"])) if Defs.ABILITIES.has(id) else id



static func stone_name(sg: String) -> String:
	if Defs.ABILITIES.has(sg):
		return x(str(Defs.ABILITIES[sg]["name"]))
	if SkillData.SUPPORTS.has(sg):
		return x(str(SkillData.SUPPORTS[sg]["name"]))
	return sg



static func support_desc(sg: String, gl: int, bb: bool) -> String:
	var d: Dictionary = SkillData.SUPPORTS[sg]
	var vals: = {}
	for m: Array in d["mods"]:
		vals[str(m[0])] = Sim.support_mod(m, gl)
	return kit_desc(x(str(d["desc"])), d["tok"], vals, bb)



static func support_req(sg: String) -> String:
	var f: String = str(SkillData.SUPPORTS[sg]["for"])
	return t("stone_for_skill", [x(str(Defs.ABILITIES[f]["name"]))]) if Defs.ABILITIES.has(f) else f



static func stone_block(sim: Sim, sg: String) -> String:

	if sim == null or not Defs.ABILITIES.has(sg):
		return ""
	match sim.stone_usable_error(sg):
		"weapon":
			var ws: Array = []
			for w: String in Defs.ABILITIES[sg]["wt"]:
				ws.append(t("w_" + w))
			return t("stone_needs_w", [" / ".join(ws)])
		"level":
			return t("stone_needs_lvl", [int(Defs.ABILITIES[sg]["lvl"])])
	return ""




static func ab_props(sid: String) -> String:
	if not Defs.ABILITIES.has(sid):
		return ""
	var out: Array = []
	for p: Variant in Defs.ABILITIES[sid].get("props", []):
		out.append(t("prop_" + str(p)))
	return "  ·  ".join(out)


static func stone_tip(sim: Sim, item: Dictionary, bb: bool = false) -> String:
	var sg: String = str(item.get("sg", ""))
	var gl: int = int(item.get("gl", 1))
	var lines: Array = []
	var head: String = item_name(item)
	lines.append("[b]%s[/b]" % head if bb else head)
	if Defs.ABILITIES.has(sg):
		var sd: Dictionary = Defs.ABILITIES[sg]
		lines.append("%s  ·  %s  ·  %s" % [t("stone_skill"), t("abk_" + str(sd["kind"])), t("dt_" + str(sd["type"]))])
		lines.append(t("stone_lvl", [gl, Defs.MAX_ABILITY_LEVEL]))
		if not ab_props(sg).is_empty():
			lines.append(("[color=#b9d4ff]%s[/color]" % ab_props(sg)) if bb else ab_props(sg))
		var ws: Array = []
		for w: String in sd["wt"]:
			ws.append(t("w_" + w))
		lines.append(t("stone_weapons", [", ".join(ws)]))
		var lv: int = 1 + (gl - 1) * 9 / 19
		lines.append("")
		lines.append(ability_desc(sg, lv, bb))
		var cost: int = int(sd["cost"])
		if cost > 0:
			lines.append(t("ab_cost", [cost, t("res_mage")]))
		if int(sd["cd"]) > 0:
			lines.append(t("ab_cd", [kit_num(int(sd["cd"]) * 10, "n")]))
		if int(sd.get("gain", 0)) > 0:
			lines.append(t("ab_gain", [int(sd["gain"]), t("res_mage")]))
		if gl > 1:
			lines.append(t("stone_lvl_dmg", [kit_num((gl - 1) * Defs.STONE_LVL_DMG_BP, "%")]))
		if int(item.get("gq", 0)) > 0:
			lines.append(t("stone_more", [kit_num(int(item["gq"]), "%")]))
		var sup_names: Array = []
		for sp: Variant in sd.get("sups", []):
			sup_names.append(x(str(SkillData.SUPPORTS[str(sp)]["name"])).get_slice(": ", 1))
		if not sup_names.is_empty():
			lines.append(t("stone_its_sups", [", ".join(sup_names)]))
		if sd.has("src") and Defs.ABILITIES.has(str(sd["src"])):
			lines.append(t("stone_from", [ab(str(sd["src"]))]))
		if sim != null:
			var block: String = stone_block(sim, sg)
			if block != "":
				lines.append(("[color=#ff7a6b]%s[/color]" % block) if bb else block)
	elif SkillData.SUPPORTS.has(sg):
		var sup_u: bool = bool(SkillData.SUPPORTS[sg].get("ult", false))
		lines.append(t("stone_support_ult" if sup_u else "stone_support"))
		lines.append(t("stone_sup_full"))
		lines.append("")
		lines.append(support_desc(sg, gl, bb))
		lines.append(support_req(sg))
		lines.append(t("stone_sup_drop_ult") if sup_u else t("stone_sup_drop", [Defs.STONE_SUP_LVL]))
		if Items.steam_tradable(item):
			lines.append(t("stone_sup_trade_ult" if sup_u else "stone_sup_trade"))
		return "\n".join(lines)
	if gl < Defs.MAX_ABILITY_LEVEL:
		lines.append(t("stone_xp", [int(item.get("gx", 0)), Defs.ability_xp_need(gl)]))
	else:
		lines.append(t("stone_xp_max"))
	return "\n".join(lines)



static var _an_rx: RegEx = null


static func kit_num(v: int, fmt: String) -> String:
	var a: = absi(v)
	var div: int = 100 if fmt == "%" else 10000
	var whole: int = a / div
	var frac: int = (a % div) * 10 / div
	var s: String = str(whole) if frac == 0 else "%d.%d" % [whole, frac]
	if fmt == "n":
		return s
	return s + "%" if fmt == "%" else s + " " + fmt







static func rar_name(item: Dictionary) -> String:
	if Items.is_uber_rare(item):
		return t("rar_uber_rare")
	if Items.is_uprint(item) or Items.is_uber_key(item):
		return t("rar_uber")
	if Items.is_ultimate(item):
		return t("rar_ultimate")
	return t("rar_" + Defs.RARITY_KEYS[clampi(Items.shown_rar(item), 0, Defs.RARITY_KEYS.size() - 1)])


static func uq_desc(d: Dictionary, bb: bool = false) -> String:
	var desc: String = x(str(d.get("desc", "")))
	var toks: Variant = d.get("tok")
	if typeof(toks) != TYPE_DICTIONARY or (toks as Dictionary).is_empty():
		return desc
	var vals: = {}
	for k: String in toks:
		vals[k] = int(toks[k][0])
	return kit_desc(desc, toks, vals, bb)


static func kit_desc(desc: String, toks: Dictionary, vals: Dictionary, bb: bool) -> String:
	var out: = desc
	if bb:
		out = out.replace("[", "[lb]")
	for k: String in toks:
		var num: = kit_num(int(vals[k]), str(toks[k][2]))
		out = out.replace("{%s}" % k, "[color=#5fe65f]%s[/color]" % num if bb else num)

	if out.contains("a 8") or out.contains("a 11") or out.contains("a 18") or out.contains("a [color=#5fe65f]8") or out.contains("a [color=#5fe65f]11")\
	or out.contains("a [color=#5fe65f]18"):
		if _an_rx == null:
			_an_rx = RegEx.new()
			_an_rx.compile("\\b([Aa]) ((?:\\[color=#5fe65f\\])?)(8\\d*|1[18](?!\\d))")
		out = _an_rx.sub(out, "$1n $2$3", true)
	return out



static func talent_desc(id: String, rank: int, bb: bool) -> String:
	var t: Dictionary = Defs.TALENTS[id]
	var vals: = {}
	for k: String in t["tok"]:
		vals[k] = Sim.talent_tok(id, k, rank)
	return kit_desc(x(str(t["desc"])), t["tok"], vals, bb)



static func ability_desc(id: String, level: int, bb: bool) -> String:
	var a: Dictionary = Defs.ABILITIES[id]
	var vals: = {}
	for k: String in a["tok"]:
		vals[k] = int(a["tok"][k][0]) + int(a["tok"][k][1]) * (level - 1)
	return kit_desc(x(str(a["desc"])), a["tok"], vals, bb)




static func aura_desc(ak: String, level: int) -> String:
	var a: Dictionary = KitData.WYRM_AURAS[ak]
	var vals: = {}
	for k: String in a["tok"]:
		vals[k] = int(a["tok"][k][0]) + int(a["tok"][k][1]) * (level - 1)
	return kit_desc(x(str(a["desc"])), a["tok"], vals, true)



static func status_name(sid: String) -> String:
	var s: Dictionary = Defs.STATUS[sid] if Defs.STATUS.has(sid) else Defs.BUFFS[sid]
	return x(str(s["name"]))


static func status_desc(sid: String, level: int = 1) -> String:
	var s: Dictionary = Defs.STATUS[sid] if Defs.STATUS.has(sid) else Defs.BUFFS[sid]
	var vals: = {}
	for k: String in s["tok"]:
		vals[k] = int(s["tok"][k][0]) + int(s["tok"][k][1]) * (level - 1)
	return kit_desc(x(str(s["desc"])), s["tok"], vals, false)


static func item_name(item: Dictionary) -> String:
	var slot: String = item["slot"]
	if slot == "res" and str(item.get("res", "")) == "mat":
		return "%d × %s" % [int(item.get("n", 1)), t("mat_" + str(item.get("rid", "")))]
	if slot == "stone":
		var sn: String = stone_name(str(item.get("sg", "")))
		return t("stone_gleam", [sn]) if int(item.get("gq", 0)) > 0 else sn
	if slot == "bless":
		return x(str(BlessData.BLESSINGS.get(str(item.get("bl", "")), {}).get("name", "Charm")))
	if slot == "pouch":
		var upd: Dictionary = Items.pouch_info(item)
		if upd.has("urp"):
			return t("uprint_name", [t("slot_" + str(upd["urp"])), int(upd["b"])])
		return t("pouch_" + str(item.get("pouch", "")))
	if slot == "sigil":
		return t("sigil_name", [x(Items.sigil_name(str(item.get("sig", ""))))])
	if slot == "minion":
		return t("pet_print", [x(str(MinionData.MINIONS.get(str(item.get("mn", "")), {}).get("name", "Pet")))])
	if item.has("kon"):
		return x(str(KonData.ITEMS.get(str(item["kon"]), {}).get("name", "KON Item")))
	var base: String
	if slot == "weapon":
		base = t("w_" + str(item["wtype"]))
	elif str(item.get("cls", "")) == "":
		base = t("b_" + slot)
	else:
		base = t("b_%s_%s" % [slot, str(item["cls"])])
	var name: = base
	if item.get("aby", false):

		var who: String = str(item.get("cls", ""))
		name = t("aby_name", [base, t("aby_title_" + (who if who != "" else "any"))])
	elif Items.is_divine(item):
		name = x(Items.divine_name(item))
	elif Items.is_mythic_blank(item):
		name = t("mythic_blank_name", [base if slot == "weapon" else t("slot_" + slot)])
	elif item.has("uq") and WikiData.UNIQUES.has(str(item["uq"])) and Items.bound_sigil(item) == "":
		name = x(str(WikiData.UNIQUES[str(item["uq"])]["name"]))
	elif int(item["rar"]) >= Defs.Rarity.LEGENDARY:
		var group: = "leg_w" if slot == "weapon" else ("leg_j" if slot in ["ring", "necklace"] else "leg_a")
		var names: PackedStringArray = t(group).split("|")
		name = names[int(item["nm"]) % names.size()]
	else:
		var sfx: String = t("sfx_" + str(item["affixes"][0])) if not item["affixes"].is_empty() else ""
		var band: String = t("band_%d" % (ForgeData.UBER_BAND_IDX if item.get("ue", false) else ForgeData.base_band_idx(Items.item_level(item))))
		name = _tidy(t("name_pattern").format({"band": band, "base": base, "sfx": sfx}))
	if ForgeData.is_shiny(item):
		name = _tidy(t("name_shiny").format({"a": t("shiny"), "n": name}))
	if item.get("ancient", false):
		name = _tidy(t("name_shiny").format({"a": t("ancient"), "n": name}))
	if int(item.get("up", 0)) > 0:
		name += "  +%d" % int(item["up"])
	return name




static func _tidy(s: String) -> String:
	while s.contains("  "):
		s = s.replace("  ", " ")
	return s.strip_edges()



static func gem(id: String) -> String:
	var g: Dictionary = GemData.GEMS[id]
	return "%s %s" % [t("gem_tier_%d" % int(g["tier"])), t("gem_" + str(g["type"]))]



static func gem_line(id: String, slot: String) -> String:
	var bonus: Array = Items.gem_bonus(id, slot)
	return stat_line(str(bonus[0]), int(bonus[1]))



static func gem_tip(id: String, owned: int) -> String:
	var g: Dictionary = GemData.GEMS[id]
	var lines: Array = [gem(id), t("gem_tier", [int(g["tier"])])]
	for kind: String in ["weapon", "armor", "acc"]:
		lines.append("%s: %s" % [t("gem_in_" + kind), stat_line(str(g[kind][0]), int(g[kind][1]))])

	if int(g["tier"]) <= GemData.SHOP_TIER:
		lines.append(t("gem_buy_vessa"))
	else:
		lines.append(t("gem_no_drop", [gem("%s%d" % [str(g["type"]), int(g["tier"]) - 1])]))
	lines.append(t("gem_owned", [owned]))
	return "\n".join(lines)



static func hundredths(v: int) -> String:
	return "%d%s%02d" % [v / 100, "," if lang == "de" else ".", v % 100]


static func stat_line(key: String, v: int) -> String:
	if key == "wspd":
		return t("a_wspd", [hundredths(v)])
	if key.ends_with("_bp"):
		var s: = pct(v)
		if key == "aspd_bp" and v >= 0:
			s = "+" + s
		return t("a_" + key, [s])
	if key == "potions" and v != 1:
		return t("a_potions_n", [str(v)])
	return t("a_" + key, [str(v)])




static func stat_num(key: String, v: int) -> String:
	if key == "wspd":
		return hundredths(v)
	if key.ends_with("_bp"):
		return pct(v)
	return str(v)


static func greater_text(n: int) -> String:
	return t("tip_greater_1") if n == 1 else t("tip_greater_n", [n])



static func stat_name(key: String) -> String:

	var s: String = str(_ui.get("a_" + key, EN.get("a_" + key, key))).replace("%%", "").replace("%s", "").replace("+", "")
	while s.contains("  "):
		s = s.replace("  ", " ")
	return s.strip_edges().trim_suffix(":").trim_suffix("：")



const ITEM_LINE_ORDER: Array[String] = ["wdmg", "wspd", "armor", "str", "dex", "int", "dmg_flat", "dmg_bp", "dmg_physical_bp", "dmg_fire_bp", 
	"dmg_cold_bp", "dmg_lightning_bp", "dmg_poison_bp", "dmg_arcane_bp", "crit_bp", "critdmg_bp", "aspd_bp", "basic_bp", "strong_bp", 
	"special_bp", "skill_bp", "dot_bp", "boss_bp", "vuln_bp", "vs_healthy_bp", "vs_injured_bp", "vs_slowed_bp", "vs_stunned_bp", "vs_bleed_bp", 
	"vs_poison_bp", "vs_burn_bp", "vs_static_bp", "vs_distant_bp", "cdr_bp", "mcr_bp", "hp", "hp_bp", "armor_bp", "mres", "dodge_bp", "critres_bp", 
	"res_physical_bp", "res_fire_bp", "res_cold_bp", "res_lightning_bp", "res_poison_bp", "res_arcane_bp", "thorns", "mana", "manaregen", "potions", 
	"regen", "loh", "lok", "mok", "moc", "lodge", "heal_bp", "shield_bp", "potheal_bp", "potcd_bp", "dr_bp", "bigdr_bp", "mres_bp", "thorns_bp", 
	"minion_bp", "revive_bp", "move_bp", "potion_bp", "gf_bp", "mf_bp", "xp_bp"]





static func item_lines(item: Dictionary) -> Array:
	var out: Array = []
	var st: Dictionary = item["stats"]
	var sec: Array = Items.secondary_keys(item)
	for group: String in ["fixed", "primary", "secondary"]:
		for key: String in ITEM_LINE_ORDER:
			if not st.has(key):
				continue
			var g: String = "secondary" if key in sec else ("primary" if key in item["affixes"] else "fixed")
			if g == group:
				out.append([stat_line(key, Items.stat_of(item, key)), key, g])
	return out



static func paragon_value(key: String, points: int) -> String:
	var node: Dictionary = Defs.PARAGON[key]
	var v: int = points * int(node["per"])
	if str(node["stat"]).ends_with("_mhp_bp"):

		var sep: String = "," if DEC_COMMA.has(lang) and lang != "es-419" else "."
		var t: String = str(v / 100) + sep + ("%02d" % (v % 100))
		t = t.trim_suffix("0").trim_suffix("0").trim_suffix(sep)
		return "+" + t + "%"
	if str(node["stat"]).ends_with("_bp"):
		return "+" + pct(v) + "%"
	return "+" + num(v)
