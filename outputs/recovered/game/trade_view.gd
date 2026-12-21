class_name TradeView
extends Control











signal act(kind: String, args: Dictionary)
signal query_changed
signal price_wanted(hk: String, cur: String)

const SIZE: = Vector2(900, 518)
const TABS: Array[String] = ["market", "mine", "box"]
const COLS: = 9
const ROWS: = 6
const TILE: = Vector2(97, 46)
const GAP: = Vector2(2.4, 4.0)
const GRID_Y: = 162.0
const KINDS: Array[String] = ["", "weapon", "helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring", "pet", "rune", "currency"]
const SORTS: Array[String] = ["new", "cheap", "dear", "end", "il_hi", "il_lo"]
const TYPES: Array[String] = ["", "fix", "auc"]


const CATS: Array = [["", "icons/ui/hud_trade"], ["weapon", "held/sword_3"], ["armor", "icons/g/sk_platearmor"], 
	["jewelry", "icons/g/sk_diamondring"], ["sigil", "icons/ui/sigil_mythic"], ["pet", "icons/ui/hud_minion"], ["pouch", "icons/ui/currency_bag"], 
	["rune", "icons/bless/aegis"], ["mat", "icons/ui/mat_shard"], ["support", "icons/k/S_Buff01"]]

const SUBS: = {"armor": ["", "helm", "shoulders", "chest", "gloves", "belt", "pants", "boots"], "jewelry": ["", "necklace", "ring"], 
	"weapon": ["", "w:sword", "w:greatsword", "w:mace", "w:spear", "w:bow", "w:dagger", "w:staff", "w:wand", "w:knuckle"]}
const CHIP_Y: = 80.0
const FILT_Y: = 120.0
const GEAR_CATS: Array[String] = ["", "weapon", "armor", "jewelry"]
const ACCENT: = Color("e9b85a")
const STAR_COL: = Color("a9c4ff")
const RANGES: = [["24h", 86400], ["7d", 7 * 86400], ["30d", 30 * 86400]]

var sim: Sim
var tab: = "market"
var view: Dictionary = {"rows": [], "total": 0, "page": 0, "pages": 1, "mine": [], "bids": [], "box": {"gold": 0, "stars": 0, "items": [], "log": []}, "ok": true}
var query: = {"q": "", "slot": "", "rar": -1, "cur": "gold", "type": "", "sort": "new", "page": 0, "s1": "", "t1": -1, "s2": "", "t2": -1, "up": 0, 
	"s3": "", "t3": -1, "s4": "", "t4": -1, "il0": 0, "il1": 0, "wt": "", "p0": 0, "p1": 0, "sn": 0, "fl": "", "soc": 0}
var _stat_keys: Array = []

var _f_stat: Array = ["", "", "", ""]
var _f_tier: Array = [-1, -1, -1, -1]
var _f_up: = 0

var _m_il: Array = [0, 0]
var _m_p: Array = [0, 0]
var _m_sn: = 0
var _m_fl: Array = []
var _m_soc: = 0
var _more: Control
var _more_btn: Button
var _m_il_ed: Array = []
var _m_p_ed: Array = []
var _m_sn_b: Array = []
var _m_fl_b: Array = []
var _m_soc_b: Array = []
var _m_gear_nodes: Array = []
var _m_timer: Timer
const MORE_FL: Array[String] = ["sh", "t0", "sig", "aby"]
const MORE_W: = 900.0
var _vbtn: Array = []
var _tbtn: Array = []
var _up_minus: Button
var _up_plus: Button
var _up_lbl: Button
var _reset: Button
var _picker: StatPicker
var _search_timer: Timer
const TIER_ORDER: Array[int] = [-1, 0, 1, 2, 3, 4, 5]
const TIER_COLS: Array = ["ff4a4a", "ffb347", "c58cff", "6fb7ff", "7fd06a", "c9c2b4"]
var price: Dictionary = {}
var msg: = ""
var msg_bad: = false
var busy: = false
var tip_builder: Callable
var wire_hover: Callable

var _tabs: Array = []
var _list_btn: Button
var _steam: Button
var steam_locked: = false
var _search: LineEdit
var _type: OptionButton
var _kind: OptionButton
var _rar: OptionButton
var _sort: OptionButton
var _pager: Array = []
var _chips: Array = []
var _sub: OptionButton
var _clear: Button
var cat: = ""
var _toast_t: = 0.0
var _tiles: Array = []
var _box_slots: Array = []
var _collect: Button
var detail: Detail
var lister: Lister


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	mouse_filter = Control.MOUSE_FILTER_PASS


func _ready() -> void :
	for i in TABS.size():
		var b: = Button.new()
		b.toggle_mode = true
		b.focus_mode = Control.FOCUS_NONE
		b.position = Vector2(i * 142.0, 0)
		b.size = Vector2(136, 30)
		b.add_theme_font_override("font", UITheme.font_title)
		b.add_theme_font_size_override("font_size", 14)
		var id: String = TABS[i]
		b.pressed.connect( func() -> void :
			tab = id
			msg = ""
			Sfx.play("click")
			refresh())
		var bi: int = i
		b.draw.connect( func() -> void :

			if TABS[bi] == "box" and box_count() > 0:
				UITheme.draw_alert(b, Vector2(b.size.x - 6.0, 2.0), str(mini(box_count(), 99))))
		add_child(b)
		_tabs.append(b)
	_steam = Button.new()
	_steam.focus_mode = Control.FOCUS_NONE
	_steam.position = Vector2(TABS.size() * 142.0 + 14.0, 0)
	_steam.size = Vector2(124, 30)
	_steam.icon = Art.tex("icons/ui/hud_auction")
	_steam.expand_icon = false
	_steam.add_theme_constant_override("icon_max_width", 20)
	_steam.add_theme_font_override("font", UITheme.font_title)
	_steam.add_theme_font_size_override("font_size", 14)
	_steam.pressed.connect( func() -> void :
		if not steam_locked:
			Sfx.play("click")
		act.emit("steam", {}))
	_steam.draw.connect( func() -> void :
		var mails: int = sim.mail_unclaimed() if sim != null else 0
		if mails > 0 and not steam_locked:
			UITheme.draw_alert(_steam, Vector2(_steam.size.x - 6.0, 2.0), str(mini(mails, 99)))
		if not steam_locked:
			return

		var c: = Vector2(_steam.size.x - 16.0, _steam.size.y * 0.5 + 2.0)
		_steam.draw_arc(c + Vector2(0, -4), 4.0, PI, TAU, 12, Color.BLACK, 4.0, true)
		_steam.draw_arc(c + Vector2(0, -4), 4.0, PI, TAU, 12, UITheme.GOLD, 2.0, true)
		_steam.draw_rect(Rect2(c.x - 6, c.y - 4, 12, 9), Color.BLACK)
		_steam.draw_rect(Rect2(c.x - 5, c.y - 3, 10, 7), UITheme.GOLD)
		_steam.draw_rect(Rect2(c.x - 1, c.y - 1, 2, 3), Color.BLACK))
	add_child(_steam)
	_list_btn = Button.new()
	_list_btn.focus_mode = Control.FOCUS_NONE
	_list_btn.position = Vector2(SIZE.x - 150, 0)
	_list_btn.size = Vector2(150, 30)
	_list_btn.add_theme_font_override("font", UITheme.font_title)
	_list_btn.add_theme_font_size_override("font_size", 14)
	_list_btn.pressed.connect( func() -> void :
		Sfx.play("open")
		open_lister())
	add_child(_list_btn)

	_search = LineEdit.new()
	_search.position = Vector2(0, 42)
	_search.add_theme_stylebox_override("normal", _search_box(false))
	_search.add_theme_stylebox_override("focus", _search_box(true))
	_search.size = Vector2(206, 30)
	_search.clear_button_enabled = true
	_search.text_submitted.connect( func(_t: String) -> void : _changed())

	_search_timer = Timer.new()
	_search_timer.one_shot = true
	_search_timer.wait_time = 0.25
	_search_timer.timeout.connect( func() -> void :
		if query.get("q", "") != _search.text.strip_edges():
			_changed())
	add_child(_search_timer)
	_search.text_changed.connect( func(_t: String) -> void : _search_timer.start())
	add_child(_search)

	_search.size = Vector2(290, 30)
	_search.add_theme_constant_override("minimum_character_width", 0)
	_search.draw.connect( func() -> void :

		var c: = Vector2(15, 15)
		_search.draw_arc(c, 5.0, 0.0, TAU, 18, Color(UITheme.TEXT_DIM, 0.9), 1.6, true)
		_search.draw_line(c + Vector2(3.6, 3.6), c + Vector2(7.5, 7.5), Color(UITheme.TEXT_DIM, 0.9), 2.0, true))
	_type = _option(Vector2(214, 42), 128)
	_type.visible = false
	_kind = _option(Vector2(326, 42), 10)
	_kind.visible = false
	_rar = _option(Vector2(298, 42), 160)
	_sub = _option(Vector2(466, 42), 140)
	_sort = _option(Vector2(SIZE.x - 188, 42), 188)
	for ob0: OptionButton in [_rar, _sub, _sort]:
		UITheme.accent_btn(ob0, ACCENT)
	_reset = Button.new()
	_reset.focus_mode = Control.FOCUS_NONE
	_reset.position = Vector2(614, 42)
	_reset.size = Vector2(SIZE.x - 188 - 8 - 614, 30)
	_reset.add_theme_font_override("font", UITheme.font_bold)
	_reset.add_theme_font_size_override("font_size", 12)
	UITheme.accent_btn(_reset, Color("e0675a"))
	_reset.pressed.connect(_reset_filters)
	add_child(_reset)

	var rollable: = {"str": true, "dex": true, "int": true}
	for pool: Dictionary in Defs.ITEM_POOLS.values():
		for grp: String in ["primary", "secondary"]:
			for k0: String in pool.get(grp, []):
				if k0 == "edmg":
					for dt: String in Defs.DMG_TYPES:
						rollable["dmg_%s_bp" % dt] = true
				elif k0 != "main":
					rollable[k0] = true
	for key: String in L.ITEM_LINE_ORDER:
		if rollable.has(key):
			_stat_keys.append(key)
	for n in 2:
		var vb: = _fbtn(Vector2(n * 292.0, FILT_Y), Vector2(190, 30), ACCENT)
		var nn: = n
		vb.pressed.connect( func() -> void : _open_picker(nn))
		_vbtn.append(vb)
		var tb: = _fbtn(Vector2(n * 292.0 + 194.0, FILT_Y), Vector2(88, 30), ACCENT)
		tb.gui_input.connect( func(ev: InputEvent) -> void :
			if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_RIGHT:
				_step_tier(nn, -1)
				tb.accept_event())
		tb.pressed.connect( func() -> void : _step_tier(nn, 1))
		_tbtn.append(tb)

	_more_btn = _fbtn(Vector2(584, FILT_Y), Vector2(SIZE.x - 210 - 8 - 584, 30), Color("6fb7ff"))
	_more_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		_picker.visible = false
		_more.visible = not _more.visible
		_fill_more())
	_up_minus = _fbtn(Vector2(SIZE.x - 210, FILT_Y), Vector2(30, 30), ACCENT)
	_up_minus.text = "−"
	_up_minus.pressed.connect( func() -> void : _step_up(-1))
	_up_lbl = _fbtn(Vector2(SIZE.x - 176, FILT_Y), Vector2(142, 30), ACCENT)
	_up_lbl.pressed.connect( func() -> void : _step_up(1))
	_up_lbl.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			if ev.button_index == MOUSE_BUTTON_WHEEL_UP:
				_step_up(1)
			elif ev.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_step_up(-1)
			elif ev.button_index == MOUSE_BUTTON_RIGHT:
				_f_up = 0
				_changed())
	_up_plus = _fbtn(Vector2(SIZE.x - 30, FILT_Y), Vector2(30, 30), ACCENT)
	_up_plus.text = "+"
	_up_plus.pressed.connect( func() -> void : _step_up(1))
	for ob: OptionButton in [_type, _kind, _rar, _sort, _sub]:
		ob.item_selected.connect( func(_i: int) -> void : _changed())
	var cw: float = (SIZE.x - (CATS.size() - 1) * 4.0) / CATS.size()
	for i in CATS.size():
		var ch: = Chip.new(self, str(CATS[i][0]), str(CATS[i][1]))
		ch.position = Vector2(i * (cw + 4.0), CHIP_Y)
		ch.size = Vector2(cw, 32)
		ch.chosen.connect( func(id: String) -> void :
			if cat != id:
				cat = id
				Sfx.play("click")
				_fill_sub()
				_changed())
		add_child(ch)
		_chips.append(ch)
	_clear = Button.new()
	_clear.focus_mode = Control.FOCUS_NONE
	_clear.size = Vector2(150, 30)
	_clear.position = Vector2((SIZE.x - 150) * 0.5, GRID_Y + 150)
	_clear.pressed.connect(_reset_filters)
	UITheme.accent_btn(_clear, Color("e0675a"))
	add_child(_clear)

	for i in COLS * ROWS:
		var t: = Tile.new(self)
		t.picked.connect(_tile_picked)
		add_child(t)
		_tiles.append(t)
	var pager_txt: Array[String] = ["«", "‹", "›", "»"]
	for k in 4:
		var pb: = Button.new()
		pb.focus_mode = Control.FOCUS_NONE
		pb.text = pager_txt[k]
		pb.size = Vector2(36, 26)
		pb.position = Vector2(SIZE.x * 0.5 + [-150.0, -108.0, 72.0, 114.0][k], SIZE.y - 30)
		var step: int = [-100000, -1, 1, 100000][k]
		pb.pressed.connect( func() -> void : _page(step))
		add_child(pb)
		_pager.append(pb)

	for i in 20:
		var s3: = MenuPanel.ItemSlot.new(44)
		s3.ctx = "th"
		s3.position = Vector2(16 + (i % 10) * 48.0, 46 + 120.0 + (i / 10) * 48.0)
		if wire_hover.is_valid():
			wire_hover.call(s3)
		add_child(s3)
		_box_slots.append(s3)
	_collect = Button.new()
	_collect.focus_mode = Control.FOCUS_NONE
	_collect.position = Vector2(16, 46 + 236)
	_collect.size = Vector2(476, 40)
	_collect.add_theme_font_override("font", UITheme.font_title)
	_collect.add_theme_font_size_override("font_size", 16)
	_collect.pressed.connect( func() -> void : act.emit("collect", {}))
	add_child(_collect)

	_picker = StatPicker.new(self)
	_picker.position = Vector2(0, FILT_Y + 36)
	_picker.size = Vector2(SIZE.x, SIZE.y - FILT_Y - 36)
	_picker.visible = false
	_picker.picked.connect( func(k: String) -> void :
		_f_stat[_picker.slot] = k
		if k == "":
			_f_tier[_picker.slot] = -1
		_picker.visible = false
		if _picker.slot >= 2:
			_more.visible = true
		Sfx.play("click")
		_changed())
	_picker.visibility_changed.connect( func() -> void :
		if not _picker.visible and _picker.slot >= 2 and _more != null and not _more.visible and tab == "market":
			_more.visible = true)
	add_child(_picker)
	_build_more()
	detail = Detail.new(self)
	add_child(detail)
	lister = Lister.new(self)
	add_child(lister)
	retranslate()
	refresh()


