class_name LifeTree
extends Control






signal node_hovered(id: String)
signal node_clicked(id: String)

const NODE: = 64.0
const ZOOMS: Array[float] = [0.4, 0.5, 0.6, 0.75, 1.0]
const COL_LINE: = Color("2d3a61")
const COL_NOTABLE: = Color("e2b866")

var sim: Sim
var cam: = Vector2.ZERO
var zoom_i: = 2
var _hover: = ""
var _time: = 0.0
var _pos: = {}
var _tex: = {}
var _bounds: = Rect2()
var _icons: Control
var _pressed: = false
var _moved: = 0.0
var _zoom_out: Button
var _zoom_in: Button
var _center: Button
var _tip: PanelContainer
var _tip_box: VBoxContainer
var _tip_sig: = ""


func _init() -> void :
	clip_contents = true
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	for id: String in Defs.LIFE_KEYS:
		var node: Dictionary = Defs.LIFE[id]
		_pos[id] = Vector2(float(node["x"]), float(node["y"]))
		_bounds = Rect2(_pos[id], Vector2.ZERO) if id == Defs.LIFE_KEYS[0] else _bounds.expand(_pos[id])


	_icons = Control.new()
	_icons.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_icons.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_icons.material = Art.pixel()
	_icons.draw.connect(_draw_icons)
	add_child(_icons)
	mouse_exited.connect( func() -> void :
		if _hover != "":
			_hover = ""
			node_hovered.emit("")
			_update_tip()
			queue_redraw())


func _ready() -> void :
	_zoom_out = _tool_btn("−", 8)
	_zoom_out.pressed.connect( func() -> void : set_zoom(zoom_i - 1, size * 0.5))
	_zoom_in = _tool_btn("+", 42)
	_zoom_in.pressed.connect( func() -> void : set_zoom(zoom_i + 1, size * 0.5))
	_center = _tool_btn(L.t("life_center"), 76)
	_center.tooltip_text = ""
	_center.size.x = 74
	_center.pressed.connect( func() -> void :
		cam = Vector2.ZERO
		refresh())

	_tip = PanelContainer.new()
	_tip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var box: = UITheme.box(Color(UITheme.BG, 0.97), UITheme.BORDER_HI, 1, 4, 12, 9)
	box.shadow_color = Color(0, 0, 0, 0.5)
	box.shadow_size = 5
	_tip.add_theme_stylebox_override("panel", box)
	_tip_box = VBoxContainer.new()
	_tip_box.add_theme_constant_override("separation", 3)
	_tip_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_tip.add_child(_tip_box)
	_tip.visible = false
	add_child(_tip)
	resized.connect(_layout)
	_layout()


func _tool_btn(text: String, x: float) -> Button:
	var b: = Button.new()
	b.text = text
	b.size = Vector2(30, 28)
	b.set_meta("x", x)
	b.focus_mode = Control.FOCUS_NONE
	add_child(b)
	return b



func _layout() -> void :
	_icons.size = size
	if _zoom_out == null:
		return
	for b: Button in [_zoom_out, _zoom_in, _center]:
		b.position = Vector2(size.x - 158.0 + float(b.get_meta("x")), size.y - 36.0)


func _process(delta: float) -> void :
	if is_visible_in_tree():
		_time += delta
		queue_redraw()
		_icons.queue_redraw()


func refresh() -> void :
	if sim != null and _zoom_out != null:
		_zoom_out.disabled = zoom_i <= 0
		_zoom_in.disabled = zoom_i >= ZOOMS.size() - 1
		_update_tip()
	queue_redraw()
	_icons.queue_redraw()




func zoom() -> float:
	return ZOOMS[zoom_i]


func to_screen(world: Vector2) -> Vector2:
	return size * 0.5 + (world - cam) * zoom()


func node_screen(id: String) -> Vector2:
	return to_screen(_pos[id])



func node_half(id: String) -> float:
	return NODE * 0.5 * zoom() * (1.12 if str(Defs.LIFE[id]["kind"]) != "small" else 1.0)



func set_zoom(i: int, anchor: Vector2) -> void :
	i = clampi(i, 0, ZOOMS.size() - 1)
	if i == zoom_i:
		return
	var world: = cam + (anchor - size * 0.5) / zoom()
	zoom_i = i
	cam = world - (anchor - size * 0.5) / zoom()
	_clamp_cam()
	refresh()


func _clamp_cam() -> void :
	var b: = _bounds.grow(NODE)
	cam = cam.clamp(b.position, b.end)



