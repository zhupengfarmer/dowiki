class_name WyrmAura
extends Node2D




const KIND: = {"ember": 0, "scale": 1, "blood": 2, "torment": 4, "dread": 5, "fervor": 6}
const ZCOL: = {0: Color(1.0, 0.3, 0.08), 1: Color(0.8, 0.72, 0.55), 2: Color(0.85, 0.1, 0.35), 3: Color(1.0, 0.3, 0.08), 
	4: Color(0.72, 0.8, 0.95), 5: Color(0.55, 0.3, 0.85), 6: Color(1.0, 0.8, 0.35)}
const SPARK: = {"torment": [Color(0.7, 0.78, 0.95), Color(1.0, 1.0, 1.0)], "dread": [Color(0.45, 0.2, 0.75), Color(0.8, 0.6, 1.0)], 
	"fervor": [Color(1.0, 0.75, 0.3), Color(1.0, 0.95, 0.7)], "ember": [Color(0.95, 0.25, 0.06), Color(1.0, 0.6, 0.3)], "scale": [Color(0.75, 0.68, 0.55), Color(1.0, 0.95, 0.8)], 
	"blood": [Color(0.8, 0.08, 0.3), Color(1.0, 0.45, 0.65)], "form": [Color(0.95, 0.25, 0.06), Color(1.0, 0.75, 0.45)]}
const MAX_PARTS: = 120

var hero: Actor
var get_sim: Callable
var range_px: Callable
var fx_layer: Node2D
var t: = 0.0
var _floor: ColorRect
var _mat: ShaderMaterial
var _sparks: Node2D
var _rise_t: = 0.0
var _power: = 0.0
var _run: = 0.0
var _dir: = 1.0
var _reach_px: = 100.0
var _glow: = 0.0
var _kind: = -1
var _cur: = ""
var _flare: = 0.0
var _form: = 0.0
var _parts: Array = []
var _spawn: = 0.0
var _rng: = RandomNumberGenerator.new()


func setup(h: Actor, under: Node2D, fx: Node2D, sim_getter: Callable, range_fn: Callable = Callable()) -> void :
	hero = h
	get_sim = sim_getter
	range_px = range_fn
	fx_layer = fx
	_rng.randomize()
	under.add_child(self)
	_floor = ColorRect.new()
	_floor.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_mat = ShaderMaterial.new()
	_mat.shader = load("res://game/wyrm_floor.gdshader")
	_floor.material = _mat
	add_child(_floor)
	_sparks = Node2D.new()
	var add: = CanvasItemMaterial.new()
	add.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	_sparks.material = add
	_sparks.draw.connect(_draw_sparks)
	fx.add_child(_sparks)


func _exit_tree() -> void :
	if _sparks != null and is_instance_valid(_sparks):
		_sparks.queue_free()



func release(k: String, g: int) -> void :
	_flare = 1.0
	if hero == null or not is_instance_valid(hero):
		return
	var cols: Array = SPARK.get(k, SPARK["ember"])
	var feet: Vector2 = hero.position
	for i in 14 + g * 6:
		var ang: float = _rng.randf_range(PI * 1.05, PI * 1.95)
		var sp: float = _rng.randf_range(60.0, 150.0) * (1.0 + g * 0.12)
		_add(feet + Vector2(_rng.randf_range(-20, 20), - _rng.randf_range(4, hero.height * 0.9)), Vector2(cos(ang), sin(ang)) * sp, _rng.randf_range(0.5, 0.9), _rng.randf_range(1.6, 3.0), cols)


func flare(v: float) -> void :
	_flare = maxf(_flare, v)


func _add(p: Vector2, v: Vector2, life: float, size: float, cols: Array) -> void :
	if _parts.size() >= MAX_PARTS:
		_parts.pop_front()
	_parts.append([p, v, 0.0, life, size, cols[0], cols[1]])


