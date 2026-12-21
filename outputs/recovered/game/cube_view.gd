class_name CubeView
extends Control




const W: = 900.0
const H: = 446.0
const COL_BASE: = Color("b48cff")
const COL_ULT: = Color("ff3b30")
static var ult_on: = false


static func col() -> Color:
	return COL_ULT if ult_on else COL_BASE
const RUNE: = Color("7ff0ff")
const LEFT_W: = 318.0
const TILE: = 46.0
const GAP: = 6.0
const ROW_GAP: = 14.0
const TIER_COLS: Array = ["ff5a4a", "ff9a3d", "c86bff", "4aa8ff", "5fd35f", "c9ced8"]

var sim: Sim
var send_fn: Callable
var ask_fn: Callable
var ask_card_fn: Callable
var err_fn: Callable
var busy_fn: Callable

var sel: = 1
var _wait_c: = -1
var _wait_t: = 0.0
var _wait_op: = ""
var _reveal_at: = -1.0
var _shown_ms: = 0
const OPEN_GUARD_MS: = 600
var _sig: = ""
var _list_sig: = ""

var _spin: CubeSpin
var _track: CubeTrack
var _stage_lbl: Label
var _card: Panel
var _card_head: Label
var _card_badge: Label
var _card_text: RichTextLabel
var _card_icon: TextureRect
var _state_lbl: Label
var _roll: CubeBtn
var _up: CubeBtn
var _info_btn: RoundBtn
var _reset_btn: ResetBtn
var _page_seen: = -1
var _pages: PageTabs
var _info: InfoOverlay
var _odds: OddsRow
var _list_head: Label
var _list: VBoxContainer
var _scroll: ScrollContainer


func _init() -> void :
	size = Vector2(W, H)
	custom_minimum_size = size
	mouse_filter = Control.MOUSE_FILTER_PASS


func _ready() -> void :
	var stage: = UiFx.Backdrop.new(CubeView.col())
	stage.size = Vector2(W, H)
	stage.focus = Vector2(0.17, 0.3)
	stage.glow = 0.35
	add_child(stage)


	_spin = CubeSpin.new()
	_spin.position = Vector2(0, 4)
	_spin.size = Vector2(LEFT_W, 196)
	add_child(_spin)
	_mini = MiniStrip.new()
	_mini.position = Vector2(14, 178)
	_mini.size = Vector2(LEFT_W - 28, 14)
	_mini.visible = false
	_mini.tooltip_text = L.t("cube_ult_mini_tip")
	add_child(_mini)
	_stage_lbl = UITheme.label("", 15, CubeView.col().lightened(0.35), true)
	_stage_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_stage_lbl.position = Vector2(0, 196)
	_stage_lbl.size = Vector2(LEFT_W, 22)
	add_child(_stage_lbl)

	_card = Panel.new()
	_card.position = Vector2(12, 224)
	_card.size = Vector2(LEFT_W - 24, 112)
	_card.add_theme_stylebox_override("panel", UITheme.box(Color(0.05, 0.03, 0.09, 0.85), Color(CubeView.col(), 0.55), 1, 4))
	add_child(_card)
	_card_icon = TextureRect.new()
	_card_icon.position = Vector2(10, 28)
	_card_icon.size = Vector2(34, 34)
	_card_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_card_icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_card.add_child(_card_icon)
	_card_head = UITheme.label("", 12, UITheme.TEXT_DIM)
	_card_head.position = Vector2(12, 6)
	_card_head.size = Vector2(LEFT_W - 40, 18)
	_card_head.clip_text = true
	_card.add_child(_card_head)
	_card_badge = UITheme.label("", 13, UITheme.TEXT, true)
	_card_badge.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_card_badge.position = Vector2(LEFT_W - 24 - 46, 6)
	_card_badge.size = Vector2(36, 20)
	_card.add_child(_card_badge)
	_card_text = RichTextLabel.new()
	_card_text.bbcode_enabled = true
	_card_text.fit_content = false
	_card_text.scroll_active = false
	_card_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_card_text.add_theme_font_override("normal_font", UITheme.font_body)
	_card_text.add_theme_font_override("bold_font", UITheme.font_bold)
	_card_text.add_theme_font_size_override("normal_font_size", 12)
	_card_text.add_theme_font_size_override("bold_font_size", 16)
	_card_text.position = Vector2(12, 26)
	_card_text.size = Vector2(LEFT_W - 48, 66)
	_card.add_child(_card_text)
	_state_lbl = UITheme.label("", 11, UITheme.TEXT_DIM)
	_state_lbl.position = Vector2(12, 90)
	_state_lbl.size = Vector2(LEFT_W - 48, 16)
	_state_lbl.clip_text = true
	_card.add_child(_state_lbl)

	var bw: float = (LEFT_W - 24 - 8) * 0.5
	_roll = CubeBtn.new(false)
	_roll.position = Vector2(12, 342)
	_roll.size = Vector2(bw, 52)
	_roll.pressed.connect(_on_roll)
	add_child(_roll)
	_up = CubeBtn.new(true)
	_up.position = Vector2(12 + bw + 8, 342)
	_up.size = Vector2(bw, 52)
	_up.pressed.connect(_on_up)
	add_child(_up)
	var have: = HaveRow.new()
	have.name = "have"
	have.position = Vector2(12, 402)
	have.size = Vector2(LEFT_W - 24, 36)
	add_child(have)

	_info_btn = RoundBtn.new()
	_info_btn.position = Vector2(12, 10)
	_info_btn.size = Vector2(28, 28)
	_info_btn.pressed.connect(_on_info)
	add_child(_info_btn)
	_pages = PageTabs.new()
	_pages.position = Vector2(46, 10)
	_pages.size = Vector2(108, 28)
	_pages.view = self
	add_child(_pages)
	_reset_btn = ResetBtn.new()
	_reset_btn.position = Vector2(LEFT_W - 12 - 146, 10)
	_reset_btn.size = Vector2(146, 28)
	_reset_btn.pressed.connect(_on_reset)
	add_child(_reset_btn)


	var x0: float = LEFT_W + 8
	_track = CubeTrack.new()
	_track.position = Vector2(x0, 6)
	_track.size = Vector2(10 * (TILE + GAP) - GAP, 10 + 3 * (TILE + ROW_GAP) - ROW_GAP)
	_track.picked.connect( func(stg: int) -> void :
		sel = stg
		Sfx.play("click")
		_sig = ""
		refresh())
	add_child(_track)
	var ty: float = 6 + 10 + 3 * (TILE + ROW_GAP) - ROW_GAP + 8
	_list_head = UITheme.label("", 13, CubeView.col().lightened(0.3), true)
	_list_head.position = Vector2(x0, ty)
	_list_head.size = Vector2(W - x0 - 12, 20)
	_list_head.clip_text = true
	add_child(_list_head)
	_odds = OddsRow.new()
	_odds.position = Vector2(x0, ty + 22)
	_odds.size = Vector2(W - x0 - 12, 22)
	add_child(_odds)
	_scroll = ScrollContainer.new()
	_scroll.position = Vector2(x0, ty + 50)
	_scroll.size = Vector2(W - x0 - 12, H - ty - 50 - 10)
	_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	var vb: VScrollBar = _scroll.get_v_scroll_bar()
	vb.custom_minimum_size = Vector2(8, 0)
	vb.add_theme_stylebox_override("scroll", UITheme.box(Color(0, 0, 0, 0.35), Color(0, 0, 0, 0), 0, 4))
	vb.add_theme_stylebox_override("grabber", UITheme.box(Color(CubeView.col(), 0.5), Color(0, 0, 0, 0), 0, 4))
	vb.add_theme_stylebox_override("grabber_highlight", UITheme.box(Color(CubeView.col(), 0.8), Color(0, 0, 0, 0), 0, 4))
	vb.add_theme_stylebox_override("grabber_pressed", UITheme.box(CubeView.col(), Color(0, 0, 0, 0), 0, 4))
	add_child(_scroll)
	_list = VBoxContainer.new()
	_list.add_theme_constant_override("separation", 0)
	_list.custom_minimum_size = Vector2(_scroll.size.x - 12, 0)
	_scroll.add_child(_list)
	_info = InfoOverlay.new()
	_info.size = Vector2(W, H)
	_info.visible = false
	add_child(_info)


func _mk_btn(pos: Vector2, sz: Vector2, main: bool) -> Button:
	var b: = Button.new()
	b.position = pos
	b.size = sz
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_override("font", UITheme.font_title if main else UITheme.font_bold)
	b.add_theme_font_size_override("font_size", 14)
	var c: Color = CubeView.col() if main else Color("8a7aa8")
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		b.add_theme_color_override(cname, c.lightened(0.5))
	b.add_theme_color_override("font_disabled_color", Color(UITheme.TEXT_DIM, 0.6))
	for sname: String in ["normal", "hover", "pressed", "disabled"]:
		var a: float = 0.32 if sname == "hover" else (0.1 if sname == "pressed" else (0.06 if sname == "disabled" else 0.2))
		b.add_theme_stylebox_override(sname, UITheme.box(Color(c, a), Color(c, 0.35 if sname == "disabled" else 0.9), 1, 4))
	return b


func _process(delta: float) -> void :
	if not is_visible_in_tree() or sim == null:
		return
	if _pages != null:
		_pages.sync(sim)
	if _wait_c >= 0:
		_wait_t += delta
		var c_now: int = int(sim.cube().get("c", 0))
		var waiting: bool = busy_fn.is_valid() and bool(busy_fn.call())
		if c_now != _wait_c and _reveal_at < 0.0:
			_reveal_at = maxf(_wait_t, 0.8)
		if _reveal_at >= 0.0 and _wait_t >= _reveal_at:
			_reveal()
		elif c_now == _wait_c and not waiting and _wait_t > 1.2:

			_wait_c = -1
			_reveal_at = -1.0
			_spin.calm()
			_sig = ""
			refresh()