func node_at(p: Vector2) -> String:
	if sim == null:
		return ""
	for id: String in Defs.LIFE_KEYS:
		if sim.life_vis(id) == 0:
			continue
		var c: = node_screen(id)
		var h: = node_half(id) + 2.0
		if absf(p.x - c.x) <= h and absf(p.y - c.y) <= h:
			return id
	return ""




func _gui_input(ev: InputEvent) -> void :
	if sim == null:
		return
	if ev is InputEventMouseMotion:
		if _pressed:
			cam -= ev.relative / zoom()
			_moved += ev.relative.length()
			_clamp_cam()
			refresh()
		_set_hover(node_at(ev.position))
	elif ev is InputEventMouseButton:
		if ev.button_index == MOUSE_BUTTON_LEFT:
			if ev.pressed:
				_pressed = true
				_moved = 0.0
			elif _pressed:
				_pressed = false
				if _moved < 6.0:
					var id: = node_at(ev.position)
					if id != "":
						node_clicked.emit(id)
				_update_tip()
			queue_redraw()
			accept_event()
		elif ev.pressed and ev.button_index == MOUSE_BUTTON_WHEEL_UP:
			set_zoom(zoom_i + 1, ev.position)
			accept_event()
		elif ev.pressed and ev.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			set_zoom(zoom_i - 1, ev.position)
			accept_event()


func _set_hover(id: String) -> void :
	if id == _hover:
		return
	_hover = id
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if id != "" else Control.CURSOR_ARROW
	node_hovered.emit(id)
	_update_tip()
	queue_redraw()




func _tip_label(text: String, font_size: int, col: Color, title: bool = false) -> Label:
	var l: = UITheme.label(text, font_size, col, title)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(270, 0)
	_tip_box.add_child(l)
	return l




func revealed(id: String) -> bool:
	if sim.life_level(id) > 0 or str(Defs.LIFE[id]["kind"]) == "camp":
		return true
	var pre: String = str(Defs.LIFE[id]["pre"])
	return pre == "" or sim.life_level(pre) > 0



func tip_lines(id: String) -> Array:
	var node: Dictionary = sim.lnode(id)
	var out: Array = []
	var notable: bool = str(node["kind"]) == "notable"


	if not revealed(id):
		out.append([L.t("life_unknown_big" if notable else "life_unknown"), 17, COL_NOTABLE if notable else UITheme.TEXT, true])
		out.append([L.t("life_unknown_d"), 14, UITheme.TEXT_DIM, false])
	else:
		out.append([L.x(str(node["name"])), 17, COL_NOTABLE if notable else UITheme.TEXT, true])
		out.append([L.x(str(node["desc"])), 14, UITheme.TEXT, false])
	if str(node["note"]) != "" and sim.life_level(id) > 0:
		out.append([str(node["note"]), 13, UITheme.BAD if not node["live"] else UITheme.TEXT_DIM, false])
	if sim.life_level(id) > 0:
		out.append([L.t("life_learned"), 14, UITheme.GREEN, false])
		return out
	var err: String = sim.life_error(id)

	if revealed(id):
		out.append([L.t("life_cost", [L.num(int(node["cost"]))]), 14, UITheme.GOLD if err != "no_gold" else UITheme.BAD, false])
	if err == "":
		out.append([L.t("life_click"), 13, UITheme.GREEN, false])
	elif err == "need_skill":
		out.append([L.t("life_req"), 13, UITheme.BAD, false])
	elif err == "no_gold":
		out.append([L.t("err_no_gold"), 13, UITheme.BAD, false])
	return out


func _update_tip() -> void :
	if _tip == null:
		return
	if _hover == "" or _pressed or sim == null:
		_tip.visible = false
		_tip_sig = ""
		return
	var sig: = "%s/%d/%s" % [_hover, sim.life_level(_hover), sim.life_error(_hover)]
	if sig != _tip_sig:
		_tip_sig = sig
		for c in _tip_box.get_children():
			_tip_box.remove_child(c)
			c.queue_free()
		for line: Array in tip_lines(_hover):
			_tip_label(line[0], line[1], line[2], line[3])
		_tip.reset_size()
	_tip.visible = true
	var p: = node_screen(_hover)
	var h: = node_half(_hover)
	var ts: = _tip.get_combined_minimum_size()
	var at: = Vector2(p.x + h + 12.0, p.y - ts.y * 0.5)
	if at.x + ts.x > size.x - 6.0:
		at.x = p.x - h - 12.0 - ts.x
	at.y = clampf(at.y, 6.0, maxf(6.0, size.y - ts.y - 6.0))
	_tip.position = at.round()