func _process(delta: float) -> void :
	if hero == null or not is_instance_valid(hero) or not get_sim.is_valid():
		return
	t += delta
	var sim: Sim = get_sim.call()
	if sim == null:
		return
	var cur: String = sim.aura_cur()
	var form: bool = sim.st["buffs"].has("dragonform")
	var g: float = float(sim.glow_eff()) / 5.0
	var dead: bool = str(sim.st["phase"]) == "dead"
	var want: float = 0.0 if (cur == "" and not form) or dead else 1.0
	var running: bool = str(hero.sprite.animation) in ["run", "walk"]
	_run = move_toward(_run, 1.0 if running else 0.0, delta * 2.5)
	_power = move_toward(_power, want * (1.0 - 0.2 * _run), delta * 3.0)
	_glow = lerpf(_glow, g, 1.0 - exp( - delta * 5.0))
	_form = move_toward(_form, 1.0 if form else 0.0, delta * 2.5)
	_flare = maxf(0.0, _flare - delta * 2.2)
	if cur != "":
		_cur = cur
	var kind: int = 3 if form else int(KIND.get(_cur, 0))
	var hh: float = hero.height
	_dir = -1.0 if hero.sprite.flip_h else 1.0


	var rdm: float = float(Defs.BUFFS["aura_ember"]["pulse"]["r"])
	var rpx: float = range_px.call(rdm) if range_px.is_valid() else hh * 2.0
	var reach_h: float = maxf(0.6, rpx / hh)
	var zc: Color = ZCOL.get(kind, ZCOL[0])
	_mat.set_shader_parameter("reach", reach_h)
	_mat.set_shader_parameter("zcol", Vector3(zc.r, zc.g, zc.b))
	var back: float = maxf(hh * 2.2, rpx + hh * 0.3)
	var front: float = maxf(hh * 1.0, rpx + hh * 0.3)
	var up: float = hh * 2.4
	var down: float = hh * 0.25
	var fy: float = -2.0
	global_position = hero.global_position
	_floor.position = Vector2( - back if _dir > 0.0 else - front, fy - up)
	_floor.size = Vector2(back + front, up + down)
	_mat.set_shader_parameter("rect_px", _floor.size)
	_mat.set_shader_parameter("foot", Vector2(0.0, fy) - _floor.position)
	_mat.set_shader_parameter("hh", hh)
	_mat.set_shader_parameter("dir", _dir)
	_mat.set_shader_parameter("run", _run)
	_mat.set_shader_parameter("t", t)
	_mat.set_shader_parameter("power", _power)
	_mat.set_shader_parameter("glow", _glow)
	_mat.set_shader_parameter("kind", kind)
	_mat.set_shader_parameter("flare", _flare)

	hero.sprite.self_modulate = Color(1.0, 1.0, 1.0).lerp(Color(1.18, 0.98, 0.85), _form)

	_reach_px = rpx
	_spawn += delta * (_power * (2.0 + 6.0 * _glow) + _form * 8.0)
	while _spawn > 1.0:
		_spawn -= 1.0
		_emit(hh, "form" if form else _cur)
	for p: Array in _parts:
		p[2] = float(p[2]) + delta
		p[0] = p[0] + p[1] * delta
		if _cur == "blood" and not form:
			p[1] = p[1] * (1.0 - delta * 1.5)
	_parts = _parts.filter( func(p: Array) -> bool: return float(p[2]) < float(p[3]))
	_sparks.queue_redraw()


func _emit(hh: float, k: String) -> void :
	var cols: Array = SPARK.get(k, SPARK["ember"])
	var feet: Vector2 = hero.position
	var p: = feet + Vector2(_rng.randf_range(-1.0, 1.0) * _reach_px, - _rng.randf_range(0.0, 4.0))
	_add(p, Vector2(_rng.randf_range(-4, 4), - _rng.randf_range(10.0, 28.0)), _rng.randf_range(0.4, 0.8), _rng.randf_range(1.0, 2.0), cols)


func _draw_sparks() -> void :
	var tex: Texture2D = Fx.soft_tex()
	for p: Array in _parts:
		var k: float = float(p[2]) / float(p[3])
		var a: float = (1.0 - k) * minf(1.0, float(p[2]) * 8.0)
		var c: Color = (p[5] as Color).lerp(p[6], 1.0 - k)
		var s: float = float(p[4])
		_sparks.draw_texture_rect(tex, Rect2(p[0] - Vector2(s, s) * 2.5, Vector2(s, s) * 5.0), false, Color(c, a * 0.45))
		_sparks.draw_rect(Rect2(p[0] - Vector2(s, s) * 0.5, Vector2(s, s)), Color(c.lightened(0.3), a))
