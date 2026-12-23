class_name World
extends Control



const GROUND_Y: = 196.0
const HD_HERO_SCALE: = 1.0



const SPREAD: = 0.85
const SPREAD_MIN: = 28.0
const SPREAD_MAX: = 64.0
const HERO_BODY: = 24.0
const MELEE_DM: = 10.0
const MELEE_SQUEEZE: = 0.45
const MOVE_HOLD_MS: = 300

var sim: Sim
var hero: Actor
var enemies: Array = []
var hero_x: = 330.0
var ppd: = 5.0
var scroll: = 0.0
var _zone_id: = ""
var _bg: Node2D
var _layers: Array = []
var _actors: Node2D
var _fx: Node2D
var _under: Node2D
var _texts: Control
var _hero_cls: = ""
var _hero_key: = ""
var shake_on: = true
var names_on: = false
var _shake: = 0.0
var _danger: Control
var _danger_t: = 0.0
var _danger_a: = 0.0
var _tag: Label
var _mouse_in: = false
var _scroll_v: = 0.0
var _pan_tw: Tween
var _pan_until: = 0
var _stage_sig: = ""
var _hfx_shown: Dictionary = {}
var _zone_tint: = Color.WHITE
var _cor: Control
var _cor_a: = 0.0
var _cor_t: = 0.0

var _amb: Control
var _fog_rect: ColorRect
var _fog_mat: ShaderMaterial
var _air: UiFx.Motes
var _air_front: UiFx.Motes
var _amb_t: = 0.0


var _light: Control
var _fore: Control
var _rim: = Color(1, 1, 1, 0)
var _fog: = Color(0.1, 0.08, 0.16)
var _amb_shown: = true
var _fliers: Array = []
var _flier_next: = 6.0
var _bolt_t: = -1.0
var _bolt_next: = 9.0
var _bolt_x: = 0.0
var _amb_rng: = RandomNumberGenerator.new()


const TP_SWAP: = 0.55
const TP_HOLD: = 1.7
const TP_END: = 3.6
const TP_COL: = Color("a8e1ff")
var teleport_on: = true
var _tp_t: = -1.0
var _tp_to: = ""
var _tp_swapped: = false
var _tp_layer: Control
var _tp_sparks: Array = []


const UB_HOLD: = 3.3
const UB_END: = 4.8
const UB_ROAR: = 1.25
const UB_TP_COL: = Color("ff6a96")
const UB_COL2: = Color("ff3a6a")
var _tp_uber: = false
var _roar_t: = -1.0
var _maw_t: = 0.0


func _ready() -> void :
	clip_contents = true
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_bg = Node2D.new()
	add_child(_bg)

	_amb = Control.new()
	_amb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_amb.draw.connect(_draw_ambience)
	add_child(_amb)

	_fog_rect = ColorRect.new()
	_fog_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fog_rect.color = Color.WHITE
	_fog_mat = ShaderMaterial.new()
	_fog_mat.shader = load("res://game/fog.gdshader")
	_fog_rect.material = _fog_mat
	add_child(_fog_rect)
	_air = UiFx.Motes.new()
	add_child(_air)
	_amb_rng.seed = 4711

	_cor = Control.new()
	_cor.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_cor.visible = false
	_cor.draw.connect(_draw_corruption)
	add_child(_cor)

	_light = Control.new()
	_light.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_light.draw.connect(_draw_light)
	var add_mat: = CanvasItemMaterial.new()
	add_mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	_light.material = add_mat
	add_child(_light)
	Fx.on_light = _skill_light

	_under = Node2D.new()
	add_child(_under)
	_actors = Node2D.new()
	add_child(_actors)


	_air_front = UiFx.Motes.new()
	_air_front.z_index = 7
	add_child(_air_front)


	_fore = Control.new()
	_fore.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fore.z_index = 7
	_fore.draw.connect(_draw_fore)
	add_child(_fore)
	_fx = Node2D.new()
	_fx.z_index = 8
	add_child(_fx)

	_danger = Control.new()
	_danger.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_danger.draw.connect(_draw_danger)
	_danger.z_index = 9
	add_child(_danger)
	_tp_layer = Control.new()
	_tp_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_tp_layer.z_index = 9
	_tp_layer.visible = false
	_tp_layer.draw.connect(_draw_teleport)
	add_child(_tp_layer)
	_texts = Control.new()
	_texts.z_index = 10
	_texts.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_texts)

	_tag = UITheme.label("", 14, UITheme.TEXT)
	_tag.add_theme_font_override("font", UITheme.font_bold)
	_tag.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	UITheme.outline(_tag, 5)
	_tag.z_index = 11
	_tag.visible = false
	add_child(_tag)
	var win: = get_window()
	if win != null:
		win.mouse_entered.connect( func() -> void : _mouse_in = true)
		win.mouse_exited.connect( func() -> void : _mouse_in = false)


func bind(s: Sim) -> void :
	sim = s
	for c in _actors.get_children():
		c.queue_free()
	for key: String in _auras:
		if _auras[key] != null and is_instance_valid(_auras[key]):
			_auras[key].queue_free()
	_auras = {}
	_zone_px = {}
	_twin = null
	_golem = null
	_pet = null
	_pet_id = ""
	enemies = []
	hero = null
	_hero_cls = ""
	_zone_id = ""
	_tp_t = -1.0
	_tp_uber = false
	_roar_t = -1.0
	_tp_layer.visible = false
	refresh_layout()


func refresh_layout() -> void :
	hero_x = clampf(size.x * 0.24, Hud.LEFT_W + 56.0, 400.0)
	ppd = clampf((size.x - hero_x + 10.0) / float(Defs.SPAWN_DIST), 3.2, 9.0)
	_zone_id = ""
	if sim != null:
		_ensure_hero()
		_ensure_zone()
		_rebuild_enemies()



func resync() -> void :
	if sim == null:
		return
	_ensure_hero()
	if hero != null and hero.dying != (str(sim.st["phase"]) == "dead"):
		if hero.dying:
			hero.revive()
		else:
			hero.die(false)
	_rebuild_enemies()
	for a: Variant in enemies:
		if a != null:
			a.modulate.a = 1.0







func travel(by_map: bool) -> void :
	if sim == null:
		return
	_ensure_hero()
	if by_map and _zone_id != "" and teleport_on and is_visible_in_tree():
		_zone_id = "~"
	_ensure_zone()
	_rebuild_enemies()


func _ensure_zone() -> void :

	var id: String = ("shift" if str(sim.uber_def().get("kind", "")) == "shift" else "uber") if sim.is_uber() else str(Defs.ZONES[int(sim.st["zone"]) - 1]["id"])

	var sig: = "%d/%d/%d" % [int(sim.st["zone"]), int(sim.st["depth"]), sim.difficulty()]
	if sig != _stage_sig:
		if _stage_sig != "":
			_rebuild_enemies()
		_stage_sig = sig
	if id == _zone_id:
		return

	if _zone_id != "" and teleport_on and is_visible_in_tree():
		if _tp_t < 0.0 or _tp_swapped:
			_tp_t = 0.0
			_tp_swapped = false
			_tp_sparks = []
			_tp_layer.visible = true
			Sfx.play("teleport", 0.0)
		_tp_to = id
		_tp_uber = id in ["uber", "shift"]
		if not _tp_uber:
			_roar_t = -1.0
		return
	_zone_id = id
	_build_zone(id)

	if is_inside_tree():
		get_tree().create_timer(3.0).timeout.connect( func() -> void : if is_inside_tree(): Art.release_unused(get_tree().root))


func _build_zone(id: String) -> void :
	for c in _bg.get_children():
		c.queue_free()
	_layers = []
	var art: Dictionary = Art.ZONE_ART[id]
	var th: Dictionary = Art.THEMES[art["theme"]]
	_zone_tint = art["tint"]
	var life0: Dictionary = ZONE_LIFE.get(id, {})
	var mist0: Color = life0.get("mist", Color(0.5, 0.5, 0.6, 0.0))
	_fog = (th["under"] as Color).lerp(Color(mist0.r, mist0.g, mist0.b), 0.32)
	_rim = Color(Color(mist0.r, mist0.g, mist0.b).lightened(0.35), ZONE_RIM.get(id, 0.3))
	for c in _actors.get_children():
		if c is Actor:
			(c as Actor).set_rim(_rim)
	_bg.modulate = _zone_tint * Color.WHITE.lerp(CORRUPT_BG, _cor_a)
	var fill: = ColorRect.new()
	fill.color = th["under"]
	fill.size = size
	fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_bg.add_child(fill)
	for ld: Dictionary in th["layers"]:
		var t: = Art.tex("bg/" + str(ld["tex"]))
		var sc: float = float(ld.get("scale", 1.0))
		var sp: = Sprite2D.new()
		sp.texture = t
		sp.centered = false
		sp.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		sp.material = _layer_mat(float(ld["par"]), id)
		sp.scale = Vector2(sc, sc)
		var y: float = GROUND_Y + float(ld["bottom"]) - t.get_height() * sc
		if ld.has("once"):
			var fw: float = t.get_width() / float(ld.get("frames", 1))
			if ld.has("frames"):

				sp.region_enabled = true
				sp.region_rect = Rect2(0, 0, fw, t.get_height())
			sp.position = Vector2(size.x * float(ld["once"]) - fw * sc * 0.5, y)
			var lay: = {"sp": sp, "par": float(ld["par"]), "once": sp.position.x}
			if ld.has("frames"):
				lay.merge({"fw": fw, "frames": int(ld["frames"]), "fps": float(ld.get("fps", 8.0)), "sc": sc, "core_y": float(ld.get("core_y", t.get_height() * 0.5))})
			_layers.append(lay)
		else:
			sp.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
			sp.region_enabled = true
			sp.region_rect = Rect2(0, 0, size.x / sc + 2, t.get_height())
			sp.position = Vector2(0, y)
			var tl: = {"sp": sp, "par": float(ld["par"]), "sc": sc}
			if ld.has("lights"):
				tl.merge({"lights": ld["lights"], "tw": float(t.get_width()), "y0": y, "flame": bool(ld.get("flame", false))})
			_layers.append(tl)
		_bg.add_child(sp)
	var under: = ColorRect.new()
	under.color = th["under"]
	under.position = Vector2(0, GROUND_Y + 20)
	under.size = Vector2(size.x, size.y - GROUND_Y - 20)
	_bg.add_child(under)
	var g: = Sprite2D.new()
	g.texture = Art.tex("bg/" + str(th["ground"]))
	g.centered = false
	g.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	g.material = Art.pixel()
	g.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	g.region_enabled = true
	g.region_rect = Rect2(0, 0, size.x + 2, 32)
	g.position = Vector2(0, GROUND_Y - 8)
	_bg.add_child(g)
	_layers.append({"sp": g, "par": 1.0, "sc": 1.0})

	var shade: = ColorRect.new()
	shade.color = Color(0, 0, 0, 0.18)
	shade.size = size
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_bg.add_child(shade)
	_apply_scroll()
	_setup_air(id)


func _apply_scroll() -> void :
	for l: Dictionary in _layers:
		var sp: Sprite2D = l["sp"]
		if l.has("once"):
			sp.position.x = float(l["once"]) - fmod(scroll * float(l["par"]), size.x)
		else:


			var r: = sp.region_rect
			var tx: float = scroll * float(l["par"]) / float(l["sc"])
			r.position.x = floorf(tx)
			sp.region_rect = r
			sp.position.x = - (tx - floorf(tx)) * float(l["sc"])




func _ensure_hero() -> void :
	var cls: String = sim.st["hero"]["cls"]
	var key: String = Profile.sprite_key(cls, Profile.skin_of(sim.st))
	if hero != null and cls == _hero_cls and key == _hero_key:
		hero.position = Vector2(hero_x, GROUND_Y)
		hero.target_x = hero_x
		return
	if hero != null:
		hero.queue_free()
	if _wyrm != null and is_instance_valid(_wyrm):
		_wyrm.queue_free()
	_wyrm = null
	_hero_cls = cls
	_hero_key = key
	hero = Actor.new()
	_actors.add_child(hero)

	hero.setup(key, false, Art.ACTOR_SCALE * (HD_HERO_SCALE if ResourceLoader.exists("res://assets/" + key + "/hd/idle.png") else 1.0))
	hero.weapon_attack_only = true
	hero.step_sound = "step_leather"
	hero.set_weapon(sim.st["hero"]["equip"].get("weapon"))
	hero.set_rim(_rim)
	hero.pace = false
	hero.position = Vector2(hero_x, GROUND_Y)
	hero.target_x = hero_x
	hero.z_index = LANE_Z_HERO
	if str(sim.st["phase"]) == "dead":
		hero.die(false)

	var aura_key: String = Profile.skin_aura(cls, Profile.skin_of(sim.st))
	if aura_key != "":
		var sa: = SkinAura.new()
		hero.add_child(sa)
		sa.setup(hero, aura_key)

	var fx_key: String = Profile.skin_fx(cls, Profile.skin_of(sim.st))
	_hero_fire = fx_key == "dragon"
	_hero_ice = fx_key == "frost"
	_hero_leaf = fx_key == "thorn"
	_hero_void = fx_key == "fox"
	if fx_key == "tiger":
		_hero_fire = true
	if fx_key != "":
		var se: = SkinExtras.new()
		hero.add_child(se)
		var fc: Array = SkinExtras.FX_COL.get(fx_key, [Color.WHITE, Color.WHITE])
		se.setup(hero, fx_key, fc[0], fc[1])

	if cls == "doomcaller":
		_wyrm = WyrmAura.new()
		_wyrm.setup(hero, _under, _fx, func() -> Sim: return sim, func(d: float) -> float: return _dist_x(d) - hero_x)



const LANE_Z_HERO: = 5
var _wyrm: WyrmAura = null
var _hero_fire: = false
var _hero_ice: = false
var _hero_void: = false
var _hero_leaf: = false

var comp_follow: = ""
var _comp: CompFollower


func set_companion(cid: String) -> void :
	comp_follow = cid if CompData.exists(cid) else ""
	_sync_comp()


func _sync_comp() -> void :
	var want: String = comp_follow if sim != null and CompData.owned(sim.st.get("shop"), comp_follow) else ""
	if want == "" or hero == null:
		if _comp != null and is_instance_valid(_comp):
			_comp.queue_free()
		_comp = null
		return
	if _comp != null and is_instance_valid(_comp) and _comp.id == want and _comp.hero == hero:
		return
	if _comp != null and is_instance_valid(_comp):
		_comp.queue_free()
	_comp = CompFollower.new()
	_comp.z_index = LANE_Z_HERO + 1
	_actors.add_child(_comp)
	_comp.setup(hero, want)





func _enemy_pos(i: int) -> Vector2:
	var e: Dictionary = sim.st["enemies"][i]
	var a: Actor = enemies[i]
	var gap: float = maxf(0.0, float(e["dist"]) - float(Defs.HERO_SIZE_DM + int(e.get("size", 4))))
	var px: float = (minf(gap, MELEE_DM) * MELEE_SQUEEZE + maxf(0.0, gap - MELEE_DM)) * ppd
	return Vector2(hero_x + HERO_BODY + minf(a.half_width, 70.0) * 0.7 + px, GROUND_Y)





func _enemy_places() -> Dictionary:
	var list: Array = sim.st["enemies"]
	var order: Array = []
	for i in mini(list.size(), enemies.size()):
		var a: Variant = enemies[i]
		if a == null or not is_instance_valid(a) or a.dying or int(list[i]["hp"]) <= 0:
			continue

		order.append([_enemy_pos(i).x, absi(int(list[i].get("lane", 2)) - 2), i])
	order.sort_custom( func(p: Array, q: Array) -> bool:
		if absf(float(p[0]) - float(q[0])) > 0.5:
			return float(p[0]) < float(q[0])
		if int(p[1]) != int(q[1]):
			return int(p[1]) < int(q[1])
		return int(p[2]) < int(q[2]))
	var out: = {}
	var prev_x: = - INF
	var prev_hw: = 0.0
	for k in order.size():
		var i: int = order[k][2]
		var hw: float = minf(enemies[i].half_width, 70.0)
		var x: float = order[k][0]
		if k > 0:
			x = maxf(x, prev_x + clampf((prev_hw + hw) * SPREAD, SPREAD_MIN, SPREAD_MAX))
		out[i] = [x, k]
		prev_x = x
		prev_hw = hw
	return out



const DIFF_TINT: Array[Color] = [Color(1, 1, 1), Color(0.86, 0.8, 1.22), Color(1.28, 0.78, 0.7)]
const ENDLESS_TINT: = Color(1.12, 0.6, 0.82)
const UBER_TINT: = Color(0.9, 0.62, 1.2)
const ABYSS_TINT: = Color(0.62, 0.95, 1.15)
const BOSS_COL: = Color("e0509a")
const MINI_COL: = Color("ff9a3d")

const CORRUPT_BG: = Color(0.74, 0.34, 0.4)
const CORRUPT_MOB: = Color(1.5, 0.56, 0.58)
const CORRUPT_COL: = Color("f0445c")






func _rebuild_enemies(enter: bool = false) -> void :
	for a: Variant in enemies:
		if a != null and is_instance_valid(a) and not a.dying:
			a.queue_free()
	enemies = []
	var list: Array = sim.st["enemies"]
	for i in list.size():
		enemies.append(null)
		var e: Dictionary = list[i]
		if int(e["hp"]) > 0 and Defs.MOBS.has(str(e["t"])) and not e.get("dorm", false):
			_make_actor(i, not enter)

	var places: Dictionary = _enemy_places()
	for i: int in places:
		enemies[i].position.x = float(places[i][0])
		enemies[i].target_x = float(places[i][0])
		enemies[i].z_index = 4 - mini(int(places[i][1]), 8)



func _make_actor(i: int, fade: bool) -> Actor:
	var e: Dictionary = sim.st["enemies"][i]
	var d: Dictionary = Defs.MOBS[str(e["t"])]
	var a: = Actor.new()
	_actors.add_child(a)
	a.setup(Art.actor_key(e), true, Art.mob_scale(e), float(d["fly"]))
	a.set_rim(_rim)

	a.set_meta("mob", str(e["t"]))
	a.set_meta("sz", 2 if e["boss"] else (1 if e["elite"] or e.get("mini", false) else 0))
	a.sprite.self_modulate = Art.mob_tint(str(e["t"])) * (Color(1.25, 1.05, 0.7) if e["elite"] else Color.WHITE) * DIFF_TINT[sim.difficulty()]
	if sim.is_endless():

		var uen: bool = EndlessData.is_uber(int(sim.st.get("endless", 0)))
		var aby: bool = EndlessData.is_abyss(int(sim.st.get("endless", 0)))
		a.sprite.self_modulate = Art.mob_tint(str(e["t"])) * (Color(1.25, 1.05, 0.7) if e["elite"] else Color.WHITE) * (ABYSS_TINT if aby else (UBER_TINT if uen else ENDLESS_TINT))
		a.set_endless(UITheme.endless_col(int(sim.st.get("endless", 0))))
		if int(sim.st.get("endless", 0)) >= EndlessData.CURSE_FROM:

			a.sprite.self_modulate = a.sprite.self_modulate * (Color(0.75, 1.15, 1.3) if aby else (Color(1.0, 0.7, 1.3) if uen else Color(1.3, 0.62, 0.55)))
			a.set_ult_glow(uen)
	if e.get("cor", false):

		a.sprite.self_modulate = Art.mob_tint(str(e["t"])) * CORRUPT_MOB * (Color(0.92, 0.8, 0.95) if e.get("cb", false) else Color.WHITE)
		if e.get("cb", false) and not e["boss"] and not e.get("mini", false):
			a.sprite.scale *= 1.18
			a.height *= 1.18
			a.half_width *= 1.18
	if e.has("tr") and Defs.TRAITS.has(str(e["tr"])):

		var tcol: = Color(str(Defs.TRAITS[str(e["tr"])]["col"]))
		a.sprite.self_modulate = a.sprite.self_modulate * Color.WHITE.lerp(tcol, 0.3) * 1.12
		a.set_trait(str(e["tr"]), tcol)
		a.add_hp_bar(clampf(a.half_width * 1.7, 44.0, 84.0), tcol)

		if str(e["tr"]) == "warded":
			a.set_trait_state(int(e["hp"]) * 100 > int(e["mhp"]) * int(Defs.TRAITS["warded"]["ward_at"]), true)
		elif str(e["tr"]) == "enraged":
			a.set_trait_state(int(e["hp"]) * 100 < int(e["mhp"]) * int(Defs.TRAITS["enraged"]["rage_at"]), true)
	elif e["boss"]:
		if e.get("sshd", false):

			a.sprite.self_modulate = Color(0.36, 0.26, 0.58)
			a.set_endless(Color("a870ff"))
		elif e.has("ub") and Defs.MOBS[str(e["t"])].has("nobest"):
			_ss_attach_aura(a, str(e["t"]))
	elif e.get("cb", false) and not e.get("mini", false):
		a.add_hp_bar(clampf(a.half_width * 1.8, 54.0, 96.0), CORRUPT_COL)
	elif e.get("mini", false) or e["elite"]:
		a.add_hp_bar(clampf(a.half_width * 1.6, 40.0, 80.0), MINI_COL if e.get("mini", false) else UITheme.ELITE)
	else:
		a.add_hp_bar(clampf(a.half_width * 1.6, 26.0, 60.0), UITheme.RED)
		a.bar_when_hurt = true
		a.set_hp(float(e["hp"]) / float(e["mhp"]))
	if int(e.get("sl", 0)) > 0:
		a.set_shield(int(e["sl"]), float(e.get("sv", 0)) / float(EndlessData.SH_LAYER))
	enemies[i] = a
	var p: = _enemy_pos(i)
	a.position = p
	a.target_x = p.x
	a.target_y = p.y
	a.z_index = 4
	a.speed = ppd * Defs.TICKS_PER_SEC * float(e.get("mvp", 100)) / 100.0
	a.set_meta("d", int(e["dist"]))
	if fade or p.x - a.half_width < size.x:
		a.modulate.a = 0.0
		a.create_tween().tween_property(a, "modulate:a", 1.0, 0.3)
	return a



func sync() -> void :
	_ensure_zone()
	if hero != null and is_instance_valid(hero):
		hero.set_weapon(sim.st["hero"]["equip"].get("weapon"))
	var phase: String = sim.st["phase"]
	var list: Array = sim.st["enemies"]
	var now: int = Time.get_ticks_msec()
	if phase == "fight":
		_weapon_warn(now)
	var places: Dictionary = _enemy_places()
	for i in mini(list.size(), enemies.size()):
		var a: Variant = enemies[i]
		if a == null or not is_instance_valid(a) or a.dying:
			continue
		var e: Dictionary = list[i]
		if places.has(i):
			if now >= int(a.get_meta("hold_until", 0)):
				a.target_x = float(places[i][0])
			a.z_index = 4 - mini(int(places[i][1]), 8)
		a.target_y = GROUND_Y
		a.position.y = GROUND_Y

		var was: int = int(a.get_meta("d", int(e["dist"])))
		a.set_meta("d", int(e["dist"]))
		if was - int(e["dist"]) - sim.hero_step > 0 and now >= _pan_until:
			a.set_meta("mt", now)
		elif was > int(e["dist"]) and _tp_t >= 0.0 and not _hero_runs():
			a.set_meta("mt", now)
		a.set_hp(float(e["hp"]) / float(e["mhp"]))
		if int(e.get("sm", 0)) > 0:
			a.set_shield(int(e.get("sl", 0)), float(e.get("sv", 0)) / float(EndlessData.SH_LAYER))
		var marks: Array = e["fx"].keys() if e.has("fx") else []
		var stacks: = {}
		for sid: String in marks:
			stacks[sid] = int(e["fx"][sid][1])
		if not e["bf"].is_empty():
			marks = marks + e["bf"].keys()
			for sid: String in e["bf"]:
				stacks[sid] = - maxi(1, int(e["bf"][sid][1]))
		a.set_status(marks, stacks)
		if a.trait_id == "warded":
			a.set_trait_state(int(e["hp"]) * 100 > int(e["mhp"]) * int(Defs.TRAITS["warded"]["ward_at"]))
		elif a.trait_id == "enraged":
			a.set_trait_state(int(e["hp"]) * 100 < int(e["mhp"]) * int(Defs.TRAITS["enraged"]["rage_at"]))
		a.play_move(now - int(a.get_meta("mt", -100000)) < MOVE_HOLD_MS)
	if hero != null and not hero.dying:
		var run: bool = _hero_runs()
		hero.play_move(run)
		hero.sprite.speed_scale = clampf(float(sim.hero_speed()) / float(Defs.HERO_MOVE_DM * 10), 0.5, 2.0) if run else 1.0
		hero.set_status(sim.st["hfx"].keys())
	_sync_auras()
	_sync_pet()
	_sync_allies()



func _hero_runs() -> bool:
	if _tp_t >= 0.0 and _tp_t < (UB_HOLD if _tp_uber else TP_HOLD):
		return false
	var phase: String = sim.st["phase"]
	return phase == "travel" or (phase == "fight" and bool(sim.st.get("hrun", false)))




func enemy_at(p: Vector2) -> int:
	var best: = -1
	var best_d: = INF
	if sim == null:
		return best
	var list: Array = sim.st["enemies"]
	for i in mini(list.size(), enemies.size()):
		var a: Variant = enemies[i]
		if a == null or not is_instance_valid(a) or a.dying or int(list[i]["hp"]) <= 0:
			continue
		var hw: float = maxf(a.half_width, 16.0)
		var top: float = a.position.y - a.height - a.fly - 12.0
		if p.x < a.position.x - hw or p.x > a.position.x + hw or p.y < top or p.y > a.position.y + 4.0:
			continue
		var d: float = absf(p.x - a.position.x)
		if d < best_d:
			best_d = d
			best = i
	return best



func enemy_tag(i: int) -> String:
	var e: Dictionary = sim.st["enemies"][i]
	var name: String = L.enemy(e)
	if e.get("cb", false):
		name = L.t("mob_corrupted", [name])
	elif e.has("tr"):
		name = "%s %s" % [L.t("trait_" + str(e["tr"])), name]
	elif e["elite"]:
		name = L.t("mob_elite", [name])
	return L.t("mob_tag", [name, int(e["lvl"])])


func _update_tag(p: Vector2, inside: bool) -> void :
	var i: int = enemy_at(p) if inside else -1
	_tag.visible = i >= 0
	if i < 0:
		return
	var e: Dictionary = sim.st["enemies"][i]
	var a: Actor = enemies[i]
	_tag.text = enemy_tag(i)
	if e.has("tr") and Defs.TRAITS.has(str(e["tr"])) and not e.get("cb", false):
		_tag.text += "\n" + L.t("trait_%s_tip" % str(e["tr"]))
	var tag_col: Color = CORRUPT_COL if e.get("cb", false) else (BOSS_COL if e["boss"] else (MINI_COL if e.get("mini", false) else (UITheme.ELITE if e["elite"] else UITheme.TEXT)))
	if e.has("tr") and not e.get("cb", false) and Defs.TRAITS.has(str(e["tr"])):
		tag_col = Color(str(Defs.TRAITS[str(e["tr"])]["col"])).lightened(0.15)
	_tag.add_theme_color_override("font_color", tag_col)
	_tag.reset_size()
	_tag.position = Vector2(clampf(a.position.x - _tag.size.x * 0.5, 2.0, size.x - _tag.size.x - 2.0), 
		maxf(0.0, a.position.y - a.height - a.fly - 14.0 - _tag.size.y))


var _rec_n: = 0
var _rec_dir: = OS.get_environment("PEU_REC") if OS.is_debug_build() else ""


var _sb_snd: = 0.0


func _process(delta: float) -> void :
	_sb_snd = maxf(0.0, _sb_snd - delta)
	if _ss_aegis != null and is_instance_valid(_ss_aegis) and sim != null:
		var en0: Array = sim.st["enemies"]
		if not en0.is_empty() and int(en0[0].get("sshm", 0)) > 0:
			_ss_aegis.frac = float(int(en0[0].get("ssh", 0))) / float(int(en0[0]["sshm"]))
	if _rec_dir != "":

		_rec_n += 1
		if _rec_n > 60 and _rec_n % 2 == 0:
			get_viewport().get_texture().get_image().save_png("%s/f%05d.png" % [_rec_dir, _rec_n])
	if sim == null:
		return
	_update_tag(get_local_mouse_position(), _mouse_in)
	if comp_follow != "" or _comp != null:
		_sync_comp()
	_tick_teleport(delta)
	_tick_frames(delta)
	_tick_roar(delta)


	var want_v: float = float(sim.hero_speed()) / 100.0 * Defs.TICKS_PER_SEC * ppd if _hero_runs() else 0.0
	_scroll_v = move_toward(_scroll_v, want_v, delta * 900.0)
	if _scroll_v > 0.5:
		scroll += _scroll_v * delta
		_apply_scroll()

	var off: = Vector2.ZERO
	if _shake > 0.1:

		_shake_t += delta
		var sx: = sin(_shake_t * 61.0) * 0.6 + sin(_shake_t * 97.0 + 1.3) * 0.4
		var sy: = sin(_shake_t * 73.0 + 2.1) * 0.6 + sin(_shake_t * 113.0 + 0.4) * 0.4
		off = Vector2(sx, sy) * _shake
		_shake *= exp( - delta * 14.0)
	else:
		_shake = 0.0
	_actors.position = off
	_fx.position = off
	_under.position = off
	_move_twin()
	_bg.position = (off * (0.9 if _roar_t >= 0.0 else 0.5)).round()
	_tick_ambience(delta)
	_tick_pools(delta)

	var want_c: float = 1.0 if sim.corrupted() else 0.0
	if _cor_a != want_c or _cor_a > 0.0:
		_cor_a = move_toward(_cor_a, want_c, delta * 1.4)
		_cor_t += delta
		_bg.modulate = _zone_tint * Color.WHITE.lerp(CORRUPT_BG, _cor_a)
		_cor.visible = _cor_a > 0.005
		_cor.size = size
		_cor.queue_redraw()

	var frac: float = float(sim.st["hero"]["hp"]) / maxf(1.0, float(sim.hs["max_hp"]))
	var want: float = clampf((LOW_HP - frac) / LOW_HP, 0.0, 1.0) if str(sim.st["phase"]) == "fight" else 0.0
	_danger_a = move_toward(_danger_a, want, delta * 3.0)
	if _danger_a > 0.01 or _danger.visible:
		_danger_t += delta
		_danger.visible = _danger_a > 0.01
		_danger.size = size
		_danger.queue_redraw()






const ZONE_LIFE: = {
	"cemetery": {"mist": Color(0.62, 0.72, 1.0, 0.15), "fly": "bat", "moon": Color(1.0, 0.25, 0.7)}, 
	"town": {"mist": Color(0.9, 0.7, 0.5, 0.08), "fly": "crow"}, 
	"grotto": {"mist": Color(0.44, 0.85, 1.0, 0.14), "fly": ""}, 
	"caves": {"mist": Color(0.78, 0.56, 1.0, 0.14), "fly": "bat"}, 
	"ashfields": {"mist": Color(1.0, 0.48, 0.22, 0.14), "fly": "crow", "moon": Color(1.0, 0.2, 0.3)}, 
	"stormspire": {"mist": Color(0.54, 0.66, 0.9, 0.11), "fly": "", "bolt": true}, 
	"sanctum": {"mist": Color(1.0, 0.88, 0.54, 0.1), "fly": "dove", "rays": true}, 
	"frostreach": {"mist": Color(0.85, 0.93, 1.0, 0.17), "fly": "", "moon": Color(0.6, 0.75, 1.0)}, 
	"keep": {"mist": Color(0.66, 0.76, 0.62, 0.11), "fly": "bat"}, 
	"void": {"mist": Color(0.72, 0.56, 1.0, 0.16), "fly": "", "stars": true}, 

	"uber": {"mist": Color(0.95, 0.22, 0.42, 0.13), "fly": "", "bolt": true, "bolt_col": Color(1.0, 0.36, 0.52), "maw": true}, 
	"shift": {"mist": Color(0.55, 0.3, 0.95, 0.12), "fly": "", "bolt": true, "bolt_col": Color(0.72, 0.5, 1.0), "shift": true}, 
}



const ZONE_RIM: = {"cemetery": 0.34, "town": 0.26, "grotto": 0.32, "caves": 0.34, "ashfields": 0.36, "stormspire": 0.3, 
	"sanctum": 0.34, "frostreach": 0.36, "keep": 0.26, "void": 0.38, "uber": 0.4, "shift": 0.42}

const ZONE_WAVER: = {"ashfields": 0.6, "uber": 0.5, "shift": 0.35}



func _layer_mat(par: float, zone: String) -> ShaderMaterial:
	var m: = ShaderMaterial.new()
	m.shader = _bg_shader()
	var depth: float = clampf(1.0 - par / 0.45, 0.0, 1.0)
	m.set_shader_parameter("haze", 0.06 + 0.22 * depth)
	m.set_shader_parameter("fog_col", _fog)
	m.set_shader_parameter("sat", 0.92 - 0.12 * depth)
	m.set_shader_parameter("dim", 0.9 if depth < 0.5 else 0.97)
	m.set_shader_parameter("waver", float(ZONE_WAVER.get(zone, 0.0)) * depth)
	return m


static var _bg_sh: Shader
static func _bg_shader() -> Shader:
	if _bg_sh == null:
		_bg_sh = load("res://game/bg_layer.gdshader")
	return _bg_sh



func _setup_air(id: String) -> void :
	var air: Array = UiFx.zone_air(id)
	var per_k: float = float(air[2]) * size.x / 1000.0 * 1.4
	_air.kind = str(air[0])
	_air.col = air[1]
	_air.col2 = air[4]
	_air.count = maxi(4, int(per_k))
	_air.strength = float(air[3])
	_air.position = Vector2.ZERO
	_air.size = Vector2(size.x, GROUND_Y + 14.0)
	_air.seed_n = 5
	_air.big = 1.7
	_air.restart()
	_air_front.kind = str(air[0])
	_air_front.col = air[1]
	_air_front.col2 = air[4]
	_air_front.count = maxi(2, int(per_k * 0.3))
	_air_front.strength = float(air[3]) * 0.75
	_air_front.speed = 1.35
	_air_front.position = Vector2.ZERO
	_air_front.size = Vector2(size.x, size.y)
	_air_front.seed_n = 23
	_air_front.big = 2.3
	_air_front.restart()
	_amb.size = size
	_fog_rect.position = Vector2.ZERO
	_fog_rect.size = Vector2(size.x, size.y)
	var life0: Dictionary = ZONE_LIFE.get(id, {})
	var mist0: Color = life0.get("mist", Color(0, 0, 0, 0))
	_fog_mat.set_shader_parameter("fog_col", mist0)
	_fog_mat.set_shader_parameter("ground", (GROUND_Y + 10.0) / maxf(1.0, size.y))
	_fog_mat.set_shader_parameter("band", 70.0 / maxf(1.0, size.y))
	_fog_mat.set_shader_parameter("px_w", size.x)
	var rc: Color = life0.get("moon", life0.get("ray_col", Color(1.0, 0.86, 0.66)))
	_fog_mat.set_shader_parameter("ray_col", Color(rc.r, rc.g, rc.b).lerp(Color.WHITE, 0.35))
	_fog_mat.set_shader_parameter("rays", 0.05 if life0.has("moon") or life0.get("rays", false) else 0.025)
	_fliers = []
	_flier_next = 4.0
	_bolt_t = -1.0
	_bolt_next = 7.0


