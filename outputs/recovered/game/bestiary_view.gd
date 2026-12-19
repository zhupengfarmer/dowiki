class_name BestiaryView
extends Control




const SIZE: = Vector2(800, 490)
const HEAD_H: = 58.0
const LIST_W: = 176.0
const LIST_Y: = 68.0
const ROW_H: = 42.0
const GRID_X: = LIST_W + 12.0
const GRID_Y: = 68.0
const CARD: = Vector2(196, 204)
const GAP: = 10.0
const COLS: = 3
const KIND_COL: Array[Color] = [Color("c9b99a"), Color("8fb6e8"), Color("e8a14a")]

var sim: Sim
var act: = 1
var _acts: Array = []
var _hover: = -1
var _hover_act: = -1
var _t: = 0.0
var _scroll: = 0.0
var _scroll_to: = 0.0
var _grid: Control


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	mouse_filter = Control.MOUSE_FILTER_STOP
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_acts = acts()



static func acts() -> Array:
	var seen: = {}
	var out: Array = [[]]
	for z in range(1, Defs.ZONE_COUNT + 1):
		var row: Array = []
		for d in range(1, Defs.DEPTHS_PER_ZONE + 1):
			var ts: Array = Defs.stage_mobs(z, d)
			for e: Array in Defs.stage(z, d)["boss"]:
				ts.append(str(e[0]))
			for t: String in ts:
				if Defs.MOBS.has(t) and not seen.has(t):
					seen[t] = z
					row.append(t)

		var order: = {}
		for k in row.size():
			order[row[k]] = k
		row.sort_custom( func(a: String, b: String) -> bool:
			var la: int = Sim.best_lead(a)
			var lb: int = Sim.best_lead(b)
			return la < lb if la != lb else int(order[a]) < int(order[b]))
		out.append(row)
	return out


func _ready() -> void :

	_grid = Control.new()
	_grid.position = Vector2(GRID_X, GRID_Y)
	_grid.size = Vector2(SIZE.x - GRID_X, SIZE.y - GRID_Y)
	_grid.clip_contents = true
	_grid.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_grid.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_grid.draw.connect(_draw_grid)
	add_child(_grid)


func set_sim(s: Sim) -> void :
	sim = s
	refresh()


func refresh() -> void :
	queue_redraw()
	if _grid != null:
		_grid.queue_redraw()


func _process(delta: float) -> void :
	if not is_visible_in_tree():
		return
	_t += delta
	if absf(_scroll - _scroll_to) > 0.3:
		_scroll = lerpf(_scroll, _scroll_to, 1.0 - exp( - delta * 16.0))
	else:
		_scroll = _scroll_to
	queue_redraw()
	_grid.queue_redraw()


func _act_counts(z: int) -> Vector2i:
	var done: = 0
	var n: = 0
	if sim == null:
		return Vector2i.ZERO
	for t: String in _acts[z]:
		if Sim.best_need(t) <= 0:
			continue
		n += 1
		if sim.best_done(t):
			done += 1
	return Vector2i(done, n)


func _row_rect(z: int) -> Rect2:
	return Rect2(0, LIST_Y + (z - 1) * ROW_H, LIST_W, ROW_H - 4.0)



func _card_rect(i: int) -> Rect2:
	var n: int = _acts[act].size()
	var row: int = i / COLS
	var col: int = i % COLS
	var in_row: int = mini(COLS, n - row * COLS)
	var width: float = in_row * CARD.x + (in_row - 1) * GAP
	var x0: float = (_grid.size.x - width) * 0.5
	return Rect2(x0 + col * (CARD.x + GAP), row * (CARD.y + GAP) - _scroll, CARD.x, CARD.y)


func _max_scroll() -> float:
	var rows: int = (_acts[act].size() + COLS - 1) / COLS
	return maxf(0.0, rows * (CARD.y + GAP) - GAP - _grid.size.y)


