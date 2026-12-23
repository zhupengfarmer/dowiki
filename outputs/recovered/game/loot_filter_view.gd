class_name LootFilterView
extends Control






signal send(d: Dictionary)
signal note(text: String, bad: bool)

const SIZE: = Vector2(980, 574)
const LIST_W: = 676.0
const LIST_Y: = 92.0
const ROW_H: = 34.0
const SIDE_X: = 696.0
const SAVE_SLOTS: = 10
const SAVE_PATH: = "user://loot_filters.json"
const ACT_COL: Array = [Color("7fbf5a"), Color("f0c66a"), Color("6fb7ff")]
const RAR_NAMES: Array[String] = ["rar_common", "rar_uncommon", "rar_rare"]
const TIER_COLS: Array = ["ff4a4a", "ffb347", "c58cff", "6fb7ff", "7fd06a", "c9c2b4"]

var sim: Sim
var _hits: Array = []
var _hover: = -1
var _scroll: = 0
var _msg: = ""
var _msg_bad: = false
var _msg_t: = 0.0
var _saved: Array = []
var _names: Array = []
var editor: Editor
var _help: = false


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	mouse_filter = Control.MOUSE_FILTER_STOP
	_load_saved()
	for i in SAVE_SLOTS:
		var le: = LineEdit.new()
		le.position = Vector2(SIDE_X + 34, 92 + i * 46)
		le.size = Vector2(118, 28)
		le.max_length = 24
		le.add_theme_font_size_override("font_size", 13)
		le.add_theme_stylebox_override("normal", UITheme.box(Color(0, 0, 0, 0.35), Color(UITheme.BORDER, 0.8), 1, 4, 6, 2))
		le.add_theme_stylebox_override("focus", UITheme.box(Color(0, 0, 0, 0.5), Color(UITheme.GOLD, 0.7), 1, 4, 6, 2))
		le.text = str(_saved[i].get("name", ""))
		var ii: = i
		le.text_changed.connect( func(t: String) -> void :
			_saved[ii]["name"] = t
			_store_saved())
		add_child(le)
		_names.append(le)
	editor = Editor.new(self)
	editor.position = Vector2(0, 40)
	editor.size = Vector2(LIST_W, SIZE.y - 40)
	editor.visible = false
	add_child(editor)
	retranslate()


func retranslate() -> void :
	for le: LineEdit in _names:
		le.placeholder_text = L.t("lf_slot_empty")
	if editor != null:
		editor.queue_redraw()
	queue_redraw()


func rules() -> Array:
	if sim == null or typeof(sim.st.get("lf")) != TYPE_DICTIONARY:
		return []
	return sim.st["lf"].get("rules", [])


func refresh() -> void :
	var n: int = rules().size()
	_scroll = clampi(_scroll, 0, maxi(0, n - _rows_fit()))
	queue_redraw()
	if editor.visible:
		editor.queue_redraw()


func flash(text: String, bad: bool = false) -> void :
	_msg = text
	_msg_bad = bad
	_msg_t = Time.get_ticks_msec() / 1000.0
	queue_redraw()


func _process(_d: float) -> void :
	if _msg != "" and Time.get_ticks_msec() / 1000.0 - _msg_t > 3.0:
		_msg = ""
		queue_redraw()


func _rows_fit() -> int:
	return int((SIZE.y - LIST_Y - 8.0) / ROW_H)




func _load_saved() -> void :
	_saved = []
	var d: Variant = null
	if FileAccess.file_exists(SAVE_PATH):
		d = JSON.parse_string(FileAccess.get_file_as_string(SAVE_PATH))
	for i in SAVE_SLOTS:
		var e: Variant = d[i] if d is Array and i < d.size() else null
		if typeof(e) == TYPE_DICTIONARY:
			_saved.append({"name": str(e.get("name", "")).left(24), "code": str(e.get("code", "")).left(LootFilter.CODE_MAX)})
		else:
			_saved.append({"name": "", "code": ""})


func _store_saved() -> void :
	var f: = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f != null:
		f.store_string(JSON.stringify(_saved))
		f.close()




static func slot_label(sl: String) -> String:
	if sl == "":
		return L.t("lf_any_slot")
	if sl == "armor":
		return L.t("lf_armor")
	if sl == "jewelry":
		return L.t("lf_jewelry")
	if sl.begins_with("w:"):
		return L.t("w_" + sl.substr(2))
	return L.t("slot_" + sl)



static func sigil_text(sid: String) -> String:
	var it: Dictionary = Items.make_sigil(sid)
	return L.item_name(it)


static func tier_label(t: int) -> String:
	if t >= ForgeData.TIERS:
		return L.t("loot_keep_any")
	return L.t("loot_keep_t0") if t == 0 else L.t("loot_keep_tn", [t])


static func summary(r: Dictionary) -> String:
	if int(r.get("k", 0)) >= LootFilter.K_SIGIL:
		var tn: PackedStringArray = []
		for b in LootFilter.TRADE_RAR_BITS:
			if int(r["rm"]) & (1 << b):
				tn.append(L.t("rar_" + Defs.RARITY_KEYS[LootFilter.TRADE_RAR_MIN + b]))
		var tsum: String = L.t("lf_k_sigil" if int(r["k"]) == LootFilter.K_SIGIL else "lf_k_charm") + "  ·  " + (", ".join(tn) if not tn.is_empty() else L.t("lf_any"))
		var tki: Array = r.get("ki", [])
		if not tki.is_empty():
			tsum += "  ·  " + L.t("lf_sum_kon_n", [tki.size()])
		return tsum
	if int(r.get("k", 0)) == 1:
		var ki: Array = r.get("ki", [])
		var what: String = L.t("lf_sum_kon_all")
		if ki.size() == 1 or ki.size() == 2:
			var nm: PackedStringArray = []
			for kid: Variant in ki:
				nm.append(L.item_name(Items.make_kon(str(kid))))
			what = ", ".join(nm)
		elif ki.size() > 2:
			what = L.t("lf_sum_kon_n", [ki.size()])
		return "KON  ·  " + slot_label(str(r["sl"])) + "  ·  " + what
	var parts: PackedStringArray = [slot_label(str(r["sl"]))]
	var rm: int = int(r["rm"])
	if rm != 0:
		var rn: PackedStringArray = []
		for b in LootFilter.RAR_BITS:
			if rm & (1 << b):
				rn.append(L.t(RAR_NAMES[b]))
		parts.append(", ".join(rn))
	if int(r["i0"]) > 0 and int(r["i1"]) > 0:
		parts.append("i%d–%d" % [int(r["i0"]), int(r["i1"])])
	elif int(r["i0"]) > 0:
		parts.append("i%d+" % int(r["i0"]))
	elif int(r["i1"]) > 0:
		parts.append("≤ i%d" % int(r["i1"]))
	var st: Array = r["st"]
	if not st.is_empty():
		var sn: PackedStringArray = []
		for w: Array in st:
			var t: int = int(w[1])
			sn.append(MenuPanel._keep_name(str(w[0])) + ("" if t >= ForgeData.TIERS else (" T%d+" % t if t > 0 else " T0")))
		var need: String = L.t("lf_sum_all") if int(r["n"]) <= 0 or int(r["n"]) >= st.size() else L.t("lf_sum_n", [int(r["n"]), st.size()])
		parts.append(", ".join(sn) + " " + need)
	if int(r.get("sh", -1)) >= 0:
		parts.append(L.t("lf_sum_shiny") if int(r["sh"]) == 1 else L.t("lf_sum_notshiny"))
	if int(r.get("pl", -1)) >= 0:
		parts.append(L.t("lf_sum_plus") if int(r["pl"]) == 1 else L.t("lf_sum_notplus"))
	if int(r.get("ue", -1)) >= 0:
		parts.append(L.t("lf_sum_ue") if int(r["ue"]) == 1 else L.t("lf_sum_notue"))
	if int(r.get("tn", 0)) > 0:
		parts.append(L.t("lf_sum_tn", [int(r["tn"]), int(r.get("tt", 1))]))
	if int(r.get("u0", 0)) > 0 or int(r.get("u1", 0)) > 0:
		parts.append("+%d–+%d" % [int(r["u0"]), int(r["u1"])] if int(r.get("u0", 0)) > 0 and int(r.get("u1", 0)) > 0 else ("+%d+" % int(r["u0"]) if int(r.get("u0", 0)) > 0 else "≤ +%d" % int(r["u1"])))
	match int(r["so"]):
		0:
			parts.append(L.t("lf_sum_nosock"))
		1, 2, 3:
			parts.append(L.t("lf_sum_sock", [int(r["so"])]))
	return "  ·  ".join(parts)




