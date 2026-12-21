class_name LogView
extends Control












const SIZE: = Vector2(720, 456)
const LINE_H: = 18.0
const LIST_Y: = 40.0
const DEATH_W: = 236.0
const ROW_H: = 42.0
const FILTERS: Array[String] = ["all", "out", "in"]
const OUT_KINDS: Array[String] = ["out", "proc", "dot", "thorn", "kill"]
const IN_KINDS: Array[String] = ["in", "hdot", "miss", "died", "eheal"]
const C_OUT: = Color("efe6d6")
const C_CRIT: = Color("ffc23d")
const C_IN: = Color("ff7b6b")
const C_HEAL: = Color("7fd66a")
const C_INFO: = Color("9a8c78")

var clog: CombatLog
var tab: = "combat"
var filter: = "all"
var sel: = 0
var _scroll: = 0
var _seen: = -1
var _tabs: Array = []
var _filters: Array = []
var _clear: Button
var _shown: Array = []
var scope: = "stage"
var _scopes: Array = []
var _mreset: Button
var _mscroll: = 0
var _mrows: Array = []
const SCOPES: Array[String] = ["stage", "all"]
const M_ROW_H: = 27.0
const M_TOP: = LIST_Y + 34.0


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	clip_contents = true


func _ready() -> void :
	for i in 3:
		var b: = Button.new()
		b.toggle_mode = true
		b.position = Vector2(i * 124.0, 0)
		b.size = Vector2(120, 30)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_override("font", UITheme.font_title)
		b.add_theme_font_size_override("font_size", 13)
		var id: String = ["combat", "deaths", "damage"][i]
		b.pressed.connect( func() -> void :
			tab = id
			Sfx.play("click")
			refresh(true))
		add_child(b)
		_tabs.append([b, id])
	for i in FILTERS.size():
		var f: = Button.new()
		f.toggle_mode = true
		f.size = Vector2(74, 24)
		f.position = Vector2(SIZE.x - 84.0 - (FILTERS.size() - i) * 78.0, 3)
		f.focus_mode = Control.FOCUS_NONE
		f.add_theme_font_size_override("font_size", 12)
		var fid: String = FILTERS[i]
		f.pressed.connect( func() -> void :
			filter = fid
			_scroll = 0
			Sfx.play("click")
			refresh(true))
		add_child(f)
		_filters.append([f, fid])
	_clear = Button.new()
	_clear.size = Vector2(74, 24)
	_clear.position = Vector2(SIZE.x - 78.0, 3)
	_clear.focus_mode = Control.FOCUS_NONE
	_clear.add_theme_font_size_override("font_size", 12)
	_clear.pressed.connect( func() -> void :
		if clog != null:
			clog.clear()
		_scroll = 0
		Sfx.play("click")
		refresh(true))
	add_child(_clear)
	for i in SCOPES.size():
		var sb: = Button.new()
		sb.toggle_mode = true
		sb.size = Vector2(96, 24)
		sb.position = Vector2(SIZE.x - 84.0 - (SCOPES.size() - i) * 100.0, 3)
		sb.focus_mode = Control.FOCUS_NONE
		sb.add_theme_font_size_override("font_size", 12)
		var sid: String = SCOPES[i]
		sb.pressed.connect( func() -> void :
			scope = sid
			_mscroll = 0
			Sfx.play("click")
			refresh(true))
		add_child(sb)
		_scopes.append([sb, sid])
	_mreset = Button.new()
	_mreset.size = Vector2(74, 24)
	_mreset.position = Vector2(SIZE.x - 78.0, 3)
	_mreset.focus_mode = Control.FOCUS_NONE
	_mreset.add_theme_font_size_override("font_size", 12)
	_mreset.pressed.connect( func() -> void :
		if clog != null:
			clog.meter_reset("all")
			clog.meter_reset("stage")
		_mscroll = 0
		Sfx.play("click")
		refresh(true))
	add_child(_mreset)
	refresh(true)


func set_log(l: CombatLog) -> void :
	clog = l
	sel = 0
	_scroll = 0
	refresh(true)



func show_death() -> void :
	tab = "deaths"
	sel = 0
	refresh(true)



