class_name UiMetal



const LIGHT: = Vector2(-0.55, -0.83)
const GOLD_DARK: = Color("6e4d1e")
const GOLD_MID: = Color("d2a24e")
const GOLD_LIGHT: = Color("fff1c8")
const STEEL_DARK: = Color("1b2033")
const STEEL_MID: = Color("3c4566")



static func shade(n: Vector2, dark: Color, mid: Color, light: Color) -> Color:
	var k: float = n.normalized().dot(LIGHT)
	return mid.lerp(light, k) if k > 0.0 else mid.lerp(dark, - k)




static func ring(ci: CanvasItem, c: Vector2, r: float, w: float, dark: Color = GOLD_DARK, mid: Color = GOLD_MID, light: Color = GOLD_LIGHT) -> void :
	var n: = 72
	var ro: float = r + w * 0.5
	var ri: float = r - w * 0.5
	for i in n:
		var a0: float = TAU * i / n
		var a1: float = TAU * (i + 1) / n
		var d0: = Vector2(cos(a0), sin(a0))
		var d1: = Vector2(cos(a1), sin(a1))
		var k: float = ((d0 + d1).normalized()).dot(LIGHT)
		var col: Color = mid.lerp(light, k * 0.75) if k > 0.0 else mid.lerp(dark, - k * 0.7)
		UITheme.poly(ci, PackedVector2Array([c + d0 * ro, c + d1 * ro, c + d1 * ri, c + d0 * ri]), col)
	var la: float = LIGHT.angle()
	ci.draw_arc(c, ro - 0.8, la - 1.2, la + 1.2, 24, Color(light, 0.85), 1.0, true)
	ci.draw_arc(c, ri + 0.6, la + PI - 1.3, la + PI + 1.3, 24, Color(light, 0.45), 0.8, true)
	ci.draw_arc(c, ro + 0.3, 0.0, TAU, 72, Color(0, 0, 0, 0.8), 1.0, true)
	ci.draw_arc(c, ri - 0.3, 0.0, TAU, 72, Color(0, 0, 0, 0.6), 1.0, true)



static func frame(ci: CanvasItem, r: Rect2, w: float, dark: Color = GOLD_DARK, mid: Color = GOLD_MID, light: Color = GOLD_LIGHT) -> void :
	var o: = r
	var i: = r.grow( - w)
	var p0: = o.position
	var p1: = Vector2(o.end.x, o.position.y)
	var p2: = o.end
	var p3: = Vector2(o.position.x, o.end.y)
	var q0: = i.position
	var q1: = Vector2(i.end.x, i.position.y)
	var q2: = i.end
	var q3: = Vector2(i.position.x, i.end.y)
	UITheme.poly(ci, PackedVector2Array([p0, p1, q1, q0]), shade(Vector2.UP, dark, mid, light))
	UITheme.poly(ci, PackedVector2Array([p1, p2, q2, q1]), shade(Vector2.RIGHT, dark, mid, light))
	UITheme.poly(ci, PackedVector2Array([p2, p3, q3, q2]), shade(Vector2.DOWN, dark, mid, light))
	UITheme.poly(ci, PackedVector2Array([p3, p0, q0, q3]), shade(Vector2.LEFT, dark, mid, light))
	ci.draw_rect(o.grow(0.5), Color(0, 0, 0, 0.9), false, 1.0)
	ci.draw_rect(i.grow(-0.5), Color(0, 0, 0, 0.75), false, 1.0)



static func rivet(ci: CanvasItem, c: Vector2, r: float, mid: Color = GOLD_MID) -> void :
	ci.draw_circle(c, r + 1.0, Color(0, 0, 0, 0.9))
	ci.draw_circle(c, r, mid.darkened(0.25))
	ci.draw_circle(c + Vector2(-0.25, -0.25) * r, r * 0.65, mid.lightened(0.25))
	ci.draw_circle(c + Vector2(-0.35, -0.4) * r, r * 0.3, Color(1, 0.97, 0.85, 0.9))



static func gloss(ci: CanvasItem, c: Vector2, r: float, a: float = 0.16) -> void :
	ci.draw_set_transform(c + Vector2( - r * 0.3, - r * 0.45), -0.55, Vector2(1.0, 0.5))
	ci.draw_circle(Vector2.ZERO, r * 0.42, Color(1, 1, 1, a))
	ci.draw_circle(Vector2( - r * 0.05, - r * 0.02), r * 0.22, Color(1, 1, 1, a * 0.9))
	ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	ci.draw_arc(c, r - 3.0, PI * 0.12, PI * 0.55, 18, Color(1, 1, 1, a * 0.7), 1.4, true)



