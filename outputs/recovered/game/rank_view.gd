class_name RankView
extends Control







const SIZE: = Vector2(780, 420)
const ROW_H: = 44.0
const TABLE_Y: = 74.0
const MAX_ROWS: = 6
const FRESH_MS: = 5000
const RETRY_MS: = 5000

const COLS: Array = [["rank", 0, 52, 1], ["hero", 60, 230, 0], ["cls", 292, 84, 0], ["level", 376, 156, 0], ["stage", 532, 112, 0], 
	["kills", 644, 60, 2], ["time", 704, 76, 2]]
const BOARD_COL: = {"stage": "stage", "level": "level", "kills": "kills"}
const MEDAL: Array[Color] = [Color("f0c24a"), Color("cfd8e6"), Color("c9834a")]
const MEDAL_TEX: Array = [preload("res://assets/ui/rank/medal_1.png"), preload("res://assets/ui/rank/medal_2.png"), preload("res://assets/ui/rank/medal_3.png")]
const MEDAL_SHINE: Array = [preload("res://assets/ui/rank/medal_1_shine.png"), preload("res://assets/ui/rank/medal_2_shine.png"), preload("res://assets/ui/rank/medal_3_shine.png")]

var chars: Array = []
var cur_slot: = -1
var board: = "stage"
var cls: = ""
var rows: Array = []

var fetch: Callable
var scope: = "mine"
var min_lvl: = 15
var total: = 0
var mine: Array = []
var state: = ""
var _scroll: = 0
const RANK_PAGE: = 100
var page: = 0
var pages: = 1
var _find: = false
var _pager: Array = []
var _cache: = {}
var _asked: = {}
var _boards: Array = []
var _filters: Array = []
var _scopes: Array = []
var _animated: = false
var _fx_layers: Array = []
var _fx_top: Control
var _fx_jobs: Array = []


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS


func _ready() -> void :
	for i in Profile.BOARDS.size():
		var b: = Button.new()
		b.toggle_mode = true
		b.position = Vector2(i * 164.0, 0)
		b.size = Vector2(160, 30)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_override("font", UITheme.font_title)
		b.add_theme_font_size_override("font_size", 13)
		var id: String = Profile.BOARDS[i]
		b.pressed.connect( func() -> void :
			board = id
			page = 0
			_scroll = 0
			Sfx.play("click")
			refresh())

		UITheme.accent_btn(b, UITheme.GOLD, true)
		b.icon = Art.tex(["icons/ui/dock_world", "icons/ui/dock_paragon", "icons/ui/dock_bestiary"][i])
		b.expand_icon = true
		b.add_theme_constant_override("icon_max_width", 20)
		add_child(b)
		_boards.append(b)
	var filters: Array = [""] + Array(Profile.CLASS_ORDER)
	for i in filters.size():
		var f: = Button.new()
		f.toggle_mode = true

		var step: float = minf(88.0, (SIZE.x - 228.0) / float(filters.size()))
		f.size = Vector2(step - 4.0, 24)
		f.position = Vector2(SIZE.x - (filters.size() - i) * step + 4.0, 38)
		f.focus_mode = Control.FOCUS_NONE
		f.add_theme_font_size_override("font_size", 12 if step >= 86.0 else 11)
		var c: String = filters[i]
		f.pressed.connect( func() -> void :
			cls = c
			page = 0
			_scroll = 0
			Sfx.play("click")
			refresh())
		UITheme.accent_btn(f, UiFx.CLASS_COL.get(c, UITheme.GOLD) if c != "" else UITheme.GOLD, true, 4)
		f.add_theme_font_override("font", UITheme.font_bold)
		add_child(f)
		_filters.append([f, c])
	for i in 2:
		var sb: = Button.new()
		sb.toggle_mode = true
		sb.size = Vector2(108, 24)
		sb.position = Vector2(i * 112.0, 38)
		sb.focus_mode = Control.FOCUS_NONE
		sb.add_theme_font_size_override("font_size", 12)
		var sc: String = ["world", "mine"][i]
		sb.pressed.connect( func() -> void :
			scope = sc
			_scroll = 0
			Sfx.play("click")
			refresh())
		UITheme.accent_btn(sb, Color("7fb6ff") if sc == "world" else Color("9fd08a"), true, 4)
		sb.add_theme_font_override("font", UITheme.font_bold)
		add_child(sb)
		_scopes.append([sb, sc])

	var prev: = _pager_btn("‹", Vector2(500, 0), Vector2(32, 30))
	prev.pressed.connect( func() -> void : _goto(page - 1))
	var lbl: = Label.new()
	lbl.position = Vector2(534, 0)
	lbl.size = Vector2(104, 30)
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lbl.add_theme_font_size_override("font_size", 13)
	lbl.add_theme_color_override("font_color", UITheme.TEXT)
	add_child(lbl)
	var nxt: = _pager_btn("›", Vector2(640, 0), Vector2(32, 30))
	nxt.pressed.connect( func() -> void : _goto(page + 1))
	var me: = _pager_btn("", Vector2(676, 0), Vector2(104, 30))
	me.add_theme_font_size_override("font_size", 12)
	me.pressed.connect( func() -> void :
		_find = true
		_scroll = 0
		Sfx.play("click")
		refresh())
	_pager = [prev, lbl, nxt, me]
	refresh()


