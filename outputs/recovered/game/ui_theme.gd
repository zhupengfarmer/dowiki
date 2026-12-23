class_name UITheme
extends RefCounted


const BG: = Color("0b0e19")
const BG_PANEL: = Color("111628")
const BG_SLOT: = Color("080b15")
const BG_RAISED: = Color("1b2238")
const BORDER: = Color("2c3a63")
const BORDER_HI: = Color("c9a052")
const GOLD: = Color("f0c66a")
const TEXT: = Color("e6dccb")
const TEXT_DIM: = Color("9298aa")
const RED: = Color("c2372e")
const RED_DARK: = Color("4a1512")
const GREEN: = Color("7fbf5a")
const BAD: = Color("e0645a")
const ALERT: = Color("e2382d")
const XP: = Color("d9a441")


const RARITY: Array[Color] = [Color("5fd35f"), Color("5b9bff"), Color("ffe04a"), Color("ff8a2b"), Color("35e6d4"), Color("ffdb9a")]
const GREATER: = Color("ff5348")

const ABYSSAL: = Color("b56cff")


const KON: = Color("ff4fd8")
const ELITE: = Color("f2d24b")
const CORRUPT: = Color("f0445c")

const DIFF: Array[Color] = [Color("e2b866"), Color("b58cff"), Color("ff6a4d")]
const ENDLESS: = Color("ff3d6e")
const UBER_ENDLESS: = Color("b45cff")
const ABYSS: = Color("3fd8f0")
const UBER_RARE: = Color("c04dff")
const SHINY: = Color("ffd76a")



static func endless_col(n: int) -> Color:
	if EndlessData.is_abyss(n):
		return ABYSS
	return UBER_ENDLESS if EndlessData.is_uber(n) else ENDLESS



static func endless_name(n: int) -> String:
	if EndlessData.is_abyss(n):
		return L.t("abyss_endless")
	return L.t("uber_endless") if EndlessData.is_uber(n) else L.t("endless")
const STEAM: = Color("66c0f4")
const STEAM_BG: = Color("16202d")





const SHINY_GOLD: = Color("ffd76a")
const SHINY_HI: = Color("fff6d6")

static func draw_shiny_frame(ci: CanvasItem, sz: Vector2, t: float) -> void :
	var pulse: float = 0.5 + 0.5 * sin(t * 1.5)
	for k in 4:
		var inset: float = 1.5 + k * 1.5
		ci.draw_rect(Rect2(inset, inset, sz.x - inset * 2.0, sz.y - inset * 2.0), Color(SHINY_GOLD, (0.42 - k * 0.1) * (0.55 + 0.45 * pulse)), false, 1.5)
	draw_sparkle(ci, Vector2(sz.x - 9.0, 9.0), 7.5 + 1.2 * pulse, 0.8 + 0.2 * pulse, t * 0.25)
	var p2: float = 0.5 + 0.5 * sin(t * 1.1 + 2.1)
	draw_sparkle(ci, Vector2(8.0, sz.y - 9.0), 3.0 + 1.4 * p2, 0.4 + 0.5 * p2, - t * 0.3)



static func draw_sparkle(ci: CanvasItem, c: Vector2, r: float, a: float, rot: float = 0.0) -> void :
	ci.draw_circle(c, r * 0.95, Color(SHINY_GOLD, 0.16 * a))
	ci.draw_circle(c, r * 0.5, Color(SHINY_GOLD, 0.22 * a))
	var pts: = PackedVector2Array()
	for k in 8:
		var ang: float = rot + TAU * k / 8.0
		pts.append(c + Vector2(cos(ang), sin(ang)) * (r if k % 2 == 0 else r * 0.26))
	var sh: = PackedVector2Array()
	for q: Vector2 in pts:
		sh.append(q + Vector2(0.6, 0.8))
	UITheme.poly(ci, sh, Color(0.2, 0.12, 0.0, 0.5 * a))
	UITheme.poly(ci, pts, Color(SHINY_GOLD, a))
	var inner: = PackedVector2Array()
	for q: Vector2 in pts:
		inner.append(c + (q - c) * 0.55)
	UITheme.poly(ci, inner, Color(SHINY_HI, a))


static func draw_market_tag(ci: CanvasItem, at: Vector2, faded: bool = false) -> void :
	var a: float = 0.45 if faded else 1.0
	var r: = Rect2(at, Vector2(14, 11))
	ci.draw_rect(r.grow(1.0), Color(0, 0, 0, 0.75 * a))
	ci.draw_rect(r, Color(STEAM_BG, 0.95 * a))
	ci.draw_rect(r, Color(STEAM, 0.9 * a), false, 1.0)
	var c: = Color(STEAM.lightened(0.25), a)
	var x0: float = at.x + 3.0
	var x1: float = at.x + 11.0
	var y0: float = at.y + 3.5
	var y1: float = at.y + 7.5
	ci.draw_line(Vector2(x0, y0), Vector2(x1, y0), c, 1.0)
	UITheme.poly(ci, PackedVector2Array([Vector2(x1 + 0.5, y0), Vector2(x1 - 2.0, y0 - 2.0), Vector2(x1 - 2.0, y0 + 2.0)]), c)
	ci.draw_line(Vector2(x0, y1), Vector2(x1, y1), c, 1.0)
	UITheme.poly(ci, PackedVector2Array([Vector2(x0 - 0.5, y1), Vector2(x0 + 2.0, y1 - 2.0), Vector2(x0 + 2.0, y1 + 2.0)]), c)




static func diff_col(d: int) -> Color:
	return ENDLESS if d >= DIFF.size() else DIFF[maxi(0, d)]
const UBER: = Color("6fc8ff")

static var font_title: FontFile
static var font_body: FontFile
static var font_bold: FontFile
static var theme: Theme




static func _fallbacks(w: String) -> Array[Font]:
	var out: Array[Font] = []
	for sub: String in ["latin-ext", "vietnamese", "cyrillic", "cyrillic-ext"]:
		out.append(load("res://assets/fonts/ext/alegreya-sans-%s-%s-normal.woff2" % [sub, w]))
	var cw: = "700" if w == "800" else "500"
	var cjk: Array = ["sc", "tc", "jp", "kr"]
	var first: String = {"zh-CN": "sc", "zh-TW": "tc", "ja": "jp", "ko": "kr"}.get(L.lang, "sc")
	cjk.erase(first)
	cjk.push_front(first)
	for c: String in cjk:
		var p: = "res://assets/fonts/cjk/%s-%s.woff2" % [c, cw]
		if ResourceLoader.exists(p):
			out.append(load(p))
	out.append(load("res://assets/fonts/ext/noto-sans-thai-thai-%s-normal.woff2" % cw))


	var full: Array = ["jp", "sc", "tc", "kr"]
	var ff: String = {"zh-CN": "sc", "zh-TW": "tc", "ko": "kr"}.get(L.lang, "jp")
	full.erase(ff)
	full.push_front(ff)
	for c: String in full:
		var p2: = "res://assets/fonts/cjk_full/%s.woff2" % c
		if ResourceLoader.exists(p2):
			out.append(load(p2))
	return out