func _hit(r: Rect2, kind: String, val: Variant = null) -> bool:
	_hits.append([r, kind, val])
	return _hover == _hits.size() - 1


func _btn(r: Rect2, text: String, col: Color, kind: String, val: Variant = null, on: bool = false) -> void :
	var hot: bool = _hit(r, kind, val)
	draw_style_box(UITheme.box(Color(col, 0.3) if on else (Color(col, 0.18) if hot else Color(col, 0.07)), Color(col, 0.95) if on or hot else Color(col, 0.4), 1, 4), r)
	UITheme.draw_fit(self, UITheme.font_bold, Vector2(r.position.x, r.get_center().y + 5), text, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 13, Color.WHITE if hot or on else UITheme.TEXT)



func _shield(c: Vector2, col: Color) -> void :
	var pts: = PackedVector2Array([c + Vector2(-5, -6), c + Vector2(5, -6), c + Vector2(5, 0), c + Vector2(0, 6), c + Vector2(-5, 0)])
	UITheme.poly(self, pts, Color(col, 0.35))
	pts.append(pts[0])
	draw_polyline(pts, col, 1.2, true)


func _draw() -> void :
	_hits.clear()
	var tf: Font = UITheme.font_title
	var bf: Font = UITheme.font_bold
	var list: Array = rules()

	var cnt: String = L.t("lf_count", [list.size(), LootFilter.MAX_RULES])
	UITheme.draw_fit(self, tf, Vector2(4, 27), cnt, HORIZONTAL_ALIGNMENT_LEFT, 180, 15, UITheme.GOLD)

	var hx: float = 4.0 + minf(180.0, tf.get_string_size(cnt, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x) + 18.0
	var hc: = Vector2(hx, 21)
	var hot_h: bool = _hit(Rect2(hc - Vector2(14, 14), Vector2(28, 28)), "help")
	draw_circle(hc, 13.0, Color(UITheme.GOLD, 0.35 if hot_h or _help else 0.15))
	draw_arc(hc, 13.0, 0.0, TAU, 32, UITheme.GOLD if hot_h or _help else Color(UITheme.GOLD, 0.7), 1.5, true)
	UITheme.draw_fit(self, tf, Vector2(hc.x - 13, hc.y + 6), "!", HORIZONTAL_ALIGNMENT_CENTER, 26, 17, Color.WHITE if hot_h or _help else UITheme.GOLD)
	var bx: = LIST_W
	for b: Array in [["lf_clear", "clear", UITheme.BAD, 104.0], ["lf_paste", "paste", Color("6fb7ff"), 120.0], ["lf_copy", "copy", Color("6fb7ff"), 120.0], ["lf_new", "new", UITheme.GREEN, 130.0]]:
		bx -= float(b[3])
		_btn(Rect2(bx, 6, float(b[3]) - 6, 30), L.t(str(b[0])), b[2], str(b[1]))
	UITheme.draw_fit(self, UITheme.font_body, Vector2(4, 56), L.t("lf_hint"), HORIZONTAL_ALIGNMENT_LEFT, LIST_W - 8, 12, Color(UITheme.TEXT_DIM, 0.95))
	_shield(Vector2(10, 70), UITheme.GREEN)
	UITheme.draw_fit(self, UITheme.font_body, Vector2(22, 75), L.t("lf_protect"), HORIZONTAL_ALIGNMENT_LEFT, LIST_W - 26, 12, Color(UITheme.GREEN, 0.9))
	draw_line(Vector2(0, LIST_Y - 10), Vector2(LIST_W, LIST_Y - 10), Color(UITheme.BORDER, 0.8), 1.0)

	if list.is_empty():
		UITheme.draw_fit(self, UITheme.font_body, Vector2(0, LIST_Y + 40), L.t("lf_empty"), HORIZONTAL_ALIGNMENT_CENTER, LIST_W, 14, UITheme.TEXT_DIM)
	var fit: int = _rows_fit()
	for vi in mini(fit, list.size() - _scroll):
		var i: int = vi + _scroll
		var r: Dictionary = list[i]
		var y: float = LIST_Y + vi * ROW_H
		var row: = Rect2(0, y, LIST_W, ROW_H - 4)
		var on: bool = bool(r["on"])
		var col: Color = ACT_COL[clampi(int(r["a"]), 0, 2)]
		var hot_row: bool = _hit(Rect2(176, y, LIST_W - 176 - 132, ROW_H - 4), "edit", i)
		draw_style_box(UITheme.box(Color(col, 0.1 if hot_row else 0.05) if on else Color(0, 0, 0, 0.25), Color(col, 0.55 if hot_row else 0.25) if on else Color(UITheme.BORDER, 0.5), 1, 4), row)

		var cb: = Rect2(8, y + 6, 18, 18)
		var hot_cb: bool = _hit(cb, "on", i)
		draw_style_box(UITheme.box(Color(col, 0.6) if on else Color(0, 0, 0, 0.4), Color(col, 1.0) if hot_cb else Color(UITheme.TEXT_DIM, 0.6), 1, 3), cb)
		if on:
			draw_polyline(PackedVector2Array([cb.position + Vector2(4, 9), cb.position + Vector2(8, 13), cb.position + Vector2(14, 5)]), Color.WHITE, 2.0, true)
		UITheme.draw_fit(self, bf, Vector2(32, y + 20), str(i + 1), HORIZONTAL_ALIGNMENT_RIGHT, 22, 12, UITheme.TEXT_DIM)

		var pill: = Rect2(62, y + 5, 108, 20)
		draw_style_box(UITheme.box(Color(col, 0.25 if on else 0.08), Color(col, 0.8 if on else 0.3), 1, 10), pill)
		UITheme.draw_fit(self, bf, Vector2(pill.position.x, y + 20), L.t("lf_act_%d" % int(r["a"])).to_upper(), HORIZONTAL_ALIGNMENT_CENTER, pill.size.x, 11, Color.WHITE if on else UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(180, y + 20), summary(r), HORIZONTAL_ALIGNMENT_LEFT, LIST_W - 180 - 136, 13, UITheme.TEXT if on else UITheme.TEXT_DIM)

		var ix: float = LIST_W - 128
		for c: Array in [["▲", "up"], ["▼", "down"], ["✎", "edit"], ["✕", "del"]]:
			var cr: = Rect2(ix, y + 3, 28, 24)
			var hot2: bool = _hit(cr, str(c[1]), i)
			var cc: Color = UITheme.BAD if str(c[1]) == "del" else UITheme.TEXT
			draw_style_box(UITheme.box(Color(cc, 0.18) if hot2 else Color(0, 0, 0, 0.0), Color(cc, 0.7) if hot2 else Color(0, 0, 0, 0.0), 1, 4), cr)
			UITheme.draw_fit(self, bf, Vector2(cr.position.x, cr.position.y + 17), str(c[0]), HORIZONTAL_ALIGNMENT_CENTER, cr.size.x, 13, Color.WHITE if hot2 else Color(cc, 0.75))
			ix += 32
	if list.size() > fit:
		var track: = Rect2(LIST_W + 4, LIST_Y, 5, fit * ROW_H - 4)
		draw_rect(track, Color(1, 1, 1, 0.05))
		var hh: float = track.size.y * float(fit) / float(list.size())
		var ty: float = track.position.y + (track.size.y - hh) * float(_scroll) / float(maxi(1, list.size() - fit))
		draw_rect(Rect2(track.position.x, ty, 5, hh), Color(UITheme.GOLD, 0.5))

	draw_line(Vector2(SIDE_X - 8, 0), Vector2(SIDE_X - 8, SIZE.y), Color(UITheme.BORDER, 0.8), 1.0)
	UITheme.draw_fit(self, tf, Vector2(SIDE_X, 22), L.t("lf_saved").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, SIZE.x - SIDE_X, 15, UITheme.GOLD)
	UITheme.draw_fit(self, UITheme.font_body, Vector2(SIDE_X, 44), L.t("lf_saved_hint"), HORIZONTAL_ALIGNMENT_LEFT, SIZE.x - SIDE_X - 4, 11, UITheme.TEXT_DIM)
	UITheme.draw_fit(self, UITheme.font_body, Vector2(SIDE_X, 60), L.t("lf_saved_hint2"), HORIZONTAL_ALIGNMENT_LEFT, SIZE.x - SIDE_X - 4, 11, UITheme.TEXT_DIM)
	for i in SAVE_SLOTS:
		var y: float = 92 + i * 46
		var has: bool = str(_saved[i]["code"]) != ""
		UITheme.draw_fit(self, bf, Vector2(SIDE_X, y + 19), str(i + 1), HORIZONTAL_ALIGNMENT_RIGHT, 24, 13, UITheme.GOLD if has else UITheme.TEXT_DIM)
		if has:
			_btn(Rect2(SIDE_X + 156, y, 60, 28), L.t("lf_load"), UITheme.GREEN, "load", i)
		_btn(Rect2(SIDE_X + 220, y, 62, 28), L.t("lf_store"), UITheme.GOLD, "store", i)
	if _help:
		_draw_help()

	if _msg != "":
		var mr: = Rect2(LIST_W * 0.5 - 200, SIZE.y - 34, 400, 28)
		draw_style_box(UITheme.box(Color(0.05, 0.05, 0.07, 0.95), UITheme.BAD if _msg_bad else UITheme.GREEN, 1, 6), mr)
		UITheme.draw_fit(self, bf, Vector2(mr.position.x, mr.get_center().y + 5), _msg, HORIZONTAL_ALIGNMENT_CENTER, mr.size.x, 13, UITheme.BAD if _msg_bad else UITheme.GREEN)



func _draw_help() -> void :
	var r: = Rect2(0, 44, LIST_W, SIZE.y - 48)
	draw_style_box(UITheme.box(Color(0.03, 0.035, 0.05, 0.98), Color(UITheme.GOLD, 0.6), 1, 6), r)
	var tf: Font = UITheme.font_title
	var bf: Font = UITheme.font_body
	UITheme.draw_fit(self, tf, Vector2(r.position.x + 18, r.position.y + 30), L.t("lf_help_title").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 36, 16, UITheme.GOLD)
	var y: float = r.position.y + 50
	var w: float = r.size.x - 60
	var fs: = 14
	for i in 8:
		var key: String = "lf_help_ex" if i == 7 else "lf_help_%d" % (i + 1)
		var txt: String = L.t(key)
		var col: Color = UITheme.GREEN if i == 4 else (Color("e9b85a") if i == 7 else UITheme.TEXT)
		if i < 7:
			draw_circle(Vector2(r.position.x + 26, y + 9), 9.0, Color(UITheme.GOLD, 0.2))
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(r.position.x + 17, y + 13), str(i + 1), HORIZONTAL_ALIGNMENT_CENTER, 18, 11, UITheme.GOLD)
		else:
			y += 6
		draw_multiline_string(bf, Vector2(r.position.x + 44, y + 13), txt, HORIZONTAL_ALIGNMENT_LEFT, w, fs, -1, col)
		y += bf.get_multiline_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, w, fs).y + 10
	UITheme.draw_fit(self, bf, Vector2(r.position.x, r.end.y - 12), L.t("lf_help_close"), HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 11, UITheme.TEXT_DIM)