func refresh(force: bool = false) -> void :
	if not is_inside_tree():
		return
	var ver: int = (clog.version * 7919 + clog.meter_v) if clog != null else 0
	if not force and ver == _seen:
		return
	_seen = ver
	var n_deaths: int = clog.deaths.size() if clog != null else 0
	sel = clampi(sel, 0, maxi(0, n_deaths - 1))
	for t: Array in _tabs:
		match str(t[1]):
			"combat":
				t[0].text = L.t("log_tab_combat")
			"deaths":
				t[0].text = L.t("log_tab_deaths", [n_deaths])
			_:
				t[0].text = L.t("log_tab_damage")
		t[0].set_pressed_no_signal(str(t[1]) == tab)
	for f: Array in _filters:
		f[0].visible = tab == "combat"
		f[0].text = L.t("log_filter_" + str(f[1]))
		f[0].set_pressed_no_signal(str(f[1]) == filter)
	_clear.visible = tab == "combat"
	_clear.text = L.t("log_clear")
	for sb: Array in _scopes:
		sb[0].visible = tab == "damage"
		sb[0].text = L.t("meter_" + str(sb[1]))
		sb[0].set_pressed_no_signal(str(sb[1]) == scope)
	_mreset.visible = tab == "damage"
	_mreset.text = L.t("meter_reset")
	_mreset.tooltip_text = ""
	_mrows = clog.meter_rows(scope) if clog != null else []
	_mscroll = clampi(_mscroll, 0, maxi(0, _mrows.size() - _meter_fit()))
	_shown = shown_lines()
	_scroll = clampi(_scroll, 0, maxi(0, _shown.size() - rows_fit()))
	queue_redraw()


func rows_fit() -> int:
	return int((SIZE.y - LIST_Y - 6.0) / LINE_H)



func shown_lines() -> Array:
	if clog == null:
		return []
	if filter == "all":
		return clog.lines
	var keep: Array[String] = OUT_KINDS if filter == "out" else IN_KINDS
	return clog.lines.filter( func(l: Dictionary) -> bool: return str(l["k"]) in keep)


static func type_name(t: String) -> String:
	return L.t("dt_" + t) if L.has("dt_" + t) else t.capitalize()


static func type_color(t: String) -> Color:
	return World.TYPE_COLORS.get(t, Color.WHITE)


static func who(by: String) -> String:
	if Defs.MOBS.has(by):
		return L.mob(by)
	if DeskData.ESTATUS.has(by):
		return L.estatus(by)
	return L.t("log_unknown") if by == "" else by



static func taken_parts(d: int, t: String, x: int, xt: String) -> Array:
	if x > 0 and xt != "" and d - x <= 0:
		return [[L.num(x) + " " + type_name(xt), type_color(xt)]]
	if x > 0 and xt != "":
		return [[L.num(d - x) + " " + type_name(t), type_color(t)], [" + ", C_INFO], [L.num(x) + " " + type_name(xt), type_color(xt)]]
	return [[L.num(d) + " " + type_name(t), type_color(t)]]




static func total_text(d: Dictionary) -> String:
	var pct: int = int(d["total"]) * 100 / maxi(1, int(d["hp"]))
	if d.get("last", []).size() <= 1 and int(d.get("span", 0)) < 100:
		return L.t("log_total_one", [L.num(int(d["total"])), pct, L.num(int(d["hp"]))])
	return L.t("log_total", [L.dec(maxi(1, int(d["span"]) / 100)), L.num(int(d["total"])), pct, L.num(int(d["hp"]))])



static func ago_text(ms: int) -> String:
	return "0 s" if ms < 100 else "-%s s" % L.dec(ms / 100)


