class_name ProfileView
extends Control







signal skin_requested(id: String)
signal rank_requested

const SIZE: = Vector2(860, 474)
const LEFT_W: = 250.0
const RIGHT_X: = 264.0
const TABS: Array[String] = ["overview", "skins"]
const TOP: = 40.0
const SKIN_H: = 372.0
const SKIN_ACCENT: = {"evil": Color("e0404e"), "astral": Color("8fc8ff")}
const STATS: Array = [["ticks", "time"], ["kills", "num"], ["bosses", "num"], ["deaths", "num"], ["runs", "num"], ["items", "num"], 
	["leg", "num"], ["myth", "num"], ["div", "num"], ["gold", "short"], ["gems", "num"], ["cor", "num"]]
const STAT_COL: = {"leg": 3, "myth": 4, "div": 5}

var chars: Array = []
var cur_slot: = -1
var tab: = "overview"
var _me: = {}
var _tabs: Array = []
var _animated: = false
var _rank: Button
var _hover: = ""
var _sig: = ""


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	mouse_exited.connect( func() -> void :
		if _hover != "":
			_hover = ""
			queue_redraw())


func _ready() -> void :
	_rank = Button.new()
	_rank.position = Vector2(20, SIZE.y - 46)
	_rank.size = Vector2(LEFT_W - 40, 34)
	_rank.focus_mode = Control.FOCUS_NONE
	_rank.add_theme_font_override("font", UITheme.font_title)
	_rank.add_theme_font_size_override("font_size", 14)
	_rank.icon = Art.tex("icons/ui/hud_rank")
	_rank.expand_icon = true
	_rank.add_theme_constant_override("icon_max_width", 22)
	_rank.pressed.connect( func() -> void : rank_requested.emit())
	add_child(_rank)
	for i in TABS.size():
		var b: = Button.new()
		b.toggle_mode = true
		b.position = Vector2(RIGHT_X + i * 124.0, 0)
		b.size = Vector2(120, 28)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_size_override("font_size", 13)
		var id: String = TABS[i]
		b.pressed.connect( func() -> void :
			tab = id
			Sfx.play("click")
			refresh())
		add_child(b)
		_tabs.append(b)
	refresh()



func set_data(all_chars: Array, _settings: Dictionary, slot: int) -> void :
	chars = all_chars
	cur_slot = slot
	refresh()


func refresh() -> void :
	if not is_inside_tree():
		return
	_me = Profile.totals([chars[cur_slot]]) if hero() != null else Profile.totals([])
	_rank.text = L.t("prof_rank_btn")
	_rank.tooltip_text = ""
	for i in TABS.size():
		_tabs[i].text = L.t("prof_tab_" + TABS[i])
		_tabs[i].set_pressed_no_signal(TABS[i] == tab)
	queue_redraw()



func hero_cls() -> String:
	var me: Variant = hero()
	return str(me["hero"]["cls"]) if me != null else ""


func hero_skin() -> String:
	var me: Variant = hero()
	return Profile.skin_of(me) if me != null else ""



func skin_owned(skin: String) -> bool:
	var me: Variant = hero()
	var owned: Dictionary = me.get("skins", {}) if me != null and typeof(me.get("skins")) == TYPE_DICTIONARY else {}
	return Profile.skin_owned(owned, hero_cls(), skin)



func pick_skin(id: String) -> bool:
	if hero() == null or not Profile.skin_exists(hero_cls(), id):
		return false
	if not skin_owned(id):
		Sfx.play("error")
		return false
	if (id if id != "default" else "") != hero_skin():
		skin_requested.emit(id)
	return true






func hero() -> Variant:
	if cur_slot >= 0 and cur_slot < chars.size() and typeof(chars[cur_slot]) == TYPE_DICTIONARY:
		return chars[cur_slot]
	return null