func _gui_input(ev: InputEvent) -> void :
	if ev is InputEventMouseMotion:
		var mp: Vector2 = ev.position
		_hover_act = -1
		for z in range(1, Defs.ZONE_COUNT + 1):
			if _row_rect(z).has_point(mp):
				_hover_act = z
		var h: = -1
		var gp: Vector2 = mp - _grid.position
		if Rect2(Vector2.ZERO, _grid.size).has_point(gp):
			for i in _acts[act].size():
				if _card_rect(i).has_point(gp):
					h = i
		if h != _hover and h >= 0:
			Sfx.play("hover", 0.0)
		_hover = h
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if _hover_act > 0 else Control.CURSOR_ARROW
	elif ev is InputEventMouseButton and ev.pressed:
		if ev.button_index == MOUSE_BUTTON_LEFT and _hover_act > 0 and _hover_act != act:
			act = _hover_act
			_scroll = 0.0
			_scroll_to = 0.0
			_hover = -1
			Sfx.play("click")
			refresh()
		elif ev.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_scroll_to = minf(_max_scroll(), _scroll_to + 70.0)
		elif ev.button_index == MOUSE_BUTTON_WHEEL_UP:
			_scroll_to = maxf(0.0, _scroll_to - 70.0)


static func mods_text(mods: Array) -> String:
	var parts: Array = []
	for m: Array in mods:
		parts.append(L.t("best_mod_" + str(m[0]), [L.kit_num(int(m[1]), "%")]))
	return "  ·  ".join(parts)