func _option(pos: Vector2, w: float, parent: Control = null) -> OptionButton:
	var ob: = OptionButton.new()
	ob.focus_mode = Control.FOCUS_NONE
	ob.position = pos
	ob.size = Vector2(w, 30)
	ob.fit_to_longest_item = false
	ob.add_theme_font_size_override("font_size", 13)
	(parent if parent != null else self).add_child(ob)
	return ob


static func kind_name(k: String) -> String:
	if k == "":
		return L.t("th_kind_all")
	if k.begins_with("w:"):
		return L.t("w_" + k.substr(2))
	return L.t("slot_" + k) if L.has("slot_" + k) else L.t("th_kind_" + k)


static func fill_kinds(ob: OptionButton) -> void :
	ob.clear()
	for k: String in KINDS:
		ob.add_item(kind_name(k))


static func fill_rarities(ob: OptionButton) -> void :
	ob.clear()
	ob.add_item(L.t("th_rar_all"))
	for r in Defs.RARITY_KEYS.size():
		ob.add_item(L.t("rar_" + Defs.RARITY_KEYS[r]))


func retranslate() -> void :
	if _kind == null:
		return
	_list_btn.text = "+  " + L.t("th_list_item")
	_search.placeholder_text = L.t("th_search")
	_type.clear()
	for t: String in ["th_type_all", "th_type_fix", "th_type_auc"]:
		_type.add_item(L.t(t))
	fill_kinds(_kind)
	fill_rarities(_rar)
	_sort.clear()
	for so: String in SORTS:
		_sort.add_item(L.t("th_sort_" + so))
	_collect.text = L.t("th_collect_btn")
	_clear.text = L.t("th_clear")
	_reset.text = L.t("th_clear")
	_fill_filters()
	_fill_sub()
	for ch: Chip in _chips:
		ch.label = L.t("th_cat_" + (ch.id if ch.id != "" else "all"))
	detail.retranslate()
	lister.retranslate()


func _changed() -> void :
	query["q"] = _search.text.strip_edges()
	query["type"] = TYPES[maxi(0, _type.selected)] if TradeHouse.auctions_on else "fix"
	var subs: Array = SUBS.get(cat, [])
	var subk: String = str(subs[_sub.selected]) if not subs.is_empty() and _sub.selected > 0 else ""

	query["slot"] = cat if subk == "" or subk.begins_with("w:") else subk
	query["wt"] = subk.substr(2) if subk.begins_with("w:") else ""
	query["rar"] = _rar.selected - 1
	query["cur"] = "gold"
	query["sort"] = SORTS[maxi(0, _sort.selected)]
	var gear_cat: bool = cat in GEAR_CATS
	for n in 4:
		query["s%d" % (n + 1)] = str(_f_stat[n]) if gear_cat else ""
		query["t%d" % (n + 1)] = int(_f_tier[n]) if gear_cat and str(_f_stat[n]) != "" else -1
	query["up"] = _f_up if gear_cat else 0
	query["il0"] = int(_m_il[0]) if gear_cat else 0
	query["il1"] = int(_m_il[1]) if gear_cat else 0
	query["p0"] = int(_m_p[0])
	query["p1"] = int(_m_p[1])
	query["sn"] = _m_sn if gear_cat else 0
	query["fl"] = ",".join(_m_fl) if gear_cat else ""
	query["soc"] = _m_soc if gear_cat else 0
	_fill_more()
	_fill_filters()
	query["page"] = 0
	query_changed.emit()



func _fbtn(pos: Vector2, sz: Vector2, col: Color) -> Button:
	var b: = Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.position = pos
	b.size = sz
	b.clip_text = true
	b.add_theme_font_override("font", UITheme.font_bold)
	b.add_theme_font_size_override("font_size", 12)
	UITheme.accent_btn(b, col)
	add_child(b)
	return b


func stat_label(k: String) -> String:
	var nm: String = L.stat_name(k)
	if k.ends_with("_bp"):

		for o: String in L.ITEM_LINE_ORDER:
			if o != k and not o.ends_with("_bp") and L.stat_name(o) == nm:
				return nm + " %"
	return nm


func _open_picker(n: int) -> void :
	Sfx.play("click")
	if _picker.visible and _picker.slot == n:
		_picker.visible = false
		return
	_picker.slot = n
	_picker.chosen = str(_f_stat[n])
	_picker.visible = true
	_picker.queue_redraw()


func _step_tier(n: int, by: int) -> void :
	if str(_f_stat[n]) == "":
		_open_picker(n)
		return
	var i: int = TIER_ORDER.find(int(_f_tier[n]))
	_f_tier[n] = TIER_ORDER[posmod(i + by, TIER_ORDER.size())]
	Sfx.play("click")
	_changed()


func _step_up(by: int) -> void :
	var nv: int = clampi(_f_up + by, 0, Defs.MAX_UPGRADE)
	if nv == _f_up:
		return
	_f_up = nv
	Sfx.play("click")
	_changed()


func _reset_filters() -> void :
	Sfx.play("click")
	_search.text = ""
	cat = ""
	_rar.select(0)
	_sort.select(0)
	_f_stat = ["", "", "", ""]
	_f_tier = [-1, -1, -1, -1]
	_f_up = 0
	_clear_more()
	_picker.visible = false
	_fill_sub()
	_changed()



func _fill_filters() -> void :
	if _vbtn.is_empty():
		return
	for n in _vbtn.size():
		var k: String = str(_f_stat[n])
		_vbtn[n].text = ("%d · %s" % [n + 1, stat_label(k)]) if k != "" else ("%d · %s" % [n + 1, L.t("th_f_value")])
		_vbtn[n].add_theme_color_override("font_color", ACCENT.lightened(0.45) if k != "" else Color(ACCENT.lightened(0.25), 0.55))
		var t: int = int(_f_tier[n])
		_tbtn[n].text = L.t("loot_keep_any") if t < 0 else (L.t("loot_keep_t0") if t == 0 else L.t("loot_keep_tn", [t]))
		_tbtn[n].disabled = k == ""
		_tbtn[n].add_theme_color_override("font_color", Color(str(TIER_COLS[t])) if t >= 0 else Color(ACCENT.lightened(0.25), 0.55))
	_up_lbl.text = L.t("th_f_up_any") if _f_up <= 0 else L.t("th_f_up", [_f_up])
	_up_lbl.add_theme_color_override("font_color", ACCENT.lightened(0.45) if _f_up > 0 else Color(ACCENT.lightened(0.25), 0.55))
	_up_minus.disabled = _f_up <= 0
	_up_plus.disabled = _f_up >= Defs.MAX_UPGRADE


func _fill_sub() -> void :
	var subs: Array = SUBS.get(cat, [])
	_sub.clear()
	for k: String in subs:
		_sub.add_item((L.t("th_sub_weapon") if cat == "weapon" else L.t("th_sub_all")) if k == "" else kind_name(k))
	_sub.visible = tab == "market" and not subs.is_empty()






func _build_more() -> void :
	_more = Control.new()
	_more.position = Vector2(0, FILT_Y + 36)
	_more.size = Vector2(SIZE.x, SIZE.y - FILT_Y - 36 - 34)
	_more.mouse_filter = Control.MOUSE_FILTER_STOP
	_more.z_index = 9
	_more.visible = false
	_more.draw.connect(_draw_more)
	add_child(_more)
	_m_timer = Timer.new()
	_m_timer.one_shot = true
	_m_timer.wait_time = 0.45
	_m_timer.timeout.connect(_read_more_edits)
	add_child(_m_timer)
	var x0: = 150.0

	for side in 2:
		var bx: float = x0 + side * 250.0
		var mb: = _mbtn(Vector2(bx, 14), Vector2(30, 30), "«")
		var ed: = _medit(Vector2(bx + 34, 14), Vector2(120, 30), 4)
		var pb: = _mbtn(Vector2(bx + 158, 14), Vector2(30, 30), "»")
		var sd: = side
		mb.pressed.connect( func() -> void : _step_il(sd, -100))
		pb.pressed.connect( func() -> void : _step_il(sd, 100))
		_m_il_ed.append(ed)
		_m_gear_nodes += [mb, ed, pb]

	for qi in 3:
		var qv: int = (qi + 1) * 1000
		var qb: = _mbtn(Vector2(x0 + 500 + qi * 80.0, 14), Vector2(74, 30), "")
		qb.set_meta("il", qv)
		qb.pressed.connect( func() -> void :
			_m_il = [qv, 0]
			Sfx.play("click")
			_sync_more_edits()
			_changed())
		_m_gear_nodes.append(qb)

	for side2 in 2:
		var ed2: = _medit(Vector2(x0 + side2 * 250.0, 56), Vector2(188, 30), 15)
		_m_p_ed.append(ed2)

	for n in [2, 3]:
		var vx: float = x0 + (n - 2) * 300.0
		var vb: = _mbtn(Vector2(vx, 98), Vector2(196, 30), "")
		var nn: int = n
		vb.pressed.connect( func() -> void :
			_more.visible = false
			_open_picker(nn))
		var tb: = _mbtn(Vector2(vx + 200, 98), Vector2(88, 30), "")
		tb.pressed.connect( func() -> void : _step_tier(nn, 1))
		tb.gui_input.connect( func(ev: InputEvent) -> void :
			if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_RIGHT:
				_step_tier(nn, -1)
				tb.accept_event())
		_vbtn.append(vb)
		_tbtn.append(tb)
		_m_gear_nodes += [vb, tb]

	for k in 4:
		var sb: = _mbtn(Vector2(x0 + k * 124.0, 140), Vector2(118, 30), "")
		var kk: int = k
		sb.pressed.connect( func() -> void :
			_m_sn = kk
			Sfx.play("click")
			_changed())
		_m_sn_b.append(sb)
		_m_gear_nodes.append(sb)

	for k2 in MORE_FL.size():
		var fb: = _mbtn(Vector2(x0 + k2 * 124.0, 182), Vector2(118, 30), "")
		var fk: String = MORE_FL[k2]
		fb.pressed.connect( func() -> void :
			if fk in _m_fl:
				_m_fl.erase(fk)
			else:
				_m_fl.append(fk)
			Sfx.play("click")
			_changed())
		_m_fl_b.append(fb)
		_m_gear_nodes.append(fb)

	for k3 in 4:
		var cb: = _mbtn(Vector2(x0 + k3 * 124.0, 224), Vector2(118, 30), "")
		var ck: int = k3
		cb.pressed.connect( func() -> void :
			_m_soc = ck
			Sfx.play("click")
			_changed())
		_m_soc_b.append(cb)
		_m_gear_nodes.append(cb)

	var clr: = _mbtn(Vector2(14, _more.size.y - 40), Vector2(200, 30), "")
	clr.set_meta("t", "th_more_clear")
	UITheme.accent_btn(clr, Color("e0675a"))
	clr.pressed.connect( func() -> void :
		Sfx.play("click")
		_clear_more()
		_changed())
	var done: = _mbtn(Vector2(_more.size.x - 174, _more.size.y - 40), Vector2(160, 30), "")
	done.set_meta("t", "th_more_done")
	UITheme.accent_btn(done, Color("6fb7ff"))
	done.pressed.connect( func() -> void :
		Sfx.play("click")
		_more.visible = false
		_fill_more())


func _mbtn(pos: Vector2, sz: Vector2, txt: String) -> Button:
	var b: = Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.position = pos
	b.size = sz
	b.text = txt
	b.clip_text = true
	b.add_theme_font_override("font", UITheme.font_bold)
	b.add_theme_font_size_override("font_size", 12)
	UITheme.accent_btn(b, ACCENT)
	_more.add_child(b)
	return b