func _gui_input(ev: InputEvent) -> void :
	if editor.visible:
		return
	if _help and ev is InputEventMouseButton and ev.pressed:
		_help = false
		queue_redraw()
		accept_event()
		return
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
		if ev.button_index == MOUSE_BUTTON_WHEEL_UP or ev.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_scroll = clampi(_scroll + (1 if ev.button_index == MOUSE_BUTTON_WHEEL_DOWN else -1) * 2, 0, maxi(0, rules().size() - _rows_fit()))
			queue_redraw()
			accept_event()
		elif ev.button_index == MOUSE_BUTTON_LEFT:
			for h: Array in _hits:
				if (h[0] as Rect2).has_point(ev.position):
					_click(str(h[1]), h[2])
					break
			accept_event()


func _click(kind: String, v: Variant) -> void :
	Sfx.play("click")
	var list: Array = rules()
	match kind:
		"help":
			_help = true
		"new":
			if list.size() >= LootFilter.MAX_RULES:
				flash(L.t("err_lf_max"), true)
				return
			editor.open(-1, LootFilter.new_rule())
		"edit":
			editor.open(int(v), (list[int(v)] as Dictionary).duplicate(true))
		"on":
			send.emit({"a": "lf", "gem": "on", "idx": int(v), "on": not bool(list[int(v)]["on"])})
		"up":
			if int(v) > 0:
				send.emit({"a": "lf", "gem": "move", "idx": int(v), "to": int(v) - 1})
		"down":
			if int(v) < list.size() - 1:
				send.emit({"a": "lf", "gem": "move", "idx": int(v), "to": int(v) + 1})
		"del":
			send.emit({"a": "lf", "gem": "del", "idx": int(v)})
		"copy":
			DisplayServer.clipboard_set(LootFilter.export_code(sim.st["lf"]))
			flash(L.t("lf_copied"))
		"paste":
			_load_code(DisplayServer.clipboard_get())
		"clear":
			if not list.is_empty():
				note.emit(L.t("lf_clear_ask"), false)
		"load":
			_load_code(str(_saved[int(v)]["code"]))
		"store":
			_saved[int(v)]["code"] = LootFilter.export_code(sim.st["lf"])
			if str(_saved[int(v)]["name"]) == "":
				_saved[int(v)]["name"] = L.t("lf_slot_name", [int(v) + 1])
				(_names[int(v)] as LineEdit).text = str(_saved[int(v)]["name"])
			_store_saved()
			flash(L.t("lf_stored"))
	queue_redraw()