func _tick_ambience(delta: float) -> void :
	if not UiFx.on:
		if _amb_shown:
			_amb_shown = false
			_amb.queue_redraw()
		return
	_amb_shown = true
	_amb_t += delta

	_fog_mat.set_shader_parameter("scroll", scroll)
	_fog_rect.visible = UiFx.on and _cor_a < 0.99
	_air.wind = - _scroll_v * 0.3
	_air_front.wind = - _scroll_v * 0.55
	var life: Dictionary = ZONE_LIFE.get(_zone_id, {})

	var fly: String = str(life.get("fly", ""))
	if fly != "":
		_flier_next -= delta
		if _flier_next <= 0.0 and _fliers.size() < 3:
			_flier_next = _amb_rng.randf_range(5.0, 13.0)
			var from_left: bool = _amb_rng.randf() < 0.35
			var n: int = 1 if _amb_rng.randf() < 0.6 else (2 if fly != "crow" else 3)
			for i in n:
				var v: float = _amb_rng.randf_range(46.0, 78.0) * (1.0 if from_left else -1.0)
				_fliers.append([(-20.0 - i * 26.0) if from_left else (size.x + 20.0 + i * 26.0), _amb_rng.randf_range(22.0, 96.0), v, _amb_rng.randf() * TAU, _amb_rng.randf_range(0.75, 1.25)])
	for i in range(_fliers.size() - 1, -1, -1):
		var f: Array = _fliers[i]
		f[0] += (f[2] - _scroll_v * 0.12) * delta
		f[3] += delta
		if f[0] < -60.0 or f[0] > size.x + 60.0:
			_fliers.remove_at(i)

	if life.get("bolt", false) and shake_on:
		if _bolt_t >= 0.0:
			_bolt_t += delta
			if _bolt_t > 0.7:
				_bolt_t = -1.0
		else:
			_bolt_next -= delta
			if _bolt_next <= 0.0:
				_bolt_next = _amb_rng.randf_range(6.0, 15.0)
				_bolt_t = 0.0
				_bolt_x = _amb_rng.randf_range(size.x * 0.2, size.x * 0.95)
	_amb.queue_redraw()
	_light.size = size
	_light.queue_redraw()
	_fore.size = size
	_fore.queue_redraw()



func _draw_ambience() -> void :
	if not UiFx.on or _zone_id == "":
		return
	var life: Dictionary = ZONE_LIFE.get(_zone_id, {})
	var t: = _amb_t

	if life.has("moon"):
		for l: Dictionary in _layers:
			if l.has("once"):
				var msp: Sprite2D = l["sp"]
				var mc: = Vector2(msp.position.x + msp.texture.get_width() * 0.5, msp.position.y + 62.0)
				var mcol: Color = life["moon"]
				UiFx.glow_at(_amb, mc, 118.0 + 6.0 * sin(t * 0.7), Color(mcol.r, mcol.g, mcol.b, (0.2 + 0.06 * sin(t * 0.7)) * (1.0 - _cor_a)))

	if life.get("stars", false):
		for k in 46:
			var sx: = fposmod(k * 131.7 - scroll * 0.02, size.x)
			var sy: = 8.0 + fposmod(k * 57.3, 110.0)
			var tw: = 0.5 + 0.5 * sin(t * (1.1 + 0.13 * (k % 7)) + k)
			var sc: = Color(0.86, 0.78, 1.0, 0.55 * tw) if k % 4 != 0 else Color(1.0, 0.7, 0.95, 0.6 * tw)
			var px: = 1.0 if k % 5 != 0 else 2.0
			_amb.draw_rect(Rect2(roundf(sx), roundf(sy), px, px), sc)

	if false and life.get("rays", false):
		for k in 5:
			var rx: = fposmod(k * 310.0 + 120.0 - scroll * 0.05, size.x + 300.0) - 150.0
			var wv: = 46.0 + 18.0 * (k % 3)
			var ra: = (0.05 + 0.035 * sin(t * 0.5 + k * 1.9)) * (1.0 - _cor_a)
			var c1: = Color(1.0, 0.92, 0.66, ra)
			var c0: = Color(1.0, 0.92, 0.66, 0.0)
			UITheme.polyc(_amb, PackedVector2Array([Vector2(rx, 0), Vector2(rx + wv, 0), Vector2(rx + wv - 110.0, GROUND_Y + 6.0), Vector2(rx - 110.0 - wv * 0.6, GROUND_Y + 6.0)]), 
				PackedColorArray([c1, c1, c0, c0]))

	if _bolt_t >= 0.0:
		var bf: float = clampf(_bolt_t / 0.7, 0.0, 1.0)
		var ba: float = (1.0 - bf) * (0.6 + 0.4 * sin(_bolt_t * 46.0)) * (1.0 if _bolt_t < 0.5 else 0.5)
		var bc: Color = life.get("bolt_col", Color(0.72, 0.82, 1.0))
		var sky1: = Color(bc, 0.16 * ba)
		var sky0: = Color(bc, 0.0)
		UITheme.polyc(_amb, PackedVector2Array([Vector2(0, 0), Vector2(size.x, 0), Vector2(size.x, GROUND_Y), Vector2(0, GROUND_Y)]), PackedColorArray([sky1, sky1, sky0, sky0]))
		if _bolt_t < 0.22:
			var pts: = PackedVector2Array()
			var bx: = _bolt_x
			for k in 7:
				pts.append(Vector2(bx + sin(k * 12.9898 + _bolt_x) * 13.0, k * 17.0))
			_amb.draw_polyline(pts, Color(bc.lightened(0.45), 0.75 * (1.0 - _bolt_t / 0.22)), 1.5, true)
	if life.get("maw", false):
		_draw_maw(t)
	if life.get("shift", false):
		_draw_shift(t)



	var fly: String = str(life.get("fly", ""))
	for f: Array in _fliers:
		var p: = Vector2(f[0], f[1] + sin(f[3] * 1.7) * 5.0)
		var sc2: float = f[4]
		var dir: float = signf(f[2])
		var flap: float = sin(f[3] * (13.0 if fly == "bat" else 8.5))

		var body: = _fog.lerp(Color(0.02, 0.015, 0.03), 0.75) if fly != "dove" else Color(0.96, 0.94, 0.86)
		body.a = 0.8 if fly != "dove" else 0.75
		var span: float = (8.0 if fly == "bat" else 10.0) * sc2
		var lift: float = flap * 5.0 * sc2
		for side: float in [-1.0, 1.0]:
			var pts: = PackedVector2Array()
			var n_seg: = 7
			for k in n_seg + 1:
				var u: float = float(k) / n_seg
				var bend: float = sin(u * PI * 0.9) * (1.8 * sc2) - u * u * lift
				pts.append(p + Vector2(side * span * u, bend - 0.5 * sc2))
			for k in range(n_seg, -1, -1):
				var u2: float = float(k) / n_seg
				var thick: float = (1.0 - u2) * (2.4 if fly == "bat" else 1.6) * sc2
				if fly == "bat":
					thick += absf(sin(u2 * PI * 3.0)) * 1.1 * sc2 * (1.0 - u2)
				var bend2: float = sin(u2 * PI * 0.9) * (1.8 * sc2) - u2 * u2 * lift
				pts.append(p + Vector2(side * span * u2, bend2 - 0.5 * sc2 + thick))
			UITheme.poly(_amb, pts, body)
		_amb.draw_set_transform(p + Vector2(dir * 0.8 * sc2, 0.6 * sc2), 0.0, Vector2(1.6, 1.0))
		_amb.draw_circle(Vector2.ZERO, 1.4 * sc2, body, true, -1.0, true)
		_amb.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		_amb.draw_circle(p + Vector2(dir * 3.0 * sc2, 0.0), 1.0 * sc2, body, true, -1.0, true)



const FORE: = {
	"cemetery": {"kinds": ["grass", "grass", "grass", "stone", "grass", "stone"], "col": Color(0.03, 0.02, 0.05)}, 
	"town": {"kinds": ["grass", "post", "grass", "stone", "grass", "rail"], "col": Color(0.04, 0.025, 0.03)}, 
	"grotto": {"kinds": ["spike", "grass", "crystal", "stone", "spike", "grass"], "col": Color(0.01, 0.035, 0.05)}, 
	"caves": {"kinds": ["shroom", "grass", "shroom", "stone", "grass", "grass"], "col": Color(0.035, 0.015, 0.06)}, 
	"uber": {"kinds": ["spike", "spike", "stone", "crystal", "spike", "stone"], "col": Color(0.03, 0.0, 0.02)}, 
	"shift": {"kinds": ["crystal", "stone", "crystal", "spike", "stone", "crystal"], "col": Color(0.02, 0.005, 0.04)}, 
}
const FORE_SPAN: = 2400.0
const FORE_PAR: = 1.35


static func _h(k: int, salt: int) -> float:
	return fposmod(sin(float(k) * 12.9898 + float(salt) * 78.233) * 43758.5453, 1.0)


func _draw_fore() -> void :
	if not UiFx.on or not Art.ZONE_ART.has(_zone_id):
		return
	var theme: String = str(Art.ZONE_ART[_zone_id]["theme"])
	var look: Dictionary = FORE.get(theme, FORE["cemetery"])
	var base: Color = look["col"]
	var col: Color = base.lerp(_fog, 0.18) * Color(_zone_tint.r, _zone_tint.g, _zone_tint.b).lerp(Color.WHITE, 0.6)
	col.a = 1.0
	var bottom: float = size.y

	var hem_top: = GROUND_Y + 20.0
	UITheme.polyc(_fore, PackedVector2Array([Vector2(0, hem_top), Vector2(size.x, hem_top), Vector2(size.x, bottom), Vector2(0, bottom)]), 
		PackedColorArray([Color(col, 0.0), Color(col, 0.0), Color(col, 0.85), Color(col, 0.85)]))


	var vw: float = minf(160.0, size.x * 0.12)
	var vc: = Color(0, 0, 0, 0.32)
	var vn: = Color(0, 0, 0, 0.0)
	UITheme.polyc(_fore, PackedVector2Array([Vector2(0, 0), Vector2(vw, 0), Vector2(vw, size.y), Vector2(0, size.y)]), PackedColorArray([vc, vn, vn, vc]))
	UITheme.polyc(_fore, PackedVector2Array([Vector2(size.x - vw, 0), Vector2(size.x, 0), Vector2(size.x, size.y), Vector2(size.x - vw, size.y)]), PackedColorArray([vn, vc, vc, vn]))
	var top_c: = Color(0, 0, 0, 0.22)
	UITheme.polyc(_fore, PackedVector2Array([Vector2(0, 0), Vector2(size.x, 0), Vector2(size.x, 40.0), Vector2(0, 40.0)]), PackedColorArray([top_c, top_c, vn, vn]))




func _draw_light() -> void :
	if not UiFx.on or hero == null or _zone_id == "":
		return
	_draw_pools()
	var t: = _amb_t
	var hp: = hero.position + Vector2(0, - hero.height * 0.45)
	var flick: float = 0.92 + 0.05 * sin(t * 7.3) + 0.03 * sin(t * 13.1)
	var warm: = Color(1.0, 0.72, 0.42)
	UiFx.glow_at(_light, hp, 120.0 * flick, Color(warm, 0.085))
	UiFx.glow_at(_light, hp, 54.0, Color(warm, 0.06 * flick))

	_light.draw_set_transform(Vector2(hero.position.x, GROUND_Y + 2.0), 0.0, Vector2(1.0, 0.22))
	UiFx.glow_at(_light, Vector2.ZERO, 110.0, Color(warm, 0.11 * flick))
	_light.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	for c in _actors.get_children():
		var a: = c as Actor
		if a == null or a == hero or a.dying or int(a.get_meta("sz", 0)) < 2:
			continue
		UiFx.glow_at(_light, a.position + Vector2(0, - a.height * 0.5), maxf(90.0, a.height * 1.1), Color(_rim.r, _rim.g, _rim.b, 0.07 + 0.02 * sin(t * 2.0)))



var _pools: Array = []
const POOL_MAX: = 10


func _skill_light(at: Vector2, col: Color, sz: float) -> void :
	if not UiFx.on or _pools.size() >= POOL_MAX:
		return
	var p: Vector2 = at - global_position
	if p.y < GROUND_Y - 170.0 or p.x < -60.0 or p.x > size.x + 60.0:
		return
	var r: float = clampf(sz * 0.9, 40.0, 190.0)
	var life: float = clampf(0.18 + sz / 420.0, 0.22, 0.6)
	var c: = col.lerp(Color.WHITE, 0.15)
	_pools.append([p.x, c, r, life, life])
	var strength: float = clampf(sz / 160.0, 0.18, 0.55)
	for ch in _actors.get_children():
		var a: = ch as Actor
		if a == null or a.dying:
			continue
		var d: float = absf(a.position.x - p.x)
		if d < r * 1.4:
			a.light_up(c, strength * (1.0 - d / (r * 1.4)), signf(p.x - a.position.x))


func _tick_pools(delta: float) -> void :
	if _pools.is_empty():
		return
	var keep: Array = []
	for pl: Array in _pools:
		pl[3] = float(pl[3]) - delta
		if float(pl[3]) > 0.0:
			keep.append(pl)
	_pools = keep
	_light.queue_redraw()


func _draw_pools() -> void :
	for pl: Array in _pools:
		var k: float = float(pl[3]) / float(pl[4])
		var a: float = k * k
		var c: Color = pl[1]
		_light.draw_set_transform(Vector2(float(pl[0]), GROUND_Y + 2.0), 0.0, Vector2(1.0, 0.24))
		UiFx.glow_at(_light, Vector2.ZERO, float(pl[2]), Color(c, 0.34 * a))
		UiFx.glow_at(_light, Vector2.ZERO, float(pl[2]) * 0.45, Color(c.lerp(Color.WHITE, 0.4), 0.3 * a))
		_light.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		UiFx.glow_at(_light, Vector2(float(pl[0]), GROUND_Y - float(pl[2]) * 0.35), float(pl[2]) * 0.9, Color(c, 0.07 * a))


const LOW_HP: = 0.3


func _draw_danger() -> void :
	var a: float = _danger_a * (0.3 + 0.16 * sin(_danger_t * 6.0))
	var col: = Color(0.85, 0.08, 0.06, a)
	var clear: = Color(0.85, 0.08, 0.06, 0.0)
	var h: = 26.0
	var w: = 90.0
	UITheme.polyc(_danger, PackedVector2Array([Vector2(0, 0), Vector2(size.x, 0), Vector2(size.x, h), Vector2(0, h)]), PackedColorArray([col, col, clear, clear]))
	UITheme.polyc(_danger, PackedVector2Array([Vector2(0, size.y - h), Vector2(size.x, size.y - h), Vector2(size.x, size.y), Vector2(0, size.y)]), PackedColorArray([clear, clear, col, col]))
	UITheme.polyc(_danger, PackedVector2Array([Vector2(0, 0), Vector2(w, 0), Vector2(w, size.y), Vector2(0, size.y)]), PackedColorArray([col, clear, clear, col]))
	UITheme.polyc(_danger, PackedVector2Array([Vector2(size.x - w, 0), Vector2(size.x, 0), Vector2(size.x, size.y), Vector2(size.x - w, size.y)]), PackedColorArray([clear, col, col, clear]))




func _draw_corruption() -> void :
	var a: = _cor_a
	var top: = Color(0.5, 0.02, 0.1, 0.5 * a)
	var none: = Color(0.5, 0.02, 0.1, 0.0)
	UITheme.polyc(_cor, PackedVector2Array([Vector2(0, 0), Vector2(size.x, 0), Vector2(size.x, 96), Vector2(0, 96)]), PackedColorArray([top, top, none, none]))

	for k in 9:
		var w: = 150.0 + 46.0 * (k % 4)
		var x: = fposmod(k * 233.0 - _cor_t * (9.0 + 3.0 * (k % 3)) - scroll * 0.6, size.x + w * 2.0) - w
		var y: = GROUND_Y + 8.0 - 7.0 * (k % 3) + sin(_cor_t * 0.7 + k) * 3.0
		_cor.draw_set_transform(Vector2(x, y), 0.0, Vector2(1.0, 0.16))
		_cor.draw_circle(Vector2.ZERO, w, Color(0.42, 0.04, 0.2, 0.13 * a), true, -1.0, true)
	_cor.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	for k in 44:
		var life: = 2.6 + 0.9 * (k % 5)
		var ph: = fposmod(_cor_t + k * 0.37, life) / life
		var x: = fposmod(k * 97.3 + sin(_cor_t * 0.9 + k * 1.7) * 9.0 - scroll * 0.85, size.x)
		var y: = GROUND_Y + 12.0 - ph * (70.0 + 22.0 * (k % 4))
		var fade: = sin(ph * PI) * a
		var col: = Color(1.0, 0.24, 0.3, 0.85 * fade) if k % 3 != 0 else Color(0.78, 0.3, 1.0, 0.8 * fade)
		var px: = 2.0 if k % 4 != 0 else 3.0
		_cor.draw_rect(Rect2(roundf(x), roundf(y), px, px), col)
		_cor.draw_rect(Rect2(roundf(x) - 1.0, roundf(y) - 1.0, px + 2.0, px + 2.0), Color(col, col.a * 0.25))

	var edge: = Color(0.75, 0.04, 0.14, (0.2 + 0.08 * sin(_cor_t * 2.4)) * a)
	var w2: = 70.0
	UITheme.polyc(_cor, PackedVector2Array([Vector2(0, 0), Vector2(w2, 0), Vector2(w2, size.y), Vector2(0, size.y)]), PackedColorArray([edge, none, none, edge]))
	UITheme.polyc(_cor, PackedVector2Array([Vector2(size.x - w2, 0), Vector2(size.x, 0), Vector2(size.x, size.y), Vector2(size.x - w2, size.y)]), PackedColorArray([none, edge, edge, none]))


var _shake_t: = 0.0
var _tp_spark_acc: = 0.0


func shake(px: float) -> void :
	if shake_on:
		_shake = maxf(_shake, px)




const THORNS_COL: = Color("b9e36a")
const MAT_COLORS: = {"iron": Color("b9c4d6"), "gold_ore": Color("f2c84b"), "essence": Color("ff7a6a"), "bloodroot": Color("ff6b6b"), "moonpetal": Color("9cc8ff"), "duskcap": Color("c38bff"), 

	"ash": Color("b7aea4"), "small_taz": Color("ffb35a"), "dawnflame": Color("ff6a2a"), "sunsteel": Color("ffd36b"), "c_raw": Color("ff9a3c"), "c_fury": Color("ff5a3c"), "c_ward": Color("6fb4ff"), "c_gale": Color("7fe08a"), 
	"c_prism": Color("c88bff"), "c_crown": Color("fff1b8"), "e_unmake": Color("ff8a6a"), "e_shift": Color("6fd6d0"), "e_rise": Color("ffc85a"), "e_chaos": Color("ff6fb0"), "e_bind": Color("b0a0ff")}
const TYPE_COLORS: = {"physical": Color(1.0, 0.85, 0.6), "fire": Color(1.0, 0.5, 0.2), "cold": Color(0.55, 0.85, 1.0), 
	"lightning": Color(0.75, 0.9, 1.0), "poison": Color(0.6, 0.95, 0.35), "arcane": Color(0.8, 0.55, 1.0)}
const STATUS_COLORS: = {"bleed": Color(0.95, 0.3, 0.3), "poison": Color(0.6, 0.95, 0.35), "burn": Color(1.0, 0.6, 0.25), 
	"chill": Color(0.55, 0.85, 1.0), "dazed": Color(0.75, 0.75, 0.85), "dizzy": Color(0.75, 0.75, 0.75), 
	"stun": Color(1.0, 0.92, 0.35), "qstun": Color(1.0, 0.92, 0.35), "frozen": Color(0.7, 0.95, 1.0), "deepfreeze": Color(0.7, 0.95, 1.0), 
	"vulnerable": Color(0.8, 0.5, 1.0), "static": Color(1.0, 0.95, 0.4), "demoral": Color(0.6, 0.5, 0.5), "corrosion": Color(0.8, 0.55, 1.0), 

	"e_chill": Color(0.55, 0.85, 1.0), "e_slow": Color(0.7, 0.8, 0.75), "e_stun": Color(1.0, 0.92, 0.35), "e_vuln": Color(0.8, 0.5, 1.0), 
	"e_poison": Color(0.6, 0.95, 0.35), "e_bleed": Color(0.95, 0.3, 0.3), "e_burn": Color(1.0, 0.6, 0.25), 

	"howl": Color(1.0, 0.45, 0.3), "frenzy": Color(1.0, 0.25, 0.25), "scaleup": Color(1.0, 0.7, 0.2), "regen": Color(0.4, 1.0, 0.5), 
	"immune": Color(1.0, 1.0, 1.0), 

	"tremor": Color(0.85, 0.62, 0.38), "sunder": Color(0.7, 0.75, 0.85), "mark": Color(1.0, 0.55, 0.35), "stagger": Color(0.95, 0.8, 0.5), 
	"knell": Color(0.95, 0.72, 0.38), "quarry": Color(0.95, 0.3, 0.3), "impale": Color(0.95, 0.42, 0.38), "snare": Color(0.55, 0.85, 0.4), "shackle": Color(0.85, 0.85, 0.6), "rupture": Color(0.85, 0.15, 0.25), "blind": Color(0.45, 0.4, 0.6)}

const SELF_STATUS_ICONS: = {"howl": "S_Buff02", "frenzy": "S_Sword19", "scaleup": "S_Buff13", "regen": "P_Green05", "immune": "S_Holy06", 

	"e_chill": "S_Ice02", "e_slow": "S_Wind03", "e_stun": "S_Physic01", "e_vuln": "S_Shadow14", "e_poison": "S_Poison01", 
	"e_bleed": "S_Sword07", "e_burn": "S_Fire03"}
const ECAST_COL: = Color("ff9d6b")
const HFX_TEXT_GAP_MS: = 2500

func apply_events(events: Array) -> void :
	_cond_flash()
	for ev: Dictionary in events:
		match str(ev["e"]):
			"skin":
				_ensure_hero()
			"spawn":
				_rebuild_enemies(true)
				var champ: = false
				for e: Dictionary in sim.st["enemies"]:
					if (e["boss"] or e.get("mini", false)) and not e.get("dorm", false) and not (e.has("ub") and Defs.MOBS[str(e["t"])].has("nobest")):
						_boss_intro(str(e["t"]), bool(e["boss"]), bool(e.get("cb", false)), L.enemy(e))
					elif e.get("cb", false):

						champ = true
						_boss_intro(str(e["t"]), false, true)
				for ci in sim.st["enemies"].size():
					var ce: Dictionary = sim.st["enemies"][ci]
					if ce.has("tr") and Defs.TRAITS.has(str(ce["tr"])) and not champ and not Defs.TRAITS[str(ce["tr"])].get("ult", false):

						var ccol: = Color(str(Defs.TRAITS[str(ce["tr"])]["col"]))
						Sfx.play("ab_magic", 0.0)
						float_text(L.t("msg_champion", [L.t("trait_" + str(ce["tr"]))]), Vector2(size.x * 0.5, 124), ccol.lightened(0.2), 19, 8.0, 1.8, true)
						var ca: Variant = _enemy(ci)
						if ca != null:
							Fx.anim(_fx, "circle_open", ca.position, ccol, 110.0, 0.5, {"h": 34.0, "gray": 1, "add": true})
				if str(sim.st.get("enc", "")) == "elite" and not champ:

					Sfx.play("boss", 0.0)
					float_text(L.t("msg_elite"), Vector2(size.x * 0.5, 124), UITheme.ELITE, 21, 8.0, 2.0, true)
			"corrupt":

				Sfx.play("boss", 0.0)
				shake(2.5)
				flash(Color(0.8, 0.05, 0.15), 0.35)
				float_text(L.t("msg_corrupt_stage"), Vector2(size.x * 0.5, 118), CORRUPT_COL, 24, 8.0, 2.6, true)
			"cleansed":
				flash(Color(1.0, 0.85, 0.9), 0.18)
			"shard":

				var sa: Variant = _enemy(int(ev["i"]))
				var sp: Vector2 = sa.position + Vector2(0, - minf(sa.height, 96.0) * 0.6) if sa != null else Vector2(size.x * 0.6, GROUND_Y - 40.0)
				var scol: = Color(str(Defs.shard_def(str(ev["id"]))["col"]))
				Sfx.play("loot_rare", 0.0)
				Fx.ring(_fx, sp, scol, 46.0, 0.45)
				Fx.glow(_fx, sp, scol, 54.0, 0.5)
				_fly_icon("icons/shards/" + str(ev["id"]), sp, loot_target(), 30.0)
				float_text("+1 " + L.t("shard_" + str(ev["id"])), sp + Vector2(0, -26), scol.lightened(0.25), 15, 26.0, 1.8, true)
			"miss":
				_enemy_miss(int(ev["i"]), str(ev.get("k", "miss")))
			"skill":
				_skill(str(ev["id"]), ev["hits"], bool(ev.get("tick", false)), ev)
			"react":
				_reaction(int(ev["i"]), str(ev["k"]))
			"shb":

				var sba: Variant = _enemy(int(ev["i"]))
				if sba != null:
					var sbp: Vector2 = sba.position + Vector2(0, - minf(sba.height, 96.0) * 0.6)
					var nb: int = int(ev["n"])
					Fx.shards(_fx, sbp, Actor.SHIELD_COL, 16.0 + minf(30.0, float(nb)), 6 + mini(10, nb), 0.35)
					if nb > 1:
						float_text("-%d" % nb, sbp + Vector2(randf_range(-10, 10), -26), Actor.SHIELD_COL, 13, 20.0, 0.7, true)
					if int(ev["l"]) <= 0:
						Fx.ring(_fx, sbp, Actor.SHIELD_COL, 46.0, 0.4)
						Fx.burst(_fx, sbp, Actor.SHIELD_COL, 22, 160.0, 220.0, 0.6, 3.0)
						float_text(L.t("msg_shield_broken"), sbp + Vector2(0, -44), Actor.SHIELD_COL, 15, 24.0, 1.0, true)
						Sfx.play("ab_mk_shatter", 0.0)
						sba.set_shield(0, 0.0)
					elif _sb_snd <= 0.0:
						Sfx.play("ab_mk_break", 0.0)
						_sb_snd = 0.12
			"exec":

				var xa: Variant = _enemy(int(ev["i"]))
				if xa != null:
					Fx.sigil(_fx, xa.position + Vector2(0, - minf(xa.height, 96.0) - 18.0), C_CRIMSON, 12.0, 0, 0.8)
					Fx.streak(_fx, _mid(xa) + Vector2(-50, -6), _mid(xa) + Vector2(50, 6), Color.WHITE, 5.0, 0.2)
					float_text(L.t("msg_exec"), xa.position + Vector2(0, - minf(xa.height, 96.0) - 34.0), C_CRIMSON, 14, 22.0, 1.0, true)
			"trick":
				_minion_trick(str(ev["id"]))
			"proc":

				var pa: Variant = _enemy(int(ev["i"]))
				if pa != null:
					if _pet != null and is_instance_valid(_pet) and str(ev.get("s", "")) == _pet_id:

						Fx.shot(_fx, _pet.position + Vector2(8, - _pet_h() * 0.5), _mid(pa), TYPE_COLORS.get(str(ev["k"]), Color.WHITE), 3.0, 0, 0.1)
						_impact(_mid(pa), str(ev["k"]), 0.9, false)
					else:
						_proc_hit(str(ev.get("s", "")), str(ev.get("f", "t")), pa, str(ev["k"]))
					_damage_number(pa, int(ev["d"]), false)
			"ash":

				var asa: Variant = _enemy(int(ev["i"]))
				if asa != null and str(ev.get("s", "")) == "knell":
					_knell_toll(asa)
				elif asa != null:
					var af: = Vector2(asa.position.x, GROUND_Y)
					Fx.spikes(_fx, af, SENTINEL_ROCK, 54.0, 40.0, 6, 0.6, true)
					Fx.spikes(_fx, af + Vector2(0, -1), C_EARTH, 64.0, 34.0, 5, 0.45)
					Fx.ring(_fx, af + Vector2(0, -2), C_EARTH, 70.0, 0.4, 0.26)
					Fx.smoke(_under, af + Vector2(0, -4), C_DUST, 8, 40.0, 22.0, 0.6, 1.1)
					shake(2.5)
					var now_a: int = Time.get_ticks_msec()
					if now_a - _ash_text_at > 900:
						_ash_text_at = now_a
						float_text(L.t("aftershock"), asa.position + Vector2(0, - minf(asa.height, 96.0) - 30.0), C_EARTH.lightened(0.25), 15, 22.0, 1.0, true)
			"skewer":
				_skewer_yank(ev)
			"rproc":
				_proc_fx(str(ev["s"]), int(ev.get("i", -1)), str(ev.get("f", "b")))
			"phoenix":
				_phoenix_fx()
			"aura_rel":
				_aura_release_fx(str(ev["k"]), int(ev["g"]))
			"aura_sw":
				_aura_switch_fx(str(ev["k"]))
			"eatk":
				_enemy_attack(ev)
				if str(ev.get("a", "")).begins_with("Ss"):
					_ss_hit(str(ev["a"]))
			"ecast":
				_enemy_cast(int(ev["i"]), str(ev["id"]))
			"hfx":

				var sid: String = ev["s"]
				var now: int = Time.get_ticks_msec()
				if now - int(_hfx_shown.get(sid, -100000)) >= HFX_TEXT_GAP_MS:
					_hfx_shown[sid] = now
					var scol: Color = STATUS_COLORS.get(sid, Color.WHITE)
					float_text(L.estatus(sid), hero.position + Vector2(randf_range(-10, 22), - hero.height - 20), scol, 14, 20.0, 1.1, true)
					Fx.ring(_fx, hero.position + Vector2(0, - hero.height * 0.5), scol, 30.0, 0.3)
			"hdot":
				if int(ev["d"]) > 0:
					float_text("-" + L.short(int(ev["d"])), hero.position + Vector2(randf_range(-30, -12), - hero.height * 0.75), STATUS_COLORS.get(str(ev["s"]), Color.WHITE), 12, 18.0, 0.6)
			"eheal":
				var ha: Variant = _enemy(int(ev["i"]))
				if ha != null and not ha.dying:
					Fx.rise(_fx, ha.position, Color(0.45, 1.0, 0.5), maxf(24.0, ha.half_width * 1.4), minf(ha.height, 96.0), 0.8)
					float_text("+" + L.short(int(ev["n"])), ha.position + Vector2(0, - minf(ha.height, 96.0) - 6), UITheme.GREEN, 14, 24.0, 1.0, true)
			"uber":
				_uber_event(ev)
			"ss":
				_ss_event(ev)
			"erevive":

				var ri: int = ev["i"]
				if ri < enemies.size() and ri < sim.st["enemies"].size() and Defs.MOBS.has(str(sim.st["enemies"][ri]["t"])):
					var ra: Actor = _make_actor(ri, true)
					Fx.pillar(_fx, ra.position, Color(1.0, 0.6, 0.3), 26.0, 120.0, 0.5)
					Fx.ring(_fx, ra.position + Vector2(0, -2), Color(1.0, 0.6, 0.3), 40.0, 0.35, 0.28)
			"keyuse":

				_fly_icon("icons/ui/key", Hud.KEY_POS, Hud.KEY_POS + Vector2(60, 70), 22.0, 0.0)
			"thorns":

				var ta: Variant = _enemy(int(ev["i"]))
				if ta != null:
					var t_at: Vector2 = ta.position + Vector2( - ta.half_width * 0.4, - minf(ta.height, 96.0) * 0.55)
					Fx.sparks(_fx, t_at, THORNS_COL, 18.0, 6, 0.2)
					ta.hurt()
					float_text(L.short(int(ev["d"])), ta.position + Vector2(randf_range(-22, -6), - minf(ta.height, 96.0) - 12), THORNS_COL, 13, 22.0, 0.7, true)
			"dot":

				var a: Variant = _enemy(int(ev["i"]))
				if a != null:

					var dcrit: bool = ev.get("c", false)
					float_text(L.short(int(ev["d"])) + ("!" if dcrit else ""), a.position + Vector2(randf_range(-16, 16), - minf(a.height, 96.0) * 0.6), 
						STATUS_COLORS.get(str(ev["s"]), Color.WHITE), 15 if dcrit else 12, 18.0, 0.6)
			"minion":

				var mna: Variant = _enemy(int(ev["i"]))
				var mpos: Vector2 = Vector2(mna.position.x, GROUND_Y) if mna != null else Vector2(hero_x + 120.0, GROUND_Y)
				var mdat: Dictionary = MinionData.MINIONS[str(ev["id"])]
				_big_find(mpos, UITheme.RARITY[int(mdat["rar"])], L.t("msg_minion", [L.x(str(mdat["name"]))]))
			"gem":

				var ga: Variant = _enemy(int(ev["i"]))
				var from_g: Vector2 = (ga.position if ga != null else Vector2(hero_x + 120, GROUND_Y)) + Vector2(0, -34)
				Sfx.play("loot_rare", 0.0)
				_fly_icon("icons/gems/" + str(ev["id"]), from_g, hero.position + Vector2(0, - hero.height * 0.6), 26.0, 0.35)
				float_text(L.t("msg_gem", [L.gem(str(ev["id"]))]), from_g + Vector2(0, -30), UITheme.gem_color(str(ev["id"])), 15, 26.0, 1.8, true)
			"potion":
				Sfx.play("potion")
				Fx.rise(_fx, hero.position, Color(0.45, 1.0, 0.5), 30.0, hero.height, 0.8)
				Fx.burst(_fx, hero.position + Vector2(0, - hero.height * 0.4), Color(0.5, 1.0, 0.55), 10, 50.0, -60.0, 0.7, 2.5)
				float_text("+" + L.short(int(ev["n"])), hero.position + Vector2(0, - hero.height - 6), UITheme.GREEN, 16, 26.0, 1.0, true)
			"potdrop":

				var pa2: Variant = _enemy(int(ev["i"]))
				var from_p: Vector2 = (pa2.position if pa2 != null else Vector2(hero_x + 120, GROUND_Y)) + Vector2(0, -30)
				_fly_icon("icons/ui/potion", from_p, hero.position + Vector2(0, - hero.height * 0.6), 24.0)
				float_text(L.t("msg_potdrop"), from_p + Vector2(0, -26), Color("ff7a7a"), 13, 22.0, 1.2, true)
			"key":
				Sfx.play("legend", 0.0)
				var ka: Variant = _enemy(int(ev["i"]))
				var from_k: Vector2 = (ka.position if ka != null else Vector2(hero_x + 120, GROUND_Y)) + Vector2(0, -40)
				spawn_fx("drop_beam", from_k + Vector2(0, -40), 0.62, UITheme.GOLD, 16.0)
				_fly_icon("icons/ui/key", from_k, Hud.KEY_POS, 30.0, 0.5)
				float_text(L.t("msg_key"), from_k + Vector2(0, -44), UITheme.GOLD, 17, 30.0, 2.2, true)
			"ablvl":
				float_text(L.t("msg_ablvl", [L.stone_name(str(ev["id"])), int(ev["lvl"])]), hero.position + Vector2(0, - hero.height - 40), UITheme.GOLD, 14, 22.0, 1.6, true)
			"die":
				var a: Variant = _enemy(int(ev["i"]))
				if a != null:

					var wait: float = float(int(a.get_meta("hit_at", 0)) - Time.get_ticks_msec()) / 1000.0
					if wait > 0.02:
						var tw: Tween = a.create_tween()
						tw.tween_interval(minf(wait, 0.4) + 0.03)
						tw.tween_callback(_die_fx.bind(a, ev))
					else:
						_die_fx(a, ev)
			"gold":
				var a: Variant = _enemy(int(ev["i"]))
				if a != null:
					float_text("+%s" % L.short(int(ev["n"])), a.position + Vector2(6, - a.height * 0.5), UITheme.GOLD, 13, 24.0, 0.9)
			"loot":
				if not bool(ev.get("lost", false)) and not bool(ev.get("stash", false)):
					_loot(int(ev["i"]), ev["item"], bool(ev["sold"]))
			"mat":
				var ma: Variant = _enemy(int(ev["i"]))
				if ma != null:
					float_text("+%d %s" % [int(ev["n"]), L.t("mat_" + str(ev["id"]))], ma.position + Vector2(0, - ma.height - 18), MAT_COLORS.get(str(ev["id"]), UITheme.TEXT), 14, 30.0, 1.8, true)
			"plvl":
				Sfx.play("levelup", 0.0)
				spawn_fx("levelup", hero.position + Vector2(0, -78), 0.7, Color(0.75, 0.9, 1.0))
				float_text(L.t("msg_plvl", [int(ev["lvl"])]), hero.position + Vector2(0, - hero.height - 26), Color("9fd0ff"), 20, 34.0, 1.6, true)
			"lvl":
				Sfx.play("levelup", 0.0)
				spawn_fx("levelup", hero.position + Vector2(0, -78), 0.7, Color(1.0, 0.85, 0.4))
				float_text(L.t("msg_lvl", [int(ev["lvl"])]), hero.position + Vector2(0, - hero.height - 26), UITheme.GOLD, 20, 34.0, 1.6, true)
			"hdie":
				Sfx.play("hero_die", 0.0)
				shake(5.0)
				hero.die(false)
				float_text(L.t("msg_dead"), hero.position + Vector2(0, - hero.height - 18), UITheme.BAD, 18, 20.0, 2.5, true)
			"revive":
				hero.revive()
				_rebuild_enemies()



