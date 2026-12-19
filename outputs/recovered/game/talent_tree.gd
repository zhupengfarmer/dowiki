class_name TalentTree
extends Control







signal learn(id: String)
signal refund(id: String)
signal reset_pressed
signal slot_pick(idx: int, board: String)
signal trait_pick(tier: int, id: String)
signal asc_pick(aid: String)
signal asc_node(id: String, on: bool)

const TAB_H: = 46.0
const INFO_H: = 30.0
const TOP: = TAB_H + INFO_H + 26.0
const ROW_H: = 62.0
const GATE_X: = 30.0
const LEFT: = 50.0
const SIDE_W: = 232.0
const ICON_R: = 19.0
const MINOR_R: = 15.0
const CAP_R: = 23.0
const TIP_W: = 300.0

const COL_BG_TOP: = Color("141822")
const COL_BG_BOT: = Color("090b10")
const PATH_COLS: Array[Color] = [Color("5fa8e8"), Color("e2b24a"), Color("e0604c")]
const CLASS_PATH_COLS: = {"elementalist": [Color("e8743a"), Color("6cc4ee"), Color("4fd1b8")], "doomcaller": [Color("ff7a2a"), Color("d9a24a"), Color("d8324a")]}

var sim: Sim
var scroll: = 0.0
var tab: = 1
var _picked: = false
var _hover: = ""
var _hover_tab: = -1
var _time: = 0.0
var _icons: Control
var _over: Control
var _tip: PanelContainer
var _tip_icon: TextureRect
var _tip_title: Label
var _tip_text: RichTextLabel
var _tip_lv: Label
var _tip_hint: Label
var _tip_sig: = ""
var _reset: Button
var _change: Button

var browse: = false
var peek: = ""
var browse_main: = true
var _browse: Button
var _take: Button
var _bmain: Button
var _bsub: Button
var _row_y: Array = []
var _content_h: = 0.0
var _pos: = {}
var _rects: = {}


func _init() -> void :
	clip_contents = true
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_icons = Control.new()
	_icons.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_icons.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_icons.draw.connect(_draw_icons)
	add_child(_icons)
	_over = Control.new()
	_over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_over.draw.connect(_draw_over)
	add_child(_over)
	_reset = _mk_btn(Color("5a1a16"), Color("a8503c"))
	_reset.size = Vector2(96, 30)
	_reset.pressed.connect( func() -> void : reset_pressed.emit())
	add_child(_reset)
	_change = _mk_btn(Color("1e2433"), Color("5a6a8a"))
	_change.size = Vector2(120, 24)
	_change.add_theme_font_size_override("font_size", 12)
	_change.pressed.connect( func() -> void :
		if tab == 0:
			asc_pick.emit("")
		else:
			slot_pick.emit(tab - 1, ""))
	add_child(_change)
	_browse = _mk_btn(Color("1c2a24"), Color("4f8a6a"))
	_browse.size = Vector2(138, 24)
	_browse.add_theme_font_size_override("font_size", 12)
	_browse.pressed.connect( func() -> void :
		Sfx.play("click")
		if peek != "":
			peek = ""
			if str(sim.star_slots()[tab - 1]) != "" or slot_locked_raw():
				browse = true
		elif browse:
			browse = false
		else:
			browse = true
			browse_main = is_main_slot()
		scroll = 0.0
		_hover = ""
		_lsig = ""
		refresh())
	add_child(_browse)
	_take = _mk_btn(Color("1b243d"), Color("c9a24a"))
	_take.size = Vector2(150, 24)
	_take.add_theme_font_size_override("font_size", 12)
	_take.pressed.connect( func() -> void :
		var b: String = peek
		peek = ""
		browse = false
		_lsig = ""
		slot_pick.emit(tab - 1, b))
	add_child(_take)
	_bmain = _mk_btn(Color("1e2433"), Color("5a6a8a"))
	_bmain.size = Vector2(110, 22)
	_bmain.add_theme_font_size_override("font_size", 11)
	_bmain.pressed.connect( func() -> void :
		browse_main = true
		_lsig = ""
		refresh())
	add_child(_bmain)
	_bsub = _mk_btn(Color("1e2433"), Color("5a6a8a"))
	_bsub.size = Vector2(110, 22)
	_bsub.add_theme_font_size_override("font_size", 11)
	_bsub.pressed.connect( func() -> void :
		browse_main = false
		_lsig = ""
		refresh())
	add_child(_bsub)
	_build_tip()
	mouse_exited.connect( func() -> void :
		_hover_tab = -1
		_set_hover(""))
	resized.connect(_layout)


func _mk_btn(bg: Color, edge: Color) -> Button:
	var b: = Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_size_override("font_size", 15)
	b.add_theme_stylebox_override("normal", UITheme.box(bg, edge, 1, 3, 10, 4))
	b.add_theme_stylebox_override("hover", UITheme.box(bg.lightened(0.12), UITheme.BORDER_HI, 1, 3, 10, 4))
	b.add_theme_stylebox_override("pressed", UITheme.box(bg.darkened(0.3), UITheme.BORDER_HI, 1, 3, 10, 4))
	b.add_theme_stylebox_override("disabled", UITheme.box(bg.darkened(0.5), Color(edge, 0.4), 1, 3, 10, 4))
	return b


func _build_tip() -> void :
	_tip = PanelContainer.new()
	_tip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_tip.add_theme_stylebox_override("panel", UITheme.box(Color("0d0b0b"), Color("8a8073"), 1, 2, 10, 8))
	_tip.visible = false
	add_child(_tip)
	var v: = VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_tip.add_child(v)
	var head: = HBoxContainer.new()
	head.add_theme_constant_override("separation", 10)
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(head)
	_tip_icon = TextureRect.new()
	_tip_icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_tip_icon.custom_minimum_size = Vector2(34, 34)
	_tip_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_tip_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_tip_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(_tip_icon)
	_tip_title = UITheme.label("", 15, UITheme.GOLD, true)
	_tip_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_tip_title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_tip_title.custom_minimum_size = Vector2(TIP_W - 44, 34)
	head.add_child(_tip_title)
	var line: = ColorRect.new()
	line.color = Color("444b5e")
	line.custom_minimum_size = Vector2(TIP_W, 1)
	line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(line)
	_tip_text = RichTextLabel.new()
	_tip_text.bbcode_enabled = true
	_tip_text.fit_content = true
	_tip_text.scroll_active = false
	_tip_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_tip_text.custom_minimum_size = Vector2(TIP_W, 0)
	_tip_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_tip_text.add_theme_font_size_override("normal_font_size", 14)
	_tip_text.add_theme_color_override("default_color", UITheme.TEXT)
	v.add_child(_tip_text)
	_tip_lv = UITheme.label("", 14, UITheme.TEXT)
	_tip_lv.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	v.add_child(_tip_lv)
	_tip_hint = UITheme.label("", 12, UITheme.TEXT_DIM)
	_tip_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_tip_hint.custom_minimum_size = Vector2(TIP_W, 0)
	v.add_child(_tip_hint)


func _process(delta: float) -> void :
	if is_visible_in_tree():
		_time += delta
		queue_redraw()
		_icons.queue_redraw()
		_over.queue_redraw()


func refresh() -> void :
	if sim != null and not _picked:
		_picked = true
		tab = 1
	_layout()
	_refresh_tip()
	queue_redraw()
	_icons.queue_redraw()
	_over.queue_redraw()
	if sim != null:
		var spent: int = sim.skill_points_spent()
		_reset.text = L.t("tal_reset")
		_reset.disabled = spent == 0
		_reset.visible = tab > 0
		var own: String = str(sim.star_slots()[tab - 1]) if tab > 0 else ""
		_change.visible = (tab > 0 and own != "" and not browsing()) or (tab == 0 and sim.asc_id() != "")
		_change.text = L.t("asc_change") if tab == 0 else L.t("star_change")
		_change.tooltip_text = ""

		_browse.visible = tab > 0 and (own != "" or peek != "" or browse or slot_locked())
		_browse.text = L.t("star_back_list") if peek != "" else ((L.t("star_back_mine") if own != "" else L.t("star_back_slot")) if browse else L.t("star_browse"))
		_browse.tooltip_text = ""
		_take.visible = peek != "" and own == ""
		_take.text = L.t("star_take")
		_take.disabled = peek in sim.star_slots() or (tab > 1 and not sim.star_slot_open(tab - 1))
		var picking: bool = tab > 0 and peek == "" and (browse or own == "") and (browse or not slot_locked())
		_bmain.visible = picking and browse
		_bsub.visible = picking and browse
		_bmain.text = L.t("star_list_main")
		_bsub.text = L.t("star_list_sub")
		_bmain.modulate = Color.WHITE if browse_main else Color(1, 1, 1, 0.55)
		_bsub.modulate = Color.WHITE if not browse_main else Color(1, 1, 1, 0.55)
		_reset.visible = tab > 0 and not browsing()
		_place_btns()




func cls() -> String:
	return str(sim.st["hero"]["cls"])



func board() -> String:
	if sim == null or tab < 1:
		return ""
	if peek != "":
		return peek
	if browse:
		return ""
	return str(sim.star_slots()[tab - 1])



func browsing() -> bool:
	return peek != "" or browse



func _cards_main() -> bool:
	return browse_main if browse else is_main_slot()


func is_main_slot() -> bool:
	return tab == 1


func ids() -> Array:
	var b: = board()
	if b == "":
		return []
	return StarData.BOARDS[b]["nodes"]


func specials() -> Array:
	var b: = board()
	return StarData.BOARDS[b]["specials"] if b != "" else []


func rows() -> Array:
	var b: = board()
	return StarData.BOARDS[b]["rows"] if b != "" else []


static func star_of(b: String) -> Dictionary:
	for s: Dictionary in StarData.STARS:
		if str(s["id"]) == str(StarData.BOARDS.get(b, {}).get("star", "")):
			return s
	return {}


static func star_col(b: String) -> Color:
	var s: = star_of(b)
	return Color(str(s.get("col", "c9cfda")))


func _place_btns() -> void :
	var x: float = size.x - 12.0
	for bb: Button in [_change, _take, _browse]:
		if bb.visible:
			bb.position = Vector2(x - bb.size.x, TAB_H + 3)
			x -= bb.size.x + 8.0
	_bsub.position = Vector2(x - _bsub.size.x, TAB_H + 4)
	_bmain.position = Vector2(_bsub.position.x - _bmain.size.x - 6.0, TAB_H + 4)


