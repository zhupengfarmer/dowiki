class_name GameWindow
extends Window





signal moved(id: String)
signal close_pressed(id: String)

const HEAD: = 38.0
const PAD: = 12.0



static func close_pos(win_size: Vector2) -> Vector2:
	return Vector2(win_size.x - 33.0, 5.0)

var id: = ""
var page: Control
var logical: = Vector2(400, 300)
var _frame: Panel
var _head: Control
var _title: Label
var _close: Button
var _line: ColorRect
var _err: Label
var _err_box: PanelContainer
var _err_tween: Tween
var _dragging: = false
var accent: = Color(0, 0, 0, 0)
var _sheen: UiFx.Sheen
var _motes: UiFx.Motes
var _fade: Tween
var _drag_off: = Vector2i.ZERO

var ask_box: Control
var ask_text: Label
var ask_ok: Button
var ask_cancel: Button
var _ask_cb: Callable
var _ask_ms: = 0

var ask_alt: Button
var _ask_alt_cb: Callable
var _ask_card: Control
var body: = Control.new()
var nav_top: Control
var nav_bot: Control
var top_h: = 0.0
var bot_h: = 0.0
var anchored: = false
var ui_scale: = 1.0
var screen_pos: = Vector2i.ZERO


func _init(win_id: String, page_size: Vector2, closable: bool = true) -> void :
	id = win_id
	visible = false
	borderless = true



	always_on_top = false
	unresizable = true
	transient = false
	wrap_controls = false
	theme = UITheme.theme
	body.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(body)
	_frame = Panel.new()
	_frame.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	_frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	accent = UiFx.accent(win_id)
	_frame.draw.connect( func() -> void : UITheme.draw_frame(_frame, _frame.size, HEAD, 1.0, accent, closable))
	body.add_child(_frame)

	_motes = UiFx.Motes.new("mote", accent, 9, 0.5)
	_motes.fps = 24.0
	_motes.seed_n = win_id.hash() % 97
	body.add_child(_motes)
	_sheen = UiFx.Sheen.new()
	_sheen.col = accent
	_sheen.line_y = HEAD
	body.add_child(_sheen)

	_head = Control.new()
	_head.mouse_default_cursor_shape = Control.CURSOR_MOVE
	_head.gui_input.connect(_on_head_input)
	body.add_child(_head)

	_title = UITheme.outline(UITheme.label("", 18, UITheme.GOLD, true), 4, Color(0, 0, 0, 0.6))
	_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_title.position = Vector2(44, 6)
	_head.add_child(_title)
	_close = UITheme.close_button(accent)
	_close.visible = closable
	_close.pressed.connect( func() -> void : close_pressed.emit(id))
	body.add_child(_close)
	_line = ColorRect.new()
	_line.color = Color(0, 0, 0, 0)
	_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	body.add_child(_line)
	page = Control.new()
	page.position = Vector2(PAD, HEAD + 8)
	body.add_child(page)


	_err_box = PanelContainer.new()
	var eb: = UITheme.box(Color(0.075, 0.05, 0.045, 0.96), Color(UITheme.BAD, 0.85), 1, 4, 14, 8)
	eb.border_width_left = 4
	eb.shadow_color = Color(0, 0, 0, 0.55)
	eb.shadow_size = 8
	_err_box.add_theme_stylebox_override("panel", eb)
	_err_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_err_box.modulate.a = 0.0
	_err_box.visible = false
	var erow: = HBoxContainer.new()
	erow.add_theme_constant_override("separation", 10)
	erow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_err_box.add_child(erow)
	var mark: = UITheme.label("!", 18, UITheme.BAD)
	mark.add_theme_font_override("font", UITheme.font_bold)
	mark.custom_minimum_size = Vector2(22, 22)
	mark.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	mark.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	mark.draw.connect( func() -> void : mark.draw_arc(Vector2(11, 11), 10.0, 0.0, TAU, 28, Color(UITheme.BAD, 0.9), 1.5, true))
	erow.add_child(mark)
	_err = UITheme.label("", 17, Color("ffd9d2"))
	_err.add_theme_font_override("font", UITheme.font_bold)
	_err.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_err.modulate.a = 0.0
	erow.add_child(_err)
	body.add_child(_err_box)
	close_requested.connect( func() -> void : close_pressed.emit(id))
	window_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			Trail.note("klick %s %d,%d" % [id, int(ev.position.x), int(ev.position.y)]))
	_build_ask()
	set_page_size(page_size)


