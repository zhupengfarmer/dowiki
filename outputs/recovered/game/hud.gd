class_name Hud
extends Control


signal tab_requested(tab: String)
signal intent(data: Dictionary)
signal drag_started
signal hint_shown(id: String)
var clog: CombatLog


class Bar:
	extends Control
	var frac: = 1.0
	var fill: = UITheme.RED
	var back: = UITheme.BG_SLOT
	var text: = ""
	var font_size: = 13
	var smooth: = true
	var show_text: = true
	var sheen: = false
	var sheen_every: = 4.6
	var _shown: = 1.0
	var _trail: = 1.0
	var _first: = true
	var _gain: = 0.0
	var _t: = 0.0
	var _band: = -1.0
	var shield: = 0.0
	var shield_text: = ""
	var _sh_shown: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		set_process(false)

	func _ready() -> void :
		if sheen:
			set_process(true)

	func set_shield(f: float, t: String = "") -> void :
		f = clampf(f, 0.0, 1.0)
		if not is_equal_approx(f, shield) or t != shield_text:
			if shield <= 0.0 and f > 0.0 and not smooth:
				_sh_shown = f
			shield = f
			shield_text = t
			queue_redraw()
			set_process(true)

	func set_value(f: float, t: String = "") -> void :
		f = clampf(f, 0.0, 1.0)
		if _first or not smooth:
			_first = false
			_shown = f
			_trail = f
		if not is_equal_approx(f, frac) or t != text:
			if f > frac + 0.0005 and smooth and UiFx.on:
				_gain = 1.0
			frac = f
			text = t
			queue_redraw()
			if smooth:
				set_process(true)

	func _process(delta: float) -> void :
		var busy: = false
		if _sh_shown != shield:
			_sh_shown = lerpf(_sh_shown, shield, 1.0 - exp( - delta * 14.0))
			if absf(_sh_shown - shield) < 0.002:
				_sh_shown = shield
			busy = true
		if shield > 0.0:
			_t += delta
			busy = true
		if _shown != frac or _trail != _shown:
			_shown = lerpf(_shown, frac, 1.0 - exp( - delta * 16.0))
			if absf(_shown - frac) < 0.002:
				_shown = frac

			if _trail > _shown:
				_trail = maxf(_shown, _trail - delta * 0.55)
			else:
				_trail = _shown
			busy = true
		if _gain > 0.0:
			_gain = maxf(0.0, _gain - delta * 2.6)
			busy = true
		if sheen and UiFx.on:
			_t += delta
			var ph: float = fmod(_t, sheen_every)
			var now: float = ph / 0.9 if ph < 0.9 else -1.0
			if now >= 0.0 or _band >= 0.0:
				_band = now
				busy = true
		elif _band >= 0.0:
			_band = -1.0
			busy = true
		if busy:
			queue_redraw()
		elif not sheen:
			set_process(false)

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r, back)
		var inner: = size.x - 2
		if _trail > _shown:
			draw_rect(Rect2(1 + inner * _shown, 1, inner * (_trail - _shown), size.y - 2), Color(1.0, 0.92, 0.8, 0.7))
		if _shown > 0.0:
			var w: = maxf(1.0, inner * _shown)
			var top: = fill.lightened(0.2)
			var bot: = fill.darkened(0.38)
			UITheme.polyc(self, PackedVector2Array([Vector2(1, 1), Vector2(1 + w, 1), Vector2(1 + w, size.y - 1), Vector2(1, size.y - 1)]), PackedColorArray([top, top, bot, bot]))
			draw_rect(Rect2(1, 1, w, maxf(1.0, (size.y - 2) * 0.28)), Color(1, 1, 1, 0.14))
			if _shown < 1.0:
				draw_rect(Rect2(w, 1, 1, size.y - 2), fill.lightened(0.45))
			if _gain > 0.0:
				draw_rect(Rect2(1, 1, w, size.y - 2), Color(1, 1, 1, 0.3 * _gain))
			if _band >= 0.0:

				var bx: float = lerpf(-24.0, inner + 24.0, _band)
				var x0: float = clampf(bx - 16.0, 1.0, 1.0 + w)
				var x1: float = clampf(bx, 1.0, 1.0 + w)
				var x2: float = clampf(bx + 10.0, 1.0, 1.0 + w)
				var hot: = Color(1, 1, 1, 0.28)
				var none: = Color(1, 1, 1, 0.0)
				if x1 > x0:
					UITheme.polyc(self, PackedVector2Array([Vector2(x0, 1), Vector2(x1, 1), Vector2(x1, size.y - 1), Vector2(x0, size.y - 1)]), PackedColorArray([none, hot, hot, none]))
				if x2 > x1:
					UITheme.polyc(self, PackedVector2Array([Vector2(x1, 1), Vector2(x2, 1), Vector2(x2, size.y - 1), Vector2(x1, size.y - 1)]), PackedColorArray([hot, none, none, hot]))
		if _sh_shown > 0.003:
			_draw_shield(inner)
		draw_rect(r, Color(0, 0, 0, 0.85), false, 1.0)
		draw_rect(r.grow(-1.0), Color(UITheme.BORDER, 0.55), false, 1.0)
		if _sh_shown > 0.003:
			draw_rect(r.grow(-1.0), Color(SHIELD_COL, 0.35 + 0.15 * sin(_t * 3.0)), false, 1.0)
		if text != "" and show_text:
			var f: = UITheme.font_bold
			var extra: String = ("  +" + shield_text) if shield_text != "" else ""
			var ts: = f.get_string_size(text + extra, HORIZONTAL_ALIGNMENT_CENTER, -1, font_size)
			var pos: = Vector2((size.x - ts.x) * 0.5, (size.y + f.get_ascent(font_size) - f.get_descent(font_size)) * 0.5)
			UITheme.draw_fit_outline(self, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, 4, Color(0, 0, 0, 0.85))
			UITheme.draw_fit(self, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, UITheme.TEXT)
			if extra != "":
				var ep: = pos + Vector2(f.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x, 0)
				UITheme.draw_fit_outline(self, f, ep, extra, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, 4, Color(0, 0, 0, 0.85))
				UITheme.draw_fit(self, f, ep, extra, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, SHIELD_COL.lightened(0.25))

	const SHIELD_COL: = Color(0.62, 0.86, 1.0)



	func _draw_shield(inner: float) -> void :
		var h: float = size.y - 2.0
		var w: float = clampf(inner * _sh_shown, 2.0, inner)
		var x0: float = minf(1.0 + inner * _shown, 1.0 + inner - w)
		var col: = SHIELD_COL
		UITheme.polyc(self, PackedVector2Array([Vector2(x0, 1), Vector2(x0 + w, 1), Vector2(x0 + w, 1 + h), Vector2(x0, 1 + h)]), 
			PackedColorArray([Color(col.lightened(0.35), 0.92), Color(col.lightened(0.35), 0.92), Color(col.darkened(0.25), 0.88), Color(col.darkened(0.25), 0.88)]))

		var step: = 6.0
		var off: float = fmod(_t * 9.0, step)
		var x: float = x0 - h + off
		while x < x0 + w:

			var xa: float = maxf(x, x0)
			var xb: float = minf(x + h, x0 + w)
			if xb > xa:
				draw_line(Vector2(xa, 1 + h - (xa - x)), Vector2(xb, 1 + h - (xb - x)), Color(1, 1, 1, 0.22), 2.0)
			x += step
		draw_rect(Rect2(x0, 1, w, maxf(1.0, h * 0.3)), Color(1, 1, 1, 0.25))
		draw_rect(Rect2(x0, 1, 1, h), Color(1, 1, 1, 0.9))
		draw_rect(Rect2(x0 + w - 1, 1, 1, h), Color(1, 1, 1, 0.6))



class MoveHandle:
	extends Control
	signal grabbed
	var _hover: = false

	func _init() -> void :
		size = Vector2(28, 28)
		mouse_default_cursor_shape = Control.CURSOR_MOVE
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			grabbed.emit()
			accept_event()

	func _draw() -> void :
		var c: = size * 0.5
		var col: = UITheme.GOLD if _hover else UITheme.BORDER_HI
		draw_rect(Rect2(Vector2.ZERO, size), UITheme.BG_RAISED if _hover else UITheme.BG_SLOT)
		draw_rect(Rect2(Vector2.ZERO, size), col, false, 1.0)
		draw_arc(c, 5.0, 0.0, TAU, 20, col, 1.5, true)
		for dir: Vector2 in [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT]:
			var side: = Vector2(dir.y, dir.x)
			draw_line(c + dir * 2.0, c + dir * 10.0, col, 1.5, true)
			UITheme.poly(self, PackedVector2Array([c + dir * 12.5, c + dir * 8.5 + side * 3.5, c + dir * 8.5 - side * 3.5]), col)



class IconBtn:
	extends Control
	signal pressed
	var icon: Texture2D
	var active: = false
	var badge: = ""
	var badge_col: = UITheme.TEXT
	var mark: = false
	var locked: = false:
		set(v):
			if v != locked:
				locked = v
				mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN if v else Control.CURSOR_POINTING_HAND
				queue_redraw()
	var _hover: = false

	func _init(tex: Texture2D, width: float = 32.0) -> void :
		icon = tex
		size = Vector2(width, 40)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func set_state(is_active: bool, text: String = "", col: Color = UITheme.TEXT, has_mark: bool = false) -> void :
		if is_active != active or text != badge or col != badge_col or has_mark != mark:
			active = is_active
			badge = text
			badge_col = col
			mark = has_mark
			queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			pressed.emit()
			accept_event()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		var bg: = UITheme.BG_SLOT if active else UITheme.BG_RAISED
		if _hover:
			bg = bg.lightened(0.1)
		draw_rect(r, bg)
		draw_rect(r, UITheme.GOLD if active else (UITheme.BORDER_HI if _hover else UITheme.BORDER), false, 2.0 if active else 1.0)
		var m: = Color.WHITE if _hover or active else Color(0.86, 0.84, 0.8)
		if locked:
			m = Color(0.45, 0.43, 0.42, 0.75)

		var ts0: = icon.get_size()
		if _hover or active:

			UiFx.glow_at(self, Vector2(size.x * 0.5, 20.0), 22.0, Color(UITheme.GOLD, 0.3 if _hover else 0.18))
		draw_texture_rect(icon, Rect2(floorf((size.x - ts0.x) * 0.5), floorf(4.0 + (32.0 - ts0.y) * 0.5) - (1.0 if _hover else 0.0), ts0.x, ts0.y), false, m)
		if mark and not locked:
			UITheme.draw_alert(self, Vector2(size.x - 8.0, 8.0), badge, 7.0)
		elif badge != "":
			var f: = UITheme.font_bold
			var ts: = f.get_string_size(badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 12)
			var p: = Vector2(size.x - ts.x - 3, size.y - 4)
			UITheme.draw_fit_outline(self, f, p, badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, 4, Color.BLACK)
			UITheme.draw_fit(self, f, p, badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, badge_col)
		if locked:

			var c: = Vector2(size.x * 0.5, 24.0)
			draw_arc(c + Vector2(0, -4), 5.0, PI, TAU, 12, Color.BLACK, 4.5, true)
			draw_arc(c + Vector2(0, -4), 5.0, PI, TAU, 12, UITheme.GOLD, 2.2, true)
			draw_rect(Rect2(c.x - 8, c.y - 4, 16, 12), Color.BLACK)
			draw_rect(Rect2(c.x - 7, c.y - 3, 14, 10), UITheme.GOLD)
			draw_rect(Rect2(c.x - 1, c.y, 2, 4), Color.BLACK)




class MenuBtn:
	extends Control
	signal pressed
	var active: = false
	var mark: = false
	var _hover: = false

	func _init() -> void :
		size = Vector2(36, 28)
		custom_minimum_size = size
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func set_state(is_active: bool, _text: String = "", _col: Color = UITheme.TEXT, has_mark: bool = false) -> void :
		if is_active != active or has_mark != mark:
			active = is_active
			mark = has_mark
			queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			pressed.emit()
			accept_event()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_style_box(UITheme.box(UITheme.BG_RAISED.lightened(0.08 if _hover else 0.0) if not active else UITheme.BG_SLOT, 
			UITheme.GOLD if active or _hover else UITheme.BORDER_HI, 1, 4), r)
		var col: Color = UITheme.GOLD if active or _hover else UITheme.TEXT
		for k in 3:
			var y: = roundf(size.y * 0.5 - 6.0 + k * 6.0)
			draw_rect(Rect2(10, y - 1, size.x - 20, 2), col)
		if mark:
			UITheme.draw_alert(self, Vector2(size.x - 4, 4))






class XpBadge:
	extends Control
	var _t: = 0.0

	func _init() -> void :
		size = Vector2(40, 20)
		mouse_filter = Control.MOUSE_FILTER_STOP

	func _process(delta: float) -> void :
		if visible:
			_t += delta
			queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		var pulse: float = 0.5 + 0.5 * sin(_t * 2.6)
		var col: = Color("5fd35f")
		UiFx.glow_at(self, r.get_center(), 26.0, Color(col, 0.1 + 0.12 * pulse))
		draw_style_box(UITheme.box(Color(0.05, 0.13, 0.06, 0.95), Color(col, 0.75 + 0.25 * pulse), 1, 4), r)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(0, 14), L.t("xp2_badge"), HORIZONTAL_ALIGNMENT_CENTER, size.x, 11, col.lightened(0.35))


class StandBadge:
	extends Control
	signal pressed
	var _hover: = false
	var _t: = 0.0

	func _init() -> void :
		size = Vector2(16, 18)
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func _process(delta: float) -> void :
		if visible:
			_t += delta
			queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			pressed.emit()
			accept_event()

	func _draw() -> void :
		var w: float = size.x
		var h: float = size.y
		var pulse: float = 0.5 + 0.5 * sin(_t * 3.2)
		draw_circle(Vector2(w * 0.5, h * 0.48), 10.0, Color(1.0, 0.15, 0.12, 0.1 + 0.14 * pulse))
		var pts: = PackedVector2Array([Vector2(1, 2), Vector2(w * 0.5, 0), Vector2(w - 1, 2), Vector2(w - 1, h * 0.5), 
			Vector2(w * 0.5, h), Vector2(1, h * 0.5)])
		UITheme.poly(self, pts, Color(0.06, 0.02, 0.02))
		var inner: = PackedVector2Array()
		for v: Vector2 in pts:
			inner.append(Vector2(w * 0.5, h * 0.5) + (v - Vector2(w * 0.5, h * 0.5)) * 0.8)
		var col: = Color(0.92, 0.16, 0.14) if not _hover else Color(1.0, 0.3, 0.25)
		UITheme.poly(self, inner, col)
		draw_rect(Rect2(w * 0.5 - 1, 4, 2, 7), Color.WHITE)
		draw_rect(Rect2(w * 0.5 - 1, 12.5, 2, 2), Color.WHITE)


class MailBtn:
	extends Control
	signal pressed
	var count: = 0
	var _hover: = false

	func _init() -> void :
		size = Vector2(28, 26)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func set_count(n: int) -> void :
		visible = n > 0
		if n != count:
			count = n
			queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			pressed.emit()
			accept_event()

	func _draw() -> void :
		draw_texture_rect(Art.tex("icons/ui/hud_mail"), Rect2(0, 1, 24, 24), false, Color.WHITE if _hover else Color(0.9, 0.88, 0.84))
		var c: = Vector2(size.x - 7, 7)
		draw_circle(c, 7.0, Color.BLACK)
		draw_circle(c, 6.0, UITheme.BAD)
		var txt: = str(mini(count, 99))
		var tw: = UITheme.font_bold.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
		UITheme.draw_fit(self, UITheme.font_bold, c + Vector2( - tw * 0.5, 3.5), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color.WHITE)




static func draw_sweep(ci: CanvasItem, area: Vector2, frac: float, col: Color, edge: bool = true) -> void :
	frac = clampf(frac, 0.0, 1.0)
	if frac <= 0.0:
		return
	var c: = area * 0.5
	if frac >= 0.999:
		ci.draw_rect(Rect2(Vector2(1, 1), area - Vector2(2, 2)), col)
		return
	var hx: = c.x - 1.0
	var hy: = c.y - 1.0
	var from: float = 1.0 - frac
	var ray: = func(t: float) -> Vector2:
		var d: = Vector2(sin(t * TAU), - cos(t * TAU))
		var s: float = minf(hx / maxf(0.0001, absf(d.x)), hy / maxf(0.0001, absf(d.y)))
		return c + d * s
	var pts: = PackedVector2Array([c, ray.call(from)])
	for corner: Vector2 in [Vector2(hx, - hy), Vector2(hx, hy), Vector2( - hx, hy), Vector2( - hx, - hy)]:
		var t: float = fposmod(atan2(corner.x, - corner.y), TAU) / TAU
		if t > from + 0.0005:
			pts.append(c + corner)
	pts.append(Vector2(c.x, 1.0))
	if pts.size() >= 3:
		UITheme.poly(ci, pts, col)
	if edge:
		ci.draw_line(c, ray.call(from), Color(1.0, 0.95, 0.8, 0.55), 1.0, true)



static func draw_secs(ci: CanvasItem, area: Vector2, ms: int, font_size: int = 15) -> void :
	if ms <= 0:
		return
	var txt: String = str((ms + 999) / 1000) if ms >= 9950 else "%.1f" % (float(ms) / 1000.0)
	var f: = UITheme.font_bold
	var ts: = f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size)
	var p: = Vector2(floorf((area.x - ts.x) * 0.5), floorf((area.y + f.get_ascent(font_size) - f.get_descent(font_size)) * 0.5))
	UITheme.draw_fit_outline(ci, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, 5, Color(0, 0, 0, 0.9))
	UITheme.draw_fit(ci, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, Color(1.0, 0.96, 0.86))