static func init() -> Theme:
	font_title = load("res://assets/fonts/cinzel-700.woff2")
	font_body = load("res://assets/fonts/alegreya-sans-500.woff2")
	font_bold = load("res://assets/fonts/alegreya-sans-800.woff2")

	font_body.fallbacks = _fallbacks("500")
	font_bold.fallbacks = _fallbacks("800")
	var tf: Array[Font] = [load("res://assets/fonts/ext/cinzel-latin-ext-700-normal.woff2")]
	tf.append_array(_fallbacks("800"))
	font_title.fallbacks = tf
	var t: = Theme.new()
	t.default_font = font_body
	t.default_font_size = 15

	t.set_color("font_color", "Label", TEXT)
	t.set_stylebox("panel", "PanelContainer", box(BG_PANEL, BORDER, 1, 4))
	t.set_stylebox("panel", "Panel", box(BG_PANEL, BORDER, 1, 4))

	for type: String in ["Button", "OptionButton", "CheckBox"]:
		t.set_font("font", type, font_bold)
		t.set_font_size("font_size", type, 14)
		t.set_color("font_color", type, TEXT)
		t.set_color("font_hover_color", type, GOLD)
		t.set_color("font_pressed_color", type, GOLD)
		t.set_color("font_focus_color", type, TEXT)
		t.set_color("font_disabled_color", type, Color(TEXT_DIM, 0.5))
		t.set_color("font_hover_pressed_color", type, GOLD)
	for type: String in ["Button", "OptionButton"]:
		t.set_stylebox("normal", type, button_tex(BG_RAISED, BORDER))
		t.set_stylebox("hover", type, button_tex(BG_RAISED.lightened(0.09), BORDER_HI))
		t.set_stylebox("pressed", type, button_tex(BG_SLOT, BORDER_HI, true))
		t.set_stylebox("disabled", type, button_box(BG_PANEL, Color(BORDER, 0.5), true))
		t.set_stylebox("focus", type, StyleBoxEmpty.new())
	for s: String in ["normal", "hover", "pressed", "disabled", "focus", "hover_pressed"]:
		t.set_stylebox(s, "CheckBox", StyleBoxEmpty.new())
	t.set_constant("h_separation", "CheckBox", 6)

	t.set_stylebox("panel", "PopupMenu", box(BG_PANEL, BORDER_HI, 1, 3, 4, 4))
	t.set_stylebox("hover", "PopupMenu", box(BG_RAISED, BG_RAISED, 0, 2))
	t.set_color("font_color", "PopupMenu", TEXT)
	t.set_color("font_hover_color", "PopupMenu", GOLD)
	t.set_font_size("font_size", "PopupMenu", 14)

	t.set_stylebox("panel", "TooltipPanel", tip_tex())
	t.set_color("font_color", "TooltipLabel", TEXT)
	t.set_font_size("font_size", "TooltipLabel", 14)

	t.set_constant("separation", "VBoxContainer", 4)
	t.set_constant("separation", "HBoxContainer", 6)
	t.set_stylebox("scroll", "VScrollBar", box(BG_SLOT, BG_SLOT, 0, 3))
	t.set_stylebox("grabber", "VScrollBar", box(BORDER, BORDER, 0, 3))
	t.set_stylebox("grabber_highlight", "VScrollBar", box(BORDER_HI, BORDER_HI, 0, 3))
	t.set_stylebox("grabber_pressed", "VScrollBar", box(BORDER_HI, BORDER_HI, 0, 3))

	t.set_font("font", "LineEdit", font_bold)
	t.set_font_size("font_size", "LineEdit", 15)
	t.set_color("font_color", "LineEdit", TEXT)
	t.set_color("font_placeholder_color", "LineEdit", Color(TEXT_DIM, 0.6))
	t.set_color("caret_color", "LineEdit", GOLD)
	t.set_color("selection_color", "LineEdit", Color(BORDER_HI, 0.45))
	t.set_stylebox("normal", "LineEdit", box(BG_SLOT, BORDER, 1, 3, 8, 4))
	t.set_stylebox("focus", "LineEdit", box(BG_SLOT, BORDER_HI, 1, 3, 8, 4))
	t.set_stylebox("read_only", "LineEdit", box(BG_PANEL, Color(BORDER, 0.5), 1, 3, 8, 4))

	var track: = box(BG_SLOT, BORDER, 1, 4)
	track.content_margin_top = 5
	track.content_margin_bottom = 5
	t.set_stylebox("slider", "HSlider", track)
	var fill: = box(RED, Color("e0645a"), 1, 4)
	t.set_stylebox("grabber_area", "HSlider", fill)
	t.set_stylebox("grabber_area_highlight", "HSlider", box(RED.lightened(0.12), GOLD, 1, 4))
	t.set_icon("grabber", "HSlider", _knob(GOLD.darkened(0.1)))
	t.set_icon("grabber_highlight", "HSlider", _knob(Color("ffe9a8")))
	t.set_icon("grabber_disabled", "HSlider", _knob(TEXT_DIM))
	t.set_color("default_color", "RichTextLabel", TEXT)
	t.set_font("normal_font", "RichTextLabel", font_body)
	t.set_font("bold_font", "RichTextLabel", font_bold)
	t.set_font_size("normal_font_size", "RichTextLabel", 14)
	t.set_font_size("bold_font_size", "RichTextLabel", 14)
	theme = t
	return t



static func button_box(bg: Color, border: Color, flat: bool = false, pad_x: int = 10, pad_y: int = 4) -> StyleBoxFlat:
	var s: = box(bg, border, 1, 4, pad_x, pad_y)
	if not flat:
		s.border_width_bottom = 2
		s.shadow_color = Color(0, 0, 0, 0.35)
		s.shadow_size = 2
		s.shadow_offset = Vector2(0, 1)
	else:
		s.content_margin_top = pad_y + 1
	return s




