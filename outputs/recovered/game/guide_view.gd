class_name GuideView
extends Control




const SIZE: = Vector2(900, 560)
const NAV_W: = 214.0
const ROW_H: = 38.0
const PAD: = 18.0
const HEAD_H: = 76.0

const SECTIONS: Array = [
	["Getting Started", "e2b866", ["basics", "classes", "shop", "stats", "keys"]], 
	["Gear & Crafting", "ff9a4a", ["rarity", "smith", "gems", "runes"]], 
	["Your Hero", "7fb6ff", ["abilities", "effects", "pets", "potions", "life", "zenith"]], 
	["The World", "ff6a5a", ["monsters", "uber", "endless"]], 
	["Trade & Ranks", "8fd08a", ["storage", "trading", "ranks"]], 
]

var chapter: = "basics"
var _query: = ""
var _search: LineEdit
var _nav: VBoxContainer
var _nav_scroll: ScrollContainer
var _rows: = {}
var _icon: TextureRect
var _title: Label
var _sub: Label
var _text: RichTextLabel
var _none: Label
var _bodies: = {}
var _heads: = {}
var _sec_rows: Array = []
var _header: GuideHeader
var _chips: HFlowContainer
var _order: Array = []
signal tour_requested
const MIRA_H: = 96.0


static func section_of(id: String) -> Array:
	for sec: Array in SECTIONS:
		if id in sec[2]:
			return sec
	return ["Guide", "e2b866", []]


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	clip_contents = true


func _ready() -> void :
	for sec: Array in SECTIONS:
		for cid: String in sec[2]:
			_order.append(cid)
	for ch: Dictionary in GuideData.CHAPTERS:
		if not (str(ch["id"]) in _order):
			_order.append(str(ch["id"]))
	for ch: Dictionary in GuideData.CHAPTERS:
		var cid2: String = str(ch["id"])
		var filled: Array = _fill_heads(L.xl(str(ch["body"])))
		_bodies[cid2] = str(filled[0]) + _footer(cid2)
		_heads[cid2] = filled[1]

	var nav_bg: = Panel.new()
	nav_bg.add_theme_stylebox_override("panel", UITheme.box(Color(UITheme.BG_SLOT, 0.7), UITheme.BORDER, 1, 4))
	nav_bg.size = Vector2(NAV_W, SIZE.y)
	nav_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(nav_bg)
	_search = LineEdit.new()
	_search.position = Vector2(8, 8)
	_search.size = Vector2(NAV_W - 16, 30)
	_search.placeholder_text = L.t("guide_search")
	_search.clear_button_enabled = true
	_search.add_theme_font_size_override("font_size", 13)
	_search.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG, UITheme.BORDER, 1, 3, 30, 4))
	_search.add_theme_stylebox_override("focus", UITheme.box(UITheme.BG, UITheme.BORDER_HI, 1, 3, 30, 4))
	_search.text_changed.connect( func(t: String) -> void :
		_query = t.strip_edges().to_lower()
		_apply_filter())
	add_child(_search)
	var lens: = TextureRect.new()
	lens.texture = Art.tex("icons/ls/search")
	lens.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	lens.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	lens.position = Vector2(14, 14)
	lens.size = Vector2(18, 18)
	lens.modulate = Color(1, 1, 1, 0.75)
	lens.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(lens)
	_nav_scroll = ScrollContainer.new()
	_nav_scroll.position = Vector2(4, 46)
	_nav_scroll.size = Vector2(NAV_W - 8, SIZE.y - 52 - MIRA_H)
	_nav_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	add_child(_nav_scroll)
	_nav = VBoxContainer.new()
	_nav.custom_minimum_size = Vector2(NAV_W - 12, 0)
	_nav.add_theme_constant_override("separation", 2)
	_nav_scroll.add_child(_nav)
	for sec: Array in SECTIONS:
		var sr: = SectionRow.new()
		sr.title = L.x(str(sec[0]))
		sr.col = Color(str(sec[1]))
		sr.custom_minimum_size = Vector2(NAV_W - 12, 26)
		_nav.add_child(sr)
		_sec_rows.append([sr, sec[2]])
		for cid: String in sec[2]:
			var ch: Dictionary = _chapter(cid)
			if ch.is_empty():
				continue
			var row: = ChapterRow.new()
			row.id = cid
			row.title = L.x(str(ch["title"]))
			row.icon = Art.tex(str(ch["icon"]))
			row.col = Color(str(sec[1]))
			row.custom_minimum_size = Vector2(NAV_W - 12, ROW_H)
			row.picked.connect( func(id: String) -> void :
				Sfx.play("click")
				show_chapter(id))
			_nav.add_child(row)
			_rows[row.id] = row
	_build_mira()
	_none = UITheme.label(L.t("guide_none"), 13, UITheme.TEXT_DIM)
	_none.position = Vector2(16, 56)
	_none.visible = false
	add_child(_none)

	var x0: = NAV_W + PAD
	_header = GuideHeader.new()
	_header.position = Vector2(x0 - 6, 0)
	_header.size = Vector2(SIZE.x - x0 + 6, HEAD_H)
	add_child(_header)
	_icon = TextureRect.new()
	_title = Label.new()
	_sub = Label.new()
	_chips = HFlowContainer.new()
	_chips.position = Vector2(x0, HEAD_H + 8)
	_chips.size = Vector2(SIZE.x - x0 - 8, 26)
	_chips.add_theme_constant_override("h_separation", 6)
	_chips.add_theme_constant_override("v_separation", 6)
	add_child(_chips)
	_text = RichTextLabel.new()
	_text.bbcode_enabled = true
	_text.scroll_active = true
	_text.selection_enabled = false
	_text.position = Vector2(x0, HEAD_H + 44)
	_text.size = Vector2(SIZE.x - x0 - 4, SIZE.y - HEAD_H - 48)
	_text.meta_clicked.connect( func(meta: Variant) -> void :
		var m: = str(meta)
		if m.begins_with("go:"):
			Sfx.play("click")
			show_chapter(m.substr(3)))
	_text.add_theme_font_override("normal_font", UITheme.font_body)
	_text.add_theme_font_override("bold_font", UITheme.font_bold)
	_text.add_theme_font_size_override("normal_font_size", 15)
	_text.add_theme_constant_override("paragraph_separation", 2)
	_text.add_theme_font_size_override("bold_font_size", 15)
	_text.add_theme_font_size_override("mono_font_size", 13)
	_text.add_theme_color_override("default_color", UITheme.TEXT)
	_text.add_theme_constant_override("line_separation", 3)
	_text.add_theme_constant_override("table_h_separation", 18)
	_text.add_theme_constant_override("table_v_separation", 4)
	_text.add_theme_color_override("table_odd_row_bg", Color(1, 1, 1, 0.035))
	_text.add_theme_color_override("table_even_row_bg", Color(0, 0, 0, 0))
	_text.meta_underlined = false
	add_child(_text)
	show_chapter(chapter)