func _reaction(i: int, rid: String) -> void :
	var a: Variant = _enemy(i)
	if a == null:
		return
	var at: Vector2 = _mid(a)
	var foot: = Vector2(a.position.x, GROUND_Y - 2.0)
	var rd: Dictionary = KitData.REACTIONS.get(rid, {})
	var rad: float = maxf(30.0, float(rd.get("r", 0)) * ppd)
	var col: Color = TYPE_COLORS.get(str(rd.get("type", "arcane")), Color.WHITE)
	match rid:
		"thermal":

			Fx.smoke(_fx, at, Color(0.92, 0.96, 1.0, 0.5), 9, 20.0, 44.0, 0.8, 1.3)
			Fx.shards(_fx, at, C_FROST, 36.0, 9, 0.42)
			Fx.ring(_fx, at, C_ICE, 34.0, 0.3)
			Fx.burst(_fx, at, C_EMBER, 8, 80.0, 120.0, 0.4, 2.0)
			Fx.glow(_fx, at, C_ICE, 26.0, 0.22)
		"overload":

			spawn_fx("hit_boom", at, 1.5, C_FIRE)
			Fx.rays(_fx, at, C_STORM, rad * 0.9, 10, 0.3)
			Fx.sparks(_fx, at, C_STORM, rad, 12, 0.26)
			Fx.ring(_fx, foot, C_FIRE, rad, 0.36, 0.26)
			Fx.burst(_fx, at, C_EMBER, 14, 150.0, 200.0, 0.6, 2.5)
			shake(2.5)
		"shatter":

			Fx.knives(_fx, at, C_FROST, rad, 10, 0.34)
			Fx.sparks(_fx, at, C_STORM, rad * 0.8, 10, 0.24)
			Fx.ring(_fx, foot, C_ICE, rad, 0.34, 0.26)
			shake(1.5)
		_:
			Fx.ring(_fx, at, col, rad, 0.3)
	var now: int = Time.get_ticks_msec()
	if names_on and now - int(_hfx_shown.get("react:" + rid, -100000)) >= 350:
		_hfx_shown["react:" + rid] = now
		float_text(L.x(str(rd.get("name", rid))), a.position + Vector2(randf_range(-12, 12), - minf(a.height, 96.0) - 24.0), col.lerp(Color.WHITE, 0.3), 14, 24.0, 0.9, true)



func _minion_trick(id: String) -> void :
	if _pet == null or not is_instance_valid(_pet) or id != _pet_id or not MinionData.MINIONS.has(id):
		return
	var md: Dictionary = MinionData.MINIONS[id]
	var col: Color = UITheme.pet_col(id)
	_pet.attack()
	Fx.ring(_fx, _pet.position + Vector2(0, - _pet_h() * 0.5), col, 22.0, 0.3)
	var now: int = Time.get_ticks_msec()
	if now - int(_hfx_shown.get("trick", -100000)) >= TRICK_TEXT_GAP_MS:
		_hfx_shown["trick"] = now
		float_text(L.x(str(md["trick"])), _pet.position + Vector2(0, - _pet_h() - 14.0), col, 12, 18.0, 1.0, true)


const TRICK_TEXT_GAP_MS: = 6000


func _die_fx(a: Actor, ev: Dictionary) -> void :

	Fx.anim(_fx, "hit_boom", a.position + Vector2(0, - minf(a.height, 96.0) * 0.45), Color(0.42, 0.36, 0.56, 0.7), clampf(a.half_width * 2.6, 40.0, 96.0), 0.45)
	Fx.anim(_under, "land_dust", a.position + Vector2(0, 2), Color(0.5, 0.46, 0.6, 0.6), clampf(a.half_width * 3.0, 44.0, 110.0), 0.4, {"anchor": BC})
	Fx.burst(_fx, a.position + Vector2(0, - a.height * 0.4), Color(0.75, 0.7, 0.85), 8, 70.0, 220.0, 0.45, 2.0)
	if ev.get("boss", false) or ev.get("elite", false) or ev.get("mini", false):

		var big_boss: bool = ev.get("boss", false)
		spawn_fx("hit_nova", a.position + Vector2(0, - minf(a.height, 96.0) * 0.5), 2.2 if big_boss else 1.4, Color(1.0, 0.85, 0.5))
		Fx.ring(_fx, a.position + Vector2(0, -4), Color(1.0, 0.8, 0.45), 150.0 if big_boss else 90.0, 0.55, 0.3)
		Fx.burst(_fx, a.position + Vector2(0, - a.height * 0.5), Color(1.0, 0.8, 0.4), 26 if big_boss else 14, 170.0, 260.0, 0.8, 3.0)
		shake(6.0 if big_boss else 3.0)
		flash(Color(1.0, 0.85, 0.5), 0.12 if big_boss else 0.06)


	a.die()


func _enemy(i: int) -> Variant:
	if i < 0 or i >= enemies.size():
		return null
	var a: Variant = enemies[i]
	if a == null or not is_instance_valid(a):
		return null
	return a




func _boss_intro(type: String, boss: bool = true, corrupt: bool = false, named: String = "") -> void :
	Sfx.play("boss", 0.0)
	shake(3.0 if boss else 1.5)
	var nm: String = named if named != "" else L.mob(type)
	var title: String = L.t("mob_corrupted", [nm]) if corrupt else nm
	float_text(title, Vector2(size.x * 0.5, 124), CORRUPT_COL if corrupt else (BOSS_COL if boss else MINI_COL), 26 if boss else 21, 8.0, 2.2, true)



func _enemy_miss(i: int, kind: String) -> void :
	var a: Variant = _enemy(i)
	if a != null:
		a.attack()
	Sfx.play("guard" if kind == "block" else "dodge", 0.12)
	float_text(L.t("msg_" + kind), hero.position + Vector2(randf_range(-26, -8), - hero.height - 2), Color("9fd0ff"), 14, 22.0, 0.8, true)


const ATTACK_SOUND: = {"knight": "swing", "ranger": "arrow", "mage": "bolt", "assassin": "swing", "monk": "swing", "elementalist": "bolt", "doomcaller": "swing"}


func _skill_sound(ab: Dictionary) -> String:
	if not ab.has("hits") and not ab.has("zone") and not ab.has("chan"):
		return "ab_buff"
	match str(ab["type"]):
		"fire":
			return "ab_fire"
		"physical", "poison":
			return "ab_phys"
	return "ab_magic"


func _damage_number(a: Actor, dmg: int, crit: bool, power: float = 1.0) -> void :
	a.hurt(power)
	if crit:
		shake(1.5)
	var jitter: = Vector2(randf_range(-10, 10), randf_range(-4, 4))

	var top: float = minf(a.height, 96.0)
	if crit:
		spawn_fx("crit_pop", a.position + Vector2(0, - a.height * 0.5), 0.3, Color(1.0, 0.8, 0.3))
		if power > 1.0:
			Fx.rays(_fx, a.position + Vector2(0, - top * 0.5), Color(1.0, 0.85, 0.4), 30.0 * power, 8, 0.28)
		float_text(L.short(dmg) + "!", a.position + Vector2(0, - top - 6) + jitter, Color("ffc23d"), 21 if power <= 1.2 else 23, 34.0, 0.9, true)
	else:
		float_text(L.short(dmg), a.position + Vector2(0, - top - 2) + jitter, Color("f3ede2"), 15 if power <= 1.2 else 17, 26.0, 0.7, true)




const C_STEEL: = Color(0.86, 0.92, 1.0)
const C_GOLD: = Color(1.0, 0.82, 0.42)
const C_BLOOD: = Color(0.95, 0.18, 0.2)
const C_RAGE: = Color(1.0, 0.4, 0.28)
const C_FIRE: = Color(1.0, 0.5, 0.2)
const C_EMBER: = Color(1.0, 0.78, 0.35)
const C_ICE: = Color(0.55, 0.85, 1.0)
const C_BOLT: = Color(0.75, 0.9, 1.0)
const C_STORM: = Color(1.0, 0.93, 0.45)
const C_VENOM: = Color(0.6, 0.95, 0.35)
const C_ARCANE: = Color(0.8, 0.55, 1.0)
const C_SHADOW: = Color(0.62, 0.4, 1.0)
const C_SPIRIT: = Color(0.55, 1.0, 0.75)
const C_GHOST: = Color(0.6, 0.95, 1.0)
const C_EARTH: = Color(0.78, 0.6, 0.42)
const C_DUST: = Color(0.6, 0.54, 0.46, 0.4)
const C_RESOLVE: = Color(1.0, 0.56, 0.3)
const C_BRONZE: = Color(0.93, 0.7, 0.36)
const C_CRIMSON: = Color(0.9, 0.16, 0.24)
const C_FROST: = Color(0.86, 0.96, 1.0)
const C_WIND: = Color(0.82, 0.96, 0.9)


var _kt: Array = []
var _ktype: = "physical"
var _khit_wait: Array = []
var _khit_type: Array = []
var _kc: = Vector2.ZERO
var _kfar: = 0.0
var _kmid: = Vector2.ZERO
var _kmz: = Vector2.ZERO
var _kfront: = Vector2.ZERO
var _kp: = 1.0
var _kdelay: = 0.0
var _kstag: = 0.0
var _zone_px: Dictionary = {}
var _auras: Dictionary = {}
var _twin: Sprite2D
var _pet: Actor
var _pet_id: = ""
var _flash_rect: ColorRect


const BC: = Vector2(0.5, 1.0)



func _fa(name: String, pos: Vector2, color: Color, w: float, dur: float = 0.4, o: Dictionary = {}) -> Fx:
	return Fx.anim(_fx, name, pos, color, w, dur, o)



func _fu(name: String, pos: Vector2, color: Color, w: float, dur: float = 0.4, o: Dictionary = {}) -> Fx:
	return Fx.anim(_under, name, pos, color, w, dur, o)


func _mid(a: Actor) -> Vector2:
	return a.position + Vector2(0, - minf(a.height, 110.0) * 0.5)


func _foot(a: Actor) -> Vector2:
	return Vector2(a.position.x, GROUND_Y)


func _later(sec: float, f: Callable) -> void :
	if sec <= 0.01:
		f.call()
		return
	var tw: = create_tween()
	tw.tween_interval(sec)
	tw.tween_callback(f)



func flash(color: Color, strength: float) -> void :
	if not shake_on:
		return
	if _flash_rect == null:
		_flash_rect = ColorRect.new()
		_flash_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_flash_rect.material = Art.additive()
		_flash_rect.z_index = 8
		add_child(_flash_rect)
	_flash_rect.size = size
	_flash_rect.color = Color(color, strength)
	_flash_rect.create_tween().tween_property(_flash_rect, "color:a", 0.0, 0.3)





func _pan(px: float, dur: float) -> void :
	if _pan_tw != null:
		_pan_tw.kill()
	var s0: = scroll
	_pan_tw = create_tween()
	_pan_tw.tween_method( func(v: float) -> void :
		scroll = v
		_apply_scroll(), s0, s0 - px, dur).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_pan_until = Time.get_ticks_msec() + int(dur * 1000.0) + 250
	for a: Variant in enemies:
		if a != null and is_instance_valid(a):
			a.smooth_t = dur * 0.38
	_later(dur + 0.05, func() -> void :
		for a: Variant in enemies:
			if a != null and is_instance_valid(a):
				a.smooth_t = 0.11)

	Fx.smoke(_under, Vector2(hero_x + (20.0 if px < 0.0 else -10.0), GROUND_Y - 4), C_DUST, 5, 24.0, 12.0, 0.5, 0.8)



func _ghost(dx: float, color: Color, dur: float = 0.35, drift: float = 0.0) -> void :
	var sp: = Sprite2D.new()
	sp.texture = hero.sprite.sprite_frames.get_frame_texture(hero.sprite.animation, hero.sprite.frame)
	sp.centered = false
	sp.offset = hero.sprite.offset
	sp.scale = hero.sprite.scale
	sp.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	sp.material = Art.additive()
	sp.modulate = color
	sp.position = hero.position + Vector2(dx, - hero.fly)
	_fx.add_child(sp)
	var tw: = sp.create_tween()
	tw.tween_property(sp, "modulate:a", 0.0, dur)
	if drift != 0.0:
		tw.parallel().tween_property(sp, "position:x", sp.position.x + drift, dur)
	tw.tween_callback(sp.queue_free)




func _impact(at: Vector2, type: String, power: float, melee: bool) -> void :
	var tcol: Color = TYPE_COLORS.get(type, Color.WHITE)
	var sz: float = 40.0 * clampf(power, 0.6, 1.8)
	match type:
		"fire":
			Fx.anim(_fx, "blast_short", at, C_FIRE, sz * 1.5, 0.34, {"span": Vector2(0.22, 1.0)})
			if power >= 1.0:
				Fx.burst(_fx, at, Color(1.0, 0.55, 0.2), int(6 * power), 80.0 * power, -90.0, 0.5, 2.5)
		"cold":
			Fx.anim(_fx, "eruption", Vector2(at.x, GROUND_Y + 2.0), C_ICE, sz * 1.5, 0.42, {"anchor": Vector2(0.5, 1.0), "span": Vector2(0.1, 0.8), "fade": 0.3})
			Fx.shards(_fx, at, tcol, 24.0 * power, int(5 * power), 0.34)
		"lightning":

			Fx.anim(_fx, "st_shock", Vector2(at.x, GROUND_Y + 3.0), Color.WHITE, sz * 1.1, 0.24, {"anchor": BC, "h": sz * 0.55, "span": Vector2(0.0, 0.9)})
			Fx.anim(_fx, "hit_spark", at, C_STORM, sz * 0.6, 0.18)
		"poison":
			Fx.anim(_fx, "boom", at, C_VENOM, sz * 1.5, 0.4, {"span": Vector2(0.08, 1.0)})
		"arcane":
			Fx.anim(_fx, "hit_nova", at, C_ARCANE, sz * 1.5, 0.34)
			if power >= 1.0:
				Fx.sparks(_fx, at, tcol.lerp(Color.WHITE, 0.3), 14.0 * power, int(7 * power), 0.24)
		_:
			if melee:
				Fx.anim(_fx, "hit_slash", at, Color(1.0, 0.9, 0.7), sz * 1.5, 0.26, {"rot": randf_range(-0.5, 0.5), "flip_h": true})
			else:
				Fx.anim(_fx, "block_spark", at + Vector2(-4, 0), Color(1.0, 0.88, 0.6), sz * 1.3, 0.24, {"anchor": Vector2(0.1, 0.5), "rot": randf_range(-0.3, 0.3)})
			if power >= 1.2:
				Fx.sparks(_fx, at, Color(1.0, 0.9, 0.7), 12.0 * power, int(6 * power), 0.18)




func _skill(id: String, hits: Array, tick: bool, ev: Dictionary = {}) -> void :
	var ab: Dictionary = Defs.ABILITIES.get(id, {})
	var kind: String = str(ab.get("kind", "special"))
	var type: String = str(ab.get("type", "physical"))
	if str(ev.get("k", "")) != "":
		type = str(ev["k"])
	elif Defs.BUFFS.has(id) and Defs.BUFFS[id].has("burst"):
		type = str(Defs.BUFFS[id]["burst"]["type"])
	_ktype = type
	_khit_wait = []
	_khit_type = []
	var tcol: Color = TYPE_COLORS.get(type, Color.WHITE)
	var far: bool = int(ab.get("cast", ab.get("reach", 0))) >= 40
	_kmid = hero.position + Vector2(0, - hero.height * 0.5)
	_kmz = _kmid + Vector2(20, -4)
	_kfront = Vector2(hero_x + 34.0, GROUND_Y - hero.height * 0.5)
	_kt = []
	_kfar = hero_x + 120.0
	_kdelay = 0.0
	_kstag = 0.0
	var cx: = 0.0
	var any_crit: = false
	for h: Array in hits:
		var a: Variant = _enemy(int(h[0]))
		if a != null and not _kt.has(a):
			_kt.append(a)
			cx += a.position.x
			_kfar = maxf(_kfar, a.position.x)
		any_crit = any_crit or bool(h[2])
	var n: = _kt.size()
	_kc = Vector2(cx / n if n > 0 else hero_x + 120.0, GROUND_Y)
	var basic: bool = kind == "basic"
	_kp = 0.85 if basic else (1.15 if kind == "strong" else 1.5)
	if tick:
		_kp *= 0.7
	else:
		hero.attack()

		Sfx.play("ab_" + str(Defs.ABILITIES[id].get("src", id)) if Defs.ABILITIES.has(id) else "ab_" + id, 0.07 if basic else 0.03)
		if not basic:
			if names_on:
				float_text(L.ab(id), hero.position + Vector2(0, - hero.height - 22), Color("ffd27a"), 15, 18.0, 1.0, true)

			Fx.glow(_fx, _kmid, tcol, 30.0 if kind == "strong" else 44.0, 0.24)
		if ab.has("zone") and n > 0:
			_zone_px[id] = [_kc.x, _zone_at(id)]
	Fx.fire_tint = _hero_fire
	Fx.ice_tint = _hero_ice
	Fx.leaf_tint = _hero_leaf
	Fx.void_tint = _hero_void
	if not _look(id, hits, tick, ev):
		_look_generic(id, ab, tick, far, basic, type, tcol)
	Fx.fire_tint = false
	Fx.ice_tint = false
	Fx.leaf_tint = false
	Fx.void_tint = false
	var melee: bool = not far
	var power: = _kp
	for k in hits.size():
		var h: Array = hits[k]

		var wait: float = float(_khit_wait[k]) if k < _khit_wait.size() else _kdelay + k * _kstag
		var htype: String = str(_khit_type[k]) if k < _khit_type.size() else type
		if wait > 0.01:
			var ha: Variant = _enemy(int(h[0]))
			if ha != null:
				ha.set_meta("hit_at", Time.get_ticks_msec() + int(wait * 1000.0))
		_later(wait, _land_hit.bind(h, htype, power, melee))


func _land_hit(h: Array, type: String, power: float, melee: bool) -> void :
	var a: Variant = _enemy(int(h[0]))
	if a == null:
		return


	if h.size() > 3 and typeof(h[3]) == TYPE_BOOL and bool(h[3]):

		float_text(L.t("msg_dodge"), a.position + Vector2(0, - minf(a.height, 96.0) - 4), Color("9fd0ff"), 13, 20.0, 0.7, true)
		return
	if h.size() > 4 and typeof(h[4]) == TYPE_STRING and str(h[4]) != "":
		type = str(h[4])
	_impact(_mid(a), type, power, melee)




	if type != "physical" and Sfx.IMPACT_TYPES.has(type):
		Sfx.play("imp_" + type, 0.1)
	if bool(h[2]):
		Sfx.play("hcrit", 0.06)
	if int(h[1]) > 0:
		_damage_number(a, int(h[1]), bool(h[2]), power)



func demo_skill(id: String) -> void :
	var ab: Dictionary = Defs.ABILITIES[id]
	var list: Array = sim.st["enemies"]
	var alive: Array = []
	for i in list.size():
		if int(list[i]["hp"]) > 0:
			alive.append(i)
	alive.sort_custom( func(p: int, q: int) -> bool: return int(list[p]["dist"]) < int(list[q]["dist"]))

	var near: bool = int(ab.get("cast", 10)) < 40
	for old_fx in _fx.get_children():
		old_fx.queue_free()
	_auras = {}
	for k in alive.size():
		list[alive[k]]["dist"] = (12 + k * 5) if near else (46 + k * 11)
	_rebuild_enemies()
	var hits: Array = []
	for g: Dictionary in ab.get("hits", []):
		var area: String = g["a"]
		var cnt: int = 1 if area in ["t", "same"] else (int(g.get("n", 1)) if area in ["multi", "rand"] else alive.size())
		for k in mini(cnt, alive.size()) * (int(g.get("n", 1)) if area in ["all", "near", "splash"] else 1):
			hits.append([alive[k % alive.size()], 1234 + k * 321, k == 0])
	if ab.has("zone") and not alive.is_empty():
		sim.st["zones"].append({"id": id, "t": 60000, "acc": 0, "iv": 600000, "at": -1 if ab.get("orbit", false) else int(list[alive[0]]["dist"])})
	for b: Variant in ab.get("buffs", []):
		var bid: String = str(b[0]) if b is Array else str(b)
		sim.st["buffs"][bid] = [60000, int(b[1]) if b is Array else 1, 1]
	if ab.has("summon"):
		sim.st["sum"][id] = [60000, 0]
	if ab.has("chan"):
		sim.st["chan"] = {"id": id, "t": 60000, "acc": 0, "iv": 600000, "extra": 0}
	if ab.has("pull"):
		for h: Array in hits:
			list[int(h[0])]["dist"] = sim._touch(list[int(h[0])])
	_skill(id, hits, false)
	sync()



func demo_proc(id: String) -> void :
	for old_fx in _fx.get_children():
		old_fx.queue_free()
	_proc_seen = {}
	var from: String = "u" if WikiData.UNIQUES.has(id) else "b"
	if id == "phoenix!":
		_phoenix_fx()
		return
	var target: = 0
	for i in sim.st["enemies"].size():
		if int(sim.st["enemies"][i]["hp"]) > 0:
			target = i
			sim.st["enemies"][i]["dist"] = 14
			break
	_rebuild_enemies()
	var pdef: Dictionary = BlessData.BLESSINGS.get(id, {}) if from == "b" else WikiData.UNIQUES.get(id, {})
	_proc_fx(id, target, from, "buff" if pdef.get("rules", []).is_empty() else "")
	var info: Dictionary = _proc_info(id, from)
	if str(info["kind"]) in ["dmg", "edmg"] and _enemy(target) != null:
		var def: Dictionary = BlessData.BLESSINGS.get(id, {}) if from == "b" else WikiData.UNIQUES.get(id, {})
		var dtype: = "physical"
		for r: Dictionary in def.get("rules", []):
			for act: Array in r.get("do", []):
				if str(act[0]) in ["dmg", "edmg"] and act.size() > 2:
					dtype = str(act[2])
		_proc_hit(id, from, _enemy(target), dtype)





const SCHOOL_LOOK: = {"ember": [C_FIRE, "sig_b"], "frost": [C_ICE, "sig_c"], "storm": [C_STORM, "sig_j"], "venom": [C_VENOM, "sig_i"], 
	"blood": [C_BLOOD, "sig_d"], "stone": [C_EARTH, "sig_f"], "wind": [C_WIND, "sig_a"], "sun": [C_GOLD, "sig_e"], 
	"moon": [Color(0.72, 0.8, 1.0), "sig_h"], "fortune": [Color(1.0, 0.84, 0.3), "sig_b"], "void": [Color(0.52, 0.3, 0.85), "sig_h"], 
	"beast": [Color(0.9, 0.62, 0.34), "sig_i"], "war": [C_RESOLVE, "sig_a"], "hunt": [Color(0.72, 0.92, 0.4), "sig_j"], 
	"arcane": [C_ARCANE, "sig_c"], "shade": [C_SHADOW, "sig_d"]}
const PROC_GAP_MS: = 650
var _proc_seen: Dictionary = {}
var _proc_look: Dictionary = {}



func _proc_info(src: String, from: String) -> Dictionary:
	var key: String = from + ":" + src
	if _proc_look.has(key):
		return _proc_look[key]
	var def: Dictionary = BlessData.BLESSINGS.get(src, {}) if from == "b" else (KonData.ITEMS.get(src, {}) if from == "k" else (DivineData.WEAPON.get(src, {}) if from == "d" else WikiData.UNIQUES.get(src, {})))
	var info: = {"col": UITheme.KON if from == "k" else (UITheme.RARITY[Defs.Rarity.DIVINE] if from == "d" else C_GOLD), "sig": "sig_a", "kind": "", "st": "", "n": absi(src.hash()) % 3, 
		"rar": int(def.get("rar", 4 if from == "k" else (5 if from == "d" else 3)))}
	if from == "b" and SCHOOL_LOOK.has(str(def.get("school", ""))):
		info["col"] = SCHOOL_LOOK[str(def["school"])][0]
		info["sig"] = SCHOOL_LOOK[str(def["school"])][1]
	else:
		info["sig"] = ["sig_a", "sig_b", "sig_c", "sig_d", "sig_h", "sig_j"][absi(src.hash() / 7) % 6]
	for r: Dictionary in def.get("rules", []):
		for act: Array in r.get("do", []):
			var what: String = str(act[0])
			if info["kind"] == "":
				info["kind"] = what
			if what in ["st", "st_around", "st_all", "st_near"] and info["st"] == "":
				info["st"] = str(act[1])
			if what in ["dmg", "edmg"] and from in ["u", "k", "d"] and act.size() > 2 and TYPE_COLORS.has(str(act[2])):
				info["col"] = TYPE_COLORS[str(act[2])]
	if from in ["u", "k", "d"] and info["st"] != "" and STATUS_COLORS.has(str(info["st"])):
		info["col"] = STATUS_COLORS[str(info["st"])]
	_proc_look[key] = info
	return info



func _glyph(info: Dictionary, at: Vector2, size_px: float = 26.0) -> void :
	Fx.anim(_fx, str(info["sig"]), at, info["col"], size_px, 0.55, {"grow": 0.35, "fade": 0.45, "add": true})





var _cond_on: Dictionary = {}
var _cond_seen: Dictionary = {}
const COND_GAP_MS: = 4000


func _cond_flash() -> void :
	if sim == null or hero == null or str(sim.st.get("phase", "")) == "dead":
		return
	var live: Dictionary = sim.live_conds()
	for s: String in live:
		var on: bool = live[s]
		if on and _cond_on.has(s) and not bool(_cond_on[s]) and Time.get_ticks_msec() - int(_cond_seen.get(s, -100000)) >= COND_GAP_MS:
			_cond_seen[s] = Time.get_ticks_msec()
			var from: String = s.get_slice(":", 0)
			if from in ["b", "u", "k", "d"]:
				_proc_fx(s.get_slice(":", 1).get_slice("#", 0), -1, from, "buff")
		_cond_on[s] = on




func _proc_fx(src: String, i: int, from: String, kind: = "") -> void :
	if hero == null:
		return
	var now: int = Time.get_ticks_msec()
	if now - int(_proc_seen.get(src, -100000)) < PROC_GAP_MS:
		return
	_proc_seen[src] = now
	var info: Dictionary = _proc_info(src, from)
	var col: Color = info["col"]
	var hh: float = hero.height
	var feet: Vector2 = hero.position
	var mid: Vector2 = feet + Vector2(0, - hh * 0.5)
	var ta: Variant = _enemy(i) if i >= 0 else null
	var big: bool = int(info["rar"]) >= 5
	match kind if kind != "" else str(info["kind"]):
		"st", "st_near":

			if ta != null:
				_glyph(info, ta.position + Vector2(0, - minf(ta.height, 96.0) - 14.0), 24.0)
				_status_strike(str(info["st"]), ta, col)
		"st_around", "st_all":

			var scol: Color = STATUS_COLORS.get(str(info["st"]), col)
			_glyph(info, feet + Vector2(0, - hh - 18.0), 30.0)
			Fx.anim(_under, "boss_wave", feet + Vector2(60.0, 6.0), scol, 300.0, 0.5, {"anchor": Vector2(0.3, 1.0)})
			for a: Variant in enemies:
				if a != null and is_instance_valid(a) and not a.dying:
					_status_strike(str(info["st"]), a, scol, 0.75, clampf((a.position.x - hero_x) / 900.0, 0.0, 0.3))
		"buff":

			_glyph(info, feet + Vector2(0, - hh - 18.0), 28.0)
			Fx.anim(_under, "circle_open", feet + Vector2(0, -2), col, 96.0, 0.5, {"h": 30.0, "add": true, "fade": 0.35})
		"heal", "heal_dmg":
			Fx.anim(_fx, "heal", feet + Vector2(0, 4), col.lerp(Color(0.5, 1.0, 0.6), 0.5), 64.0, 0.6, {"anchor": Vector2(0.5, 1.0)})
			_glyph(info, feet + Vector2(0, - hh - 18.0), 22.0)
		"crit":
			Fx.anim(_fx, "crit_pop", mid + Vector2(22, -8), col, 44.0, 0.3, {"add": true})
			_glyph(info, feet + Vector2(0, - hh - 18.0), 22.0)
		"cd":

			Fx.anim(_under, "circle_close", feet + Vector2(0, -2), col, 86.0, 0.5, {"h": 28.0, "add": true})
			_glyph(info, feet + Vector2(0, - hh - 18.0), 24.0)
		"recast", "cast":

			Fx.anim(_fx, "sigil", mid + Vector2(20, 0), col, 58.0, 0.45, {"add": true})
			_glyph(info, feet + Vector2(0, - hh - 18.0), 24.0)
		"mana", "mana_pct":

			var mcol: Color = col.lerp(Color(0.35, 0.6, 1.0), 0.6)
			Fx.anim(_under, "burst", feet + Vector2(0, -2), mcol, 84.0, 0.4, {"h": 26.0, "add": true})
			Fx.anim(_under, "jump_ring", feet + Vector2(0, -2), mcol, 60.0, 0.4, {"h": 18.0, "add": true, "delay": 0.1})
		"gold":
			if ta != null:
				Fx.anim(_fx, "crit_pop", _mid(ta), Color(1.0, 0.84, 0.3), 50.0, 0.35, {"add": true})
				Fx.burst(_fx, _mid(ta), Color(1.0, 0.84, 0.3), 14, 120.0, 320.0, 0.7, 3.0)
		"reflect":

			Fx.anim(_under, "burst", feet + Vector2(0, -2), col, 96.0, 0.3, {"h": 30.0, "add": true})
			if ta != null:
				Fx.anim(_fx, "trail_thrust", mid, col, 0.0, 0.22, {"to": _mid(ta), "h": 20.0, "add": true})
				Fx.anim(_fx, "block_spark", _mid(ta), col, 54.0, 0.28, {"delay": 0.12})
		"cull", "kill":
			if ta != null:
				Fx.anim(_fx, "slash", _mid(ta), col, 90.0, 0.3, {"flip_h": true})
				_glyph(info, ta.position + Vector2(0, - minf(ta.height, 96.0) - 14.0), 26.0)
		"revive":
			pass
		"dmg", "edmg":

			_glyph(info, feet + Vector2(0, - hh - 18.0), 30.0 if big else 22.0)
		_:
			_glyph(info, feet + Vector2(0, - hh - 18.0), 24.0)
			Fx.anim(_fx, "hit_spark", mid, col, 34.0, 0.24)
	if big:

		Fx.anim(_under, "circle_cast", feet + Vector2(0, -2), col, 120.0, 0.6, {"h": 38.0, "add": true})





func _status_strike(st: String, ta: Actor, col: Color, k: float = 1.0, wait: float = 0.0) -> void :
	var foot: = Vector2(ta.position.x, GROUND_Y + 3.0)
	var low: float = clampf(ta.height * 0.34, 16.0, 34.0) * k
	var wide: float = clampf(ta.half_width * 2.4, 30.0, 92.0) * k
	match st:
		"burn":
			Fx.anim(_fx, "st_burn", foot, Color.WHITE, wide, 0.5, {"anchor": BC, "h": low * 1.15, "loops": 2.0, "fade": 0.35, "delay": wait})
			if wait <= 0.0:
				Fx.burst(_fx, foot + Vector2(0, -6), C_EMBER, 5, 60.0, 160.0, 0.45, 2.0)
		"chill":
			Fx.anim(_fx, "st_freeze", foot, Color.WHITE, wide * 1.15, 0.5, {"anchor": BC, "h": low, "span": Vector2(0.0, 0.3), "fade": 0.4, "delay": wait})
		"frozen", "deepfreeze":
			Fx.anim(_fx, "st_freeze", foot, Color.WHITE, wide * 1.25, 0.6, {"anchor": BC, "h": low * 1.25, "span": Vector2(0.0, 0.42), "fade": 0.3, "delay": wait})
		"static":
			Fx.anim(_fx, "st_shock", foot, Color.WHITE, wide * 1.1, 0.42, {"anchor": BC, "h": low * 1.1, "loops": 2.5, "fade": 0.4, "delay": wait})
		"poison":
			Fx.anim(_fx, "st_poison", foot, Color.WHITE, wide, 0.6, {"anchor": BC, "h": low * 1.1, "loops": 1.5, "fade": 0.5, "delay": wait})

			if wait <= 0.0:
				Fx.burst(_fx, foot + Vector2(0, -5), C_VENOM, 7, 55.0, 260.0, 0.45, 2.2)
		"bleed", "rupture":
			var red: = Color(0.95, 0.16, 0.2)
			Fx.anim(_fx, "st_poison", foot, red, wide * 0.95, 0.5, {"anchor": BC, "h": low, "loops": 1.6, "fade": 0.5, "gray": 1, "delay": wait})
			if wait <= 0.0:
				Fx.burst(_fx, foot + Vector2(0, -8), red, 6, 50.0, 300.0, 0.4, 2.2)
		"sunder", "corrosion":

			Fx.anim(_fx, "block_spark", foot + Vector2( - wide * 0.2, - low * 0.5), Color(1.0, 0.86, 0.6), wide * 0.8, 0.3, {"delay": wait})
			Fx.anim(_under, "land_dust", foot, Color(0.72, 0.66, 0.58, 0.7), wide * 1.2, 0.4, {"anchor": BC, "delay": wait})
		"mark", "vulnerable":

			Fx.anim(_under, "circle_close", foot + Vector2(0, -2), col, wide * 1.5, 0.45, {"h": wide * 0.45, "add": true, "delay": wait})
		"stagger", "stun", "qstun", "dazed", "dizzy":
			Fx.anim(_under, "burst", foot + Vector2(0, -2), Color(1.0, 0.92, 0.4), wide * 1.4, 0.35, {"h": wide * 0.42, "add": true, "delay": wait})
		"blind":
			Fx.anim(_under, "land_dust", foot, Color(0.3, 0.26, 0.4, 0.85), wide * 1.4, 0.45, {"anchor": BC, "delay": wait})
		_:
			Fx.anim(_under, "burst", foot + Vector2(0, -2), STATUS_COLORS.get(st, col), wide * 1.3, 0.32, {"h": wide * 0.4, "add": true, "delay": wait})