static func radial_fill(ci: CanvasItem, c: Vector2, r: float, inner: Color, outer: Color, off: Vector2 = Vector2.ZERO) -> void :
	var steps: = 14
	for i in steps:
		var t: float = float(i) / float(steps - 1)
		ci.draw_circle(c + off * (1.0 - t), r * (1.0 - t * 0.92), outer.lerp(inner, t))





static func bar_gems(ci: CanvasItem, a: Vector2, b: Vector2, hw: float, gems: Array, col: Color, bulge: float = 4.5, reach: float = 13.0) -> void :
	var dir: Vector2 = (b - a).normalized()
	var nrm: = Vector2( - dir.y, dir.x)

	var lit: float = 1.0 if nrm.dot(LIGHT) > 0.0 else -1.0
	var length: float = a.distance_to(b)
	var steps: int = int(length)
	var gpos: Array = []
	for g in gems:
		gpos.append(float(g) * length)
	var c_hi: Color = GOLD_LIGHT
	var c_mid: Color = GOLD_MID
	var c_lo: Color = GOLD_DARK
	var c_edge: Color = GOLD_DARK.darkened(0.45)
	for i in steps:
		var t0: float = float(i)
		var t1: float = float(i + 1)
		var w0: float = hw + _bulge(t0, gpos, bulge, reach)
		var w1: float = hw + _bulge(t1, gpos, bulge, reach)
		var p0: Vector2 = a + dir * t0
		var p1: Vector2 = a + dir * t1

		var fr: Array = [-1.0, -0.78, -0.25, 0.35, 0.8, 1.0]
		var cs: Array = [c_edge, c_hi, c_mid, c_lo, c_edge]
		for j in 5:
			var f0: float = float(fr[j]) * lit
			var f1: float = float(fr[j + 1]) * lit
			var q: = PackedVector2Array([p0 + nrm * w0 * f0, p0 + nrm * w0 * f1, p1 + nrm * w1 * f1, p1 + nrm * w1 * f0])
			UITheme.poly(ci, q, cs[j])
	for gp: float in gpos:
		gem_inlay(ci, a + dir * gp, hw + bulge - 2.2, reach * 0.5, col, dir)


static func _bulge(t: float, gpos: Array, bulge: float, reach: float) -> float:
	var m: = 0.0
	for g: float in gpos:
		var d: float = absf(t - g)
		if d < reach:
			var k: float = 0.5 + 0.5 * cos(PI * d / reach)
			m = maxf(m, bulge * k * k)
	return m




static func gem_inlay(ci: CanvasItem, c: Vector2, rx: float, ry: float, col: Color, dir: Vector2 = Vector2.DOWN) -> void :
	var ax: Vector2 = dir.normalized()
	var ay: = Vector2( - ax.y, ax.x)
	var t: Vector2 = c - ax * ry
	var b: Vector2 = c + ax * ry
	var l: Vector2 = c - ay * rx
	var r: Vector2 = c + ay * rx

	var s: = 1.25
	UITheme.poly(ci, PackedVector2Array([c + (t - c) * s, c + (r - c) * s, c + (b - c) * s, c + (l - c) * s]), GOLD_DARK.darkened(0.35))
	var pts: Array = [t, r, b, l]

	for i in 4:
		var p0: Vector2 = pts[i]
		var p1: Vector2 = pts[(i + 1) % 4]
		var n: Vector2 = ((p0 + p1) * 0.5 - c).normalized()
		var k: float = n.dot(LIGHT)
		var fc: Color = col.lightened(0.35 * k) if k > 0.0 else col.darkened(-0.45 * k)
		UITheme.poly(ci, PackedVector2Array([p0, p1, c]), fc)
	var tb: = 0.38
	UITheme.poly(ci, PackedVector2Array([c + (t - c) * tb, c + (r - c) * tb, c + (b - c) * tb, c + (l - c) * tb]), col.lightened(0.45))
	ci.draw_circle(c + (t - c) * 0.35 + (l - c) * 0.25, maxf(0.6, minf(rx, ry) * 0.16), Color(1, 1, 1, 0.9), true, -1.0, true)