func _medit(pos: Vector2, sz: Vector2, maxlen: int) -> LineEdit:
	var ed: = LineEdit.new()
	ed.position = pos
	ed.size = sz
	ed.max_length = maxlen
	ed.alignment = HORIZONTAL_ALIGNMENT_CENTER
	ed.add_theme_constant_override("minimum_character_width", 0)
	ed.add_theme_font_override("font", UITheme.font_bold)
	ed.add_theme_font_size_override("font_size", 13)
	var sb: = _search_box(false)
	sb.content_margin_left = 6
	ed.add_theme_stylebox_override("normal", sb)
	var sb2: = _search_box(true)
	sb2.content_margin_left = 6
	ed.add_theme_stylebox_override("focus", sb2)
	ed.text_changed.connect( func(t: String) -> void :

		var d: = ""
		for ch: String in t:
			if ch >= "0" and ch <= "9":
				d += ch
		if d != t:
			var cpos: int = ed.caret_column
			ed.text = d
			ed.caret_column = mini(cpos, d.length())
		_m_timer.start())
	ed.text_submitted.connect( func(_t: String) -> void : _read_more_edits())
	_more.add_child(ed)
	return ed


func _read_more_edits() -> void :
	var il: Array = [0, 0]
	var pr: Array = [0, 0]
	for i in 2:
		il[i] = clampi(int(_m_il_ed[i].text) if _m_il_ed[i].text.is_valid_int() else 0, 0, TradeHouse.IL_MAX)
		pr[i] = clampi(int(_m_p_ed[i].text) if _m_p_ed[i].text.is_valid_int() else 0, 0, 2000000000)
	if il != _m_il or pr != _m_p:
		_m_il = il
		_m_p = pr
		_changed()


func _sync_more_edits() -> void :
	for i in 2:
		var ti: String = str(_m_il[i]) if int(_m_il[i]) > 0 else ""
		if _m_il_ed[i].text != ti and not _m_il_ed[i].has_focus():
			_m_il_ed[i].text = ti
		var tp: String = str(_m_p[i]) if int(_m_p[i]) > 0 else ""
		if _m_p_ed[i].text != tp and not _m_p_ed[i].has_focus():
			_m_p_ed[i].text = tp


func _step_il(side: int, by: int) -> void :
	_read_more_edits()
	var base: int = int(_m_il[side])

	var nv: int = (base / 100 + 1) * 100 if by > 0 else ((base + 99) / 100 - 1) * 100
	_m_il[side] = clampi(nv, 0, TradeHouse.IL_MAX)
	Sfx.play("click")
	_sync_more_edits()
	_changed()


func _clear_more() -> void :
	_m_il = [0, 0]
	_m_p = [0, 0]
	_m_sn = 0
	_m_fl = []
	_m_soc = 0
	_f_stat[2] = ""
	_f_stat[3] = ""
	_f_tier[2] = -1
	_f_tier[3] = -1
	if _m_il_ed.size() == 2:
		for i in 2:
			_m_il_ed[i].text = ""
			_m_p_ed[i].text = ""



func _more_count() -> int:
	var n: = 0
	if int(_m_il[0]) > 0 or int(_m_il[1]) > 0:
		n += 1
	if int(_m_p[0]) > 0 or int(_m_p[1]) > 0:
		n += 1
	for k in [2, 3]:
		if str(_f_stat[k]) != "":
			n += 1
	if _m_sn > 0:
		n += 1
	n += _m_fl.size()
	if _m_soc > 0:
		n += 1
	return n


func _fill_more() -> void :
	if _more == null or _more_btn == null:
		return
	var mc: int = _more_count()
	_more_btn.text = (L.t("th_more") + (" (%d)" % mc if mc > 0 else "")) + ("  ▴" if _more.visible else "  ▾")
	_more_btn.add_theme_color_override("font_color", Color("cfe7ff") if mc > 0 or _more.visible else Color("8fbfe8"))
	var gear: bool = cat in GEAR_CATS
	for nd: Control in _m_gear_nodes:
		if nd is Button:
			(nd as Button).disabled = not gear
		elif nd is LineEdit:
			(nd as LineEdit).editable = gear
	for i in 2:
		_m_il_ed[i].placeholder_text = L.t("th_more_any")
		_m_p_ed[i].placeholder_text = L.t("th_more_any")
	for nd2: Node in _more.get_children():
		if nd2 is Button and nd2.has_meta("t"):
			(nd2 as Button).text = L.t(str(nd2.get_meta("t")))
		elif nd2 is Button and nd2.has_meta("il"):
			(nd2 as Button).text = L.t("th_more_from", [L.num_full(int(nd2.get_meta("il")))])
	var n_st: = 0
	for k0 in 4:
		if str(_f_stat[k0]) != "":
			n_st += 1
	for k in 4:
		_m_sn_b[k].text = L.t("th_more_all") if k == 0 else L.t("th_more_min", [k])
		_on_look(_m_sn_b[k], _m_sn == k)
		_m_sn_b[k].disabled = not gear or (k > 0 and k >= maxi(2, n_st))
	for k2 in MORE_FL.size():
		_m_fl_b[k2].text = L.t("th_more_fl_" + MORE_FL[k2])
		_on_look(_m_fl_b[k2], MORE_FL[k2] in _m_fl)
	for k3 in 4:
		_m_soc_b[k3].text = L.t("th_more_any") if k3 == 0 else "%d+" % k3
		_on_look(_m_soc_b[k3], _m_soc == k3)
	_sync_more_edits()
	_more.queue_redraw()



func _on_look(b: Button, on: bool) -> void :
	UITheme.accent_btn(b, Color("7fd07a") if on else ACCENT)
	b.add_theme_color_override("font_color", Color.WHITE if on else Color(ACCENT.lightened(0.25), 0.7))


func _draw_more() -> void :
	var r: = Rect2(Vector2.ZERO, _more.size)
	_more.draw_style_box(UITheme.box(Color(0.035, 0.04, 0.055, 0.98), Color("6fb7ff", 0.55), 1, 6), r)
	var f: Font = UITheme.caps_font()
	var rows: Array = [["th_more_il", 14], ["th_more_price", 56], ["th_more_vals", 98], ["th_more_need", 140], ["th_more_special", 182], ["th_more_soc", 224]]
	for e: Array in rows:
		var y: float = float(e[1])
		UITheme.draw_fit(_more, f, Vector2(16, y + 20), L.t(str(e[0])).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 128, 11, ACCENT)
		_more.draw_line(Vector2(14, y + 36), Vector2(r.size.x - 14, y + 36), Color(1, 1, 1, 0.04), 1.0)
	var bf: Font = UITheme.font_body

	_more.draw_line(Vector2(150 + 196, 29), Vector2(150 + 242, 29), Color(UITheme.TEXT_DIM, 0.5), 2.0)
	_more.draw_line(Vector2(150 + 196, 71), Vector2(150 + 242, 71), Color(UITheme.TEXT_DIM, 0.5), 2.0)
	UITheme.draw_fit(_more, bf, Vector2(150 + 500, 76), L.t("th_more_gold"), HORIZONTAL_ALIGNMENT_LEFT, 200, 12, UITheme.GOLD)
	if not cat in GEAR_CATS:
		UITheme.draw_fit(_more, bf, Vector2(150 + 500, 160), L.t("th_more_gear_only"), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 664, 12, Color(UITheme.TEXT_DIM, 0.9))


func _search_box(focus: bool) -> StyleBoxFlat:
	var sb: = StyleBoxFlat.new()
	sb.bg_color = UITheme.BG_SLOT
	sb.border_color = UITheme.GOLD if focus else UITheme.BORDER
	sb.set_border_width_all(1)
	sb.set_corner_radius_all(3)
	sb.content_margin_left = 28
	sb.content_margin_right = 8
	return sb


func _page(d: int) -> void :
	var pages: int = int(view.get("pages", 1))
	var p: int = clampi(int(query.get("page", 0)) + d, 0, pages - 1)
	if p != int(query.get("page", 0)):
		query["page"] = p
		Sfx.play("click")
		query_changed.emit()


func set_view(v: Dictionary) -> void :
	view = v

	if detail.visible and not detail.row.is_empty():
		var fresh: Dictionary = find_row(int(detail.row["lid"]))
		if fresh.is_empty():
			detail.hide()
		else:
			detail.row = fresh
	refresh()


func set_price(info: Dictionary) -> void :
	price = info
	detail.queue_redraw()
	lister.queue_redraw()


func find_row(lid: int) -> Dictionary:
	for key: String in ["rows", "mine", "bids"]:
		for r: Dictionary in view.get(key, []):
			if int(r["lid"]) == lid:
				return r
	return {}


func clear_price() -> void :
	lister.reset()


func flash(text: String, bad: bool) -> void :
	msg = text
	msg_bad = bad
	_toast_t = 4.5
	queue_redraw()
	detail.queue_redraw()
	lister.queue_redraw()


func open_detail(r: Dictionary) -> void :
	lister.hide()
	detail.open(r)
	price = {}
	price_wanted.emit(str(r.get("hk", "")), str(r["cur"]))


func open_lister() -> void :
	detail.hide()
	lister.open()



func reset_all() -> void :
	if _search == null:
		return
	close_dialogs()
	tab = "market"
	msg = ""
	_search.text = ""
	_search.release_focus()
	cat = ""
	_rar.select(0)
	_sort.select(0)
	_f_stat = ["", "", "", ""]
	_f_tier = [-1, -1, -1, -1]
	_f_up = 0
	_clear_more()
	_more.visible = false
	_picker.visible = false
	_fill_sub()
	query["wt"] = ""
	for mk: String in ["s3", "s4", "fl"]:
		query[mk] = ""
	for mk2: String in ["t3", "t4"]:
		query[mk2] = -1
	for mk3: String in ["il0", "il1", "p0", "p1", "sn", "soc"]:
		query[mk3] = 0
	query["q"] = ""
	query["slot"] = ""
	query["rar"] = -1
	query["sort"] = SORTS[0]
	query["page"] = 0
	for k: String in ["s1", "s2"]:
		query[k] = ""
	query["t1"] = -1
	query["t2"] = -1
	query["up"] = 0
	_fill_filters()
	refresh()


func _notification(what: int) -> void :
	if what == NOTIFICATION_VISIBILITY_CHANGED and not is_visible_in_tree() and _search != null:
		reset_all()


func close_dialogs() -> void :
	detail.hide()
	lister.hide()



func own_items() -> Array:
	var out: Array = []
	if sim == null:
		return out
	for it: Variant in sim.st["inv"] + sim.st["stash"]:
		if it != null:
			out.append(it)
	return out


func _tile_picked(t: Tile) -> void :
	if busy or t.row.is_empty():
		return
	Sfx.play("click")
	if t.mode == "ended":
		return
	open_detail(t.row)


func can_pay(n: int, cur: String) -> bool:
	if sim == null:
		return false
	if cur == "stars":
		return sim.mat(Defs.TH_CUR2_MAT) >= n
	return cur == "gold" and int(sim.st["hero"]["gold"]) >= n



