class_name GuideData
extends RefCounted





const CHAPTERS: Array[Dictionary] = [
	{"id": "basics", "title": "The Basics", "sub": "How a run works", "icon": "icons/ui/hud_world", "body": "{h}Notices{/h}\nOn the right of the game strip, small notices tell you when something waits for you: Combat Talent or Ascendancy points to spend, a new skill slot, new skills at your level, a stronger potion and more (found herbs are not listed there). Click one: it disappears and the right window opens.\n\nDungekon Online runs with Steam. Steam has to be running when you start the game, and if you close Steam, the game saves and closes too.\n\nYour hero fights on his own. You choose [b]where[/b] he fights, [b]what[/b] he wears and [b]how[/b] he grows.\n\n{h}Zones and stages{/h}\n• 10 zones with 7 stages each. Stage 4 ends with a [b]mini-boss[/b], stage 7 with the [b]zone boss[/b].\n• A stage has 6 to 12 encounters. Up to 5 enemies can fight the hero in melee at once.\n• Beating a zone boss opens the next zone right away. No level needed.\n• On the world map a locked zone shows a skull under its marker: the boss before it is still missing.\n• Bottom right in the game bar, small next to the zone name: the stage you are on (for example [b]2-1[/b]).\n\n{h}Drop list{/h}  {k}W{/k}\nUnder the world map sits the [b]drop list[/b] of the stage you have selected. [b]Click a stage[/b] on the map to select it (a gold ring marks it). This does not move your hero. [b]Travel there[/b] at the top right of the list, or a [b]double-click[/b] on the stage, takes you there; on your own stage the button says [b]You are here[/b], on stages you can't enter yet [b]Locked[/b]. On the left the monsters of that stage. Monsters, Elites, the Mini-Boss and the Zone Boss; click one to see on the right what it can drop: gear (once per wave), materials, charms, KON items and Sigils (for every kill). Gear shows the [b]item level[/b] it can drop with in this zone. On Normal 10 × the enemy level (up to 2 levels lower), on Dusk and Bloodmoon the item level of the stage. The list follows the difficulty you have selected on the map. Stages you haven't reached stay a [b]?[/b]: their monsters, bosses and drops only show once you have reached the stage (the mini-boss at stage 4, the zone boss at stage 7).\n\n{h}Boss Keys{/h}\n• Every mini-boss drops [b]1 Boss Key[/b]. Entering stage 7 costs a key. Every attempt, also after a death.\n• Each difficulty has its own keys.\n• Out of keys? Your hero walks back to the mini-boss of the zone on his own and farms new ones there, whatever Auto is set to.\n\n{h}After a stage{/h}  {k}R{/k}\n• [b]Advance[/b]: on to the next stage. Without a key it fetches one from the mini-boss first. After 3 deaths in a row it falls back a stage for a while.\n• [b]Rerun[/b]: the same stage again (good for farming).\n• [b]Off[/b]: waits for you.\n\n{h}Difficulties{/h}\n• [b]Normal[/b] → [b]Dusk[/b] → [b]Bloodmoon[/b]. The next one opens when you beat 10-7.\n• On Dusk and Bloodmoon every enemy is level 70, with far more life and damage, but +50 % / +100 % XP and more loot. Dusk climbs from about 15 to 116 times the life of Normal enemies, so that its last zone leads straight into Bloodmoon (128 times, rising to 1,920 times). Upgraded gear (+1 to +12) is what carries you through.\n• From Dusk on only [b]Rare[/b] gear drops, no more Common or Uncommon.\n• Sigils drop with their own chance on every kill: {c3}Legendary{/c} from Normal zone 2 on, {c4}Mythic{/c} from Dusk on, {c5}Primal{/c} from Bloodmoon on, in Endless only Mythic and Primal. A monster 0.04 %, an elite or mini-boss 0.2 %, a zone boss 0.6 %, every stage further up a little more (+0.004 % per stage, but never more than 0.8 % for a monster, 2 % for an elite or mini-boss and 3 % for a zone boss). These are the chances for {c3}Legendary{/c}: a {c4}Mythic{/c} Sigil is 5 times rarer and a {c5}Primal{/c} one 20 times rarer. {kon}KON{/c} items drop more often the deeper the stage: the full chance on 10-7, 40 % of it on 1-1.\n• Next to Uber on the world map sits [b]Endless[/b]: 4,000 stages that keep getting harder, with their own leaderboard (see [b]Endless[/b]).\n• Beat 10-7 on Bloodmoon and the [b]Uber[/b] tab opens on the world map: the hardest bosses in the game, once a day (see [b]Uber Bosses[/b]).\n• [b]Infused zones:[/b] each zone has an element. Physical enemy hits add extra damage of it (Normal zones 6–10: 10 %, Dusk 20 %, Bloodmoon 30 %). Magic Resist and the matching reduction help, armor does not.\n\n{h}Your hero panel{/h}\n• Left: your hero panel. The portrait shows your level, and the purple ring around it fills with experience. Hover the portrait to see your XP and how much the next level needs. The red orb is your life, the blue ring around it your resource. Click the orb for the combat log or the portrait for your hero. Your ability bar sits below. A [b]barrier[/b] (Granite Skin, Aegis, Prismatic Ward, items …) shows as a pale blue arc inside the life orb and shrinks as it soaks up hits.\n• Below the panel, the [b]buffs[/b] on your hero, from abilities, items, runes and pets, each with a clock running down and its stacks; gold frame for buffs, blue frame for barriers. Hover one for what it does and how long it lasts. Your elixir sits right behind them. One row lower: what enemies have put on you (Poisoned, Chilled …).\n\n{h}The menu{/h}  {k}I{/k}\n• Bottom right in the game: the zone with its encounters and [b]Auto[/b].\n• The bar below the game has a button for every window, the world map and the settings included. A dot on it means something is waiting for you (talent points, a Life Skill you can learn, a full backpack).\n• When the game starts you see the [b]start screen[/b]. Next to the buttons it tells you how the server is doing: [b]Server online[/b], [b]Server offline[/b] (no connection right now, with Retry) or [b]Update available[/b] (a new version is out, update the game). [b]Start[/b] (or Enter) leads to your heroes, [b]Options[/b] (or O) opens the settings, the guide and the terms right there, [b]Quit[/b] closes the game. It only shows once per launch. \"Character select\" in the options takes you straight back to your heroes.\n• If Steam itself isn't answering when you sign in, the game tells you and keeps trying on its own.\n• Key I opens [b]Character & Inventory[/b], centered above the game. Only one window is open at a time. It belongs to the game: move the game and the menu moves with it. To [b]move the game[/b] on your desktop, hold the left mouse button anywhere along the bottom of the strip (or on your hero panel) and drag. If the game sits at the top edge of your screen, the menu opens below it instead. Streaming or recording the game window shows the menu too. The window keeps one size, so the game bar never jumps in your stream. The bar below the game leads to every window: Hero, Talents, Life Skills, Zenith, Abilities, Workbench, Pets, Stash, World, Trade, Log, Loot, Ranking, Bestiary and Settings.\n• The small bar above it shows your gold and Boss Keys, and has buttons for Profile, Leaderboard, Mailbox, Combat log, Guide and Settings.\n• [b]Combat log[/b]: three tabs. [b]Combat[/b] lists every hit, [b]Deaths[/b] looks back at how you fell, and [b]Damage[/b] is a damage meter. How much each ability, effect (Burning, Poison …), charm, aura and Thorns dealt, with share, DPS, hits and crit rate. Bonus damage like elemental bursts, chains or reactions never rolls a crit, it always has your crit built in as an average, so the crit rate only counts hits that roll. An Assassin's Ambush (the Strike that ends Veiled) has its own row. Bonus hits from charms, items and pets and every elemental reaction have their own row too. Switch between [b]This Stage[/b] and [b]Overall[/b]; [b]Reset[/b] starts counting from zero.\n• [b]Currency Bag[/b] (in Character & Inventory, the bag button next to DETAILS): opens your currency tab right beside the inventory. Every currency as a stack with its amount (Trade, Crafting, Herbs), your Boss Keys and the gem pouch. Everything you find of these goes there by itself. They never take a backpack slot. Hover a stack for what it does; click it to sell some in the Trading House.\n• [b]Always on top[/b] (Settings): on, the game stays above every other program and game on your desktop; off, other windows can cover it.\n• The game only catches the mouse on the strip and on open menus. Everywhere else your clicks go through to whatever is behind it.\n\n{h}Hints{/h}\n• Now and then a small badge appears at the bottom left of the game: [b]![/b] when there is something to do (a stronger potion to brew, the Uber boss still open today), [b]?[/b] when there is something new to know. Click it to read the hint, then it goes away. Click the hint to go there.\n\n{h}Your hero, profile and skins{/h}  {k}F{/k}\n• Every hero name exists only once on the server, if it is taken, pick another one. Offensive names are not allowed.\n• The profile shows the hero you are playing, with his name and the avatar of the skin he wears.\n• [b]Skins[/b] change only how a hero looks (and the avatar with it), never how strong he is. The profile lists the skins of your class; click one you own to wear it. Every hero of your account can wear the skins you own.\n• New skins (outfits) come from the [b]Star Shop[/b] {k}K{/k}.\n\n{h}Dying{/h}\n• The hero gets back up after about 9.5 s (Life Skills shorten this) and the stage restarts with full life. An active elixir is lost. Nothing else.\n\n{h}Away from the game{/h}\n• While you are away your hero keeps hunting: up to 8 hours (18 with Life Skills). Gold and XP come from your furthest stage. No items.\n• This counts for [b]every hero[/b] on your account: each one you are not playing hunts on his own furthest stage. The hero you are playing gets nothing extra for that time. The summary shows once when you pick the hero.\n• During a [b]Double XP Event[/b] every hero below level 70 gets double XP while playing (not while you are away). A green [b]2× XP[/b] badge under your skills shows when it is on.\n\n{h}What's new{/h}\n• After every patch the [b]Patch Notes[/b] open once when you enter the game: new heroes, changes, balance and fixes, in your language.\n• Closed them too fast? Open them again any time in the [b]Options[/b] with the Patch Notes button next to Wiki."


















































		}, 

	{"id": "classes", "title": "Classes", "sub": "Seven heroes, seven styles", "icon": "icons/ui/hud_char", "body": "Your account holds up to [b]7 heroes[/b]. One of every class and a spare, or as many of one class as you like.\n\nEvery hero starts with 100 Life (+16 per level), 10 main attribute, 5 % Crit Chance, +150 % Crit Damage, 5 % Dodge and 100 Mana. Classes keep their own bonus, but no gear is locked to a class (only the Doomcaller sticks to maces), and every skill except the Doomcaller's is open to all. See Skill Stones.\n\n[b]Knight, Ranger and Mage[/b] are free. [b]Assassin, Monk and Elementalist[/b] are unlocked once in the Star Shop for 200 Stars each, the [b]Doomcaller[/b] for 300 Stars. Then they belong to your whole account.\n\n{h}Knight{/h}  Strength · Fury\nSword, greatsword, mace or spear. Fire and Bleed. Built to take hits: [b]Resolve[/b] stacks on every hit taken (3 % less damage each), Skullsplitter spends them.\n\n{h}Ranger{/h}  Dexterity · Focus\nBow, fights from range. Poison and Fire. Fragile: kill things before they reach you. [b]+25 % damage[/b] against elites, mini-bosses and bosses.\n\n{h}Mage{/h}  Intelligence · Mana\nStaff or wand, ranged. Three elements: Fire, Cold and Lightning, and never physical damage. Each element sets off the next ([b]Thermal Shock[/b], [b]Shatter[/b], [b]Overload[/b]). [b]+20 % damage[/b] against elites, mini-bosses and bosses.\n\n{h}Assassin{/h}  Dexterity · Energy\nDaggers. Poison and Bleed. +15 % Dodge on top, and [b]Combo[/b]: Strikes build it, finishers spend it and heal 1.2 % Max HP per point.\n\n{h}Monk{/h}  Strength · Ki\nKnuckles. Physical damage only: the earth is his weapon. Strikes leave enemies [b]Trembling[/b] (up to 6, each +4 % physical damage taken). At 6 stacks the ground erupts beneath the enemy. [b]Aftershock[/b]: damage to it and everything within 2.5 m, which trembles too, so whole packs can set each other off. Quakes shatter every stack for a far heavier blow and return Ki. Slower, heavier blows, and 20 % faster on his feet. His [b]Stone Sentinel[/b] floats behind his head and hurls rocks at the enemy.\n\n{h}Elementalist{/h}  Intelligence · Aether\nStaff or wand, ranged. The only one who commands all four elements: Fire, Cold, Lightning and Poison. Every element he casts [b]attunes[/b] him to it for 8 s (+8 % damage of that element). Skills with two or more elements attune him to each of them; prism skills (Prism Spark, Ring of Seasons) attune him to the element they carry right now. Ring of Seasons to the element of its first pulse. Attuned to all four at once he turns [b]Prismatic[/b]: his next Power deals double damage and leaves Burning, Chilled, Charged and Poisoned. Which sets off Thermal Shock, Shatter and Overload on its own. Weaker in each element than a specialist, but he can do everything. [b]+35 % damage[/b] against elites, mini-bosses and bosses.\n\n{h}Doomcaller{/h}  Strength · Mana\nPhysical and Fire. A grim priest of doom and a class of his own: he fights with his [b]own 26 skills[/b] (9 Strikes, 9 Powers, 8 Arts) and his own Support Stones. Nobody else can use them, and he uses no skills of other classes. He can only wield maces. Below his four skill slots sit three [b]Dark Aura[/b] slots, open at level 5, 10 and 20. All six auras can be chosen from level 5: [b]Wrath[/b] burns everything within 2.5 m five times a second, [b]Torment[/b] cuts it with blades five times a second, [b]Dread[/b] Sunders it and Dazes it when the aura hands over, [b]Bulwark[/b] raises your Armor and hurts melee attackers, [b]Penance[/b] makes you deal more damage and heals you with every hit, [b]Fervor[/b] raises your Critical Hit Chance and Damage. A faint field on the ground shows how far the aura reaches. Wrath, Torment and Dread count as [b]Arts[/b] and [b]Area[/b] skills: everything that raises Art or Area damage raises their damage too.\nEvery 3 seconds in a fight the active aura gains [b]Zeal[/b] (up to 5), and every Zeal makes it stronger. Zeal starts over at 0 with every new stage, but between packs you keep it. With one aura it simply stays on at full Zeal. With two or three they take turns every 12 s in the order of your slots, and each switch [b]releases[/b] the old aura with all its Zeal: the damage auras burst, Bulwark leaves a barrier, Penance heals you, Fervor restores Mana. If no enemy is close when the time is up, the switch waits a few seconds for one, so the burst is not wasted. Right click empties an aura slot.\n[b]Judgment[/b] burns all your equipped auras at once at full Zeal for 8 s, with a burning sigil ring behind you. Final Verdict spends all Zeal for one huge blow.\nHe has his own [b]Sigils[/b]: 13 Legendary, 8 Mythic and 6 Primal ones for his maces, plus 5 [b]Charms[/b] only he can wear. They build on his auras, Zeal and Judgment: one aura that pulses twice as often, switches every 8 s, up to 7 Zeal, a longer Judgment, Doom Toll that strikes twice and more.\n\n{h}Gear{/h}\n70 % of all gear that drops is for your own class, but every hero can wear every weapon and every piece of armor, except the Doomcaller, who only takes maces. Your hero fights with the weapon you equip. A Ranger with a dagger or a Mage with a sword draws it when he attacks and runs with empty hands. The weapon in his hand always looks like the one you equipped. A Legendary bow or sword shows as that Legendary. The attack moves follow the weapon: every hero moves like the class that owns it, with a bow he draws and shoots like the Ranger, with a staff or wand he casts like the Mage, with a sword, greatsword, mace or spear he swings like the Knight, with a dagger he stabs like the Assassin and with knuckles he punches like the Monk.\n\n{h}Combo and Resolve on any hero{/h}\nEquip Combo or Resolve skills on any class and the matching points appear in your hero panel, just above the ability bar. Purple for Combo, orange for Resolve."






















		}, 

	{"id": "shop", "title": "Star Shop", "sub": "Stars, classes, outfits, Companions", "icon": "icons/ui/star", "body": "{h}Stars{/h}  {k}K{/k}\nStars are the shop currency. You buy them in Star Packs through Steam: 130, 350, 750, 1,600 or 4,200 Stars, and the bigger packs come with bonus Stars.\nClick a pack and the Steam payment window opens. Once you pay there, the Stars land on your account. Steam shows the final price in your own currency.\nYour Stars belong to your account, so every hero can spend them. Your balance sits at the top of every window; click it to open the shop.\n\n{h}What you can buy{/h}\n• [b]Supporter Pack[/b]: 1,600 Stars, once per account and the first thing you see in the shop. It unlocks everything below at once: all classes, all outfits of every class, all Companions, all 9 stash pages, 10 Charm and 10 Sigil pockets and the Steam Trading License. Classes, outfits and Companions that come later are yours too. Whatever you already bought for Stars is taken off the price, but it never costs less than 400 Stars.\n• [b]Doomcaller Pack[/b]: 750 Stars, once per account. The Doomcaller class, his Ultimate outfit Gilded Doomcaller and one Veteran's Tome (worth 1,350 Stars). Once you own the Doomcaller, the pack is gone and the tome is sold on its own.\n• [b]Veteran's Tome[/b] (tab Special): 600 Stars, buy as many as you like. Only for accounts that already have a level 70 hero. When you create a hero, tick [b]Start at level 70[/b]: he starts at level 70 with all his talent points and skill slots. Gear, zones, difficulties and Zenith start fresh.\n• A used tome is gone for good, even if you delete that hero later.\n• Pack and tome can only be bought by accounts that already have a level 70 hero.\n• [b]Classes[/b]: Assassin, Monk and Elementalist, 200 Stars each, Doomcaller 300 Stars. Knight, Ranger and Mage are free.\n• [b]Outfits[/b]: 180 Stars, Ultimate outfits 450. Ultimates come with their own world around the hero: Dragonsworn for the Knight burns, Frostcrown for the Mage freezes the ground, Thornheart Warden for the Ranger brings the forest with him, a green spirit snake circling him the whole time, Ninetail for the Assassin wears nine shadow tails that slowly flare up, Tigerfist for the Monk fights with fists of fire inside a pulsing blaze, and Prism Sovereign turns the Elementalist into a pure black shadow with all four elements circling him, while his aura keeps switching from fire to ice to lightning to earth. In the game the shop shows the outfits of your hero's class. Pick one and your hero shows up wearing it, with its aura and effects, together with how your name looks in the leaderboard.\n• [b]Gilded Doomcaller[/b] is the Ultimate outfit of the Doomcaller: robed in white and gold, with golden lightning flashing around him and a golden seal under his feet.\n• Outfits of a class you don't own yet unlock after the class.\n• [b]Companions[/b]: 150 Stars each, small flying friends with a bonus. The [b]Gilded Finch[/b] gives +5 % gold from monsters, the [b]Lore Owl[/b] +5 % experience from monsters and the [b]Dream Moth[/b] +10 % offline rewards (gold and experience while you are away).\n• [b]Stash pages[/b]: 100 Stars each, up to 9 more (10 pages in total).\n• [b]Charm pockets[/b], [b]Sigil pockets[/b] and [b]Pouch pockets[/b]: 100 Stars each, up to 10 of each, 50 places per pocket.\n• Your pockets catch new Sigils, charms and pouches as they drop, so they never fill your loot pile. Handy if you farm pouches while you are away.\n• [b]Steam Trading License[/b]: 30 Stars. It lets you send tradable items to your Steam inventory to sell them, from level 1. Taking items from Steam into the game needs no license.\n\n{h}Companions{/h}\nOpen the [b]Companions[/b] tab in the shop. Every Companion you own gives its bonus [b]all the time[/b], on every hero of your account, and all of them add up. A new hero has them from the start.\n• Press [b]Follow me[/b] on one of them and it flies above your hero's head. That is only for looks: the bonus works whether it follows you or not. Press [b]Following[/b] again and it stays home.\n\n{h}Good to know{/h}\n• Everything can be bought once and stays on your account for good, even when you delete heroes.\n• Outfits only change how your hero looks. Nothing in the shop makes a hero stronger in a fight: Companions only add gold, experience or offline rewards.\n• If a Star Pack gets refunded or charged back, its Stars are taken off the account again. If they were already spent, the next pack pays that off first."}, 
	{"id": "stats", "title": "Stats", "sub": "What every number does", "icon": "icons/ui/attr_str", "body": "{h}Main attribute{/h}  Strength · Dexterity · Intelligence\n• +1 % damage per point (your class's attribute).\n• Every point also helps defense: Strength gives 1 Armor, Intelligence 1 Magic Resist, Dexterity Crit Damage Reduction.\n\n{h}Defense{/h}\n• [b]Life[/b]: 100 + 16 per level + Life from gear, then × Life %.\n• [b]Armor[/b]: reduces physical damage by Armor ÷ (Armor + 50 × enemy level). No cap, but each point helps a little less.\n• [b]Magic Resist[/b]: the same formula against every non-physical hit.\n• [b]Fire / Cold / Lightning / Poison / Arcane reduction[/b]. Applied after armor and resist. Every resistance, Physical too, is capped at [b]70 %[/b].\n• [b]Less damage taken[/b]: charms, talents and buffs together. [b]Cap 65 %[/b]. However you stack your defenses, a hit is never cut below about [b]7 %[/b] (dodging aside). Normal builds don't notice this: it only starts when less than 15 % of a hit would get through.\n• [b]Dodge[/b]: chance to avoid a hit completely. Base 5 %, [b]cap 45 %[/b]. Damage over time can't be dodged.\n• [b]Crit Damage Reduction[/b]: enemy crits hit less hard.\n• [b]Thorns[/b]: damage back to every enemy that hits you; grows with your main attribute.\n\n{h}Offense{/h}\n• [b]Crit Chance[/b]: base 5 %, [b]cap 70 %[/b]. Anything above is wasted. Effects that promise a sure crit always crit.\n• [b]Crit Damage[/b]: a crit deals × (1 + Crit Damage). Base +150 %, no cap.\n• [b]Attack Speed[/b]: weapon speed × (1 + Attack Speed). No cap.\n• [b]Cooldown Reduction[/b]: Arts come back sooner. [b]Cap 85 %[/b]. Skills that make you untouchable or keep you from dying (like Blink and Last Stand) get at most [b]40 %[/b].\n• [b]Elemental damage %[/b] (Physical, Fire, Cold …) and [b]All Damage[/b] add up into one bonus.\n• [b]Strike / Power / Art damage[/b]. Bonus for that kind of ability.\n• [b]Damage vs …[/b]: Healthy (>80 % life), Injured (<30 %), Slowed, Stunned, Bleeding, Poisoned, Burning, Charged, Distant; [b]vs Elites[/b] also counts on mini-bosses and bosses.\n• [b]Damage over Time[/b]: boosts burns, poisons and bleeds.\n• Every hit varies by ±10 %.\n\n{h}Sustain{/h}\n• [b]Life/sec[/b], [b]Life on Hit[/b] (per enemy hit), [b]Life on Kill[/b], [b]Life on Dodge[/b] (every attack you dodge).\n• [b]Resource[/b] (Fury, Focus, Mana, Energy): 100 + Max Resource. [b]Resource/sec[/b], [b]Resource on Kill[/b], [b]Resource on Crit[/b] (every critical hit of your skills) and [b]Cost Reduction[/b] (cap 85 %).\n• [b]Healing Received[/b]: all healing you get is stronger. [b]Barrier Strength[/b]: your barriers soak up more. [b]Potion Healing[/b]: potions heal more. [b]Faster Potion Cooldown[/b]: the next potion is ready sooner (cap 50 %). [b]Faster Revive[/b]: you get back up sooner after a death (cap 60 %).\n\n{h}Taking less damage{/h}\n• [b]Less Damage Taken[/b]: every hit on you is smaller. [b]Less Damage from Elites & Bosses[/b]. The same against elites, mini-bosses and bosses (cap 40 %). [b]Magic Resist %[/b] raises your Magic Resist, [b]Thorns Damage %[/b] your Thorns. Effects that save you from a killing blow share one lock: once one of them saves you, none of them can for [b]30 s[/b].\n• [b]Pet & Minion Damage[/b]: your pet and every skill with the property Minion hit harder.\n\n{h}Finds{/h}\n• [b]Gold Find[/b]: more gold. [b]Magic Find[/b]: better rarities. [b]Experience[/b]: more XP. [b]Potion Find[/b]: more potion charges drop.\n• XP drops by 10 % for each level you are above the enemy.\n\n{h}In the inventory{/h}\n[b]Toughness[/b] is your life after all armor, resists, dodge and damage reduction against the enemies of the current zone. The best single number for \"how long do I survive\".\nIn the details panel ({k}C{/k}), values with a cap show it in brackets, for example 12 % (max 45 %)."

































		}, 

	{"id": "rarity", "title": "Item Rarities", "sub": "Common to Rare, and Sigils", "icon": "icons/ui/chest", "body": "Every piece of gear has fixed [b]base values[/b] (weapon damage and speed, or Armor on helm, shoulders, chest, gloves, pants and boots), plus rolled [b]Prefixes[/b] and [b]Suffixes[/b]. Better rarities drop with more values and higher numbers. [b]Rare[/b] gear, Shiny or not, always drops full: 4 prefixes and 3 suffixes.\n\n{h}Tiers{/h}  T1 … T5\nEvery rolled value has a [b]tier[/b], shown as a small badge in front of it: [b]T1[/b] is the best, T5 the lowest. The tier decides how high the number lands. Higher item levels can roll better tiers: T4 from item level 80, T3 from 200, [b]T2 from 350[/b]. [b]T1[/b] exists only on [b]Shiny[/b] gear. A plain (Common to Rare) item takes its rarity from its number of values: 1 Common, 2 Uncommon, 3 or more Rare.\n• Next to every value the tooltip shows in grey what its tier can roll, for example [120-140].\n\n{h}Base gear{/h}\nGear comes in three rarities: {c0}Common{/c}, {c1}Uncommon{/c} and {c2}Rare{/c}. Everything is built on [b]Rare[/b] items. Their name shows their item level band: Rough, Sturdy, Fine, Superior (T2 possible), Masterwork, Exalted, Starforged, Bloodforged, Ashborn, Voidforged, Abyssal, Worldbreaker. The tooltip shows the item level and the best tier crafting can reach on it.\nEarly on lots of {c0}Common{/c} and {c1}Uncommon{/c} gear drops. Towards the end of Normal there is less of it and more {c2}Rare{/c} gear, and from Dusk on only Rare gear drops. To make up for it, monsters on Dusk and Bloodmoon drop a bit more gold.\n\n{h}Shiny gear{/h}\nFrom [b]item level 520[/b] on (Normal zone 8), about 3 % of [b]Rare[/b] gear drops [b]Shiny[/b]: it glows golden and a star sparkles on it. On Shiny gear crafting reaches [b]T1[/b], and at the Workbench even [b]T0[/b]. Every craft roll on Shiny gear costs twice as much.\n\n[table=4]\n[cell][b]Rarity[/b]   [/cell][cell][b]Prefixes[/b]   [/cell][cell][b]Suffixes[/b]   [/cell][cell][b]Values[/b][/cell]\n[cell]{c0}Common{/c}[/cell][cell]1[/cell][cell]0[/cell][cell]+20 %[/cell]\n[cell]{c1}Uncommon{/c}[/cell][cell]2[/cell][cell]0[/cell][cell]+40 %[/cell]\n[cell]{c2}Rare{/c}[/cell][cell]4[/cell][cell]3[/cell][cell]+50 %[/cell]\n[/table]\n\n{h}Sigils{/h}\nThere is no Legendary, Mythic, Primal or Abyssal gear anymore. Their effects now live on [b]Sigils[/b], and they are rare: every kill has its own small chance, elites and bosses a bigger one (see Basics). {c3}Legendary{/c} from Normal zone 2 on, {c4}Mythic{/c} from Dusk on, {c5}Primal{/c} from Bloodmoon on. In Endless only Mythic and Primal Sigils drop.\n• At the Workbench ({k}V{/k}) under [b]Sigil Binding[/b], Tobin binds a Sigil into a [b]Rare[/b] item of the same slot. The item keeps all its values, gets the effect and takes the Sigil's rarity: {c3}Legendary{/c}, {c4}Mythic{/c} or {c5}Primal{/c}. The Sigil is used up and stays on the item for good. A new Sigil replaces the old one, which breaks. From then on the Sigil can't be traded anymore.\n• Every Sigil shows the gear it fits as a small round picture in its corner, and its tooltip names the slot right under the name. Under Sigil Binding the filter above your backpack shows only one slot: its Rare gear and its Sigils. Pick a piece of gear and the filter jumps to its slot by itself.\n• {c3}Legendary Sigils{/c} carry the effect only. {c4}Mythic Sigils{/c} add 2 fixed values and {c5}Primal Sigils{/c} 3 fixed values, always the same for the same Sigil.\n• Binding costs Small Taz: 50 for a Legendary, 150 for a Mythic and 400 for a Primal Sigil. Every class can use every Sigil. Some were made for one class, the tooltip tells you which.\n• Sigils can be traded in the Trading House and on the Steam Market. Hadrik also sells a random {c3}Legendary{/c} Sigil in his [b]Crafting Shop[/b] for [b]2 Flame Taz[/b]. {c4}Mythic{/c} and {c5}Primal{/c} Sigils drop from monsters or come out of Sigil Fusion.\n• [b]Sigil Fusion[/b] at Tobin: put 100 {c3}Legendary{/c} Sigils into the circle and get one random {c4}Mythic{/c} Sigil, or 100 {c4}Mythic{/c} Sigils for one random {c5}Primal{/c}. Pick them from your backpack and stash yourself or let Auto-fill do it, it uses the Sigils you have the most copies of first. Locked Sigils stay out.\n\n{h}{gr}T0: Greater values{/c}{/h}\nA Greater value is 1.5 × the highest normal roll. It is tier [b]T0[/b]: shown in red with a pulsing T0 badge, above T1. Only [b]Shiny Rare[/b] gear can be crafted to T0 (T0 Ascension at the Workbench), up to 4 T0 values.\n\n{h}{kon}KON items{/c}{/h}\n180 unique armor and jewelry pieces (20 per slot). They drop from level 1 on every difficulty. More often the deeper the stage (on 10-7 a boss drops one 0.13 % of the time, on 1-7 about 0.06 %). Have no class or level requirement, and are [b]tradable[/b].\n• 4 fixed values and an effect (often with a drawback). Armor pieces (except belts) also have 100 Armor.\n• They stay as they are: no crafting, upgrades, sockets or salvage. They have no item level either: where other gear shows its item level, a KON item shows [b]KON[/b].\n\n{h}Item level{/h}\nOn Normal an item's level is 10 × its required level. Dusk drops item level 800 to 900 and Bloodmoon 900 to 1000, both need level 70. In [b]Endless[/b] it keeps climbing: +3 item levels per stage, up to 1900 on Endless-300. Higher item level = higher values. After Endless-300 it grows by 1 per stage, up to 3600 on Endless-2000. Values with a cap (Crit Chance, Dodge, Cooldown Reduction, resistances …) only grow up to item level 1000."













































		}, 

	{"id": "smith", "title": "Workbench & Crafting", "sub": "Small Taz, Flame Taz and every other tool", "icon": "icons/ui/anvil", "body": "{h}The Workbench{/h}  {k}V{/k}\nThe Workbench opens on its [b]overview[/b]: one card per workshop, Hadrik (Crafting), Vessa (gems), Corvin (alchemy) and Tobin (Sigils), with their tools. Click a tool to open it. Hadrik also runs the [b]Taz Exchange[/b]: [b]500 Small Taz[/b] melt into [b]1 Flame Taz[/b] (only this way round). With the [b]Gold[/b] tab at the top right you pay [b]300,000 gold[/b] per Flame Taz instead. His [b]Crafting Shop[/b] next to it sells a [b]random Legendary Sigil[/b] for 2 Flame Taz and his two tools for 5 Flame Taz each. The [b]arrow[/b] at the top left of a tool leads back to the overview, and the menu next to it switches straight between [b]Crafting[/b], [b]Add Socket[/b], [b]Remove Gems[/b], [b]Gem Crafting[/b], [b]Gem Trade[/b], [b]Alchemy[/b] and [b]Sigil Binding[/b]. The Steam Auction House and the Mailbox open from the [b]Steam[/b] button in the Trading House ({k}J{/k}), or with {k}U{/k}.\n\n{h}Crafting{/h}\n• On the right you see all your gear (worn and in the backpack). Click a piece: it goes onto the altar. Shortcut: hover a piece of gear anywhere in your backpack or on your hero and press {k}E{/k}. It lands on the altar right away. Greyed-out pieces can't be crafted (KON items, corrupted, sealed and Abyssal gear). The round arrow on the item picks another one.\n• The filter above that list shows only one kind: a weapon type (swords, bows …) or a slot (helms, chests, rings …). The number on each picture tells you how many you have. Click it again, or right-click, to see everything.\n• On the left: the item's [b]Prefix[/b] (up to 4) and [b]Suffix[/b] (up to 3) slots. Click an [b]empty slot[/b] to add one random value there, or a [b]filled one[/b] to reroll it: it is replaced by a random value of that kind, with a random tier.\n• [b]Suffixes[/b] are the utility and defense values: resistances (Physical, Fire, Cold, Lightning, Poison, Arcane), life and resource back, healing, barriers, potions, revive speed, less damage, pet and minion damage and finds. Every piece of gear can roll every suffix. See [b]Stats[/b] for what each does.\n• [b]Prefixes[/b]: a weapon can roll every weapon prefix (damage, crit damage, attack speed, damage vs …); helms, chests, pants, boots, gloves, shoulders, belts, rings and necklaces can roll [b]every prefix in the game[/b]. The weapon ones too.\n• The list on the right shows every value that can roll on that slot, with its range at this item level, and the [b]highest tier[/b] crafting can reach on the item. Values the item already has are greyed out. Hover a value for the range and chance of every tier.\n• Rerolling a [b]T1[/b] (or T0) value asks first. It can't be undone.\n• The Workbench always rolls for the hero who crafts: his main attribute and his class values, whoever the piece dropped for. Damage types come from both: your class and the class the piece dropped for, so a Knight can roll Cold or Lightning on a Mage's staff. Elemental damage only rolls in the upper values. A piece only ever has one main attribute. A foreign one (like Intelligence on a Knight's piece) stays until you reroll exactly that value.\n\n{h}Costs{/h}\n[table=2]\n[cell]Normal gear  [/cell][cell]2 to 28 [b]Small Taz[/b] + 1 to 22 [b]Ash Dust[/b] a roll[/cell]\n[cell][b]Shiny[/b] gear (T1 possible)  [/cell][cell]twice as much a roll[/cell]\n[cell]Shiny Rare: a T1 value to [b]T0[/b]  [/cell][cell]30 Flame Taz + 2,000 Ash Dust, 30 % chance[/cell]\n[/table]\n• The price of a roll grows with the gear band: Rough 2, Sturdy 3, Fine 5, Superior 6, Masterwork 8, Exalted 10, Starforged 12, Bloodforged 14, Ashborn 16, Voidforged 20, Abyssal 24, Worldbreaker 28 Small Taz. Ash Dust grows along with it.\nThe best tier depends on the item level: T5 always, T4 from item level 80, T3 from 200, T2 from 350. Odds of a roll: T1 6 %, T2 14 %, T3 30 %, T4 30 %, T5 20 % (only the tiers the item can reach count).\n\n{h}Auto Craft{/h}\nSwitch on [b]Auto Craft[/b] at the bottom, choose a [b]target tier[/b] next to every value you want (for example Life at T2) and press [b]Start Auto Crafting[/b]. It rolls the chosen slot again and again until one of your targets lands at that tier or better, or until the Taz or Ash Dust run out. It also stops by itself when any [b]T1[/b] value rolls, so a good roll is never thrown away. [b]Stop[/b] ends it at once.\nEvery roll waits for the server, and your fight pauses for that moment. After each roll your hero keeps fighting for about as long, so your stage still moves on.\n\n{h}Upgrade{/h}  (+1 to +12 with Flame Taz)\nIn the [b]Upgrade[/b] tab of Crafting you raise a piece of gear step by step up to [b]+12[/b]. Every level makes its base value (Armor, weapon damage) and all its values 5 % stronger, so +12 is 60 % stronger. The tab shows what the next level brings.\n• Chance and price for the next level: +1 100 % (1 Flame Taz), +2 90 % (2), +3 80 % (4), +4 70 % (5), +5 60 % (7), +6 45 % (10), +7 40 % (15), +8 40 % (18), +9 30 % (22), +10 20 % (26), +11 20 % (30), +12 20 % (35).\n• If it fails, only the Flame Taz are gone. The item keeps its level.\n• The forge can't be stopped once it runs: the result is already set and the animation only shows it. The same goes for T0 Ascension.\n\n{h}T0 Ascension{/h}  (Shiny Rare only)\nOnly [b]Shiny Rare[/b] gear can be crafted to T0. In the [b]T0 Ascension[/b] tab, pick a T1 value: for 30 Flame Taz and 2,000 Ash Dust it has a 30 % chance to become a Greater value (T0, red, 1.5 × the highest roll). On failure it stays T1. A Shiny Rare item holds up to 4 T0 values.\n\n{h}Tools{/h}  (5 Flame Taz each at Hadrik)\nHadrik sells two tools in his [b]Crafting Shop[/b]. Use them under Crafting in the [b]Tools[/b] tab. Each one is used up.\n• [b]Fate Stone[/b]: rerolls every value on an item inside its tier. Which values it has, their tiers and T0 values stay.\n• In the Tools tab you see every value of the item on the left. After a Fate Stone each value shows its old and new number (green higher, red lower) or [b]same[/b], and a short summary on the right counts them.\n• [b]Sigil Breaker[/b]: takes the Sigil off an item. The Sigil breaks and is gone, the item is a plain Rare again.\n• Tools can be traded in the Trading House like any currency.\n\n{h}Small Taz and Flame Taz{/h}\n• [b]Small Taz[/b]: ember grains. Every monster drops it with a 10 % chance from the very start (elites 3 ×, bosses always). It goes straight into your Currency Bag and stacks up to 9,999,999.\n• [b]Flame Taz[/b]: the precious one: the trading currency of the Trading House, the fuel for upgrades and T0 Ascension and the price of a random Sigil or one of Hadrik's tools. Rare from monsters from level 20 (bosses more often) and earned by selling to other players.\n• Salvaging Rare gear also gives a little Small Taz. The old Cinders, Echoes and Sunsteel are gone. What you had was turned into Small Taz (5 each).\n\n{h}Salvage{/h}  {k}Z{/k}  in the inventory\nBreaks an item into Ash Dust (and a little Small Taz from Rare items). Higher item level gives more. Ash Dust pays for every crafting roll (more on higher item levels) and for new sockets. Hover an item and press {k}Z{/k}, click it and pick [b]Salvage[/b], or salvage everything up to Common, Uncommon or Rare at once with the buttons under the backpack. With [b]Select[/b] below those buttons you click exactly the pieces you want gone and then sell or salvage them all at once. Charms, Sigils and pets can be selected too, but only sold. If anything valuable is selected, you see its name and have to confirm first.\n• Small Taz from Rare gear grows fast with item level: almost nothing early on, 2 at item level 500, 8 at 1000, 28 at 1900. Upgraded gear gives some Small Taz back (32 at +4, 288 at +12), and gear with a Sigil gives 1 Flame Taz on top.\n\n{h}Loot pile and filters{/h}  {k}G{/k}\n• Drops land on the loot pile (14 places, more with Life Skills).\n• [b]Take all[/b], [b]Salvage all[/b] and [b]Sell all[/b] under the loot pile work on its plain gear (locked, tradable and KON items stay).\n• Opening the loot pile closes the menu window that is open. Like any other window.\n• The filters sell, or salvage, Common, Uncommon and Rare gear the moment it drops. They only ever touch gear: Sigils, charms, pets and KON items are never sold.\n• [b]Sell[/b] or [b]Salvage[/b] at the top right decides what happens to filtered gear.\n• [b]Rare[/b] has its own item level next to it: Rares [b]below[/b] it are sold, everything from that item level up is kept. − / + or the mouse wheel change it by 10 (Shift: 50), right-click turns it off and then every Rare is sold.\n• [b]Advanced settings[/b] → [b]Loot filter[/b]: a window with up to 150 rules of your own. They are checked from top to bottom, and the first rule that fits a new drop decides: [b]Keep[/b], [b]Sell[/b] or [b]Salvage[/b]. Gear no rule fits follows the switches above. Shiny gear only goes if a rule set to [b]Shiny: Yes[/b] says so, and Plus gear (upgraded or with a T0 value) only if a rule set to [b]Plus: Yes[/b] or a Plus range says so. With the range you pick exactly which upgrades count, for example keep Shiny gear from +4 up and sell everything up to +3. Gear with a Sigil in it is never sold. KON items stay too, unless a rule set to [b]KON items[/b] sells them: there you can pick single KON items per slot, for example keep one and sell all the others. If the loot window is full, gear a Keep rule wants pushes out the oldest piece no Keep rule protects.\n  · Rules for [b]Sigils[/b] and [b]Charms[/b] know rarity, Keep or Sell, and a list where you click single Sigils or Charms (up to 60 per rule). Pick none and the rule takes every one of that rarity. A Sell rule sells new Sigils or Charms of that rarity as soon as they drop.\n• In your bag, [b]Sell[/b] and [b]Salvage[/b] by rarity take all gear that isn't locked, Shiny and Plus gear too. The [b]More[/b] button opens all pouches at once or sells every Charm or Sigil of one rarity in your bag. Your stash is never touched.\n  · A rule can ask for a slot (any weapon, one weapon type like Bow, all armor, all jewelry or one slot), rarities, an item level range, sockets and Shiny, plus up to 6 values, each with its own tier (T2 means T2 or better). Only values that can roll on the chosen slot show up. The [b]![/b] next to the rule count explains how the filter decides. Choose whether all values must be there or only some of them. Whatever you leave on Any doesn't matter.\n  · Example: Bow · Crit Chance T2+, Crit Damage T2+, Attack Speed T3+ · at least 2 keeps every bow with two of those three. [b]Copy code[/b] turns your whole filter into a code to share, [b]Paste code[/b] loads someone else's, and on the right you keep up to 10 filters and switch between them with one click.\n• [b]Reset[/b] (next to Advanced settings) turns every filter off and clears the rules, after a question.\n• Example: Common and Uncommon on, Rare below i460. Every Rare of item level 460 and up stays.\n\n{h}Pouches{/h}\n• A rare drop from monsters: Small Taz pouches with 5,000 Small Taz (level 30+), and Flame Taz pouches with 3, 6, 9 or 15 Flame Taz (level 40+). Elites and bosses drop them more often, and every pouch drops more often the further you are: from 5 times the base chance on Normal 1-1 up to 24 times on Bloodmoon 10-7. The old 500 and 1,000 pouches don't drop anymore, but the ones you have still open and trade.\n• Double-click a pouch (or use [b]Open[/b]) and a window shows what is inside and how much you already have. Open adds it to your account. The window also reminds you that the Taz or gold can't be traded once they are out. This works in the backpack, the loot pile and the stash.\n• You can hold up to 9,999,999 Small Taz, so a big pouch waits until there is room.\n• [b]Gold Pouches[/b] hold 25,000, 100,000, 500,000 or 1,000,000 gold (from monster level 20, 30, 45 and 60, the big ones very rarely). Opening one puts the gold straight on your account.\n• Pouches are tradable on the Steam Market and in the Trading House. The drop list on the map shows the chance.\n\n{h}The Cube{/h}  at Hadrik\nEvery hero has his own Cube with [b]30 stages[/b]. Each stage rolls one random value out of every prefix and suffix the Workbench knows (your class decides the main attribute and the damage types). Stages [b]10[/b], [b]20[/b] and [b]30[/b] roll a charm effect instead: Rare, then Legendary, and on stage 30 Mythic (70 %) or Primal (30 %). It works like a worn charm, and the same effect only counts once.\n• Unlocking stage N and every reroll of it cost [b]N Cube Taz[/b] and [b]N × 25,000 gold[/b]: stage 1 costs 1 and 25,000, stage 30 costs 30 and 750,000.\n• Reroll the newest stage as often as you like. Every reroll gives a [b]new stat with a new value[/b]. Unlocking the next stage fixes every stage before it for good, so the game asks first.\n• From stage 2 on you can [b]reset the whole Cube[/b] for [b]3 Cube Taz[/b] with the button next to the Cube. Every stage is gone and you start again at stage 1. The [b]![/b] next to the Cube explains it all in short.\n• Higher stages roll stronger values and better tiers: only T5 at first, T1 from stage 15, T0 from stage 21 (very rare). Click a stage to see what it can roll and the odds of every tier.\n• [b]Cube Taz[/b] only come from pouches. Zone bosses drop a pouch of 2 with 0.5 % on Normal, 1 % on Dusk, 1.5 % on Bloodmoon and Uber and 2 % in Endless, mini-bosses half as often. From Dusk on a pouch of 5 drops too, with half that chance. Pouches trade on the Steam Market and in the Trading House. Opened, the Cube Taz go to your Currency Bag and can still be sold in the Trading House (search for Cube).\n• Hadrik's Crafting Shop also sells single Cube Taz for 5 Flame Taz each, as many as you like. They go straight to your Currency Bag (no pouch, so they can't go to Steam).\n\n{h}The Ultimate Cube{/h}\n• With all 30 stages unlocked you can upgrade your Cube to [b]The Ultimate Cube[/b] for [b]10 Ultimate Cubes[/b] and [b]1,000,000,000 gold[/b]. Your 30 stages stay for good, and 30 new red stages open, stage 31 right away.\n• On the red stages only T3 to T0 roll, and the values pick up where the normal Cube stops. Stage 40 always rolls a Mythic charm effect, stage 50 a Primal one, and stage 60 a Primal (80 %) or an [b]Ultimate[/b] charm effect (20 %).\n• Red stages cost Ultimate Cubes: stage 31 costs 1 Ultimate Cube and 100,000,000 gold, every further stage 1 Ultimate Cube and 200,000,000 gold more. A reroll costs as much as its stage. Resetting takes only the red stages and costs 3 Ultimate Cubes.\n• [b]Ultimate Cubes[/b] come from Ultimate Cube Pouches (always 3 inside) in Endless, and Hadrik's Crafting Shop sells single ones for 300 Flame Taz. Like every Ultimate item the pouches can only be traded on the Steam Market."








































		}, 

	{"id": "gems", "title": "Gems & Sockets", "sub": "Workbench · Gems", "icon": "icons/ls/crystal", "body": "{h}Sockets{/h}\n• Only items that require level 30+ can have sockets: weapon up to 3, chest and pants 2, helm, ring and necklace 1.\n• Items drop with 0 to all sockets. The Workbench ([b]Add Socket[/b]) adds a socket for gold and 40 Ash Dust.\n\n{h}Setting a gem{/h}\n• Open the inventory and press [b]Currency[/b]: your gems are in the [b]Gem pouch[/b] next to the inventory.\n• Click a gem, every item with a free socket starts to glow, then click the item. Or drag the gem onto it. Right-click cancels.\n• Setting a gem is free. Taking it out at the Workbench ([b]Remove Gems[/b]) costs gold and [b]destroys[/b] the gem.\n\n{h}What a gem gives{/h}  (tier 1 → 6)\n[table=4]\n[cell][b]Gem[/b]   [/cell][cell][b]Weapon[/b]   [/cell][cell][b]Armor[/b]   [/cell][cell][b]Ring / Necklace[/b][/cell]\n[cell]Ruby[/cell][cell]Fire dmg 10–50 %[/cell][cell]Strength 5–30[/cell][cell]Fire red. 5–15 %[/cell]\n[cell]Sapphire[/cell][cell]Cold dmg 10–50 %[/cell][cell]Life 5–18 %[/cell][cell]Cold red. 5–15 %[/cell]\n[cell]Emerald[/cell][cell]Poison dmg 10–50 %[/cell][cell]Armor as Thorns 3–15 %[/cell][cell]Poison red. 5–15 %[/cell]\n[cell]Topaz[/cell][cell]Lightning dmg 10–50 %[/cell][cell]Dexterity 5–30[/cell][cell]Lightning red. 5–15 %[/cell]\n[cell]Diamond[/cell][cell]Physical dmg 10–50 %[/cell][cell]CDR 1–4 %[/cell][cell]Physical red. 4–11.5 %[/cell]\n[cell]Amethyst[/cell][cell]Crit Damage 20–100 %[/cell][cell]Intelligence 5–30[/cell][cell]Arcane red. 5–15 %[/cell]\n[/table]\n\n{h}Getting gems{/h}\n• Monsters don't drop gems. You get them for gold at [b]Gem Trade[/b] on the Workbench.\n• [b]Gem Trade[/b] at the Workbench sells Cracked gems and buys any gem back for a quarter of its value.\n• [b]Crafting:[/b] 10 gems of one tier + gold make one of the next tier. Tiers 5 and 6 can only be crafted."






















		}, 

	{"id": "runes", "title": "Charms", "sub": "Four extra slots", "icon": "icons/ls/relic", "body": "• Charm slots open at levels [b]10, 40, 55 and 70[/b]. The same charm can't be worn twice.\n• 128 charms in four rarities (Rare, Legendary, Mythic, Primal); 20 belong to one class only.\n• They drop from level-10 enemies. Rarely from normal enemies, more often from elites, mini-bosses and bosses. Your own class's charms are three times as likely.\n• Better rarities need harder difficulties: Mythic charms from Dusk, Primal charms only on Bloodmoon.\n• Charms are always [b]tradable[/b] and never auto-sold.\n• Spare charms can wait in the [b]charm pocket[/b] of your stash (Star Shop, 100 Stars)."



		}, 

	{"id": "pets", "title": "Pets", "sub": "A companion with a trick", "icon": "icons/ui/hud_minion", "body": "• Every enemy type, bosses included, has its own pet (57 in all). Pets no longer drop from monsters: you [b]pull[/b] them in the Pets window with [b]Pet Stones[/b].\n• [b]Pet Stones[/b]: every zone boss has a 5 % chance to drop one. One stone = one pull; [b]Pull 10[/b] uses 10 stones at once.\n• [b]With gold[/b]: instead of a Pet Stone, a pull can also cost [b]500,000 gold[/b], [b]Pull 10[/b] then costs 5,000,000. The gold buttons sit right under the stone buttons.\n• Each pull: Legendary at 1 %, Rare 20 %, otherwise Uncommon. Every 10 pulls without a Legendary add [b]+2 %[/b] to the Legendary chance. A Legendary sets it back to 1 %. The count is shared by all heroes on your account. The summoning altar in the Pets window shows your stones, the Legendary chance and a bar of the pulls until it rises; pulled pets turn over one by one. NEW for a pet you don't have yet, +STAR for one you already own.\n• Pulled pets arrive as [b]Pet Prints in your inventory[/b], each shows its monster, a pull needs as many free slots as pets, otherwise you get a message. Prints can be sold in the Trading House or on the Steam Market.\n• [b]Claiming[/b] a Print unlocks the pet for [b]every hero on your account[/b]. Claim the same pet again to give it a [b]star[/b], up to [b]5 stars[/b] (5 Prints). A 5-star pet can't be claimed again.\n• Clicking a Print (in the backpack, the loot pile or the stash) opens a window first: it shows the pet, its stars before and after, and what the new star adds. A claimed Print is gone for good and can't be traded anymore.\n• Every star after the first: +10 % trick damage, healing, barriers, chances and stats, cooldowns 5 % shorter, areas 10 % wider, and 'every Nth hit' tricks (from the 5th) come one hit sooner every two stars. The Pets window shows each pet's values from 1 to 5 stars.\n• Each hero picks his own pet. One at a time follows you: it adds its values and its [b]trick[/b] (an effect of its own). Every pet walks right behind you at the same small size, a boss's too, only [b]Legendary pets[/b] are a bit bigger. Your summons line up behind your pet.\n• [b]Pet Stone Pouches[/b]: bosses very rarely drop a pouch with 5 or 10 Pet Stones. The chance grows with the stage and the difficulty. Open it for the stones or trade it on the Steam Market.\n{h}Ultimate Pets{/h}\n• [b]Ultimate Pets[/b] glow red and are the rarest pets in the game: the [b]Ultimate Dragon[/b], the [b]Ultimate Bone Lord[/b] and the [b]Ultimate Colossus[/b]. You can't pull them, they only drop in [b]Endless[/b].\n• They drop as a Print. Trade it on the Steam Market (not in the Trading House), or claim it to unlock the pet for every hero on your account. Ultimate Pets only have [b]one star[/b].\n• [b]Ultimate Dragon[/b]: every kill has a 0.5 % chance to drop a random pouch, from 25,000 Gold up to 1,000,000 Gold, Small Taz, Flame Taz, Pet Stones or Cube Taz. You also move 20 % faster. With a bit of luck one of them is an Ultimate Pouch (Gold, Flame Taz or Cube), but those only drop from monsters in Endless from stage 500 on.\n• [b]Ultimate Bone Lord[/b]: strikes along with every one of your Strikes for 50 % weapon damage, every fifth Strike twice. The faster you attack, the more often it strikes.\n• [b]Ultimate Colossus[/b]: your hero gets 100 % more Experience, 100 % more Gold Find and 2 % Drop Quantity.\n• In the Pets window they wait at the end as red question marks until you find one. The red [b]![/b] at the top explains them."


		}, 

	{"id": "abilities", "title": "Skill Stones & Talents", "sub": "Skills, Supports, Talents", "icon": "icons/ui/hud_abil", "body": "{h}Skill Stones{/h}  {k}A{/k}\nEvery hero can use every skill. A skill is bound to [b]weapon types[/b], not to your class (and every hero can wear every weapon and every piece of gear, only the Doomcaller sticks to maces). There are over [b]250 skills[/b]: the six families of the classes, and elemental variants of them (the same mechanics as fire, cold, lightning, poison or physical). The one exception is the [b]Doomcaller[/b]: his 26 skills and their Support Stones are his alone, and he uses no others. Under his skill slots he also has three Dark Aura slots (see Classes).\n• Four [b]skill slots[/b], each for one kind: slot 1 holds your [b]main skill[/b]. A Strike, your basic attack, which builds [b]Mana[/b] (every class uses Mana). It always stays: you can only replace it with another Strike, never take it out. Slot 2 takes a [b]Power[/b] (it spends Mana), slots 3 and 4 [b]Arts[/b] (long cooldowns). Your hero casts them on his own: Arts first, then Powers, then the Strike.\n• Every skill has [b]properties[/b], shown under its name: [b]Attack[/b] or [b]Spell[/b], [b]Melee[/b] or [b]Projectile[/b], [b]Area[/b], [b]Duration[/b], [b]Minion[/b], [b]Channelling[/b]. Ascendancies, Notables and talents use them (\"Projectile damage\", \"Area skills reach wider\" …).\n• [b]Summons[/b]: every family has a Power that calls a creature for one strike. Spectral Squire, Ballista, Ember Imp, Shade Blade, Stone Spirit, Aether Ooze. It appears beside your hero for Mana, charges (or shoots) your target with one heavy blow and fades again. Allies that stay with you, follow you and fight at your side are [b]Arts[/b] with a cooldown: Phantom Legion, Treant Guardian, Ember Colossus, Blood Bats, Skyhunter, Stormcell, Living Flame, Stone Sentinel. Their supports: Pack Hunt, Enduring Bond, Feral Rhythm.\n• The Ballista also comes as [b]Blighted Ballista[/b], a bow Power from level 10 that deals poison damage. So rangers have poison early too.\n• Slots 2, 3 and 4 unlock at hero level [b]5, 10 and 20[/b]. Every skill also needs a hero level, but each family already offers at least two Powers at level 5 and two Arts at level 10.\n• [b]Every skill is unlocked from the start.[/b] Click a slot: you see every skill of its kind in the game. Every skill has its own picture. Element versions show the skill in that element's colours with a small sign of the element in the corner. Several filters work together: in your Skill Backpack too: on the left [b]element[/b] (Physical, Fire, Cold, Lightning, Poison) and [b]type[/b] (Attack, Spell, Melee, Projectile, Area, Duration, Minion, Channelling), on the right the [b]weapon[/b] and, in the Skill Backpack, the [b]kind[/b] of skill (Strike, Power, Art). Each has an [b]All[/b] entry; pick e.g. Physical, Projectile and Bow to see only skills that fit all three. The numbers show how many skills each choice would leave. Your [b]Skill Backpack[/b] (scroll with the mouse wheel or the bar on its right) shows every skill from the start. The ones your weapon and level allow first; [b]My weapon[/b] shows only skills for the weapon in your hand. Double-click one (in the backpack or in a slot's list) and it goes straight into its slot. Select one and press [b]Equip[/b] to do the same; skills on your bar carry a tick. Each skill still needs its [b]hero level[/b], if you haven't reached it, you get a message and it stays out. It also needs the right [b]weapon[/b]: you can slot it anyway (it says so in red), but in a fight your hero can't cast it and a short message tells you which weapon it needs (every 5 seconds while it stays that way).\n• Skills can't be deleted and [b]keep their level for good[/b]. Take one out and put it back later, it is just as strong. In the Skill Backpack {k}L{/k} locks and {k}X{/k} deletes [b]support stones[/b] only.\n\n{h}Support Stones{/h}\nEvery skill slot has [b]1 support socket[/b]. It opens together with the slot. Every skill in the game has its own [b]3 supports[/b] (its elemental variants share them), chosen for what the skill does: allies that stay get Pack Hunt, Enduring Bond or Feral Rhythm, fields get Lingering Ground or Second Field, chains Arcing, single hits Twin Strike, conditions Affliction, buffs Lasting Effect, Fortify or Renewal, and many get Ruin, Deadly Aim, Overload, Thrift or Quick Recharge.\n• [b]Supports are not free.[/b] They only drop from [b]mini-bosses and bosses of level 40 or higher[/b]. Very rare (about 1 in 500 mini-bosses, 1 in 400 bosses), and often one for a skill you have in your slots.\n• A found Support Stone is [b]Legendary[/b]: you can sell or trade it. In your bags it sits in a teal socket frame, so you spot it right away. A green [b]+[/b] in its corner means you don't have it yet, a grey tick means you already own it.\n• As long as you haven't claimed it, a Support Stone can also go to the Steam Market.\n• Click it (in the backpack, the loot pile or the stash) and a window shows what it does. [b]Redeem[/b] moves it into your Skill Backpack, from then on it fits its skill's socket. A redeemed stone can't be traded anymore. You can own each support only once.\n• Click a socket: you always see the skill's 3 supports. The ones you haven't found yet are greyed out with a lock, so you know what exists.\n• [b]Ultimate Ruin[/b]: every skill that can take Ruin also has an Ultimate Ruin with [b]70 % more damage[/b] instead of 35 %. It glows red, only drops in [b]Endless[/b] from stage 500 on and can only be traded on the Steam Market. Once you own it, it shows up in that skill's socket next to the other 3.\n\n{h}Stone levels{/h}\nSkill stones in your slots gain experience with every kill, up to [b]level 20[/b]. It takes long (about 65 000 kills from 1 to 20). Each level makes the skill stronger (level 20 equals the old maximum, plus +19 % damage). [b]Support stones have no levels[/b]: they work at full strength from the moment you socket them.\n\n{h}Controls{/h}\nClick a stone in the Skill Backpack, then a slot or socket (or the other way round). Right-click a slot or socket: the stone goes back into the backpack. Click two slots of the same kind one after the other: they swap (with their supports, no cost). A stone you put in starts on its cooldown.\n\n{h}Combat Talents{/h}  {k}T{/k}\nTalents grow on [b]six constellations[/b], the same for every class: [b]The Titan[/b] (life, armor, thorns), [b]The Huntress[/b] (crits, speed, dodge), [b]The Sage[/b] (Arts, cooldowns, magic resist), [b]The Conqueror[/b] (raw damage, Strikes and Powers), [b]The Trickster[/b] (poison, damage over time, luck) and [b]The Artificer[/b] (thorns, potions, clockwork). Each constellation has [b]four boards[/b]: one main board and three sub boards.\n• You have [b]four slots[/b]. Slot 1 takes the [b]main board[/b] of one constellation; slots 2, 3 and 4 take any [b]sub boards[/b], from any constellation. They open with spent points: [b]Slot 2[/b] at 15 points in the board of Slot 1, [b]Slot 3[/b] at 30 and [b]Slot 4[/b] at 50 points in total (points in the slot itself don't count). Click an empty slot to choose; [b]Change board[/b] takes a board off its slot and gives its points back. If a later slot needs those points to stay open, empty that slot first.\n• 1 point per level. A board opens its rows one after another with the points you spent [b]in that board[/b]. The numbers on the left (0, 3, 6, 9 …) show how many a row needs, the golden line next to them shows how far you are, and a small [b]+[/b] tag tells you how many points the next row still needs. Left-click a node to learn it, right-click to get the point back.\n• Every second row holds a [b]Notable[/b] in the middle (the large diamond, with its name): one point, its own effect. Hawkeye, Fletcher, Wide Swing, Venom Tips and many more. The other nodes add damage types, Projectile, Melee, Spell or Area damage, wider areas, summon damage and the classic values.\n• [b]Browse boards[/b] (top of the Combat tab): see every board of all six constellations, switch between [b]Main boards[/b] and [b]Sub boards[/b], without changing your own. Click a board to preview it: a green frame and the word PREVIEW show that nothing is spent there; hover nodes and specials for what they do. [b]Take this board[/b] puts it on your slot when the slot is free (otherwise use Change board first), [b]Back to the boards[/b] or [b]Back to my board[/b] returns. Works on locked slots too, so you can plan ahead. Small tags under the pictures of each card (Crit, Spells, Poison …) tell you at a glance what the board is about.\n• Taking points back is [b]free[/b]: right-click a node, or [b]Reset[/b] to refund everything, unless a node you hold would drop below the points its row needs.\n\n{h}Special nodes{/h}\nOn the right of every board sits the [b]Special nodes[/b] panel. Special nodes are strong effects that cost no points, you simply pick them.\n• A [b]main board[/b] gives you [b]two[/b] picks: the first once you spent [b]15 points[/b] in it, the second at [b]30 points[/b]. A [b]sub board[/b] gives you [b]one[/b] pick at 15 points.\n• The bar at the top of the panel fills up with your points in this board. The marks at 15 and 30 turn gold when you reach them and get a tick once you picked a node for them.\n• A node that says [b]Click to take[/b] is ready: click it and it is active. Click it again to remove it and pick another one. Until you reach a mark, the nodes show at how many points they open.\n• While a special node is waiting for you, a note stays on the right side of the screen. Click it to jump to that board.\n\n{h}Ascendancy{/h}\nThe first tab is your [b]Ascendancy[/b]: at [b]level 10[/b] you pick one of [b]three directions[/b] for your class. For example the Ranger's [b]Windrunner[/b] (projectiles in three directions), [b]Venomstalker[/b] (spreading poison) or [b]Beastmaster[/b] (pet and summons).\n• Its [b]core[/b] works right away. Levels [b]20, 30, 40, 55 and 70[/b] give one more point each.\n• Below the core are four tiers with two nodes each. A node needs one of the tier above; in the last tier ([b]Capstone[/b]) you can take only one.\n• Click to take, right-click to give back (the nodes below it go too). [b]Change[/b] picks another Ascendancy: free, any time.\n• No node names a skill: they work on what your skills are. [b]Attack[/b] or [b]Spell[/b], [b]Melee[/b] or [b]Projectile[/b], [b]Area[/b], [b]Duration[/b], [b]Minion[/b]. On Strikes, Powers and Arts, damage types and effects. Every skill shows its properties under its name.\n\n• [b]Life Skills[/b] and [b]Zenith[/b] have their own buttons in the bar below the game."






































		}, 

	{"id": "effects", "title": "Effects & Reactions", "sub": "Burning, Poison, Bleeding", "icon": "icons/ui/hud_abil", "body": "{h}Damage over time{/h}\n[b]Burning[/b], [b]Poison[/b], [b]Bleeding[/b] and [b]Rupture[/b] tick on their own. They grow with everything your hits grow with: your weapon and main attribute, the element's damage, All Damage, [b]Damage over Time[/b], Damage vs …, and every tick can crit.\n• [b]Burning[/b]: twice a second, stacks up to 3.\n• [b]Poison[/b]: once a second, stacks up to 8.\n• [b]Bleeding[/b]: once a second, carries over when renewed. [b]Rupture[/b] stacks up to 5.\n• The first tick comes right away. When an enemy dies, what is left of its effects jumps to the nearest enemy within 3 m.\n• Attack Speed doesn't speed up ticks. It only applies new stacks faster.\n\n{h}Reactions{/h}  (Mage)\n• [b]Thermal Shock[/b]: cold on a Burning enemy: one stack of the burn is quenched for 130 % cold damage, the target turns Vulnerable.\n• [b]Shatter[/b]: lightning on a Chilled enemy: 90 % lightning damage within 2 m.\n• [b]Overload[/b]: fire on a Charged enemy: 110 % fire damage within 2.5 m and a Stagger.\n\"Reaction damage\" on gear only boosts these three, not the burn itself."











		}, 

	{"id": "life", "title": "Life Skills", "sub": "Shared by all your heroes", "icon": "icons/ls/campfire", "body": "{h}The tree{/h}  {k}L{/k}\n• 71 nodes on five paths around the [b]Campfire[/b]. Each is learned once, with gold, and counts for every hero on your account.\n• Life Skills never give combat power. They give gold, item, XP and potion finds, more salvage materials, room in the loot pile, faster revives and longer offline hunting.\n\n{h}Hidden and shuffled{/h}\n• A node you haven't learned shows only a [b]?[/b]. You find out what it gives when you learn it.\n• Every account has its own shuffle: knowing that one node gave Gold Find tells you nothing about the next one.\n• Big nodes (\"Unknown Great Skill\") always give more than small ones."






		}, 

	{"id": "zenith", "title": "Zenith", "sub": "Growing past level 70", "icon": "icons/ui/paragon", "body": "{h}How it works{/h}  {k}P{/k}\nFrom level 70 on, all XP fills [b]Zenith levels[/b]. Each level gives [b]1 point[/b]. There is no highest Zenith level, but every level takes longer than the one before.\n\n{h}Where points go{/h}  (per point · most points)\n[table=3]\n[cell]Main attribute[/cell][cell]+1[/cell][cell]no limit[/cell]\n[cell]Movement Speed[/cell][cell]+0.5 %[/cell][cell]50[/cell]\n[cell]Max Resource[/cell][cell]+2[/cell][cell]50[/cell]\n[cell]Crit Chance[/cell][cell]+0.1 %[/cell][cell]no limit[/cell]\n[cell]Crit Damage[/cell][cell]+2 %[/cell][cell]no limit[/cell]\n[cell]Attack Speed[/cell][cell]+0.4 %[/cell][cell]50[/cell]\n[cell]Cooldown Reduction    [/cell][cell]+0.2 %    [/cell][cell]50[/cell]\n[cell]Armor[/cell][cell]+1 %[/cell][cell]no limit[/cell]\n[cell]Magic Resist[/cell][cell]+1 %[/cell][cell]no limit[/cell]\n[cell]Life[/cell][cell]+0.5 %[/cell][cell]no limit[/cell]\n[cell]Life/sec[/cell][cell]+0.05 % Life[/cell][cell]50[/cell]\n[cell]Life on Hit[/cell][cell]+0.01 % Life[/cell][cell]25[/cell]\n[cell]Potion Find[/cell][cell]+5 %[/cell][cell]no limit[/cell]\n[/table]\nResetting all points is free."


















		}, 

	{"id": "potions", "title": "Potions & Elixirs", "sub": "Workbench · Alchemy", "icon": "icons/ui/potion", "body": "{h}Health potion{/h}  {k}Q{/k} drink · {k}H{/k} potion window\n• 3 charges (more from belts), refilled at every stage start, rerun and revive. Enemies drop more charges.\n• Drinks itself below 50 % life (adjustable). Heals a fixed amount at once and a share of your life over 3 s.\n• [b]Alchemy[/b] at the Workbench brews stronger potions (8 tiers, from level 1 to 65) for [b]herbs only[/b]. No gold: tier 2 needs 6 Bloodroot, the highest tier 32 Bloodroot, 22 Moonpetal and 14 Duskcap. The cost stands above the Upgrade button.\n\n{h}Herbs{/h}\nMonsters drop herbs while you fight. Each enemy has its own chance, elites 3 times, mini-bosses and bosses 12 times as often:\n• [b]Bloodroot[/b], from every enemy, the most common.\n• [b]Moonpetal[/b], from enemies of level 20 and up.\n• [b]Duskcap[/b], from enemies of level 45 and up, the rarest.\nHerbs are shared by all your heroes. Your stock shows in the backpack and under Alchemy at the Workbench.\n\n{h}Elixirs{/h}  from level 10\nOne at a time: lost when you die. They cost [b]herbs only[/b], no gold. Pick one on the shelf, choose how long it lasts and press Brew:\n• [b]1 hour[/b]: the base cost.  [b]3 hours[/b]: 2.5× the herbs.  [b]8 hours[/b]: 6× the herbs (the cheapest per hour).\n• [b]Fortune[/b]: Insight (+5 % XP), Fortune (+10 % Gold Find), Plunder (+5 % Magic Find).\n• [b]Battle[/b]: Vigor (+5 % Life), Wrath (+4 % damage), Swiftness (+6 % Movement Speed).\n• [b]Wards[/b]: Ember, Frost, Storm, Venom and Arcane Ward (+10 % Fire, Cold, Lightning, Poison or Arcane Resistance), Stoneskin (+6 % Physical Resistance). Brew the ward for the damage the zone you farm deals.\n• The time left shows in the cauldron and below your hero panel. Brewing a new elixir replaces the old one."














		}, 

	{"id": "monsters", "title": "Monsters", "sub": "Elites, champions, bosses", "icon": "icons/ui/hud_world", "body": "{h}Elites{/h}\nThree times the life and half again the damage, and better loot.\n\n{h}Champions{/h}  from enemy level 30\nSometimes lead a wave: 220 % life, 120 % damage, triple XP and an extra loot roll. Each has a trait:\n• [b]Swift[/b]: faster attacks and movement  • [b]Brutal[/b]: +30 % damage  • [b]Ironhide[/b]: +50 % life\n• [b]Leeching[/b]: heals on every hit  • [b]Enraged[/b]: +50 % damage below 40 % life  • [b]Warded[/b]: takes 40 % less damage above 50 % life\n\n{h}Closing in{/h}\nFrom zone 3 on, more and more melee monsters [b]lunge[/b] at you from up to 16 m. On Dusk and Bloodmoon many of them, and elites even more often. On Dusk and Bloodmoon some also throw spears. Staying at range does not keep you safe.\n\n{h}Stuns and slows wear off{/h}\nEvery monster grows used to being controlled: each stun, freeze or root within 12 seconds of the last one lasts shorter (normal monsters 100 % → 70 % → 45 % → 25 %, then immune until the 12 seconds run out). Elites and champions start at 75 %, bosses and mini-bosses at 50 % and shrug off the third. Slows and staggers fade the same way but never stop working completely, so chill can still turn into freeze.\n\n{h}Bosses{/h}\nEvery boss and mini-boss also attacks from range, a hurled rock or a dark bolt, and the melee ones lunge at you. Some bosses bring fallen enemies back. Those give no XP or loot. The [b]Thunder Titan[/b] (zone 6) swells with [b]Swelling Fury[/b] every 8 s: +20 % damage per stack, at most 5 stacks."














		}, 

	{"id": "uber", "title": "Uber Bosses", "sub": "Once a day, after Bloodmoon", "icon": "icons/ui/crown", "body": "{h}Opening them{/h}  {k}W{/k}\n• Defeat the final boss on [b]Bloodmoon[/b] (10-7) and the [b]Uber[/b] tab opens on the world map. Until then it only shows a big question mark, no spoilers, and the World First list.\n• Uber bosses are stronger than anything on Bloodmoon. No Boss Key, one single encounter.\n• Who waits there and how it fights, the Uber window tells you once it is open.\n\n{h}Reward and daily reset{/h}\n• Every victory drops a random {c5}Primal Sigil{/c} on top of the normal boss loot.\n• Under the Uber window you see this daily reward, whether it is still open today, and everything else the boss can drop.\n• Each Uber boss can be defeated [b]once a day per account[/b]. For all your heroes together.\n• The day resets for everyone at the same time: [b]06:00 UTC[/b]. The Uber window shows a countdown. After a victory your hero returns to the stage he came from.\n\n{h}World First{/h}\nThe red crown in the Uber window shows the first players to defeat the boss, in order. Hero, class, when, and how long the fight took. Only the first victory of an account counts."










		}, 

	{"id": "endless", "title": "Endless", "sub": "The endgame after Bloodmoon", "icon": "icons/ui/crown", "body": "{h}Opening it{/h}  {k}W{/k}\n• Defeat the final boss on [b]Bloodmoon[/b] (10-7) and the [b]Endless[/b] tab opens on the world map. Until then it shows a lock.\n• Pick a stage with the arrows (Shift moves 10 at once) and click [b]Enter[/b]. At first only Endless-1 is open. Every stage you clear opens the next one. The double arrows move 10 stages (Ctrl and Shift together: 100), and [b]To furthest stage[/b] jumps to your newest one.\n• [b]Leave Endless[/b] brings your hero back to the stage he came from.\n\n{h}How it works{/h}\n• Stages go from [b]Endless-1[/b] to [b]Endless-4000[/b]. They run through all ten zones in order, 1-1 up to 10-7, then start over with stronger monsters.\n• It plays like a normal stage: clear the waves, beat the boss, move on. Auto Advance works here too. No Boss Keys needed.\n• Monsters come in their [b]Endless form[/b]. Already Endless-1 is harder than the last stage of Bloodmoon, and every stage adds a bit more life and damage. The stage page tells you exactly how much. After Endless-300 it grows more slowly, but it keeps growing all the way to Endless-4000.\n• Monster damage grows evenly and gently from stage to stage, all the way to Endless-4000.\n• If you die three times in a row, your hero steps back one stage for a while.\n\n{h}Beyond Endless-2000{/h}\n• From Endless-2000 on every monster glows red and carries all six modifiers.\n• Every run there also puts a curse on you: less Life, less healing, weaker resistances, slower attacks, fewer critical hits or more damage taken. It is rolled again every time the stage starts and shows up next to the stage name.\n• Bosses and mini-bosses in Endless can drop [b]Ultimate Cube Pouches[/b], from Endless-2000 on twice as often.\n• From Endless-500 on every monster can drop an [b]Ultimate Gold Pouch[/b] (100,000,000 gold), an [b]Ultimate Flame Taz Pouch[/b] (500 Flame Taz) or an [b]Ultimate Cube Pouch[/b] (3 Ultimate Cubes). Rare at first, a bit more often the deeper you go.\n• From Endless-500 on monsters can also drop [b]Ultimate Charms[/b] as items. They can only be traded on the Steam Market.\n• From Endless-2000 on every 50 stages give you a bit more Drop Quantity, but only while you run Endless.\n• From Endless-2000 on some monsters carry an [b]Ultimate trait[/b]: Piercing (hits ignore your barrier), Unstoppable (no stuns, freezes, slows or roots), Rushing (three times as fast), Aegis (60% more Life), Resistant (half damage from elements) or Prismatic (burns, chills and poisons you at once).\n\n{h}Modifiers{/h}\nEvery stage has fixed modifiers, the same for everyone, so the leaderboard stays fair. Every monster in that stage gets them.\n• [b]Swift[/b]: attacks and moves 35% faster.\n• [b]Brutal[/b]: hits 30% harder.\n• [b]Ironhide[/b]: 50% more life.\n• [b]Leeching[/b]: heals with every hit it lands.\n• [b]Enraged[/b]: deals 50% more damage below 40% life.\n• [b]Warded[/b]: takes 40% less damage while above half life.\nOne modifier at first, two from Endless-50 and three from Endless-150. You see them in the stage page and next to the stage name while you fight.\nFrom Endless-700 on there are four, from Endless-1400 on five.\n\n{h}Loot{/h}\n• Only [b]Rare[/b] gear drops, far more often than on Bloodmoon, and the item level climbs with every stage. Sigils: only {c4}Mythic{/c} and {c5}Primal{/c}. Very rarely a piece drops already upgraded (+1 up to +6, every step rarer) or with one {gr}T0{/c} value. The {gr}T0{/c} value only comes on Shiny gear. Every 100 stages it happens a little more often. The loot filter only sells these if a rule says so.\n• Under the stage page a loot table shows what every kind of monster on the chosen stage drops, with the item level of its gear.\n• Double gold and more XP.\n\n{h}Leaderboard{/h}\nThe furthest Endless stage you cleared counts on the leaderboard and is shown as [b]Endless-N[/b]. Any Endless stage ranks above every Bloodmoon stage."
		}, 

	{"id": "storage", "title": "Storage & Trading", "sub": "Backpack, stash, market", "icon": "icons/ui/loot_chest", "body": "{h}Where items go{/h}\n• [b]Loot pile[/b] {k}G{/k}: new drops. [b]Backpack[/b]: 40 places (up to 60). [b]Stash[/b] {k}S{/k}: shared by all your heroes. Every account starts with 1 page of 40 places. The Star Shop sells up to 9 more, so you can have [b]10 pages[/b].\n• Give a stash page its own name: double click it in the page list on the left, or click the [b]pencil[/b] next to its name, type up to 14 letters, Enter saves. Handy for pages like Weapons or Rings.\n• Gear you stash lands on the [b]page you have open[/b]. If that page is full, it goes to the first page with room. Drag an item onto a page in the list on the left to move it there. [b]Sort[/b] keeps every item on its page.\n• With many pages and pockets, scroll the list on the left with the mouse wheel or drag the bar next to it.\n• The [b]search[/b] under the stash works in your language and in English. It finds names, rarities, slots, Sigil effects and words like [b]shiny[/b], [b]t0[/b] or [b]+12[/b]. The gold number on a page or pocket shows how many hits are inside.\n• Click any item in your backpack or on your hero and a small menu opens right next to it: [b]Equip, Craft, Stash, Sell, Salvage[/b] and [b]Lock[/b].\n• While that menu is open, the rest of your backpack goes grey and no tooltip gets in the way. A click anywhere else closes it.\n• [b]Charm and Sigil pockets[/b]: below your pages the stash has its own pockets for charms and for Sigils, 50 places each, and they don't take space from your pages. The Star Shop sells up to 10 of each for 100 Stars. With a pocket open, a click on a charm or a Sigil in the backpack sends it into that pocket. With a page open, it goes on that page. A click on a charm or a Sigil in the stash puts it back into your backpack. Charms and Sigils can always go on your pages too, with or without a pocket. [b]Store backpack[/b] fills their pockets first and then your pages.\n• [b]Pouch pockets[/b] work the same way for pouches. New pouches go straight in, so you can farm them while you are away. To open them, take them back to your bag and use [b]More[/b] there.\n• The charm pocket has [b]purple[/b] slots, the Sigil pocket [b]orange[/b] ones and the Pouch pocket [b]green[/b] ones. Only that kind of item goes in there. For any other item, open a stash page first.\n• Once you own a pocket, new Sigils, charms and pouches you find go [b]straight into it[/b]. If it is full, they drop like before. The switch under each pocket turns this off. A [b]red number[/b] on the Stash button shows how many came in.\n• Every pocket page shows its own red number, and every new piece on it has a red dot. Once you leave the page, they count as seen.\n• [b]Sort[/b] (the two arrows at the top right of the backpack) tidies the backpack and the stash: by slot, best items first.\n• KON items land in the loot pile like every other drop, if it is full and you have [b]Overflow Bags[/b], in the backpack. Pet Prints from the Pets window go straight into the backpack.\n• Sigils go to the backpack when the loot pile is full. When the backpack is full too, a new Sigil or pouch is gone, so keep some room free.\n• When there is no room left anywhere, new loot is [b]sold[/b] on the spot. Keep some space free.\n\n{h}Locking{/h}  {k}L{/k} on an item\nA locked item is never sold or salvaged.\n\n{h}Trading{/h}\n• Tradable are [b]Sigils, charms, Pet Prints and KON items[/b]. Gear stays with you.\n• You spot them by the small [b]blue tag with two arrows[/b] in the bottom left corner of the slot and the blue [b]Steam Market[/b] bar on top of the tooltip. Type [b]steam[/b] into the stash search to find them all.\n• The [b]Auction House[/b] ([b]Steam[/b] button in the Trading House, or {k}U{/k}) puts them into your Steam Inventory, where you can sell them on the Steam Community Market. It works from [b]level 1[/b] and needs the [b]Steam Trading License[/b] from the Star Shop (30 Stars). Taking items from Steam into the game needs nothing. Items waiting in your Steam Inventory show up under [b]Received Items[/b]; with more than 8, flip through them with the arrows next to the title. You can have up to [b]40[/b] of your own items uploaded at once. [b]Listed Items[/b] pages through them the same way, 8 at a time.\n• A fresh find can go into the Trading House right away and to Steam after [b]1 hour[/b].\n• Between players, [b]any[/b] item can change hands for Gold in the [b]Trading House[/b] {k}J{/k}. See its own chapter.\n• [b]Taz Pouches[/b] are tradable too, on the Steam Market and in the Trading House (filter Currency). Open one any time to get its Taz. Pet Stone Pouches work the same way.\n• [b]Support Stones[/b] you haven't claimed yet are tradable on the Steam Market too. Once claimed they are bound to your account."














		}, 

	{"id": "trading", "title": "Trading House", "sub": "Buy and sell with other players", "icon": "icons/ui/hud_trade", "body": "{h}What it is{/h}  {k}J{/k} · or the Auctioneer in the Camp\nA market run by the players: [b]every item[/b] can be listed, Sigils, Pet Prints, charms and KON items, and every [b]currency[/b] (Small Taz, Flame Taz, Ash Dust, Herbs …) as a stack. Offers are in [b]Gold[/b] or in [b]Flame Taz[/b]. The trading currency (the seller picks one). Flame Taz lies in your Currency tab and is shared by all your heroes; it drops rarely from monsters from level 20 (bosses more often) and comes mostly from selling to other players.\n\n{h}Market{/h}\nEvery offer is a tile: the item, the time left and its [b]fixed price[/b]. There are no auctions. Search in your language by name, value (like Strength), Sigil, seller or words like shiny, kon or support. With several words, all of them have to fit. Filter by item type and rarity, sort by newest, price, ending soon or item level. For gear you can also look for up to two values with their tier, for example Dexterity T1 or better or T0 only, and for items upgraded to at least +N. [b]More filters[/b] opens a panel with item level from and to, price, two more values (all of them or at least some), Shiny, T0, Sigil, Abyssal and sockets. Weapons can be narrowed down to one weapon type, you can also sort by item level, and every tile shows the item level of gear. Hover a tile for the full tooltip, click it to open the offer: Click a value button to pick from a table sorted by group, the tier button next to it switches the tier (right-click goes back), − and + set the upgrade. [b]Clear filters[/b] resets everything. The search filters while you type. Closing the Trading House resets every filter.\n• the price and the time left,\n• a [b]price history[/b] of that item over 24 hours, 7 days or 30 days, its typical price over 7 days and its recent sales.\n[b]Buy[/b] asks once more: the second click buys.\nWhen lots of people trade at once, the list can be a few seconds behind. Something that just sold simply drops out when you look again. If the house is ever completely full, new listings have to wait a little.\n\n{h}List Item{/h}\n• The filters at the top show [b]Backpack and stash[/b] together, or [b]Only backpack[/b] or [b]Only stash[/b]. [b]Materials[/b] shows only your currencies, like Flame Taz or Small Taz. The search field next to the title finds anything by name.\nPick an item from your backpack or stash, or a currency (type [b]Currency[/b], or click it in your Currency tab) and enter the [b]amount[/b] to sell as one stack. Then choose:\n• [b]Duration[/b]: it sets the [b]listing fee[/b]: 48 h = 1 %, 7 days = 3 % of the price. The fee is paid when you list and is not refunded.\n• [b]Currency[/b]: Gold or Flame Taz. The fee is paid in the same currency (at least 100 Gold or 1 Flame Taz).\n• [b]Price[/b]: at least [b]10,000 Gold[/b] or [b]10 Flame Taz[/b]. The buttons [b]−10 %[/b], [b]Average[/b] and [b]+10 %[/b] help, next to the item's price history.\nWhen it sells, you get the [b]full price[/b]. There is no fee on the sale. The payment is checked for about [b]a minute[/b], then it lies in your Collect box, ready to take. Up to [b]10 listings[/b] at a time. Locked items can't be listed. A currency stack you buy goes straight into your Currency tab; one you list leaves it (cancelled, it comes back).\n\nAs soon as you enter a price, the window shows exactly what the fee costs. For example 125,000 Gold for 48 hours: 1 % = 1,250 Gold (always rounded up). The List button repeats it.\n\n{h}Steam{/h}\nThe [b]Steam[/b] button at the top opens the Steam Auction House and your Mailbox: tradable items (Sigils, charms, Pet Prints and KON items) go into your Steam Inventory, to be sold on the Steam Community Market. Sending items to Steam needs the Steam Trading License from the Star Shop (30 Stars, once for your account), so bots stay out. Taking items from your Steam Inventory into the game needs no license, so anything you buy on the Steam market reaches your hero right away, at any level. The Mailbox is also at the top of the menu.\n• Support Stones you haven't claimed yet can go to Steam too.\n• Letters with items or gold stay in the Mailbox until you claim them, and you can't delete them before. Once claimed, or if nothing is attached, a letter deletes itself after [b]24 hours[/b].\n• On the Steam page, [b]Withdraw all[/b] brings back every item that is ready, together in one letter. In the Mailbox, [b]Claim all[/b] takes every letter at once if your backpack has room for all of it. [b]Claim[/b] on a single letter takes as many items as fit, the rest stays in the letter. You can also click single items to take just those.\n• While it runs, click [b]Withdraw all[/b] again to stop. Every item is checked with Steam, so your game pauses during each round and keeps running for a moment in between.\n\n{h}My Listings & Collect{/h}\n• [b]My Listings[/b] shows your offers and what sold recently. Click one of your offers to withdraw it.\n• Everything that comes to you lands in the [b]Collect[/b] box: gold from sales, bought items, and items that expired or that you withdrew. [b]Collect all[/b] moves it to your backpack and purse; if the backpack is full, the rest waits.\n• A bought item can be listed again after [b]27 hours[/b]; a bought tradable item can't go to Steam during that time either.\n\n{h}Fair play{/h}\n• The Trading House opens at [b]level 20[/b], after about five hours of play. Until then you can look around, but not buy or sell. Steam works from level 1.\n• If an account is caught cheating and reset, its trades are undone: items it sold are taken back from the buyers, who get their price refunded; items it bought go back to the sellers, who return the payment (from their gold, what is missing is taken from their next sales).\n• The price history counts only normal sales and uses the typical (middle) price, so a few odd sales can't move it."





























		}, 

	{"id": "bestiary", "title": "Bestiary", "sub": "Every monster you have met", "icon": "icons/ui/hud_bestiary", "body": "{h}How it works{/h}\n• {k}E{/k} opens the Bestiary. Pick an act at the top; every monster of that act has a card with its picture, your kills and its bonus.\n• Every kill of a monster counts for this hero - on every difficulty, elites included.\n• Monsters you have never defeated show only a shadow and a \"?\".\n\n{h}Mastery bonuses{/h}\n• [b]Monster[/b]: 1000 kills - [b]+2% Gold Find[/b] and [b]+1% XP[/b].\n• [b]Act boss[/b]: 200 kills - [b]+2% Damage[/b] and [b]+2% Life[/b].\n• [b]Mini-boss[/b]: 500 kills - [b]+3% Magic Find[/b].\n• Every mastery adds up and lasts forever for this hero. The top of the window shows your total bonus.\n• A toast tells you the moment you master a monster."}, 
	{"id": "ranks", "title": "Leaderboards", "sub": "Compare yourself", "icon": "icons/ui/hud_rank", "body": "{k}Y{/k} opens the worldwide boards:\n• [b]Furthest Stage[/b]: Endless beats Bloodmoon, Bloodmoon beats Dusk, Dusk beats Normal.\n• [b]Highest Level[/b]: level first, then Zenith.\n• [b]Monsters Slain[/b].\nEach board can be filtered by class. On a tie, the hero who got there first ranks higher.\nHeroes join the boards at [b]level 15[/b]. Heroes you only tried out for a moment stay off the list.\nThe top three wear a gold, silver or bronze medal.\n• The whole list is there, 100 heroes per page: flip with the arrows at the top, [b]My rank[/b] jumps to the page with the hero you are playing right now. That hero also always stays in the last row, with its rank and its skin effect.\n\n{h}Skins on the board{/h}\nSome skins show up on the leaderboard too, so everyone sees what you wear:\n• [b]Shadow skins[/b]: shadow smoke and black tendrils move through your row, your name burns dark with a glow in the color of the skin.\n• [b]Astral Archmage[/b]: a starry sky drifts through your row, with a shooting star now and then, and your name shifts between gold, blue and violet.\n• [b]Aura skins[/b]: heat rises in your row and sparks fly from your name.\n• [b]Dark skins[/b] like Emberbound Knight: your row pulses blood red.\n• [b]Dragonsworn[/b]: your row breaks open into glowing lava.\n• [b]Gilded Doomcaller[/b]: your row glows in gold, sun rays break out of your picture, liquid gold rises from below and golden lightning strikes across it now and then.\nThe Star Shop shows how your name looks with each outfit before you buy it.\n\nThe Uber bosses have their own [b]World First[/b] list, the red crown in the Uber window.\n\n{h}Fair play{/h}\n• If our anti-cheat notices something unusual on your account, a [b]red shield[/b] appears next to your level. Only you can see it.\n• Hover it to see what is paused and for how long: your heroes are hidden from the leaderboard for a while. Trading is never blocked. Click it for the details.\n• If it keeps happening, the account gets banned, and every ban lasts longer than the one before. Think it's a mistake? Open a ticket on our Discord."




		}, 

	{"id": "keys", "title": "Keys & Controls", "sub": "Everything at a glance", "icon": "icons/ui/hud_opt", "body": "[table=2]\n[cell]{k}I{/k}  Inventory[/cell][cell]{k}C{/k}  Character details[/cell]\n[cell]{k}S{/k}  Stash[/cell][cell]{k}G{/k}  Loot pile[/cell]\n[cell]{k}A{/k}  Abilities[/cell][cell]{k}T{/k}  Talents[/cell]\n[cell]{k}L{/k}  Life Skills[/cell][cell]{k}P{/k}  Zenith[/cell]\n[cell]{k}M{/k}  Pets[/cell][cell]{k}W{/k}  World map[/cell]\n[cell]{k}V{/k}  Workbench[/cell][cell]{k}H{/k}  Potion[/cell]\n[cell]{k}B{/k}  Combat log[/cell][cell]{k}Y{/k}  Leaderboards[/cell]\n[cell]{k}F{/k}  Profile[/cell][cell]{k}O{/k}  Options & Guide[/cell]\n[cell]{k}E{/k}  Bestiary[/cell][cell]{k}K{/k}  Star Shop[/cell]\n[cell]{k}J{/k}  Trading House[/cell][cell]{k}U{/k}  Steam Market[/cell]\n[cell]{k}Q{/k}  Drink potion[/cell][cell]{k}N{/k}  Next stage[/cell]\n[cell]{k}R{/k}  Advance / Rerun / Off   [/cell][cell]{k}Esc{/k}  Close windows[/cell]\n[/table]\n\n{h}On an item{/h}\n{k}Double-click{/k} equip · {k}L{/k} lock · {k}X{/k} sell · {k}Z{/k} salvage · {k}E{/k} open it in Crafting (gear in your backpack or worn) · hover for the full tooltip and a comparison with what you wear.\nRings: once you wear a ring, equipping another lets you {h}pick the slot{/h}. Click Ring 1 or Ring 2 (or drag the ring onto it). {k}Esc{/k} cancels."















		}, 
]