func _pager_btn(t: String, pos: Vector2, sz: Vector2) -> Button:
	var b: = Button.new()
	b.text = t
	b.position = pos
	b.size = sz
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_size_override("font_size", 18)
	UITheme.accent_btn(b, Color("9aa6c0"))
	add_child(b)
	return b


func _goto(p: int) -> void :
	var to: int = clampi(p, 0, maxi(0, pages - 1))
	if to == page:
		return
	page = to
	_scroll = 0
	Sfx.play("click")
	refresh()



func set_fetch(fn: Callable) -> void :
	if fn.is_valid() and not fetch.is_valid():
		scope = "world"
	fetch = fn
	refresh()


func set_data(all_chars: Array, _settings: Dictionary, slot: int) -> void :
	chars = all_chars
	cur_slot = slot
	refresh()


func refresh() -> void :
	if not is_inside_tree():
		return
	if not fetch.is_valid():
		scope = "mine"
	for s: Array in _scopes:
		s[0].visible = fetch.is_valid()
		s[0].text = L.t("rank_scope_" + str(s[1]))
		s[0].set_pressed_no_signal(str(s[1]) == scope)
	if scope == "world":
		_world()
	else:
		rows = Profile.ranking(chars, board, cls)
		state = ""
	_scroll = clampi(_scroll, 0, maxi(0, rows.size() - vis_rows()))
	if not _pager.is_empty():
		var on: bool = scope == "world" and state == ""
		_pager[0].visible = on and pages > 1
		_pager[1].visible = on and pages > 1
		_pager[2].visible = on and pages > 1
		_pager[0].disabled = page <= 0
		_pager[2].disabled = page >= pages - 1
		_pager[1].text = L.t("rank_page", [page + 1, pages])
		_pager[3].visible = on and not mine.is_empty()
		_pager[3].text = L.t("rank_find_me")
	for i in Profile.BOARDS.size():
		_boards[i].text = L.t("rank_board_" + Profile.BOARDS[i])
		_boards[i].tooltip_text = ""
		_boards[i].set_pressed_no_signal(Profile.BOARDS[i] == board)
	for f: Array in _filters:
		f[0].text = L.t("rank_all") if str(f[1]) == "" else L.t("cls_" + str(f[1]))
		f[0].set_pressed_no_signal(str(f[1]) == cls)
	queue_redraw()



