class_name Fx
extends Node2D




var kind: = ""
var t: = 0.0
var dur: = 0.3
var col: = Color.WHITE
var radius: = 40.0
var from: = Vector2.ZERO
var to: = Vector2.ZERO
var arg: = 0.0
var arg2: = 0.0
var seed_n: = 0
var on_done: Callable
var _trail: Array = []
var hold: = false
var age: = 0.0
var _out_t: = -1.0
var solid: = false







const SPRITE_KINDS: Array[String] = ["anim", "ring", "slash", "sparks", "rays", "streak", "pillar", "wave", "dome", "rune", "comet", "beam", "bolt", 
	"spikes", "rise", "shot", "vortex", "crescent", "cone", 
	"a_aegis", "a_bubble", "a_ward", "a_stand", "a_heat", "z_rime", "z_barbs", "a_spin"]

var spr: = ""
var spr_scale: = Vector2.ONE
var spr_rot: = 0.0
var spr_anchor: = Vector2(0.5, 0.5)
var spr_add: = false
var spr_span: = Vector2(0.0, 1.0)
var spr_loops: = 0.0
var spr_ramp: Array = []
var spr_move: = false
var spr_fade: = 0.0
var spr_grow: = 1.0
var spr_spin: = 0.0
var spr_gray: = -1
var _sp: Sprite2D
var _sp_ready: = false

var _glow: Sprite2D
var _glow_a: = 0.0
var _glow_c: = Vector2.ZERO





static var on_light: Callable


static func ramp_of(c: Color) -> Array:
	if c.s < 0.2:

		var tone: = Color(0.5, 0.62, 0.9).lerp(c, 0.35)
		return [Color(0.14, 0.19, 0.4).lerp(c, 0.12), tone, Color(0.97, 0.98, 1.0)]
	var warm: bool = c.h < 0.2 or c.h > 0.9
	var dark: = Color.from_hsv(fposmod(c.h + (-0.05 if warm else 0.055), 1.0), minf(1.0, c.s * 1.15 + 0.25), c.v * 0.38)
	var mid: = Color.from_hsv(c.h, minf(1.0, c.s * 1.1 + 0.1), c.v * 0.96)
	var light: = Color.from_hsv(fposmod(c.h + (0.045 if warm else -0.03), 1.0), c.s * 0.32, 1.0)
	return [dark, mid, light]





static func anim(parent: Node, name: String, pos: Vector2, color: Color, w: float, duration: float = 0.4, o: Dictionary = {}) -> Fx:
	var f: = _make(parent, "anim", pos, color, duration)
	f.material = null
	f.spr = name
	var d: Array = FxDB.FX[name]
	var bw: float = float(d[6]) - float(d[4])
	var bh: float = float(d[7]) - float(d[5])
	var sx: float = w / bw
	var sy: float = (float(o["h"]) / bh) if o.has("h") else sx
	if w <= 0.0:
		sx = sy
	f.spr_scale = Vector2(sx * (-1.0 if o.get("flip_h", false) else 1.0), sy * (-1.0 if o.get("flip_v", false) else 1.0))
	f.spr_rot = float(o.get("rot", 0.0))
	f.spr_anchor = o.get("anchor", Vector2(0.5, 0.5))
	f.spr_add = bool(o.get("add", false))
	f.spr_span = o.get("span", Vector2(0.0, 1.0))
	f.spr_loops = float(o.get("loops", 0.0))
	f.spr_ramp = o.get("ramp", [])
	f.spr_fade = float(o.get("fade", 0.0))
	f.spr_grow = float(o.get("grow", 1.0))
	f.spr_spin = float(o.get("spin", 0.0))
	f.spr_gray = int(o.get("gray", -1))
	if o.has("delay"):
		f.t = - float(o["delay"]) / f.dur
	if o.has("to"):
		f.from = pos
		f.to = o["to"]
		f.spr_move = true
	return f



static func loop(parent: Node, name: String, pos: Vector2, color: Color, w: float, o: Dictionary = {}) -> Fx:
	var f: = anim(parent, name, pos, color, w, 1.0, o)
	f.hold = true
	if f.spr_loops <= 0.0:
		f.spr_loops = 1.0
	return f



func _setup_sprite() -> void :
	_sp_ready = true
	if not SPRITE_KINDS.has(kind):
		return
	var at: = Vector2.ZERO
	var line: = to - from
	match kind:
		"ring":
			spr = "burst" if arg > 0.6 else "jump_ring"
			spr_scale = Vector2(radius * 2.2 / 126.0, radius * 2.2 * arg / (102.0 if arg > 0.6 else 128.0))
			if arg <= 0.6:
				spr_span = Vector2(0.25, 1.0)
		"slash":

			var back: bool = arg2 < arg
			spr = "arc_short"
			var sr: float = minf(radius, 72.0) * 2.0 / 112.0
			spr_scale = Vector2(sr, sr * (-1.0 if back else 1.0))
			spr_rot = (arg + arg2) * 0.5 + (PI * 0.25 if back else - PI * 0.25)
			spr_span = Vector2(0.12, 1.0)
		"sparks":
			spr = "hit_spark"
			spr_scale = Vector2.ONE * (clampf(radius * 1.9, 18.0, 72.0) / 64.0)
			spr_rot = float(seed_n % 4) * PI * 0.125
		"rays":
			spr = "spark"
			spr_scale = Vector2.ONE * (clampf(radius * 1.5, 24.0, 96.0) / 128.0)
		"streak":
			spr = "trail_thrust"
			at = from
			spr_anchor = Vector2(0.0, 0.5)
			var sx: float = maxf(20.0, line.length()) / 116.0
			spr_scale = Vector2(sx, clampf(sx * clampf(radius / 9.0, 0.7, 1.7), 0.5, 2.2))
			spr_rot = line.angle()
		"beam":
			spr = "beam"
			at = from
			spr_anchor = Vector2(0.0, 0.5)
			spr_scale = Vector2(maxf(20.0, line.length()) / 128.0, clampf(radius * 5.0 / 74.0, 0.3, 2.0))
			spr_rot = line.angle()
			spr_add = true
		"bolt":

			if absf(line.y) < absf(line.x) * 1.2:
				return
			spr = "lightning"
			at = from
			spr_anchor = Vector2(0.5, 0.0)
			var ly: float = maxf(40.0, line.length()) / 128.0
			spr_scale = Vector2(clampf(ly, 0.55, 1.3) * sqrt(maxf(0.6, radius)), ly)
			spr_rot = line.angle() - PI * 0.5
			spr_add = true
		"pillar":
			spr = "pillar"
			spr_anchor = Vector2(0.5, 1.0)
			spr_scale = Vector2(radius * 2.0 / 50.0, maxf(60.0, arg) / 128.0)
			spr_add = true
		"wave":
			spr = "wave"
			spr_anchor = Vector2(0.5, 1.0)
			var ws: float = radius * 1.7 / 93.0
			spr_scale = Vector2(ws * (-1.0 if to.x < from.x else 1.0), ws)
			spr_move = true
			spr_loops = 0.0
			spr_span = Vector2(0.1, 0.62)
			spr_fade = 0.25
		"dome":
			spr = "ward_cast"
			spr_anchor = Vector2(0.5, 1.0)
			spr_scale = Vector2(radius * 2.25 / 115.0, arg * 1.12 / 128.0)
		"rune":
			spr = "circle_cast"
			var rs: float = radius * 2.25 / 112.0
			spr_scale = Vector2(rs, rs * 0.34)
			spr_add = true
		"comet":
			spr = "fireball"
			spr_anchor = Vector2(0.84, 0.5)
			spr_scale = Vector2.ONE * (radius * 9.0 / 122.0)
			spr_rot = line.angle()
			spr_move = true
			spr_loops = 1.6
		"shot":
			if int(arg) != 0:
				return
			spr = "fireball"
			spr_anchor = Vector2(0.84, 0.5)
			spr_scale = Vector2.ONE * (radius * 6.0 / 122.0)
			spr_rot = line.angle()
			spr_move = true
			spr_loops = 1.6
		"spikes":
			spr = "eruption"
			spr_anchor = Vector2(0.5, 1.0)
			spr_scale = Vector2(radius * 1.3 / 128.0, arg * 2.0 / 125.0)
		"rise":
			spr = "aura"
			spr_anchor = Vector2(0.5, 1.0)
			spr_scale = Vector2(radius * 2.7 / 115.0, arg * 1.15 / 120.0)
			spr_add = true
			spr_fade = 0.3
		"crescent":

			spr = "slash"
			var cs: float = radius * 2.3 / 111.0
			spr_scale = Vector2(cs * (1.0 if to.x < from.x else -1.0), cs)
			spr_move = true
			spr_span = Vector2(0.08, 0.5)
			spr_fade = 0.3
		"cone":
			spr = "dash_wind"
			spr_anchor = Vector2(1.0, 0.5)
			spr_scale = Vector2( - radius / 126.0, radius * tan(arg) * 2.0 / 127.0)
			spr_span = Vector2(0.15, 1.0)
		"a_aegis", "a_bubble", "a_ward":

			spr = "circle_hold"
			var big: float = 1.25 if kind == "a_aegis" else 1.0
			var gw: float = radius * 2.3 * big / 112.0
			spr_scale = Vector2(gw, gw * 0.3)
			spr_loops = 0.9 if kind == "a_aegis" else 0.6
			spr_add = true
		"a_spin":

			spr = "storm"
			at = Vector2(0, -6.0)
			spr_scale = Vector2(radius * 2.2 / 128.0, radius * 2.2 * 0.26 / 128.0)
			spr_loops = 1.7
			col.a *= 0.7
		"a_stand":

			spr = "circle_cast"
			var sw: float = radius * 2.8 / 112.0
			spr_scale = Vector2(sw, sw * 0.3)
			spr_span = Vector2(0.2, 0.5)
			spr_loops = 0.7
			spr_add = true
		"a_heat":

			spr = "st_burn"
			spr_anchor = Vector2(0.5, 1.0)
			spr_scale = Vector2(radius * 2.2 / 109.0, minf(arg * 0.34, 30.0) / 124.0)
			spr_loops = 1.1
		"z_rime":
			spr = "circle_hold"
			var zr: float = radius * 2.2 / 112.0
			spr_scale = Vector2(zr, zr * 0.3)
			spr_loops = 0.8
			spr_add = true
		"z_barbs":
			spr = "eruption"
			spr_anchor = Vector2(0.5, 1.0)
			spr_scale = Vector2(radius * 2.1 / 128.0, 0.34)
			spr_span = Vector2(0.32, 0.62)
			spr_loops = 0.35
		"vortex":
			spr = "storm"
			spr_anchor = Vector2(0.5, 0.5)
			spr_scale = Vector2(radius * 2.4 / 128.0, radius * 2.4 * 0.36 / 128.0)
			spr_fade = 0.3
		_:
			if kind != "anim":
				return
	if spr == "" or not FxDB.FX.has(spr):
		return
	var d: Array = FxDB.FX[spr]
	_sp = Sprite2D.new()
	_sp.texture = Art.tex("fx/" + spr)
	_sp.hframes = int(d[0])
	_sp.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_sp.centered = false
	_sp.offset = - (Vector2(float(d[4]), float(d[5])) + Vector2(float(d[6]) - float(d[4]), float(d[7]) - float(d[5])) * spr_anchor)
	_sp.position = at
	_sp.rotation = spr_rot
	_sp.scale = spr_scale
	_sp.material = Art.fx_material(spr_ramp if spr_ramp.size() == 3 else ramp_of(col), spr_add, (int(d[3]) == 1) if spr_gray < 0 else spr_gray == 1)
	material = null
	if UiFx.on and _glow_wanted():
		var ramp: Array = spr_ramp if spr_ramp.size() == 3 else ramp_of(col)
		var box: = Vector2(float(d[6]) - float(d[4]), float(d[7]) - float(d[5])) * Vector2(absf(spr_scale.x), absf(spr_scale.y))
		_glow_c = (Vector2(0.5, 0.5) - spr_anchor) * box * Vector2(signf(spr_scale.x), signf(spr_scale.y))
		_glow = Sprite2D.new()
		_glow.texture = UiFx.radial()
		_glow.material = Art.additive()
		var gs: float = clampf(maxf(box.x, box.y) * 1.5, 30.0, 340.0) / 128.0
		_glow.scale = Vector2(gs, gs * clampf(box.y / maxf(1.0, box.x) * 1.3, 0.35, 1.0))
		_glow.rotation = spr_rot
		_glow.position = at + _glow_c.rotated(spr_rot)
		var gc: Color = (ramp[1] as Color).lerp(ramp[2], 0.2)
		_glow.modulate = Color(gc.r, gc.g, gc.b, 0.0)
		if not hold and on_light.is_valid() and maxf(box.x, box.y) >= 26.0:
			on_light.call(global_position + _glow_c.rotated(spr_rot), gc, maxf(box.x, box.y))
		_glow_a = 0.3 if spr_add else 0.2
		if hold:
			_glow_a *= 0.5
		add_child(_glow)
	add_child(_sp)
	_step_sprite()