func _layout_tabs() -> void :
	var f: Font = UITheme.font_title
	var ws: Array = []
	for b: Button in _tabs + [_steam]:
		var w: = f.get_string_size(b.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x + 34.0
		if b == _steam:
			w += 26.0
		ws.append(maxf(w, 110.0 if b != _steam else 124.0))
	var lw: = maxf(150.0, f.get_string_size(_list_btn.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x + 30.0)
	_list_btn.size.x = minf(lw, 230.0)
	_list_btn.position.x = SIZE.x - _list_btn.size.x
	var room: = _list_btn.position.x - 12.0
	var total: = 0.0
	for w: float in ws:
		total += w + 6.0
	var k: = minf(1.0, room / maxf(total, 1.0))
	var x: = 0.0
	var all: Array = _tabs + [_steam]
	for i in all.size():
		var b: Button = all[i]
		b.position.x = x
		b.size.x = floorf(float(ws[i]) * k)
		x += b.size.x + 6.0


func refresh() -> void :
	if not is_inside_tree() or _kind == null:
		return
	var b: Dictionary = view.get("box", {})
	var box_n: int = box_count()
	_tabs[0].text = L.t("th_tab_market")
	_tabs[1].text = "%s (%d)" % [L.t("th_tab_mine"), view.get("mine", []).size()]
	_tabs[2].text = L.t("th_tab_box")
	_tabs[2].queue_redraw()
	for i in TABS.size():
		_tabs[i].set_pressed_no_signal(TABS[i] == tab)
	var market: bool = tab == "market"
	for c: Control in [_search, _rar, _sort] + ([_type] if TradeHouse.auctions_on else []):
		c.visible = market
	_sub.visible = market and not SUBS.get(cat, []).is_empty()
	for ob: Control in _vbtn.slice(0, 2) + _tbtn.slice(0, 2) + [_up_minus, _up_lbl, _up_plus]:
		ob.visible = market and cat in GEAR_CATS
	_more_btn.visible = market
	if not market:
		_more.visible = false
	_reset.visible = market
	if _picker.visible and not (market and cat in GEAR_CATS):
		_picker.visible = false
	for ch: Chip in _chips:
		ch.visible = market
		ch.on = ch.id == cat
		ch.queue_redraw()
	_clear.visible = market and view.get("ok", true) and view.get("rows", []).is_empty() and (cat != "" or _search.text != "" or _rar.selected > 0 or str(_f_stat[0]) != "" or str(_f_stat[1]) != "" or _f_up > 0 or _more_count() > 0)
	var pages: int = int(view.get("pages", 1))
	var page: int = int(view.get("page", 0))
	for k in 4:
		_pager[k].visible = market
		_pager[k].disabled = (page <= 0) if k < 2 else (page >= pages - 1)
	_layout_tiles()
	var boxv: bool = tab == "box"
	var bitems: Array = b.get("items", [])
	for i in _box_slots.size():
		_box_slots[i].visible = boxv
		if boxv:
			_box_slots[i].set_item(bitems[i] if i < bitems.size() else null, false)
	_collect.visible = boxv
	_collect.disabled = busy or box_n == 0
	_list_btn.disabled = busy
	var mails: int = sim.mail_unclaimed() if sim != null else 0
	_steam.text = L.t("th_steam")
	_layout_tabs()
	_steam.tooltip_text = L.t("market_locked_tip") if steam_locked else ""
	_steam.modulate = Color(0.7, 0.68, 0.66) if steam_locked else Color.WHITE
	_steam.queue_redraw()
	detail.refresh()
	lister.refresh()
	queue_redraw()


func box_count() -> int:
	var b: Dictionary = view.get("box", {})
	return b.get("items", []).size() + (1 if int(b.get("gold", 0)) > 0 else 0) + (1 if int(b.get("stars", 0)) > 0 else 0)



func _mine_sections() -> Array:
	var out: Array = [[L.t("th_sec_active", [view.get("mine", []).size(), Defs.TH_MAX]), view.get("mine", []), "row", 2, "th_none_active"]]
	if TradeHouse.auctions_on or not view.get("bids", []).is_empty():
		out.append([L.t("th_sec_bids"), view.get("bids", []), "row", 1, "th_none_bids"])
	out.append([L.t("th_sec_ended"), _ended(), "ended", 2, "th_none_ended"])
	return out


func _ended() -> Array:
	var out: Array = []
	for e: Dictionary in view.get("box", {}).get("log", []):
		if str(e.get("k", "")) in ["sold", "held"] and typeof(e.get("item")) == TYPE_DICTIONARY:
			out.append(e)
	return out


func _layout_tiles() -> void :
	var used: = 0
	if tab == "market":
		var rows: Array = view.get("rows", [])
		for i in mini(rows.size(), COLS * ROWS):
			_tiles[i].show_row(rows[i], "row", Vector2((i % COLS) * (TILE.x + GAP.x), GRID_Y + (i / COLS) * (TILE.y + GAP.y)))
			used += 1
	elif tab == "mine":
		var y: = 44.0
		for sec: Array in _mine_sections():
			y += 22.0
			var items: Array = sec[1]
			var n: int = mini(items.size(), COLS * int(sec[3]))
			for i in n:
				if used >= _tiles.size():
					break
				_tiles[used].show_row(items[i], str(sec[2]), Vector2((i % COLS) * (TILE.x + GAP.x), y + (i / COLS) * (TILE.y + GAP.y)))
				used += 1
			var lines: int = maxi(1, (n + COLS - 1) / COLS)
			y += lines * (TILE.y + GAP.y) + 6.0
	for i in range(used, _tiles.size()):
		_tiles[i].hide()





static func draw_cur(ci: CanvasItem, c: Vector2, cur: String, r: float = 8.0) -> void :
	if cur == "stars" and Art.has_tex("icons/ui/mat_" + Defs.TH_CUR2_MAT):
		ci.draw_texture_rect(Art.tex("icons/ui/mat_" + Defs.TH_CUR2_MAT), Rect2(c - Vector2(r, r), Vector2(r, r) * 2.0), false)
	elif cur == "stars":
		var pts: = PackedVector2Array()
		for k in 10:
			var a: = - PI * 0.5 + TAU * k / 10.0
			pts.append(c + Vector2(cos(a), sin(a)) * (r if k % 2 == 0 else r * 0.45))
		var sh: = PackedVector2Array()
		for v: Vector2 in pts:
			sh.append(v + Vector2(0, 1))
		UITheme.poly(ci, sh, Color(0, 0, 0, 0.6))
		UITheme.poly(ci, pts, STAR_COL)
	else:
		ci.draw_texture_rect(Art.tex("icons/ui/gold"), Rect2(c - Vector2(r, r), Vector2(r, r) * 2.0), false)


static func cur_col(cur: String) -> Color:
	return Color("ff9a5a") if cur == "stars" else UITheme.GOLD



static func draw_money(ci: CanvasItem, pos: Vector2, n: int, cur: String, fs: int = 15, right: bool = false, short: bool = false, col: Color = Color(0, 0, 0, 0)) -> float:
	var t: String = short_num(n) if short else L.num_full(n)
	var f: = UITheme.font_bold
	var tw: float = f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var r: float = fs * 0.5
	var w: float = tw + r * 2.0 + 4.0
	var x: float = pos.x - w if right else pos.x
	draw_cur(ci, Vector2(x + r, pos.y - fs * 0.33), cur, r)
	UITheme.draw_fit(ci, f, Vector2(x + r * 2.0 + 4.0, pos.y), t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col if col.a > 0.0 else cur_col(cur))
	return w


static func short_num(n: int) -> String:
	var a: float = absf(float(n))
	if a >= 1000000000000.0:
		return _trim(a / 1000000000000.0) + "T"
	if a >= 1000000000.0:
		return _trim(a / 1000000000.0) + "B"
	if a >= 1000000.0:
		return _trim(a / 1000000.0) + "M"
	if a >= 10000.0:
		return _trim(a / 1000.0) + "k"
	return L.num_full(n)


static func _trim(v: float) -> String:
	if v >= 100.0:
		return str(int(v))
	var s: = "%.1f" % v
	return s.trim_suffix(".0")



static func left_text(s: int, long: bool = false) -> String:
	if s >= 86400:
		return ("%dd %dh" % [s / 86400, (s % 86400) / 3600]) if long else "%dd" % (s / 86400)
	if s >= 3600:
		return ("%dh %02dm" % [s / 3600, (s % 3600) / 60]) if long else "%dh" % (s / 3600)
	return "%dm" % maxi(1, s / 60)


static func head(ci: CanvasItem, pos: Vector2, w: float, text: String) -> void :
	var f: = UITheme.caps_font()
	var t: = text.to_upper()
	var tw: float = f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
	UITheme.draw_fit(ci, f, pos + Vector2(0, 12), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(UITheme.GOLD.darkened(0.08), 0.95))
	var x0: float = pos.x + tw + 10.0
	if x0 < pos.x + w:
		UITheme.polyc(ci, PackedVector2Array([Vector2(x0, pos.y + 7.5), Vector2(pos.x + w, pos.y + 7.5), Vector2(pos.x + w, pos.y + 8.5), Vector2(x0, pos.y + 8.5)]), 
			PackedColorArray([Color(UITheme.BORDER_HI, 0.6), Color(UITheme.BORDER_HI, 0.0), Color(UITheme.BORDER_HI, 0.0), Color(UITheme.BORDER_HI, 0.6)]))


static func sub_line(it: Dictionary) -> String:
	var rar: String = L.t("rar_" + Defs.RARITY_KEYS[clampi(int(it.get("rar", 0)), 0, Defs.RARITY_KEYS.size() - 1)])
	var kname: String = kind_name(TradeHouse.kind_of(it))
	if Items.is_res(it) or Items.is_minion(it) or Items.is_bless(it) or Items.is_pouch(it):
		return "%s  ·  %s" % [rar, kname]
	if Items.is_kon(it):
		return "%s %s  ·  KON" % [rar, kname]
	return "%s %s  ·  %s" % [rar, kname, L.t("th_ilvl", [Items.item_level(it)])]




static func draw_chart(ci: CanvasItem, r: Rect2, info: Dictionary, range_s: int, cur: String) -> void :
	var now: int = int(info.get("now", 0))
	var pts: Array = []
	for p: Variant in info.get("points", []):
		if typeof(p) == TYPE_ARRAY and int(p[0]) >= now - range_s:
			pts.append(p)
	var f: = UITheme.font_body
	if pts.size() < 2:
		UITheme.draw_fit(ci, f, Vector2(r.position.x, r.get_center().y + 5), L.t("th_chart_none") if info.has("points") else L.t("th_chart_wait"), 
			HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 12, UITheme.TEXT_DIM)
		return
	var lo: int = int(pts[0][1])
	var hi: int = lo
	var sum: = 0
	for p: Array in pts:
		lo = mini(lo, int(p[1]))
		hi = maxi(hi, int(p[1]))
		sum += int(p[1])
	var avg: float = float(sum) / pts.size()
	var span: float = maxf(1.0, float(hi - lo))
	var plot: = Rect2(r.position + Vector2(38, 6), r.size - Vector2(46, 22))
	var t0: int = now - range_s
	var to_pt: = func(p: Array) -> Vector2:
		var x: float = plot.position.x + plot.size.x * clampf(float(int(p[0]) - t0) / float(range_s), 0.0, 1.0)
		var y: float = plot.end.y - plot.size.y * (float(int(p[1]) - lo) / span)
		return Vector2(x, y)
	var line: = PackedVector2Array()
	for p: Array in pts:
		line.append(to_pt.call(p))
	var col: Color = cur_col(cur)

	var poly: = PackedVector2Array(line)
	poly.append(Vector2(line[line.size() - 1].x, plot.end.y))
	poly.append(Vector2(line[0].x, plot.end.y))
	var cols: = PackedColorArray()
	for i in poly.size():
		cols.append(Color(col, 0.16 if i < line.size() else 0.0))
	UITheme.polyc(ci, poly, cols)

	var ay: float = plot.end.y - plot.size.y * ((avg - lo) / span)
	var x: = plot.position.x
	while x < plot.end.x:
		ci.draw_line(Vector2(x, ay), Vector2(minf(x + 4.0, plot.end.x), ay), Color(UITheme.BAD, 0.7), 1.0)
		x += 8.0
	ci.draw_polyline(line, Color(col, 0.95), 1.6, true)
	for v: Vector2 in line:
		ci.draw_circle(v, 2.2, Color(0, 0, 0, 0.8))
		ci.draw_circle(v, 1.5, col)
	UITheme.draw_fit(ci, f, Vector2(r.position.x + 2, plot.position.y + 8), short_num(hi), HORIZONTAL_ALIGNMENT_LEFT, 34, 10, UITheme.TEXT_DIM)
	UITheme.draw_fit(ci, f, Vector2(r.position.x + 2, plot.end.y), short_num(lo), HORIZONTAL_ALIGNMENT_LEFT, 34, 10, UITheme.TEXT_DIM)
	var d0: = Time.get_date_dict_from_unix_time(t0)
	var d1: = Time.get_date_dict_from_unix_time(now)
	UITheme.draw_fit(ci, f, Vector2(plot.position.x, r.end.y - 3), "%d/%d" % [d0["month"], d0["day"]], HORIZONTAL_ALIGNMENT_LEFT, -1, 10, UITheme.TEXT_DIM)
	UITheme.draw_fit(ci, f, Vector2(plot.end.x - 40, r.end.y - 3), "%d/%d" % [d1["month"], d1["day"]], HORIZONTAL_ALIGNMENT_RIGHT, 40, 10, UITheme.TEXT_DIM)



static func change_pct(info: Dictionary, range_s: int) -> Variant:
	var now: int = int(info.get("now", 0))
	var pts: Array = []
	for p: Variant in info.get("points", []):
		if typeof(p) == TYPE_ARRAY and int(p[0]) >= now - range_s:
			pts.append(p)
	if pts.size() < 2 or int(pts[0][1]) <= 0:
		return null
	return roundi(100.0 * (float(pts[-1][1]) - float(pts[0][1])) / float(pts[0][1]))


func _draw() -> void :
	if sim == null:
		return
	match tab:
		"market":
			if not view.get("ok", true):
				UITheme.draw_fit(self, UITheme.font_body, Vector2(0, GRID_Y + 140), L.t("th_offline"), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 14, UITheme.TEXT_DIM)
			elif view.get("rows", []).is_empty():
				_draw_empty()
			if TradeHouse.access_error(sim) == "th_level":
				UITheme.draw_fit(self, UITheme.font_bold, Vector2(0, SIZE.y - 40), L.t("th_locked_note"), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 12, Color("e8b45a"))
			var shown: int = view.get("rows", []).size()
			UITheme.draw_fit(self, UITheme.font_body, Vector2(0, SIZE.y - 11), L.t("th_results", [shown, short_num(int(view.get("total", 0)))]), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.TEXT_DIM)
			draw_set_transform(Vector2(SIZE.x * 0.5 - 30, SIZE.y - 30))
			UITheme.draw_inset(self, Vector2(60, 26))
			draw_set_transform(Vector2.ZERO)
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(SIZE.x * 0.5 - 30, SIZE.y - 12), "%d / %d" % [int(view.get("page", 0)) + 1, int(view.get("pages", 1))], HORIZONTAL_ALIGNMENT_CENTER, 60, 13, UITheme.TEXT)
		"mine":
			var y: = 44.0
			for sec: Array in _mine_sections():
				head(self, Vector2(0, y + 2), SIZE.x, str(sec[0]))
				y += 22.0
				var n: int = mini(sec[1].size(), COLS * int(sec[3]))
				if n == 0:
					UITheme.draw_fit(self, UITheme.font_body, Vector2(0, y + 28), L.t(str(sec[4])), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 13, UITheme.TEXT_DIM)
				var lines: int = maxi(1, (n + COLS - 1) / COLS)
				y += lines * (TILE.y + GAP.y) + 6.0
		"box":
			_draw_box()
	if msg != "" and _toast_t > 0.0 and not detail.visible and not lister.visible:
		_draw_toast()



func _draw_empty() -> void :
	var c: = Vector2(SIZE.x * 0.5, GRID_Y + 62)
	UiFx.glow_at(self, c, 60.0, Color(UITheme.GOLD, 0.06))
	draw_arc(c + Vector2(-4, -4), 17.0, 0.0, TAU, 40, Color(UITheme.BORDER_HI, 0.9), 3.0, true)
	draw_line(c + Vector2(8, 8), c + Vector2(20, 20), Color(UITheme.BORDER_HI, 0.9), 5.0, true)
	UITheme.draw_fit(self, UITheme.font_title, Vector2(0, GRID_Y + 112), L.t("th_none"), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 16, UITheme.TEXT)
	UITheme.draw_fit(self, UITheme.font_body, Vector2(0, GRID_Y + 134), L.t("th_none_hint"), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 13, UITheme.TEXT_DIM)



func _draw_toast() -> void :
	var f: = UITheme.font_bold
	var fs: = 13
	var tw: float = f.get_string_size(msg, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var w: float = tw + 44.0
	var r: = Rect2(SIZE.x - w, SIZE.y - 30, w, 28)
	var a: float = clampf(_toast_t / 0.4, 0.0, 1.0)
	var col: Color = UITheme.BAD if msg_bad else UITheme.GREEN
	draw_style_box(UITheme.box(Color(UITheme.BG_RAISED, 0.96 * a), Color(col, 0.75 * a), 1, 4), r)
	draw_rect(Rect2(r.position + Vector2(1, 1), Vector2(3, r.size.y - 2)), Color(col, a))
	var ic: = r.position + Vector2(18, 14)
	draw_circle(ic, 8.0, Color(col, 0.22 * a), true, -1.0, true)
	if msg_bad:
		draw_line(ic + Vector2(-3, -3), ic + Vector2(3, 3), Color(col, a), 2.0, true)
		draw_line(ic + Vector2(3, -3), ic + Vector2(-3, 3), Color(col, a), 2.0, true)
	else:
		draw_polyline(PackedVector2Array([ic + Vector2(-4, 0), ic + Vector2(-1, 3), ic + Vector2(4, -3)]), Color(col, a), 2.0, true)
	UITheme.draw_fit(self, f, Vector2(r.position.x + 32, r.position.y + 19), msg, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(UITheme.TEXT, a))


func _process(delta: float) -> void :
	if _toast_t > 0.0:
		_toast_t -= delta
		queue_redraw()


func _draw_box() -> void :
	var b: Dictionary = view.get("box", {})
	var top: = 46.0
	head(self, Vector2(16, top), 476, L.t("th_box_head"))
	draw_set_transform(Vector2(16, top + 24))
	UITheme.draw_inset(self, Vector2(476, 80), ACCENT)
	draw_set_transform(Vector2.ZERO)
	UITheme.draw_fit(self, UITheme.caps_font(), Vector2(34, top + 50), L.t("th_cur_gold").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, UITheme.TEXT_DIM)
	draw_money(self, Vector2(34, top + 84), int(b.get("gold", 0)), "gold", 20)
	UITheme.draw_fit(self, UITheme.font_body, Vector2(270, top + 50), L.t("th_box_gold_note"), HORIZONTAL_ALIGNMENT_LEFT, 210, 12, UITheme.TEXT_DIM)
	var held: Dictionary = view.get("held", {})
	if int(held.get("gold", 0)) > 0 or int(held.get("stars", 0)) > 0:

		var hy: float = top + 300.0
		var left_s: int = maxi(0, int(held.get("until", 0)) - int(Time.get_unix_time_from_system()))
		var hx: float = 16.0
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(hx, hy), L.t("th_held", [left_text(left_s, true)]), HORIZONTAL_ALIGNMENT_LEFT, 320, 11, Color("e8b45a"))
		var mx: float = 476.0 + 16.0
		for c: String in ["gold"]:
			if int(held.get(c, 0)) > 0:
				mx -= draw_money(self, Vector2(mx, hy), int(held[c]), c, 13, true) + 10.0
	var owe: Dictionary = b.get("owe", {})
	if int(owe.get("gold", 0)) > 0 or int(owe.get("stars", 0)) > 0:

		UITheme.draw_fit(self, UITheme.font_bold, Vector2(16, top + 322), L.t("th_owe"), HORIZONTAL_ALIGNMENT_LEFT, 300, 12, UITheme.BAD)
		var ox: float = 476.0 + 16.0
		for c2: String in ["gold"]:
			if int(owe.get(c2, 0)) > 0:
				ox -= draw_money(self, Vector2(ox, top + 322), int(owe[c2]), c2, 13, true, false, UITheme.BAD) + 10.0
	if b.get("items", []).size() > _box_slots.size():
		UITheme.draw_fit(self, UITheme.font_body, Vector2(16, top + 226), L.t("th_box_more", [b["items"].size() - _box_slots.size()]), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.TEXT_DIM)
	var lx: = 520.0
	head(self, Vector2(lx, top), SIZE.x - lx, L.t("th_log_head"))
	var lg: Array = b.get("log", [])
	if lg.is_empty():
		UITheme.draw_fit(self, UITheme.font_body, Vector2(lx, top + 46), L.t("th_log_none"), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.TEXT_DIM)
	for i in mini(9, lg.size()):
		var e: Dictionary = lg[i]
		var y: float = top + 26.0 + i * 38.0
		draw_rect(Rect2(lx, y, SIZE.x - lx, 34), Color(1, 0.86, 0.6, 0.035) if i % 2 == 0 else Color(0, 0, 0, 0))
		var k: String = str(e.get("k", ""))
		var kc: Color = UITheme.GREEN if k in ["sold", "won", "released"] else (Color("8fc8ff") if k in ["bought", "bid"] else (Color("e8b45a") if k == "held" else UITheme.TEXT_DIM))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(lx + 8, y + 15), L.t("th_log_" + k), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, kc)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(lx + 8, y + 30), L.x(str(e.get("name", ""))), HORIZONTAL_ALIGNMENT_LEFT, 230, 12, UITheme.TEXT)
		if e.has("price"):
			draw_money(self, Vector2(SIZE.x - 8, y + 23), int(e["price"]), str(e.get("cur", "gold")), 13, true, false, 
				Color(0, 0, 0, 0) if k in ["sold", "outbid", "refund", "released"] else Color(UITheme.TEXT_DIM, 1.0))






