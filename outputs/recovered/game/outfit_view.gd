class_name OutfitView
extends Control





signal skin_requested(id: String)

signal buy_requested(id: String)

const SIZE: = Vector2(780, 424)
const PREV_W: = 300.0
const CARD: = Vector2(142, 152)
const GAP: = 12.0
const COLS: = 3
const SLOTS: = 6

var cls: = ""
var worn: = ""
var owned: Dictionary = {}
var _list: Array = []
var _show: = 0
var _hover: = -1
var _t: = 0.0
var shop_on: = false
var cls_owned: = true


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	mouse_filter = Control.MOUSE_FILTER_STOP
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS


func set_state(c: String, cur: String, own: Dictionary) -> void :
	if c != cls:
		cls = c
		_list.clear()
		for e: Dictionary in Profile.SKINS.get(c, []):
			var id: String = str(e["id"])

			if id != "default" and Profile.splash_path(c, id) == "":
				continue
			_list.append({"id": id, "name": L.x(str(e["name"])), "tex": InvStage.splash_for(c, "" if id == "default" else id), "aura": str(e.get("aura", ""))})
		_show = 0
	worn = cur
	owned = own
	if _hover < 0:
		_show = _worn_index()
	queue_redraw()


func _worn_index() -> int:
	for i in _list.size():
		if str(_list[i]["id"]) == (worn if worn != "" else "default"):
			return i
	return 0


func _is_owned(i: int) -> bool:
	return Profile.skin_owned(owned, cls, str(_list[i]["id"]))


func _is_worn(i: int) -> bool:
	return str(_list[i]["id"]) == (worn if worn != "" else "default")


func _process(delta: float) -> void :
	if not is_visible_in_tree():
		return
	_t += delta
	queue_redraw()


func _card_rect(i: int) -> Rect2:
	var x0: float = PREV_W + 24.0
	var y0: float = 64.0
	return Rect2(Vector2(x0 + (i % COLS) * (CARD.x + GAP), y0 + (i / COLS) * (CARD.y + GAP)), CARD)


func _gui_input(ev: InputEvent) -> void :
	if ev is InputEventMouseMotion:
		var h: = -1
		for i in SLOTS:
			if _card_rect(i).has_point(ev.position):
				h = i
		if h != _hover:
			_hover = h
			var real: bool = h >= 0 and h < _list.size()
			mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if real and ((_is_owned(h) and not _is_worn(h)) or (shop_on and not _is_owned(h))) else Control.CURSOR_ARROW
			tooltip_text = L.t("outfit_locked_tip") if h >= _list.size() else ""
			_show = h if real else _worn_index()
	elif ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:


		_hover = -1
		for i in SLOTS:
			if _card_rect(i).has_point(ev.position):
				_hover = i
		if _hover >= 0 and _hover < _list.size():
			_show = _hover
		if _hover >= 0 and _hover < _list.size() and _is_owned(_hover) and not _is_worn(_hover):
			Sfx.play("click")
			skin_requested.emit(str(_list[_hover]["id"]))
		elif _hover >= 0 and _hover < _list.size() and not _is_owned(_hover) and shop_on:
			Sfx.play("click")
			buy_requested.emit(str(_list[_hover]["id"]))


func _notification(what: int) -> void :
	if what == NOTIFICATION_MOUSE_EXIT and _hover != -1:
		_hover = -1
		_show = _worn_index()


