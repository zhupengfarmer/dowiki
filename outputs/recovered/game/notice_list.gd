class_name NoticeList
extends Control




signal picked(item: Dictionary)

const H: = 24.0
const GAP: = 4.0
const MAX_W: = 250.0
const MAX_SHOWN: = 4

var items: Array = []
var _rects: Array = []
var _hover: = -1


func _init() -> void :
	mouse_filter = Control.MOUSE_FILTER_PASS
	mouse_exited.connect( func() -> void :
		_hover = -1
		queue_redraw())


func set_items(list: Array) -> void :
	var a: = JSON.stringify(list)
	if a == JSON.stringify(items):
		return
	items = list.duplicate(true)
	_layout()


func _layout() -> void :
	_rects = []
	var f: = UITheme.font_bold
	var y: = 0.0
	var wmax: = 0.0
	for i in mini(items.size(), MAX_SHOWN):
		var t: String = _label(i)
		var w: float = minf(MAX_W, f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 34.0)
		_rects.append(Rect2(0, y, w, H))
		wmax = maxf(wmax, w)
		y += H + GAP

	for i in _rects.size():
		var r: Rect2 = _rects[i]
		_rects[i] = Rect2(wmax - r.size.x, r.position.y, r.size.x, r.size.y)
	size = Vector2(maxf(1.0, wmax), maxf(1.0, y))
	visible = not items.is_empty()
	tooltip_text = ""
	queue_redraw()


func _label(i: int) -> String:
	var t: String = str(items[i].get("title", ""))
	if i == MAX_SHOWN - 1 and items.size() > MAX_SHOWN:
		t += "  (+%d)" % (items.size() - MAX_SHOWN)
	return t


func _at(p: Vector2) -> int:
	for i in _rects.size():
		if (_rects[i] as Rect2).has_point(p):
			return i
	return -1


func _get_tooltip(at: Vector2) -> String:
	var i: = _at(at)
	return str(items[i].get("tip", "")) if i >= 0 else ""


func _gui_input(ev: InputEvent) -> void :
	if ev is InputEventMouseMotion:
		var h: = _at(ev.position)
		if h != _hover:
			_hover = h
			mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if h >= 0 else Control.CURSOR_ARROW
			queue_redraw()
	elif ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
		var i: = _at(ev.position)
		if i >= 0:
			accept_event()
			picked.emit(items[i])


func _draw() -> void :
	var f: = UITheme.font_bold
	for i in _rects.size():
		var r: Rect2 = _rects[i]
		var todo: bool = str(items[i].get("mark", "!")) == "!"
		var acc: Color = UITheme.GOLD if todo else Color("8fc3ff")
		var bg: = Color(0.06, 0.05, 0.05, 0.86) if i != _hover else Color(0.085, 0.098, 0.137, 0.94)
		draw_style_box(UITheme.box(bg, Color(acc, 0.85 if i == _hover else 0.55), 1, 4), r)

		var c: = r.position + Vector2(12, H * 0.5)
		var d: = 7.0
		UITheme.poly(self, PackedVector2Array([c + Vector2(0, - d), c + Vector2(d, 0), c + Vector2(0, d), c + Vector2( - d, 0)]), Color(acc, 0.9))
		var mk: String = "!" if todo else "?"
		var mw: float = f.get_string_size(mk, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		UITheme.draw_fit(self, f, c + Vector2( - mw * 0.5, 4), mk, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.038, 0.049, 0.084))
		UITheme.draw_fit_outline(self, f, r.position + Vector2(24, 16), _label(i), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 30, 12, 3, Color(0, 0, 0, 0.8))
		UITheme.draw_fit(self, f, r.position + Vector2(24, 16), _label(i), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 30, 12, UITheme.TEXT if i != _hover else acc.lightened(0.3))