class AbilitySlot:
	extends Control
	signal pressed
	var ability: = ""
	var cd_frac: = 0.0
	var cd_ms: = 0
	var usable: = true
	var basic: = false
	var glow: = false
	var locked_lvl: = 0
	var gcd_frac: = 0.0
	var swing: = 1.0
	var _hover: = false
	var _flash: = 0.0

	func _init() -> void :
		size = Vector2(Hud.ABIL_PX, Hud.ABIL_PX)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		set_process(false)
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func set_state(id: String, frac: float, can_use: bool, is_active: bool = false, ms: int = 0, gcd: float = 0.0, swing_frac: float = 1.0) -> void :
		frac = snappedf(clampf(frac, 0.0, 1.0), 0.01)
		gcd = snappedf(clampf(gcd, 0.0, 1.0), 0.05)
		swing_frac = snappedf(clampf(swing_frac, 0.0, 1.0), 0.05)
		ms = (maxi(0, ms) + 50) / 100 * 100
		if id == ability and id != "" and cd_frac > 0.0 and frac <= 0.0:

			_flash = 1.0
			set_process(true)
		if id != ability or frac != cd_frac or can_use != usable or is_active != glow or ms != cd_ms or gcd != gcd_frac or swing_frac != swing:
			ability = id
			cd_frac = frac
			cd_ms = ms
			usable = can_use
			glow = is_active
			gcd_frac = gcd
			swing = swing_frac
			queue_redraw()

	func _process(delta: float) -> void :
		_flash = maxf(0.0, _flash - delta * 2.6)
		queue_redraw()
		if _flash <= 0.0:
			set_process(false)

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			pressed.emit()
			accept_event()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r, UITheme.BG_SLOT)
		if ability != "":
			var tint: = Color.WHITE if usable else Color(0.4, 0.48, 0.78)
			if cd_frac > 0.0:
				tint = tint.darkened(0.3)
			draw_texture_rect(Art.tex("icons/k/" + str(Defs.ABILITIES[ability]["icon"])), Rect2(2, 2, size.x - 4, size.y - 4), false, tint)
			if cd_frac > 0.0:
				Hud.draw_sweep(self, size, cd_frac, Color(0, 0, 0, 0.7))
				Hud.draw_secs(self, size, cd_ms, 13)
			elif gcd_frac > 0.0 and not basic:
				Hud.draw_sweep(self, size, gcd_frac, Color(0, 0, 0, 0.38), false)
			if basic:

				draw_rect(Rect2(2, size.y - 5, size.x - 4, 3), Color(0, 0, 0, 0.75))
				draw_rect(Rect2(2, size.y - 5, (size.x - 4) * swing, 3), Color(1.0, 0.86, 0.5) if swing >= 1.0 else Color(0.85, 0.7, 0.45))
			elif not usable and cd_frac <= 0.0:

				draw_rect(Rect2(2, size.y - 5, size.x - 4, 3), Color(0.25, 0.5, 0.95))
			if _flash > 0.0:
				draw_rect(r.grow(-1.0), Color(1.0, 0.95, 0.7, _flash * 0.5))
		elif locked_lvl > 0:

			var t: = "Lv%d" % locked_lvl
			var tw: = UITheme.font_bold.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
			draw_rect(r.grow(-2.0), Color(0, 0, 0, 0.35))
			UITheme.draw_fit(self, UITheme.font_bold, Vector2((size.x - tw) * 0.5, size.y * 0.5 + 4), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("e58f86", 0.8))
		else:
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(size.x * 0.5 - 5, size.y * 0.5 + 7), "+", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(UITheme.TEXT_DIM, 0.5))
		if glow:
			draw_rect(r.grow(-1.0), UITheme.GREEN, false, 2.0)

		draw_rect(Rect2(2, 2, size.x - 4, 2), Color(0, 0, 0, 0.35))
		if _hover:
			UiMetal.frame(self, r, 2.0, UiMetal.GOLD_DARK, Color("e0b055"), Color("fff2c4"))
		elif basic:
			UiMetal.frame(self, r, 2.0, Color("10131f"), Color("3a4566"), Color("8a98c8"))
		else:
			UiMetal.frame(self, r, 2.0, Color("2a1d0c"), Color("8a6630"), Color("d9b46a"))
		if _flash > 0.0:
			draw_rect(r, Color(1.0, 0.95, 0.6, _flash), false, 2.0)




class StatusRow:
	extends Control
	const ICON: = 18.0
	const MAX_SHOWN: = 3
	var items: Array = []

	func _init() -> void :
		size = Vector2(MAX_SHOWN * (ICON + 3.0), ICON)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_filter = Control.MOUSE_FILTER_PASS

	func set_items(list: Array) -> void :
		if list != items:
			items = list
			queue_redraw()

	func _draw() -> void :
		for k in mini(items.size(), MAX_SHOWN):
			var it: Array = items[k]
			var es: Dictionary = DeskData.ESTATUS[str(it[0])]
			var col: Color = World.STATUS_COLORS.get(str(it[0]), Color.WHITE)
			var r: = Rect2(k * (ICON + 3.0), 0, ICON, ICON)
			draw_rect(r, Color(0, 0, 0, 0.8))
			if es.has("icon") and Art.has_tex("icons/k/" + str(es["icon"])):
				draw_texture_rect(Art.tex("icons/k/" + str(es["icon"])), r.grow(-1.0), false)
			else:
				draw_rect(r.grow(-3.0), col)

			var gone: float = 1.0 - clampf(float(it[1]), 0.0, 1.0)
			if gone > 0.0:
				draw_rect(Rect2(r.position.x + 1, r.position.y + 1, ICON - 2, (ICON - 2) * gone), Color(0, 0, 0, 0.55))
			draw_rect(r, col, false, 1.0)
			if int(it[2]) > 1:
				var txt: = str(int(it[2]))
				var f: = UITheme.font_bold
				var ts: = f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10)
				var p: = Vector2(r.end.x - ts.x - 1, r.end.y - 1)
				UITheme.draw_fit_outline(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, 3, Color.BLACK)
				UITheme.draw_fit(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color.WHITE)






class BuffRow:
	extends Control
	const ICON: = 20.0
	const GAP: = 3.0
	const MAX_SHOWN: = 8
	var max_shown: = MAX_SHOWN
	var items: Array = []
	var _t: = 0.0

	func _init() -> void :
		size = Vector2(max_shown * (ICON + GAP), ICON)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_filter = Control.MOUSE_FILTER_STOP
		visible = false

	static func shown(sid: String) -> bool:
		var b: Dictionary = Defs.BUFFS.get(sid, {})
		return not b.is_empty() and not b.get("res", false) and not sid.begins_with("att_")

	func set_items(list: Array) -> void :
		visible = not list.is_empty()
		size.x = mini(list.size(), max_shown + 1) * (ICON + GAP)
		if list != items:
			items = list
			queue_redraw()

	func _process(delta: float) -> void :
		if visible:
			_t += delta
			queue_redraw()

	func _slot_at(p: Vector2) -> int:
		var k: int = int(p.x / (ICON + GAP))
		return k if k >= 0 and k < mini(items.size(), max_shown) and p.y >= 0.0 and p.y <= ICON else -1

	func _get_tooltip(at: Vector2) -> String:
		var k: = _slot_at(at)
		if k < 0:
			return L.t("buff_more", [items.size() - max_shown]) if items.size() > max_shown else ""
		var it: Array = items[k]
		var sid: String = it[0]
		var head: String = L.status_name(sid)
		if int(it[3]) > 1:
			head += "  ×%d" % int(it[3])
		var left: int = int(it[1])
		if left > 0 and left < 3600000:
			head += "  ·  " + L.t("buff_left", [L.dec(maxi(1, (left + 99) / 100))])
		return head + "\n" + L.status_desc(sid, maxi(1, int(it[4])))

	func _draw() -> void :
		for k in mini(items.size(), max_shown):
			var it: Array = items[k]
			var sid: String = it[0]
			var b: Dictionary = Defs.BUFFS[sid]
			var r: = Rect2(k * (ICON + GAP), 0, ICON, ICON)
			var col: Color = Bar.SHIELD_COL if b.has("shield") else UITheme.GOLD
			draw_rect(r, Color(0, 0, 0, 0.82))
			if Art.has_tex("icons/k/" + str(b.get("icon", ""))):
				draw_texture_rect(Art.tex("icons/k/" + str(b["icon"])), r.grow(-1.0), false)

			var total: int = maxi(1, int(it[2]))
			var gone: float = 1.0 - clampf(float(int(it[1])) / float(total), 0.0, 1.0)
			if gone > 0.01 and int(it[1]) < 3600000:
				var c: Vector2 = r.get_center()
				var pts: = PackedVector2Array([c])
				var steps: = 24
				for i in steps + 1:
					var ang: float = - PI * 0.5 + TAU * gone * float(i) / float(steps)
					var p: Vector2 = c + Vector2(cos(ang), sin(ang)) * ICON
					pts.append(Vector2(clampf(p.x, r.position.x + 1, r.end.x - 1), clampf(p.y, r.position.y + 1, r.end.y - 1)))
				UITheme.poly(self, pts, Color(0, 0, 0, 0.55))
			var blink: bool = int(it[1]) < 2000 and int(it[1]) < 3600000
			var bc: Color = Color(col, 0.35 + 0.65 * absf(sin(_t * 7.0))) if blink else col
			draw_rect(r, bc, false, 1.0)
			draw_rect(r.grow(-1.0), Color(0, 0, 0, 0.5), false, 1.0)
			if int(it[3]) > 1:
				var txt: = str(int(it[3]))
				var f: = UITheme.font_bold
				var ts: = f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11)
				var p: = Vector2(r.end.x - ts.x - 1, r.end.y - 1)
				UITheme.draw_fit_outline(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, 3, Color.BLACK)
				UITheme.draw_fit(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color.WHITE)
		if items.size() > max_shown:
			var mr: = Rect2(max_shown * (ICON + GAP), 0, ICON, ICON)
			draw_rect(mr, Color(0, 0, 0, 0.7))
			draw_rect(mr, Color(UITheme.BORDER_HI, 0.8), false, 1.0)
			var mt: = "+%d" % (items.size() - max_shown)
			var f2: = UITheme.font_bold
			var ms: = f2.get_string_size(mt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11)
			UITheme.draw_fit(self, f2, Vector2(mr.position.x + (ICON - ms.x) * 0.5, mr.end.y - 5), mt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, UITheme.TEXT)




class ElixirChip:
	extends Control
	var id: = ""
	var frac: = 0.0
	var low: = false
	var clock: = ""
	var _t: = 0.0
	const ICON: = 18.0
	const TEXT_W: = 40.0

	func _init() -> void :
		size = Vector2(ICON + 4.0 + TEXT_W, ICON)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_filter = Control.MOUSE_FILTER_STOP
		visible = false

	func set_state(elixir: String, f: float, is_low: bool, left_text: String = "") -> void :
		visible = elixir != ""
		if elixir != id or absf(f - frac) > 0.01 or is_low != low or left_text != clock:
			id = elixir
			frac = f
			low = is_low
			clock = left_text
			queue_redraw()

	func _process(delta: float) -> void :
		if visible and low:
			_t += delta
			queue_redraw()

	func _draw() -> void :
		if not Defs.ELIXIRS.has(id):
			return
		var col: = Color(str(Defs.ELIXIRS[id]["col"]))
		var r: = Rect2(Vector2.ZERO, Vector2(ICON, ICON))
		draw_rect(r, Color(0, 0, 0, 0.8))
		draw_texture_rect(Art.tex("icons/elixir/" + id), r.grow(-1.0), false)
		var gone: float = 1.0 - clampf(frac, 0.0, 1.0)
		if gone > 0.0:
			draw_rect(Rect2(1, 1, ICON - 2, (ICON - 2) * gone), Color(0, 0, 0, 0.55))
		draw_rect(r, Color(col, 0.45 + 0.55 * absf(sin(_t * 4.0))) if low else col, false, 1.0)
		if clock != "":
			var at: = Vector2(ICON + 4.0, ICON * 0.5 + 5.0)
			var tc: Color = UITheme.BAD.lerp(Color.WHITE, 0.15) if low else Color(0.96, 0.93, 0.86)
			UITheme.draw_fit_outline(self, UITheme.font_bold, at, clock, HORIZONTAL_ALIGNMENT_LEFT, TEXT_W, 13, 3, Color(0, 0, 0, 0.85))
			UITheme.draw_fit(self, UITheme.font_bold, at, clock, HORIZONTAL_ALIGNMENT_LEFT, TEXT_W, 13, tc)



class CorePips:
	extends Control
	const PIP: = Vector2(9, 8)
	const GAP: = 2.0
	var have: = 0
	var of: = 5
	var col: = Color.WHITE
	var cols: Array = []
	var lit: Array = []
	var glow: = false
	var _t: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_PASS

	func _process(delta: float) -> void :
		if glow:
			_t += delta
			queue_redraw()


	func set_multi(on: Array, colors: Array, prismatic: bool) -> void :
		if on != lit or colors != cols or prismatic != glow:
			lit = on.duplicate()
			cols = colors.duplicate()
			glow = prismatic
			of = colors.size()
			have = 0
			size = Vector2(of * (PIP.x + GAP) - GAP, PIP.y)
			queue_redraw()

	func set_state(n: int, total: int, color: Color) -> void :
		if n != have or total != of or color != col:
			have = n
			of = total
			col = color
			size = Vector2(total * (PIP.x + GAP) - GAP, PIP.y)
			queue_redraw()

	func _draw() -> void :
		if not cols.is_empty():
			for k in of:
				var r2: = Rect2(k * (PIP.x + GAP), 0, PIP.x, PIP.y)
				var c2: Color = cols[k]
				var on2: bool = glow or bool(lit[k])
				draw_rect(r2, Color(0, 0, 0, 0.8))
				if on2:
					var pulse: float = 0.5 + 0.5 * sin(_t * 8.0 + k * 1.3) if glow else 0.0
					draw_rect(r2.grow(-1.0), c2.lerp(Color.WHITE, 0.35 * pulse))
					draw_rect(Rect2(r2.position + Vector2(1, 1), Vector2(PIP.x - 2, 2)), c2.lightened(0.45))
				draw_rect(r2, c2.darkened(0.2) if on2 else Color(c2, 0.35), false, 1.0)
			return
		for k in of:
			var r: = Rect2(k * (PIP.x + GAP), 0, PIP.x, PIP.y)
			draw_rect(r, Color(0, 0, 0, 0.8))
			if k < have:
				draw_rect(r.grow(-1.0), col)
				draw_rect(Rect2(r.position + Vector2(1, 1), Vector2(PIP.x - 2, 2)), col.lightened(0.45))
			draw_rect(r, col.darkened(0.2) if k < have else Color(col, 0.35), false, 1.0)




class HudIconBtn:
	extends Control
	signal pressed
	var tex: Texture2D
	var on: = false
	var _hover: = false
	var _down: = false

	func _init() -> void :
		size = Vector2(26, 22)
		custom_minimum_size = size
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			_down = false
			queue_redraw())

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT:
			if ev.pressed:
				_down = true
			elif _down:
				_down = false
				Sfx.play("click")
				pressed.emit()
			queue_redraw()
			accept_event()

	func _draw() -> void :
		var r: = Rect2(Vector2(0, 1 if _down else 0), size - Vector2(0, 1))
		var fill: = Color(UITheme.BG, 0.9).lightened(0.08 if _hover else 0.0)
		draw_rect(r, Color(0, 0, 0, 0.55))
		draw_rect(r.grow(-1.0), fill)
		var edge: Color = UITheme.GOLD if (_hover or on) else UITheme.BORDER_HI
		draw_rect(r.grow(-1.0), Color(edge, 0.95 if (_hover or on) else 0.7), false, 1.0)
		if on:
			draw_rect(Rect2(r.position + Vector2(4, r.size.y - 3), Vector2(r.size.x - 8, 1)), Color(UITheme.GOLD, 0.9))
		if tex != null:
			var px: = 18.0
			draw_texture_rect(tex, Rect2((r.get_center() - Vector2(px, px) * 0.5).round(), Vector2(px, px)), false, Color.WHITE if (_hover or on) else Color(0.86, 0.84, 0.8))



class LootBtn:
	extends Control



	signal pressed
	var count: = 0:
		set(v):
			if v > count and count >= 0:
				_pop = 1.0
			count = v
	var full: = false
	var tint: = Color(0, 0, 0, 0)
	var _hover: = false
	var _time: = 0.0
	var _pop: = 0.0
	var _light: Control
	var _front: Control
	var _sparks: Array = []
	static var _glow_tex: Texture2D

	func _init() -> void :
		size = Vector2(48, 48)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void : _hover = true)
		mouse_exited.connect( func() -> void : _hover = false)
		_light = Control.new()
		_light.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_light.show_behind_parent = true
		var mat: = CanvasItemMaterial.new()
		mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
		_light.material = mat
		_light.draw.connect(_draw_light)
		add_child(_light)

		_front = Control.new()
		_front.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var mat2: = CanvasItemMaterial.new()
		mat2.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
		_front.material = mat2
		_front.draw.connect(_draw_sparks)
		add_child(_front)

	static func glow_tex() -> Texture2D:
		if _glow_tex == null:
			var g: = Gradient.new()
			g.offsets = PackedFloat32Array([0.0, 0.18, 0.45, 0.75, 1.0])
			g.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0.62), Color(1, 1, 1, 0.22), Color(1, 1, 1, 0.06), Color(1, 1, 1, 0)])
			var t: = GradientTexture2D.new()
			t.gradient = g
			t.fill = GradientTexture2D.FILL_RADIAL
			t.fill_from = Vector2(0.5, 0.5)
			t.fill_to = Vector2(1.0, 0.5)
			t.width = 128
			t.height = 128
			_glow_tex = t
		return _glow_tex

	func _col() -> Color:
		if tint.a > 0.0:
			return tint
		return UITheme.BAD if full else Color("ffc861")

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		_time += delta
		_pop = maxf(0.0, _pop - delta * 1.6)
		var rare: bool = tint.a > 0.0

		var rate: float = 5.0 if rare else 2.2
		if false and randf() < rate * delta:
			_sparks.append({"x": randf_range(-19.0, 19.0), "y": randf_range(-8.0, 0.0), "v": randf_range(14.0, 26.0), "t": 0.0, "life": randf_range(0.9, 1.5), "s": randf_range(1.0, 2.2)})
		for sp: Dictionary in _sparks:
			sp["t"] = float(sp["t"]) + delta
			sp["y"] = float(sp["y"]) - float(sp["v"]) * delta
			sp["x"] = float(sp["x"]) + sin(_time * 3.0 + float(sp["v"])) * 6.0 * delta
		_sparks = _sparks.filter( func(sp: Dictionary) -> bool: return float(sp["t"]) < float(sp["life"]))
		queue_redraw()
		_light.queue_redraw()
		_front.queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			pressed.emit()
			accept_event()

	func _hop() -> float:

		var ph: float = fmod(_time, 3.2)
		var h: float = sin(clampf(ph / 0.35, 0.0, 1.0) * PI) * 4.0 if ph < 0.35 else 0.0
		return h + sin(_pop * PI) * 7.0 * _pop


	func _draw_light() -> void :
		if tint.a <= 0.0 and not full:
			return
		var c: = size * 0.5 + Vector2(0, 2)
		var col: = _col()
		var r1: float = 30.0 * (0.92 + 0.08 * sin(_time * 2.0))
		_light.draw_texture_rect(glow_tex(), Rect2(c - Vector2(r1, r1), Vector2(r1, r1) * 2.0), false, Color(col, 0.3))

	func _draw_sparks() -> void :
		pass

	func _draw() -> void :
		var c: = size * 0.5
		var hop: float = sin(_pop * PI) * 2.0 * _pop
		var col: = _col()
		var rare: bool = tint.a > 0.0

		var pc: = c + Vector2(0, 1)
		var shw: float = 16.0 - hop * 0.8
		draw_set_transform(pc + Vector2(0, 15), 0.0, Vector2(1.0, 0.28))
		draw_texture_rect(glow_tex(), Rect2(Vector2( - shw, - shw), Vector2(shw, shw) * 2.0), false, Color(0, 0, 0, 0.7))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

		var pulse: float = sin(_pop * PI) * _pop
		if pulse > 0.01:
			var gr: float = 26.0 + 6.0 * pulse
			draw_texture_rect(glow_tex(), Rect2(pc - Vector2(gr, gr), Vector2(gr, gr) * 2.0), false, Color(_col(), 0.35 * pulse))
		var sz: float = (42.0 if _hover else 40.0) * (1.0 + 0.1 * pulse)
		var rect: = Rect2(pc - Vector2(sz * 0.5, sz * 0.5 + 1.0 + hop), Vector2(sz, sz))
		draw_texture_rect(Art.tex("icons/ui/loot_chest"), rect, false, Color(1.15, 1.12, 1.05) if _hover else Color.WHITE)

		var txt: = str(count)
		var f: = UITheme.font_bold
		var ts: = f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11)
		var bw: float = maxf(17.0, ts.x + 9.0)
		var br: = Rect2(Vector2(size.x - bw + 3.0, size.y - 15.0), Vector2(bw, 15.0))
		draw_style_box(UITheme.box(Color("8f1d1d") if full else Color("1b1408"), UiMetal.GOLD_MID if not full else Color("ff9a8a"), 1, 7), br)
		UITheme.draw_fit_outline(self, f, Vector2(br.position.x + (bw - ts.x) * 0.5, br.end.y - 3.5), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, 2, Color(0, 0, 0, 0.8))
		UITheme.draw_fit(self, f, Vector2(br.position.x + (bw - ts.x) * 0.5, br.end.y - 3.5), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color.WHITE if full else UiMetal.GOLD_LIGHT)





