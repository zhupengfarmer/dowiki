class_name Sfx
extends Node






const VOICES: = 18
const MIN_GAP: = 0.07

const BURST_N: = 6
const BURST_S: = 0.12


const SOUNDS: = {
	"swing": [3, -15.0, true], "arrow": [2, -18.0, true], "bolt": [2, -19.0, true], 
	"crit": [3, -15.0, true], "hurt": [2, -15.0, true], "die": [2, -14.0, true], 
	"step_leather": [4, -23.0, true, 0.16], 
	"hero_die": [1, -8.0, true], "boss": [1, -8.0, true], 
	"ab_phys": [1, -15.0, true], "ab_fire": [1, -11.0, true], "ab_magic": [1, -15.0, true], "ab_buff": [1, -13.0, true], 
	"potion": [1, -12.0, true], "knell_toll": [1, -13.0, true], "block": [1, -16.0, true], 
	"click": [1, -10.0, false], "open": [1, -8.0, false], "close": [1, -12.0, false], "chest": [1, -9.0, false], 
	"equip": [1, -9.0, false], "unequip": [1, -10.0, false], "take": [1, -8.0, false], 
	"sell": [1, -9.0, false], "sell_all": [1, -9.0, false], 
	"loot": [1, -14.0, false], "loot_rare": [1, -9.0, false], "legend": [1, -5.0, false], 
	"upgrade_ok": [1, -8.0, false], "upgrade_fail": [1, -8.0, false], "learn": [1, -8.0, false], "error": [1, -12.0, false], 
	"levelup": [1, -6.0, false], "clear": [1, -9.0, false], "unlock": [1, -6.0, false], "first": [1, -7.0, false], 
	"teleport": [1, -9.0, false], "dash": [1, -13.0, true], 
	"uber_roar": [1, -6.0, false], 



	"imp_physical": [3, -21.0, true], "imp_fire": [3, -21.0, true], "imp_cold": [3, -21.0, true], "imp_lightning": [3, -22.0, true], 
	"imp_poison": [3, -21.0, true], "imp_arcane": [3, -22.0, true], "imp_bleed": [3, -21.0, true], 
	"hcrit": [3, -15.0, true], 
	"hurt_plate": [3, -15.0, true], "hurt_leather": [3, -15.0, true], "hurt_cloth": [3, -15.0, true], 
	"e_melee": [3, -17.0, true], "e_shot": [2, -18.0, true], "e_cast": [2, -16.0, true], "e_bigcast": [1, -9.0, true], 
	"edie_small": [3, -15.0, true], "edie_big": [2, -11.0, true], "edie_boss": [1, -7.0, true], 
	"dodge": [2, -15.0, true], "guard": [2, -14.0, true], 

	"fall": [2, -15.0, true], "fall_big": [1, -10.0, true], 
}
const IMPACT_TYPES: = {"physical": true, "fire": true, "cold": true, "lightning": true, "poison": true, "arcane": true, "bleed": true}


const MOB_VOICE: = {
	"grave_spider": "critter", "venom_spider": "critter", "crystal_scorpion": "critter", "ash_scorpion": "critter", 
	"brood_matron": "critter", "plague_broodmother": "critter", "bone_scarab": "critter", "ash_scorpling": "critter", 
	"cave_bat": "bat", "void_bat": "bat", 
	"giant_rat": "rat", 
	"hellhound": "hound", "thunderhound": "hound", "sanctum_hound": "hound", "ice_hound": "hound", "void_stalker": "hound", 
	"lizard_warrior": "reptile", "storm_lizard": "reptile", 
	"zombie": "ghoul", "carrion_ghoul": "ghoul", "ash_ghoul": "ghoul", "frozen_zombie": "ghoul", "void_ghoul": "ghoul", 
	"skeleton_lord": "skeleton", "skel_archer": "skeleton", "skeleton_warrior": "skeleton", "storm_archer": "skeleton", 
	"temple_guard": "skeleton", "death_knight": "skeleton", 
	"hollow_warlock": "lich", "hollow_king": "lich", 
	"wraith": "spirit", "frost_wraith": "spirit", "keep_banshee": "spirit", "keep_reaper": "spirit", 
	"goblin": "goblin", "storm_goblin": "goblin", 
	"ashen_brute": "brute", "void_brute": "brute", "sanctum_warden": "brute", 
	"stone_golem": "stone", "cinder_gargoyle": "stone", "spire_gargoyle": "stone", "ice_gargoyle": "stone", 
	"stone_harpy": "stone", "thunder_titan": "stone", "lava_colossus": "stone", 
	"treant": "plant", "gilded_treant": "plant", "sporeling": "plant", "fungal_colossus": "plant", 
	"slime": "slime", "frost_slime": "slime", "black_ooze": "slime", 
	"seraph": "demon", "void_herald": "demon", "void_devourer": "demon", 
	"frost_dragon": "dragon", 
}

