class_name DeskData
extends RefCounted





const HP_GROWTH: Array[int] = [0, 1000, 1120, 1254, 1405, 1574, 1762, 1974, 2211, 2476, 2773, 3106, 3479, 3896, 4363, 4887, 5474, 6130, 6866, 7690, 8613, 9646, 10804, 12100, 13552, 15179, 17000, 19040, 21325, 23884, 26750, 28890, 31201, 33697, 36393, 39304, 42449, 45845, 49512, 53473, 57751, 62371, 67361, 72750, 78570, 84855, 91644, 98975, 106893, 115445, 124680, 132161, 140091, 148496, 157406, 166850, 176861, 187473, 198721, 210645, 223283, 236680, 250881, 265934, 281890, 298804, 316732, 335736, 355880, 377233, 399867]
const DMG_GROWTH: Array[int] = [0, 1000, 1100, 1210, 1331, 1464, 1611, 1772, 1949, 2144, 2358, 2594, 2853, 3138, 3452, 3797, 4177, 4595, 5054, 5560, 6116, 6727, 7400, 8140, 8954, 9850, 10835, 11918, 13110, 14421, 15863, 16498, 17158, 17844, 18558, 19300, 20072, 20875, 21710, 22578, 23481, 24421, 25397, 26413, 27470, 28569, 29711, 30900, 32136, 33421, 34758, 35801, 36875, 37981, 39120, 40294, 41503, 42748, 44030, 45351, 46712, 48113, 49557, 51043, 52575, 54152, 55776, 57450, 59173, 60948, 62777]


const ZONES: Array = [
	{"id": "cemetery", "name": "Ruined Graveyard"}, 
	{"id": "town", "name": "Forsaken Town"}, 
	{"id": "grotto", "name": "Crystal Grotto"}, 
	{"id": "caves", "name": "Fungal Caves"}, 
	{"id": "ashfields", "name": "Ash Fields"}, 
	{"id": "stormspire", "name": "Storm Spires"}, 
	{"id": "sanctum", "name": "Fallen Citadel"}, 
	{"id": "frostreach", "name": "Frozen Reach"}, 
	{"id": "keep", "name": "Blackstone Keep"}, 
	{"id": "void", "name": "The Void"}, 
]