class Tile extends Control:
	signal picked(t: Tile)
	var owner_view: TradeView
	var row: Dictionary = {}
	var mode: = "row"
	var slot: MenuPanel.ItemSlot
	var _hover: = false

	func _init(v: TradeView) -> void :
		owner_view = v
		size = TradeView.TILE
		mouse_filter = Control.MOUSE_FILTER_STOP
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		slot = MenuPanel.ItemSlot.new(38)
		slot.ctx = "th"
		slot.position = Vector2(4, 4)
		add_child(slot)
		slot.clicked.connect( func(_s: MenuPanel.ItemSlot, _b: int, _d: bool) -> void : picked.emit(self))
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func _ready() -> void :
		if owner_view.wire_hover.is_valid():
			owner_view.wire_hover.call(slot)

	func show_row(r: Dictionary, m: String, pos: Vector2) -> void :
		row = r
		mode = m
		position = pos
		slot.set_item(r["item"], false)
		show()
		queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			picked.emit(self)
			accept_event()

	func _draw() -> void :
		if row.is_empty():
			return
		var it: Dictionary = row["item"]
		var col: Color = UITheme.item_color(it)
		UITheme.draw_inset(self, size, col)
		var g0: = Color(col, 0.13 if _hover else 0.07)
		var g1: = Color(col, 0.0)
		UITheme.polyc(self, PackedVector2Array([Vector2(2, 2), Vector2(size.x - 2, 2), Vector2(size.x - 2, size.y - 2), Vector2(2, size.y - 2)]), PackedColorArray([g0, g1, g1, g0]))
		var edge: = Color(0, 0, 0, 0)
		if mode == "row" and row.get("mine", false):
			edge = UITheme.GOLD
		elif mode == "row" and row.get("top", false):
			edge = UITheme.GREEN
		elif _hover:
			edge = Color(col.lightened(0.2), 0.8)
		if edge.a > 0.0:
			draw_rect(Rect2(0.5, 0.5, size.x - 1, size.y - 1), edge, false, 1.0)
		var f: = UITheme.font_body
		var x1: float = size.x - 5.0
		if mode == "ended":
			UITheme.draw_fit(self, UITheme.caps_font(), Vector2(46, 14), L.t("th_sold_tag").to_upper(), HORIZONTAL_ALIGNMENT_RIGHT, x1 - 46, 9, UITheme.GREEN)
			TradeView.draw_money(self, Vector2(x1, size.y - 8), int(row.get("price", 0)), str(row.get("cur", "gold")), 12, true, true)
			return
		var left: int = int(row.get("left", 0))
		UITheme.draw_fit(self, f, Vector2(46, 14), TradeView.left_text(left), HORIZONTAL_ALIGNMENT_RIGHT, x1 - 46, 11, UITheme.BAD if left < 3600 else UITheme.TEXT_DIM)

		if Defs.ITEM_POOLS.has(str(it.get("slot", "")).trim_suffix("2")):
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(47, 27), L.t("th_il_tile", [str(Items.item_level(it))]), HORIZONTAL_ALIGNMENT_LEFT, x1 - 47, 10, Color("b9c6dd"))
		if str(row.get("type", "fix")) == "auc":

			var hc: Color = UITheme.GREEN if row.get("top", false) else Color("d9a35a")
			var c: = Vector2(51, 9)
			draw_set_transform(c, -0.7)
			draw_rect(Rect2(-4, -2.5, 8, 5), hc)
			draw_rect(Rect2(-0.8, 2.5, 1.6, 6), hc)
			draw_set_transform(Vector2.ZERO)
			if int(row.get("bids", 0)) > 0:
				UITheme.draw_fit(self, UITheme.font_bold, Vector2(58, 14), str(int(row["bids"])), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, hc)
		TradeView.draw_money(self, Vector2(x1, size.y - 8), TradeHouse.shown_price(row) if str(row.get("type", "fix")) == "auc" else int(row["price"]), 
			str(row["cur"]), 12, true, true)