func clear_all() -> void :
	send.emit({"a": "lf", "gem": "clear"})


func _load_code(code: String) -> void :
	var f: Variant = LootFilter.import_code(code)
	if f == null:
		flash(L.t("lf_bad_code"), true)
		return
	send.emit({"a": "lf", "gem": "load", "code": code.strip_edges()})
	flash(L.t("lf_loaded"))




class Editor extends Control:
	var view: LootFilterView
	var idx: = -1
	var r: Dictionary = {}
	var _hits: Array = []
	var _hover: = -1
	var _pick: = -1
	var _tpage: = 0
	var _keys: Array = []

	const SLOT_ROWS: Array = [["", "weapon", "armor", "jewelry"], 
		["w:sword", "w:greatsword", "w:mace", "w:spear", "w:bow", "w:dagger", "w:staff", "w:wand", "w:knuckle"], 
		["helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring"]]

	var _il_edit: Array = []

	func _init(v: LootFilterView) -> void :
		view = v
		mouse_filter = Control.MOUSE_FILTER_STOP
		z_index = 5
		for k in 2:
			var le: = LineEdit.new()
			le.max_length = 5
			le.alignment = HORIZONTAL_ALIGNMENT_CENTER
			le.visible = false
			le.add_theme_font_size_override("font_size", 13)
			le.add_theme_stylebox_override("normal", UITheme.box(Color(0, 0, 0, 0.35), Color(UITheme.BORDER, 0.8), 1, 4, 4, 1))
			le.add_theme_stylebox_override("focus", UITheme.box(Color(0, 0, 0, 0.5), Color(UITheme.GOLD, 0.8), 1, 4, 4, 1))
			var kk: = k
			le.text_changed.connect( func(t: String) -> void :
				var digits: = ""
				for ch: String in t:
					if ch >= "0" and ch <= "9":
						digits += ch
				if digits != t:
					var at: int = le.caret_column
					le.text = digits
					le.caret_column = mini(at, digits.length())
				r["i0" if kk == 0 else "i1"] = clampi(int(digits), 0, LootFilter.IL_MAX) if digits != "" else 0
				queue_redraw())
			le.text_submitted.connect( func(_t: String) -> void : le.release_focus())
			add_child(le)
			_il_edit.append(le)
		for k: String in Sim.sell_keep_keys():
			_keys.append(k)

	func open(i: int, rule: Dictionary) -> void :
		idx = i
		r = rule
		_pick = -1
		visible = true
		queue_redraw()

	func _hit(rc: Rect2, kind: String, val: Variant = null) -> bool:
		_hits.append([rc, kind, val])
		return _hover == _hits.size() - 1

	func _chip(rc: Rect2, text: String, col: Color, on: bool, kind: String, val: Variant = null, fs: int = 12) -> void :
		var hot: bool = _hit(rc, kind, val)
		draw_style_box(UITheme.box(Color(col, 0.32) if on else (Color(col, 0.15) if hot else Color(1, 1, 1, 0.03)), Color(col, 0.95) if on or hot else Color(col, 0.28), 1, 4), rc)
		UITheme.draw_fit(self, UITheme.font_body if not on else UITheme.font_bold, Vector2(rc.position.x + 2, rc.get_center().y + fs * 0.36), text, HORIZONTAL_ALIGNMENT_CENTER, rc.size.x - 4, fs, Color.WHITE if on or hot else UITheme.TEXT)

	func _label(y: float, key: String) -> void :
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(16, y + 17), L.t(key).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 120, 11, UITheme.GOLD)

	func _draw() -> void :
		_hits.clear()
		var w: float = size.x
		for le0: LineEdit in _il_edit:
			le0.visible = false
			le0.placeholder_text = L.t("lf_off")
		draw_style_box(UITheme.box(Color(0.035, 0.04, 0.055, 0.99), Color(UITheme.GOLD, 0.5), 1, 6), Rect2(Vector2.ZERO, size))
		UITheme.draw_fit(self, UITheme.font_title, Vector2(16, 26), (L.t("lf_new_title") if idx < 0 else L.t("lf_edit_title", [idx + 1])).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 200, 15, UITheme.GOLD)


		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(w - 16 - 4 * 100 - 90, 25), L.t("lf_for").to_upper(), HORIZONTAL_ALIGNMENT_RIGHT, 84, 11, UITheme.GOLD)
		var kinds: Array = [["lf_k_gear", "e9b85a"], ["lf_k_kon", "ff9a3d"], ["lf_k_sigil", "ffd36b"], ["lf_k_charm", "c9a0ff"]]
		for ki_i in 4:
			_chip(Rect2(w - 16 - (4 - ki_i) * 100, 8, 96, 26), L.t(str(kinds[ki_i][0])), Color(str(kinds[ki_i][1])), int(r.get("k", 0)) == ki_i, "kind", ki_i, 12)
		var y: = 40.0

		_label(y, "lf_action")
		var kon: bool = int(r.get("k", 0)) >= 1
		for a in (2 if kon else 3):
			_chip(Rect2(130 + a * 120, y, 114, 26), L.t("lf_act_%d" % a), LootFilterView.ACT_COL[a], int(r["a"]) == a, "act", a, 13)
		if int(r.get("k", 0)) == 1:
			UITheme.draw_fit(self, UITheme.font_body, Vector2(374, y + 18), L.t("lf_kon_salv"), HORIZONTAL_ALIGNMENT_LEFT, w - 390, 11, UITheme.TEXT_DIM)
		y += 36
		if int(r.get("k", 0)) >= LootFilter.K_SIGIL:
			_draw_trade(y, w)
		elif int(r.get("k", 0)) == 1:
			_draw_kon(y, w)
		else:
			_draw_gear(y, w)

		var by: float = size.y - 42
		_chip(Rect2(16, by, 150, 32), L.t("lf_save"), UITheme.GREEN, false, "save", null, 13)
		_chip(Rect2(172, by, 120, 32), L.t("lf_cancel"), Color("c9c2b4"), false, "cancel", null, 13)
		if idx >= 0:
			_chip(Rect2(w - 146, by, 130, 32), L.t("lf_delete"), UITheme.BAD, false, "delete", null, 13)

		var pv: Array = _preview()
		var pcol: Color = LootFilterView.ACT_COL[clampi(int(r["a"]), 0, 2)]
		UITheme.draw_fit(self, UITheme.font_body, Vector2(300, by + 21), L.t("lf_preview", [pv[0], pv[1]]), HORIZONTAL_ALIGNMENT_LEFT, (w - 156 if idx >= 0 else w - 16) - 300, 12, pcol if int(pv[0]) > 0 else UITheme.TEXT_DIM)

		if _pick >= 0:
			_draw_picker()

	func _draw_gear(y: float, w: float) -> void :

		_label(y, "lf_slot")
		for ri in SLOT_ROWS.size():
			var row: Array = SLOT_ROWS[ri]
			var cw: float = (w - 146.0) / 9.0 if ri > 0 else 110.0
			for ci in row.size():
				var sl: String = str(row[ci])
				_chip(Rect2(130 + ci * cw, y + ri * 27, cw - 4, 24), LootFilterView.slot_label(sl), Color("e9b85a"), str(r["sl"]) == sl, "slot", sl, 11)
		y += 3 * 27 + 6

		_label(y, "lf_rarity")
		_chip(Rect2(130, y, 96, 24), L.t("lf_any"), Color("c9c2b4"), int(r["rm"]) == 0, "rar_any", null, 11)
		var rw: float = (w - 16.0 - 230.0) / LootFilter.RAR_BITS
		for b in LootFilter.RAR_BITS:
			_chip(Rect2(230 + b * rw, y, rw - 4, 24), L.t(LootFilterView.RAR_NAMES[b]), UITheme.RARITY[b], (int(r["rm"]) & (1 << b)) != 0, "rar", b, 11)
		y += 30

		_label(y, "lf_il")
		for k in 2:
			var key: String = "i0" if k == 0 else "i1"
			var x0: float = 130 + k * 265
			UITheme.draw_fit(self, UITheme.font_body, Vector2(x0, y + 17), L.t("lf_il_from" if k == 0 else "lf_il_to"), HORIZONTAL_ALIGNMENT_LEFT, 40, 12, UITheme.TEXT_DIM)
			_chip(Rect2(x0 + 42, y, 26, 24), "«", Color("c9c2b4"), false, "il", [key, -10], 13)
			_chip(Rect2(x0 + 70, y, 26, 24), "−", Color("c9c2b4"), false, "il", [key, -1], 13)
			var le: LineEdit = _il_edit[k]
			le.position = Vector2(x0 + 99, y)
			le.size = Vector2(70, 24)
			le.visible = _pick < 0
			if not le.has_focus():
				le.text = str(int(r[key])) if int(r[key]) > 0 else ""
			_chip(Rect2(x0 + 172, y, 26, 24), "+", Color("c9c2b4"), false, "il", [key, 1], 13)
			_chip(Rect2(x0 + 200, y, 26, 24), "»", Color("c9c2b4"), false, "il", [key, 10], 13)
		y += 30

		_label(y, "lf_sock")
		var so_opts: Array = [[-1, L.t("lf_any")], [0, L.t("lf_none")], [1, "1+"], [2, "2+"], [3, "3+"]]
		for i in so_opts.size():
			_chip(Rect2(130 + i * 52, y, 49, 24), str(so_opts[i][1]), Color("6fb7ff"), int(r["so"]) == int(so_opts[i][0]), "so", int(so_opts[i][0]), 11)

		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(400, y + 17), L.t("lf_shiny").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 74, 11, UITheme.GOLD)
		var tri: Array = [[-1, "lf_any"], [1, "lf_yes"], [0, "lf_no"]]
		for i2 in 3:
			_chip(Rect2(476 + i2 * 64, y, 60, 24), L.t(str(tri[i2][1])), Color("ffe04a"), int(r.get("sh", -1)) == int(tri[i2][0]), "sh", int(tri[i2][0]), 11)

		y += 30
		_label(y, "lf_plus")
		for i3 in 3:
			_chip(Rect2(130 + i3 * 64, y, 60, 24), L.t(str(tri[i3][1])), Color("ff8a5a"), int(r.get("pl", -1)) == int(tri[i3][0]), "pl", int(tri[i3][0]), 11)

		for k4 in 2:
			var ukey: String = "u0" if k4 == 0 else "u1"
			var ux: float = 334 + k4 * 150
			UITheme.draw_fit(self, UITheme.font_body, Vector2(ux, y + 17), L.t("lf_il_from" if k4 == 0 else "lf_il_to"), HORIZONTAL_ALIGNMENT_LEFT, 40, 12, UITheme.TEXT_DIM)
			_chip(Rect2(ux + 42, y, 26, 24), "−", Color("ff8a5a"), false, "upr", [ukey, -1], 13)
			var uv: int = int(r.get(ukey, 0))
			draw_style_box(UITheme.box(Color(0, 0, 0, 0.3), Color("ff8a5a", 0.4), 1, 4), Rect2(ux + 71, y, 44, 24))
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(ux + 71, y + 17), ("+%d" % uv) if uv > 0 else L.t("lf_off"), HORIZONTAL_ALIGNMENT_CENTER, 44, 12, Color.WHITE if uv > 0 else UITheme.TEXT_DIM)
			_chip(Rect2(ux + 118, y, 26, 24), "+", Color("ff8a5a"), false, "upr", [ukey, 1], 13)
		y += 26

		var pnote: String = L.t("lf_plus_note")
		if int(r.get("sh", -1)) == 1 and int(r.get("pl", -1)) == 1:
			pnote = L.t("lf_both_note")
		UITheme.draw_fit(self, UITheme.font_body, Vector2(130, y + 11), pnote, HORIZONTAL_ALIGNMENT_LEFT, w - 146, 11, UITheme.GOLD if pnote != L.t("lf_plus_note") else UITheme.TEXT_DIM)
		y += 20

		_label(y, "lf_ue")
		for i5 in 3:
			_chip(Rect2(130 + i5 * 56, y, 52, 24), L.t(str(tri[i5][1])), UITheme.UBER_RARE, int(r.get("ue", -1)) == int(tri[i5][0]), "ue", int(tri[i5][0]), 11)
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(306, y + 17), L.t("lf_tn").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 92, 11, UITheme.GOLD)
		var tn_opts: Array = [0, 1, 2, 3, 4]
		for i6 in tn_opts.size():
			_chip(Rect2(400 + i6 * 34, y, 31, 24), L.t("lf_off") if i6 == 0 else "%d+" % int(tn_opts[i6]), Color("e9b85a"), int(r.get("tn", 0)) == int(tn_opts[i6]), "tn", int(tn_opts[i6]), 11)
		for i7 in 3:
			var ttc: Color = Color(str(LootFilterView.TIER_COLS[i7]))
			_chip(Rect2(574 + i7 * 32, y, 29, 24), "T%d" % i7, ttc, int(r.get("tt", 1)) == i7, "tt", i7, 11)
		y += 32

		_label(y, "lf_values")
		var st: Array = r["st"]
		var ok_keys: Array = LootFilter.keys_for(str(r["sl"]))
		var nx: float = 130.0
		var name_w: float = 196.0
		var px: float = nx + name_w + 8.0
		var pw: float = 42.0
		UITheme.draw_fit(self, UITheme.font_body, Vector2(px, y + 2), L.t("lf_tier_hint"), HORIZONTAL_ALIGNMENT_LEFT, (ForgeData.TIERS + 1) * pw, 10, UITheme.TEXT_DIM)
		y += 8
		var any_bad: = false
		for i in LootFilter.MAX_STATS:
			var cy: float = y + i * 28
			if i < st.size():
				var key: String = str(st[i][0])
				var fits: bool = key in ok_keys
				_chip(Rect2(nx, cy, name_w, 24), MenuPanel._keep_name(key), Color("e9b85a") if fits else UITheme.BAD, true, "pick", i, 12)
				var t: int = int(st[i][1])
				for tt in ForgeData.TIERS + 1:
					var tc: Color = Color(str(LootFilterView.TIER_COLS[clampi(tt, 0, 5)])) if tt < ForgeData.TIERS else Color("c9c2b4")
					var lab: String = ("T%d" % tt) if tt < ForgeData.TIERS else L.t("lf_any")
					_chip(Rect2(px + tt * pw, cy, pw - 3, 24), lab, tc, t == tt, "tier_set", [i, tt], 11)
				_chip(Rect2(px + (ForgeData.TIERS + 1) * pw + 4, cy, 26, 24), "✕", UITheme.BAD, false, "unstat", i, 12)
				any_bad = any_bad or not fits
			elif i == st.size():
				_chip(Rect2(nx, cy, name_w, 24), "+ " + L.t("lf_pick"), Color("e9b85a"), false, "pick", i, 12)
				if st.is_empty():
					UITheme.draw_fit(self, UITheme.font_body, Vector2(px, cy + 16), L.t("lf_no_values"), HORIZONTAL_ALIGNMENT_LEFT, size.x - px - 12, 11, UITheme.TEXT_DIM)
		y += maxi(1, mini(st.size() + 1, LootFilter.MAX_STATS)) * 28 + 6
		if any_bad:
			UITheme.draw_fit(self, UITheme.font_body, Vector2(130, y + 6), L.t("lf_stat_bad"), HORIZONTAL_ALIGNMENT_LEFT, size.x - 146, 11, UITheme.BAD)
			y += 20
		if st.size() >= 2:
			_label(y, "lf_need")
			_chip(Rect2(130, y, 80, 24), L.t("lf_need_all"), Color("e9b85a"), int(r["n"]) <= 0 or int(r["n"]) >= st.size(), "need", 0, 11)
			for n in range(1, st.size()):
				_chip(Rect2(214 + (n - 1) * 100, y, 96, 24), L.t("lf_need_n", [n]), Color("e9b85a"), int(r["n"]) == n, "need", n, 11)


	const KON_SLOT_ROWS: Array = [["", "armor", "jewelry"], ["helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring"]]


	func _draw_trade(y: float, w: float) -> void :
		_label(y, "lf_rarity")
		_chip(Rect2(130, y, 96, 24), L.t("lf_any"), Color("c9c2b4"), int(r["rm"]) == 0, "rar_any", null, 11)
		var rw: float = (w - 16.0 - 230.0) / LootFilter.TRADE_RAR_BITS
		for b in LootFilter.TRADE_RAR_BITS:
			var rar: int = LootFilter.TRADE_RAR_MIN + b
			_chip(Rect2(230 + b * rw, y, rw - 4, 24), L.t("rar_" + Defs.RARITY_KEYS[rar]), UITheme.RARITY[rar], (int(r["rm"]) & (1 << b)) != 0, "rar", b, 11)
		y += 32
		draw_multiline_string(UITheme.font_body, Vector2(130, y + 12), L.t("lf_trade_note"), HORIZONTAL_ALIGNMENT_LEFT, w - 146, 11, -1, UITheme.TEXT_DIM)
		y += 24

		var sig_k: bool = int(r["k"]) == LootFilter.K_SIGIL
		var ki: Array = r.get("ki", [])
		_label(y, "lf_trade_items")
		UITheme.draw_fit(self, UITheme.font_body, Vector2(130, y + 16), L.t("lf_trade_pick", [ki.size()]), HORIZONTAL_ALIGNMENT_LEFT, 300, 12, Color("ffd36b") if not ki.is_empty() else UITheme.TEXT_DIM)
		if not ki.is_empty():
			_chip(Rect2(440, y, 90, 24), L.t("lf_trade_clear"), UITheme.BAD, false, "tclear", null, 11)
		var list: Array = []
		var src: Dictionary = SigilData.SIGILS if sig_k else BlessData.BLESSINGS
		for tid: String in src:
			var td: Dictionary = src[tid]
			if not sig_k and td.get("ult", false):
				continue
			var trar: int = int(td.get("t", 3)) if sig_k else int(td.get("rar", 2))
			var tb: int = trar - LootFilter.TRADE_RAR_MIN
			if int(r["rm"]) != 0 and not (tb >= 0 and (int(r["rm"]) & (1 << tb)) != 0) and not (tid in ki):
				continue
			list.append([tid, trar, L.item_name(Items.make_sigil(tid)).trim_suffix(" Sigil") if sig_k else L.x(str(td.get("name", tid)))])
		list.sort_custom( func(a: Array, b: Array) -> bool: return [int(a[1]), str(a[2])] < [int(b[1]), str(b[2])])
		var cols: = 4
		var rows: = 8
		var per: int = cols * rows
		var pages: int = maxi(1, (list.size() + per - 1) / per)
		_tpage = clampi(_tpage, 0, pages - 1)
		_chip(Rect2(w - 16 - 150, y, 30, 24), "‹", Color("c9c2b4"), false, "tpage", -1, 13)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(w - 16 - 116, y + 16), "%d / %d" % [_tpage + 1, pages], HORIZONTAL_ALIGNMENT_CENTER, 82, 12, UITheme.TEXT)
		_chip(Rect2(w - 16 - 30, y, 30, 24), "›", Color("c9c2b4"), false, "tpage", 1, 13)
		y += 30
		var cw2: float = (w - 146.0) / cols
		var hov: = ""
		for i in range(_tpage * per, mini(list.size(), (_tpage + 1) * per)):
			var j: int = i - _tpage * per
			var tid2: String = str(list[i][0])
			var rc: = Rect2(130 + (j % cols) * cw2, y + (j / cols) * 32, cw2 - 4, 28)
			var on: bool = tid2 in ki
			var hot: bool = _hit(rc, "tpick", tid2)
			if hot:
				hov = tid2
			var col: Color = UITheme.RARITY[clampi(int(list[i][1]), 0, Defs.Rarity.DIVINE)]
			draw_style_box(UITheme.box(Color(col, 0.3) if on else (Color(col, 0.13) if hot else Color(1, 1, 1, 0.03)), Color(col, 0.95) if on or hot else Color(col, 0.25), 1, 4), rc)
			var it2: Dictionary = Items.make_sigil(tid2) if sig_k else Items.make_bless(tid2)
			var tex: Texture2D = Art.icon(it2)
			if tex != null:
				draw_texture_rect(tex, Rect2(rc.position.x + 3, rc.position.y + 2, 24, 24), false)
			UITheme.draw_fit(self, UITheme.font_bold if on else UITheme.font_body, Vector2(rc.position.x + 31, rc.position.y + 19), str(list[i][2]), HORIZONTAL_ALIGNMENT_LEFT, rc.size.x - 35, 11, Color.WHITE if on or hot else UITheme.TEXT)
		if hov != "":
			var hd: Dictionary = src[hov]
			var hy: float = y + rows * 32 + 4
			var htxt: String = (LootFilterView.sigil_text(hov) + "  ·  " + L.t("slot_" + str(hd.get("slot", "")))) if sig_k else (L.x(str(hd.get("name", hov))) + ":  " + L.uq_desc(hd))
			draw_multiline_string(UITheme.font_body, Vector2(130, hy + 12), htxt, HORIZONTAL_ALIGNMENT_LEFT, w - 146, 11, 3, UITheme.TEXT_DIM)

	func _draw_kon(y: float, w: float) -> void :
		_label(y, "lf_slot")
		for ri in KON_SLOT_ROWS.size():
			var row: Array = KON_SLOT_ROWS[ri]
			var cw: float = (w - 146.0) / 9.0 if ri > 0 else 110.0
			for ci in row.size():
				var sl: String = str(row[ci])
				_chip(Rect2(130 + ci * cw, y + ri * 28, cw - 4, 24), LootFilterView.slot_label(sl), Color("e9b85a"), str(r["sl"]) == sl, "slot", sl, 11)
		y += 2 * 28 + 10
		_label(y, "lf_kon_items")
		var sl2: String = str(r["sl"])
		var ki: Array = r.get("ki", [])
		if sl2 == "" or sl2 == "armor" or sl2 == "jewelry":
			draw_multiline_string(UITheme.font_body, Vector2(130, y + 16), L.t("lf_kon_slot_hint"), HORIZONTAL_ALIGNMENT_LEFT, w - 146, 13, -1, UITheme.TEXT_DIM)
			return
		UITheme.draw_fit(self, UITheme.font_body, Vector2(130, y + 16), L.t("lf_kon_pick", [ki.size()]), HORIZONTAL_ALIGNMENT_LEFT, w - 146, 12, Color("ff9a3d") if not ki.is_empty() else UITheme.TEXT_DIM)
		y += 26
		var list: Array = LootFilter.kon_for(sl2)
		list.sort_custom( func(a: String, b: String) -> bool: return str(KonData.ITEMS[a]["name"]) < str(KonData.ITEMS[b]["name"]))
		var cols: = 4
		var cw2: float = (w - 146.0) / cols
		var hov_kid: = ""
		for i in list.size():
			var kid: String = str(list[i])
			var rc: = Rect2(130 + (i % cols) * cw2, y + (i / cols) * 38, cw2 - 4, 34)
			var on: bool = kid in ki
			var hot: bool = _hit(rc, "kon", kid)
			if hot:
				hov_kid = kid
			var col: = Color("ff9a3d")
			draw_style_box(UITheme.box(Color(col, 0.3) if on else (Color(col, 0.13) if hot else Color(1, 1, 1, 0.03)), Color(col, 0.95) if on or hot else Color(col, 0.25), 1, 4), rc)
			var tex: Texture2D = Art.icon(Items.make_kon(kid))
			if tex != null:
				draw_texture_rect(tex, Rect2(rc.position.x + 4, rc.position.y + 3, 28, 28), false, Color.WHITE if on or hot else Color(1, 1, 1, 0.75))
			var kname: String = L.item_name(Items.make_kon(kid))
			var kf: Font = UITheme.font_bold if on else UITheme.font_body
			var kcol: Color = Color.WHITE if on or hot else UITheme.TEXT
			var tw: float = rc.size.x - 42
			if kf.get_string_size(kname, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x <= tw:
				UITheme.draw_fit(self, kf, Vector2(rc.position.x + 37, rc.get_center().y + 5), kname, HORIZONTAL_ALIGNMENT_LEFT, tw, 12, kcol)
			else:

				draw_multiline_string(kf, Vector2(rc.position.x + 37, rc.position.y + 14), kname, HORIZONTAL_ALIGNMENT_LEFT, tw, 11, 2, kcol)

		var ey: float = y + ceilf(list.size() / float(cols)) * 38 + 6
		if hov_kid != "":
			draw_multiline_string(UITheme.font_body, Vector2(130, ey + 14), L.item_name(Items.make_kon(hov_kid)) + ":  " + L.x(str(KonData.ITEMS[hov_kid]["desc"])), 
				HORIZONTAL_ALIGNMENT_LEFT, w - 146, 13, 3, UITheme.KON.lightened(0.18))

	func _draw_picker() -> void :
		var pr: = Rect2(8, 40, size.x - 16, size.y - 48)
		_hits.append([pr, "_eat", null])
		draw_style_box(UITheme.box(Color(0.03, 0.035, 0.05, 0.995), Color(UITheme.GOLD, 0.6), 1, 6), pr)
		UITheme.draw_fit(self, UITheme.font_title, Vector2(pr.position.x + 12, pr.position.y + 24), L.t("lf_pick").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, 300, 13, UITheme.GOLD)
		_chip(Rect2(pr.end.x - 36, pr.position.y + 6, 28, 24), "×", Color("c9c2b4"), false, "pick_close", null, 14)
		var cols: = 4
		var cw: float = (pr.size.x - 24.0) / cols
		var used: = {}
		for w2: Array in r["st"]:
			used[str(w2[0])] = true
		var keys: Array = LootFilter.keys_for(str(r["sl"]))
		for i in keys.size():
			var k: String = str(keys[i])
			var rc: = Rect2(pr.position.x + 12 + (i % cols) * cw, pr.position.y + 40 + (i / cols) * 24, cw - 4, 21)
			_chip(rc, MenuPanel._keep_name(k), Color("e9b85a"), used.has(k), "pick_key", k, 11)

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			for le1: LineEdit in _il_edit:
				le1.release_focus()
		if ev is InputEventMouseMotion:
			var h: = -1
			for i in _hits.size():
				if (_hits[i][0] as Rect2).has_point(ev.position):
					h = i
			if h != _hover:
				_hover = h
				mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if h >= 0 and str(_hits[h][1]) != "_eat" else Control.CURSOR_ARROW
				queue_redraw()
		elif ev is InputEventMouseButton and ev.pressed:
			if ev.button_index == MOUSE_BUTTON_LEFT or ev.button_index == MOUSE_BUTTON_RIGHT:
				var found: Array = []
				for h: Array in _hits:
					if (h[0] as Rect2).has_point(ev.position):
						found = h
				if not found.is_empty():
					_click(str(found[1]), found[2], ev.button_index == MOUSE_BUTTON_RIGHT, ev.shift_pressed)
				elif ev.button_index == MOUSE_BUTTON_RIGHT and _pick >= 0:
					_pick = -1
			accept_event()
			queue_redraw()

	func _click(kind: String, v: Variant, right: bool, shift: bool) -> void :
		if _pick >= 0 and not (kind in ["pick_key", "pick_close", "_eat"]):
			return
		if kind != "_eat":
			Sfx.play("click")
		match kind:
			"act":
				r["a"] = int(v)
			"kind":
				if int(r.get("k", 0)) != int(v):
					r["k"] = int(v)
					r["sl"] = ""
					r["ki"] = []
					r["rm"] = 0
					if int(v) >= 1 and int(r["a"]) == LootFilter.ACT_SALV:
						r["a"] = LootFilter.ACT_SELL
			"kon":
				var ki2: Array = r.get("ki", [])
				if str(v) in ki2:
					ki2.erase(str(v))
				elif ki2.size() < LootFilter.KON_PICK_MAX:
					ki2.append(str(v))
				r["ki"] = ki2
			"slot":
				r["sl"] = str(v)
				if int(r.get("k", 0)) == 1:
					var keep: Array = []
					var ok_k: Array = LootFilter.kon_for(str(v))
					for kk: Variant in r.get("ki", []):
						if str(kk) in ok_k:
							keep.append(kk)
					r["ki"] = keep
			"rar_any":
				r["rm"] = 0
			"rar":
				r["rm"] = int(r["rm"]) ^ (1 << int(v))
			"il":
				var key: String = str(v[0])
				var step: int = (100 if absi(int(v[1])) >= 10 else (50 if shift else 10)) * signi(int(v[1]))
				var cur: int = int(r[key])
				if cur <= 0 and step > 0:
					cur = _gear_il()
				else:
					cur += step
				r[key] = clampi(cur, 0, LootFilter.IL_MAX)
			"il_off":
				r[str(v)] = 0
			"so":
				r["so"] = int(v)
			"sh":
				r["sh"] = int(v)
			"pl":
				r["pl"] = int(v)
				if int(v) >= 0:
					r["u0"] = 0
					r["u1"] = 0
			"upr":
				var uk: String = str(v[0])
				r[uk] = clampi(int(r.get(uk, 0)) + int(v[1]), 0, LootFilter.UP_MAX)
				if int(r.get("u0", 0)) > 0 or int(r.get("u1", 0)) > 0:
					r["pl"] = -1
			"ue":
				r["ue"] = int(v)
			"tn":
				r["tn"] = int(v)
			"tt":
				r["tt"] = int(v)
			"tpick":
				var tk2: Array = r.get("ki", [])
				if str(v) in tk2:
					tk2.erase(str(v))
				elif tk2.size() < LootFilter.TRADE_PICK_MAX:
					tk2.append(str(v))
				r["ki"] = tk2
			"tpage":
				_tpage = maxi(0, _tpage + int(v))
			"tclear":
				r["ki"] = []
			"pick":
				_pick = int(v)
			"pick_close":
				_pick = -1
			"pick_key":
				var st: Array = r["st"]
				var k: String = str(v)
				var have: = -1
				for i in st.size():
					if str(st[i][0]) == k:
						have = i
				if have >= 0:
					if have != _pick:
						return
				elif _pick < st.size():
					st[_pick] = [k, int(st[_pick][1])]
				elif st.size() < LootFilter.MAX_STATS:
					st.append([k, ForgeData.TIERS])
				_pick = -1
			"tier_set":
				(r["st"] as Array)[int(v[0])][1] = int(v[1])
			"unstat":
				(r["st"] as Array).remove_at(int(v))
				r["n"] = clampi(int(r["n"]), 0, (r["st"] as Array).size())
			"need":
				r["n"] = int(v)
			"save":
				var c: Variant = LootFilter.clean_rule(r)
				if c == null:
					view.flash(L.t("err_lf_bad"), true)
					return
				view.send.emit({"a": "lf", "gem": "set", "idx": idx, "rc": LootFilter.rule_code(c)})
				visible = false
				view.queue_redraw()
			"cancel":
				visible = false
				view.queue_redraw()
			"delete":
				view.send.emit({"a": "lf", "gem": "del", "idx": idx})
				visible = false
				view.queue_redraw()


	func _preview() -> Array:
		if view.sim == null:
			return [0, 0]
		var c: Variant = LootFilter.clean_rule(r)
		var hit: = 0
		var tot: = 0
		var kk: int = int(r.get("k", 0))
		for it: Dictionary in view.sim.st["inv"] + view.sim.st["loot"]:
			var of_kind: bool = [LootFilter.is_gear(it), Items.is_kon(it), Items.is_sigil(it), Items.is_bless(it)][clampi(kk, 0, 3)]
			if not of_kind:
				continue
			tot += 1
			if c != null and LootFilter.matches(c, it):
				hit += 1
		return [hit, tot]

	func _gear_il() -> int:
		if view.sim == null:
			return 100
		var sum: = 0
		var n: = 0
		for e: Variant in view.sim.st["hero"]["equip"].values():
			if typeof(e) == TYPE_DICTIONARY and Defs.ITEM_POOLS.has(str(e.get("slot", "")).trim_suffix("2")):
				sum += Items.item_level(e)
				n += 1
		return 100 if n == 0 else maxi(10, sum / n / 10 * 10)