func _proc_hit(src: String, from: String, a: Actor, type: String) -> void :
	if src == "k_guard" or src == "k_skewer":
		_knight_proc(src, a)
		return
	var at: Vector2 = _mid(a)
	var foot: = Vector2(a.position.x, GROUND_Y + 2.0)
	var tcol: Color = TYPE_COLORS.get(type, Color.WHITE)
	var n: int = absi(src.hash()) % 3
	var big: float = 1.0
	if from == "b" or from == "u":
		var info: Dictionary = _proc_info(src, from)
		big = 1.0 + 0.18 * maxf(0.0, float(int(info["rar"]) - 3))
	var now: int = Time.get_ticks_msec()
	if now - int(_proc_seen.get("hit:" + src, -100000)) < 120:

		_impact(at, type, 0.7, false)
		return
	_proc_seen["hit:" + src] = now
	match type:
		"fire":
			if n == 0:
				Fx.anim(_fx, "pillar", foot, C_FIRE, 54.0 * big, 0.42, {"anchor": Vector2(0.5, 1.0), "h": 150.0 * big, "add": true})
			elif n == 1:
				Fx.anim(_fx, "blast", at, C_FIRE, 84.0 * big, 0.5)
			else:
				Fx.anim(_fx, "meteor", foot + Vector2(-26.0 * big, 0), C_FIRE, 110.0 * big, 0.55, {"anchor": Vector2(0.5, 1.0)})
			Fx.burst(_fx, at, C_EMBER, 8, 110.0, 200.0, 0.6, 2.6)
		"cold":
			if n == 0:
				Fx.anim(_fx, "eruption", foot, C_ICE, 96.0 * big, 0.6, {"anchor": Vector2(0.5, 1.0), "fade": 0.25})
			elif n == 1:
				Fx.anim(_fx, "nova", at, C_ICE, 80.0 * big, 0.45)
				Fx.shards(_fx, at, C_FROST, 34.0, 7, 0.4)
			else:
				Fx.anim(_fx, "pillar", foot, C_ICE, 46.0 * big, 0.42, {"anchor": Vector2(0.5, 1.0), "h": 140.0 * big, "add": true})
		"lightning":

			if n == 0:
				Fx.anim(_fx, "st_shock", foot, Color.WHITE, 62.0 * big, 0.34, {"anchor": Vector2(0.5, 1.0), "h": 30.0 * big, "loops": 2.5, "fade": 0.4})
				Fx.anim(_under, "burst", foot + Vector2(0, -2), C_STORM, 84.0 * big, 0.32, {"h": 26.0 * big, "add": true})
			elif n == 1:
				Fx.anim(_fx, "chain", foot, C_STORM, 60.0 * big, 0.4, {"anchor": Vector2(0.5, 1.0), "h": 34.0 * big})
			else:
				Fx.lightning(_fx, hero.position + Vector2(18, - hero.height * 0.6), foot + Vector2(0, -6), C_STORM, 0.2)
				Fx.anim(_fx, "st_shock", foot, Color.WHITE, 58.0 * big, 0.26, {"anchor": Vector2(0.5, 1.0), "h": 28.0 * big})
		"poison":
			if n == 0:
				Fx.anim(_fx, "boom", at, C_VENOM, 76.0 * big, 0.5)
			elif n == 1:
				Fx.anim(_fx, "eruption", foot, C_VENOM, 80.0 * big, 0.55, {"anchor": Vector2(0.5, 1.0), "fade": 0.25, "h": 60.0})
			else:
				Fx.anim(_fx, "vortex", at, C_VENOM, 70.0 * big, 0.5, {"span": Vector2(0.0, 0.7), "fade": 0.3})
		"arcane":
			if n == 0:
				Fx.anim(_fx, "nova", at, C_ARCANE, 84.0 * big, 0.45)
			elif n == 1:
				Fx.anim(_fx, "pillar", foot, C_ARCANE, 44.0 * big, 0.42, {"anchor": Vector2(0.5, 1.0), "h": 150.0 * big, "add": true})
			else:
				Fx.anim(_fx, "sigil", at, C_ARCANE, 70.0 * big, 0.5, {"add": true})
		_:
			if from == "b" and str(BlessData.BLESSINGS.get(src, {}).get("school", "")) == "stone":

				Fx.anim(_fx, "eruption", foot, C_EARTH, 110.0 * big, 0.55, {"anchor": Vector2(0.5, 1.0), "fade": 0.25})
				Fx.anim(_under, "land_dust", foot, Color(0.7, 0.6, 0.5, 0.8), 90.0 * big, 0.4, {"anchor": Vector2(0.5, 1.0)})
				shake(1.5)
			elif n == 0:
				Fx.anim(_fx, "slash", at, Color(1.0, 0.9, 0.72), 80.0 * big, 0.3, {"flip_h": true})
			elif n == 1:
				Fx.anim(_fx, "trail_chop", at + Vector2(0, -6), Color(0.86, 0.92, 1.0), 0.0, 0.26, {"h": 110.0 * big})
			else:
				Fx.anim(_fx, "spark", at, Color(1.0, 0.9, 0.6), 70.0 * big, 0.3, {"add": true})
	if big > 1.3:
		shake(2.0)




func _aura_release_fx(k: String, g: int) -> void :
	if hero == null:
		return
	var feet: Vector2 = hero.position
	var hh: float = hero.height
	if _wyrm != null and is_instance_valid(_wyrm):
		_wyrm.release(k, g)
	match k:
		"scale":
			Fx.dome(_fx, feet + Vector2(0, -2), C_BRONZE, 48.0 + g * 4.0, hh + 10.0 + g * 3.0, 0.7)
			Fx.shards(_fx, feet + Vector2(0, - hh * 0.5), C_GOLD, 50.0, 8 + g * 2, 0.55)
		"fervor":
			Fx.rays(_fx, feet + Vector2(0, - hh * 0.5), AURA_FX_COL["fervor"], 60.0 + g * 6.0, 12, 0.45)
			Fx.sparks(_fx, feet + Vector2(0, - hh * 0.5), Color(1.0, 0.95, 0.7), 40.0, 10 + g * 2, 0.45)
		"blood":
			_fa("heal", feet + Vector2(0, - hh * 0.45), C_CRIMSON, 90.0 + g * 10.0, 0.6)
			Fx.rise(_fx, feet, C_CRIMSON, 30.0 + g * 4.0, hh + 20.0, 0.7)
	if g >= 3:
		float_text(L.t("wb_release", [g]), feet + Vector2(0, - hh - 30), Color("ffb070"), 13, 16.0, 0.9, true)


const AURA_FX_COL: = {"ember": Color(1.0, 0.35, 0.1), "scale": Color(0.8, 0.72, 0.55), "blood": Color(0.85, 0.1, 0.35), 
	"torment": Color(0.75, 0.82, 1.0), "dread": Color(0.55, 0.3, 0.85), "fervor": Color(1.0, 0.8, 0.35)}



func _aura_switch_fx(k: String) -> void :
	if hero == null:
		return
	var col: Color = AURA_FX_COL.get(k, C_FIRE)
	var feet: Vector2 = hero.position
	Fx.rise(_fx, feet, col, 34.0, hero.height + 26.0, 0.55)
	Fx.sparks(_fx, feet + Vector2(0, - hero.height * 0.4), col.lightened(0.3), 28.0, 10, 0.4)
	Sfx.play("ab_wb_" + {"ember": "ember", "scale": "scales", "blood": "blood"}.get(k, k), 0.03)
	if _wyrm != null and is_instance_valid(_wyrm):
		_wyrm.flare(0.7)


func _phoenix_fx() -> void :
	if hero == null:
		return
	var feet: Vector2 = hero.position
	Fx.anim(_under, "ritual", feet + Vector2(0, 6), C_FIRE, 170.0, 0.9, {"anchor": Vector2(0.5, 1.0)})
	Fx.anim(_fx, "pillar", feet + Vector2(0, 2), C_GOLD, 70.0, 0.6, {"anchor": Vector2(0.5, 1.0), "h": GROUND_Y - 10.0, "add": true})
	Fx.anim(_fx, "blast", feet + Vector2(0, - hero.height * 0.5), C_FIRE, 150.0, 0.6, {"delay": 0.1})
	Fx.burst(_fx, feet + Vector2(0, - hero.height * 0.5), C_EMBER, 30, 220.0, -60.0, 1.0, 3.0)
	shake(5.0)
	flash(C_FIRE, 0.16)



func _zone_at(id: String) -> int:
	var at: = 0
	for z: Dictionary in sim.st["zones"]:
		if str(z["id"]) == id:
			at = int(z["at"])
	return at