static var _btn_cache: = {}
static func button_tex(bg: Color, border: Color, pressed: bool = false, pad_x: int = 10, pad_y: int = 4) -> StyleBoxTexture:
	var key: = "%s/%s/%s/%d/%d" % [bg.to_html(), border.to_html(), pressed, pad_x, pad_y]
	if _btn_cache.has(key):
		return _btn_cache[key]
	var w: = 24
	var h: = 24
	var img: = Image.create(w, h, false, Image.FORMAT_RGBA8)
	var top: Color = bg.lightened(0.1) if not pressed else bg.darkened(0.2)
	var bot: Color = bg.darkened(0.28) if not pressed else bg.lightened(0.02)
	for y in h:
		for x in w:

			var cx: float = clampf(x, 3.0, w - 4.0)
			var cy: float = clampf(y, 3.0, h - 4.0)
			var dist: float = Vector2(x, y).distance_to(Vector2(cx, cy))
			if dist > 3.4:
				continue
			var edge: bool = dist > 2.4 or x == 0 or y == 0 or x == w - 1 or y == h - 1
			var col: Color
			if edge:
				col = Color(0, 0, 0, 0.9)
			elif dist > 1.4 or x == 1 or y == 1 or x == w - 2 or y == h - 2:
				col = border
				if not pressed and y >= h - 3:
					col = border.darkened(0.35)
			else:
				col = top.lerp(bot, float(y) / float(h - 1))
				if not pressed and y == 2:
					col = col.lightened(0.22)
				if pressed and y <= 3:
					col = col.darkened(0.3)
			img.set_pixel(x, y, col)
	var sb: = StyleBoxTexture.new()
	sb.texture = ImageTexture.create_from_image(img)
	sb.set_texture_margin_all(5)
	sb.content_margin_left = pad_x
	sb.content_margin_right = pad_x
	sb.content_margin_top = pad_y + (1 if pressed else 0)
	sb.content_margin_bottom = pad_y + (1 if not pressed else 0)
	_btn_cache[key] = sb
	return sb




static func tip_tex() -> StyleBoxTexture:
	var n: = 24
	var img: = Image.create(n, n, false, Image.FORMAT_RGBA8)
	var top: = Color("121624")
	var bot: = Color("08090e")
	for y in n:
		for x in n:
			var edge: int = mini(mini(x, y), mini(n - 1 - x, n - 1 - y))
			var col: Color
			if edge == 0:
				col = Color(0, 0, 0, 0.95)
			elif edge == 1:
				col = BORDER_HI.darkened(0.1)
			elif edge == 2:
				col = Color(0.014, 0.019, 0.032)
			else:
				col = top.lerp(bot, float(y) / float(n - 1))
				if y == 3:
					col = col.lightened(0.12)
			img.set_pixel(x, y, col)
	for c: Vector2i in [Vector2i(1, 1), Vector2i(n - 2, 1), Vector2i(1, n - 2), Vector2i(n - 2, n - 2)]:
		img.set_pixel(c.x, c.y, GOLD.lightened(0.3))
	var sb: = StyleBoxTexture.new()
	sb.texture = ImageTexture.create_from_image(img)
	sb.set_texture_margin_all(6)
	sb.content_margin_left = 11
	sb.content_margin_right = 11
	sb.content_margin_top = 8
	sb.content_margin_bottom = 9
	return sb



static func _knob(col: Color) -> ImageTexture:
	var n: = 18
	var img: = Image.create(n, n, false, Image.FORMAT_RGBA8)
	var c: = Vector2(n * 0.5 - 0.5, n * 0.5 - 0.5)
	for y in n:
		for x in n:
			var d: = Vector2(x, y).distance_to(c)
			if d <= 8.0:
				var shade: = col.lightened(0.25) if y < n / 2 else col
				img.set_pixel(x, y, Color.BLACK if d > 6.6 else shade)
	return ImageTexture.create_from_image(img)






static func draw_frame(ci: CanvasItem, size: Vector2, head: float = 0.0, alpha: float = 1.0, accent: Color = Color(0, 0, 0, 0), no_tr: bool = false) -> void :
	var tinted: bool = accent.a > 0.0
	var top: = Color(BG_PANEL.lightened(0.035), alpha)
	var bottom: = Color(BG.darkened(0.12), alpha)
	if tinted:
		top = Color(top.lerp(accent, 0.07), alpha)
		bottom = Color(bottom.lerp(accent, 0.025), alpha)
	UITheme.polyc(ci, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), size, Vector2(0, size.y)]), PackedColorArray([top, top, bottom, bottom]))

	if size.x > 60.0 and size.y > 40.0:
		ci.draw_texture_rect(grain(), Rect2(Vector2(2, 2), size - Vector2(4, 4)), true, Color(1, 1, 1, 0.055 * alpha))
		_draw_edge_shade(ci, size, 0.3 * alpha, minf(46.0, minf(size.x, size.y) * 0.18))
	if head > 0.0:
		var line: Color = BORDER_HI.lerp(accent, 0.55) if tinted else BORDER_HI
		if tinted:

			var mid0: = size.x * 0.5
			var g1: = Color(accent, 0.13 * alpha)
			var g0: = Color(accent, 0.0)
			var reach: float = minf(150.0, size.y * 0.4)
			UITheme.polyc(ci, PackedVector2Array([Vector2(2, head), Vector2(mid0, head), Vector2(mid0, head + reach), Vector2(2, head + reach)]), PackedColorArray([Color(accent, 0.03 * alpha), g1, g0, g0]))
			UITheme.polyc(ci, PackedVector2Array([Vector2(mid0, head), Vector2(size.x - 2, head), Vector2(size.x - 2, head + reach), Vector2(mid0, head + reach)]), PackedColorArray([g1, Color(accent, 0.03 * alpha), g0, g0]))
		var h0: = Color(Color("1e2640").lerp(accent, 0.16) if tinted else Color("1e2640"), alpha)
		var h1: = Color(Color("10152a").lerp(accent, 0.07) if tinted else Color("10152a"), alpha)
		UITheme.polyc(ci, PackedVector2Array([Vector2(1, 1), Vector2(size.x - 1, 1), Vector2(size.x - 1, head), Vector2(1, head)]), PackedColorArray([h0, h0, h1, h1]))
		var mid: = size.x * 0.5
		var clear: = Color(line, 0.0)
		UITheme.polyc(ci, PackedVector2Array([Vector2(8, head - 0.5), Vector2(mid, head - 0.5), Vector2(mid, head + 1.0), Vector2(8, head + 1.0)]), PackedColorArray([clear, line, line, clear]))
		UITheme.polyc(ci, PackedVector2Array([Vector2(mid, head - 0.5), Vector2(size.x - 8, head - 0.5), Vector2(size.x - 8, head + 1.0), Vector2(mid, head + 1.0)]), PackedColorArray([line, clear, clear, line]))
		var c: = Vector2(mid, head + 0.25)

		for sx: float in [-1.0, 1.0]:
			UITheme.poly(ci, PackedVector2Array([c + Vector2(sx * 8, 0), c + Vector2(sx * 20, -1.5), c + Vector2(sx * 30, 0), c + Vector2(sx * 20, 1.5)]), Color(line, 0.9))
		UITheme.poly(ci, PackedVector2Array([c + Vector2(0, -5.5), c + Vector2(6.5, 0), c + Vector2(0, 5.5), c + Vector2(-6.5, 0)]), Color(0, 0, 0, 0.9))
		UITheme.poly(ci, PackedVector2Array([c + Vector2(0, -4), c + Vector2(5, 0), c + Vector2(0, 4), c + Vector2(-5, 0)]), GOLD.lerp(accent, 0.6).lightened(0.1) if tinted else GOLD)
	ci.draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(0, 0, 0, 0.9), false, 1.0)
	ci.draw_rect(Rect2(Vector2(1.5, 1.5), size - Vector2(3, 3)), BORDER_HI if head > 0.0 else BORDER, false, 1.0)
	ci.draw_rect(Rect2(Vector2(3.5, 3.5), size - Vector2(7, 7)), Color(BORDER, 0.35), false, 1.0)
	if head > 0.0 and size.x > 120.0 and size.y > 90.0:
		_draw_filigree(ci, size, alpha, accent, no_tr)
	else:
		for corner: Vector2 in [Vector2(2, 2), Vector2(size.x - 2, 2), Vector2(2, size.y - 2), size - Vector2(2, 2)]:
			UITheme.poly(ci, PackedVector2Array([corner + Vector2(0, -3.5), corner + Vector2(3.5, 0), corner + Vector2(0, 3.5), corner + Vector2(-3.5, 0)]), GOLD.darkened(0.15))



