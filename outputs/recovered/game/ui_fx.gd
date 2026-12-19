class_name UiFx
extends RefCounted









const ACCENT: = {
	"inv": Color("e2b866"), "char": Color("e2b866"), "pouch": Color("e2b866"), "stash": Color("d08a48"), "skills": Color("6fa8e8"), "life": Color("86c860"), 
	"world": Color("b58cff"), "opt": Color("b8a888"), "abil": Color("f0a04a"), "loot": Color("f2c84b"), "paragon": Color("8fd0ff"), 
	"smith": Color("f0863a"), "potion": Color("e2554c"), "minion": Color("5fd3a8"), "npc": Color("e2b866"), "gem": Color("b07af0"), 
	"corrupt": Color("f0445c"), "profile": Color("e2b866"), "rank": Color("ffd24a"), "auction": Color("5ccf80"), "trade": Color("e9b85a"), "mail": Color("5ccf80"), "alchemist": Color("c8e04a"), "relic": Color("f2d27a"), "fuse": Color("35e6d4"), "cube": Color("b48cff"), 
	"dev": Color("9a8c78"), "log": Color("e8705c"), "offline": Color("9db8f0"), "guide": Color("e2b866"), "terms": Color("b8a888"), 
}


static var on: = true


static var _radial: GradientTexture2D



static var _dot: GradientTexture2D

static func dot() -> GradientTexture2D:
	if _dot == null:
		var g: = Gradient.new()
		g.offsets = PackedFloat32Array([0.0, 0.18, 0.42, 0.7, 1.0])
		g.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0.85), Color(1, 1, 1, 0.28), Color(1, 1, 1, 0.07), Color(1, 1, 1, 0)])
		_dot = GradientTexture2D.new()
		_dot.gradient = g
		_dot.fill = GradientTexture2D.FILL_RADIAL
		_dot.fill_from = Vector2(0.5, 0.5)
		_dot.fill_to = Vector2(1.0, 0.5)
		_dot.width = 64
		_dot.height = 64
	return _dot


static func radial() -> GradientTexture2D:
	if _radial == null:
		var g: = Gradient.new()
		g.offsets = PackedFloat32Array([0.0, 0.35, 0.7, 1.0])
		g.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0.5), Color(1, 1, 1, 0.13), Color(1, 1, 1, 0)])
		_radial = GradientTexture2D.new()
		_radial.gradient = g
		_radial.fill = GradientTexture2D.FILL_RADIAL
		_radial.fill_from = Vector2(0.5, 0.5)
		_radial.fill_to = Vector2(1.0, 0.5)
		_radial.width = 128
		_radial.height = 128
	return _radial





static func juice_button(b: BaseButton) -> void :
	if b.has_meta("juiced") or b.get_meta("no_juice", false):
		return
	b.set_meta("juiced", true)
	var to: = func(s: float, sec: float) -> void :
		if not on or not b.is_inside_tree():
			b.scale = Vector2.ONE
			return

		var amt: float = clampf(4.0 / maxf(1.0, maxf(b.size.x, b.size.y)), 0.0, 0.045)
		var want: = Vector2.ONE * (1.0 + (s - 1.0) * amt / 0.045)
		b.pivot_offset = b.size * 0.5
		if b.has_meta("juice_tw"):
			var old: Variant = b.get_meta("juice_tw")
			if old is Tween and (old as Tween).is_valid():
				(old as Tween).kill()
		var tw: = b.create_tween()
		tw.tween_property(b, "scale", want, sec).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		b.set_meta("juice_tw", tw)
	b.mouse_entered.connect( func() -> void :
		if not b.disabled:
			to.call(1.045, 0.09))
	b.mouse_exited.connect( func() -> void : to.call(1.0, 0.12))
	b.button_down.connect( func() -> void :
		if not b.disabled:
			to.call(0.955, 0.05))
	b.button_up.connect( func() -> void : to.call(1.045 if b.is_hovered() else 1.0, 0.1))