func progress_rows() -> Array:
	var out: Array = []
	var me: Variant = hero()
	var total: int = Defs.ZONE_COUNT * Defs.DEPTHS_PER_ZONE
	for d in Defs.DIFFICULTIES.size():
		var open: bool = me != null and Profile.diff_open(me, d)
		var far: Array = Profile.furthest_on(me, d) if me != null else [0, 0, 0]
		var value: String = L.t("prof_stage_n", [int(far[0]), int(far[1])]) if int(far[0]) > 0 else ("–" if open else L.t("av_locked"))
		out.append({"name": L.t("diff_" + str(Defs.DIFFICULTIES[d]["id"])), "sub": L.t("prof_cleared", [int(far[2]), total]), "value": value, 
			"frac": float(far[2]) / float(total), "col": UITheme.DIFF[d], "open": open})
	var pets: int = me.get("minions", {}).size() if me != null else 0
	out.append({"name": L.t("tab_minion"), "sub": L.t("prof_pets_sub"), "value": "%d / %d" % [pets, MinionData.ORDER.size()], 
		"frac": float(pets) / float(MinionData.ORDER.size()), "col": UiFx.accent("minion"), "open": true})
	return out


static func stage_text(far: Array) -> String:
	if int(far[1]) <= 0:
		return "–"
	if int(far[0]) >= Profile.ENDLESS_D:
		return L.t("endless_stage", [int(far[1])])
	var name: String = L.t("diff_" + str(Defs.DIFFICULTIES[int(far[0])]["id"]))
	return "%s  %d-%d" % [name, int(far[1]), int(far[2])]


static func level_text(lvl: int, plvl: int) -> String:
	return L.t("prof_level_p", [lvl, plvl]) if plvl > 0 else L.t("prof_level", [lvl])


func stat_value(key: String, kind: String) -> String:
	var v: int = int(_me.get(key, 0))
	match kind:
		"time":
			return L.duration(v / Defs.TICKS_PER_SEC)
		"short":
			return L.short(v)
	return L.num(v)





func skin_rect(i: int) -> Rect2:
	var w: = SIZE.x - RIGHT_X
	var n: int = maxi(2, Profile.SKINS.get(hero_cls(), []).size())
	var cw: float = floorf((w - (n - 1) * 10.0) / n)
	return Rect2(RIGHT_X + i * (cw + 10.0), TOP + 26.0, cw, SKIN_H)


func skin_at(p: Vector2) -> String:
	if tab != "skins":
		return ""
	var list: Array = Profile.SKINS.get(hero_cls(), [])
	for i in list.size():
		if skin_rect(i).has_point(p):
			return str(list[i]["id"])
	return ""


func _big_rect() -> Rect2:
	return Rect2((LEFT_W - 140.0) * 0.5, 18, 140, 140)


func _gui_input(ev: InputEvent) -> void :
	if ev is InputEventMouseMotion:
		var h: = skin_at(ev.position)
		if h == "" and _big_rect().has_point(ev.position):
			h = "#big"
		if h != _hover:
			_hover = h
			mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if h != "" else Control.CURSOR_ARROW
			queue_redraw()
	elif ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
		if _big_rect().has_point(ev.position):

			tab = "skins"
			Sfx.play("click")
			refresh()
			accept_event()
			return
		var id: = skin_at(ev.position)
		if id != "":
			pick_skin(id)
			accept_event()


func _get_tooltip(at: Vector2) -> String:
	var id: = skin_at(at)
	if id != "":
		return "%s\n%s" % [L.x(Profile.skin_name(hero_cls(), id)), L.t("skin_tip_wear") if skin_owned(id) else L.t("skin_tip_shop")]
	if _big_rect().has_point(at):
		return L.t("prof_avatar_tip")
	return ""




func _head(pos: Vector2, w: float, text: String) -> void :
	var tw: float = UITheme.font_title.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
	UITheme.draw_fit(self, UITheme.font_title, pos + Vector2(0, 14), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.GOLD)
	draw_line(pos + Vector2(tw + 8.0, 9), pos + Vector2(w, 9), Color(UITheme.BORDER_HI, 0.5), 1.0)
	draw_rect(Rect2(pos.x + w - 3.0, pos.y + 7.5, 3, 3), Color(UITheme.BORDER_HI, 0.8))



