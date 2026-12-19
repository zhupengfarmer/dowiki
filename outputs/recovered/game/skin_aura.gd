class_name SkinAura
extends Node2D



const PAL: = {
	"wrath": {"edge": Color(0.04, 0.42, 0.07), "mid": Color(0.42, 1.0, 0.28), "core": Color(0.92, 1.0, 0.78), "p2": Color(0.9, 1.0, 0.5)}, 
	"amber": {"edge": Color(0.45, 0.14, 0.02), "mid": Color(1.0, 0.55, 0.12), "core": Color(1.0, 0.92, 0.7), "p2": Color(1.0, 0.85, 0.4)}, 
	"azure": {"edge": Color(0.03, 0.12, 0.5), "mid": Color(0.25, 0.6, 1.0), "core": Color(0.85, 0.95, 1.0), "p2": Color(0.6, 0.9, 1.0)}, 
	"crimson": {"edge": Color(0.4, 0.0, 0.03), "mid": Color(1.0, 0.12, 0.15), "core": Color(1.0, 0.75, 0.7), "p2": Color(1.0, 0.45, 0.35)}, 
	"gold": {"edge": Color(0.45, 0.3, 0.02), "mid": Color(1.0, 0.82, 0.25), "core": Color(1.0, 0.98, 0.85), "p2": Color(1.0, 0.95, 0.6)}, 

	"frost": {"edge": Color(0.03, 0.12, 0.38), "mid": Color(0.32, 0.68, 1.0), "core": Color(0.86, 0.96, 1.0), "p2": Color(0.75, 0.93, 1.0), "power": 1.0, "bolts": false, "shader": "frost", "grow": 1.25}, 

	"thorn": {"edge": Color(0.02, 0.12, 0.04), "mid": Color(0.3, 0.82, 0.24), "core": Color(0.82, 1.0, 0.66), "p2": Color(0.7, 1.0, 0.45), "power": 0.55, "bolts": false, "shader": "frost", "grow": 1.15, "ribbons": 0.0}, 

	"fox": {"edge": Color(0.03, 0.0, 0.08), "mid": Color(0.42, 0.18, 0.9), "core": Color(0.86, 0.75, 1.0), "p2": Color(0.7, 0.5, 1.0), "power": 1.0, "bolts": false, "shader": "fox", "grow": 1.5}, 

	"tiger": {"edge": Color(0.5, 0.1, 0.0), "mid": Color(1.0, 0.45, 0.06), "core": Color(1.0, 0.8, 0.35), "p2": Color(1.0, 0.7, 0.3), "power": 1.0, "bolts": false, "shader": "tiger", "grow": 1.9}, 

	"prism": {"edge": Color(0.2, 0.2, 0.4), "mid": Color(0.8, 0.8, 1.0), "core": Color(1.0, 1.0, 1.0), "p2": Color(1.0, 1.0, 1.0), "power": 1.0, "bolts": false, "shader": "prism", "grow": 1.9}, 

	"blood": {"edge": Color(0.3, 0.0, 0.03), "mid": Color(0.95, 0.1, 0.14), "core": Color(1.0, 0.7, 0.65), "p2": Color(1.0, 0.35, 0.3), "power": 0.5, "bolts": false, "shader": "frost", "grow": 1.1, "ribbons": 0.0}, 

	"royal": {"edge": Color(0.5, 0.32, 0.02), "mid": Color(1.0, 0.8, 0.28), "core": Color(1.0, 0.98, 0.86), "p2": Color(1.0, 0.92, 0.55), "power": 0.8, "bolts": false, "shader": "frost", "grow": 1.35, "ribbons": 0.0}, 
	"violet": {"edge": Color(0.22, 0.03, 0.42), "mid": Color(0.68, 0.32, 1.0), "core": Color(0.95, 0.85, 1.0), "p2": Color(0.85, 0.6, 1.0)}, 

	"sh_red": {"shadow": true, "edge": Color(0.03, 0.015, 0.02), "mid": Color(1.0, 0.25, 0.2), "core": Color(1.0, 0.75, 0.7), "p2": Color(1.0, 0.35, 0.3)}, 
	"sh_green": {"shadow": true, "edge": Color(0.015, 0.03, 0.02), "mid": Color(0.35, 1.0, 0.55), "core": Color(0.85, 1.0, 0.9), "p2": Color(0.5, 1.0, 0.65)}, 
	"sh_cyan": {"shadow": true, "edge": Color(0.01, 0.025, 0.04), "mid": Color(0.3, 0.85, 1.0), "core": Color(0.85, 0.97, 1.0), "p2": Color(0.5, 0.9, 1.0)}, 
	"sh_violet": {"shadow": true, "edge": Color(0.025, 0.015, 0.04), "mid": Color(0.75, 0.45, 1.0), "core": Color(0.95, 0.88, 1.0), "p2": Color(0.8, 0.55, 1.0)}, 
	"sh_amber": {"shadow": true, "edge": Color(0.035, 0.022, 0.01), "mid": Color(1.0, 0.65, 0.2), "core": Color(1.0, 0.92, 0.75), "p2": Color(1.0, 0.75, 0.35)}, 
	"sh_ice": {"shadow": true, "edge": Color(0.012, 0.02, 0.04), "mid": Color(0.5, 0.8, 1.0), "core": Color(0.9, 0.96, 1.0), "p2": Color(0.65, 0.88, 1.0)}, 
}
const MAX_PARTS: = 90