static func roll_number(l: Label, value: int, short_from: int = 10000000) -> void :
	var fmt: = func(v: int) -> String: return L.num(v) if v < short_from else L.short(v)
	var shown: int = int(l.get_meta("roll_to", value))
	if not l.has_meta("roll_to") or not on or not l.is_visible_in_tree() or absi(value - shown) == 0:
		if not l.has_meta("roll_to") or shown != value:
			l.text = fmt.call(value)
		l.set_meta("roll_to", value)
		l.set_meta("roll_now", value)
		return
	var from: int = int(l.get_meta("roll_now", shown))
	l.set_meta("roll_to", value)
	if l.has_meta("roll_tw"):
		var old: Variant = l.get_meta("roll_tw")
		if old is Tween and (old as Tween).is_valid():
			(old as Tween).kill()
	var tw: = l.create_tween()
	tw.tween_method( func(v: float) -> void :
		l.set_meta("roll_now", int(v))
		l.text = fmt.call(int(v)), float(from), float(value), 0.45).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	l.set_meta("roll_tw", tw)


static func glow_at(ci: CanvasItem, c: Vector2, r: float, col: Color) -> void :
	ci.draw_texture_rect(radial(), Rect2(c - Vector2(r, r), Vector2(r, r) * 2.0), false, col)


static func accent(id: String) -> Color:
	return ACCENT.get(id, UITheme.GOLD)



static func dark(col: Color, k: float = 0.11, alpha: float = 1.0) -> Color:
	return Color(0.035 + col.r * k, 0.028 + col.g * k, 0.026 + col.b * k, alpha)



static func box(col: Color, k: float = 0.09, border_a: float = 0.42, radius: int = 4) -> StyleBoxFlat:
	return UITheme.box(dark(col, k), Color(UITheme.BORDER.lerp(col, 0.55), border_a + 0.3), 1, radius)




static func tint_tree(root: Node, col: Color) -> void :
	for n: Node in root.find_children("*", "Panel", true, false) + root.find_children("*", "PanelContainer", true, false):
		var c: Control = n
		if c.has_meta("keep_box") or not c.has_theme_stylebox_override("panel"):
			continue
		var sb: StyleBox = c.get_theme_stylebox("panel")
		if not (sb is StyleBoxFlat):
			continue
		var flat: StyleBoxFlat = sb
		if not (flat.bg_color.is_equal_approx(UITheme.BG_SLOT) or flat.bg_color.is_equal_approx(UITheme.BG_PANEL) or flat.bg_color.is_equal_approx(UITheme.BG)):
			continue
		if not (flat.border_color.is_equal_approx(UITheme.BORDER) or flat.border_color.is_equal_approx(UITheme.BORDER_HI)):
			continue
		var hi: bool = flat.border_color.is_equal_approx(UITheme.BORDER_HI)
		var made: StyleBoxFlat = flat.duplicate()
		made.bg_color = dark(col, 0.075, flat.bg_color.a)
		made.border_color = UITheme.BORDER_HI.lerp(col, 0.45) if hi else UITheme.BORDER.lerp(col, 0.4)
		c.add_theme_stylebox_override("panel", made)





static func stage(panel: Control, col: Color, focus: Vector2 = Vector2(0.5, 0.4), glow: float = 0.5, motes: String = "", n: int = 8, alpha: float = 0.7) -> Backdrop:
	panel.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	panel.set_meta("keep_box", true)
	var back: = Backdrop.new(col)
	back.size = panel.size
	back.focus = focus
	back.glow = glow
	panel.add_child(back)
	panel.move_child(back, 0)
	var m: Motes = null
	if motes != "":
		m = Motes.new(motes, col.lightened(0.2), n, alpha)
		m.position = Vector2(3, 3)
		m.size = panel.size - Vector2(6, 6)
		m.seed_n = int(panel.size.x) % 53 + n
		panel.add_child(m)
		panel.move_child(m, 1)
	panel.resized.connect( func() -> void :
		back.size = panel.size
		if m != null:
			m.size = panel.size - Vector2(6, 6))
	return back