func _layout() -> void :
	_icons.size = size
	_over.size = size
	_reset.position = Vector2(size.x - _reset.size.x - 14, size.y - _reset.size.y - 12)
	_change.position = Vector2(size.x - _change.size.x - 12, TAB_H + 3)
	_place_btns()
	_row_y = []
	_pos = {}
	_rects = {}
	if sim == null:
		return
	var y: = TOP
	if tab == 0:
		_layout_asc()
		y = size.y
	else:
		for req: int in rows():
			_row_y.append(y + ROW_H * 0.5)
			y += ROW_H
	_content_h = y + 44.0
	scroll = clampf(scroll, 0.0, maxf(0.0, _content_h - size.y))
	for id: String in ids():
		_pos[id] = float(Defs.TALENTS[id]["x"])
	if board() != "":
		var sx: float = size.x - SIDE_W - 8.0
		var sy: float = _sp_top(board())
		for i in specials().size():
			_rects["sp:" + str(specials()[i])] = Rect2(sx + 8.0, sy + i * 52.0, SIDE_W - 16.0, 46.0)
	if tab > 0 and board() == "":
		_layout_cards()




func _sp_help(b: String) -> String:
	return L.t("star_sp_help_main") if bool(StarData.BOARDS[b]["main"]) else L.t("star_sp_help_sub")


func _sp_help_lines(b: String) -> Array:
	return _wrap(_sp_help(b), SIDE_W - 24.0, 11)


func _sp_top(b: String) -> float:
	return TOP + 8.0 + _sp_help_lines(b).size() * 14.0 + 8.0 + 62.0


const ASC_TOP: = TOP - 14.0
const ASC_ROW: = 84.0


func _layout_asc() -> void :
	var a: String = sim.asc_id()
	if a == "":
		var x0: = 16.0
		var cw: float = (size.x - 32.0 - 2 * 14.0) / 3.0
		var list: Array = Defs.asc_list(cls())
		for i in list.size():
			_rects["asc:" + str(list[i])] = Rect2(x0 + i * (cw + 14.0), TAB_H + INFO_H + 14.0, cw, size.y - TAB_H - INFO_H - 30.0)
		return
	for r in Defs.ASC_ROWS + 1:
		_row_y.append(ASC_TOP + 30.0 + r * ASC_ROW)


func _asc_area_w() -> float:
	return size.x - SIDE_W - 16.0


func slot_locked_raw() -> bool:
	return tab > 1 and str(sim.star_slots()[tab - 1]) == "" and not sim.star_slot_open(tab - 1)


func slot_locked() -> bool:
	return tab > 1 and board() == "" and not sim.star_slot_open(tab - 1)


func _layout_cards() -> void :
	if slot_locked() and not browse:
		return
	var x0: = 16.0
	var w: float = size.x - 32.0
	var top: float = TAB_H + INFO_H + 14.0
	if _cards_main():
		var cw: float = (w - 2 * 12.0) / 3.0
		var ch: = 160.0
		for i in StarData.STARS.size():
			var s: Dictionary = StarData.STARS[i]
			_rects["card:" + str(s["main"])] = Rect2(x0 + (i % 3) * (cw + 12.0), top + 10.0 + (i / 3) * (ch + 12.0), cw, ch)
	else:
		var cw2: float = (w - 5 * 8.0) / 6.0
		for i in StarData.STARS.size():
			var s2: Dictionary = StarData.STARS[i]
			for k in s2["subs"].size():
				_rects["card:" + str(s2["subs"][k])] = Rect2(x0 + i * (cw2 + 8.0), top + 30.0 + k * 118.0, cw2, 110.0)


func row_index(req: int) -> int:
	return rows().find(req)


func _area_w() -> float:
	return size.x - SIDE_W - 16.0


func node_pos(id: String) -> Vector2:
	if tab == 0:
		if not Defs.TALENTS.has(id) or str(Defs.TALENTS[id].get("asc", "")) != sim.asc_id() or _row_y.is_empty():
			return Vector2(-999, -999)
		var row: int = int(Defs.TALENTS[id]["row"])
		var mid: float = _asc_area_w() * 0.5 + 8.0
		var dx: float = 0.0 if row == 0 else (-1.0 if int(Defs.TALENTS[id]["col"]) == 0 else 1.0) * minf(150.0, _asc_area_w() * 0.22)
		return Vector2(mid + dx, float(_row_y[row]))
	var x0: = LEFT + 30.0
	var x1: float = _area_w() - 20.0
	var ri: int = maxi(0, row_index(Defs.board_req(id)))
	if ri >= _row_y.size():
		return Vector2(-999, -999)
	return Vector2(x0 + (x1 - x0) * float(_pos.get(id, 500.0)) / 1000.0, float(_row_y[ri]) - 6.0 - scroll)


func _hero_ids() -> Array:
	var a: String = sim.asc_id()
	return Defs.ASCENDANCIES[a]["nodes"] if a != "" else []


func node_at(p: Vector2) -> String:
	if sim == null or _row_y.is_empty() and _rects.is_empty() or p.y < TAB_H + INFO_H:
		return ""
	for id: String in (_hero_ids() if tab == 0 else ids()):
		var c: = node_pos(id)
		if Rect2(c.x - 26, c.y - 26, 52, 58).has_point(p):
			return id
	for key: String in _rects:
		if (_rects[key] as Rect2).has_point(p):
			return key
	return ""


func _tab_rect(i: int) -> Rect2:
	var hero_w: = 132.0
	if i == 0:
		return Rect2(12.0, 6.0, hero_w, TAB_H - 10.0)
	var w: float = (size.x - 24.0 - hero_w - 6.0 - 6.0 * 3) / 4.0
	return Rect2(12.0 + hero_w + 6.0 + (i - 1) * (w + 6.0), 6.0, w, TAB_H - 10.0)


func _tab_at(p: Vector2) -> int:
	for i in 5:
		if _tab_rect(i).has_point(p):
			return i
	return -1


func show_tab(t: int) -> void :
	tab = clampi(t, 0, 4)
	peek = ""
	browse = false
	_picked = true
	scroll = 0.0
	_hover = ""
	refresh()



func show_talent(id: String) -> void :
	if sim == null or not Defs.TALENTS.has(id):
		return
	var k: int = sim.star_slots().find(Defs.talent_board(id))
	show_tab(k + 1 if k >= 0 else 0)


func show_row(_req: int) -> void :
	_layout()




func _set_hover(id: String) -> void :
	if id != _hover:
		_hover = id
		_tip_sig = ""
		_refresh_tip()
		queue_redraw()
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if id != "" or _hover_tab >= 0 else Control.CURSOR_ARROW


func _gui_input(ev: InputEvent) -> void :
	if sim == null:
		return
	if ev is InputEventMouseMotion:
		_hover_tab = _tab_at(ev.position)
		_set_hover(node_at(ev.position))
	elif ev is InputEventMouseButton and ev.pressed:
		if ev.button_index == MOUSE_BUTTON_WHEEL_DOWN or ev.button_index == MOUSE_BUTTON_WHEEL_UP:
			scroll = clampf(scroll + (48.0 if ev.button_index == MOUSE_BUTTON_WHEEL_DOWN else -48.0), 0.0, maxf(0.0, _content_h - size.y))
			_set_hover(node_at(ev.position))
			_tip_sig = ""
			_refresh_tip()
			accept_event()
			return
		var t: = _tab_at(ev.position)
		if t >= 0 and ev.button_index == MOUSE_BUTTON_LEFT:
			show_tab(t)
			accept_event()
			return
		var id: = node_at(ev.position)
		if id == "":
			return
		var right: bool = ev.button_index == MOUSE_BUTTON_RIGHT
		if id.begins_with("card:"):
			if not right:

				Sfx.play("click")
				peek = id.substr(5)
				scroll = 0.0
				_hover = ""
				_lsig = ""
				refresh()
		elif peek != "":
			pass
		elif id.begins_with("sp:"):
			var sp: String = id.substr(3)
			if sim.skill_rank(sp) > 0:
				refund.emit(sp)
			elif not right:
				learn.emit(sp)
		elif id.begins_with("asc:"):
			if not right:
				asc_pick.emit(id.substr(4))
		elif tab == 0:
			if int(Defs.TALENTS[id]["row"]) > 0:
				if id in sim.asc_nodes():
					if right:
						asc_node.emit(id, false)
				elif not right:
					asc_node.emit(id, true)
		elif right:
			refund.emit(id)
		else:
			learn.emit(id)
		accept_event()


func _deco(r: Rect2, col: Color, tier: int, alpha: float = 1.0) -> void :
	draw_set_transform(r.position, 0.0, Vector2.ONE)
	UITheme.draw_card_deco(self, r.size, col, tier)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	if alpha < 1.0:
		draw_rect(r, Color(0.02, 0.03, 0.06, 1.0 - alpha))


func _asc_col(aid: String) -> Color:
	return Color(str(Defs.ASCENDANCIES[aid]["col"])) if Defs.ASCENDANCIES.has(aid) else Color("e9c36a")




func _icon_tex(t: Dictionary) -> Texture2D:
	return Art.tex(str(t["icon_path"]) if t.has("icon_path") else "icons/k/" + str(t["icon"]))