static func line_parts(l: Dictionary) -> Array:
	match str(l["k"]):
		"out":
			var name: String = L.ab(str(l["id"])) if str(l["id"]) != "" and Defs.ABILITIES.has(str(l["id"])) else L.t("log_effect")
			var crit: bool = int(l["crit"]) > 0
			var to: String = who(str(l["to"])) if int(l["n"]) == 1 else L.t("log_n_enemies", [int(l["n"])])
			var out: Array = [[name, C_CRIT if crit else C_OUT], [" " + L.t("log_crits" if crit and int(l["n"]) == 1 else "log_hits") + " " + to + " " + L.t("log_for") + " ", C_INFO], 
				[L.num(int(l["d"])), C_CRIT if crit else C_OUT]]
			if str(l.get("t", "")) != "":
				out.append([" " + type_name(str(l["t"])), type_color(str(l["t"]))])
			if crit and int(l["n"]) > 1:
				out.append(["  " + L.t("log_n_crits", [int(l["crit"])]), C_CRIT])
			return out
		"proc":
			var src: String = str(l["src"]) if str(l["src"]) != "" else L.t("log_effect")
			return [[src, C_OUT], [" " + L.t("log_hits") + " " + who(str(l["to"])) + " " + L.t("log_for") + " ", C_INFO], [L.num(int(l["d"])) + " " + type_name(str(l["t"])), type_color(str(l["t"]))]]
		"dot":
			return [[L.status_name(str(l["s"])), World.STATUS_COLORS.get(str(l["s"]), C_OUT)], [" " + L.t("log_ticks") + " " + who(str(l["to"])) + " " + L.t("log_for") + " ", C_INFO], 
				[L.num(int(l["d"])) + ("!" if l.get("crit", false) else ""), C_CRIT if l.get("crit", false) else C_OUT]]
		"thorn":
			return [[L.t("log_thorns"), C_OUT], [" " + L.t("log_hits") + " " + who(str(l["to"])) + " " + L.t("log_for") + " ", C_INFO], [L.num(int(l["d"])), C_OUT]]
		"in":
			var by: String = who(str(l["by"]))
			var ab: String = str(l["ab"])
			if ab != "" and DeskData.EABIL.has(ab) and not DeskData.EABIL[ab].get("basic", false):
				by += " – " + L.eab(ab)
			var parts: Array = [[by, C_IN], [" " + L.t("log_crits_you" if l["crit"] else "log_hits_you") + " ", C_INFO]]
			parts.append_array(taken_parts(int(l["d"]), str(l["t"]), int(l["x"]), str(l["xt"])))
			return parts
		"hdot":
			return [[L.estatus(str(l["s"])), C_IN], [" " + L.t("log_ticks_you") + " ", C_INFO], [L.num(int(l["d"])), C_IN]]
		"miss":
			return [[L.t({"block": "log_blocked", "absorb": "log_absorbed"}.get(str(l["how"]), "log_dodged"), [who(str(l["by"]))]), C_INFO]]
		"heal":
			return [[L.t("log_potion", [L.num(int(l["d"]))]), C_HEAL]]
		"eheal":
			return [[L.t("log_eheal", [who(str(l["by"])), L.num(int(l["d"]))]), C_INFO]]
		"kill":
			return [[L.t("log_kill", [who(str(l["to"]))]), UITheme.GOLD if int(l["lead"]) > 0 else C_INFO]]
		"died":
			return [[L.t("log_died", [who(str(l["by"]))]), UITheme.BAD]]
		"info":
			match str(l["id"]):
				"wave":
					return [[L.t("log_wave", [int(l["a"]), int(l["b"])]), C_INFO]]
				"clear":
					return [[L.t("log_clear_stage", [int(l["a"]), int(l["b"])]), UITheme.GOLD]]
				"lvl":
					return [[L.t("log_lvl", [int(l["a"])]), UITheme.GOLD]]
				"plvl":
					return [[L.t("log_plvl", [int(l["a"])]), UITheme.GOLD]]
				"revive":
					return [[L.t("log_revive"), C_HEAL]]
				"phoenix":
					return [[L.t("msg_phoenix"), C_HEAL]]
	return []


static func line_text(l: Dictionary) -> String:
	var s: = ""
	for p: Array in line_parts(l):
		s += str(p[0])
	return s