func _avatar(key: String, r: Rect2, border: Color, bw: float, locked: bool = false) -> void :
	draw_rect(r, Color("1a1e2c"))
	draw_rect(Rect2(r.position, Vector2(r.size.x, r.size.y * 0.55)), Color(0.75, 0.6, 0.42, 0.1))
	draw_rect(Rect2(r.position.x, r.end.y - r.size.y * 0.2, r.size.x, r.size.y * 0.2), Color(0, 0, 0, 0.25))
	if locked:

		draw_rect(r.grow(-2), Color(0, 0, 0, 0.45))
		var qf: = UITheme.font_title
		var qs: int = int(r.size.y * 0.62)
		var qw: float = qf.get_string_size("?", HORIZONTAL_ALIGNMENT_LEFT, -1, qs).x
		UITheme.draw_fit(self, qf, Vector2(r.position.x + (r.size.x - qw) * 0.5, r.position.y + r.size.y * 0.5 + qs * 0.36), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, qs, Color(UITheme.TEXT_DIM, 0.55))
	elif Art.draw_avatar(self, key, r.grow(-2)):
		_animated = true
	draw_rect(r, border, false, bw)


func _lock(c: Vector2, col: Color) -> void :
	draw_arc(c + Vector2(0, -3), 4.5, PI, TAU, 12, col, 2.0, true)
	draw_rect(Rect2(c.x - 6.5, c.y - 3.0, 13, 10), col)
	draw_rect(Rect2(c.x - 1.0, c.y, 2, 4), Color(0, 0, 0, 0.7))


func _row(y: float, label: String, value: String, col: Color = UITheme.TEXT) -> void :
	UITheme.draw_fit(self, UITheme.font_body, Vector2(20, y), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.TEXT_DIM)
	UITheme.draw_fit(self, UITheme.font_bold, Vector2(20, y), value, HORIZONTAL_ALIGNMENT_RIGHT, LEFT_W - 40, 13, col)


func _process(_delta: float) -> void :

	if _animated and is_visible_in_tree():
		queue_redraw()


func _draw() -> void :
	_animated = false

	draw_style_box(UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 4), Rect2(0, 0, LEFT_W, SIZE.y))
	draw_rect(Rect2(1, 1, LEFT_W - 2, 96), Color(UITheme.GOLD, 0.05))
	var big: = _big_rect()
	draw_rect(big.grow(5), Color("06070a"))
	draw_rect(big.grow(5), UITheme.BORDER_HI, false, 1.0)
	var cls: String = hero_cls()
	_avatar(Profile.avatar_key(cls if cls != "" else "knight", hero_skin()), big, UITheme.GOLD if _hover == "#big" else UITheme.BORDER_HI, 2.0)
	for corner: Vector2 in [big.position + Vector2(-5, -5), Vector2(big.end.x + 5, big.position.y - 5), big.end + Vector2(5, 5), Vector2(big.position.x - 5, big.end.y + 5)]:
		UITheme.poly(self, PackedVector2Array([corner + Vector2(0, -5), corner + Vector2(5, 0), corner + Vector2(0, 5), corner + Vector2(-5, 0)]), UITheme.GOLD)

	var me: Variant = hero()
	var hname: String = str(me["hero"].get("name", "")) if me != null else ""
	UITheme.draw_fit(self, UITheme.font_title, Vector2(0, 196), hname if hname != "" else ("–" if me == null else L.t("cls_" + cls)), HORIZONTAL_ALIGNMENT_CENTER, LEFT_W, 20, UITheme.GOLD)
	var far: Array = _me.get("far", [0, 0, 0])
	var title: String = L.t("prof_title_%d" % int(far[0])) if int(far[1]) > 0 else L.t("prof_title_new")
	UITheme.draw_fit(self, UITheme.font_body, Vector2(0, 222), title, HORIZONTAL_ALIGNMENT_CENTER, LEFT_W, 13, UITheme.diff_col(int(far[0])) if int(far[1]) > 0 else UITheme.TEXT_DIM)
	draw_line(Vector2(20, 236), Vector2(LEFT_W - 20, 236), Color(UITheme.BORDER_HI, 0.4), 1.0)

	_row(260, L.t("prof_hero"), "%s  ·  %s" % [str(me["hero"].get("name", "")), L.t("cls_" + str(me["hero"]["cls"]))] if me != null else "–", UITheme.GOLD)
	_row(282, L.t("prof_far"), stage_text(far), UITheme.diff_col(int(far[0])) if int(far[1]) > 0 else UITheme.TEXT_DIM)
	_row(304, L.t("prof_lvl"), level_text(int(_me.get("lvl", 0)), int(_me.get("plvl", 0))))
	_row(326, L.t("stat_ticks"), L.duration(int(_me.get("ticks", 0)) / Defs.TICKS_PER_SEC))
	var owned: = 0
	for e: Dictionary in Profile.SKINS.get(cls, []):
		if skin_owned(str(e["id"])):
			owned += 1
	_row(348, L.t("prof_skins"), "%d / %d" % [owned, Profile.SKINS.get(cls, []).size()] if cls != "" else "–")
	match tab:
		"skins":
			_draw_skins()
		_:
			_draw_overview()