static func _draw_edge_shade(ci: CanvasItem, size: Vector2, a: float, w: float) -> void :
	var c1: = Color(0, 0, 0, a)
	var c0: = Color(0, 0, 0, 0)
	UITheme.polyc(ci, PackedVector2Array([Vector2(2, 2), Vector2(w, 2), Vector2(w, size.y - 2), Vector2(2, size.y - 2)]), PackedColorArray([c1, c0, c0, c1]))
	UITheme.polyc(ci, PackedVector2Array([Vector2(size.x - w, 2), Vector2(size.x - 2, 2), Vector2(size.x - 2, size.y - 2), Vector2(size.x - w, size.y - 2)]), PackedColorArray([c0, c1, c1, c0]))
	UITheme.polyc(ci, PackedVector2Array([Vector2(2, size.y - w), Vector2(size.x - 2, size.y - w), Vector2(size.x - 2, size.y - 2), Vector2(2, size.y - 2)]), PackedColorArray([c0, c0, c1, c1]))




static func _draw_filigree(ci: CanvasItem, size: Vector2, alpha: float, accent: Color, no_tr: bool = false) -> void :
	var g: Color = GOLD.darkened(0.12)
	if accent.a > 0.0:
		g = g.lerp(accent, 0.25)
	g.a = alpha
	var dark: = Color(0, 0, 0, 0.85 * alpha)
	var hi: = Color(1.0, 0.95, 0.8, 0.85 * alpha)
	var arm: = 22.0
	for corner: Array in [[Vector2(2, 2), 1.0, 1.0], [Vector2(size.x - 2, 2), -1.0, 1.0], [Vector2(2, size.y - 2), 1.0, -1.0], [size - Vector2(2, 2), -1.0, -1.0]]:
		var c: Vector2 = corner[0]
		var sx: float = corner[1]
		var sy: float = corner[2]

		if no_tr and sx < 0.0 and sy > 0.0:
			continue
		var o: = c + Vector2(sx * 3.0, sy * 3.0)

		for pass_i in 2:
			var col: Color = dark if pass_i == 0 else g
			var wdt: float = 3.0 if pass_i == 0 else 1.5
			ci.draw_line(o, o + Vector2(sx * arm, 0), col, wdt)
			ci.draw_line(o, o + Vector2(0, sy * arm), col, wdt)

			ci.draw_arc(o + Vector2(sx * (arm + 2.5), sy * 2.5), 2.5, 0.0, TAU, 10, col, wdt * 0.7, true)
			ci.draw_arc(o + Vector2(sx * 2.5, sy * (arm + 2.5)), 2.5, 0.0, TAU, 10, col, wdt * 0.7, true)
		var d: = o + Vector2(sx * 3.5, sy * 3.5)
		UITheme.poly(ci, PackedVector2Array([d + Vector2(0, -6), d + Vector2(6, 0), d + Vector2(0, 6), d + Vector2(-6, 0)]), dark)
		UITheme.poly(ci, PackedVector2Array([d + Vector2(0, -4.5), d + Vector2(4.5, 0), d + Vector2(0, 4.5), d + Vector2(-4.5, 0)]), g)
		UITheme.poly(ci, PackedVector2Array([d + Vector2(0, -4.5), d + Vector2(0, 0), d + Vector2(-4.5, 0)]), Color(hi, 0.35 * alpha))


static var _grain: ImageTexture



static func grain() -> ImageTexture:
	if _grain == null:
		var n: = 128
		var img: = Image.create(n, n, false, Image.FORMAT_RGBA8)
		var rng: = RandomNumberGenerator.new()
		rng.seed = 9137
		var coarse: Array = []
		var cn: = 16
		for i in cn * cn:
			coarse.append(rng.randf())
		for y in n:
			for x in n:
				var fx: float = float(x) / float(n) * cn
				var fy: float = float(y) / float(n) * cn
				var x0: int = int(fx) % cn
				var y0: int = int(fy) % cn
				var x1: int = (x0 + 1) % cn
				var y1: int = (y0 + 1) % cn
				var tx: float = smoothstep(0.0, 1.0, fx - floorf(fx))
				var ty: float = smoothstep(0.0, 1.0, fy - floorf(fy))
				var v: float = lerpf(lerpf(coarse[y0 * cn + x0], coarse[y0 * cn + x1], tx), lerpf(coarse[y1 * cn + x0], coarse[y1 * cn + x1], tx), ty)
				v = v * 0.6 + rng.randf() * 0.4
				img.set_pixel(x, y, Color(v, v * 0.92, v * 0.8, v))
		_grain = ImageTexture.create_from_image(img)
	return _grain




static func style_card(card: Control, col: Color, tier: int = 0, pad_x: int = 12, pad_y: int = 9) -> void :
	var sb: = StyleBoxFlat.new()
	sb.bg_color = Color("0a0f1e")
	sb.border_color = Color(0, 0, 0, 0)
	sb.set_border_width_all(0)
	sb.content_margin_left = pad_x
	sb.content_margin_right = pad_x
	sb.content_margin_top = pad_y
	sb.content_margin_bottom = pad_y
	card.add_theme_stylebox_override("panel", sb)
	card.draw.connect( func() -> void : draw_card_deco(card, card.size, col, tier))