func _glow_wanted() -> bool:
	if spr.begins_with("st_") or spr == "smoke" or spr == "dash_wind":
		return false
	var c: Color = spr_ramp[1] if spr_ramp.size() == 3 else col
	return c.v > 0.35


func _step_sprite() -> void :
	var n: int = _sp.hframes
	var u: float = clampf(t, 0.0, 1.0)
	var a: float = col.a
	if hold:

		_sp.frame = (int(age * maxf(0.2, spr_loops) * n) % n) if spr_span.y - spr_span.x >= 0.99 else clampi(int(lerpf(spr_span.x, spr_span.y, pingpong(age * maxf(0.2, spr_loops) * 2.0, 1.0)) * n), 0, n - 1)
		a *= minf(1.0, age / 0.25) * (1.0 - maxf(0.0, _out_t))
	else:
		_sp.frame = (int(age * spr_loops * n) % n) if spr_loops > 0.0 else clampi(int(lerpf(spr_span.x, spr_span.y, u) * n), 0, n - 1)
		if spr_fade > 0.0 and u > 1.0 - spr_fade:
			a *= (1.0 - u) / spr_fade
		if spr_move:
			_sp.position = from.lerp(to, u)
		if spr_grow != 1.0:
			_sp.scale = spr_scale * lerpf(spr_grow, 1.0, _out(u))
	if spr_spin != 0.0:
		_sp.rotation = spr_rot + age * spr_spin * TAU
	(_sp.material as ShaderMaterial).set_shader_parameter("alpha", a)
	if _glow != null:

		var life: float = 1.0 if hold else (1.0 - u * u)
		_glow.modulate.a = _glow_a * a * life
		if spr_move:
			_glow.position = _sp.position + _glow_c.rotated(_sp.rotation)




static var fire_tint: = false



static var ice_tint: = false



static var leaf_tint: = false


static func leaf_col(c: Color) -> Color:
	var l: float = c.get_luminance()
	return Color(0.3 + 0.55 * l * l, 0.78 + 0.22 * l, 0.22 + 0.5 * l * l, c.a)



static var void_tint: = false


static func void_col(c: Color) -> Color:
	var l: float = c.get_luminance()
	return Color(0.42 + 0.5 * l * l, 0.2 + 0.6 * l * l, 0.85 + 0.15 * l, c.a)


static func ice_col(c: Color) -> Color:
	var l: float = c.get_luminance()
	return Color(0.35 + 0.6 * l * l, 0.7 + 0.28 * l, 1.0, c.a)


static func fire_col(c: Color) -> Color:
	var l: float = c.get_luminance()
	return Color(1.0, 0.14 + 0.42 * l * l, 0.04 + 0.16 * l * l, c.a)


static func _make(parent: Node, k: String, pos: Vector2, color: Color, duration: float) -> Fx:
	var f: = Fx.new()
	f.kind = k
	f.position = pos
	f.col = fire_col(color) if fire_tint else (ice_col(color) if ice_tint else (leaf_col(color) if leaf_tint else (void_col(color) if void_tint else color)))
	f.dur = maxf(0.01, duration)
	f.seed_n = randi()
	f.material = Art.additive()
	parent.add_child(f)
	return f




static func keep(parent: Node, k: String, pos: Vector2, color: Color, r: float, a: float = 0.0, additive: bool = true) -> Fx:
	var f: = _make(parent, k, pos, color, 1.0)
	f.hold = true
	f.radius = r
	f.arg = a
	if not additive:
		f.material = null
	return f


func stop() -> void :
	if _out_t < 0.0:
		_out_t = 0.0



static func ring(parent: Node, pos: Vector2, color: Color, r: float, duration: float = 0.35, flat: float = 1.0) -> Fx:
	var f: = _make(parent, "ring", pos, color, duration)
	f.radius = r
	f.arg = flat
	return f



static func slash(parent: Node, pos: Vector2, color: Color, r: float, a0: float, a1: float, duration: float = 0.22) -> Fx:
	var f: = _make(parent, "slash", pos, color, duration)
	f.radius = r
	f.arg = deg_to_rad(a0)
	f.arg2 = deg_to_rad(a1)
	return f



static func sparks(parent: Node, pos: Vector2, color: Color, r: float, count: int = 7, duration: float = 0.25) -> Fx:
	var f: = _make(parent, "sparks", pos, color, duration)
	f.radius = r
	f.arg = float(count)
	return f



static func lightning(parent: Node, a: Vector2, b: Vector2, color: Color, duration: float = 0.22) -> Fx:
	var f: = _make(parent, "bolt", Vector2.ZERO, color, duration)
	f.from = a
	f.to = b
	f.radius = 1.0
	return f



static func thunder(parent: Node, a: Vector2, b: Vector2, color: Color, duration: float = 0.3, weight: float = 1.8) -> Fx:
	var f: = lightning(parent, a, b, color, duration)
	f.radius = weight
	return f



static func glow(parent: Node, pos: Vector2, color: Color, r: float, duration: float = 0.3, flat: float = 1.0) -> Fx:
	var f: = _make(parent, "glow", pos, color, duration)
	f.radius = r
	f.arg = flat
	return f



static func crescent(parent: Node, a: Vector2, b: Vector2, color: Color, r: float, duration: float = 0.34) -> Fx:
	var f: = _make(parent, "crescent", Vector2.ZERO, color, duration)
	f.from = a
	f.to = b
	f.radius = r
	return f



static func cone(parent: Node, pos: Vector2, color: Color, len: float, half_deg: float, duration: float = 0.45) -> Fx:
	var f: = _make(parent, "cone", pos, color, duration)
	f.radius = len
	f.arg = deg_to_rad(half_deg)
	return f



static func spikes(parent: Node, pos: Vector2, color: Color, width: float, height: float, count: int = 7, duration: float = 0.7, is_solid: bool = false) -> Fx:
	var f: = _make(parent, "spikes", pos, color, duration)
	f.radius = width
	f.arg = height
	f.arg2 = float(count)
	f.solid = is_solid
	if is_solid:
		f.material = null
	return f



static func crack(parent: Node, a: Vector2, b: Vector2, color: Color, duration: float = 0.6) -> Fx:
	var f: = _make(parent, "crack", Vector2.ZERO, color, duration)
	f.from = a
	f.to = b
	return f



static func vortex(parent: Node, pos: Vector2, color: Color, r: float, height: float, duration: float = 0.5, funnel: float = 1.0) -> Fx:
	var f: = _make(parent, "vortex", pos, color, duration)
	f.radius = r
	f.arg = height
	f.arg2 = funnel
	return f



static func comet(parent: Node, a: Vector2, b: Vector2, color: Color, size: float = 10.0, duration: float = 0.26, done: Callable = Callable()) -> Fx:
	var f: = _make(parent, "comet", Vector2.ZERO, color, duration)
	f.from = a
	f.to = b
	f.radius = size
	f.on_done = done
	return f



static func rune(parent: Node, pos: Vector2, color: Color, r: float, duration: float = 0.8) -> Fx:
	var f: = _make(parent, "rune", pos, color, duration)
	f.radius = r
	return f



static func rays(parent: Node, pos: Vector2, color: Color, r: float, count: int = 10, duration: float = 0.35) -> Fx:
	var f: = _make(parent, "rays", pos, color, duration)
	f.radius = r
	f.arg = float(count)
	return f



static func streak(parent: Node, a: Vector2, b: Vector2, color: Color, width: float = 8.0, duration: float = 0.25) -> Fx:
	var f: = _make(parent, "streak", Vector2.ZERO, color, duration)
	f.from = a
	f.to = b
	f.radius = width
	return f



static func chain(parent: Node, a: Vector2, color: Color, duration: float = 0.6) -> Fx:
	var f: = _make(parent, "chain", Vector2.ZERO, color, duration)
	f.from = a
	f.to = a
	f.material = null
	return f



static func reticle(parent: Node, pos: Vector2, color: Color, r: float, duration: float = 0.4) -> Fx:
	var f: = _make(parent, "reticle", pos, color, duration)
	f.radius = r
	return f



static func xcut(parent: Node, pos: Vector2, color: Color, r: float, duration: float = 0.22) -> Fx:
	var f: = slash(parent, pos, color, r * 1.25, -120.0, 30.0, duration)
	slash(parent, pos, color.lerp(Color.WHITE, 0.25), r * 1.25, 120.0, -30.0, duration).t = -0.35
	return f



static func wave(parent: Node, a: Vector2, b: Vector2, color: Color, height: float, duration: float = 0.5) -> Fx:
	var f: = _make(parent, "wave", Vector2.ZERO, color, duration)
	f.from = a
	f.to = b
	f.radius = height
	return f



static func dome(parent: Node, pos: Vector2, color: Color, r: float, height: float, duration: float = 0.5) -> Fx:
	var f: = _make(parent, "dome", pos, color, duration)
	f.radius = r
	f.arg = height
	return f




static func toss(parent: Node, a: Vector2, b: Vector2, obj: String, size: float, arc: float = 18.0, spin: float = 7.0, duration: float = 0.3, done: Callable = Callable()) -> Fx:
	var f: = _make(parent, "toss", Vector2.ZERO, Color.WHITE, duration)
	f.from = a
	f.to = b
	f.radius = size
	f.arg = arc
	f.arg2 = spin
	f.set_meta("obj", obj)
	f.on_done = done
	return f


static func knives(parent: Node, pos: Vector2, color: Color, r: float, count: int = 8, duration: float = 0.3, a0: float = 0.0, a1: float = 360.0) -> Fx:
	var f: = _make(parent, "knives", pos, color, duration)
	f.radius = r
	f.arg = float(count)
	f.from = Vector2(deg_to_rad(a0), deg_to_rad(a1))
	return f



static func feathers(parent: Node, pos: Vector2, color: Color, width: float, height: float, count: int = 6, duration: float = 0.9) -> Fx:
	var f: = _make(parent, "feathers", pos, color, duration)
	f.radius = width
	f.arg = height
	f.arg2 = float(count)
	f.material = null
	return f



static func stoop(parent: Node, a: Vector2, b: Vector2, color: Color, duration: float = 0.4) -> Fx:
	var f: = _make(parent, "stoop", Vector2.ZERO, color, duration)
	f.from = a
	f.to = b
	f.material = null
	return f



static func sigil(parent: Node, pos: Vector2, color: Color, r: float, shape: int = 0, duration: float = 0.6) -> Fx:
	var f: = _make(parent, "sigil", pos, color, duration)
	f.radius = r
	f.arg = float(shape)
	return f


static var _soft: GradientTexture2D


static func soft_tex() -> GradientTexture2D:
	if _soft == null:
		var g: = Gradient.new()
		g.set_color(0, Color(1, 1, 1, 1))
		g.set_color(1, Color(1, 1, 1, 0))
		_soft = GradientTexture2D.new()
		_soft.gradient = g
		_soft.fill = GradientTexture2D.FILL_RADIAL
		_soft.fill_from = Vector2(0.5, 0.5)
		_soft.fill_to = Vector2(1.0, 0.5)
		_soft.width = 32
		_soft.height = 32
	return _soft




static func smoke(parent: Node, pos: Vector2, color: Color, count: int = 8, spread_px: float = 30.0, rise_px: float = 40.0, life: float = 0.9, size: float = 1.0) -> void :
	var soft: = Color(color.r, color.g, color.b, lerpf(color.a, 1.0, 0.35))
	if rise_px > 38.0:
		anim(parent, "blast", pos + Vector2(0, - rise_px * 0.2), soft, clampf((spread_px + rise_px) * 1.1 * size, 36.0, 150.0), maxf(0.45, life * 0.7), {"span": Vector2(0.5, 1.0), "fade": 0.3})
	else:
		anim(parent, "land_dust" if count >= 4 else "run_dust", pos + Vector2(0, 5), soft, clampf(spread_px * 1.5 * maxf(0.8, size), 30.0, 130.0), maxf(0.4, life * 0.7), 
			{"anchor": Vector2(0.5, 1.0), "fade": 0.3})