func _build_mira() -> void :
	var y0: float = SIZE.y - MIRA_H
	var line: = ColorRect.new()
	line.color = Color(UITheme.GOLD, 0.25)
	line.position = Vector2(10, y0)
	line.size = Vector2(NAV_W - 20, 1)
	line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(line)
	var pic: = TextureRect.new()
	var tex: Texture2D = Tutorial.portrait()
	pic.texture = tex if tex != null else Art.tex("icons/ls/book")
	pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pic.position = Vector2(10, y0 + 10)
	pic.size = Vector2(56, 56)
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(pic)
	var frame: = Panel.new()
	frame.add_theme_stylebox_override("panel", UITheme.box(Color(0, 0, 0, 0), Color("c9a24a"), 1, 2))
	frame.position = pic.position
	frame.size = pic.size
	frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(frame)
	var hi: = UITheme.label(L.t("guide_mira_hi"), 11, UITheme.TEXT)
	hi.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hi.position = Vector2(74, y0 + 8)
	hi.size = Vector2(NAV_W - 82, 44)
	hi.clip_text = true
	add_child(hi)


	_fit_hi.call_deferred(hi)
	var b: = Button.new()
	b.text = L.t("guide_mira_btn")
	b.clip_text = true
	b.focus_mode = Control.FOCUS_NONE
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_font_override("font", UITheme.font_bold)
	b.add_theme_font_size_override("font_size", 11)
	b.add_theme_stylebox_override("normal", UITheme.box(Color("1b243d"), Color("c9a24a"), 1, 3, 8, 3))
	b.add_theme_stylebox_override("hover", UITheme.box(Color("232e4e"), Color("ffd37a"), 1, 3, 8, 3))
	b.add_theme_stylebox_override("pressed", UITheme.box(Color("141a2c"), Color("c9a24a"), 1, 3, 8, 3))
	b.add_theme_color_override("font_color", Color("ffe1a0"))
	b.position = Vector2(74, y0 + 52)
	b.size = Vector2(NAV_W - 84, 26)
	b.pressed.connect( func() -> void :
		Sfx.play("click")
		tour_requested.emit())
	add_child(b)