func _refresh_tip() -> void :
	if sim == null or _hover == "":
		_tip.visible = false
		return
	var key: = _hover
	var anchor: = Vector2.ZERO
	var sig: = "%s/%d/%d/%s/%s/%s" % [key, sim.skill_points_spent(), int(scroll), str(sim.star_slots()), sim.asc_id(), str(sim.asc_nodes())]
	if key.begins_with("asc:"):
		_tip.visible = false
		return
	if key.begins_with("card:"):

		_tip.visible = false
		return
		var b: String = key.substr(5)
		if not _rects.has(key):
			_tip.visible = false
			return
		var cr: Rect2 = _rects[key]
		anchor = cr.position + Vector2(cr.size.x + 8.0, 0)
		if sig != _tip_sig:
			_tip_sig = sig
			var s: = star_of(b)
			_tip_icon.texture = null
			_tip_icon.visible = false
			_tip_title.text = L.x(str(StarData.BOARDS[b]["name"])).to_upper()
			var lines: Array = ["[color=#%s]%s  ·  %s[/color]" % [star_col(b).lightened(0.2).to_html(false), L.x(str(s["name"])), 
				L.t("star_main_board") if bool(StarData.BOARDS[b]["main"]) else L.t("star_sub_board")], L.x(str(s["line"]))]
			var seen: Array = []
			for nid: String in StarData.BOARDS[b]["nodes"]:
				var stt: String = L.x(str(Defs.TALENTS[nid]["name"])).trim_prefix("Greater ")
				if not (stt in seen):
					seen.append(stt)
			lines.append("\n[color=#9a8c78]%s[/color]  %s" % [L.t("star_values"), ", ".join(seen)])
			lines.append("\n[color=#9a8c78]%s[/color]" % L.t("star_specials"))
			for spid: String in StarData.BOARDS[b]["specials"]:
				lines.append("• [b]%s[/b] – %s" % [L.x(str(Defs.TALENTS[spid]["name"])), L.x(str(Defs.TALENTS[spid]["desc"]))])
			_tip_text.text = "\n".join(lines)
			_tip_lv.text = ""
			_tip_hint.text = L.t("star_pick") if not (b in sim.star_slots()) else L.t("err_slot_taken")
			_tip.reset_size()
	else:
		var id: String = key.substr(3) if key.begins_with("sp:") else key
		if not Defs.TALENTS.has(id):
			_tip.visible = false
			return
		var t: Dictionary = Defs.TALENTS[id]
		if key.begins_with("sp:"):
			anchor = (_rects[key] as Rect2).position - Vector2(TIP_W + 30.0, 0)
		else:
			anchor = node_pos(id) + Vector2(34, -20)
		if sig != _tip_sig:
			_tip_sig = sig
			_tip_icon.visible = true
			_tip_icon.texture = _icon_tex(t)
			_tip_title.text = L.x(str(t["name"])).to_upper()
			var rank: int = sim.skill_rank(id)
			var hints: Array = []
			if tab == 0:
				var aid: String = str(t.get("asc", ""))
				var row: int = int(t.get("row", 0))
				var kind2: String = L.t("asc_core") if row == 0 else (L.t("asc_capstone") if row == Defs.ASC_ROWS else L.t("asc_row", [row]))
				_tip_text.text = "[color=#%s]%s  ·  %s[/color]\n" % [_asc_col(aid).lightened(0.2).to_html(false), L.x(str(Defs.ASCENDANCIES[aid]["name"])), kind2] + L.talent_desc(id, 1, true)
				var on: bool = row == 0 or id in sim.asc_nodes()
				_tip_lv.text = L.t("star_special_on") if on else ""
				_tip_lv.add_theme_color_override("font_color", UITheme.GREEN)
				if row == 0:
					hints.append(L.t("asc_core_hint"))
				elif on:
					hints.append(L.t("asc_drop"))
				else:
					match sim.asc_node_error(id):
						"":
							hints.append(L.t("asc_take"))
						"asc_points":
							hints.append(L.t("asc_need_pts", [_asc_next_lvl()]) if _asc_next_lvl() > 0 else L.t("asc_all_pts"))
						"asc_prev":
							hints.append(L.t("asc_need_prev"))
						"asc_one":
							hints.append(L.t("asc_only_one"))
			else:
				var err: String = sim.skill_error(id)
				var b2: String = Defs.talent_board(id)
				var special: bool = Defs.is_special(id)
				var kind: String = L.t("brd_core") if special else (L.t("brd_minor") if t.get("minor", false) else (L.t("brd_notable") if t.get("notable", false) else L.t("brd_major")))
				var text: = "[color=#%s]%s  ·  %s[/color]\n" % [star_col(b2).lightened(0.2).to_html(false), L.x(str(StarData.BOARDS[b2]["name"])), kind]
				if special:
					text += L.x(str(t["desc"]))
				else:
					text += L.talent_desc(id, rank, true)
					if rank > 0 and rank < int(t["max"]):
						text += "\n[color=#9a8c78]%s[/color]\n%s" % [L.t("tal_next"), L.talent_desc(id, rank + 1, true)]
				_tip_text.text = text
				_tip_lv.text = L.t("tal_lv", [rank, int(t["max"])]) if not special else (L.t("star_special_on") if rank > 0 else "")
				_tip_lv.add_theme_color_override("font_color", UITheme.GREEN if rank > 0 else UITheme.TEXT)
				match err:
					"":
						hints.append(L.t("star_special_take") if special else L.t("tal_learn"))
					"need_points":
						if special:
							var at: Array = StarData.SPECIAL_AT_MAIN if bool(StarData.BOARDS[b2]["main"]) else StarData.SPECIAL_AT_SUB
							hints.append(L.t("star_special_need", [int(at[mini(sim.special_count(b2), at.size() - 1)])]))
						else:
							hints.append(L.t("brd_need", [Defs.board_req(id), L.x(str(StarData.BOARDS[b2]["name"]))]))
					"special_full":
						hints.append(L.t("star_special_full"))
					"no_points":
						hints.append(L.t("tal_no_points"))
				if rank > 0:
					if special:
						hints.append(L.t("star_special_drop"))
					else:
						hints.append(L.t("tal_refund", ["0"]) if sim.refund_error(id) != "depends" else L.t("tal_refund_blocked"))
			_tip_hint.text = "\n".join(hints)
			_tip.reset_size()
	_tip.visible = true
	var ts: = _tip.get_combined_minimum_size()
	var x: float = anchor.x
	if x + ts.x > size.x - 6.0:
		x = anchor.x - ts.x - 90.0
	_tip.position = Vector2(clampf(x, 6.0, maxf(6.0, size.x - ts.x - 6.0)), clampf(anchor.y, TAB_H + 4.0, maxf(TAB_H + 4.0, size.y - ts.y - 6.0)))




static func _poly(c: Vector2, r: float, n: int, rot: float = 0.0) -> PackedVector2Array:
	var pts: = PackedVector2Array()
	for k in n:
		var a: = rot - PI * 0.5 + TAU * k / float(n)
		pts.append(c + Vector2(cos(a), sin(a)) * r)
	return pts


func _outline(pts: PackedVector2Array, col: Color, w: float) -> void :
	var closed: = pts.duplicate()
	closed.append(pts[0])
	draw_polyline(closed, col, w, true)


func _path_col(path: String) -> Color:
	var paths: Array = KitData.TALENT_PATHS.get(cls(), [])
	var k: int = paths.find(path)
	var pcs: Array = CLASS_PATH_COLS.get(cls(), PATH_COLS)
	return pcs[k] if k >= 0 else Color("c9cfda")



static func draw_constellation(ci: CanvasItem, sid: String, r: Rect2, col: Color, t: float, bright: float = 1.0) -> void :
	var h: int = absi(hash(sid)) % 2147483647
	var pts: Array = []
	for k in 7:
		h = (h * 1103515245 + 12345) & 2147483647
		var fx: float = 0.1 + 0.8 * float(h % 1000) / 1000.0
		h = (h * 1103515245 + 12345) & 2147483647
		var fy: float = 0.12 + 0.76 * float(h % 1000) / 1000.0
		pts.append(r.position + Vector2(fx * r.size.x, fy * r.size.y))
	pts.sort_custom( func(a: Vector2, b: Vector2) -> bool: return a.x < b.x)
	for k in pts.size() - 1:
		ci.draw_line(pts[k], pts[k + 1], Color(col, 0.35 * bright), 1.0, true)
	ci.draw_line(pts[2], pts[4], Color(col, 0.22 * bright), 1.0, true)
	for k in pts.size():
		var tw: float = 0.6 + 0.4 * sin(t * (1.3 + k * 0.37) + k)
		var rr: float = 2.6 if k % 3 == 0 else 1.8
		ci.draw_circle(pts[k], rr * 2.8, Color(col, 0.1 * tw * bright), true, -1.0, true)
		ci.draw_circle(pts[k], rr, Color(col.lightened(0.5), (0.55 + 0.45 * tw) * bright), true, -1.0, true)


func _draw() -> void :

	draw_rect(Rect2(Vector2.ZERO, size), Color("070a14"))
	var bgp: String = "ui/talent_bg/" + cls()
	if sim != null and Art.has_tex(bgp):
		var bt: Texture2D = Art.tex(bgp)
		var sc: float = maxf(size.x / bt.get_width(), size.y / bt.get_height())
		var bs: Vector2 = bt.get_size() * sc
		draw_texture_rect(bt, Rect2((size - bs) * 0.5, bs), false)
	var hh: = 7919
	for k in 46:
		hh = (hh * 1103515245 + 12345) & 2147483647
		var sx: float = float(hh % 10000) / 10000.0 * size.x
		hh = (hh * 1103515245 + 12345) & 2147483647
		var sy: float = fposmod(float(hh % 10000) / 10000.0 * size.y - _time * (6.0 + k % 5), size.y)
		var fa: float = 0.25 + 0.2 * sin(_time * 1.3 + k)
		draw_circle(Vector2(sx, sy), 1.2, Color(1.0, 0.8, 0.45, fa))
	draw_rect(Rect2(0.5, 0.5, size.x - 1, size.y - 1), Color(0, 0, 0, 0.9), false, 1.0)
	draw_rect(Rect2(2, 2, size.x - 4, size.y - 4), Color("8a6a36"), false, 1.5)
	if sim == null:
		return
	_layout_rects_only()
	if tab == 0:
		_draw_hero()
	elif board() == "":
		_draw_cards()
	else:
		_draw_board()
	if _content_h > size.y and (tab == 0 or board() != ""):
		var hgt: float = (size.y - TAB_H) * (size.y - TAB_H) / (_content_h - TAB_H)
		draw_rect(Rect2(size.x - 5.0, TAB_H + scroll * (size.y - TAB_H) / _content_h, 3.0, hgt), Color(0.55, 0.6, 0.72, 0.55))
	if _hover != "":
		_refresh_tip()



var _lsig: = ""


func _layout_rects_only() -> void :
	var sig: = "%d/%s/%s/%s/%s" % [tab, board(), str(size), str(browse), str(browse_main)]
	if sig != _lsig:
		_lsig = sig
		_layout()