class Motes:
	extends Control
	var kind: = "mote"
	var col: = Color(1, 1, 1)
	var col2: = Color(0, 0, 0, 0)
	var count: = 14
	var strength: = 1.0
	var speed: = 1.0
	var origin: = Vector2(-1, -1)
	var wind: = 0.0
	var big: = 1.0
	var fps: = 30.0
	var seed_n: = 7
	var _p: Array = []
	var _rng: = RandomNumberGenerator.new()
	var _acc: = 0.0
	var _made: = Vector2.ZERO
	var _shown: = true

	func _init(k: String = "mote", c: Color = Color(1, 1, 1), n: int = 14, a: float = 1.0) -> void :
		kind = k
		col = c
		count = n
		strength = a
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		material = Art.additive()

	func restart() -> void :
		_made = Vector2.ZERO
		queue_redraw()

	func _fill() -> void :
		_rng.seed = seed_n * 7919 + kind.hash() % 1000
		_p = []
		for i in count:
			_p.append(_spawn(true))
		_made = size

	func _spawn(anywhere: bool) -> Array:
		var w: float = maxf(size.x, 1.0)
		var h: float = maxf(size.y, 1.0)
		var x: float = _rng.randf() * w
		var y: float = _rng.randf() * h
		var vx: = 0.0
		var vy: = 0.0
		var life: = 5.0
		var sz: = 1.5
		match kind:
			"ember":
				if not anywhere:
					y = h + _rng.randf() * 6.0
				vx = _rng.randf_range(-5.0, 5.0)
				vy = - _rng.randf_range(12.0, 30.0)
				life = _rng.randf_range(2.4, 4.8)
				sz = _rng.randf_range(1.0, 2.3)
			"spark":
				var o: Vector2 = origin if origin.x >= 0.0 else Vector2(w * 0.5, h * 0.6)
				x = o.x + _rng.randf_range(-3.0, 3.0)
				y = o.y
				var a: float = - PI * 0.5 + _rng.randf_range(-1.05, 1.05)
				var v: float = _rng.randf_range(36.0, 110.0)
				vx = cos(a) * v
				vy = sin(a) * v
				life = _rng.randf_range(0.45, 1.0)
				sz = _rng.randf_range(0.9, 1.6)
			"spore":
				vx = _rng.randf_range(3.0, 11.0)
				vy = _rng.randf_range(-4.0, 3.0)
				life = _rng.randf_range(5.0, 9.0)
				sz = _rng.randf_range(1.0, 2.2)
			"snow":
				if not anywhere:
					y = -4.0
				vx = _rng.randf_range(-9.0, 1.0)
				vy = _rng.randf_range(11.0, 26.0)
				life = 30.0
				sz = _rng.randf_range(0.9, 2.0)
			"ash":
				if not anywhere:
					y = -4.0
				vx = _rng.randf_range(-6.0, 4.0)
				vy = _rng.randf_range(6.0, 15.0)
				life = 40.0
				sz = _rng.randf_range(0.9, 1.9)
			"rain":
				if not anywhere:
					y = -10.0
					x = _rng.randf() * (w + 60.0)
				vx = -70.0
				vy = _rng.randf_range(260.0, 340.0)
				life = 5.0
				sz = _rng.randf_range(5.0, 9.0)
			"rune":
				if not anywhere:
					y = h + 4.0
				vx = _rng.randf_range(-2.0, 2.0)
				vy = - _rng.randf_range(5.0, 12.0)
				life = _rng.randf_range(4.0, 7.5)
				sz = _rng.randf_range(2.2, 3.8)
			"bubble":
				if not anywhere:
					y = h + 3.0
				vx = _rng.randf_range(-2.0, 2.0)
				vy = - _rng.randf_range(9.0, 22.0)
				life = _rng.randf_range(2.0, 4.2)
				sz = _rng.randf_range(1.4, 3.4)
			"firefly":
				vx = _rng.randf_range(-7.0, 7.0)
				vy = _rng.randf_range(-4.0, 4.0)
				life = _rng.randf_range(5.0, 10.0)
				sz = _rng.randf_range(1.1, 1.9)
			"leaf":
				if not anywhere:
					y = -5.0
				vx = _rng.randf_range(-16.0, -4.0)
				vy = _rng.randf_range(9.0, 18.0)
				life = 30.0
				sz = _rng.randf_range(1.6, 2.8)
			"dust":
				vx = _rng.randf_range(-3.0, 3.0)
				vy = _rng.randf_range(-2.0, 2.0)
				life = _rng.randf_range(5.0, 11.0)
				sz = _rng.randf_range(0.7, 1.4)
			_:
				vx = _rng.randf_range(-3.5, 3.5)
				vy = - _rng.randf_range(2.0, 8.0)
				life = _rng.randf_range(4.0, 8.5)
				sz = _rng.randf_range(1.0, 2.2)
		var age: float = _rng.randf() * life if anywhere else 0.0
		var z: float = _rng.randf()
		var zv: float = lerpf(0.55, 1.15, z)
		return [x, y, vx * zv, vy * zv, age, life, sz, _rng.randf() * TAU, z]

	func _process(delta: float) -> void :
		if not UiFx.on:
			if _shown:
				_shown = false
				queue_redraw()
			return
		if not is_visible_in_tree():
			return
		_shown = true
		_acc += delta
		var step: float = 1.0 / fps
		if _acc < step:
			return
		var dt: float = minf(_acc, 0.1) * speed
		_acc = 0.0
		if _made != size:
			_fill()
		var w: float = size.x
		var h: float = size.y
		for i in _p.size():
			var q: Array = _p[i]
			q[4] += dt
			q[7] += dt
			match kind:
				"spark":
					q[3] += 190.0 * dt
				"ember", "mote", "rune", "bubble":
					q[0] += sin(q[7] * 1.7) * 5.0 * dt
				"snow", "ash", "leaf":
					q[0] += sin(q[7] * 1.3) * (16.0 if kind == "leaf" else 7.0) * dt
				"firefly":
					q[2] += sin(q[7] * 0.9 + i) * 9.0 * dt
					q[3] += cos(q[7] * 1.1 + i * 2.0) * 7.0 * dt
					q[2] = clampf(q[2], -12.0, 12.0)
					q[3] = clampf(q[3], -7.0, 7.0)
			q[0] += (q[2] + wind) * dt
			q[1] += q[3] * dt
			var gone: bool = q[4] >= q[5] or q[1] < -12.0 or q[1] > h + 12.0
			if kind in ["snow", "ash", "leaf", "rain"]:
				gone = q[1] > h + 2.0
			if gone:
				_p[i] = _spawn(false)
			elif q[0] < -8.0:
				q[0] += w + 16.0
			elif q[0] > w + 8.0:
				q[0] -= w + 16.0
		queue_redraw()

	func _draw() -> void :
		if not UiFx.on:
			return
		if _made != size:
			_fill()
		for i in _p.size():
			var q: Array = _p[i]
			var u: float = clampf(q[4] / q[5], 0.0, 1.0)
			var a: float = minf(u / 0.15, 1.0) * minf((1.0 - u) / 0.3, 1.0) * strength
			var c: Color = col2 if (col2.a > 0.0 and i % 3 == 2) else col
			var p: = Vector2(q[0], q[1])
			var s: float = q[6] * big
			var z: float = q[8] if q.size() > 8 else 0.5
			s *= lerpf(0.6, 1.3, z)
			a *= lerpf(0.45, 1.0, z)
			var dt_: Texture2D = UiFx.dot()
			match kind:
				"ember":

					var hot: Color = Color(1.0, 0.95, 0.8).lerp(c.lightened(0.15), clampf(u * 1.6, 0.0, 1.0)).lerp(c.darkened(0.35), clampf(u * 1.2 - 0.4, 0.0, 1.0))
					var fl: float = 0.75 + 0.25 * sin(q[7] * 11.0 + i)
					var v: = Vector2(q[2] + wind, q[3])

					var dir: Vector2 = - v.normalized()
					var tl: float = s * 2.0 + v.length() * 0.05
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 5.0, Vector2(s, s) * 10.0), false, Color(c, a * 0.14 * fl))
					for k in 5:
						var f: float = float(k + 1) / 6.0
						var r: float = s * lerpf(1.0, 0.35, f)
						draw_texture_rect(dt_, Rect2(p + dir * tl * f - Vector2(r, r) * 1.2, Vector2(r, r) * 2.4), false, Color(hot, a * 0.3 * (1.0 - f) * fl))
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 1.1, Vector2(s, s) * 2.2), false, Color(hot, a * 0.9 * fl))
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 0.45, Vector2(s, s) * 0.9), false, Color(1.0, 0.97, 0.88, a * 0.7 * fl))
				"spark":
					var d: = Vector2(q[2], q[3]).normalized()
					draw_line(p, p - d * (3.0 + s * 3.0), Color(c.lightened(0.5), a), s, true)
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 2.5, Vector2(s, s) * 5.0), false, Color(c, a * 0.35))
				"firefly":
					var pulse: float = pow(0.5 + 0.5 * sin(q[7] * 2.3 + i * 1.7), 2.0)
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 7.0, Vector2(s, s) * 14.0), false, Color(c, a * 0.16 * (0.4 + pulse)))
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 1.6, Vector2(s, s) * 3.2), false, Color(c.lightened(0.5), a * (0.35 + 0.65 * pulse)))
				"snow":
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 1.4, Vector2(s, s) * 2.8), false, Color(c, a * 0.8))
				"ash":
					var r: float = q[7] * 1.3
					draw_set_transform(p, r, Vector2(1.0, 0.55))
					draw_texture_rect(dt_, Rect2( - Vector2(s, s) * 1.5, Vector2(s, s) * 3.0), false, Color(c, a * 0.5))
					draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
				"rain":
					var rl: Vector2 = Vector2(-0.26, 1.0) * s * 1.4
					draw_line(p, p + rl, Color(c, 0.18 * strength * lerpf(0.4, 1.0, z)), 1.0, true)
				"rune":
					var k: float = s * (0.85 + 0.15 * sin(q[7] * 2.0))
					draw_texture_rect(dt_, Rect2(p - Vector2(k, k) * 3.0, Vector2(k, k) * 6.0), false, Color(c, a * 0.18))
					draw_polyline(PackedVector2Array([p + Vector2(0, - k), p + Vector2(k, 0), p + Vector2(0, k), p + Vector2( - k, 0), p + Vector2(0, - k)]), Color(c, a * 0.75), 1.0, true)
				"bubble":
					draw_arc(p, s, 0.0, TAU, 14, Color(c.lightened(0.3), a * 0.7), 1.0, true)
					draw_texture_rect(dt_, Rect2(p + Vector2( - s * 0.7, - s * 0.8), Vector2(s, s) * 0.8), false, Color(1, 1, 1, a * 0.7))
				"leaf":
					var rot: float = q[7] * 2.2
					var ax: = Vector2(cos(rot), sin(rot)) * s
					draw_set_transform(p, rot, Vector2(1.0, 0.45))
					draw_circle(Vector2.ZERO, s * 1.2, Color(c, a * 0.7), true, -1.0, true)
					draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
				"dust":
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 1.5, Vector2(s, s) * 3.0), false, Color(c, a * (0.25 + 0.2 * sin(q[7] * 1.5))))
				_:
					var tw: float = 0.65 + 0.35 * sin(q[7] * 2.2 + i)
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 5.0, Vector2(s, s) * 10.0), false, Color(c, a * 0.1 * tw))
					draw_texture_rect(dt_, Rect2(p - Vector2(s, s) * 1.4, Vector2(s, s) * 2.8), false, Color(c.lightened(0.35), a * 0.75 * tw))

			if big >= 2.2 and z > 0.82 and kind in ["ember", "mote", "firefly", "spore", "snow", "dust"]:
				draw_texture_rect(UiFx.radial(), Rect2(p - Vector2(s, s) * 6.0, Vector2(s, s) * 12.0), false, Color(c, a * 0.06))