func _look(id: String, hits: Array, tick: bool, ev: Dictionary) -> bool:

	var src: String = str(Defs.ABILITIES.get(id, {}).get("src", ""))
	if src != "":
		_ally_cast_id = id
		var shown: bool = _look(src, hits, tick, ev)
		_ally_cast_id = ""
		if shown:
			var tgt: Vector2 = _mid(_kt[0]) if not _kt.is_empty() else Vector2(hero_x + 120.0, GROUND_Y - 30.0)
			var ecol2: Color = TYPE_COLORS.get(str(Defs.ABILITIES[id]["type"]), C_ARCANE)
			Fx.sparks(_fx, tgt, ecol2, 24.0, 7, 0.22)
			Fx.ring(_fx, tgt, ecol2, 20.0, 0.22)
		return shown
	var fx: = _fx
	var mid: = _kmid
	var mz: = _kmz
	var front: = _kfront
	var c: = _kc
	var feet: = hero.position
	var hh: = hero.height
	var t0: Vector2 = _mid(_kt[0]) if not _kt.is_empty() else Vector2(hero_x + 120.0, GROUND_Y - 30.0)
	var f0: Vector2 = Vector2(t0.x, GROUND_Y)
	var reach: = clampf(_kfar - hero_x + 20.0, 70.0, 180.0)
	var spent: int = int(ev.get("spent", 0))
	var ecol: Color = TYPE_COLORS.get(str(ev.get("k", "")), C_ARCANE)
	match id:

		"k_hew":
			if ev.get("nth", false):

				_fa("trail_chop", t0 + Vector2(-8, - hh * 0.35), C_GOLD, 0.0, 0.24, {"h": hh * 1.9})
				Fx.slash(fx, front + Vector2(2, -8), C_GOLD, 50.0, -125.0, 55.0, 0.2)
				Fx.ring(fx, f0 + Vector2(0, -2), C_STEEL, 46.0, 0.3, 0.26)
				Fx.smoke(_under, f0 + Vector2(0, -4), C_DUST, 5, 22.0, 18.0, 0.5, 0.9)
				shake(2.0)
			else:
				Fx.slash(fx, front, C_STEEL, 38.0, -95.0, 35.0, 0.16)
				Fx.sparks(fx, t0, C_STEEL, 18.0, 4, 0.16)
		"k_rivet":

			Fx.streak(fx, mid + Vector2(4, 2), t0, C_STEEL, 7.0, 0.16)
			Fx.sparks(fx, t0, C_GOLD, 26.0, 6, 0.22)
			Fx.ring(fx, t0, C_EARTH, 14.0, 0.2)
			Fx.knives(fx, t0, C_EARTH, 30.0, 3, 0.3, -70.0, 20.0)
		"k_arc":
			var ap: = Vector2(hero_x + 4.0, GROUND_Y - hh * 0.4)
			Fx.slash(fx, ap, C_STEEL, reach, -42.0, 42.0, 0.2)
			Fx.slash(fx, ap, Color(C_STEEL, 0.5), reach * 0.8, 52.0, -32.0, 0.26).t = -0.25
			Fx.ring(fx, Vector2(hero_x + reach * 0.5, GROUND_Y - 2), C_STEEL, reach * 0.62, 0.26, 0.24)
			if _kt.size() >= 3:

				Fx.glow(fx, ap + Vector2(reach * 0.6, 0), C_GOLD, 40.0, 0.28)
		"k_kindle":
			Fx.slash(fx, front, C_EMBER, 40.0, -70.0, 60.0, 0.18)
			Fx.slash(fx, front + Vector2(3, 0), C_FIRE, 30.0, -50.0, 40.0, 0.24)
			_fa("st_burn", Vector2(t0.x, GROUND_Y + 2.0), Color.WHITE, 46.0, 0.5, {"anchor": BC, "fade": 0.3})
			Fx.burst(fx, t0, C_EMBER, 6, 70.0, -60.0, 0.5, 2.0)
		"k_split":

			var pw: = 1.0 + spent * 0.14
			var scol: = C_STEEL.lerp(C_RESOLVE, spent / 5.0)
			_fa("trail_chop", t0 + Vector2(-6, - hh * 0.4), scol, 0.0, 0.24, {"h": hh * 2.0 * pw})
			Fx.slash(fx, front + Vector2(0, -10), C_GOLD, 54.0 * pw, -140.0, 60.0, 0.22)
			_kdelay = 0.06
			_later(0.06, func() -> void :
				Fx.rays(fx, t0, scol, 34.0 * pw, 6 + spent * 2, 0.3)
				if spent > 0:
					_fa("eruption", f0 + Vector2(6, 5), C_RESOLVE, 70.0 * pw, 0.5, {"anchor": BC, "h": 30.0 + 8.0 * spent, "fade": 0.25})
				Fx.smoke(_under, f0 + Vector2(0, -4), C_DUST, 4 + spent, 20.0 * pw, 20.0, 0.6, 1.0)
				shake(1.5 + spent * 0.6))
		"k_tremor":

			var tr: = clampf(_dist_x(35.0) - hero_x, 90.0, 190.0)
			var hit_p: = Vector2(hero_x + 22.0, GROUND_Y - 2)
			Fx.streak(fx, mid + Vector2(10, -24), hit_p, C_EARTH, 10.0, 0.12)
			_kdelay = 0.1
			_later(0.1, func() -> void :
				_fa("eruption", hit_p + Vector2(tr * 0.45, 5), C_EARTH, tr * 1.25, 0.62, {"anchor": BC, "h": 74.0, "fade": 0.25})
				_fu("boss_wave", hit_p + Vector2(tr * 0.1, 8), C_EARTH, tr * 1.5, 0.5, {"anchor": Vector2(0.3, 1.0), "h": 46.0})
				Fx.ring(fx, hit_p, C_EARTH, tr, 0.4, 0.26)
				Fx.ring(fx, hit_p, C_GOLD, tr * 0.6, 0.3, 0.26)
				Fx.knives(fx, hit_p + Vector2(0, -6), C_EARTH, tr * 0.5, 9, 0.45, -160.0, -20.0)
				Fx.smoke(_under, hit_p + Vector2(tr * 0.3, -4), C_DUST, 10, tr * 0.5, 30.0, 0.8, 1.2)
				shake(4.0))
		"k_tempest":

			var sr: = _spin_radius()
			if ev.get("end", false):

				Fx.ring(fx, feet + Vector2(0, -3), C_GOLD, sr * 1.35, 0.42, 0.26)
				Fx.ring(fx, feet + Vector2(0, -3), C_STEEL, sr * 0.9, 0.3, 0.26)
				_fa("nova", feet + Vector2(0, - hh * 0.4), C_STEEL, sr * 2.2, 0.45, {"h": sr * 0.9})
				Fx.knives(fx, feet + Vector2(0, -10), C_STEEL, sr, 12, 0.4, 180.0, 360.0)
				Fx.smoke(_under, feet + Vector2(0, -4), C_DUST, 12, sr * 0.7, 32.0, 0.9, 1.3)
				shake(4.5)
				flash(C_STEEL, 0.07)
			elif tick:

				var turn: bool = (Time.get_ticks_msec() / 150) % 2 == 0
				_fa("arc_short", mid + Vector2(0, 4), C_STEEL.lerp(C_GOLD, 0.25), sr * 1.5, 0.24, {"h": sr * 0.62, "rot": 0.5 if turn else PI + 0.5, "span": Vector2(0.2, 1.0)})
				Fx.ring(fx, feet + Vector2(0, -3), C_STEEL, sr * 1.05, 0.26, 0.26)
				Fx.smoke(_under, feet + Vector2(0, -4), C_DUST, 2, sr * 0.5, 16.0, 0.45, 0.8)
			else:
				Fx.rays(fx, mid, C_STEEL, sr * 0.8, 10, 0.3)
				Fx.glow(fx, mid, C_STEEL, sr * 0.55, 0.3)
				shake(2.0)
		"k_oath":

			var far_x: = maxf(_kfar + 60.0, _dist_x(70.0))
			var wh: = 50.0
			Fx.wave(fx, Vector2(hero_x + 20.0, GROUND_Y), Vector2(far_x, GROUND_Y), C_FIRE, wh, 0.55)
			Fx.wave(fx, Vector2(hero_x + 6.0, GROUND_Y), Vector2(far_x - 30.0, GROUND_Y), C_EMBER, wh * 0.6, 0.6).t = -0.12
			Fx.glow(fx, mid, C_FIRE, 60.0, 0.4)
			Fx.rune(fx, feet + Vector2(0, -2), C_FIRE, 50.0, 0.8)
			flash(C_FIRE, 0.1)
			shake(3.0)
			for k in hits.size():
				var oa: Variant = _enemy(int(hits[k][0]))
				_khit_wait.append(clampf((oa.position.x - hero_x) / maxf(1.0, far_x - hero_x), 0.0, 1.0) * 0.4 if oa != null else 0.0)
		"k_banner":

			var bp: = feet + Vector2(-30.0, 0)
			Fx.streak(fx, bp + Vector2(0, - hh - 60.0), bp, C_RESOLVE, 8.0, 0.16)
			_fu("ritual", bp + Vector2(0, 8), C_RESOLVE, 150.0, 0.8, {"anchor": BC})
			Fx.ring(fx, bp + Vector2(0, -2), C_RESOLVE, 80.0, 0.45, 0.26)
			Fx.ring(fx, bp + Vector2(0, -2), C_GOLD, 46.0, 0.3, 0.26)
			Fx.smoke(_under, bp + Vector2(0, -4), C_DUST, 5, 16.0, 18.0, 0.5, 0.9)
		"r_quarry":

			var shown_q: bool = _look("r_dead", hits, tick, ev)
			for a: Actor in _kt:
				Fx.reticle(fx, a.position + Vector2(0, - minf(a.height, 96.0) * 0.55), C_CRIMSON, 26.0, 0.9)
				Fx.sigil(fx, a.position + Vector2(0, - minf(a.height, 96.0) - 16.0), C_CRIMSON, 9.0, 1, 0.9)
			return shown_q
		"a_hemo":

			var shown_h: bool = _look("a_rupture", hits, tick, ev)
			for a: Actor in _kt:
				Fx.burst(fx, _mid(a), C_BLOOD, 16, 140.0, 260.0, 0.6, 2.6)
				Fx.glow(fx, _mid(a), C_BLOOD, 34.0, 0.3)
			return shown_h
		"a_dance":
			Fx.slash(fx, mid, C_CRIMSON, 40.0, -150.0, 150.0, 0.3)
			Fx.slash(fx, mid, C_STEEL, 32.0, 30.0, 330.0, 0.34).t = -0.1
			Fx.ring(fx, feet + Vector2(0, -2), C_CRIMSON, 44.0, 0.35, 0.26)
		"mk_rising":
			var shown_r: bool = _look("mk_fist", hits, tick, ev)
			if hits.size() > 1:
				Fx.ring(fx, t0, C_EARTH, 34.0, 0.3, 0.5)
				Fx.rays(fx, t0, C_GOLD, 30.0, 8, 0.25)
			return shown_r
		"mk_pendulum":
			if ev.get("nth", false):
				return _look("mk_fissure", hits, tick, ev)
			return _look("mk_shatter", hits, tick, ev)
		"m_surge":
			var shown_m: bool = _look("m_clap", hits, tick, ev)
			var pw: = clampf(float(spent) / 40.0, 0.2, 1.8)
			Fx.glow(fx, t0, C_BOLT, 40.0 + 40.0 * pw, 0.4)
			Fx.rays(fx, t0, C_STORM, 40.0 + 30.0 * pw, 10 + int(8.0 * pw), 0.35)
			if spent >= 30:
				flash(C_BOLT, 0.06)
				shake(2.0 + pw * 2.0)
			return shown_m
		"m_sling":
			if hits.size() >= 4:
				for a: Actor in _kt:
					Fx.shot(fx, mz, _mid(a), C_BOLT, 3.0, 0, 0.12)
					Fx.sparks(fx, _mid(a), C_BOLT, 18.0, 5, 0.2)
				Fx.glow(fx, mz, C_BOLT, 26.0, 0.25)
				return true
			Fx.shot(fx, mz, t0, C_BOLT, 2.5, 0, 0.1)
			Fx.sparks(fx, t0, C_STORM, 14.0, 4, 0.16)
		"el_release":
			return _look("el_conflux", hits, tick, ev)
		"el_twin":
			var cols: Array = [C_FIRE, C_ICE] if not ev.get("nth", false) else [C_BOLT, C_VENOM]
			for k in mini(2, _kt.size()):
				Fx.shot(fx, mz, _mid(_kt[k]), cols[k], 3.0, 0, 0.12)
				Fx.sparks(fx, _mid(_kt[k]), cols[k], 16.0, 5, 0.2)
			if _kt.size() == 1:
				Fx.shot(fx, mz + Vector2(0, -6), _mid(_kt[0]), cols[1], 3.0, 0, 0.14)
		"k_guard":

			Fx.slash(fx, front + Vector2(-10, -6), C_STEEL, 34.0, -85.0, 85.0, 0.22)
			Fx.glow(fx, front + Vector2(-8, -8), C_STEEL, 30.0, 0.3)
			Fx.ring(fx, feet + Vector2(0, -2), C_STEEL, 42.0, 0.32, 0.26)
			Fx.sparks(fx, front + Vector2(-6, -10), Color(1.0, 0.95, 0.8), 24.0, 9, 0.25)
		"k_windup":

			var wp: = 1.0 + spent * 0.12
			_fa("trail_chop", t0 + Vector2(-6, - hh * 0.45), C_EMBER, 0.0, 0.28, {"h": hh * 2.3 * wp})
			Fx.slash(fx, front + Vector2(0, -16), C_GOLD, 64.0 * wp, -165.0, 70.0, 0.26)
			Fx.slash(fx, front + Vector2(2, -12), Color(1.0, 0.95, 0.8, 0.8), 52.0 * wp, -150.0, 60.0, 0.2)
			_kdelay = 0.09
			_later(0.09, func() -> void :
				_fa("eruption", f0 + Vector2(6, 5), C_RESOLVE, 110.0 * wp, 0.55, {"anchor": BC, "h": 64.0 + 6.0 * spent, "fade": 0.25})
				Fx.ring(fx, f0 + Vector2(0, -2), C_GOLD, 92.0 * wp, 0.42, 0.26)
				Fx.ring(fx, f0 + Vector2(0, -2), C_EMBER, 60.0 * wp, 0.32, 0.26)
				Fx.rays(fx, t0, C_EMBER, 52.0 * wp, 16, 0.35)
				Fx.knives(fx, f0 + Vector2(0, -6), C_EARTH, 70.0 * wp, 10, 0.45, -160.0, -20.0)
				Fx.burst(fx, t0, C_EMBER, 18, 160.0, 120.0, 0.7, 2.6)
				Fx.smoke(_under, f0 + Vector2(0, -4), C_DUST, 12, 60.0 * wp, 30.0, 0.9, 1.3)
				shake(4.0 + spent * 0.4)
				flash(C_EMBER, 0.07))
		"k_knell":

			Fx.streak(fx, mid + Vector2(6, -28), t0 + Vector2(0, -4), C_BRONZE, 8.0, 0.12)
			Fx.ring(fx, t0, C_BRONZE, 20.0, 0.28, 0.6)
			Fx.sparks(fx, t0, C_GOLD, 22.0, 6, 0.2)
		"k_skewer":

			var sx: float = clampf(_kfar - hero_x + 30.0, 100.0, 210.0)
			var tip: = Vector2(hero_x + sx, mz.y + 2.0)
			Fx.streak(fx, mz + Vector2(-12, 0), tip, C_STEEL, 8.0, 0.16)
			Fx.streak(fx, mz + Vector2(-4, 0), tip + Vector2(16, 0), Color.WHITE, 2.5, 0.12)
			Fx.glow(fx, tip, C_STEEL, 22.0, 0.2)
			for a: Actor in _kt:
				Fx.sparks(fx, _mid(a), Color(0.95, 0.42, 0.38), 20.0, 5, 0.22)
				Fx.sigil(fx, a.position + Vector2(0, - minf(a.height, 96.0) - 14.0), Color(0.95, 0.42, 0.38), 7.0, 1, 0.6)
		"k_aegis":
			Fx.dome(fx, feet, C_GOLD, 44.0, hh + 20.0, 0.5)
			Fx.rune(fx, feet + Vector2(0, -2), C_GOLD, 48.0, 0.8)
		"aegis":

			_fa("ward_break", feet + Vector2(0, 2), C_GOLD, 104.0, 0.45, {"anchor": BC, "h": hh + 34.0})
			_fa("blast", mid, Color(C_FIRE, 0.72), 128.0, 0.5, {"delay": 0.08, "span": Vector2(0.0, 0.8), "fade": 0.3})
			Fx.ring(fx, feet + Vector2(0, -3), C_FIRE, 130.0, 0.4, 0.26)
			Fx.burst(fx, mid, C_EMBER, 22, 190.0, 40.0, 0.8, 3.0)
			Fx.glow(fx, mid, C_FIRE, 76.0, 0.38)
			shake(3.0)
			flash(C_FIRE, 0.08)
		"k_leash":

			var hook_out: = Vector2(maxf(_kfar + 8.0, hero_x + 150.0), mz.y)
			var steel: = Color(0.78, 0.82, 0.9)
			var ch: = Fx.chain(fx, mz, steel, 0.62)
			var ctw: = ch.create_tween()
			ctw.tween_property(ch, "to", hook_out, 0.12)
			ctw.tween_interval(0.05)
			ctw.tween_property(ch, "to", mz + Vector2(34, 0), 0.3).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
			_kdelay = 0.12
			var hooked: Array = _kt.duplicate()
			var hold_ms: int = Time.get_ticks_msec() + 170
			for a: Actor in hooked:
				a.set_meta("hold_until", hold_ms)
			_later(0.12, func() -> void :
				for a: Variant in hooked:
					if is_instance_valid(a):
						Fx.sparks(fx, _mid(a), Color(1.0, 0.95, 0.8), 34.0, 8, 0.25)
						Fx.sigil(fx, a.position + Vector2(0, - minf(a.height, 96.0) - 16.0), C_STEEL, 9.0, 1, 0.7))
			_later(0.17, func() -> void :
				var places: Dictionary = _enemy_places()
				for i: int in places:
					var a: Actor = enemies[i]
					if not hooked.has(a):
						continue
					var from_x: float = a.position.x
					a.target_x = float(places[i][0])
					Fx.streak(fx, Vector2(from_x, mz.y), Vector2(a.target_x, mz.y), C_STEEL, 9.0, 0.34)
					Fx.smoke(_under, Vector2((from_x + a.target_x) * 0.5, GROUND_Y - 4), C_DUST, 5, absf(from_x - a.target_x) * 0.5, 16.0, 0.6, 0.9))
			_later(0.42, func() -> void :
				Fx.ring(fx, Vector2(hero_x + 50.0, GROUND_Y - 2), C_STEEL, 90.0, 0.32, 0.26)
				shake(2.5))
		"k_leap":

			var land: = Vector2(clampf(c.x, hero_x + 60.0, hero_x + 300.0), GROUND_Y)
			var way: = minf(land.x - hero_x - 30.0, 280.0)
			for k in 3:
				_ghost(0.0, Color(C_STEEL, 0.45), 0.28 + k * 0.06, way * (0.25 + k * 0.2) * -1.0)
			hero.leap_arc(18.0, 92.0, 0.36)
			_pan( - way, 0.36)
			Sfx.play("dash")
			Fx.smoke(_under, feet + Vector2(0, -4), C_DUST, 8, 30.0, 22.0, 0.6, 1.0)
			var land2: = Vector2(hero_x + 48.0, GROUND_Y)
			_kdelay = 0.34
			_later(0.34, func() -> void :
				Fx.ring(fx, land2 + Vector2(0, -2), C_STEEL, 150.0, 0.45, 0.26)
				Fx.ring(fx, land2 + Vector2(0, -2), C_GOLD, 90.0, 0.32, 0.26)
				Fx.crack(fx, land2 + Vector2(-70, -1), land2 + Vector2(80, -1), Color(1.0, 0.72, 0.4), 0.7)
				_fa("boom", land2 + Vector2(0, -26), C_EARTH, 150.0, 0.5)
				_fa("eruption", land2 + Vector2(0, 5), C_EARTH, 170.0, 0.6, {"anchor": BC, "h": 64.0, "fade": 0.25})
				Fx.smoke(_under, land2 + Vector2(0, -4), C_DUST, 14, 70.0, 36.0, 0.9, 1.4)
				shake(5.5)
				flash(C_STEEL, 0.08))
		"k_stand":
			Fx.rune(fx, feet + Vector2(0, -2), C_CRIMSON, 56.0, 1.0)
			Fx.rise(fx, feet, C_CRIMSON, 40.0, hh + 20.0, 0.8)
			Fx.rays(fx, mid, C_GOLD, 70.0, 10, 0.36)
			shake(2.5)
			flash(C_CRIMSON, 0.09)
		"k_exec":

			Fx.reticle(fx, t0, C_CRIMSON, 16.0, 0.3)
			_fa("trail_chop", t0 + Vector2(0, -30), C_STEEL, 0.0, 0.2, {"h": 210.0})
			_kdelay = 0.1
			_later(0.1, func() -> void :
				_fa("slash", t0, C_CRIMSON, 120.0, 0.32, {"flip_h": true})
				_fa("boom", t0, C_BLOOD, 80.0, 0.45)
				Fx.burst(fx, t0, C_BLOOD, 14, 130.0, 300.0, 0.5, 3.0)
				Fx.ring(fx, f0 + Vector2(0, -2), C_CRIMSON, 50.0, 0.3, 0.26)
				shake(3.0))

		"r_quick":
			Fx.shot(fx, mz, t0, C_GOLD, 3.0, 1, 0.09)
		"r_split":

			Fx.shot(fx, mz, t0, C_EARTH.lerp(Color.WHITE, 0.3), 3.5, 1, 0.09)
			_kdelay = 0.08
			_kstag = 0.07
			for k in range(1, _kt.size()):
				var pa: Vector2 = _mid(_kt[k - 1])
				var pb: Vector2 = _mid(_kt[k])
				_later(0.08 + (k - 1) * 0.07, func() -> void :
					Fx.knives(fx, pa, C_EARTH, 22.0, 4, 0.25)
					Fx.shot(fx, pa, pb, C_EARTH, 2.5, 2, 0.07))
		"r_thorn":
			Fx.shot(fx, mz, t0, C_VENOM, 3.5, 1, 0.1)
			_kdelay = 0.09
			_later(0.09, func() -> void :
				Fx.knives(fx, t0, C_VENOM, 20.0, 5, 0.3, 120.0, 240.0)
				Fx.smoke(fx, t0, Color(0.4, 0.75, 0.25, 0.35), 3, 8.0, 14.0, 0.5, 0.6))
		"r_gale":

			var gx: = maxf(_kfar + 110.0, hero_x + 330.0)
			for k in 3:
				Fx.streak(fx, mz + Vector2(0, (k - 1) * 13.0), Vector2(gx, mz.y + (k - 1) * 20.0), Color(C_WIND, 0.55), 9.0 - absf(k - 1.0) * 3.0, 0.3).t = -0.08 * absf(k - 1.0)
			_fa("dash_wind", mz + Vector2(10, 0), C_WIND, gx - hero_x, 0.4, {"anchor": Vector2(1.0, 0.5), "flip_h": true, "h": 84.0})
			Fx.shot(fx, mz, Vector2(gx, mz.y), C_WIND.lerp(Color.WHITE, 0.4), 4.5, 1, 0.16)
			Fx.smoke(_under, Vector2((hero_x + gx) * 0.5, GROUND_Y - 4), C_DUST, 8, (gx - hero_x) * 0.4, 14.0, 0.6, 0.9)
		"r_dead":

			Fx.reticle(fx, t0, C_GOLD, 20.0, 0.36)
			Fx.glow(fx, mz, C_GOLD, 26.0, 0.3)
			_kdelay = 0.16
			_later(0.16, func() -> void :
				var through: = t0 + Vector2(90.0, 0)
				Fx.beam(fx, mz, through, C_GOLD, 3.0, 0.16)
				Fx.streak(fx, mz, through, Color(1.0, 0.96, 0.8), 6.0, 0.22)
				Fx.rays(fx, t0, C_GOLD, 40.0, 8, 0.3)
				shake(2.0))
		"r_keg":
			if tick:

				var kp: = Vector2(c.x, GROUND_Y - 12.0)
				_fa("blast", kp + Vector2(0, -22), C_FIRE, 210.0, 0.6)
				_fa("boom", kp + Vector2(0, -10), C_EMBER, 120.0, 0.5, {"delay": 0.05})
				Fx.ring(fx, Vector2(c.x, GROUND_Y - 2), C_FIRE, 110.0, 0.4, 0.26)
				Fx.knives(fx, kp, Color(0.7, 0.5, 0.3), 90.0, 8, 0.45, 190.0, 350.0)
				Fx.smoke(fx, kp, Color(0.25, 0.22, 0.2, 0.5), 10, 34.0, 44.0, 1.1, 1.5)
				Fx.burst(fx, kp, C_EMBER, 22, 170.0, 260.0, 0.8, 3.0)
				shake(5.0)
				flash(C_FIRE, 0.1)
			else:


				Fx.toss(fx, mz + Vector2(0, -6.0), f0 + Vector2(0, -10), "keg", 15.0, 34.0, 9.0, 0.3)
		"r_hail":

			_kstag = 0.035
			for k in hits.size():
				var ha: Variant = _enemy(int(hits[k][0]))
				if ha == null:
					continue
				var hp: Vector2 = _mid(ha) + Vector2(randf_range(-6, 6), randf_range(-10, 10))
				var lift: = Vector2(0, -8.0 - (k % 4) * 9.0)
				_later(k * 0.035, func() -> void :
					Fx.shot(fx, mz + lift, hp, C_GOLD, 2.6, 1, 0.08))
			Fx.sparks(fx, mz, C_GOLD, 22.0, 6, 0.3)
		"r_sting":

			var mid_p: = mz.lerp(t0, 0.5) + Vector2(0, -18.0)
			Fx.shot(fx, mz, mid_p, C_VENOM, 4.0, 0, 0.07)
			_later(0.07, func() -> void :
				Fx.shot(fx, mid_p, t0, C_VENOM, 4.0, 0, 0.07))
			_kdelay = 0.14
			_later(0.14, func() -> void :
				Fx.sigil(fx, t0 + Vector2(0, -34.0), C_VENOM, 10.0, 2, 0.6)
				_fa("vortex", t0, C_VENOM, 96.0, 0.5, {"span": Vector2(0.0, 0.7), "fade": 0.3})
				Fx.burst(fx, t0, C_VENOM, 20, 130.0, 60.0, 0.7, 3.0)
				Fx.glow(fx, t0, C_VENOM, 40.0, 0.3))
		"r_snare":

			Fx.comet(fx, mz + Vector2(0, -30.0), f0 + Vector2(0, -4), C_STEEL, 3.0, 0.16)
			_kdelay = 0.15
			_later(0.15, func() -> void :
				Fx.spikes(fx, f0, C_STEEL, 76.0, 22.0, 9, 0.9, true)
				_fu("sigil", f0 + Vector2(0, -2), C_GOLD, 120.0, 0.9, {"h": 38.0, "add": true})
				for a: Variant in _kt:
					if is_instance_valid(a):
						Fx.sigil(fx, a.position + Vector2(0, - minf(a.height, 96.0) - 16.0), C_GOLD, 8.0, 1, 0.7))
		"r_hawk":
			if tick:
				_allies_attack(_ally_cast_id if _ally_cast_id != "" else id)

				for a: Actor in _kt:
					Fx.stoop(fx, hero.position + Vector2(10.0, - hh - 34.0), _mid(a) + Vector2(-4, -8), HAWK_COL, 0.42)
				_kdelay = 0.22
				_later(0.22, func() -> void :
					for a: Variant in _kt:
						if is_instance_valid(a):
							Fx.feathers(fx, a.position + Vector2(0, -6), HAWK_COL.lightened(0.3), 16.0, minf(a.height, 96.0), 3, 0.8)
							Fx.reticle(fx, _mid(a), C_GOLD, 12.0, 0.3))
			else:
				Fx.rise(fx, feet, C_GOLD, 26.0, hh + 30.0, 0.6)
				Fx.feathers(fx, feet + Vector2(0, -4), HAWK_COL.lightened(0.3), 34.0, hh + 50.0, 7, 1.0)

		"k_squire", "r_ballista", "m_imps", "a_shades", "mk_spirits", "el_wisps":
			if not tick:
				_flash_summon(_ally_cast_id if _ally_cast_id != "" else id, id)
		"k_legion", "r_bear", "m_colossus", "a_ravens":
			var acol: Color = ALLY_COL.get(str(Defs.ABILITIES[id]["type"]), C_STEEL)
			if tick:
				_allies_attack(_ally_cast_id if _ally_cast_id != "" else id)
				for a: Actor in _kt:
					match id:
						"m_imps", "el_wisps":
							Fx.streak(fx, feet + Vector2(-30, - hh * 0.6), _mid(a), acol, 5.0, 0.16)
							Fx.burst(fx, _mid(a), acol, 6, 70.0, 120.0, 0.35, 2.0)
						"a_ravens":
							Fx.stoop(fx, hero.position + Vector2(-6.0, - hh - 30.0), _mid(a) + Vector2(-4, -8), acol.darkened(0.3), 0.32)
							Fx.feathers(fx, a.position + Vector2(0, -6), acol.darkened(0.4), 12.0, minf(a.height, 80.0), 2, 0.6)
						"r_bear", "m_colossus":
							Fx.slash(fx, _mid(a) + Vector2(-14, -6), acol, 44.0, -120.0, 50.0, 0.22)
							Fx.ring(fx, Vector2(_mid(a).x, GROUND_Y - 2.0), acol, 40.0, 0.3, 0.26)
							shake(1.5)
						_:
							Fx.slash(fx, _mid(a) + Vector2(-10, 0), acol, 30.0, -100.0, 40.0, 0.16)
							Fx.sparks(fx, _mid(a), acol, 16.0, 4, 0.16)
			else:

				Fx.ring(fx, feet + Vector2(-34, -2), acol, 30.0, 0.4, 0.3)
				Fx.rise(fx, feet + Vector2(-34, 0), acol, 22.0, hh + 10.0, 0.6)
				Fx.sparks(fx, feet + Vector2(-34, - hh * 0.5), acol.lightened(0.3), 22.0, 8, 0.4)
		"r_flip":


			var flip_px: = 200.0
			for k in 3:
				_ghost(6.0 * k, Color(C_WIND, 0.42), 0.34 + k * 0.08, flip_px * (0.5 + k * 0.2))
			hero.somersault(30.0, 58.0, 0.46)
			_pan(flip_px, 0.46)
			Sfx.play("dash")
			Fx.slash(fx, mid + Vector2(14, 0), C_WIND, 34.0, 200.0, -30.0, 0.26)
			Fx.smoke(_under, feet + Vector2(16.0, -4), C_DUST, 7, 28.0, 20.0, 0.6, 1.0)
			_later(0.44, func() -> void :
				Fx.smoke(_under, Vector2(hero_x, GROUND_Y - 4), C_DUST, 6, 26.0, 14.0, 0.5, 0.9)
				Fx.ring(fx, Vector2(hero_x, GROUND_Y - 3), C_WIND, 50.0, 0.3, 0.26))
		"r_rain":
			if tick:
				for a: Actor in _kt:
					Fx.knives(fx, _mid(a), C_VENOM, 14.0, 3, 0.25, 60.0, 120.0)
			else:

				Fx.streak(fx, mz, mz + Vector2(70.0, - GROUND_Y), C_VENOM, 6.0, 0.24)
				_fa("rain", Vector2(c.x, GROUND_Y + 4.0), C_VENOM, 230.0, 0.75, {"anchor": BC, "h": GROUND_Y - 6.0, "delay": 0.2})
		"r_decoy":
			var dp: = feet + Vector2(DECOY_DX, 0)
			Fx.smoke(fx, dp + Vector2(0, -20), Color(0.8, 0.75, 0.6, 0.4), 8, 16.0, 26.0, 0.6, 1.0)
			Fx.feathers(fx, dp + Vector2(0, -4), Color(0.9, 0.8, 0.45), 18.0, 50.0, 6, 0.9)
		"decoy":

			var xp: = feet + Vector2(DECOY_DX, -22.0)
			_fa("blast", xp, C_FIRE, 180.0, 0.55)
			Fx.ring(fx, feet + Vector2(DECOY_DX, -2), C_FIRE, 120.0, 0.4, 0.26)
			Fx.feathers(fx, xp + Vector2(0, 18), Color(0.9, 0.8, 0.45), 44.0, 80.0, 10, 1.1)
			shake(4.0)
			flash(C_FIRE, 0.08)
		"r_kill":

			Fx.rays(fx, mz + Vector2(0, -20), C_GOLD, 46.0, 8, 0.3)
			for a: Actor in _kt:
				Fx.reticle(fx, _mid(a), C_GOLD, 18.0, 0.42)
			_kdelay = 0.2
			_kstag = 0.02
			var marked: Array = _kt.duplicate()
			_later(0.2, func() -> void :
				for a: Variant in marked:
					if is_instance_valid(a):
						Fx.shot(fx, _mid(a) + Vector2(-40.0, - GROUND_Y), _mid(a), C_GOLD, 4.0, 1, 0.08)
						_fa("pillar", Vector2(a.position.x, GROUND_Y + 2.0), C_GOLD, 40.0, 0.4, {"anchor": BC, "h": GROUND_Y - 8.0, "add": true, "delay": 0.06})
				shake(2.5))

		"m_cinder":

			Fx.shot(fx, mz, t0, C_FIRE, 5.0, 0, 0.1)
			Fx.glow(fx, mz, C_EMBER, 14.0, 0.14)
			_kdelay = 0.09
			_later(0.09, func() -> void :
				Fx.burst(fx, t0, C_EMBER, 8, 90.0, 140.0, 0.45, 2.2)
				Fx.ring(fx, t0, C_FIRE, 14.0, 0.18))
		"m_rime":
			Fx.shot(fx, mz, t0, C_ICE, 4.0, 2, 0.1)
			_kdelay = 0.09
			_later(0.09, func() -> void :
				Fx.shards(fx, t0, C_FROST, 22.0, 5, 0.34))
		"m_arc":

			var prev: = mz
			_kstag = 0.06
			for k in _kt.size():
				var np: Vector2 = _mid(_kt[k])
				var pp: = prev
				_later(k * 0.06, func() -> void :
					Fx.lightning(fx, pp, np, C_STORM, 0.2)
					Fx.ring(fx, np, C_STORM, 16.0, 0.2))
				prev = np
			Fx.glow(fx, mz, C_STORM, 22.0, 0.2)
		"m_prism":

			Fx.rays(fx, mz, ecol, 20.0, 3, 0.24)
			Fx.beam(fx, mz, t0, ecol, 2.5, 0.14)
			Fx.shot(fx, mz, t0, ecol.lerp(Color.WHITE, 0.3), 4.0, 2, 0.09)
			Fx.ring(fx, t0, ecol, 18.0, 0.22)
		"m_pyre":

			_fu("ritual", f0 + Vector2(0, 8), C_FIRE, 130.0, 0.75, {"anchor": BC})
			_kdelay = 0.1
			_later(0.1, func() -> void :
				Fx.pillar(fx, f0, C_FIRE, 34.0, GROUND_Y - 26.0, 0.45)
				Fx.pillar(fx, f0, C_EMBER, 16.0, GROUND_Y - 40.0, 0.34)
				Fx.burst(fx, f0 + Vector2(0, -20), C_EMBER, 18, 150.0, -40.0, 0.7, 2.6)
				Fx.ring(fx, f0 + Vector2(0, -2), C_FIRE, 70.0, 0.34, 0.26)
				Fx.smoke(fx, f0 + Vector2(0, -50), Color(0.2, 0.16, 0.14, 0.4), 6, 26.0, 50.0, 0.9, 1.3)
				shake(2.5))
		"m_lance":

			var lx: = maxf(_kfar + 80.0, hero_x + 300.0)
			var lend: = Vector2(lx, mz.y)
			Fx.streak(fx, mz, lend, C_ICE, 13.0, 0.3)
			Fx.beam(fx, mz, lend, C_ICE, 7.0, 0.3)
			Fx.glow(fx, mz, C_ICE, 30.0, 0.22)
			for a: Actor in _kt:
				Fx.shards(fx, Vector2(a.position.x, mz.y), C_FROST, 30.0, 7, 0.4)
			Fx.smoke(_under, Vector2((hero_x + lx) * 0.5, GROUND_Y - 4), Color(0.75, 0.9, 1.0, 0.3), 8, (lx - hero_x) * 0.4, 12.0, 0.7, 1.0)
			shake(2.0)
		"m_clap":
			Fx.thunder(fx, f0 + Vector2(-26.0, - GROUND_Y - 10.0), t0, C_STORM, 0.3, 2.2)
			Fx.ring(fx, f0 + Vector2(0, -2), C_STORM, 100.0, 0.36, 0.26)
			_fa("chain", f0 + Vector2(0, 4), C_STORM, 190.0, 0.5, {"anchor": BC})
			shake(3.5)
			flash(C_STORM, 0.09)
		"m_conv":

			var cx2: = maxf(_kfar + 90.0, hero_x + 320.0)
			var cend: = Vector2(cx2, mz.y)
			if tick:
				Fx.beam(fx, mz, cend, ecol, 9.0, 0.26)
				Fx.beam(fx, mz, cend, Color.WHITE, 2.5, 0.18)
				Fx.glow(fx, mz, ecol, 26.0, 0.24)
				for a: Actor in _kt:
					Fx.ring(fx, Vector2(a.position.x, mz.y), ecol, 18.0, 0.2)
			else:
				Fx.rune(fx, feet + Vector2(0, -2), C_ARCANE, 50.0, 1.0)
				Fx.rays(fx, mz, Color.WHITE, 30.0, 6, 0.3)
		"m_ring":
			if ev.get("end", false):

				Fx.spikes(fx, Vector2(c.x, GROUND_Y), C_ICE, 150.0, 46.0, 11, 0.9)
				Fx.ring(fx, Vector2(c.x, GROUND_Y - 2), C_FROST, 110.0, 0.34, 0.26)
				flash(C_ICE, 0.07)
				shake(2.5)
			elif not tick:
				Fx.ring(fx, f0 + Vector2(0, -2), C_ICE, 120.0, 0.5, 0.26)
				_fa("nova", f0 + Vector2(0, -8), C_ICE, 250.0, 0.5, {"h": 84.0, "delay": 0.08})
				Fx.shot(fx, mz, f0 + Vector2(0, -6), C_ICE, 5.0, 0, 0.1)
		"m_storm":
			if tick:

				var cloud_p: = hero.position + Vector2(0, - hh - 30.0)
				for a: Actor in _kt:
					Fx.lightning(fx, cloud_p, _mid(a), C_STORM, 0.22)
					_fa("lightning", Vector2(a.position.x, GROUND_Y + 2.0), C_STORM, 0.0, 0.36, {"anchor": BC, "h": 170.0, "add": true})
			else:
				Fx.rise(fx, feet, C_BOLT, 30.0, hh + 44.0, 0.7)
				Fx.glow(fx, feet + Vector2(0, - hh - 30.0), C_BOLT, 40.0, 0.4)
		"m_blink":


			var blink_px: = 250.0
			_ghost(0.0, Color(C_BOLT, 0.8), 0.45, blink_px)
			hero.modulate.a = 0.0
			var bt: = hero.create_tween()
			bt.tween_interval(0.12)
			bt.tween_property(hero, "modulate:a", 1.0, 0.16)
			_pan(blink_px, 0.14)
			Sfx.play("dash")
			var old_p: = feet + Vector2(blink_px, 0)
			_fa("portal", old_p + Vector2(0, - hh * 0.5), C_BOLT, 0.0, 0.5, {"h": hh * 1.5, "fade": 0.35})
			_fa("st_shock", old_p + Vector2(0, - hh * 0.4), Color.WHITE, 110.0, 0.3)
			Fx.ring(fx, old_p + Vector2(0, -3), C_BOLT, 110.0, 0.4, 0.26)
			Fx.glow(fx, old_p + Vector2(0, - hh * 0.5), C_BOLT, 60.0, 0.35)
			Fx.lightning(fx, old_p + Vector2(0, - hh * 0.5), mid, C_STORM, 0.25)
			Fx.streak(fx, mid + Vector2(blink_px, 0), mid, C_BOLT, 10.0, 0.18)
			Fx.glow(fx, mid, C_BOLT, 50.0, 0.3)
			_fa("portal", feet + Vector2(0, - hh * 0.5), C_BOLT, 0.0, 0.35, {"h": hh * 1.3, "fade": 0.3})
			shake(2.5)
		"m_meteor":
			if tick:

				var ip: = Vector2(c.x, GROUND_Y)
				_fa("meteor", ip + Vector2(-50, 6), C_FIRE, 300.0, 0.7, {"anchor": BC, "span": Vector2(0.27, 1.0)})
				_fa("blast", ip + Vector2(0, -40), C_FIRE, 230.0, 0.6)
				Fx.ring(fx, ip + Vector2(0, -2), C_FIRE, 160.0, 0.5, 0.26)
				Fx.ring(fx, ip + Vector2(0, -2), C_EMBER, 100.0, 0.36, 0.26)
				_fa("eruption", ip + Vector2(0, 5), C_EMBER, 210.0, 0.7, {"anchor": BC, "h": 56.0, "fade": 0.3, "delay": 0.05})
				Fx.burst(fx, ip + Vector2(0, -10), C_EMBER, 30, 230.0, 320.0, 0.9, 3.0)
				Fx.smoke(fx, ip + Vector2(0, -16), Color(0.22, 0.17, 0.15, 0.5), 14, 50.0, 70.0, 1.3, 1.9)
				shake(7.0)
				flash(C_FIRE, 0.14)
			else:

				Fx.streak(fx, mz, mz + Vector2(60.0, - GROUND_Y), C_FIRE, 5.0, 0.3)
				Fx.reticle(fx, f0 + Vector2(0, -4), C_FIRE, 26.0, 0.5)
		"m_ward":
			Fx.dome(fx, feet, C_ARCANE, 40.0, hh + 16.0, 0.5)
			Fx.rune(fx, feet + Vector2(0, -2), C_ARCANE, 46.0, 0.9)
		"m_cata":

			var wx: = maxf(_kfar + 70.0, _dist_x(100.0))
			var wcols: Array = [C_FIRE, C_ICE, C_STORM]
			var wtypes: Array = ["fire", "cold", "lightning"]
			var per: int = maxi(1, hits.size() / 3)
			for k in 3:
				Fx.wave(fx, Vector2(hero_x + 20.0, GROUND_Y), Vector2(wx, GROUND_Y), wcols[k], 56.0, 0.5).t = -0.45 * k
			for k in hits.size():
				var w: int = mini(2, k / per)
				var ca: Variant = _enemy(int(hits[k][0]))
				var frac: float = clampf((ca.position.x - hero_x) / maxf(1.0, wx - hero_x), 0.0, 1.0) if ca != null else 0.5
				_khit_wait.append(w * 0.22 + frac * 0.3)
				_khit_type.append(wtypes[w])
			Fx.rune(fx, feet + Vector2(0, -2), C_ARCANE, 64.0, 1.2)
			flash(Color.WHITE, 0.08)
			shake(4.0)

		"el_spark":

			Fx.glow(fx, mz, ecol, 16.0, 0.16)
			Fx.shot(fx, mz, t0, ecol.lerp(Color.WHITE, 0.25), 4.5, 2, 0.1)
			_kdelay = 0.09
			_later(0.09, func() -> void :
				Fx.ring(fx, t0, ecol, 18.0, 0.22)
				Fx.burst(fx, t0, ecol, 7, 80.0, 120.0, 0.4, 2.0))
		"el_frostfire":

			Fx.shot(fx, mz, t0, C_FIRE, 5.0, 0, 0.1)
			_later(0.06, func() -> void :
				Fx.shot(fx, mz + Vector2(0, 4), t0 + Vector2(0, 3), C_ICE, 4.0, 2, 0.1))
			_kdelay = 0.1
			_later(0.1, func() -> void :
				Fx.burst(fx, t0, C_EMBER, 8, 90.0, 140.0, 0.4, 2.2)
				Fx.shards(fx, t0, C_FROST, 22.0, 5, 0.32)
				Fx.smoke(fx, t0 + Vector2(0, -6), Color(0.85, 0.9, 1.0, 0.35), 4, 14.0, 26.0, 0.6, 0.9))
		"el_venomarc":

			var prev2: = mz
			_kstag = 0.06
			for k in _kt.size():
				var np2: Vector2 = _mid(_kt[k])
				var pp2: = prev2
				_later(k * 0.06, func() -> void :
					Fx.lightning(fx, pp2, np2, C_VENOM, 0.22)
					Fx.ring(fx, np2, C_VENOM, 16.0, 0.22)
					Fx.burst(fx, np2, C_VENOM, 5, 60.0, 100.0, 0.4, 2.0))
				prev2 = np2
			Fx.glow(fx, mz, C_VENOM, 24.0, 0.2)
		"el_orbs":

			var ocols: Array = [C_FIRE, C_ICE, C_STORM, C_VENOM]
			for k in 4:
				var tgt: Vector2 = _mid(_kt[k % _kt.size()]) if not _kt.is_empty() else t0
				var start: = feet + Vector2(cos(k * TAU / 4.0) * 26.0, - hh * 0.6 + sin(k * TAU / 4.0) * 18.0)
				var oc: Color = ocols[k]
				_later(k * 0.07, func() -> void :
					Fx.glow(fx, start, oc, 12.0, 0.15)
					Fx.shot(fx, start, tgt, oc, 5.0, 0, 0.14)
					_later(0.14, func() -> void :
						Fx.ring(fx, tgt, oc, 16.0, 0.22)
						Fx.burst(fx, tgt, oc, 6, 80.0, 110.0, 0.4, 2.2)))
			_kstag = 0.07
		"el_erupt":

			_fu("ritual", f0 + Vector2(0, 8), C_FIRE, 120.0, 0.6, {"anchor": BC})
			_kdelay = 0.12
			_later(0.12, func() -> void :
				_fa("eruption", f0 + Vector2(0, 5), C_EMBER, 180.0, 0.7, {"anchor": BC, "h": 60.0, "fade": 0.3})
				Fx.pillar(fx, f0, C_FIRE, 26.0, GROUND_Y - 50.0, 0.4)
				Fx.burst(fx, f0 + Vector2(0, -16), C_EMBER, 20, 170.0, 260.0, 0.8, 2.8)
				Fx.ring(fx, f0 + Vector2(0, -2), C_FIRE, 80.0, 0.34, 0.26)
				Fx.smoke(fx, f0 + Vector2(0, -40), Color(0.22, 0.16, 0.13, 0.45), 8, 30.0, 50.0, 0.9, 1.3)
				shake(3.0))
		"el_spire":

			Fx.reticle(fx, f0 + Vector2(0, -4), C_ICE, 22.0, 0.25)
			_kdelay = 0.1
			_later(0.1, func() -> void :
				Fx.spikes(fx, f0, C_ICE, 70.0, 70.0, 7, 0.7, true)
				Fx.shards(fx, t0, C_FROST, 34.0, 9, 0.45)
				Fx.ring(fx, f0 + Vector2(0, -2), C_ICE, 80.0, 0.36, 0.26)
				flash(C_ICE, 0.06)
				shake(2.5))
		"el_plague":

			Fx.smoke(fx, f0 + Vector2(0, - GROUND_Y * 0.55), Color(0.4, 0.75, 0.25, 0.5), 12, 60.0, 30.0, 1.1, 1.8)
			_kdelay = 0.12
			_later(0.12, func() -> void :
				Fx.thunder(fx, f0 + Vector2(-20.0, - GROUND_Y + 10.0), t0, C_VENOM, 0.3, 2.0)
				Fx.ring(fx, f0 + Vector2(0, -2), C_VENOM, 100.0, 0.4, 0.26)
				Fx.burst(fx, f0 + Vector2(0, -10), C_VENOM, 18, 120.0, 60.0, 0.9, 2.6)
				shake(2.5))
		"el_conflux":

			var wx2: = maxf(_kfar + 70.0, _dist_x(100.0))
			var wcols2: Array = [C_FIRE, C_ICE, C_STORM, C_VENOM]
			var wtypes2: Array = ["fire", "cold", "lightning", "poison"]
			var per2: int = maxi(1, hits.size() / 4)
			for k in 4:
				Fx.wave(fx, Vector2(hero_x + 20.0, GROUND_Y), Vector2(wx2, GROUND_Y), wcols2[k], 58.0, 0.5).t = -0.32 * k
			for k in hits.size():
				var w2: int = mini(3, k / per2)
				var ca2: Variant = _enemy(int(hits[k][0]))
				var frac2: float = clampf((ca2.position.x - hero_x) / maxf(1.0, wx2 - hero_x), 0.0, 1.0) if ca2 != null else 0.5
				_khit_wait.append(w2 * 0.16 + frac2 * 0.3)
				_khit_type.append(wtypes2[w2])
			for k in 4:
				Fx.ring(fx, feet + Vector2(0, -2), wcols2[k], 50.0 + k * 16.0, 0.4 + k * 0.08, 0.26)
			Fx.rays(fx, mz, Color.WHITE, 40.0, 8, 0.35)
			flash(Color.WHITE, 0.1)
			shake(5.0)
		"el_ring":
			if tick:

				Fx.ring(fx, Vector2(c.x, GROUND_Y - 2), ecol, 90.0, 0.4, 0.26)
				Fx.burst(fx, Vector2(c.x, GROUND_Y - 10), ecol, 8, 70.0, 60.0, 0.5, 2.2)
			else:
				Fx.rune(fx, Vector2(c.x, GROUND_Y - 2), C_ARCANE, 70.0, 1.1)
				Fx.shot(fx, mz, Vector2(c.x, GROUND_Y - 6), C_ARCANE, 5.0, 0, 0.12)
		"el_ward":

			Fx.dome(fx, feet, C_GHOST, 42.0, hh + 16.0, 0.5)
			Fx.rune(fx, feet + Vector2(0, -2), C_STORM, 46.0, 0.9)
			Fx.rays(fx, feet + Vector2(0, - hh * 0.5), C_STORM, 34.0, 6, 0.4)
		"el_flame":
			if tick:
				for a: Actor in _kt:
					Fx.streak(fx, feet + Vector2(-10, - hh - 10.0), _mid(a), C_FIRE, 6.0, 0.18)
					Fx.burst(fx, _mid(a), C_EMBER, 8, 90.0, 140.0, 0.45, 2.2)
			else:
				Fx.rise(fx, feet, C_FIRE, 30.0, hh + 40.0, 0.7)
				Fx.glow(fx, feet + Vector2(0, - hh - 10.0), C_EMBER, 34.0, 0.4)
		"el_shift":

			var sh_px: = 200.0
			_ghost(0.0, Color(C_WIND, 0.8), 0.4, sh_px)
			hero.modulate.a = 0.0
			var st2: = hero.create_tween()
			st2.tween_interval(0.1)
			st2.tween_property(hero, "modulate:a", 1.0, 0.16)
			_pan(sh_px, 0.14)
			Sfx.play("dash")
			var scols: Array = [C_FIRE, C_ICE, C_STORM, C_VENOM]
			for k in 4:
				Fx.ring(fx, feet + Vector2(0, -2), scols[k], 40.0 + k * 12.0, 0.3 + k * 0.06, 0.26)
			Fx.smoke(fx, feet + Vector2(sh_px, - hh * 0.4), Color(0.82, 0.96, 0.9, 0.4), 8, 22.0, 30.0, 0.6, 1.0)
		"el_hail":
			if tick:
				for a: Actor in _kt:
					Fx.shards(fx, _mid(a), C_FROST, 24.0, 4, 0.3)
				Fx.lightning(fx, Vector2(c.x + randf_range(-40.0, 40.0), 4.0), Vector2(c.x + randf_range(-30.0, 30.0), GROUND_Y - 4.0), C_STORM, 0.18)
			else:
				Fx.smoke(fx, Vector2(c.x, 30.0), Color(0.55, 0.62, 0.75, 0.5), 10, 70.0, 10.0, 1.2, 1.8)
				Fx.reticle(fx, Vector2(c.x, GROUND_Y - 4), C_ICE, 30.0, 0.4)
		"el_avatar":

			var acols: Array = [C_FIRE, C_ICE, C_STORM, C_VENOM]
			for k in 4:
				Fx.rise(fx, feet + Vector2((k - 1.5) * 10.0, 0), acols[k], 18.0, hh + 50.0, 0.8)
			Fx.rune(fx, feet + Vector2(0, -2), C_ARCANE, 64.0, 1.2)
			Fx.rays(fx, feet + Vector2(0, - hh * 0.5), Color.WHITE, 46.0, 10, 0.45)
			flash(Color.WHITE, 0.08)
			shake(3.0)

		"a_fang":
			Fx.xcut(fx, t0 + Vector2(-6, 0), C_STEEL, 20.0, 0.2)
			_kstag = 0.05
		"a_open":

			hero.dash(10.0, 0.04, 0.05, 0.12)
			Fx.streak(fx, mid, t0 + Vector2(10, 0), C_STEEL, 6.0, 0.16)
			Fx.rays(fx, t0, C_STEEL, 22.0, 5, 0.22)
		"a_venom":
			Fx.slash(fx, front, C_VENOM, 34.0, -60.0, 70.0, 0.18)
			Fx.burst(fx, t0, C_VENOM, 6, 60.0, 180.0, 0.5, 2.0)
		"a_flurry":

			_kstag = 0.06
			for k in hits.size():
				var fa: Variant = _enemy(int(hits[k][0]))
				if fa == null:
					continue
				var fp: Vector2 = _mid(fa) + Vector2(randf_range(-8, 8), randf_range(-8, 8))
				_later(k * 0.06, func() -> void :
					Fx.slash(fx, fp, C_SHADOW, 26.0, randf_range(-140.0, -40.0), randf_range(40.0, 140.0), 0.16)
					Fx.sparks(fx, fp, C_SHADOW.lerp(Color.WHITE, 0.4), 16.0, 3, 0.16))
			_ghost(16.0, Color(C_SHADOW, 0.5), 0.25)
		"a_evis":

			var ew: = 1.0 + spent * 0.16
			Fx.slash(fx, front + Vector2(6, 0), C_STEEL, 40.0 * ew, 110.0, -80.0, 0.2)
			Fx.slash(fx, front + Vector2(10, 0), C_BLOOD, 32.0 * ew, 90.0, -60.0, 0.26).t = -0.2
			Fx.burst(fx, t0, C_BLOOD, 6 + spent * 3, 110.0, 300.0, 0.5, 2.8)
			if spent >= 4:
				Fx.rays(fx, t0, C_STEEL, 44.0, 8, 0.3)
				shake(2.5)
		"a_fan":

			var fr: = clampf(_dist_x(40.0) - hero_x, 90.0, 180.0)
			Fx.knives(fx, mid, C_STEEL.lerp(C_VENOM, 0.45), fr, 10 + spent * 2, 0.32)
			Fx.ring(fx, feet + Vector2(0, -3), C_VENOM, fr, 0.3, 0.26)
			for a: Actor in _kt:
				Fx.burst(fx, _mid(a), C_VENOM, 5, 80.0, 260.0, 0.45, 2.2)
		"a_rupture":

			Fx.lightning(fx, t0 + Vector2(-8, -26), t0 + Vector2(8, 26), C_BLOOD, 0.3)
			Fx.slash(fx, front + Vector2(4, 0), C_BLOOD.lerp(C_STEEL, 0.4), 36.0, -30.0, 100.0, 0.2)
			Fx.sigil(fx, t0 + Vector2(0, -38.0), C_BLOOD, 7.0 + spent, 2, 0.7)
			_fa("boom", t0, C_BLOOD, 70.0 + spent * 8.0, 0.45)
			Fx.burst(fx, t0, C_BLOOD, 8 + spent * 2, 70.0, 340.0, 0.7, 2.6)
		"a_coup":

			Fx.reticle(fx, t0, C_STEEL, 14.0, 0.26)
			Fx.streak(fx, t0 + Vector2(-70.0, -8), t0 + Vector2(40.0, 4), Color.WHITE, 5.0 + spent, 0.18)
			_fa("spark", t0, C_SHADOW.lerp(Color.WHITE, 0.5), 70.0 + spent * 12.0, 0.3, {"add": true, "delay": 0.05})
			if spent >= 4:
				shake(2.0)
		"a_smoke":

			_fa("blast", feet + Vector2(14, -34), Color(0.32, 0.26, 0.42), 230.0, 0.95, {"span": Vector2(0.42, 1.0), "fade": 0.35})
			_fa("blast", feet + Vector2(60, -22), Color(0.3, 0.5, 0.24), 150.0, 0.85, {"span": Vector2(0.45, 1.0), "fade": 0.35, "delay": 0.06})
			_fu("vortex", feet + Vector2(20, -4), C_SHADOW, 260.0, 0.8, {"h": 60.0, "span": Vector2(0.0, 0.7), "fade": 0.3})
			Fx.ring(fx, feet + Vector2(0, -3), C_SHADOW, 150.0, 0.4, 0.26)
			for a: Actor in _kt:
				Fx.sigil(fx, a.position + Vector2(0, - minf(a.height, 96.0) - 16.0), C_SHADOW, 8.0, 3, 0.7)
		"a_step":


			var sx: = clampf(t0.x - 34.0, hero_x + 40.0, hero_x + 300.0)
			var step_px: = minf(sx - hero_x, 280.0)
			for k in 4:
				_ghost(0.0, Color(C_SHADOW, 0.6 - k * 0.1), 0.26 + k * 0.05, - step_px * (0.3 + k * 0.2))
			hero.duck(0.2)
			_pan( - step_px, 0.16)
			Sfx.play("dash")
			_fa("portal", feet + Vector2(-36.0, - hh * 0.45), C_SHADOW, 0.0, 0.3, {"h": hh * 0.95, "fade": 0.5})
			_fa("dash_wind", mid + Vector2(0, 0), C_SHADOW, step_px, 0.3, {"anchor": Vector2(1.0, 0.5), "flip_h": true, "h": 50.0})
			Fx.smoke(_under, feet + Vector2(-10, -4), C_SHADOW, 7, 30.0, 18.0, 0.5, 0.9)
			_kdelay = 0.16
			_later(0.16, func() -> void :
				Fx.xcut(fx, Vector2(hero_x + 40.0, t0.y), C_SHADOW.lerp(Color.WHITE, 0.3), 26.0, 0.22))
		"a_cuts":
			if tick:
				for a: Actor in _kt:
					var cp: Vector2 = _mid(a) + Vector2(randf_range(-10, 10), randf_range(-12, 12))
					Fx.slash(fx, cp, C_STEEL, 24.0, randf_range(-160.0, -20.0), randf_range(20.0, 160.0), 0.14)
				_ghost(randf_range(10.0, 40.0), Color(C_STEEL, 0.4), 0.18)
			else:
				Fx.rays(fx, mid, C_STEEL, 50.0, 8, 0.26)
		"a_echo":

			_ghost(0.0, Color(C_SHADOW, 0.7), 0.5, -26.0)
			_fu("sig_h", feet + Vector2(-26, -2), C_SHADOW, 96.0, 0.9, {"h": 30.0, "fade": 0.4, "grow": 0.4})
			_fa("portal", feet + Vector2(-26, - hh * 0.5), C_SHADOW, 0.0, 0.5, {"h": hh * 1.4, "fade": 0.4})
		"a_slip":
			Fx.ring(fx, mid, C_WIND, 40.0, 0.3)
			Fx.xcut(fx, mid + Vector2(14, 0), C_WIND, 18.0, 0.24)
		"a_reap":

			Fx.crescent(fx, mid + Vector2(-20, -10), mid + Vector2(140.0, -10), C_CRIMSON, 50.0, 0.4)
			Fx.sigil(fx, feet + Vector2(0, - hh - 30.0), C_CRIMSON, 12.0, 0, 0.9)
			Fx.rune(fx, feet + Vector2(0, -2), C_CRIMSON, 54.0, 1.0)
			flash(C_CRIMSON, 0.07)
			shake(2.0)


		"mk_fist":
			if ev.get("nth", false):

				hero.dash(8.0, 0.04, 0.08, 0.14)
				Fx.crack(fx, f0 + Vector2(-60, -1), f0 + Vector2(60, -1), C_EARTH.lightened(0.2), 0.6)
				_fa("eruption", f0 + Vector2(0, 5), C_EARTH, 150.0, 0.5, {"anchor": BC, "h": 40.0, "fade": 0.3})
				Fx.smoke(_under, f0 + Vector2(0, -4), C_DUST, 10, 50.0, 26.0, 0.7, 1.1)
				shake(3.0)
			else:
				hero.dash(6.0, 0.04, 0.05, 0.12)
				Fx.streak(fx, mid + Vector2(-6, 0), t0, C_EARTH.lightened(0.3), 6.0, 0.12)
				Fx.burst(fx, t0, C_EARTH, 6, 70.0, 220.0, 0.45, 2.4)
				_kstag = 0.04
		"mk_stomp":
			var sr: = clampf(_dist_x(25.0) - hero_x, 60.0, 130.0)
			Fx.ring(fx, feet + Vector2(sr * 0.4, -2), C_EARTH, sr, 0.34, 0.26)
			Fx.crack(fx, feet + Vector2(4, -1), feet + Vector2(sr, -1), C_EARTH.lightened(0.15), 0.5)
			Fx.smoke(_under, feet + Vector2(sr * 0.4, -4), C_DUST, 9, sr * 0.6, 18.0, 0.6, 1.0)
			shake(1.8)
		"mk_hurl":

			Fx.comet(fx, mz + Vector2(0, -36.0), t0, C_EARTH.darkened(0.15), 5.0, 0.24)
			_kdelay = 0.22
			_later(0.22, func() -> void :
				Fx.burst(fx, t0, C_EARTH, 12, 90.0, 280.0, 0.6, 2.8)
				Fx.smoke(fx, t0, C_DUST, 6, 24.0, 22.0, 0.6, 1.0))
		"mk_break":
			hero.dash(10.0, 0.04, 0.08, 0.14)
			Fx.slash(fx, front + Vector2(-2, -6), C_EARTH.lightened(0.3), 38.0, -110.0, 40.0, 0.18)
			Fx.rays(fx, t0, C_STEEL, 28.0, 7, 0.22)
			Fx.burst(fx, t0, C_EARTH, 8, 80.0, 240.0, 0.5, 2.6)
			shake(2.0)
		"mk_shatter":

			var sw: = 1.0 + spent * 0.12
			hero.dash(12.0, 0.05, 0.1, 0.16)
			_fa("boom", t0, C_EARTH, 90.0 * sw, 0.45)
			Fx.rays(fx, t0, C_GOLD, 36.0 * sw, 9, 0.28)
			Fx.knives(fx, t0, C_EARTH.darkened(0.1), 60.0 * sw, 8 + spent * 2, 0.4, 150.0, 330.0)
			Fx.smoke(fx, t0, C_DUST, 8, 30.0, 30.0, 0.7, 1.1)
			shake(3.0 + spent * 0.5)
		"mk_fissure":

			var fr: = clampf(_kfar - hero_x + 30.0, 120.0, 320.0)
			Fx.crack(fx, feet + Vector2(10, -1), feet + Vector2(fr, -1), Color(1.0, 0.72, 0.4), 0.8)
			for k in 5:
				var px: = feet.x + 30.0 + fr * k / 5.0
				_later(k * 0.05, func() -> void :
					_fa("eruption", Vector2(px, GROUND_Y + 5.0), C_EARTH, 110.0, 0.5, {"anchor": BC, "h": 48.0, "fade": 0.3})
					Fx.smoke(_under, Vector2(px, GROUND_Y - 4.0), C_DUST, 4, 26.0, 20.0, 0.6, 1.0))
			shake(4.0)
		"mk_pillar":
			if tick:
				var pp: = Vector2(c.x, GROUND_Y)
				Fx.spikes(fx, pp, C_EARTH, 120.0, 70.0, 7, 0.9)
				_fa("eruption", pp + Vector2(0, 5), C_EARTH.lightened(0.1), 180.0, 0.7, {"anchor": BC, "h": 96.0, "fade": 0.3})
				Fx.ring(fx, pp + Vector2(0, -2), C_EARTH, 110.0, 0.4, 0.26)
				Fx.burst(fx, pp + Vector2(0, -30), C_EARTH, 18, 160.0, 320.0, 0.8, 3.0)
				shake(5.0)
			else:
				Fx.crack(fx, f0 + Vector2(-30, -1), f0 + Vector2(30, -1), C_EARTH, 0.6)
		"mk_mountain":
			if tick:

				var ip: = Vector2(c.x, GROUND_Y)
				_fa("meteor", ip + Vector2(-50, 6), C_EARTH, 320.0, 0.7, {"anchor": BC, "span": Vector2(0.27, 1.0)})
				_fa("boom", ip + Vector2(0, -40), C_EARTH, 240.0, 0.6)
				Fx.ring(fx, ip + Vector2(0, -2), C_EARTH, 180.0, 0.5, 0.26)
				Fx.ring(fx, ip + Vector2(0, -2), C_GOLD, 110.0, 0.36, 0.26)
				Fx.crack(fx, ip + Vector2(-120, -1), ip + Vector2(120, -1), Color(1.0, 0.72, 0.4), 0.9)
				_fa("eruption", ip + Vector2(0, 5), C_EARTH, 240.0, 0.7, {"anchor": BC, "h": 70.0, "fade": 0.3, "delay": 0.05})
				Fx.smoke(fx, ip + Vector2(0, -16), Color(0.3, 0.26, 0.22, 0.5), 16, 70.0, 70.0, 1.3, 1.9)
				shake(8.0)
				flash(C_EARTH, 0.12)
			else:
				Fx.rise(fx, feet, C_EARTH, 34.0, hh + 30.0, 0.6)
				Fx.reticle(fx, f0 + Vector2(0, -4), C_EARTH, 30.0, 0.6)
		"mk_skin":
			Fx.dome(fx, feet, C_EARTH, 38.0, hh + 12.0, 0.5)
			Fx.knives(fx, mid, C_EARTH, 36.0, 8, 0.35, -60.0, 60.0)
		"mk_charge":

			var kx: = clampf(t0.x - 30.0, hero_x + 40.0, hero_x + 300.0)
			var kway: = minf(kx - hero_x, 280.0)
			for k in 3:
				_ghost(0.0, Color(C_EARTH, 0.5 - k * 0.1), 0.26 + k * 0.05, - kway * (0.3 + k * 0.2))
			_pan( - kway, 0.2)
			Sfx.play("dash")
			Fx.smoke(_under, feet + Vector2(-10, -4), C_DUST, 12, 50.0, 22.0, 0.7, 1.2)
			_kdelay = 0.2
			_later(0.2, func() -> void :
				var kp: = Vector2(hero_x + 44.0, GROUND_Y)
				Fx.ring(fx, kp + Vector2(0, -2), C_EARTH, 130.0, 0.4, 0.26)
				_fa("eruption", kp + Vector2(0, 5), C_EARTH, 160.0, 0.55, {"anchor": BC, "h": 50.0, "fade": 0.3})
				Fx.burst(fx, kp + Vector2(0, -20), C_EARTH, 14, 120.0, 300.0, 0.7, 3.0)
				shake(4.5))
		"mk_spikes":
			if ev.get("end", false):
				Fx.spikes(fx, Vector2(c.x, GROUND_Y), C_EARTH, 150.0, 56.0, 11, 0.9)
				Fx.ring(fx, Vector2(c.x, GROUND_Y - 2), C_EARTH, 120.0, 0.36, 0.26)
				shake(3.0)
			elif tick:
				Fx.spikes(fx, Vector2(c.x + randf_range(-30, 30), GROUND_Y), C_EARTH.darkened(0.1), 70.0, 30.0, 4, 0.5)
			else:
				Fx.crack(fx, f0 + Vector2(-50, -1), f0 + Vector2(50, -1), C_EARTH, 0.6)
		"mk_golem":
			if tick:

				if _golem != null and is_instance_valid(_golem):
					_golem.attack()
				var targets: Array = _kt.duplicate()
				_kdelay = 0.42
				_later(0.2, func() -> void :
					var from: = _golem_fist()
					for a: Actor in targets:
						if not is_instance_valid(a):
							continue
						var to: = _mid(a)
						_hurl_rock(from, to, 0.24, func() -> void :
							if not is_instance_valid(a):
								return
							var feet_a: = Vector2(a.position.x, GROUND_Y)
							Fx.spikes(_fx, feet_a, SENTINEL_ROCK, 40.0, 30.0, 4, 0.5, true)
							Fx.spikes(_fx, feet_a + Vector2(0, -1), C_EARTH, 46.0, 26.0, 4, 0.4)
							_fa("boom", to, C_EARTH, 80.0, 0.4)
							Fx.burst(_fx, to, C_EARTH, 8, 80.0, 240.0, 0.5, 2.6)
							shake(1.5)))
			else:

				var gp: = Vector2(hero_x - GOLEM_GAP, GROUND_Y - _golem_fly() - 20.0)
				Fx.rise(fx, feet + Vector2( - GOLEM_GAP, 0), C_EARTH, 26.0, _golem_fly() + 30.0, 0.6)
				Fx.smoke(_under, feet + Vector2( - GOLEM_GAP, -4), C_DUST, 8, 30.0, 20.0, 0.6, 1.0)
				Fx.ring(fx, gp, C_EARTH, 36.0, 0.4)
		"mk_echo":
			Fx.ring(fx, feet + Vector2(0, -2), C_EARTH, 90.0, 0.5, 0.26)
			Fx.ring(fx, feet + Vector2(0, -2), C_GOLD, 60.0, 0.4, 0.26)
			Fx.rune(fx, feet + Vector2(0, -2), C_EARTH, 58.0, 1.0)
		"mk_titan":
			Fx.rise(fx, feet, C_EARTH, 44.0, hh + 34.0, 0.8)
			Fx.rays(fx, mid, C_GOLD, 70.0, 10, 0.4)
			_fa("eruption", feet + Vector2(0, 5), C_EARTH, 170.0, 0.6, {"anchor": BC, "h": 50.0, "fade": 0.3})
			shake(4.0)
			flash(C_EARTH, 0.1)

		"wb_cleave":
			if ev.get("nth", false):
				Fx.slash(fx, Vector2(hero_x + 6.0, GROUND_Y - hh * 0.45), C_FIRE, reach * 0.8, -150.0, 40.0, 0.24)
				Fx.slash(fx, Vector2(hero_x + 6.0, GROUND_Y - hh * 0.45), C_EMBER, reach * 0.62, -120.0, 30.0, 0.3).t = -0.15
				_fu("boss_wave", Vector2(hero_x + 20.0, GROUND_Y + 6.0), C_FIRE, reach * 1.3, 0.45, {"anchor": Vector2(0.2, 1.0), "h": 34.0})
				Fx.burst(fx, Vector2(hero_x + reach * 0.5, GROUND_Y - 8.0), C_EMBER, 16, 110.0, 120.0, 0.55, 2.4)
				shake(2.0)
			else:
				Fx.slash(fx, front + Vector2(0, -6), C_STEEL, 42.0, -120.0, 45.0, 0.18)
				Fx.slash(fx, front + Vector2(4, -4), Color(C_FIRE, 0.7), 34.0, -100.0, 30.0, 0.22).t = -0.1
				Fx.sparks(fx, t0, C_EMBER, 18.0, 5, 0.18)
		"wb_crack":
			_fa("trail_chop", t0 + Vector2(-6, - hh * 0.35), C_STEEL, 0.0, 0.22, {"h": hh * 1.7})
			Fx.shards(fx, t0, C_BRONZE, 30.0, 9, 0.4)
			Fx.ring(fx, f0 + Vector2(0, -2), C_BRONZE, 40.0, 0.28, 0.26)
			Fx.sparks(fx, t0, C_GOLD, 22.0, 6, 0.2)
			shake(1.6)
		"wb_swing":
			var sp2: = Vector2(hero_x + 4.0, GROUND_Y - hh * 0.42)
			Fx.slash(fx, sp2, C_STEEL, 58.0, -70.0, 70.0, 0.2)
			Fx.slash(fx, sp2, Color(C_CRIMSON, 0.75), 50.0, -60.0, 60.0, 0.26).t = -0.12
			Fx.sparks(fx, t0, C_STEEL, 20.0, 6, 0.2)
		"wb_bite":
			Fx.xcut(fx, t0 + Vector2(-4, -2), C_CRIMSON, 24.0, 0.22)
			Fx.slash(fx, front, C_STEEL, 36.0, -80.0, 50.0, 0.16)
			if any_crit_ev(hits):
				Fx.glow(fx, t0, C_FIRE, 34.0, 0.3)
				Fx.rays(fx, t0, C_EMBER, 30.0, 7, 0.26)
		"wb_sweep":
			var sw: = Vector2(hero_x + 2.0, GROUND_Y - hh * 0.32)
			Fx.slash(fx, sw, C_FIRE, reach * 0.95, -30.0, 30.0, 0.24)
			Fx.slash(fx, sw, C_EMBER, reach * 0.75, -20.0, 25.0, 0.3).t = -0.2
			Fx.ring(fx, Vector2(hero_x + reach * 0.45, GROUND_Y - 2), C_FIRE, reach * 0.6, 0.3, 0.24)
			Fx.burst(fx, Vector2(hero_x + reach * 0.4, GROUND_Y - 10.0), C_EMBER, 10, 90.0, 80.0, 0.45, 2.0)
		"wb_fang":
			var g5: bool = sim.glow_eff() >= 5
			_fa("trail_chop", t0 + Vector2(-8, - hh * 0.4), C_FIRE if g5 else C_STEEL, 0.0, 0.26, {"h": hh * 2.1})
			Fx.slash(fx, front + Vector2(0, -12), C_GOLD, 56.0, -150.0, 60.0, 0.22)
			_kdelay = 0.07
			_later(0.07, func() -> void :
				Fx.rays(fx, t0, C_FIRE, 40.0, 9, 0.3)
				Fx.ring(fx, f0 + Vector2(0, -2), C_FIRE, 56.0, 0.32, 0.26)
				if g5:
					_fa("eruption", f0 + Vector2(4, 5), C_FIRE, 120.0, 0.55, {"anchor": BC, "h": 70.0, "fade": 0.25})
					_fa("boom", t0 + Vector2(0, -10), C_FIRE, 110.0, 0.45)
					flash(C_FIRE, 0.07)
				Fx.smoke(_under, f0 + Vector2(0, -4), C_DUST, 6, 26.0, 20.0, 0.6, 1.0)
				shake(3.0 if g5 else 2.0))
		"wb_wing":
			var land: = Vector2(clampf(c.x, hero_x + 60.0, hero_x + 280.0), GROUND_Y)
			var way: = minf(land.x - hero_x - 30.0, 260.0)
			for k in 3:
				_ghost(0.0, Color(C_FIRE, 0.45), 0.28 + k * 0.06, way * (0.25 + k * 0.2) * -1.0)
			hero.leap_arc(18.0, 96.0, 0.36)
			_pan( - way, 0.36)
			Sfx.play("dash")
			Fx.smoke(_under, feet + Vector2(0, -4), Color(0.25, 0.15, 0.15, 0.6), 6, 30.0, 20.0, 0.6, 1.0)
			Fx.smoke(_under, feet + Vector2(0, -4), C_DUST, 8, 30.0, 22.0, 0.6, 1.0)
			var land2: = Vector2(hero_x + 48.0, GROUND_Y)
			_kdelay = 0.34
			_later(0.34, func() -> void :
				Fx.ring(fx, land2 + Vector2(0, -2), C_FIRE, 110.0, 0.4, 0.26)
				Fx.ring(fx, land2 + Vector2(0, -2), C_EMBER, 66.0, 0.3, 0.26)
				_fa("boom", land2 + Vector2(0, -20), C_FIRE, 100.0, 0.45)
				_fu("boss_wave", land2 + Vector2(0, 8), C_FIRE, 160.0, 0.45, {"anchor": Vector2(0.5, 1.0), "h": 30.0})
				Fx.burst(fx, land2 + Vector2(0, -10), C_EMBER, 16, 130.0, 140.0, 0.55, 2.4)
				Fx.smoke(_under, land2 + Vector2(0, -4), C_DUST, 10, 56.0, 30.0, 0.8, 1.3)
				shake(4.0)
				flash(C_FIRE, 0.06))
		"wb_sky":
			var ap2: = Vector2(hero_x + 2.0, GROUND_Y - hh * 0.55)
			Fx.crescent(fx, ap2 + Vector2(10, 0), ap2 + Vector2(minf(reach * 1.3, 220.0), 0), C_STEEL, 46.0, 0.32)
			Fx.slash(fx, ap2, C_GOLD, minf(reach * 1.15, 200.0), -60.0, 60.0, 0.24)
			Fx.slash(fx, ap2, Color(C_FIRE, 0.7), minf(reach, 180.0), -50.0, 50.0, 0.3).t = -0.15
			Fx.streak(fx, ap2, ap2 + Vector2(minf(reach * 1.4, 230.0), 0), C_EMBER, 6.0, 0.24)
			shake(2.5)
		"wb_breath":
			var mouth: = hero.position + Vector2(22.0, - hh * 0.45)
			Fx.cone(fx, mouth, C_FIRE, 210.0, 14.0, 0.55)
			Fx.cone(fx, mouth, C_EMBER, 170.0, 8.0, 0.45)
			for k in 4:
				_later(0.05 * k, func() -> void :
					_fa("fireball", mouth + Vector2(40.0 + 38.0 * k, 6.0 * k), C_FIRE, 90.0, 0.4, {"rot": 0.1 * k}))
			for a: Actor in _kt:
				_fa("st_burn", Vector2(a.position.x, GROUND_Y + 2.0), Color.WHITE, 40.0, 0.5, {"anchor": BC, "fade": 0.3})
			Fx.burst(fx, mouth + Vector2(60, 0), C_EMBER, 16, 160.0, -20.0, 0.6, 2.2)
			flash(C_FIRE, 0.05)
			shake(2.0)
		"wb_cata":

			var pw2: = 1.0 + spent * 0.05
			var hitp: = Vector2(hero_x + 50.0, GROUND_Y)
			_fa("trail_chop", hitp + Vector2(-10, - hh * 0.5), C_FIRE, 0.0, 0.28, {"h": hh * 2.2})
			Fx.slash(fx, front + Vector2(0, -14), C_GOLD, 60.0, -160.0, 70.0, 0.24)
			_kdelay = 0.12
			_later(0.12, func() -> void :
				_fa("eruption", hitp + Vector2(0, 5), C_FIRE, 120.0 * pw2, 0.55, {"anchor": BC, "h": 54.0 * pw2, "fade": 0.25})
				Fx.ring(fx, hitp + Vector2(0, -2), C_FIRE, 110.0 * pw2, 0.4, 0.26)
				Fx.ring(fx, hitp + Vector2(0, -2), C_GOLD, 64.0 * pw2, 0.32, 0.26)
				Fx.crack(fx, hitp + Vector2(-60, -1), hitp + Vector2(70, -1), Color(1.0, 0.6, 0.2), 0.7)
				Fx.burst(fx, hitp + Vector2(0, -12), C_EMBER, 14 + spent * 3, 140.0, 160.0, 0.6, 2.4)
				Fx.smoke(_under, hitp + Vector2(0, -4), C_DUST, 10, 60.0, 30.0, 0.8, 1.2)
				shake(3.5 + spent * 0.5)
				flash(C_FIRE, 0.06 + spent * 0.01))
		"wb_phoenix":

			var hc0: = hero.position + Vector2(18.0, - hh * 0.5)
			var hc1: = Vector2(maxf(_kfar + 30.0, hero_x + 140.0), hc0.y - 6.0)
			Fx.comet(fx, hc0, hc1, C_FIRE, 9.0, 0.22)
			for a: Actor in _kt:
				_later(0.12, func() -> void :
					if is_instance_valid(a):
						Fx.burst(fx, _mid(a), C_EMBER, 8, 90.0, 60.0, 0.4, 2.2))
			_later(0.26, func() -> void :
				Fx.comet(fx, hc1, hc0, C_FIRE, 9.0, 0.22)
				Fx.sparks(fx, hc1, C_EMBER, 26.0, 8, 0.3))
		"wb_talon":
			Fx.slash(fx, front + Vector2(-2, -10), C_STEEL, 40.0, -130.0, 40.0, 0.16)
			Fx.slash(fx, front + Vector2(2, -2), Color(C_FIRE, 0.8), 40.0, 130.0, -40.0, 0.18).t = -0.25
			Fx.xcut(fx, t0 + Vector2(-2, -2), C_EMBER, 18.0, 0.2)
			Fx.sparks(fx, t0, C_EMBER, 18.0, 5, 0.18)
		"wb_thrust":
			var tp: = Vector2(hero_x + 10.0, GROUND_Y - hh * 0.45)
			Fx.streak(fx, tp, Vector2(t0.x + 46.0, tp.y), C_FIRE, 7.0, 0.2)
			Fx.streak(fx, tp, Vector2(t0.x + 26.0, tp.y), C_GOLD, 3.0, 0.16)
			Fx.glow(fx, t0, C_FIRE, 26.0, 0.26)
			Fx.burst(fx, Vector2(t0.x + 20.0, tp.y), C_EMBER, 8, 110.0, -10.0, 0.4, 2.0)
		"wb_bash":
			_ghost(0.0, Color(C_BRONZE, 0.45), 0.2, -14.0)
			Fx.ring(fx, t0 + Vector2(-6, 0), C_BRONZE, 36.0, 0.24, 1.0)
			Fx.shards(fx, t0, C_GOLD, 26.0, 7, 0.35)
			Fx.sparks(fx, t0, C_STEEL, 22.0, 7, 0.2)
			shake(1.8)
		"wb_claw":
			for k in 3:
				_later(0.05 * k, func() -> void :
					Fx.slash(fx, front + Vector2(0, -16.0 + 8.0 * k), C_CRIMSON.lerp(C_FIRE, 0.4 * k), 38.0, -140.0, 30.0, 0.16))
			if sim.glow_eff() >= 5:
				_later(0.14, func() -> void :
					_fa("boom", t0 + Vector2(0, -6), C_FIRE, 70.0, 0.4)
					Fx.ring(fx, f0 + Vector2(0, -2), C_FIRE, 60.0, 0.3, 0.26))
		"wb_spiral":
			var sr2: = _spin_radius()
			if tick:
				var turn2: bool = (Time.get_ticks_msec() / 140) % 2 == 0
				_fa("arc_short", mid + Vector2(0, 4), C_FIRE.lerp(C_GOLD, 0.2), sr2 * 1.4, 0.22, {"h": sr2 * 0.56, "rot": 0.5 if turn2 else PI + 0.5, "span": Vector2(0.2, 1.0)})
				Fx.ring(fx, feet + Vector2(0, -3), C_FIRE, sr2 * 0.95, 0.24, 0.26)
				Fx.burst(fx, feet + Vector2(0, - hh * 0.4), C_EMBER, 5, sr2, -30.0, 0.35, 1.8)
			else:
				Fx.rays(fx, mid, C_FIRE, sr2 * 0.7, 9, 0.3)
				Fx.glow(fx, mid, C_FIRE, sr2 * 0.5, 0.3)
		"wb_rift":
			if tick:
				var rx: = c.x + randf_range(-26, 26)
				_fa("eruption", Vector2(rx, GROUND_Y + 5.0), C_FIRE, 70.0, 0.45, {"anchor": BC, "h": 40.0, "fade": 0.3})
				Fx.burst(fx, Vector2(rx, GROUND_Y - 6.0), C_EMBER, 5, 60.0, 140.0, 0.45, 2.0)
			else:
				Fx.crack(fx, f0 + Vector2(-56, -1), f0 + Vector2(56, -1), Color(1.0, 0.55, 0.15), 3.0)
				Fx.glow(fx, f0 + Vector2(0, -4), C_FIRE, 50.0, 0.4, 0.4)
				Fx.smoke(_under, f0 + Vector2(0, -4), C_DUST, 6, 46.0, 20.0, 0.6, 1.0)
				shake(2.0)
		"wb_charge":
			var cx2: = clampf(_kfar + 20.0, hero_x + 60.0, hero_x + 280.0)
			var cway: = minf(cx2 - hero_x, 260.0)
			for k in 3:
				_ghost(0.0, Color(C_FIRE, 0.5 - k * 0.12), 0.24 + k * 0.05, - cway * (0.3 + k * 0.2))
			_pan( - cway, 0.22)
			Sfx.play("dash")
			Fx.streak(fx, feet + Vector2(0, - hh * 0.5), feet + Vector2(cway, - hh * 0.5), C_FIRE, 14.0, 0.3)
			Fx.wave(fx, Vector2(hero_x, GROUND_Y), Vector2(hero_x + cway, GROUND_Y), C_EMBER, 26.0, 0.4)
			for a: Actor in _kt:
				Fx.burst(fx, _mid(a), C_EMBER, 6, 80.0, 60.0, 0.4, 2.0)
			shake(3.0)
		"wb_brand":
			if tick:
				var bp: = Vector2(c.x, GROUND_Y)
				_fa("eruption", bp + Vector2(0, 5), C_FIRE, 130.0, 0.6, {"anchor": BC, "h": 70.0, "fade": 0.3})
				_fa("boom", bp + Vector2(0, -24), C_GOLD, 90.0, 0.45)
				Fx.ring(fx, bp + Vector2(0, -2), C_FIRE, 120.0, 0.4, 0.26)
				Fx.burst(fx, bp + Vector2(0, -16), C_EMBER, 20, 150.0, 220.0, 0.7, 2.6)
				shake(4.0)
				flash(C_FIRE, 0.07)
			else:
				Fx.streak(fx, mz, t0 + Vector2(0, - hh * 0.4), C_FIRE, 4.0, 0.2)
				for a: Actor in _kt:
					Fx.sigil(fx, a.position + Vector2(0, - minf(a.height, 96.0) - 14.0), C_FIRE, 9.0, 1, 1.4)
				Fx.reticle(fx, f0 + Vector2(0, -4), C_FIRE, 24.0, 1.4)
		"wb_gale":

			var gp2: = hero.position + Vector2(10.0, - hh * 0.5)
			for a2: Actor in _kt:
				var chn: = Fx.chain(fx, gp2, Color(1.0, 0.45, 0.25), 0.5)
				var ctw2: = chn.create_tween()
				ctw2.tween_property(chn, "to", _mid(a2), 0.1)
				ctw2.tween_property(chn, "to", gp2 + Vector2(30, 0), 0.28).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
			Fx.sparks(fx, gp2, C_EMBER, 30.0, 8, 0.3)
			Fx.wave(fx, Vector2(maxf(_kfar + 30.0, hero_x + 180.0), GROUND_Y), Vector2(hero_x + 20.0, GROUND_Y), C_EMBER, 40.0, 0.45)
			for a: Actor in _kt:
				Fx.streak(fx, _mid(a), feet + Vector2(30, - hh * 0.5), Color(C_FIRE, 0.6), 4.0, 0.3)
			Fx.smoke(_under, Vector2(hero_x + 90.0, GROUND_Y - 4), C_DUST, 10, 90.0, 20.0, 0.7, 1.1)
			shake(2.5)
		"aura_ember":
			if ev.get("burst", false):
				_fa("eruption", feet + Vector2(30, 5), C_FIRE, 180.0, 0.55, {"anchor": BC, "h": 60.0, "fade": 0.25})
				Fx.ring(fx, feet + Vector2(0, -2), C_FIRE, 150.0, 0.4, 0.26)
				Fx.burst(fx, feet + Vector2(0, -12), C_EMBER, 22, 170.0, 150.0, 0.6, 2.6)
				shake(3.0)
			else:
				for a: Actor in _kt:
					Fx.burst(fx, Vector2(a.position.x, GROUND_Y - 6.0), C_EMBER, 4, 40.0, -40.0, 0.4, 1.6)
					Fx.glow(fx, Vector2(a.position.x, GROUND_Y - 4.0), C_FIRE, 18.0, 0.25, 0.4)
		"aura_torment":
			if ev.get("burst", false):
				Fx.knives(fx, feet + Vector2(0, - hh * 0.45), AURA_FX_COL["torment"], 120.0, 14, 0.4, 200.0, 360.0)
				Fx.ring(fx, feet + Vector2(0, -2), AURA_FX_COL["torment"], 130.0, 0.35, 0.26)
				shake(2.0)
			else:
				for a: Actor in _kt:
					Fx.slash(fx, _mid(a) + Vector2(randf_range(-6, 6), randf_range(-8, 8)), AURA_FX_COL["torment"], 18.0, randf_range(-160, -20), 40.0, 0.12)
		"aura_dread":
			if ev.get("burst", false):
				Fx.ring(fx, feet + Vector2(0, -2), AURA_FX_COL["dread"], 140.0, 0.45, 0.26)
				Fx.wave(fx, feet + Vector2(0, - hh * 0.3), feet + Vector2(140, - hh * 0.3), AURA_FX_COL["dread"], 40.0, 0.45)
				shake(2.0)
			else:
				for a: Actor in _kt:
					Fx.glow(fx, _mid(a), AURA_FX_COL["dread"], 16.0, 0.3, 0.5)
		"dragonform":

			Fx.ring(fx, feet + Vector2(0, -2), C_FIRE, 170.0, 0.45, 0.26)
			Fx.ring(fx, feet + Vector2(0, -2), Color(0.6, 0.05, 0.05), 120.0, 0.35, 0.26)
			_fu("boss_wave", feet + Vector2(0, 8), C_FIRE, 220.0, 0.45, {"anchor": Vector2(0.5, 1.0), "h": 26.0})
			for a: Actor in _kt:
				Fx.burst(fx, _mid(a), C_EMBER, 5, 60.0, 80.0, 0.4, 2.0)
		"wb_form":
			Fx.rise(fx, feet, C_FIRE, 60.0, hh + 70.0, 0.9)
			Fx.rays(fx, mid, C_EMBER, 90.0, 14, 0.5)
			_fa("eruption", feet + Vector2(0, 5), C_FIRE, 150.0, 0.65, {"anchor": BC, "h": 80.0, "fade": 0.3})
			_fu("ritual", feet + Vector2(0, 6), C_FIRE, 150.0, 0.9, {"anchor": Vector2(0.5, 1.0)})
			Fx.burst(fx, mid, C_EMBER, 26, 180.0, 120.0, 0.8, 2.8)
			shake(6.0)
			flash(C_FIRE, 0.16)
		"wb_ward":
			Fx.dome(fx, feet + Vector2(0, -2), C_BRONZE, 52.0, hh + 16.0, 0.6)
			Fx.shards(fx, mid, C_GOLD, 40.0, 10, 0.5)
			Fx.ring(fx, feet + Vector2(0, -2), C_BRONZE, 70.0, 0.4, 0.26)
		"wb_roar":
			var rp: = hero.position + Vector2(16.0, - hh * 0.72)
			for k in 3:
				_later(0.08 * k, func() -> void :
					Fx.ring(fx, rp, Color(C_FIRE, 0.8 - 0.2 * k), 70.0 + 50.0 * k, 0.4, 1.0))
			Fx.wave(fx, rp, rp + Vector2(200, 10), C_EMBER, 46.0, 0.5)
			Fx.smoke(_under, Vector2(hero_x + 80.0, GROUND_Y - 4), C_DUST, 10, 80.0, 20.0, 0.7, 1.2)
			shake(4.0)
		"wb_bell":

			var bx: float = _kc.x
			var bp: = Vector2(bx, GROUND_Y - 70.0)
			Fx.glow(fx, bp, Color(0.55, 0.12, 0.1), 34.0, 0.45, 0.5)
			for k in 2:
				_later(0.09 * k, func() -> void :
					Fx.ring(fx, bp + Vector2(0, 30.0), Color(0.9, 0.3, 0.2, 0.7 - 0.25 * k), 60.0 + 40.0 * k, 0.45, 0.45))
			Fx.ring(fx, Vector2(bx, GROUND_Y - 3.0), Color(C_EMBER, 0.6), 70.0, 0.35, 0.22)
			Fx.smoke(_under, Vector2(bx, GROUND_Y - 4), C_DUST, 4, 50.0, 14.0, 0.5, 1.0)
		"wb_vow":

			var vp: = Vector2(hero_x, GROUND_Y - 6.0)
			Fx.ring(fx, vp, Color(1.0, 0.35, 0.15, 0.85), 130.0, 0.45, 0.24)
			Fx.rays(fx, hero.position + Vector2(0, - hh * 0.5), Color(1.0, 0.4, 0.2), 70.0, 10, 0.35)
			Fx.burst(fx, vp, C_EMBER, 14, 90.0, 140.0, 0.55, 2.0)
			shake(3.0)
		"wb_ash":
			var zx: float = _kc.x
			for k in 6:
				_later(0.06 * k, func() -> void :
					Fx.comet(fx, Vector2(zx - 60.0 + 24.0 * k, GROUND_Y - 200.0), Vector2(zx - 40.0 + 20.0 * k, GROUND_Y - 6.0), C_EMBER, 6.0, 0.22))
			Fx.burst(fx, Vector2(zx, GROUND_Y - 8.0), C_EMBER, 10, 80.0, 120.0, 0.5, 2.0)
			Fx.glow(fx, Vector2(zx, GROUND_Y - 4.0), C_FIRE, 60.0, 0.35, 0.35)
		_:
			if ev.get("burst", false):

				var bcol: Color = TYPE_COLORS.get(_ktype, C_GOLD)
				Fx.ring(fx, feet + Vector2(0, -3), bcol, 110.0, 0.4, 0.26)
				Fx.rays(fx, mid, bcol, 60.0, 8, 0.3)
				return true
			return false
	if ev.get("again", false) and sim.st["buffs"].has("umbral") and not tick:

		Fx.slash(fx, front + Vector2(-22, 0), C_SHADOW, 40.0, 110.0, -80.0, 0.24).t = -0.5
		Fx.glow(fx, front + Vector2(-22, 0), C_SHADOW, 30.0, 0.3)
	return true