static func beam(parent: Node, a: Vector2, b: Vector2, color: Color, width: float = 6.0, duration: float = 0.2) -> Fx:
	var f: = _make(parent, "beam", Vector2.ZERO, color, duration)
	f.from = a
	f.to = b
	f.radius = width
	return f



static func pillar(parent: Node, pos: Vector2, color: Color, width: float, height: float, duration: float = 0.4) -> Fx:
	var f: = _make(parent, "pillar", pos, color, duration)
	f.radius = width
	f.arg = height
	return f



static func shot(parent: Node, a: Vector2, b: Vector2, color: Color, size: float = 5.0, shape: int = 0, duration: float = 0.12, done: Callable = Callable()) -> Fx:
	var f: = _make(parent, "shot", Vector2.ZERO, color, duration)
	f.from = a
	f.to = b
	f.radius = size
	f.arg = float(shape)
	f.on_done = done
	return f



static func rise(parent: Node, pos: Vector2, color: Color, width: float, height: float, duration: float = 0.6) -> Fx:
	var f: = _make(parent, "rise", pos, color, duration)
	f.radius = width
	f.arg = height
	return f



static func shards(parent: Node, pos: Vector2, color: Color, r: float, count: int = 8, duration: float = 0.4) -> Fx:
	var f: = _make(parent, "shards", pos, color, duration)
	f.radius = r
	f.arg = float(count)
	return f



const DOT_PX: = 32
const DOT_K: = 2.1 / 32.0
static var _dot_tex: GradientTexture2D


static func _dot() -> GradientTexture2D:
	if _dot_tex == null:
		var g: = Gradient.new()
		g.offsets = PackedFloat32Array([0.0, 0.3, 0.55, 1.0])
		g.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0.95), Color(1, 1, 1, 0.35), Color(1, 1, 1, 0)])
		_dot_tex = GradientTexture2D.new()
		_dot_tex.gradient = g
		_dot_tex.fill = GradientTexture2D.FILL_RADIAL
		_dot_tex.fill_from = Vector2(0.5, 0.5)
		_dot_tex.fill_to = Vector2(1.0, 0.5)
		_dot_tex.width = DOT_PX
		_dot_tex.height = DOT_PX
	return _dot_tex


static func burst(parent: Node, pos: Vector2, color: Color, count: int = 12, speed: float = 90.0, gravity: float = 160.0, life: float = 0.5, size: float = 2.5) -> void :
	var p: = CPUParticles2D.new()
	p.position = pos
	p.material = Art.additive()
	p.one_shot = true
	p.explosiveness = 0.92
	p.amount = count
	p.lifetime = life
	p.direction = Vector2.UP
	p.spread = 180.0
	p.initial_velocity_min = speed * 0.35
	p.initial_velocity_max = speed
	p.gravity = Vector2(0, gravity)

	p.texture = _dot()
	p.scale_amount_min = size * 0.5 * DOT_K
	p.scale_amount_max = size * DOT_K
	p.damping_min = 20.0
	p.damping_max = 60.0
	var g: = Gradient.new()
	g.set_color(0, Color(color.r, color.g, color.b, 1.0).lerp(Color.WHITE, 0.45))
	g.set_color(1, Color(color.r, color.g, color.b, 0.0))
	p.color_ramp = g
	parent.add_child(p)
	p.emitting = true
	p.finished.connect(p.queue_free)


func _process(delta: float) -> void :
	age += delta
	if hold:
		if _out_t >= 0.0:
			_out_t += delta / 0.3
			if _out_t >= 1.0:
				queue_free()
				return
		if not _sp_ready:
			_setup_sprite()
		if _sp != null:
			_step_sprite()
			return
		queue_redraw()
		return
	t += delta / dur
	if t >= 0.0 and t < 1.0:
		if not _sp_ready:
			_setup_sprite()
		if _sp != null:
			_step_sprite()
	if kind == "shot":
		_trail.append(from.lerp(to, minf(1.0, t)))
		if _trail.size() > 7:
			_trail.pop_front()
	if t >= 1.0:
		if on_done.is_valid():
			on_done.call()
		queue_free()
		return
	queue_redraw()


static func _out(x: float) -> float:
	return 1.0 - (1.0 - x) * (1.0 - x) * (1.0 - x)


func _arc_pts(r: float, a0: float, a1: float, n: int, flat: float = 1.0) -> PackedVector2Array:
	var pts: = PackedVector2Array()
	for i in n + 1:
		var a: = lerpf(a0, a1, float(i) / float(n))
		pts.append(Vector2(cos(a) * r, sin(a) * r * flat))
	return pts


func _ell(r: float, flat: float, n: int = 32) -> PackedVector2Array:
	return _arc_pts(r, 0.0, TAU, n, flat)




const OBJ_KINDS: Array[String] = ["z_keg", "knives", "feathers", "z_meteor", "toss", "a_banner", "decoy"]
static var _obj_tex: Dictionary = {}
var _objn: Node2D


static func obj_tex(name: String) -> Texture2D:
	if not _obj_tex.has(name):
		var img: Image = (load("res://assets/fx_obj/" + name + ".png") as Texture2D).get_image()
		img.generate_mipmaps()
		_obj_tex[name] = ImageTexture.create_from_image(img)
	return _obj_tex[name]



func _ground_glow(r: float, c: Color, glow: float) -> void :
	var gt: = obj_tex("zone_glow")
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.26))
	draw_texture_rect(gt, Rect2( - r, - r, r * 2.0, r * 2.0), false, Color(c.r, c.g, c.b, glow))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _obj_canvas() -> Node2D:
	if _objn == null:
		_objn = Node2D.new()
		_objn.use_parent_material = false
		_objn.material = null
		_objn.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		_objn.draw.connect(_draw_obj)
		add_child(_objn)
	return _objn



func _obj_at(tex: Texture2D, p: Vector2, ang: float, len: float, mod: Color, h: float = -1.0) -> void :
	var hh: float = h if h > 0.0 else len * tex.get_height() / tex.get_width()
	_objn.draw_set_transform(p, ang, Vector2.ONE)
	_objn.draw_texture_rect(tex, Rect2( - len * 0.5, - hh * 0.5, len, hh), false, mod)
	_objn.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _knife_tex() -> String:
	if col.s < 0.22 and col.v > 0.7:
		return "dagger"
	if absf(col.r - 0.7) < 0.02 and absf(col.g - 0.5) < 0.02:
		return "splinter"
	return "shard"


func _draw_obj() -> void :
	if t < 0.0:
		return
	var f: float = col.a * minf(1.0, age / 0.25) * (1.0 - maxf(0.0, _out_t)) if hold else (1.0 - t) * col.a
	match kind:
		"z_keg":
			var kt: = obj_tex("keg")
			_objn.draw_texture_rect(kt, Rect2(-11.5, -21.0, 23.0, 23.0), false, Color(1, 1, 1, f))
		"z_meteor":
			var fall: = clampf(age / maxf(0.1, arg2), 0.0, 1.0)
			var from_p: = Vector2(120.0, - arg - 40.0)
			var rock: = from_p.lerp(Vector2(0, -8.0), fall * fall)
			var rs: = 6.0 + 8.0 * fall
			_obj_at(obj_tex("rock"), rock, age * 5.0, rs * 2.3, Color(col.lerp(Color.WHITE, 0.45), f))
		"knives":
			var kcount: = maxi(1, int(arg))
			var krng2: = RandomNumberGenerator.new()
			krng2.seed = seed_n
			var kna: = (1.0 - maxf(0.0, (t - 0.7) / 0.3)) * col.a
			var kt: = obj_tex(_knife_tex())
			var steel: = kt == obj_tex("dagger")
			var mod: = Color(col.lerp(Color.WHITE, 0.6 if steel else 0.25), 0.97 * kna)
			if kt == obj_tex("splinter"):
				mod = Color(1, 1, 1, kna)
			for i in kcount:
				var a: = lerpf(from.x, from.y, (i + 0.5) / float(kcount)) + krng2.randf_range(-0.07, 0.07)
				var u: = Vector2(cos(a), sin(a) * 0.62)
				var p: = u * radius * _out(t) * krng2.randf_range(0.82, 1.0)
				var spin: float = 0.0 if steel else t * krng2.randf_range(-6.0, 6.0)
				_obj_at(kt, p, u.angle() + spin, 16.0 if steel else 12.0, mod)
		"feathers":
			var frng: = RandomNumberGenerator.new()
			frng.seed = seed_n
			for i in maxi(1, int(arg2)):
				var x0: = frng.randf_range( - radius, radius)
				var start: = frng.randf_range(0.35, 1.0) * arg
				var ph: = frng.randf() * TAU
				var p: = Vector2(x0 + sin(age * 3.5 + ph) * 9.0, - start * (1.0 - t * 0.85))
				var tilt: = sin(age * 3.5 + ph + 1.2) * 0.9
				var fa: = minf(1.0, t * 5.0) * (1.0 - maxf(0.0, (t - 0.7) / 0.3)) * col.a
				_obj_at(obj_tex("feather"), p, tilt, 13.0, Color(col.lerp(Color.WHITE, 0.35), fa))
		"decoy":
			var dx: = radius
			var sway: = sin(age * 2.2) * 1.5
			_objn.draw_set_transform(Vector2(dx, 0), sway * 0.03, Vector2.ONE)
			_objn.draw_texture_rect(obj_tex("scarecrow"), Rect2(-19.5, -52.0, 39.0, 52.0), false, Color(1, 1, 1, f))
			_objn.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

			UITheme.poly(_objn, PackedVector2Array([Vector2(dx + 2.0 + sway, -33.0), Vector2(dx + 10.0 + sway, -26.0 + sin(age * 6.0) * 2.0), Vector2(dx + 2.0 + sway, -27.0)]), Color(col, f))
		"a_banner":
			var px: = - radius
			var top: = - arg - 30.0
			_objn.draw_texture_rect(obj_tex("pole"), Rect2(px - 3.0, top - 10.0, 6.0, - top + 10.0), false, Color(1, 1, 1, f))
			var pts_t: = PackedVector2Array()
			var pts_b: = PackedVector2Array()
			for j in 7:
				var u: = j / 6.0
				var sw: = sin(age * 5.0 - u * 3.2) * 4.0 * u
				pts_t.append(Vector2(px + 3.0 + u * 34.0, top + 4.0 + sw))
				pts_b.append(Vector2(px + 3.0 + u * 34.0, top + 30.0 + sw * 1.3))
			for layer in 2:
				var tex: = obj_tex("flag_cloth" if layer == 0 else "flag_trim")
				for j in 6:
					var u0: = j / 6.0
					var u1: = (j + 1) / 6.0
					var shade: = 0.85 + 0.15 * cos(age * 5.0 - u0 * 3.2)
					var c0: = Color(col.r * shade, col.g * shade, col.b * shade, 0.97 * f) if layer == 0 else Color(shade, shade, shade, f)
					_objn.draw_primitive(PackedVector2Array([pts_t[j], pts_t[j + 1], pts_b[j + 1], pts_b[j]]), PackedColorArray([c0, c0, c0, c0]), 
						PackedVector2Array([Vector2(u0, 0), Vector2(u1, 0), Vector2(u1, 1), Vector2(u0, 1)]), tex)
		"toss":

			var u2: = clampf(t, 0.0, 1.0)
			var p2: = from.lerp(to, u2) + Vector2(0, - arg * 4.0 * u2 * (1.0 - u2))
			_obj_at(obj_tex(str(get_meta("obj", "keg"))), p2, u2 * arg2, radius, Color(1, 1, 1, 1))