var hero: Node2D
var spr: AnimatedSprite2D
var pal: Dictionary = {}
var t: = 0.0
var parts: Array = []
var bolts: Array = []
var _spawn: = 0.0
var _bolt: = 0.0
var _cache: = {}
var _flames: ColorRect
var _glow: Node2D
var _rng: = RandomNumberGenerator.new()
var _dark: = false


func setup(h: Node2D, pal_key: String) -> void :
	hero = h
	spr = h.get("sprite")
	pal = PAL.get(pal_key, PAL["wrath"])
	top_level = true
	z_index = 6
	_rng.randomize()
	_dark = bool(pal.get("shadow", false))
	_glow = Node2D.new()
	var add: = CanvasItemMaterial.new()

	add.blend_mode = CanvasItemMaterial.BLEND_MODE_MIX if _dark else CanvasItemMaterial.BLEND_MODE_ADD
	_glow.material = add
	_glow.draw.connect(_draw_glow)
	add_child(_glow)
	_flames = ColorRect.new()
	_flames.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sm: = ShaderMaterial.new()
	sm.shader = load("res://game/skin_shadow_aura.gdshader" if _dark else "res://game/skin_aura.gdshader")
	if str(pal.get("shader", "")) == "frost":
		sm.shader = load("res://game/skin_frost_aura.gdshader")
	elif str(pal.get("shader", "")) == "tiger":
		sm.shader = load("res://game/skin_tiger_aura.gdshader")
	elif str(pal.get("shader", "")) == "prism":
		sm.shader = load("res://game/skin_prism_aura.gdshader")
	elif str(pal.get("shader", "")) == "fox":
		sm.shader = load("res://game/skin_fox_aura.gdshader")
	for k: String in ["edge", "mid", "core"]:
		var c: Color = pal[k]
		sm.set_shader_parameter("c_" + k, Vector3(c.r, c.g, c.b))
	sm.set_shader_parameter("power", float(pal.get("power", 1.0)))
	if pal.has("ribbons"):
		sm.set_shader_parameter("ribbon_amt", float(pal["ribbons"]))
	_flames.material = sm
	h.add_child(_flames)
	h.move_child(_flames, 0)


func _exit_tree() -> void :
	if is_instance_valid(_flames):
		_flames.queue_free()