const MATERIAL: = {"critter": "chitin", "bat": "flesh", "rat": "flesh", "hound": "flesh", "reptile": "flesh", "ghoul": "flesh", 
	"skeleton": "bone", "lich": "bone", "spirit": "spirit", "goblin": "flesh", "brute": "flesh", "stone": "stone", "plant": "wood", 
	"slime": "slime", "demon": "flesh", "dragon": "flesh"}
const MOB_MATERIAL: = {"death_knight": "armor", "temple_guard": "armor", "sanctum_warden": "armor", "skeleton_lord": "armor"}

const SIZE_PITCH: = [1.0, 0.87, 0.76]
const SIZE_ATK_CHANCE: = [0.45, 0.75, 1.0]
const SIZE_HURT_CHANCE: = [0.25, 0.4, 0.55]

const ARMOR: = {"knight": "plate", "ranger": "leather", "assassin": "leather", "mage": "cloth", "monk": "cloth", "elementalist": "cloth", "doomcaller": "cloth"}

static var inst: Sfx

var volume: = 0.5
var combat: = true
var ui_volume: = 1.0
var drum_volume: = 0.6
var music_menu: = true
var music_game: = true
var music_mode: = "menu"


const MUSIC: = {
	"menu": {"files": ["res://assets/sfx/music_menu.ogg"], "db": -27.0, "gap": 0.0}, 
	"game": {"files": ["res://assets/sfx/music_game.ogg"], "db": -22.0, "gap": 0.0}, 
}
var _drum: AudioStreamPlayer
var _music_streams: = {}
var _track: = 0
var _gap_left: = -1.0
const MUSIC_FADE: = 6.0
var _fade_t: = -1.0
var _target_db: = -80.0
var played: = {}
var asked: = {}
var _players: Array = []
var _next: = 0
var _last: = {}
var _streams: = {}
var _defs: = {}
var _burst: Array = []


func _init() -> void :
	inst = self


func _ready() -> void :
	for i in VOICES:
		var p: = AudioStreamPlayer.new()
		add_child(p)
		_players.append(p)

	_drum = AudioStreamPlayer.new()
	for m: String in MUSIC:
		var cfg: Dictionary = MUSIC[m]
		var list: Array = []
		var one: bool = cfg["files"].size() == 1 and float(cfg["gap"]) <= 0.0
		for path: String in cfg["files"]:
			if ResourceLoader.exists(path):
				var st = load(path)
				st.loop = one
				list.append(st)
		_music_streams[m] = list
	_drum.finished.connect( func() -> void :
		_gap_left = float(MUSIC[music_mode]["gap"]))
	add_child(_drum)
	update_drums()
	_defs = SOUNDS.duplicate()
	for aid: String in KitData.ABILITIES:
		var kind: String = str(Defs.ABILITIES[aid].get("kind", ""))

		_defs["ab_" + aid] = [3, -15.0, true] if kind == "basic" else [1, -12.0 if kind == "strong" else -11.0, true]


	for wid: String in KitData.CLASS_ABILITIES.get("doomcaller", []):
		var wk: String = str(Defs.ABILITIES[wid].get("kind", ""))
		_defs["ab_" + wid] = [3, -15.0, true] if wk == "basic" else [1, -12.0 if wk == "strong" else -11.0, true]
	for wa: String in ["ember", "scales", "blood", "torment", "dread", "fervor"]:
		_defs["ab_wb_" + wa] = [1, -12.0, true]
	for m: String in MATERIAL.values() + MOB_MATERIAL.values():
		_defs["mat_" + m] = [3, -17.0, true]
	for sound: String in _defs:
		var n: int = _defs[sound][0]
		var list: Array = []
		for i in n:
			var path: = "res://assets/sfx/%s.ogg" % (sound if n == 1 else "%s_%d" % [sound, i + 1])
			if ResourceLoader.exists(path):
				list.append(load(path))
			else:
				push_warning("Sfx: Klang fehlt: " + path)
		_streams[sound] = list