func _reveal() -> void :
	_wait_c = -1
	_reveal_at = -1.0
	var lv: int = sim.cube_level()
	sel = maxi(1, lv)
	var e: Dictionary = sim.cube()["s"][lv - 1] if lv > 0 else {}
	_spin.settle(_entry_col(e))
	Sfx.play("upgrade_ok")
	_sig = ""
	refresh()
	_card.pivot_offset = _card.size * 0.5
	_card.scale = Vector2(1.08, 1.08)
	_card.modulate = Color(1.6, 1.4, 2.0)
	var tw: = create_tween()
	tw.set_parallel(true)
	tw.tween_property(_card, "scale", Vector2.ONE, 0.35).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(_card, "modulate", Color.WHITE, 0.5)


var _mini: MiniStrip


var _ascend: UltAscend = null


func _rebuild() -> void :
	for c: Node in get_children():
		if c == _ascend:
			continue
		remove_child(c)
		c.queue_free()
	_sig = ""
	_list_sig = ""
	_ready()
	refresh()


func rolling() -> bool:
	return _wait_c >= 0




func _notification(what: int) -> void :
	if what != NOTIFICATION_VISIBILITY_CHANGED or sim == null or _spin == null:
		return
	if is_visible_in_tree():
		_shown_ms = Time.get_ticks_msec()
	if _wait_c >= 0 and int(sim.cube().get("c", 0)) != _wait_c:
		_settle_quiet()


func _settle_quiet() -> void :
	_wait_c = -1
	_reveal_at = -1.0
	var lv: int = sim.cube_level()
	sel = maxi(1, lv)
	_spin.calm()
	_sig = ""
	refresh()



func _fresh() -> bool:
	return Time.get_ticks_msec() - _shown_ms < OPEN_GUARD_MS


func _start(op: String) -> void :
	_wait_c = int(sim.cube().get("c", 0))
	_wait_t = 0.0
	_wait_op = op
	_reveal_at = -1.0
	_spin.burst()
	var lv: int = sim.cube_level()
	var stage: int = lv + 1 if op == "up" else lv
	if op == "reset":
		send_fn.call({"a": "cube_reset", "n": lv})
	elif op == "ult":
		send_fn.call({"a": "cube_ult", "n": lv})
	else:
		send_fn.call({"a": "cube_up" if op == "up" else "cube_roll", "n": stage})
	_sig = ""
	refresh()


func _on_roll() -> void :
	if sim == null or _fresh() or rolling() or (busy_fn.is_valid() and bool(busy_fn.call())):
		return
	var err: String = sim.cube_error("roll")
	if err != "":
		Sfx.play("error")
		err_fn.call(err)
		return
	var lv: int = sim.cube_level()
	var e: Dictionary = sim.cube()["s"][lv - 1]

	var top: bool = (e.has("t") and int(e["t"]) <= 1) or (e.has("b") and int(e.get("r", 0)) >= Defs.Rarity.MYTHIC)
	if top:
		ask_fn.call(L.t("ask_cube_reroll", [_entry_short(e)]), L.t("cube_roll"), func() -> void :
			if sim != null and not rolling() and sim.cube_error("roll") == "":
				_start("roll"))
		return
	_start("roll")


func _on_up() -> void :
	if sim == null or _fresh() or rolling() or (busy_fn.is_valid() and bool(busy_fn.call())):
		return
	var lv: int = sim.cube_level()
	var err: String = "" if (lv >= CubeData.STAGES and not sim.cube_ult()) else sim.cube_error("up")
	if err != "":
		Sfx.play("error")
		err_fn.call(err)
		return
	if lv >= CubeData.STAGES and not sim.cube_ult():

		var uerr: String = sim.cube_error("ult")
		if uerr != "":
			Sfx.play("error")
			err_fn.call(uerr)
			return
		var ugo: = func() -> void :
			if sim != null and not rolling() and sim.cube_error("ult") == "" and sim.cube_level() == lv:
				_start("ult")
		if ask_card_fn.is_valid():
			ask_card_fn.call(CubeUltCard.new(), L.t("cube_ult_btn"), ugo)
		else:
			ask_fn.call(L.t("ask_cube_ult", [CubeData.ULT_UP_CUBES, L.num(CubeData.ULT_UP_GOLD)]), L.t("cube_ult_btn"), ugo)
		return
	if lv <= 0:
		_start("up")
		return
	var e: Dictionary = sim.cube()["s"][lv - 1]
	var go: = func() -> void :
		if sim != null and not rolling() and sim.cube_error("up") == "" and sim.cube_level() == lv:
			_start("up")
	if ask_card_fn.is_valid():
		ask_card_fn.call(CubeUnlockCard.new(lv, e, CubeData.cost(lv + 1)), L.t("cube_up", [lv + 1]), go)
	else:
		ask_fn.call(L.t("ask_cube_up", [lv + 1, lv, _entry_short(e)]), L.t("cube_up", [lv + 1]), go)



func _on_info() -> void :
	Sfx.play("click")
	_info.open()



func _on_reset() -> void :
	if sim == null or _fresh() or rolling() or (busy_fn.is_valid() and bool(busy_fn.call())):
		return
	var err: String = sim.cube_error("reset")
	if err != "":
		Sfx.play("error")
		err_fn.call(err)
		return
	var lv: int = sim.cube_level()
	var go: = func() -> void :
		if sim != null and not rolling() and sim.cube_error("reset") == "" and sim.cube_level() == lv:
			_start("reset")
	if ask_card_fn.is_valid():
		ask_card_fn.call(CubeResetCard.new(lv), L.t("cube_reset"), go)
	else:
		ask_fn.call(L.t("cube_reset_t") + "\n" + L.t("cube_reset_d", [lv]) + "\n" + L.t("cube_reset_warn"), L.t("cube_reset"), go)



static func entry_text(e: Dictionary) -> String:
	if e.has("b"):
		return L.x(str(BlessData.BLESSINGS.get(str(e["b"]), {}).get("name", "")))
	if e.has("k"):
		return "%s (T%d)" % [L.stat_line(str(e["k"]), int(e["v"])), int(e["t"])]
	return ""


func _entry_short(e: Dictionary) -> String:
	if e.has("b"):
		return L.x(str(BlessData.BLESSINGS.get(str(e["b"]), {}).get("name", "")))
	if e.has("k"):
		return "%s (T%d)" % [L.stat_line(str(e["k"]), int(e["v"])), int(e["t"])]
	return ""


static func _entry_col(e: Dictionary) -> Color:
	if e.has("u"):
		return UITheme.ULT
	if e.has("b"):
		return UITheme.RARITY[clampi(int(e.get("r", 2)), 0, Defs.Rarity.DIVINE)]
	if e.has("t"):
		return UITheme.GREATER if int(e["t"]) <= 0 else Color(str(TIER_COLS[clampi(int(e["t"]), 1, 5)]))
	return CubeView.col()


func refresh() -> void :
	if sim == null or _track == null:
		return
	if _ascend != null:
		return
	if sim.cube_page() != _page_seen:

		var first: bool = _page_seen < 0
		_page_seen = sim.cube_page()
		_sig = ""
		if sim.cube_ult() != ult_on:
			ult_on = sim.cube_ult()
			_rebuild()
			return
		if not first:
			sel = maxi(1, sim.cube_level())
	if sim.cube_ult() != ult_on:

		if sim.cube_ult() and is_visible_in_tree():
			_ascend = UltAscend.new()
			_ascend.name = "ascend"
			_ascend.size = Vector2(W, H)
			_ascend.turn.connect( func() -> void :
				ult_on = true
				_rebuild()
				move_child(_ascend, get_child_count() - 1))
			_ascend.done.connect( func() -> void :
				_ascend.queue_free()
				_ascend = null
				_sig = ""
				refresh())
			add_child(_ascend)
			Sfx.play("upgrade_ok")
			return
		ult_on = sim.cube_ult()
		_rebuild()
		return
	_track.base = CubeData.STAGES if ult_on else 0
	if _mini != null:
		_mini.visible = ult_on
		_mini.entries = sim.cube()["s"]
		_mini.queue_redraw()
	var c: Dictionary = sim.cube()
	var lv: int = int(c["lv"])
	var mx: int = CubeData.ULT_STAGES if sim.cube_ult() else CubeData.STAGES
	sel = clampi(sel, 31 if sim.cube_ult() else 1, mx)
	var sig: String = "%d|%d|%d|%d|%d|%s|%s|%d|%d" % [lv, int(c.get("c", 0)), sel, sim.mat(CubeData.MAT), int(sim.st["hero"]["gold"]), str(rolling()), L.lang, sim.mat(CubeData.ULT_MAT), sim.cube_page()]
	_track.entries = c["s"]
	_track.lv = lv
	_track.sel = sel
	_track.rolling = rolling()
	_spin.stage = lv
	var have: HaveRow = get_node("have")
	have.taz = sim.mat(CubeData.MAT)
	have.gold = int(sim.st["hero"]["gold"])
	have.ult = sim.mat(CubeData.ULT_MAT) if (sim.cube_ult() or lv >= CubeData.STAGES) else -1
	if sig == _sig:
		return
	_sig = sig
	_track.queue_redraw()
	have.queue_redraw()
	_stage_lbl.text = (L.t("cube_ult_stage_of", [lv - CubeData.STAGES, CubeData.STAGES]) if sim.cube_ult() else L.t("cube_stage_of", [lv, CubeData.STAGES])) if lv > 0 else L.t("cube_start")


	var e: Dictionary = c["s"][sel - 1] if sel <= lv else {}
	_card_head.text = L.t("cube_stage", [sel]) + ("  ·  " + L.t("cube_charm_stage") if CubeData.is_charm_stage(sel) else "")
	_card_icon.visible = false
	_card_badge.text = ""
	_card_badge.remove_theme_stylebox_override("normal")
	if rolling():
		_card_text.text = "[center][color=#%s]%s[/color][/center]" % [CubeView.col().lightened(0.3).to_html(false), L.t("cube_rolling")]
		_state_lbl.text = ""
	elif e.has("k"):
		var tc: Color = _entry_col(e)
		_card_text.text = "[b][color=#%s]%s[/color][/b]" % [tc.lightened(0.15).to_html(false), L.stat_line(str(e["k"]), int(e["v"]))]
		_card_badge.text = "T%d" % int(e["t"])
		_card_badge.add_theme_color_override("font_color", tc)
		_card_badge.add_theme_stylebox_override("normal", UITheme.box(Color(tc, 0.16), tc, 1, 3))
	elif e.has("b"):
		var bd: Dictionary = BlessData.BLESSINGS.get(str(e["b"]), {})
		var rc: Color = _entry_col(e)
		_card_icon.visible = true
		_card_icon.texture = Art.tex("icons/bless/" + str(e["b"]))
		_card_text.position.x = 52
		_card_text.size.x = LEFT_W - 24 - 60
		_card_text.text = "[b][color=#%s]%s[/color][/b]\n[color=#d8cfe6]%s[/color]" % [rc.lightened(0.2).to_html(false), L.x(str(bd.get("name", ""))), L.uq_desc(bd)]
	else:
		_card_text.text = "[color=#9a90aa]%s[/color]" % (L.t("cube_next") if sel == lv + 1 else L.t("cube_later", [sel]))
	if not e.has("b"):
		_card_text.position.x = 12
		_card_text.size.x = LEFT_W - 48

	_card_text.size.y = 80.0 if e.has("b") else 66.0
	if not rolling() and e.has("b"):
		_card_head.text += "  ·  " + (L.t("cube_fixed") if sel < lv else L.t("cube_open"))
		_state_lbl.text = ""
	elif not rolling():
		if sel < lv:
			_state_lbl.text = L.t("cube_fixed")
			_state_lbl.add_theme_color_override("font_color", UITheme.TEXT_DIM)
		elif sel == lv:
			_state_lbl.text = L.t("cube_open")
			_state_lbl.add_theme_color_override("font_color", CubeView.col().lightened(0.3))
		else:
			_state_lbl.text = ""
	_card_text.add_theme_font_size_override("normal_font_size", 11 if e.has("b") else 12)


	var busy: bool = rolling() or (busy_fn.is_valid() and bool(busy_fn.call()))
	_roll.title = L.t("cube_roll")
	_roll.disabled = lv <= 0 or busy
	_roll.tooltip_text = L.t("cube_roll_tip", [lv]) if lv > 0 else ""
	_roll.set_cost(CubeData.cost(lv) if lv > 0 else {}, sim)
	if lv >= CubeData.STAGES and not sim.cube_ult():

		_up.title = L.t("cube_ult_btn")
		_up.disabled = busy
		_up.set_cost({CubeData.ULT_MAT: CubeData.ULT_UP_CUBES, "gold": CubeData.ULT_UP_GOLD}, sim)
		_up.tooltip_text = L.t("cube_ult_tip")
	elif lv >= (CubeData.ULT_STAGES if sim.cube_ult() else CubeData.STAGES):
		_up.title = L.t("cube_maxed")
		_up.disabled = true
		_up.set_cost({}, sim)
	else:
		_up.title = L.t("cube_up", [lv + 1])
		_up.disabled = busy
		_up.set_cost(CubeData.cost(lv + 1), sim)
	_reset_btn.title = L.t("cube_reset")
	_reset_btn.ready_ok = sim.cube_error("reset") == ""
	_reset_btn.disabled = busy
	_reset_btn.tooltip_text = L.t("cube_ult_reset_tip", [CubeData.ULT_RESET_CUBES]) if ult_on else L.t("cube_reset_tip", [CubeData.RESET_TAZ, CubeData.RESET_MIN])
	_reset_btn.queue_redraw()
	_info_btn.tooltip_text = L.t("cube_ult_info" if ult_on else "cube_info")

	_refresh_list(sel)