func _gui_input(ev: InputEvent) -> void :
	if ev is InputEventMouseButton and ev.pressed:
		if ev.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			var up: bool = ev.button_index == MOUSE_BUTTON_WHEEL_UP
			if tab == "damage":
				var mto: int = clampi(_mscroll + (-1 if up else 1), 0, maxi(0, _mrows.size() - _meter_fit()))
				if mto != _mscroll:
					_mscroll = mto
					queue_redraw()
			elif tab == "combat":
				var to: int = clampi(_scroll + (3 if up else -3), 0, maxi(0, _shown.size() - rows_fit()))
				if to != _scroll:
					_scroll = to
					queue_redraw()
			elif clog != null:
				sel = clampi(sel + (-1 if up else 1), 0, maxi(0, clog.deaths.size() - 1))
				queue_redraw()
			accept_event()
		elif ev.button_index == MOUSE_BUTTON_LEFT and tab == "deaths" and clog != null and ev.position.x < DEATH_W and ev.position.y >= LIST_Y:
			var row: int = int((ev.position.y - LIST_Y) / ROW_H) + _death_first()
			if row >= 0 and row < clog.deaths.size():
				sel = row
				Sfx.play("click")
				queue_redraw()
			accept_event()


func _death_rows() -> int:
	return int((SIZE.y - LIST_Y - 4.0) / ROW_H)


func _death_first() -> int:
	return clampi(sel - _death_rows() + 1, 0, maxi(0, (clog.deaths.size() if clog != null else 0) - _death_rows()))