func _world() -> void :
	if _find:

		_find = false

		var me0: Dictionary = me_entry()
		if not me0.is_empty():
			var pg0: int = (int(me0["rank"]) - 1) / RANK_PAGE
			_scroll = maxi(0, int(me0["rank"]) - 1 - pg0 * RANK_PAGE - 1)
			page = pg0
		var fk: = board + "|" + cls + "|find"
		if me0.is_empty() and not _asked.has(fk):
			_asked[fk] = true
			_ask(weakref(self), fetch, fk, board, cls, -1)
	var key: = board + "|" + cls + "|" + str(page)
	var have: Dictionary = _cache.get(key, {})
	var t: int = Time.get_ticks_msec()
	var data: Dictionary = have.get("data", {})
	var age: int = t - int(have.get("at", -1000000))
	if not _asked.has(key) and (have.is_empty() or age > (FRESH_MS if not data.is_empty() else RETRY_MS)):
		_asked[key] = true
		_ask(weakref(self), fetch, key, board, cls, page)

		have = _cache.get(key, {})
		data = have.get("data", {})
	if data.is_empty():
		rows = []
		mine = []
		total = 0
		state = "fail" if not have.is_empty() and not _asked.has(key) else "load"
		return
	rows = data["rows"]
	mine = data.get("mine", [])
	min_lvl = int(data.get("min_lvl", 15))
	total = int(data.get("total", rows.size()))
	pages = maxi(1, int(data.get("pages", 1)))
	state = ""



static func _ask(view: WeakRef, fn: Callable, key: String, b: String, c: String, pg: int = 0) -> void :
	var got: Variant = await fn.call(b, c, pg)
	var v: Variant = view.get_ref()
	if v != null:
		v._got(key, got if typeof(got) == TYPE_DICTIONARY else {})


func _got(key: String, data: Dictionary) -> void :
	_asked.erase(key)
	if key.ends_with("|find"):

		if data.is_empty():
			return
		var base: String = key.trim_suffix("|find")
		var pg: int = int(data.get("page", 0))
		_cache[base + "|" + str(pg)] = {"at": Time.get_ticks_msec(), "data": data}
		if base == board + "|" + cls:
			page = pg

			mine = data.get("mine", [])
			var best: int = int(me_entry().get("rank", 0))
			_scroll = maxi(0, best - 1 - pg * RANK_PAGE - 1) if best > 0 else 0
			refresh.call_deferred()
		return
	if data.is_empty() and not _cache.get(key, {}).get("data", {}).is_empty():
		_cache[key]["at"] = Time.get_ticks_msec() - FRESH_MS + RETRY_MS
	else:
		_cache[key] = {"at": Time.get_ticks_msec(), "data": data}
	if key == board + "|" + cls:
		refresh.call_deferred()




func update_text() -> String:
	if scope != "world" or state != "":
		return ""
	var have: Dictionary = _cache.get(board + "|" + cls, {})
	var data: Dictionary = have.get("data", {})
	if not data.has("next_s"):
		return ""
	var gone_s: int = (Time.get_ticks_msec() - int(have.get("at", 0))) / 1000
	var age_m: int = (int(data.get("age_s", 0)) + gone_s) / 60
	var next_m: int = ceili(maxi(0, int(data["next_s"]) - gone_s) / 60.0)
	if next_m <= 0:
		return L.t("rank_updating")
	return L.t("rank_updated", [age_m, next_m])



func foot_text() -> String:
	if scope != "world" or state != "":
		return ""
	var need: String = L.t("rank_min", [min_lvl])
	if rows.is_empty():
		return L.t("rank_empty") + "   ·   " + need
	if mine.is_empty():
		return L.t("rank_unranked") + "   ·   " + need
	return L.t("rank_of", [total]) + "   ·   " + need


func _gui_input(ev: InputEvent) -> void :
	if ev is InputEventMouseButton and ev.pressed and ev.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		var to: int = clampi(_scroll + (-3 if ev.button_index == MOUSE_BUTTON_WHEEL_UP else 3), 0, maxi(0, rows.size() - vis_rows()))
		if to != _scroll:
			_scroll = to
			queue_redraw()
		accept_event()



func vis_rows() -> int:
	return MAX_ROWS - 1 if pinned() else MAX_ROWS




func me_entry() -> Dictionary:
	for e: Dictionary in mine:
		if int(e.get("slot", -1)) == cur_slot:
			return e
	return mine[0] if not mine.is_empty() else {}


func pinned() -> bool:
	return scope == "world" and state == "" and not mine.is_empty()