func _draw() -> void :
	if _list.is_empty():
		return
	var col: Color = UiFx.CLASS_COL.get(cls, UITheme.GOLD)
	var font: Font = UITheme.font_title
	var caps: Font = UITheme.caps_font()
	var body: Font = UITheme.font_body
	var cur: Dictionary = _list[clampi(_show, 0, _list.size() - 1)]
	var acol: Color = SkinAura.PAL[cur["aura"]]["mid"] if SkinAura.PAL.has(str(cur["aura"])) else col

	var pr: = Rect2(Vector2(0, 0), Vector2(PREV_W, SIZE.y))
	draw_rect(pr, UiFx.dark(acol, 0.1))
	var tex: Texture2D = cur["tex"]
	if tex != null:
		_cover(tex, Rect2(pr.position, Vector2(pr.size.x, pr.size.y - 70.0)), 0.0)
	var fy: float = pr.size.y - 70.0
	draw_rect(Rect2(0, fy, PREV_W, 70), Color(0.028, 0.034, 0.053, 0.96))
	draw_line(Vector2(14, fy), Vector2(PREV_W - 14, fy), Color(acol, 0.7), 1.0)
	_text_c(font, L.x(str(cur["name"])), Vector2(PREV_W * 0.5, fy + 30), 20, UITheme.GOLD)
	var i_cur: int = _list.find(cur)
	var state: String
	var scol: Color
	if _is_worn(i_cur):
		state = L.t("outfit_worn")
		scol = Color("8fd47a")
	elif _is_owned(i_cur):
		state = L.t("outfit_click")
		scol = acol.lightened(0.3)
	elif shop_on and not cls_owned:
		state = L.t("err_shop_class_first")
		scol = Color(0.8, 0.76, 1.0)
	elif shop_on:
		state = L.t("outfit_buy", [ShopView.num(_price(i_cur))])
		scol = Color(0.8, 0.76, 1.0)
	else:
		state = L.t("outfit_shop")
		scol = Color(UITheme.TEXT_DIM, 0.9)
	_text_c(caps, state, Vector2(PREV_W * 0.5, fy + 52), 11, scol)
	if not _is_owned(i_cur):
		_lock(Vector2(PREV_W - 30, 30), 1.3)
	_frame(pr, acol)

	var rx: float = PREV_W + 24.0
	UITheme.draw_fit(self, caps, Vector2(rx, 26), L.t("outfit_head") % L.t("cls_" + cls), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.GOLD)
	UITheme.draw_fit(self, body, Vector2(rx, 46), L.t("outfit_sub"), HORIZONTAL_ALIGNMENT_LEFT, SIZE.x - rx, 12, UITheme.TEXT_DIM)
	for i in SLOTS:
		_draw_card(i, _card_rect(i), col, font, caps)
	var foot: String = L.t("outfit_foot") % L.t("cls_" + cls)
	UITheme.draw_fit(self, body, Vector2(rx, SIZE.y - 10), foot, HORIZONTAL_ALIGNMENT_LEFT, SIZE.x - rx, 11, Color(UITheme.TEXT_DIM, 0.85))



func _cover(tex: Texture2D, r: Rect2, top: float) -> void :
	var ts: = Vector2(tex.get_size())
	var s: float = maxf(r.size.x / ts.x, r.size.y / ts.y)
	var src: = Rect2((ts.x * s - r.size.x) * 0.5 / s, top * ts.y, r.size.x / s, r.size.y / s)
	draw_texture_rect_region(tex, r, src)


func _draw_card(i: int, r: Rect2, col: Color, font: Font, caps: Font) -> void :
	var hov: bool = i == _hover
	if i >= _list.size():
		draw_rect(r, Color(0.047, 0.054, 0.074))
		UiFx.glow_at(self, r.get_center() + Vector2(0, -12), r.size.x * 0.55, Color(col, 0.06 if not hov else 0.11))
		_text_c(font, "?", r.get_center(), 48, Color(UITheme.TEXT_DIM, 0.35 if not hov else 0.55))
		draw_rect(Rect2(r.position.x, r.end.y - 38, r.size.x, 38), Color(0.024, 0.028, 0.042, 0.95))
		_text_c(caps, L.t("outfit_soon"), Vector2(r.get_center().x, r.end.y - 15), 10, Color(UITheme.TEXT_DIM, 0.8))
		draw_rect(r.grow(-0.5), Color(UITheme.BORDER, 0.8 if not hov else 1.0), false, 1.0)
		return
	var e: Dictionary = _list[i]
	var acol: Color = SkinAura.PAL[e["aura"]]["mid"] if SkinAura.PAL.has(str(e["aura"])) else col
	var own: bool = _is_owned(i)
	var wear: bool = _is_worn(i)
	draw_rect(r, UiFx.dark(acol, 0.12))
	var tex: Texture2D = e["tex"]
	if tex != null:
		_cover(tex, Rect2(r.position, Vector2(r.size.x, r.size.y - 38.0)), 0.02)
	if not own:

		draw_rect(Rect2(r.position, Vector2(r.size.x, r.size.y - 38.0)), Color(0, 0, 0, 0.5 if not hov else 0.3))
		_lock(r.position + Vector2(r.size.x * 0.5, (r.size.y - 38.0) * 0.5), 1.7)
	draw_rect(Rect2(r.position.x, r.end.y - 38, r.size.x, 38), Color(0.028, 0.034, 0.053, 0.95))
	var nm: String = L.x(str(e["name"]))
	var fs: = 14
	while fs > 10 and font.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > r.size.x - 10:
		fs -= 1
	_text_c(font, nm, Vector2(r.get_center().x, r.end.y - 21), fs, UITheme.GOLD if own else Color(UITheme.GOLD, 0.7))
	var tag: String = L.t("outfit_worn") if wear else (L.t("outfit_owned") if own else ((L.t("outfit_price", [ShopView.num(_price(i))]) if cls_owned else L.t("shop_cls_first")) if shop_on else L.t("outfit_shop_short")))
	var tcol: Color = Color("8fd47a") if wear else (acol.lightened(0.3) if own else Color(UITheme.TEXT_DIM, 0.85))
	var tfs: = 9
	while tfs > 7 and caps.get_string_size(tag, HORIZONTAL_ALIGNMENT_LEFT, -1, tfs).x > r.size.x - 6:
		tfs -= 1
	_text_c(caps, tag, Vector2(r.get_center().x, r.end.y - 6), tfs, tcol)
	if wear:
		var pulse: float = 0.6 + 0.4 * sin(_t * 2.6)
		draw_rect(r.grow(-0.5), Color(UITheme.GOLD, 0.55 + 0.35 * pulse), false, 2.0)
		_corners(r, UITheme.GOLD)
	else:
		draw_rect(r.grow(-0.5), Color(acol, 0.55 if hov else 0.28), false, 1.0)
	if hov:
		draw_rect(r.grow(2.0), Color(acol.lightened(0.2), 0.45), false, 1.0)