func _draw_gate(cy: float, label: String, open: bool) -> void :

	var gate: = Vector2(GATE_X, cy)
	var gcol: = Color("e9c36a") if open else Color(0.42, 0.46, 0.54)

	if open:
		UiFx.glow_at(self, gate, 26.0, Color("e9c36a", 0.22))
	draw_circle(gate, 17.0, Color.BLACK)
	draw_circle(gate, 15.5, Color("1a2440") if open else Color("0c1018"))
	draw_arc(gate, 15.5, 0, TAU, 40, gcol, 1.6, true)
	draw_arc(gate, 12.0, 0, TAU, 40, Color(gcol, 0.45), 1.0, true)
	for k in 8:
		var an: float = TAU * k / 8.0
		var p0: Vector2 = gate + Vector2(cos(an), sin(an)) * 15.5
		UITheme.poly(self, PackedVector2Array([p0 + Vector2(cos(an), sin(an)) * 4.0, p0 + Vector2(cos(an + 1.57), sin(an + 1.57)) * 2.0, p0 + Vector2(cos(an - 1.57), sin(an - 1.57)) * 2.0]), gcol)
	var ls: = UITheme.font_bold.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, 12)
	UITheme.draw_fit(self, UITheme.font_bold, Vector2(gate.x - ls.x * 0.5, gate.y + 4.5), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("ffe6a3") if open else Color(0.55, 0.58, 0.64))


func _round_icon(tex: Texture2D, c: Vector2, r: float, m: Color) -> void :
	if tex == null:
		return
	var pts: = PackedVector2Array()
	var uvs: = PackedVector2Array()
	for i in 40:
		var a: float = TAU * i / 40.0
		var d: = Vector2(cos(a), sin(a))
		pts.append(c + d * r)

		uvs.append(Vector2(0.5, 0.5) + d * 0.43)
	UITheme.polyc(_icons, pts, PackedColorArray([m]), uvs, tex)


func _draw_node(c: Vector2, kind: String, col: Color, rank: int, mx: int, open: bool, can: bool, hover: bool) -> void :

	var pulse: = 0.5 + 0.5 * sin(_time * 3.2)
	var hs: float = 22.0 if kind == "cap" else (15.0 if kind == "minor" else 19.0)
	var full: bool = rank >= mx and rank > 0
	var gold: = Color("e9c36a")
	var bronze: = Color("8a6a36")
	var fr: Color = (gold.lerp(col, 0.3) if full else (bronze.lerp(col, 0.45) if rank > 0 else (bronze if open else Color(0.28, 0.3, 0.36))))
	if hover:
		fr = fr.lightened(0.3)
	if rank > 0:
		UiFx.glow_at(self, c, hs * 2.4, Color(col, 0.28 if full else 0.18))
	if can:
		UiFx.glow_at(self, c, hs * 2.2, Color(gold, 0.12 + 0.18 * pulse))
	if kind == "minor":
		draw_circle(c, hs + 3.0, Color.BLACK)
		draw_circle(c, hs + 1.5, Color("070a14"))
		draw_arc(c, hs + 1.5, 0, TAU, 40, fr, 2.0, true)
		draw_arc(c, hs - 1.5, 0, TAU, 40, Color(fr, 0.35), 1.0, true)
		if can:
			draw_arc(c, hs + 5.0 + pulse * 1.5, 0, TAU, 40, Color(gold, 0.35 + 0.4 * pulse), 1.5, true)
	else:
		var r: = Rect2(c - Vector2(hs, hs), Vector2(hs, hs) * 2.0)
		if kind == "cap":

			var dg: float = hs + 9.0
			UITheme.poly(self, PackedVector2Array([c + Vector2(0, - dg), c + Vector2(dg, 0), c + Vector2(0, dg), c + Vector2( - dg, 0)]), Color.BLACK)
			UITheme.poly(self, PackedVector2Array([c + Vector2(0, - dg + 2), c + Vector2(dg - 2, 0), c + Vector2(0, dg - 2), c + Vector2( - dg + 2, 0)]), Color(col, 0.22) if rank > 0 else Color("0d1324"))
			_outline(PackedVector2Array([c + Vector2(0, - dg + 2), c + Vector2(dg - 2, 0), c + Vector2(0, dg - 2), c + Vector2( - dg + 2, 0)]), fr, 1.5)
		draw_rect(r.grow(2.0), Color.BLACK)
		draw_rect(r, Color("070a14"))
		draw_rect(r.grow(-0.5), fr, false, 2.0)
		draw_rect(r.grow(-3.5), Color(fr, 0.3), false, 1.0)
		for cc: Vector2 in [r.position, Vector2(r.end.x, r.position.y), Vector2(r.position.x, r.end.y), r.end]:
			UITheme.poly(self, PackedVector2Array([cc + Vector2(0, -3.5), cc + Vector2(3.5, 0), cc + Vector2(0, 3.5), cc + Vector2(-3.5, 0)]), Color.BLACK)
			UITheme.poly(self, PackedVector2Array([cc + Vector2(0, -2.3), cc + Vector2(2.3, 0), cc + Vector2(0, 2.3), cc + Vector2(-2.3, 0)]), fr.lightened(0.2))
		if can:
			draw_rect(r.grow(3.0 + pulse * 1.5), Color(gold, 0.35 + 0.4 * pulse), false, 1.5)
	if mx > 1:

		var gap: = 9.0
		var tw: float = (mx - 1) * gap
		var py: float = c.y + hs + 8.0
		for k in mx:
			var g: = Vector2(c.x - tw * 0.5 + k * gap, py)
			UITheme.poly(self, PackedVector2Array([g + Vector2(0, -4.5), g + Vector2(4.5, 0), g + Vector2(0, 4.5), g + Vector2(-4.5, 0)]), Color.BLACK)
			var gc: Color = (col.lightened(0.35) if full else col) if k < rank else Color("151b2c")
			UITheme.poly(self, PackedVector2Array([g + Vector2(0, -3.2), g + Vector2(3.2, 0), g + Vector2(0, 3.2), g + Vector2(-3.2, 0)]), gc)
			if k < rank:
				UITheme.poly(self, PackedVector2Array([g + Vector2(0, -3.2), g + Vector2(3.2, 0), g + Vector2(0, -0.5), g + Vector2(-3.2, 0)]), Color(1, 1, 1, 0.35))