class Detail extends Control:
	const W: = 660.0
	const H: = 348.0
	var v: TradeView
	var row: Dictionary = {}
	var range_i: = 1
	var armed: = ""
	var veil: Control
	var big: MenuPanel.ItemSlot
	var amount: LineEdit
	var b_min: Button
	var b_plus: Button
	var b_main: Button
	var b_now: Button
	var b_close: Button
	var b_ranges: Array = []
	var panel: = Rect2()
	var ih: = 54.0
	var chart_y: = 140.0

	func _init(view: TradeView) -> void :
		v = view
		size = TradeView.SIZE
		mouse_filter = Control.MOUSE_FILTER_STOP
		visible = false
		panel = Rect2((TradeView.SIZE.x - W) * 0.5, 30, W, H)
		var o: Vector2 = panel.position
		big = MenuPanel.ItemSlot.new(72)
		big.ctx = "th"
		big.position = o + Vector2(64, 44)
		add_child(big)
		amount = LineEdit.new()
		amount.position = o + Vector2(222, 166)
		amount.size = Vector2(210, 30)
		amount.alignment = HORIZONTAL_ALIGNMENT_RIGHT
		amount.text_changed.connect( func(t: String) -> void :
			TradeView.digits_only(amount, t)
			armed = ""
			refresh())
		add_child(amount)
		b_min = _btn(o + Vector2(440, 166), Vector2(98, 30), func() -> void : _set_amount(int(row.get("min", 0))))
		b_plus = _btn(o + Vector2(544, 166), Vector2(98, 30), func() -> void :
			var cur_v: int = int(amount.text) if amount.text != "" else int(row.get("min", 0))
			_set_amount(maxi(int(row.get("min", 0)), int(ceil(cur_v * 1.1)))))
		for k in 3:
			var ri: = k
			var rb: = _btn(o + Vector2(498 + k * 48, 212), Vector2(44, 22), func() -> void :
				range_i = ri
				refresh())
			rb.toggle_mode = true
			rb.add_theme_font_size_override("font_size", 11)
			b_ranges.append(rb)
		b_main = _btn(o + Vector2(222, 304), Vector2(420, 34), _main)
		b_main.add_theme_font_override("font", UITheme.font_title)
		b_main.add_theme_font_size_override("font_size", 15)
		b_now = _btn(o + Vector2(436, 304), Vector2(206, 34), _buy_now)
		b_now.add_theme_font_override("font", UITheme.font_title)
		b_now.add_theme_font_size_override("font_size", 14)
		b_close = UITheme.close_button()
		b_close.position = o + Vector2(W - 38, 9)
		b_close.pressed.connect( func() -> void :
			Sfx.play("close")
			hide())
		add_child(b_close)

	func _btn(pos: Vector2, sz: Vector2, cb: Callable) -> Button:
		var b: = Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.position = pos
		b.size = sz
		b.pressed.connect(cb)
		add_child(b)
		return b

	func _ready() -> void :
		if v.wire_hover.is_valid():
			v.wire_hover.call(big)

	func retranslate() -> void :
		b_min.text = L.t("th_min")
		b_plus.text = "+10%"
		for k in 3:
			b_ranges[k].text = str(TradeView.RANGES[k][0])

	func _gui_input(ev: InputEvent) -> void :

		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT and not panel.has_point(ev.position):
			hide()
			accept_event()

	func open(r: Dictionary) -> void :
		row = r
		armed = ""
		amount.text = str(int(r.get("min", 0))) if str(r.get("type", "fix")) == "auc" else ""
		show()
		refresh()

	func _auc() -> bool:
		return str(row.get("type", "fix")) == "auc"

	func _mine() -> bool:
		return row.get("mine", false)

	func _set_amount(n: int) -> void :
		amount.text = str(n)
		armed = ""
		Sfx.play("click")
		refresh()

	func _main() -> void :
		if v.busy or row.is_empty():
			return
		if _mine():
			v.act.emit("cancel", {"lid": int(row["lid"])})
			return
		if _auc():
			var a: int = int(amount.text) if amount.text != "" else 0
			v.act.emit("bid", {"lid": int(row["lid"]), "amount": a})
			return
		if armed != "buy":
			armed = "buy"
			Sfx.play("click")
			refresh()
			return
		armed = ""
		v.act.emit("buy", {"lid": int(row["lid"])})

	func _buy_now() -> void :
		if v.busy or row.is_empty():
			return
		if armed != "now":
			armed = "now"
			Sfx.play("click")
			refresh()
			return
		armed = ""
		v.act.emit("buy", {"lid": int(row["lid"])})

	func _lines() -> Array:
		var cur: String = str(row["cur"])
		var lines: Array = [[L.t("th_left"), TradeView.left_text(int(row.get("left", 0)), true), null]]
		if _auc():
			lines.append([L.t("th_start_bid"), int(row.get("start", 0)), cur])
			lines.append([L.t("th_cur_bid"), int(row.get("bid", 0)) if int(row.get("bid", 0)) > 0 else L.t("th_no_bids"), cur if int(row.get("bid", 0)) > 0 else null])
			lines.append([L.t("th_min_bid"), int(row.get("min", 0)), cur])
			if int(row["price"]) > 0:
				lines.append([L.t("th_buyout"), int(row["price"]), cur])
		else:
			lines.append([L.t("th_price"), int(row["price"]), cur])
		return lines

	func refresh() -> void :
		if not visible or row.is_empty() or b_main == null:
			return
		big.set_item(row["item"], false)
		var auc: bool = _auc()
		var mine: bool = _mine()
		var cur: String = str(row["cur"])
		var o: Vector2 = panel.position
		amount.visible = auc and not mine
		b_min.visible = amount.visible
		b_plus.visible = amount.visible

		ih = _lines().size() * 22.0 + 10.0
		var y: float = 44.0 + ih + 26.0
		if amount.visible:
			amount.position.y = o.y + y
			b_min.position.y = o.y + y
			b_plus.position.y = o.y + y
			y += 40.0
		chart_y = y
		for k in 3:
			b_ranges[k].set_pressed_no_signal(k == range_i)
			b_ranges[k].position.y = o.y + chart_y + 5
		var has_now: bool = auc and not mine and int(row["price"]) > 0
		b_now.visible = has_now
		b_main.size.x = 208.0 if has_now else 420.0
		var a: int = int(amount.text) if amount.text != "" else 0
		var locked: bool = TradeHouse.access_error(v.sim) != ""
		if mine:
			b_main.text = L.t("th_cancel_listing")
			b_main.disabled = v.busy or int(row.get("bid", 0)) > 0
		elif auc:
			b_main.text = L.t("th_place_bid")
			b_main.disabled = v.busy or locked or row.get("top", false) or a < int(row.get("min", 0)) or not v.can_pay(a, cur) or (int(row["price"]) > 0 and a >= int(row["price"]))
		else:
			b_main.text = (L.t("th_confirm_buy", [L.num_full(int(row["price"]))]) if armed == "buy" else L.t("th_buy_for", [L.num_full(int(row["price"]))]))
			b_main.disabled = v.busy or locked or not v.can_pay(int(row["price"]), cur)
		if has_now:
			b_now.text = L.t("th_confirm_buy", [TradeView.short_num(int(row["price"]))]) if armed == "now" else L.t("th_buy_now", [TradeView.short_num(int(row["price"]))])
			b_now.disabled = v.busy or locked or not v.can_pay(int(row["price"]), cur)
		queue_redraw()

	func _draw() -> void :
		if row.is_empty():
			return
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.55))
		draw_set_transform(panel.position)
		UITheme.draw_frame(self, panel.size, 0.0, 1.0, TradeView.ACCENT)
		draw_set_transform(Vector2.ZERO)
		var o: Vector2 = panel.position
		var auc: bool = _auc()
		var mine: bool = _mine()
		var cur: String = str(row["cur"])
		var it: Dictionary = row["item"]
		var col: Color = UITheme.item_color(it)
		var title: String = L.t("th_d_mine") if mine else (L.t("th_d_bid") if auc else L.t("th_d_buy"))
		UITheme.draw_fit(self, UITheme.caps_font(), o + Vector2(20, 27), title.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.GOLD)

		var lw: = 184.0
		UITheme.draw_fit(self, UITheme.font_title, o + Vector2(14, 138), L.item_name(it), HORIZONTAL_ALIGNMENT_CENTER, lw, 14, col.lightened(0.1))
		UITheme.draw_fit(self, UITheme.font_body, o + Vector2(14, 156), TradeView.sub_line(it), HORIZONTAL_ALIGNMENT_CENTER, lw, 11, UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_body, o + Vector2(14, 172), L.t("th_by", [str(row.get("sname", ""))]), HORIZONTAL_ALIGNMENT_CENTER, lw, 11, UITheme.TEXT_DIM)
		TradeView.head(self, o + Vector2(18, 186), lw - 6, L.t("th_recent"))
		var sales: Array = v.price.get("sales", []) if str(v.price.get("hk", "")) == str(row.get("hk", "")) else []
		if sales.is_empty():
			UITheme.draw_fit(self, UITheme.font_body, o + Vector2(18, 220), L.t("th_no_sales"), HORIZONTAL_ALIGNMENT_LEFT, lw, 11, UITheme.TEXT_DIM)
		for i in mini(7, sales.size()):
			var sy: float = o.y + 220.0 + i * 17.0
			var dd: = Time.get_datetime_dict_from_unix_time(int(sales[i][0]))
			UITheme.draw_fit(self, UITheme.font_body, Vector2(o.x + 18, sy), "%d/%d  %02d:%02d" % [dd["month"], dd["day"], dd["hour"], dd["minute"]], HORIZONTAL_ALIGNMENT_LEFT, -1, 11, UITheme.TEXT_DIM)
			TradeView.draw_money(self, Vector2(o.x + 18 + lw - 8, sy), int(sales[i][1]), cur, 11, true, true)
		draw_line(o + Vector2(lw + 22, 44), o + Vector2(lw + 22, H - 14), Color(UITheme.BORDER_HI, 0.3), 1.0)

		var rx: float = o.x + 222.0
		var rw: = 420.0
		var lines: Array = _lines()
		draw_set_transform(Vector2(rx, o.y + 44))
		UITheme.draw_inset(self, Vector2(rw, ih))
		draw_set_transform(Vector2.ZERO)
		for i in lines.size():
			var ln: Array = lines[i]
			var ly: float = o.y + 44.0 + 21.0 + i * 22.0
			if i > 0:
				draw_line(Vector2(rx + 8, ly - 15), Vector2(rx + rw - 8, ly - 15), Color(UITheme.BORDER_HI, 0.18), 1.0)
			UITheme.draw_fit(self, UITheme.font_body, Vector2(rx + 10, ly), str(ln[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.TEXT_DIM)
			if ln[2] == null:
				UITheme.draw_fit(self, UITheme.font_bold, Vector2(rx, ly), str(ln[1]), HORIZONTAL_ALIGNMENT_RIGHT, rw - 10, 13, UITheme.TEXT)
			else:
				TradeView.draw_money(self, Vector2(rx + rw - 10, ly), int(ln[1]), str(ln[2]), 13, true)

		var note: String = L.t("th_note_relist")
		var nc: Color = UITheme.TEXT_DIM
		if TradeHouse.access_error(v.sim) != "" and not mine:
			note = L.t("err_th_level")
			nc = UITheme.BAD
		elif mine and int(row.get("bid", 0)) > 0:
			note = L.t("th_note_has_bids")
		elif mine:
			note = L.t("th_note_mine")
		elif row.get("top", false):
			note = L.t("th_note_top")
			nc = UITheme.GREEN
		elif auc:
			note = L.t("th_note_bid", [Defs.TH_BID_STEP_BP / 100])
		if v.msg == "":
			UITheme.draw_fit(self, UITheme.font_body, Vector2(rx, o.y + 44 + ih + 16), note, HORIZONTAL_ALIGNMENT_LEFT, rw, 11, nc)

		var cr: = Rect2(rx, o.y + chart_y, rw, 296.0 - chart_y)
		draw_set_transform(cr.position)
		UITheme.draw_inset(self, cr.size)
		draw_set_transform(Vector2.ZERO)
		var info: Dictionary = v.price if str(v.price.get("hk", "")) == str(row.get("hk", "")) else {}
		var rs: int = int(TradeView.RANGES[range_i][1])
		var ch: Variant = TradeView.change_pct(info, rs)
		if ch != null:
			var up: bool = int(ch) >= 0
			var chip: = Rect2(rx + 8, cr.position.y + 6, 50, 18)
			draw_rect(chip, Color(UITheme.GREEN if up else UITheme.BAD, 0.18))
			draw_rect(chip, Color(UITheme.GREEN if up else UITheme.BAD, 0.6), false, 1.0)
			UITheme.draw_fit(self, UITheme.font_bold, chip.position + Vector2(0, 13), ("+%d%%" if up else "%d%%") % int(ch), HORIZONTAL_ALIGNMENT_CENTER, chip.size.x, 11, UITheme.GREEN if up else UITheme.BAD)
		if int(info.get("avg", 0)) > 0:
			UITheme.draw_fit(self, UITheme.font_body, Vector2(rx + 66, cr.position.y + 20), L.t("th_avg"), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, UITheme.TEXT_DIM)
			TradeView.draw_money(self, Vector2(rx + 66 + UITheme.font_body.get_string_size(L.t("th_avg"), HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x + 6, cr.position.y + 20), int(info["avg"]), cur, 11, false, true)
		TradeView.draw_chart(self, Rect2(rx + 4, cr.position.y + 30, rw - 8, cr.size.y - 32), info, rs, cur)
		if v.msg != "":
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(rx, o.y + 44 + ih + 16), v.msg, HORIZONTAL_ALIGNMENT_LEFT, rw, 11, UITheme.BAD if v.msg_bad else UITheme.GREEN)




class Lister extends Control:
	const W: = 860.0
	const H: = 426.0
	const PCOLS: = 10
	const PROWS: = 7
	var v: TradeView
	var panel: = Rect2()
	var sel_id: = -1
	var type: = "fix"
	var dur: = 0
	var cur: = "gold"
	var range_i: = 1
	var pick_page: = 0
	var f_kind: OptionButton
	var f_rar: OptionButton

	var f_src: OptionButton
	var f_q: LineEdit
	var slots: Array = []
	var p_prev: Button
	var p_next: Button
	var card: MenuPanel.ItemSlot
	var b_type: Array = []
	var b_dur: Array = []
	var b_cur: Array = []
	var price: LineEdit
	var buyout: LineEdit
	var b_less: Button
	var b_avg: Button
	var b_more: Button
	var b_list: Button
	var b_close: Button
	var amount: LineEdit

	func _init(view: TradeView) -> void :
		v = view
		size = TradeView.SIZE
		mouse_filter = Control.MOUSE_FILTER_STOP
		visible = false
		panel = Rect2((TradeView.SIZE.x - W) * 0.5, 6, W, H)
		var o: Vector2 = panel.position
		f_kind = v._option(o + Vector2(16, 40), 146, self)
		f_rar = v._option(o + Vector2(168, 40), 126, self)
		f_src = v._option(o + Vector2(300, 40), 156, self)

		f_q = LineEdit.new()
		f_q.position = o + Vector2(186, 9)
		f_q.size = Vector2(270, 26)
		f_q.clear_button_enabled = true
		f_q.add_theme_stylebox_override("normal", v._search_box(false))
		f_q.add_theme_stylebox_override("focus", v._search_box(true))
		f_q.add_theme_font_size_override("font_size", 13)
		f_q.text_changed.connect( func(_t: String) -> void :
			pick_page = 0
			refresh()
			queue_redraw())
		f_q.draw.connect( func() -> void :
			var c: = Vector2(15, 13)
			f_q.draw_arc(c, 5.0, 0.0, TAU, 18, Color(UITheme.TEXT_DIM, 0.9), 1.6, true)
			f_q.draw_line(c + Vector2(3.6, 3.6), c + Vector2(7.5, 7.5), Color(UITheme.TEXT_DIM, 0.9), 2.0, true))
		add_child(f_q)
		for ob: OptionButton in [f_kind, f_rar, f_src]:
			ob.item_selected.connect( func(_i: int) -> void :
				pick_page = 0
				refresh())
		for i in PCOLS * PROWS:
			var s: = MenuPanel.ItemSlot.new(40)
			s.ctx = "th_sell"
			s.position = o + Vector2(16 + (i % PCOLS) * 44.0, 80 + (i / PCOLS) * 44.0)
			s.clicked.connect( func(sl: MenuPanel.ItemSlot, _b: int, _d: bool) -> void :
				if sl.item != null:
					_pick(sl.item))
			add_child(s)
			slots.append(s)
			if v.wire_hover.is_valid():
				v.wire_hover.call(s)
		p_prev = _btn(o + Vector2(16, H - 36), Vector2(34, 26), func() -> void :
			pick_page = maxi(0, pick_page - 1)
			refresh())
		p_prev.text = "‹"
		p_next = _btn(o + Vector2(16 + PCOLS * 44.0 - 38, H - 36), Vector2(34, 26), func() -> void :
			pick_page += 1
			refresh())
		p_next.text = "›"
		var rx: float = o.x + 476.0
		card = MenuPanel.ItemSlot.new(48)
		card.ctx = "th"
		card.position = Vector2(rx + 8, o.y + 44)
		add_child(card)
		if v.wire_hover.is_valid():
			v.wire_hover.call(card)
		for k in 2:
			var tk: String = ["fix", "auc"][k]
			var b: = _btn(Vector2(rx + 92 + k * 140, o.y + 108), Vector2(134, 26), func() -> void :
				type = tk
				dur = 0
				Sfx.play("click")
				refresh())
			b.toggle_mode = true
			b_type.append(b)
		for k in 3:
			var dk: = k
			var b2: = _btn(Vector2(rx + 92 + k * 92, o.y + (142 if TradeHouse.auctions_on else 108)), Vector2(88, 26), func() -> void :
				dur = dk
				Sfx.play("click")
				refresh())
			b2.toggle_mode = true
			b2.add_theme_font_size_override("font_size", 12)
			b_dur.append(b2)
		for k in 2:
			var ck: String = ["gold", "stars"][k]
			var b3: = _btn(Vector2(rx + 92 + k * 140, o.y + (176 if TradeHouse.auctions_on else 142)), Vector2(134, 26), func() -> void :
				if cur != ck:
					cur = ck
					Sfx.play("click")
					_want_price()
				refresh())
			b3.toggle_mode = true
			b_cur.append(b3)
		price = LineEdit.new()
		price.position = Vector2(rx + 92, o.y + 272)
		price.size = Vector2(110, 28)
		price.alignment = HORIZONTAL_ALIGNMENT_RIGHT
		price.max_length = 15
		price.text_changed.connect( func(t: String) -> void :
			TradeView.digits_only(price, t)
			refresh())
		add_child(price)
		b_less = _btn(Vector2(rx + 206, o.y + 272), Vector2(44, 28), func() -> void : _nudge(0.9))
		b_avg = _btn(Vector2(rx + 254, o.y + 272), Vector2(64, 28), func() -> void :
			var avg: int = _avg()
			if avg > 0:
				price.text = str(avg)
				Sfx.play("click")
				refresh())
		b_more = _btn(Vector2(rx + 322, o.y + 272), Vector2(44, 28), func() -> void : _nudge(1.1))
		for b4: Button in [b_less, b_avg, b_more]:
			b4.add_theme_font_size_override("font_size", 11)
		amount = LineEdit.new()
		amount.position = Vector2(rx + W - 476 - 16 - 96, o.y + 54)
		amount.size = Vector2(88, 28)
		amount.alignment = HORIZONTAL_ALIGNMENT_RIGHT
		amount.text_changed.connect( func(t: String) -> void :
			TradeView.digits_only(amount, t)
			refresh())
		add_child(amount)
		buyout = LineEdit.new()
		buyout.position = Vector2(rx + 92, o.y + 306)
		buyout.size = Vector2(110, 28)
		buyout.alignment = HORIZONTAL_ALIGNMENT_RIGHT
		buyout.text_changed.connect( func(t: String) -> void :
			TradeView.digits_only(buyout, t)
			refresh())
		add_child(buyout)
		b_list = _btn(Vector2(rx, o.y + H - 44), Vector2(W - 476 - 16, 34), func() -> void :
			Trail.note("th: List gedrueckt")
			var p: int = int(price.text) if price.text != "" else 0
			var bo: int = int(buyout.text) if buyout.text != "" else 0


			if price.has_focus():
				price.release_focus()
			if buyout.has_focus():
				buyout.release_focus()
			if amount.has_focus():
				amount.release_focus()
			var a: Dictionary = {"id": sel_id, "type": "auc", "dur": dur, "cur": cur, "start": p, "price": bo} if type == "auc"\
			else {"id": sel_id, "type": "fix", "dur": dur, "cur": cur, "start": 0, "price": p}
			var ch: Variant = selected()
			if ch != null and ch.has("pm"):
				a["mat"] = str(ch["rid"])
				a["n"] = int(ch["n"])
			Trail.note("th: List -> Auftrag %s" % str(a))
			v.act.emit.call_deferred("list", a))
		b_list.add_theme_font_override("font", UITheme.font_title)
		b_list.add_theme_font_size_override("font_size", 16)
		b_close = UITheme.close_button()
		b_close.position = o + Vector2(W - 38, 9)
		b_close.pressed.connect( func() -> void :
			Sfx.play("close")
			hide())
		add_child(b_close)

	func _btn(pos: Vector2, sz: Vector2, cb: Callable) -> Button:
		var b: = Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.position = pos
		b.size = sz
		b.pressed.connect(cb)
		add_child(b)
		return b

	func retranslate() -> void :
		TradeView.fill_kinds(f_kind)
		TradeView.fill_rarities(f_rar)
		var src_sel: int = maxi(0, f_src.selected)
		f_src.clear()
		for k: String in ["th_src_all", "th_src_bag", "th_src_stash", "th_src_mats"]:
			f_src.add_item(L.t(k))
		f_src.select(src_sel)
		f_q.placeholder_text = L.t("th_search_short")
		b_type[0].text = L.t("th_type_fix")
		b_type[1].text = L.t("th_type_auc")
		b_cur[0].text = L.t("th_cur_gold")
		b_cur[1].text = L.t("th_cur_stars")
		b_less.text = "−10%"
		b_avg.text = L.t("th_avg_btn")
		b_more.text = "+10%"
		buyout.placeholder_text = L.t("th_optional")
		b_list.text = L.t("th_list_item")

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT and not panel.has_point(ev.position):
			hide()
			accept_event()

	func open() -> void :
		show()
		refresh()

	func reset() -> void :
		sel_id = -1
		if amount != null:
			amount.text = ""
		if f_q != null:
			f_q.text = ""
		price.text = ""
		buyout.text = ""
		refresh()


	func open_mat(rid: String) -> void :
		show()
		f_kind.select(0)
		f_rar.select(0)
		f_src.select(3)
		f_q.text = ""
		pick_page = 0
		for st: Dictionary in stacks():
			if str(st["rid"]) == rid:
				_pick(st)
				return
		refresh()


	func stacks() -> Array:
		var out: Array = []
		if v.sim == null:
			return out
		for i in Defs.ALL_MATS.size():
			var rid: String = Defs.ALL_MATS[i]
			var have: int = v.sim.mat(rid)
			if have > 0 and not (rid in Defs.BOUND_MATS):
				var st: Dictionary = Items.make_res(rid, have)
				st["id"] = -100 - i
				st["pm"] = have
				out.append(st)
		return out

	func _pick(it: Dictionary) -> void :
		sel_id = int(it["id"])
		if it.has("pm"):
			amount.text = "1"
		Sfx.play("click")
		_want_price()
		refresh()

	func _want_price() -> void :
		var it: Variant = selected()
		if it != null:
			v.price = {}
			v.price_wanted.emit(TradeHouse.hist_key(it), cur)

	func _avg() -> int:
		var it: Variant = selected()
		if it == null or str(v.price.get("hk", "")) != TradeHouse.hist_key(it) or str(v.price.get("cur", "")) != cur:
			return 0
		return int(v.price.get("avg", 0))

	func _nudge(k: float) -> void :
		var p: int = int(price.text) if price.text != "" else _avg()
		if p <= 0:
			return
		price.text = str(maxi(1, int(round(p * k))))
		Sfx.play("click")
		refresh()

	func selected() -> Variant:
		if sel_id <= -100:
			for st: Dictionary in stacks():
				if int(st["id"]) == sel_id:
					var want: int = int(amount.text) if amount != null and amount.text != "" else 0
					st["n"] = clampi(want, 1, int(st["pm"]))
					return st
			return null
		if sel_id < 0:
			return null
		for it: Dictionary in v.own_items():
			if int(it["id"]) == sel_id:
				return it
		return null

	func _filtered() -> Array:
		var kind: String = TradeView.KINDS[maxi(0, f_kind.selected)]
		var rar: int = f_rar.selected - 1
		var out: Array = []
		var pool: Array = v.own_items() + stacks()
		if f_src.selected == 1:
			pool = v.sim.st["inv"].filter( func(x: Variant) -> bool: return x != null)
		elif f_src.selected == 2:
			pool = v.sim.st["stash"].filter( func(x: Variant) -> bool: return x != null)
		elif f_src.selected == 3:
			pool = stacks()
		var q: String = f_q.text.strip_edges().to_lower() if f_q != null else ""
		for it: Dictionary in pool:
			if kind != "" and TradeHouse.kind_of(it) != kind:
				continue
			if rar >= 0 and int(it.get("rar", 0)) != rar:
				continue
			if q != "":
				var nm: String = (L.t("mat_" + str(it["rid"])) if it.has("pm") else L.item_name(it)).to_lower()
				if not nm.contains(q):
					continue
			out.append(it)
		return out

	func fee() -> int:
		var p: int = int(price.text) if price.text != "" else 0
		return TradeHouse.list_fee(p, cur, type, dur)


	func show_fee() -> bool:
		return price.text != "" and int(price.text) > 0


	func price_hint() -> String:
		var p: int = int(price.text) if price.text != "" else 0
		var mn: int = Defs.TH_MIN_PRICE_STARS if cur == "stars" else TradeHouse.min_gold
		if p > 0 and p < mn:
			return L.t("th_min_price", [L.num_full(mn) + (" " + L.t("mat_dawnflame") if cur == "stars" else "")])
		return ""

	func error() -> String:
		var p: int = int(price.text) if price.text != "" else 0
		var bo: int = int(buyout.text) if buyout.text != "" else 0
		if TradeHouse.access_error(v.sim) != "":
			return TradeHouse.access_error(v.sim)
		var sel: Variant = selected()
		if sel == null:
			return "th_pick"
		if sel.has("pm"):
			var want: int = int(amount.text) if amount.text != "" else 0
			if want < 1 or want > int(sel["pm"]):
				return "th_amount"
			if v.sim.st["inv"].size() >= v.sim.inv_cap():
				return "inv_full"
		if v.view.get("mine", []).size() >= Defs.TH_MAX:
			return "th_full"
		if p <= 0:
			return "th_need_price"
		var e: String = TradeHouse.offer_error(type, dur, bo if type == "auc" else p, p if type == "auc" else 0, cur)
		if e != "":
			return e
		if not v.can_pay(fee(), cur):
			return "no_stars" if cur == "stars" else "no_gold"
		return ""

	func refresh() -> void :
		if not visible or b_list == null:
			return
		var items: Array = _filtered()
		var per: int = PCOLS * PROWS
		var pages: int = maxi(1, (items.size() + per - 1) / per)
		pick_page = clampi(pick_page, 0, pages - 1)
		for i in slots.size():
			var idx: int = pick_page * per + i
			var it: Variant = items[idx] if idx < items.size() else null
			slots[i].set_item(it, it != null and int(it["id"]) == sel_id, it != null and (it.get("lock", false) or Items.is_ultimate(it) or int(it.get("tl", 0)) > v.sim.now))
			slots[i].visible = not items.is_empty()
		p_prev.visible = pages > 1
		p_next.visible = pages > 1
		p_prev.disabled = pick_page <= 0
		p_next.disabled = pick_page >= pages - 1
		var chosen: Variant = selected()
		if chosen == null:
			sel_id = -1
		card.set_item(chosen, false)
		amount.visible = chosen != null and chosen.has("pm")
		var ds: Array = TradeHouse.durs(type)
		if not TradeHouse.auctions_on:
			type = "fix"
		for k in 2:
			b_type[k].set_pressed_no_signal(["fix", "auc"][k] == type)
			b_type[k].visible = TradeHouse.auctions_on
		for kc in b_cur.size():
			b_cur[kc].set_pressed_no_signal(["gold", "stars"][kc] == cur)
		for k in 3:
			b_dur[k].visible = k < ds.size()
			b_dur[k].set_pressed_no_signal(k == dur)
			if k < ds.size():
				b_dur[k].text = "%s · %d%%" % [TradeView.dur_name(int(ds[k][0])), int(ds[k][1]) / 100]
		buyout.visible = type == "auc"
		b_avg.disabled = _avg() <= 0
		b_list.disabled = v.busy or error() != ""
		var p: int = int(price.text) if price.text != "" else 0
		b_list.text = L.t("th_list_fee", [L.num_full(fee()), L.t("th_cur_stars" if cur == "stars" else "th_cur_gold")]) if p > 0 else L.t("th_list_item")
		queue_redraw()

	func _draw() -> void :
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.55))
		draw_set_transform(panel.position)
		UITheme.draw_frame(self, panel.size, 0.0, 1.0, TradeView.ACCENT)
		draw_set_transform(Vector2.ZERO)
		var o: Vector2 = panel.position
		UITheme.draw_fit(self, UITheme.caps_font(), o + Vector2(20, 27), L.t("th_list_item").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 160, 13, UITheme.GOLD)
		var items: Array = _filtered()
		if items.is_empty():
			UITheme.draw_fit(self, UITheme.font_body, o + Vector2(16, 200), L.t("th_pick_none"), HORIZONTAL_ALIGNMENT_CENTER, PCOLS * 44.0, 13, UITheme.TEXT_DIM)
		var per: int = PCOLS * PROWS
		var pages: int = maxi(1, (items.size() + per - 1) / per)
		UITheme.draw_fit(self, UITheme.font_body, o + Vector2(16, H - 17), L.t("th_pick_hint"), HORIZONTAL_ALIGNMENT_CENTER, PCOLS * 44.0, 11, UITheme.TEXT_DIM)
		if pages > 1:
			UITheme.draw_fit(self, UITheme.font_bold, o + Vector2(16, H - 30), "%d / %d" % [pick_page + 1, pages], HORIZONTAL_ALIGNMENT_CENTER, PCOLS * 44.0, 12, UITheme.TEXT)
		var rx: float = o.x + 476.0
		var rw: float = W - 476.0 - 16.0
		draw_line(Vector2(rx - 12, o.y + 44), Vector2(rx - 12, o.y + H - 14), Color(UITheme.BORDER_HI, 0.3), 1.0)

		draw_set_transform(Vector2(rx, o.y + 38))
		UITheme.draw_inset(self, Vector2(rw, 60), TradeView.ACCENT)
		draw_set_transform(Vector2.ZERO)
		var chosen: Variant = selected()
		if chosen == null:
			UITheme.draw_fit(self, UITheme.font_title, Vector2(rx + 66, o.y + 64), L.t("th_sell_none"), HORIZONTAL_ALIGNMENT_LEFT, rw - 70, 14, UITheme.TEXT_DIM)
			UITheme.draw_fit(self, UITheme.font_body, Vector2(rx + 66, o.y + 84), L.t("th_sell_hint"), HORIZONTAL_ALIGNMENT_LEFT, rw - 70, 11, UITheme.TEXT_DIM)
		else:
			var nw: float = rw - 70 - (170.0 if chosen.has("pm") else 0.0)
			UITheme.draw_fit(self, UITheme.font_title, Vector2(rx + 66, o.y + 63), L.item_name(chosen) if not chosen.has("pm") else L.t("mat_" + str(chosen["rid"])), HORIZONTAL_ALIGNMENT_LEFT, nw, 15, UITheme.item_color(chosen).lightened(0.1))
			UITheme.draw_fit(self, UITheme.font_body, Vector2(rx + 66, o.y + 83), TradeView.sub_line(chosen) if not chosen.has("pm") else L.t("cur_have", [L.num_full(int(chosen["pm"]))]), HORIZONTAL_ALIGNMENT_LEFT, nw, 12, UITheme.TEXT_DIM)
			if chosen.has("pm"):
				UITheme.draw_fit(self, UITheme.caps_font(), Vector2(amount.position.x - 70, amount.position.y + 18), L.t("th_amount").to_upper(), HORIZONTAL_ALIGNMENT_RIGHT, 64, 10, Color(UITheme.TEXT_DIM, 0.95))
		var labs: Array = [[L.t("th_l_type"), 108], [L.t("th_l_dur"), 142], [L.t("th_l_cur"), 176], [L.t("th_start_bid") if type == "auc" else L.t("th_price"), 272]]
		if not TradeHouse.auctions_on:
			labs = [[L.t("th_l_dur"), 108], [L.t("th_l_cur"), 142], [L.t("th_price"), 272]]
		if type == "auc":
			labs.append([L.t("th_buyout"), 306])
		for lb: Array in labs:
			UITheme.draw_fit(self, UITheme.caps_font(), Vector2(rx, o.y + float(lb[1]) + 17), str(lb[0]).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 88, 10, Color(UITheme.TEXT_DIM, 0.95))

		var cr: = Rect2(rx, o.y + 208, rw, 58) if TradeHouse.auctions_on else Rect2(rx, o.y + 178, rw, 88)
		draw_set_transform(cr.position)
		UITheme.draw_inset(self, cr.size)
		draw_set_transform(Vector2.ZERO)
		var info: Dictionary = v.price if chosen != null and str(v.price.get("hk", "")) == TradeHouse.hist_key(chosen) and str(v.price.get("cur", "")) == cur else {}
		var rs: int = int(TradeView.RANGES[range_i][1])
		if chosen == null:
			UITheme.draw_fit(self, UITheme.font_body, Vector2(rx, cr.get_center().y + 5), L.t("th_chart_pick"), HORIZONTAL_ALIGNMENT_CENTER, rw, 12, UITheme.TEXT_DIM)
		else:
			var avg: int = int(info.get("avg", 0))
			UITheme.draw_fit(self, UITheme.font_body, Vector2(rx + 8, cr.position.y + 15), L.t("th_avg") if avg > 0 else L.t("th_avg_none"), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, UITheme.TEXT_DIM)
			if avg > 0:
				TradeView.draw_money(self, Vector2(rx + 14 + UITheme.font_body.get_string_size(L.t("th_avg"), HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x, cr.position.y + 15), avg, cur, 11, false, true)
			TradeView.draw_chart(self, Rect2(rx + 4, cr.position.y + 18, rw - 8, cr.size.y - 20), info, rs, cur)


		var err: String = error()
		var ey: float = o.y + 354.0
		if err != "" and not (err in ["th_pick", "th_need_price", "th_price_low"]):
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(rx, ey), L.t("err_" + err), HORIZONTAL_ALIGNMENT_LEFT, rw, 12, UITheme.BAD)
		elif v.msg != "" and v.msg_bad:
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(rx, ey), v.msg, HORIZONTAL_ALIGNMENT_LEFT, rw, 12, UITheme.BAD)
		var ds: Array = TradeHouse.durs(type)
		var fy: float = o.y + 374.0
		UITheme.draw_fit(self, UITheme.font_body, Vector2(rx, fy), L.t("th_fee_line", [int(ds[dur][1]) / 100, L.t("th_fee_of_start" if type == "auc" else "th_fee_of_price")]), HORIZONTAL_ALIGNMENT_LEFT, rw - 90, 12, UITheme.TEXT)
		if show_fee():
			TradeView.draw_money(self, Vector2(rx + rw, fy), fee(), cur, 14, true, false, UITheme.BAD.lightened(0.15))

		var hint: String = price_hint()
		if hint != "":
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(price.position.x + 2, price.position.y + price.size.y + 15), hint, HORIZONTAL_ALIGNMENT_LEFT, 280, 12, UITheme.BAD)


