class_name PatchNotesView
extends Control



const SIZE: = Vector2(900, 560)
const BANNER_H: = 150.0
const CARD_W: = 862.0
const IMG: = 92.0

var ver: = ""
var _scroll: ScrollContainer
var _list: VBoxContainer
var _banner: Banner
var _vers: HBoxContainer


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	clip_contents = true
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS


func _ready() -> void :
	_banner = Banner.new()
	_banner.position = Vector2.ZERO
	_banner.size = Vector2(SIZE.x, BANNER_H)
	add_child(_banner)
	_vers = HBoxContainer.new()
	_vers.add_theme_constant_override("separation", 6)
	_vers.position = Vector2(SIZE.x - 14, 12)
	add_child(_vers)
	_scroll = ScrollContainer.new()
	_scroll.position = Vector2(8, BANNER_H + 8)
	_scroll.size = Vector2(SIZE.x - 10, SIZE.y - BANNER_H - 12)
	_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	add_child(_scroll)
	_list = VBoxContainer.new()
	_list.custom_minimum_size = Vector2(CARD_W, 0)
	_list.add_theme_constant_override("separation", 10)
	_scroll.add_child(_list)
	show_patch(PatchNotes.latest())


func show_patch(v: String) -> void :
	var p: Dictionary = PatchNotes.find(v)
	if p.is_empty():
		return
	ver = v
	_banner.ver = v
	_banner.head = L.x(str(p["head"]))
	_banner.art = Art.tex(str(p["art"])) if str(p.get("art", "")) != "" else null
	_banner.queue_redraw()
	for c in _list.get_children():
		_list.remove_child(c)
		c.queue_free()
	for cd: Dictionary in p["cards"]:
		_list.add_child(_card(cd))
	_list.add_child(_spacer(6))
	_scroll.scroll_vertical = 0

	for c2 in _vers.get_children():
		_vers.remove_child(c2)
		c2.queue_free()
	if PatchNotes.PATCHES.size() > 1:
		for pp: Dictionary in PatchNotes.PATCHES:
			var pv: String = str(pp["ver"])
			var b: = Button.new()
			b.text = pv
			b.focus_mode = Control.FOCUS_NONE
			b.add_theme_font_size_override("font_size", 12)
			var on: bool = pv == ver
			b.add_theme_color_override("font_color", UITheme.GOLD if on else UITheme.TEXT_DIM)
			for sn: String in ["normal", "hover", "pressed"]:
				b.add_theme_stylebox_override(sn, UITheme.box(Color(0, 0, 0, 0.55 if sn != "hover" else 0.75), Color(UITheme.GOLD, 0.8 if on else 0.3), 1, 4, 8, 2))
			b.pressed.connect( func() -> void :
				Sfx.play("click")
				show_patch(pv))
			_vers.add_child(b)
		_vers.position.x = SIZE.x - 14 - _vers.get_combined_minimum_size().x


func _spacer(h: float) -> Control:
	var c: = Control.new()
	c.custom_minimum_size = Vector2(1, h)
	return c