class Backdrop:
	extends Control
	var col: = UITheme.GOLD
	var focus: = Vector2(0.5, 0.5)
	var glow: = 0.5
	var glow_a: = 1.0
	var floor_y: = -1.0
	var border: = true
	var radius: = 5
	var fill: = 0.11
	var rise: = 0.3
	var lines: Array = []
	var _t: = 0.0
	var _acc: = 0.0

	func _init(c: Color = UITheme.GOLD) -> void :
		col = c
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		clip_contents = true

	func _process(delta: float) -> void :
		if glow <= 0.0 or not UiFx.on or not is_visible_in_tree():
			return
		_t += delta
		_acc += delta
		if _acc >= 0.066:
			_acc = 0.0
			queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_style_box(UITheme.box(UiFx.dark(col, fill), Color(0, 0, 0, 0), 0, radius), r)
		var top: = Color(col.r * 0.6, col.g * 0.6, col.b * 0.6, 0.0)
		var low: = Color(col.r * 0.6, col.g * 0.6, col.b * 0.6, rise)
		var y0: float = size.y * 0.25
		UITheme.polyc(self, PackedVector2Array([Vector2(1, y0), Vector2(size.x - 1, y0), Vector2(size.x - 1, size.y - 1), Vector2(1, size.y - 1)]), PackedColorArray([top, top, low, low]))
		if glow > 0.0:
			var c: = Vector2(size.x * focus.x, size.y * focus.y)
			var rr: float = minf(size.x, size.y) * glow
			var breath: float = 1.0 + 0.1 * sin(_t * 1.25)
			UiFx.glow_at(self, c, rr * 1.25 * (0.96 + 0.04 * breath), Color(col, 0.3 * glow_a * breath))
		if floor_y >= 0.0:
			draw_rect(Rect2(1, floor_y, size.x - 2, size.y - floor_y - 1), Color(0, 0, 0, 0.32))
			draw_line(Vector2(1, floor_y), Vector2(size.x - 1, floor_y), Color(col, 0.28), 1.0)
		for x: float in lines:
			draw_line(Vector2(x, 14), Vector2(x, size.y - 14), Color(col, 0.22), 1.0)
		if border:
			draw_style_box(_edge(), r)

	func _edge() -> StyleBoxFlat:
		var s: = UITheme.box(Color(0, 0, 0, 0), Color(col, 0.5), 1, radius)
		s.draw_center = false
		return s