func _price(i: int) -> int:
	return ShopData.price("skin:%s/%s" % [cls, str(_list[i]["id"])])



func _lock(c: Vector2, k: float = 1.0) -> void :
	draw_circle(c, 15.0 * k, Color(0.014, 0.019, 0.032, 0.75))
	draw_arc(c, 15.0 * k, 0.0, TAU, 32, Color(UITheme.GOLD, 0.5), 1.0, true)
	var g: = Color(0.93, 0.85, 0.66)
	draw_arc(c + Vector2(0, -2.5 * k), 4.6 * k, PI, TAU, 16, g, 2.0 * k, true)
	draw_line(c + Vector2(-4.6 * k, -2.5 * k), c + Vector2(-4.6 * k, 0), g, 2.0 * k)
	draw_line(c + Vector2(4.6 * k, -2.5 * k), c + Vector2(4.6 * k, 0), g, 2.0 * k)
	draw_rect(Rect2(c + Vector2(-7 * k, -0.5 * k), Vector2(14 * k, 10 * k)), g)
	draw_circle(c + Vector2(0, 3.2 * k), 1.6 * k, Color(0.057, 0.074, 0.126))
	draw_rect(Rect2(c + Vector2(-0.7 * k, 3.2 * k), Vector2(1.4 * k, 3.5 * k)), Color(0.057, 0.074, 0.126))


func _text_c(f: Font, s: String, c: Vector2, fs: int, color: Color) -> void :
	var w: float = f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	UITheme.draw_fit_outline(self, f, Vector2(c.x - w * 0.5, c.y), s, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0, 0, 0, 0.85))
	UITheme.draw_fit(self, f, Vector2(c.x - w * 0.5, c.y), s, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, color)


func _frame(r: Rect2, col: Color) -> void :
	draw_rect(r.grow(-0.5), Color(0, 0, 0, 0.9), false, 1.0)
	draw_rect(r.grow(-1.5), Color(col, 0.5), false, 1.0)
	_corners(r, UITheme.GOLD)


func _corners(r: Rect2, c: Color) -> void :
	for k in 4:
		var cx: float = r.position.x + 2.0 if k % 2 == 0 else r.end.x - 2.0
		var cy: float = r.position.y + 2.0 if k < 2 else r.end.y - 2.0
		var dx: float = 1.0 if k % 2 == 0 else -1.0
		var dy: float = 1.0 if k < 2 else -1.0
		draw_line(Vector2(cx, cy), Vector2(cx + dx * 14.0, cy), c, 2.0)
		draw_line(Vector2(cx, cy), Vector2(cx, cy + dy * 14.0), c, 2.0)