func _card(cd: Dictionary) -> Control:
	var cat: String = str(cd["cat"])
	var col: = Color(str(PatchNotes.CAT_COL.get(cat, "f0c66a")))
	var card: = PanelContainer.new()
	card.custom_minimum_size = Vector2(CARD_W, IMG + 20)
	card.add_theme_stylebox_override("panel", UITheme.box(Color("101422"), Color(col, 0.45), 1, 6, 10, 10))
	var row: = HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	card.add_child(row)
	var img: = ImgBox.new()
	img.path = str(cd["img"])
	img.col = col
	img.custom_minimum_size = Vector2(IMG, IMG)
	img.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	row.add_child(img)
	var col_box: = VBoxContainer.new()
	col_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col_box.add_theme_constant_override("separation", 4)
	row.add_child(col_box)
	var head: = HBoxContainer.new()
	head.add_theme_constant_override("separation", 10)
	col_box.add_child(head)
	var chip: = Chip.new()
	chip.text = L.t("pn_cat_" + cat).to_upper()
	chip.col = col
	chip.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	head.add_child(chip)
	var title: String = L.t("cls_" + str(cd["cls"])) if cd.has("cls") else L.x(str(cd["title"]))
	var tl: = UITheme.outline(UITheme.label(title, 19, Color.WHITE, true), 3, Color(0, 0, 0, 0.7))
	head.add_child(tl)
	var txt: = RichTextLabel.new()
	txt.bbcode_enabled = true
	txt.fit_content = true
	txt.scroll_active = false
	txt.selection_enabled = false
	txt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	txt.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	txt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	txt.add_theme_font_override("normal_font", UITheme.font_body)
	txt.add_theme_font_override("bold_font", UITheme.font_bold)
	txt.add_theme_font_size_override("normal_font_size", 14)
	txt.add_theme_font_size_override("bold_font_size", 14)
	txt.add_theme_color_override("default_color", UITheme.TEXT)
	txt.add_theme_constant_override("line_separation", 2)
	var dot: String = "[color=#%s]◆[/color]  " % col.to_html(false)
	var lines: Array = []
	for l: Variant in cd.get("lines", []):
		lines.append(dot + L.x(str(l)))
	for b: Array in cd.get("bal", []):
		var id: String = str(b[0])
		var nm: String = L.x(str(KitData.TALENTS[id]["name"])) if KitData.TALENTS.has(id) else id
		if b.size() >= 3:
			lines.append("%s[b]%s[/b]   [color=#9aa0b4]%s[/color]  [color=#%s]→[/color]  [b][color=#7fe08a]%s[/color][/b]" % [dot, nm, str(b[1]), col.to_html(false), str(b[2])])
		else:
			lines.append("%s[b]%s[/b]   [color=#%s]%s[/color]  %s" % [dot, nm, col.to_html(false), L.t("pn_now"), L.talent_desc(id, 1, false)])
	txt.text = "\n".join(lines)
	col_box.add_child(txt)


	if cd.has("grid"):
		var fl: = HFlowContainer.new()
		fl.add_theme_constant_override("h_separation", 4)
		fl.add_theme_constant_override("v_separation", 4)
		var ents: Array = []
		if str(cd["grid"]) == "ult_charms":
			for bid: String in BlessData.ULT_ORDER:
				var bd: Dictionary = BlessData.BLESSINGS[bid]
				ents.append(["icons/bless/" + bid, L.x(str(bd["name"])) + "\n" + L.t("rar_ultimate") + "\n" + L.uq_desc(bd), UITheme.ULT])
		else:
			for gid: Variant in cd["grid"]:
				var pid: String = str(gid).trim_prefix("pouch:")
				var gp: Dictionary = Items.make_pouch(pid)
				ents.append(["icons/ui/pouch_" + pid, L.t("pouch_" + pid) + "\n" + L.rar_name(gp), UITheme.item_color(gp)])
		for en: Array in ents:
			var ib: = GridIcon.new()
			ib.tex = Art.tex(str(en[0]))
			ib.col = en[2]
			ib.tooltip_text = str(en[1])
			ib.custom_minimum_size = Vector2(38, 38) if str(cd["grid"]) == "ult_charms" else Vector2(54, 54)
			fl.add_child(ib)
		col_box.add_child(fl)
	return card



class GridIcon:
	extends Control
	var tex: Texture2D
	var col: = Color.WHITE
	var _hot: = false

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP
		mouse_entered.connect( func() -> void :
			_hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hot = false
			queue_redraw())

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_style_box(UITheme.box(Color("070910"), Color(col, 0.9 if _hot else 0.35), 1, 4), r)
		if tex != null:
			draw_texture_rect(tex, r.grow(-3), false)