class Sheen:
	extends Control
	var col: = UITheme.GOLD
	var line_y: = 38.0
	var period: = 5.2
	var _t: = 0.0
	var _acc: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _process(delta: float) -> void :
		if not UiFx.on or not is_visible_in_tree():
			return
		_t += delta
		_acc += delta
		if _acc >= 0.033:
			_acc = 0.0
			queue_redraw()

	func _draw() -> void :
		if not UiFx.on:
			return
		var mid: float = size.x * 0.5
		var c: = Vector2(mid, line_y + 0.25)
		var g: float = 0.5 + 0.5 * sin(_t * 1.6)
		draw_circle(c, 9.0 + 2.0 * g, Color(col, 0.1 + 0.08 * g), true, -1.0, true)
		UITheme.poly(self, PackedVector2Array([c + Vector2(0, -2.2), c + Vector2(2.8, 0), c + Vector2(0, 2.2), c + Vector2(-2.8, 0)]), Color(1, 1, 0.92, 0.35 + 0.45 * g))
		var u: float = fmod(_t, period) / 1.5
		if u <= 1.0:
			var x: float = lerpf(10.0, size.x - 10.0, u)
			var edge: float = minf(u, 1.0 - u) * 4.0
			var a: float = clampf(edge, 0.0, 1.0)
			var hot: = Color(col.lightened(0.6), 0.85 * a)
			var clear: = Color(col.lightened(0.6), 0.0)
			UITheme.polyc(self, PackedVector2Array([Vector2(x - 46.0, line_y - 1.0), Vector2(x, line_y - 1.0), Vector2(x, line_y + 1.5), Vector2(x - 46.0, line_y + 1.5)]), PackedColorArray([clear, hot, hot, clear]))
			UITheme.polyc(self, PackedVector2Array([Vector2(x, line_y - 1.0), Vector2(x + 14.0, line_y - 1.0), Vector2(x + 14.0, line_y + 1.5), Vector2(x, line_y + 1.5)]), PackedColorArray([hot, clear, clear, hot]))
			draw_circle(Vector2(x, line_y + 0.25), 5.0, Color(col.lightened(0.5), 0.16 * a), true, -1.0, true)