func _rect(tex: Texture2D) -> Rect2:
	if _cache.has(tex):
		return _cache[tex]
	var img: Image = tex.get_image()
	var r: = Rect2(Vector2.ZERO, Vector2(tex.get_size()))
	if img != null:
		if img.is_compressed():
			img.decompress()
		var k: float = img.get_width() / maxf(1.0, float(tex.get_width()))
		var u: Rect2i = img.get_used_rect()
		r = Rect2(Vector2(u.position) / k, Vector2(u.size) / k)
	_cache[tex] = r
	return r



func _pt(tex: Texture2D, p: Vector2) -> Vector2:
	var lp: Vector2 = p
	if spr.centered:
		lp -= Vector2(tex.get_size()) * 0.5
	lp += spr.offset
	if spr.flip_h:
		lp.x = - lp.x
	return to_local(spr.get_global_transform() * lp)


func _cur() -> Texture2D:
	if spr == null or spr.sprite_frames == null or not spr.sprite_frames.has_animation(spr.animation):
		return null
	return spr.sprite_frames.get_frame_texture(spr.animation, spr.frame)


func _process(delta: float) -> void :
	if hero == null or not is_instance_valid(hero) or not hero.visible:
		return
	t += delta

	global_transform = hero.get_parent().get_global_transform()
	var tex: = _cur()
	if tex == null:
		return
	var r: Rect2 = _rect(tex)
	var a: Vector2 = _pt(tex, r.position)
	var b: Vector2 = _pt(tex, r.end)
	var box: = Rect2(Vector2(minf(a.x, b.x), minf(a.y, b.y)), (b - a).abs())
	var drift: float = -150.0 if str(spr.animation) in ["run", "walk"] else 0.0
	var sc: = 1.0
	_spawn += delta
	while _spawn > 0.03:
		_spawn -= 0.03
		if parts.size() >= MAX_PARTS:
			break
		var p: = Vector2(_rng.randf_range(box.position.x, box.end.x), _rng.randf_range(box.position.y + box.size.y * 0.2, box.end.y))
		if _dark:
			var spark: bool = _rng.randf() < 0.12
			var c2: Color = pal["mid"] if spark else pal["edge"]
			parts.append([p, Vector2(drift * 0.4 + _rng.randf_range(-8, 8) * sc, _rng.randf_range(-55, -25) * sc), 0.0, _rng.randf_range(0.7, 1.4), (_rng.randf_range(0.6, 1.0) if spark else _rng.randf_range(1.6, 2.8)) * sc, c2, spark])
			continue
		var c: Color = pal["mid"] if _rng.randf() < 0.7 else pal["p2"]
		if str(pal.get("shader", "")) == "prism":
			c = SkinExtras.prism_col(SkinExtras.prism_clock(), _rng.randf() < 0.3)
		parts.append([p, Vector2(drift * 0.5 + _rng.randf_range(-12, 12) * sc, _rng.randf_range(-90, -40) * sc), 0.0, _rng.randf_range(0.4, 0.9), _rng.randf_range(0.8, 1.6) * sc, c])
	_bolt -= delta
	if _bolt <= 0.0 and not _dark and bool(pal.get("bolts", true)):
		_bolt = _rng.randf_range(0.15, 0.45)
		var a0: = Vector2(_rng.randf_range(box.position.x - 6 * sc, box.end.x + 6 * sc), _rng.randf_range(box.position.y, box.end.y - box.size.y * 0.55))
		var pts: = PackedVector2Array([a0])
		var dir: = Vector2(_rng.randf_range(-1, 1), _rng.randf_range(0.4, 1.0)).normalized()
		for i in 6:
			a0 += dir * _rng.randf_range(4, 8) * sc + Vector2(_rng.randf_range(-5, 5), _rng.randf_range(-3, 3)) * sc
			a0.y = minf(a0.y, box.end.y - 4.0 * sc)
			pts.append(a0)
		bolts.append([pts, 0.0, sc])
	for p: Array in parts:
		p[2] = float(p[2]) + delta
		p[0] = p[0] + p[1] * delta
	parts = parts.filter( func(p: Array) -> bool: return float(p[2]) < float(p[3]))
	for bb: Array in bolts:
		bb[1] = float(bb[1]) + delta
	bolts = bolts.filter( func(bb: Array) -> bool: return float(bb[1]) < 0.12)
	_place_flames(tex, r)
	_glow.queue_redraw()