func _draw() -> void :
	var r: = Rect2(Vector2.ZERO, size)

	var life_col: Color = UiFx.accent("life")
	draw_rect(r, UiFx.dark(life_col, 0.06))
	if sim == null:
		draw_rect(r, UITheme.BORDER, false, 1.0)
		return
	var z: = zoom()
	var view: = r.grow(80.0)
	var c: = to_screen(Vector2.ZERO)
	UiFx.glow_at(self, c, 620.0 * z, Color(life_col, 0.2))
	UiFx.glow_at(self, c, 240.0 * z, Color(UITheme.GOLD, 0.16))

	for id: String in Defs.LIFE_KEYS:
		var pre: String = Defs.LIFE[id]["pre"]
		if pre == "" or sim.life_vis(id) == 0 or sim.life_vis(pre) == 0:
			continue
		var a: = node_screen(pre)
		var b: = node_screen(id)
		if not view.has_point(a) and not view.has_point(b):
			continue
		var learned: bool = sim.life_level(id) > 0
		var open: bool = sim.life_level(pre) > 0
		var col: = Color(UITheme.GOLD, 0.95) if learned else (UITheme.BORDER_HI if open else Color(COL_LINE, 0.55))
		draw_line(a, b, Color(0, 0, 0, 0.6), maxf(2.0, 7.0 * z), true)
		draw_line(a, b, col, maxf(1.0, (4.0 if learned else 3.0) * z), true)

	for id: String in Defs.LIFE_KEYS:
		var vis: int = sim.life_vis(id)
		if vis == 0:
			continue
		var p: = node_screen(id)
		if not view.has_point(p):
			continue
		var node: Dictionary = Defs.LIFE[id]
		var notable: bool = str(node["kind"]) != "small"
		var h: = node_half(id)
		var box: = Rect2(p - Vector2(h, h), Vector2(h, h) * 2.0)
		var learned: bool = sim.life_level(id) > 0
		var can: bool = sim.life_error(id) == ""
		var frame: = UITheme.GREEN if learned else (COL_NOTABLE if notable else UITheme.BORDER_HI)
		var fill: = Color("1d2416") if learned else UITheme.BG_PANEL
		if vis == 1:

			frame = Color(frame, 0.45)
			fill = Color(UITheme.BG, 0.9)
		if can:

			var pulse: = 0.5 + 0.5 * sin(_time * 3.2)
			draw_rect(box.grow((4.0 + pulse * 4.0) * z), Color(UITheme.GOLD, 0.1 + 0.14 * pulse))
			frame = frame.lerp(UITheme.GOLD, pulse)
		if id == _hover:
			fill = fill.lightened(0.1)
		draw_rect(box, Color(0, 0, 0, 0.8))
		draw_rect(box.grow(-1.0), fill)
		draw_rect(box.grow(-1.0), frame, false, maxf(1.5, (3.0 if learned or notable else 2.0) * z))
		if notable:
			draw_rect(box.grow(5.0 * z), Color(frame, 0.55 * frame.a), false, maxf(1.0, 1.5 * z))

	draw_rect(r, UITheme.BORDER, false, 1.0)



func _draw_icons() -> void :
	if sim == null:
		return
	var view: = Rect2(Vector2.ZERO, size).grow(40.0)
	for id: String in Defs.LIFE_KEYS:
		var vis: int = sim.life_vis(id)
		if vis == 0:
			continue
		var p: = node_screen(id)
		if not view.has_point(p):
			continue
		var px: = node_half(id) * 2.0 * 0.72
		var m: = Color.WHITE
		if not revealed(id):

			var fs: int = maxi(10, int(px * 0.72))
			var q: = "?"
			var qs: = UITheme.font_title.get_string_size(q, HORIZONTAL_ALIGNMENT_LEFT, -1, fs)
			var qp: = (p + Vector2( - qs.x * 0.5, qs.y * 0.32)).round()
			var qc: = Color(COL_NOTABLE, 0.9) if vis == 2 else Color(0.45, 0.43, 0.4, 0.8)
			UITheme.draw_fit_outline(_icons, UITheme.font_title, qp, q, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0, 0, 0, 0.8))
			UITheme.draw_fit(_icons, UITheme.font_title, qp, q, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, qc)
			continue
		var icon: String = str(sim.lnode(id)["icon"])
		if not _tex.has(icon):
			_tex[icon] = Art.tex("icons/ls/" + icon)
		_icons.draw_texture_rect(_tex[icon], Rect2((p - Vector2(px, px) * 0.5).round(), Vector2(px, px)), false, m)