func set_caption(text: String) -> void :
	_title.text = text



func set_nav(top: Control, top_height: float, bot: Control, bot_height: float) -> void :
	nav_top = top
	nav_bot = bot
	top_h = top_height
	bot_h = bot_height
	add_child(top)
	body.add_child(bot)
	set_page_size(page.size)


func set_page_size(page_size: Vector2) -> void :
	page.size = page_size
	logical = page_size + Vector2(PAD * 2, HEAD + 8 + PAD + bot_h)
	body.position = Vector2(0, top_h)
	body.size = logical
	if nav_top != null:
		nav_top.position = Vector2.ZERO
		nav_top.size = Vector2(logical.x, top_h)
	if nav_bot != null:
		nav_bot.position = Vector2(PAD, HEAD + 8 + page_size.y + 4)
		nav_bot.size = Vector2(logical.x - PAD * 2, bot_h - 4)
	_frame.size = logical
	_frame.queue_redraw()
	_motes.position = Vector2(4, HEAD + 2)
	_motes.size = logical - Vector2(8, HEAD + 6)
	_sheen.size = Vector2(logical.x, HEAD + 12)
	_head.size = Vector2(logical.x - 44, HEAD)
	_title.size = Vector2(logical.x - 88, 24)
	_close.position = close_pos(logical)
	_line.position = Vector2(8, HEAD)
	_line.size = Vector2(logical.x - 16, 1)
	_place_err()
	if ask_box != null:

		ask_box.position = Vector2(0, HEAD)
		ask_box.size = logical - Vector2(0, HEAD)
		_layout_ask()
	apply_scale(ui_scale)




func apply_scale(sc: float) -> void :
	ui_scale = sc
	content_scale_factor = 1.0
	size = Vector2i((logical + Vector2(0, top_h)).round())



func px_size() -> Vector2i:
	return Vector2i((Vector2(size) * ui_scale).round())