func show_chapter(id: String) -> void :
	var ch: Dictionary = {}
	for c: Dictionary in GuideData.CHAPTERS:
		if str(c["id"]) == id:
			ch = c
	if ch.is_empty() or _text == null:
		return
	chapter = id
	for rid: String in _rows:
		_rows[rid].on = rid == id
		_rows[rid].queue_redraw()
	_icon.texture = Art.tex(str(ch["icon"]))
	_title.text = L.x(str(ch["title"]))
	_sub.text = L.x(str(ch["sub"]))
	var sec: Array = section_of(id)
	_header.setup(Art.tex(str(ch["icon"])), L.x(str(ch["title"])), L.x(str(ch["sub"])), L.x(str(sec[0])), Color(str(sec[1])), _order.find(id) + 1, _order.size())
	_build_chips(id, Color(str(sec[1])))
	var body: String = _bodies[id]
	if _query.length() >= 2:
		body = _mark(body, _query)
	_text.text = body
	_text.scroll_to_line(0)



func _apply_filter() -> void :
	var first: = ""
	var any: = false
	for ch: Dictionary in GuideData.CHAPTERS:
		var id: String = str(ch["id"])
		var hay: String = (L.x(str(ch["title"])) + " " + L.x(str(ch["sub"])) + " " + _plain(L.xl(str(ch["body"])))).to_lower()
		var hit: bool = _query == "" or hay.contains(_query)
		_rows[id].visible = hit
		if hit:
			any = true
			if first == "":
				first = id
	_none.visible = not any
	for sr: Array in _sec_rows:
		var vis: = false
		for cid: String in sr[1]:
			if _rows.has(cid) and _rows[cid].visible:
				vis = true
		sr[0].visible = vis
	if first != "" and ( not _rows[chapter].visible or _query != ""):
		show_chapter(chapter if _rows[chapter].visible else first)
	elif first != "":
		show_chapter(chapter)



static func _fill(src: String) -> String:
	var t: = src
	t = t.replace("{h}", "[font_size=17][color=#%s][b]" % UITheme.GOLD.to_html(false)).replace("{/h}", "[/b][/color][/font_size]")
	t = t.replace("{k}", "[bgcolor=#%s][color=#%s][b] " % [Color("1a1f30").to_html(false), UITheme.GOLD.lightened(0.2).to_html(false)]).replace("{/k}", " [/b][/color][/bgcolor]")
	for i in UITheme.RARITY.size():
		t = t.replace("{c%d}" % i, "[color=#%s]" % UITheme.RARITY[i].to_html(false))
	t = t.replace("{kon}", "[color=#%s]" % UITheme.KON.to_html(false)).replace("{aby}", "[color=#%s]" % UITheme.ABYSSAL.to_html(false))
	t = t.replace("{gr}", "[color=#%s]" % UITheme.GREATER.to_html(false)).replace("{cor}", "[color=#%s]" % UITheme.CORRUPT.to_html(false))
	t = t.replace("{/c}", "[/color]")
	t = t.replace("• ", "[img=8x8]res://assets/ui/guide/bullet.png[/img]  ")
	return t.strip_edges()


static func _chapter(id: String) -> Dictionary:
	for c: Dictionary in GuideData.CHAPTERS:
		if str(c["id"]) == id:
			return c
	return {}




static func _fill_heads(src: String) -> Array:
	var heads: Array = []
	var lines: PackedStringArray = src.strip_edges().split("\n")
	var out: PackedStringArray = []
	var para: = 0
	for li in lines.size():
		var line: String = lines[li]
		if line.begins_with("{h}"):
			var e: int = line.find("{/h}")
			if e > 0:
				var name: String = _plain(line.substr(3, e - 3)).strip_edges()
				if li > 0 and out.size() > 0 and out[out.size() - 1] != "":
					out.append("")
					para += 1
				heads.append([name, para])
				line = "[img=12x12]res://assets/ui/guide/dia.png[/img] " + line
				out.append(_fill(line))
				para += 1
				out.append("[img=560x2]res://assets/ui/guide/rule.png[/img]")
				para += 1
				continue
		out.append(_fill(line) if line != "" else "")
		para += 1
	return ["\n".join(out), heads]