static func draw_card_deco(ci: CanvasItem, size: Vector2, col: Color, tier: int) -> void :
	var w: float = size.x
	var h: float = size.y
	var t0: = Color("131b33")
	var t1: = Color("070a14")
	UITheme.polyc(ci, PackedVector2Array([Vector2.ZERO, Vector2(w, 0), Vector2(w, h), Vector2(0, h)]), PackedColorArray([t0, t0, t1, t1]))
	ci.draw_texture_rect(grain(), Rect2(Vector2(3, 3), size - Vector2(6, 6)), true, Color(1, 1, 1, 0.05))
	var gc: = Color(col, 0.16 + 0.03 * float(tier))
	var g0: = Color(col, 0.0)
	var reach: float = minf(120.0, h * 0.5)
	UITheme.polyc(ci, PackedVector2Array([Vector2(3, 3), Vector2(w - 3, 3), Vector2(w - 3, reach), Vector2(3, reach)]), PackedColorArray([gc, gc, g0, g0]))
	var bronze: = Color("9a7638")
	var fr: Color = bronze.lerp(col, 0.18)
	ci.draw_rect(Rect2(0.5, 0.5, w - 1, h - 1), Color(0, 0, 0, 0.9), false, 1.0)
	ci.draw_rect(Rect2(2, 2, w - 4, h - 4), fr, false, 2.0)
	ci.draw_rect(Rect2(5.5, 5.5, w - 11, h - 11), Color(fr, 0.35), false, 1.0)
	for c: Vector2 in [Vector2(3, 3), Vector2(w - 3, 3), Vector2(3, h - 3), Vector2(w - 3, h - 3)]:
		UITheme.poly(ci, PackedVector2Array([c + Vector2(0, -6), c + Vector2(6, 0), c + Vector2(0, 6), c + Vector2(-6, 0)]), Color.BLACK)
		UITheme.poly(ci, PackedVector2Array([c + Vector2(0, -4.5), c + Vector2(4.5, 0), c + Vector2(0, 4.5), c + Vector2(-4.5, 0)]), GOLD)
		UITheme.poly(ci, PackedVector2Array([c + Vector2(0, -2), c + Vector2(2, 0), c + Vector2(0, 2), c + Vector2(-2, 0)]), col.lightened(0.2))
	for m: Vector2 in [Vector2(w * 0.5, 2), Vector2(w * 0.5, h - 2)]:
		UITheme.poly(ci, PackedVector2Array([m + Vector2(-7, 0), m + Vector2(0, -4), m + Vector2(7, 0), m + Vector2(0, 4)]), Color.BLACK)
		UITheme.poly(ci, PackedVector2Array([m + Vector2(-5, 0), m + Vector2(0, -2.5), m + Vector2(5, 0), m + Vector2(0, 2.5)]), GOLD)


static func box(bg: Color, border: Color, bw: int = 1, radius: int = 3, pad_x: int = 0, pad_y: int = 0) -> StyleBoxFlat:
	var s: = StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.set_border_width_all(bw)
	s.set_corner_radius_all(radius)
	s.content_margin_left = pad_x
	s.content_margin_right = pad_x
	s.content_margin_top = pad_y
	s.content_margin_bottom = pad_y
	s.anti_aliasing = radius > 0
	return s


static func label(text: String, size: int = 15, color: Color = TEXT, title: bool = false) -> Label:
	var l: = Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	if title:
		l.add_theme_font_override("font", font_title)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


static func outline(l: Label, size: int = 4, color: Color = Color(0, 0, 0, 0.9)) -> Label:
	l.add_theme_constant_override("outline_size", size)
	l.add_theme_color_override("font_outline_color", color)
	return l




const GEM: = {"ruby": Color("ff6a5e"), "sapphire": Color("6f9dff"), "emerald": Color("52d98a"), "topaz": Color("ffc94a"), 
	"diamond": Color("dff3f7"), "amethyst": Color("c084ff")}


static func gem_color(id: String) -> Color:
	return GEM.get(str(GemData.GEMS[id]["type"]), TEXT) if GemData.GEMS.has(id) else TEXT_DIM



static func sparkle(c: Vector2, r: float) -> PackedVector2Array:
	var k: = r * 0.34
	return PackedVector2Array([c + Vector2(0, - r), c + Vector2(k, - k), c + Vector2(r, 0), c + Vector2(k, k), 
		c + Vector2(0, r), c + Vector2( - k, k), c + Vector2( - r, 0), c + Vector2( - k, - k)])



static func draw_sparkles(ci: CanvasItem, at: Vector2, n: int, r: float, pitch: float, col: Color = GREATER) -> void :
	for i in n:
		var c: = at + Vector2(i * pitch, 0)
		UITheme.poly(ci, sparkle(c, r + 1.6), Color(0, 0, 0, 0.9))
		UITheme.poly(ci, sparkle(c, r), col)
		UITheme.poly(ci, sparkle(c, r * 0.42), Color(1, 1, 0.9))



const SLOT_GLOW: Array[float] = [0.1, 0.16, 0.24, 0.4, 0.46, 0.5]



static func item_tier(item: Dictionary) -> int:
	return 4 if (item.get("aby", false) or item.has("kon")) else clampi(Items.shown_rar(item), 0, RARITY.size() - 1)




static func draw_slot_frame(ci: CanvasItem, size: Vector2, col: Color, tier: int, selected: bool = false) -> void :


	var bronze: = Color("8a6a36")
	var frame: Color = bronze.lerp(col, 0.25 + 0.12 * float(tier))
	ci.draw_rect(Rect2(0.5, 0.5, size.x - 1, size.y - 1), Color(0, 0, 0, 0.9), false, 1.0)
	ci.draw_rect(Rect2(1.5, 1.5, size.x - 3, size.y - 3), frame, false, 2.0 if tier >= 2 else 1.4)
	ci.draw_rect(Rect2(3.5, 3.5, size.x - 7, size.y - 7), Color(frame.lightened(0.4), 0.22), false, 1.0)
	var n: float = 3.0 + minf(2.0, float(tier) * 0.5)
	for c: Vector2 in [Vector2(2, 2), Vector2(size.x - 2, 2), Vector2(2, size.y - 2), Vector2(size.x - 2, size.y - 2)]:
		var d: = PackedVector2Array([c + Vector2(0, - n), c + Vector2(n, 0), c + Vector2(0, n), c + Vector2( - n, 0)])
		UITheme.poly(ci, d, Color.BLACK)
		var m: float = n - 1.2
		var cc: Color = col.lightened(0.25) if tier >= 2 else frame.lightened(0.2)
		UITheme.poly(ci, PackedVector2Array([c + Vector2(0, - m), c + Vector2(m, 0), c + Vector2(0, m), c + Vector2( - m, 0)]), cc)
	if tier >= 4:
		var mid: = Vector2(size.x * 0.5, 1.5)
		UITheme.poly(ci, PackedVector2Array([mid + Vector2(-4, 0), mid + Vector2(0, -3), mid + Vector2(4, 0), mid + Vector2(0, 3)]), col.lightened(0.35))
	if selected:
		ci.draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), GOLD.lightened(0.25), false, 2.0)



const ULT: = Color("ff2a2a")



static func pet_col(mid: String) -> Color:
	if MinionData.is_ult(mid):
		return ULT
	return RARITY[clampi(int(MinionData.MINIONS.get(mid, {}).get("rar", 1)), 0, RARITY.size() - 1)]


static func item_color(item: Dictionary) -> Color:
	if item.has("kon"):
		return KON
	if Items.is_uber_rare(item) or Items.is_uprint(item) or Items.is_uber_key(item):
		return UBER_RARE
	if Items.is_ultimate(item):
		return ULT
	return ABYSSAL if item.get("aby", false) else RARITY[clampi(Items.shown_rar(item), 0, RARITY.size() - 1)]