func cell_text(e: Dictionary, col: String) -> String:
	match col:
		"rank":
			return "#%d" % int(e["rank"])
		"hero":
			return str(e["name"])
		"cls":
			return L.t("cls_" + str(e["cls"]))
		"level":
			return ProfileView.level_text(int(e["lvl"]), int(e["plvl"]))
		"stage":
			return ProfileView.stage_text(e["far"])
		"kills":
			return L.short(int(e["kills"]))
		"time":
			return L.duration(int(e["ticks"]) / Defs.TICKS_PER_SEC)
	return ""


func _ensure_fx() -> void :
	if not _fx_layers.is_empty():
		return
	var sh: Shader = load("res://game/rank_fx.gdshader")
	for k in MAX_ROWS:
		var lay: = ColorRect.new()
		lay.mouse_filter = Control.MOUSE_FILTER_IGNORE
		lay.show_behind_parent = true
		lay.visible = false
		var m: = ShaderMaterial.new()
		m.shader = sh
		lay.material = m
		add_child(lay)
		_fx_layers.append(lay)
	_fx_top = Control.new()
	_fx_top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fx_top.size = SIZE
	_fx_top.draw.connect( func() -> void :
		var now: float = Time.get_ticks_msec() / 1000.0
		for j: Array in _fx_jobs:
			RankFx.particles(_fx_top, j[0], float(j[1]), str(j[2]), j[3], now))
	add_child(_fx_top)


func _notification(what: int) -> void :

	if what == NOTIFICATION_VISIBILITY_CHANGED and is_visible_in_tree() and (page != 0 or _scroll != 0):
		page = 0
		_scroll = 0
		refresh()


func _process(_delta: float) -> void :
	if _animated and is_visible_in_tree():
		queue_redraw()