static func _footer(id: String) -> String:
	var order: Array = []
	for sec: Array in SECTIONS:
		order.append_array(sec[2])
	var i: int = order.find(id)
	if i < 0:
		return ""
	var parts: Array = []
	var gold: String = UITheme.GOLD.to_html(false)
	if i > 0:
		var pc: Dictionary = _chapter(str(order[i - 1]))
		parts.append("[url=go:%s][color=#%s]«  %s[/color][/url]" % [order[i - 1], gold, L.x(str(pc.get("title", "")))])
	if i < order.size() - 1:
		var nc: Dictionary = _chapter(str(order[i + 1]))
		parts.append("[url=go:%s][color=#%s]%s  »[/color][/url]" % [order[i + 1], gold, L.x(str(nc.get("title", "")))])
	if parts.is_empty():
		return ""
	return "\n\n[img=560x2]res://assets/ui/guide/rule.png[/img]\n[font_size=13][color=#%s]%s[/color][/font_size]" % [UITheme.TEXT_DIM.to_html(false), "        ·        ".join(parts)]


func _build_chips(id: String, col: Color) -> void :
	for c: Node in _chips.get_children():
		c.queue_free()
	var heads: Array = _heads.get(id, [])
	for h: Array in heads.slice(0, 7):
		var b: = Button.new()
		b.text = str(h[0])
		b.focus_mode = Control.FOCUS_NONE
		b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		b.add_theme_font_override("font", UITheme.font_bold)
		b.add_theme_font_size_override("font_size", 12)
		b.custom_minimum_size = Vector2(0, 24)
		b.add_theme_stylebox_override("normal", UITheme.box(Color(col, 0.08), Color(col, 0.35), 1, 12, 10, 0))
		b.add_theme_stylebox_override("hover", UITheme.box(Color(col, 0.2), Color(col, 0.8), 1, 12, 10, 0))
		b.add_theme_stylebox_override("pressed", UITheme.box(Color(col, 0.3), col, 1, 12, 10, 0))
		b.add_theme_color_override("font_color", col.lerp(UITheme.TEXT, 0.35))
		b.add_theme_color_override("font_hover_color", col.lightened(0.25))
		var hname: String = str(h[0])
		b.pressed.connect( func() -> void :
			Sfx.play("click")
			var ci: int = _text.get_parsed_text().find(hname)
			if ci >= 0:
				_text.scroll_to_paragraph(_text.get_character_paragraph(ci)))
		_chips.add_child(b)
	_chips.visible = not heads.is_empty()

	var x0: = NAV_W + PAD
	var top: float = HEAD_H + (44.0 if not heads.is_empty() else 12.0)
	if heads.size() > 4:
		var w: = 0.0
		for h2: Array in heads.slice(0, 7):
			w += UITheme.font_bold.get_string_size(str(h2[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 26.0
		if w > SIZE.x - x0 - 8:
			top += 30.0
	_text.position = Vector2(x0, top)
	_text.size = Vector2(SIZE.x - x0 - 4, SIZE.y - top - 4)



static func _plain(src: String) -> String:
	var re: = RegEx.new()
	re.compile("\\[[^\\]]*\\]|\\{[^}]*\\}")
	return re.sub(src, "", true)



static func _mark(bb: String, q: String) -> String:
	var out: = ""
	var i: = 0
	var low: = bb.to_lower()
	while i < bb.length():
		if bb[i] == "[":
			var j: = bb.find("]", i)
			if j < 0:
				out += bb.substr(i)
				break
			out += bb.substr(i, j - i + 1)
			i = j + 1
			continue
		if low.substr(i, q.length()) == q:
			out += "[bgcolor=#5a4520]" + bb.substr(i, q.length()) + "[/bgcolor]"
			i += q.length()
			continue
		out += bb[i]
		i += 1
	return out



class ChapterRow:
	extends Control
	signal picked(id: String)
	var id: = ""
	var title: = ""
	var icon: Texture2D
	var on: = false
	var hot: = false
	var col: = UITheme.GOLD
	var fresh: = false

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			hot = false
			queue_redraw())

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			picked.emit(id)
			accept_event()

	func _draw() -> void :
		var r: = Rect2(Vector2(2, 1), size - Vector2(4, 2))
		if on:
			draw_style_box(UITheme.box(Color(col, 0.14), Color(col, 0.45), 1, 4), r)
			draw_rect(Rect2(2, 6, 3, size.y - 12), col)
		elif hot:
			draw_style_box(UITheme.box(Color(1, 0.95, 0.85, 0.05), Color(col, 0.2), 1, 4), r)
		if icon != null:
			draw_texture_rect(icon, Rect2(12, (size.y - 24) * 0.5, 24, 24), false, Color(1, 1, 1, 1.0 if on or hot else 0.78))
		var f: = UITheme.font_bold if on else UITheme.font_body
		var fs: = 14
		var y: = (size.y + f.get_ascent(fs) - f.get_descent(fs)) * 0.5
		UITheme.draw_fit(self, f, Vector2(44, y), title, HORIZONTAL_ALIGNMENT_LEFT, size.x - 50 - (34 if fresh else 0), fs, col.lerp(UITheme.TEXT, 0.25) if on else (UITheme.TEXT if hot else Color(UITheme.TEXT, 0.8)))
		if fresh:
			var br: = Rect2(size.x - 40, (size.y - 16) * 0.5, 32, 16)
			draw_style_box(UITheme.box(Color(UITheme.GREATER, 0.25), Color(UITheme.GREATER, 0.9), 1, 8), br)
			var tw: float = UITheme.font_bold.get_string_size("NEW", HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(br.position.x + (br.size.x - tw) * 0.5, br.position.y + 12), "NEW", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("ffd0c8"))



class SectionRow:
	extends Control
	var title: = ""
	var col: = UITheme.GOLD

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _draw() -> void :
		var f: Font = UITheme.caps_font()
		var y: = size.y - 7.0
		UITheme.draw_fit(self, f, Vector2(10, y), title.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(col, 0.9))
		var w: float = f.get_string_size(title.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		draw_line(Vector2(18 + w, y - 4), Vector2(size.x - 8, y - 4), Color(col, 0.25), 1.0)



class GuideHeader:
	extends Control
	var tex: Texture2D
	var title: = ""
	var sub: = ""
	var section: = ""
	var col: = UITheme.GOLD
	var n: = 1
	var total: = 1
	var _t: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func setup(t: Texture2D, ti: String, su: String, se: String, c: Color, i: int, tot: int) -> void :
		tex = t
		title = ti
		sub = su
		section = se
		col = c
		n = i
		total = tot
		queue_redraw()

	func _process(delta: float) -> void :
		if is_visible_in_tree():
			_t += delta
			queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_style_box(UITheme.box(Color(0.052, 0.06, 0.084, 0.96), Color(col, 0.45), 1, 6), r)

		UITheme.polyc(self, PackedVector2Array([Vector2(1, 1), Vector2(size.x * 0.75, 1), Vector2(size.x * 0.75, size.y - 1), Vector2(1, size.y - 1)]), 
			PackedColorArray([Color(col, 0.2), Color(col, 0.0), Color(col, 0.0), Color(col, 0.2)]))
		draw_line(Vector2(12, size.y - 1), Vector2(size.x - 12, size.y - 1), Color(col, 0.55), 1.0)

		var c: = Vector2(42, size.y * 0.5)
		var pulse: float = 0.5 + 0.5 * sin(_t * 1.8)
		for i in 6:
			draw_circle(c, 30.0 - i * 3.0, Color(col, 0.03 + 0.015 * i + 0.02 * pulse), true, -1.0, true)
		var fr: = Rect2(c - Vector2(25, 25), Vector2(50, 50))
		UITheme.poly(self, PackedVector2Array([c + Vector2(0, -31), c + Vector2(31, 0), c + Vector2(0, 31), c + Vector2(-31, 0)]), Color(0.033, 0.038, 0.053, 0.95))
		draw_polyline(PackedVector2Array([c + Vector2(0, -31), c + Vector2(31, 0), c + Vector2(0, 31), c + Vector2(-31, 0), c + Vector2(0, -31)]), Color(col, 0.85), 1.5, true)
		if tex != null:
			draw_texture_rect(tex, fr.grow(-10), false)

		var x: = 86.0
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(x, 20), "%s   ·   %d / %d" % [section.to_upper(), n, total], HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(col, 0.85))
		for o: Vector2 in [Vector2(1, 1), Vector2(-1, 1), Vector2(1, -1), Vector2(-1, -1)]:
			UITheme.draw_fit(self, UITheme.font_title, Vector2(x, 46) + o, title, HORIZONTAL_ALIGNMENT_LEFT, size.x - x - 12, 24, Color(0, 0, 0, 0.45))
		UITheme.draw_fit(self, UITheme.font_title, Vector2(x, 46), title, HORIZONTAL_ALIGNMENT_LEFT, size.x - x - 12, 24, col.lerp(UITheme.GOLD, 0.4).lightened(0.1))
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x + 1, 66), sub, HORIZONTAL_ALIGNMENT_LEFT, size.x - x - 12, 13, UITheme.TEXT_DIM)



func _fit_hi(hi: Label) -> void :
	if not is_instance_valid(hi):
		return
	var fs: = 11
	while fs > 8 and hi.get_line_count() > hi.get_visible_line_count():
		fs -= 1
		hi.add_theme_font_size_override("font_size", fs)
		hi.add_theme_constant_override("line_spacing", 0)