func _parts(parts: Array, at: Vector2, font_size: int, max_w: float) -> float:
	var x: = at.x
	for p: Array in parts:
		var w: float = UITheme.font_body.get_string_size(str(p[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		if x + w > at.x + max_w:
			UITheme.draw_fit(self, UITheme.font_body, Vector2(x, at.y), str(p[0]), HORIZONTAL_ALIGNMENT_LEFT, maxf(8.0, at.x + max_w - x), font_size, p[1])
			return at.x + max_w
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x, at.y), str(p[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, p[1])
		x += w
	return x


func _draw() -> void :
	draw_line(Vector2(0, LIST_Y - 6.0), Vector2(SIZE.x, LIST_Y - 6.0), Color(UITheme.BORDER_HI, 0.5), 1.0)
	if tab == "combat":
		_draw_combat()
	elif tab == "damage":
		_draw_meter()
	else:
		_draw_deaths()


func _draw_combat() -> void :
	var fit: int = rows_fit()
	if _shown.is_empty():
		UITheme.draw_fit(self, UITheme.font_body, Vector2(0, SIZE.y * 0.5), L.t("log_empty"), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 14, UITheme.TEXT_DIM)
		return
	var last: int = _shown.size() - 1 - _scroll
	var first: int = maxi(0, last - fit + 1)
	var y: = LIST_Y + 12.0
	for i in range(first, last + 1):
		var l: Dictionary = _shown[i]
		var k: String = str(l["k"])
		if k == "died":
			draw_rect(Rect2(0, y - 13.0, SIZE.x - 8.0, LINE_H), Color(UITheme.BAD, 0.13))
		elif k == "info" and str(l["id"]) == "wave":
			draw_line(Vector2(66, y - 14.0), Vector2(SIZE.x - 10.0, y - 14.0), Color(UITheme.BORDER, 0.45), 1.0)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(2, y), str(l["c"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(UITheme.TEXT_DIM, 0.7))
		_parts(line_parts(l), Vector2(66, y), 13, SIZE.x - 80.0)
		y += LINE_H

	if _shown.size() > fit:
		var track: float = SIZE.y - LIST_Y - 6.0
		var bar: float = maxf(20.0, track * fit / _shown.size())
		var pos: float = (track - bar) * (1.0 - float(_scroll) / float(_shown.size() - fit))
		draw_rect(Rect2(SIZE.x - 3.0, LIST_Y, 3.0, track), Color(0, 0, 0, 0.35))
		draw_rect(Rect2(SIZE.x - 3.0, LIST_Y + pos, 3.0, bar), Color(UITheme.GOLD, 0.7))
	if _scroll > 0:
		var note: String = L.t("log_paused")
		var nw: float = UITheme.font_body.get_string_size(note, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 16.0
		var box: = Rect2(SIZE.x - nw - 12.0, SIZE.y - 26.0, nw, 20.0)
		draw_style_box(UITheme.box(Color(UITheme.BG_SLOT, 0.95), UITheme.BORDER_HI, 1, 3), box)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(box.position.x + 8.0, box.position.y + 14.0), note, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.GOLD)


func _draw_deaths() -> void :
	if clog == null or clog.deaths.is_empty():
		UITheme.draw_fit(self, UITheme.font_body, Vector2(0, SIZE.y * 0.5), L.t("log_no_deaths"), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 14, UITheme.TEXT_DIM)
		return

	var first: int = _death_first()
	for i in _death_rows():
		var at: int = first + i
		if at >= clog.deaths.size():
			break
		var d: Dictionary = clog.deaths[at]
		var r: = Rect2(0, LIST_Y + i * ROW_H, DEATH_W - 8.0, ROW_H - 4.0)
		var on: bool = at == sel
		draw_style_box(UITheme.box(Color(UITheme.BAD, 0.1) if on else UITheme.BG_SLOT, UITheme.BORDER_HI if on else UITheme.BORDER, 1, 4), r)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(8, r.position.y + 16.0), who(str(d["by"])), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 14.0, 13, UITheme.TEXT if on else Color(UITheme.TEXT, 0.85))
		UITheme.draw_fit(self, UITheme.font_body, Vector2(8, r.position.y + 31.0), "%d-%d  ·  %s  ·  %s" % [int(d["zone"]), int(d["depth"]), L.t("diff_" + str(Defs.DIFFICULTIES[clampi(int(d["diff"]), 0, 2)]["id"])), str(d.get("clock", ""))], 
			HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 14.0, 11, UITheme.DIFF[clampi(int(d["diff"]), 0, 2)].lerp(UITheme.TEXT_DIM, 0.5))
	draw_line(Vector2(DEATH_W, LIST_Y), Vector2(DEATH_W, SIZE.y - 4.0), Color(UITheme.BORDER, 0.6), 1.0)

	var rec: Dictionary = clog.deaths[sel]
	var x: = DEATH_W + 14.0
	var w: float = SIZE.x - x - 6.0
	var y: = LIST_Y + 16.0
	UITheme.draw_fit(self, UITheme.font_title, Vector2(x, y), L.t("log_slain_by", [who(str(rec["by"]))]), HORIZONTAL_ALIGNMENT_LEFT, w, 17, UITheme.BAD)
	y += 18.0
	var where: String = "%s %d-%d  ·  %s  ·  %s  ·  %s" % [L.zone(int(rec["zone"])), int(rec["zone"]), int(rec["depth"]), L.t("diff_" + str(Defs.DIFFICULTIES[clampi(int(rec["diff"]), 0, 2)]["id"])), 
		L.t("log_level", [int(rec["lvl"])]), str(rec.get("clock", ""))]
	if rec.get("cor", false):
		where += "  ·  " + L.t("log_corrupted")
	UITheme.draw_fit(self, UITheme.font_body, Vector2(x, y), where, HORIZONTAL_ALIGNMENT_LEFT, w, 12, UITheme.TEXT_DIM)
	y += 24.0
	var last: Array = rec["last"]
	if last.is_empty():
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x, y), L.t("log_no_detail"), HORIZONTAL_ALIGNMENT_LEFT, w, 13, UITheme.TEXT_DIM)
		return

	var blow: Dictionary = last[-1]
	var bparts: Array = [[L.t("log_blow") + "  ", UITheme.TEXT_DIM], [_src_name(str(blow["by"]), str(blow["ab"]), bool(blow["dot"])) + "  ·  ", UITheme.TEXT]]
	bparts.append_array(taken_parts(int(blow["d"]), str(blow["t"]), int(blow["x"]), str(blow["xt"])))
	if blow["crit"]:
		bparts.append(["  " + L.t("log_critical"), C_CRIT])
	_parts(bparts, Vector2(x, y), 13, w)
	y += 19.0
	UITheme.draw_fit(self, UITheme.font_body, Vector2(x, y), total_text(rec), HORIZONTAL_ALIGNMENT_LEFT, w, 13, UITheme.TEXT)
	y += 10.0

	var bx: = x
	var total: int = maxi(1, int(rec["total"]))
	draw_rect(Rect2(x, y, w, 10.0), Color(0, 0, 0, 0.5))
	for t: Array in rec["types"]:
		var seg: float = w * float(int(t[1])) / float(total)
		draw_rect(Rect2(bx, y, maxf(1.0, seg - 1.0), 10.0), type_color(str(t[0])))
		bx += seg
	y += 25.0
	var lparts: Array = []
	for t: Array in rec["types"]:
		if not lparts.is_empty():
			lparts.append(["   ·   ", C_INFO])
		lparts.append(["%s %d%%" % [type_name(str(t[0])), int(t[1]) * 100 / total], type_color(str(t[0]))])
	_parts(lparts, Vector2(x, y), 12, w)
	y += 24.0

	UITheme.draw_fit(self, UITheme.font_body, Vector2(x, y), L.t("log_h_sources").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, w, 11, UITheme.GOLD)
	y += 17.0
	for s: Array in rec["srcs"].slice(0, 4):
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x, y), _src_name(str(s[0]), str(s[1]), bool(s[2])), HORIZONTAL_ALIGNMENT_LEFT, w - 150.0, 13, UITheme.TEXT)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x + w - 150.0, y), "× %d" % int(s[4]), HORIZONTAL_ALIGNMENT_RIGHT, 56.0, 12, UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(x + w - 90.0, y), L.num(int(s[3])), HORIZONTAL_ALIGNMENT_RIGHT, 86.0, 13, C_IN)
		y += 17.0
	y += 8.0

	UITheme.draw_fit(self, UITheme.font_body, Vector2(x, y), L.t("log_h_defense").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, w, 11, UITheme.GOLD)
	y += 17.0
	_parts([[L.t("log_def_armor", [int(rec["armor_bp"]) / 100]), type_color("physical")], ["   ·   ", C_INFO], [L.t("log_def_mres", [int(rec["mres_bp"]) / 100]), Color("b9a4ff")]], Vector2(x, y), 12, w)
	y += 17.0
	var inf: Array = rec["inf"]
	if int(inf[1]) > 0:
		_parts([[L.t("log_def_inf", [int(inf[1]), type_name(str(inf[0]))]), type_color(str(inf[0]))], ["  " + L.t("log_def_res", [type_name(str(inf[0])), int(rec.get("res", 0)) / 100]), C_INFO]], Vector2(x, y), 12, w)
		y += 17.0
	y += 8.0

	UITheme.draw_fit(self, UITheme.font_body, Vector2(x, y), L.t("log_h_last").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, w, 11, UITheme.GOLD)
	y += 16.0
	var room: int = int((SIZE.y - y - 2.0) / 16.0) + 1
	for h: Dictionary in last.slice(maxi(0, last.size() - room)):
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x, y), ago_text(int(h["s"])), HORIZONTAL_ALIGNMENT_LEFT, 46.0, 11, Color(UITheme.TEXT_DIM, 0.8))
		var hp: Array = [[_src_name(str(h["by"]), str(h["ab"]), bool(h["dot"])) + "  ", UITheme.TEXT]]
		hp.append_array(taken_parts(int(h["d"]), str(h["t"]), int(h["x"]), str(h["xt"])))
		if h["crit"]:
			hp.append(["  " + L.t("log_critical"), C_CRIT])
		_parts(hp, Vector2(x + 50.0, y), 12, w - 50.0)
		y += 16.0