func _draw() -> void :
	_animated = false
	_ensure_fx()
	_fx_jobs.clear()
	var fx_used: Array = []
	fx_used.resize(MAX_ROWS)
	fx_used.fill(false)


	var live: String = BOARD_COL[board]
	for c: Array in COLS:
		var x: float = float(c[1])
		var w: float = float(c[2])
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x + (8.0 if int(c[3]) == 0 else 0.0), TABLE_Y + 14.0), L.t("rank_col_" + str(c[0])).to_upper(), int(c[3]) as HorizontalAlignment, 
			w - (8.0 if int(c[3]) == 2 else 0.0), 11, UITheme.GOLD if str(c[0]) == live else UITheme.TEXT_DIM)
	draw_line(Vector2(0, TABLE_Y + 21.0), Vector2(SIZE.x, TABLE_Y + 21.0), Color(UITheme.BORDER_HI, 0.5), 1.0)
	var y0: = TABLE_Y + 26.0
	var world: bool = scope == "world"
	for i in vis_rows():
		var r: = Rect2(0, y0 + i * (ROW_H + 4.0), SIZE.x, ROW_H)
		var at: int = i + _scroll
		if at >= rows.size():
			draw_style_box(UITheme.box(Color(UITheme.BG_SLOT, 0.5), Color(UITheme.BORDER, 0.35), 1, 4), r)
			if not world:
				UITheme.draw_fit(self, UITheme.font_bold, Vector2(0, r.position.y + 28.0), "#%d" % (at + 1), HORIZONTAL_ALIGNMENT_CENTER, 52, 14, Color(UITheme.TEXT_DIM, 0.35))
				UITheme.draw_fit(self, UITheme.font_body, Vector2(68, r.position.y + 27.0), L.t("rank_free"), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(UITheme.TEXT_DIM, 0.4))
			continue
		_draw_row(i, r, rows[at], world, live, fx_used)
	if pinned():


		var dy: float = y0 + (MAX_ROWS - 1) * (ROW_H + 4.0) + 8.0
		var lab: String = L.t("rank_find_me").to_upper()
		var lw: float = UITheme.font_title.get_string_size(lab, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		var cx: float = SIZE.x * 0.5
		var gap: float = lw * 0.5 + 22.0
		for side: int in [-1, 1]:
			var steps: = 24
			for k in steps:
				var t0: float = float(k) / steps
				var t1: float = float(k + 1) / steps
				var xa: float = cx + side * (gap + t0 * (cx - gap - 6.0))
				var xb: float = cx + side * (gap + t1 * (cx - gap - 6.0))
				draw_line(Vector2(xa, dy), Vector2(xb, dy), Color(UITheme.GOLD, 0.85 * (1.0 - t0 * 0.9)), 1.0)
			var dx: float = cx + side * (gap - 9.0)
			UITheme.poly(self, PackedVector2Array([Vector2(dx, dy - 3.5), Vector2(dx + 3.5, dy), Vector2(dx, dy + 3.5), Vector2(dx - 3.5, dy)]), Color(UITheme.GOLD, 0.9))
		UITheme.draw_fit(self, UITheme.font_title, Vector2(0, dy + 4.0), lab, HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 11, UITheme.GOLD)
		var pr: = Rect2(0, dy + 12.0, SIZE.x, ROW_H - 2.0)
		draw_style_box(UITheme.box(Color(0, 0, 0, 0), Color(UITheme.GOLD, 0.35), 1, 6), pr.grow(3.0))
		_draw_row(MAX_ROWS - 1, pr, me_entry(), world, live, fx_used)
	for k in MAX_ROWS:
		_fx_layers[k].visible = bool(fx_used[k])
	_fx_top.queue_redraw()
	var mid: = Vector2(0, y0 + 3.0 * (ROW_H + 4.0) - 2.0)
	if state != "":
		UITheme.draw_fit(self, UITheme.font_body, mid + Vector2(0, 5.0), L.t("rank_loading" if state == "load" else "rank_offline"), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 14, UITheme.TEXT_DIM)

	var vr: int = vis_rows()
	if rows.size() > vr:
		var track_h: float = vr * (ROW_H + 4.0) - 4.0
		var bar_h: float = maxf(24.0, track_h * vr / rows.size())
		var bar_y: float = y0 + (track_h - bar_h) * _scroll / float(rows.size() - vr)
		draw_rect(Rect2(SIZE.x - 3.0, y0, 3.0, track_h), Color(0, 0, 0, 0.35))
		draw_rect(Rect2(SIZE.x - 3.0, bar_y, 3.0, bar_h), Color(UITheme.GOLD, 0.7))

	var foot: String = foot_text()
	var upd: String = update_text()
	if foot != "":
		UITheme.draw_fit(self, UITheme.font_body, Vector2(0, SIZE.y - (1.0 if pinned() else 8.0)), foot, HORIZONTAL_ALIGNMENT_LEFT if upd != "" else HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 13, 
			UITheme.GOLD if not mine.is_empty() else UITheme.TEXT_DIM)
	if upd != "":

		UITheme.draw_fit(self, UITheme.font_body, Vector2(0, SIZE.y - 8.0), upd, HORIZONTAL_ALIGNMENT_RIGHT, SIZE.x, 12, UITheme.TEXT_DIM)



func _draw_row(i: int, r: Rect2, e: Dictionary, world: bool, live: String, fx_used: Array) -> void :
	var own: bool = int(e["slot"]) >= 0
	var here: bool = own and int(e["slot"]) == cur_slot
	var lit: bool = own if world else here

	var fx: String = RankFx.style_of(e)
	var fx_col: Color = RankFx.color_of(e, fx)
	var now: float = Time.get_ticks_msec() / 1000.0
	var sh: int = RankFx.shader_style(fx)
	if fx != "":
		_animated = true
	if sh > 0:
		var lay: ColorRect = _fx_layers[i]
		lay.position = r.position
		lay.size = r.size
		var mat: ShaderMaterial = lay.material
		mat.set_shader_parameter("style", sh)
		mat.set_shader_parameter("et", SkinExtras.prism_clock())
		mat.set_shader_parameter("col", Vector3(fx_col.r, fx_col.g, fx_col.b))
		mat.set_shader_parameter("px", r.size)
		mat.set_shader_parameter("seed", float(int(e["rank"])))
		fx_used[i] = true
	else:
		draw_style_box(UITheme.box(Color(UITheme.GOLD, 0.08) if lit else UITheme.BG_SLOT, UITheme.BORDER_HI if lit else UITheme.BORDER, 1, 4), r)
	var cy: = r.position.y + ROW_H * 0.5

	var place: int = int(e["rank"])
	if place <= 3:


		_animated = true
		var mc: = Vector2(26, cy)
		var ms: = 38.0
		var tnow: float = Time.get_ticks_msec() / 1000.0
		if place == 1:
			RankFx._blob(self, mc, 19.0, Color(1.0, 0.8, 0.3, 0.16 + 0.08 * sin(tnow * 2.2)))
		var mrect: = Rect2(mc - Vector2(ms * 0.5, ms * 0.44), Vector2(ms, ms))
		var cyc: float = fposmod(tnow + float(place) * 0.9, 3.6)
		var shine: Texture2D = MEDAL_SHINE[place - 1]
		if cyc < 0.7:
			var fr: int = clampi(int(cyc / 0.7 * 16.0), 0, 15)
			draw_texture_rect_region(shine, mrect, Rect2(fr * 96, 0, 96, 96))
		else:
			draw_texture_rect(MEDAL_TEX[place - 1], mrect, false)
	else:
		if fx != "":

			var rw: float = clampf(UITheme.font_bold.get_string_size("#%d" % place, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x + 10.0, 30.0, 52.0)
			draw_style_box(UITheme.box(Color(0.05, 0.035, 0.03, 0.82), Color(fx_col, 0.55), 1, 5), Rect2(26.0 - rw * 0.5, cy - 10.0, rw, 20.0))
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(0, cy + 5.0), "#%d" % place, HORIZONTAL_ALIGNMENT_CENTER, 52, 14, UITheme.TEXT)
		else:
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(0, cy + 5.0), "#%d" % place, HORIZONTAL_ALIGNMENT_CENTER, 52, 14, UITheme.TEXT_DIM)

	var pic: = Rect2(64, r.position.y + 5.0, 34, 34)
	draw_rect(pic, Color("1a1e2c"))
	if Art.draw_avatar(self, Profile.avatar_key(str(e["cls"]), str(e.get("skin", ""))), pic.grow(-1)):
		_animated = true
	draw_rect(pic, UITheme.BORDER_HI, false, 1.0)

	var sub: String = L.t("rank_you") if own and world else ""
	var npos: = Vector2(108, cy - 2.0 if sub != "" else cy + 5.0)
	if RankFx.name(self, npos, str(e["name"]), fx, fx_col, now):
		_fx_jobs.append([npos, UITheme.font_bold.get_string_size(str(e["name"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x, fx, fx_col])
	else:
		UITheme.draw_fit(self, UITheme.font_bold, npos, str(e["name"]), HORIZONTAL_ALIGNMENT_LEFT, 180, 15, UITheme.GOLD if lit else UITheme.TEXT)
	if sub != "":
		UITheme.draw_fit(self, UITheme.font_body, Vector2(108, cy + 14.0), sub, HORIZONTAL_ALIGNMENT_LEFT, 180, 11, UITheme.GOLD.lerp(UITheme.TEXT_DIM, 0.4) if world else UITheme.TEXT_DIM)
	for c: Array in COLS.slice(2):
		var id: String = c[0]
		var col: Color = UITheme.GOLD if id == live else UITheme.TEXT
		if id == "stage" and int(e["far"][1]) > 0:
			col = UITheme.diff_col(int(e["far"][0])) if id == live else UITheme.diff_col(int(e["far"][0])).lerp(UITheme.TEXT, 0.45)
		UITheme.draw_fit(self, UITheme.font_bold if id == live else UITheme.font_body, Vector2(float(c[1]) + (8.0 if int(c[3]) == 0 else 0.0), cy + 5.0), cell_text(e, id), 
			int(c[3]) as HorizontalAlignment, float(c[2]) - (8.0 if int(c[3]) == 2 else 0.0), 14, col)