func any_crit_ev(hits: Array) -> bool:
	for h: Array in hits:
		if bool(h[2]):
			return true
	return false


func _look_generic(id: String, ab: Dictionary, tick: bool, far: bool, basic: bool, type: String, tcol: Color) -> void :
	var groups: Array = ab.get("hits", [])
	var area: String = str(groups[0]["a"]) if not groups.is_empty() else ""
	if ab.has("summon"):
		for a: Actor in _kt:
			Fx.shot(_fx, _kmid + Vector2(-26, -30), _mid(a), tcol, 4.0, 0, 0.12)
	elif groups.is_empty() and not ab.is_empty():
		if not tick:
			Fx.rise(_fx, hero.position, tcol, 34.0, hero.height + 12.0, 0.7)
			Fx.rune(_fx, hero.position + Vector2(0, -2), tcol, 46.0, 0.8)
	elif far:
		var arrow: bool = _hero_cls == "ranger" and type in ["physical", "poison"]
		for a: Actor in _kt:
			Fx.shot(_fx, _kmz, _mid(a), tcol.lerp(Color(1.0, 0.95, 0.7), 0.25 if arrow else 0.0), 3.0 if basic else 5.0, 1 if arrow else 0, 0.1)
		if area == "splash" and not _kt.is_empty() and not tick:
			Fx.ring(_fx, _kc + Vector2(0, -30), tcol, 60.0 * _kp, 0.32)
	elif area in ["near", "all", "splash"]:
		var reach_px: float = clampf(_kfar - hero_x, 60.0, 150.0)
		Fx.slash(_fx, Vector2(hero_x + 10.0, GROUND_Y - hero.height * 0.45), Color(1.0, 0.95, 0.85).lerp(tcol, 0.5), reach_px, -75.0, 55.0, 0.22)
		if not basic:
			Fx.ring(_fx, Vector2(hero_x + reach_px * 0.6, GROUND_Y - 2), tcol, reach_px * 0.8, 0.35, 0.28)
	else:
		Fx.slash(_fx, _kfront, Color(1.0, 0.95, 0.85).lerp(tcol, 0.45), 30.0 * _kp + 8.0, -70.0, 60.0, 0.18)
		if not basic:
			Fx.slash(_fx, _kfront + Vector2(6, 0), tcol, 44.0 * _kp, 80.0, -50.0, 0.24)





const ZONE_LOOK: = {"r_keg": ["z_keg", C_FIRE, false, false], "r_rain": ["z_barbs", C_VENOM, true, false], 
	"m_ring": ["z_rime", C_ICE, true, true], "m_meteor": ["z_meteor", C_FIRE, false, false], 
	"mk_pillar": ["z_meteor", C_EARTH, false, false], "mk_mountain": ["z_meteor", C_EARTH, false, false], "mk_spikes": ["z_barbs", C_EARTH, true, false], 
	"el_ring": ["z_rime", C_ARCANE, true, true], "el_hail": ["z_rime", C_ICE, true, true]}

const BUFF_LOOK: = {"banner": ["a_banner", C_RESOLVE, 30.0, false], "aegis": ["a_aegis", C_GOLD, 42.0, true], 
	"last_stand": ["a_stand", C_CRIMSON, 30.0, true], "heat": ["a_heat", C_FIRE, 26.0, true], "vantage": ["a_wind", C_WIND, 30.0, true], 
	"decoy": ["decoy", C_CRIMSON, DECOY_DX, false], "phase": ["a_phase", C_ARCANE, 26.0, true], "spellward": ["a_ward", C_ARCANE, 38.0, true], 
	"veil": ["a_veil", Color(0.14, 0.1, 0.22), 24.0, false], "riposte": ["a_riposte", C_WIND, 32.0, true], 
	"reaper": ["a_reaper", C_CRIMSON, 30.0, true], "granite": ["a_bubble", C_EARTH, 32.0, true], "titan": ["a_heat", C_EARTH, 30.0, true], 
	"echo_earth": ["a_wind", C_EARTH, 30.0, true], "u_bulwark": ["a_bubble", C_GOLD, 30.0, true], 
	"m_stoneskin": ["a_bubble", C_EARTH, 32.0, true], "m_meat": ["a_bubble", Color(0.75, 0.9, 0.6), 30.0, true], 
	"m_gel": ["a_bubble", Color(0.5, 0.9, 1.0), 30.0, true], "m_shell": ["a_bubble", Color(0.9, 0.85, 0.7), 30.0, true], 
	"guard": ["a_guard", C_STEEL, 26.0, true], "dance": ["a_riposte", C_CRIMSON, 32.0, true], "momentum": ["a_wind", C_EARTH, 28.0, true], "windup": ["a_windup", C_EMBER, 30.0, true], 
	"prismatic": ["prism", Color.WHITE, 40.0, true], "prism_ward": ["a_ward", C_STORM, 38.0, true], "avatar": ["a_heat", C_ARCANE, 30.0, true]}

const SUMMON_LOOK: = {"m_storm": ["cloud", C_BOLT, 34.0, false], "el_flame": ["wisp", C_FIRE, 30.0, true], 

}


const ALLY_SPRITE: = {"k_squire": ["summons/spectral_squire", 36.0, 0.0, 1, "physical"], "k_legion": ["summons/phantom_lord", 46.0, 0.0, 2, "physical"], 
	"r_ballista": ["summons/ballista", 42.0, 0.0, 1, "physical"], "r_bear": ["summons/grove_warden", 54.0, 0.0, 1, "physical"], 
	"m_imps": ["summons/ember_imp", 28.0, 18.0, 1, "fire"], "m_colossus": ["summons/ember_colossus", 60.0, 0.0, 1, "fire"], 
	"a_shades": ["summons/shade", 38.0, 6.0, 1, "physical"], "a_ravens": ["summons/blood_bat", 22.0, 46.0, 3, "physical"], 
	"mk_spirits": ["summons/rune_spirit", 32.0, 0.0, 1, "physical"], "el_wisps": ["summons/aether_ooze", 26.0, 0.0, 1, "lightning"], 
	"r_hawk": ["summons/sky_hunter", 26.0, 52.0, 1, "physical"]}

const ALLY_TINT: = {"physical": Color(0.78, 0.88, 1.0), "fire": Color(1.0, 0.62, 0.45), "cold": Color(0.62, 0.86, 1.15), "lightning": Color(1.05, 1.0, 0.55), 
	"poison": Color(0.68, 1.0, 0.55)}
const ALLY_COL: = {"physical": Color(0.78, 0.82, 0.92), "fire": Color(1.0, 0.55, 0.25), "cold": Color(0.55, 0.85, 1.0), "lightning": Color(0.95, 0.9, 0.45), 
	"poison": Color(0.55, 0.9, 0.4)}