static func _fit(b: Button, fs: int) -> void :
	var f: Font = b.get_theme_font("font")
	var w: float = f.get_string_size(b.text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var room: float = b.size.x - 14.0
	b.add_theme_font_size_override("font_size", fs if w <= room else maxi(10, int(floor(fs * room / maxf(1.0, w)))))



func _refresh_list(stage: int) -> void :
	var cls: String = str(sim.st["hero"]["cls"])
	var lsig: String = "%d|%s|%s" % [stage, cls, L.lang]
	if lsig == _list_sig:
		return
	_list_sig = lsig
	for ch in _list.get_children():
		_list.remove_child(ch)
		ch.queue_free()
	_scroll.scroll_vertical = 0
	if CubeData.is_charm_stage(stage):
		var rar: int = int(CubeData.CHARM_STAGES[stage])
		var rars: Array = [Defs.Rarity.MYTHIC, Defs.Rarity.DIVINE] if rar == -1 else ([Defs.Rarity.DIVINE] if rar == -2 else [rar])
		_list_head.text = L.t("cube_list_charms", [stage])
		_odds.chips = []
		if rar == -2:

			_odds.chips = [[L.t("rar_divine"), "%d%%" % CubeData.ULT_PRIMAL_PCT, UITheme.RARITY[Defs.Rarity.DIVINE]], 
				[L.t("rar_ultimate"), "%d%%" % (100 - CubeData.ULT_PRIMAL_PCT), UITheme.ULT]]
			for ubid: String in CubeData.charm_pool(Defs.Rarity.DIVINE, cls, true):
				_list.add_child(_charm_row(ubid, Defs.Rarity.DIVINE))
		elif rar < 0:
			_odds.chips = [[L.t("rar_mythic"), "%d%%" % (100 - CubeData.PRIMAL_PCT), UITheme.RARITY[Defs.Rarity.MYTHIC]], 
				[L.t("rar_divine"), "%d%%" % CubeData.PRIMAL_PCT, UITheme.RARITY[Defs.Rarity.DIVINE]]]
		else:
			_odds.chips = [[L.t("rar_" + Defs.RARITY_KEYS[rar]), "100%", UITheme.RARITY[rar]]]
		_odds.note = L.t("cube_charm_once")
		_odds.queue_redraw()
		for r: int in rars:
			for bid: String in CubeData.charm_pool(r, cls):
				_list.add_child(_charm_row(bid, r))
		return
	_list_head.text = L.t("cube_list_stats", [stage])
	var w: Array = CubeData.tier_weights(stage)
	var chips: Array = []
	for t in 6:
		if int(w[t]) > 0:
			var pc: float = int(w[t]) / 10.0
			chips.append(["T%d" % t, (("%.1f" % pc).trim_suffix(".0") + "%"), Color(str(TIER_COLS[t]))])
	_odds.chips = chips
	_odds.note = ""
	_odds.queue_redraw()
	var rows: Array = []
	for pk: String in CubeData.stat_pool(cls):
		var keys: Array = []
		if pk == "edmg":
			for dt: Variant in CubeData.edmg_types(cls):
				keys.append("dmg_%s_bp" % str(dt))
		else:
			keys.append(Items._stat_key(pk, cls))
		var sp: Array = CubeData.value_span(pk, stage)
		for k: String in keys:
			rows.append([k, sp])
	var order: Array = L.ITEM_LINE_ORDER
	rows.sort_custom( func(a: Array, b: Array) -> bool:
		var ia: int = order.find(str(a[0]))
		var ib: int = order.find(str(b[0]))
		return (ia if ia >= 0 else 999) < (ib if ib >= 0 else 999))
	for r2: Array in rows:
		_list.add_child(_stat_row(str(r2[0]), r2[1]))



static func range_line(key: String, lo: int, hi: int) -> String:
	var a: String = L.stat_num(key, lo)
	var b: String = L.stat_num(key, hi)
	var r: String = a if a == b else "%s ~ %s" % [a, b]
	if key == "aspd_bp":
		r = "+" + r
	return L.t("a_" + key, [r])


func _stat_row(key: String, sp: Array) -> Control:
	var row: = ValRow.new()
	row.odd = _list.get_child_count() % 2 == 1
	row.name_t = L.stat_name(key)
	var a: String = L.stat_num(key, int(sp[0]))
	var b: String = L.stat_num(key, int(sp[1]))
	var unit: String = "%" if key.ends_with("_bp") else ""
	row.val_t = ("+" if not a.begins_with("-") else "") + (a + unit if a == b else "%s ~ %s%s" % [a, b, unit])
	row.tooltip_text = range_line(key, int(sp[0]), int(sp[1]))
	return row


func _charm_row(bid: String, rar: int) -> Control:
	var bd: Dictionary = BlessData.BLESSINGS[bid]
	var row: = ValRow.new()
	row.odd = _list.get_child_count() % 2 == 1
	row.icon = Art.tex("icons/bless/" + bid)
	row.name_t = L.x(str(bd.get("name", "")))
	row.name_col = UITheme.ULT if bool(bd.get("ult", false)) else UITheme.RARITY[clampi(rar, 0, Defs.Rarity.DIVINE)]
	row.desc_t = L.uq_desc(bd)
	row.tooltip_text = row.desc_t
	return row





class CubeSpin:
	extends Control
	var yaw: = 0.7
	var spin: = 0.0
	var flash: = -1.0
	var tint: = _col()
	var stage: = 0
	var red: = -1
	var _t: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _red() -> bool:
		return CubeView.ult_on if red < 0 else red == 1

	func _col() -> Color:
		return CubeView.COL_ULT if _red() else CubeView.COL_BASE

	func burst() -> void :
		spin = 9.0
		tint = _col()

	func calm() -> void :
		spin = minf(spin, 1.0)

	func settle(col: Color) -> void :
		spin = minf(spin, 2.5)
		flash = 0.0
		tint = col

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		_t += delta
		yaw += delta * (0.45 + spin)
		if spin > 0.0 and flash < 0.0 and spin < 8.95:
			spin = maxf(0.0, spin - delta * 2.0)
		elif spin >= 8.95:
			spin = 8.94
		if flash >= 0.0:
			flash += delta
			spin = maxf(0.0, spin - delta * 4.0)
			if flash > 1.3:
				flash = -1.0
		queue_redraw()

	func _rot(v: Vector3, pitch: float) -> Vector3:
		var cy: float = cos(yaw)
		var sy: float = sin(yaw)
		var x: float = v.x * cy + v.z * sy
		var z: float = - v.x * sy + v.z * cy
		var cp: float = cos(pitch)
		var sp: float = sin(pitch)
		return Vector3(x, v.y * cp - z * sp, v.y * sp + z * cp)

	func _draw() -> void :
		var c: = Vector2(size.x * 0.5, size.y * 0.5 + 4.0 + sin(_t * 1.5) * 3.0)
		var s: float = minf(size.x, size.y) * 0.205
		var fl_k: float = (1.0 - flash / 1.3) if flash >= 0.0 else 0.0
		var glow_c: Color = _col().lerp(tint, minf(1.0, fl_k * 1.5))
		UiFx.glow_at(self, c, s * 2.6, Color(glow_c, 0.2 + 0.06 * sin(_t * 2.0) + 0.2 * fl_k))

		draw_set_transform(c + Vector2(0, s * 1.75), 0.0, Vector2(1.0, 0.28))
		draw_circle(Vector2.ZERO, s * 1.1, Color(0, 0, 0, 0.35))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

		for i in 12:
			var a: float = _t * (0.5 + spin * 0.15) + i * TAU / 12.0
			var rr: float = s * (1.75 + 0.18 * sin(_t * 1.3 + i))
			var p: = c + Vector2(cos(a) * rr, sin(a) * rr * 0.38 + sin(_t * 2.0 + i) * 6.0)
			var al: float = 0.35 + 0.35 * sin(_t * 3.0 + i * 1.7)
			draw_rect(Rect2(p - Vector2(1.5, 1.5), Vector2(3, 3)), Color((Color("ffb347") if _red() else RUNE) if i % 3 == 0 else _col().lightened(0.3), al))
		if flash >= 0.0:

			var k: float = flash / 1.3
			var up: float = minf(1.0, k * 6.0)
			var fade: float = up * (1.0 - k) * (1.0 - k)
			UiFx.glow_at(self, c, s * 2.3, Color(tint, 0.6 * fade))
			UiFx.glow_at(self, c, s * 1.5, Color(tint.lightened(0.3), 0.45 * fade))
		var pitch: float = 0.5 + 0.06 * sin(_t * 0.7)
		var verts: Array = []
		for k in 8:
			var v: = Vector3(-1.0 if k & 1 == 0 else 1.0, -1.0 if k & 2 == 0 else 1.0, -1.0 if k & 4 == 0 else 1.0)
			verts.append(_rot(v, pitch))
		var faces: Array = [[[0, 2, 6, 4], Vector3(-1, 0, 0)], [[1, 5, 7, 3], Vector3(1, 0, 0)], [[0, 4, 5, 1], Vector3(0, -1, 0)], 
			[[2, 3, 7, 6], Vector3(0, 1, 0)], [[0, 1, 3, 2], Vector3(0, 0, -1)], [[4, 6, 7, 5], Vector3(0, 0, 1)]]
		var light: = Vector3(-0.45, -0.75, -0.5).normalized()
		var vis: Array = []
		for f: Array in faces:
			var n: Vector3 = _rot(f[1], pitch)
			if n.z < -0.02:
				var zsum: = 0.0
				for idx: int in f[0]:
					zsum += (verts[idx] as Vector3).z
				vis.append([f[0], n, zsum])
		vis.sort_custom( func(a: Array, b: Array) -> bool: return float(a[2]) > float(b[2]))
		var proj: = func(v: Vector3) -> Vector2:
			var k: float = 5.0 / (5.0 + v.z)
			return c + Vector2(v.x, v.y) * s * k

		var dark: = Color("2a0608") if _red() else Color("2a1652")
		var lite: = Color("e07a6e") if _red() else Color("d6bcff")
		for f2: Array in vis:
			var pts: = PackedVector2Array()
			for idx2: int in f2[0]:
				pts.append(proj.call(verts[idx2]))
			var lam: float = clampf((f2[1] as Vector3).dot( - light), 0.0, 1.0)
			var fc: Color = dark.lerp(lite, 0.18 + 0.62 * lam)
			if flash >= 0.0:
				var fk: float = maxf(0.0, 1.0 - flash / 1.3)
				fc = fc.lerp(tint, fk * fk * 0.35)
			UITheme.poly(self, pts, fc)

			var rune_a: float = 0.55 + 0.3 * sin(_t * 2.2 + lam * 4.0) + (0.4 if flash >= 0.0 else 0.0)
			var rc: = Color(Color("ffb347") if _red() else RUNE, clampf(rune_a, 0.0, 1.0))
			var q: = func(u: float, w: float) -> Vector2:
				var a2: Vector2 = pts[0].lerp(pts[1], u)
				var b2: Vector2 = pts[3].lerp(pts[2], u)
				return a2.lerp(b2, w)

			var inner: = PackedVector2Array([q.call(0.2, 0.2), q.call(0.8, 0.2), q.call(0.8, 0.8), q.call(0.2, 0.8), q.call(0.2, 0.2)])
			draw_polyline(inner, Color(rc, rc.a * 0.45), 1.3, true)
			var dia: = PackedVector2Array([q.call(0.5, 0.32), q.call(0.68, 0.5), q.call(0.5, 0.68), q.call(0.32, 0.5)])
			UITheme.poly(self, dia, Color(rc, rc.a * 0.35))
			dia.append(dia[0])
			draw_polyline(dia, rc, 2.0, true)
			draw_circle(q.call(0.5, 0.5), 2.2, Color(Color.WHITE, rc.a))
			for tk: Array in [[0.5, 0.2, 0.5, 0.29], [0.5, 0.8, 0.5, 0.71], [0.2, 0.5, 0.29, 0.5], [0.8, 0.5, 0.71, 0.5]]:
				draw_line(q.call(tk[0], tk[1]), q.call(tk[2], tk[3]), rc, 2.0, true)
			var closed: = pts.duplicate()
			closed.append(pts[0])
			var ek: float = 0.0
			if flash >= 0.0:
				ek = maxf(0.0, 1.0 - flash / 1.3)
			draw_polyline(closed, Color((Color("ffb347") if _red() else RUNE).lerp(tint, ek), 0.25 + 0.5 * ek), 5.0, true)
			draw_polyline(closed, Color(lite.lightened(0.3).lerp(tint.lightened(0.45), ek), 0.9), 1.6, true)



class CubeTrack:
	extends Control
	signal picked(stage: int)
	var base: = 0
	var entries: Array = []
	var lv: = 0
	var sel: = 1
	var rolling: = false
	var _t: = 0.0
	var _hover: = -1

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP
		tooltip_text = " "

	func _process(delta: float) -> void :
		if is_visible_in_tree():
			_t += delta
			queue_redraw()

	func _rect(i: int) -> Rect2:
		return Rect2((i % 10) * (TILE + GAP), 10 + (i / 10) * (TILE + ROW_GAP), TILE, TILE)

	func _at(p: Vector2) -> int:
		for i in CubeData.STAGES:
			if _rect(i).has_point(p):
				return i
		return -1

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseMotion:
			var h: int = _at((ev as InputEventMouseMotion).position)
			if h != _hover:
				_hover = h
		elif ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and (ev as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
			var i: int = _at((ev as InputEventMouseButton).position)
			if i >= 0:
				picked.emit(base + i + 1)

	func _notification(what: int) -> void :
		if what == NOTIFICATION_MOUSE_EXIT:
			_hover = -1

	func _get_tooltip(at: Vector2) -> String:
		var i: int = _at(at)
		if i < 0:
			return ""
		var stage: int = base + i + 1
		var head: String = L.t("cube_stage", [stage])
		if base + i < entries.size():
			var e: Dictionary = entries[base + i]
			var body: String = ""
			if e.has("b"):
				body = L.x(str(BlessData.BLESSINGS.get(str(e["b"]), {}).get("name", "")))
			elif e.has("k"):
				body = "%s  (T%d)" % [L.stat_line(str(e["k"]), int(e["v"])), int(e["t"])]
			return "%s\n%s\n%s" % [head, body, L.t("cube_fixed") if stage < lv else L.t("cube_open")]
		return "%s\n%s" % [head, L.t("cube_next") if stage == lv + 1 else L.t("cube_later", [stage])]

	func _draw() -> void :
		var pulse: float = 0.5 + 0.5 * sin(_t * 3.0)
		var here: int = lv if lv > 0 else 1
		for i in CubeData.STAGES:
			var stage: int = base + i + 1
			var r: Rect2 = _rect(i)
			var has: bool = base + i < entries.size()
			var e: Dictionary = entries[base + i] if has else {}
			var col: Color = CubeView._entry_col(e) if has else Color(CubeView.col(), 0.5)
			var charm: bool = CubeData.is_charm_stage(stage)
			var is_here: bool = stage == here
			var is_next: bool = stage == lv + 1 and lv > 0
			var future: bool = not has and not is_here and not is_next
			var bg: = Color(0.03, 0.02, 0.05, 0.9)
			var border: = Color(UITheme.BORDER, 0.35)
			if has:
				bg = Color(col.darkened(0.72), 0.95)
				border = Color(col, 0.7)
			if is_here:

				UiFx.glow_at(self, r.get_center(), TILE * 1.5, Color(CubeView.col(), 0.45 + 0.25 * pulse))
				r = r.grow(3)
				draw_style_box(UITheme.box(Color(0, 0, 0, 0), Color(CubeView.col().lightened(0.4), 0.5 + 0.4 * pulse), 2, 7), r.grow(3 + 2 * pulse))
				bg = Color(CubeView.col().darkened(0.45), 1.0)
				border = Color.WHITE
			elif is_next:
				border = Color(CubeView.col(), 0.4 + 0.35 * pulse)
			if stage == sel and not is_here:
				draw_style_box(UITheme.box(Color(0, 0, 0, 0), Color(1, 1, 1, 0.85), 2, 5), r.grow(3))
			draw_style_box(UITheme.box(bg, border, 3 if is_here else (2 if is_next else 1), 4), r)
			if i == _hover:
				draw_rect(r.grow(-2), Color(1, 1, 1, 0.07))
			if charm:
				if has and e.has("b"):
					draw_texture_rect(Art.tex("icons/bless/" + str(e["b"])), Rect2(r.position + Vector2(7, 6), Vector2(32, 32)), false)
				else:
					var cc: Color = UITheme.ULT if stage == 60 else (UITheme.RARITY[Defs.Rarity.MYTHIC] if stage == 30 else UITheme.RARITY[int(CubeData.CHARM_STAGES[stage])])
					CubeView.draw_gem(self, r.get_center() + Vector2(0, 2), 10.0, Color(cc, 0.3 if future else 0.85))
			elif has and e.has("t"):
				CubeView.draw_facet(self, r.get_center() + Vector2(0, -2), 10.5, col, pulse if int(e["t"]) == 0 else 0.0)
				CubeView.draw_tier(self, Rect2(r.position.x + (r.size.x - 24) * 0.5, r.end.y - 15, 24, 12), int(e["t"]), 10, pulse)
			elif (is_next or (is_here and not has)):

				var pc: Color = Color(CubeView.col().lightened(0.3), 0.55 + 0.4 * pulse)
				var c: Vector2 = r.get_center() + Vector2(0, 3)
				draw_line(c + Vector2(-8, 0), c + Vector2(8, 0), pc, 3.0, true)
				draw_line(c + Vector2(0, -8), c + Vector2(0, 8), pc, 3.0, true)
			UITheme.draw_fit(self, UITheme.font_bold, r.position + Vector2(4, 12), str(stage), HORIZONTAL_ALIGNMENT_LEFT, TILE - 8, 10, 
				Color(Color.WHITE, 0.95) if is_here else Color(UITheme.TEXT_DIM, 0.3 if future else 0.85))
			if has and stage < lv:
				CubeView.draw_lock(self, Vector2(r.end.x - 9, r.position.y + 11), Color(UITheme.TEXT_DIM, 0.85))
			if rolling and is_here:
				draw_rect(r.grow(-3), Color(CubeView.col(), 0.15 + 0.15 * pulse))
			if is_here:
				var ax: float = r.get_center().x
				var ay: float = r.position.y - 4.0 - 2.0 * pulse
				var tri: = PackedVector2Array([Vector2(ax - 8, ay - 9), Vector2(ax + 8, ay - 9), Vector2(ax, ay)])
				UITheme.poly(self, tri, Color.WHITE)
				tri.append(tri[0])
				draw_polyline(tri, CubeView.col().darkened(0.3), 1.5, true)



static func draw_facet(ci: CanvasItem, c: Vector2, r: float, col: Color, glow: float = 0.0) -> void :
	if glow > 0.0:
		UiFx.glow_at(ci, c, r * 2.6, Color(col, 0.25 + 0.25 * glow))
	var pts: = PackedVector2Array()
	for k in 6:
		var a: float = - PI / 2.0 + k * TAU / 6.0
		pts.append(c + Vector2(cos(a), sin(a)) * r)
	UITheme.poly(ci, pts, col.darkened(0.35))

	var inner: = PackedVector2Array()
	for k in 6:
		var a2: float = - PI / 2.0 + k * TAU / 6.0
		inner.append(c + Vector2(cos(a2), sin(a2)) * r * 0.5)
	for k in 6:
		var f: = PackedVector2Array([pts[k], pts[(k + 1) % 6], inner[(k + 1) % 6], inner[k]])
		var lit: float = [0.55, 0.35, 0.05, -0.15, 0.0, 0.3][k]
		UITheme.poly(ci, f, col.lightened(lit) if lit >= 0.0 else col.darkened( - lit))
	UITheme.poly(ci, inner, col.lightened(0.25))
	var closed: = pts.duplicate()
	closed.append(pts[0])
	ci.draw_polyline(closed, Color(col.darkened(0.6), 0.95), 1.2, true)
	ci.draw_circle(c + Vector2( - r * 0.22, - r * 0.3), maxf(1.2, r * 0.12), Color(1, 1, 1, 0.85))



static func draw_tier(ci: CanvasItem, br: Rect2, t: int, fs: int = 11, k: float = 0.0) -> void :
	var tc: Color = UITheme.GREATER if t <= 0 else Color(str(TIER_COLS[clampi(t, 1, 5)]))
	ci.draw_rect(br, Color(0.02, 0.015, 0.03, 0.85))
	ci.draw_rect(br, Color(tc, (0.18 + 0.25 * k) if t <= 0 else 0.16))
	ci.draw_rect(br, Color(tc.lerp(Color.WHITE, 0.3 * k) if t <= 0 else tc, 0.8), false, 1.0)
	var tt: = "T%d" % t
	var tw: float = UITheme.font_bold.get_string_size(tt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	UITheme.draw_fit(ci, UITheme.font_bold, Vector2(br.position.x + (br.size.x - tw) * 0.5, br.position.y + br.size.y * 0.5 + fs * 0.36), tt, 
		HORIZONTAL_ALIGNMENT_LEFT, -1, fs, tc.lightened(0.2 + (0.3 * k if t <= 0 else 0.0)))



static func draw_gem(ci: CanvasItem, c: Vector2, r: float, col: Color) -> void :
	var pts: = PackedVector2Array([c + Vector2(0, - r), c + Vector2(r * 0.8, 0), c + Vector2(0, r), c + Vector2( - r * 0.8, 0)])
	UITheme.poly(ci, pts, Color(col, col.a * 0.45))
	var closed: = pts.duplicate()
	closed.append(pts[0])
	ci.draw_polyline(closed, col, 1.5, true)



static func draw_lock(ci: CanvasItem, c: Vector2, col: Color) -> void :
	ci.draw_arc(c + Vector2(0, -3), 3.0, PI, TAU, 10, col, 1.4, true)
	ci.draw_rect(Rect2(c + Vector2(-4, -2), Vector2(8, 6)), col)



class CubeBtn:
	extends Button
	var title: = ""
	var ult_n: = 0
	var main: = false
	var taz: = 0
	var gold: = 0
	var ok_taz: = true
	var ok_gold: = true

	func _init(is_main: bool) -> void :
		main = is_main
		focus_mode = Control.FOCUS_NONE
		text = ""
		var c: Color = CubeView.col() if main else Color("8f80b0")
		for sname: String in ["normal", "hover", "pressed", "disabled"]:
			var a: float = 0.34 if sname == "hover" else (0.12 if sname == "pressed" else (0.05 if sname == "disabled" else 0.22))
			var sb: StyleBoxFlat = UITheme.box(Color(c.darkened(0.35), a + 0.25), Color(c, 0.3 if sname == "disabled" else (1.0 if sname == "hover" else 0.85)), 1, 5)
			sb.shadow_color = Color(0, 0, 0, 0.35)
			sb.shadow_size = 3
			add_theme_stylebox_override(sname, sb)
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func set_cost(c: Dictionary, sim: Sim) -> void :

		ult_n = int(c.get(CubeData.ULT_MAT, 0))
		taz = ult_n if ult_n > 0 else int(c.get(CubeData.MAT, 0))
		gold = int(c.get("gold", 0))
		ok_taz = sim.mat(CubeData.ULT_MAT if ult_n > 0 else CubeData.MAT) >= taz
		ok_gold = int(sim.st["hero"]["gold"]) >= gold
		queue_redraw()

	func _draw() -> void :
		var dim: float = 0.45 if disabled else 1.0
		var tc: Color = (CubeView.col().lightened(0.55) if main else Color("e2dbf0"))
		var f: Font = UITheme.font_title if main else UITheme.font_bold
		var fs: int = 14
		var w: float = f.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		if w > size.x - 12:
			fs = maxi(10, int(floor(fs * (size.x - 12) / maxf(1.0, w))))
		var ty: float = 20.0 if taz > 0 else size.y * 0.5 + 5.0
		UITheme.draw_fit(self, f, Vector2(4, ty), title, HORIZONTAL_ALIGNMENT_CENTER, size.x - 8, fs, Color(tc, dim))
		if taz <= 0:
			return
		draw_line(Vector2(14, 27), Vector2(size.x - 14, 27), Color(1, 1, 1, 0.08 * dim), 1.0)
		var t1: String = L.num(taz)
		var t2: String = L.short(gold) if gold >= 1000000 else L.num(gold)
		var bf: Font = UITheme.font_bold
		var w1: float = bf.get_string_size(t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		var w2: float = bf.get_string_size(t2, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		var total: float = 16 + 3 + w1 + 14 + 16 + 3 + w2
		var x: float = (size.x - total) * 0.5
		draw_texture_rect(Art.tex("icons/ui/mat_ult_cube" if ult_n > 0 else "icons/ui/mat_cube_taz"), Rect2(x, 31, 16, 16), false, Color(1, 1, 1, dim))
		x += 19
		UITheme.draw_fit(self, bf, Vector2(x, 44), t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(UITheme.TEXT if ok_taz else UITheme.BAD, dim))
		x += w1 + 14
		draw_texture_rect(Art.tex("icons/ui/gold"), Rect2(x, 31, 16, 16), false, Color(1, 1, 1, dim))
		x += 19
		UITheme.draw_fit(self, bf, Vector2(x, 44), t2, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(UITheme.GOLD if ok_gold else UITheme.BAD, dim))



class HaveRow:
	extends Control
	var taz: = 0
	var gold: = 0
	var ult: = -1

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _pill(r: Rect2, icon: String, txt: String, col: Color) -> void :
		draw_style_box(UITheme.box(Color(0.02, 0.015, 0.035, 0.9), Color(col, 0.45), 1, 12), r)
		draw_texture_rect(Art.tex(icon), Rect2(r.position.x + 6, r.position.y + (r.size.y - 20) * 0.5, 20, 20), false)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(r.position.x + 30, r.position.y + r.size.y * 0.5 + 5), txt, HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 36, 14, col)

	func _draw() -> void :
		var bg: StyleBoxFlat = UITheme.box(Color(0.07, 0.045, 0.11, 0.9), Color(CubeView.col(), 0.35), 1, 5)
		draw_style_box(bg, Rect2(Vector2.ZERO, size))
		var lw: float = 74.0
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(10, size.y * 0.5 + 4), L.t("cube_have").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, lw - 12, 10, Color(UITheme.TEXT_DIM, 0.9))
		var np: int = 3 if ult >= 0 else 2
		var pw: float = (size.x - lw - 6 - 6) / np
		_pill(Rect2(lw, 5, pw - 3, size.y - 10), "icons/ui/mat_cube_taz", L.short(taz) if taz >= 100000 else L.num(taz), CubeView.COL_BASE.lightened(0.4))
		_pill(Rect2(lw + pw + 3, 5, pw - 3, size.y - 10), "icons/ui/gold", L.short(gold) if gold >= 10000000 else L.num(gold), UITheme.GOLD)
		if ult >= 0:
			_pill(Rect2(lw + 2 * pw + 6, 5, pw - 3, size.y - 10), "icons/ui/mat_ult_cube", L.num(ult), CubeView.COL_ULT.lightened(0.3))



class ValRow:
	extends Control
	var odd: = false
	var name_t: = ""
	var val_t: = ""
	var desc_t: = ""
	var name_col: = UITheme.TEXT
	var icon: Texture2D = null
	var _hot: = false

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP
		custom_minimum_size = Vector2(0, 24)
		mouse_entered.connect( func() -> void :
			_hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hot = false
			queue_redraw())

	func _ready() -> void :
		if icon != null:
			custom_minimum_size = Vector2(0, 30)

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r, Color(1, 1, 1, 0.045) if odd else Color(0, 0, 0, 0.18))
		if _hot:
			draw_rect(r, Color(CubeView.col(), 0.12))
			draw_rect(Rect2(0, 0, 2, size.y), CubeView.col())
		var x: = 10.0
		if icon != null:
			draw_texture_rect(icon, Rect2(6, (size.y - 22) * 0.5, 22, 22), false)
			x = 36.0
		var vw: float = 0.0
		if val_t != "":
			vw = UITheme.font_bold.get_string_size(val_t, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 18
			var pr: = Rect2(size.x - vw - 6, (size.y - 18) * 0.5, vw, 18)
			draw_style_box(UITheme.box(Color(CubeView.col(), 0.12), Color(CubeView.col(), 0.4), 1, 9), pr)
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(pr.position.x, pr.position.y + 13), val_t, HORIZONTAL_ALIGNMENT_CENTER, vw, 12, CubeView.col().lightened(0.45))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(x, size.y * 0.5 + 5), name_t, HORIZONTAL_ALIGNMENT_LEFT, size.x - x - vw - 16, 12, name_col)




class CubeUnlockCard:
	extends Control
	var lv: = 0
	var e: Dictionary
	var cost: Dictionary
	var _t: = 0.0

	func _init(level: int, entry: Dictionary, c: Dictionary) -> void :
		lv = level
		e = entry
		cost = c
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		custom_minimum_size = Vector2(380, 262)

	func _process(delta: float) -> void :
		_t += delta
		queue_redraw()

	func _tile(c: Vector2, col: Color, glow: float) -> Rect2:
		var r: = Rect2(c - Vector2(36, 36), Vector2(72, 72))
		UiFx.glow_at(self, c, 60.0, Color(col, glow))
		draw_style_box(UITheme.box(Color(col.darkened(0.78), 0.97), Color(col, 0.95), 2, 8), r)
		draw_rect(Rect2(r.position + Vector2(3, 3), Vector2(r.size.x - 6, 20)), Color(1, 1, 1, 0.04))
		return r

	func _draw() -> void :
		var w: float = size.x
		var k: float = 0.5 + 0.5 * sin(_t * 3.0)
		var kc: Color = CubeView._entry_col(e)
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(0, 16), L.t("cube_up", [lv + 1]).to_upper(), HORIZONTAL_ALIGNMENT_CENTER, w, 15, CubeView.col().lightened(0.45))
		draw_line(Vector2(w * 0.12, 26), Vector2(w * 0.88, 26), Color(CubeView.col(), 0.35), 1.0)
		var cy: = 78.0
		var lc: = Vector2(w * 0.24, cy)
		var rc: = Vector2(w * 0.76, cy)

		var lr: Rect2 = _tile(lc, kc, 0.3)
		if e.has("b"):
			draw_texture_rect(Art.tex("icons/bless/" + str(e["b"])), Rect2(lc - Vector2(22, 24), Vector2(44, 44)), false)
		else:
			CubeView.draw_facet(self, lc + Vector2(0, -5), 17.0, kc)
			CubeView.draw_tier(self, Rect2(lc.x - 15, lr.end.y - 19, 30, 14), int(e.get("t", 5)), 11, k)
		UITheme.draw_fit(self, UITheme.font_bold, lr.position + Vector2(6, 14), str(lv), HORIZONTAL_ALIGNMENT_LEFT, 30, 11, UITheme.TEXT_DIM)
		CubeView.draw_lock(self, Vector2(lr.end.x - 10, lr.position.y + 12), Color("ffcfc6"))

		var nc: Color = CubeView.col()
		var rr: Rect2 = _tile(rc, nc, 0.25 + 0.2 * k)
		var pc: Color = Color(CubeView.col().lightened(0.4), 0.7 + 0.3 * k)
		draw_line(rc + Vector2(-13, 0), rc + Vector2(13, 0), pc, 4.0, true)
		draw_line(rc + Vector2(0, -13), rc + Vector2(0, 13), pc, 4.0, true)
		UITheme.draw_fit(self, UITheme.font_bold, rr.position + Vector2(6, 14), str(lv + 1), HORIZONTAL_ALIGNMENT_LEFT, 30, 11, Color.WHITE)

		for i in 3:
			var ax: float = w * 0.5 - 16.0 + i * 11.0
			var a: float = 0.3 + 0.3 * i + 0.1 * k
			draw_polyline(PackedVector2Array([Vector2(ax, cy - 8), Vector2(ax + 7, cy), Vector2(ax, cy + 8)]), Color(CubeView.col().lightened(0.3), a), 2.5, true)

		var nw: float = w * 0.46
		var keep_t: String = L.x(str(BlessData.BLESSINGS.get(str(e.get("b", "")), {}).get("name", ""))) if e.has("b") else L.stat_line(str(e.get("k", "")), int(e.get("v", 0)))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(lc.x - nw * 0.5, 134), keep_t, HORIZONTAL_ALIGNMENT_CENTER, nw, 13, kc.lightened(0.15))
		UITheme.draw_fit(self, UITheme.font_body, Vector2(lc.x - nw * 0.5, 151), L.t("cube_stage", [lv]), HORIZONTAL_ALIGNMENT_CENTER, nw, 11, UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(rc.x - nw * 0.5, 134), L.t("cube_new_charm") if CubeData.is_charm_stage(lv + 1) else L.t("cube_new_value"), HORIZONTAL_ALIGNMENT_CENTER, nw, 13, CubeView.col().lightened(0.35))
		UITheme.draw_fit(self, UITheme.font_body, Vector2(rc.x - nw * 0.5, 151), L.t("cube_stage", [lv + 1]), HORIZONTAL_ALIGNMENT_CENTER, nw, 11, UITheme.TEXT_DIM)

		var box: = Rect2(Vector2(10, 166), Vector2(w - 20, 52))
		draw_style_box(UITheme.box(Color(0.28, 0.07, 0.06, 0.55), Color(UITheme.BAD, 0.7), 1, 6), box)
		var lk: = box.position + Vector2(24, 26)
		draw_arc(lk + Vector2(0, -4), 6.0, PI, TAU, 14, Color("ffb3a6"), 2.4, true)
		draw_style_box(UITheme.box(Color("ffb3a6"), Color("ffb3a6"), 0, 2), Rect2(lk + Vector2(-9, -4), Vector2(18, 13)))
		draw_rect(Rect2(lk + Vector2(-1, 0), Vector2(2, 5)), Color(0.28, 0.07, 0.06))
		UITheme.draw_fit(self, UITheme.font_bold, box.position + Vector2(46, 21), L.t("cube_lock_t", [lv]), HORIZONTAL_ALIGNMENT_LEFT, box.size.x - 56, 13, Color("ffcfc6"))
		UITheme.draw_fit(self, UITheme.font_body, box.position + Vector2(46, 39), L.t("cube_lock_d"), HORIZONTAL_ALIGNMENT_LEFT, box.size.x - 56, 11, Color(UITheme.TEXT, 0.85))

		var ucost: bool = cost.has(CubeData.ULT_MAT)
		var t1: String = L.num(int(cost.get(CubeData.ULT_MAT if ucost else CubeData.MAT, 0)))
		var t2: String = L.num(int(cost.get("gold", 0)))
		var bf: Font = UITheme.font_bold
		var lab: String = L.t("cube_cost")
		var wl: float = UITheme.font_body.get_string_size(lab, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		var w1: float = bf.get_string_size(t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		var w2: float = bf.get_string_size(t2, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		var x: float = (w - (wl + 10 + 18 + 4 + w1 + 16 + 18 + 4 + w2)) * 0.5
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x, 246), lab, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.TEXT_DIM)
		x += wl + 10
		draw_texture_rect(Art.tex("icons/ui/mat_ult_cube" if ucost else "icons/ui/mat_cube_taz"), Rect2(x, 232, 18, 18), false)
		x += 22
		UITheme.draw_fit(self, bf, Vector2(x, 246), t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, CubeView.col().lightened(0.4))
		x += w1 + 16
		draw_texture_rect(Art.tex("icons/ui/gold"), Rect2(x, 232, 18, 18), false)
		x += 22
		UITheme.draw_fit(self, bf, Vector2(x, 246), t2, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.GOLD)



class OddsRow:
	extends Control
	var chips: Array = []
	var note: = ""

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _draw() -> void :
		var x: = 0.0
		var f: Font = UITheme.font_bold
		for ch: Array in chips:
			var t: String = "%s  %s" % [str(ch[0]), str(ch[1])]
			var w: float = f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 16
			var col: Color = ch[2]
			draw_style_box(UITheme.box(Color(col, 0.14), Color(col, 0.7), 1, 10), Rect2(x, 1, w, 20))
			UITheme.draw_fit(self, f, Vector2(x + 8, 15), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, col.lightened(0.25))
			x += w + 6
		if note != "":
			UITheme.draw_fit(self, UITheme.font_body, Vector2(x + 4, 15), note, HORIZONTAL_ALIGNMENT_LEFT, size.x - x - 4, 11, UITheme.TEXT_DIM)





class PageTabs:
	extends Control
	var view: CubeView
	var _cur: = -1
	var _wait: = -1
	var _hot: = -1

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

	func sync(s: Sim) -> void :
		var c: int = s.cube_page()
		var w: int = s.cube_page_wait()
		if c != _cur or w != _wait:
			_cur = c
			_wait = w
			queue_redraw()

	func _at(p: Vector2) -> int:
		var tw: float = size.x / CubeData.PAGES
		return clampi(int(p.x / tw), 0, CubeData.PAGES - 1)

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseMotion:
			var h: int = _at((ev as InputEventMouseMotion).position)
			if h != _hot:
				_hot = h
				queue_redraw()
		elif ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and (ev as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
			var i: int = _at((ev as InputEventMouseButton).position)
			if view == null or view.sim == null or i == view.sim.cube_page():
				return
			if view.rolling():
				return
			if view.sim.cube_page_wait() > 0:
				Sfx.play("error")
				if view.err_fn.is_valid():
					view.err_fn.call("cube_page_cd")
				return
			Sfx.play("click")
			accept_event()

			var vv: CubeView = view
			var ask: String = L.t("cube_page_ask", [i + 1, view.sim.cube_page() + 1, i + 1, CubeData.PAGE_CD_S])
			if vv.ask_fn.is_valid():
				vv.ask_fn.call(ask, L.t("cube_page_ok", [i + 1]), func() -> void :
					if vv.sim != null and vv.sim.cube_page_wait() <= 0 and not vv.rolling():
						vv.send_fn.call({"a": "cube_page", "n": i + 1}))
			else:
				vv.send_fn.call({"a": "cube_page", "n": i + 1})

	func _notification(what: int) -> void :
		if what == NOTIFICATION_MOUSE_EXIT:
			_hot = -1
			queue_redraw()

	func _get_tooltip(_at_pos: Vector2) -> String:
		if view == null or view.sim == null:
			return ""
		var t: String = L.t("cube_page_tip", [CubeData.PAGES, CubeData.PAGE_CD_S])
		if view.sim.cube_page_wait() > 0:
			t += "\n" + L.t("cube_page_wait", [view.sim.cube_page_wait()])
		return t

	func _draw() -> void :
		var tw: float = size.x / CubeData.PAGES
		var col: Color = CubeView.col()
		for i in CubeData.PAGES:
			var r: = Rect2(i * tw + 1, 0, tw - 2, size.y)
			var on: bool = i == _cur
			var hot: bool = i == _hot and not on
			draw_style_box(UITheme.box(Color(col, 0.32) if on else Color(0.06, 0.035, 0.1, 0.92), Color(col.lightened(0.3), 1.0 if on else (0.7 if hot else 0.4)), 2 if on else 1, 6), r)
			var txt: String = str(i + 1)
			UITheme.draw_fit(self, UITheme.font_title, Vector2(r.position.x, r.position.y + r.size.y * 0.5 + 6), txt, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 16, col.lightened(0.6) if on else Color(UITheme.TEXT, 0.75 if hot else 0.5))
		if _wait > 0:
			var f: float = clampf(float(_wait) / float(CubeData.PAGE_CD_S), 0.0, 1.0)
			draw_rect(Rect2(2, size.y - 3, (size.x - 4) * f, 2), Color(col.lightened(0.4), 0.85))


class RoundBtn:
	extends Button
	var _hot: = false

	func _init() -> void :
		focus_mode = Control.FOCUS_NONE
		text = ""
		flat = true
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hot = false
			queue_redraw())

	func _draw() -> void :
		var c: = size * 0.5
		var r: float = minf(size.x, size.y) * 0.5 - 1.0
		draw_circle(c, r, Color(0.06, 0.035, 0.1, 0.92))
		draw_circle(c, r - 2.0, Color(CubeView.col(), 0.3 if _hot else 0.16))
		draw_arc(c, r, 0.0, TAU, 32, Color(CubeView.col().lightened(0.3), 1.0 if _hot else 0.75), 1.6, true)
		UITheme.draw_fit(self, UITheme.font_title, Vector2(0, c.y + 6), "!", HORIZONTAL_ALIGNMENT_CENTER, size.x, 17, CubeView.col().lightened(0.6))



class ResetBtn:
	extends Button
	var title: = ""
	var ready_ok: = false
	var _hot: = false

	func _init() -> void :
		focus_mode = Control.FOCUS_NONE
		text = ""
		flat = true
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hot = false
			queue_redraw())

	func _draw() -> void :
		var on: bool = ready_ok and not disabled
		var col: Color = Color("ff8a7a") if on else Color("8a7f96")
		var a: float = (0.3 if _hot else 0.18) if on else 0.08
		var sb: StyleBoxFlat = UITheme.box(Color(0.1, 0.03, 0.05, 0.9), Color(col, (1.0 if _hot else 0.75) if on else 0.4), 1, 14)
		draw_style_box(sb, Rect2(Vector2.ZERO, size))
		draw_style_box(UITheme.box(Color(col, a), Color(0, 0, 0, 0), 0, 13), Rect2(Vector2(2, 2), size - Vector2(4, 4)))

		var ic: = Vector2(16, size.y * 0.5)
		draw_arc(ic, 6.5, deg_to_rad(-40), deg_to_rad(250), 18, col.lightened(0.2), 2.0, true)
		var tip: Vector2 = ic + Vector2(cos(deg_to_rad(-40)), sin(deg_to_rad(-40))) * 6.5
		UITheme.poly(self, PackedVector2Array([tip + Vector2(-4, -3), tip + Vector2(3, -4), tip + Vector2(1, 3)]), col.lightened(0.2))

		var fs: int = 12
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(28, size.y * 0.5 + 4.5), title, HORIZONTAL_ALIGNMENT_LEFT, size.x - 28 - 40, fs, Color(col.lightened(0.35), 1.0 if on else 0.7))
		draw_texture_rect(Art.tex("icons/ui/mat_ult_cube" if CubeView.ult_on else "icons/ui/mat_cube_taz"), Rect2(size.x - 36, (size.y - 16) * 0.5, 16, 16), false, Color(1, 1, 1, 1.0 if on else 0.5))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(size.x - 18, size.y * 0.5 + 4.5), str(CubeData.reset_n(CubeView.ult_on)), HORIZONTAL_ALIGNMENT_LEFT, 14, 12, Color(UITheme.TEXT, 1.0 if on else 0.6))