static func dur_name(s: int) -> String:
	if s % 86400 == 0 and s > 2 * 86400:
		return L.t("th_days", [s / 86400])
	return L.t("th_hours", [s / 3600])



static func digits_only(le: LineEdit, t: String) -> void :
	var d: = ""
	for c in t:
		if c >= "0" and c <= "9":
			d += c
	if d.length() > 15:
		d = d.substr(0, 15)
	if d != t:
		le.text = d
		le.caret_column = d.length()




class Chip extends Control:
	signal chosen(id: String)
	var id: = ""
	var icon: Texture2D
	var label: = ""
	var on: = false
	var _hover: = false

	func _init(_v: TradeView, cid: String, path: String) -> void :
		id = cid
		icon = Art.tex(path) if Art.has_tex(path) else null
		mouse_filter = Control.MOUSE_FILTER_STOP
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			chosen.emit(id)
			accept_event()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		var bg: Color = UITheme.BG_SLOT if on else (UITheme.BG_RAISED.lightened(0.06) if _hover else UITheme.BG_RAISED)
		draw_style_box(UITheme.box(bg, UITheme.GOLD if on else (UITheme.BORDER_HI if _hover else UITheme.BORDER), 1, 3), r)
		if on:
			var t0: = Color(UITheme.GOLD, 0.0)
			var t1: = Color(UITheme.GOLD, 0.16)
			UITheme.polyc(self, PackedVector2Array([Vector2(1, 1), Vector2(size.x - 1, 1), Vector2(size.x - 1, size.y - 1), Vector2(1, size.y - 1)]), PackedColorArray([t0, t0, t1, t1]))
			draw_rect(Rect2(6, size.y - 2, size.x - 12, 2), UITheme.GOLD)
		var f: Font = UITheme.font_bold
		var fs: = 12
		var iw: = 20.0 if icon != null else 0.0

		var room: float = size.x - 10.0 - iw - (4.0 if icon != null else 0.0)
		while fs > 9 and f.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > room:
			fs -= 1
		var tw: float = minf(room, f.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x)
		var x0: float = roundf((size.x - tw - iw - (4.0 if icon != null else 0.0)) * 0.5)
		if icon != null:
			var ts: = icon.get_size()
			var k: float = minf(iw / ts.x, iw / ts.y)
			var isz: = ts * k
			draw_texture_rect(icon, Rect2(x0 + (iw - isz.x) * 0.5, (size.y - isz.y) * 0.5, isz.x, isz.y), false, 
				Color.WHITE if on or _hover else Color(0.82, 0.79, 0.74))
		var col: Color = UITheme.GOLD if on else (UITheme.TEXT if _hover else UITheme.TEXT_DIM)
		UITheme.draw_fit(self, f, Vector2(x0 + iw + (4.0 if icon != null else 0.0), size.y * 0.5 + 4.5), label, HORIZONTAL_ALIGNMENT_LEFT, room, fs, col)