static func draw_alert(ci: CanvasItem, c: Vector2, text: String = "", r: float = 8.0) -> void :
	var f: = font_bold
	var fs: int = int(r * 1.3)
	var tw: float = f.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x if text != "" else 0.0
	var hw: float = maxf(0.0, tw * 0.5 - r * 0.45) if text != "" else 0.0
	if text == "":
		r *= 0.62
	var pill: = func(grow: float, col: Color) -> void :
		var rr: float = r + grow
		ci.draw_circle(c + Vector2( - hw, 0), rr, col, true, -1.0, true)
		ci.draw_circle(c + Vector2(hw, 0), rr, col, true, -1.0, true)
		if hw > 0.0:
			ci.draw_rect(Rect2(c.x - hw, c.y - rr, hw * 2.0, rr * 2.0), col)
	pill.call(1.6, Color(0.05, 0.01, 0.01, 0.9))
	pill.call(0.0, ALERT.darkened(0.18))
	pill.call(-1.2, ALERT)
	ci.draw_rect(Rect2(c.x - hw - r * 0.5, c.y - r * 0.72, hw * 2.0 + r, r * 0.42), Color(1, 1, 1, 0.16))
	if text != "":
		UITheme.draw_fit(ci, f, Vector2(c.x - tw * 0.5, c.y + fs * 0.36), text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color.WHITE)


static func draw_inset(ci: CanvasItem, size: Vector2, tint: Color = Color(0, 0, 0, 0)) -> void :
	var top: = Color("07080d")
	var bot: = Color("0b0e16")
	if tint.a > 0.0:
		top = top.lerp(tint, 0.06)
		bot = bot.lerp(tint, 0.1)
	UITheme.polyc(ci, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), size, Vector2(0, size.y)]), PackedColorArray([top, top, bot, bot]))
	var sh0: = Color(0, 0, 0, 0.45)
	var sh1: = Color(0, 0, 0, 0.0)
	UITheme.polyc(ci, PackedVector2Array([Vector2(1, 1), Vector2(size.x - 1, 1), Vector2(size.x - 1, 9), Vector2(1, 9)]), PackedColorArray([sh0, sh0, sh1, sh1]))
	ci.draw_rect(Rect2(0.5, 0.5, size.x - 1, size.y - 1), Color(0, 0, 0, 0.85), false, 1.0)
	ci.draw_rect(Rect2(1.5, 1.5, size.x - 3, size.y - 3), Color(BORDER_HI, 0.28), false, 1.0)
	ci.draw_line(Vector2(3, size.y - 1.5), Vector2(size.x - 3, size.y - 1.5), Color(1.0, 0.85, 0.6, 0.07), 1.0)


static var _caps: FontVariation



static func caps_font() -> FontVariation:
	if _caps == null:
		_caps = FontVariation.new()
		_caps.base_font = font_bold
		_caps.spacing_glyph = 1
	return _caps





static var fit_audit: = false

static var _NUMERIC: = RegEx.create_from_string("^[0-9\\s.,+\\-−%×!kKMB/:·()]+$")
static var fit_log: Dictionary = {}


static func fit_size(font: Font, text: String, width: float, size: int) -> int:
	if width <= 0.0 or text == "" or font == null:
		return size
	var s: = size
	var lo: = maxi(8, int(round(size * 0.72)))
	while s > lo and font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, s).x > width:
		s -= 1
	return s