func _draw_board() -> void :
	var b: = board()
	var bc: = star_col(b)
	var rs: Array = rows()
	var x0: = LEFT + 30.0
	var x1: float = _area_w() - 20.0
	var mid: float = (x0 + x1) * 0.5
	var free: int = 0 if peek != "" else sim.skill_points_free()
	var pts: int = sim.board_points(b)

	var next_row: = -1
	for i in rs.size():
		var by: float = float(_row_y[i]) - 6.0 - scroll - ROW_H * 0.5
		if by > size.y or by + ROW_H < TOP - ROW_H:
			continue
		var opn: bool = pts >= int(rs[i])
		if not opn and next_row < 0:
			next_row = i
		var band: = Rect2(GATE_X + 22.0, by + 2.0, x1 + 14.0 - GATE_X - 22.0, ROW_H - 4.0)
		draw_rect(band, Color(bc, 0.06 if i % 2 == 0 else 0.03) if opn else Color(0, 0, 0, 0.3 if i % 2 == 0 else 0.22))
	if next_row < 0:
		for i in rs.size():
			if pts < int(rs[i]):
				next_row = i
				break

	var deepest: = -1
	for id: String in ids():
		if sim.skill_rank(id) > 0:
			deepest = maxi(deepest, row_index(Defs.board_req(id)))
	var sy0: float = float(_row_y[0]) - 6.0 - scroll
	var sy1: float = float(_row_y[rs.size() - 1]) - 6.0 - scroll
	draw_line(Vector2(mid, sy0), Vector2(mid, sy1), Color(0, 0, 0, 0.6), 6.0)
	draw_line(Vector2(mid, sy0), Vector2(mid, sy1), Color("8a6a36", 0.45), 2.0)
	if deepest >= 1:
		var ey: float = float(_row_y[deepest]) - 6.0 - scroll
		draw_line(Vector2(mid, sy0), Vector2(mid, ey), Color(bc, 0.25), 9.0)
		draw_line(Vector2(mid, sy0), Vector2(mid, ey), bc.lightened(0.35), 2.5)
	for id: String in ids():
		var c: = node_pos(id)
		if absf(c.x - mid) > 4.0:
			var lit: bool = sim.skill_rank(id) > 0
			if lit:
				draw_line(Vector2(mid, c.y), c, Color(bc, 0.22), 7.0)
				draw_line(Vector2(mid, c.y), c, bc.lightened(0.3), 2.0)
			else:
				var dlen: float = absf(c.x - mid)
				var dir: float = signf(c.x - mid)
				var dx2: = 0.0
				while dx2 < dlen:
					draw_line(Vector2(mid + dir * dx2, c.y), Vector2(mid + dir * minf(dx2 + 5.0, dlen), c.y), Color("8a6a36", 0.4), 1.5)
					dx2 += 9.0

	var fill_y: float = sy0
	for i in rs.size() - 1:
		var ya: float = float(_row_y[i]) - 6.0 - scroll
		var yb: float = float(_row_y[i + 1]) - 6.0 - scroll
		if pts >= int(rs[i + 1]):
			fill_y = yb
		elif pts >= int(rs[i]):
			fill_y = ya + (yb - ya) * float(pts - int(rs[i])) / float(maxi(1, int(rs[i + 1]) - int(rs[i])))
	draw_line(Vector2(GATE_X, sy0), Vector2(GATE_X, sy1), Color(0.3, 0.33, 0.4, 0.6), 3.0)
	if fill_y > sy0:
		draw_line(Vector2(GATE_X, sy0), Vector2(GATE_X, fill_y), Color("e9c36a", 0.85), 3.0)
	for i in rs.size():
		var cy: float = float(_row_y[i]) - 6.0 - scroll
		if cy < TOP - ROW_H or cy > size.y + ROW_H:
			continue
		var op: bool = pts >= int(rs[i])
		_draw_gate(cy, str(rs[i]), op)
		draw_line(Vector2(GATE_X + 18.0, cy), Vector2(x0 - 24.0, cy), Color(Color("e9c36a") if op else Color(0.42, 0.46, 0.54), 0.3), 1.0)
		if i == next_row and peek == "":

			var more: = "+%d" % (int(rs[i]) - pts)
			var mw: float = UITheme.font_bold.get_string_size(more, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
			var chip: = Rect2(GATE_X + 20.0, cy - 9.0, mw + 12.0, 18.0)
			draw_style_box(UITheme.box(Color(0.057, 0.074, 0.126, 0.95), Color("e9c36a", 0.7), 1, 3), chip)
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(chip.position.x + 6.0, cy + 4.0), more, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("ffe6a3"))
			var ly: float = cy - ROW_H * 0.5 + 6.0
			var dx: float = x0 - 20.0
			while dx < x1 + 10.0:
				draw_line(Vector2(dx, ly), Vector2(minf(dx + 6.0, x1 + 10.0), ly), Color("e9c36a", 0.35), 1.0)
				dx += 11.0
	for id: String in ids():
		var n: Dictionary = Defs.TALENTS[id]
		var c: = node_pos(id)
		if c.y < TOP - 40.0 or c.y > size.y + 40.0:
			continue
		var rank: int = sim.skill_rank(id)
		var open: bool = pts >= Defs.board_req(id)
		_draw_node(c, "minor" if n.get("minor", false) else ("cap" if n.get("notable", false) else "major"), bc, rank, int(n["max"]), open, open and rank < int(n["max"]) and free > 0, id == _hover)
		if n.get("notable", false):
			var nn: String = L.x(str(n["name"]))
			var nf: Font = UITheme.font_bold if rank > 0 else UITheme.font_body
			var nnw: float = nf.get_string_size(nn, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
			var pill: = Rect2(c.x - nnw * 0.5 - 6.0, c.y + 29.0, nnw + 12.0, 15.0)
			draw_style_box(UITheme.box(Color(0.03, 0.035, 0.05, 0.92), Color(bc, 0.5 if rank > 0 else 0.18), 1, 3), pill)
			UITheme.draw_fit(self, nf, Vector2(c.x - nnw * 0.5, c.y + 40.5), nn, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, 
				bc.lightened(0.35) if rank > 0 else Color(0.68, 0.71, 0.78, 0.9 if open else 0.5))

	var ph: String = L.t("tt_pts_head").to_upper()
	var phw: float = UITheme.caps_font().get_string_size(ph, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
	draw_rect(Rect2(GATE_X - phw * 0.5 - 4.0, TOP - 14.0, phw + 8.0, 14.0), Color(COL_BG_TOP, 0.95))
	UITheme.draw_fit(self, UITheme.caps_font(), Vector2(GATE_X - phw * 0.5, TOP - 3.0), ph, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(0.62, 0.66, 0.74))

	_draw_specials_panel(b, bc, pts)


func _draw_specials_panel(b: String, bc: Color, pts: int) -> void :
	var sx: float = size.x - SIDE_W - 8.0
	var panel: = Rect2(sx, TOP - 22.0, SIDE_W, size.y - TOP - 26.0 - 40.0)
	_deco(panel, bc, 2)
	draw_rect(Rect2(panel.position + Vector2(1, 1), Vector2(SIDE_W - 2.0, 26.0)), Color(bc, 0.1))
	draw_line(Vector2(sx + 1.0, TOP + 5.0), Vector2(sx + SIDE_W - 1.0, TOP + 5.0), Color(bc, 0.35), 1.0)
	var at: Array = StarData.SPECIAL_AT_MAIN if bool(StarData.BOARDS[b]["main"]) else StarData.SPECIAL_AT_SUB
	UITheme.draw_fit(self, UITheme.font_title, Vector2(sx + 12.0, TOP - 4.0), L.t("star_specials").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, SIDE_W - 24.0, 13, bc.lightened(0.3))
	var y: float = TOP + 8.0
	for ln: String in _sp_help_lines(b):
		UITheme.draw_fit(self, UITheme.font_body, Vector2(sx + 12.0, y + 11.0), ln, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.76, 0.79, 0.85))
		y += 14.0
	y += 8.0
	var have: Array = []
	for spid: String in specials():
		if sim.skill_rank(spid) > 0:
			have.append(spid)

	var maxv: int = int(at[at.size() - 1])
	var br: = Rect2(sx + 16.0, y + 12.0, SIDE_W - 42.0, 6.0)
	draw_rect(br, Color(0, 0, 0, 0.55))
	var fw: float = br.size.x * clampf(float(pts) / float(maxv), 0.0, 1.0)
	if fw > 0.0:
		draw_rect(Rect2(br.position, Vector2(fw, br.size.y)), bc)
		draw_rect(Rect2(br.position, Vector2(fw, 2.0)), Color(bc.lightened(0.4), 0.8))
	draw_rect(br, Color(0.36, 0.4, 0.48), false, 1.0)
	for k in at.size():
		var mx: float = br.position.x + br.size.x * float(at[k]) / float(maxv)
		var fc: = Vector2(mx, br.position.y + 3.0)
		var reached: bool = pts >= int(at[k])
		var used: bool = k < have.size()
		UITheme.poly(self, _poly(fc, 10.0, 4), Color(bc, 0.85) if used else (Color("1b243d") if reached else Color("0c0e13")))
		_outline(_poly(fc, 10.0, 4), bc.lightened(0.4) if used else (Color("e9c36a") if reached else Color(0.4, 0.43, 0.5)), 1.5)
		if used:
			draw_polyline(PackedVector2Array([fc + Vector2(-4, 0), fc + Vector2(-1, 3), fc + Vector2(4, -3)]), Color.WHITE, 2.0, true)
		elif reached:
			draw_circle(fc, 2.5, Color("ffe6a3"))
		var lbl: = str(at[k])
		var lw: = UITheme.font_bold.get_string_size(lbl, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(mx - lw * 0.5, br.end.y + 19.0), lbl, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("ffe6a3") if reached else Color(0.55, 0.58, 0.64))
	var st: String = L.t("star_special_slots", [have.size(), at.size()])
	UITheme.draw_fit(self, UITheme.font_bold, Vector2(sx + 12.0, y + 50.0), st, HORIZONTAL_ALIGNMENT_LEFT, SIDE_W * 0.5, 11, Color(0.82, 0.85, 0.9))
	var ps: String = L.t("star_special_pts", [pts])
	var psw: float = UITheme.font_body.get_string_size(ps, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
	UITheme.draw_fit(self, UITheme.font_body, Vector2(maxf(sx + 12.0 + SIDE_W * 0.45, sx + SIDE_W - 12.0 - psw), y + 50.0), ps, HORIZONTAL_ALIGNMENT_LEFT, SIDE_W * 0.55 - 14.0, 11, Color(0.6, 0.64, 0.7))
	var next_at: = 0
	for v: int in at:
		if pts < v:
			next_at = v
			break
	for spid: String in specials():
		if not _rects.has("sp:" + spid):
			continue
		var rr: Rect2 = _rects["sp:" + spid]
		var on: bool = sim.skill_rank(spid) > 0
		var err: String = sim.skill_error(spid)
		var hov: bool = _hover == "sp:" + spid
		draw_style_box(UITheme.box(Color(bc, 0.22) if on else Color(0.06, 0.07, 0.09, 0.9), bc if on else Color(bc, 0.3 if err == "" else 0.14), 2 if on else 1, 4), rr)
		if hov:
			draw_rect(rr, Color(1, 1, 1, 0.05))
		if err == "" and not on and peek == "":
			var pulse: = 0.5 + 0.5 * sin(_time * 3.2)
			draw_rect(rr.grow(1.0), Color(UITheme.GOLD, 0.15 + 0.3 * pulse), false, 1.0)
		var nm: String = L.x(str(Defs.TALENTS[spid]["name"]))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(rr.position.x + 48.0, rr.position.y + 19.0), nm, HORIZONTAL_ALIGNMENT_LEFT, rr.size.x - 54.0, 13, UITheme.GOLD if on else (UITheme.TEXT if err == "" else UITheme.TEXT_DIM))
		var sub: String = L.t("star_special_on") if on else (L.t("star_special_ready") if err == "" else ((L.t("star_special_at", [next_at]) if next_at > 0 else L.t("star_special_full_short")) if err == "special_full" else (L.t("star_special_at", [next_at]) if next_at > 0 else L.t("star_special_locked"))))
		UITheme.draw_fit(self, UITheme.font_body, Vector2(rr.position.x + 48.0, rr.position.y + 36.0), sub, HORIZONTAL_ALIGNMENT_LEFT, rr.size.x - 54.0, 11, UITheme.GREEN if on else (Color("ffe6a3") if err == "" else Color(0.6, 0.64, 0.7)))

	var tips: Array = _wrap(L.t("tt_controls"), SIDE_W - 24.0, 11)
	var ty: float = panel.end.y - 10.0 - (tips.size() - 1) * 14.0
	draw_line(Vector2(sx + 12.0, ty - 16.0), Vector2(sx + SIDE_W - 12.0, ty - 16.0), Color(bc, 0.2), 1.0)
	for ln2: String in tips:
		UITheme.draw_fit(self, UITheme.font_body, Vector2(sx + 12.0, ty), ln2, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.58, 0.62, 0.7))
		ty += 14.0