func update_drums() -> void :
	if _drum == null:
		return
	var on: bool = music_menu if music_mode == "menu" else music_game
	var v: float = volume * drum_volume
	var list: Array = _music_streams.get(music_mode, [])
	if not on or v <= 0.0 or list.is_empty():
		_gap_left = -1.0
		if _drum.playing:
			_drum.stop()
		return
	_target_db = float(MUSIC[music_mode]["db"]) + linear_to_db(v) + 6.0
	_drum.volume_db = _faded_db()
	if not list.has(_drum.stream):
		_drum.stop()
		_track = 0
		_drum.stream = list[0]
		_gap_left = -1.0
	if not _drum.playing and _gap_left < 0.0:
		_fade_t = 0.0
		_drum.volume_db = _faded_db()
		_drum.play()



func _faded_db() -> float:
	if _fade_t < 0.0:
		return _target_db
	var k: float = smoothstep(0.0, 1.0, clampf(_fade_t / MUSIC_FADE, 0.0, 1.0))
	return linear_to_db(maxf(db_to_linear(_target_db) * k, 1e-05))



func _process(delta: float) -> void :
	if _drum != null and _fade_t >= 0.0 and _drum.playing:
		_fade_t += delta
		_drum.volume_db = _faded_db()
		if _fade_t >= MUSIC_FADE:
			_fade_t = -1.0
	if _gap_left < 0.0 or _drum == null:
		return
	_gap_left -= delta
	if _gap_left > 0.0:
		return
	_gap_left = -1.0
	var list: Array = _music_streams.get(music_mode, [])
	if list.is_empty():
		return
	_track = (_track + 1) % list.size()
	_drum.stream = list[_track]
	update_drums()



func set_music_mode(m: String) -> void :
	if m == music_mode:
		return
	music_mode = m
	_gap_left = -1.0
	update_drums()


func _exit_tree() -> void :
	if inst == self:
		inst = null



static func play(sound: String, pitch_spread: float = 0.05, pitch: float = 1.0) -> void :
	if inst != null:
		inst._play(sound, pitch_spread, pitch)





const ATTACK_ONLY: Array[String] = ["rat"]


static func mob(_mob_id: String, _size: int, _what: String) -> void :
	pass



static func material(mob_id: String) -> String:
	return str(MOB_MATERIAL.get(mob_id, MATERIAL.get(str(MOB_VOICE.get(mob_id, "brute")), "flesh")))


func _play(sound: String, pitch_spread: float, base_pitch: float = 1.0) -> void :
	if not _defs.has(sound):
		push_warning("Sfx: unbekannter Klang " + sound)
		return
	var def: Array = _defs[sound]
	if volume <= 0.0 or (bool(def[2]) and not combat) or ( not bool(def[2]) and ui_volume <= 0.0):
		return
	asked[sound] = int(asked.get(sound, 0)) + 1
	var now: float = Time.get_ticks_msec() / 1000.0
	if now - float(_last.get(sound, -1.0)) < (float(def[3]) if def.size() > 3 else MIN_GAP):
		return
	if bool(def[2]):
		while not _burst.is_empty() and now - float(_burst[0]) > BURST_S:
			_burst.pop_front()
		if _burst.size() >= BURST_N:
			return
		_burst.append(now)
	_last[sound] = now
	played[sound] = int(played.get(sound, 0)) + 1
	var list: Array = _streams.get(sound, [])
	if list.is_empty():
		return
	var p: AudioStreamPlayer = _players[_next]
	_next = (_next + 1) % VOICES
	p.stream = list[randi() % list.size()]
	p.volume_db = float(def[1]) + linear_to_db(volume) + 6.0 + (0.0 if bool(def[2]) else linear_to_db(ui_volume))
	p.pitch_scale = base_pitch * (1.0 + randf_range( - pitch_spread, pitch_spread))
	p.play()