static func _src_name(by: String, ab: String, dot: bool) -> String:
	var s: String = who(by)
	if not dot and ab != "" and DeskData.EABIL.has(ab) and not DeskData.EABIL[ab].get("basic", false):
		s += " – " + L.eab(ab)
	return s




func _meter_fit() -> int:
	return int((SIZE.y - M_TOP - 4.0) / M_ROW_H)



static func span_text(ms: int) -> String:
	var sec: int = ms / 1000
	if sec < 60:
		return "%d s" % sec
	return "%d:%02d" % [sec / 60, sec % 60]


func _draw_meter() -> void :
	if clog == null:
		return
	var m: Dictionary = clog.meter[scope]
	var total: int = int(m["total"])
	var ms: int = maxi(int(m["ms"]), 1000)

	var y: = LIST_Y + 14.0
	var head: Array = [[L.t("meter_total") + "  ", UITheme.TEXT_DIM], [L.num(total), UITheme.TEXT], ["     " + L.t("meter_dps") + "  ", UITheme.TEXT_DIM], 
		[L.num(Sim.mulq(total, 1000, ms)), UITheme.GOLD], ["     " + L.t("meter_time") + "  ", UITheme.TEXT_DIM], [span_text(int(m["ms"])), UITheme.TEXT]]
	_parts(head, Vector2(4, y), 14, SIZE.x - 8.0)

	var cy: = M_TOP - 6.0
	for c: Array in _meter_cols():
		UITheme.draw_fit(self, UITheme.font_body, Vector2(float(c[1]), cy), L.t(str(c[0])).to_upper(), HORIZONTAL_ALIGNMENT_RIGHT, float(c[2]), 10, Color(UITheme.GOLD, 0.8))
	if _mrows.is_empty():
		UITheme.draw_fit(self, UITheme.font_body, Vector2(0, SIZE.y * 0.58), L.t("meter_empty"), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 14, UITheme.TEXT_DIM)
		return
	var top: int = int(_mrows[0][1])
	var fit: int = _meter_fit()
	var w: float = SIZE.x - 10.0
	for i in fit:
		var at: int = _mscroll + i
		if at >= _mrows.size():
			break
		var r: Array = _mrows[at]
		var ry: float = M_TOP + i * M_ROW_H
		var box: = Rect2(0, ry, w, M_ROW_H - 3.0)
		var col: Color = type_color(str(r[4])) if str(r[4]) != "" else Color("c9b48a")
		draw_rect(box, Color(0, 0, 0, 0.32))
		var share: float = float(int(r[1])) / float(maxi(1, top))
		draw_rect(Rect2(box.position, Vector2(maxf(2.0, box.size.x * share), box.size.y)), Color(col.darkened(0.55), 0.6))
		draw_rect(Rect2(box.position, Vector2(maxf(2.0, box.size.x * share), 2.0)), Color(col, 0.85))

		UITheme.draw_fit(self, UITheme.font_bold, Vector2(4, ry + 17.0), str(at + 1), HORIZONTAL_ALIGNMENT_RIGHT, 16.0, 12, Color(UITheme.TEXT_DIM, 0.9))
		var nx: = 26.0
		var icon: String = CombatLog.meter_icon(str(r[0]))
		if icon != "" and Art.has_tex(icon):
			draw_texture_rect(Art.tex(icon), Rect2(nx, ry + 2.0, 20.0, 20.0), false)
			draw_rect(Rect2(nx, ry + 2.0, 20.0, 20.0), Color(0, 0, 0, 0.6), false, 1.0)
		else:
			draw_rect(Rect2(nx + 6.0, ry + 8.0, 8.0, 8.0), col)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(nx + 28.0, ry + 17.0), CombatLog.meter_name(str(r[0])), HORIZONTAL_ALIGNMENT_LEFT, 250.0, 13, UITheme.TEXT)

		var cols: Array = _meter_cols()
		var vals: Array = [L.num(int(r[2])), ("%d%%" % (int(r[3]) * 100 / int(r[5])) if int(r[5]) > 0 else "-"), L.num(Sim.mulq(int(r[1]), 1000, ms)), L.num(int(r[1])), 
			"%s%%" % L.dec(Sim.mulq(int(r[1]), 1000, maxi(1, total)))]
		for k in cols.size():
			var c: Array = cols[k]
			var strong: bool = k >= 3
			UITheme.draw_fit(self, UITheme.font_bold if strong else UITheme.font_body, Vector2(float(c[1]), ry + 17.0), str(vals[k]), HORIZONTAL_ALIGNMENT_RIGHT, float(c[2]), 
				13 if strong else 12, UITheme.TEXT if k == 3 else (UITheme.GOLD if k == 4 else UITheme.TEXT_DIM))
	if _mrows.size() > fit:
		var track: float = SIZE.y - M_TOP - 4.0
		var bar: float = maxf(20.0, track * fit / _mrows.size())
		var pos: float = (track - bar) * float(_mscroll) / float(_mrows.size() - fit)
		draw_rect(Rect2(SIZE.x - 3.0, M_TOP, 3.0, track), Color(0, 0, 0, 0.35))
		draw_rect(Rect2(SIZE.x - 3.0, M_TOP + pos, 3.0, bar), Color(UITheme.GOLD, 0.7))



func _meter_cols() -> Array:
	return [["meter_col_hits", 330.0, 60.0], ["meter_col_crit", 396.0, 50.0], ["meter_col_dps", 452.0, 74.0], ["meter_col_dmg", 532.0, 96.0], ["meter_col_share", 634.0, 66.0]]