class Banner:
	extends Control
	var ver: = ""
	var head: = ""
	var art: Texture2D

	func _draw() -> void :
		draw_rect(Rect2(Vector2.ZERO, size), Color("0a0c16"))
		if art != null:
			var ts: Vector2 = art.get_size()
			var w: float = size.x * 0.66
			var sc: float = maxf(w / ts.x, size.y / ts.y)
			var src_w: float = w / sc
			var src_h: float = size.y / sc
			var src: = Rect2((ts.x - src_w) * 0.5, ts.y * 0.18, src_w, minf(src_h, ts.y - ts.y * 0.18))
			draw_texture_rect_region(art, Rect2(size.x - w, 0, w, size.y), src)

			var x0: float = size.x - w
			var dark: = Color("0a0c16")
			UITheme.polyc(self, PackedVector2Array([Vector2(x0, 0), Vector2(x0 + w * 0.55, 0), Vector2(x0 + w * 0.55, size.y), Vector2(x0, size.y)]), 
				PackedColorArray([dark, Color(dark, 0.0), Color(dark, 0.0), dark]))
			UITheme.polyc(self, PackedVector2Array([Vector2(0, size.y - 34), Vector2(size.x, size.y - 34), size, Vector2(0, size.y)]), 
				PackedColorArray([Color(dark, 0.0), Color(dark, 0.0), dark, dark]))
		UiFx.glow_at(self, Vector2(150, 70), 150.0, Color(UITheme.GOLD, 0.08))
		var f: Font = UITheme.font_title

		var cap: String = L.t("pn_notes").to_upper()
		draw_string(UITheme.caps_font(), Vector2(26, 38), cap, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, UITheme.GOLD)
		var cw: float = UITheme.caps_font().get_string_size(cap, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x
		var pv: String = L.t("pn_patch", [ver])
		var pr: = Rect2(36 + cw, 22, UITheme.font_body.get_string_size(pv, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 16, 22)
		draw_style_box(UITheme.box(Color(UITheme.GOLD, 0.16), Color(UITheme.GOLD, 0.7), 1, 11), pr)
		draw_string(UITheme.font_body, Vector2(pr.position.x + 8, pr.position.y + 16), pv, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.GOLD)

		UITheme.draw_fit(self, f, Vector2(27, 92), head, HORIZONTAL_ALIGNMENT_LEFT, size.x * 0.6, 38, Color(0, 0, 0, 0.8))
		UITheme.draw_fit(self, f, Vector2(25, 90), head, HORIZONTAL_ALIGNMENT_LEFT, size.x * 0.6, 38, Color("fff1d2"))

		draw_line(Vector2(0, size.y - 1), Vector2(size.x, size.y - 1), Color(UITheme.GOLD, 0.35), 1.0)
		draw_line(Vector2(26, 108), Vector2(26 + 120, 108), UITheme.GOLD, 2.0)



class ImgBox:
	extends Control
	var path: = ""
	var col: = Color.WHITE

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_style_box(UITheme.box(Color("070910"), Color(col, 0.0), 0, 6), r)
		if path == "draw:sigil":
			UiFx.glow_at(self, size * 0.5, size.x * 0.55, Color(col, 0.35))
			MenuPanel.draw_hex_sigil(self, size * 0.5, size.x * 0.3, UITheme.RARITY[Defs.Rarity.MYTHIC], 1.0)
		elif path.begins_with("pet:"):

			var pid: String = path.substr(4)
			var pc: Color = UITheme.pet_col(pid)
			UiFx.glow_at(self, Vector2(size.x * 0.5, size.y * 0.6), size.x * 0.6, Color(pc, 0.55))
			MenuPanel.draw_mob(self, pid, Rect2(size.x * 0.08, size.y * 0.12, size.x * 0.84, size.y * 0.78), Art.mob_tint(pid), 0, 2.0)
		else:
			var tex: Texture2D = Art.tex(path)
			if tex != null:
				var ts: Vector2 = tex.get_size()
				if path.begins_with("icons/"):
					UiFx.glow_at(self, size * 0.5, size.x * 0.55, Color(col, 0.3))
					var s2: float = size.x * 0.62
					draw_texture_rect(tex, Rect2(size * 0.5 - Vector2(s2, s2) * 0.5, Vector2(s2, s2)), false)
				else:

					var sc: float = maxf(size.x / ts.x, size.y / ts.y)
					var sw: float = size.x / sc
					var sh: float = size.y / sc
					var src: = Rect2((ts.x - sw) * 0.5, minf(ts.y * 0.06, ts.y - sh), sw, sh)
					draw_texture_rect_region(tex, r.grow(-1), src)
		draw_style_box(UITheme.box(Color(0, 0, 0, 0), Color(col, 0.85), 2, 6), r)



class Chip:
	extends Control
	var text: = ""
	var col: = Color.WHITE

	func _get_minimum_size() -> Vector2:
		return Vector2(UITheme.font_bold.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x + 16, 20)

	func _draw() -> void :
		draw_style_box(UITheme.box(Color(col, 0.18), Color(col, 0.8), 1, 10), Rect2(Vector2.ZERO, size))
		draw_string(UITheme.font_bold, Vector2(8, 14.5), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, col.lightened(0.2))