func _draw_overview() -> void :
	var w: = SIZE.x - RIGHT_X
	_head(Vector2(RIGHT_X, TOP), w, L.t("prof_h_stats"))
	var tw: = floorf((w - 3 * 8.0) / 4.0)
	for i in STATS.size():
		var key: String = STATS[i][0]
		var r: = Rect2(RIGHT_X + (i % 4) * (tw + 8.0), TOP + 26.0 + (i / 4) * 54.0, tw, 48)
		var col: Color = UITheme.RARITY[int(STAT_COL[key])] if STAT_COL.has(key) else UITheme.GOLD
		draw_style_box(UITheme.box(UITheme.BG_RAISED, UITheme.BORDER, 1, 4), r)
		draw_rect(Rect2(r.position.x + 1, r.position.y + 1, 3, r.size.y - 2), Color(col, 0.85))
		UITheme.draw_fit(self, UITheme.font_body, r.position + Vector2(13, 16), L.t("stat_" + key).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 18, 11, UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_title, r.position + Vector2(13, 39), stat_value(key, str(STATS[i][1])), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 18, 18, col)

	var y0: = TOP + 26.0 + 3 * 54.0 + 8.0
	_head(Vector2(RIGHT_X, y0), w, L.t("prof_h_progress"))
	var rows: Array = progress_rows()
	for i in rows.size():
		var row: Dictionary = rows[i]
		var r: = Rect2(RIGHT_X, y0 + 26.0 + i * 50.0, w, 44)
		var col: Color = row["col"]
		var open: bool = row["open"]
		draw_style_box(UITheme.box(Color(col, 0.06) if open else UITheme.BG_SLOT, Color(UITheme.BORDER.lerp(col, 0.5), 1.0) if open else UITheme.BORDER, 1, 4), r)
		draw_rect(Rect2(r.position.x + 1, r.position.y + 1, 3, r.size.y - 2), Color(col, 0.85 if open else 0.3))
		UITheme.draw_fit(self, UITheme.font_title, r.position + Vector2(14, 19), L.x(str(row["name"])), HORIZONTAL_ALIGNMENT_LEFT, 220, 14, col if open else UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_body, r.position + Vector2(14, 36), str(row["sub"]), HORIZONTAL_ALIGNMENT_LEFT, 300, 12, UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_bold, r.position + Vector2(w - 172, 19), str(row["value"]), HORIZONTAL_ALIGNMENT_RIGHT, 160, 14, UITheme.TEXT if open else UITheme.TEXT_DIM)

		var bar: = Rect2(r.position.x + w - 232.0, r.position.y + 27.0, 220, 8)
		draw_rect(bar, Color(0, 0, 0, 0.5))
		var frac: float = clampf(float(row["frac"]), 0.0, 1.0)
		if frac > 0.0:
			draw_rect(Rect2(bar.position + Vector2(1, 1), Vector2(maxf(1.0, (bar.size.x - 2) * frac), bar.size.y - 2)), Color(col, 0.9))
		draw_rect(bar, Color(UITheme.BORDER, 0.8), false, 1.0)