func _draw_cards() -> void :
	var slots: Array = sim.star_slots()
	if slot_locked() and not browse:

		var need: int = sim.star_slot_need(tab - 1)
		var have: int = mini(sim.star_slot_have(tab - 1), need)
		var c: = Vector2(size.x * 0.5, TAB_H + INFO_H + 150.0)
		var lc: = Color(0.55, 0.58, 0.66)
		draw_arc(c + Vector2(0, -10), 16.0, PI, TAU, 18, lc, 4.0)
		draw_rect(Rect2(c + Vector2(-22, -10), Vector2(44, 34)), lc)
		draw_circle(c + Vector2(0, 6), 4.0, Color("0e1118"))
		var t1: String = L.t("star_slot_closed")
		var t2: String = "%d / %d" % [have, need]
		var f: = UITheme.font_title
		UITheme.draw_fit(self, f, Vector2(c.x - f.get_string_size(t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x * 0.5, c.y + 62.0), t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("e9c36a"))
		UITheme.draw_fit(self, f, Vector2(c.x - f.get_string_size(t2, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x * 0.5, c.y + 92.0), t2, HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("ffe6a3"))
		var bw: float = 260.0
		var br: = Rect2(c.x - bw * 0.5, c.y + 104.0, bw, 8.0)
		draw_rect(br, Color(0, 0, 0, 0.5))
		draw_rect(Rect2(br.position, Vector2(bw * float(have) / float(maxi(1, need)), 8.0)), Color("e9c36a"))
		draw_rect(br, Color(0.4, 0.44, 0.52), false, 1.0)
		return
	if not _cards_main():
		var cw2: float = (size.x - 32.0 - 5 * 8.0) / 6.0
		for i in StarData.STARS.size():
			var s: Dictionary = StarData.STARS[i]
			var nm: String = L.x(str(s["name"])).to_upper()
			var fs: = 12
			while fs > 8 and UITheme.font_title.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > cw2:
				fs -= 1
			var nw: float = UITheme.font_title.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
			UITheme.draw_fit(self, UITheme.font_title, Vector2(16.0 + i * (cw2 + 8.0) + (cw2 - nw) * 0.5, TAB_H + INFO_H + 34.0), nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(str(s["col"])).lightened(0.2))
	for key: String in _rects:
		if not key.begins_with("card:"):
			continue
		var b: String = key.substr(5)
		var r: Rect2 = _rects[key]
		var col: = star_col(b)
		var taken: bool = b in slots
		var hov: bool = _hover == key
		_deco(r, col, 4 if hov else 1, 0.45 if taken else 1.0)

		var bn: Array = StarData.BOARDS[b]["nodes"]
		if bn.size() >= 3:
			var cc: Vector2 = r.get_center() + Vector2(0, -8.0 if _cards_main() else -9.0)
			var big: float = minf(minf(52.0, r.size.y * 0.42), (r.size.x - 34.0) / 2.24)
			var sm: float = big * 0.62

			var picks: Array = []
			var seen: = {}
			var order: Array = []
			for nid2: String in StarData.BOARDS[b]["specials"]:
				order.append(nid2)
			for nid2: String in bn:
				if Defs.TALENTS[nid2].get("notable", false):
					order.append(nid2)
			order.append_array(bn)
			for nid2: String in order:
				var ip: String = str(Defs.TALENTS[nid2].get("icon_path", nid2))
				if not seen.has(ip):
					seen[ip] = true
					picks.append(nid2)
				if picks.size() == 3:
					break
			picks = [picks[1], picks[0], picks[2]] if picks.size() == 3 else [bn[mini(4, bn.size() - 1)], bn[1], bn[mini(7, bn.size() - 1)]]
			if CARD_PICKS.has(b):
				picks = CARD_PICKS[b]
			for k in 3:
				var sz: float = big if k == 1 else sm
				var ctr: Vector2 = cc + Vector2((k - 1) * (big * 0.5 + sm * 0.5 + (10.0 if _cards_main() else 6.0)), 0)
				var ir: = Rect2(ctr - Vector2(sz, sz) * 0.5, Vector2(sz, sz))
				if k == 1:
					UiFx.glow_at(self, ctr, sz * 1.1, Color(col, 0.3 if not taken else 0.12))
				draw_rect(ir.grow(3.0), Color.BLACK)
				draw_texture_rect(_icon_tex(Defs.TALENTS[str(picks[k])]), ir, false, Color(1, 1, 1, 0.45 if taken else 1.0))
				var fc: Color = Color("e9c36a").lerp(col, 0.3) if k == 1 else Color("8a6a36").lerp(col, 0.3)
				draw_rect(ir.grow(1.0), fc, false, 2.0 if k == 1 else 1.5)
				for q: Vector2 in [ir.position, Vector2(ir.end.x, ir.position.y), Vector2(ir.position.x, ir.end.y), ir.end]:
					UITheme.poly(self, PackedVector2Array([q + Vector2(0, -3), q + Vector2(3, 0), q + Vector2(0, 3), q + Vector2(-3, 0)]), fc.lightened(0.2))
		_draw_tags(b, Vector2(r.get_center().x, r.end.y - (34.0 if _cards_main() else 27.0)), r.size.x - 14.0, taken)
		var nm2: String = L.x(str(StarData.BOARDS[b]["name"])).to_upper()
		var fs2: = 15 if _cards_main() else 12
		while fs2 > 8 and UITheme.font_title.get_string_size(nm2, HORIZONTAL_ALIGNMENT_LEFT, -1, fs2).x > r.size.x - 12.0:
			fs2 -= 1
		var nw2: float = UITheme.font_title.get_string_size(nm2, HORIZONTAL_ALIGNMENT_LEFT, -1, fs2).x
		UITheme.draw_fit(self, UITheme.font_title, Vector2(r.position.x + (r.size.x - nw2) * 0.5, r.position.y + 20.0), nm2, HORIZONTAL_ALIGNMENT_LEFT, -1, fs2, col.lightened(0.35) if not taken else Color(col, 0.5))
		var mine: bool = browse and b == str(slots[tab - 1])
		var line: String = L.t("star_yours") if mine else (L.t("star_taken") if taken else (L.x(str(star_of(b)["line"])) if _cards_main() else L.t("star_specials_n", [StarData.BOARDS[b]["specials"].size()])))
		if mine:
			draw_rect(r.grow(2.0), Color(UITheme.GOLD, 0.5 + 0.3 * sin(_time * 3.0)), false, 2.0)
		var lfs: = 11
		var lw: float = UITheme.font_body.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, lfs).x
		UITheme.draw_fit(self, UITheme.font_body, Vector2(r.position.x + maxf(6.0, (r.size.x - lw) * 0.5), r.end.y - 10.0), line, HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 12.0, lfs, Color(0.78, 0.8, 0.86, 0.5 if taken else 0.9))



func _asc_next_lvl() -> int:
	var lvl: int = int(sim.st["hero"]["lvl"])
	for k in range(1, Defs.ASC_LVL.size()):
		if lvl < Defs.ASC_LVL[k]:
			return Defs.ASC_LVL[k]
	return 0


func _draw_hero() -> void :
	var a: String = sim.asc_id()
	if a == "":
		_draw_asc_cards()
		return
	var col: = _asc_col(a)
	var nodes: Array = Defs.ASCENDANCIES[a]["nodes"]
	var active: bool = int(sim.st["hero"]["lvl"]) >= Defs.ASC_LVL[0]

	var mid: float = _asc_area_w() * 0.5 + 8.0

	for r in range(1, Defs.ASC_ROWS + 1):
		for b: String in Defs.asc_row(a, r):
			for o: String in Defs.asc_row(a, r - 1):
				var lit: bool = (r == 1 or o in sim.asc_nodes()) and b in sim.asc_nodes()
				var reach: bool = (r == 1 or o in sim.asc_nodes()) and active
				draw_line(node_pos(o), node_pos(b), Color(col, 0.75) if lit else Color(col, 0.22 if reach else 0.1), 3.0 if lit else 1.5, true)
	for r in range(1, Defs.ASC_ROWS + 1):
		var cy: float = float(_row_y[r])
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(18.0, cy + 4.0), (L.t("asc_capstone") if r == Defs.ASC_ROWS else L.t("asc_row_short", [r])).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 90.0, 10, Color(col, 0.55))
	for nid: String in nodes:
		var c: = node_pos(nid)
		var row: int = int(Defs.TALENTS[nid]["row"])
		var on: bool = active and (row == 0 or nid in sim.asc_nodes())
		var can: bool = row > 0 and sim.asc_node_error(nid) == ""
		_draw_node(c, "cap" if row == 0 or row == Defs.ASC_ROWS else "major", col, 1 if on else 0, 1, active, can, nid == _hover)
		var nm: String = L.x(str(Defs.TALENTS[nid]["name"]))
		var fs: = 13 if row == 0 else 11
		var nw: float = UITheme.font_bold.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		UITheme.draw_fit(self, UITheme.font_bold if on or row == 0 else UITheme.font_body, Vector2(c.x - nw * 0.5, c.y + (40.0 if row == 0 or row == Defs.ASC_ROWS else 36.0)), nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 
			col.lightened(0.35) if on else Color(0.68, 0.71, 0.78, 0.9 if can else 0.6))

	var sx: float = size.x - SIDE_W - 8.0
	var panel: = Rect2(sx, TAB_H + INFO_H + 10.0, SIDE_W, size.y - TAB_H - INFO_H - 20.0)
	_deco(panel, col, 2)
	var y: = panel.position.y + 30.0
	UITheme.draw_fit(self, UITheme.font_title, Vector2(sx + 14.0, y), L.x(str(Defs.ASCENDANCIES[a]["name"])).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, SIDE_W - 28.0, 18, col.lightened(0.3))
	y += 10.0
	for ln: String in _wrap(L.x(str(Defs.ASCENDANCIES[a]["desc"])), SIDE_W - 28.0, 12):
		y += 16.0
		UITheme.draw_fit(self, UITheme.font_body, Vector2(sx + 14.0, y), ln, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.72, 0.75, 0.82))
	y += 22.0
	draw_line(Vector2(sx + 14.0, y - 8.0), Vector2(sx + SIDE_W - 14.0, y - 8.0), Color(col, 0.3), 1.0)
	UITheme.draw_fit(self, UITheme.caps_font(), Vector2(sx + 14.0, y + 6.0), L.t("asc_points_head").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.6, 0.64, 0.7))
	y += 18.0
	for k in Defs.ASC_LVL.size():
		var got: bool = int(sim.st["hero"]["lvl"]) >= Defs.ASC_LVL[k]
		var gx: float = sx + 14.0 + (k % 6) * 34.0
		var gc: = Vector2(gx + 12.0, y + 12.0)
		UITheme.poly(self, _poly(gc, 12.0, 6, PI / 6.0), Color(col, 0.25) if got else Color("10131a"))
		_outline(_poly(gc, 12.0, 6, PI / 6.0), col.lightened(0.2) if got else Color(0.35, 0.38, 0.45), 1.5)
		var lb: = str(Defs.ASC_LVL[k])
		var lw: = UITheme.font_bold.get_string_size(lb, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
		UITheme.draw_fit(self, UITheme.font_bold, gc + Vector2( - lw * 0.5, 4.0), lb, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("ffe6a3") if got else Color(0.55, 0.58, 0.64))
	y += 40.0
	var free: int = sim.asc_points_free()
	UITheme.draw_fit(self, UITheme.font_bold, Vector2(sx + 14.0, y), L.t("asc_free", [free, Defs.asc_points(int(sim.st["hero"]["lvl"]))]), HORIZONTAL_ALIGNMENT_LEFT, SIDE_W - 28.0, 13, 
		Color("ffe6a3") if free > 0 else Color(0.62, 0.66, 0.72))
	if _asc_next_lvl() > 0:
		y += 18.0
		UITheme.draw_fit(self, UITheme.font_body, Vector2(sx + 14.0, y), L.t("asc_next", [_asc_next_lvl()]), HORIZONTAL_ALIGNMENT_LEFT, SIDE_W - 28.0, 11, Color(0.6, 0.64, 0.7))



func _wrap(txt: String, w: float, fs: int) -> Array:
	var out: Array = []
	var cur: = ""
	for word: String in txt.split(" "):
		var t2: String = word if cur == "" else cur + " " + word
		if UITheme.font_body.get_string_size(t2, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > w and cur != "":
			out.append(cur)
			cur = word
		else:
			cur = t2
	if cur != "":
		out.append(cur)
	return out



func _draw_asc_cards() -> void :
	var lvl: int = int(sim.st["hero"]["lvl"])
	var ok: bool = lvl >= Defs.ASC_LVL[0]
	for key: String in _rects:
		if not key.begins_with("asc:"):
			continue
		var aid: String = key.substr(4)
		var r: Rect2 = _rects[key]
		var col: = _asc_col(aid)
		var hov: bool = _hover == key
		_deco(r, col, 4 if hov else 1)

		var an: Array = Defs.ASCENDANCIES[aid]["nodes"]
		var ec: Vector2 = r.position + Vector2(r.size.x * 0.5, 100)
		var es: = 60.0
		UiFx.glow_at(self, ec, es * 1.2, Color(col, 0.3 if ok else 0.12))
		var dg: float = es * 0.5 + 14.0
		UITheme.poly(self, PackedVector2Array([ec + Vector2(0, - dg), ec + Vector2(dg, 0), ec + Vector2(0, dg), ec + Vector2( - dg, 0)]), Color.BLACK)
		_outline(PackedVector2Array([ec + Vector2(0, - dg + 2), ec + Vector2(dg - 2, 0), ec + Vector2(0, dg - 2), ec + Vector2( - dg + 2, 0)]), Color("e9c36a").lerp(col, 0.35), 1.5)
		var er: = Rect2(ec - Vector2(es, es) * 0.5, Vector2(es, es))
		draw_rect(er.grow(3.0), Color.BLACK)
		draw_texture_rect(_icon_tex(Defs.TALENTS[str(an[an.size() - 1])]), er, false, Color(1, 1, 1, 1.0 if ok else 0.6))
		draw_rect(er.grow(1.0), Color("e9c36a").lerp(col, 0.3), false, 2.0)
		var nm: String = L.x(str(Defs.ASCENDANCIES[aid]["name"])).to_upper()
		var nw: float = UITheme.font_title.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x
		UITheme.draw_fit(self, UITheme.font_title, Vector2(r.position.x + (r.size.x - nw) * 0.5, r.position.y + 32.0), nm, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, col.lightened(0.3))
		var y: float = r.position.y + 172.0
		for ln: String in _wrap(L.x(str(Defs.ASCENDANCIES[aid]["desc"])), r.size.x - 28.0, 12):
			var lw: float = UITheme.font_body.get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
			UITheme.draw_fit(self, UITheme.font_body, Vector2(r.position.x + (r.size.x - lw) * 0.5, y), ln, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.75, 0.78, 0.84))
			y += 16.0
		y += 10.0
		draw_line(Vector2(r.position.x + 20.0, y), Vector2(r.end.x - 20.0, y), Color(col, 0.3), 1.0)
		y += 22.0
		var core: String = str(Defs.ASCENDANCIES[aid]["nodes"][0])
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(r.position.x + 58.0, y), L.t("asc_core").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(col, 0.8))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(r.position.x + 58.0, y + 17.0), L.x(str(Defs.TALENTS[core]["name"])), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 70.0, 14, UITheme.TEXT)
		y += 36.0
		for ln2: String in _wrap(L.talent_desc(core, 1, false), r.size.x - 28.0, 12):
			UITheme.draw_fit(self, UITheme.font_body, Vector2(r.position.x + 14.0, y), ln2, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.82, 0.84, 0.88))
			y += 16.0
		var foot: String = L.t("asc_pick") if ok else L.t("asc_locked", [Defs.ASC_LVL[0]])
		var fw: float = UITheme.font_bold.get_string_size(foot, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(r.position.x + (r.size.x - fw) * 0.5, r.end.y - 16.0), foot, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.GOLD if ok and hov else (Color(col, 0.9) if ok else Color(0.55, 0.58, 0.64)))