const STAGES: Array = [
	{"src": "Forest1", "lvl": [1, 2], "enc": 6, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["grave_spider", 3, 0]]], [50, [["giant_rat", 2, 0]]]], "boss": []}, 
	{"src": "Forest2", "lvl": [3, 4], "enc": 7, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["grave_spider", 4, 0]]], [100, [["giant_rat", 3, 0]]]], "boss": []}, 
	{"src": "Forest3", "lvl": [5, 6], "enc": 8, "elite_bp": 500, "mini": false, "key": false, "pool": [[50, [["zombie", 2, 0]]], [20, [["grave_spider", 6, 0]]], [100, [["giant_rat", 4, 0]]]], "boss": []}, 
	{"src": "Forest4", "lvl": [7, 7], "enc": 10, "elite_bp": 0, "mini": true, "key": false, "pool": [[100, [["zombie", 3, 0]]], [100, [["grave_spider", 6, 0]]]], "boss": [["carrion_ghoul", 1, 0]]}, 
	{"src": "Forest5", "lvl": [8, 8], "enc": 8, "elite_bp": 0, "mini": false, "key": false, "pool": [[50, [["zombie", 2, 0]]], [20, [["grave_spider", 6, 0]]], [100, [["giant_rat", 4, 0]]]], "boss": []}, 
	{"src": "Forest6", "lvl": [9, 9], "enc": 8, "elite_bp": 0, "mini": false, "key": false, "pool": [[50, [["zombie", 3, 0]]], [100, [["giant_rat", 5, 0]]]], "boss": []}, 
	{"src": "Forest7", "lvl": [10, 10], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["zombie", 4, 0]]], [100, [["giant_rat", 6, 0]]]], "boss": [["giant_rat", 3, 0], ["skeleton_lord", 1, 1]]}, 
	{"src": "Dungeon1", "lvl": [11, 12], "enc": 8, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["skel_archer", 3, 0]]], [100, [["goblin", 6, 0]]], [100, [["goblin", 2, 0], ["skel_archer", 1, 0]]]], "boss": []}, 
	{"src": "Dungeon2", "lvl": [13, 14], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[100, [["skel_archer", 4, 0]]], [100, [["goblin", 7, 0]]], [100, [["goblin", 3, 0], ["skel_archer", 1, 0]]], [150, [["skeleton_warrior", 2, 0]]]], "boss": []}, 
	{"src": "Dungeon3", "lvl": [15, 15], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["skel_archer", 4, 0]]], [100, [["goblin", 7, 0]]], [100, [["goblin", 3, 0], ["skel_archer", 1, 0]]], [150, [["skeleton_warrior", 2, 0]]]], "boss": []}, 
	{"src": "Dungeon4", "lvl": [16, 16], "enc": 12, "elite_bp": 0, "mini": true, "key": false, "pool": [[100, [["skel_archer", 4, 0]]], [100, [["goblin", 7, 0]]], [100, [["goblin", 4, 0], ["skel_archer", 2, 0]]], [150, [["skeleton_warrior", 2, 0]]]], "boss": [["goblin", 2, 0], ["hollow_warlock", 1, 1]]}, 
	{"src": "DungeonL1", "lvl": [17, 17], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["skel_archer", 6, 0]]], [100, [["skeleton_warrior", 2, 0], ["skel_archer", 4, 0]]], [150, [["skeleton_warrior", 4, 0]]]], "boss": []}, 
	{"src": "DungeonL2", "lvl": [18, 18], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["skel_archer", 6, 0]]], [100, [["skeleton_warrior", 2, 0], ["skel_archer", 4, 0]]], [150, [["skeleton_warrior", 5, 0]]]], "boss": []}, 
	{"src": "DungeonL3", "lvl": [19, 19], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["goblin", 11, 0]]], [100, [["skeleton_warrior", 3, 0], ["skel_archer", 5, 0]]], [150, [["skeleton_warrior", 5, 0]]]], "boss": [["skeleton_warrior", 3, 0], ["stone_golem", 1, 1]]}, 
	{"src": "CorruptForest1", "lvl": [20, 21], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["crystal_scorpion", 2, 0]]], [100, [["venom_spider", 3, 0]]]], "boss": []}, 
	{"src": "CorruptForest2", "lvl": [22, 23], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[100, [["crystal_scorpion", 3, 0]]], [100, [["venom_spider", 4, 0]]], [100, [["crystal_scorpion", 2, 0], ["venom_spider", 2, 0]]]], "boss": []}, 
	{"src": "CorruptForest3", "lvl": [24, 24], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["crystal_scorpion", 3, 0]]], [100, [["venom_spider", 4, 0]]], [100, [["crystal_scorpion", 2, 0], ["venom_spider", 2, 0]]]], "boss": []}, 
	{"src": "CorruptForest4", "lvl": [25, 25], "enc": 12, "elite_bp": 0, "mini": true, "key": false, "pool": [[100, [["crystal_scorpion", 3, 0], ["venom_spider", 2, 0]]], [100, [["slime", 4, 0], ["venom_spider", 2, 0]]], [100, [["crystal_scorpion", 4, 0]]]], "boss": [["venom_spider", 2, 0], ["venom_spider", 2, 1], ["brood_matron", 1, 2]]}, 
	{"src": "CorruptForest5", "lvl": [26, 26], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[100, [["crystal_scorpion", 3, 0], ["venom_spider", 2, 0]]], [100, [["slime", 4, 0], ["venom_spider", 3, 0]]], [100, [["crystal_scorpion", 5, 0]]]], "boss": []}, 
	{"src": "CorruptForest6", "lvl": [27, 27], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["crystal_scorpion", 4, 0], ["slime", 3, 0]]], [100, [["crystal_scorpion", 2, 0], ["slime", 6, 0]]], [100, [["slime", 9, 0]]]], "boss": []}, 
	{"src": "CorruptForest7", "lvl": [28, 28], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["crystal_scorpion", 4, 0], ["slime", 3, 0]]], [100, [["crystal_scorpion", 2, 0], ["slime", 6, 0]]], [100, [["slime", 9, 0]]]], "boss": [["slime", 5, 0], ["plague_broodmother", 1, 1]]}, 
	{"src": "Desert1", "lvl": [28, 29], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["cave_bat", 1, 0]]], [100, [["sporeling", 3, 0]]]], "boss": []}, 
	{"src": "Desert2", "lvl": [30, 30], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[100, [["cave_bat", 1, 0], ["sporeling", 3, 0]]], [100, [["lizard_warrior", 3, 0]]], [100, [["sporeling", 4, 0]]]], "boss": []}, 
	{"src": "Desert3", "lvl": [31, 31], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["cave_bat", 1, 0], ["sporeling", 3, 0]]], [100, [["lizard_warrior", 3, 0]]], [100, [["sporeling", 4, 0]]]], "boss": []}, 
	{"src": "Desert4", "lvl": [32, 32], "enc": 12, "elite_bp": 0, "mini": true, "key": false, "pool": [[100, [["cave_bat", 2, 0]]], [100, [["treant", 3, 0]]], [100, [["lizard_warrior", 4, 0]]]], "boss": [["cave_bat", 2, 0], ["stone_harpy", 1, 1]]}, 
	{"src": "Desert5", "lvl": [33, 33], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["lizard_warrior", 2, 0], ["treant", 2, 0]]], [100, [["cave_bat", 2, 0]]], [100, [["treant", 3, 0]]]], "boss": []}, 
	{"src": "Desert6", "lvl": [34, 34], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["lizard_warrior", 2, 0], ["treant", 2, 0]]], [100, [["sporeling", 4, 0]]], [100, [["lizard_warrior", 2, 0], ["sporeling", 3, 0]]]], "boss": []}, 
	{"src": "Desert7", "lvl": [34, 34], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["lizard_warrior", 2, 0], ["treant", 2, 0]]], [100, [["sporeling", 4, 0]]], [100, [["lizard_warrior", 2, 0], ["sporeling", 3, 0]]]], "boss": [["treant", 2, 0], ["fungal_colossus", 1, 1]]}, 
	{"src": "Beach1", "lvl": [34, 35], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["ash_scorpion", 5, 0]]], [100, [["ash_ghoul", 2, 0]]]], "boss": []}, 
	{"src": "Beach2", "lvl": [36, 36], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[100, [["ash_scorpion", 5, 0]]], [100, [["ash_ghoul", 2, 0]]], [100, [["ash_scorpion", 4, 0], ["ash_ghoul", 1, 0]]]], "boss": []}, 
	{"src": "Beach3", "lvl": [37, 37], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["hellhound", 4, 0]]], [100, [["ash_ghoul", 3, 0]]], [100, [["ash_scorpion", 4, 0], ["ash_ghoul", 2, 0]]]], "boss": []}, 
	{"src": "Beach4", "lvl": [38, 38], "enc": 12, "elite_bp": 0, "mini": true, "key": false, "pool": [[100, [["ash_ghoul", 3, 0]]], [100, [["hellhound", 5, 0], ["ash_ghoul", 1, 0]]]], "boss": [["ashen_brute", 1, 0]]}, 
	{"src": "Beach5", "lvl": [39, 39], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["hellhound", 4, 0]]], [100, [["cinder_gargoyle", 1, 0]]]], "boss": []}, 
	{"src": "Beach6", "lvl": [40, 40], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["hellhound", 5, 0]]], [100, [["cinder_gargoyle", 2, 0]]], [100, [["ash_ghoul", 4, 0]]]], "boss": []}, 
	{"src": "Beach7", "lvl": [40, 40], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["hellhound", 7, 0]]], [100, [["cinder_gargoyle", 2, 0]]], [100, [["ash_ghoul", 3, 0], ["cinder_gargoyle", 1, 1]]]], "boss": [["lava_colossus", 1, 0], ["ash_scorpling", 4, 0]]}, 
	{"src": "RedDesert1", "lvl": [40, 41], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["storm_lizard", 1, 0]]], [100, [["storm_goblin", 2, 0]]]], "boss": []}, 
	{"src": "RedDesert2", "lvl": [42, 42], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[100, [["storm_lizard", 1, 0], ["storm_goblin", 2, 0]]], [100, [["storm_archer", 3, 0]]], [100, [["storm_lizard", 3, 0]]]], "boss": []}, 
	{"src": "RedDesert3", "lvl": [43, 43], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["storm_goblin", 3, 0], ["storm_archer", 2, 0]]], [100, [["storm_lizard", 2, 0], ["storm_goblin", 3, 0]]], [100, [["storm_archer", 4, 0]]]], "boss": []}, 
	{"src": "RedDesert4", "lvl": [44, 44], "enc": 12, "elite_bp": 0, "mini": true, "key": false, "pool": [[100, [["storm_lizard", 3, 0]]], [100, [["storm_goblin", 4, 0]]], [100, [["storm_archer", 4, 0]]]], "boss": [["storm_lizard", 3, 0], ["storm_lizard", 4, 1], ["thunderhound", 1, 2]]}, 
	{"src": "RedDesert5", "lvl": [45, 45], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["spire_gargoyle", 1, 0]]], [100, [["storm_goblin", 4, 0], ["storm_archer", 2, 0]]], [100, [["storm_lizard", 4, 0]]]], "boss": []}, 
	{"src": "RedDesert6", "lvl": [46, 46], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["spire_gargoyle", 1, 0], ["storm_lizard", 3, 0], ["storm_archer", 2, 0]]], [100, [["spire_gargoyle", 2, 0], ["storm_archer", 3, 0]]], [100, [["storm_goblin", 6, 0]]]], "boss": []}, 
	{"src": "RedDesert7", "lvl": [46, 46], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["spire_gargoyle", 2, 0], ["storm_archer", 3, 0]]], [100, [["storm_goblin", 4, 0], ["storm_archer", 4, 0]]], [100, [["spire_gargoyle", 1, 0], ["storm_goblin", 3, 0]]]], "boss": [["spire_gargoyle", 2, 0], ["thunder_titan", 1, 1], ["spire_gargoyle", 2, 2]]}, 
	{"src": "RedForest1", "lvl": [46, 47], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["temple_guard", 1, 0]]], [100, [["sanctum_hound", 2, 0]]]], "boss": []}, 
	{"src": "RedForest2", "lvl": [48, 48], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[100, [["temple_guard", 2, 0]]], [50, [["sanctum_hound", 3, 0]]]], "boss": []}, 
	{"src": "RedForest3", "lvl": [49, 49], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["temple_guard", 2, 0]]], [50, [["gilded_treant", 2, 0]]], [50, [["sanctum_hound", 3, 0]]]], "boss": []}, 
	{"src": "RedForest4", "lvl": [50, 50], "enc": 12, "elite_bp": 0, "mini": true, "key": false, "pool": [[100, [["temple_guard", 2, 0]]], [50, [["gilded_treant", 3, 0]]], [50, [["sanctum_hound", 3, 0]]]], "boss": [["sanctum_warden", 1, 1], ["sanctum_hound", 3, 0]]}, 
	{"src": "RedForest5", "lvl": [51, 51], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["temple_guard", 2, 0]]], [50, [["sanctum_hound", 3, 0]]], [100, [["wraith", 2, 0]]], [100, [["gilded_treant", 3, 0]]]], "boss": []}, 
	{"src": "RedForest6", "lvl": [52, 52], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["sanctum_hound", 2, 0], ["temple_guard", 1, 0]]], [100, [["wraith", 3, 0]]], [50, [["gilded_treant", 3, 0]]]], "boss": []}, 
	{"src": "RedForest7", "lvl": [52, 52], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["wraith", 4, 0]]], [50, [["gilded_treant", 2, 0], ["wraith", 3, 1]]]], "boss": [["seraph", 1, 0]]}, 
	{"src": "SnowHill1", "lvl": [52, 53], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["frost_slime", 3, 0]]], [100, [["frost_wraith", 1, 0]]]], "boss": []}, 
	{"src": "SnowHill2", "lvl": [54, 54], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[70, [["frost_slime", 4, 0]]], [100, [["frost_wraith", 2, 0]]]], "boss": []}, 
	{"src": "SnowHill3", "lvl": [55, 55], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[50, [["frost_slime", 5, 0]]], [100, [["frost_wraith", 2, 0]]], [70, [["frozen_zombie", 2, 0]]]], "boss": []}, 
	{"src": "SnowHill4", "lvl": [56, 56], "enc": 12, "elite_bp": 0, "mini": true, "key": false, "pool": [[50, [["frost_slime", 5, 0]]], [100, [["frost_wraith", 2, 0]]], [100, [["frozen_zombie", 2, 0]]]], "boss": [["ice_hound", 1, 2], ["frost_slime", 5, 0], ["frost_slime", 5, 1]]}, 
	{"src": "SnowHill5", "lvl": [57, 57], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[80, [["frost_wraith", 3, 0]]], [80, [["frozen_zombie", 3, 0]]], [100, [["frozen_zombie", 2, 0], ["frost_wraith", 1, 1]]]], "boss": []}, 
	{"src": "SnowHill6", "lvl": [58, 58], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[80, [["frozen_zombie", 3, 0]]], [100, [["frozen_zombie", 3, 0], ["frost_wraith", 1, 1]]], [100, [["ice_gargoyle", 2, 0]]]], "boss": []}, 
	{"src": "SnowHill7", "lvl": [58, 58], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["frozen_zombie", 5, 0]]], [100, [["ice_gargoyle", 3, 0]]]], "boss": [["frost_dragon", 1, 2], ["frost_wraith", 3, 0], ["frost_wraith", 3, 1]]}, 
	{"src": "DefiledKeep1", "lvl": [58, 59], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["black_ooze", 5, 0]]], [50, [["black_ooze", 3, 0], ["keep_banshee", 2, 1]]]], "boss": []}, 
	{"src": "DefiledKeep2", "lvl": [60, 60], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[100, [["death_knight", 4, 0], ["keep_banshee", 3, 1]]], [50, [["bone_scarab", 4, 0]]]], "boss": []}, 
	{"src": "DefiledKeep3", "lvl": [61, 61], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["bone_scarab", 3, 0]]], [100, [["black_ooze", 3, 0], ["keep_banshee", 3, 1]]], [50, [["death_knight", 2, 0]]]], "boss": []}, 
	{"src": "DefiledKeep4", "lvl": [62, 62], "enc": 12, "elite_bp": 0, "mini": true, "key": false, "pool": [[100, [["bone_scarab", 3, 0]]], [100, [["black_ooze", 3, 0], ["keep_banshee", 3, 1]]], [50, [["death_knight", 2, 0]]]], "boss": [["keep_reaper", 1, 1], ["death_knight", 3, 0]]}, 
	{"src": "DefiledKeep5", "lvl": [63, 63], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["death_knight", 2, 0], ["bone_scarab", 3, 1]]], [50, [["black_ooze", 3, 0], ["keep_banshee", 3, 1]]]], "boss": []}, 
	{"src": "DefiledKeep6", "lvl": [64, 64], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["bone_scarab", 2, 0], ["death_knight", 4, 1]]], [50, [["death_knight", 2, 0], ["keep_banshee", 3, 1]]]], "boss": []}, 
	{"src": "DefiledKeep7", "lvl": [64, 64], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["bone_scarab", 6, 1]]], [50, [["death_knight", 2, 0], ["black_ooze", 5, 1]]]], "boss": [["hollow_king", 1, 0]]}, 
	{"src": "Volcano1", "lvl": [65, 65], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["void_stalker", 4, 0]]], [100, [["void_ghoul", 2, 0]]]], "boss": []}, 
	{"src": "Volcano2", "lvl": [66, 66], "enc": 10, "elite_bp": 500, "mini": false, "key": false, "pool": [[100, [["void_ghoul", 3, 0]]], [50, [["void_stalker", 4, 0]]]], "boss": []}, 
	{"src": "Volcano3", "lvl": [67, 67], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["void_ghoul", 3, 0]]], [50, [["void_bat", 2, 0]]], [50, [["void_stalker", 4, 0]]]], "boss": []}, 
	{"src": "Volcano4", "lvl": [68, 68], "enc": 12, "elite_bp": 0, "mini": true, "key": false, "pool": [[100, [["void_bat", 3, 0]]], [100, [["void_ghoul", 3, 0], ["void_stalker", 3, 1]]], [50, [["void_brute", 1, 0], ["void_stalker", 2, 0]]]], "boss": [["void_herald", 1, 1], ["void_bat", 3, 0]]}, 
	{"src": "Volcano5", "lvl": [69, 69], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["void_brute", 2, 0]]], [50, [["void_bat", 3, 0], ["void_stalker", 3, 1]]]], "boss": []}, 
	{"src": "Volcano6", "lvl": [70, 70], "enc": 10, "elite_bp": 0, "mini": false, "key": false, "pool": [[100, [["void_brute", 2, 0], ["void_stalker", 4, 1]]], [50, [["void_brute", 2, 0], ["void_bat", 4, 1]]]], "boss": []}, 
	{"src": "Volcano7", "lvl": [70, 70], "enc": 10, "elite_bp": 0, "mini": false, "key": true, "pool": [[100, [["void_brute", 2, 0], ["void_bat", 4, 1]]], [50, [["void_brute", 2, 0], ["void_stalker", 5, 1]]]], "boss": [["void_devourer", 1, 0], ["void_stalker", 4, 1]]}, 
]