const HAWK_COL: = Color(0.62, 0.46, 0.3)
const DECOY_DX: = 40.0



func _spin_radius() -> float:
	var groups: Array = Defs.ABILITIES["k_tempest"]["hits"]
	return clampf((_dist_x(float(groups[0].get("r", 40))) - hero_x) * 0.8, 90.0, 180.0)



func _dist_x(d: float) -> float:
	var gap: float = maxf(0.0, d - float(Defs.HERO_SIZE_DM + 4))
	return hero_x + HERO_BODY + 14.0 + (minf(gap, MELEE_DM) * MELEE_SQUEEZE + maxf(0.0, gap - MELEE_DM)) * ppd




func _sync_auras() -> void :
	var want: = {}
	var st: Dictionary = sim.st
	if hero != null and str(st["phase"]) != "dead":
		var per_id: = {}
		for z: Dictionary in st["zones"]:
			var id: String = z["id"]
			if not ZONE_LOOK.has(id):
				continue
			var look: Array = ZONE_LOOK[id]
			var k: int = int(per_id.get(id, 0))
			per_id[id] = k + 1
			var ab: Dictionary = Defs.ABILITIES[id]
			var groups: Array = ab.get("hits", [])
			var r: float = clampf(float(groups[0].get("r", 20)) * ppd if not groups.is_empty() else 80.0, 44.0, 150.0)
			var x: float = _dist_x(float(z["at"]))
			if _zone_px.has(id):

				x = float(_zone_px[id][0]) - float(int(_zone_px[id][1]) - int(z["at"])) * ppd
			want["%s#%d" % [id, k]] = [look[0], Vector2(x, GROUND_Y - 1.0), look[1], r, GROUND_Y - 34.0, look[2], look[3], false, float(ab["zone"][0]) / 1000.0]
		var chan: Dictionary = st["chan"]
		if str(chan.get("id", "")) == "k_tempest":
			var cab: Dictionary = Defs.ABILITIES["k_tempest"]
			var slow: float = float(cab["chan"][1])
			var fast: float = float(cab["ramp"][1])
			var hot: float = clampf((slow - float(chan.get("iv", slow))) / maxf(1.0, slow - fast), 0.0, 1.0)
			want["chan#k_tempest"] = ["a_spin", hero.position, C_STEEL, _spin_radius(), hero.height, true, true, true, hot]
		var ally_n: = 0
		for id: String in st["sum"]:
			var lk: String = str(Defs.ABILITIES[id].get("src", id)) if Defs.ABILITIES.has(id) else id
			if SUMMON_LOOK.has(lk):
				var sl: Array = SUMMON_LOOK[lk]
				var scol: Color = sl[1] if sl[1] != null and lk == id else ALLY_COL.get(str(Defs.ABILITIES[id]["type"]), Color.WHITE)
				var srad: float = float(sl[2])
				if str(sl[0]).begins_with("ally_") and str(sl[0]) != "ally_bird":
					srad += ally_n * 66.0
					ally_n += 1
				want["sum#" + id] = [sl[0], hero.position, scol, srad, hero.height, sl[3], false, true, float(sim.summon_count(id))]
		for id: String in st["buffs"]:
			if BUFF_LOOK.has(id):
				var bl: Array = BUFF_LOOK[id]
				want["buff#" + id] = [bl[0], hero.position, bl[1], bl[2], hero.height, bl[3], false, true, float(int(st["buffs"][id][1]))]
	for key: String in _auras.keys():
		var f: Variant = _auras[key]
		if f == null or not is_instance_valid(f):
			_auras.erase(key)
		elif not want.has(key):
			f.stop()
			_auras.erase(key)
	for key: String in want:
		var w: Array = want[key]
		if not _auras.has(key):
			_auras[key] = Fx.keep(_under if w[6] else _fx, str(w[0]), w[1], w[2], float(w[3]), float(w[4]), bool(w[5]))
		else:
			_auras[key].position = w[1] if w[7] else _auras[key].position.lerp(w[1], 0.5)
		if not key.begins_with("r_") and not key.begins_with("m_") or key.begins_with("sum#"):
			_auras[key].arg2 = float(w[8])
			if key.begins_with("sum#"):
				_auras[key].radius = float(w[3])
		elif _auras[key].arg2 == 0.0:
			_auras[key].arg2 = float(w[8])
	if hero != null:
		hero.spin = false

		var seen: = 1.0
		if str(st["phase"]) != "dead":
			if st["buffs"].has("phase"):
				seen = 0.25
			elif st["buffs"].has("veil"):
				seen = 0.6
		hero.sprite.self_modulate.a = seen
	_sync_twin()
	_sync_golem()




func _sync_golem() -> void :
	var on: bool = hero != null and sim.st["sum"].has("mk_golem") and str(sim.st["phase"]) != "dead"
	if not on:
		if _golem != null and is_instance_valid(_golem):
			var g: = _golem
			g.create_tween().tween_property(g, "modulate:a", 0.0, 0.3).finished.connect(g.queue_free)
		_golem = null
		return
	if _golem == null or not is_instance_valid(_golem):
		var key: = "summons/stone_sentinel"
		var box: Array = Art.actor_db(key)["_box"]
		_golem = Actor.new()
		_actors.add_child(_golem)
		_golem.setup(key, false, minf(Art.ACTOR_SCALE, GOLEM_HEIGHT / (float(box[3]) - float(box[1]))), _golem_fly())
		_golem.pace = false
		_golem.z_index = LANE_Z_HERO - 1
		_golem.position = Vector2(hero_x - GOLEM_GAP, GROUND_Y)
		_golem.target_x = _golem.position.x
		_golem.modulate.a = 0.0
		_golem.create_tween().tween_property(_golem, "modulate:a", 1.0, 0.35)
	_golem.target_x = hero_x - GOLEM_GAP
	_golem.position.y = GROUND_Y
	_golem.play_move(_hero_runs() and not hero.dying)



func _hurl_rock(a: Vector2, b: Vector2, dur: float, done: Callable) -> void :
	var rock: = Node2D.new()
	rock.position = a
	rock.z_index = 20
	rock.scale = Vector2(1.5, 1.5)
	var pts: = PackedVector2Array([Vector2(-5, -3), Vector2(-1, -6), Vector2(4, -4), Vector2(6, 0), Vector2(3, 5), Vector2(-3, 5), Vector2(-6, 1)])
	var rim: = Polygon2D.new()
	rim.polygon = pts
	rim.color = Color(0.11, 0.09, 0.08)
	rim.scale = Vector2(1.25, 1.25)
	rock.add_child(rim)
	var body: = Polygon2D.new()
	body.polygon = pts
	body.color = SENTINEL_ROCK
	rock.add_child(body)
	var lit: = Polygon2D.new()
	lit.polygon = PackedVector2Array([Vector2(-4, -2), Vector2(-1, -5), Vector2(3, -3), Vector2(0, -1)])
	lit.color = SENTINEL_ROCK.lightened(0.3)
	rock.add_child(lit)
	var ember: = Polygon2D.new()
	ember.polygon = PackedVector2Array([Vector2(1, 1), Vector2(3, 0), Vector2(2, 3)])
	ember.color = Color(1.0, 0.72, 0.3)
	rock.add_child(ember)
	_fx.add_child(rock)
	var lift: float = clampf(absf(b.x - a.x) * 0.12, 10.0, 34.0)
	var puffs: = [0]
	var tw: = rock.create_tween()
	tw.tween_method( func(t: float) -> void :
		rock.position = a.lerp(b, t) + Vector2(0, - sin(t * PI) * lift)
		rock.rotation = t * TAU * 1.5
		if int(t * 8.0) > int(puffs[0]):
			puffs[0] = int(t * 8.0)
			Fx.smoke(_under, rock.position, C_DUST, 1, 4.0, 4.0, 0.3, 0.6), 0.0, 1.0, dur)
	tw.finished.connect( func() -> void :
		rock.queue_free()
		if done.is_valid():
			done.call())



func _golem_fly() -> float:
	return (hero.height if hero != null else 80.0) + GOLEM_ABOVE



func _golem_fist() -> Vector2:
	var x: float = (_golem.position.x if _golem != null and is_instance_valid(_golem) else hero_x - GOLEM_GAP) + 18.0
	return Vector2(x, GROUND_Y - _golem_fly() - 18.0)


var _golem: Actor
var _ash_text_at: = -10000
var _knight_text_at: = {}



func _knight_text(key: String, a: Actor, col: Color) -> void :
	var now: int = Time.get_ticks_msec()
	if now - int(_knight_text_at.get(key, -10000)) < 900:
		return
	_knight_text_at[key] = now
	float_text(L.t(key), a.position + Vector2(0, - minf(a.height, 96.0) - 30.0), col, 15, 22.0, 1.0, true)



func _knell_toll(a: Actor) -> void :
	var top: Vector2 = a.position + Vector2(0, - minf(a.height, 96.0) * 0.55)
	var foot: = Vector2(a.position.x, GROUND_Y)
	for k in 3:
		Fx.ring(_fx, top, C_BRONZE, 34.0 + k * 24.0, 0.5, 0.55).t = - k * 0.09
	Fx.glow(_fx, top, C_BRONZE, 48.0, 0.42)
	Fx.rays(_fx, top, C_GOLD, 44.0, 12, 0.32)
	Fx.ring(_fx, foot + Vector2(0, -2), C_BRONZE, 72.0, 0.45, 0.26)
	Fx.smoke(_under, foot + Vector2(0, -4), C_DUST, 4, 30.0, 18.0, 0.5, 0.9)
	var now: int = Time.get_ticks_msec()
	if now - int(_knight_text_at.get("knell_snd", -10000)) > 140:
		_knight_text_at["knell_snd"] = now
		Sfx.play("knell_toll", 0.04)
		shake(2.0)
	_knight_text("msg_toll", a, C_BRONZE.lightened(0.2))



func _skewer_yank(ev: Dictionary) -> void :
	var to_x: float = _dist_x(float(ev.get("at", 20)))
	var land: = Vector2(to_x, GROUND_Y - 30.0)
	var red: = Color(0.95, 0.42, 0.38)
	var any: Actor = null
	for i: Variant in ev.get("n", []):
		var a: Variant = _enemy(int(i))
		if a == null:
			continue
		any = a
		var from: Vector2 = _mid(a)
		Fx.streak(_fx, from, land, Color(0.78, 0.82, 0.9), 4.0, 0.22)
		Fx.streak(_fx, from, land, red, 1.5, 0.26)
		Fx.sparks(_fx, from, red, 18.0, 4, 0.2)
	Fx.ring(_fx, Vector2(to_x, GROUND_Y - 2.0), red, 56.0, 0.38, 0.26)
	Fx.glow(_fx, land, red, 34.0, 0.3)
	Fx.smoke(_under, Vector2(to_x, GROUND_Y - 4.0), C_DUST, 6, 30.0, 20.0, 0.6, 1.0)
	shake(2.5)
	if any != null:
		_knight_text("msg_yank", any, red.lightened(0.2))



func _knight_proc(src: String, a: Actor) -> void :
	var at: Vector2 = _mid(a)
	if src == "k_guard":
		var from: = hero.position + Vector2(24, - hero.height * 0.55)
		Fx.streak(_fx, from, at, C_STEEL, 5.0, 0.12)
		Fx.slash(_fx, at + Vector2(-12, 0), Color(1.0, 0.97, 0.9), 26.0, -60.0, 60.0, 0.16)
		Fx.sparks(_fx, at, Color(1.0, 0.95, 0.8), 26.0, 8, 0.2)
		_knight_text("msg_counter", a, C_STEEL)
	else:
		Fx.sparks(_fx, at, Color(0.95, 0.42, 0.38), 28.0, 8, 0.24)
		_impact(at, "physical", 1.0, false)
const GOLEM_GAP: = 36.0
const GOLEM_ABOVE: = -24.0
const SENTINEL_ROCK: = Color(0.5, 0.43, 0.36)
const GOLEM_HEIGHT: = 40.0



func _sync_twin() -> void :
	var on: bool = hero != null and sim.st["buffs"].has("umbral") and str(sim.st["phase"]) != "dead"
	if not on:
		if _twin != null:
			_twin.queue_free()
			_twin = null
		return
	if _twin == null or not is_instance_valid(_twin):
		_twin = Sprite2D.new()
		_twin.centered = false
		_twin.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		_twin.material = Art.pixel()
		_twin.modulate = Color(0.42, 0.3, 0.9, 0.0)
		_twin.z_index = LANE_Z_HERO - 1
		_actors.add_child(_twin)
		_twin.create_tween().tween_property(_twin, "modulate:a", 0.72, 0.3)


func _move_twin() -> void :
	if _twin == null or not is_instance_valid(_twin) or hero == null:
		return
	_twin.texture = hero.sprite.sprite_frames.get_frame_texture(hero.sprite.animation, hero.sprite.frame)
	_twin.offset = hero.sprite.offset
	_twin.scale = hero.sprite.scale
	_twin.position = hero.position + hero.sprite.position + Vector2(-26, 0)


const HEAVY_HIT_PCT: = 15




func _enemy_attack(ev: Dictionary) -> void :
	var i: int = ev["i"]
	var dmg: int = ev["d"]
	var crit: bool = ev.get("c", false)
	var type: String = str(ev.get("t", "physical"))
	var ecol: Color = TYPE_COLORS.get(type, Color.WHITE)
	var ead: Dictionary = DeskData.EABIL.get(str(ev.get("a", "")), {})
	var special: bool = not ead.is_empty() and not ead["basic"]
	var hero_mid: Vector2 = hero.position + Vector2(0, - hero.height * 0.5)
	var a: Variant = _enemy(i)
	if ev.get("z", false):

		Fx.pillar(_fx, hero.position, ecol, 30.0, 84.0, 0.35)
		Fx.ring(_fx, hero.position + Vector2(0, -2), ecol, 46.0, 0.3, 0.28)
	elif a != null:
		var from: Vector2 = a.position + Vector2( - a.half_width * 0.7, - minf(a.height, 110.0) * 0.55)
		if ead.get("death", false):

			Fx.ring(_fx, a.position + Vector2(0, - a.height * 0.4), ecol, 70.0, 0.35)
			Fx.burst(_fx, a.position + Vector2(0, - a.height * 0.4), ecol, 16, 150.0, 120.0, 0.6, 3.0)
		elif ead.has("chan"):
			if type == "lightning":
				Fx.lightning(_fx, hero_mid + Vector2(randf_range(-40, 40), - GROUND_Y), hero_mid, ecol, 0.24)
			else:
				Fx.beam(_fx, from, hero_mid, ecol, 8.0, 0.24)
		elif ev.get("p", false):
			a.attack()
			Fx.shot(_fx, from, hero_mid, ecol.lerp(Color(0.85, 0.5, 1.0), 0.3), 6.0 if special else 4.0, 0, 0.12)
		else:
			a.attack()
			Fx.slash(_fx, hero.position + Vector2(26, - hero.height * 0.5), ecol.lerp(Color(1.0, 0.5, 0.45), 0.5), 34.0 if special else 22.0, 250.0, 120.0, 0.16)
			if special:
				Fx.ring(_fx, hero.position + Vector2(0, -2), ecol, 54.0, 0.3, 0.28)
	hero.hurt()

	if not ev.get("z", false) and a != null and not ead.get("death", false):

		Sfx.play("e_shot" if ev.get("p", false) else ("e_cast" if ead.has("chan") or (special and type != "physical") else "e_melee"), 0.1)
	Sfx.play("hurt_" + str(Sfx.ARMOR.get(_hero_cls, "leather")), 0.1)
	if crit or dmg * 100 >= int(sim.hs["max_hp"]) * HEAVY_HIT_PCT:
		shake(2.5)
	spawn_fx("hit_spark", hero.position + Vector2(4, - hero.height * 0.5), 0.7, ecol.lerp(Color(1.0, 0.45, 0.4), 0.6))
	if dmg <= 0:
		return
	if crit:

		float_text("-" + L.short(dmg) + "!", hero.position + Vector2(randf_range(-22, -6), - hero.height - 6), Color("ff3b30"), 20, 30.0, 0.9, true)
	else:
		float_text("-" + L.short(dmg), hero.position + Vector2(randf_range(-22, -6), - hero.height - 2), Color("ff6b5e"), 15, 24.0, 0.8, true)



func _enemy_cast(i: int, id: String) -> void :
	var a: Variant = _enemy(i)

	if a == null or a.dying or i >= sim.st["enemies"].size():
		return
	var e: Dictionary = sim.st["enemies"][i]
	var ead: Dictionary = DeskData.EABIL.get(id, {})
	var col: Color = BOSS_COL if e["boss"] else (MINI_COL if e.get("mini", false) else ECAST_COL)

	if names_on or e["boss"] or e.get("mini", false):
		float_text(L.eab(id), a.position + Vector2(0, - minf(a.height, 96.0) - 22), col, 14, 14.0, 1.3, true)
	Sfx.play("e_bigcast" if e["boss"] or e.get("mini", false) else "e_cast", 0.08)
	if not ead.has("chan"):
		a.attack()
	for f: Array in ead.get("fx", []):
		match str(f[0]):
			"zone":

				var zcol: Color = TYPE_COLORS.get(str(f[5]), Color.WHITE)
				Fx.ring(_fx, hero.position + Vector2(0, -2), zcol, 52.0, maxf(0.3, float(f[1]) / 1000.0 + 0.2), 0.28)
			"st":
				if str(DeskData.ESTATUS[str(f[1])]["on"]) == "self":
					Fx.rise(_fx, a.position, STATUS_COLORS.get(str(f[1]), col), maxf(24.0, a.half_width * 1.4), minf(a.height, 96.0), 0.7)
			"dash":
				Fx.sparks(_fx, a.position + Vector2(0, -6), Color(0.9, 0.85, 0.75), 30.0, 8, 0.3)
	if ead.has("self"):
		Fx.rise(_fx, a.position, STATUS_COLORS.get(str(ead["self"]), col), maxf(24.0, a.half_width * 1.4), minf(a.height, 96.0), 0.7)
	if id.begins_with("Ss"):
		_ss_cast(a, id)


func _loot(i: int, item: Dictionary, sold: bool) -> void :
	var a: Variant = _enemy(i)
	var pos: Vector2 = a.position if a != null else Vector2(hero_x + 100, GROUND_Y)
	pos.x += randf_range(-14, 14)
	var rar: int = item["rar"]
	var col: Color = UITheme.item_color(item)
	var ic: = Sprite2D.new()
	ic.texture = Art.icon(item)
	var s: = 30.0 / ic.texture.get_width()
	ic.scale = Vector2(s, s) * 0.4
	ic.position = pos + Vector2(0, -24)
	ic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS if str(item["base"]).begins_with("w/") else CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_fx.add_child(ic)
	var tw: = ic.create_tween()
	tw.tween_property(ic, "scale", Vector2(s, s), 0.18).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(ic, "position:y", pos.y - 52, 0.25).set_ease(Tween.EASE_OUT)
	if sold:

		ic.modulate = Color(1, 1, 1, 0.55)
		tw.tween_property(ic, "modulate:a", 0.0, 0.4)
	else:

		tw.tween_interval(0.12)
		tw.tween_property(ic, "position", loot_target(), 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tw.parallel().tween_property(ic, "scale", Vector2(s, s) * 0.6, 0.45)
		tw.tween_property(ic, "modulate:a", 0.0, 0.12)
	tw.tween_callback(ic.queue_free)
	if not sold:
		Sfx.play("legend" if rar >= Defs.Rarity.LEGENDARY else ("loot_rare" if rar == Defs.Rarity.RARE else "loot"), 0.0 if rar >= Defs.Rarity.LEGENDARY else 0.08)
	if rar >= Defs.Rarity.RARE and not sold:
		spawn_fx("drop_beam", pos + Vector2(0, -74), 0.62, col, 16.0)
		float_text(L.item_name(item), pos + Vector2(0, -70), col, 14, 26.0, 2.0, true)
	if Items.is_stone(item) and rar < Defs.Rarity.RARE and not sold:
		float_text(L.item_name(item), pos + Vector2(0, -70), col, 13, 26.0, 1.8, true)
	if Items.is_kon(item):
		_big_find(pos, col, L.t("msg_kon_big"))
	elif Items.is_bless(item):
		_big_find(pos, col, L.t("msg_bless_big"))
	elif Items.is_pouch(item) and not sold:
		_big_find(pos, col, L.t("msg_pouch_big"))
	elif Items.is_stone(item) and Items.is_support(item) and not sold:
		_big_find(pos, UITheme.SUP_TEAL, L.t("msg_support_big"))
	elif item.get("aby", false):
		_big_find(pos, col, L.t("msg_abyssal"))
	elif rar >= Defs.Rarity.MYTHIC and not sold:
		_big_find(pos, col, L.t("msg_divine" if rar >= Defs.Rarity.DIVINE else "msg_mythic"))



func _fly_icon(tex: String, from_p: Vector2, to_p: Vector2, px: float, delay: float = 0.12) -> void :
	var ic: = Sprite2D.new()
	ic.texture = Art.tex(tex)
	var s: = px / ic.texture.get_width()
	ic.scale = Vector2(s, s) * 0.4
	ic.position = from_p
	ic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_fx.add_child(ic)
	var tw: = ic.create_tween()
	tw.tween_property(ic, "scale", Vector2(s, s), 0.18).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(ic, "position:y", from_p.y - 26.0, 0.25).set_ease(Tween.EASE_OUT)
	tw.tween_interval(delay)
	tw.tween_property(ic, "position", to_p, 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tw.parallel().tween_property(ic, "scale", Vector2(s, s) * 0.6, 0.45)
	tw.tween_property(ic, "modulate:a", 0.0, 0.12)
	tw.tween_callback(ic.queue_free)




func _big_find(pos: Vector2, col: Color, text: String) -> void :
	Sfx.play("legend", 0.0)
	for k in 3:
		spawn_fx("drop_beam", pos + Vector2((k - 1) * 22, -74), 0.8 if k == 1 else 0.6, col, 12.0)
	Fx.rays(_fx, pos + Vector2(0, -30), col, 120.0, 16, 0.6)
	Fx.glow(_fx, pos + Vector2(0, -30), col, 110.0, 0.6)
	Fx.ring(_fx, pos + Vector2(0, -2), col, 150.0, 0.6, 0.26)
	Fx.rune(_fx, pos + Vector2(0, -2), col, 60.0, 1.4)
	flash(col, 0.16)
	shake(3.0)
	if text != "":
		float_text(text, pos + Vector2(0, -96), col, 22, 30.0, 3.0, true)



const PET_SIZE: = {}


var _allies: = {}
var _ally_cast_id: = ""
const ALLY_SPAN: = 230.0



func _sync_allies() -> void :
	var want: = {}
	if hero != null and str(sim.st["phase"]) != "dead":
		for id: String in sim.st["sum"]:
			var lk: String = str(Defs.ABILITIES[id].get("src", id)) if Defs.ABILITIES.has(id) else id
			if ALLY_SPRITE.has(lk):
				var spec: Array = ALLY_SPRITE[lk]
				want[id] = sim.summon_count(id) if Defs.ABILITIES[id].has("smax") else int(spec[3])
	for id: String in _allies.keys():
		var list: Array = _allies[id]
		var keep: int = int(want.get(id, 0))
		while list.size() > keep:
			var a: Variant = list.pop_back()
			if a != null and is_instance_valid(a):
				var ac: Actor = a
				ac.create_tween().tween_property(ac, "modulate:a", 0.0, 0.3).finished.connect(ac.queue_free)
		if list.is_empty():
			_allies.erase(id)
	var slot: = 0
	var off: = 0.0
	var order: Array = want.keys()

	var base_x: float = hero_x - PET_GAP + 18.0
	if _pet != null and is_instance_valid(_pet):
		base_x = hero_x - PET_GAP - PET_WIDTH * pet_mult(_pet_id) * 0.5 - 8.0

	order.sort_custom( func(a: String, b: String) -> bool: return float(ALLY_SPRITE[str(Defs.ABILITIES[a].get("src", a))][1]) > float(ALLY_SPRITE[str(Defs.ABILITIES[b].get("src", b))][1]))
	for id: String in order:
		var lk2: String = str(Defs.ABILITIES[id].get("src", id))
		var spec2: Array = ALLY_SPRITE[lk2]
		var key: String = str(spec2[0])
		var box: Array = Art.actor_db(key)["_box"]
		var sc: float = minf(Art.ACTOR_SCALE, float(spec2[1]) / maxf(1.0, float(box[3]) - float(box[1])))
		var w: float = maxf(16.0, (float(box[2]) - float(box[0])) * sc)
		var typ: String = str(Defs.ABILITIES[id]["type"])
		var tint: Color = Color.WHITE if typ == str(spec2[4]) else ALLY_TINT.get(typ, Color.WHITE)
		if not _allies.has(id):
			_allies[id] = []
		var list2: Array = _allies[id]
		while list2.size() < int(want[id]):
			var ac2: = Actor.new()
			_actors.add_child(ac2)
			ac2.setup(key, false, sc, float(spec2[2]))
			ac2.sprite.self_modulate = tint
			ac2.pace = false
			ac2.z_index = LANE_Z_HERO - 3
			ac2.position = Vector2(base_x - minf(off + w * 0.5, ALLY_SPAN), GROUND_Y)
			ac2.target_x = ac2.position.x
			ac2.modulate.a = 0.0
			ac2.create_tween().tween_property(ac2, "modulate:a", 0.92, 0.35)
			Fx.rise(_fx, ac2.position, ALLY_COL.get(typ, C_STEEL), 18.0, float(spec2[1]) + 10.0, 0.6)
			list2.append(ac2)
		for a2: Variant in list2:
			if a2 == null or not is_instance_valid(a2):
				continue
			var ac3: Actor = a2
			ac3.target_x = base_x - minf(off + w * 0.5, ALLY_SPAN)
			ac3.z_index = LANE_Z_HERO - 3
			off += w * 0.6 + 4.0
			ac3.position.y = GROUND_Y
			ac3.play_move(_hero_runs() and not hero.dying)
			slot += 1





const FLASH_TRAVEL: = 0.32




func _phoenix_dive() -> void :
	if hero == null:
		return
	var key: = "chars/doomcaller"
	var box: Array = Art.actor_db(key)["_box"]
	var sc: float = hero.height * 1.08 / maxf(1.0, float(box[3]) - float(box[1]))
	var tgt: Vector2 = _mid(_kt[0]) if not _kt.is_empty() else Vector2(hero_x + 140.0, GROUND_Y - 30.0)
	var spot: = Vector2(tgt.x + 26.0, GROUND_Y)
	var ac: = Actor.new()
	_actors.add_child(ac)
	ac.setup(key, true, sc, 0.0)
	ac.pace = false
	ac.dust = false
	ac.z_index = LANE_Z_HERO + 1
	ac.sprite.self_modulate = Color(1.6, 0.45, 0.4, 0.8)
	ac.position = spot + Vector2(0, 26.0)
	ac.target_x = spot.x
	ac.modulate.a = 0.0
	Fx.rise(_fx, spot, Color(0.9, 0.15, 0.1), 34.0, hero.height + 30.0, 0.55)
	Fx.smoke(_under, spot + Vector2(0, -4), Color(0.2, 0.12, 0.12, 0.6), 8, 40.0, 26.0, 0.7, 1.1)
	var dur: float = FLASH_TRAVEL
	_kdelay = dur + 0.08
	var tw: = ac.create_tween()
	tw.tween_property(ac, "modulate:a", 1.0, 0.12)
	tw.parallel().tween_property(ac, "position", spot, dur * 0.7).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_callback(ac.attack)
	tw.tween_interval(0.1)
	tw.tween_callback( func() -> void :
		var hp: = Vector2(tgt.x, GROUND_Y)
		_fa("eruption", hp + Vector2(0, 5), C_FIRE, 100.0, 0.5, {"anchor": BC, "h": 50.0, "fade": 0.25})
		Fx.ring(_fx, hp + Vector2(0, -2), C_FIRE, 80.0, 0.35, 0.26)
		Fx.burst(_fx, hp + Vector2(0, -14), C_EMBER, 14, 130.0, 160.0, 0.55, 2.4)
		shake(2.2))
	tw.tween_interval(0.25)
	tw.tween_callback( func() -> void :
		if is_instance_valid(ac):
			Fx.smoke(_fx, ac.position + Vector2(0, - hero.height * 0.5), Color(0.25, 0.18, 0.18, 0.5), 10, 30.0, 50.0, 0.8, 1.2))
	tw.tween_property(ac, "modulate:a", 0.0, 0.3)
	tw.tween_callback(ac.queue_free)


func _flash_summon(id: String, look: String) -> void :
	var spec: Array = ALLY_SPRITE.get(look, [])
	if spec.is_empty() or hero == null:
		return
	var key: String = str(spec[0])
	var box: Array = Art.actor_db(key)["_box"]
	var hgt: float = float(spec[1]) * 1.25
	var sc: float = minf(Art.ACTOR_SCALE, hgt / maxf(1.0, float(box[3]) - float(box[1])))
	var typ: String = str(Defs.ABILITIES[id]["type"]) if Defs.ABILITIES.has(id) else "physical"
	var tint: Color = Color.WHITE if typ == str(spec[4]) else ALLY_TINT.get(typ, Color.WHITE)
	var acol: Color = ALLY_COL.get(typ, C_STEEL)
	var tgt: Vector2 = _mid(_kt[0]) if not _kt.is_empty() else Vector2(hero_x + 140.0, GROUND_Y - 30.0)
	var ac: = Actor.new()
	_actors.add_child(ac)
	ac.setup(key, false, sc, float(spec[2]))
	ac.sprite.self_modulate = tint
	ac.pace = false
	ac.dust = false
	ac.z_index = LANE_Z_HERO + 1
	var start: = Vector2(hero_x - 26.0, GROUND_Y)
	ac.position = start
	ac.target_x = start.x
	ac.modulate.a = 0.0
	Fx.ring(_fx, start + Vector2(0, -2), acol, 28.0, 0.35, 0.28)
	Fx.rise(_fx, start, acol, 20.0, hgt + 10.0, 0.5)
	var tw: = ac.create_tween()
	tw.tween_property(ac, "modulate:a", 0.95, 0.1)
	var ranged: bool = look == "r_ballista"
	_kdelay = FLASH_TRAVEL + 0.1
	if ranged:

		tw.tween_callback(ac.attack)
		tw.tween_interval(0.1)
		tw.tween_callback( func() -> void :
			var from: Vector2 = ac.position + Vector2(10.0, - hgt * 0.45)
			Fx.streak(_fx, from, tgt, acol.lightened(0.2), 9.0, FLASH_TRAVEL - 0.08)
			Fx.shot(_fx, from, tgt, acol, 7.0, 0, FLASH_TRAVEL - 0.06))
		tw.tween_interval(FLASH_TRAVEL)
		tw.tween_callback( func() -> void :
			Fx.burst(_fx, tgt, acol, 10, 90.0, 160.0, 0.4, 2.5)
			Fx.ring(_fx, Vector2(tgt.x, GROUND_Y - 2.0), acol, 38.0, 0.3, 0.26)
			shake(1.5))
		tw.tween_interval(0.45)
	else:

		var dest: float = tgt.x - 18.0
		ac.play_move(true)
		tw.tween_property(ac, "position", Vector2(dest, GROUND_Y - 22.0), FLASH_TRAVEL * 0.55).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tw.parallel().tween_property(ac, "target_x", dest, FLASH_TRAVEL * 0.55)
		tw.tween_property(ac, "position:y", GROUND_Y, FLASH_TRAVEL * 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tw.tween_callback( func() -> void :
			ac.attack()
			Fx.slash(_fx, tgt + Vector2(-10, -4), acol, 40.0, -110.0, 50.0, 0.2)
			Fx.sparks(_fx, tgt, acol.lightened(0.3), 22.0, 8, 0.25)
			Fx.ring(_fx, Vector2(tgt.x, GROUND_Y - 2.0), acol, 44.0, 0.3, 0.26)
			shake(1.6))
		tw.tween_interval(0.4)
	tw.tween_property(ac, "modulate:a", 0.0, 0.3)
	tw.tween_callback(ac.queue_free)


func _allies_attack(id: String) -> void :
	for a: Variant in _allies.get(id, []):
		if a != null and is_instance_valid(a):
			(a as Actor).attack()



func _sync_pet() -> void :
	var want: String = str(sim.st.get("minion", "")) if hero != null else ""
	if not MinionData.MINIONS.has(want):
		want = ""
	if want != _pet_id or (_pet != null and not is_instance_valid(_pet)):
		if _pet != null and is_instance_valid(_pet):
			_pet.queue_free()
		_pet = null
		_pet_id = want
		if want != "":
			var key: String = MinionData.sprite(want)



			var sc: float = pet_scale(want)
			_pet = Actor.new()
			_actors.add_child(_pet)
			_pet.setup(key, false, sc, minf(float(Defs.MOBS[MinionData.mob(want)]["fly"]), 14.0))
			_pet.sprite.self_modulate = Art.mob_tint(want)
			if MinionData.is_ult(want):
				_ult_pet_fx(_pet)
			_pet.pace = false
			_pet.z_index = LANE_Z_HERO - 2
			_pet.position = Vector2(hero_x - PET_GAP, GROUND_Y)
			_pet.target_x = _pet.position.x
			_pet.modulate.a = 0.0
			_pet.create_tween().tween_property(_pet, "modulate:a", 1.0, 0.4)
			Fx.rise(_fx, _pet.position, UITheme.pet_col(want), 22.0, 50.0, 0.7)
	if _pet != null:
		_pet.target_x = hero_x - PET_GAP
		_pet.position.y = GROUND_Y
		_pet.play_move(_hero_runs() and not hero.dying)



func _ult_pet_fx(a: Actor) -> void :
	var mat: ShaderMaterial = a.sprite.material as ShaderMaterial
	if mat != null:
		mat.set_shader_parameter("ult", 1.0)
	var p: = CPUParticles2D.new()
	p.name = "UltEmbers"
	p.amount = 14
	p.lifetime = 1.4
	p.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	p.emission_rect_extents = Vector2(PET_WIDTH * 0.5, PET_HEIGHT * 0.35)
	p.position = Vector2(0, - PET_HEIGHT * 0.5)
	p.direction = Vector2(0, -1)
	p.spread = 18.0
	p.gravity = Vector2(0, -12)
	p.initial_velocity_min = 8.0
	p.initial_velocity_max = 22.0
	p.scale_amount_min = 1.0
	p.scale_amount_max = 2.2
	var g: = Gradient.new()
	g.set_color(0, Color(1.0, 0.55, 0.25, 0.95))
	g.set_color(1, Color(0.9, 0.05, 0.02, 0.0))
	p.color_ramp = g
	p.local_coords = false
	p.z_index = 1
	var cm: = CanvasItemMaterial.new()
	cm.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	p.material = cm
	a.add_child(p)


const PET_HEIGHT: = 34.0
const PET_WIDTH: = 42.0

const PET_LEGEND_MULT: = 1.35


static func pet_mult(mob: String) -> float:
	return PET_LEGEND_MULT if MinionData.MINIONS.has(mob) and int(MinionData.MINIONS[mob]["rar"]) >= Defs.Rarity.LEGENDARY else 1.0



func _pet_h() -> float:
	return PET_HEIGHT * pet_mult(_pet_id)



static func pet_scale(mob: String) -> float:
	var box: Array = Art.actor_db(MinionData.sprite(mob))["_box"]
	var h: float = maxf(1.0, float(box[3]) - float(box[1]))
	var w: float = maxf(1.0, float(box[2]) - float(box[0]))
	var m: float = pet_mult(mob)
	return minf(Art.ACTOR_SCALE * m, minf(PET_HEIGHT * m / h, PET_WIDTH * m / w)) * float(PET_SIZE.get(MinionData.mob(mob), 1.0))
static var _boss_mobs: = {}



static func _is_boss_mob(mob: String) -> bool:
	if _boss_mobs.is_empty():
		for stg: Dictionary in DeskData.STAGES:
			for b: Array in stg.get("boss", []):
				_boss_mobs[str(b[0])] = true
	return _boss_mobs.has(mob)
const PET_GAP: = 62.0


func loot_target() -> Vector2:
	return Vector2(size.x * 0.5, 74)





func spawn_fx(name: String, pos: Vector2, scale_factor: float, color: Color, fps: float = 24.0) -> void :
	var d: Array = FxDB.FX[name]
	var old_cell: float = 64.0 if name.begins_with("hit_") else 256.0
	var w: float = old_cell * scale_factor * (float(d[6]) - float(d[4])) / float(d[1])
	Fx.anim(_fx, name, pos, color, w, float(d[0]) / fps, {"add": name in ["drop_beam", "levelup", "crit_pop", "hit_spark"]})


func bolt(from: Vector2, to: Vector2, color: Color) -> void :
	var ln: = Line2D.new()
	ln.width = 3.0
	ln.default_color = color
	ln.material = Art.additive()
	ln.points = PackedVector2Array([from, from])
	ln.begin_cap_mode = Line2D.LINE_CAP_ROUND
	ln.end_cap_mode = Line2D.LINE_CAP_ROUND
	_fx.add_child(ln)
	var move: = func(t: float) -> void : ln.points = PackedVector2Array([from.lerp(to, maxf(0.0, t - 0.35)), from.lerp(to, t)])
	var tw: = ln.create_tween()
	tw.tween_method(move, 0.0, 1.0, 0.09)
	tw.tween_property(ln, "modulate:a", 0.0, 0.08)
	tw.tween_callback(ln.queue_free)





var _text_spots: Array = []
const TEXT_APART_MS: = 220


var _warn_at: = {}
const WARN_GAP_MS: = 5000


func _weapon_warn(now: int) -> void :
	if hero == null or hero.dying or str(sim.st["phase"]) != "fight":
		return
	var near: = false
	for e: Dictionary in sim.st["enemies"]:
		if int(e["hp"]) > 0:
			near = true
			break
	if not near:
		return
	var y: = 0.0
	for g: Dictionary in sim.gems():
		var gem: Variant = g["g"]
		if gem == null:
			continue
		var sid: String = str(gem["sg"])
		if not Defs.ABILITIES.has(sid) or sim.weapon_fits(sid) or int(sim.st["hero"]["lvl"]) < int(Defs.ABILITIES[sid]["lvl"]):
			continue
		if now - int(_warn_at.get(sid, - WARN_GAP_MS)) < WARN_GAP_MS:
			continue
		_warn_at[sid] = now
		var ws: Array = []
		for w: String in Defs.ABILITIES[sid].get("wt", []):
			ws.append(L.t("w_" + w))
		var wtxt: String = L.t("warn_weapon", [L.ab(sid), " / ".join(ws)])

		var tw: float = UITheme.font_bold.get_string_size(wtxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		var wx: float = maxf(hero.position.x + 40.0, 300.0 + tw * 0.5)
		float_text(wtxt, Vector2(wx, hero.position.y - hero.height - 18 - y), Color("ff9a8a"), 13, 14.0, 2.4, true)
		y += 16.0


func float_text(text: String, pos: Vector2, color: Color, font_size: int, rise: float, dur: float, title: bool = false) -> void :
	var l: = UITheme.label(text, font_size, color, title)
	UITheme.outline(l, 5)
	_texts.add_child(l)
	l.reset_size()
	l.position = Vector2(clampf(pos.x - l.size.x * 0.5, 2.0, size.x - l.size.x - 2.0), maxf(0.0, pos.y - l.size.y))
	var t_now: int = Time.get_ticks_msec()
	while not _text_spots.is_empty() and t_now - int(_text_spots[0][1]) > TEXT_APART_MS:
		_text_spots.pop_front()
	for step in 3:
		var box: = Rect2(l.position, l.size).grow_individual(-2.0, -5.0, -2.0, -5.0)
		var hit: = false
		for sp: Array in _text_spots:
			if box.intersects(sp[0]):
				hit = true
				break
		if not hit or l.position.y < l.size.y * 0.7:
			break
		l.position.y -= l.size.y * 0.7
	_text_spots.append([Rect2(l.position, l.size).grow_individual(-2.0, -5.0, -2.0, -5.0), t_now])
	if _text_spots.size() > 24:
		_text_spots.pop_front()
	var tw: = l.create_tween()
	tw.tween_property(l, "position:y", maxf(-4.0, l.position.y - rise), dur).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tw.parallel().tween_property(l, "modulate:a", 0.0, dur * 0.35).set_delay(dur * 0.65)
	if UiFx.on:

		l.pivot_offset = l.size * 0.5
		l.scale = Vector2(1.45, 1.45) if title else Vector2(1.3, 1.3)
		tw.parallel().tween_property(l, "scale", Vector2.ONE, 0.22).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
		tw.parallel().tween_property(l, "position:x", l.position.x + randf_range(-7.0, 7.0), dur).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)
	tw.tween_callback(l.queue_free)




func _tick_teleport(delta: float) -> void :
	if _tp_t < 0.0:
		return
	_tp_t += delta
	if not _tp_swapped and _tp_t >= TP_SWAP:
		_tp_swapped = true
		_zone_id = _tp_to
		_build_zone(_tp_to)
	if _tp_uber and _tp_swapped and _roar_t < 0.0 and _tp_t >= UB_ROAR and _tp_t < UB_ROAR + 0.5:
		_uber_roar()

	if hero != null and not hero.dying:
		var vis: = 1.0
		if _tp_t < TP_SWAP:
			vis = 1.0 - clampf((_tp_t - 0.15) / (TP_SWAP - 0.2), 0.0, 1.0)
		elif _tp_t < TP_SWAP + 0.6:
			vis = clampf((_tp_t - TP_SWAP - 0.1) / 0.5, 0.0, 1.0)
		var glow: float = (1.0 - vis) * 1.6 + (0.8 if _tp_t < TP_SWAP + 0.9 else 0.0) * (1.0 - clampf((_tp_t - TP_SWAP - 0.3) / 0.6, 0.0, 1.0))
		if _tp_uber:
			hero.modulate = Color(1.0 + glow, 1.0 + glow * 0.45, 1.0 + glow * 0.7, vis)
		else:
			hero.modulate = Color(1.0 + glow * 0.6, 1.0 + glow * 0.8, 1.0 + glow, vis)

	if _tp_t < TP_SWAP + 0.9:

		_tp_spark_acc += delta * 180.0
		var nsp: int = int(_tp_spark_acc)
		_tp_spark_acc -= nsp
		for k in nsp:
			_tp_sparks.append([hero_x + randf_range(-22.0, 22.0), GROUND_Y - randf_range(0.0, 20.0), randf_range(-160.0, -60.0), randf_range(0.4, 0.9)])
	var keep: Array = []
	for sp: Array in _tp_sparks:
		sp[1] += float(sp[2]) * delta
		sp[3] = float(sp[3]) - delta
		if float(sp[3]) > 0.0:
			keep.append(sp)
	_tp_sparks = keep
	if _tp_t >= (UB_END if _tp_uber else TP_END):
		_tp_t = -1.0
		_tp_layer.visible = false
		if hero != null:
			hero.modulate = Color.WHITE
		return
	_tp_layer.size = size
	_tp_layer.queue_redraw()



func _tp_beam() -> float:
	if _tp_t < 0.0:
		return 0.0
	if _tp_t < 0.35:
		return _tp_t / 0.35
	if _tp_t < TP_SWAP + 0.15:
		return 1.0
	return clampf(1.0 - (_tp_t - TP_SWAP - 0.15) / 0.8, 0.0, 1.0)


func _draw_teleport() -> void :
	var L2: = _tp_layer
	var t: = _tp_t
	if t < 0.0:
		return
	var tpc: Color = UB_TP_COL if _tp_uber else TP_COL
	var tpe: float = UB_END if _tp_uber else TP_END
	var b: = _tp_beam()
	var gy: = GROUND_Y

	if t < TP_SWAP:
		L2.draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.03, 0.06, 0.42 * clampf((t - 0.2) / (TP_SWAP - 0.2), 0.0, 1.0)))
	var flash: = clampf(1.0 - absf(t - TP_SWAP) / 0.28, 0.0, 1.0)
	if flash > 0.0:
		L2.draw_rect(Rect2(Vector2.ZERO, size), Color(tpc.lightened(0.5), 0.55 * flash * flash))
	if b > 0.0:

		for layer: Array in [[64.0, 0.1], [36.0, 0.18], [18.0, 0.34], [7.0, 0.85]]:
			var w: float = float(layer[0]) * (0.55 + 0.45 * b)
			var a: float = float(layer[1]) * b
			var col: = tpc if float(layer[0]) > 8.0 else Color(1, 1, 1)
			var pts: = PackedVector2Array([Vector2(hero_x - w * 0.5, 0), Vector2(hero_x + w * 0.5, 0), Vector2(hero_x + w * 0.5, gy), Vector2(hero_x - w * 0.5, gy)])
			UITheme.polyc(L2, pts, PackedColorArray([Color(col, 0.0), Color(col, 0.0), Color(col, a), Color(col, a)]))

		L2.draw_set_transform(Vector2(hero_x, gy - 2.0), 0.0, Vector2(1.0, 0.24))
		for k in 2:
			var ph: float = fmod(t * 1.4 + k * 0.5, 1.0)
			L2.draw_arc(Vector2.ZERO, 22.0 + ph * 58.0, 0.0, TAU, 48, Color(tpc, b * (1.0 - ph) * 0.9), 3.0, true)
		L2.draw_circle(Vector2.ZERO, 30.0, Color(tpc, 0.25 * b), true, -1.0, true)
		L2.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	for sp: Array in _tp_sparks:
		var a2: float = clampf(float(sp[3]) / 0.5, 0.0, 1.0)
		L2.draw_rect(Rect2(Vector2(float(sp[0]), float(sp[1])).round(), Vector2(2, 2)), Color(Color(1, 1, 1).lerp(tpc, 0.5), a2))

	if _tp_swapped and sim != null:
		var nt: float = t - TP_SWAP - 0.15
		var na: float = clampf(nt / 0.35, 0.0, 1.0) * clampf((tpe - t) / 0.6, 0.0, 1.0)
		if na > 0.0:
			var z: int = int(sim.st["zone"])
			var title: String = L.zone(z).to_upper()
			var sub: String = L.t("zone_tag_" + str(Defs.ZONES[z - 1]["id"]))
			if _tp_uber and sim.is_uber():

				title = L.t("uber_" + str(sim.st["uber"])).to_upper()
				sub = L.t("uber_arena_" + str(sim.st["uber"])) if L.has("uber_arena_" + str(sim.st["uber"])) else L.t("uber_arena")
			var f: Font = UITheme.font_title
			var fs: = 30
			var ts: = f.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, fs)
			var cx: float = size.x * 0.5
			var y: float = 62.0 + (1.0 - clampf(nt / 0.35, 0.0, 1.0)) * 8.0
			var col: Color = UITheme.DIFF[sim.difficulty()] if sim.difficulty() > 0 else UITheme.GOLD
			if _tp_uber:
				col = UB_COL2
			UITheme.draw_fit_outline(L2, f, Vector2(cx - ts.x * 0.5, y), title, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 8, Color(0, 0, 0, 0.75 * na))
			UITheme.draw_fit(L2, f, Vector2(cx - ts.x * 0.5, y), title, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(col, na))

			var lw: float = 90.0 * clampf(nt / 0.5, 0.0, 1.0)
			for side: float in [-1.0, 1.0]:
				var x0: float = cx + side * (ts.x * 0.5 + 14.0)
				L2.draw_line(Vector2(x0, y - 10.0), Vector2(x0 + side * lw, y - 10.0), Color(col, 0.75 * na), 2.0, true)
				L2.draw_circle(Vector2(x0 + side * (lw + 4.0), y - 10.0), 2.5, Color(col, 0.75 * na), true, -1.0, true)
			var sf: Font = UITheme.font_bold
			var ss: = sf.get_string_size(sub, HORIZONTAL_ALIGNMENT_LEFT, -1, 14)
			UITheme.draw_fit_outline(L2, sf, Vector2(cx - ss.x * 0.5, y + 22.0), sub, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, 6, Color(0, 0, 0, 0.7 * na))
			UITheme.draw_fit(L2, sf, Vector2(cx - ss.x * 0.5, y + 22.0), sub, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(UITheme.TEXT, 0.92 * na))






