class_name CompFollower
extends Node2D



const SIZE: = 24.0
const ABOVE: = 30.0
const BEHIND: = 14.0

var hero: Node2D
var id: = ""
var _tex: Texture2D
var _sheet: Texture2D
var _small: Texture2D
var _col: = Color.WHITE
var _scale: = 1.0
var _fps: = CompData.FLAP_FPS
var _t: = 0.0
var _pos: = Vector2.ZERO
var _placed: = false
var _sparks: Array = []


func setup(h: Node2D, cid: String) -> void :
	hero = h
	id = cid
	var d: Dictionary = CompData.get_def(cid)
	_col = Color(str(d.get("col", "ffffff")))
	_scale = float(d.get("scale", 1.0))
	_fps = float(d.get("fps", CompData.FLAP_FPS))
	_tex = Art.tex(str(d.get("tex", "")))

	_small = Art.tex(str(d.get("tex", "")) + "_flap_s")
	_sheet = _small if _small != null else Art.tex(str(d.get("tex", "")) + "_flap")
	_placed = false
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	queue_redraw()


func _process(delta: float) -> void :
	if hero == null or not is_instance_valid(hero):
		visible = false
		return
	visible = hero.visible
	_t += delta
	var hh: float = float(hero.get("height")) if hero.get("height") != null else 60.0
	var flip: bool = hero.get("sprite") != null and hero.sprite.flip_h
	var want: Vector2 = hero.position + Vector2(BEHIND if flip else - BEHIND, - hh - ABOVE + sin(_t * 2.2) * 4.0)
	if not _placed:
		_pos = want
		_placed = true
	_pos = _pos.lerp(want, 1.0 - exp( - delta * 5.0))
	position = _pos.round()

	if randf() < delta * 6.0:
		_sparks.append([Vector2(randf_range(-8, 8), 6), 0.0])
	for s: Array in _sparks:
		s[1] = float(s[1]) + delta
		s[0] = (s[0] as Vector2) + Vector2(0, 14.0 * delta)
	_sparks = _sparks.filter( func(s: Array) -> bool: return float(s[1]) < 0.9)
	queue_redraw()


func _draw() -> void :
	for s: Array in _sparks:
		var a: float = 1.0 - float(s[1]) / 0.9
		draw_rect(Rect2((s[0] as Vector2).round(), Vector2(2, 2)), Color(_col.lightened(0.4), 0.8 * a))
	UiFx.glow_at(self, Vector2.ZERO, 20.0, Color(_col, 0.16 + 0.06 * sin(_t * 3.0)))
	var flip: bool = hero != null and is_instance_valid(hero) and hero.get("sprite") != null and hero.sprite.flip_h
	if _tex != null:
		var src: = Rect2(Vector2.ZERO, Vector2(_tex.get_size()))
		var tex: Texture2D = _tex
		if _sheet != null:
			tex = _sheet
			src = CompData.flap_src(_sheet, _t, 0.0, _fps)
		var sc: float = 1.0 if tex == _small else SIZE * _scale / maxf(src.size.y, 1.0)
		var sz: = src.size * sc
		var r: = Rect2(( - sz * 0.5).round(), sz)

		draw_set_transform(Vector2.ZERO, 0.0 if tex == _small else sin(_t * 1.7) * 0.08, Vector2(-1, 1) if flip else Vector2.ONE)
		draw_texture_rect_region(tex, r, src)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	else:

		var w: float = 6.0 + 3.0 * sin(_t * 12.0)
		UITheme.poly(self, PackedVector2Array([Vector2(-3, 0), Vector2(-12, - w), Vector2(-9, 3)]), Color(_col.lightened(0.3), 0.8))
		UITheme.poly(self, PackedVector2Array([Vector2(3, 0), Vector2(12, - w), Vector2(9, 3)]), Color(_col.lightened(0.3), 0.8))
		draw_circle(Vector2.ZERO, 6.0, _col)
		draw_circle(Vector2(-1.5, -1.5), 2.5, _col.lightened(0.6))