const MOBS: Dictionary = {
	"lava_colossus": {"name": "Lava Colossus", "src": "BeachCrabBoss", "sprite": "bosses/lava_colossus", "hp": 6000, "dmg": 36, "atk_ms": 1493, "aspd": 670, "move": 100, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 13, "sp": 7, "abil": ["EnemyBasicAttack", "BeachCrabBossRevive"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "loop_of_echoes", "key_ppm": 0}, 
	"ash_scorpion": {"name": "Ash Scorpion", "src": "BeachHermitCrab", "sprite": "enemies/scorpion", "hp": 160, "dmg": 10, "atk_ms": 1493, "aspd": 670, "move": 120, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 3, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ff9a6a", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"ash_scorpling": {"name": "Ash Scorpling", "src": "BeachHermitCrab_BossMinion", "sprite": "enemies/scorpion", "hp": 200, "dmg": 8, "atk_ms": 1493, "aspd": 670, "move": 120, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 3, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 85, "tint": "ff9a6a", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"ash_ghoul": {"name": "Ash Ghoul", "src": "BeachNaga", "sprite": "enemies/ghoul", "hp": 280, "dmg": 16, "atk_ms": 1493, "aspd": 670, "move": 140, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 4, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "d8b8a0", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"cinder_gargoyle": {"name": "Cinder Gargoyle", "src": "BeachSerpent", "sprite": "enemies/gargoyle", "hp": 350, "dmg": 18, "atk_ms": 1493, "aspd": 670, "move": 150, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 4, "sp": 10, "abil": ["BeachSerpentSpit"], "phases": [], "ranged": true, "dt": "cold", "scale": 100, "tint": "ffb080", "fly": 16, "lead": 0, "key_ppm": 0}, 
	"hellhound": {"name": "Firehound", "src": "BeachSquid", "sprite": "enemies/hellhound", "hp": 200, "dmg": 15, "atk_ms": 1493, "aspd": 670, "move": 120, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 3, "sp": 10, "abil": ["EnemyBasicAttack", "BeachSquidExplode"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"ashen_brute": {"name": "Ashen Brute", "src": "BeachTurtleBoss", "sprite": "enemies/ogre", "hp": 7500, "dmg": 32, "atk_ms": 2500, "aspd": 400, "move": 80, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 13, "sp": 7, "abil": ["EnemyBasicAttack", "BeachTurtleBossSpit"], "phases": [], "ranged": false, "dt": "physical", "scale": 135, "tint": "ffb89a", "fly": 0, "lead": 1, "key_ppm": 1000000}, 
	"plague_broodmother": {"name": "Plague Broodmother", "src": "BigTreant", "sprite": "bosses/plague_broodmother", "hp": 6000, "dmg": 30, "atk_ms": 1493, "aspd": 670, "move": 100, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 8, "sp": 7, "abil": ["EnemyBasicAttack", "EnemyBigHeal"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "torc_of_embers", "key_ppm": 0}, 
	"zombie": {"name": "Zombie", "src": "Boar", "sprite": "enemies/zombie", "hp": 50, "dmg": 6, "atk_ms": 1493, "aspd": 670, "move": 160, "crit_bp": 500, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 4, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"hollow_warlock": {"name": "Hollow Warlock", "src": "DarkElfMage", "sprite": "enemies/wraith", "hp": 900, "dmg": 20, "atk_ms": 1493, "aspd": 670, "move": 180, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 4000, "hd_dmg": 26, "size": 5, "sp": 10, "abil": ["ElfMageFireBall"], "phases": [], "ranged": true, "dt": "fire", "scale": 135, "tint": "ff9a7a", "fly": 8, "lead": 1, "key_ppm": 1000000}, 
	"death_knight": {"name": "Death Knight", "src": "DefiledKeepAxemaster", "sprite": "enemies/skeleton_warrior", "hp": 300, "dmg": 16, "atk_ms": 1333, "aspd": 750, "move": 160, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 9, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 115, "tint": "a89ad8", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"hollow_king": {"name": "The Hollow King", "src": "DefiledKeepDragon", "sprite": "bosses/skeleton_lord", "hp": 6000, "dmg": 36, "atk_ms": 1333, "aspd": 750, "move": 160, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 6500, "hd_dmg": 38, "size": 26, "sp": 10, "abil": ["EnemyBasicAttack", "DefiledKeepDragonSpew"], "phases": [[50, ["EnemyBasicAttack", "DefiledKeepDragonSpew"]], [0, ["EnemyBasicAttack", "DefiledKeepDragonSpew", "DefiledKeepDragonUndying"]]], "ranged": false, "dt": "physical", "scale": 100, "tint": "b89aff", "fly": 0, "lead": 2, "drop": "executioners_mitts", "key_ppm": 0}, 
	"black_ooze": {"name": "Black Ooze", "src": "DefiledKeepOoze", "sprite": "enemies/slime", "hp": 350, "dmg": 14, "atk_ms": 1333, "aspd": 750, "move": 140, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 115, "tint": "9a7ad8", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"keep_reaper": {"name": "Keep Reaper", "src": "DefiledKeepReaper", "sprite": "enemies/ghoul", "hp": 6400, "dmg": 26, "atk_ms": 1333, "aspd": 750, "move": 150, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 7500, "hd_dmg": 38, "size": 18, "sp": 10, "abil": ["DefiledKeepReaperBasicAttack", "DefiledKeepReaperStorm"], "phases": [], "ranged": false, "dt": "physical", "scale": 160, "tint": "a89ad8", "fly": 0, "lead": 1, "key_ppm": 1000000}, 
	"bone_scarab": {"name": "Bone Scarab", "src": "DefiledKeepScarab", "sprite": "enemies/scorpion", "hp": 250, "dmg": 14, "atk_ms": 800, "aspd": 1250, "move": 185, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 9, "sp": 10, "abil": ["EnemyBasicAttack", "DefiledKeepScarabBurst"], "phases": [], "ranged": false, "dt": "physical", "scale": 110, "tint": "c8b8e8", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"keep_banshee": {"name": "Keep Banshee", "src": "DefiledKeepSuccubus", "sprite": "enemies/wraith", "hp": 250, "dmg": 10, "atk_ms": 667, "aspd": 1500, "move": 170, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 3000, "hd_hp": 0, "hd_dmg": 0, "size": 7, "sp": 10, "abil": ["DefiledKeepSuccubusSpear", "DefiledKeepSuccubusHeal"], "phases": [], "ranged": true, "dt": "arcane", "scale": 100, "tint": "ff8aa8", "fly": 8, "lead": 0, "key_ppm": 0}, 
	"cave_bat": {"name": "Cave Bat", "src": "DesertEagle", "sprite": "enemies/bat", "hp": 300, "dmg": 18, "atk_ms": 800, "aspd": 1250, "move": 200, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 1500, "hd_hp": 0, "hd_dmg": 0, "size": 6, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 30, "lead": 0, "key_ppm": 0}, 
	"stone_harpy": {"name": "Stone Harpy", "src": "DesertHarpy", "sprite": "enemies/gargoyle", "hp": 3200, "dmg": 18, "atk_ms": 1493, "aspd": 670, "move": 200, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["HarpyWindSpell"], "phases": [], "ranged": true, "dt": "arcane", "scale": 150, "tint": "ffffff", "fly": 22, "lead": 1, "key_ppm": 1000000}, 
	"lizard_warrior": {"name": "Lizard Warrior", "src": "DesertKoboldThief", "sprite": "enemies/lizardman", "hp": 150, "dmg": 14, "atk_ms": 800, "aspd": 1250, "move": 150, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 6, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"treant": {"name": "Treant", "src": "DesertKoboldWarrior", "sprite": "enemies/treant", "hp": 300, "dmg": 10, "atk_ms": 800, "aspd": 1250, "move": 130, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 6, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 90, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"fungal_colossus": {"name": "Fungal Colossus", "src": "DesertManticoraBoss", "sprite": "bosses/stone_golem", "hp": 6000, "dmg": 14, "atk_ms": 1493, "aspd": 670, "move": 220, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 18, "sp": 10, "abil": ["ManticoraPoisonSting", "EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "8ad27a", "fly": 0, "lead": 2, "drop": "gauntlets_of_attrition", "key_ppm": 0}, 
	"sporeling": {"name": "Sporeling", "src": "DesertWasp", "sprite": "enemies/spore", "hp": 120, "dmg": 14, "atk_ms": 1493, "aspd": 670, "move": 150, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 3, "sp": 10, "abil": ["WaspPoisonSpit"], "phases": [], "ranged": true, "dt": "poison", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"brood_matron": {"name": "Brood Matron", "src": "ForestSpiderKing", "sprite": "enemies/spider", "hp": 4000, "dmg": 24, "atk_ms": 1493, "aspd": 670, "move": 125, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 2, "sp": 7, "abil": ["SpiderPoisonSpit"], "phases": [], "ranged": true, "dt": "poison", "scale": 190, "tint": "d49cff", "fly": 0, "lead": 1, "key_ppm": 1000000}, 
	"goblin": {"name": "Goblin", "src": "GoblinWarrior", "sprite": "enemies/goblin", "hp": 70, "dmg": 6, "atk_ms": 1493, "aspd": 670, "move": 200, "crit_bp": 0, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 3, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"stone_golem": {"name": "Stone Golem", "src": "Ogre", "sprite": "bosses/stone_golem", "hp": 4000, "dmg": 25, "atk_ms": 1493, "aspd": 670, "move": 100, "crit_bp": 2000, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 9, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "brewers_girdle", "key_ppm": 0}, 
	"skeleton_warrior": {"name": "Skeleton Warrior", "src": "OrcWarrior", "sprite": "enemies/skeleton_warrior", "hp": 130, "dmg": 12, "atk_ms": 1493, "aspd": 670, "move": 180, "crit_bp": 0, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 5, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"venom_spider": {"name": "Venom Spider", "src": "PoisonSpider", "sprite": "enemies/spider", "hp": 100, "dmg": 11, "atk_ms": 1493, "aspd": 670, "move": 125, "crit_bp": 500, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 2, "sp": 7, "abil": ["SpiderPoisonSpit"], "phases": [], "ranged": true, "dt": "poison", "scale": 100, "tint": "9cff8a", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"carrion_ghoul": {"name": "Carrion Ghoul", "src": "Raptor", "sprite": "enemies/ghoul", "hp": 600, "dmg": 18, "atk_ms": 1493, "aspd": 670, "move": 160, "crit_bp": 0, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 4000, "hd_dmg": 24, "size": 10, "sp": 10, "abil": ["EnemyBasicAttack", "RaptorBleedAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 130, "tint": "ffffff", "fly": 0, "lead": 1, "key_ppm": 1000000}, 
	"thunder_titan": {"name": "Thunder Titan", "src": "RedDesertAirWarlord", "sprite": "bosses/thunder_titan", "hp": 6000, "dmg": 30, "atk_ms": 1000, "aspd": 800, "move": 160, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 500, "hd_hp": 0, "hd_dmg": 0, "size": 20, "sp": 10, "abil": ["EnemyBasicAttack", "AirWarlordDamageUp"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "skirmishers_treads", "key_ppm": 0}, 
	"storm_lizard": {"name": "Storm Lizard", "src": "RedDesertCrocodile", "sprite": "enemies/lizardman", "hp": 200, "dmg": 18, "atk_ms": 800, "aspd": 1250, "move": 150, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 1500, "hd_hp": 0, "hd_dmg": 0, "size": 8, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "8ab4ff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"storm_archer": {"name": "Storm Archer", "src": "RedDesertImp", "sprite": "enemies/skel_archer", "hp": 140, "dmg": 10, "atk_ms": 1538, "aspd": 650, "move": 140, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 6, "sp": 10, "abil": ["ImpFireball"], "phases": [], "ranged": true, "dt": "fire", "scale": 100, "tint": "9ac4ff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"spire_gargoyle": {"name": "Spire Gargoyle", "src": "RedDesertRockGolem", "sprite": "enemies/gargoyle", "hp": 280, "dmg": 24, "atk_ms": 1000, "aspd": 1000, "move": 140, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 16, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 115, "tint": "ffffff", "fly": 16, "lead": 0, "key_ppm": 0}, 
	"storm_goblin": {"name": "Storm Goblin", "src": "RedDesertSatyr", "sprite": "enemies/goblin", "hp": 160, "dmg": 12, "atk_ms": 667, "aspd": 1500, "move": 140, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 1500, "hd_hp": 0, "hd_dmg": 0, "size": 7, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "8ab4ff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"thunderhound": {"name": "Thunderhound", "src": "RedDesertSerparmat", "sprite": "enemies/hellhound", "hp": 3000, "dmg": 22, "atk_ms": 800, "aspd": 1250, "move": 200, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 1000, "hd_hp": 0, "hd_dmg": 0, "size": 30, "sp": 10, "abil": ["SeparmatBleedAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 170, "tint": "8ab4ff", "fly": 0, "lead": 1, "key_ppm": 1000000}, 
	"temple_guard": {"name": "Citadel Guard", "src": "RedForestBear", "sprite": "enemies/skeleton_warrior", "hp": 280, "dmg": 14, "atk_ms": 1333, "aspd": 750, "move": 160, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 110, "tint": "ffe08a", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"seraph": {"name": "Fallen Herald", "src": "RedForestDragon", "sprite": "bosses/seraph", "hp": 6500, "dmg": 36, "atk_ms": 1333, "aspd": 750, "move": 160, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 16, "sp": 10, "abil": ["RedForestDragonBasicAttack", "RedForestDragonEarthAbility", "RedForestDragonDashAbility"], "phases": [], "ranged": true, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 10, "lead": 2, "drop": "legwraps_of_the_tide", "key_ppm": 0}, 
	"wraith": {"name": "Wraith", "src": "RedForestFaeDragon", "sprite": "enemies/wraith", "hp": 130, "dmg": 10, "atk_ms": 1000, "aspd": 1000, "move": 140, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 6, "sp": 10, "abil": ["FaeDragonArcaneBall"], "phases": [], "ranged": true, "dt": "arcane", "scale": 100, "tint": "ffffff", "fly": 8, "lead": 0, "key_ppm": 0}, 
	"gilded_treant": {"name": "Gilded Treant", "src": "RedForestGiant", "sprite": "enemies/treant", "hp": 260, "dmg": 16, "atk_ms": 1333, "aspd": 750, "move": 150, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["RedForestGiantBoulderThrow", "EnemyBigHeal"], "phases": [], "ranged": true, "dt": "physical", "scale": 100, "tint": "ffe08a", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"sanctum_warden": {"name": "Citadel Warden", "src": "RedForestHobgoblin", "sprite": "enemies/ogre", "hp": 6000, "dmg": 30, "atk_ms": 1000, "aspd": 1000, "move": 160, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 14, "sp": 10, "abil": ["EnemyBasicAttack", "HobgoblinBloodFrenzy"], "phases": [], "ranged": false, "dt": "physical", "scale": 140, "tint": "ffe08a", "fly": 0, "lead": 1, "xp_hp": 7000, "key_ppm": 1000000}, 
	"sanctum_hound": {"name": "Citadel Hound", "src": "RedForestTiger", "sprite": "enemies/hellhound", "hp": 220, "dmg": 16, "atk_ms": 800, "aspd": 1250, "move": 300, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffe08a", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"skel_archer": {"name": "Skeleton Archer", "src": "SkeletonArcher", "sprite": "enemies/skel_archer", "hp": 90, "dmg": 7, "atk_ms": 1205, "aspd": 830, "move": 150, "crit_bp": 0, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 4, "sp": 10, "abil": ["EnemyShootArrow"], "phases": [], "ranged": true, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"frost_dragon": {"name": "Frost Dragon", "src": "SnowHillFrostDragon", "sprite": "bosses/frost_dragon", "hp": 7000, "dmg": 26, "atk_ms": 1333, "aspd": 750, "move": 160, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 6000, "hd_dmg": 30, "size": 15, "sp": 10, "abil": ["SnowhillFrostDragonMelee", "SnowhillFrostDragonIcebolt"], "phases": [], "ranged": false, "dt": "cold", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "choker_of_the_surge", "key_ppm": 0}, 
	"ice_hound": {"name": "Ice Hound", "src": "SnowHillIceHound", "sprite": "enemies/hellhound", "hp": 5700, "dmg": 20, "atk_ms": 800, "aspd": 1250, "move": 140, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 12, "sp": 10, "abil": ["EnemyBasicAttack", "SnowhillIceHoundLightningAttk", "SnowhillIceHoundCharge"], "phases": [], "ranged": false, "dt": "physical", "scale": 170, "tint": "a8e4ff", "fly": 0, "lead": 1, "key_ppm": 1000000}, 
	"ice_gargoyle": {"name": "Ice Gargoyle", "src": "SnowHillRockElemental", "sprite": "enemies/gargoyle", "hp": 500, "dmg": 20, "atk_ms": 1667, "aspd": 600, "move": 160, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["EnemyBasicAttack", "SnowhillRockElementalLightingAttk"], "phases": [], "ranged": false, "dt": "physical", "scale": 115, "tint": "a8e4ff", "fly": 16, "lead": 0, "key_ppm": 0}, 
	"frost_slime": {"name": "Frost Slime", "src": "SnowHillSlime", "sprite": "enemies/slime", "hp": 160, "dmg": 12, "atk_ms": 1333, "aspd": 750, "move": 120, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "a8e4ff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"frost_wraith": {"name": "Frost Wraith", "src": "SnowHillWhelp", "sprite": "enemies/wraith", "hp": 350, "dmg": 14, "atk_ms": 1000, "aspd": 1000, "move": 160, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["SnowhillWhelpSpit"], "phases": [], "ranged": true, "dt": "cold", "scale": 100, "tint": "a8e4ff", "fly": 8, "lead": 0, "key_ppm": 0}, 
	"frozen_zombie": {"name": "Frozen Zombie", "src": "SnowHillZombieWarrior", "sprite": "enemies/zombie", "hp": 300, "dmg": 15, "atk_ms": 1667, "aspd": 600, "move": 160, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 9, "sp": 10, "abil": ["EnemyBasicAttackFrost"], "phases": [], "ranged": false, "dt": "cold", "scale": 110, "tint": "a8e4ff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"grave_spider": {"name": "Grave Spider", "src": "Spider", "sprite": "enemies/spider", "hp": 15, "dmg": 3, "atk_ms": 1493, "aspd": 670, "move": 160, "crit_bp": 500, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 2, "sp": 7, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 85, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"slime": {"name": "Slime", "src": "Stumplin", "sprite": "enemies/slime", "hp": 120, "dmg": 13, "atk_ms": 1493, "aspd": 670, "move": 125, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 4, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"void_stalker": {"name": "Void Stalker", "src": "VolcanoCinderlash", "sprite": "enemies/lizardman", "hp": 200, "dmg": 18, "atk_ms": 1333, "aspd": 750, "move": 150, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["EnemyBasicAttackLongerRangeFIre"], "phases": [], "ranged": true, "dt": "fire", "scale": 100, "tint": "b08aff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"void_devourer": {"name": "Void Devourer", "src": "VolcanoDemonLord", "sprite": "bosses/void_devourer", "hp": 10000, "dmg": 35, "atk_ms": 1333, "aspd": 750, "move": 160, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 11000, "hd_dmg": 38, "size": 16, "sp": 10, "abil": ["EnemyBasicAttack", "VolcanoDemonLordWingSlam"], "phases": [[70, ["EnemyBasicAttack", "VolcanoDemonLordWingSlam"]], [35, ["EnemyBasicAttack", "VolcanoDemonLordFireLaser"]], [0, ["EnemyBasicAttack", "VolcanoDemonLordWingSlam", "VolcanoDemonLordFlyingLaser"]]], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "band_of_the_drowned", "key_ppm": 0}, 

	"ss_knight": {"name": "Shadow Knight", "src": "ShadowKnight", "sprite": "bosses/ss_knight", "hp": 10000, "dmg": 35, "atk_ms": 1200, "aspd": 800, "move": 180, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 11000, "hd_dmg": 38, "sp": 10, "phases": [], "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "", "key_ppm": 0, "nobest": true, "size": 12, "abil": ["EnemyBasicAttack", "SsCleave", "SsLeap", "SsWarcry"], "ranged": false, "dt": "physical"}, 
	"ss_mage": {"name": "Shadow Mage", "src": "ShadowMage", "sprite": "bosses/ss_mage", "hp": 10000, "dmg": 35, "atk_ms": 1200, "aspd": 800, "move": 180, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 11000, "hd_dmg": 38, "sp": 10, "phases": [], "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "", "key_ppm": 0, "nobest": true, "size": 10, "abil": ["SsBolt", "SsFrozenOrb", "SsMeteor", "SsArcStorm"], "ranged": true, "dt": "fire"}, 
	"ss_assassin": {"name": "Shadow Assassin", "src": "ShadowAssassin", "sprite": "bosses/ss_assassin", "hp": 10000, "dmg": 35, "atk_ms": 1200, "aspd": 800, "move": 180, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 11000, "hd_dmg": 38, "sp": 10, "phases": [], "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "", "key_ppm": 0, "nobest": true, "size": 10, "abil": ["EnemyBasicAttack", "SsShadowStep", "SsVenomFan", "SsEclipse", "SsMirrorDance"], "ranged": false, "dt": "physical"}, 
	"void_herald": {"name": "Void Herald", "src": "VolcanoDragon", "sprite": "enemies/gargoyle", "hp": 6000, "dmg": 30, "atk_ms": 1667, "aspd": 600, "move": 160, "crit_bp": 1500, "critdmg_bp": 20000, "dodge_bp": 0, "hd_hp": 7000, "hd_dmg": 34, "size": 16, "sp": 10, "abil": ["VolcanoDragonFireball", "VolcanoDragonMeteor"], "phases": [], "ranged": true, "dt": "fire", "scale": 170, "tint": "c8a0ff", "fly": 24, "lead": 1, "key_ppm": 1000000}, 
	"void_bat": {"name": "Void Bat", "src": "VolcanoEmberBat", "sprite": "enemies/bat", "hp": 200, "dmg": 15, "atk_ms": 800, "aspd": 1250, "move": 190, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 2000, "hd_hp": 0, "hd_dmg": 0, "size": 8, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 120, "tint": "c8a0ff", "fly": 30, "lead": 0, "key_ppm": 0}, 
	"void_ghoul": {"name": "Void Ghoul", "src": "VolcanoHellguard", "sprite": "enemies/ghoul", "hp": 350, "dmg": 20, "atk_ms": 1333, "aspd": 750, "move": 160, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 10, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "b08aff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"void_brute": {"name": "Void Brute", "src": "VolcanoMagmaGolem", "sprite": "enemies/ogre", "hp": 700, "dmg": 18, "atk_ms": 1667, "aspd": 600, "move": 130, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 16, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "b08aff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"skeleton_lord": {"name": "The Bone Lord", "src": "Werewolf", "sprite": "bosses/skeleton_lord", "hp": 900, "dmg": 21, "atk_ms": 1493, "aspd": 670, "move": 200, "crit_bp": 1500, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 4400, "hd_dmg": 28, "size": 8, "sp": 7, "abil": ["EnemyBasicAttack", "EnemyHowl"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 2, "drop": "trailblazers", "key_ppm": 0}, 
	"giant_rat": {"name": "Giant Rat", "src": "Wolf", "sprite": "enemies/rat", "hp": 30, "dmg": 4, "atk_ms": 1493, "aspd": 670, "move": 160, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 4, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "ffffff", "fly": 0, "lead": 0, "key_ppm": 0}, 
	"crystal_scorpion": {"name": "Crystal Scorpion", "src": "ZombieWolf", "sprite": "enemies/scorpion", "hp": 160, "dmg": 15, "atk_ms": 800, "aspd": 1250, "move": 130, "crit_bp": 1000, "critdmg_bp": 15000, "dodge_bp": 0, "hd_hp": 0, "hd_dmg": 0, "size": 4, "sp": 10, "abil": ["EnemyBasicAttack"], "phases": [], "ranged": false, "dt": "physical", "scale": 100, "tint": "9ad8ff", "fly": 0, "lead": 0, "key_ppm": 0}, 
}

const BOSS_DROP_PPM: = 5000




const EABIL: Dictionary = {
	"AirWarlordDamageUp": {"name": "Enemy Basic Attack", "basic": false, "range": 30, "cd": 8000, "stand": 0, "fx": [["st", "scaleup", 10000]]}, 
	"BeachCrabBossRevive": {"name": "Crab Boss Revive", "basic": false, "range": 60, "cd": 20000, "stand": 800, "fx": [["revive"]]}, 
	"BeachSerpentSpit": {"name": "Beach Serpent Spit", "basic": true, "range": 50, "cd": 1500, "stand": 0, "proj": true, "fx": [["dmg", 1000, "cold", true, 0]]}, 
	"BeachSquidExplode": {"name": "Squid Explode on death", "basic": false, "range": 30, "cd": 1500, "stand": 0, "death": true, "fx": [["dmg", 1200, "cold", true, 0]]}, 
	"BeachTurtleBossSpit": {"name": "Turtle Boss Spit", "basic": false, "range": 60, "cd": 8000, "stand": 800, "fx": [["st", "e_chill", 10000], ["dmg", 1250, "cold", true, 0]]}, 
	"DefiledKeepDragonSpew": {"name": "Caustic Spew", "basic": false, "range": 20, "cd": 12000, "stand": 1000, "fx": [["zone", 300, 5, 1000, 350, "arcane"]]}, 
	"DefiledKeepDragonUndying": {"name": "Everliving Blood", "basic": false, "range": 10, "cd": 10000, "stand": 0, "fx": [["st", "regen", 10000]]}, 
	"DefiledKeepReaperBasicAttack": {"name": "Reaping Strike", "basic": true, "range": 10, "cd": 1500, "stand": 0, "fx": [["dmg", 1000, "physical", true, 0], ["heal", 100, "self"]]}, 
	"DefiledKeepReaperStorm": {"name": "Storm Call", "basic": false, "range": 25, "cd": 12000, "stand": 3000, "chan": [3000, 700], "fx": [["dmg", 800, "lightning", true, 0]]}, 
	"DefiledKeepScarabBurst": {"name": "Carrion Burst", "basic": false, "range": 25, "cd": 1500, "stand": 0, "death": true, "fx": [["st", "e_poison", 10000]]}, 
	"DefiledKeepSuccubusHeal": {"name": "Dark Communion", "basic": false, "range": 120, "cd": 12000, "stand": 1000, "fx": [["heal", 1500, "ally"]]}, 
	"DefiledKeepSuccubusSpear": {"name": "Spear Throw", "basic": true, "range": 70, "cd": 1500, "stand": 0, "proj": true, "fx": [["dmg", 1000, "arcane", true, 0]]}, 
	"DkBossBolt": {"name": "Dark Bolt", "basic": false, "range": 140, "cd": 6000, "stand": 400, "proj": true, "fx": [["dmg", 1000, "arcane", true, 0]]}, 
	"DkBossHurl": {"name": "Hurled Rock", "basic": false, "range": 120, "cd": 5000, "stand": 400, "proj": true, "fx": [["dmg", 900, "physical", true, 0]]}, 
	"DkLunge": {"name": "Lunge", "basic": false, "range": 160, "cd": 9000, "stand": 300, "fx": [["dash"], ["dmg", 600, "physical", true, 0]]}, 
	"DkThrow": {"name": "Throwing Spear", "basic": false, "range": 90, "cd": 7000, "stand": 300, "proj": true, "fx": [["dmg", 550, "physical", true, 0]]}, 
	"ElfMageFireBall": {"name": "Fire Ball", "basic": true, "range": 130, "cd": 1500, "stand": 0, "proj": true, "fx": [["dmg", 1000, "fire", true, 0]]}, 
	"EnemyBasicAttack": {"name": "Enemy Basic Attack", "basic": true, "range": 10, "cd": 1500, "stand": 0, "fx": [["dmg", 1000, "physical", true, 0]]}, 
	"EnemyBasicAttackFrost": {"name": "Enemy Basic Attack Frost", "basic": true, "range": 10, "cd": 1500, "stand": 0, "fx": [["dmg", 1000, "cold", true, 0]]}, 
	"EnemyBasicAttackLongerRangeFIre": {"name": "Enemy Basic Attack", "basic": true, "range": 30, "cd": 1500, "stand": 0, "fx": [["dmg", 1000, "fire", true, 0]]}, 
	"EnemyBigHeal": {"name": "Enemy Heal", "basic": false, "range": 30, "cd": 20000, "stand": 0, "fx": [["heal", 1000, "self"]]}, 
	"EnemyHowl": {"name": "Bloodmoon Howl", "basic": false, "range": 30, "cd": 10000, "stand": 0, "fx": [["st", "howl", 10000]]}, 
	"EnemyShootArrow": {"name": "Shoot Arrow", "basic": true, "range": 100, "cd": 1200, "stand": 0, "proj": true, "fx": [["dmg", 1000, "physical", true, 0]]}, 
	"FaeDragonArcaneBall": {"name": "Arcane Ball", "basic": true, "range": 80, "cd": 1500, "stand": 0, "proj": true, "fx": [["dmg", 1000, "arcane", true, 0]]}, 
	"HarpyWindSpell": {"name": "Fire Ball", "basic": true, "range": 80, "cd": 1500, "stand": 0, "proj": true, "fx": [["st", "e_slow", 10000], ["dmg", 1000, "arcane", true, 0]]}, 
	"HobgoblinBloodFrenzy": {"name": "Blood Frenzy", "basic": false, "range": 10, "cd": 8000, "stand": 0, "fx": [["st", "frenzy", 10000]]}, 
	"ImpFireball": {"name": "Fire Ball", "basic": true, "range": 80, "cd": 1500, "stand": 0, "proj": true, "fx": [["dmg", 1000, "fire", true, 0]]}, 
	"ManticoraPoisonSting": {"name": "Poison Sting", "basic": false, "range": 10, "cd": 5000, "stand": 0, "fx": [["st", "e_poison", 10000], ["dmg", 250, "physical", false, 1]]}, 
	"RaptorBleedAttack": {"name": "Enemy Basic Attack", "basic": false, "range": 10, "cd": 8000, "stand": 1000, "fx": [["dmg", 1000, "physical", true, 0], ["st", "e_bleed", 10000]]}, 
	"RedForestDragonBasicAttack": {"name": "Earth Spike", "basic": true, "range": 90, "cd": 1500, "stand": 500, "proj": true, "fx": [["dmg", 1000, "physical", false, 0]]}, 
	"RedForestDragonDashAbility": {"name": "Dash", "basic": false, "range": 30, "cd": 13000, "stand": 0, "fx": [["dash"]]}, 
	"RedForestDragonEarthAbility": {"name": "Earth Spikes", "basic": false, "range": 60, "cd": 6000, "stand": 500, "fx": [["dmg", 2500, "physical", false, 0], ["st", "e_vuln", 10000]]}, 
	"RedForestGiantBoulderThrow": {"name": "Boulder Throw", "basic": true, "range": 60, "cd": 1500, "stand": 0, "proj": true, "fx": [["dmg", 1000, "physical", true, 0]]}, 
	"SeparmatBleedAttack": {"name": "Enemy Basic Attack", "basic": true, "range": 10, "cd": 1500, "stand": 0, "fx": [["dmg", 1000, "physical", true, 0], ["st", "e_bleed", 3000]]}, 
	"SnowhillFrostDragonIcebolt": {"name": "Snowhill dragon Ice Bolt", "basic": false, "range": 110, "cd": 7000, "stand": 500, "proj": true, "fx": [["st", "e_chill", 10000], ["dmg", 1000, "cold", true, 0]]}, 
	"SnowhillFrostDragonMelee": {"name": "Enemy Basic Attack", "basic": true, "range": 10, "cd": 1500, "stand": 0, "fx": [["dmg", 1000, "cold", true, 0]]}, 
	"SnowhillIceHoundCharge": {"name": "Charge", "basic": false, "range": 60, "cd": 60000, "stand": 0, "fx": [["dmg", 1000, "lightning", true, 0], ["dash"]]}, 
	"SnowhillIceHoundLightningAttk": {"name": "lightning attack", "basic": false, "range": 10, "cd": 12000, "stand": 0, "fx": [["dmg", 2000, "lightning", true, 0], ["st", "e_stun", 10000]]}, 
	"SnowhillRockElementalLightingAttk": {"name": "lightning attack", "basic": false, "range": 10, "cd": 6000, "stand": 0, "fx": [["dmg", 1300, "lightning", true, 0]]}, 
	"SnowhillWhelpSpit": {"name": "snow whelp spit", "basic": true, "range": 40, "cd": 1500, "stand": 0, "fx": [["dmg", 1000, "cold", true, 0]]}, 
	"SpiderPoisonSpit": {"name": "Poison Spit", "basic": true, "range": 60, "cd": 1500, "stand": 0, "proj": true, "fx": [["dmg", 1000, "poison", true, 0]]}, 
	"VolcanoDemonLordFireLaser": {"name": "Searing Ray", "basic": false, "range": 80, "cd": 9000, "stand": 3000, "chan": [3000, 330], "fx": [["dmg", 340, "fire", false, 0], ["st", "e_burn", 10000]]}, 
	"VolcanoDemonLordFlyingLaser": {"name": "Skyfire Ray", "basic": false, "range": 80, "cd": 16000, "stand": 6230, "chan": [3000, 330], "self": "immune", "fx": [["dmg", 240, "fire", false, 0], ["st", "e_burn", 10000]]}, 
	"VolcanoDemonLordWingSlam": {"name": "Wing Slam", "basic": false, "range": 22, "cd": 6000, "stand": 0, "fx": [["dmg", 1600, "physical", false, 0]]}, 
	"VolcanoDragonFireball": {"name": "Molten Spit", "basic": true, "range": 90, "cd": 1000, "stand": 0, "proj": true, "fx": [["dmg", 1000, "fire", true, 0]]}, 
	"VolcanoDragonMeteor": {"name": "Magma Burst", "basic": false, "range": 100, "cd": 8000, "stand": 0, "fx": [["dmg", 1100, "fire", false, 0], ["zone", 200, 5, 1000, 500, "fire"]]}, 
	"WaspPoisonSpit": {"name": "Poison Spit", "basic": true, "range": 80, "cd": 1500, "stand": 0, "proj": true, "fx": [["st", "e_poison", 2000], ["dmg", 150, "poison", true, 0]]}, 

	"SsCleave": {"name": "Shadow Cleave", "basic": false, "range": 22, "cd": 5000, "stand": 400, "fx": [["dmg", 1600, "physical", true, 0], ["st", "e_bleed", 10000]]}, 
	"SsLeap": {"name": "Dread Leap", "basic": false, "range": 120, "cd": 9000, "stand": 500, "fx": [["dash"], ["dmg", 1400, "physical", true, 0], ["st", "e_stun", 3000]]}, 
	"SsWarcry": {"name": "Shadow Warcry", "basic": false, "range": 40, "cd": 14000, "stand": 300, "fx": [["st", "frenzy", 10000]]}, 
	"SsBolt": {"name": "Shadow Bolt", "basic": true, "range": 130, "cd": 1500, "stand": 0, "proj": true, "fx": [["dmg", 1000, "fire", true, 0]]}, 
	"SsFrozenOrb": {"name": "Frozen Orb", "basic": false, "range": 130, "cd": 7000, "stand": 400, "proj": true, "fx": [["dmg", 1300, "cold", true, 0], ["st", "e_chill", 10000]]}, 
	"SsMeteor": {"name": "Shadow Meteor", "basic": false, "range": 130, "cd": 10000, "stand": 600, "fx": [["dmg", 1200, "fire", false, 0], ["zone", 200, 4, 1000, 400, "fire"]]}, 
	"SsArcStorm": {"name": "Arc Storm", "basic": false, "range": 130, "cd": 13000, "stand": 3000, "chan": [3000, 500], "fx": [["dmg", 380, "lightning", false, 0]]}, 
	"SsShadowStep": {"name": "Shadow Step", "basic": false, "range": 140, "cd": 7000, "stand": 300, "fx": [["dash"], ["dmg", 1200, "physical", true, 0], ["st", "e_vuln", 10000]]}, 
	"SsVenomFan": {"name": "Venom Fan", "basic": false, "range": 60, "cd": 6000, "stand": 300, "proj": true, "fx": [["dmg", 700, "poison", true, 0], ["st", "e_poison", 10000]]}, 
	"SsEclipse": {"name": "Formless Eclipse", "basic": false, "range": 200, "cd": 16000, "stand": 2600, "chan": [2600, 2600], "fx": [["dmg", 3200, "arcane", false, 0], ["zone", 300, 4, 1000, 350, "arcane"]]}, 
	"SsMirrorDance": {"name": "Mirror Dance", "basic": false, "range": 30, "cd": 20000, "stand": 4000, "chan": [4000, 400], "self": "immune", "fx": [["dmg", 450, "physical", true, 0]]}, 
}


const ESTATUS: Dictionary = {
	"e_chill": {"src": "Chill", "name": "Chill", "on": "hero", "ms": 4000, "max": 1, "move_mult_bp": -3500, "aspd_mult_bp": -2500, "icon": "S_Ice01"}, 
	"e_slow": {"src": "EnemySlow", "name": "Slowed", "on": "hero", "ms": 4000, "max": 1, "move_bp": -3000, "icon": "S_Wind02"}, 
	"e_stun": {"src": "Stunned", "name": "Stunned", "on": "hero", "ms": 2000, "max": 1, "stun": true, "icon": "S_Physic01"}, 
	"e_vuln": {"src": "Vulnerable", "name": "Vulnerable", "on": "hero", "ms": 3000, "max": 1, "vuln": true, "icon": "S_Shadow14"}, 
	"e_poison": {"src": "EnemyPoison", "name": "Poisoned", "on": "hero", "ms": 6000, "max": 100, "dot": [500, 2000, "poison", true], "icon": "S_Poison01"}, 
	"e_bleed": {"src": "EnemyBleeding", "name": "Bleeding", "on": "hero", "ms": 4000, "max": 1, "dot": [100, 1000, "physical", false], "icon": "S_Sword07"}, 
	"e_burn": {"src": "Burn", "name": "Burn", "on": "hero", "ms": 3000, "max": 1, "dot": [300, 500, "fire", false], "icon": "S_Fire03"}, 
	"howl": {"src": "SlaveWerewolfHowl", "name": "Bloodmoon Howl", "on": "self", "ms": 5000, "max": 1, "aspd": 300}, 
	"frenzy": {"src": "EnemyHobgoblinFrenzy", "name": "Blood Frenzy", "on": "self", "ms": 12000, "max": 5, "crit_bp": 1500}, 
	"scaleup": {"src": "EnemyAirWarlordScaleUp", "name": "Swelling Fury", "on": "self", "ms": 30000, "max": 5, "dmg_pct": 20}, 
	"regen": {"src": "EnemyDefiledWyrmRegen", "name": "Everliving Blood", "on": "self", "ms": 12000, "max": 1, "regen_bp": 100}, 
	"immune": {"src": "EnemyImmune", "name": "Untouchable", "on": "self", "ms": 6600, "max": 1, "immune": true}, 
	"ss_aegis": {"src": "SsAegis", "name": "Aegis of Forms", "on": "self", "ms": 1000, "max": 1}, 
}



const WAVE_INITIAL_MS: = 3000
const WAVE_BETWEEN_MS: = 4000
const WAVE_RANDOM_MS: = 500
const SPAWN_DM: = 200
const COLUMN_DM: = 10
const LANES: = 5
const HERO_HP: = 100
const HERO_HP_PER_LEVEL: = 16
const HERO_PRIMARY: = 10
const HERO_CRIT_BP: = 500
const HERO_CRITDMG_BP: = 15000
const HERO_DODGE_BP: = 500
const HERO_MANA: = 100
const HERO_MOVE_DM: = 30
const HERO_SIZE_DM: = 3
const GLOBAL_COOLDOWN_MS: = 750
const REVIVE_MS: = 8000
const DEATH_DELAY_MS: = 1500


const POTIONS: Array = [
	[1, 0, 25, 3000, 3000, 5000, "Minor Health Potion"], 
	[5, 100, 75, 3000, 3000, 5000, "Health Potion"], 
	[15, 500, 150, 3500, 3000, 5000, "Greater Health Potion"], 
	[25, 3000, 300, 3500, 3000, 5000, "Superior Health Potion"], 
	[35, 25000, 600, 4000, 3000, 5000, "Supreme Health Potion"], 
	[45, 80000, 1000, 4000, 3000, 5000, "Primal Health Potion"], 
	[55, 150000, 1500, 4500, 3000, 5000, "Mythic Health Potion"], 
	[65, 300000, 2000, 4500, 3000, 5000, "Eternal Health Potion"], 
]


const SALVAGE: Array = [
	[["iron", 1, 20]], 
	[["iron", 2, 50]], 
	[["iron", 1, 50], ["gold_ore", 2, 25]], 
	[["gold_ore", 10, 50], ["essence", 5, 25]], 
	[["gold_ore", 25, 500], ["essence", 10, 150]], 
]