class InfoOverlay:
	extends Control
	var _text: RichTextLabel
	var _box: Panel

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP

	func _ready() -> void :
		var bw: float = 560.0
		_box = Panel.new()
		_box.size = Vector2(bw, 300)
		_box.position = Vector2((size.x - bw) * 0.5, 40)
		var sb: StyleBoxFlat = UITheme.box(Color(0.05, 0.03, 0.09, 0.98), Color(CubeView.col(), 0.85), 1, 8)
		sb.shadow_color = Color(0, 0, 0, 0.6)
		sb.shadow_size = 12
		_box.add_theme_stylebox_override("panel", sb)
		_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(_box)
		var head: = UITheme.label("", 16, CubeView.col().lightened(0.45), true)
		head.name = "head"
		head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		head.position = Vector2(0, 12)
		head.size = Vector2(bw, 24)
		_box.add_child(head)
		_text = RichTextLabel.new()
		_text.bbcode_enabled = true
		_text.fit_content = true
		_text.scroll_active = false
		_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_text.add_theme_font_override("normal_font", UITheme.font_body)
		_text.add_theme_font_override("bold_font", UITheme.font_bold)
		_text.add_theme_font_size_override("normal_font_size", 13)
		_text.add_theme_font_size_override("bold_font_size", 13)
		_text.add_theme_constant_override("line_separation", 5)
		_text.position = Vector2(24, 48)
		_text.size = Vector2(bw - 48, 230)
		_box.add_child(_text)
		var hint: = UITheme.label("", 11, UITheme.TEXT_DIM)
		hint.name = "hint"
		hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		hint.size = Vector2(bw, 16)
		_box.add_child(hint)

	func open() -> void :
		(_box.get_node("head") as Label).text = L.t("cube_ult_info" if CubeView.ult_on else "cube_info").to_upper()
		_text.text = "[color=#e2dbf0]%s[/color]" % L.t("cube_ult_info_d" if CubeView.ult_on else "cube_info_d")
		_text.reset_size()
		_text.size.x = _box.size.x - 48
		var th: float = maxf(120.0, _text.get_content_height())
		_box.size.y = 48 + th + 20
		_box.position.y = maxf(8.0, (size.y - _box.size.y) * 0.5)
		var hint: Label = _box.get_node("hint")
		hint.text = ""
		hint.position = Vector2(0, _box.size.y - 24)
		visible = true
		modulate.a = 0.0
		create_tween().tween_property(self, "modulate:a", 1.0, 0.15)

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed:
			visible = false
			accept_event()

	func _draw() -> void :
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.55))