class Pulse:
	extends Control
	var col: = UITheme.GOLD
	var active: = true
	var radius: = 4
	var grow: = 3.0
	var rate: = 2.4
	var _t: = 0.0
	var _acc: = 0.0

	func _init(c: Color = UITheme.GOLD) -> void :
		col = c
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func set_active(v: bool) -> void :
		if v != active:
			active = v
			queue_redraw()

	func _process(delta: float) -> void :
		if not active or not UiFx.on or not is_visible_in_tree():
			return
		_t += delta
		_acc += delta
		if _acc >= 0.05:
			_acc = 0.0
			queue_redraw()

	func _draw() -> void :
		if not active:
			return
		var g: float = 0.5 + 0.5 * sin(_t * rate)
		for i in 3:
			var k: float = grow * (i + 1) / 3.0 * (0.6 + 0.4 * g)
			var s: = UITheme.box(Color(0, 0, 0, 0), Color(col, (0.3 - i * 0.08) * (0.45 + 0.55 * g)), 1, radius + int(k))
			s.draw_center = false
			draw_style_box(s, Rect2(Vector2( - k, - k), size + Vector2(k, k) * 2.0))




class Scenery:
	extends Control
	var zone: = ""
	var dim: = 0.3
	var drift: = 3.0
	var _t: = 0.0
	var _acc: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		clip_contents = true
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED

	func set_zone(id: String) -> void :
		if id != zone:
			zone = id
			queue_redraw()

	func _process(delta: float) -> void :
		if drift <= 0.0 or not UiFx.on or not is_visible_in_tree():
			return
		_t += delta
		_acc += delta
		if _acc >= 0.05:
			_acc = 0.0
			queue_redraw()

	func _draw() -> void :
		if not Art.ZONE_ART.has(zone):
			return
		var art: Dictionary = Art.ZONE_ART[zone]
		var th: Dictionary = Art.THEMES[art["theme"]]
		var tint: Color = art["tint"]

		var lum: float = maxf(0.3, (tint.r + tint.g + tint.b) / 3.0)
		var lift: float = clampf(0.78 / lum, 1.0, 1.7)
		var shade: = Color(tint.r * lift * (1.0 - dim), tint.g * lift * (1.0 - dim), tint.b * lift * (1.0 - dim))
		draw_rect(Rect2(Vector2.ZERO, size), Color(th["under"]).darkened(0.2))
		var ground: float = size.y - 14.0
		for ld: Dictionary in th["layers"]:
			var t: Texture2D = Art.tex("bg/" + str(ld["tex"]))
			var sc: float = float(ld.get("scale", 1.0))
			var hgt: float = t.get_height() * sc
			var y: float = ground + float(ld["bottom"]) * 0.5 - hgt
			if ld.has("once"):
				var w1: float = t.get_width() * sc
				draw_texture_rect(t, Rect2(size.x * float(ld["once"]) - w1 * 0.5, y, w1, hgt), false, shade)
			else:
				var off: float = fmod(_t * drift * float(ld["par"]) * 2.5 + 40.0, t.get_width() * sc)
				draw_texture_rect_region(t, Rect2(0, y, size.x, hgt), Rect2(off / sc, 0, size.x / sc, t.get_height()), shade)
		var g: Texture2D = Art.tex("bg/" + str(th["ground"]))
		draw_texture_rect_region(g, Rect2(0, ground - 8.0, size.x, 32), Rect2(fmod(_t * drift * 2.5, g.get_width()), 0, size.x, 32), shade)

		var bg: = UITheme.BG
		UITheme.polyc(self, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), Vector2(size.x, size.y * 0.3), Vector2(0, size.y * 0.3)]), 
			PackedColorArray([Color(bg, 0.85), Color(bg, 0.85), Color(bg, 0.0), Color(bg, 0.0)]))
		UITheme.polyc(self, PackedVector2Array([Vector2(0, size.y - 26.0), Vector2(size.x, size.y - 26.0), size, Vector2(0, size.y)]), 
			PackedColorArray([Color(bg, 0.0), Color(bg, 0.0), Color(bg, 0.9), Color(bg, 0.9)]))




