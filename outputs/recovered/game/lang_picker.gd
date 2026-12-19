

class_name LangPicker
extends Control

signal chosen(code: String)

const COLS: = 4
const BTN: = Vector2(168, 38)
const GAP: = Vector2(10, 7)
const PAD: = 12.0
const HEAD: = 32.0

var current: = "en"
var _hover: = -1


static func needed_size() -> Vector2:
	var rows: = ceili(L.LANGS.size() / float(COLS))
	return Vector2(PAD * 2 + COLS * BTN.x + (COLS - 1) * GAP.x, HEAD + rows * BTN.y + (rows - 1) * GAP.y + PAD)


func _ready() -> void :
	size = needed_size()
	mouse_filter = Control.MOUSE_FILTER_STOP
	current = L.lang


func _rect(i: int) -> Rect2:
	var c: = i % COLS
	var r: = i / COLS
	return Rect2(Vector2(PAD + c * (BTN.x + GAP.x), HEAD + r * (BTN.y + GAP.y)), BTN)


func _index_at(p: Vector2) -> int:
	for i in L.LANGS.size():
		if _rect(i).has_point(p):
			return i
	return -1


func _gui_input(ev: InputEvent) -> void :
	if ev is InputEventMouseMotion:
		var h: = _index_at(ev.position)
		if h != _hover:
			_hover = h
			mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if h >= 0 else Control.CURSOR_ARROW
			queue_redraw()
	elif ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
		var i: = _index_at(ev.position)
		if i >= 0:
			Sfx.play("click")
			current = str(L.LANGS[i][0])
			queue_redraw()
			chosen.emit(current)
		accept_event()


func _notification(what: int) -> void :
	if what == NOTIFICATION_MOUSE_EXIT and _hover >= 0:
		_hover = -1
		queue_redraw()


func _draw() -> void :
	var full: = Rect2(Vector2.ZERO, size)
	draw_style_box(UITheme.box(Color(UITheme.BG_PANEL, 0.97), UITheme.BORDER, 1, 6), full)

	var f: Font = UITheme.font_title
	var head: = "LANGUAGE"
	var hw: = f.get_string_size(head, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
	UITheme.draw_fit(self, f, Vector2((size.x - hw) * 0.5, 23), head, HORIZONTAL_ALIGNMENT_LEFT, -1, 17, UITheme.GOLD)
	var lw: = 70.0
	draw_line(Vector2(size.x * 0.5 - hw * 0.5 - 14 - lw, 17), Vector2(size.x * 0.5 - hw * 0.5 - 14, 17), Color(UITheme.GOLD, 0.6), 1.0)
	draw_line(Vector2(size.x * 0.5 + hw * 0.5 + 14, 17), Vector2(size.x * 0.5 + hw * 0.5 + 14 + lw, 17), Color(UITheme.GOLD, 0.6), 1.0)
	var bf: Font = UITheme.font_bold
	for i in L.LANGS.size():
		var r: = _rect(i)
		var sel: bool = str(L.LANGS[i][0]) == current
		var hov: = i == _hover
		var top: = Color("2b5fbf") if sel else (Color("3a3631") if hov else Color("2a2723"))
		var bot: = Color("1d3f86") if sel else (Color("292622") if hov else Color("15171c"))
		_grad_box(r, top, bot)
		var border: = Color("8fb4ff") if sel else (UITheme.GOLD if hov else Color("8a7653"))
		draw_rect(r.grow(-0.5), border, false, 1.5 if sel or hov else 1.0)
		draw_rect(r.grow(-2.5), Color(0, 0, 0, 0.35), false, 1.0)
		var name: String = str(L.LANGS[i][1])
		var fs: = 17
		var tw: = bf.get_string_size(name, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x

		if tw > r.size.x - 14 and name.contains("-"):
			var parts: = name.split("-", true, 1)
			var lines: Array = [parts[0] + "-", parts[1]]
			for k in 2:
				var s: String = lines[k]
				var w: = bf.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x
				UITheme.draw_fit(self, bf, Vector2(r.position.x + (r.size.x - w) * 0.5, r.position.y + 17 + k * 16), s, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color.WHITE)
			continue
		while tw > r.size.x - 12 and fs > 12:
			fs -= 1
			tw = bf.get_string_size(name, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var col: = Color.WHITE if sel else UITheme.TEXT
		UITheme.draw_fit(self, bf, Vector2(r.position.x + (r.size.x - tw) * 0.5, r.position.y + r.size.y * 0.5 + fs * 0.36), name, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)


func _grad_box(r: Rect2, top: Color, bot: Color) -> void :
	var pts: = PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)])
	UITheme.polyc(self, pts, PackedColorArray([top, top, bot, bot]))
