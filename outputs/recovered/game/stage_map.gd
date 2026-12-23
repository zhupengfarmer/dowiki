class_name StageMap
extends Control








signal stage_clicked(zone: int, depth: int)
signal stage_selected(zone: int, depth: int)
signal diff_changed
signal uber_clicked(id: String)
signal endless_clicked(n: int)

const HEADER: = 44.0
const FOOTER: = 40.0

const PATH_Y: Array[float] = [0.78, 0.56, 0.4, 0.55, 0.78, 0.7, 0.64]
const COL_SILVER: = Color("cfd8e6")
const COL_BOSS_GOLD: = Color("f0c24a")
const COL_SKULL: = Color("e2362c")

var sim: Sim
var zone: = 1
var sel: = 1
var diff: = 0
var diff_btns: Array = []
var _hover: = 0
var _hover_zone: = 0
var _time: = 0.0
var _prev: Button
var _next: Button
var _title: Label
var _sub: Label
var _keys: Label
var _note: = ""
var _note_t: = -100.0
var _lock_hover: = -1
var _air: UiFx.Motes
var _air_zone: = ""
var uber_mode: = false
var ub_sel: = ""
var _ub_tabs: = {}
var endless_mode: = false
var en_pick: = 1
var _en: Control
var _en_desc: Label
var _en_power: Label
var _en_mods: Label
var _en_rec: Label
var _en_loot: Label
var _en_lock: Label
var _en_stage: Label
var _en_kind: Label
var _en_prev: Button
var _en_next: Button
var _en_prev10: Button
var _en_next10: Button
var _en_top: Button
var _en_go: Button
var _en_leave: Button
var _uber_btn: Button
var endless_btn: Button
var _ub: Control
var _ub_name: Label
var _ub_desc: Label
var _ub_mech: Label
var _ub_mech_rt: RichTextLabel
var _ub_rec: Label
var _ub_fight: Button
var _ub_lock: Label
var _ub_reward: Label
var _ub_wf_btn: Button
var _wf: Panel
var _wf_title: Label
var _wf_rows: VBoxContainer
var _wf_note: Label
var _wf_mine: Label
var _wf_id: = ""
var _wf_ask: = 0
var wf_fetch: Callable
var _reset_shown: = -1
const UBER_BTN_W: = 80.0
const ENDLESS_BTN_W: = 100.0
const WF_RED: = Color("e2362c")

const NOTE_SECS: = 6.0
const DIFF_BTN_W: = 100.0
const EN_BOX_Y: = 96.0
const EN_CX: = 0.75
const EN_PICK_UP: = 112.0


func _init() -> void :
	clip_contents = true
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	mouse_default_cursor_shape = Control.CURSOR_ARROW


func _ready() -> void :
	_air = UiFx.Motes.new()
	_air.big = 1.4
	add_child(_air)
	_prev = Button.new()
	_prev.text = "‹"
	_prev.add_theme_font_size_override("font_size", 20)
	_prev.position = Vector2(0, 6)
	_prev.size = Vector2(30, 30)
	_prev.focus_mode = Control.FOCUS_NONE
	_prev.pressed.connect( func() -> void : show_zone(zone - 1))
	add_child(_prev)
	_next = Button.new()
	_next.text = "›"
	_next.add_theme_font_size_override("font_size", 20)
	_next.position = Vector2(34, 6)
	_next.size = Vector2(30, 30)
	_next.focus_mode = Control.FOCUS_NONE
	_next.pressed.connect( func() -> void : show_zone(zone + 1))
	add_child(_next)
	_title = UITheme.label("", 21, UITheme.GOLD, true)
	_title.position = Vector2(76, 7)
	add_child(_title)
	_sub = UITheme.label("", 13, UITheme.TEXT_DIM)
	_sub.mouse_filter = Control.MOUSE_FILTER_PASS
	add_child(_sub)
	_keys = UITheme.label("", 15, UITheme.TEXT)
	_keys.add_theme_font_override("font", UITheme.font_bold)
	_keys.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(_keys)
	for d in Defs.DIFFICULTIES.size():
		var b: = Button.new()
		b.size = Vector2(DIFF_BTN_W, 28)
		b.add_theme_font_override("font", UITheme.font_title)
		b.add_theme_font_size_override("font_size", 13)
		b.focus_mode = Control.FOCUS_NONE
		var dd: = d
		b.pressed.connect( func() -> void :



			if sim != null and sim.diff_open(dd) and (dd != diff or uber_mode or endless_mode):
				_note_t = -100.0
				if dd == sim.difficulty() and not sim.is_uber() and not sim.is_endless():
					zone = int(sim.st["zone"])
					sel = int(sim.st["depth"])
				else:
					var ua: Array = sim.unlocked_arr(dd)
					if int(ua[zone - 1]) < sel:
						var fz: = 1
						for z in range(Defs.ZONE_COUNT, 0, -1):
							if int(ua[z - 1]) > 0:
								fz = z
								break
						zone = fz
						sel = maxi(1, int(ua[fz - 1]))
			diff = dd
			uber_mode = false
			endless_mode = false
			Sfx.play("click")
			refresh()
			diff_changed.emit())
		b.mouse_entered.connect( func() -> void :
			_lock_hover = dd if sim != null and not sim.diff_open(dd) else -1)
		b.mouse_exited.connect( func() -> void :
			if _lock_hover == dd:
				_lock_hover = -1)
		add_child(b)
		diff_btns.append(b)
	_uber_btn = Button.new()
	_uber_btn.size = Vector2(UBER_BTN_W, 28)
	_uber_btn.add_theme_font_override("font", UITheme.font_title)
	_uber_btn.add_theme_font_size_override("font_size", 13)
	_uber_btn.focus_mode = Control.FOCUS_NONE
	_uber_btn.pressed.connect( func() -> void :
		uber_mode = true
		endless_mode = false
		Sfx.play("click")
		refresh())
	add_child(_uber_btn)

	endless_btn = Button.new()
	endless_btn.size = Vector2(ENDLESS_BTN_W, 28)
	endless_btn.add_theme_font_override("font", UITheme.font_title)
	endless_btn.add_theme_font_size_override("font_size", 13)
	endless_btn.focus_mode = Control.FOCUS_NONE
	endless_btn.add_theme_constant_override("h_separation", 0)
	endless_btn.pressed.connect( func() -> void :
		if sim == null or not sim.endless_open():
			Sfx.play("error")
			return
		Sfx.play("click")
		if not endless_mode:
			en_pick = int(sim.st["endless"]) if sim.is_endless() else sim.endless_pick_max()
		endless_mode = true
		uber_mode = false
		refresh())
	endless_btn.draw.connect( func() -> void :

		if sim != null and sim.endless_open():
			return
		var c: = Vector2(15, 15)
		var lc: = Color(UITheme.TEXT_DIM, 0.7)
		endless_btn.draw_arc(c + Vector2(0, -3), 4.0, PI, TAU, 10, lc, 2.0, true)
		endless_btn.draw_rect(Rect2(c.x - 6, c.y - 3, 12, 9), lc)
		endless_btn.draw_rect(Rect2(c.x - 1, c.y, 2, 3), UITheme.BG_SLOT))
	add_child(endless_btn)
	_build_uber()
	_build_endless()
	resized.connect(_layout)
	mouse_exited.connect( func() -> void :
		_hover = 0
		_hover_zone = 0
		queue_redraw())
	_layout()


func _layout() -> void :
	var x: = size.x
	if endless_btn != null and endless_btn.visible:
		x -= ENDLESS_BTN_W
		endless_btn.size = Vector2(ENDLESS_BTN_W, 28)
		endless_btn.position = Vector2(x, 7)
		x -= 4.0
	if _uber_btn != null and _uber_btn.visible:

		x -= UBER_BTN_W
		_uber_btn.size = Vector2(UBER_BTN_W, 28)
		_uber_btn.position = Vector2(x, 7)
		x -= 4.0
	_layout_uber()
	if _en != null:
		_layout_endless()
	for d in range(diff_btns.size() - 1, -1, -1):
		x -= DIFF_BTN_W
		diff_btns[d].position = Vector2(x, 7)
		x -= 4.0

	_keys.position = Vector2(size.x - 56.0, size.y - FOOTER + (FOOTER - 22.0) * 0.5)
	_keys.size = Vector2(46, 22)


func show_zone(z: int) -> void :
	if z != zone:
		_note_t = -100.0
		sel = int(sim.st["depth"]) if sim != null and z == int(sim.st["zone"]) and diff == sim.difficulty() else 1
	zone = clampi(z, 1, Defs.ZONE_COUNT)
	refresh()



func note_on() -> bool:
	return _note != "" and _time - _note_t < NOTE_SECS





func notice_key() -> void :
	_note = L.t("map_need_key", [zone, Defs.MINI_DEPTH])
	_note_t = _time
	refresh()