class StatPicker extends Control:
	signal picked(key: String)
	var view: TradeView
	var slot: = 0
	var chosen: = ""
	var _groups: Array = []
	var _hits: Array = []
	var _hover: = -1

	const GROUP_OF: = {"str": "attr", "dex": "attr", "int": "attr", "boss_bp": "vs", "vuln_bp": "vs", 
		"hp": "def", "hp_bp": "def", "armor_bp": "def", "mres": "def", "mres_bp": "def", "dodge_bp": "def", "critres_bp": "def", 
		"dr_bp": "def", "bigdr_bp": "def", "thorns": "def", "thorns_bp": "def", 
		"regen": "sus", "loh": "sus", "lok": "sus", "lodge": "sus", "mana": "sus", "manaregen": "sus", "mok": "sus", "moc": "sus", 
		"mcr_bp": "sus", "heal_bp": "sus", "shield_bp": "sus", "potheal_bp": "sus", "potcd_bp": "sus", "potions": "sus", "revive_bp": "sus", 
		"cdr_bp": "util", "move_bp": "util", "gf_bp": "util", "mf_bp": "util", "xp_bp": "util", "potion_bp": "util", "minion_bp": "util"}
	const COLUMNS: Array = [["attr", "dmg"], ["vs", "util"], ["def"], ["sus"]]
	const GROUP_COL: = {"attr": "e9b85a", "dmg": "ff8a6a", "vs": "ffb05a", "def": "7fb6ff", "sus": "7fd07a", "util": "c99cff"}

	func _init(v: TradeView) -> void :
		view = v
		mouse_filter = Control.MOUSE_FILTER_STOP
		z_index = 10

	func _group(k: String) -> String:
		if GROUP_OF.has(k):
			return str(GROUP_OF[k])
		if k.begins_with("res_"):
			return "def"
		if k.begins_with("vs_"):
			return "vs"
		return "dmg"

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseMotion:
			var h: = -1
			for i in _hits.size():
				if (_hits[i][0] as Rect2).has_point(ev.position):
					h = i
			if h != _hover:
				_hover = h
				mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if h >= 0 else Control.CURSOR_ARROW
				queue_redraw()
		elif ev is InputEventMouseButton and ev.pressed:
			if ev.button_index == MOUSE_BUTTON_LEFT:
				for hit: Array in _hits:
					if (hit[0] as Rect2).has_point(ev.position):
						if str(hit[1]) == "__close":
							visible = false
						else:
							picked.emit(str(hit[1]))
						break
			elif ev.button_index == MOUSE_BUTTON_RIGHT:
				visible = false
			accept_event()

	func _draw() -> void :
		_hits.clear()
		var r: = Rect2(Vector2.ZERO, size)
		draw_style_box(UITheme.box(Color(0.035, 0.04, 0.055, 0.98), Color(TradeView.ACCENT, 0.6), 1, 6), r)
		var tf: Font = UITheme.font_title
		var bf: Font = UITheme.font_bold
		UITheme.draw_fit(self, tf, Vector2(14, 24), L.t("th_f_pick", [slot + 1]).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, size.x * 0.5, 13, TradeView.ACCENT)

		var any_r: = Rect2(size.x - 196, 8, 150, 24)
		_chip(any_r, L.t("th_f_value"), Color("e0675a"), chosen == "", "")
		var x_r: = Rect2(size.x - 38, 8, 26, 24)
		_hits.append([x_r, "__close"])
		draw_style_box(UITheme.box(Color(0.1, 0.05, 0.05, 0.9) if _hover == _hits.size() - 1 else Color(0, 0, 0, 0.3), Color(UITheme.TEXT_DIM, 0.5), 1, 4), x_r)
		UITheme.draw_fit(self, bf, Vector2(x_r.position.x + 8, x_r.position.y + 17), "×", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, UITheme.TEXT)
		if _groups.is_empty():
			var by: = {}
			for k: String in view._stat_keys:
				var g: String = _group(k)
				if not by.has(g):
					by[g] = []
				by[g].append(k)
			_groups = [by]
		var by2: Dictionary = _groups[0]
		var cols: int = COLUMNS.size()
		var cw: float = (size.x - 28.0 - (cols - 1) * 12.0) / cols
		for ci in cols:
			var x: float = 14.0 + ci * (cw + 12.0)
			var y: float = 44.0
			for g: String in COLUMNS[ci]:
				var keys: Array = by2.get(g, [])
				if keys.is_empty():
					continue
				var gc: = Color(str(GROUP_COL[g]))
				UITheme.draw_fit(self, UITheme.caps_font(), Vector2(x, y + 11), L.t("th_g_" + g).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, cw, 10, gc)
				draw_line(Vector2(x, y + 15), Vector2(x + cw, y + 15), Color(gc, 0.3), 1.0)
				y += 20.0
				var hw: float = (cw - 4.0) * 0.5
				for i in keys.size():
					var cr: = Rect2(x + (i % 2) * (hw + 4.0), y + (i / 2) * 23.0, hw, 20)
					_chip(cr, view.stat_label(str(keys[i])), gc, str(keys[i]) == chosen, str(keys[i]))
				y += ((keys.size() + 1) / 2) * 23.0 + 8.0

	func _chip(cr: Rect2, txt: String, gc: Color, on: bool, key: String) -> void :
		_hits.append([cr, key])
		var hot: bool = _hover == _hits.size() - 1
		draw_style_box(UITheme.box(Color(gc, 0.28) if on else (Color(gc, 0.14) if hot else Color(1, 1, 1, 0.03)), Color(gc, 0.9) if on or hot else Color(gc, 0.22), 1, 4), cr)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(cr.position.x + 7, cr.position.y + cr.size.y * 0.5 + 4.5), txt, HORIZONTAL_ALIGNMENT_LEFT, cr.size.x - 12, 12, Color.WHITE if on else (UITheme.TEXT if hot else UITheme.TEXT.darkened(0.15)))