func _draw_icons() -> void :
	if sim == null:
		return
	_layout_rects_only()
	if _row_y.is_empty() and not (tab == 0 and sim.asc_id() == ""):
		return
	if tab == 0:
		var a: String = sim.asc_id()
		if a == "":
			for key: String in _rects:
				if key.begins_with("asc:"):
					var r: Rect2 = _rects[key]
					var core: String = str(Defs.ASCENDANCIES[key.substr(4)]["nodes"][0])
					var yy: float = r.position.y + 172.0 + 16.0 * _wrap(L.x(str(Defs.ASCENDANCIES[key.substr(4)]["desc"])), r.size.x - 28.0, 12).size() + 32.0
					_icons.draw_texture_rect(_icon_tex(Defs.TALENTS[core]), Rect2(Vector2(r.position.x + 14.0, yy - 14.0).round(), Vector2(34, 34)), false, Color.WHITE)
			return
		var active: bool = int(sim.st["hero"]["lvl"]) >= Defs.ASC_LVL[0]
		for nid: String in Defs.ASCENDANCIES[a]["nodes"]:
			var c: = node_pos(nid)
			var row: int = int(Defs.TALENTS[nid]["row"])
			var on: bool = active and (row == 0 or nid in sim.asc_nodes())
			var can: bool = row > 0 and sim.asc_node_error(nid) == ""
			var m: = Color.WHITE if on else (Color(0.7, 0.7, 0.74) if can else Color(0.32, 0.32, 0.36, 0.9))
			var px: = 38.0 if row == 0 or row == Defs.ASC_ROWS else 32.0
			_icons.draw_texture_rect(_icon_tex(Defs.TALENTS[nid]), Rect2((c - Vector2(px, px) * 0.5).round(), Vector2(px, px)), false, m)
		return
	var b: = board()
	if b == "":
		return
	var pts: int = sim.board_points(b)
	for id: String in ids():
		var n: Dictionary = Defs.TALENTS[id]
		var c: = node_pos(id)
		if c.y < TOP - 30.0 or c.y > size.y + 40.0:
			continue
		var rank: int = sim.skill_rank(id)
		var open: bool = pts >= Defs.board_req(id)
		var m: = Color.WHITE if rank > 0 else (Color(0.7, 0.7, 0.72) if open else Color(0.28, 0.28, 0.32, 0.85))
		if n.get("minor", false):

			_round_icon(_icon_tex(n), c, 15.0, m)
			continue
		var px: = 38.0 if n.get("notable", false) else 32.0
		_icons.draw_texture_rect(_icon_tex(n), Rect2((c - Vector2(px, px) * 0.5).round(), Vector2(px, px)), false, m)
	for spid: String in specials():
		if not _rects.has("sp:" + spid):
			continue
		var rr: Rect2 = _rects["sp:" + spid]
		var on: bool = sim.skill_rank(spid) > 0
		var ok: bool = sim.skill_error(spid) == ""
		_icons.draw_texture_rect(_icon_tex(Defs.TALENTS[spid]), Rect2(rr.position + Vector2(6, 6), Vector2(34, 34)), false, Color.WHITE if on or ok else Color(0.45, 0.45, 0.5))