func refresh() -> void :
	if sim == null or not is_inside_tree():
		return
	_refresh_uber()
	_refresh_endless()
	if endless_mode:
		_style_diffs()
		queue_redraw()
		return
	if uber_mode:
		_style_diffs()
		queue_redraw()
		return
	if not sim.diff_open(diff):
		diff = sim.difficulty()
	_title.text = L.zone(zone)
	var air_id: String = str(Defs.ZONES[zone - 1]["id"])
	var area_now: = map_area()
	if air_id != _air_zone or _air.size != area_now.size:
		_air_zone = air_id
		var air: Array = UiFx.zone_air(air_id)
		_air.kind = str(air[0])
		_air.col = air[1]
		_air.col2 = air[4]
		_air.count = maxi(5, int(float(air[2]) * area_now.size.x / 1100.0))
		_air.strength = float(air[3]) * 0.85
		_air.position = area_now.position
		_air.size = area_now.size
		_air.restart()
	_title.add_theme_color_override("font_color", UITheme.DIFF[diff] if unlocked(zone) > 0 else UITheme.TEXT_DIM)
	var lv: = L.t("zone_levels", [Defs.enemy_level(zone, 1, diff), int(Defs.enemy_levels(zone, Defs.DEPTHS_PER_ZONE, diff)[1])])
	if diff > 0:
		lv = L.t("zone_level_one", [Defs.MAX_LEVEL])
	var sub_parts: Array = [L.t("zone_n", [zone]), lv if unlocked(zone) > 0 else L.t("map_locked")]

	var inf: Array = Defs.infusion(zone, 1, diff)
	if int(inf[1]) > 0 and unlocked(zone) > 0:
		sub_parts.append(L.t("map_infused", [int(inf[1]), L.t("dt_" + str(inf[0]))]))
	_sub.tooltip_text = L.t("inf_tip", [int(inf[1]), L.t("dt_" + str(inf[0])), L.t("dt_" + str(inf[0]))]) if int(inf[1]) > 0 else ""

	if zone > Sim.cap_zone:
		sub_parts.append(L.t("map_playtest_zone"))
	elif unlocked(zone) <= 0 and int(sim.st["hero"]["lvl"]) < Defs.zone_req_level(zone, diff):
		sub_parts.append(L.t("map_zone_req", [Defs.zone_req_level(zone, diff)]))

	var full_sub: float = UITheme.font_body.get_string_size("  ·  ".join(sub_parts), HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
	var t_fs: = 21
	while t_fs > 15 and _title.position.x + UITheme.font_title.get_string_size(_title.text, HORIZONTAL_ALIGNMENT_LEFT, -1, t_fs).x + 14.0 + full_sub > diff_btns[0].position.x - 12.0:
		t_fs -= 1
	_title.add_theme_font_size_override("font_size", t_fs)
	var tw: float = UITheme.font_title.get_string_size(_title.text, HORIZONTAL_ALIGNMENT_LEFT, -1, t_fs).x
	_sub.position = Vector2(_title.position.x + tw + 14.0, 15)

	var room: float = diff_btns[0].position.x - 12.0 - _sub.position.x
	_sub.text = "  ·  ".join(sub_parts)
	while sub_parts.size() > 1 and UITheme.font_body.get_string_size(_sub.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x > room:
		sub_parts.remove_at(0)
		_sub.text = "  ·  ".join(sub_parts)
	_sub.clip_text = true
	_sub.size = Vector2(maxf(0.0, room), 18)
	_prev.disabled = zone <= 1
	_next.disabled = zone >= Defs.ZONE_COUNT

	_keys.text = "×  %d" % sim.keys(diff)
	_keys.tooltip_text = L.t("tip_keys")
	_keys.add_theme_color_override("font_color", UITheme.BAD if note_on() else (UITheme.TEXT if sim.keys(diff) > 0 else UITheme.TEXT_DIM))
	_style_diffs()
	queue_redraw()



func _style_diffs() -> void :
	for d in diff_btns.size():
		var b: Button = diff_btns[d]
		var open: bool = sim.diff_open(d)
		var on: bool = d == diff and not uber_mode and not endless_mode
		b.text = L.t("diff_" + str(Defs.DIFFICULTIES[d]["id"]))
		b.disabled = not open
		var col: Color = UITheme.DIFF[d] if open else Color(UITheme.TEXT_DIM, 0.5)
		for cname: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color", "font_disabled_color"]:
			b.add_theme_color_override(cname, col.lightened(0.15) if on else col)
		for sname: String in ["normal", "hover", "pressed", "disabled"]:
			b.add_theme_stylebox_override(sname, UITheme.box(Color(UITheme.DIFF[d], 0.16) if on else (UITheme.BG_RAISED if sname == "hover" and open else UITheme.BG_SLOT), 
				UITheme.DIFF[d] if on else UITheme.BORDER, 2 if on else 1, 3, 4, 4))
		if d == 0:
			b.tooltip_text = ""
		else:
			b.tooltip_text = ""
			if not open:

				var hint: Array = lock_hint(d)
				b.tooltip_text = "%s\n%s\n\n%s" % [hint[0], hint[1], L.t("diff_tip_hard")]


func _process(delta: float) -> void :
	if is_visible_in_tree():
		_time += delta
		queue_redraw()

		if uber_mode and sim != null:
			var left: int = sim.uber_reset_in()
			if left != _reset_shown:
				var crossed: bool = _reset_shown >= 0 and left > _reset_shown
				_reset_shown = left
				_sub.text = _uber_sub()
				if crossed:
					refresh()




func unlocked(z: int) -> int:
	return int(sim.unlocked_arr(diff)[z - 1])



func stage_state(z: int, d: int) -> int:
	var un: = unlocked(z)
	if d > un:
		return 0


	if sim.stage_clears(z, d, diff) > 0 or d < un or (diff == 0 and d == Defs.DEPTHS_PER_ZONE and z < Defs.ZONE_COUNT and unlocked(z + 1) > 0):
		return 2
	return 1


func is_current(z: int, d: int) -> bool:
	return int(sim.st["zone"]) == z and int(sim.st["depth"]) == d and sim.difficulty() == diff


func map_area() -> Rect2:

	if uber_mode or endless_mode:
		return Rect2(0, HEADER, size.x, size.y - HEADER)
	return Rect2(0, HEADER, size.x, size.y - HEADER - FOOTER)


func node_pos(d: int) -> Vector2:
	var area: = map_area()
	var x: float = 64.0 + (d - 1) * (area.size.x - 64.0 - 120.0) / float(Defs.DEPTHS_PER_ZONE - 1)
	return Vector2(x, area.position.y + area.size.y * PATH_Y[d - 1])



func zone_pip(z: int) -> Vector2:
	return Vector2(20.0 + (z - 1) * 30.0, size.y - FOOTER * 0.5 - 3.0)


func zone_at(p: Vector2) -> int:
	for z in range(1, Defs.ZONE_COUNT + 1):
		if p.distance_to(zone_pip(z)) <= 12.0:
			return z
	return 0


func node_radius(d: int) -> float:
	if d == Defs.DEPTHS_PER_ZONE:
		return 20.0
	if d == Defs.MINI_DEPTH:
		return 17.0
	return 12.0


func node_at(p: Vector2) -> int:
	for d in range(1, Defs.DEPTHS_PER_ZONE + 1):
		if p.distance_to(node_pos(d)) <= node_radius(d) + 5.0:
			return d
	return 0




func _gui_input(ev: InputEvent) -> void :
	if sim == null:
		return
	if uber_mode or endless_mode:

		mouse_default_cursor_shape = Control.CURSOR_ARROW
		_hover_zone = 0
		return
	if ev is InputEventMouseMotion:
		var h: = node_at(ev.position)
		var hz: = zone_at(ev.position)
		var on_note: bool = note_on() and note_rect().has_point(ev.position)
		if h != _hover or hz != _hover_zone or on_note:
			_hover = h
			_hover_zone = hz
			mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if (h > 0 and stage_state(zone, h) > 0) or hz > 0 or on_note else Control.CURSOR_ARROW
			queue_redraw()
	elif ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
		if note_on() and note_rect().has_point(ev.position):

			_note_t = -100.0
			stage_clicked.emit(zone, Defs.MINI_DEPTH)
			accept_event()
			return
		var d: = node_at(ev.position)
		if d > 0:

			if ev.double_click and stage_state(zone, d) > 0:
				stage_clicked.emit(zone, d)
			else:
				if d != sel:
					Sfx.play("click")
				sel = d
				stage_selected.emit(zone, d)
				queue_redraw()
			accept_event()
			return
		var z: = zone_at(ev.position)
		if z > 0:
			Sfx.play("click")
			show_zone(z)
			accept_event()



func zone_lock_text(z: int) -> String:
	if z > Sim.cap_zone:
		return L.t("map_playtest_zone")
	var need: int = Defs.zone_req_level(z, diff)
	var boss_down: bool = sim != null and z > 1 and sim.stage_clears(z - 1, Defs.DEPTHS_PER_ZONE, diff) > 0
	if need > 1 and sim != null and int(sim.st["hero"]["lvl"]) < need:
		return L.t("map_zone_need_lvl" if boss_down else "map_zone_need", [need])
	return L.t("map_zone_need_boss")



static func level_text(z: int, d: int, df: int = 0) -> String:
	var lvls: Array = Defs.enemy_levels(z, d, df)
	return str(lvls[0]) if int(lvls[0]) == int(lvls[1]) else "%d–%d" % [int(lvls[0]), int(lvls[1])]





func _get_tooltip(at: Vector2) -> String:
	if sim == null:
		return ""
	var z: = zone_at(at)
	if z > 0:
		if int(sim.unlocked_arr(diff)[z - 1]) > 0:
			return "%s  ·  %s" % [L.t("zone_n", [z]), L.zone(z)]

		return "%s  ·  %s\n%s" % [L.t("zone_n", [z]), L.t("map_locked"), zone_lock_text(z)]
	var d: = node_at(at)
	if d == 0:
		return ""
	var state: = stage_state(zone, d)
	var lines: Array[String] = [L.t("map_stage", [zone, d]) + ("" if diff == 0 else "  ·  " + L.t("diff_" + str(Defs.DIFFICULTIES[diff]["id"])))]
	if state > 0:
		lines.append(L.t("map_enemy_lvl", [level_text(zone, d, diff)]))
		var inf: Array = Defs.infusion(zone, d, diff)
		if int(inf[1]) > 0:
			lines.append(L.t("map_infused_tip", [int(inf[1]), L.t("dt_" + str(inf[0]))]))
	var known: bool = sim.stage_clears(zone, d, diff) > 0
	var lead: String = Defs.stage_boss(zone, d)
	if d == Defs.DEPTHS_PER_ZONE:
		lines.append(L.t("map_boss_name", [L.mob(lead) if known else "???"]))
		lines.append(L.t("map_key_cost", [sim.keys(diff)]))
	elif d == Defs.MINI_DEPTH:
		lines.append(L.t("map_mini_name", [L.mob(lead) if known else "???"]))
		lines.append(L.t("map_key_drop"))
	if is_current(zone, d):
		lines.append(L.t("map_here"))
	elif state == 0:
		lines.append(L.t("map_locked"))
	else:
		lines.append(L.t("map_click"))
	return "\n".join(lines)




func _draw() -> void :
	if sim == null:
		return
	if endless_mode:
		_draw_endless()
		return
	if uber_mode:
		_draw_uber()
		return
	var area: = map_area()
	_draw_backdrop(area)
	var open_zone: = unlocked(zone) > 0


	for d in range(1, Defs.DEPTHS_PER_ZONE):
		var a: = node_pos(d)
		var b: = node_pos(d + 1)
		var walked: bool = stage_state(zone, d + 1) > 0
		var col: = Color(UITheme.GOLD, 0.9) if walked else Color(0.45, 0.4, 0.36, 0.5)
		var from: = a.move_toward(b, node_radius(d) + 9.0)
		var to: = b.move_toward(a, node_radius(d + 1) + 9.0)
		var n: = maxi(1, int(from.distance_to(to) / 9.0))
		for i in n + 1:
			var p: = from.lerp(to, float(i) / float(n))
			draw_circle(p + Vector2(0, 1), 2.6, Color(0, 0, 0, 0.6))
			draw_circle(p, 2.0 if walked else 1.6, col)

	_draw_boss(open_zone)

	var f: = UITheme.font_bold
	var ft: = UITheme.font_title
	for d in range(1, Defs.DEPTHS_PER_ZONE + 1):
		var p: = node_pos(d)
		var r: = node_radius(d)
		var state: = stage_state(zone, d)
		var boss: bool = d == Defs.DEPTHS_PER_ZONE
		var mini: bool = d == Defs.MINI_DEPTH
		var dim: float = 1.0 if state > 0 else 0.42
		if is_current(zone, d):
			var pulse: = 0.5 + 0.5 * sin(_time * 4.0)
			draw_arc(p, r + 10.0 + pulse * 3.0, 0.0, TAU, 48, Color(1.0, 0.9, 0.6, 0.85 - pulse * 0.45), 2.0, true)
		draw_circle(p + Vector2(0, 2), r + 3.0, Color(0, 0, 0, 0.55))
		if boss:
			_draw_boss_node(p, r, state, dim)
		elif mini:
			_draw_mini_node(p, r, state, dim)
		else:
			var fill: = Color("0c0e15")
			var border: = Color("262c40")
			if state == 2:
				fill = UITheme.GOLD.darkened(0.55)
				border = UITheme.GOLD
			elif state == 1:
				fill = Color("171c2d")
				border = UITheme.GOLD.lightened(0.15)
				draw_circle(p, r + 5.0, Color(UITheme.GOLD, 0.16))
			draw_circle(p, r, fill)
			draw_arc(p, r, 0.0, TAU, 36, border, 2.0 if state > 0 else 1.5, true)
			if state == 2:
				draw_polyline(PackedVector2Array([p + Vector2(-5, 0), p + Vector2(-1.5, 4), p + Vector2(5.5, -4.5)]), Color("0c0e15"), 3.0, true)
			elif state == 0:
				draw_circle(p, 2.5, border)
		if d == _hover and state > 0:
			draw_arc(p, r + (9.0 if boss or mini else 4.0), 0.0, TAU, 48, Color.WHITE, 1.5, true)

		if state == 2 and (boss or mini):
			var c: = p + Vector2(r * 0.86, - r * 0.86)
			draw_circle(c, 7.0, Color("0c0e15"))
			draw_arc(c, 7.0, 0.0, TAU, 20, UITheme.GREEN, 1.5, true)
			draw_polyline(PackedVector2Array([c + Vector2(-3.2, 0), c + Vector2(-1, 2.6), c + Vector2(3.4, -2.8)]), UITheme.GREEN, 2.0, true)
		var label: = "%d-%d" % [zone, d]
		var text_col: = Color(UITheme.TEXT_DIM, 0.55) if state == 0 else (UITheme.GOLD if state == 2 else UITheme.TEXT)
		var ts: = f.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, 14)
		var lp: = Vector2(p.x - ts.x * 0.5, p.y + r + (22.0 if boss or mini else 17.0))
		UITheme.draw_fit_outline(self, f, lp, label, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, 5, Color(0, 0, 0, 0.9))
		UITheme.draw_fit(self, f, lp, label, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, text_col)
		if boss or mini:
			var cap: = L.t("map_cap_boss") if boss else L.t("map_cap_mini")
			var cw: = ft.get_string_size(cap, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
			var cp: = Vector2(p.x - cw * 0.5, lp.y + 13.0)
			var ccol: = Color(COL_BOSS_GOLD if boss else COL_SILVER, dim)
			UITheme.draw_fit_outline(self, ft, cp, cap, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, 4, Color(0, 0, 0, 0.9))
			UITheme.draw_fit(self, ft, cp, cap, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, ccol)

	_draw_sel()
	_draw_hero()
	_draw_key_cost()
	_draw_note(area)
	_draw_lock_hint(area)
	if not open_zone:
		_draw_zone_board(area)
	draw_rect(area, UITheme.BORDER, false, 1.0)
	_draw_footer()



func _skull(c: Vector2, r: float, col: Color) -> void :
	draw_circle(c + Vector2(0, 1), r + 1.5, Color(0, 0, 0, 0.85))
	draw_circle(c, r, col)
	draw_rect(Rect2(c.x - r * 0.6, c.y + r * 0.4, r * 1.2, r * 0.9), col)
	var bg: = Color("0c0e15")
	draw_circle(c + Vector2( - r * 0.4, - r * 0.05), r * 0.3, bg)
	draw_circle(c + Vector2(r * 0.4, - r * 0.05), r * 0.3, bg)
	draw_line(c + Vector2(0, r * 0.75), c + Vector2(0, r * 1.25), bg, 1.0)



func _check_mark(c: Vector2, ok: bool) -> void :
	draw_circle(c, 8.0, Color("0c0e15"))
	if ok:
		draw_arc(c, 8.0, 0.0, TAU, 20, UITheme.GREEN, 1.5, true)
		draw_polyline(PackedVector2Array([c + Vector2(-3.6, 0), c + Vector2(-1.1, 2.8), c + Vector2(3.8, -3.0)]), UITheme.GREEN, 2.0, true)
	else:
		draw_arc(c, 8.0, 0.0, TAU, 20, Color("ff8a7a"), 1.5, true)
		draw_line(c + Vector2(-3, -3), c + Vector2(3, 3), Color("ff8a7a"), 1.6)
		draw_line(c + Vector2(3, -3), c + Vector2(-3, 3), Color("ff8a7a"), 1.6)



func _draw_zone_board(area: Rect2) -> void :
	if uber_mode or endless_mode or zone <= 1 or note_on() or _lock_hover >= 1:
		return
	var fb: = UITheme.font_bold
	var fbody: = UITheme.font_body
	var title: = L.t("map_board_title")
	var zname: = L.zone(zone)
	var rows: Array = []
	if zone > Sim.cap_zone:
		rows.append([L.t("map_playtest_zone"), false, -1.0])
	else:
		var need: int = Defs.zone_req_level(zone, diff)
		var lvl: int = int(sim.st["hero"]["lvl"])
		var boss_down: bool = sim.stage_clears(zone - 1, Defs.DEPTHS_PER_ZONE, diff) > 0
		rows.append([L.t("map_board_boss", [zone - 1]), boss_down, -1.0])
		if need > 1:
			rows.append([L.t("map_board_lvl", [need, lvl]), lvl >= need, clampf(float(lvl) / float(need), 0.0, 1.0)])
	var tw: float = maxf(UITheme.font_title.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x, fbody.get_string_size(zname, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x)
	for row: Array in rows:
		tw = maxf(tw, fbody.get_string_size(str(row[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x + 26.0)
	var w: float = minf(tw + 40.0, area.size.x - 24.0)
	var h: float = 64.0 + rows.size() * 26.0 + (10.0 if rows.any( func(rw: Array) -> bool: return float(rw[2]) >= 0.0) else 0.0)
	var box: = Rect2(roundf(area.position.x + (area.size.x - w) * 0.5), roundf(area.position.y + (area.size.y - h) * 0.5), w, h)
	var col: Color = UITheme.DIFF[diff]
	draw_rect(Rect2(box.position + Vector2(0, 4), box.size), Color(0, 0, 0, 0.5))
	draw_style_box(UITheme.box(Color(0.06, 0.05, 0.08, 0.95), Color(col, 0.9), 2, 5), box)

	var lc: = Vector2(box.get_center().x, box.position.y)
	draw_circle(lc, 13.0, Color(0.06, 0.05, 0.08))
	draw_arc(lc, 13.0, 0.0, TAU, 28, col, 2.0, true)
	draw_arc(lc + Vector2(0, -2.5), 4.0, PI, TAU, 12, col.lightened(0.2), 2.0, true)
	draw_rect(Rect2(lc.x - 5.5, lc.y - 2.5, 11, 9), col.lightened(0.2))
	var y: float = box.position.y + 30.0
	var tws: = UITheme.font_title.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
	UITheme.draw_fit(self, UITheme.font_title, Vector2(box.get_center().x - minf(tws, w - 20.0) * 0.5, y), title, HORIZONTAL_ALIGNMENT_LEFT, w - 20.0, 16, col.lightened(0.25))
	y += 18.0
	var zw: = fbody.get_string_size(zname, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
	UITheme.draw_fit(self, fbody, Vector2(box.get_center().x - minf(zw, w - 20.0) * 0.5, y), zname, HORIZONTAL_ALIGNMENT_LEFT, w - 20.0, 13, UITheme.TEXT_DIM)
	y += 12.0
	for row: Array in rows:
		y += 14.0
		var ok: bool = bool(row[1])
		_check_mark(Vector2(box.position.x + 22.0, y - 4.0), ok)
		UITheme.draw_fit(self, fbody, Vector2(box.position.x + 38.0, y), str(row[0]), HORIZONTAL_ALIGNMENT_LEFT, w - 50.0, 13, UITheme.TEXT if ok else Color("ffd2c9"))
		if float(row[2]) >= 0.0:
			var bar: = Rect2(box.position.x + 38.0, y + 6.0, w - 58.0, 5.0)
			draw_rect(bar, Color(0, 0, 0, 0.6))
			draw_rect(Rect2(bar.position, Vector2(bar.size.x * float(row[2]), bar.size.y)), UITheme.GREEN if ok else UITheme.XP)
			draw_rect(bar, Color(UITheme.BORDER, 0.8), false, 1.0)
			y += 10.0
		y += 12.0



func _draw_key_cost() -> void :
	if stage_state(zone, Defs.DEPTHS_PER_ZONE) == 0:
		return
	var p: = node_pos(Defs.DEPTHS_PER_ZONE)
	var r: = node_radius(Defs.DEPTHS_PER_ZONE)
	var have: bool = sim.keys(diff) > 0
	var col: Color = UITheme.GOLD if have else UITheme.BAD
	var box: = Rect2(p.x + r + 12.0, p.y - 11.0, 44.0, 22.0)
	draw_style_box(UITheme.box(Color(0.06, 0.04, 0.04, 0.92), Color(col, 0.85), 1, 3), box)
	draw_texture_rect(Art.tex("icons/ui/key"), Rect2(box.position.x + 3.0, box.position.y + 2.0, 18, 18), false, Color.WHITE if have else Color(1.0, 0.62, 0.58))
	UITheme.draw_fit(self, UITheme.font_bold, Vector2(box.position.x + 23.0, box.position.y + 16.0), "%d/1" % mini(sim.keys(diff), 1), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, col)



func note_rect() -> Rect2:
	var area: = map_area()
	var tw: float = maxf(UITheme.font_bold.get_string_size(_note, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x, 
		UITheme.font_body.get_string_size(L.t("map_need_key_go"), HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x)
	var w: = tw + 66.0
	return Rect2(roundf(area.position.x + (area.size.x - w) * 0.5), area.position.y + 12.0, w, 48.0)



func lock_hint(d: int) -> Array:
	if d > Sim.cap_diff:
		return [L.t("diff_locked_head", [L.t("diff_" + str(Defs.DIFFICULTIES[d]["id"]))]), L.t("diff_playtest")]
	return [L.t("diff_locked_head", [L.t("diff_" + str(Defs.DIFFICULTIES[d]["id"]))]), 
		L.t("diff_locked2", [Defs.ZONE_COUNT, Defs.DEPTHS_PER_ZONE, L.t("diff_" + str(Defs.DIFFICULTIES[d - 1]["id"]))])]




func _draw_lock_hint(area: Rect2) -> void :
	if _lock_hover < 1 or sim == null or sim.diff_open(_lock_hover) or note_on():
		return
	var hint: Array = lock_hint(_lock_hover)
	var col: Color = UITheme.DIFF[_lock_hover]
	var tw: float = maxf(UITheme.font_title.get_string_size(str(hint[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x, 
		UITheme.font_body.get_string_size(str(hint[1]), HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x)
	var w: float = minf(tw + 64.0, area.size.x - 16.0)
	var box: = Rect2(roundf(area.position.x + (area.size.x - w) * 0.5), area.position.y + 12.0, w, 50.0)
	draw_rect(Rect2(box.position + Vector2(0, 3), box.size), Color(0, 0, 0, 0.45))
	draw_style_box(UITheme.box(Color(0.07, 0.05, 0.09, 0.96), col, 2, 4), box)

	var c: = box.position + Vector2(27, 27)
	draw_arc(c + Vector2(0, -5), 6.5, PI, TAU, 14, col, 3.0, true)
	draw_rect(Rect2(c.x - 10, c.y - 5, 20, 16), col)
	draw_rect(Rect2(c.x - 1.5, c.y, 3, 6), Color(0.07, 0.05, 0.09))
	UITheme.draw_fit(self, UITheme.font_title, Vector2(box.position.x + 52.0, box.position.y + 21.0), str(hint[0]), HORIZONTAL_ALIGNMENT_LEFT, w - 60.0, 15, col.lightened(0.2))
	UITheme.draw_fit(self, UITheme.font_body, Vector2(box.position.x + 52.0, box.position.y + 40.0), str(hint[1]), HORIZONTAL_ALIGNMENT_LEFT, w - 60.0, 13, UITheme.TEXT)



func _draw_note(area: Rect2) -> void :
	if not note_on():
		return
	var age: = _time - _note_t
	var a: float = clampf(age / 0.18, 0.0, 1.0) * clampf((NOTE_SECS - age) / 0.6, 0.0, 1.0)
	var f: = UITheme.font_bold
	var sub: = L.t("map_need_key_go")
	var slide: float = (1.0 - clampf(age / 0.18, 0.0, 1.0)) * -10.0
	var box: = note_rect()
	box.position.y += slide
	draw_rect(Rect2(box.position + Vector2(0, 3), box.size), Color(0, 0, 0, 0.45 * a))
	draw_style_box(UITheme.box(Color(0.11, 0.05, 0.05, 0.96 * a), Color(UITheme.BAD, a), 2, 4), box)
	draw_texture_rect(Art.tex("icons/ui/key"), Rect2(box.position.x + 12.0, box.position.y + 8.0, 32, 32), false, Color(1, 1, 1, a))
	UITheme.draw_fit(self, f, Vector2(box.position.x + 54.0, box.position.y + 21.0), _note, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color(UITheme.TEXT, a))
	UITheme.draw_fit(self, UITheme.font_body, Vector2(box.position.x + 54.0, box.position.y + 38.0), sub, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(COL_SILVER, a))

	var p: = node_pos(Defs.MINI_DEPTH)
	var r: = node_radius(Defs.MINI_DEPTH)
	for k in 2:
		var ph: = fmod(_time * 0.9 + k * 0.5, 1.0)
		draw_arc(p, r + 8.0 + ph * 22.0, 0.0, TAU, 48, Color(COL_SILVER, (1.0 - ph) * 0.9 * a), 2.5, true)
	var bob: = sin(_time * 5.0) * 3.0
	var tip: = p + Vector2(0, - r - 44.0 + bob)
	UITheme.poly(self, PackedVector2Array([tip + Vector2(0, 12), tip + Vector2(-8, 0), tip + Vector2(8, 0)]), Color(COL_SILVER, a))
	draw_rect(Rect2(tip.x - 3.0, tip.y - 10.0, 6, 10), Color(COL_SILVER, a))




func _draw_mini_node(p: Vector2, r: float, state: int, dim: float) -> void :
	var silver: = Color(COL_SILVER.r * dim, COL_SILVER.g * dim, COL_SILVER.b * dim)
	var shine: = 0.5 + 0.5 * sin(_time * 2.2)
	if state == 1:
		draw_circle(p, r + 9.0, Color(COL_SILVER, 0.1 + 0.08 * shine))
	draw_circle(p, r, Color("1a2029") if state > 0 else Color("11141a"))
	draw_arc(p, r, 0.0, TAU, 48, silver, 3.0, true)
	draw_arc(p, r + 5.0, 0.0, TAU, 48, Color(silver, 0.75), 1.5, true)
	for k in 4:
		var a: = PI * 0.25 + k * PI * 0.5
		var q: = p + Vector2(cos(a), sin(a)) * (r + 5.0)
		draw_circle(q, 2.6, Color("11141a"))
		draw_circle(q, 1.9, silver)
	_draw_key(p, r * 0.78, silver)



func _draw_boss_node(p: Vector2, r: float, state: int, dim: float) -> void :
	var gold: = Color(COL_BOSS_GOLD.r * dim, COL_BOSS_GOLD.g * dim, COL_BOSS_GOLD.b * dim)
	var red: = Color(COL_SKULL.r * dim, COL_SKULL.g * dim, COL_SKULL.b * dim)
	var beat: = 0.5 + 0.5 * sin(_time * 2.6)
	if state > 0:
		draw_circle(p, r + 12.0, Color(COL_SKULL, 0.1 + 0.08 * beat))
	for k in 8:
		var a: = k * PI * 0.25 + PI * 0.125
		var dir: = Vector2(cos(a), sin(a))
		var side: = Vector2( - dir.y, dir.x)
		UITheme.poly(self, PackedVector2Array([p + dir * (r + 9.0), p + dir * (r + 2.0) + side * 3.6, p + dir * (r + 2.0) - side * 3.6]), gold)
	var inner: = Color("1c0b0b") if state > 0 else Color("120c0c")
	draw_circle(p, r, inner)
	draw_arc(p, r, 0.0, TAU, 48, gold, 3.5, true)
	draw_arc(p, r - 4.0, 0.0, TAU, 48, Color(gold, 0.45), 1.0, true)
	_draw_skull(p + Vector2(0, -0.5), r * 0.52, red, inner)



func _draw_skull(c: Vector2, s: float, col: Color, hole: Color) -> void :
	draw_circle(c + Vector2(0, - s * 0.18), s, col)
	draw_rect(Rect2(c.x - s * 0.56, c.y + s * 0.3, s * 1.12, s * 0.72), col)
	draw_circle(c + Vector2( - s * 0.4, - s * 0.12), s * 0.3, hole)
	draw_circle(c + Vector2(s * 0.4, - s * 0.12), s * 0.3, hole)
	UITheme.poly(self, PackedVector2Array([c + Vector2(0, s * 0.18), c + Vector2(s * 0.16, s * 0.5), c + Vector2( - s * 0.16, s * 0.5)]), hole)
	for k: float in [-1.0, 0.0, 1.0]:
		draw_line(c + Vector2(k * s * 0.28, s * 0.66), c + Vector2(k * s * 0.28, s * 1.02), hole, 1.4)



func _draw_key(c: Vector2, s: float, col: Color) -> void :
	var bow: = c + Vector2( - s * 0.42, 0)
	draw_arc(bow, s * 0.3, 0.0, TAU, 20, col, 2.4, true)
	draw_line(bow + Vector2(s * 0.3, 0), c + Vector2(s * 0.72, 0), col, 2.4, true)
	draw_line(c + Vector2(s * 0.38, 0), c + Vector2(s * 0.38, s * 0.34), col, 2.2)
	draw_line(c + Vector2(s * 0.66, 0), c + Vector2(s * 0.66, s * 0.26), col, 2.2)



func _draw_footer() -> void :
	var f: = UITheme.font_bold
	var y0: = size.y - FOOTER
	draw_rect(Rect2(0, y0, size.x, FOOTER), Color(UITheme.BG_SLOT, 0.96))
	draw_line(Vector2(0, y0), Vector2(size.x, y0), UITheme.BORDER, 1.0)
	var arr: Array = sim.unlocked_arr(diff)
	for z in range(1, Defs.ZONE_COUNT + 1):
		var c: = zone_pip(z)
		var un: int = int(arr[z - 1])
		var done: bool = un > 0 and stage_state(z, Defs.DEPTHS_PER_ZONE) == 2
		var here: bool = int(sim.st["zone"]) == z and sim.difficulty() == diff
		var sel: bool = z == zone and not uber_mode and not endless_mode
		var r: = 10.0 if sel else 8.0
		var pts: = PackedVector2Array([c + Vector2(0, - r), c + Vector2(r, 0), c + Vector2(0, r), c + Vector2( - r, 0)])
		var col: = UITheme.DIFF[diff]
		UITheme.poly(self, pts, col.darkened(0.5) if done else (Color("171c2d") if un > 0 else Color("0c0e15")))
		pts.append(pts[0])
		draw_polyline(pts, Color.WHITE if sel or z == _hover_zone else (col if un > 0 else Color("262c40")), 2.0 if sel else 1.3, true)
		if here:
			draw_circle(c + Vector2(0, - r - 4.0), 2.2, UITheme.GREEN)
		var t: = str(z)
		var tw: = f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
		UITheme.draw_fit(self, f, Vector2(c.x - tw * 0.5, c.y + 3.5), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, UITheme.TEXT if un > 0 else Color(UITheme.TEXT_DIM, 0.6))

		if un <= 0 and z > 1 and z <= Sim.cap_zone:
			var need: int = Defs.zone_req_level(z, diff)
			if int(sim.st["hero"]["lvl"]) < need:
				var lt: = L.t("lvl_short", [need])
				var lw: = f.get_string_size(lt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
				var lp: = Vector2(c.x - lw * 0.5, c.y + r + 11.0)
				UITheme.draw_fit_outline(self, f, lp, lt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, 3, Color(0, 0, 0, 0.9))
				UITheme.draw_fit(self, f, lp, lt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("ff8a7a"))
			else:
				_skull(c + Vector2(0, r + 6.0), 4.0, Color("ff8a7a"))


	if not uber_mode:
		draw_texture_rect(Art.tex("icons/ui/key"), Rect2(_keys.position.x - 22.0, _keys.position.y + 1.0, 20, 20), false, Color.WHITE if sim.keys(diff) > 0 else Color(0.5, 0.5, 0.5, 0.8))


func _draw_backdrop(area: Rect2) -> void :
	var art: Dictionary = Art.ZONE_ART[Defs.ZONES[zone - 1]["id"]]
	var th: Dictionary = Art.THEMES[art["theme"]]
	var tint: Color = art["tint"]
	draw_rect(area, Color(th["under"]) * tint)
	var layers: Array = th["layers"]
	for li in layers.size():
		var ld: Dictionary = layers[li]
		var t: = Art.tex("bg/" + str(ld["tex"]))

		var sc: float = area.size.y / t.get_height() if li == 0 else maxf(1.5, float(ld.get("scale", 1.0)))
		var w: = t.get_width() * sc
		var h: = t.get_height() * sc
		var y: = area.end.y - h + (0.0 if li == 0 else 26.0)
		var mod: = Color(tint.r, tint.g, tint.b, 1.0)
		if ld.has("once"):
			draw_texture_rect(t, Rect2(area.size.x * float(ld["once"]) - w * 0.5, y, w, h), false, mod)
			continue
		var x: = 0.0
		while x < area.size.x:
			draw_texture_rect(t, Rect2(x, y, w, h), false, mod)
			x += w - 1.0
	draw_rect(area, Color(0.03, 0.02, 0.03, 0.5 if unlocked(zone) > 0 else 0.8))
	if diff > 0:

		draw_rect(area, Color(UITheme.DIFF[diff], 0.13))


func _frame(key: String) -> Texture2D:
	return Art.frames(key).get_frame_texture("idle", 0)



func _draw_boss(open_zone: bool) -> void :
	var boss_id: String = Defs.stage_boss(zone, Defs.DEPTHS_PER_ZONE)
	var key: String = str(Defs.MOBS[boss_id]["sprite"])
	var box: Array = AnimDB.ACTORS[key]["_box"]
	var at: Texture2D = _frame(key)

	var base_tex: Texture2D = (at as AtlasTexture).atlas if at is AtlasTexture else at
	var off: Vector2 = (at as AtlasTexture).region.position if at is AtlasTexture else Vector2.ZERO
	var src: = Rect2(off + Vector2(float(box[0]), float(box[1])), Vector2(float(box[2]) - float(box[0]), float(box[3]) - float(box[1])))
	var sc: float = 84.0 / src.size.y
	var dst_size: = src.size * sc
	var p: = node_pos(Defs.DEPTHS_PER_ZONE)
	var top: = p.y - node_radius(Defs.DEPTHS_PER_ZONE) - 12.0 - dst_size.y
	var seen: bool = open_zone and stage_state(zone, Defs.DEPTHS_PER_ZONE) > 0
	var mod: = Art.mob_tint(boss_id) if seen else Color(0.02, 0.02, 0.04, 0.82)

	draw_texture_rect_region(base_tex, Rect2(p.x - dst_size.x * 0.5 + 30.0, top, - dst_size.x, dst_size.y), src, mod)



func _draw_sel() -> void :
	if sel < 1 or sel > Defs.DEPTHS_PER_ZONE:
		return
	var c: = node_pos(sel)
	var r: float = node_radius(sel) + 11.0
	var pulse: float = 0.5 + 0.5 * sin(_time * 3.0)
	draw_arc(c, r + 3.0, 0, TAU, 40, Color(UITheme.GOLD, 0.18 + 0.12 * pulse), 5.0, true)
	for k in 4:
		var a0: float = _time * 1.2 + k * TAU / 4.0
		draw_arc(c, r, a0, a0 + 0.9, 10, Color("ffe6a3"), 2.5, true)
	var tri: = c + Vector2(0, - r - 10.0 - 3.0 * pulse)
	UITheme.poly(self, PackedVector2Array([tri + Vector2(-7, -8), tri + Vector2(7, -8), tri]), Color(UITheme.GOLD, 0.95))


func _draw_hero() -> void :
	if int(sim.st["zone"]) != zone or sim.difficulty() != diff:
		return
	var key: String = Profile.sprite_key(str(sim.st["hero"]["cls"]), Profile.skin_of(sim.st))
	var box: Array = Art.actor_db(key)["_box"]
	var at: Texture2D = _frame(key)

	var base_tex: Texture2D = (at as AtlasTexture).atlas if at is AtlasTexture else at
	var off: Vector2 = (at as AtlasTexture).region.position if at is AtlasTexture else Vector2.ZERO
	var src: = Rect2(off + Vector2(float(box[0]), float(box[1])), Vector2(float(box[2]) - float(box[0]), float(box[3]) - float(box[1])))
	var sc: = 0.6
	var d: int = sim.st["depth"]
	var p: = node_pos(d)
	var bob: = sin(_time * 3.0) * 2.0
	var dst: = Rect2(p.x - src.size.x * sc * 0.5, p.y - node_radius(d) - (11.0 if d == Defs.MINI_DEPTH else 4.0) - src.size.y * sc + bob, src.size.x * sc, src.size.y * sc)
	if d == Defs.DEPTHS_PER_ZONE:
		dst.position.x -= 34.0
		dst.position.y += 30.0
	draw_texture_rect_region(base_tex, dst, src)





func ub_id() -> String:
	if ub_sel != "" and UberData.shown(ub_sel):
		return ub_sel
	return str(UberData.ORDER[0])


func _ub_shown() -> Array:
	var out: Array = []
	for uid: String in UberData.ORDER:
		if UberData.shown(uid):
			out.append(uid)
	return out


func _build_uber() -> void :
	_ub = Control.new()
	_ub.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_ub)
	_ub_name = UITheme.outline(UITheme.label("", 24, UITheme.UBER, true), 5)
	_ub.add_child(_ub_name)
	_ub_desc = UITheme.label("", 14, UITheme.TEXT)
	_ub_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_ub.add_child(_ub_desc)

	_ub_mech_rt = RichTextLabel.new()
	_ub_mech_rt.bbcode_enabled = true
	_ub_mech_rt.fit_content = true
	_ub_mech_rt.scroll_active = false
	_ub_mech_rt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ub_mech_rt.add_theme_font_override("normal_font", UITheme.font_body)
	_ub_mech_rt.add_theme_font_override("bold_font", UITheme.font_bold)
	_ub_mech_rt.add_theme_font_size_override("normal_font_size", 13)
	_ub_mech_rt.add_theme_font_size_override("bold_font_size", 13)
	_ub_mech_rt.add_theme_color_override("default_color", Color("b9c0d4"))
	_ub_mech_rt.add_theme_constant_override("line_separation", 3)
	_ub.add_child(_ub_mech_rt)
	_ub_mech = UITheme.label("", 13, UITheme.TEXT_DIM)
	_ub_mech.visible = false
	_ub_rec = UITheme.label("", 13, UITheme.GOLD)
	_ub.add_child(_ub_rec)
	_ub_lock = UITheme.label("", 14, UITheme.BAD)
	_ub_lock.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_ub.add_child(_ub_lock)
	_ub_fight = Button.new()
	_ub_fight.focus_mode = Control.FOCUS_NONE
	_ub_fight.add_theme_font_override("font", UITheme.font_title)
	_ub_fight.add_theme_font_size_override("font_size", 16)
	_ub_fight.pressed.connect( func() -> void : uber_clicked.emit(ub_id()))
	_ub.add_child(_ub_fight)
	_ub_reward = UITheme.label("", 13, UITheme.RARITY[Defs.Rarity.DIVINE])
	_ub_reward.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_ub.add_child(_ub_reward)

	_ub_wf_btn = Button.new()
	_ub_wf_btn.focus_mode = Control.FOCUS_NONE
	_ub_wf_btn.icon = Art.tex("icons/ui/crown")
	_ub_wf_btn.expand_icon = true
	_ub_wf_btn.add_theme_constant_override("icon_max_width", 22)
	_ub_wf_btn.add_theme_font_override("font", UITheme.font_title)
	_ub_wf_btn.add_theme_font_size_override("font_size", 13)
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		_ub_wf_btn.add_theme_color_override(cname, WF_RED.lightened(0.25) if cname == "font_hover_color" else WF_RED)
	for cname: String in ["icon_normal_color", "icon_hover_color", "icon_pressed_color", "icon_focus_color"]:
		_ub_wf_btn.add_theme_color_override(cname, Color(1.0, 0.32, 0.26) if cname != "icon_hover_color" else Color(1.0, 0.5, 0.42))
	_ub_wf_btn.add_theme_stylebox_override("normal", UITheme.box(Color(0.12, 0.03, 0.03, 0.88), Color(WF_RED, 0.7), 1, 4, 8, 4))
	_ub_wf_btn.add_theme_stylebox_override("hover", UITheme.box(Color(0.2, 0.05, 0.05, 0.94), WF_RED, 1, 4, 8, 4))
	_ub_wf_btn.add_theme_stylebox_override("pressed", UITheme.box(Color(0.26, 0.06, 0.06, 0.96), WF_RED, 2, 4, 8, 4))
	_ub_wf_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		open_world_first(ub_id()))
	_ub.add_child(_ub_wf_btn)
	for uid: String in UberData.ORDER:
		var tb: = Button.new()
		tb.focus_mode = Control.FOCUS_NONE
		tb.toggle_mode = true
		tb.add_theme_font_override("font", UITheme.font_title)
		tb.add_theme_font_size_override("font_size", 13)
		tb.pressed.connect( func() -> void :
			Sfx.play("click")
			ub_sel = uid
			_refresh_uber()
			queue_redraw())
		tb.visible = false
		_ub.add_child(tb)
		_ub_tabs[uid] = tb
	_build_wf()
	_ub.hide()



func _build_wf() -> void :
	_wf = Panel.new()
	_wf.add_theme_stylebox_override("panel", UITheme.box(Color(0.045, 0.02, 0.025, 1.0), Color(WF_RED, 0.75), 2, 6, 0, 0))
	_wf.mouse_filter = Control.MOUSE_FILTER_STOP
	_ub.add_child(_wf)
	var crown: = TextureRect.new()
	crown.texture = Art.tex("icons/ui/crown")
	crown.modulate = Color(1.0, 0.32, 0.26)
	crown.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	crown.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	crown.position = Vector2(14, 10)
	crown.size = Vector2(26, 26)
	crown.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_wf.add_child(crown)
	_wf_title = UITheme.outline(UITheme.label("", 19, WF_RED.lightened(0.15), true), 4)
	_wf_title.position = Vector2(48, 9)
	_wf.add_child(_wf_title)
	var close: = UITheme.close_button(WF_RED)
	close.pressed.connect( func() -> void :
		Sfx.play("click")
		_wf.hide())
	close.name = "close"
	_wf.add_child(close)
	var head: = HBoxContainer.new()
	head.name = "head"
	_wf.add_child(head)
	for c: Array in [["uber_wf_col_rank", 44], ["uber_wf_col_hero", 0], ["uber_wf_col_cls", 110], ["uber_wf_col_when", 170], ["uber_wf_col_time", 90]]:
		var l: = UITheme.label(L.t(str(c[0])), 12, UITheme.TEXT_DIM)
		l.custom_minimum_size.x = float(c[1])
		if int(c[1]) == 0:
			l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		head.add_child(l)
	var scroll: = ScrollContainer.new()
	scroll.name = "scroll"
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_wf.add_child(scroll)
	_wf_rows = VBoxContainer.new()
	_wf_rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_wf_rows.add_theme_constant_override("separation", 2)
	scroll.add_child(_wf_rows)
	_wf_note = UITheme.label("", 14, UITheme.TEXT_DIM)
	_wf_note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_wf_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_wf.add_child(_wf_note)
	_wf_mine = UITheme.label("", 13, UITheme.GOLD)
	_wf.add_child(_wf_mine)
	_wf.hide()



func open_world_first(id: String) -> void :
	_wf_id = id
	_wf.show()
	_layout_uber()
	_wf_title.text = L.t("uber_wf_title", [L.t("uber_" + id)]) if sim != null and sim.uber_open(id) else L.t("uber_wf")
	_wf_mine.text = ""
	for c: Node in _wf_rows.get_children():
		c.queue_free()
	if not wf_fetch.is_valid():
		_wf_note.text = L.t("uber_wf_offline")
		return
	_wf_note.text = L.t("uber_wf_loading")
	_wf_ask += 1
	var ask: int = _wf_ask
	var got: Dictionary = await wf_fetch.call(id)
	if ask != _wf_ask or not is_instance_valid(_wf) or not _wf.visible:
		return
	show_world_first(got)



func show_world_first(got: Dictionary) -> void :
	for c: Node in _wf_rows.get_children():
		_wf_rows.remove_child(c)
		c.queue_free()
	var rows: Array = got.get("rows", []) if typeof(got.get("rows")) == TYPE_ARRAY else []
	if got.is_empty():
		_wf_note.text = L.t("uber_wf_offline")
	elif rows.is_empty():
		_wf_note.text = L.t("uber_wf_none")
	else:
		_wf_note.text = ""
	for r: Variant in rows:
		if typeof(r) != TYPE_DICTIONARY:
			continue
		var rank: int = int(r.get("rank", 0))
		var line: = HBoxContainer.new()
		line.custom_minimum_size.y = 24
		var mine: bool = bool(r.get("mine", false))
		var col: Color = UITheme.GOLD if mine else UITheme.TEXT
		if rank == 1:
			col = WF_RED.lightened(0.3)
		var cells: Array = [["#%d" % rank, 44], [str(r.get("name", "")), 0], [L.t("cls_" + str(r.get("cls", ""))), 110], 
			[Time.get_datetime_string_from_unix_time(int(r.get("at", 0)) + _tz_offset_s(), true).left(16), 170], [_fight_time(int(r.get("ticks", 0))), 90]]
		for i in cells.size():
			var l: = UITheme.label(str(cells[i][0]), 14 if i < 2 else 13, col if i < 2 else (col if mine else UITheme.TEXT_DIM), i < 2)
			l.custom_minimum_size.x = float(cells[i][1])
			l.clip_text = true
			if int(cells[i][1]) == 0:
				l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			line.add_child(l)
		_wf_rows.add_child(line)
	var mine_at: int = int(got.get("mine", 0))
	_wf_mine.text = L.t("uber_wf_you", [mine_at]) if mine_at > 0 else ""



static func _fight_time(ticks: int) -> String:
	var secs: int = ticks / Defs.TICKS_PER_SEC
	return "%d:%02d" % [secs / 60, secs % 60]



static func _tz_offset_s() -> int:
	return int(Time.get_time_zone_from_system().get("bias", 0)) * 60


func _layout_uber() -> void :
	if _ub == null:
		return
	var area: = map_area()
	_ub.position = area.position
	_ub.size = area.size
	var w: float = area.size.x * 0.52
	_ub_name.position = Vector2(26, 16)
	_ub_name.size = Vector2(w, 30)
	_ub_desc.position = Vector2(26, 52)
	_ub_desc.custom_minimum_size = Vector2(w, 0)
	_ub_desc.size = Vector2(w, 0)
	var lines: int = maxi(1, _ub_desc.get_line_count())
	var my: float = _ub_desc.position.y + lines * (_ub_desc.get_line_height() + 2) + 14.0
	_ub_mech_rt.position = Vector2(26, my)
	_ub_mech_rt.size = Vector2(w, 0)
	_ub_mech_rt.custom_minimum_size = Vector2(w, 0)
	_ub_rec.position = Vector2(26, area.size.y - 42)
	_ub_rec.size = Vector2(w - 170, 20)
	_ub_lock.position = Vector2(24, area.size.y - 52)
	_ub_lock.size = Vector2(area.size.x - 48, 40)
	_ub_fight.size = Vector2(150, 38)
	_ub_fight.position = Vector2(26 + w - 150, area.size.y - 52)
	_ub_reward.visible = false
	_ub_wf_btn.text = L.t("uber_wf")
	_ub_wf_btn.tooltip_text = ""
	_ub_wf_btn.size = Vector2(150, 32)
	_ub_wf_btn.position = Vector2(area.size.x - 150 - 14, 12)
	var tx: float = area.size.x - 150 - 14
	for i in range(UberData.ORDER.size() - 1, -1, -1):
		var tb: Button = _ub_tabs[UberData.ORDER[i]]
		if not tb.visible:
			continue
		tx -= 150 + 8
		tb.size = Vector2(150, 32)
		tb.position = Vector2(tx, 12)

	_wf.position = Vector2(18, 10)
	_wf.size = Vector2(area.size.x - 36, area.size.y - 20)
	var ww: float = _wf.size.x
	_wf.get_node("close").position = Vector2(ww - 38, 10)
	var head: Control = _wf.get_node("head")
	head.position = Vector2(18, 46)
	head.size = Vector2(ww - 36, 18)
	var scroll: Control = _wf.get_node("scroll")
	scroll.position = Vector2(18, 68)
	scroll.size = Vector2(ww - 36, _wf.size.y - 68 - 32)
	_wf_note.position = Vector2(18, 110)
	_wf_note.size = Vector2(ww - 36, 40)
	_wf_mine.position = Vector2(18, _wf.size.y - 28)
	_wf_mine.size = Vector2(ww - 36, 20)


func _refresh_uber() -> void :
	var have: bool = Sim.cap_zone >= Defs.ZONE_COUNT
	if _uber_btn.visible != have:
		_uber_btn.visible = have
		_layout()
	if not have:
		uber_mode = false
	var on: = uber_mode
	_uber_btn.text = L.t("uber")

	var any_open: = false
	for oid: String in _ub_shown():
		any_open = any_open or (sim != null and sim.uber_open(oid))
	_uber_btn.tooltip_text = "" if any_open else L.t("uber_tab_tip_locked")
	var col: Color = UITheme.UBER
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		_uber_btn.add_theme_color_override(cname, col.lightened(0.15) if on else col)
	for sname: String in ["normal", "hover", "pressed"]:
		_uber_btn.add_theme_stylebox_override(sname, UITheme.box(Color(col, 0.16) if on else (UITheme.BG_RAISED if sname == "hover" else UITheme.BG_SLOT), col if on else UITheme.BORDER, 2 if on else 1, 3, 4, 4))
	_ub.visible = on
	if not on and _wf.visible:
		_wf.hide()
	_title.position.x = 12.0 if (on or endless_mode) else 76.0
	_prev.visible = not on and not endless_mode
	_next.visible = not on and not endless_mode
	_keys.visible = not on and not endless_mode
	if not on:
		return
	var id: String = ub_id()
	var open: bool = sim.uber_open(id)
	var here: bool = sim.is_uber() and str(sim.st["uber"]) == id
	var shown: Array = _ub_shown()
	for tid: String in _ub_tabs:
		var tb: Button = _ub_tabs[tid]
		tb.visible = shown.size() > 1 and tid in shown and sim.uber_open(tid)
		tb.button_pressed = tid == id
		tb.text = L.t("uber_" + tid)
		var tc: Color = UITheme.UBER if tid == id else UITheme.TEXT_DIM
		for cname: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
			tb.add_theme_color_override(cname, tc)
		for sname: String in ["normal", "hover", "pressed"]:
			tb.add_theme_stylebox_override(sname, UITheme.box(Color(UITheme.UBER, 0.16) if tid == id else UITheme.BG_SLOT, UITheme.UBER if tid == id else UITheme.BORDER, 1, 3, 6, 4))
	_title.text = L.t("uber")
	_title.add_theme_color_override("font_color", UITheme.UBER)
	_title.add_theme_font_size_override("font_size", 21)
	_sub.text = _uber_sub()
	_sub.tooltip_text = L.t("uber_reset_tip")
	var tw: float = UITheme.font_title.get_string_size(_title.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
	_sub.position = Vector2(_title.position.x + tw + 14.0, 15)
	_sub.size = Vector2(maxf(0.0, float(diff_btns[0].position.x) - 10.0 - _sub.position.x), 18)
	_ub_name.text = L.t("uber_" + id)
	_ub_desc.text = L.t("uber_%s_d" % id)
	var mech: Array = []
	var mkeys: Array = ["uber_mech_shell", "uber_mech_hunger", "uber_mech_rage"]
	if str(UberData.BOSSES[id].get("kind", "")) == "shift":
		mkeys = ["uber_ss_mech_forms", "uber_ss_mech_champs", "uber_ss_mech_aegis", "uber_ss_mech_final"]
	for mk: String in mkeys:
		var t: String = L.t(mk)
		var cut: int = t.find(":")
		if cut < 0:
			cut = t.find("：")
		var nm: String = t.substr(0, cut) if cut > 0 else ""
		var rest: String = t.substr(cut + 1).strip_edges() if cut > 0 else t
		mech.append(("[color=#7fd0ff]◆[/color]  [b][color=#e8ecff]%s[/color][/b]  %s" % [nm, rest]) if nm != "" else "◆  " + rest)
	_ub_mech_rt.text = "\n".join(mech)

	_ub_name.visible = open
	_ub_desc.visible = open
	_ub_mech.visible = false
	_ub_mech_rt.visible = open
	var rec: Array = sim.uber_rec(id)
	_ub_rec.text = ("%s   ·   %s" % [L.t("uber_wins", [int(rec[0])]), L.t("uber_best", [L.duration(int(rec[1]) / Defs.TICKS_PER_SEC)])]) if int(rec[0]) > 0 else L.t("uber_none")
	_ub_rec.visible = open
	_ub_lock.visible = not open
	_ub_lock.text = L.t("uber_locked")
	_ub_lock.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_ub_fight.visible = open
	var today: bool = sim.uber_killed_today(id)
	_ub_fight.disabled = today or (here and str(sim.st["phase"]) in ["travel", "fight"])
	_ub_fight.text = L.t("uber_today") if today else (L.t("uber_here") if _ub_fight.disabled else L.t("uber_fight"))
	_ub_fight.tooltip_text = L.t("uber_reset", [_clock(sim.uber_reset_in())]) if today else ""

	var ukey: String = str(UberData.BOSSES[id].get("key", ""))
	if ukey != "" and not _ub_fight.disabled and sim.mat(ukey) < 1:
		_ub_fight.disabled = true
		_ub_fight.text = L.t("uber_key_need_btn")
		_ub_fight.tooltip_text = L.t("err_need_uber_key")
	if ukey != "":
		_sub.text = L.t("zone_level_one", [Defs.MAX_LEVEL])
		_sub.tooltip_text = ""
	_ub_reward.text = L.t("uber_reward")
	_ub_reward.visible = false
	_layout_uber()



func _uber_sub() -> String:
	if str(UberData.BOSSES.get(ub_id(), {}).get("key", "")) != "":
		return L.t("zone_level_one", [Defs.MAX_LEVEL])
	return "%s  ·  %s" % [L.t("zone_level_one", [Defs.MAX_LEVEL]), L.t("uber_reset", [_clock(sim.uber_reset_in())])]



static func _clock(secs: int) -> String:
	secs = maxi(0, secs)
	return "%d:%02d:%02d" % [secs / 3600, (secs / 60) % 60, secs % 60]


func _draw_uber() -> void :
	var area: = map_area()
	var keep: = zone
	zone = int(UberData.BOSSES[ub_id()]["at"][0])
	_draw_backdrop(area)
	zone = keep
	draw_rect(area, Color(0.01, 0.02, 0.06, 0.55))
	draw_rect(area, Color(UITheme.UBER, 0.06))
	var id: String = ub_id()
	var key: String = str(UberData.BOSSES[id]["sprite"])
	if not AnimDB.ACTORS.has(key) and not key.begins_with("bosses/ss_"):
		return
	var box: Array = Art.actor_db(key)["_box"]
	var at: Texture2D = _frame(key)

	var base_tex: Texture2D = (at as AtlasTexture).atlas if at is AtlasTexture else at
	var off: Vector2 = (at as AtlasTexture).region.position if at is AtlasTexture else Vector2.ZERO
	var src: = Rect2(off + Vector2(float(box[0]), float(box[1])), Vector2(float(box[2]) - float(box[0]), float(box[3]) - float(box[1])))
	var hgt: float = minf(area.size.y - 70.0, 250.0)
	var sc: float = hgt / src.size.y
	var dst_size: = src.size * sc
	var cx: float = area.position.x + area.size.x * 0.775
	var bottom: float = area.end.y - 30.0
	var open: bool = sim.uber_open(id)
	if not open:

		var q_size: = int(minf(area.size.y * 0.55, 170.0))
		var qc: = Vector2(area.position.x + area.size.x * 0.5, area.position.y + area.size.y * 0.46)
		var pulse_q: float = 0.5 + 0.5 * sin(_time * 1.4)
		for r in 5:
			draw_circle(qc, q_size * (0.36 + r * 0.09), Color(UITheme.UBER, 0.025 + 0.012 * pulse_q))
		var f: Font = UITheme.font_title
		var qs: Vector2 = f.get_string_size("?", HORIZONTAL_ALIGNMENT_LEFT, -1, q_size)
		var base: = Vector2(qc.x - qs.x * 0.5, qc.y + (f.get_ascent(q_size) - f.get_descent(q_size)) * 0.5)
		UITheme.draw_fit_outline(self, f, base, "?", HORIZONTAL_ALIGNMENT_LEFT, -1, q_size, 10, Color(0, 0, 0, 0.7))
		UITheme.draw_fit(self, f, base, "?", HORIZONTAL_ALIGNMENT_LEFT, -1, q_size, Color(UITheme.UBER, 0.85 + 0.15 * pulse_q))
		return

	var vcol: = Color("c35cff")
	var core: = Vector2(cx, bottom - dst_size.y * 0.5)
	var pulse: float = 0.5 + 0.5 * sin(_time * 1.6)
	for r in 7:
		draw_circle(core, dst_size.x * (0.22 + r * 0.075), Color(vcol, 0.03 + 0.012 * pulse))
	draw_circle(core, dst_size.x * 0.2, Color(0.02, 0.0, 0.05, 0.55))
	for k in 3:
		var rad: float = dst_size.x * (0.36 + k * 0.1)
		var a0: float = _time * (0.35 - k * 0.12) + k * 1.7
		draw_set_transform(core, 0.0, Vector2(1.0, 0.42))
		draw_arc(Vector2.ZERO, rad, a0, a0 + PI * 1.25, 48, Color(vcol.lightened(0.2), 0.22 - k * 0.05), 2.0, true)
		draw_arc(Vector2.ZERO, rad, a0 + PI * 1.45, a0 + PI * 1.8, 16, Color(Color("7fd0ff"), 0.18 - k * 0.04), 1.5, true)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	for k in 16:
		var ph: float = fposmod(_time * 0.22 + k * 0.0625, 1.0)
		var px: float = cx + sin(k * 12.9898) * dst_size.x * 0.55 + sin(_time * 0.8 + k) * 6.0
		var py: float = bottom - ph * (dst_size.y + 50.0)
		draw_circle(Vector2(px, py), 1.2 + fmod(k * 0.37, 1.3), Color(vcol.lightened(0.45) if k % 3 else Color("7fd0ff"), 0.75 * sin(ph * PI)))
	draw_set_transform(Vector2(cx, bottom - 2.0), 0.0, Vector2(1.0, 0.18))
	draw_circle(Vector2.ZERO, dst_size.x * 0.48, Color(0, 0, 0, 0.55))
	draw_circle(Vector2.ZERO, dst_size.x * 0.34, Color(vcol, 0.18 + 0.08 * pulse))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	var bob: float = sin(_time * 1.3) * 3.0

	draw_set_transform(Vector2(cx * 2.0, 0.0), 0.0, Vector2(-1.0, 1.0))
	draw_texture_rect_region(base_tex, Rect2(cx - dst_size.x * 0.5, bottom - dst_size.y + bob, dst_size.x, dst_size.y), src, Color.WHITE)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)






func _en_btn(text: String, fs: int) -> Button:
	var b: = Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_override("font", UITheme.font_title)
	b.add_theme_font_size_override("font_size", fs)
	b.text = text
	_en.add_child(b)
	return b


func _build_endless() -> void :
	_en = Control.new()
	_en.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_en)
	_en_desc = UITheme.label("", 14, UITheme.TEXT)
	_en_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_en.add_child(_en_desc)
	_en_power = UITheme.label("", 13, UITheme.TEXT_DIM)
	_en_power.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_en.add_child(_en_power)
	_en_mods = UITheme.label("", 13, UITheme.ENDLESS)
	_en_mods.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_en_mods.mouse_filter = Control.MOUSE_FILTER_PASS
	_en.add_child(_en_mods)
	_en_loot = UITheme.label("", 13, UITheme.RARITY[Defs.Rarity.LEGENDARY])
	_en_loot.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_en.add_child(_en_loot)
	_en_rec = UITheme.label("", 13, UITheme.GOLD)
	_en.add_child(_en_rec)
	_en_lock = UITheme.label("", 14, UITheme.BAD)
	_en_lock.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_en_lock.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_en.add_child(_en_lock)
	_en_stage = UITheme.outline(UITheme.label("", 22, UITheme.ENDLESS, true), 4)
	_en_stage.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_en.add_child(_en_stage)
	_en_kind = UITheme.label("", 12, UITheme.TEXT_DIM)
	_en_kind.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_en.add_child(_en_kind)
	_en_prev = _en_btn("<", 16)
	_en_prev.pressed.connect( func() -> void : _en_step(-1))
	_en_next = _en_btn(">", 16)
	_en_next.pressed.connect( func() -> void : _en_step(1))
	_en_prev10 = _en_btn("«", 16)
	_en_prev10.pressed.connect( func() -> void : _en_step(-10))
	_en_next10 = _en_btn("»", 16)
	_en_next10.pressed.connect( func() -> void : _en_step(10))
	_en_top = _en_btn("", 12)
	_en_top.pressed.connect( func() -> void :
		if sim == null:
			return
		en_pick = sim.endless_pick_max()
		Sfx.play("click")
		refresh())
	_en_go = _en_btn("", 16)
	_en_go.pressed.connect( func() -> void :
		Sfx.play("click")
		endless_clicked.emit(en_pick))
	_en_leave = _en_btn("", 13)
	_en_leave.pressed.connect( func() -> void :
		Sfx.play("click")
		endless_clicked.emit(0))
	_en.hide()


func _en_step(by: int) -> void :
	if sim == null:
		return
	var top: int = sim.endless_pick_max()

	var k: int = by * (10 if Input.is_key_pressed(KEY_SHIFT) else 1) * (10 if Input.is_key_pressed(KEY_CTRL) else 1)
	var want: int = clampi(en_pick + k, 1, top)
	if want == en_pick:
		Sfx.play("error")
		return
	en_pick = want
	Sfx.play("click")
	refresh()


func _layout_endless() -> void :
	var area: = map_area()
	_en.position = area.position
	_en.size = area.size
	var w: float = area.size.x * 0.5
	_en_desc.position = Vector2(26, 16)
	_en_desc.size = Vector2(w, 60)

	_en_power.visible = false
	_en_mods.position = Vector2(26, EN_BOX_Y + 70)
	_en_mods.size = Vector2(w, 20)
	_en_loot.visible = false
	_en_rec.position = Vector2(26, area.size.y - 40)
	_en_rec.size = Vector2(w - 150, 20)
	_en_top.size = Vector2(140, 26)
	_en_top.position = Vector2(26, area.size.y - 46)
	_en_lock.position = Vector2(24, area.size.y - 52)
	_en_lock.size = Vector2(area.size.x - 48, 40)

	var cx: float = area.size.x * EN_CX
	var py: float = area.size.y - EN_PICK_UP
	_en_stage.position = Vector2(cx - 95, py)
	_en_stage.size = Vector2(190, 30)
	_en_kind.position = Vector2(cx - 95, py + 30)
	_en_kind.size = Vector2(190, 18)
	_en_prev.size = Vector2(30, 30)
	_en_prev.position = Vector2(cx - 95 - 34, py)
	_en_prev10.size = Vector2(30, 30)
	_en_prev10.position = Vector2(cx - 95 - 68, py)
	_en_next.size = Vector2(30, 30)
	_en_next.position = Vector2(cx + 95 + 4, py)
	_en_next10.size = Vector2(30, 30)
	_en_next10.position = Vector2(cx + 95 + 38, py)
	_en_go.size = Vector2(170, 36)
	_en_go.position = Vector2(cx - 85, py + 56)
	_en_leave.size = Vector2(90, 26)
	_en_leave.position = Vector2(area.size.x - 90 - 14, 12)


func _refresh_endless() -> void :
	var have: bool = Sim.cap_zone >= Defs.ZONE_COUNT
	if endless_btn.visible != have:
		endless_btn.visible = have
		_layout()
	if not have:
		endless_mode = false
	var open: bool = sim != null and sim.endless_open()
	var on: = endless_mode
	endless_btn.text = L.t("endless") + "  " if not open else L.t("endless")
	endless_btn.alignment = HORIZONTAL_ALIGNMENT_RIGHT if not open else HORIZONTAL_ALIGNMENT_CENTER
	endless_btn.tooltip_text = "" if open else L.t("endless_tab_tip_locked")
	endless_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if open else Control.CURSOR_FORBIDDEN
	var col: Color = UITheme.endless_col(en_pick) if open else Color(UITheme.TEXT_DIM, 0.55)
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		endless_btn.add_theme_color_override(cname, col.lightened(0.15) if on else col)
	for sname: String in ["normal", "hover", "pressed"]:
		endless_btn.add_theme_stylebox_override(sname, UITheme.box(Color(col, 0.16) if on else (UITheme.BG_RAISED if sname == "hover" and open else UITheme.BG_SLOT), 
			col if on else UITheme.BORDER, 2 if on else 1, 3, 4, 4))
	_en.visible = on
	if not on:
		return
	_title.text = UITheme.endless_name(en_pick)
	_title.add_theme_color_override("font_color", UITheme.endless_col(en_pick))
	_en_stage.add_theme_color_override("font_color", UITheme.endless_col(en_pick))
	_title.add_theme_font_size_override("font_size", 21)
	var best: int = sim.endless_best()
	en_pick = clampi(en_pick, 1, sim.endless_pick_max())
	_sub.text = L.t("endless_sub", [Defs.MAX_LEVEL, en_pick, EndlessData.MAX])
	_sub.tooltip_text = ""
	var tw: float = UITheme.font_title.get_string_size(_title.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
	_sub.position = Vector2(_title.position.x + tw + 14.0, 15)
	_sub.size = Vector2(maxf(0.0, float(diff_btns[0].position.x) - 10.0 - _sub.position.x), 18)
	for c: Control in [_en_desc, _en_mods, _en_stage, _en_kind, _en_prev, _en_next, _en_go, _en_prev10, _en_next10, _en_top]:
		c.visible = open
	_en_rec.visible = false
	_en_power.visible = false
	_en_loot.visible = false
	_en_lock.visible = not open
	_en_lock.text = L.t("endless_locked")
	var here: bool = sim.is_endless()
	_en_leave.visible = open and here
	_en_leave.text = L.t("endless_leave")
	_en_leave.tooltip_text = ""
	if open:
		_en_desc.text = L.t("abyss_desc") if EndlessData.is_abyss(en_pick) else (L.t("uber_endless_desc") if EndlessData.is_uber(en_pick) else L.t("endless_desc"))
		_en_power.text = L.t("endless_power", [EndlessData.hp_pct(en_pick), EndlessData.dmg_pct(en_pick)])
		var names: Array = []
		var tips: Array = []
		var aby_m: Array = EndlessData.abyss_mods(en_pick)
		for m: String in EndlessData.mods(en_pick):
			if aby_m.is_empty():
				names.append(L.t("trait_" + m))
			tips.append("%s: %s" % [L.t("trait_" + m), L.t("trait_%s_tip" % m)])
		for am: String in aby_m:
			names.append(L.t("trait_" + am))
			tips.append("%s: %s" % [L.t("trait_" + am), L.t("trait_%s_tip" % am)])
		_en_mods.text = ("%s:  %s" % [L.t("endless_mods"), "  ·  ".join(PackedStringArray(names))]) if aby_m.is_empty() else "  ·  ".join(PackedStringArray(names))

		_en_mods.autowrap_mode = TextServer.AUTOWRAP_OFF if not aby_m.is_empty() else TextServer.AUTOWRAP_WORD_SMART
		_en_mods.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS if not aby_m.is_empty() else TextServer.OVERRUN_NO_TRIMMING
		_en_mods.clip_text = not aby_m.is_empty()
		_en_mods.add_theme_color_override("font_color", UITheme.endless_col(en_pick).lightened(0.1))
		_en_mods.tooltip_text = L.t("endless_mods_tip") + "\n" + "\n".join(PackedStringArray(tips))
		_en_loot.text = L.t("endless_loot")
		_en_rec.text = L.t("endless_best", [best]) if best > 0 else L.t("endless_none")
		_en_stage.text = L.t("endless_stage", [en_pick])
		var zd: Array = EndlessData.zd(en_pick)
		var kind: String = L.zone(int(zd[0]))
		if int(zd[1]) == Defs.DEPTHS_PER_ZONE:
			kind = "%s  ·  %s" % [kind, L.t("endless_boss")]
		elif int(zd[1]) == Defs.MINI_DEPTH:
			kind = "%s  ·  %s" % [kind, L.t("endless_mini")]
		_en_kind.text = kind
		_en_prev.disabled = en_pick <= 1
		_en_next.disabled = en_pick >= sim.endless_pick_max()
		_en_prev10.disabled = en_pick <= 1
		_en_next10.disabled = en_pick >= sim.endless_pick_max()
		_en_top.text = L.t("endless_top")
		_en_top.disabled = en_pick >= sim.endless_pick_max()
		_en_prev.tooltip_text = ""
		_en_next.tooltip_text = ""
		var at_it: bool = here and int(sim.st["endless"]) == en_pick and str(sim.st["phase"]) in ["travel", "fight", "dead"]
		_en_go.disabled = at_it
		_en_go.text = L.t("endless_here") if at_it else L.t("endless_enter")
	_layout_endless()


func _draw_endless() -> void :
	var area: = map_area()
	var open: bool = sim.endless_open()
	var zd: Array = EndlessData.zd(en_pick)
	var keep: = zone
	zone = int(zd[0])
	_draw_backdrop(area)
	zone = keep
	draw_rect(area, Color(0.03, 0.0, 0.02, 0.62))
	draw_rect(area, Color(UITheme.endless_col(en_pick), 0.07))
	if not open:
		var q_size: = int(minf(area.size.y * 0.55, 170.0))
		var qc: = Vector2(area.position.x + area.size.x * 0.5, area.position.y + area.size.y * 0.46)
		var pulse_q: float = 0.5 + 0.5 * sin(_time * 1.4)
		for r in 5:
			draw_circle(qc, q_size * (0.36 + r * 0.09), Color(UITheme.endless_col(en_pick), 0.025 + 0.012 * pulse_q))
		var f: Font = UITheme.font_title
		var qs: Vector2 = f.get_string_size("?", HORIZONTAL_ALIGNMENT_LEFT, -1, q_size)
		var base: = Vector2(qc.x - qs.x * 0.5, qc.y + (f.get_ascent(q_size) - f.get_descent(q_size)) * 0.5)
		UITheme.draw_fit_outline(self, f, base, "?", HORIZONTAL_ALIGNMENT_LEFT, -1, q_size, 10, Color(0, 0, 0, 0.7))
		UITheme.draw_fit(self, f, base, "?", HORIZONTAL_ALIGNMENT_LEFT, -1, q_size, Color(UITheme.endless_col(en_pick), 0.85 + 0.15 * pulse_q))
		return

	var bx: float = area.position.x + 26.0
	var bw: float = (area.size.x * 0.5 - 16.0) / 3.0
	var zd2: Array = EndlessData.zd(en_pick)
	var top_il: int = Defs.stage_item_level(int(zd2[0]), int(zd2[1]), EndlessData.DIFF) + EndlessData.il_bonus(en_pick)
	var boxes: Array = [[L.t("endless_box_hp"), L.num(EndlessData.hp_pct(en_pick)) + " %", Color("ff7a8a")] if not EndlessData.is_abyss(en_pick)\
	else [L.t("endless_box_shield"), "x" + L.num(EndlessData.shield_layers(en_pick, "normal")), UITheme.ABYSS], 
		[L.t("endless_box_dmg"), L.num(EndlessData.dmg_pct(en_pick)) + " %", Color("ffb05a")], 
		[L.t("endless_box_il"), "%d–%d" % [top_il - Defs.DIFF_ITEM_LEVEL_SPREAD, top_il], UITheme.RARITY[Defs.Rarity.RARE]]]
	for k in boxes.size():
		var br: = Rect2(bx + k * (bw + 8.0), area.position.y + EN_BOX_Y, bw, 58)
		var bc: Color = boxes[k][2]
		draw_style_box(UITheme.box(Color(0.02, 0.01, 0.03, 0.75), Color(bc, 0.5), 1, 5), br)
		draw_rect(Rect2(br.position.x + 1, br.position.y + 1, br.size.x - 2, 3), Color(bc, 0.7))
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(br.position.x + 10, br.position.y + 22), str(boxes[k][0]), HORIZONTAL_ALIGNMENT_LEFT, br.size.x - 20, 10, Color(bc.lightened(0.3), 0.9))
		UITheme.draw_fit_outline(self, UITheme.font_title, Vector2(br.position.x + 10, br.position.y + 47), str(boxes[k][1]), HORIZONTAL_ALIGNMENT_LEFT, br.size.x - 20, 19, 3, Color(0, 0, 0, 0.8))
		UITheme.draw_fit(self, UITheme.font_title, Vector2(br.position.x + 10, br.position.y + 47), str(boxes[k][1]), HORIZONTAL_ALIGNMENT_LEFT, br.size.x - 20, 19, Color(0.96, 0.94, 0.92))

	var pr: = Rect2(bx, area.position.y + EN_BOX_Y + 96, area.size.x * 0.5, 6)
	draw_rect(pr, Color(0, 0, 0, 0.5))
	var best_f: float = clampf(float(sim.endless_best()) / float(EndlessData.MAX), 0.0, 1.0)
	draw_rect(Rect2(pr.position, Vector2(pr.size.x * best_f, pr.size.y)), Color(UITheme.GOLD, 0.7))
	var pick_x: float = pr.position.x + pr.size.x * clampf(float(en_pick) / float(EndlessData.MAX), 0.0, 1.0)
	draw_rect(Rect2(pick_x - 1.5, pr.position.y - 4, 3, pr.size.y + 8), UITheme.endless_col(en_pick).lightened(0.2))
	draw_rect(pr.grow(0.5), Color(UITheme.endless_col(en_pick), 0.35), false, 1.0)
	UITheme.draw_fit(self, UITheme.font_body, Vector2(pr.position.x, pr.end.y + 16), L.t("endless_progress", [sim.endless_best(), EndlessData.MAX]), HORIZONTAL_ALIGNMENT_LEFT, pr.size.x, 11, UITheme.TEXT_DIM)

	var pcx: float = area.position.x + area.size.x * EN_CX
	var plate: = Rect2(pcx - 175, area.end.y - EN_PICK_UP - 10, 350, 104)
	draw_style_box(UITheme.box(Color(0.03, 0.0, 0.02, 0.72), Color(UITheme.endless_col(en_pick), 0.45), 1, 8), plate)

	var boss_id: String = Defs.stage_boss(int(zd[0]), Defs.DEPTHS_PER_ZONE)
	var key: String = str(Defs.MOBS[boss_id]["sprite"])
	if AnimDB.ACTORS.has(key):
		var box: Array = AnimDB.ACTORS[key]["_box"]
		var at: Texture2D = _frame(key)
		var base_tex: Texture2D = (at as AtlasTexture).atlas if at is AtlasTexture else at
		var off: Vector2 = (at as AtlasTexture).region.position if at is AtlasTexture else Vector2.ZERO
		var src: = Rect2(off + Vector2(float(box[0]), float(box[1])), Vector2(float(box[2]) - float(box[0]), float(box[3]) - float(box[1])))
		var bottom: float = plate.position.y - 6.0
		var hgt: float = minf(bottom - area.position.y - 18.0, 170.0)
		var sc: float = hgt / src.size.y
		var dst_size: = src.size * sc
		var cx: float = pcx
		var pulse: float = 0.5 + 0.5 * sin(_time * 1.6)
		for r in 6:
			draw_circle(Vector2(cx, bottom - dst_size.y * 0.45), dst_size.x * (0.3 + r * 0.07), Color(UITheme.endless_col(en_pick), 0.03 + 0.02 * pulse))
		draw_set_transform(Vector2(cx, bottom - 1.0), 0.0, Vector2(1.0, 0.18))
		draw_circle(Vector2.ZERO, dst_size.x * 0.45, Color(0, 0, 0, 0.5))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		draw_set_transform(Vector2(cx * 2.0, 0.0), 0.0, Vector2(-1.0, 1.0))
		draw_texture_rect_region(base_tex, Rect2(cx - dst_size.x * 0.5, bottom - dst_size.y, dst_size.x, dst_size.y), src, Art.mob_tint(boss_id) * World.ENDLESS_TINT)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