class CubeResetCard:
	extends Control
	var lv: = 0
	var _t: = 0.0

	func _init(level: int) -> void :
		lv = level
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		custom_minimum_size = Vector2(380, 236)

	func _process(delta: float) -> void :
		_t += delta
		queue_redraw()

	func _draw() -> void :
		var w: float = size.x
		var k: float = 0.5 + 0.5 * sin(_t * 4.0)
		var red: = Color("ff6b5a")
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(0, 16), L.t("cube_reset_t").to_upper(), HORIZONTAL_ALIGNMENT_CENTER, w, 15, Color("ffb3a6"))
		draw_line(Vector2(w * 0.12, 26), Vector2(w * 0.88, 26), Color(red, 0.4), 1.0)

		var c: = Vector2(w * 0.5, 70)
		UiFx.glow_at(self, c, 70.0, Color(red, 0.25 + 0.2 * k))
		var tri: = PackedVector2Array([c + Vector2(0, -30), c + Vector2(34, 26), c + Vector2(-34, 26)])
		UITheme.poly(self, tri, Color(0.35, 0.06, 0.05, 0.95))
		draw_polyline(PackedVector2Array([tri[0], tri[1], tri[2], tri[0]]), Color(red.lightened(0.2), 0.8 + 0.2 * k), 3.0, true)
		draw_rect(Rect2(c + Vector2(-2.5, -14), Vector2(5, 22)), Color("ffd7cf"))
		draw_rect(Rect2(c + Vector2(-2.5, 13), Vector2(5, 5)), Color("ffd7cf"))

		var rl: String = (L.t("cube_ult_stage_of", [lv - CubeData.STAGES, CubeData.STAGES]) + "  →  " + L.t("cube_stage_of", [CubeData.STAGES, CubeData.STAGES])) if CubeView.ult_on\
		else (L.t("cube_stage_of", [lv, CubeData.STAGES]) + "  →  " + L.t("cube_stage_of", [0, CubeData.STAGES]))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(14, 124), rl, HORIZONTAL_ALIGNMENT_CENTER, w - 28, 13, CubeView.col().lightened(0.4))
		var box: = Rect2(Vector2(10, 136), Vector2(w - 20, 58))
		draw_style_box(UITheme.box(Color(0.3, 0.06, 0.05, 0.6), Color(red, 0.85), 2, 6), box)
		UITheme.draw_fit(self, UITheme.font_body, box.position + Vector2(12, 22), L.t("cube_reset_d", [lv]), HORIZONTAL_ALIGNMENT_LEFT, box.size.x - 24, 12, Color(UITheme.TEXT, 0.9))
		UITheme.draw_fit(self, UITheme.font_bold, box.position + Vector2(12, 44), L.t("cube_reset_warn"), HORIZONTAL_ALIGNMENT_LEFT, box.size.x - 24, 14, Color("ffcfc6"))

		var t1: String = str(CubeData.reset_n(CubeView.ult_on))
		var lab: String = L.t("cube_cost")
		var wl: float = UITheme.font_body.get_string_size(lab, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		var w1: float = UITheme.font_bold.get_string_size(t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		var x: float = (w - (wl + 10 + 18 + 4 + w1)) * 0.5
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x, 222), lab, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.TEXT_DIM)
		x += wl + 10
		draw_texture_rect(Art.tex("icons/ui/mat_ult_cube" if CubeView.ult_on else "icons/ui/mat_cube_taz"), Rect2(x, 208, 18, 18), false)
		x += 22
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(x, 222), t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, CubeView.col().lightened(0.4))