func _draw() -> void :
	if sim == null:
		return
	var f: Font = UITheme.font_body
	var fb: Font = UITheme.font_bold
	var ft: Font = UITheme.font_title

	var head: = Rect2(0, 0, SIZE.x, HEAD_H)
	draw_style_box(UITheme.box(Color("0b0e15"), UITheme.BORDER, 1, 4), head)
	var total: = 0
	var mastered: = 0
	for z in range(1, _acts.size()):
		var c: Vector2i = _act_counts(z)
		mastered += c.x
		total += c.y

	var rc: = Vector2(30, HEAD_H * 0.5)
	var fr: float = float(mastered) / maxf(1.0, total)
	draw_arc(rc, 17.0, 0.0, TAU, 40, Color(0, 0, 0, 0.6), 5.0, true)
	draw_arc(rc, 17.0, - PI * 0.5, - PI * 0.5 + TAU * fr, 40, UITheme.GOLD, 5.0, true)
	UITheme.draw_fit(self, fb, rc + Vector2(-17, 4), "%d%%" % roundi(fr * 100.0), HORIZONTAL_ALIGNMENT_CENTER, 34, 10, UITheme.TEXT)
	UITheme.draw_fit(self, ft, Vector2(58, 25), L.t("best_mastered", [mastered, total]), HORIZONTAL_ALIGNMENT_LEFT, -1, 16, UITheme.GOLD)
	var mods: Array = sim.best_mods()
	UITheme.draw_fit(self, fb, Vector2(500, 22), L.t("best_bonus"), HORIZONTAL_ALIGNMENT_RIGHT, SIZE.x - 514, 10, UITheme.TEXT_DIM)
	var left_edge: float = SIZE.x - 12.0
	if mods.is_empty():
		UITheme.draw_fit(self, fb, Vector2(500, 42), L.t("best_none"), HORIZONTAL_ALIGNMENT_RIGHT, SIZE.x - 514, 13, UITheme.TEXT_DIM)
		left_edge = SIZE.x - 14.0 - fb.get_string_size(L.t("best_none"), HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
	else:

		var x: float = SIZE.x - 12.0
		for m: Array in mods:
			var txt: String = L.t("best_mod_" + str(m[0]), [L.kit_num(int(m[1]), "%")])
			var w: float = fb.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x + 14.0
			x -= w
			if x < 440.0:
				break
			draw_style_box(UITheme.box(Color(UITheme.GREEN, 0.12), Color(UITheme.GREEN, 0.55), 1, 9), Rect2(x, 31, w, 18))
			UITheme.draw_fit(self, fb, Vector2(x + 7, 44), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, UITheme.GREEN)
			left_edge = x
			x -= 6.0

	var rule: String = L.t("best_rule", [Defs.BEST_KILLS[0], Defs.BEST_KILLS[1], Defs.BEST_KILLS[2]])
	var rw: float = left_edge - 70.0
	if f.get_string_size(rule, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x <= rw:
		UITheme.draw_fit(self, f, Vector2(58, 44), rule, HORIZONTAL_ALIGNMENT_LEFT, rw, 11, UITheme.TEXT_DIM)
	else:
		draw_multiline_string(f, Vector2(58, 38), rule, HORIZONTAL_ALIGNMENT_LEFT, rw, 10, 2, UITheme.TEXT_DIM)

	for z in range(1, Defs.ZONE_COUNT + 1):
		_draw_act_row(z)

	var ms: float = _max_scroll()
	if ms > 0.0:
		var track: = Rect2(SIZE.x - 4.0, GRID_Y + 2.0, 3.0, SIZE.y - GRID_Y - 4.0)
		draw_rect(track, Color(0, 0, 0, 0.4))
		var vis: float = _grid.size.y / (_grid.size.y + ms)
		var th: float = maxf(24.0, track.size.y * vis)
		draw_rect(Rect2(track.position.x, track.position.y + (track.size.y - th) * (_scroll / ms), 3.0, th), Color(UITheme.GOLD, 0.6))


func _draw_act_row(z: int) -> void :
	var r: Rect2 = _row_rect(z)
	var sel: bool = z == act
	var hov: bool = z == _hover_act and not sel
	var c: Vector2i = _act_counts(z)
	var full: bool = c.y > 0 and c.x == c.y
	var bg: = Color("10141e") if sel else (Color("0d1018") if hov else Color("090c12"))
	draw_style_box(UITheme.box(bg, UITheme.BORDER_HI if sel else Color(UITheme.BORDER, 0.7), 1, 4), r)
	if sel:
		draw_rect(Rect2(r.position.x + 1, r.position.y + 5, 3, r.size.y - 10), UITheme.GOLD)
	var fb: Font = UITheme.font_bold
	var f: Font = UITheme.font_body
	var tc: Color = UITheme.GOLD if sel else (UITheme.TEXT if hov else Color(UITheme.TEXT, 0.85))
	UITheme.draw_fit(self, f, r.position + Vector2(12, 14), L.t("best_act", [z]).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(UITheme.TEXT_DIM, 0.9))
	UITheme.draw_fit(self, fb, r.position + Vector2(12, 29), L.zone(z), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 58, 12, tc)
	var cnt: = "%d/%d" % [c.x, c.y]
	UITheme.draw_fit(self, fb, r.position + Vector2(0, 14), cnt, HORIZONTAL_ALIGNMENT_RIGHT, r.size.x - 10, 10, UITheme.GOLD if full else UITheme.TEXT_DIM)
	if full:
		var cp: Vector2 = r.position + Vector2(r.size.x - 18, 27)
		draw_polyline(PackedVector2Array([cp + Vector2(-4, 0), cp + Vector2(-1, 3), cp + Vector2(4, -3)]), UITheme.GOLD, 2.0, true)
	var bar: = Rect2(r.position.x + 12, r.end.y - 5, r.size.x - 24, 2)
	draw_rect(bar, Color(0, 0, 0, 0.6))
	if c.y > 0:
		draw_rect(Rect2(bar.position, Vector2(bar.size.x * float(c.x) / c.y, 2)), UITheme.GOLD)


func _draw_grid() -> void :
	if sim == null:
		return
	var list: Array = _acts[act]
	if list.is_empty():
		UITheme.draw_fit(_grid, UITheme.font_body, Vector2(0, 60), L.t("best_empty"), HORIZONTAL_ALIGNMENT_CENTER, _grid.size.x, 14, UITheme.TEXT_DIM)
	for i in list.size():
		var r: Rect2 = _card_rect(i)
		if r.end.y < -4.0 or r.position.y > _grid.size.y:
			continue
		_draw_card(r, str(list[i]), i == _hover)

	if _scroll > 1.0:
		_fade_edge(0.0, 1.0)
	if _scroll < _max_scroll() - 1.0:
		_fade_edge(_grid.size.y, -1.0)


func _fade_edge(y: float, dir: float) -> void :
	for k in 10:
		_grid.draw_rect(Rect2(0, y + dir * k * 1.6 - (1.6 if dir < 0 else 0.0), _grid.size.x, 1.6), Color(0.038, 0.047, 0.074, 0.55 * (1.0 - k / 10.0)))



func _draw_backdrop(pic: Rect2) -> void :
	var zid: String = str(Defs.ZONES[act - 1]["id"])
	var za: Dictionary = Art.ZONE_ART.get(zid, Art.ZONE_ART["cemetery"])
	var th: Dictionary = Art.THEMES[str(za["theme"])]
	var tint: Color = za["tint"]
	var layers: Array = th["layers"]
	for k in [0, layers.size() - 1]:
		var tex: Texture2D = Art.tex("bg/" + str(layers[k]["tex"]))
		if tex == null:
			continue
		var tw: float = tex.get_width()
		var tht: float = tex.get_height()
		var want_h: float = tht
		var want_w: float = pic.size.x / pic.size.y * want_h
		var src: = Rect2(fmod(float(act) * 137.0, maxf(1.0, tw - want_w)), 0, want_w, want_h)
		var dim: float = 0.42 if k == 0 else 0.55
		_grid.draw_texture_rect_region(tex, pic, src, Color(tint.r * dim, tint.g * dim, tint.b * dim, 1.0))

	var gy: float = pic.end.y - 12.0
	_grid.draw_rect(Rect2(pic.position.x, gy, pic.size.x, pic.end.y - gy), Color(0.03, 0.02, 0.02, 0.75))
	_grid.draw_line(Vector2(pic.position.x, gy), Vector2(pic.end.x, gy), Color(1, 1, 1, 0.06), 1.0)

	for k in 6:
		var a: float = 0.1 * (1.0 - k / 6.0)
		_grid.draw_rect(Rect2(pic.position + Vector2(k, k), pic.size - Vector2(k * 2, k * 2)), Color(0, 0, 0, a), false, 1.0)


func _draw_card(r: Rect2, t: String, hov: bool) -> void :
	var f: Font = UITheme.font_body
	var fb: Font = UITheme.font_bold
	var lead: int = Sim.best_lead(t)
	var kills: int = sim.best_kills(t)
	var need: int = Sim.best_need(t)
	var known: bool = kills > 0
	var done: bool = sim.best_done(t)
	var col: Color = KIND_COL[lead]
	if hov:
		r = Rect2(r.position + Vector2(0, -2), r.size)

	if done:
		for k in 4:
			_grid.draw_style_box(UITheme.box(Color(0, 0, 0, 0), Color(UITheme.GOLD, 0.16 - k * 0.035), 2, 6 + k * 2), r.grow(2.0 + k * 2.0))
	var edge: Color = UITheme.GOLD if done else (Color(col, 0.9) if hov else Color(col, 0.38))
	_grid.draw_style_box(UITheme.box(Color("0c0f16"), edge, 2 if (done or hov) else 1, 5), r)

	var pic: = Rect2(r.position + Vector2(8, 8), Vector2(r.size.x - 16, 112))
	_draw_backdrop(pic)
	var floor_y: float = pic.end.y - 12.0

	_grid.draw_set_transform(Vector2(pic.get_center().x, floor_y), 0.0, Vector2(1.0, 0.22))
	UiFx.glow_at(_grid, Vector2.ZERO, 46.0, Color(0, 0, 0, 0.55))
	_grid.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	if known and (hov or done):
		_grid.draw_set_transform(Vector2(pic.get_center().x, floor_y), 0.0, Vector2(1.0, 0.25))
		UiFx.glow_at(_grid, Vector2.ZERO, 60.0, Color(col, 0.22 + 0.06 * sin(_t * 3.0)))
		_grid.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	var mod: Color = Art.mob_tint(t) if known else Color(0.02, 0.02, 0.03, 0.92)

	_draw_mob_fit(t, Rect2(pic.position.x + 6, pic.position.y + 6, pic.size.x - 12, floor_y - pic.position.y - 4), mod, 0)
	if not known:
		UITheme.draw_fit(_grid, UITheme.font_title, Vector2(pic.position.x, pic.get_center().y + 4), "?", HORIZONTAL_ALIGNMENT_CENTER, pic.size.x, 30, Color(UITheme.TEXT_DIM, 0.55))
	_grid.draw_rect(pic, Color(0, 0, 0, 0.5), false, 1.0)

	var tag: String = L.t(["best_kind_normal", "best_kind_mini", "best_kind_boss"][lead]).to_upper()
	var tw: float = fb.get_string_size(tag, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x + 12.0
	_grid.draw_style_box(UITheme.box(Color(0, 0, 0, 0.7), Color(col, 0.6), 1, 8), Rect2(pic.position + Vector2(5, 5), Vector2(tw, 15)))
	UITheme.draw_fit(_grid, fb, pic.position + Vector2(11, 16), tag, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, col)
	if done:

		var cp: Vector2 = Vector2(pic.end.x - 13, pic.position.y + 13)
		_grid.draw_circle(cp, 9.0, Color(0.047, 0.062, 0.105, 0.9))
		_grid.draw_arc(cp, 9.0, 0.0, TAU, 24, UITheme.GOLD, 1.5, true)
		_grid.draw_polyline(PackedVector2Array([cp + Vector2(-4, 0), cp + Vector2(-1, 3), cp + Vector2(4, -3)]), UITheme.GOLD, 2.0, true)

	var nm: String = L.mob(t) if known else "???"
	UITheme.draw_fit(_grid, fb, Vector2(r.position.x + 8, r.position.y + 138), nm, HORIZONTAL_ALIGNMENT_CENTER, r.size.x - 16, 14, (UITheme.GOLD if done else UITheme.TEXT) if known else UITheme.TEXT_DIM)

	var bar: = Rect2(r.position.x + 14, r.position.y + 148, r.size.x - 28, 7)
	_grid.draw_style_box(UITheme.box(Color(0, 0, 0, 0.7), Color(UITheme.BORDER, 0.8), 1, 3), bar)
	if need > 0:
		var fr: float = clampf(float(kills) / float(need), 0.0, 1.0)
		if fr > 0.0:
			var fill: = Rect2(bar.position + Vector2(1, 1), Vector2(maxf(4.0, (bar.size.x - 2) * fr), bar.size.y - 2))
			_grid.draw_style_box(UITheme.box(UITheme.GOLD if done else Color(col, 0.9), Color(0, 0, 0, 0), 0, 2), fill)
			_grid.draw_rect(Rect2(fill.position, Vector2(fill.size.x, 1)), Color(1, 1, 1, 0.25))
		if done:
			var sh: float = fmod(_t * 0.5, 1.6)
			if sh < 1.0:
				_grid.draw_rect(Rect2(bar.position.x + 1 + (bar.size.x - 8) * sh, bar.position.y + 1, 6, bar.size.y - 2), Color(1, 1, 1, 0.35))
	var cnt: String = (L.num(kills) + " / " + L.num(need)) if need > 0 else L.t("best_kills_n", [L.num(kills)])
	if done:
		cnt = L.t("best_kills_n", [L.num(kills)])
	if kills == 1 and (done or need == 0):
		cnt = L.t("best_kills_1")
	UITheme.draw_fit(_grid, f, Vector2(r.position.x, r.position.y + 172), cnt, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 11, UITheme.TEXT_DIM)

	var bonus: String = mods_text(Defs.BEST_MODS[lead]) if need > 0 else L.t("best_no_bonus")
	var bcol: Color = UITheme.GREEN if done else Color(UITheme.TEXT_DIM, 0.8)
	UITheme.draw_fit(_grid, fb if done else f, Vector2(r.position.x + 6, r.position.y + 192), bonus, HORIZONTAL_ALIGNMENT_CENTER, r.size.x - 12, 10, bcol)



func _draw_mob_fit(t: String, area: Rect2, mod: Color, frame: int) -> void :
	var key: String = str(Defs.MOBS[t]["sprite"])
	var box: Array = AnimDB.ACTORS[key]["_box"]
	var src: = Rect2(float(box[0]), float(box[1]), float(box[2]) - float(box[0]), float(box[3]) - float(box[1]))
	if frame > 0:
		var idle: Array = AnimDB.ACTORS[key]["idle"]
		src.position.x += float((frame % int(idle[0])) * int(idle[1]))

	var sc: float = minf(minf(area.size.x / src.size.x, area.size.y / src.size.y) * 0.8, 1.0)
	var sz: Vector2 = (src.size * sc).round()
	var at: = Vector2(area.position.x + (area.size.x - sz.x) * 0.5, area.end.y - sz.y).round()
	_grid.draw_texture_rect_region(Art.tex(key + "/idle"), Rect2(at, sz), src, mod)