func _draw_skins() -> void :
	var w: = SIZE.x - RIGHT_X
	var cls: String = hero_cls()
	_head(Vector2(RIGHT_X, TOP), w, L.t("prof_h_skins_cls", [L.t("cls_" + cls).to_upper()]) if cls != "" else L.t("prof_h_skins"))
	if cls == "":
		return
	var list: Array = Profile.SKINS[cls]
	var cur: String = hero_skin()
	for i in list.size():
		var sk: String = str(list[i]["id"])
		var r: = skin_rect(i)
		var on: bool = (sk if sk != "default" else "") == cur
		var owned: bool = skin_owned(sk)
		var accent: Color = SKIN_ACCENT.get(sk, UITheme.GOLD)
		draw_style_box(UITheme.box(Color(accent, 0.07) if on else UITheme.BG_SLOT, accent if on else (Color.WHITE if _hover == sk else UITheme.BORDER), 2 if on else 1, 4), r)

		var stage: = Rect2(r.position + Vector2(10, 10), Vector2(r.size.x - 20, 236))
		draw_rect(stage, Color("11141c"))
		draw_rect(Rect2(stage.position, Vector2(stage.size.x, stage.size.y * 0.6)), Color(accent, 0.06))
		draw_rect(Rect2(stage.position.x, stage.end.y - 26, stage.size.x, 26), Color(0, 0, 0, 0.35))
		var key: String = Profile.sprite_key(cls, sk)
		if Art.has_tex(key + "/portrait"):
			var tex: Texture2D = Art.tex(key + "/portrait")
			var sc: float = minf((stage.size.y - 14.0) / tex.get_height(), (stage.size.x - 10.0) / tex.get_width())
			var ts: = Vector2(tex.get_width(), tex.get_height()) * sc
			draw_texture_rect(tex, Rect2(Vector2(stage.position.x + (stage.size.x - ts.x) * 0.5, stage.end.y - 6.0 - ts.y), ts), false, 
				Color.WHITE if owned else Color(0.35, 0.33, 0.36, 0.9))
		draw_rect(stage, Color(UITheme.BORDER_HI, 0.6), false, 1.0)
		if not owned:
			_lock(stage.get_center(), Color(UITheme.GOLD, 0.8))

		_avatar(Profile.avatar_key(cls, sk), Rect2(stage.position + Vector2(6, 6), Vector2(44, 44)), UITheme.BORDER_HI, 1.0, not owned)
		UITheme.draw_fit(self, UITheme.font_title, r.position + Vector2(0, 274), L.x(str(list[i]["name"])), HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 16, accent if owned else UITheme.TEXT)
		var state: String = L.t("skin_on") if on else (L.t("skin_wear") if owned else (L.t("skin_shop") if bool(list[i]["shop"]) else L.t("av_locked")))
		var scol: Color = UITheme.GREEN if on else (UITheme.TEXT if owned else UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_bold, r.position + Vector2(0, 297), state, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 13, scol)
		draw_multiline_string(UITheme.font_body, r.position + Vector2(10, 320), L.t("skin_d_" + sk), HORIZONTAL_ALIGNMENT_CENTER, r.size.x - 20, 12, 3, UITheme.TEXT_DIM)
	draw_multiline_string(UITheme.font_body, Vector2(RIGHT_X, TOP + 26.0 + SKIN_H + 22.0), L.t("skin_note"), HORIZONTAL_ALIGNMENT_LEFT, w, 12, 2, UITheme.TEXT_DIM)