func _tick_frames(delta: float) -> void :
	_maw_t += delta
	for l: Dictionary in _layers:
		if l.has("frames"):
			var sp: Sprite2D = l["sp"]
			var f: int = int(_maw_t * float(l["fps"])) % int(l["frames"])
			var r: = sp.region_rect
			if int(r.position.x) != int(f * float(l["fw"])):
				r.position.x = f * float(l["fw"])
				sp.region_rect = r



func maw_center() -> Vector2:
	for l: Dictionary in _layers:
		if l.has("frames"):
			var sp: Sprite2D = l["sp"]
			return sp.position + _bg.position + Vector2(float(l["fw"]) * float(l["sc"]) * 0.5, float(l["core_y"]) * float(l["sc"]))
	return Vector2.INF




func _uber_roar() -> void :
	_roar_t = 0.0
	Sfx.play("uber_roar", 0.0)
	flash(Color(0.95, 0.12, 0.28), 0.22)



func _tick_roar(delta: float) -> void :
	if _roar_t < 0.0:
		return
	_roar_t += delta
	if _roar_t > 3.4:
		_roar_t = -1.0
		return
	var env: float = clampf(_roar_t / 0.12, 0.0, 1.0) * clampf((2.3 - _roar_t) / 1.3, 0.0, 1.0)
	if env > 0.0:
		shake(7.5 * env)

	var flare: float = clampf(_roar_t / 0.15, 0.0, 1.0) * clampf((2.6 - _roar_t) / 1.6, 0.0, 1.0)
	for l: Dictionary in _layers:
		if l.has("frames"):
			var sp: Sprite2D = l["sp"]
			sp.modulate = Color(1.0 + 0.55 * flare, 1.0 + 0.15 * flare, 1.0 + 0.3 * flare)




func _draw_maw(t: float) -> void :
	var mc: = maw_center()
	if mc == Vector2.INF:
		return
	var roar: float = 0.0
	if _roar_t >= 0.0:
		roar = clampf(_roar_t / 0.2, 0.0, 1.0) * clampf((3.0 - _roar_t) / 1.2, 0.0, 1.0)
	var breath: float = 0.5 + 0.5 * sin(t * 0.8)
	UiFx.glow_at(_amb, mc, 170.0 + 14.0 * breath, Color(1.0, 0.16, 0.34, 0.08 + 0.04 * breath))

	if _roar_t >= 0.0:
		_amb.draw_set_transform(mc, 0.0, Vector2(1.0, 0.32))
		for k in 3:
			var wt: float = _roar_t - k * 0.32
			if wt > 0.0 and wt < 1.4:
				var f: float = wt / 1.4
				_amb.draw_arc(Vector2.ZERO, 60.0 + f * 420.0, 0.0, TAU, 96, Color(1.0, 0.42, 0.56, 0.55 * (1.0 - f) * (1.0 - f)), 3.0 - f * 1.5, false)
		_amb.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	for k in 22:
		var life: float = 7.0 + 2.0 * (k % 4)
		var ph: float = fposmod(t + k * 1.37, life) / life
		var r0: float = 150.0 + 26.0 * (k % 5)
		var r: float = r0 * (1.0 - ph) + 30.0 * ph
		var ang: float = k * 2.39 + ph * (3.2 + 0.4 * (k % 3)) * TAU / 3.0
		var p: = mc + Vector2(cos(ang) * r, sin(ang) * r * 0.26)
		var fade: float = clampf(ph / 0.12, 0.0, 1.0) * clampf((1.0 - ph) / 0.18, 0.0, 1.0)
		var px: float = 3.0 if k % 3 == 0 else 2.0
		var q: = p.round()
		_amb.draw_rect(Rect2(q, Vector2(px, px)), Color(0.08, 0.03, 0.1, 0.9 * fade))
		_amb.draw_rect(Rect2(q, Vector2(px, 1.0)), Color(1.0, 0.36, 0.48, 0.85 * fade))

	var gy: = GROUND_Y + 2.0
	var ga: float = 0.08 + 0.04 * breath + 0.14 * roar
	var c1: = Color(1.0, 0.18, 0.38, ga)
	var c0: = Color(1.0, 0.18, 0.38, 0.0)
	UITheme.polyc(_amb, PackedVector2Array([Vector2(0, gy - 34.0), Vector2(size.x, gy - 34.0), Vector2(size.x, gy), Vector2(0, gy)]), PackedColorArray([c0, c0, c1, c1]))

	if roar > 0.0:
		var open: float = clampf(_roar_t / 0.35, 0.0, 1.0)
		for side: float in [-1.0, 1.0]:
			var e: = mc + Vector2(side * 12.0, -3.0)
			UiFx.glow_at(_amb, e, 22.0, Color(1.0, 0.2, 0.3, 0.6 * roar))
			var w: float = 10.0
			var hh: float = 4.0 * open


			var pts: = PackedVector2Array([e + Vector2( - w * 0.5 * side, - hh * 0.5 + 1.5), e + Vector2(w * 0.5 * side, - hh * 0.5 - 1.5), 
				e + Vector2(w * 0.5 * side, hh * 0.5 - 1.0), e + Vector2( - w * 0.5 * side, hh * 0.5 + 1.0)])
			UITheme.poly(_amb, pts, Color(1.0, 0.32, 0.36, roar))
			_amb.draw_rect(Rect2((e + Vector2(-1.0, -0.5)).round(), Vector2(2, 1)), Color(1.0, 0.92, 0.85, roar))




var _ssf_t: = -1.0
var _ssf_col: = Color("b060ff")


func shift_flare(col: Color) -> void :
	_ssf_t = 0.0
	_ssf_col = col


func _draw_shift(t: float) -> void :
	var flare: float = 0.0
	if _ssf_t >= 0.0:
		_ssf_t += get_process_delta_time()
		flare = clampf(_ssf_t / 0.15, 0.0, 1.0) * clampf((1.8 - _ssf_t) / 1.2, 0.0, 1.0)
		if _ssf_t > 1.8:
			_ssf_t = -1.0
	var mc: = maw_center()
	var breath: float = 0.5 + 0.5 * sin(t * 0.9)
	if mc != Vector2.INF:
		UiFx.glow_at(_amb, mc, 150.0 + 12.0 * breath + 60.0 * flare, Color(_ssf_col.r, _ssf_col.g, _ssf_col.b, 0.07 + 0.03 * breath + 0.22 * flare))
		for l: Dictionary in _layers:
			if l.has("frames"):
				(l["sp"] as Sprite2D).modulate = Color(1.0 + 0.6 * flare, 1.0 + 0.35 * flare, 1.0 + 0.6 * flare)

		for k in 6:
			var a: float = t * 0.12 + k * TAU / 6.0
			var ln: float = 210.0 + 40.0 * sin(t * 0.7 + k)
			var w: float = 0.07
			var ra: float = (0.035 + 0.02 * sin(t * 0.9 + k * 1.7) + 0.12 * flare)
			var c1: = Color(0.78, 0.6, 1.0, ra)
			var c0: = Color(0.78, 0.6, 1.0, 0.0)
			var p1: = mc + Vector2(cos(a - w), sin(a - w) * 0.55) * ln
			var p2: = mc + Vector2(cos(a + w), sin(a + w) * 0.55) * ln
			UITheme.polyc(_amb, PackedVector2Array([mc, p1, p2]), PackedColorArray([c1, c0, c0]))

	for l: Dictionary in _layers:
		if not l.has("lights"):
			continue
		var sc: float = float(l["sc"])
		var tw: float = float(l["tw"]) * sc
		var off: float = fposmod(scroll * float(l["par"]), tw)
		for i in (l["lights"] as Array).size():
			var lp: Array = l["lights"][i]
			var fl: float = 0.75 + 0.15 * sin(t * 9.0 + i * 2.1) + 0.1 * sin(t * 23.0 + i * 5.3)
			var bx: float = float(lp[0]) * sc - off
			while bx < size.x + tw:
				if bx > -40.0:
					var p: = Vector2(bx, float(l["y0"]) + float(lp[1]) * sc)
					if l["flame"]:
						UiFx.glow_at(_amb, p, 46.0 * fl, Color(0.7, 0.4, 1.0, 0.22 * fl))
						for k in 5:
							var ph: float = fposmod(t * 1.6 + k * 0.21 + i * 0.37, 1.0)
							var fx: = p + Vector2(sin(t * 6.0 + k * 1.9) * 3.0 * (1.0 - ph), 4.0 - ph * 20.0)
							var fs: float = 4.0 * (1.0 - ph) + 1.0
							_amb.draw_rect(Rect2(fx.round() - Vector2(fs, fs) * 0.5, Vector2(fs, fs)), Color(0.85, 0.62, 1.0, 0.85 * (1.0 - ph)).lerp(Color(1, 0.95, 1, 1.0 - ph), 0.4 * (1.0 - ph)))
					else:
						UiFx.glow_at(_amb, p, 26.0 * fl, Color(0.75, 0.5, 1.0, 0.25 * fl))
						_amb.draw_rect(Rect2(p.round() - Vector2(1, 1), Vector2(2, 2)), Color(1.0, 0.9, 1.0, 0.9 * fl))
				bx += tw

	for k in 16:
		var life: float = 11.0 + 3.0 * (k % 4)
		var ph: float = fposmod(t + k * 2.31, life) / life
		var x: float = fposmod(k * 173.3 - scroll * (0.08 + 0.03 * (k % 3)), size.x + 80.0) - 40.0 + sin(t * 0.4 + k) * 14.0
		var y: float = GROUND_Y - 10.0 - ph * (GROUND_Y - 30.0)
		var fade: float = clampf(ph / 0.15, 0.0, 1.0) * clampf((1.0 - ph) / 0.2, 0.0, 1.0)
		var rot: float = t * (0.8 + 0.3 * (k % 3)) + k
		var s: float = 3.0 + float(k % 3)
		var sx: float = cos(rot)
		var pts: = PackedVector2Array([Vector2(x, y - s * 1.3), Vector2(x + s * 0.8 * sx, y), Vector2(x, y + s), Vector2(x - s * 0.6 * sx, y + 0.3 * s)])
		UITheme.poly(_amb, pts, Color(0.06, 0.03, 0.12, 0.85 * fade))
		var glint: float = pow(maxf(0.0, sx), 6.0)
		_amb.draw_polyline(PackedVector2Array([pts[0], pts[1], pts[2], pts[3], pts[0]]), Color(0.72, 0.52, 1.0, (0.5 + 0.5 * glint) * fade), 1.0)
		if glint > 0.6:
			UiFx.glow_at(_amb, Vector2(x, y), 12.0, Color(0.95, 0.85, 1.0, 0.5 * glint * fade))

	for k in 18:
		var life2: float = 4.0 + 1.5 * (k % 3)
		var ph2: float = fposmod(t + k * 0.83, life2) / life2
		var x2: float = fposmod(k * 97.7 - scroll * 0.9, size.x)
		var p2: = Vector2(x2 + sin(t * 1.3 + k) * 6.0 * ph2, GROUND_Y + 4.0 - ph2 * 70.0)
		var a2: float = clampf(ph2 / 0.1, 0.0, 1.0) * (1.0 - ph2)
		var sz: float = 3.0 if k % 3 == 0 else 2.0
		_amb.draw_rect(Rect2(p2.round(), Vector2(sz, sz)), Color(0.05, 0.02, 0.09, 0.85 * a2))
		_amb.draw_rect(Rect2(p2.round(), Vector2(sz, 1.0)), Color(0.66, 0.42, 1.0, 0.7 * a2))

	var gy: = GROUND_Y + 2.0
	var c1g: = Color(0.6, 0.35, 1.0, 0.09 + 0.04 * breath + 0.12 * flare)
	var c0g: = Color(0.6, 0.35, 1.0, 0.0)
	UITheme.polyc(_amb, PackedVector2Array([Vector2(0, gy - 26.0), Vector2(size.x, gy - 26.0), Vector2(size.x, gy), Vector2(0, gy)]), PackedColorArray([c0g, c0g, c1g, c1g]))
	var sw: float = fposmod(t * 90.0, size.x + 400.0) - 200.0
	UITheme.polyc(_amb, PackedVector2Array([Vector2(sw - 120.0, gy), Vector2(sw, gy - 3.0), Vector2(sw + 120.0, gy), Vector2(sw, gy + 3.0)]), 
		PackedColorArray([Color(0.9, 0.8, 1.0, 0.0), Color(0.9, 0.8, 1.0, 0.22), Color(0.9, 0.8, 1.0, 0.0), Color(0.9, 0.8, 1.0, 0.22)]))


const UBER_COL: = Color("6fc8ff")
func _uber_event(ev: Dictionary) -> void :
	var boss: Variant = _enemy(0)
	var bp: Vector2 = _mid(boss) if boss != null else Vector2(size.x * 0.7, GROUND_Y - 60.0)
	match str(ev["k"]):
		"shell":
			Sfx.play("boss", 0.0)
			shake(2.5)
			flash(Color(0.25, 0.55, 1.0), 0.3)
			Fx.ring(_fx, bp, UBER_COL, 90.0, 0.5)
			Fx.glow(_fx, bp, UBER_COL, 110.0, 0.6)
			float_text(L.t("uber_shell"), Vector2(size.x * 0.5, 124), UBER_COL, 22, 8.0, 2.2, true)
			for i: Variant in ev.get("ids", []):
				var ai: int = int(i)
				if ai < enemies.size() and ai < sim.st["enemies"].size():
					var a: Actor = _make_actor(ai, true)
					enemies[ai] = a
					a.position.x = _enemy_pos(ai).x
					a.target_x = a.position.x
					Fx.pillar(_fx, a.position, UBER_COL, 26.0, 120.0, 0.5)
		"break":
			Sfx.play("ab_magic", 0.0)
			Fx.ring(_fx, bp, Color.WHITE, 100.0, 0.4)
			float_text(L.t("uber_break"), Vector2(size.x * 0.5, 124), Color.WHITE, 20, 8.0, 1.8, true)
		"enrage", "rage":
			Sfx.play("boss", 0.0)
			flash(Color(0.85, 0.05, 0.1), 0.25)
			float_text(L.t("uber_enrage") if str(ev["k"]) == "enrage" else L.t("uber_rage", [int(ev.get("n", 1)) * 25]), Vector2(size.x * 0.5, 124), Color("ff4a4a"), 20, 8.0, 1.8, true)




const SS_COL: = Color("a870ff")
const SS_TEXT_Y: = 150.0
const SS_FORM_COL: = {"ss_knight": Color("b070ff"), "ss_mage": Color("5ac8ff"), "ss_assassin": Color("ff46be")}
var _ss_aegis: ShiftFx = null
var _ss_aura: ShiftFx = null


func _ss_attach_aura(a: Actor, form: String) -> void :
	if _ss_aura != null and is_instance_valid(_ss_aura):
		_ss_aura.queue_free()
	_ss_aura = ShiftFx.make(_under, "aura", a.position, SS_FORM_COL.get(form, SS_COL), maxf(40.0, a.half_width * 1.5), minf(a.height, 140.0))
	_ss_aura.follow = a



func _ss_morph(form: String, title: String) -> void :
	var old: Variant = _enemy(0)
	var at: = Vector2(old.position.x if old != null else size.x * 0.7, GROUND_Y)
	var fcol: Color = SS_FORM_COL.get(form, SS_COL)
	if old != null and is_instance_valid(old):
		var otw: Tween = old.create_tween()
		otw.tween_property(old, "modulate:a", 0.0, 0.35)
		otw.tween_callback(old.queue_free)
	shift_flare(fcol)
	var fx: = ShiftFx.make(_fx, "form", at, fcol, 60.0, 140.0, ShiftFx.FORM_T)
	fx.z_index = 6
	Sfx.play("ab_magic", 0.0)
	Fx.smoke(_under, at + Vector2(0, -6), Color(0.08, 0.02, 0.14), 14, 60.0, 50.0, 1.0, 1.4)
	get_tree().create_timer(ShiftFx.FORM_T * 0.74).timeout.connect( func() -> void :
		if not is_inside_tree() or sim.st["enemies"].is_empty():
			return
		Sfx.play("boss", 0.0)
		shake(5.0)
		flash(fcol, 0.35)
		Fx.ring(_fx, at + Vector2(0, -2), fcol, 150.0, 0.5, 0.3)
		Fx.rays(_fx, at + Vector2(0, -70), Color("f2e6ff"), 120.0, 14, 0.45)
		if int(sim.st["enemies"][0]["hp"]) > 0 and not sim.st["enemies"][0].get("dorm", false):
			var na: Actor = _make_actor(0, true)
			enemies[0] = na
			na.position.x = at.x
			na.target_x = at.x
		if title != "":
			float_text(title, Vector2(size.x * 0.5, SS_TEXT_Y), fcol.lightened(0.3), 24, 10.0, 2.4, true)
		float_text(L.mob(form).to_upper(), Vector2(size.x * 0.5, SS_TEXT_Y + (28.0 if title != "" else 0.0)), fcol, 20, 8.0, 2.2, true))


func _ss_event(ev: Dictionary) -> void :
	var boss: Variant = _enemy(0)
	var bp: Vector2 = _mid(boss) if boss != null else Vector2(size.x * 0.7, GROUND_Y - 60.0)
	match str(ev["k"]):
		"intro":
			var form: String = str(sim.st["enemies"][0]["t"]) if not sim.st["enemies"].is_empty() else "ss_knight"
			if boss != null:
				boss.visible = false
			_ss_morph(form, "")
		"form":
			_ss_morph(str(ev.get("m", "")), "")
		"leave":
			if boss != null and is_instance_valid(boss):
				Fx.vortex(_fx, boss.position, SS_COL, 50.0, minf(boss.height, 140.0), 0.9, 1.0)
				Fx.smoke(_under, boss.position + Vector2(0, -8), Color(0.08, 0.02, 0.14), 16, 50.0, 70.0, 1.0, 1.4)
				var ltw: Tween = boss.create_tween()
				ltw.tween_property(boss, "modulate:a", 0.0, 0.6)
				ltw.tween_callback(boss.queue_free)
			if _ss_aura != null and is_instance_valid(_ss_aura):
				_ss_aura.queue_free()
			Sfx.play("teleport", 0.0)
			flash(Color(0.2, 0.05, 0.35), 0.3)
			float_text(L.t("ss_leave"), Vector2(size.x * 0.5, SS_TEXT_Y), SS_COL.lightened(0.2), 20, 8.0, 2.4, true)
		"champ":
			Sfx.play("boss", 0.0)
			shake(2.5)
			for i: Variant in ev.get("ids", []):
				var ai: int = int(i)
				if ai < enemies.size() and ai < sim.st["enemies"].size():
					var a: Actor = _make_actor(ai, true)
					enemies[ai] = a
					a.position.x = _enemy_pos(ai).x
					a.target_x = a.position.x
					Fx.pillar(_fx, a.position, SS_COL, 30.0, 150.0, 0.6)
					Fx.ring(_fx, a.position + Vector2(0, -2), SS_COL, 70.0, 0.4, 0.3)
					float_text(L.t("ss_champ", [int(ev.get("n", 1)), int(ev.get("of", 4)), L.mob(str(sim.st["enemies"][ai]["t"]))]), 
						Vector2(size.x * 0.5, SS_TEXT_Y + 30.0), SS_COL.lightened(0.25), 18, 8.0, 2.2, true)
		"aegis":
			if _ss_aegis != null and is_instance_valid(_ss_aegis):
				_ss_aegis.queue_free()
			var host: Variant = _enemy(0)
			get_tree().create_timer(ShiftFx.FORM_T * 0.8).timeout.connect( func() -> void :
				var h2: Variant = _enemy(0)
				if not is_inside_tree() or h2 == null or not is_instance_valid(h2):
					return
				_ss_aegis = ShiftFx.make(_fx, "aegis", h2.position, Color("9a6cff"), maxf(54.0, h2.half_width * 1.6), minf(h2.height, 150.0))
				_ss_aegis.follow = h2
				_ss_aegis.z_index = 6
				Sfx.play("ab_magic", 0.0)
				Fx.ring(_fx, _mid(h2), Color("9a6cff"), 120.0, 0.5)
				float_text(L.t("ss_aegis", [int(ev.get("s", 60))]), Vector2(size.x * 0.5, SS_TEXT_Y + 34.0), Color("d8c2ff"), 20, 8.0, 3.0, true))
		"aegis_break":
			if _ss_aegis != null and is_instance_valid(_ss_aegis):
				_ss_aegis.queue_free()
			_ss_aegis = null
			shift_flare(Color.WHITE)
			Sfx.play("legend", 0.0)
			shake(6.0)
			flash(Color.WHITE, 0.35)
			Fx.shards(_fx, bp, Color("d8c2ff"), 110.0, 18, 0.7)
			Fx.ring(_fx, bp, Color.WHITE, 140.0, 0.45)
			float_text(L.t("ss_aegis_broken"), Vector2(size.x * 0.5, SS_TEXT_Y), Color.WHITE, 24, 10.0, 2.2, true)
		"doom":
			if _ss_aegis != null and is_instance_valid(_ss_aegis):
				_ss_aegis.queue_free()
			_ss_aegis = null
			Sfx.play("uber_roar", 0.0)
			shake(9.0)
			flash(Color(0.45, 0.0, 0.25), 0.55)
			if hero != null:
				Fx.pillar(_fx, hero.position, Color("ff3a6a"), 46.0, 220.0, 0.8)
			float_text(L.t("ss_doom"), Vector2(size.x * 0.5, SS_TEXT_Y), Color("ff6a8a"), 24, 10.0, 2.6, true)
		"final":
			float_text(L.t("ss_final"), Vector2(size.x * 0.5, SS_TEXT_Y - 26.0), Color("ff46be"), 24, 10.0, 2.6, true)



func _ss_cast(a: Actor, id: String) -> void :
	match id:
		"SsEclipse":
			if hero != null:
				var ec: = ShiftFx.make(_fx, "eclipse", hero.position, Color("c47cff"), 46.0, hero.height, ShiftFx.ECLIPSE_T)
				ec.follow = hero
				ec.z_index = 7
				float_text(L.eab(id).to_upper(), Vector2(size.x * 0.5, SS_TEXT_Y), Color("e0b8ff"), 22, 8.0, 2.0, true)
		"SsMirrorDance":
			Fx.vortex(_fx, a.position, Color("ff46be"), 40.0, minf(a.height, 140.0), 0.6, 1.0)
			float_text(L.eab(id).to_upper(), Vector2(size.x * 0.5, SS_TEXT_Y), Color("ff8ad6"), 22, 8.0, 2.0, true)
		"SsLeap":
			Fx.streak(_fx, _mid(a), hero.position + Vector2(0, -30) if hero != null else _mid(a), Color("b070ff"), 5.0, 0.25)
		"SsMeteor":
			if hero != null:
				Fx.comet(_fx, hero.position + Vector2(-80, -220), hero.position + Vector2(0, -10), Color("b070ff"), 16.0, 0.35)


func _ss_hit(id: String) -> void :
	if hero == null:
		return
	var hp: Vector2 = hero.position + Vector2(0, - hero.height * 0.5)
	match id:
		"SsEclipse":
			Sfx.play("boss", 0.0)
			shake(7.0)
			flash(Color(0.35, 0.1, 0.6), 0.45)
			Fx.glow(_fx, hp, Color("c47cff"), 130.0, 0.6)
			Fx.ring(_fx, hero.position + Vector2(0, -2), Color("c47cff"), 170.0, 0.55, 0.3)
			Fx.rays(_fx, hp, Color("f2e6ff"), 140.0, 16, 0.5)
		"SsMirrorDance":
			var ang: float = randf() * TAU
			Fx.slash(_fx, hp, Color("ff46be"), 46.0, ang, ang + 2.2, 0.18)
			Fx.xcut(_fx, hp + Vector2(randf_range(-10, 10), randf_range(-14, 14)), Color("ffc2ea"), 26.0, 0.16)
		"SsCleave":
			Fx.crescent(_fx, hp + Vector2(30, -10), hp + Vector2(-20, 20), Color("b070ff"), 50.0, 0.25)