func open_at(pos: Vector2i, area: Rect2i) -> void :
	var ps: Vector2i = px_size()
	if area.size.x > 0:
		pos.x = clampi(pos.x, area.position.x, maxi(area.position.x, area.end.x - ps.x))
		pos.y = clampi(pos.y, area.position.y, maxi(area.position.y, area.end.y - ps.y))
	screen_pos = pos
	show()

	if _fade != null:
		_fade.kill()
	if UiFx.on and is_inside_tree():

		page.modulate.a = 0.0
		body.pivot_offset = Vector2(body.size.x * 0.5, body.size.y)
		body.scale = Vector2(0.965, 0.965)
		body.modulate.a = 0.0
		_fade = create_tween().set_parallel(true)
		_fade.tween_property(body, "scale", Vector2.ONE, 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		_fade.tween_property(body, "modulate:a", 1.0, 0.12).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		_fade.tween_property(page, "modulate:a", 1.0, 0.2).set_delay(0.05).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	else:
		page.modulate.a = 1.0
		body.scale = Vector2.ONE
		body.modulate.a = 1.0


func _build_ask() -> void :
	ask_box = Control.new()
	ask_box.visible = false
	ask_box.mouse_filter = Control.MOUSE_FILTER_STOP
	ask_box.draw.connect( func() -> void : ask_box.draw_rect(Rect2(Vector2(4, 0), ask_box.size - Vector2(8, 4)), Color(0, 0, 0, 0.72)))
	body.add_child(ask_box)
	var panel: = Panel.new()
	panel.name = "panel"
	panel.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG, UITheme.BORDER_HI, 1, 4))
	ask_box.add_child(panel)
	ask_text = UITheme.label("", 14, UITheme.TEXT)
	ask_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	ask_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ask_text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	panel.add_child(ask_text)
	ask_ok = Button.new()
	ask_ok.focus_mode = Control.FOCUS_NONE
	ask_ok.add_theme_font_size_override("font_size", 14)
	ask_ok.add_theme_color_override("font_color", UITheme.GOLD)
	ask_ok.pressed.connect( func() -> void :
		if Time.get_ticks_msec() - _ask_ms < 400:
			return
		var cb: = _ask_cb
		ask_close()
		if cb.is_valid():
			cb.call())
	panel.add_child(ask_ok)
	ask_cancel = Button.new()
	ask_cancel.focus_mode = Control.FOCUS_NONE
	ask_cancel.add_theme_font_size_override("font_size", 14)
	ask_cancel.pressed.connect(ask_close)
	panel.add_child(ask_cancel)
	ask_alt = Button.new()
	ask_alt.focus_mode = Control.FOCUS_NONE
	ask_alt.add_theme_font_size_override("font_size", 14)
	ask_alt.visible = false
	ask_alt.pressed.connect( func() -> void :
		if Time.get_ticks_msec() - _ask_ms < 400:
			return
		var cb2: = _ask_alt_cb
		ask_close()
		if cb2.is_valid():
			cb2.call())
	panel.add_child(ask_alt)
	visibility_changed.connect( func() -> void :
		if not visible:
			ask_close())


func _layout_ask() -> void :
	var panel: Panel = ask_box.get_node("panel")
	if _ask_card != null:
		_layout_ask_card(panel)
		return
	var w: float = minf(logical.x - 40.0, 380.0 if ask_text.text.length() < 160 else 460.0)

	ask_text.size = Vector2(w - 28, 10)
	var lh: float = ask_text.get_theme_font("font").get_height(ask_text.get_theme_font_size("font_size")) + 2.0
	var need: float = float(maxi(1, ask_text.get_line_count())) * lh + 20.0
	var h: float = clampf(need + 62.0, 150.0, maxf(150.0, logical.y - bot_h - HEAD - 12.0))
	panel.size = Vector2(w, h)
	panel.position = Vector2(roundf((logical.x - w) * 0.5), roundf((logical.y - bot_h - HEAD - h) * 0.5))
	ask_text.position = Vector2(14, 10)
	ask_text.size = Vector2(w - 28, h - 62)
	var bw: = floorf((w - 28.0 - 10.0) * 0.5)
	ask_ok.position = Vector2(14, h - 42)
	ask_ok.size = Vector2(bw, 30)
	ask_cancel.position = Vector2(14 + bw + 10, h - 42)
	ask_cancel.size = Vector2(bw, 30)


func _layout_ask_card(panel: Panel) -> void :
	var w: float = minf(logical.x - 24.0, 420.0)
	_ask_card.size = Vector2(w - 28.0, 0)
	_ask_card.reset_size()
	var ch: float = maxf(_ask_card.get_combined_minimum_size().y, 60.0)
	var room: float = logical.y - bot_h - HEAD - 12.0
	var h: float = minf(ch + 66.0, room)
	h = minf(h, ch * clampf((h - 66.0) / ch, 0.7, 1.0) + 66.0)
	panel.size = Vector2(w, h)
	panel.position = Vector2(roundf((logical.x - w) * 0.5), maxf(4.0, roundf((logical.y - bot_h - HEAD - h) * 0.5)))

	var fit: float = clampf((h - 66.0) / ch, 0.7, 1.0)
	_ask_card.scale = Vector2(fit, fit)
	_ask_card.size = Vector2((w - 28.0) / fit, (h - 66.0) / fit)
	_ask_card.position = Vector2(14.0 + (w - 28.0 - _ask_card.size.x * fit) * 0.5, 12)
	var btns: Array = [ask_ok, ask_alt, ask_cancel] if ask_alt.visible else [ask_ok, ask_cancel]
	var bw: = floorf((w - 28.0 - 10.0 * (btns.size() - 1)) / btns.size())
	for i in btns.size():
		(btns[i] as Button).position = Vector2(14 + i * (bw + 10), h - 42)
		(btns[i] as Button).size = Vector2(bw, 30)