class PotionBtn:
	extends Control
	signal pressed
	var tier: = 0
	var charges: = 0
	var cd_frac: = 0.0
	var cd_ms: = 0
	var healing: = false
	var _hover: = false
	var _flash: = 0.0

	func _init() -> void :
		size = Vector2(36, Hud.ABIL_PX)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		set_process(false)
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func set_state(t: int, n: int, frac: float, hot: bool, ms: int = 0) -> void :
		frac = snappedf(clampf(frac, 0.0, 1.0), 0.01)
		ms = (maxi(0, ms) + 50) / 100 * 100
		if cd_frac > 0.0 and frac <= 0.0 and n > 0:
			_flash = 1.0
			set_process(true)
		if t != tier or n != charges or frac != cd_frac or hot != healing or ms != cd_ms:
			tier = t
			charges = n
			cd_frac = frac
			cd_ms = ms
			healing = hot
			queue_redraw()

	func _process(delta: float) -> void :
		_flash = maxf(0.0, _flash - delta * 2.6)
		queue_redraw()
		if _flash <= 0.0:
			set_process(false)

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			pressed.emit()
			accept_event()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r, UITheme.BG_SLOT if not _hover else UITheme.BG_RAISED)
		var icon: = Art.tex("icons/ui/potion_%d" % (tier + 1))
		var tint: = Color.WHITE if charges > 0 else Color(0.4, 0.4, 0.45)
		if cd_frac > 0.0:
			tint = tint.darkened(0.3)
		draw_texture_rect(icon, Rect2(3, 2, size.y - 4, size.y - 4), false, tint)
		if cd_frac > 0.0:
			Hud.draw_sweep(self, size, cd_frac, Color(0, 0, 0, 0.66))
			Hud.draw_secs(self, Vector2(size.x - 8.0, size.y - 4.0), cd_ms, 12)
		if _flash > 0.0:
			draw_rect(r.grow(-1.0), Color(0.7, 1.0, 0.75, _flash * 0.5))
		if healing:
			draw_rect(r.grow(-1.0), UITheme.GREEN, false, 2.0)
		if _hover:
			UiMetal.frame(self, r, 2.0, UiMetal.GOLD_DARK, Color("e0b055"), Color("fff2c4"))
		else:
			UiMetal.frame(self, r, 2.0, Color("2a1d0c"), Color("8a6630"), Color("d9b46a"))
		var txt: = str(charges)
		var f: = UITheme.font_bold
		var ts: = f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12)
		var p: = Vector2(size.x - ts.x - 3, size.y - 3)
		UITheme.draw_fit_outline(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, 5, Color.BLACK)
		UITheme.draw_fit(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.BAD if charges == 0 else UITheme.TEXT)