static func fit_trim(font: Font, text: String, width: float, size: int) -> String:
	if width <= 0.0 or font == null or font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x <= width:
		return text
	var t: = text
	while t.length() > 1 and font.get_string_size(t + "…", HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width:
		t = t.substr(0, t.length() - 1)
	return t.strip_edges() + "…"



static func fit_lines(l: Label, max_lines: int, min_size: int = 10) -> void :
	if not l.has_meta("wrap_base"):
		l.set_meta("wrap_base", l.get_theme_font_size("font_size"))
	var fs: int = int(l.get_meta("wrap_base"))
	l.add_theme_font_size_override("font_size", fs)
	while fs > min_size and l.get_line_count() > max_lines:
		fs -= 1
		l.add_theme_font_size_override("font_size", fs)



static func stack_below(head: Label, sub: Label, bottom: float = 128.0) -> void :

	if not head.has_meta("wrap_base"):
		head.set_meta("wrap_base", head.get_theme_font_size("font_size"))
	var base: int = int(head.get_meta("wrap_base"))
	var hf: = head.get_theme_font("font")
	var fs: = base
	var widest: = ""
	for w: String in head.text.split(" ", false):
		if hf.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, base).x > hf.get_string_size(widest, HORIZONTAL_ALIGNMENT_LEFT, -1, base).x:
			widest = w
	while fs > 10 and hf.get_string_size(widest, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > head.size.x:
		fs -= 1
	head.add_theme_font_size_override("font_size", fs)
	head.autowrap_mode = TextServer.AUTOWRAP_WORD
	while fs > 10 and head.get_line_count() > 2:
		fs -= 1
		head.add_theme_font_size_override("font_size", fs)
	var lines: int = maxi(1, head.get_line_count())
	var lh: float = head.get_theme_font("font").get_height(fs)
	head.size.y = lh * lines
	sub.position.y = head.position.y + lh * lines + 2.0
	var slh: float = sub.get_theme_font("font").get_height(sub.get_theme_font_size("font_size"))
	sub.max_lines_visible = maxi(1, int((bottom - sub.position.y) / slh))
	sub.size.y = slh * sub.max_lines_visible




static func split_two(font: Font, text: String, width: float, size: int) -> PackedStringArray:
	var sp: = text.rfind(" ")
	while sp > 0 and font.get_string_size(text.substr(0, sp), HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width:
		sp = text.rfind(" ", sp - 1)
	if sp > 0:
		return PackedStringArray([text.substr(0, sp), text.substr(sp + 1)])
	var hy: = text.find("-")
	if hy > 0 and hy < text.length() - 1:
		return PackedStringArray([text.substr(0, hy + 1), text.substr(hy + 1)])
	var cut: = text.length() / 2
	while cut < text.length() - 1 and font.get_string_size(text.substr(0, cut + 1), HORIZONTAL_ALIGNMENT_LEFT, -1, size).x <= width:
		cut += 1
	while cut > 1 and font.get_string_size(text.substr(0, cut), HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width:
		cut -= 1
	while cut < text.length() - 1 and _combining(text.unicode_at(cut)):
		cut += 1
	while cut > 1 and text.unicode_at(cut - 1) >= 3648 and text.unicode_at(cut - 1) <= 3652:
		cut -= 1
	return PackedStringArray([text.substr(0, cut), text.substr(cut)])


static func _combining(c: int) -> bool:
	return c == 3633 or (c >= 3636 and c <= 3642) or (c >= 3655 and c <= 3662) or c == 12540 or c == 12289 or c == 12290 or c == 65281


static func _fit_note(where: String, text: String, size: int, s: int, trimmed: bool) -> void :
	if fit_audit and (trimmed or s < int(round(size * 0.86))):
		fit_log["%s | %s" % [where, text]] = "%d->%d%s" % [size, s, " TRIM" if trimmed else ""]


static func draw_fit(ci: CanvasItem, font: Font, pos: Vector2, text: String, align: int = HORIZONTAL_ALIGNMENT_LEFT, width: float = -1.0, fsize: float = 16, color: Color = Color(1, 1, 1), jst: int = 3, dir: int = 0, ori: int = 0) -> void :
	var size: = int(fsize)
	var s: = size
	if width > 0.0:
		s = fit_size(font, text, width, size)
		var t: = fit_trim(font, text, width, s)
		if s != size or t != text:
			_fit_note(str(ci.get_path()) if ci.is_inside_tree() else ci.get_class(), text, size, s, t != text)
			pos.y -= (size - s) * 0.35
			text = t
	ci.draw_string(font, pos, text, align, width, s, color, jst, dir, ori)


static func draw_fit_outline(ci: CanvasItem, font: Font, pos: Vector2, text: String, align: int = HORIZONTAL_ALIGNMENT_LEFT, width: float = -1.0, fsize: float = 16, osize: float = 1, color: Color = Color(1, 1, 1), jst: int = 3, dir: int = 0, ori: int = 0) -> void :
	var size: = int(fsize)
	var s: = size
	if width > 0.0:
		s = fit_size(font, text, width, size)
		var t: = fit_trim(font, text, width, s)
		if s != size or t != text:
			pos.y -= (size - s) * 0.35
			text = t
	ci.draw_string_outline(font, pos, text, align, width, s, int(osize), color, jst, dir, ori)




static func on_node_added(n: Node) -> void :
	if not (n is Button or n is Label) or n.get_parent() is Container:
		return
	var c: = n as Control
	if c.has_meta("fit_w"):
		return
	if c.size.x < 8.0:
		return

	if str(c.get("text")) != "" and c.size.x <= c.get_combined_minimum_size().x + 0.5:
		return
	if n is Label and ((n as Label).autowrap_mode != TextServer.AUTOWRAP_OFF or (n as Label).text.contains("\n")):
		return
	c.set_meta("fit_w", c.size.x)
	if n is Button:
		(n as Button).clip_text = true
		(n as Button).text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS


static func fit_buttons(n: Node) -> void :
	if (n is Button or n is Label) and (n as Control).visible and n.has_meta("fit_w"):
		_fit_button(n as Control)
	for c: Node in n.get_children():
		if c is CanvasItem and not (c as CanvasItem).visible:
			continue
		fit_buttons(c)


static func _fit_button(b: Control) -> void :
	var text: String = str(b.get("text"))
	if b is Label:
		var lb: = b as Label
		if text.contains("\n") or lb.autowrap_mode != TextServer.AUTOWRAP_OFF:
			if lb.clip_text:
				lb.clip_text = false
			return
		if lb.clip_text:
			b.set_meta("fit_w", b.size.x)
	if text.length() <= 2 or b.size.x < 8.0 or text.contains("\n"):
		return
	if b is Label and _NUMERIC.search(text) != null:
		return
	var key: = "%s|%d" % [text, int(b.size.x)]
	if b.get_meta("fit_key", "") == key:
		return
	b.set_meta("fit_key", key)
	if not b.has_meta("fit_base"):
		b.set_meta("fit_base", b.get_theme_font_size("font_size"))
	var base: int = int(b.get_meta("fit_base"))
	var font: = b.get_theme_font("font")
	var sb: StyleBox = b.get_theme_stylebox("normal") if b is Button else null
	var w0: float = float(b.get_meta("fit_w")) if b is Label else b.size.x
	var avail: = w0 - (sb.get_margin(SIDE_LEFT) + sb.get_margin(SIDE_RIGHT) if sb != null else 0.0) - (2.0 if b is Button else 0.0)
	if b is Button and (b as Button).icon != null:
		var iw: float = (b as Button).icon.get_width()
		var mx: int = b.get_theme_constant("icon_max_width")
		if mx > 0:
			iw = minf(iw, mx)
		avail -= iw + b.get_theme_constant("h_separation")
	var s: = fit_size(font, text, avail, base)
	if s != b.get_theme_font_size("font_size"):
		b.add_theme_font_size_override("font_size", s)
	var trimmed: bool = font != null and font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, s).x > avail

	if trimmed and b is Button and sb != null and sb.get_margin(SIDE_LEFT) + sb.get_margin(SIDE_RIGHT) > 6.0:
		var gain: float = sb.get_margin(SIDE_LEFT) + sb.get_margin(SIDE_RIGHT) - 6.0
		for st: String in ["normal", "hover", "pressed", "disabled", "hover_pressed", "focus"]:
			var o: StyleBox = b.get_theme_stylebox(st)
			if o != null:
				var d: StyleBox = o.duplicate()
				d.content_margin_left = 3
				d.content_margin_right = 3
				b.add_theme_stylebox_override(st, d)
		avail += gain
		s = fit_size(font, text, avail, base)
		b.add_theme_font_size_override("font_size", s)
		trimmed = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, s).x > avail
	if b is Label and (s != base or trimmed):
		var lb: = b as Label
		lb.clip_text = true
		lb.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		b.size.x = w0
		b.set_meta("fit_key", "%s|%d" % [text, int(b.size.x)])
	_fit_note(str(b.get_path()), text, base, s, trimmed)




const SUP_TEAL: = Color("5fd3c6")

static func draw_stone_socket(ci: CanvasItem, sz: Vector2, fc: Color = SUP_TEAL) -> void :

	var ult: bool = fc != SUP_TEAL
	var top: = Color("2d0c10") if ult else Color("0c2a2d")
	var bot: = Color("160608") if ult else Color("061416")
	UITheme.polyc(ci, PackedVector2Array([Vector2(1, 1), Vector2(sz.x - 1, 1), Vector2(sz.x - 1, sz.y - 1), Vector2(1, sz.y - 1)]), 
		PackedColorArray([top, top, bot, bot]))
	UiFx.glow_at(ci, sz * 0.5, sz.x * 0.6, Color(fc, 0.22))
	var c: Vector2 = sz * 0.5
	var r: float = sz.x * 0.36
	ci.draw_circle(c, r + 2.0, Color(0, 0, 0, 0.75))
	ci.draw_circle(c, r, Color("1e0a0c") if ult else Color("0a1c1e"))
	ci.draw_circle(c + Vector2(0, r * 0.18), r * 0.82, Color("31100f") if ult else Color("102e31"))
	ci.draw_arc(c, r, 0.0, TAU, 32, Color(fc, 0.85), 1.5, true)
	ci.draw_arc(c, r - 2.5, PI * 1.1, PI * 1.9, 12, Color(fc.lightened(0.4), 0.35), 1.0, true)
	for k in 4:
		var a: float = PI * 0.25 + k * PI * 0.5
		var p: Vector2 = c + Vector2(cos(a), sin(a)) * (r + 1.0)
		UITheme.poly(ci, PackedVector2Array([p + Vector2(0, -2.5), p + Vector2(2.5, 0), p + Vector2(0, 2.5), p + Vector2(-2.5, 0)]), Color(fc, 0.9))



static func draw_sup_badge(ci: CanvasItem, sz: Vector2, owned: bool) -> void :
	var c: = Vector2(sz.x - 8.0, 8.0)
	var rr: = 6.5
	ci.draw_circle(c, rr + 1.5, Color(0, 0, 0, 0.85))
	if owned:
		ci.draw_circle(c, rr, Color("3a4046"))
		ci.draw_polyline(PackedVector2Array([c + Vector2(-3.2, 0.2), c + Vector2(-0.8, 2.6), c + Vector2(3.4, -2.6)]), Color("c9ced3"), 1.8, true)
	else:
		ci.draw_circle(c, rr, Color("2f9e4f"))
		ci.draw_line(c + Vector2(-3.5, 0), c + Vector2(3.5, 0), Color.WHITE, 2.0)
		ci.draw_line(c + Vector2(0, -3.5), c + Vector2(0, 3.5), Color.WHITE, 2.0)





static func accent_btn(b: Button, col: Color, toggle_dim: = false, radius: = 5) -> void :
	var base: = Color(0.055, 0.062, 0.085)
	var mk: = func(k: float, border: Color, bw: int) -> StyleBoxFlat:
		var s: = StyleBoxFlat.new()
		s.bg_color = base.lerp(col, k)
		s.border_color = border
		s.set_border_width_all(bw)
		s.border_width_bottom = bw + 1
		s.set_corner_radius_all(radius)
		s.anti_aliasing = true
		s.content_margin_left = 8
		s.content_margin_right = 8
		s.shadow_color = Color(0, 0, 0, 0.35)
		s.shadow_size = 2
		s.shadow_offset = Vector2(0, 1)
		return s
	b.add_theme_stylebox_override("normal", mk.call(0.1, Color(col, 0.5), 1))
	b.add_theme_stylebox_override("hover", mk.call(0.2, Color(col, 0.9), 1))
	b.add_theme_stylebox_override("pressed", mk.call(0.34, col.lightened(0.15), 1))
	b.add_theme_stylebox_override("hover_pressed", mk.call(0.42, col.lightened(0.3), 1))
	var dis: StyleBoxFlat = mk.call(0.03, Color(col, 0.16), 1)
	dis.shadow_size = 0
	b.add_theme_stylebox_override("disabled", dis)
	b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	var on_col: Color = col.lightened(0.45)
	b.add_theme_color_override("font_color", Color(col.lightened(0.25), 0.55) if toggle_dim else on_col)
	b.add_theme_color_override("font_hover_color", on_col.lightened(0.2))
	b.add_theme_color_override("font_pressed_color", Color(1, 0.98, 0.92))
	b.add_theme_color_override("font_hover_pressed_color", Color.WHITE)
	b.add_theme_color_override("font_focus_color", on_col)
	b.add_theme_color_override("font_disabled_color", Color(col, 0.3))
	b.add_theme_color_override("icon_disabled_color", Color(1, 1, 1, 0.3))



static func close_button(accent: Color = Color(0, 0, 0, 0)) -> Button:
	var b: = CloseBtn.new()
	b.tint = accent
	return b


class CloseBtn extends Button:
	var tint: = Color(0, 0, 0, 0)
	var _hov: = 0.0

	func _init() -> void :
		text = ""
		focus_mode = Control.FOCUS_NONE
		size = Vector2(28, 28)
		custom_minimum_size = Vector2(28, 28)
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		var e: = StyleBoxEmpty.new()
		for s: String in ["normal", "hover", "pressed", "disabled", "focus", "hover_pressed"]:
			add_theme_stylebox_override(s, e)
		mouse_entered.connect( func() -> void : _hov = 1.0;queue_redraw())
		mouse_exited.connect( func() -> void : _hov = 0.0;queue_redraw())
		button_down.connect(queue_redraw)
		button_up.connect(queue_redraw)

	func _draw() -> void :
		var sz: = size
		var down: = is_pressed()
		var g: Color = UITheme.GOLD.darkened(0.12)
		if tint.a > 0.0:
			g = g.lerp(tint, 0.25)
		var gx: Color = g.lightened(0.3) if _hov > 0.0 else g

		var top: = Color("1b2138").lerp(Color("3a2a14"), 0.6 * _hov)
		var bot: = Color("080a12").lerp(Color("1c140a"), 0.6 * _hov)
		if down:
			top = top.darkened(0.35)
			bot = bot.darkened(0.2)
		UITheme.polyc(self, PackedVector2Array([Vector2(1, 1), Vector2(sz.x - 1, 1), sz - Vector2(1, 1), Vector2(1, sz.y - 1)]), PackedColorArray([top, top, bot, bot]))

		draw_rect(Rect2(Vector2(0.5, 0.5), sz - Vector2.ONE), Color(0, 0, 0, 0.9), false, 1.0)
		draw_rect(Rect2(Vector2(1.5, 1.5), sz - Vector2(3, 3)), gx, false, 1.0)
		draw_rect(Rect2(Vector2(3.5, 3.5), sz - Vector2(7, 7)), Color(g, 0.3), false, 1.0)

		draw_line(Vector2(4, 2.5), Vector2(sz.x - 4, 2.5), Color(1.0, 0.93, 0.75, 0.12 + 0.1 * _hov), 1.0)

		var c: = sz * 0.5 + (Vector2(0, 1) if down else Vector2.ZERO)
		var k: float = 6.0
		for pass_i in 2:
			var col: Color = Color(0, 0, 0, 0.9) if pass_i == 0 else gx
			var w: float = 4.6 if pass_i == 0 else 2.4
			var off: = Vector2(0, 1) if pass_i == 0 else Vector2.ZERO
			draw_line(c + off + Vector2( - k, - k), c + off + Vector2(k, k), col, w, true)
			draw_line(c + off + Vector2( - k, k), c + off + Vector2(k, - k), col, w, true)

		UITheme.poly(self, PackedVector2Array([c + Vector2(0, -2), c + Vector2(2, 0), c + Vector2(0, 2), c + Vector2(-2, 0)]), gx.lightened(0.35))





static func poly_ok(pts: PackedVector2Array) -> bool:
	if pts.size() < 3:
		return false
	for p: Vector2 in pts:
		if not p.is_finite():
			return false
	return not Geometry2D.triangulate_polygon(pts).is_empty()


static func poly(ci: CanvasItem, pts: PackedVector2Array, col: Color, uvs: PackedVector2Array = PackedVector2Array(), tex: Texture2D = null) -> void :
	if poly_ok(pts):
		ci.draw_colored_polygon(pts, col, uvs, tex)


static func polyc(ci: CanvasItem, pts: PackedVector2Array, cols: PackedColorArray, uvs: PackedVector2Array = PackedVector2Array(), tex: Texture2D = null) -> void :
	if poly_ok(pts):
		ci.draw_polygon(pts, cols, uvs, tex)
