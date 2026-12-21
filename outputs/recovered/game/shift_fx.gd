class_name ShiftFx
extends Node2D






const FORM_T: = 1.7
const ECLIPSE_T: = 2.6
const VIOLET: = Color("a870ff")
const CORE: = Color("f2e6ff")

var kind: = ""
var col: = VIOLET
var follow: Node2D = null
var height: = 90.0
var radius: = 60.0
var frac: = 1.0
var t: = 0.0
var dur: = 0.0
var _parts: Array = []


static func make(parent: Node, k: String, pos: Vector2, c: Color, r: float, h: float, duration: float = 0.0) -> ShiftFx:
	var f: = ShiftFx.new()
	f.kind = k
	f.position = pos
	f.col = c
	f.radius = r
	f.height = h
	f.dur = duration
	f.material = Art.additive()
	parent.add_child(f)
	var rnd: = RandomNumberGenerator.new()
	rnd.randomize()
	for i in 46:
		f._parts.append([rnd.randf() * TAU, rnd.randf_range(0.35, 1.0), rnd.randf_range(0.5, 1.5), rnd.randf()])
	return f


func _process(delta: float) -> void :
	t += delta
	if follow != null:
		if not is_instance_valid(follow):
			queue_free()
			return
		position = follow.position
	if dur > 0.0 and t >= dur:
		queue_free()
		return
	queue_redraw()


func _draw() -> void :
	match kind:
		"form":
			_draw_form()
		"aegis":
			_draw_aegis()
		"eclipse":
			_draw_eclipse()
		"aura":
			_draw_aura()



func _draw_form() -> void :
	var k: float = clampf(t / dur, 0.0, 1.0)
	var mid: = Vector2(0, - height * 0.5)
	var pull: float = clampf(k / 0.75, 0.0, 1.0)
	for p: Array in _parts:
		var a: float = float(p[0]) + t * 3.2 * float(p[2])
		var rr: float = radius * 1.6 * float(p[1]) * (1.0 - pull * 0.92)
		var pos: = mid + Vector2(cos(a) * rr, sin(a) * rr * 0.55 - pull * float(p[3]) * height * 0.4)
		var c: = Color(col, 0.75 * (1.0 - maxf(0.0, k - 0.75) * 4.0))
		draw_circle(pos, 2.0 + 2.5 * float(p[3]), c)
	var colw: float = radius * 0.5 * pull
	if pull > 0.05 and k < 0.8:
		draw_rect(Rect2( - colw * 0.5, - height * 1.2, colw, height * 1.2), Color(col, 0.18 * pull))
		draw_rect(Rect2( - colw * 0.18, - height * 1.2, colw * 0.36, height * 1.2), Color(CORE, 0.3 * pull))
	if k >= 0.72:
		var b: float = clampf((k - 0.72) / 0.28, 0.0, 1.0)
		var br: float = radius * (0.4 + 2.2 * b)
		draw_circle(mid, br, Color(col.lightened(0.3), 0.4 * (1.0 - b)))
		draw_arc(mid, br * 1.15, 0, TAU, 48, Color(col, 0.9 * (1.0 - b)), 5.0 * (1.0 - b) + 1.0, true)



func _draw_aegis() -> void :
	var c: = Vector2(0, - height * 0.5)
	var rx: float = radius
	var ry: float = height * 0.62
	var pulse: float = 0.5 + 0.5 * sin(t * 4.0)
	var low: bool = frac < 0.3
	var base: = col if not low else Color("ff6a8a")
	draw_set_transform(c, 0.0, Vector2(1.0, ry / rx))
	draw_circle(Vector2.ZERO, rx, Color(base, 0.09 + 0.05 * pulse))
	draw_arc(Vector2.ZERO, rx, 0, TAU, 64, Color(base, 0.75), 2.5, true)
	draw_arc(Vector2.ZERO, rx * 0.92, t * 0.6, t * 0.6 + TAU * 0.7, 40, Color(CORE, 0.35), 1.5, true)

	var hexr: float = rx * 0.2
	for ring in 3:
		var n: int = 1 if ring == 0 else ring * 6
		for i in n:
			var a: float = TAU * float(i) / float(n) + ring * 0.3
			var p: = Vector2(cos(a), sin(a)) * hexr * 1.75 * ring
			if p.length() > rx - hexr:
				continue
			var pts: = PackedVector2Array()
			for v in 7:
				var va: float = TAU * float(v) / 6.0
				pts.append(p + Vector2(cos(va), sin(va)) * hexr)
			draw_polyline(pts, Color(base, 0.22 + 0.18 * pulse), 1.2, true)

	var cracks: int = int((1.0 - frac) * 9.0)
	for i in cracks:
		var a0: float = TAU * float(i) / 9.0 + 0.4
		var p0: = Vector2(cos(a0), sin(a0)) * rx * 0.98
		var p1: = p0 * 0.62 + Vector2(cos(a0 + 0.5), sin(a0 + 0.5)) * rx * 0.12
		var p2: = p1 * 0.55 + Vector2(cos(a0 - 0.4), sin(a0 - 0.4)) * rx * 0.1
		draw_polyline(PackedVector2Array([p0, p1, p2]), Color(CORE, 0.85), 1.6, true)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)



func _draw_eclipse() -> void :
	var k: float = clampf(t / dur, 0.0, 1.0)
	var c: = Vector2(0, - height * 1.4)
	var r: float = radius * (0.3 + 0.7 * k)
	for i in 6:
		draw_circle(c, r * (1.0 + 0.18 * i), Color(col, 0.08 * (1.0 - i / 6.0)))
	draw_arc(c, r * 1.12, t * 2.0, t * 2.0 + TAU * 0.8, 40, Color(CORE, 0.7), 2.0, true)
	draw_circle(c, r, Color(0.02, 0.0, 0.05, 0.92))

	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.3))
	draw_arc(Vector2.ZERO, radius * 1.6 * (1.0 - k) + 10.0, 0, TAU, 48, Color(col, 0.85), 2.5, true)
	draw_arc(Vector2.ZERO, radius * 1.6 + 10.0, 0, TAU, 48, Color(col, 0.3), 1.5, true)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)



func _draw_aura() -> void :
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.32))
	var pulse: float = 0.5 + 0.5 * sin(t * 3.0)
	draw_circle(Vector2.ZERO, radius, Color(col, 0.07 + 0.05 * pulse))
	draw_arc(Vector2.ZERO, radius, 0, TAU, 56, Color(col, 0.45), 2.0, true)
	for i in 6:
		var a: float = t * 1.4 + TAU * float(i) / 6.0
		var p: = Vector2(cos(a), sin(a)) * radius * 0.86
		var tip: = p + Vector2( - sin(a), cos(a)) * radius * 0.32
		draw_line(p, tip, Color(CORE, 0.6), 2.0, true)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	for p: Array in _parts.slice(0, 14):
		var life: float = fmod(t * 0.6 * float(p[2]) + float(p[3]), 1.0)
		var x: float = cos(float(p[0])) * radius * 0.8 * float(p[1])
		draw_circle(Vector2(x, - life * height * 0.9), 1.6, Color(col, 0.7 * (1.0 - life)))