func _drop_card() -> void :
	if _ask_card != null:
		_ask_card.get_parent().remove_child(_ask_card)
		_ask_card.queue_free()
		_ask_card = null
	ask_text.visible = true
	ask_alt.visible = false
	_ask_alt_cb = Callable()



func ask_card(card: Control, ok: String, cancel: String, on_ok: Callable, alt: String = "", on_alt: Callable = Callable()) -> void :
	_drop_card()
	_ask_card = card
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ask_box.get_node("panel").add_child(card)
	ask_text.visible = false
	ask_ok.text = ok
	ask_cancel.text = cancel
	ask_alt.text = alt
	ask_alt.visible = alt != ""
	_ask_alt_cb = on_alt
	_ask_cb = on_ok
	_ask_ms = Time.get_ticks_msec()
	ask_box.move_to_front()
	ask_box.show()
	_layout_ask()



func ask(text: String, ok: String, cancel: String, on_ok: Callable) -> void :
	_drop_card()
	ask_text.text = text
	_layout_ask()
	ask_ok.text = ok
	ask_cancel.text = cancel
	_ask_cb = on_ok
	_ask_ms = Time.get_ticks_msec()
	ask_box.move_to_front()
	ask_box.show()


func ask_close() -> void :
	_ask_cb = Callable()
	if ask_box != null:
		ask_box.hide()
		_drop_card()


func asking() -> bool:
	return ask_box != null and ask_box.visible



func flash(text: String) -> void :
	_err.text = text
	_err.modulate.a = 1.0
	if _err_tween != null:
		_err_tween.kill()
	_err.autowrap_mode = TextServer.AUTOWRAP_OFF
	_err.custom_minimum_size = Vector2.ZERO
	_err_box.reset_size()

	var max_w: float = logical.x - 2 * PAD - 70.0
	if _err.get_minimum_size().x > max_w:
		_err.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		_err.custom_minimum_size = Vector2(max_w, 0)
	_err_box.reset_size()
	_place_err()
	_err_box.visible = true
	var y0: float = _err_box.position.y
	_err_box.position.y = y0 + 8.0
	_err_box.modulate.a = 0.0
	_err_tween = create_tween()
	_err_tween.tween_property(_err_box, "modulate:a", 1.0, 0.14)
	_err_tween.parallel().tween_property(_err_box, "position:y", y0, 0.18).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_err_tween.tween_interval(2.6)
	_err_tween.tween_property(_err_box, "modulate:a", 0.0, 0.45)
	_err_tween.tween_callback( func() -> void :
		_err_box.visible = false
		_err.modulate.a = 0.0)



func _place_err() -> void :
	if _err_box == null:
		return
	var sz: Vector2 = _err_box.get_combined_minimum_size()
	_err_box.size = sz
	_err_box.position = Vector2(roundf((logical.x - sz.x) * 0.5), logical.y - bot_h - PAD - 12.0 - sz.y)


func _on_head_input(ev: InputEvent) -> void :
	if anchored:
		return
	if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
		_dragging = true
		_drag_off = DisplayServer.mouse_get_position() - position


func _process(_delta: float) -> void :
	if not _dragging:
		return
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var p: = DisplayServer.mouse_get_position() - _drag_off
		if p != position:
			position = p
	else:
		_dragging = false
		moved.emit(id)