func _draw() -> void :
	if t < 0.0 or _sp != null:
		return
	if OBJ_KINDS.has(kind):
		_obj_canvas().queue_redraw()
	if hold:
		_draw_hold(col.a * minf(1.0, age / 0.25) * (1.0 - maxf(0.0, _out_t)))
		return
	var fade: = (1.0 - t) * col.a
	match kind:
		"reticle":
			var rin: = _out(minf(1.0, t * 2.2))
			var rr: = radius * (1.9 - 0.9 * rin)
			var ra3: = minf(1.0, t * 6.0) * (1.0 - maxf(0.0, (t - 0.75) / 0.25)) * col.a
			var rot3: = (1.0 - rin) * 1.3

			draw_texture_rect(obj_tex("zone_glow"), Rect2( - rr * 1.1, - rr * 1.1, rr * 2.2, rr * 2.2), false, Color(col, 0.8 * ra3))
			for i in 4:
				var a: = rot3 + i * PI * 0.5
				var u: = Vector2(cos(a), sin(a))
				var sd: = u.orthogonal() * 1.6
				UITheme.poly(self, PackedVector2Array([u * rr * 1.35 + sd, u * rr * 0.55, u * rr * 1.35 - sd]), Color(col.lerp(Color.WHITE, 0.5), 0.9 * ra3))
			draw_texture_rect(obj_tex("zone_glow"), Rect2(-4.0, -4.0, 8.0, 8.0), false, Color(1, 1, 1, 0.9 * ra3))
		"xcut":
			var xa: = (1.0 - maxf(0.0, (t - 0.6) / 0.4)) * col.a
			for k in 2:
				var tk: = clampf((t - k * 0.22) / 0.5, 0.0, 1.0)
				if tk <= 0.0:
					continue
				var dir: = Vector2(1.0, -0.85 if k == 0 else 0.85).normalized()
				var a: = - dir * radius
				var head: = a.lerp(dir * radius, _out(tk))
				draw_line(a.lerp(head, 0.1), head, Color(col, 0.28 * xa), 8.0, true)
				draw_line(a.lerp(head, 0.3), head, Color(col.lerp(Color.WHITE, 0.5), 0.95 * xa), 2.0, true)
				draw_circle(head, 2.5, Color(1, 1, 1, 0.9 * xa))
		"wave":
			var wdir: = signf(to.x - from.x) if absf(to.x - from.x) > 0.1 else 1.0
			var wp: = from.lerp(to, _out(t))
			var wa: = minf(1.0, t * 6.0) * (1.0 - maxf(0.0, (t - 0.7) / 0.3)) * col.a
			var wrng: = RandomNumberGenerator.new()
			wrng.seed = seed_n + int(age * 20.0) * 37

			for k in 8:
				var h: = radius * (1.0 - k * 0.11) * (0.82 + 0.18 * sin(age * 18.0 + k * 1.7))
				var bx: = wp.x - wdir * k * radius * 0.3
				var tongue: = PackedVector2Array([Vector2(bx - wdir * h * 0.32, wp.y), Vector2(bx + wdir * h * 0.3, wp.y), Vector2(bx + wdir * h * 0.5, wp.y - h)])
				UITheme.poly(self, tongue, Color(col, (0.62 - k * 0.06) * wa))
				UITheme.poly(self, PackedVector2Array([Vector2(bx - wdir * h * 0.12, wp.y), Vector2(bx + wdir * h * 0.2, wp.y), Vector2(bx + wdir * h * 0.36, wp.y - h * 0.62)]), 
					Color(col.lerp(Color.WHITE, 0.55), (0.6 - k * 0.06) * wa))
				_puff(Vector2(bx, wp.y - h * 0.3), h * 0.9, Color(col, 0.22 * wa))
			for i in 8:
				var sp: = wp + Vector2(wdir * wrng.randf_range( - radius * 1.6, radius * 0.6), - wrng.randf() * radius * 1.2)
				draw_circle(sp, wrng.randf_range(1.0, 2.6), Color(col.lerp(Color.WHITE, 0.5), 0.85 * wa))
		"dome":
			var dg: = _out(minf(1.0, t * 3.0))
			var da: = (1.0 - maxf(0.0, (t - 0.45) / 0.55)) * col.a
			var dw: = radius * dg
			var dh: = arg * dg
			var shell: = PackedVector2Array()
			for j in 17:
				var a: = PI * j / 16.0
				shell.append(Vector2( - cos(a) * dw, - sin(a) * dh))
			UITheme.poly(self, shell, Color(col, 0.12 * da))
			draw_polyline(shell, Color(col.lerp(Color.WHITE, 0.3), 0.9 * da), 2.5, true)
			for i in range(1, 4):
				var rib: = PackedVector2Array()
				for j in 13:
					var a: = PI * j / 12.0
					rib.append(Vector2( - cos(a) * dw * (1.0 - i * 0.26), - sin(a) * dh))
				draw_polyline(rib, Color(col, 0.45 * da), 1.2, true)
			for lat: float in [0.42, 0.78]:
				var hw: = dw * sqrt(1.0 - lat * lat)
				draw_line(Vector2( - hw, - dh * lat), Vector2(hw, - dh * lat), Color(col, 0.4 * da), 1.2, true)
		"knives":
			var kcount: = maxi(1, int(arg))
			var krng2: = RandomNumberGenerator.new()
			krng2.seed = seed_n
			var kna: = (1.0 - maxf(0.0, (t - 0.7) / 0.3)) * col.a
			for i in kcount:
				var a: = lerpf(from.x, from.y, (i + 0.5) / float(kcount)) + krng2.randf_range(-0.07, 0.07)
				var u: = Vector2(cos(a), sin(a) * 0.62)
				var un: = u.normalized()
				var p: = u * radius * _out(t) * krng2.randf_range(0.82, 1.0)
				draw_line(p - un * 18.0, p - un * 6.0, Color(col, 0.3 * kna), 2.5, true)
		"feathers":
			var frng: = RandomNumberGenerator.new()
			frng.seed = seed_n
			for i in maxi(1, int(arg2)):
				var x0: = frng.randf_range( - radius, radius)
				var start: = frng.randf_range(0.35, 1.0) * arg
				var ph: = frng.randf() * TAU
				var p: = Vector2(x0 + sin(age * 3.5 + ph) * 9.0, - start * (1.0 - t * 0.85))
				var tilt: = sin(age * 3.5 + ph + 1.2) * 0.9
				var u: = Vector2(cos(tilt), sin(tilt))
				var fa: = minf(1.0, t * 5.0) * (1.0 - maxf(0.0, (t - 0.7) / 0.3)) * col.a
				draw_circle(p, 4.0, Color(col, 0.18 * fa))
		"stoop":

			var down: = t < 0.55
			var bp: = from.lerp(to, _out(t / 0.55)) if down else to.lerp(to + Vector2(70.0, -150.0), (t - 0.55) / 0.45)
			var bdir: = (to - from).normalized() if down else Vector2(0.42, -0.9)
			var bside: = bdir.orthogonal()
			var ba: = minf(1.0, t * 8.0) * (1.0 - maxf(0.0, (t - 0.8) / 0.2)) * col.a
			var fold: = 0.35 if down else 1.0
			draw_line(bp - bdir * 34.0, bp - bdir * 8.0, Color(col.lerp(Color.WHITE, 0.6), 0.35 * ba), 3.0, true)
			UITheme.poly(self, PackedVector2Array([bp + bdir * 9.0, bp + bside * 3.0, bp - bdir * 8.0, bp - bside * 3.0]), Color(col, ba))
			for s: float in [-1.0, 1.0]:
				UITheme.poly(self, PackedVector2Array([bp + bdir * 3.0, bp - bdir * 4.0, bp - bdir * (4.0 + 6.0 * (1.0 - fold)) + bside * s * 15.0 * fold]), 
					Color(col.darkened(0.25), ba))
			draw_circle(bp + bdir * 9.0, 1.6, Color(1.0, 0.85, 0.4, ba))
		"sigil":
			var sg: = radius * (0.7 + 0.3 * _out(minf(1.0, t * 4.0)))
			var sa2: = minf(1.0, t * 6.0) * (1.0 - maxf(0.0, (t - 0.6) / 0.4)) * col.a
			var lift: = Vector2(0, -10.0 * t)
			var light2: = Color(col.lerp(Color.WHITE, 0.45), 0.95 * sa2)
			draw_circle(lift, sg * 1.5, Color(col, 0.12 * sa2))
			match int(arg):
				0:

					draw_arc(lift + Vector2(0, - sg * 0.15), sg * 0.7, PI * 0.85, PI * 2.15, 14, light2, 2.0, true)
					draw_polyline(PackedVector2Array([lift + Vector2( - sg * 0.6, sg * 0.15), lift + Vector2( - sg * 0.35, sg * 0.7), lift + Vector2(sg * 0.35, sg * 0.7), 
						lift + Vector2(sg * 0.6, sg * 0.15)]), light2, 2.0, true)
					draw_circle(lift + Vector2( - sg * 0.28, - sg * 0.1), sg * 0.16, light2)
					draw_circle(lift + Vector2(sg * 0.28, - sg * 0.1), sg * 0.16, light2)
				1:

					for k in 3:
						draw_arc(lift + Vector2((k - 1) * sg * 0.62, 0.0), sg * 0.36, 0.0, TAU, 12, light2, 2.0, true)
				2:

					UITheme.poly(self, PackedVector2Array([lift + Vector2(0, - sg), lift + Vector2(sg * 0.55, sg * 0.2), lift + Vector2(0, sg * 0.75), 
						lift + Vector2( - sg * 0.55, sg * 0.2)]), Color(col, 0.75 * sa2))
					draw_circle(lift + Vector2( - sg * 0.15, sg * 0.15), sg * 0.14, Color(1, 1, 1, 0.9 * sa2))
				_:

					draw_arc(lift + Vector2(0, sg * 0.5), sg, PI * 1.2, PI * 1.8, 12, light2, 2.0, true)
					draw_arc(lift + Vector2(0, - sg * 0.5), sg, PI * 0.2, PI * 0.8, 12, light2, 2.0, true)
					draw_circle(lift, sg * 0.24, light2)
		"glow":
			var gr: = radius * (0.55 + 0.45 * _out(t))
			draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, arg))
			for i in 5:
				draw_circle(Vector2.ZERO, gr * (1.0 - i * 0.18), Color(col, 0.08 * fade))
			draw_circle(Vector2.ZERO, gr * 0.2, Color(1, 1, 1, 0.2 * fade))
		"crescent":
			var cdir: = signf(to.x - from.x) if absf(to.x - from.x) > 0.1 else 1.0
			var cp: = from.lerp(to, _out(t))
			var ca: = minf(1.0, t * 8.0) * (1.0 - maxf(0.0, (t - 0.7) / 0.3)) * col.a
			for k in range(3, -1, -1):
				var c: = cp - Vector2(cdir * k * radius * 0.42, 0.0)
				var ka: = ca * (1.0 if k == 0 else 0.34 / k)
				var outer2: = PackedVector2Array()
				var inner2: = PackedVector2Array()
				for i in 15:
					var a: = lerpf(-1.4, 1.4, i / 14.0)
					outer2.append(c + Vector2(cos(a) * radius * 0.62 * cdir, sin(a) * radius))
					inner2.append(c + Vector2(cos(a) * radius * 0.26 * cdir - cdir * radius * 0.1, sin(a) * radius))
				inner2.reverse()
				var cres: = outer2 + inner2
				if Geometry2D.triangulate_polygon(cres).size() >= 3:
					UITheme.poly(self, cres, Color(col, 0.7 * ka))
				if k == 0:
					draw_polyline(outer2, Color(1, 1, 1, 0.9 * ka), 2.0, true)
					draw_polyline(outer2, Color(col, 0.3 * ka), radius * 0.22, true)
		"cone":

			var crng: = RandomNumberGenerator.new()
			crng.seed = seed_n + int(age * 24.0) * 131
			var grow2: = _out(minf(1.0, t * 2.6))
			var ca2: = (1.0 - maxf(0.0, (t - 0.6) / 0.4)) * col.a
			var tex: = soft_tex()
			for i in 48:
				var f5: = crng.randf()
				var d: = radius * grow2 * (0.05 + 0.95 * f5)
				var a: = crng.randf_range( - arg, arg) * (0.35 + 0.65 * f5)
				var r: = 6.0 + d * tan(arg) * crng.randf_range(0.5, 0.95)
				var c: = Vector2(cos(a), sin(a)) * d
				var pc: = Color(1.0, 0.9, 0.55).lerp(col, clampf(f5 * 1.6, 0.0, 1.0)).lerp(Color(0.85, 0.16, 0.08), maxf(0.0, f5 - 0.55))
				draw_texture_rect(tex, Rect2(c - Vector2(r, r), Vector2(r, r) * 2.0), false, Color(pc, 0.34 * ca2))
			var core: = radius * grow2 * 0.62
			UITheme.polyc(self, PackedVector2Array([Vector2.ZERO, Vector2(core, - core * tan(arg) * 0.45), Vector2(core, core * tan(arg) * 0.45)]), 
				PackedColorArray([Color(1, 1, 0.9, 0.85 * ca2), Color(1, 0.9, 0.5, 0.0), Color(1, 0.9, 0.5, 0.0)]))
			for i in 10:
				var a: = crng.randf_range( - arg, arg)
				var d: = radius * grow2 * crng.randf_range(0.3, 1.08)
				draw_circle(Vector2(cos(a), sin(a)) * d, crng.randf_range(1.2, 3.0), Color(1.0, 0.9, 0.6, 0.85 * ca2))
		"spikes":
			var srng: = RandomNumberGenerator.new()
			srng.seed = seed_n
			var cnt: = maxi(1, int(arg2))
			var half: = radius * 0.5
			for i in cnt:
				var x: = lerpf( - half, half, (i + 0.2 + srng.randf() * 0.6) / float(cnt))
				var off: = absf(x) / maxf(1.0, half)
				var hgt: = arg * (0.55 + 0.45 * srng.randf()) * (1.0 - (0.0 if to.x > 0.5 else 0.45) * off)
				var lean: = x / maxf(1.0, half) * 0.4 + srng.randf_range(-0.12, 0.12)

				var wait: = (x + half) / maxf(1.0, radius) * 0.3 if to.x > 0.5 else off * 0.16
				var up: = _out(clampf((t - wait) / 0.14, 0.0, 1.0))
				var down: = clampf((t - 0.68) / 0.32, 0.0, 1.0)
				var h: = hgt * up * (1.0 - down * 0.35)
				if h < 1.0:
					continue
				var al: = (1.0 - down) * col.a
				var bw: = 3.5 + hgt * 0.13
				var tip: = Vector2(x + lean * h, - h)
				var light: = col.lerp(Color.WHITE, 0.3)
				var dark: = col.darkened(0.45) if solid else Color(col, 0.5)
				UITheme.poly(self, PackedVector2Array([Vector2(x - bw, 0), Vector2(x + bw * 0.2, 0), tip]), Color(light, (1.0 if solid else 0.8) * al))
				UITheme.poly(self, PackedVector2Array([Vector2(x + bw * 0.2, 0), Vector2(x + bw, 0), tip]), Color(dark, (1.0 if solid else 0.55) * al))
				draw_line(Vector2(x + bw * 0.2, 0), tip, Color(1, 1, 1, (0.45 if solid else 0.8) * al), 1.0, true)
		"crack":
			var krng: = RandomNumberGenerator.new()
			krng.seed = seed_n
			var kn: = maxi(4, int(from.distance_to(to) / 16.0))
			var shown: = minf(1.0, t * 3.5)
			var kpts: = PackedVector2Array([from])
			for i in range(1, kn + 1):
				var f4: = float(i) / float(kn)
				if f4 > shown:
					break
				kpts.append(from.lerp(to, f4) + Vector2(0, krng.randf_range(-3.5, 3.5)))
			if kpts.size() >= 2:
				var ka2: = (1.0 - maxf(0.0, (t - 0.45) / 0.55)) * col.a
				draw_polyline(kpts, Color(col, 0.28 * ka2), 9.0, true)
				draw_polyline(kpts, Color(col, 0.9 * ka2), 3.0, true)
				draw_polyline(kpts, Color(1, 1, 1, 0.9 * ka2), 1.0, true)
				for i in range(1, kpts.size()):
					var lh: = krng.randf_range(10.0, 30.0) * (1.0 - t * 0.5)
					draw_line(kpts[i], kpts[i] + Vector2(0, - lh), Color(col, 0.5 * ka2), 2.0, true)
		"vortex":
			_draw_vortex(fade, radius * (0.6 + 0.4 * _out(minf(1.0, t * 3.0))))
		"comet":
			var cdir2: = (to - from).normalized()
			var cp2: = from.lerp(to, t * t * 0.6 + t * 0.4)
			var side2: = cdir2.orthogonal()
			var tl: = radius * 10.0
			var crng2: = RandomNumberGenerator.new()
			crng2.seed = seed_n + int(age * 30.0) * 71
			UITheme.polyc(self, PackedVector2Array([cp2 + side2 * radius * 1.3, cp2 - side2 * radius * 1.3, cp2 - cdir2 * tl]), PackedColorArray([Color(col, 0.65), Color(col, 0.65), Color(col, 0.0)]))
			UITheme.polyc(self, PackedVector2Array([cp2 + side2 * radius * 0.6, cp2 - side2 * radius * 0.6, cp2 - cdir2 * tl * 0.7]), PackedColorArray([Color(1, 0.97, 0.8, 0.8), Color(1, 0.97, 0.8, 0.8), Color(1, 0.9, 0.6, 0.0)]))
			for i in 7:
				var back: = crng2.randf() * tl * 0.8
				draw_circle(cp2 - cdir2 * back + side2 * crng2.randf_range(-1.0, 1.0) * radius * 1.5, crng2.randf_range(1.0, 3.0), Color(col.lerp(Color.WHITE, 0.4), 0.8 * (1.0 - back / tl)))
			draw_circle(cp2, radius * 2.0, Color(col, 0.3))
			draw_circle(cp2, radius * 1.2, Color(col.lerp(Color.WHITE, 0.35), 0.85))
			draw_circle(cp2, radius * 0.6, Color(1, 1, 1, 0.95))
		"rune":
			var rg: = radius * _out(minf(1.0, t * 4.0))
			var ra: = sin(minf(1.0, t * 1.15) * PI) * col.a if t > 0.12 else t / 0.12 * 0.37 * col.a
			draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.3))
			draw_circle(Vector2.ZERO, rg, Color(col, 0.1 * ra))
			draw_polyline(_arc_pts(rg, 0.0, TAU, 40), Color(col, 0.9 * ra), 2.5, true)
			draw_polyline(_arc_pts(rg * 0.72, 0.0, TAU, 32), Color(col, 0.6 * ra), 1.5, true)
			var rot: = age * 2.4
			for i in 8:
				var a: = rot + i * TAU / 8.0
				draw_line(Vector2(cos(a), sin(a)) * rg * 0.76, Vector2(cos(a), sin(a)) * rg * 0.96, Color(1, 1, 1, 0.8 * ra), 2.0, true)
			for k in 2:
				var tri: = PackedVector2Array()
				for i in 4:
					var a: = - rot * 0.7 + k * PI / 3.0 + i * TAU / 3.0
					tri.append(Vector2(cos(a), sin(a)) * rg * 0.7)
				draw_polyline(tri, Color(col.lerp(Color.WHITE, 0.3), 0.7 * ra), 1.5, true)
		"rays":
			var rrng: = RandomNumberGenerator.new()
			rrng.seed = seed_n
			var rn: = maxi(3, int(arg))
			for i in rn:
				var a: = i * TAU / rn + rrng.randf_range(-0.2, 0.2)
				var d: = Vector2(cos(a), sin(a))
				var l3: = radius * (0.55 + 0.45 * rrng.randf()) * _out(minf(1.0, t * 2.0))
				var w4: = (2.0 + rrng.randf() * 3.0) * (1.0 - t)
				var p0: = d * l3 * 0.18
				UITheme.poly(self, PackedVector2Array([p0 + d.orthogonal() * w4, d * l3, p0 - d.orthogonal() * w4]), Color(col, 0.75 * fade))
				draw_line(p0, d * l3, Color(1, 1, 1, 0.8 * fade), 1.0, true)
		"chain":
			var cd: = to - from
			var cl: = cd.length()
			if cl < 6.0:
				return
			var cdir3: = cd / cl
			var cside: = cdir3.orthogonal()
			var cha: = (1.0 - maxf(0.0, (t - 0.85) / 0.15)) * col.a
			draw_line(from, to, Color(0, 0, 0, 0.35 * cha), 6.0, true)
			var links: = int(cl / 8.0)
			for i in links:
				var lp: = from + cdir3 * (i * 8.0 + 1.0)
				if i % 2 == 0:
					draw_line(lp, lp + cdir3 * 7.0, Color(col, cha), 4.5, true)
					draw_line(lp + cdir3, lp + cdir3 * 6.0, Color(col.darkened(0.55), cha), 1.5)
				else:
					draw_line(lp - cdir3, lp + cdir3 * 8.0, Color(col.lightened(0.25), cha), 2.0, true)

			var claw: = PackedVector2Array([to - cdir3 * 2.0, to + cdir3 * 9.0, to + cdir3 * 13.0 + cside * 5.0, to + cdir3 * 10.0 + cside * 11.0, to + cdir3 * 2.0 + cside * 10.0])
			draw_polyline(claw, Color(0, 0, 0, 0.5 * cha), 6.0, true)
			draw_polyline(claw, Color(col.lightened(0.2), cha), 3.5, true)
			draw_circle(to + cdir3 * 4.0, 3.0, Color(1, 1, 1, 0.9 * cha))
		"streak":
			var tail2: = from.lerp(to, _out(t) * 0.85)
			var sd: = (to - from).normalized().orthogonal()
			UITheme.polyc(self, PackedVector2Array([tail2, to + sd * radius, to - sd * radius]), PackedColorArray([Color(col, 0.0), Color(col, 0.75 * fade), Color(col, 0.75 * fade)]))
			draw_line(tail2, to, Color(1, 1, 1, 0.75 * fade), maxf(1.0, radius * 0.25), true)
		"ring":
			var r: = radius * _out(t)
			var w: = maxf(1.0, radius * 0.16 * fade)
			draw_polyline(_arc_pts(r, 0.0, TAU, 40, arg), Color(col, 0.28 * fade), w * 2.6, true)
			draw_polyline(_arc_pts(r, 0.0, TAU, 40, arg), Color(col, 0.85 * fade), w, true)
			draw_polyline(_arc_pts(r, 0.0, TAU, 40, arg), Color(1, 1, 1, 0.55 * fade), maxf(1.0, w * 0.35), true)
		"slash":

			var head: = lerpf(arg, arg2, _out(minf(1.0, t * 1.6)))
			var tail: = lerpf(arg, arg2, _out(maxf(0.0, t * 1.6 - 0.55)))
			var n: = 18
			var outer: = PackedVector2Array()
			var inner: = PackedVector2Array()
			for i in n + 1:
				var f: = float(i) / float(n)
				var a: = lerpf(tail, head, f)
				var thick: = radius * 0.2 * sin(f * PI) * (0.4 + 0.6 * f)
				outer.append(Vector2(cos(a), sin(a)) * (radius + thick))
				inner.append(Vector2(cos(a), sin(a)) * (radius - thick * 0.35))
			inner.reverse()
			var poly: = outer + inner
			if Geometry2D.triangulate_polygon(poly).size() >= 3:
				UITheme.poly(self, poly, Color(col, 0.75 * fade))
			draw_polyline(outer, Color(1, 1, 1, 0.8 * fade), 1.5, true)
			draw_polyline(_arc_pts(radius, tail, head, n), Color(col, 0.3 * fade), radius * 0.3, true)
		"sparks":
			var rng: = RandomNumberGenerator.new()
			rng.seed = seed_n
			for i in int(arg):
				var a: = rng.randf() * TAU
				var len: = radius * (0.5 + rng.randf() * 0.7)
				var d: = Vector2(cos(a), sin(a))
				var p0: = d * len * _out(t) * 0.75
				var p1: = d * len * _out(minf(1.0, t + 0.3))
				draw_line(p0, p1, Color(col, 0.9 * fade), 2.0, true)
				draw_line(p0.lerp(p1, 0.4), p1, Color(1, 1, 1, 0.7 * fade), 1.0, true)
		"bolt":
			var rng2: = RandomNumberGenerator.new()

			rng2.seed = seed_n + int(t * 5.0) * 977
			var n2: = maxi(4, int(from.distance_to(to) / 22.0))
			var side: = (to - from).orthogonal().normalized()
			var pts: = PackedVector2Array([from])
			for i in range(1, n2):
				var f2: = float(i) / float(n2)
				pts.append(from.lerp(to, f2) + side * rng2.randf_range(-11.0, 11.0) * (0.6 + 0.4 * radius) * sin(f2 * PI + 0.3))
			pts.append(to)

			for i in pts.size():
				pts[i] = (pts[i] / 3.0).round() * 3.0
			var bolt_r: Array = ramp_of(col)
			var live: float = 1.0 if t < 0.6 else 0.55
			draw_polyline(pts, Color(bolt_r[0], live * col.a), 7.0 * radius, false)
			draw_polyline(pts, Color(bolt_r[1], live * col.a), 4.0 * radius, false)
			if t < 0.75:
				draw_polyline(pts, Color(bolt_r[2], col.a), 2.0 * radius, false)
			for k in (1 if radius <= 1.2 else 3):
				var bi: = 1 + rng2.randi() % maxi(1, n2 - 1)
				var bp: Vector2 = pts[bi]
				var bm: = ((bp + ((to - from).normalized().rotated(rng2.randf_range(-0.9, 0.9)) * 15.0 * radius)) / 3.0).round() * 3.0
				draw_polyline(PackedVector2Array([bp, bm]), Color(bolt_r[1], live * col.a), 3.0, false)
			draw_rect(Rect2(to - Vector2(4, 4) * radius, Vector2(8, 8) * radius), Color(bolt_r[2], live * col.a))
		"beam":
			var w2: = radius * (0.5 + 0.5 * sin(minf(1.0, t * 2.0) * PI * 0.5)) * (fade if t > 0.5 else 1.0)
			draw_line(from, to, Color(col, 0.22 * fade), w2 * 3.0, true)
			draw_line(from, to, Color(col, 0.75 * fade), w2, true)
			draw_line(from, to, Color(1, 1, 1, 0.9 * fade), maxf(1.0, w2 * 0.35), true)
		"pillar":
			var grow: = _out(minf(1.0, t * 3.0))
			var w3: = radius * (1.0 - t * 0.6)
			var top: = Vector2(0, - arg)
			var a3: = (1.0 - t) * (1.0 - t)
			UITheme.polyc(self, PackedVector2Array([Vector2( - w3 * 0.35, top.y), Vector2(w3 * 0.35, top.y), Vector2(w3 * 0.5, - arg * (1.0 - grow)), Vector2( - w3 * 0.5, - arg * (1.0 - grow))]), 
				PackedColorArray([Color(col, 0.0), Color(col, 0.0), Color(col, 0.6 * a3), Color(col, 0.6 * a3)]))
			draw_line(top, Vector2(0, - arg * (1.0 - grow)), Color(1, 1, 1, 0.75 * a3), maxf(1.0, w3 * 0.18), true)
			if grow >= 1.0:
				draw_polyline(_arc_pts(radius * 1.4 * _out(t), 0.0, TAU, 32, 0.28), Color(col, 0.8 * fade), 2.5, true)
		"shot":
			if _trail.is_empty():
				return
			var head2: Vector2 = _trail[-1]
			for i in range(1, _trail.size()):
				var f3: = float(i) / float(_trail.size())
				draw_line(_trail[i - 1], _trail[i], Color(col, 0.55 * f3), radius * (0.5 + f3), true)
			var dir: = (to - from).normalized()
			match int(arg):
				1:

					draw_line(head2 - dir * 16.0, head2, Color(1, 0.96, 0.85, 0.95), 2.0, true)
					UITheme.poly(self, PackedVector2Array([head2 + dir * 5.0, head2 - dir * 3.0 + dir.orthogonal() * 3.5, head2 - dir * 3.0 - dir.orthogonal() * 3.5]), Color(col, 0.95))
				2:
					UITheme.poly(self, PackedVector2Array([head2 + dir * radius * 2.2, head2 + dir.orthogonal() * radius * 0.7, head2 - dir * radius * 1.4, head2 - dir.orthogonal() * radius * 0.7]), Color(col, 0.95))
					draw_line(head2 - dir * radius, head2 + dir * radius * 2.0, Color(1, 1, 1, 0.9), 1.5, true)
				_:
					draw_circle(head2, radius * 2.2, Color(col, 0.22))
					draw_circle(head2, radius * 1.3, Color(col, 0.6))
					draw_circle(head2, radius * 0.6, Color(1, 1, 1, 0.95))
		"rise":
			var rng3: = RandomNumberGenerator.new()
			rng3.seed = seed_n
			draw_polyline(_arc_pts(radius * (0.6 + 0.5 * _out(t)), 0.0, TAU, 32, 0.28), Color(col, 0.8 * fade), 2.5, true)
			draw_polyline(_arc_pts(radius * (0.6 + 0.5 * _out(t)), 0.0, TAU, 32, 0.28), Color(col, 0.25 * fade), 7.0, true)
			for i in 9:
				var x: = rng3.randf_range( - radius, radius)
				var delay: = rng3.randf() * 0.4
				var lt: = clampf((t - delay) / 0.6, 0.0, 1.0)
				if lt <= 0.0 or lt >= 1.0:
					continue
				var y: = - arg * _out(lt) * (0.5 + rng3.randf() * 0.5)
				var a4: = sin(lt * PI)
				draw_line(Vector2(x, y), Vector2(x, y + 9.0), Color(col, 0.75 * a4), 2.0, true)
				draw_circle(Vector2(x, y), 1.6, Color(1, 1, 1, 0.9 * a4))
		"shards":
			var rng4: = RandomNumberGenerator.new()
			rng4.seed = seed_n
			for i in int(arg):
				var a5: = - PI * rng4.randf()
				var dist: = radius * (0.5 + rng4.randf() * 0.6) * _out(t)
				var c: = Vector2(cos(a5), sin(a5)) * dist + Vector2(0, 26.0 * t * t)
				var rot: = a5 + t * rng4.randf_range(-5.0, 5.0)
				var sz: = 3.0 + rng4.randf() * 4.0
				var u: = Vector2(cos(rot), sin(rot))
				UITheme.poly(self, PackedVector2Array([c + u * sz * 1.6, c + u.orthogonal() * sz * 0.5, c - u * sz, c - u.orthogonal() * sz * 0.5]), Color(col.lerp(Color.WHITE, 0.35), 0.9 * fade))