class Pills:
	extends Control
	var items: Array = []

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func set_items(list: Array) -> void :
		if list != items:
			items = list
			queue_redraw()

	static func pill_w(text: String) -> float:
		return UITheme.font_bold.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 16.0

	func width() -> float:
		var w: = 0.0
		for it: Array in items:
			w += pill_w(str(it[0])) + 6.0
		return maxf(0.0, w - 6.0)

	func _draw() -> void :
		var x: = 0.0
		for it: Array in items:
			var w: = pill_w(str(it[0]))
			var c: Color = it[1]
			draw_style_box(UITheme.box(Color(c, 0.16), Color(c, 0.75), 1, 9), Rect2(x, 0, w, 20))
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(x + 8.0, 14.5), str(it[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, c.lerp(Color.WHITE, 0.35))
			x += w + 6.0




class ClearStats:
	extends Control
	const TILE_H: = 38.0
	const ICON: = 26.0
	const GAP: = 20.0
	var items: Array = []

	func _init() -> void :
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func set_items(list: Array) -> void :
		if list != items:
			items = list
			queue_redraw()

	static func tile_w(it: Dictionary) -> float:
		var vw: = UITheme.font_bold.get_string_size(str(it["v"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
		var cw: = UITheme.font_body.get_string_size(str(it["c"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		return ICON + 7.0 + maxf(vw, cw)


	func width(gap: float = GAP) -> float:
		var w: = 0.0
		for it: Dictionary in items:
			w += tile_w(it) + gap * 2.0 + 1.0
		return maxf(0.0, w - gap * 2.0 - 1.0)


	func gap() -> float:
		var g: = GAP
		while g > 4.0 and width(g) > size.x:
			g -= 1.0
		return g

	func _glyph(k: String, at: Vector2, col: Color) -> void :
		var c: = at + Vector2(ICON, ICON) * 0.5
		match k:
			"time":

				draw_circle(c, 11.0, Color(0, 0, 0, 0.5), true, -1.0, true)
				draw_arc(c, 11.0, 0.0, TAU, 28, col, 2.0, true)
				draw_line(c, c + Vector2(0, -6.5), col, 2.0, true)
				draw_line(c, c + Vector2(4.5, 2.5), col, 2.0, true)
			"xp":

				var pts: = PackedVector2Array()
				for i in 8:
					var a: = - PI * 0.5 + i * PI / 4.0
					pts.append(c + Vector2(cos(a), sin(a)) * (12.0 if i % 2 == 0 else 4.6))
				UITheme.poly(self, pts, col)
				draw_circle(c, 2.2, Color(1, 1, 1, 0.8), true, -1.0, true)

	func _draw() -> void :
		var g: = gap()
		var x: = roundf((size.x - width(g)) * 0.5)
		for i in items.size():
			var it: Dictionary = items[i]
			var w: = tile_w(it)
			var iy: = (TILE_H - ICON) * 0.5
			if str(it.get("tex", "")) != "":
				draw_texture_rect(Art.tex(str(it["tex"])), Rect2(x, iy, ICON, ICON), false)
			else:
				_glyph(str(it["k"]), Vector2(x, iy), it["col"])
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(x + ICON + 7.0, 16.0), str(it["v"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 17, it["col"])
			UITheme.draw_fit(self, UITheme.font_body, Vector2(x + ICON + 7.0, 31.0), str(it["c"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, it.get("ccol", UITheme.TEXT_DIM))
			x += w + g
			if i < items.size() - 1:
				draw_line(Vector2(x, 5), Vector2(x, TILE_H - 5), Color(UITheme.BORDER_HI, 0.35), 1.0)
			x += g + 1.0


const SIDE_W: = 286.0

const DOCK_H: = 52
const WORLD_H: = 232.0
const DOCK_ITEMS: Array = ["inv", "skills", "life", "paragon", "abil", "npc", "minion", "stash", "world", "trade", "shop", "|", "log", "loot", "rank", "bestiary", "opt"]
const BAR_W: = 400.0
const BAR_H: = 30.0
const BAR_BOTTOM: = 2.0
const BAR_ZONE_W: = 180.0

const LEFT_W: = 196.0
const LEFT_H: = 184.0
const ABIL_PX: = 30.0
const RIGHT_H: = 136.0

const KEY_POS: = Vector2(14 + 15, 232 - 18)

const CLEAR_W_MIN: = 470.0
const CLEAR_W_MAX: = 600.0
const CLEAR_H: = 126.0



const TAB_ORDER: Array[String] = ["inv", "stash", "npc", "auction", "abil", "skills", "minion", "world", "profile", "opt"]
const TAB_ICON: = {"npc": "smith"}



class AdviceBtn:
	extends Control
	signal pressed
	var mark: = "!"
	var _hover: = false
	var _t: = 0.0

	func _init() -> void :
		size = Vector2(26, 22)
		custom_minimum_size = size
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		_t += delta
		queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and not ev.pressed:
			Sfx.play("click")
			pressed.emit()
			accept_event()

	func _draw() -> void :
		var col: Color = UITheme.GOLD if mark == "!" else Color("8fc3ff")
		var c: = Vector2(13, 11)

		var p: float = 0.5 + 0.5 * sin(_t * 3.2) if UiFx.on else 0.6
		draw_circle(c, 10.5 + 1.5 * p, Color(col, 0.1 + 0.12 * p))
		draw_circle(c, 9.0, Color(0, 0, 0, 0.6))
		draw_circle(c, 8.0, Color(UITheme.BG, 0.95).lightened(0.1 if _hover else 0.0))
		draw_arc(c, 8.0, 0.0, TAU, 28, Color(col, 1.0 if _hover else 0.85), 1.4, true)
		var f: Font = UITheme.font_title
		var w: float = f.get_string_size(mark, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
		UITheme.draw_fit(self, f, Vector2(roundf(c.x - w * 0.5), c.y + 5.5), mark, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, col.lightened(0.15 if _hover else 0.0))



class AdviceBubble:
	extends Control
	signal pressed
	const W: = 330.0
	var _title: Label
	var _text: Label
	var _go: Label
	var _tween: Tween

	func _init() -> void :
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		visible = false
		_title = UITheme.label("", 13, UITheme.GOLD, true)
		_title.position = Vector2(12, 7)
		_title.size = Vector2(W - 24, 18)
		_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(_title)
		_text = UITheme.label("", 13, UITheme.TEXT)
		_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		_text.position = Vector2(12, 26)
		_text.size = Vector2(W - 24, 18)
		_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(_text)
		_go = UITheme.label("", 11, UITheme.TEXT_DIM)
		_go.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		_go.size = Vector2(W - 24, 16)
		_go.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(_go)


	func show_advice(title: String, text: String, go: String, bottom_left: Vector2, accent: Color) -> void :
		_title.text = title
		_title.add_theme_color_override("font_color", accent)
		_text.text = text
		_go.text = go
		_go.visible = go != ""
		_text.size = Vector2(W - 24, 18)
		var th: float = maxf(18.0, _text.get_minimum_size().y)
		_text.size.y = th
		_go.position = Vector2(12, 26 + th + 2)
		size = Vector2(W, 26 + th + (20.0 if go != "" else 6.0) + 8.0)
		position = (bottom_left - Vector2(0, size.y + 8)).round()
		set_meta("accent", accent)
		visible = true
		modulate.a = 0.0
		if _tween != null:
			_tween.kill()
		_tween = create_tween()
		_tween.tween_property(self, "modulate:a", 1.0, 0.15)
		_tween.tween_interval(9.0)
		_tween.tween_property(self, "modulate:a", 0.0, 0.5)
		_tween.tween_callback( func() -> void : visible = false)
		queue_redraw()

	func close() -> void :
		if _tween != null:
			_tween.kill()
		visible = false

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and not ev.pressed:
			pressed.emit()
			accept_event()

	func _draw() -> void :
		var accent: Color = get_meta("accent", UITheme.GOLD)
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r.grow(1.0), Color(0, 0, 0, 0.55))
		draw_rect(r, Color(UITheme.BG, 0.97))
		draw_rect(Rect2(0, 0, 3, size.y), Color(accent, 0.9))
		draw_rect(r, Color(UITheme.BORDER_HI, 0.9), false, 1.0)

		var tip: = PackedVector2Array([Vector2(10, size.y - 0.5), Vector2(22, size.y - 0.5), Vector2(14, size.y + 7)])
		UITheme.poly(self, tip, Color(UITheme.BG, 0.97))
		draw_polyline(PackedVector2Array([Vector2(10, size.y), Vector2(14, size.y + 7), Vector2(22, size.y)]), Color(UITheme.BORDER_HI, 0.9), 1.0)


var sim: Sim
const TOAST_MIN_MS: = 1400
var _toast_q: Array = []
var _inf: Label
var _dead_log: Button



var hints_seen: = {}
var queue_toasts: = true
var hints_on: = true
const HINT_COL: = Color("a9d4ff")
const HINT_MS: = 5200
var _toast_hold: = 0
var dev_ok: = true
var _left: Panel
var _right: Panel
var _cls: Label
var _lvl: Label
var _hp: Bar
var _xp: Bar
var _xp_tip: = ""
const XP_PURPLE: = Color("b06cff")
const XP_PARAGON: = Color("d08cff")
var _mana: Bar
var _core: CorePips
var _core2: CorePips
var _orbs: HeroPanel
var _ab_slots: Array = []
var _potion: PotionBtn
var _keys: Label
var _icon_btns: = {}
var _corner: Control

signal advice_seen_changed

signal notice_open(tab: String)
var _notices: NoticeList
var advice_seen: = {}
var _adv_btn: AdviceBtn
var _adv_bubble: AdviceBubble
var _adv_cur: = {}
var _adv_open: = {}
var _adv_at: = 0
var _key_icon: TextureRect
var _status: StatusRow
var _buffs: BuffRow
var _buff_full: = {}
var _buff_last: = {}
var _elixir: ElixirChip
var _gold: Label
var _zone: Label
var _stage: Label
var _wave: Label
var _pips: Array = []
var _auto: Button
var _bag: Label
var _map_btn: HudIconBtn
var _active: Array = []
var _hint: Label
var _move: MoveHandle
var _drag: Control
const DRAG_H: = 40.0
var _mail: MailBtn
var _stand_badge: StandBadge
var _xp2_badge: XpBadge
var _stand_box: Panel
var standing: = {}
signal standing_pick
var _boss_box: Control
var _aegis_bar: Bar
var _aegis_t: Label
var _boss_name: Label
var _boss_bar: Bar
var _loot: LootBtn
const LOOT_Y: = 20.0
var _clear: Panel
var _clear_title: Label
var _clear_info: Label
var _clear_sum: Label
var _clear_stats: ClearStats
var _clear_tags: Pills
var _clear_line: ColorRect
var _dead: Label
var _clear_rerun: Button
var _clear_next: Button
var _clear_auto: Button
var _toast: Label
var _toast_tween: Tween
var _btns: = {}



const RES_COLORS: = {"knight": Color("d6553f"), "ranger": Color("58b45a"), "mage": Color("3f7fd6"), "assassin": Color("d9b23c"), "monk": Color("e08a3a"), "elementalist": Color("3fc8b8"), "doomcaller": Color("e8542a")}

const ATTUNE: Array[String] = ["att_fire", "att_cold", "att_storm", "att_venom"]
const ATTUNE_COL: Array = [Color("ff7a2e"), Color("7fd4ff"), Color("ffe14a"), Color("7be04a")]
const CLASS_CORE: = {"knight": ["resolve", Color("ff9a4d")], "assassin": ["combo", Color("c15cf0")], "doomcaller": ["glow", Color("ff7a2a")]}

const CORE_RES: = {"resolve": [Color("ff9a4d"), "core_knight"], "combo": [Color("c15cf0"), "core_assassin"], "glow": [Color("ff7a2a"), "core_doomcaller"]}

const GLOW_COL: = {"ember": Color("ff5a2a"), "scale": Color("c8b48a"), "blood": Color("c03060"), "torment": Color("b8c4d8"), 
	"dread": Color("8a5cc8"), "fervor": Color("e8c060")}



static func core_kinds(sim: Sim, cls_id: String) -> Array:
	var out: Array = []
	if CLASS_CORE.has(cls_id):
		out.append(str(CLASS_CORE[cls_id][0]))
	for id: String in sim.ability_slots():
		if id == "" or not Defs.ABILITIES.has(id):
			continue
		var ab: Dictionary = Defs.ABILITIES[id]
		var used: Array = []
		if ab.has("spend"):
			used.append(str(ab["spend"][0]))
		for b: Variant in ab.get("buffs", []):
			if b is Array and not (b as Array).is_empty():
				used.append(str(b[0]))
		for k: String in used:
			if CORE_RES.has(k) and not (k in out):
				out.append(k)
	return out


func _ready() -> void :
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	var side_style: = StyleBoxEmpty.new()


	_left = Panel.new()
	_left.add_theme_stylebox_override("panel", side_style)
	_left.position = Vector2(0, 0)
	_left.size = Vector2(LEFT_W, WORLD_H)
	_left.draw.connect( func() -> void : HeroPanel.draw_back(_left))
	_left.gui_input.connect(_on_drag_input)
	_left.mouse_default_cursor_shape = Control.CURSOR_MOVE
	add_child(_left)
	_cls = UITheme.label("", 14, UITheme.GOLD, true)
	_cls.position = Vector2(12, 4)
	_cls.size = Vector2(LEFT_W - 24, 18)
	_cls.clip_text = true
	_cls.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	_left.add_child(_cls)
	_lvl = UITheme.label("", 11, UITheme.TEXT)
	_lvl.add_theme_font_override("font", UITheme.font_bold)
	_lvl.position = Vector2(12, 21)
	_lvl.size = Vector2(LEFT_W - 24, 14)
	_lvl.clip_text = true
	_lvl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	_left.add_child(_lvl)
	_xp2_badge = XpBadge.new()
	_xp2_badge.visible = false
	_xp2_badge.position = Vector2(10, LEFT_H + 4)
	_left.add_child(_xp2_badge)
	_stand_badge = StandBadge.new()
	_stand_badge.visible = false
	_stand_badge.pressed.connect( func() -> void :
		Sfx.play("click")
		show_standing())
	_left.add_child(_stand_badge)

	_hp = Bar.new()
	_hp.visible = false
	_hp.tooltip_text = ""
	_left.add_child(_hp)
	_mana = Bar.new()
	_mana.visible = false
	_left.add_child(_mana)
	_xp = Bar.new()
	_xp.visible = false
	_left.add_child(_xp)
	_orbs = HeroPanel.new()
	_orbs.hud = self
	_orbs.position = Vector2(0, 42)
	_orbs.size = Vector2(LEFT_W, 92)
	_orbs.log_clicked.connect( func() -> void : tab_requested.emit("log"))
	_orbs.hero_clicked.connect( func() -> void : tab_requested.emit("inv"))
	_left.add_child(_orbs)
	_core = CorePips.new()
	_core.visible = false
	_left.add_child(_core)
	_core2 = CorePips.new()
	_core2.visible = false
	_left.add_child(_core2)

	for i in Defs.ABILITY_SLOTS:
		var slot: = AbilitySlot.new()
		slot.basic = i == 0
		slot.position = Vector2(12 + i * (ABIL_PX + 4), 150)
		slot.pressed.connect( func() -> void : tab_requested.emit("abil"))
		_left.add_child(slot)
		_ab_slots.append(slot)

	_potion = PotionBtn.new()
	_potion.position = Vector2(LEFT_W - 12 - 36, 150)
	_potion.pressed.connect( func() -> void : tab_requested.emit("potion"))
	_left.add_child(_potion)


	_gold = UITheme.label("0", 14, UITheme.GOLD)
	_gold.visible = false
	_left.add_child(_gold)
	_key_icon = TextureRect.new()
	_key_icon.visible = false
	_left.add_child(_key_icon)
	_keys = UITheme.label("0", 14, UITheme.TEXT)
	_keys.visible = false
	_left.add_child(_keys)

	_buffs = BuffRow.new()
	_buffs.position = Vector2(10, LEFT_H + 4)
	_left.add_child(_buffs)
	_status = StatusRow.new()
	_status.position = Vector2(10, LEFT_H + 4)
	_left.add_child(_status)
	_elixir = ElixirChip.new()
	_elixir.position = Vector2(4 + StatusRow.MAX_SHOWN * (StatusRow.ICON + 3.0) + 4, LEFT_H + 4)
	_left.add_child(_elixir)

	_corner = Control.new()
	_corner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_corner)
	var n: = 0
	for pair: Array in [["log", "icons/ls/book", "hud_log_tip"], ["loot", "icons/ui/loot", "hud_loot_tip"], ["rank", "icons/ui/crown", "hud_rank_tip"]]:
		var b: = HudIconBtn.new()
		b.tex = Art.tex(str(pair[1]))
		b.position = Vector2(n * 30, 0)
		b.tooltip_text = L.t(str(pair[2]))
		var tab: String = str(pair[0])
		b.pressed.connect( func() -> void : tab_requested.emit(tab))
		_corner.add_child(b)
		_icon_btns[tab] = b
		n += 1
	_adv_btn = AdviceBtn.new()
	_adv_btn.position = Vector2(n * 30 + 2, 0)
	_adv_btn.visible = false
	_adv_btn.pressed.connect(_advice_click)
	_corner.add_child(_adv_btn)



	_right = Panel.new()
	_right.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_right.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	_right.size = Vector2(BAR_W, BAR_H)
	_right.draw.connect( func() -> void :
		var r: = Rect2(Vector2.ZERO, _right.size)
		_right.draw_style_box(UITheme.box(Color(UITheme.BG, 0.82), Color(UITheme.BORDER_HI, 0.75), 1, 6), r)
		_right.draw_line(Vector2(10, 1.5), Vector2(_right.size.x - 10, 1.5), Color(UITheme.GOLD, 0.22), 1.0))
	add_child(_right)
	_zone = UITheme.label("", 13, UITheme.GOLD, true)
	_zone.mouse_filter = Control.MOUSE_FILTER_PASS
	_zone.position = Vector2(10, 1)
	_zone.size = Vector2(BAR_ZONE_W, 18)
	_zone.clip_text = true
	_right.add_child(_zone)
	_stage = UITheme.label("", 11, UITheme.TEXT_DIM, true)
	_stage.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_stage.position = Vector2(10, 3)
	_stage.size = Vector2(44, 16)
	_right.add_child(_stage)

	_inf = UITheme.label("", 12, UITheme.TEXT)
	_inf.visible = false
	_right.add_child(_inf)

	_wave = UITheme.label("", 13, UITheme.TEXT)
	_wave.visible = false
	_right.add_child(_wave)
	for i in Defs.MAX_WAVES:
		var pip: = ColorRect.new()
		pip.position = Vector2(10, 23)
		pip.size = Vector2(10, 4)
		pip.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_right.add_child(pip)
		_pips.append(pip)
	_auto = Button.new()
	_auto.size = Vector2(96, 26)
	_auto.focus_mode = Control.FOCUS_NONE
	_auto.add_theme_font_size_override("font_size", 11)
	_auto.clip_text = true
	_auto.pressed.connect( func() -> void : intent.emit(next_auto(sim.st)))
	_right.add_child(_auto)
	_map_btn = HudIconBtn.new()
	_map_btn.tex = Art.tex("icons/ui/hud_world")
	_map_btn.size = Vector2(30, 26)
	_map_btn.pressed.connect( func() -> void : tab_requested.emit("world"))
	_right.add_child(_map_btn)

	_mail = MailBtn.new()
	_mail.visible = false
	_mail.pressed.connect( func() -> void : tab_requested.emit("mail"))
	_right.add_child(_mail)
	var menu_btn: = MenuBtn.new()
	menu_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		tab_requested.emit("menu"))
	_right.add_child(menu_btn)
	_btns["menu"] = menu_btn
	_bag = UITheme.label("", 14, UITheme.TEXT_DIM)
	_bag.visible = false
	_right.add_child(_bag)
	_hint = UITheme.label("", 12, Color(UITheme.TEXT_DIM, 0.7))
	_hint.hide()
	_right.add_child(_hint)

	_move = MoveHandle.new()
	_move.visible = false
	add_child(_move)
	_build_dock()

	_drag = Control.new()
	_drag.mouse_filter = Control.MOUSE_FILTER_STOP
	_drag.mouse_default_cursor_shape = Control.CURSOR_ARROW
	_drag.gui_input.connect(_on_drag_input)
	add_child(_drag)
	move_child(_drag, 0)
	_notices = NoticeList.new()
	_notices.picked.connect(_notice_pick)
	add_child(_notices)
	_layout_bar()


	_boss_box = Control.new()
	_boss_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_boss_box.size = Vector2(380, 40)
	add_child(_boss_box)
	_boss_name = UITheme.outline(UITheme.label("", 15, UITheme.GOLD, true), 5)
	_boss_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_boss_name.size = Vector2(380, 20)
	_boss_box.add_child(_boss_name)
	_boss_bar = Bar.new()
	_boss_bar.sheen = true
	_boss_bar.sheen_every = 3.4
	_boss_bar.fill = Color("a32a6b")
	_boss_bar.position = Vector2(0, 22)
	_boss_bar.size = Vector2(380, 16)
	_boss_box.add_child(_boss_bar)
	_aegis_bar = Bar.new()
	_aegis_bar.sheen = true
	_aegis_bar.sheen_every = 1.6
	_aegis_bar.fill = Color("8a5cff")
	_aegis_bar.position = Vector2(30, 42)
	_aegis_bar.size = Vector2(320, 14)
	_aegis_bar.hide()
	_boss_box.add_child(_aegis_bar)
	_aegis_t = UITheme.outline(UITheme.label("", 14, Color("e2ccff"), true), 4)
	_aegis_t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_aegis_t.position = Vector2(0, 58)
	_aegis_t.size = Vector2(380, 18)
	_aegis_t.hide()
	_boss_box.add_child(_aegis_t)
	_boss_box.hide()


	_loot = LootBtn.new()
	_loot.pressed.connect( func() -> void : tab_requested.emit("loot"))
	_loot.hide()
	add_child(_loot)




	_clear = Panel.new()
	_clear.add_theme_stylebox_override("panel", UITheme.box(Color(UITheme.BG, 0.95), UITheme.BORDER_HI, 1, 5))
	_clear.size = Vector2(CLEAR_W_MAX, CLEAR_H)
	add_child(_clear)
	_clear_title = UITheme.label("", 17, UITheme.GOLD, true)
	_clear_title.position = Vector2(0, 5)
	_clear_title.size = Vector2(200, 24)
	_clear.add_child(_clear_title)
	_clear_tags = Pills.new()
	_clear_tags.position = Vector2(0, 7)
	_clear_tags.size = Vector2(10, 20)
	_clear.add_child(_clear_tags)
	_clear_line = ColorRect.new()
	_clear_line.color = Color(UITheme.BORDER_HI, 0.4)
	_clear_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_clear.add_child(_clear_line)
	_clear_stats = ClearStats.new()
	_clear.add_child(_clear_stats)
	_clear_sum = UITheme.label("", 14, UITheme.TEXT)
	_clear_sum.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_clear_sum.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_clear.add_child(_clear_sum)
	_clear_info = UITheme.label("", 13, UITheme.TEXT_DIM)
	_clear_info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_clear_info.clip_text = true
	_clear.add_child(_clear_info)
	_clear_rerun = Button.new()
	_clear_rerun.size = Vector2(100, 28)
	_clear_rerun.pressed.connect( func() -> void :

		if sim != null and sim.key_blocked():
			intent.emit({"a": "goto", "zone": int(sim.st["zone"]), "depth": Defs.MINI_DEPTH, "diff": sim.difficulty()})
		else:
			intent.emit({"a": "rerun"}))
	_clear.add_child(_clear_rerun)
	_clear_next = Button.new()
	_clear_next.size = Vector2(124, 28)
	_clear_next.pressed.connect( func() -> void : intent.emit({"a": "next"}))
	_clear.add_child(_clear_next)
	_clear_auto = Button.new()
	_clear_auto.size = Vector2(144, 28)
	_clear_auto.pressed.connect( func() -> void : intent.emit(next_auto(sim.st)))
	_clear.add_child(_clear_auto)
	_clear.hide()


	_dead = UITheme.outline(UITheme.label("", 15, UITheme.TEXT), 5)
	_dead.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_dead.size = Vector2(460, 22)
	_dead.hide()

	_dead_log = Button.new()
	_dead_log.size = Vector2(150, 24)
	_dead_log.focus_mode = Control.FOCUS_NONE
	_dead_log.add_theme_font_size_override("font_size", 12)
	_dead_log.pressed.connect( func() -> void : tab_requested.emit("deathlog"))
	_dead_log.hide()
	add_child(_dead_log)
	add_child(_dead)

	_toast = UITheme.outline(UITheme.label("", 17, UITheme.GOLD, true), 6)
	_toast.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_toast.modulate.a = 0.0
	add_child(_toast)
	_adv_bubble = AdviceBubble.new()
	_adv_bubble.pressed.connect(_advice_go)
	add_child(_adv_bubble)
	resized.connect(_layout)
	_layout()
	retranslate()



func set_standing(st: Dictionary) -> void :
	standing = st
	_stand_badge.visible = not st.is_empty()
	_stand_badge.tooltip_text = "\n".join(standing_lines(st, true)) if not st.is_empty() else ""
	_place_stand_badge()
	if st.is_empty() and _stand_box != null:
		_stand_box.visible = false


func _place_stand_badge() -> void :
	if _stand_badge == null:
		return

	_stand_badge.position = Vector2(roundf(LEFT_W - 12.0 - _stand_badge.size.x), 4)
	_cls.size.x = (_stand_badge.position.x - 4.0 - _cls.position.x) if _stand_badge.visible else LEFT_W - 24


static func _stand_time(at: int) -> String:
	var left: int = maxi(60, at - int(Time.get_unix_time_from_system()))
	if left >= 86400:
		return L.t("stand_days", [left / 86400, (left % 86400) / 3600])
	return L.duration(left)



static func standing_lines(st: Dictionary, head: bool) -> Array[String]:
	var out: Array[String] = []
	if head:
		out.append(L.t("stand_title"))
	if st.has("rank"):
		out.append(L.t("stand_rank_rev") if int(st["rank"]) < 0 else L.t("stand_rank", [_stand_time(int(st["rank"]))]))
	if st.has("trade"):
		out.append(L.t("stand_trade_rev") if int(st["trade"]) < 0 else L.t("stand_trade", [_stand_time(int(st["trade"]))]))
	var n: int = int(st.get("strikes", 0))
	var nb: int = int(st.get("next_ban", 24))
	var nb_txt: String = L.t("stand_days_only", [nb / 24]) if nb >= 48 else L.t("stand_hours", [nb])
	if n > 0:
		out.append(L.t("stand_strikes", [n, nb_txt]))
	else:
		out.append(L.t("stand_next", [nb_txt]))
	return out



func show_standing() -> void :
	if standing.is_empty():
		return
	var BW: float = minf(640.0, size.x - 40.0)
	if _stand_box == null:
		_stand_box = Panel.new()
		_stand_box.z_index = 60
		var sb: = UITheme.box(Color(0.08, 0.035, 0.035, 0.98), Color(0.85, 0.2, 0.18), 2, 8)
		sb.shadow_color = Color(0, 0, 0, 0.6)
		sb.shadow_size = 16
		_stand_box.add_theme_stylebox_override("panel", sb)
		add_child(_stand_box)
	for c in _stand_box.get_children():
		_stand_box.remove_child(c)
		c.queue_free()
	var title: = UITheme.label(L.t("stand_title"), 16, Color(1.0, 0.55, 0.5), true)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.position = Vector2(12, 10)
	title.size = Vector2(BW - 24, 22)
	_stand_box.add_child(title)
	var txt: = L.t("stand_text") + "\n" + "\n".join(standing_lines(standing, false).map( func(l: String) -> String: return "•  " + l)) + "\n" + L.t("stand_warn")
	var body: = UITheme.label(txt, 12, UITheme.TEXT)
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.position = Vector2(20, 36)
	body.size = Vector2(BW - 40, 10)
	_stand_box.add_child(body)
	var lines: int = 0
	for part: String in txt.split("\n"):
		lines += maxi(1, ceili(UITheme.font_body.get_string_size(part, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x / (BW - 52.0)))
	var lh: float = UITheme.font_body.get_height(12) + 2.0
	var bh: float = minf(36.0 + lines * lh + 50.0, WORLD_H - 8.0)
	_stand_box.size = Vector2(BW, bh)
	_stand_box.position = Vector2(roundf((size.x - BW) * 0.5), roundf(maxf(4.0, (WORLD_H - bh) * 0.5)))
	var ok: = Button.new()
	ok.text = L.t("stand_ok")
	ok.size = Vector2(120, 28)
	ok.position = Vector2(BW * 0.5 - 128, bh - 38)
	ok.pressed.connect( func() -> void : _stand_box.visible = false)
	_stand_box.add_child(ok)
	var dc: = Button.new()
	dc.text = L.t("stand_appeal")
	dc.size = Vector2(170, 28)
	dc.position = Vector2(BW * 0.5 + 8, bh - 38)
	dc.tooltip_text = ""
	dc.pressed.connect( func() -> void :
		Sfx.play("click")
		OS.shell_open(MainMenu.DISCORD_URL))
	_stand_box.add_child(dc)
	_stand_box.visible = true


func _layout_bar() -> void :
	var x: = BAR_W - 6.0
	var mb: Control = _btns["menu"]
	mb.visible = false
	_map_btn.visible = false
	if _mail.visible:
		x -= _mail.size.x + 4.0
		_mail.position = Vector2(x, (BAR_H - _mail.size.y) * 0.5)
	x -= _auto.size.x + 2.0
	_auto.position = Vector2(x, (BAR_H - _auto.size.y) * 0.5)


func _layout() -> void :
	_right.position = Vector2(size.x - BAR_W - 6, WORLD_H - BAR_H - BAR_BOTTOM)
	_layout_dock()
	_move.position = Vector2(size.x - _move.size.x - 6, 6)

	_drag.position = Vector2.ZERO
	_drag.size = size
	_place_notices()
	_corner.position = Vector2(LEFT_W + 8, WORLD_H - 26)

	for k: String in ["log", "loot", "rank"]:
		if _icon_btns.has(k):
			(_icon_btns[k] as Control).visible = false
	if _adv_btn != null:
		_adv_btn.position = Vector2(0, 0)
	_boss_box.position = Vector2((size.x - 380) * 0.5, 8)
	_loot.position = Vector2((size.x - 48.0) * 0.5, 50.0 if _boss_box.visible else LOOT_Y)

	var cw: float = clampf(size.x - LEFT_W - SIDE_W - 40.0, CLEAR_W_MIN, CLEAR_W_MAX)
	_clear.size = Vector2(cw, CLEAR_H)

	var cx: float = roundf((size.x - cw) * 0.5)
	cx = minf(cx, _right.position.x - cw - 8.0) if cx + cw > _right.position.x - 8.0 else cx
	_clear.position = Vector2(maxf(LEFT_W + 12.0, cx), WORLD_H - CLEAR_H - 4)
	_clear_line.position = Vector2(14, 30)
	_clear_line.size = Vector2(cw - 28, 1)
	_clear_stats.position = Vector2(8, 34)
	_clear_stats.size = Vector2(cw - 16, ClearStats.TILE_H)
	_clear_sum.position = Vector2(8, 34)
	_clear_sum.size = Vector2(cw - 16, ClearStats.TILE_H)
	_clear_info.position = Vector2(8, 73)
	_clear_info.size = Vector2(cw - 16, 18)
	var bx: float = roundf((cw - 380.0) * 0.5)
	_clear_rerun.position = Vector2(bx, CLEAR_H - 34)
	_clear_next.position = Vector2(bx + 106, CLEAR_H - 34)
	_clear_auto.position = Vector2(bx + 236, CLEAR_H - 34)
	_layout_clear_head()
	_dead.position = Vector2((size.x - 460.0) * 0.5, 150)
	_toast.position = Vector2(LEFT_W + 18, 100)
	_toast.size = Vector2(size.x - LEFT_W - SIDE_W - 36, 24)



func _layout_clear_head() -> void :
	var tw: float = UITheme.font_title.get_string_size(_clear_title.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
	var pw: float = _clear_tags.width()
	var total: float = tw + (10.0 + pw if pw > 0.0 else 0.0)
	var x: float = roundf((_clear.size.x - total) * 0.5)
	_clear_title.position.x = x
	_clear_title.size.x = tw + 2.0
	_clear_tags.position.x = x + tw + 10.0
	_clear_tags.size.x = maxf(10.0, pw)





static func gate_name(zone: int, diff: int) -> String:
	if zone < Defs.ZONE_COUNT:
		return L.zone(zone + 1)
	return L.t("diff_" + str(Defs.DIFFICULTIES[mini(diff + 1, Defs.DIFFICULTIES.size() - 1)]["id"]))


func clear_tiles(last: Dictionary, zone: int, depth: int) -> Array:
	if last.is_empty():
		return []
	var best_s: int = sim.stage_best(zone, depth) / Defs.TICKS_PER_SEC
	var record: bool = bool(last.get("best", false))
	var out: Array = [
		{"k": "time", "v": L.clock(int(last["t"]) / Defs.TICKS_PER_SEC), "c": L.t("clear_new_best") if record else L.t("clear_best", [L.clock(best_s)]), 
			"col": UITheme.TEXT, "ccol": UITheme.GREEN if record else UITheme.TEXT_DIM, "tex": ""}, 
		{"k": "gold", "v": "+" + L.short(int(last["gold"])), "c": L.t("clear_gold"), "col": UITheme.GOLD, "tex": "icons/ui/gold"}, 
		{"k": "xp", "v": "+" + L.short(int(last["xp"])), "c": L.t("clear_xp"), "col": UITheme.XP.lightened(0.15), "tex": ""}, 
		{"k": "items", "v": str(int(last["items"])), "c": L.t("clear_item") if int(last["items"]) == 1 else L.t("clear_items"), "col": UITheme.TEXT, "tex": "icons/ui/loot"}, 
	]
	if int(last.get("keys", 0)) > 0:
		out.append({"k": "key", "v": "+%d" % int(last["keys"]), "c": L.t("clear_keys"), "col": UITheme.DIFF[sim.difficulty()], "tex": "icons/ui/key"})
	var shard: String = str(last.get("shard", ""))
	if shard != "":
		var scol: = Color(str(Defs.shard_def(shard)["col"])).lightened(0.25)
		out.append({"k": "shard", "v": "+1", "c": L.t("shard_" + shard), "col": scol, "ccol": scol, "tex": "icons/shards/" + shard})
	return out


func retranslate() -> void :
	_btns["menu"].tooltip_text = ""
	_map_btn.tooltip_text = ""
	_auto.tooltip_text = ""
	_clear_auto.tooltip_text = ""
	_clear_next.text = L.t("clear_next")
	_clear_next.tooltip_text = ""
	_loot.tooltip_text = ""
	_key_icon.tooltip_text = L.t("tip_keys")
	_hint.text = L.t("keys_hint" if dev_ok else "keys_hint_live")
	_drag.tooltip_text = ""
	_left.tooltip_text = ""
	if sim != null:
		refresh()


func bind(s: Sim) -> void :
	sim = s
	retranslate()
	refresh()



func set_active(ids: Array) -> void :
	_active = ids
	for tab: String in _icon_btns:
		_icon_btns[tab].on = ids.has(tab)
		_icon_btns[tab].queue_redraw()
	if sim != null:
		refresh()


func _on_drag_input(ev: InputEvent) -> void :
	if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
		drag_started.emit()



static func auto_mode(st: Dictionary) -> int:
	if not st["auto"]:
		return 0
	return 2 if st.get("adv", false) else 1



static func next_auto(st: Dictionary) -> Dictionary:
	match auto_mode(st):
		2:
			return {"a": "adv", "on": false}
		1:
			return {"a": "auto", "on": false}
	return {"a": "adv", "on": true}





func toast(text: String, color: Color = UITheme.GOLD, hold_ms: int = TOAST_MIN_MS) -> void :
	if queue_toasts and _toast.modulate.a > 0.0 and _toast_tween != null and _toast_tween.is_valid() and Time.get_ticks_msec() < _toast_hold:
		if text != _toast.text and (_toast_q.is_empty() or str(_toast_q[-1][0]) != text) and _toast_q.size() < 6:
			_toast_q.append([text, color, hold_ms])
		return
	_toast_show(text, color, hold_ms)


func _toast_show(text: String, color: Color, hold_ms: int = TOAST_MIN_MS) -> void :
	_toast.text = text
	_toast.add_theme_color_override("font_color", color)

	_toast.add_theme_font_size_override("font_size", 14 if hold_ms > TOAST_MIN_MS else 17)
	if _toast_tween != null:
		_toast_tween.kill()
	_toast.modulate.a = 1.0
	_toast_hold = Time.get_ticks_msec() + hold_ms
	_toast_tween = create_tween()
	_toast_tween.tween_interval(hold_ms / 1000.0)
	_toast_tween.tween_callback(_toast_next)
	_toast_tween.tween_interval(maxf(0.1, 2.2 - TOAST_MIN_MS / 1000.0))
	_toast_tween.tween_property(_toast, "modulate:a", 0.0, 0.6)


func _toast_next() -> void :
	if not _toast_q.is_empty():
		var nx: Array = _toast_q.pop_front()
		_toast_show.call_deferred(str(nx[0]), nx[1], int(nx[2]))





func advice_list() -> Array:
	var out: Array = []
	if sim == null:
		return out
	var st: Dictionary = sim.st
	var h: Dictionary = st["hero"]
	var who: String = str(h.get("name", "")) + ":" + str(h["cls"]) + ":"

	if sim.potion_up_error() == "":
		var next: Array = Defs.POTIONS[int(st["pot_tier"]) + 1]
		out.append({"id": "potion_up", "sig": who + "potion_up:%d" % (int(st["pot_tier"]) + 1), "mark": "!", "tab": "alchemist", 
			"who": L.t("bench_alchemy"), "text": L.t("adv_potion_up", [L.x(str(next[6]))])})

	for it: Dictionary in st["inv"] + st["stash"]:
		if (Items.is_blank(it) or (Items.is_divine(it) and not Items.divine_known(it))) and sim.research_error(it) == "":
			out.append({"id": "research", "sig": who + "research:%d" % int(it["id"]), "mark": "!", "tab": "relic", 
				"who": L.t("tab_bench"), "text": L.t("adv_research", [L.item_name(it)])})
			break

	for uid: String in UberData.ORDER:
		if sim.uber_open(uid) and not sim.uber_killed_today(uid):
			out.append({"id": "uber", "sig": who + "uber:%s:%d" % [uid, sim.uber_day()], "mark": "!", "tab": "world", 
				"who": L.t("uber_" + uid), "text": L.t("adv_uber")})
			break

	if int(h["lvl"]) >= Defs.ELIXIR_MIN_LEVEL and sim.elixir_id() == "":
		out.append({"id": "elixir", "sig": who + "elixir", "mark": "?", "tab": "alchemist", "who": L.t("bench_alchemy"), "text": L.t("adv_elixir")})
	for mid: String in Defs.HERBS:
		if sim.mat(mid) > 0:
			out.append({"id": "herbs", "sig": who + "herbs", "mark": "?", "tab": "alchemist", "who": L.t("bench_alchemy"), "text": L.t("adv_herbs")})
			break
	return out




func notice_list() -> Array:
	var out: Array = []
	if sim == null:
		return out
	var h: Dictionary = sim.st["hero"]
	var lvl: int = int(h["lvl"])
	var who: String = str(h.get("name", "")) + ":" + str(h["cls"]) + ":"
	var tp: int = sim.skill_points_free()
	if tp > 0:
		out.append({"sig": who + "tp:%d" % lvl, "mark": "!", "tab": "skills", 
			"title": L.t("nt_talent" if tp == 1 else "nt_talents", [tp]), "tip": L.t("nt_talent_tip")})
	var ss: Array = sim.star_slots()

	var sp_free: = 0
	var sp_slot: = -1
	for si0 in ss.size():
		var bd: String = str(ss[si0])
		if bd == "":
			continue
		var fr: int = Sim.special_cap(bd, sim.board_points(bd)) - sim.special_count(bd)
		if fr > 0:
			sp_free += fr
			if sp_slot < 0:
				sp_slot = si0
	if sp_free > 0:
		out.append({"sig": who + "special", "mark": "!", "tab": "skills:%d" % (sp_slot + 1), "sticky": true, 
			"title": L.t("nt_special" if sp_free == 1 else "nt_specials", [sp_free]), "tip": L.t("nt_special_tip")})
	for si in range(1, ss.size()):
		if str(ss[si]) == "" and sim.star_slot_open(si) and str(ss[0]) != "":
			out.append({"sig": who + "star:%d" % si, "mark": "!", "tab": "skills:%d" % (si + 1), 
				"title": L.t("nt_star_slot", [si + 1]), "tip": L.t("nt_star_slot_tip")})
	if lvl >= int(Defs.ASC_LVL[0]):
		var ap: int = sim.asc_points_free()
		if ap > 0 or sim.asc_id() == "":
			out.append({"sig": who + "asc:%d:%s" % [lvl, sim.asc_id()], "mark": "!", "tab": "skills:0", 
				"title": L.t("nt_asc_pick") if sim.asc_id() == "" else L.t("nt_asc", [ap]), "tip": L.t("nt_asc_tip")})
	if lvl >= Defs.MAX_LEVEL and sim.paragon_points_free() > 0:
		out.append({"sig": who + "pp:%d" % sim.paragon_level(), "mark": "!", "tab": "paragon", 
			"title": L.t("nt_paragon", [sim.paragon_points_free()]), "tip": L.t("tip_paragon")})
	for i in Defs.ABILITY_SLOTS:
		if i > 0 and sim.slot_open(i) and sim.stone_at(i) == null:
			out.append({"sig": who + "slot:%d" % i, "mark": "!", "tab": "abil", 
				"title": L.t("nt_slot", [i + 1, L.t("abk_" + Defs.SLOT_KINDS[i])]), "tip": L.t("nt_slot_tip")})

	var top: = 1
	var n_new: = 0
	var hcls: String = str(sim.st["hero"]["cls"])
	for sid: String in SkillData.ORDER:
		var sl: int = int(Defs.ABILITIES[sid]["lvl"])
		if sl <= lvl and sl > top and SkillData.cls_ok(sid, hcls):
			top = sl
	if top > 1:
		for sid2: String in SkillData.ORDER:
			if int(Defs.ABILITIES[sid2]["lvl"]) == top and SkillData.cls_ok(sid2, hcls):
				n_new += 1

	if sim.is_wyrm():
		for ai in KitData.WYRM_AURA_SLOT_LVL.size():
			if sim.aura_slot_open(ai) and str(sim.aura_slots()[ai]) == "":
				out.append({"sig": who + "aura:%d" % ai, "mark": "!", "tab": "abil", 
					"title": L.t("nt_aura", [ai + 1]), "tip": L.t("nt_aura_tip")})
		out.append({"sig": who + "newsk:%d" % top, "mark": "?", "tab": "abil", 
			"title": L.t("nt_skills", [top, n_new]), "tip": L.t("nt_skills_tip")})
	for a: Dictionary in advice_list():

		if str(a["id"]) == "herbs":
			continue
		out.append({"sig": str(a["sig"]), "mark": str(a["mark"]), "tab": str(a["tab"]), 
			"title": L.t("nt_" + str(a["id"])) if L.has("nt_" + str(a["id"])) else str(a["who"]), "tip": str(a["text"])})
	var keep: Array = []
	for n: Dictionary in out:
		if bool(n.get("sticky", false)) or not advice_seen.has(str(n["sig"])):
			keep.append(n)
	return keep


func _place_notices() -> void :
	if _notices == null:
		return
	_notices.position = Vector2(size.x - _notices.size.x - 8, 8)


func _notice_pick(item: Dictionary) -> void :
	advice_seen[str(item["sig"])] = true
	if advice_seen.size() > 120:
		var keys: Array = advice_seen.keys()
		for i in keys.size() - 120:
			advice_seen.erase(keys[i])
	advice_seen_changed.emit()
	notice_open.emit(str(item["tab"]))
	advice_update()


func advice_update() -> void :
	_adv_at = Time.get_ticks_msec()
	if _notices != null:
		_notices.set_items(notice_list())
		_place_notices()
	_adv_cur = {}
	for a: Dictionary in advice_list():
		if not advice_seen.has(str(a["sig"])):
			_adv_cur = a
			break
	_adv_btn.visible = false
	if _adv_btn.visible:
		_adv_btn.mark = str(_adv_cur["mark"])
		_adv_btn.tooltip_text = ""
		_adv_btn.queue_redraw()


func _advice_click() -> void :
	if _adv_cur.is_empty():
		return
	_adv_open = _adv_cur
	advice_seen[str(_adv_cur["sig"])] = true

	if advice_seen.size() > 80:
		var keys: Array = advice_seen.keys()
		for i in keys.size() - 80:
			advice_seen.erase(keys[i])
	advice_seen_changed.emit()
	var accent: Color = UITheme.GOLD if _adv_open["mark"] == "!" else Color("8fc3ff")
	_adv_bubble.show_advice(str(_adv_open["who"]), str(_adv_open["text"]), L.t("adv_go"), _corner.position + _adv_btn.position, accent)
	advice_update()



func _advice_go() -> void :
	_adv_bubble.close()
	if not _adv_open.is_empty() and not (str(_adv_open["tab"]) in _active):
		tab_requested.emit(str(_adv_open["tab"]))
	_adv_open = {}



func hint(id: String) -> void :
	if not hints_on or hints_seen.has(id):
		return
	hints_seen[id] = true
	var text: String = L.t("hint_" + id) if not (id in ["bless", "infuse"]) else ""
	if id == "bless":
		text = L.t("hint_bless", [Defs.BLESS_SLOT_LEVELS[0]])
	elif id == "infuse":
		var el: String = L.t("dt_" + str(Defs.infusion(int(sim.st["zone"]), int(sim.st["depth"]), sim.difficulty())[0]))
		text = L.t("hint_infuse", [el, el])
	toast(text, HINT_COL, HINT_MS)
	hint_shown.emit(id)




func _hints(ev: Dictionary) -> void :
	var lvl: int = int(sim.st["hero"]["lvl"])
	match str(ev["e"]):
		"loot":
			if lvl <= 8 and not bool(ev.get("sold", false)) and not bool(ev.get("salv", false)):
				hint("loot")
		"lvl":
			if int(ev["lvl"]) <= 6:
				hint("talent")
		"hdie":
			if lvl <= 20:
				hint("death")
		"spawn":
			if int(Defs.infusion(int(sim.st["zone"]), int(sim.st["depth"]), sim.difficulty())[1]) > 0:
				hint("infuse")
		"key":
			hint("key")
		"gem":
			hint("gem")
		"bless":
			if lvl <= 40:
				hint("bless")
		"kon":
			hint("kon")
		"pouch":
			hint("pouch")
		"depth":
			if lvl <= 12 and bool(ev.get("first", false)):
				hint("auto")



static func new_abilities(cls: String, lvl: int) -> Array:
	var out: Array = []
	for id: String in Defs.CLASS_ABILITIES.get(cls, []):
		if int(Defs.ABILITIES[id]["lvl"]) == lvl:
			out.append(id)
	return out


func apply_events(events: Array) -> void :
	if clog != null and sim != null:
		clog.feed(sim, events)
	for ev: Dictionary in events:
		if sim != null and hints_on:
			_hints(ev)
		match str(ev["e"]):
			"hdie":


				if int(ev.get("row", 0)) >= 3 and int(ev["row"]) % 3 == 0 and not (sim != null and sim.st.get("adv", false) and sim.st["auto"]):
					toast(L.t("msg_too_hard"), UITheme.TEXT)
			"adv":

				if str(ev.get("why", "")) == "key":
					toast(L.t("msg_adv_key", [int(ev["zone"]), int(ev["depth"])]), UITheme.GOLD)
				elif ev.get("back", false) and ev.has("en"):
					toast(L.t("msg_endless_back", [int(ev["en"]), int(sim.st.get("adv_hold", 0)) if sim != null else 0]), UITheme.TEXT)
				elif ev.get("back", false):
					toast(L.t("msg_adv_back", [int(ev["zone"]), int(ev["depth"]), int(sim.st.get("adv_hold", 0)) if sim != null else 0]), UITheme.TEXT)
			"diff":
				Sfx.play("unlock", 0.0)
				toast(L.t("msg_diff", [L.t("diff_" + str(Defs.DIFFICULTIES[int(ev["d"])]["id"]))]), UITheme.DIFF[int(ev["d"])])
			"lvl":
				if int(ev["lvl"]) >= Defs.MAX_LEVEL:
					toast(L.t("msg_max_level", [Defs.MAX_LEVEL]))
				elif int(ev["lvl"]) >= Sim.cap_level:
					toast(L.t("msg_playtest_cap", [Sim.cap_level]), UITheme.GOLD)



			"depth":

				Sfx.play("first" if bool(ev.get("first", false)) else "clear", 0.0)
			"ablvl":
				toast(L.t("msg_ablvl", [L.stone_name(str(ev["id"])), int(ev["lvl"])]), UITheme.TEXT)
			"redeem":
				toast(L.t("stone_redeemed", [L.stone_name(str(ev["id"]))]), UITheme.GOLD)
			"stone":
				toast(L.t("stone_found", [L.t("stone_gleam", [L.stone_name(str(ev["id"]))]) if int(ev.get("gq", 0)) > 0 else L.stone_name(str(ev["id"]))]), 
					UITheme.GOLD if int(ev.get("gq", 0)) > 0 else UITheme.TEXT)
			"ukey_out":
				toast(L.t("msg_ukey_out"), UITheme.UBER_RARE.lightened(0.2))
			"phoenix":
				toast(L.t("msg_phoenix"), UITheme.ELITE)
			"elixir":
				var e_col: = Color(str(Defs.ELIXIRS[str(ev["id"])]["col"])).lightened(0.2) if Defs.ELIXIRS.has(str(ev["id"])) else UITheme.TEXT
				if bool(ev.get("on", false)):
					toast(L.t("msg_elixir_on", [L.t("elixir_" + str(ev["id"])), int(ev.get("h", 1))]), e_col)
				elif str(ev.get("why", "")) == "death":
					toast(L.t("msg_elixir_death", [L.t("elixir_" + str(ev["id"]))]), UITheme.BAD)
				else:
					toast(L.t("msg_elixir_time", [L.t("elixir_" + str(ev["id"]))]), UITheme.TEXT)
			"unlock":
				Sfx.play("unlock", 0.0)
				toast(L.t("msg_unlock", [L.zone(int(ev["zone"]))]))
			"gate":
				if sim != null:
					toast(L.t("clear_gate", [gate_name(int(sim.st["zone"]), sim.difficulty()), int(ev["lvl"])]), UITheme.GOLD)
			"keyuse":
				if sim != null:
					toast(L.t("msg_keyuse", [sim.keys()]), UITheme.TEXT)
			"nokey":
				toast(L.t("msg_nokey"), UITheme.BAD)
			"nokey_back":
				toast(L.t("msg_nokey_back"), UITheme.TEXT)
			"corrupt":
				toast(L.t("msg_corrupt", [Defs.CORRUPT_STAT_PCT - 100]), UITheme.CORRUPT)
			"researched":

				var rit: Variant = sim.find_item(int(ev["id"])) if sim != null else null
				var reff: Dictionary = {}
				if rit != null:
					reff = Items.divine_effect(rit) if Items.is_divine(rit) else WikiData.UNIQUES.get(str(rit.get("uq", "")), {})
				if not reff.is_empty():
					toast(L.t("msg_researched", [L.item_name(rit), L.x(str(reff["name"]))]), UITheme.RARITY[clampi(int(rit["rar"]), 0, UITheme.RARITY.size() - 1)], HINT_MS)
			"taz_up":
				toast(L.t("msg_taz_up", [int(ev["n"])]), Color("ff9a4a"))
			"sigil_bought", "sigil_bound":
				var sg_d: Dictionary = Items.sigil_def(str(ev["sig"]))
				var sg_name: String = L.item_name(Items.make_sigil(str(ev["sig"])))
				toast(L.t("msg_" + str(ev["e"]), [sg_name]), UITheme.RARITY[clampi(int(sg_d.get("t", 3)), 0, UITheme.RARITY.size() - 1)], HINT_MS)
			"xp2":

				if int(ev.get("on", 0)) == 1 and sim != null and sim.xp2_active():
					toast(L.t("xp2_msg"), Color("5fd35f"), HINT_MS)
			"tool_bought":
				toast(L.t("msg_tool_bought", [L.t("mat_" + str(ev["id"]))]), Color("ffd08a"), HINT_MS)
			"tool_used":
				toast(L.t("tool_done_" + str(ev["tool"])), Color("9fe0a0"), HINT_MS)
			"best_done":
				var bt: String = str(ev["t"])
				toast(L.t("msg_best_done", [L.mob(bt), BestiaryView.mods_text(Defs.BEST_MODS[Sim.best_lead(bt)])]), UITheme.GOLD, HINT_MS)
			"shard":
				toast(L.t("msg_shard", [L.t("shard_" + str(ev["id"]))]), Color(str(Defs.shard_def(str(ev["id"]))["col"])).lightened(0.3))
			"minion":
				var md: Dictionary = MinionData.MINIONS[str(ev["id"])]
				toast(L.t("msg_minion_toast" if ev.get("new", false) else "msg_minion_dup", [L.x(str(md["name"]))]), UITheme.RARITY[int(md["rar"])])
			"bless":
				if bool(ev.get("stash", false)):
					toast(L.t("msg_to_stash", [L.x(str(BlessData.BLESSINGS[str(ev["id"])]["name"]))]), UITheme.RARITY[int(ev["rar"])])
				else:
					toast(L.t("msg_bless", [L.x(str(BlessData.BLESSINGS[str(ev["id"])]["name"]))]), UITheme.RARITY[int(ev["rar"])])
			"kon":
				toast(L.t("msg_kon", [L.x(str(KonData.ITEMS[str(ev["id"])]["name"]))]), UITheme.KON, HINT_MS)
			"pouch":
				var pmk: Dictionary = Items.make_pouch(str(ev["id"]))
				toast(L.t("msg_pouch", [L.item_name(pmk)]), UITheme.item_color(pmk) if Items.is_ultimate(pmk) else UITheme.RARITY[clampi(int(ev.get("rar", 2)), 0, UITheme.RARITY.size() - 1)], HINT_MS)
			"uprint":
				var upi: Variant = sim.find_item(int(ev.get("id", -1)))
				toast(L.t("msg_uprint", [L.item_name(upi) if upi != null else L.t("rar_uber_rare")]), UITheme.UBER_RARE, HINT_MS)
			"pouch_sum":
				toast(L.t("pouch_sum_title", [int(ev.get("n", 0))]), UITheme.GOLD)
			"pouch_open":
				toast(L.t("msg_pouch_open", [L.num(int(ev["n"])), L.t("mat_" + str(ev["mat"]) + "_pl") if L.has("mat_" + str(ev["mat"]) + "_pl") else L.t("mat_" + str(ev["mat"]))]), Color(str(ForgeData.COLORS.get(str(ev["mat"]), "8fe8c8"))))
			"minion_unlock":
				var mu: Dictionary = MinionData.MINIONS[str(ev["id"])]
				var mstars: int = int(ev.get("stars", 1))
				toast(L.t("msg_minion_star", [L.x(str(mu["name"])), mstars]) if mstars > 1 else L.t("msg_minion_unlock", [L.x(str(mu["name"]))]), UITheme.RARITY[int(mu["rar"])])
			"mail":
				toast(L.t("msg_mail"), UITheme.GOLD)
			"steam_sync":
				if int(ev["sold"]) > 0:
					toast(L.t("msg_auction_sold") if int(ev["sold"]) == 1 else L.t("msg_auction_sold_n", [int(ev["sold"])]), UITheme.GOLD)
				if int(ev["recv"]) > 0:
					toast(L.t("msg_auction_recv"), UITheme.GOLD)
			"loot":
				var rar: int = ev["item"]["rar"]
				if bool(ev.get("stash", false)):

					if Items.is_bless(ev["item"]):
						continue
					toast(L.t("msg_to_stash", [L.item_name(ev["item"])]), UITheme.RARITY[clampi(rar, 0, UITheme.RARITY.size() - 1)], HINT_MS)
					continue
				if bool(ev.get("lost", false)):

					toast(L.t("msg_loot_lost", [L.item_name(ev["item"])]), UITheme.BAD, HINT_MS)
					continue
				if Items.is_sigil(ev["item"]):
					toast(L.t("msg_sigil_find", [L.item_name(ev["item"])]), UITheme.RARITY[clampi(rar, 0, UITheme.RARITY.size() - 1)], HINT_MS)
				elif (Items.is_divine(ev["item"]) or Items.is_mythic_blank(ev["item"])) and not bool(ev["sold"]) and not bool(ev.get("salv", false)):
					toast(L.t("msg_mythic_find" if Items.is_mythic_blank(ev["item"]) else "msg_divine_find", [L.item_name(ev["item"])]), UITheme.RARITY[int(ev["item"]["rar"])], HINT_MS)
				if bool(ev["sold"]) and not bool(ev.get("auto", false)) and sim != null and sim.st["loot"].size() >= sim.loot_cap():
					toast(L.t("msg_loot_full"), UITheme.BAD)


func refresh() -> void :
	if sim == null:
		return
	if Time.get_ticks_msec() - _adv_at >= 400:
		advice_update()
	var st: Dictionary = sim.st
	var h: Dictionary = st["hero"]
	var hs: Dictionary = sim.hs
	var cls: String = h["cls"]
	var hero_name: String = str(h.get("name", ""))
	_cls.text = hero_name if hero_name != "" else L.t("cls_" + cls)
	var maxed: bool = int(h["lvl"]) >= Defs.MAX_LEVEL
	_lvl.text = L.t("lvl_paragon", [int(h["lvl"]), sim.paragon_level()]) if maxed else L.t("lvl_cls", [int(h["lvl"]), L.t("cls_" + cls)])
	_xp2_badge.visible = sim.xp2_active()
	_xp2_badge.tooltip_text = L.t("xp2_tip")
	_place_stand_badge()

	if _orbs != null:
		_orbs.cls = cls
		_orbs.queue_redraw()
	_hp.set_value(float(h["hp"]) / float(hs["max_hp"]), "%s / %s" % [L.num(int(h["hp"])), L.num(int(hs["max_hp"]))])

	var shv: int = int(sim.st.get("shield", 0))
	_hp.set_shield(float(shv) / float(maxi(1, int(hs["max_hp"]))), L.short(shv) if shv > 0 else "")
	_xp.fill = XP_PARAGON if maxed else XP_PURPLE
	_xp_tip = ""
	if maxed:

		var pneed: int = Defs.paragon_xp_need(sim.paragon_level())
		_xp.set_value(float(h["pxp"]) / float(pneed), "%d %%" % (int(h["pxp"]) * 100 / pneed))
		_xp_tip = L.t("tip_xp", ["%s / %s" % [L.num(int(h["pxp"])), L.num(pneed)]])
	elif int(h["lvl"]) >= Sim.cap_level:
		_xp.set_value(1.0, L.t("playtest_badge"))
	else:
		var need: int = Defs.xp_need(int(h["lvl"]))
		_xp.set_value(float(h["xp"]) / float(need), "%d %%" % (int(h["xp"]) * 100 / need))
		_xp_tip = L.t("tip_xp", ["%s / %s" % [L.num(int(h["xp"])), L.num(need)]])
	_mana.set_value(float(st["mana"]) / float(hs["max_mana"]), "%d / %d" % [int(st["mana"]), int(hs["max_mana"])])
	var cls_id: String = str(h["cls"])
	_mana.fill = Color("3f7fd6")
	_mana.tooltip_text = ""

	var kinds: Array = [] if cls_id == "elementalist" else core_kinds(sim, cls_id)
	_core.visible = not kinds.is_empty() or cls_id == "elementalist"
	_core2.visible = kinds.size() > 1
	var right: float = LEFT_W - 9
	if cls_id == "elementalist":

		var on: Array = []
		for b: String in ATTUNE:
			on.append(st["buffs"].has(b))
		_core.set_multi(on, ATTUNE_COL, st["buffs"].has("prismatic"))
		_core.position = Vector2(roundf((LEFT_W - _core.size.x) * 0.5), 136)
		_core.tooltip_text = ""
		right = _core.position.x - 5
	else:
		var pips: Array = [_core, _core2]
		for i in mini(2, kinds.size()):
			var k: String = kinds[i]
			var pc: CorePips = pips[i]
			var cmax: int = sim.buff_max(k)
			var cnow: int = int(st["buffs"][k][1]) if st["buffs"].has(k) else 0
			var pcol: Color = CORE_RES[k][0]
			if k == "glow":
				pcol = GLOW_COL.get(sim.aura_cur(), pcol)
				if st["buffs"].has("dragonform"):
					cnow = cmax
					pcol = Color("ffd070")
			pc.set_state(cnow, cmax, pcol)
			pc.position = Vector2(roundf((LEFT_W - pc.size.x) * 0.5) + (i * (pc.size.x + 6) - (kinds.size() - 1) * (pc.size.x + 6) * 0.5), 136)
			pc.tooltip_text = ""
			right = pc.position.x - 5
	_mana.size.x = right - 9
	_xp.tooltip_text = ""

	var gcd_total: int = maxi(1, Defs.GLOBAL_COOLDOWN_MS * (10000 - int(hs["cdr_bp"])) / 10000)
	var gcd: float = float(st["gcd"]) / float(gcd_total)
	var swing: float = float(st["h_ch"]) / maxf(1.0, float(hs["atk_need"]))
	var fighting: bool = str(st["phase"]) == "fight"
	var bar: Array = sim.ability_slots()
	for i in _ab_slots.size():
		var id: String = bar[i]
		var slot: AbilitySlot = _ab_slots[i]
		var stone: Variant = sim.stone_at(i)
		var lk: int = 0 if sim.slot_open(i) else int(Defs.STONE_SLOT_LVL[i])
		if slot.locked_lvl != lk:
			slot.locked_lvl = lk
			slot.queue_redraw()
		if lk > 0:
			slot.set_state("", 0.0, true)
			slot.tooltip_text = L.t("stone_slot_locked_at", [lk])
		elif id == "" and stone != null and Defs.ABILITIES.has(str(stone["sg"])):

			var sg: String = str(stone["sg"])
			slot.basic = false
			slot.set_state(sg, 0.0, false)
			slot.tooltip_text = "%s\n%s" % [L.ab(sg), L.stone_block(sim, sg)]
		elif id == "":
			slot.set_state("", 0.0, true)
			slot.tooltip_text = ""
		else:
			var ab: Dictionary = Defs.ABILITIES[id]
			slot.basic = str(ab["kind"]) == "basic"
			var total: int = sim.ability_cd_total(id)
			var frac: float = float(sim.ability_cd(id)) / float(total) if total > 0 else 0.0
			var active: bool = str(st["chan"].get("id", "")) == id or st["sum"].has(id)
			for b: Variant in ab.get("buffs", []):
				var sid: String = str(b[0]) if b is Array else str(b)
				if st["buffs"].has(sid) and not Defs.BUFFS[sid].get("res", false) and int(Defs.BUFFS[sid].get("max", 1)) <= 1:
					active = true

			var left_ms: int = sim.ability_cd(id) * 10000 / maxi(1, int(hs["cd_rate_bp"]))
			slot.set_state(id, frac, int(st["mana"]) >= sim.ability_cost(id) and sim._ult_kind_ok(str(ab["kind"])), active, left_ms, gcd if fighting else 0.0, swing if fighting else 1.0)
			slot.tooltip_text = "%s  (%s, Lv %d)" % [L.ab(id), L.t("abk_" + str(ab["kind"])), sim.ability_base_level(id)]
	var pd: Array = sim.potion_def()
	_potion.set_state(int(st["pot_tier"]), int(st["potions"]), float(st["pot_cd"]) * Defs.TICK_MS / float(pd[5]), int(st["pot_hot"]) > 0, int(st["pot_cd"]) * Defs.TICK_MS)
	_potion.tooltip_text = L.t("tip_potion", [L.x(str(pd[6])), int(st["potions"]), sim.max_potions(), int(st["pot_at"])]) if int(st["pot_at"]) > 0\
	else L.t("tip_potion_off", [L.x(str(pd[6])), int(st["potions"]), sim.max_potions()])
	var debuffs: Array = []
	var debuff_tip: = ""
	for sid: String in st["hfx"]:
		var es: Dictionary = DeskData.ESTATUS[sid]
		debuffs.append([sid, snappedf(float(st["hfx"][sid][0]) / maxf(1.0, float(es["ms"])), 0.05), int(st["hfx"][sid][1])])
		debuff_tip += ("\n" if debuff_tip != "" else "") + L.estatus_tip(sid)

	var eid: String = sim.elixir_id()
	_status.set_items(debuffs)
	_status.tooltip_text = debuff_tip

	var blist: Array = []
	var bseen: = {}
	for bid: String in st["buffs"]:
		if not BuffRow.shown(bid):
			continue
		var cur: Array = st["buffs"][bid]
		var left: int = int(cur[0])
		var full: int = int(_buff_full.get(bid, 0))
		if full <= 0:
			full = maxi(left, int(Defs.BUFFS[bid].get("ms", 0)))
		elif left > int(_buff_last.get(bid, -1)):
			full = left
		_buff_full[bid] = full
		_buff_last[bid] = left
		bseen[bid] = true
		blist.append([bid, left, full, int(cur[1]), int(cur[2]) if cur.size() > 2 else 1])
	for old: String in _buff_full.keys():
		if not bseen.has(old):
			_buff_full.erase(old)
			_buff_last.erase(old)

	var bx: float = 10.0 + (_xp2_badge.size.x + 4.0 if _xp2_badge.visible else 0.0)
	_buffs.max_shown = 5 if _xp2_badge.visible else BuffRow.MAX_SHOWN
	_buffs.position.x = bx
	_buffs.set_items(blist)

	var row1: float = LEFT_H + 4.0
	var has_elx: bool = sim.elixir_id() != ""
	_elixir.position = Vector2(bx + (_buffs.size.x + 3.0 if not blist.is_empty() else 0.0), row1 + (BuffRow.ICON - ElixirChip.ICON) * 0.5)
	_status.position.y = row1 + (BuffRow.ICON + 4.0 if not blist.is_empty() or has_elx or _xp2_badge.visible else 0.0)
	var e_left: int = sim.elixir_left()
	_elixir.set_state(eid, float(e_left) / float(sim.elixir_total()), e_left < 5 * 60 * Defs.TICKS_PER_SEC, MenuPanel.elixir_clock(e_left) if eid != "" else "")
	if eid != "":
		_elixir.tooltip_text = L.t("tip_elixir", [L.t("elixir_" + eid), MenuPanel.elixir_line(eid), MenuPanel.elixir_clock(e_left)])
	_keys.text = str(sim.keys())
	_keys.add_theme_color_override("font_color", UITheme.DIFF[sim.difficulty()] if sim.keys() > 0 else UITheme.TEXT_DIM)
	_key_icon.modulate = Color.WHITE if sim.keys() > 0 else Color(0.6, 0.6, 0.6, 0.7)

	UiFx.roll_number(_gold, int(h["gold"]))

	var zone: int = st["zone"]
	_zone.text = L.zone(zone)
	var inf: Array = Defs.infusion(zone, int(st["depth"]), sim.difficulty())
	_inf.visible = int(inf[1]) > 0
	var waves: int = sim.cur_waves()
	var wave: int = clampi(int(st["wave"]), 1, waves)
	var cleared: bool = str(st["phase"]) == "done"

	var diff: int = sim.difficulty()
	_zone.add_theme_color_override("font_color", UITheme.DIFF[diff])
	var stage_word: String = L.t("stage") if diff == 0 else L.t("diff_" + str(Defs.DIFFICULTIES[diff]["id"]))
	_wave.text = L.t("depth_done", [stage_word, zone, int(st["depth"])]) if cleared else L.t("depth_wave", [stage_word, zone, int(st["depth"]), wave, waves])

	var cor: bool = sim.corrupted()
	if cor:
		_wave.text = L.t("depth_corrupt", [stage_word, zone, int(st["depth"]), wave, waves])
	_wave.add_theme_color_override("font_color", UITheme.CORRUPT if cor else UITheme.TEXT)
	if sim.is_uber():

		_zone.text = L.t("uber")
		_zone.add_theme_color_override("font_color", UITheme.UBER)
		_wave.text = L.t("uber_done", [L.t("uber_" + str(st["uber"]))]) if cleared else L.t("uber_" + str(st["uber"]))
		_inf.visible = false
	_stage.text = "" if sim.is_uber() else "%d-%d" % [zone, int(st["depth"])]
	_wave.tooltip_text = L.t("corrupt_stage_tip", [Defs.CORRUPT_STAT_PCT - 100]) if cor else ""
	var endless: bool = sim.is_endless()
	if endless:

		var en: int = int(st["endless"])
		_zone.text = UITheme.endless_name(en)
		_zone.add_theme_color_override("font_color", UITheme.endless_col(en))
		_wave.text = L.t("endless_done", [en]) if cleared else L.t("endless_wave", [en, wave, waves])
		_stage.text = "E-%d" % en
		_inf.visible = not sim.endless_mods().is_empty()

		var e_tips: Array = [L.t("endless_stage", [en]), L.t("endless_mods_tip")]
		for m3: String in sim.endless_mods() + sim.abyss_mods():
			e_tips.append("%s: %s" % [L.t("trait_" + m3), L.t("trait_%s_tip" % m3)])
		if sim.endless_curse() != "":
			e_tips.append("%s: %s" % [L.t("curse_" + sim.endless_curse()), L.t("curse_tip", [_curse_text(sim)])])
		_zone.tooltip_text = "\n".join(PackedStringArray(e_tips))
		_stage.tooltip_text = _zone.tooltip_text
		_stage.mouse_filter = Control.MOUSE_FILTER_PASS
	else:
		_zone.tooltip_text = ""
		_stage.tooltip_text = ""

	if _inf.visible and endless:
		var wave_we: float = UITheme.font_body.get_string_size(_wave.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		var mod_names: Array = []
		var mod_tips: Array = []
		var am: Array = sim.abyss_mods()
		for m2: String in sim.endless_mods() + am:

			if am.is_empty() or am.has(m2):
				mod_names.append(L.t("trait_" + m2))
			mod_tips.append("%s: %s" % [L.t("trait_" + m2), L.t("trait_%s_tip" % m2)])
		if sim.endless_curse() != "":

			mod_names.append(L.t("curse_" + sim.endless_curse()))
			mod_tips.append("%s: %s" % [L.t("curse_" + sim.endless_curse()), L.t("curse_tip", [_curse_text(sim)])])
		_inf.text = " · ".join(PackedStringArray(mod_names))
		_inf.position = Vector2(12.0 + wave_we + 12.0, 29.0)
		_inf.add_theme_color_override("font_color", UITheme.endless_col(int(st.get("endless", 0))))
		_inf.tooltip_text = L.t("endless_mods_tip") + "\n" + "\n".join(PackedStringArray(mod_tips))
	elif _inf.visible:
		var wave_w: float = UITheme.font_body.get_string_size(_wave.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		_inf.text = "+%d%% %s" % [int(inf[1]), L.t("dt_" + str(inf[0]))]

		_inf.position = Vector2(12.0 + wave_w + 12.0, 29.0)
		_inf.add_theme_color_override("font_color", World.TYPE_COLORS.get(str(inf[0]), Color.WHITE))
		_inf.tooltip_text = L.t("inf_tip", [int(inf[1]), L.t("dt_" + str(inf[0])), L.t("dt_" + str(inf[0]))])
	var stage: Dictionary = Defs.stage(zone, int(st["depth"]))
	var pw: float = (BAR_ZONE_W - (waves - 1) * 3.0) / waves
	for i in _pips.size():
		_pips[i].visible = i < waves
		if i >= waves:
			continue
		_pips[i].position.x = 10.0 + i * (pw + 3.0)
		_pips[i].size.x = pw
		var done: bool = cleared or i < wave - 1
		var cur: bool = not cleared and i == wave - 1

		var special: bool = i == waves - 1 and not stage["boss"].is_empty()
		var col: = UITheme.BORDER_HI if done else (UITheme.GOLD if cur else UITheme.BG_RAISED)
		if special and not done:
			var sc: Color = World.MINI_COL if stage["mini"] else World.BOSS_COL
			col = sc.darkened(0.35) if not cur else sc
		if cor and i == waves - 1 and not done:

			col = UITheme.CORRUPT.darkened(0.35) if not cur else UITheme.CORRUPT
		_pips[i].color = col
	var mode: int = auto_mode(st)
	for b: Button in [_auto, _clear_auto]:
		b.text = "%s:  %s" % [L.t("auto"), L.t(["off", "auto_rerun", "auto_adv"][mode])]
		for cname: String in ["font_color", "font_pressed_color", "font_hover_color", "font_hover_pressed_color", "font_focus_color"]:
			b.add_theme_color_override(cname, [UITheme.BAD, UITheme.GOLD, UITheme.GREEN][mode])

	var pile: int = st["loot"].size()
	_loot.visible = pile > 0
	_loot.count = pile
	_loot.full = pile >= sim.loot_cap()

	var best_rank: = -1
	var best_col: = Color(0, 0, 0, 0)
	for it: Dictionary in st["loot"]:
		var rk: int = 9 if it.has("kon") else (int(it["rar"]) * 2 + (1 if it.get("aby", false) else 0))
		if rk > best_rank:
			best_rank = rk
			best_col = UITheme.item_color(it)
	_loot.tint = best_col if best_rank >= Defs.Rarity.LEGENDARY * 2 else Color(0, 0, 0, 0)
	_loot.position.y = 50.0 if _boss_box.visible else LOOT_Y

	var done: bool = str(st["phase"]) == "done"


	var blocked: bool = sim.key_blocked()
	var waiting: bool = str(st["phase"]) == "nokey"
	_clear.visible = done or waiting
	_clear_title.add_theme_color_override("font_color", UITheme.BAD if waiting else UITheme.GOLD)
	_clear_rerun.text = L.t("nokey_mini", [zone, Defs.MINI_DEPTH]) if blocked else L.t("clear_rerun")
	_clear_rerun.tooltip_text = L.t("nokey_mini_tip") if blocked else ""
	_clear_stats.visible = done
	_clear_sum.visible = waiting
	if waiting:
		_clear_title.text = L.t("nokey_title")
		_clear_sum.text = L.t("nokey_sum")
		_clear_tags.set_items([])
		_clear_info.text = L.t("nokey_info", [zone, Defs.MINI_DEPTH])
		_clear_info.add_theme_color_override("font_color", UITheme.TEXT_DIM)
		_clear_rerun.disabled = false
		_clear_next.disabled = not sim.can_next()
		_clear_next.text = L.t("clear_next")
		_clear_next.tooltip_text = ""
	if done:
		var last: Dictionary = st["last"]
		_clear_title.text = L.t("clear_title", [zone, int(st["depth"])]) if not last.has("uber") else L.t("uber_done", [L.t("uber_" + str(last["uber"]))])

		var tags: Array = []
		if last.get("first", false):
			tags.append([L.t("clear_first"), UITheme.GREEN])
		elif last.get("best", false):
			tags.append([L.t("clear_record"), UITheme.GOLD])
		if last.get("cor", false):
			tags.append([L.t("clear_corrupt"), UITheme.CORRUPT])
		_clear_tags.set_items(tags)
		_clear_stats.set_items(clear_tiles(last, zone, int(st["depth"])))
		var can_next: bool = sim.can_next()

		var next_key: bool = can_next and int(st["depth"]) + 1 == Defs.DEPTHS_PER_ZONE
		_clear_next.disabled = not can_next or (next_key and sim.keys() < 1)
		_clear_next.text = L.t("clear_next_key") if next_key else L.t("clear_next")
		_clear_next.tooltip_text = L.t("clear_next_key_tip", [sim.keys()]) if next_key else ""
		_clear_rerun.disabled = false
		var secs: int = (int(st["phase_t"]) + Defs.TICKS_PER_SEC - 1) / Defs.TICKS_PER_SEC

		var fresh: bool = can_next and bool(last.get("first", false))
		var nz: int = zone if int(st["depth"]) < Defs.DEPTHS_PER_ZONE else zone + 1
		var nd: int = int(st["depth"]) + 1 if int(st["depth"]) < Defs.DEPTHS_PER_ZONE else 1
		var adv_to: Array = sim.advance_target()
		if st["auto"] and not adv_to.is_empty():

			var for_key: bool = int(adv_to[1]) == Defs.MINI_DEPTH and int(adv_to[1]) != int(st["depth"]) + 1
			_clear_info.text = L.t("clear_wait_key" if for_key else "clear_wait_adv", [int(adv_to[0]), int(adv_to[1]), secs])
			fresh = true
		elif st["auto"] and st.get("adv", false) and int(st.get("adv_hold", 0)) > 0:
			_clear_info.text = L.t("clear_wait_hold", [int(st["adv_hold"]), secs])
		elif st["auto"]:
			_clear_info.text = L.t("clear_wait_new", [nz, nd, secs]) if fresh else L.t("clear_wait", [secs])
		elif fresh:
			_clear_info.text = L.t("clear_choose_new", [nz, nd])
		elif can_next:
			_clear_info.text = L.t("clear_choose")
		elif sim.diff_open(sim.difficulty() + 1):

			_clear_info.text = L.t("clear_last_diff", [L.t("diff_" + str(Defs.DIFFICULTIES[sim.difficulty() + 1]["id"]))])
		else:
			_clear_info.text = L.t("clear_last")
		_clear_info.add_theme_color_override("font_color", UITheme.GREEN if fresh else UITheme.TEXT_DIM)

		var gate: int = sim.next_gate()
		if gate > 0:
			_clear_info.text = L.t("clear_gate_lv", [gate_name(zone, sim.difficulty()), gate, int(st["hero"]["lvl"])])
			_clear_info.add_theme_color_override("font_color", UITheme.GOLD)
			_clear_next.tooltip_text = _clear_info.text
		if blocked and (adv_to.is_empty() or not st["auto"]):
			_clear_info.text = L.t("nokey_done", [zone, Defs.MINI_DEPTH])
			_clear_info.add_theme_color_override("font_color", UITheme.BAD)
		if sim.is_endless():

			var en: int = int(st["endless"])
			_clear_title.text = L.t("endless_done", [en])
			_clear_next.text = L.t("clear_next")
			_clear_next.tooltip_text = ""
			_clear_next.disabled = not can_next
			var en_fresh: bool = bool(last.get("first", false)) and can_next
			if st["auto"] and not adv_to.is_empty():
				_clear_info.text = L.t("endless_wait_adv", [en + 1, secs])
				en_fresh = true
			elif st["auto"] and st.get("adv", false) and int(st.get("adv_hold", 0)) > 0:
				_clear_info.text = L.t("clear_wait_hold", [int(st["adv_hold"]), secs])
			elif st["auto"]:
				_clear_info.text = L.t("endless_wait_new", [en + 1, secs]) if en_fresh else L.t("clear_wait", [secs])
			elif en_fresh:
				_clear_info.text = L.t("endless_choose_new", [en + 1])
			elif can_next:
				_clear_info.text = L.t("clear_choose")
			else:
				_clear_info.text = L.t("endless_last")
			_clear_info.add_theme_color_override("font_color", UITheme.GREEN if en_fresh else UITheme.TEXT_DIM)
	if done or waiting:
		_layout_clear_head()

	_toast.position.y = 22.0 if (done or waiting) else 100.0
	var dead: bool = str(st["phase"]) == "dead"
	_dead.visible = dead
	_dead_log.visible = dead and clog != null and not clog.deaths.is_empty()
	if _dead_log.visible:
		_dead_log.text = L.t("dead_log")
		_dead_log.tooltip_text = ""
		_dead_log.position = Vector2(_dead.position.x + (_dead.size.x - _dead_log.size.x) * 0.5, _dead.position.y + 26.0)
	if dead:
		var revive_s: int = (int(st["phase_t"]) + Defs.TICKS_PER_SEC - 1) / Defs.TICKS_PER_SEC
		var by: String = str(st.get("slain", ""))
		if by == "":
			_dead.text = L.t("revive_in", [revive_s])
		else:
			_dead.text = L.t("slain_by", [L.mob(by) if Defs.MOBS.has(by) else L.estatus(by), revive_s])
	var cap: int = sim.inv_cap()
	var full: bool = st["inv"].size() >= cap

	var any_open: = false
	for wid: String in _active:
		if wid != "dev":
			any_open = true
	var todo: bool = sim.skill_points_free() > 0 or (sim.paragon_points_free() > 0) or sim.life_any_learnable() or full
	_btns["menu"].set_state(any_open, "", UITheme.TEXT, todo)
	_mail.set_count(sim.mail_unclaimed())
	_mail.tooltip_text = ""

	var st_w: float = 0.0
	if _stage.text != "":
		st_w = _stage.get_theme_font("font").get_string_size(_stage.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x + 6.0
	var z_w: float = _zone.get_theme_font("font").get_string_size(_zone.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x + 2.0
	_zone.size.x = minf(z_w, BAR_ZONE_W - st_w)
	_stage.position.x = _zone.position.x + _zone.size.x + 6.0
	_stage.size.x = maxf(0.0, st_w)

	var ztip: String = _wave.text
	if _inf.visible:
		ztip += "\n" + _inf.tooltip_text
	if _wave.tooltip_text != "":
		ztip += "\n" + _wave.tooltip_text
	_zone.tooltip_text = ztip
	_layout_bar()
	_bag.text = L.t("backpack_n", [st["inv"].size(), cap])
	_bag.add_theme_color_override("font_color", UITheme.BAD if full else UITheme.TEXT_DIM)



	var top: Dictionary = {}
	var top_rank: = 0
	for e: Dictionary in st["enemies"]:
		if int(e["hp"]) <= 0 or e.get("dorm", false):
			continue

		var rank: int = 3 if e["boss"] else (2 if e.get("mini", false) else (1 if e.get("cb", false) else 0))
		if rank > top_rank:
			top = e
			top_rank = rank
	_boss_box.visible = top_rank > 0
	if top_rank > 0:
		var tag: String = L.t("boss") if top_rank == 3 else (L.t("miniboss") if top_rank == 2 else L.t("elite"))
		var bar_col: Color = Color("a32a6b") if top_rank == 3 else (World.MINI_COL.darkened(0.25) if top_rank == 2 else UITheme.ELITE.darkened(0.2))
		var top_name: String = L.enemy(top)
		if top.get("cb", false):

			top_name = L.t("mob_corrupted", [top_name])
			bar_col = UITheme.CORRUPT.darkened(0.3)
		_boss_name.text = "%s  ·  %s  ·  %s" % [tag, top_name, L.t("lvl_short", [int(top["lvl"])])]
		_boss_name.add_theme_color_override("font_color", UITheme.GOLD if top_rank == 3 and not top.get("cb", false) else bar_col.lightened(0.35))
		_boss_bar.fill = bar_col
		if int(top.get("sl", 0)) > 0:

			_boss_bar.fill = Actor.SHIELD_COL.darkened(0.35)
			_boss_bar.set_value(float(top.get("sv", 0)) / float(EndlessData.SH_LAYER), L.t("abyss_shield_bar", [L.num(int(top["sl"])), L.short(EndlessData.SH_LAYER)]))
		else:
			_boss_bar.set_value(float(top["hp"]) / float(top["mhp"]), "%s / %s" % [L.short(int(top["hp"])), L.short(int(top["mhp"]))])

	var aegis: bool = top_rank > 0 and int(top.get("ssh", 0)) > 0
	_aegis_bar.visible = aegis
	_aegis_t.visible = aegis
	if aegis:
		var left: float = sim.shift_aegis_left()
		_aegis_bar.fill = Color("8a5cff") if left > 15.0 else Color("ff4a6a")
		_aegis_bar.set_value(float(top["ssh"]) / float(maxi(1, int(top.get("sshm", 1)))), "%s / %s" % [L.short(int(top["ssh"])), L.short(int(top.get("sshm", 1)))])
		_aegis_t.text = L.t("ss_aegis_bar", [ceili(left)])
		_aegis_t.add_theme_color_override("font_color", Color("e2ccff") if left > 15.0 else Color("ff7a8a"))




var dock_state: Callable
var _dock: Control
var _dock_btns: = {}
var _dock_acc: = 0.0


func _build_dock() -> void :
	_dock = Control.new()
	_dock.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_dock.draw.connect(_draw_dock)
	add_child(_dock)
	for id: String in DOCK_ITEMS:
		if id == "|":
			continue
		var tex_path: String = str(MenuPanel.NAV_ICON.get(id, "icons/ui/hud_opt"))

		if ResourceLoader.exists("res://assets/icons/ui/dock_" + id + ".png"):
			tex_path = "icons/ui/dock_" + id
		var b: = DockBtn.new(Art.tex(tex_path))
		b.id = id
		b.tooltip_text = ""
		b.label = L.t("nav_" + id).to_upper()
		b.base_tip = b.tooltip_text
		var tid: = id
		b.pressed.connect( func() -> void :
			if b.locked:
				Sfx.play("error")
				toast(b.tooltip_text, UITheme.BAD)
				return
			Sfx.play("click")
			tab_requested.emit(tid))
		_dock.add_child(b)
		_dock_btns[id] = b


func _layout_dock() -> void :
	if _dock == null:
		return
	_dock.position = Vector2(0, WORLD_H)
	_dock.size = Vector2(size.x, DOCK_H)
	var n: int = _dock_btns.size()
	var bw: float = clampf(floorf((size.x - 40.0) / (n + 1)), 54.0, 74.0)
	var gap: float = 22.0
	var total: float = n * bw + gap
	var x: float = roundf((size.x - total) * 0.5)
	for id: String in DOCK_ITEMS:
		if id == "|":
			x += gap
			continue
		var b: Control = _dock_btns[id]
		b.position = Vector2(x, 3)
		b.size = Vector2(bw, DOCK_H - 6)
		x += bw
	_dock.queue_redraw()


func _draw_dock() -> void :


	var w: float = _dock.size.x
	var h: float = _dock.size.y
	var top: = Color("141c33")
	var low: = Color("060912")
	UITheme.polyc(_dock, PackedVector2Array([Vector2.ZERO, Vector2(w, 0), Vector2(w, h), Vector2(0, h)]), PackedColorArray([top, top, low, low]))
	_dock.draw_texture_rect(UITheme.grain(), Rect2(Vector2(0, 3), Vector2(w, h - 3)), true, Color(1, 1, 1, 0.05))
	var m: float = w * 0.5
	_dock.draw_rect(Rect2(0, 0, w, 3), Color(0, 0, 0, 0.85))

	for row: Array in [[0.6, UiMetal.GOLD_LIGHT, 0.85], [1.5, UiMetal.GOLD_MID, 0.9], [2.3, UiMetal.GOLD_DARK, 0.9]]:
		var y: float = row[0]
		var gc: = Color(row[1], row[2])
		var cl: = Color(row[1], row[2] * 0.3)
		UITheme.polyc(_dock, PackedVector2Array([Vector2(0, y), Vector2(m, y), Vector2(m, y + 0.9), Vector2(0, y + 0.9)]), PackedColorArray([cl, gc, gc, cl]))
		UITheme.polyc(_dock, PackedVector2Array([Vector2(m, y), Vector2(w, y), Vector2(w, y + 0.9), Vector2(m, y + 0.9)]), PackedColorArray([gc, cl, cl, gc]))
	var sh0: = Color(0, 0, 0, 0.45)
	var sh1: = Color(0, 0, 0, 0)
	UITheme.polyc(_dock, PackedVector2Array([Vector2(0, 3), Vector2(w, 3), Vector2(w, 9), Vector2(0, 9)]), PackedColorArray([sh0, sh0, sh1, sh1]))

	UiMetal.bar_gems(_dock, Vector2(m - 26.0, 1.6), Vector2(m + 26.0, 1.6), 1.4, [0.5], Color("b01c30"), 4.0, 20.0)

	var sep_x: = -1.0
	var prev: Control = null
	for id: String in DOCK_ITEMS:
		if id == "|":
			if prev != null:
				sep_x = prev.position.x + prev.size.x + 11.0
			continue
		prev = _dock_btns[id]
	if sep_x > 0.0:
		var c0: = Color(UITheme.BORDER_HI, 0.0)
		var c1: = Color(UITheme.BORDER_HI, 0.85)
		UITheme.polyc(_dock, PackedVector2Array([Vector2(sep_x - 0.6, 8), Vector2(sep_x + 0.6, 8), Vector2(sep_x + 0.6, h * 0.5), Vector2(sep_x - 0.6, h * 0.5)]), PackedColorArray([c0, c0, c1, c1]))
		UITheme.polyc(_dock, PackedVector2Array([Vector2(sep_x - 0.6, h * 0.5), Vector2(sep_x + 0.6, h * 0.5), Vector2(sep_x + 0.6, h - 8), Vector2(sep_x - 0.6, h - 8)]), PackedColorArray([c1, c1, c0, c0]))
		var sc: = Vector2(sep_x, h * 0.5 - 4.0)
		UiMetal.gem_inlay(_dock, sc, 2.8, 4.2, Color("b01c30"))
	_dock.draw_line(Vector2(0, h - 0.5), Vector2(w, h - 0.5), Color(0, 0, 0, 0.9), 1.0)


func _process(delta: float) -> void :
	_process_dock(delta)


func _process_dock(delta: float) -> void :
	_dock_acc += delta
	if _dock_acc < 0.25 or not dock_state.is_valid():
		return
	_dock_acc = 0.0
	for id: String in _dock_btns:
		var st: Array = dock_state.call(id)
		var db: DockBtn = _dock_btns[id]
		db.set_state(bool(st[0]), str(st[1]), st[2], bool(st[3]))
		var lk: bool = st.size() > 4 and bool(st[4])
		if lk != db.locked:
			db.locked = lk
			db.tooltip_text = str(st[5]) if lk else db.base_tip
			db.queue_redraw()


class DockBtn:
	extends Control
	signal pressed
	var id: = ""
	var icon: Texture2D
	var label: = ""
	var active: = false
	var badge: = ""
	var badge_col: = UITheme.TEXT
	var mark: = false
	var locked: = false
	var base_tip: = ""
	var _hover: = false
	var _t: = 0.0
	var _sheen: = 0.0

	func _init(tex: Texture2D) -> void :
		icon = tex
		set_process(false)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func set_state(a: bool, b: String, c: Color, m: bool) -> void :
		if a != active or b != badge or c != badge_col or m != mark:
			active = a
			badge = b
			badge_col = c
			mark = m
			queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			pressed.emit()
			accept_event()

	func _process(delta: float) -> void :
		_t += delta
		if _hover and _sheen < 1.0:
			_sheen = minf(1.0, _sheen + delta * 2.2)
		elif not _hover:
			_sheen = 0.0
		queue_redraw()
		if not _hover and not active:
			set_process(false)

	func _draw() -> void :
		if (_hover or active) and not is_processing():
			set_process(true)

		var c: = Vector2(size.x * 0.5, 21.0)
		_draw_poly(_shield_pts(c, 15.5, 0.0), _shield_pts(c, 15.5, 3.0), 1.0)
		_draw_label_badge()

	func _lock_at(lc: Vector2) -> void :
		draw_arc(lc + Vector2(0, -4), 4.0, PI, TAU, 10, Color.BLACK, 4.0, true)
		draw_arc(lc + Vector2(0, -4), 4.0, PI, TAU, 10, UITheme.GOLD, 1.8, true)
		draw_rect(Rect2(lc.x - 6, lc.y - 4, 12, 9), Color.BLACK)
		draw_rect(Rect2(lc.x - 5, lc.y - 3, 10, 7), UITheme.GOLD)

	func _metal_cols() -> Array:
		if locked:
			return [Color("15161c"), Color("34363f"), Color("6a6c78")]
		if active:
			return [UiMetal.GOLD_DARK, Color("e0b055"), Color("fff2c4")]
		if _hover:
			return [UiMetal.GOLD_DARK, Color("c79a48"), UiMetal.GOLD_LIGHT]
		return [Color("2a1d0c"), Color("8a6630"), Color("d9b46a")]


	func _shield_pts(c: Vector2, r: float, inset: float) -> PackedVector2Array:
		var w: float = r - inset
		var top: float = c.y - r + inset
		var pts: = PackedVector2Array([Vector2(c.x - w, top), Vector2(c.x - w * 0.35, top - 1.5 + inset * 0.3), Vector2(c.x, top + 1.5), Vector2(c.x + w * 0.35, top - 1.5 + inset * 0.3), Vector2(c.x + w, top)])
		var by: float = c.y + r * 0.15
		var tip: float = c.y + r + 1.0 - inset * 1.25
		for i in 9:
			var t: float = float(i) / 8.0
			pts.append(Vector2(c.x + w * (1.0 - t), lerpf(by, tip, sin(t * PI * 0.5))))
		for i in range(1, 9):
			var t: float = float(i) / 8.0
			pts.append(Vector2(c.x - w * t, lerpf(tip, by, 1.0 - cos(t * PI * 0.5))))
		return pts


	func _draw_poly(outer: PackedVector2Array, inner: PackedVector2Array, icon_k: float = 0.8) -> void :
		var lift: float = 1.5 if _hover and not locked else 0.0
		var off: = Vector2(0, - lift)
		for i in outer.size():
			outer[i] += off
			inner[i] += off
		var bb: = Rect2(inner[0], Vector2.ZERO)
		for pt: Vector2 in inner:
			bb = bb.expand(pt)
		var c: Vector2 = bb.get_center()
		var pulse: float = 0.5 + 0.5 * sin(_t * 2.6)
		if active:
			UiFx.glow_at(self, c, 32.0, Color(UITheme.GOLD, 0.25 + 0.12 * pulse))
		var sh: = PackedVector2Array()
		for pt: Vector2 in outer:
			sh.append(pt + Vector2(0, 2.5 + lift))
		UITheme.poly(self, sh, Color(0, 0, 0, 0.5))
		var t0: = Color("04060c")
		var t1: = Color("1d2848")
		var cols: = PackedColorArray()
		var y0: float = c.y - 18.0
		for pt: Vector2 in inner:
			cols.append(t0.lerp(t1, clampf((pt.y - y0) / 36.0, 0.0, 1.0)))
		UITheme.polyc(self, inner, cols)

		var is_: float = bb.size.x * icon_k

		var nudge: float = -3.0 if id == "stash" else 0.0
		var ir: = Rect2(c - Vector2(is_, is_) * 0.5 + Vector2(0, 1.0 + nudge), Vector2(is_, is_))
		if not locked:
			UiFx.glow_at(self, c + Vector2(0, 1), 13.0, Color("ffb35a", 0.5 if active else (0.3 if _hover else 0.12)))
		var m: = Color.WHITE if _hover or active else Color(0.88, 0.86, 0.83)
		if locked:
			m = Color(0.3, 0.3, 0.34, 0.85)
		var uvs: = PackedVector2Array()
		var uvs_sh: = PackedVector2Array()
		for pt: Vector2 in inner:
			uvs.append((pt - ir.position) / ir.size)
			uvs_sh.append((pt - ir.position - Vector2(0.6, 1.2)) / ir.size)
		UITheme.polyc(self, inner, PackedColorArray([Color(0, 0, 0, 0.5)]), uvs_sh, icon)
		UITheme.polyc(self, inner, PackedColorArray([m]), uvs, icon)
		var mc: Array = _metal_cols()
		var n: int = outer.size()
		for i in n:
			var p0: Vector2 = outer[i]
			var p1: Vector2 = outer[(i + 1) % n]
			var q0: Vector2 = inner[i]
			var q1: Vector2 = inner[(i + 1) % n]
			var nrm: Vector2 = (p1 - p0).orthogonal().normalized()
			if nrm.dot((p0 + p1) * 0.5 - c) < 0.0:
				nrm = - nrm
			UITheme.poly(self, PackedVector2Array([p0, p1, q1, q0]), UiMetal.shade(nrm, mc[0], mc[1], mc[2]))
		draw_polyline(outer + PackedVector2Array([outer[0]]), Color(0, 0, 0, 0.9), 1.0, true)
		draw_polyline(inner + PackedVector2Array([inner[0]]), Color(0, 0, 0, 0.7), 1.0, true)
		if _hover and not locked and _sheen < 1.0:
			var k: int = int(_sheen * n) % n
			draw_line(outer[k], outer[(k + 1) % n], Color(1, 1, 1, 0.6 * (1.0 - _sheen)), 1.5, true)
		if active:
			var top_pt: Vector2 = outer[0]
			for pt: Vector2 in outer:
				if pt.y < top_pt.y:
					top_pt = pt
			UiMetal.rivet(self, top_pt + Vector2(0, -1.0), 2.0, Color("ffd27a"))
		if locked:
			_lock_at(c + Vector2(12.0, 10.0))

	func _draw_label_badge() -> void :
		if label != "":
			var f: Font = UITheme.caps_font()
			var fs: = 9
			var tw: float = f.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
			if tw > size.x - 4.0:
				fs = 8
				tw = f.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
			var col: Color = UITheme.GOLD if active else (UITheme.TEXT if _hover else UITheme.TEXT_DIM)
			if locked:
				col = Color(UITheme.TEXT_DIM, 0.55)
			UITheme.draw_fit(self, f, Vector2(roundf((size.x - tw) * 0.5), size.y + 0.5), label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(0, 0, 0, 0.8))
			UITheme.draw_fit(self, f, Vector2(roundf((size.x - tw) * 0.5), size.y - 0.5), label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)
		if mark and not locked:

			UITheme.draw_alert(self, Vector2(size.x * 0.5 + 15.0, 8.0), badge)
		elif badge != "":
			var bf: = UITheme.font_bold
			var bp: = Vector2(size.x * 0.5 + 13.0, 15)
			UITheme.draw_fit_outline(self, bf, bp, badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, 4, Color.BLACK)
			UITheme.draw_fit(self, bf, bp, badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, badge_col)




class HeroPanel:
	extends Control
	signal log_clicked
	signal hero_clicked
	var hud: Hud
	var cls: = "knight"
	var _t: = 0.0
	const R: = 30.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_PASS
		set_process(true)

	func _process(delta: float) -> void :
		_t += delta
		queue_redraw()

	func _pc() -> Vector2:
		return Vector2(48, 40)

	func _oc() -> Vector2:
		return Vector2(size.x - 52, 40)

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			if ev.position.distance_to(_oc()) <= R + 6:
				log_clicked.emit()
				accept_event()
			elif ev.position.distance_to(_pc()) <= R + 6:
				hero_clicked.emit()
				accept_event()

	func _get_tooltip(at: Vector2) -> String:
		if hud == null:
			return ""
		if at.distance_to(_oc()) <= R + 8:
			var t: String = L.t("hp_log_tip")
			return "%s\n%s\n%s" % [hud._hp.text, hud._mana.tooltip_text, t]
		if at.distance_to(_pc()) <= R + 8:
			return hud._xp_tip
		return ""

	static func circle(c: Vector2, r: float, n: int = 56) -> PackedVector2Array:
		var p: = PackedVector2Array()
		for i in n:
			var a: float = TAU * i / n
			p.append(c + Vector2(cos(a), sin(a)) * r)
		return p

	func _ring(c: Vector2, r: float, w: float, frac: float, col: Color, back: Color) -> void :
		draw_arc(c, r, 0.0, TAU, 64, back, w, true)
		if frac > 0.002:
			draw_arc(c, r, - PI * 0.5, - PI * 0.5 + TAU * clampf(frac, 0.0, 1.0), maxi(8, int(64 * frac)), col, w, true)
			var tip: Vector2 = c + Vector2(cos( - PI * 0.5 + TAU * frac), sin( - PI * 0.5 + TAU * frac)) * r
			UiFx.glow_at(self, tip, w * 2.2, Color(col.lightened(0.4), 0.55))


	func _bubbles(c: Vector2, r: float, frac: float) -> void :
		if frac <= 0.05:
			return
		var ly: float = c.y + r - 2.0 * r * clampf(frac, 0.0, 1.0)
		for i in 7:
			var sp: float = 7.0 + float(i % 3) * 3.0
			var x: float = c.x - r * 0.6 + float((i * 37) % 100) / 100.0 * r * 1.2 + sin(_t * 1.3 + i) * 1.5
			var y: float = c.y + r - fmod(_t * sp + i * 13.0, r * 2.0)
			if y < ly + 2.0:
				continue
			if (Vector2(x, y) - c).length() > r - 3.0:
				continue
			var br: float = 0.8 + float(i % 3) * 0.45
			draw_circle(Vector2(x, y), br, Color(1, 0.78, 0.7, 0.3))
			draw_circle(Vector2(x - br * 0.3, y - br * 0.3), br * 0.4, Color(1, 1, 1, 0.45))

	func _liquid(c: Vector2, r: float, frac: float, top: Color, bottom: Color, wave: float) -> void :
		if frac <= 0.001:
			return
		var ly: float = c.y + r - 2.0 * r * clampf(frac, 0.0, 1.0)
		var poly: = PackedVector2Array()
		var steps: = 18
		for i in steps + 1:
			var x: float = c.x - r - 2 + (2 * r + 4) * i / steps
			poly.append(Vector2(x, ly + sin(_t * 2.4 + x * 0.16) * wave))
		poly.append(Vector2(c.x + r + 4, c.y + r + 4))
		poly.append(Vector2(c.x - r - 4, c.y + r + 4))
		var cut: Array = Geometry2D.intersect_polygons(circle(c, r), poly)
		for pg: PackedVector2Array in cut:
			var cols: = PackedColorArray()
			for pt: Vector2 in pg:
				cols.append(top.lerp(bottom, clampf((pt.y - (c.y - r)) / (2 * r), 0.0, 1.0)))
			UITheme.polyc(self, pg, cols)


	func _channel(c: Vector2, r: float, w: float, frac: float, col: Color) -> void :
		draw_arc(c, r, 0.0, TAU, 72, Color(0.02, 0.025, 0.04), w + 1.0, true)
		draw_arc(c, r + w * 0.5 - 0.5, 0.0, TAU, 72, Color(1, 1, 1, 0.05), 1.0, true)
		if frac > 0.002:
			var f: float = clampf(frac, 0.0, 1.0)
			var a0: float = - PI * 0.5
			var a1: float = a0 + TAU * f
			var seg: int = maxi(8, int(72 * f))
			draw_arc(c, r, a0, a1, seg, col.darkened(0.25), w, true)
			draw_arc(c, r - w * 0.18, a0, a1, seg, col, w * 0.55, true)
			draw_arc(c, r - w * 0.3, a0, a1, seg, Color(col.lightened(0.55), 0.8), 1.0, true)
			var tip: Vector2 = c + Vector2(cos(a1), sin(a1)) * r
			UiFx.glow_at(self, tip, w * 2.6, Color(col.lightened(0.45), 0.6))
			draw_circle(tip, w * 0.32, Color(1, 1, 1, 0.85))
		for i in 10:
			var a: float = - PI * 0.5 + TAU * i / 10.0
			var d: = Vector2(cos(a), sin(a))
			draw_line(c + d * (r - w * 0.5), c + d * (r + w * 0.5), Color(0, 0, 0, 0.55), 1.0, true)



	static var _pad_cache: = {}

	static func _padded(key: String) -> Texture2D:
		if _pad_cache.has(key):
			return _pad_cache[key]
		var src: Texture2D = Art.tex(key)
		if src == null:
			return null
		var img: Image = src.get_image()
		if img == null:
			return src
		img = img.duplicate()
		if img.is_compressed():
			img.decompress()
		img.convert(Image.FORMAT_RGBA8)
		var w: int = img.get_width()
		var h: int = img.get_height()
		var side: int = int(w * 0.1)
		var top: int = int(h * 0.2)
		var out: = Image.create(w + side * 2, h + top, false, Image.FORMAT_RGBA8)
		out.fill(Color(0, 0, 0, 0))
		out.blit_rect(img, Rect2i(0, 0, w, h), Vector2i(side, top))


		if img.get_pixel(1, 1).a > 0.5 or img.get_pixel(w - 2, 1).a > 0.5:
			for y in top:
				for x in range(side, side + w):
					out.set_pixel(x, y, out.get_pixel(x, top))
			for y in out.get_height():
				var lc: Color = out.get_pixel(side, y)
				var rc: Color = out.get_pixel(side + w - 1, y)
				for x in side:
					out.set_pixel(x, y, lc)
					out.set_pixel(side + w + x, y, rc)
		var t: = ImageTexture.create_from_image(out)
		_pad_cache[key] = t
		return t


	func _setting(c: Vector2, frac: float, col: Color, glow: Color) -> void :
		UiFx.glow_at(self, c, R * 1.85, Color(glow, 0.2))
		draw_circle(c + Vector2(0, 2), R + 11, Color(0, 0, 0, 0.45))
		draw_circle(c, R + 10.5, Color(0.012, 0.014, 0.022, 0.97))
		_channel(c, R + 5.0, 3.6, frac, col)
		UiMetal.ring(self, c, R + 9.0, 4.0)
		UiMetal.ring(self, c, R + 1.4, 2.8, UiMetal.GOLD_DARK.darkened(0.2), UiMetal.GOLD_MID.darkened(0.08), UiMetal.GOLD_LIGHT)

	func _draw() -> void :
		if hud == null:
			return
		var pc: = _pc()
		var oc: = _oc()
		var ccol: Color = Hud.RES_COLORS.get(cls, UITheme.GOLD)

		_setting(pc, hud._xp._shown, hud._xp.fill, ccol)

		UiMetal.radial_fill(self, pc, R - 0.5, Color("1d2333"), Color("05070c"), Vector2(0, - R * 0.15))
		var tex: Texture2D = _padded(Profile.avatar_key(cls, Profile.skin_of(hud.sim.st) if hud.sim != null else ""))
		if tex != null:
			var w: float = tex.get_width()
			var h: float = tex.get_height()
			var fu: float = minf(1.0, h / w)
			var pts: = circle(pc, R)
			var uvs: = PackedVector2Array()
			for pt: Vector2 in pts:

				var d: Vector2 = (pt - pc) / (2.0 * R) + Vector2(0.5, 0.5)
				uvs.append(Vector2(d.x * fu, d.y))
			UITheme.polyc(self, pts, PackedColorArray([Color.WHITE]), uvs, tex)


		draw_arc(pc, R - 3.0, 0, TAU, 64, Color(0, 0, 0, 0.4), 3.0, true)
		draw_arc(pc, R + 1.2, 0, TAU, 72, Color(0.05, 0.03, 0.0, 0.9), 3.6, true)
		draw_arc(pc, R + 1.2, 0, TAU, 72, UiMetal.GOLD_MID, 2.2, true)
		draw_arc(pc, R + 0.6, PI * 1.05, PI * 1.95, 32, Color(UiMetal.GOLD_LIGHT, 0.55), 1.0, true)

		var lv_c: Vector2 = pc + Vector2(0, R + 6)
		draw_circle(lv_c + Vector2(0, 1.5), 12.5, Color(0, 0, 0, 0.5))
		UiMetal.radial_fill(self, lv_c, 11, Color("2a3250"), Color("070a14"), Vector2(0, -3))
		UiMetal.ring(self, lv_c, 11.2, 2.2)
		var lv: String = str(int(hud.sim.st["hero"]["lvl"])) if hud.sim != null else ""
		var f: Font = UITheme.font_bold
		var lfs: = 11 if lv.length() < 3 else 9
		var tw: float = f.get_string_size(lv, HORIZONTAL_ALIGNMENT_LEFT, -1, lfs).x
		draw_string_outline(f, lv_c + Vector2( - tw * 0.5, 4.0), lv, HORIZONTAL_ALIGNMENT_LEFT, -1, lfs, 3, Color(0, 0, 0, 0.9))
		draw_string(f, lv_c + Vector2( - tw * 0.5, 4.0), lv, HORIZONTAL_ALIGNMENT_LEFT, -1, lfs, UiMetal.GOLD_LIGHT)

		var hf: float = hud._hp._shown
		var tf: float = hud._hp._trail
		_setting(oc, hud._mana._shown, Color("4a8ff0"), Color("e0473a"))
		UiMetal.radial_fill(self, oc, R, Color(0.16, 0.03, 0.04), Color(0.04, 0.01, 0.015))
		_liquid(oc, R, tf, Color(0.95, 0.75, 0.6, 0.55), Color(0.7, 0.35, 0.3, 0.5), 0.0)
		_liquid(oc, R, hf, Color("ff5a44"), Color("4a080b"), 2.0)
		_bubbles(oc, R, hf)
		if hf > 0.02 and hf < 0.995:

			var ly: float = oc.y + R - 2.0 * R * clampf(hf, 0.0, 1.0)
			var hw0: float = sqrt(maxf(0.0, R * R - (ly - oc.y) * (ly - oc.y)))
			var pl: = PackedVector2Array()
			for i in 13:
				var x: float = oc.x - hw0 + 2.0 * hw0 * i / 12.0
				pl.append(Vector2(x, ly + sin(_t * 2.4 + x * 0.16) * 2.0))
			draw_polyline(pl, Color(1, 0.75, 0.6, 0.55), 1.2, true)

		draw_arc(oc, R - 2.5, 0, TAU, 64, Color(0, 0, 0, 0.4), 5.0, true)
		UiMetal.gloss(self, oc, R, 0.2)
		if hud._hp.shield > 0.0:
			draw_arc(oc, R - 2, - PI * 0.5, - PI * 0.5 + TAU * clampf(hud._hp.shield, 0.0, 1.0), 64, Color(0.62, 0.86, 1.0, 0.95), 3.0, true)
		var ht: String = hud._hp.text.replace(" / ", "/")
		var fs: = 10
		var hw: float = f.get_string_size(ht, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		if hw > R * 1.8:
			fs = 9
			hw = f.get_string_size(ht, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		draw_string_outline(f, oc + Vector2( - hw * 0.5, 4.5), ht, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0, 0, 0, 0.9))
		draw_string(f, oc + Vector2( - hw * 0.5, 4.5), ht, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(1, 0.96, 0.92))

		var m: Vector2 = (pc + oc) * 0.5
		var x0: float = pc.x + R + 9.0
		var x1: float = oc.x - R - 9.0
		UiMetal.bar_gems(self, Vector2(x0, m.y), Vector2(x1, m.y), 1.8, [0.5], ccol.darkened(0.05), 4.2, 9.0)


	static func draw_back(ci: Control) -> void :
		var w: float = ci.size.x
		var h: float = ci.size.y
		var top: = Color("161d33")
		var bot: = Color("080b15")
		UITheme.polyc(ci, PackedVector2Array([Vector2.ZERO, Vector2(w, 0), Vector2(w, h), Vector2(0, h)]), PackedColorArray([top, top.darkened(0.25), bot, bot]))
		ci.draw_texture_rect(UITheme.grain(), Rect2(Vector2(2, 2), Vector2(w - 4, h - 4)), true, Color(1, 1, 1, 0.07))

		var sh0: = Color(0, 0, 0, 0.55)
		var sh1: = Color(0, 0, 0, 0)
		UITheme.polyc(ci, PackedVector2Array([Vector2(w, 0), Vector2(w + 18, 0), Vector2(w + 18, h), Vector2(w, h)]), PackedColorArray([sh0, sh1, sh1, sh0]))

		var hp_r: = Rect2(6, 3, w - 18, 34)
		_inset(ci, hp_r)
		var gl: = Color(UiMetal.GOLD_MID, 0.9)
		var gl0: = Color(UiMetal.GOLD_MID, 0.0)
		UITheme.polyc(ci, PackedVector2Array([Vector2(hp_r.position.x, hp_r.end.y), Vector2(hp_r.position.x + hp_r.size.x * 0.5, hp_r.end.y), Vector2(hp_r.position.x + hp_r.size.x * 0.5, hp_r.end.y + 1.5), Vector2(hp_r.position.x, hp_r.end.y + 1.5)]), PackedColorArray([gl0, gl, gl, gl0]))
		UITheme.polyc(ci, PackedVector2Array([Vector2(hp_r.position.x + hp_r.size.x * 0.5, hp_r.end.y), Vector2(hp_r.end.x, hp_r.end.y), Vector2(hp_r.end.x, hp_r.end.y + 1.5), Vector2(hp_r.position.x + hp_r.size.x * 0.5, hp_r.end.y + 1.5)]), PackedColorArray([gl, gl0, gl0, gl]))


		var cr: float = R + 15.0
		var cy_t: float = 42.0 + 40.0
		var cy_b: float = 42.0 + 40.0 + 6.0
		var cap: = PackedVector2Array()
		for i in 25:
			var a: float = PI * 0.5 + PI * i / 24.0
			cap.append(Vector2(48.0, cy_b if a < PI else cy_t) + Vector2(cos(a), sin(a)) * cr)
		for i in 25:
			var a: float = - PI * 0.5 + PI * i / 24.0
			cap.append(Vector2(144.0, cy_t if a < 0.0 else cy_b) + Vector2(cos(a), sin(a)) * cr)
		UITheme.poly(ci, cap, Color(0.02, 0.025, 0.045, 0.9))
		var n_cap: int = cap.size()
		for i in n_cap:
			var p0: Vector2 = cap[i]
			var p1: Vector2 = cap[(i + 1) % n_cap]
			var nrm: Vector2 = (p1 - p0).orthogonal().normalized() * -1.0
			ci.draw_line(p0, p1, UiMetal.shade(nrm, UiMetal.GOLD_DARK.darkened(0.3), UiMetal.GOLD_MID.darkened(0.25), UiMetal.GOLD_LIGHT.darkened(0.1)), 2.2, true)

		var tray: = Rect2(7, 145, w - 18, 41)
		_inset(ci, tray)
		UiMetal.frame(ci, tray, 1.5, UiMetal.GOLD_DARK.darkened(0.4), UiMetal.GOLD_MID.darkened(0.35), UiMetal.GOLD_MID)

		var px: float = w - 2.75
		ci.draw_rect(Rect2(w - 6.0, 0, 6.0, h), Color(0, 0, 0, 0.35))
		UiMetal.bar_gems(ci, Vector2(px, 0), Vector2(px, h), 2.6, [0.25, 0.5, 0.75], Color("b01c30"), 3.6, 14.0)


	static func _inset(ci: Control, r: Rect2) -> void :
		var t: = Color(0.015, 0.02, 0.04, 0.85)
		var b: = Color(0.06, 0.08, 0.14, 0.7)
		UITheme.polyc(ci, PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]), PackedColorArray([t, t, b, b]))
		var s0: = Color(0, 0, 0, 0.6)
		var s1: = Color(0, 0, 0, 0.0)
		UITheme.polyc(ci, PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), Vector2(r.end.x, r.position.y + 5), Vector2(r.position.x, r.position.y + 5)]), PackedColorArray([s0, s0, s1, s1]))
		ci.draw_line(Vector2(r.position.x, r.end.y - 0.5), Vector2(r.end.x, r.end.y - 0.5), Color(1, 1, 1, 0.06), 1.0)
		ci.draw_rect(r, Color(0, 0, 0, 0.7), false, 1.0)



static func _curse_text(sim: Sim) -> String:
	var parts: PackedStringArray = []
	for cu: Array in EndlessData.curse_mods(sim.endless_curse(), int(sim.st.get("endless", 0))):
		if str(cu[0]).begins_with("res_") and str(cu[0]) != "res_physical_bp":
			continue
		parts.append(L.t("curse_res_all", [L.pct( - int(cu[1]))]) if str(cu[0]) == "res_physical_bp" else L.stat_line(str(cu[0]), int(cu[1])))
	return ", ".join(parts)