class Halo:
	extends Control
	var cols: Array = [UITheme.GOLD]
	var col: = UITheme.GOLD
	var armed: = false
	var ring: = 0.44
	var squash: = 1.0
	var _t: = 0.0
	var _acc: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _process(delta: float) -> void :
		if not UiFx.on or not is_visible_in_tree():
			return
		_t += delta * (1.0 if armed else 0.4)
		_acc += delta
		if _acc >= 0.04:
			_acc = 0.0
			queue_redraw()

	func _draw() -> void :
		var c: = size * 0.5
		var r: float = size.x * ring if squash < 1.0 else minf(size.x, size.y) * ring
		var k: float = 1.0 if armed else 0.5
		UiFx.glow_at(self, c, minf(size.x, size.y) * 0.62, Color(col, 0.34 * k))
		draw_set_transform(c, 0.0, Vector2(1.0, squash))
		draw_arc(Vector2.ZERO, r, 0.0, TAU, 64, Color(col, 0.45 * k), 1.0, true)
		draw_arc(Vector2.ZERO, r + 7.0, _t * 0.3, _t * 0.3 + PI * 0.6, 24, Color(col.lightened(0.3), 0.5 * k), 1.5, true)
		draw_arc(Vector2.ZERO, r + 7.0, _t * 0.3 + PI, _t * 0.3 + PI * 1.6, 24, Color(col.lightened(0.3), 0.5 * k), 1.5, true)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		var n: int = cols.size()
		for i in n:
			var a: float = _t * 0.6 + i * TAU / float(n)
			var p: = c + Vector2(cos(a) * r, sin(a) * r * squash)
			var s: float = (5.0 + 1.2 * sin(_t * 2.0 + i)) * (1.0 if squash >= 1.0 else 0.8 + 0.25 * sin(a))
			var gc: Color = cols[i]
			draw_circle(p, s * 2.2, Color(gc, 0.16 * k), true, -1.0, true)
			UITheme.poly(self, PackedVector2Array([p + Vector2(0, - s - 1.5), p + Vector2(s * 0.8 + 1.5, 0), p + Vector2(0, s + 1.5), p + Vector2( - s * 0.8 - 1.5, 0)]), Color(0, 0, 0, 0.8))
			UITheme.poly(self, PackedVector2Array([p + Vector2(0, - s), p + Vector2(s * 0.8, 0), p + Vector2(0, s), p + Vector2( - s * 0.8, 0)]), Color(gc, 0.55 + 0.45 * k))
			UITheme.poly(self, PackedVector2Array([p + Vector2(0, - s), p + Vector2(s * 0.8, 0), p + Vector2(0, - s * 0.1)]), Color(gc.lightened(0.5), 0.5 + 0.4 * k))