func _puff(c: Vector2, r: float, color: Color) -> void :
	draw_texture_rect(soft_tex(), Rect2(c - Vector2(r, r), Vector2(r, r) * 2.0), false, color)


func _draw_vortex(fade: float, r: float) -> void :
	var levels: = 7
	for k in levels:
		var f: = float(k) / float(levels - 1)
		var rk: = r * lerpf(1.0, 0.28 + 0.72 * f, clampf(arg2, 0.0, 1.0))
		var c: = Vector2(sin(age * 5.0 + k * 0.6) * 3.0, - arg * f)
		for half in 2:
			var a0: = age * 15.0 + k * 0.9 + half * PI
			var pts: = PackedVector2Array()
			for i in 11:
				var a: = a0 + i * 0.2
				pts.append(c + Vector2(cos(a) * rk, sin(a) * rk * 0.3))
			draw_polyline(pts, Color(col, 0.28 * fade), 6.0, true)
			draw_polyline(pts, Color(col.lerp(Color.WHITE, 0.4), 0.8 * fade), 2.0, true)





func _draw_hold(f: float) -> void :
	var rng: = RandomNumberGenerator.new()
	rng.seed = seed_n
	match kind:
		"z_keg":

			var left: = clampf(1.0 - age / maxf(0.1, arg2), 0.0, 1.0)

			_ground_glow(radius, col, (0.45 + 0.4 * (1.0 - left) + 0.08 * sin(age * 9.0)) * f)
			var tip: = Vector2(3.0 + 7.0 * left, -18.0 - 9.0 * left)
			draw_line(Vector2(2, -18), tip, Color(0.85, 0.8, 0.65, f), 1.2, true)
			var fl: = 2.4 + 1.4 * sin(age * 40.0)
			draw_circle(tip, fl * 2.2, Color(col, 0.45 * f))
			draw_circle(tip, fl, Color(1.0, 0.95, 0.7, f))
			var srng: = RandomNumberGenerator.new()
			srng.seed = seed_n + int(age * 30.0) * 17
			for i in 4:
				var a: = srng.randf() * TAU
				draw_line(tip, tip + Vector2(cos(a), sin(a)) * srng.randf_range(4.0, 9.0), Color(1.0, 0.85, 0.5, 0.9 * f), 1.0, true)
		"z_meteor":

			var fall: = clampf(age / maxf(0.1, arg2), 0.0, 1.0)

			_ground_glow(radius, col, (0.35 + 0.55 * fall) * f)
			_ground_glow(radius * (0.35 + 0.4 * fall), col.lerp(Color.WHITE, 0.5), (0.25 + 0.5 * fall * fall) * f)
			var from_p: = Vector2(120.0, - arg - 40.0)
			var rock: = from_p.lerp(Vector2(0, -8.0), fall * fall)
			var dir: = (Vector2.ZERO - from_p).normalized()
			var side: = dir.orthogonal()
			var rs: = 6.0 + 8.0 * fall
			UITheme.polyc(self, PackedVector2Array([rock + side * rs * 1.2, rock - side * rs * 1.2, rock - dir * rs * 9.0]), 
				PackedColorArray([Color(col, 0.6 * f), Color(col, 0.6 * f), Color(col, 0.0)]))
			draw_circle(rock, rs * 1.6, Color(col, 0.3 * f))
		"z_rime":

			var grown: = clampf(age / maxf(0.1, arg2), 0.0, 1.0)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.26))
			draw_circle(Vector2.ZERO, radius, Color(col, (0.08 + 0.12 * grown) * f))
			draw_arc(Vector2.ZERO, radius, 0.0, TAU, 44, Color(col, 0.75 * f), 2.0, true)
			draw_arc(Vector2.ZERO, radius * (1.0 - 0.92 * grown), 0.0, TAU, 32, Color(1, 1, 1, 0.7 * f), 1.5, true)
			for i in 9:
				var a: = i * TAU / 9.0 + 0.2
				var inner: = radius * (1.0 - 0.9 * grown * (0.6 + 0.4 * rng.randf()))
				draw_line(Vector2(cos(a), sin(a)) * radius, Vector2(cos(a + 0.12), sin(a + 0.12)) * inner, Color(col.lerp(Color.WHITE, 0.4), 0.45 * f), 1.2, true)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
			for i in 10:
				var a: = i * TAU / 10.0
				var b: = Vector2(cos(a) * radius, sin(a) * radius * 0.26)
				var h: = (5.0 + 13.0 * grown) * (0.6 + 0.4 * rng.randf())
				UITheme.poly(self, PackedVector2Array([b + Vector2(-2.5, 0), b + Vector2(2.5, 0), b + Vector2(rng.randf_range(-3.0, 3.0), - h)]), 
					Color(col.lerp(Color.WHITE, 0.35), 0.75 * f))
			for i in 6:
				var p: = Vector2(rng.randf_range( - radius, radius) * 0.8, rng.randf_range(-12.0, 4.0))
				var tw: = maxf(0.0, sin(age * 4.0 + i * 1.9)) * f
				draw_line(p - Vector2(3, 0), p + Vector2(3, 0), Color(1, 1, 1, 0.9 * tw), 1.0)
				draw_line(p - Vector2(0, 3), p + Vector2(0, 3), Color(1, 1, 1, 0.9 * tw), 1.0)
		"z_barbs":

			draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.26))
			draw_circle(Vector2.ZERO, radius, Color(col, 0.09 * f))
			draw_arc(Vector2.ZERO, radius, 0.0, TAU, 40, Color(col, 0.55 * f), 1.5, true)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
			for i in 5:
				var x0: = rng.randf_range( - radius, radius) * 0.8
				var vine: = PackedVector2Array()
				for j in 7:
					vine.append(Vector2(x0 + j * 7.0 - 21.0, - absf(sin(j * 1.1 + i)) * (6.0 + rng.randf() * 5.0)))
				draw_polyline(vine, Color(col.darkened(0.25), 0.8 * f), 2.0, true)
				draw_line(vine[3], vine[3] + Vector2(2.0, -6.0), Color(col.lerp(Color.WHITE, 0.4), 0.9 * f), 1.2, true)
			for i in 8:
				var ph: = fposmod(age * 2.4 + rng.randf(), 1.0)
				var land: = Vector2(rng.randf_range( - radius, radius) * 0.9, rng.randf_range(-4.0, 4.0))
				var p: = land + Vector2(40.0, -150.0) * (1.0 - ph)
				draw_line(p + Vector2(4.0, -15.0), p, Color(col, 0.9 * f), 2.0, true)
				draw_line(p + Vector2(1.0, -4.0), p, Color(1, 1, 1, 0.9 * f), 1.0, true)
		"a_spin":


			var hot: = clampf(arg2, 0.0, 1.0)
			var bcol: = col.lerp(Color(1.0, 0.62, 0.3), hot * 0.7)
			var w: = age * (15.0 + 9.0 * hot)
			draw_polyline(_ell(radius, 0.26, 44), Color(bcol, 0.34 * f), 2.0, true)
			draw_polyline(_ell(radius * 0.62, 0.26), Color(bcol, 0.2 * f), 1.5, true)
			for i in 12:
				var da: = w * 0.55 + i * TAU / 12.0
				var dr: = radius * (0.8 + 0.2 * rng.randf())
				draw_line(Vector2(cos(da) * dr, sin(da) * dr * 0.26), Vector2(cos(da + 0.22) * dr, sin(da + 0.22) * dr * 0.26), Color(bcol, 0.5 * f), 2.0, true)
			var blades: = [[0.3, 1.0, 0.0], [0.56, 0.84, TAU / 3.0], [0.8, 0.68, TAU * 2.0 / 3.0]]
			for b: Array in blades:
				var by: = - arg * float(b[0])
				var br: = radius * float(b[1])
				var head: = w + float(b[2])
				var segs: = 16
				for j in segs:
					var f0: = float(j) / segs
					var f1: = float(j + 1) / segs
					var a0: = head - 2.4 * (1.0 - f0)
					var a1: = head - 2.4 * (1.0 - f1)
					var front: = 1.0 if sin(a1) > -0.1 else 0.4
					var p0: = Vector2(cos(a0) * br, by + sin(a0) * br * 0.28)
					var p1: = Vector2(cos(a1) * br, by + sin(a1) * br * 0.28)
					draw_line(p0, p1, Color(bcol, 0.22 * f * f1 * front), 5.0 + 16.0 * f1, true)
					draw_line(p0, p1, Color(bcol, 0.8 * f * f1 * front), 1.5 + 5.0 * f1, true)
					if f1 > 0.55:
						draw_line(p0, p1, Color(1, 1, 1, 0.9 * f * f1 * front), 1.0 + 2.0 * f1, true)
				var hp: = Vector2(cos(head) * br, by + sin(head) * br * 0.28)
				var hf: = 1.0 if sin(head) > -0.1 else 0.45
				draw_circle(hp, 9.0, Color(bcol, 0.3 * f * hf))
				draw_circle(hp, 4.0, Color(1, 1, 1, 0.95 * f * hf))
			for i in 10:
				var ph: = fposmod(age * 2.0 + rng.randf(), 1.0)
				var sa: = rng.randf() * TAU + age * 3.0
				var sr: = radius * (0.35 + 0.8 * ph)
				var sp: = Vector2(cos(sa) * sr, - rng.randf() * arg * 0.9 - 14.0 * ph + sin(sa) * sr * 0.26)
				draw_line(sp, sp + Vector2(cos(sa), -0.3) * 7.0, Color(1.0, 0.95, 0.8, 0.85 * f * (1.0 - ph)), 1.5, true)
		"a_banner":

			var px: = - radius
			var top: = - arg - 30.0
			for k in 2:
				var ph: = fposmod(age * 0.8 + k * 0.5, 1.0)
				draw_set_transform(Vector2(px, 0.0), 0.0, Vector2(1.0, 0.26))
				var rr: = radius * (1.0 + 1.3 * ph)
				draw_texture_rect(obj_tex("zone_glow"), Rect2( - rr, - rr, rr * 2.0, rr * 2.0), false, Color(col.lerp(Color.WHITE, 0.3), 0.6 * f * (1.0 - ph)))
				draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		"a_aegis":

			var w2: = radius
			var h2: = arg + 16.0
			var pulse: = 0.8 + 0.2 * sin(age * 3.5)
			var shell: = PackedVector2Array()
			for j in 17:
				var a: = PI * j / 16.0
				shell.append(Vector2( - cos(a) * w2, - sin(a) * h2))
			UITheme.poly(self, shell, Color(col, 0.08 * f))
			draw_polyline(shell, Color(col, 0.75 * f * pulse), 2.5, true)
			for i in range(1, 4):
				var rib: = PackedVector2Array()
				var sx: = 1.0 - i * 0.26
				for j in 13:
					var a: = PI * j / 12.0
					rib.append(Vector2( - cos(a) * w2 * sx, - sin(a) * h2))
				draw_polyline(rib, Color(col, 0.3 * f), 1.0, true)
			for lat: float in [0.4, 0.75]:
				var hw: = w2 * sqrt(1.0 - lat * lat)
				draw_line(Vector2( - hw, - h2 * lat), Vector2(hw, - h2 * lat), Color(col, 0.3 * f), 1.0, true)
			var sweep: = fposmod(age * 0.7, 1.0)
			var sa2: = PI * sweep
			draw_circle(Vector2( - cos(sa2) * w2, - sin(sa2) * h2), 5.0, Color(1, 1, 1, 0.8 * f * sin(sweep * PI)))
		"a_stand":

			draw_polyline(_ell(radius, 0.28), Color(col, 0.6 * f), 2.5, true)
			draw_polyline(_ell(radius * 0.6, 0.28), Color(1.0, 0.85, 0.45, 0.5 * f), 1.5, true)
			var halo: = Vector2(0, - arg - 14.0)
			for k in 3:
				var a0: = age * 1.2 + k * TAU / 3.0
				draw_polyline(Transform2D(0.0, halo) * _arc_pts(18.0, a0, a0 + 1.5, 8, 0.32), Color(1.0, 0.85, 0.45, 0.95 * f), 2.5, true)
			for i in 12:
				var ph: = fposmod(age * 1.1 + rng.randf(), 1.0)
				var x: = rng.randf_range( - radius, radius) * 0.8 + sin(age * 3.0 + i) * 3.0
				var p: = Vector2(x, - ph * (arg + 10.0))
				draw_line(p, p + Vector2(0, 6.0), Color(col.lerp(Color(1, 0.9, 0.5), 0.3), 0.85 * f * (1.0 - ph)), 2.0, true)
		"a_wind":

			for k in 3:
				var a0: = age * (7.0 + k) + k * 2.1
				var y: = - arg * (0.12 + 0.2 * k)
				var pts: = Transform2D(0.0, Vector2(0, y)) * _arc_pts(radius * (1.0 - k * 0.14), a0, a0 + 2.2, 12, 0.26)
				draw_polyline(pts, Color(col, 0.22 * f), 5.0, true)
				draw_polyline(pts, Color(1, 1, 1, 0.7 * f), 1.2, true)
		"decoy":
			pass
		"a_ward":

			var c2: = Vector2(0, - arg * 0.5)
			for k in 2:
				var dir: = 1.0 if k == 0 else -1.0
				var tilt: = 0.34 if k == 0 else 0.5
				var rr: = radius * (1.0 if k == 0 else 0.8)
				draw_polyline(Transform2D(0.0, c2) * _ell(rr, tilt, 36), Color(col, 0.4 * f), 1.5, true)
				for i in 6:
					var a: = age * 1.8 * dir + i * TAU / 6.0
					var p: = c2 + Vector2(cos(a) * rr, sin(a) * rr * tilt)
					var back: = 0.4 if sin(a) < 0.0 else 1.0
					UITheme.poly(self, PackedVector2Array([p + Vector2(0, -4.5), p + Vector2(3.5, 0), p + Vector2(0, 4.5), p + Vector2(-3.5, 0)]), 
						Color(col.lerp(Color.WHITE, 0.4), 0.9 * f * back))
			draw_circle(c2, radius * 0.9, Color(col, 0.06 * f))
		"a_veil":

			for i in 9:
				var ph: = fposmod(age * 0.6 + rng.randf(), 1.0)
				var x: = rng.randf_range( - radius, radius) * 0.8 + sin(age * 1.7 + i * 1.3) * 6.0
				_puff(Vector2(x, - ph * (arg + 6.0)), 13.0 + rng.randf() * 9.0, Color(col, 0.5 * f * sin(ph * PI)))
		"a_riposte":

			var c3: = Vector2(0, - arg * 0.55)
			draw_polyline(Transform2D(0.0, c3) * _ell(radius, 0.3, 30), Color(col, 0.3 * f), 1.2, true)
			for k in 2:
				var a: = age * 9.0 + k * PI
				var p: = c3 + Vector2(cos(a) * radius, sin(a) * radius * 0.3)
				var u: = Vector2( - sin(a), cos(a) * 0.3).normalized()
				var back: = 0.45 if sin(a) < 0.0 else 1.0
				draw_line(p - u * 16.0, p + u * 8.0, Color(col, 0.3 * f * back), 5.0, true)
				UITheme.poly(self, PackedVector2Array([p + u * 10.0, p + u.orthogonal() * 2.0, p - u * 7.0, p - u.orthogonal() * 2.0]), Color(1, 1, 1, 0.95 * f * back))
		"a_reaper":

			draw_polyline(_ell(radius, 0.28), Color(col, 0.55 * f), 2.0, true)
			for i in 8:
				var ph: = fposmod(age * 0.8 + rng.randf(), 1.0)
				var x: = rng.randf_range( - radius, radius) * 0.9
				draw_circle(Vector2(x, - ph * (arg + 8.0)), 1.2 + rng.randf() * 1.4, Color(col.lerp(Color.WHITE, 0.2), 0.9 * f * (1.0 - ph)))
			var swing: = sin(age * 2.6)
			var pivot: = Vector2(0, - arg - 6.0)
			var a0: = - PI * 0.5 + swing * 0.9
			var blade: = Transform2D(0.0, pivot) * _arc_pts(24.0, a0 - 0.9, a0 + 0.2, 10)
			draw_polyline(blade, Color(col, 0.3 * f), 6.0, true)
			draw_polyline(blade, Color(1.0, 0.9, 0.9, 0.9 * f), 1.6, true)
		"a_bubble":

			var c4: = Vector2(0, - arg * 0.5)
			var bw: = radius
			var bh: = arg * 0.62
			var pts2: = PackedVector2Array()
			for j in 33:
				var a: = TAU * j / 32.0
				pts2.append(c4 + Vector2(cos(a) * bw, sin(a) * bh))
			draw_polyline(pts2, Color(col, 0.55 * f), 1.5, true)
			var ga: = age * 1.4
			draw_polyline(Transform2D(0.0, Vector2(bw, bh), 0.0, c4) * _arc_pts(1.0, ga, ga + 0.9, 8), Color(1, 1, 1, 0.8 * f), 2.0, true)
		"a_heat":

			var lvl: = clampf(arg2 / 6.0, 0.15, 1.0)
			draw_circle(Vector2(radius, - arg * 0.5), (10.0 + 14.0 * lvl) * (1.0 + 0.1 * sin(age * 9.0)), Color(col, 0.16 * f * lvl))
			for i in int(3 + 9 * lvl):
				var ph: = fposmod(age * 1.3 + rng.randf(), 1.0)
				var x: = radius + rng.randf_range(-8.0, 8.0)
				draw_circle(Vector2(x, - arg * 0.3 - ph * arg * 0.8), 1.0 + rng.randf() * 1.5, Color(col.lerp(Color(1, 1, 0.7), 0.4), 0.9 * f * (1.0 - ph)))
		"a_guard":

			var gx: = radius
			var gh: = arg * 0.7
			var top: = - arg * 0.18 - gh
			var hw: = 10.0
			var shield: = PackedVector2Array()
			shield.append(Vector2(gx - hw, top))
			shield.append(Vector2(gx + hw, top))
			for j in 9:
				var u: = float(j) / 8.0
				shield.append(Vector2(gx + hw * cos(u * PI * 0.5), top + gh * 0.45 + gh * 0.55 * sin(u * PI * 0.5)))
			for j in range(1, 9):
				var u: = 1.0 - float(j) / 8.0
				shield.append(Vector2(gx - hw * cos(u * PI * 0.5), top + gh * 0.45 + gh * 0.55 * sin(u * PI * 0.5)))
			var pulse: = 0.75 + 0.25 * sin(age * 6.0)
			UITheme.poly(self, shield, Color(col, 0.13 * f))
			var inner: = PackedVector2Array()
			for p0 in shield:
				inner.append(Vector2(gx, top + gh * 0.45) + (p0 - Vector2(gx, top + gh * 0.45)) * 0.72)
			UITheme.poly(self, inner, Color(col.lerp(Color.WHITE, 0.4), 0.1 * f))
			var edge: = shield.duplicate()
			edge.append(shield[0])
			draw_polyline(edge, Color(col, 0.35 * f), 4.0, true)
			draw_polyline(edge, Color(col.lerp(Color.WHITE, 0.5), 0.9 * f * pulse), 1.5, true)
			var sw: = fposmod(age * 0.8, 1.3)
			if sw < 1.0:
				var gy: = top + sw * gh
				var half: = hw * (1.0 if sw < 0.45 else cos((sw - 0.45) / 0.55 * PI * 0.5))
				draw_line(Vector2(gx - half, gy + 3.0), Vector2(gx + half, gy - 3.0), Color(1, 1, 1, 0.6 * f), 2.0, true)
			for i in 6:
				var ph: = fposmod(age * 2.2 + rng.randf(), 1.0)
				var p: = Vector2(gx + hw + ph * 12.0, top + rng.randf() * gh)
				draw_line(p, p + Vector2(3.0 + ph * 3.0, -1.0), Color(1.0, 0.95, 0.8, 0.8 * f * (1.0 - ph)), 1.2, true)
			draw_polyline(_ell(radius * 0.9, 0.26), Color(col, 0.3 * f), 1.5, true)
		"a_windup":

			var n: = int(arg2)
			var full: = n >= 5
			var head: = Vector2(0, - arg - 16.0)
			for i in 5:
				var p: = head + Vector2((i - 2) * 11.0, absf(i - 2.0) * 2.0)
				var on: = i < n
				var c: = Color(1.0, 0.55, 0.15) if on else Color(0.35, 0.3, 0.28)
				if full:
					c = Color(1.0, 0.85, 0.5).lerp(Color(1.0, 0.4, 0.1), 0.5 + 0.5 * sin(age * 12.0))
				draw_circle(p, 4.4, Color(0, 0, 0, 0.55 * f))
				draw_circle(p, 3.2, Color(c, (0.95 if on else 0.6) * f))
				if on:
					draw_circle(p, 7.0, Color(c, 0.2 * f))
			var tight: = 1.0 - 0.13 * n
			var rr: = radius * (0.7 + 0.6 * tight) + (sin(age * 14.0) * 2.0 if full else 0.0)
			draw_polyline(_ell(rr, 0.26), Color(col, (0.2 + 0.1 * n) * f), 1.5 + 0.4 * n, true)
			for i in n * 2:
				var ph: = fposmod(age * (0.9 + n * 0.25) + rng.randf(), 1.0)
				var a: = rng.randf() * TAU
				var p: = Vector2(cos(a) * rr * (1.0 - ph), sin(a) * rr * 0.26 * (1.0 - ph))
				draw_circle(p, 1.2, Color(1.0, 0.7, 0.35, 0.8 * f * ph))
			if full:
				draw_circle(Vector2(0, - arg * 0.5), radius * 0.9, Color(col, 0.07 * f * (0.6 + 0.4 * sin(age * 12.0))))
		"a_phase":

			for i in 14:
				var tw: = maxf(0.0, sin(age * 7.0 + i * 2.3))
				var p: = Vector2(rng.randf_range( - radius, radius) * 0.7, - rng.randf() * arg)
				draw_line(p - Vector2(3, 0), p + Vector2(3, 0), Color(col.lerp(Color.WHITE, 0.5), 0.9 * f * tw), 1.0)
				draw_line(p - Vector2(0, 3), p + Vector2(0, 3), Color(col.lerp(Color.WHITE, 0.5), 0.9 * f * tw), 1.0)
			draw_polyline(_ell(radius, 0.28), Color(col, 0.4 * f), 1.5, true)
		"ally_spirit", "ally_beast", "ally_bird", "ally_big", "ally_bigbeast":


			var n: int = clampi(int(arg2), 1, 6)
			for j in n:
				var ph: float = age * 2.0 + j * 1.7
				if kind == "ally_bird":
					var ba: = age * 2.1 + j * TAU / float(n)
					var bc: = Vector2(cos(ba) * radius, - arg - 26.0 - j * 4.0 + sin(ba) * radius * 0.25)
					var bf: = - signf(sin(ba)) if absf(sin(ba)) > 0.05 else 1.0
					var fl: = sin(age * 10.0 + j)
					UITheme.poly(self, PackedVector2Array([bc + Vector2(7.0 * bf, 0), bc + Vector2(0, -2.0), bc + Vector2(-7.0 * bf, 1.0), bc + Vector2(0, 2.0)]), Color(col.darkened(0.5), f))
					for sg: float in [-1.0, 1.0]:
						UITheme.poly(self, PackedVector2Array([bc + Vector2(3.0 * bf, 0), bc + Vector2(-3.0 * bf, 0), bc + Vector2(-1.5 * bf, sg * (3.0 + 8.0 * absf(fl)) - 4.0 * fl)]), 
							Color(col.darkened(0.35), 0.9 * f))
					draw_circle(bc + Vector2(7.0 * bf, -0.5), 1.0, Color(col.lightened(0.6), f))
					continue
				var big: bool = kind == "ally_big" or kind == "ally_bigbeast"
				var beast: bool = kind == "ally_beast" or kind == "ally_bigbeast"
				var sc: float = 1.7 if big else 1.0
				var bx: float = - radius - 20.0 * j
				var bob: float = sin(ph) * (2.0 if beast else 3.5)
				var base: = Vector2(bx, -2.0 + (0.0 if beast or big else -10.0 + bob))
				draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.3))
				draw_circle(Vector2(base.x, 0.0), 8.0 * sc, Color(0, 0, 0, 0.25 * f))
				draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
				var glow: = Color(col, 0.18 * f)
				var body: = Color(col.lerp(Color(0.85, 0.9, 1.0), 0.25), (0.78 if beast else 0.62) * f)
				if beast:

					draw_set_transform(base, 0.0, Vector2(sc, sc))
					var b2: = Vector2(0, -9.0 + bob)
					draw_circle(b2, 13.0, glow)
					UITheme.poly(self, PackedVector2Array([b2 + Vector2(-9, -3), b2 + Vector2(6, -5), b2 + Vector2(8, 2), b2 + Vector2(-8, 3)]), body)
					UITheme.poly(self, PackedVector2Array([b2 + Vector2(6, -6), b2 + Vector2(13, -5), b2 + Vector2(14, -2), b2 + Vector2(8, 0)]), body)
					UITheme.poly(self, PackedVector2Array([b2 + Vector2(7, -6), b2 + Vector2(8, -10), b2 + Vector2(10, -6)]), body)
					draw_line(b2 + Vector2(-9, -2), b2 + Vector2(-14, -6 + sin(ph * 2.0) * 2.0), body, 2.0, true)
					for lg in 4:
						var lx: float = [-7.0, -4.0, 3.0, 6.0][lg]
						var sw: float = sin(ph * 3.0 + lg * 1.6) * 2.5
						draw_line(b2 + Vector2(lx, 2), b2 + Vector2(lx + sw, 9.0 - bob), body, 1.6, true)
					draw_circle(b2 + Vector2(11, -4), 0.9, Color(1, 1, 0.8, f))
					draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
				else:

					var top: = base + Vector2(0, -26.0 * sc)
					draw_circle(top + Vector2(0, 12.0 * sc), 16.0 * sc, glow)
					var w: = 7.0 * sc
					var hem: = []
					for k2 in 5:
						hem.append(base + Vector2( - w + k2 * w * 0.5, -2.0 + sin(ph * 2.0 + k2) * 2.0))
					var poly: = PackedVector2Array([top + Vector2( - w * 0.75, 6.0 * sc), top + Vector2(0, -2.0 * sc), top + Vector2(w * 0.75, 6.0 * sc), base + Vector2(w, -6.0)])
					for k2 in range(4, -1, -1):
						poly.append(hem[k2])
					poly.append(base + Vector2( - w, -6.0))
					UITheme.poly(self, poly, body)
					draw_circle(top + Vector2(0, 6.0 * sc), 4.0 * sc, Color(0.05, 0.05, 0.08, 0.7 * f))
					draw_circle(top + Vector2(-1.5 * sc, 6.0 * sc), 1.0 * sc, Color(col.lightened(0.7), f))
					draw_circle(top + Vector2(1.5 * sc, 6.0 * sc), 1.0 * sc, Color(col.lightened(0.7), f))
		"hawk":

			var a: = age * 2.4
			var c5: = Vector2(cos(a) * radius, - arg - 30.0 + sin(a) * radius * 0.3)
			var facing: = - signf(sin(a)) if absf(sin(a)) > 0.05 else 1.0
			var flap: = sin(age * 9.0)
			UITheme.poly(self, PackedVector2Array([c5 + Vector2(10.0 * facing, 0), c5 + Vector2(0, -3.0), c5 + Vector2(-10.0 * facing, 1.0), c5 + Vector2(0, 3.0)]), Color(col, f))
			for s: float in [-1.0, 1.0]:
				UITheme.poly(self, PackedVector2Array([c5 + Vector2(4.0 * facing, 0), c5 + Vector2(-4.0 * facing, 0), c5 + Vector2(-2.0 * facing, s * (4.0 + 11.0 * absf(flap)) - 5.0 * flap)]), 
					Color(col.darkened(0.2), f))
			draw_circle(c5 + Vector2(10.0 * facing, -0.5), 1.5, Color(1.0, 0.85, 0.4, f))
		"prism":


			var pc: = Vector2(0, - arg * 0.55)
			var pcols: Array = [Color(1.0, 0.5, 0.2), Color(0.55, 0.85, 1.0), Color(1.0, 0.93, 0.45), Color(0.6, 0.95, 0.35)]
			for j in 4:
				var ga2: = age * 1.2 + j * TAU / 4.0
				draw_polyline(Transform2D(0.0, Vector2(0, -1)) * _arc_pts(radius * 1.1, ga2, ga2 + 0.7, 8, 0.28), Color(pcols[j], 0.7 * f), 2.5, true)
			for j in 4:
				var a: = age * 3.2 + j * TAU / 4.0
				var p: = pc + Vector2(cos(a) * radius, sin(a) * radius * 0.42)
				var back: = 0.45 if sin(a) < 0.0 else 1.0
				for t2 in 5:
					var at: = a - t2 * 0.12
					var tp: = pc + Vector2(cos(at) * radius, sin(at) * radius * 0.42)
					draw_circle(tp, 5.0 - t2 * 0.8, Color(pcols[j], 0.4 * f * back * (1.0 - t2 / 5.0)))
				draw_circle(p, 10.0, Color(pcols[j], 0.16 * f * back))
				draw_circle(p, 6.5, Color(pcols[j], 0.34 * f * back))
				draw_circle(p, 4.4, Color(pcols[j].lerp(Color.WHITE, 0.3), 0.98 * f * back))
				draw_circle(p + Vector2(-1.2, -1.2), 1.6, Color(1, 1, 1, 0.95 * f * back))
		"wisp":

			var wa: = age * 1.9
			var wc: = Vector2( - radius * 0.6 + cos(wa) * 10.0, - arg - 14.0 + sin(wa * 1.6) * 6.0)
			var fl: = 1.0 + 0.12 * sin(age * 13.0)
			draw_circle(wc, 15.0 * fl, Color(col, 0.16 * f))
			draw_circle(wc, 9.0 * fl, Color(col, 0.55 * f))
			UITheme.poly(self, PackedVector2Array([wc + Vector2(-6, 2), wc + Vector2(0, -14 * fl), wc + Vector2(6, 2), wc + Vector2(0, 7)]), Color(col.lerp(Color(1, 0.95, 0.6), 0.4), 0.9 * f))
			UITheme.poly(self, PackedVector2Array([wc + Vector2(-3, 2), wc + Vector2(0, -7 * fl), wc + Vector2(3, 2), wc + Vector2(0, 4)]), Color(1.0, 0.98, 0.8, 0.95 * f))
			draw_circle(wc + Vector2(-2, -1), 1.0, Color(0.2, 0.05, 0.0, f))
			draw_circle(wc + Vector2(2, -1), 1.0, Color(0.2, 0.05, 0.0, f))
			for i in 6:
				var ph: = fposmod(age * 1.5 + rng.randf(), 1.0)
				draw_circle(wc + Vector2(rng.randf_range(-6.0, 6.0), 6.0 + ph * 26.0), 1.2, Color(col.lerp(Color(1, 1, 0.7), 0.4), 0.9 * f * (1.0 - ph)))
		"cloud":

			var top2: = - arg - 34.0
			var lit: = 1.0 if int(age * 11.0) % 7 == 0 else 0.0
			for i in 8:
				var x: = rng.randf_range( - radius, radius) + sin(age * 0.9 + i) * 3.0
				var y: = top2 + rng.randf_range(-6.0, 7.0)
				var r: = 13.0 + rng.randf() * 9.0
				_puff(Vector2(x, y), r * 1.7, Color(0.12 + 0.6 * lit, 0.13 + 0.6 * lit, 0.22 + 0.65 * lit, (0.85 + 0.15 * lit) * f))
				_puff(Vector2(x, y + 4.0), r, Color(col.r * 0.6, col.g * 0.6, col.b * 0.75, 0.4 * f))
			for i in 5:
				var ph: = fposmod(age * 2.2 + rng.randf(), 1.0)
				var x: = rng.randf_range( - radius, radius)
				draw_line(Vector2(x, top2 + 10.0 + ph * 30.0), Vector2(x - 2.0, top2 + 17.0 + ph * 30.0), Color(col, 0.6 * f * (1.0 - ph)), 1.0, true)