func _draw_over() -> void :
	if sim == null:
		return
	var f_bold: = UITheme.font_bold
	var f_title: = UITheme.font_title
	var hb0: = Color("111830")
	var hb1: = Color("080b16")
	UITheme.polyc(_over, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), Vector2(size.x, TAB_H + INFO_H), Vector2(0, TAB_H + INFO_H)]), PackedColorArray([hb0, hb0, hb1, hb1]))
	var gl: = Color("c9a052")
	var gc0: = Color(gl, 0.0)
	UITheme.polyc(_over, PackedVector2Array([Vector2(0, TAB_H + INFO_H - 1), Vector2(size.x * 0.5, TAB_H + INFO_H - 1), Vector2(size.x * 0.5, TAB_H + INFO_H + 0.5), Vector2(0, TAB_H + INFO_H + 0.5)]), PackedColorArray([gc0, gl, gl, gc0]))
	UITheme.polyc(_over, PackedVector2Array([Vector2(size.x * 0.5, TAB_H + INFO_H - 1), Vector2(size.x, TAB_H + INFO_H - 1), Vector2(size.x, TAB_H + INFO_H + 0.5), Vector2(size.x * 0.5, TAB_H + INFO_H + 0.5)]), PackedColorArray([gl, gc0, gc0, gl]))
	var dm: = Vector2(size.x * 0.5, TAB_H + INFO_H)
	UITheme.poly(_over, PackedVector2Array([dm + Vector2(0, -4), dm + Vector2(4, 0), dm + Vector2(0, 4), dm + Vector2(-4, 0)]), gl)
	var slots: Array = sim.star_slots()
	for i in 5:
		var r: = _tab_rect(i)
		var active: bool = i == tab
		var b: String = "" if i == 0 else str(slots[i - 1])
		var col: Color = (_asc_col(sim.asc_id()) if sim.asc_id() != "" else Color("e9c36a")) if i == 0 else (star_col(b) if b != "" else Color(0.55, 0.6, 0.7))

		var t0: = Color("17203a") if active else Color("0d1222")
		var t1: = Color("0a0e1a")
		if active:
			UiFx.glow_at(_over, r.get_center(), r.size.x * 0.5, Color(col, 0.18))
		UITheme.polyc(_over, PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]), PackedColorArray([t0, t0, t1, t1]))
		if active or i == _hover_tab:
			_over.draw_rect(Rect2(r.position + Vector2(2, 2), Vector2(r.size.x - 4, r.size.y * 0.5)), Color(col, 0.12 if active else 0.06))
		var fr2: Color = Color("e9c36a").lerp(col, 0.3) if active else Color("6a5226")
		_over.draw_rect(r.grow(1.0), Color.BLACK, false, 1.0)
		_over.draw_rect(r, fr2, false, 1.5)
		for cc: Vector2 in [r.position, Vector2(r.end.x, r.position.y), Vector2(r.position.x, r.end.y), r.end]:
			UITheme.poly(_over, PackedVector2Array([cc + Vector2(0, -3), cc + Vector2(3, 0), cc + Vector2(0, 3), cc + Vector2(-3, 0)]), fr2.lightened(0.15))
		if active:
			_over.draw_rect(Rect2(r.position.x + 8, r.end.y - 2.5, r.size.x - 16, 2.0), col.lightened(0.3))
		var name: String = (L.x(str(Defs.ASCENDANCIES[sim.asc_id()]["name"])).to_upper() if sim.asc_id() != "" else L.t("star_hero").to_upper()) if i == 0 else (L.x(str(StarData.BOARDS[b]["name"])).to_upper() if b != "" else L.t("star_empty", [i]).to_upper())
		if i > 1 and b == "" and not sim.star_slot_open(i - 1):

			name = L.t("star_empty", [i]).to_upper() + "  " + "%d/%d" % [mini(sim.star_slot_have(i - 1), sim.star_slot_need(i - 1)), sim.star_slot_need(i - 1)]
			col = Color(0.42, 0.44, 0.5)
		var fs: = 12
		var tx: float = r.position.x + 9.0
		if i == 1:
			var cc: = Vector2(tx + 6.0, r.position.y + r.size.y * 0.5)
			UITheme.poly(_over, PackedVector2Array([cc + Vector2(-6, 4), cc + Vector2(-6, -4), cc + Vector2(-3, 0), cc + Vector2(0, -6), cc + Vector2(3, 0), cc + Vector2(6, -4), cc + Vector2(6, 4)]), Color("ffd35a") if b != "" else Color(0.5, 0.5, 0.55))
			tx += 16.0
		var room: float = r.end.x - tx - (26.0 if i > 0 and b != "" else 6.0)
		while fs > 8 and f_title.get_string_size(name, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > room:
			fs -= 1
		UITheme.draw_fit(_over, f_title, Vector2(tx, r.position.y + r.size.y * 0.5 + 5.0), name, HORIZONTAL_ALIGNMENT_LEFT, room, fs, col.lightened(0.3) if active else Color(col.lightened(0.1), 0.85))
		if i > 0 and b != "":
			var pts: = str(sim.board_points(b))
			var pw: = f_bold.get_string_size(pts, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
			UITheme.draw_fit(_over, f_bold, Vector2(r.end.x - pw - 8.0, r.position.y + r.size.y * 0.5 + 5.0), pts, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("ffe6a3") if sim.board_points(b) > 0 else Color(0.5, 0.54, 0.6))
	var info: = ""
	var icol: = Color(0.72, 0.76, 0.82)
	if tab == 0:
		info = L.t("asc_info_pick", [Defs.ASC_LVL[0]]) if sim.asc_id() == "" else L.t("asc_info")
	elif peek != "":
		info = L.t("star_peek_info", [L.x(str(StarData.BOARDS[peek]["name"]))])
		icol = Color("8fe0b0")
	elif browse:
		info = ""
		icol = Color("8fe0b0")
	elif slot_locked():
		var need: int = sim.star_slot_need(tab - 1)
		info = L.t("star_slot_locked_2", [need]) if tab == 2 else L.t("star_slot_locked_n", [need])
		info += "  (%d/%d)" % [mini(sim.star_slot_have(tab - 1), need), need]
		icol = Color("e58f86")
	elif board() == "":
		info = L.t("star_slot_main_info") if is_main_slot() else L.t("star_slot_sub_info")
		icol = Color("e9c36a")
	else:
		var b2: = board()
		info = "%s  ·  %s" % [L.x(str(star_of(b2)["name"])), L.t("star_main_info") if bool(StarData.BOARDS[b2]["main"]) else L.t("star_sub_info")]
		icol = star_col(b2).lightened(0.25)
	var right_w: float = 30.0
	for bb: Button in [_change, _browse, _take, _bmain, _bsub]:
		if bb.visible:
			right_w = maxf(right_w, size.x - bb.position.x + 10.0)
	UITheme.draw_fit(_over, UITheme.font_body, Vector2(16.0, TAB_H + 20.0), info, HORIZONTAL_ALIGNMENT_LEFT, size.x - right_w - 16.0, 13, icol)
	if peek != "":

		_over.draw_rect(Rect2(1, TAB_H + INFO_H, size.x - 2, size.y - TAB_H - INFO_H - 1), Color("8fe0b0", 0.55 + 0.2 * sin(_time * 2.0)), false, 2.0)
		var pv: String = L.t("star_peek_tag")
		var pw2: float = f_bold.get_string_size(pv, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		var pb: = Rect2(12.0, size.y - 36.0, pw2 + 24.0, 24.0)
		_over.draw_style_box(UITheme.box(Color(0.04, 0.09, 0.07, 0.95), Color("8fe0b0"), 1, 3), pb)
		UITheme.draw_fit(_over, f_bold, Vector2(pb.position.x + 12.0, pb.position.y + 17.0), pv, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("bff0d0"))
		return
	if tab == 0 or board() == "":
		return
	var free: int = sim.skill_points_free()
	var total: int = int(sim.st["hero"]["lvl"])
	var txt: = L.t("tal_points", [free, total])
	var ts: = f_bold.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 14)
	var box: = Rect2(12.0, size.y - 36.0, ts.x + 32.0, 24.0)
	_over.draw_style_box(UITheme.box(Color(0.04, 0.05, 0.07, 0.94), Color("e9c36a") if free > 0 else Color(0.4, 0.44, 0.52), 1, 3), box)
	UITheme.poly(_over, _poly(box.position + Vector2(12, 12), 6.0, 6, PI / 6.0), Color("e9c36a") if free > 0 else Color(0.5, 0.54, 0.6))
	UITheme.draw_fit(_over, f_bold, Vector2(box.position.x + 24.0, box.position.y + 17.0), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("ffe6a3") if free > 0 else Color(0.62, 0.66, 0.72))



const CARD_PICKS: = {"huntress": ["st_huntress_3_1", "st_huntress_0_2", "sp_huntress_2"]}



const BOARD_TAGS: = {
	"artificer": ["life", "potions", "fire"], 
	"artificer_clockmaster": ["cooldown", "speed", "aspd"], 
	"artificer_siegewright": ["thorns", "defense", "fire"], 
	"artificer_tinker": ["potions", "life", "cooldown"], 
	"conqueror": ["bosses", "powers", "strikes"], 
	"conqueror_berserker": ["aspd", "life", "crit"], 
	"conqueror_duelmaster": ["strikes", "crit", "melee"], 
	"conqueror_warcaller": ["powers", "defense", "cooldown"], 
	"huntress": ["crit", "projectile", "dodge"], 
	"huntress_deadeye": ["crit", "projectile", "aspd"], 
	"huntress_stalker": ["dodge", "crit", "speed"], 
	"huntress_windrunner": ["aspd", "strikes", "projectile"], 
	"sage": ["cooldown", "arts", "spells"], 
	"sage_arcanist": ["cooldown", "lightning", "arts"], 
	"sage_lorekeeper": ["loot", "cooldown", "spells"], 
	"sage_runebinder": ["dot", "cold", "defense"], 
	"titan": ["life", "defense", "area"], 
	"titan_earthshaker": ["area", "powers", "strikes"], 
	"titan_ironhide": ["life", "defense", "thorns"], 
	"titan_juggernaut": ["defense", "melee", "life"], 
	"trickster": ["poison", "dodge", "dot"], 
	"trickster_illusionist": ["dodge", "defense", "life"], 
	"trickster_nightblade": ["crit", "dodge", "strikes"], 
	"trickster_venomist": ["poison", "dot", "life"], 
}
const TAG_COLS: = {"spells": "8fb4ff", "arts": "c08aff", "strikes": "ffb35a", "powers": "ff7a4a", "crit": "ff5a6a", "dodge": "9adfb0", 
	"aspd": "ffd36a", "life": "ff6a6a", "defense": "b8c4d8", "thorns": "c8a060", "cold": "8ad8ff", "lightning": "f0e070", "fire": "ff8a3a", 
	"poison": "8ae060", "bleed": "e04a4a", "projectile": "a8e08a", "area": "e0a860", "melee": "d89a7a", "summons": "d0b0ff", "potions": "ff8ab0", 
	"cooldown": "7ad0e0", "speed": "b0f0a0", "loot": "f0c85a", "dot": "a0d070", "bosses": "e0607a"}


func _draw_tags(b: String, at: Vector2, maxw: float, dim: bool) -> void :
	var ts: Array = BOARD_TAGS.get(b, [])
	if ts.is_empty():
		return
	var f: Font = UITheme.font_bold
	var fs: = 10 if _cards_main() else 9
	var pad: = 6.0
	var gap: = 4.0
	var texts: Array = []
	var ws: Array = []
	var total: = 0.0
	for t: String in ts:
		var tx: String = L.t("btag_" + t)
		var tw: float = f.get_string_size(tx, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x + pad * 2.0 + 6.0
		if total + tw + (gap if total > 0.0 else 0.0) > maxw:
			break
		total += tw + (gap if total > 0.0 else 0.0)
		texts.append([t, tx])
		ws.append(tw)
	var x: float = at.x - total * 0.5
	var h: = 15.0 if _cards_main() else 14.0
	for i in texts.size():
		var c: = Color(str(TAG_COLS.get(texts[i][0], "c9a052")))
		var a: float = 0.45 if dim else 1.0
		var rr: = Rect2(x, at.y - h * 0.5, ws[i], h)
		draw_rect(rr.grow(1.0), Color(0, 0, 0, 0.85 * a))
		UITheme.polyc(self, PackedVector2Array([rr.position, Vector2(rr.end.x, rr.position.y), rr.end, Vector2(rr.position.x, rr.end.y)]), PackedColorArray([Color(c.darkened(0.6), 0.9 * a), Color(c.darkened(0.6), 0.9 * a), Color(c.darkened(0.82), 0.9 * a), Color(c.darkened(0.82), 0.9 * a)]))
		draw_rect(rr, Color(c, 0.7 * a), false, 1.0)
		var dc: = Vector2(rr.position.x + pad + 1.0, rr.get_center().y)
		UITheme.poly(self, PackedVector2Array([dc + Vector2(0, -2.5), dc + Vector2(2.5, 0), dc + Vector2(0, 2.5), dc + Vector2(-2.5, 0)]), Color(c.lightened(0.2), a))
		draw_string(f, Vector2(rr.position.x + pad + 6.0, rr.get_center().y + fs * 0.36), str(texts[i][1]), HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(c.lightened(0.45), a))
		x += ws[i] + gap