const CLASS_COL: = {"knight": Color("e8a04a"), "ranger": Color("7fd06a"), "mage": Color("7aa8ff"), "assassin": Color("c070e8"), "monk": Color("f0a050"), "elementalist": Color("5fe0d0"), "doomcaller": Color("ff6a3a")}



const ZONE_AIR: = {
	"cemetery": ["firefly", Color("b8f08a"), 24, 1.0, Color("e8f0b0")], 
	"town": ["ember", Color("ff9a48"), 20, 0.9, Color("ffd080")], 
	"grotto": ["mote", Color("6fd8ff"), 28, 0.95, Color("a0fff0")], 
	"caves": ["spore", Color("d8a8ff"), 34, 0.95, Color("a8ffc0")], 
	"ashfields": ["ash", Color("e0d0c0"), 54, 0.9, Color("ff8a48")], 
	"stormspire": ["rain", Color("a8c8ff"), 90, 1.0, Color("a8c8ff")], 
	"sanctum": ["mote", Color("ffe08a"), 30, 1.0, Color("fff4c8")], 
	"frostreach": ["snow", Color("eaf6ff"), 76, 1.0, Color("c8e4ff")], 
	"keep": ["dust", Color("d8c8a0"), 38, 0.95, Color("ffb060")], 
	"void": ["rune", Color("b890ff"), 24, 0.9, Color("ff80d0")], 
	"uber": ["ember", Color("ff4d7a"), 30, 1.0, Color("b06aff")], 
}


static func zone_air(zone: String) -> Array:
	return ZONE_AIR.get(zone, ["mote", Color("e2b866"), 8, 0.6, Color("e2b866")])




class HeroScene:
	extends Control
	var feet: = Vector2.ZERO
	var col: = UITheme.GOLD
	var figure: Node2D
	var frame: = true
	var _zone: = ""
	var _scene: Scenery
	var _air: Motes
	var _t: = 0.0
	var _acc: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		clip_contents = true
		_scene = Scenery.new()
		add_child(_scene)
		_air = Motes.new()
		add_child(_air)
		var top: = Control.new()
		top.mouse_filter = Control.MOUSE_FILTER_IGNORE
		top.draw.connect( func() -> void :

			var c: = Vector2(feet.x, feet.y - 74.0)
			var g: float = 1.0 + 0.1 * sin(_t * 1.3)
			UiFx.glow_at(top, c, 104.0 * (0.97 + 0.03 * g), Color(col, 0.26 * g))
			top.draw_set_transform(Vector2(feet.x, feet.y - 1.0), 0.0, Vector2(1.0, 0.22))
			top.draw_circle(Vector2.ZERO, 54.0, Color(0, 0, 0, 0.55), true, -1.0, true)
			top.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
			if frame:
				var e: = UITheme.box(Color(0, 0, 0, 0), Color(UITheme.BORDER_HI.lerp(col, 0.3), 0.55), 1, 4)
				e.draw_center = false
				top.draw_style_box(e, Rect2(Vector2.ZERO, size)))
		add_child(top)
		top.name = "top"
		resized.connect(_fit)

	func _ready() -> void :
		_fit()

	func _fit() -> void :
		_scene.size = size
		_air.size = size
		(get_node("top") as Control).size = size
		get_node("top").queue_redraw()

	func set_zone(zone: String) -> void :
		if zone == _zone:
			return
		_zone = zone
		_scene.set_zone(zone)
		var air: Array = UiFx.zone_air(zone)
		_air.kind = str(air[0])
		_air.col = air[1]
		_air.col2 = air[4]
		_air.count = maxi(4, int(float(air[2]) * size.x / 520.0))
		_air.strength = float(air[3])
		_air.restart()

	func _process(delta: float) -> void :
		if not UiFx.on or not is_visible_in_tree():
			return
		_t += delta
		if figure != null and is_instance_valid(figure):
			var b: float = sin(_t * 2.1) * 0.008
			figure.scale = Vector2(1.0 - b * 0.5, 1.0 + b)
		_acc += delta
		if _acc >= 0.066:
			_acc = 0.0
			get_node("top").queue_redraw()