class MiniStrip:
	extends Control
	var entries: Array = []

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP


	func _get_tooltip(at: Vector2) -> String:
		var n: int = CubeData.STAGES
		var w: float = size.x / n
		var i: int = clampi(int(at.x / w), 0, n - 1)
		if i >= entries.size():
			return ""
		return "%s\n%s\n%s" % [L.t("cube_stage", [i + 1]), CubeView.entry_text(entries[i]), L.t("cube_fixed")]

	func _draw() -> void :
		var n: int = CubeData.STAGES
		var w: float = (size.x - (n - 1) * 2.0) / n
		for i in n:
			var r: = Rect2(i * (w + 2.0), 0, w, size.y)
			var e: Dictionary = entries[i] if i < entries.size() else {}
			var c: Color = CubeView._entry_col(e) if not e.is_empty() else Color(0.3, 0.3, 0.3)
			draw_rect(r, Color(c.darkened(0.55), 0.95))
			draw_rect(r, Color(c, 0.9), false, 1.0)
			if CubeData.is_charm_stage(i + 1):
				draw_rect(r.grow(-3), Color(c.lightened(0.2), 0.9))



class CubeUltCard:
	extends Control
	var _t: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		custom_minimum_size = Vector2(420, 300)

	func _ready() -> void :
		for k in 2:
			var cs: = CubeView.CubeSpin.new()
			cs.red = k
			cs.size = Vector2(150, 130)
			cs.position = Vector2(20 + k * 230, 30)
			cs.yaw = 0.6 + k * 0.4
			cs.spin = 0.0 if k == 0 else 0.6
			add_child(cs)

	func _process(delta: float) -> void :
		_t += delta
		queue_redraw()

	func _draw() -> void :
		var w: float = size.x
		var k: float = 0.5 + 0.5 * sin(_t * 3.0)
		var red: = CubeView.COL_ULT
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(0, 18), L.t("cube_ult_title").to_upper(), HORIZONTAL_ALIGNMENT_CENTER, w, 16, red.lightened(0.35))
		draw_line(Vector2(w * 0.12, 28), Vector2(w * 0.88, 28), Color(red, 0.4), 1.0)

		UiFx.glow_at(self, Vector2(325, 98), 90.0, Color(red, 0.18 + 0.12 * k))
		for i in 3:
			var ax: float = w * 0.5 - 16.0 + i * 11.0
			var a: float = 0.3 + 0.3 * i + 0.1 * k
			draw_polyline(PackedVector2Array([Vector2(ax, 90), Vector2(ax + 7, 98), Vector2(ax, 106)]), Color(red.lightened(0.3), a), 2.5, true)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(20, 168), L.t("cube_ult_from"), HORIZONTAL_ALIGNMENT_CENTER, 150, 12, CubeView.COL_BASE.lightened(0.35))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(250, 168), L.t("cube_ult_title"), HORIZONTAL_ALIGNMENT_CENTER, 150, 12, red.lightened(0.3))

		var box: = Rect2(Vector2(10, 180), Vector2(w - 20, 76))
		draw_style_box(UITheme.box(Color(0.24, 0.04, 0.04, 0.6), Color(red, 0.7), 1, 6), box)
		for li in 3:
			var y: float = box.position.y + 20 + li * 21
			draw_rect(Rect2(Vector2(box.position.x + 12, y - 7), Vector2(5, 5)), Color("ffb347"))
			UITheme.draw_fit(self, UITheme.font_body, Vector2(box.position.x + 24, y), L.t("cube_ult_l%d" % (li + 1)), HORIZONTAL_ALIGNMENT_LEFT, box.size.x - 34, 12, Color("ffd7cf"))

		var t1: String = L.num(CubeData.ULT_UP_CUBES)
		var t2: String = L.num(CubeData.ULT_UP_GOLD)
		var bf: Font = UITheme.font_bold
		var lab: String = L.t("cube_cost")
		var wl: float = UITheme.font_body.get_string_size(lab, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		var w1: float = bf.get_string_size(t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		var w2: float = bf.get_string_size(t2, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		var x: float = (w - (wl + 10 + 18 + 4 + w1 + 16 + 18 + 4 + w2)) * 0.5
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x, 284), lab, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.TEXT_DIM)
		x += wl + 10
		draw_texture_rect(Art.tex("icons/ui/mat_ult_cube"), Rect2(x, 270, 18, 18), false)
		x += 22
		UITheme.draw_fit(self, bf, Vector2(x, 284), t1, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, red.lightened(0.3))
		x += w1 + 16
		draw_texture_rect(Art.tex("icons/ui/gold"), Rect2(x, 270, 18, 18), false)
		x += 22
		UITheme.draw_fit(self, bf, Vector2(x, 284), t2, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.GOLD)





class UltAscend:
	extends Control
	signal turn
	signal done
	const T_TURN: = 1.6
	const T_END: = 3.6
	var _t: = 0.0
	var _turned: = false
	var _cube: CubeView.CubeSpin

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP

	func _ready() -> void :
		_cube = CubeView.CubeSpin.new()
		_cube.red = 0
		_cube.size = Vector2(300, 300)
		_cube.position = (size - _cube.size) * 0.5 + Vector2(0, -10)
		_cube.pivot_offset = _cube.size * 0.5
		_cube.spin = 2.0
		add_child(_cube)

	func _process(delta: float) -> void :
		_t += delta
		if _t < T_TURN:
			_cube.spin = 2.0 + 7.0 * (_t / T_TURN)
			var r: float = clampf((_t - 0.5) / (T_TURN - 0.5), 0.0, 1.0)
			_cube.modulate = Color(1.0 + 0.8 * r, 1.0 - 0.45 * r, 1.0 - 0.55 * r)
			var sh: float = 4.0 * r
			_cube.position = (size - _cube.size) * 0.5 + Vector2(0, -10) + Vector2(randf_range( - sh, sh), randf_range( - sh, sh))
		elif not _turned:
			_turned = true
			_cube.red = 1
			_cube.spin = 1.2
			_cube.settle(CubeView.COL_ULT)
			_cube.position = (size - _cube.size) * 0.5 + Vector2(0, -10)
			_cube.scale = Vector2(1.25, 1.25)
			create_tween().tween_property(_cube, "scale", Vector2.ONE, 0.6).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
			Sfx.play("upgrade_ok")
			turn.emit()
		else:

			var p: float = 0.5 + 0.5 * sin(_t * 9.0)
			_cube.modulate = Color(1.0 + 0.5 * p, 0.85 + 0.15 * p, 0.85 + 0.15 * p)
		if _t >= T_END:
			set_process(false)
			done.emit()
			return
		queue_redraw()

	func _draw() -> void :
		var c: Vector2 = size * 0.5 + Vector2(0, -10)
		var fade_in: float = clampf(_t / 0.35, 0.0, 1.0)
		var fade_out: float = clampf((T_END - _t) / 0.6, 0.0, 1.0)
		var a: float = fade_in * fade_out
		var r: float = clampf(_t / T_TURN, 0.0, 1.0)
		draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.0, 0.01, 0.82 * a))

		var red: = CubeView.COL_ULT
		UiFx.glow_at(self, c, 160.0 + 260.0 * r, Color(red, (0.15 + 0.35 * r) * a))
		if _turned:
			var since: float = _t - T_TURN

			var fl: float = clampf(1.0 - since / 0.45, 0.0, 1.0)
			draw_rect(Rect2(Vector2.ZERO, size), Color(1.0, 0.55, 0.45, 0.75 * fl * fl))

			for i in 14:
				var ang: float = i * TAU / 14.0 + _t * 0.4
				var len: float = 260.0 + 40.0 * sin(_t * 3.0 + i)
				var tip: Vector2 = c + Vector2(cos(ang), sin(ang)) * len
				var side: Vector2 = Vector2( - sin(ang), cos(ang)) * 10.0
				UITheme.poly(self, PackedVector2Array([c + side, tip, c - side]), Color(red.lightened(0.2), 0.1 * a))

			for i in 40:
				var px: float = c.x + sin(i * 12.9898) * 220.0
				var py: float = c.y + 160.0 - fmod(since * (60.0 + (i % 7) * 18.0) + i * 23.0, 320.0)
				draw_rect(Rect2(Vector2(px, py), Vector2(3, 3)), Color(Color("ffb347") if i % 3 == 0 else red.lightened(0.2), 0.8 * a))

			var ta: float = clampf((since - 0.25) / 0.4, 0.0, 1.0) * fade_out
			UITheme.draw_fit(self, UITheme.font_title, Vector2(0, c.y + 175), L.t("cube_ult_title").to_upper(), HORIZONTAL_ALIGNMENT_CENTER, size.x, 30, Color(red.lightened(0.45), ta))