func _place_flames(tex: Texture2D, r: Rect2) -> void :
	var a: Vector2 = hero.to_local(to_global(_pt(tex, r.position)))
	var b: Vector2 = hero.to_local(to_global(_pt(tex, r.end)))
	var box: = Rect2(Vector2(minf(a.x, b.x), minf(a.y, b.y)), (b - a).abs())
	var foot: float = box.end.y + 2.0
	var cx: float = box.get_center().x
	var gr: float = float(pal.get("grow", 1.0))
	var w: float = box.size.x * 1.25 * gr
	var h: float = box.size.y * (1.0 + (gr - 1.0) * 0.5)

	var ar: = Rect2(cx - w * 1.15, foot - h * 1.72, w * 2.3, h * 1.72 + h * 0.18)
	_flames.position = ar.position
	_flames.size = ar.size
	var sm: ShaderMaterial = _flames.material
	sm.set_shader_parameter("t", t)
	sm.set_shader_parameter("et", SkinExtras.prism_clock())
	sm.set_shader_parameter("sil", tex)
	var sz: = Vector2(tex.get_size())
	var pos: Vector2 = ( - sz * 0.5 if spr.centered else Vector2.ZERO) + spr.offset
	var q0: Vector2 = hero.to_local(spr.to_global(pos))
	var q1: Vector2 = hero.to_local(spr.to_global(pos + sz))
	var qa: Rect2 = Rect2(q0, q1 - q0).abs()
	sm.set_shader_parameter("srect", Vector4((qa.position.x - ar.position.x) / ar.size.x, (qa.position.y - ar.position.y) / ar.size.y, 
		(qa.end.x - ar.position.x) / ar.size.x, (qa.end.y - ar.position.y) / ar.size.y))
	sm.set_shader_parameter("flip", 1.0 if spr.flip_h else 0.0)



func _soft(p: Vector2, r: float, c: Color) -> void :
	for i in 6:
		_glow.draw_circle(p, r * (1.0 - i / 6.0), Color(c.r, c.g, c.b, c.a * 0.22))


func _draw_glow() -> void :
	if _dark:
		for p: Array in parts:
			var k: float = float(p[2]) / float(p[3])
			var c: Color = p[5]
			if p.size() > 6 and bool(p[6]):
				var al2: float = (1.0 - k) * 0.9
				_soft(p[0], float(p[4]) * 2.6, Color(c, al2 * 0.6))
				_glow.draw_circle(p[0], float(p[4]) * 0.6, Color(c.lerp(Color.WHITE, 0.4), al2))
			else:

				var al: float = sin(k * PI) * 0.28
				_soft(p[0], float(p[4]) * (2.0 + k * 2.5), Color(c, al))
		return
	for p: Array in parts:
		var k: float = float(p[2]) / float(p[3])
		var al: float = (1.0 - k) * 0.7
		var c: Color = p[5]
		_soft(p[0], float(p[4]) * 3.0, Color(c, al * 0.5))
		_glow.draw_circle(p[0], float(p[4]) * 0.55, Color(c.lerp(Color.WHITE, 0.5), al))
	for bb: Array in bolts:
		var pts: PackedVector2Array = bb[0]
		var al: float = 1.0 - float(bb[1]) / 0.12
		_glow.draw_polyline(pts, Color(pal["mid"], 0.35 * al), 4.0 * float(bb[2]), true)
		_glow.draw_polyline(pts, Color(pal["core"], 0.95 * al), 1.4 * float(bb[2]), true)
