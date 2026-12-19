class_name Tutorial
extends Node







signal finished(skipped: bool)

const CARD_W: = 384.0
const PORTRAIT: = "ui/npc_avatar/guide"


const STEPS: Array = [
	{"id": "welcome", "kind": "info"}, 
	{"id": "open_talents", "kind": "do", "keys": [KEY_T, KEY_K]}, 
	{"id": "pick_board", "kind": "do", "back": "open_talents"}, 
	{"id": "take_board", "kind": "do", "back": "open_talents"}, 
	{"id": "spend_point", "kind": "do", "back": "open_talents"}, 
	{"id": "open_abil", "kind": "do", "keys": [KEY_A]}, 
	{"id": "abil_info", "kind": "info", "back": "open_abil"}, 
	{"id": "open_inv", "kind": "do", "keys": [KEY_I]}, 
	{"id": "inv_info", "kind": "info", "back": "open_inv"}, 
	{"id": "open_map", "kind": "do", "keys": [KEY_W]}, 
	{"id": "map_info", "kind": "info", "back": "open_map"}, 
	{"id": "open_bench", "kind": "do"}, 
	{"id": "bench_info", "kind": "info", "back": "open_bench"}, 
	{"id": "open_craft", "kind": "do", "back": "open_bench"}, 
	{"id": "craft_info", "kind": "info", "back": "open_craft"}, 
	{"id": "tour_minion", "kind": "info"}, 
	{"id": "tour_stash", "kind": "info"}, 
	{"id": "tour_trade", "kind": "info"}, 
	{"id": "guide", "kind": "info"}, 
	{"id": "start", "kind": "info"}, 
]

var main: Node
var menu: Node
var hud: Node
var active: = false
var step: = 0
var _card: TutCard
var _dims: = {}
var _sig: = ""
var _wait: = 0.0


func _init(m: Node) -> void :
	main = m


static func portrait() -> Texture2D:
	if ResourceLoader.exists("res://assets/" + PORTRAIT + ".png"):
		return Art.tex(PORTRAIT)
	return null


func start() -> void :
	menu = main.menu
	hud = main.hud
	active = true
	step = 0
	_sig = ""
	if _card == null:
		_card = TutCard.new()
		_card.next_pressed.connect(_next)
		_card.drag_pressed.connect(main._begin_drag)
		_card.skip_pressed.connect( func() -> void :
			Sfx.play("click")
			stop(true))
		main.add_child(_card)
	_card.visible = true

	main.world.process_mode = Node.PROCESS_MODE_DISABLED
	_enter(cur_id())
	Trail.note("einfuehrung start")


func stop(skipped: bool) -> void :
	if not active:
		return
	active = false
	main.world.process_mode = Node.PROCESS_MODE_INHERIT
	_clear_dims()
	if _card != null:
		_card.visible = false
	menu.close_all()
	Trail.note("einfuehrung %s bei %s" % ["uebersprungen" if skipped else "fertig", cur_id()])
	finished.emit(skipped)


func cur_id() -> String:
	return str(STEPS[step]["id"]) if step < STEPS.size() else ""


func _index(id: String) -> int:
	for i in STEPS.size():
		if str(STEPS[i]["id"]) == id:
			return i
	return 0


func _next() -> void :
	Sfx.play("click")
	_go(step + 1)


func _go(i: int) -> void :
	if i >= STEPS.size():
		stop(false)
		return
	step = i
	_sig = ""
	_wait = 0.0
	_enter(cur_id())



func _enter(id: String) -> void :
	match id:
		"welcome", "open_talents", "open_bench", "tour_minion", "tour_stash", "tour_trade", "guide", "start":
			menu.close_all()
		"pick_board":
			var tree: TalentTree = menu._skills
			if tree.tab != 1:
				tree.show_tab(1)
		"open_abil", "open_inv", "open_map":
			menu.close_all()



func key(keycode: int) -> void :
	var st: Dictionary = STEPS[step]
	if keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and str(st["kind"]) == "info":
		_next()
		return
	if keycode in st.get("keys", []):
		match cur_id():
			"open_talents":
				menu.open("skills")
			"open_abil":
				menu.open("abil")
			"open_inv":
				menu.open("inv")
			"open_map":
				menu.open("world")



func demo_act() -> void :
	var tree: TalentTree = menu._skills
	match cur_id():
		"open_talents":
			key(KEY_T)
		"pick_board":
			tree.peek = str(StarData.STARS[0]["main"])
			tree.refresh()
		"take_board":
			tree._take.pressed.emit()
		"spend_point":
			var rws: Array = tree.rows()
			for nid: String in tree.ids():
				if Defs.board_req(nid) == int(rws[0]):
					tree.learn.emit(nid)
					break
		"open_abil":
			key(KEY_A)
		"open_inv":
			key(KEY_I)
		"open_map":
			key(KEY_W)
		"open_bench":
			menu.toggle("npc")
		"open_craft":
			var cb: Control = _craft_btn()
			if cb != null:
				cb.pressed.emit()
		_:
			if str(STEPS[step]["kind"]) == "info":
				_card.next_pressed.emit()


func tick(delta: float) -> void :
	if not active:
		return
	var sim: Sim = main.sim
	if sim == null or main.title.visible:
		_card.visible = false
		_clear_dims()
		return
	_card.visible = true
	_wait += delta
	var id: = cur_id()
	var back: String = str(STEPS[step].get("back", ""))
	if back != "" and not _ready_for(id):
		_go(_index(back))
		return
	if str(STEPS[step]["kind"]) == "do" and _done(id, sim):
		Sfx.play("learn")
		_go(step + 1)
		return
	var t: Array = _target(id)
	_update_dims(t)
	_place_card(t)
	if id != _sig:
		_sig = id
		_card.show_step(step, STEPS.size(), L.t("tut_%s_t" % id), L.t("tut_%s_d" % id), str(STEPS[step]["kind"]) == "info", step == STEPS.size() - 1, id == "welcome")


func _ready_for(id: String) -> bool:
	match id:
		"pick_board", "take_board", "spend_point":
			return menu.is_open("skills")
		"abil_info":
			return menu.is_open("abil")
		"inv_info":
			return menu.is_open("inv")
		"map_info":
			return menu.is_open("world")
		"bench_info":
			return menu.is_open("npc")
		"open_craft":
			return menu.is_open("npc") or menu.is_open("smith")
		"craft_info":
			return menu.is_open("smith")
	return true


func _done(id: String, sim: Sim) -> bool:
	var tree: TalentTree = menu._skills
	match id:
		"open_talents":
			return menu.is_open("skills")
		"pick_board":
			return tree.peek != "" or str(sim.star_slots()[0]) != ""
		"take_board":
			if str(sim.star_slots()[0]) == "" and tree.peek == "" and _wait > 0.3:
				_go(_index("pick_board"))
				return false
			return str(sim.star_slots()[0]) != ""
		"spend_point":
			return sim.skill_points_spent() > 0 or sim.skill_points_free() <= 0
		"open_abil":
			return menu.is_open("abil")
		"open_inv":
			return menu.is_open("inv")
		"open_map":
			return menu.is_open("world")
		"open_bench":
			return menu.is_open("npc")
		"open_craft":
			return menu.is_open("smith") and str(menu._smith_mode) == "up"
	return false



func _target(id: String) -> Array:
	var tree: TalentTree = menu._skills
	match id:
		"open_talents":
			return _dock("skills")
		"pick_board":
			var r: = Rect2()
			for k: String in tree._rects:
				if str(k).begins_with("card:"):
					r = tree._rects[k] if r.size.x <= 0.0 else r.merge(tree._rects[k])
			return [tree, r] if r.size.x > 0.0 else []
		"take_board":
			return [tree._take, Rect2(Vector2.ZERO, tree._take.size)] if tree._take.visible else []
		"spend_point":
			var nr: = Rect2()
			var rws: Array = tree.rows()
			if rws.is_empty():
				return []
			for nid: String in tree.ids():
				if Defs.board_req(nid) != int(rws[0]):
					continue
				var c: Vector2 = tree.node_pos(nid)
				var one: = Rect2(c - Vector2(26, 26), Vector2(52, 56))
				nr = one if nr.size.x <= 0.0 else nr.merge(one)
			return [tree, nr] if nr.size.x > 0.0 else []
		"open_abil":
			return _dock("abil")
		"abil_info":
			return [menu._abils, Rect2(Vector2.ZERO, menu._abils.size)]
		"open_inv":
			return _dock("inv")
		"inv_info":
			var ir: = Rect2()
			var host: Control = null
			for s: Control in menu._inv_slots:
				if not s.is_visible_in_tree():
					continue
				host = s.get_parent() if host == null else host
				var sr: = Rect2(s.position, s.size)
				ir = sr if ir.size.x <= 0.0 else ir.merge(sr)
			return [host, ir] if host != null and ir.size.x > 0.0 else []
		"open_map":
			return _dock("world")
		"map_info":
			var wp: Control = menu.wins["world"].page
			return [wp, Rect2(Vector2.ZERO, wp.size)]
		"open_bench":
			return _dock("npc")
		"bench_info":
			var np: Control = menu.wins["npc"].page
			return [np, Rect2(Vector2.ZERO, np.size)]
		"open_craft":
			var cb: Control = _craft_btn()
			return [cb, Rect2(Vector2.ZERO, cb.size)] if cb != null else []
		"craft_info":
			var sp: Control = menu.wins["smith"].page
			return [sp, Rect2(Vector2.ZERO, sp.size)]
		"tour_minion":
			return _dock("minion")
		"tour_stash":
			return _dock("stash")
		"tour_trade":
			return _dock("trade")
		"guide":
			return _dock("opt")
	return []



func _craft_btn() -> Control:
	var cards: Array = menu._npc.get("cards", [])
	if cards.is_empty():
		return null
	var btns: Array = cards[0].get("btns", [])
	if btns.is_empty() or not (btns[0] as Control).is_visible_in_tree():
		return null
	return btns[0]


func _dock(id: String) -> Array:
	var b: Control = hud._dock_btns.get(id)
	if b == null or not b.is_visible_in_tree():
		return []
	return [b, Rect2(Vector2.ZERO, b.size)]




func _hosts() -> Array:
	var out: Array = [main.strip]
	for wid: String in menu.wins:
		var w: Window = menu.wins[wid]
		if w.visible:
			out.append(w)
	return out


func _update_dims(t: Array) -> void :
	var hosts: Array = _hosts()
	for h: Variant in _dims.keys():
		if not is_instance_valid(h) or not (h in hosts):
			if is_instance_valid(_dims[h]):
				_dims[h].copy.queue_free()
				_dims[h].queue_free()
			_dims.erase(h)
	var tgt: Control = t[0] if t.size() == 2 and is_instance_valid(t[0]) and (t[0] as Control).is_visible_in_tree() else null
	for h: Node in hosts:
		var d: TutDim = _dims.get(h)
		if d == null:
			d = TutDim.new()

			h.add_child(d.copy)
			h.add_child(d)
			_dims[h] = d

			if h == main.strip:
				d.on_drag = main._begin_drag
		elif d.get_index() != h.get_child_count() - 1:
			h.move_child(d.copy, -1)
			h.move_child(d, -1)
		var sz: Vector2 = Vector2((h as Window).size) if h is Window else (h as Control).size
		d.position = Vector2.ZERO
		d.size = sz
		var hole: = Rect2()
		if tgt != null and tgt.get_viewport() == d.get_viewport() and (h is Window or (h as Control).is_ancestor_of(tgt)):
			var xf: Transform2D = d.get_global_transform_with_canvas().affine_inverse() * tgt.get_global_transform_with_canvas()
			var r: Rect2 = t[1]
			hole = Rect2(xf * r.position, xf.basis_xform(r.size)).grow(4.0)
		d.set_hole(hole)


func _clear_dims() -> void :
	for h: Variant in _dims:
		if is_instance_valid(_dims[h]):
			_dims[h].copy.queue_free()
			_dims[h].queue_free()
	_dims.clear()



func _place_card(t: Array) -> void :
	var vr: Rect2 = main.get_viewport().get_visible_rect()
	var floor_y: float = main.strip.get_global_rect().position.y
	_card.strip_left = hud._left.get_global_rect().end.x + 16.0 if hud._left != null else 300.0
	var host: Control = t[0] if t.size() == 2 else null
	if host == null or not is_instance_valid(host) or not host.is_visible_in_tree():
		_card.place_near(Rect2(), vr, floor_y, Rect2())
		return
	var r: Rect2 = t[1]
	var xf: Transform2D = host.get_global_transform_with_canvas()
	var tr: = Rect2(xf * r.position, xf.basis_xform(r.size))
	var w: Window = host.get_window()
	var avoid: = Rect2()
	if w != main.get_window():
		tr.position += Vector2(w.position)
		avoid = Rect2(Vector2(w.position), Vector2(w.size))
	_card.place_near(tr, vr, floor_y, avoid)




class TutDim:
	extends ColorRect
	const SHADER: = "\nshader_type canvas_item;\nuniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;\nuniform vec4 hole = vec4(0.0);\nuniform vec2 area = vec2(1.0);\nuniform float fade = 1.0;\nvoid fragment() {\n\tvec4 sc = textureLod(screen_tex, SCREEN_UV, 0.0);\n\tvec2 p = UV * area;\n\tfloat lit = 0.0;\n\tif (hole.z > 0.0) {\n\t\tvec2 c = hole.xy + hole.zw * 0.5;\n\t\tvec2 q = abs(p - c) - hole.zw * 0.5 + vec2(9.0);\n\t\tfloat d = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - 9.0;\n\t\tlit = 1.0 - smoothstep(-2.0, 10.0, d);\n\t}\n\tfloat g = dot(sc.rgb, vec3(0.299, 0.587, 0.114));\n\tvec3 grey = mix(vec3(g), sc.rgb, 0.12) * 0.36;\n\tvec3 col = mix(grey, sc.rgb, lit);\n\tCOLOR = vec4(mix(sc.rgb, col, fade), sc.a);\n}\n"





















	static var _shader: Shader
	var hole: = Rect2()
	var t: = 0.0
	var _ring: Control
	var copy: BackBufferCopy
	var on_drag: = Callable()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed and on_drag.is_valid():
			on_drag.call()
			accept_event()

	func _init() -> void :
		copy = BackBufferCopy.new()
		copy.copy_mode = BackBufferCopy.COPY_MODE_VIEWPORT
		copy.z_index = 4000
		copy.z_as_relative = false
		mouse_filter = Control.MOUSE_FILTER_STOP
		z_index = 4000
		z_as_relative = false
		color = Color.WHITE
		if _shader == null:
			_shader = Shader.new()
			_shader.code = SHADER
		var m: = ShaderMaterial.new()
		m.shader = _shader
		material = m
		_ring = Control.new()
		_ring.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_ring.draw.connect(_draw_ring)
		add_child(_ring)

	func set_hole(r: Rect2) -> void :
		hole = r
		var m: ShaderMaterial = material
		m.set_shader_parameter("hole", Vector4(r.position.x, r.position.y, r.size.x, r.size.y))
		m.set_shader_parameter("area", size)

	func _process(d: float) -> void :
		t += d
		var m: ShaderMaterial = material
		m.set_shader_parameter("fade", minf(1.0, t * 3.0))
		_ring.size = size
		_ring.queue_redraw()

	func _has_point(p: Vector2) -> bool:
		return not (hole.size.x > 0.0 and hole.has_point(p))

	func _draw_ring() -> void :
		if hole.size.x <= 0.0:
			return
		var p: float = 0.5 + 0.5 * sin(t * 4.0)
		var gold: = Color("ffd37a")
		for i in 3:
			_ring.draw_style_box(_box(Color(gold, 0.14 - i * 0.04), 2), hole.grow(3.0 + i * 3.0 + p * 2.0))
		_ring.draw_style_box(_box(Color(gold, 0.7 + 0.3 * p), 2), hole)
		var ax: float = hole.position.x + hole.size.x * 0.5
		var ay: float = hole.position.y - 6.0 - 5.0 * abs(sin(t * 3.0))
		if ay > 18.0:
			UITheme.poly(_ring, PackedVector2Array([Vector2(ax - 10, ay - 15), Vector2(ax + 10, ay - 15), Vector2(ax, ay)]), Color("141a2c"))
			UITheme.poly(_ring, PackedVector2Array([Vector2(ax - 7, ay - 13.5), Vector2(ax + 7, ay - 13.5), Vector2(ax, ay - 3)]), gold)

	static func _box(c: Color, w: int) -> StyleBoxFlat:
		var s: = StyleBoxFlat.new()
		s.draw_center = false
		s.border_color = c
		s.set_border_width_all(w)
		s.set_corner_radius_all(9)
		s.anti_aliasing = true
		return s



class TutCard:
	extends Window
	signal next_pressed
	signal skip_pressed
	signal drag_pressed
	const PIC: = 96.0
	var strip_left: = 300.0
	var _panel: Panel
	var _pic: Control
	var _name: Label
	var _count: Label
	var _title: Label
	var _text: RichTextLabel
	var _dots: Control
	var _next: Button
	var _skip: Button
	var _hint: Label
	var _n: = 0
	var _of: = 1
	var _t: = 0.0
	var _tex: Texture2D
	var _info: = false
	var _last: = false
	var _first: = false
	var _fix_t: = 0.0
	var _laid: = Vector4.ZERO

	func _init() -> void :
		borderless = true
		transparent = true
		transparent_bg = true
		unresizable = true
		unfocusable = true
		always_on_top = true
		wrap_controls = false
		theme = UITheme.theme
		size = Vector2i(int(CARD_W), 190)
		_tex = Tutorial.portrait()
		_panel = Panel.new()
		_panel.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
		_panel.draw.connect(_draw_panel)
		_panel.gui_input.connect( func(ev: InputEvent) -> void :
			if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
				drag_pressed.emit())
		add_child(_panel)
		_pic = Control.new()
		_pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_pic.position = Vector2(16, 18)
		_pic.size = Vector2(PIC, PIC)
		_pic.draw.connect(_draw_pic)
		_panel.add_child(_pic)
		_name = UITheme.label(L.t("tut_name"), 13, Color("ffe1a0"), true)
		_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_name.position = Vector2(10, 18 + PIC + 4)
		_name.size = Vector2(PIC + 12, 18)
		_panel.add_child(_name)
		var role: = UITheme.label(L.t("tut_role"), 10, UITheme.TEXT_DIM)
		role.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		role.position = Vector2(10, 18 + PIC + 20)
		role.size = Vector2(PIC + 12, 14)
		_panel.add_child(role)
		var x0: float = 16 + PIC + 16
		_count = UITheme.label("", 10, UITheme.GOLD, true)
		_count.position = Vector2(x0, 16)
		_panel.add_child(_count)
		_title = UITheme.label("", 18, Color("ffe1a0"), true)
		_title.position = Vector2(x0, 30)
		_title.size = Vector2(CARD_W - x0 - 16, 26)
		_panel.add_child(_title)
		_text = RichTextLabel.new()
		_text.bbcode_enabled = true
		_text.fit_content = true
		_text.scroll_active = false
		_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_text.add_theme_font_override("normal_font", UITheme.font_body)
		_text.add_theme_font_override("bold_font", UITheme.font_bold)
		_text.add_theme_font_size_override("normal_font_size", 14)
		_text.add_theme_font_size_override("bold_font_size", 14)
		_text.add_theme_color_override("default_color", UITheme.TEXT)
		_text.add_theme_constant_override("line_separation", 2)
		_text.position = Vector2(x0, 60)
		_text.size = Vector2(CARD_W - x0 - 16, 20)
		_panel.add_child(_text)
		_dots = Control.new()
		_dots.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_dots.draw.connect(_draw_dots)
		_panel.add_child(_dots)
		_hint = UITheme.label("", 12, Color("ffd37a"), true)
		_panel.add_child(_hint)
		_skip = _btn(false)
		_skip.pressed.connect( func() -> void : skip_pressed.emit())
		_panel.add_child(_skip)
		_next = _btn(true)
		_next.pressed.connect( func() -> void : next_pressed.emit())
		_panel.add_child(_next)

	func _process(d: float) -> void :
		_t += d
		if visible:
			_pic.queue_redraw()



			if _fix_t > 0.0:
				_fix_t -= d
				_layout()
			elif int(_t * 4.0) != int((_t - d) * 4.0):
				_layout()

	func _btn(primary: bool) -> Button:
		var b: = Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		b.add_theme_font_override("font", UITheme.font_bold)
		b.add_theme_font_size_override("font_size", 13)
		var base: = Color("1b243d") if primary else Color(0, 0, 0, 0)
		var edge: = Color("c9a24a") if primary else Color(0, 0, 0, 0)
		b.add_theme_stylebox_override("normal", UITheme.box(base, edge, 1, 4, 16, 5))
		b.add_theme_stylebox_override("hover", UITheme.box(base.lightened(0.1) if primary else Color(1, 1, 1, 0.05), Color("ffd37a") if primary else Color(0, 0, 0, 0), 1, 4, 16, 5))
		b.add_theme_stylebox_override("pressed", UITheme.box(base.darkened(0.2), edge, 1, 4, 16, 5))
		b.add_theme_color_override("font_color", Color("ffe1a0") if primary else UITheme.TEXT_DIM)
		b.add_theme_color_override("font_hover_color", Color("fff0c8") if primary else UITheme.TEXT)
		return b

	func show_step(n: int, of: int, title: String, text: String, info: bool, last: bool, first: bool) -> void :
		_n = n
		_of = of
		_info = info
		_last = last
		_first = first
		_count.text = L.t("tut_count", [n + 1, of]).to_upper()
		_title.text = title
		_text.text = text
		_skip.text = L.t("tut_skip")
		_next.text = L.t("tut_start_btn") if last else (L.t("tut_lets_go") if first else L.t("tut_next"))
		_hint.text = L.t("tut_do_it")
		_skip.visible = not last
		_next.visible = info
		_hint.visible = not info
		_laid = Vector4(-1, -1, -1, -1)
		_fix_t = 1.0
		_layout()


	func _btn_w(b: Button) -> float:
		var f: Font = b.get_theme_font("font")
		var fs: int = b.get_theme_font_size("font_size")
		var w: float = f.get_string_size(b.text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x + 34.0
		return ceilf(maxf(w, b.get_combined_minimum_size().x))


	func _text_h(tw: float) -> float:
		_text.size.x = tw
		var h: float = _text.get_content_height()
		var f: Font = UITheme.font_body
		var plain: String = _text.get_parsed_text()
		var lines: = 0
		for para: String in plain.split("\n"):
			var words: PackedStringArray = para.split(" ")
			var cur: = ""
			var n: = 1
			for wd: String in words:
				var t: String = wd if cur == "" else cur + " " + wd
				if cur != "" and f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x > tw - 2.0:
					n += 1
					cur = wd
				else:
					cur = t
			lines += n
		var est: float = lines * (f.get_height(14) + 2.0)
		return maxf(20.0, maxf(h, est))

	func _layout() -> void :
		var x0: float = 16 + PIC + 16
		var tw: float = CARD_W - x0 - 16
		var th: float = _text_h(tw)
		var nw: float = _btn_w(_next) if _next.visible else 0.0
		var sw: float = _btn_w(_skip) if _skip.visible else 0.0
		var y: float = maxf(60.0 + th + 14.0, 18 + PIC + 40)
		var hgt: float = y + 30 + 16
		var now: = Vector4(th, nw, sw, hgt)
		if now.is_equal_approx(_laid) and size.y == int(hgt):
			return
		_laid = now
		_text.size = Vector2(tw, th)
		var bh: float = 28.0
		_next.size = Vector2(nw, bh)
		_next.position = Vector2(CARD_W - 16 - nw, y)
		var skip_right: float = (_next.position.x - 6.0) if _next.visible else CARD_W - 16.0
		_skip.size = Vector2(sw, bh)
		_skip.position = Vector2(maxf(x0 - 8.0, skip_right - sw), y)
		_hint.position = Vector2(x0, y + 5)
		_dots.position = Vector2(16, y + 11)
		_dots.size = Vector2(PIC - 2, 10)
		size = Vector2i(int(CARD_W), int(hgt))
		_panel.size = Vector2(size)
		_panel.queue_redraw()
		_dots.queue_redraw()


	func layout_problem() -> String:
		var r: = Rect2(Vector2.ZERO, Vector2(size))
		var out: Array = []
		for b: Button in [_next, _skip]:
			if not b.visible:
				continue
			var br: = Rect2(b.position, b.size)
			if not r.encloses(br):
				out.append("%s ausserhalb" % b.text)
			if b.size.x < _btn_w(b) - 1.0:
				out.append("%s zu schmal" % b.text)
		if _next.visible and _skip.visible and Rect2(_skip.position, _skip.size).intersects(Rect2(_next.position, _next.size)):
			out.append("knoepfe ueberlappen")
		if _text.position.y + _text.get_content_height() > _next.position.y + 2.0 and (_next.visible or _skip.visible):
			out.append("text unter den knoepfen")
		if _hint.visible and _skip.visible and _hint.position.x + _hint.get_combined_minimum_size().x > _skip.position.x:
			out.append("hinweis unter skip")
		return ", ".join(out)


	func place_near(tr: Rect2, vr: Rect2, floor_y: float, avoid: Rect2) -> void :
		var sz: = Vector2(size)
		var at: Vector2
		var gap: = 12.0
		if avoid.size.x > 0.0:
			var cy: float = clampf(tr.position.y + tr.size.y * 0.5 - sz.y * 0.5, avoid.position.y, avoid.end.y - sz.y)
			if avoid.position.x - sz.x - gap >= vr.position.x:
				at = Vector2(avoid.position.x - sz.x - gap, cy)
			elif avoid.end.x + gap + sz.x <= vr.end.x:
				at = Vector2(avoid.end.x + gap, cy)
			elif avoid.position.y - sz.y - gap >= vr.position.y:
				at = Vector2(tr.position.x + tr.size.x * 0.5 - sz.x * 0.5, avoid.position.y - sz.y - gap)
			elif floor_y + 10.0 + sz.y <= vr.end.y:
				at = Vector2(vr.position.x + strip_left, floor_y + 10.0)
			else:
				at = Vector2(avoid.position.x + 14.0, avoid.end.y - sz.y - 14.0)
		elif tr.size.x <= 0.0:
			at = Vector2(vr.position.x + vr.size.x * 0.5 - sz.x * 0.5, minf(floor_y, vr.end.y) - sz.y - 16.0)
		elif tr.position.y >= floor_y - 4.0:
			at = Vector2(tr.position.x + tr.size.x * 0.5 - sz.x * 0.5, floor_y - sz.y - 16.0)
		elif tr.position.x - sz.x - 24.0 >= vr.position.x:
			at = Vector2(tr.position.x - sz.x - 24.0, tr.position.y + tr.size.y * 0.5 - sz.y * 0.5)
		elif tr.end.x + 24.0 + sz.x <= vr.end.x:
			at = Vector2(tr.end.x + 24.0, tr.position.y + tr.size.y * 0.5 - sz.y * 0.5)
		else:
			at = Vector2(tr.position.x + tr.size.x * 0.5 - sz.x * 0.5, tr.position.y - sz.y - 50.0)
		at.x = clampf(at.x, vr.position.x + 6.0, maxf(vr.position.x + 6.0, vr.end.x - sz.x - 6.0))
		at.y = clampf(at.y, vr.position.y + 6.0, maxf(vr.position.y + 6.0, vr.end.y - sz.y - 6.0))
		var p: = Vector2i(at.round())
		if (p - position).length() > 1:
			position = p

	func _draw_panel() -> void :
		var r: = Rect2(Vector2.ZERO, _panel.size)
		var top: = Color("101524")
		var low: = Color("07080e")
		UITheme.polyc(_panel, PackedVector2Array([Vector2(3, 0), Vector2(r.size.x - 3, 0), Vector2(r.size.x, 3), Vector2(r.size.x, r.size.y - 3), 
			Vector2(r.size.x - 3, r.size.y), Vector2(3, r.size.y), Vector2(0, r.size.y - 3), Vector2(0, 3)]), 
			PackedColorArray([top, top, top, low, low, low, low, top]))
		UiFx.glow_at(_panel, Vector2(16 + PIC * 0.5, 18 + PIC * 0.5), PIC, Color(UITheme.GOLD, 0.1))
		_panel.draw_style_box(UITheme.box(Color(0, 0, 0, 0), Color("8a6a3a"), 1, 4), r)
		_panel.draw_rect(Rect2(14, 0, r.size.x - 28, 2), Color(UITheme.GOLD, 0.7))
		var g: = Color("e2b866")
		for c: Vector2 in [Vector2(0, 0), Vector2(r.size.x, 0), Vector2(0, r.size.y), Vector2(r.size.x, r.size.y)]:
			var sx: float = 1.0 if c.x == 0.0 else -1.0
			var sy: float = 1.0 if c.y == 0.0 else -1.0
			_panel.draw_line(c + Vector2(sx * 2, sy * 2), c + Vector2(sx * 12, sy * 2), g, 1.5)
			_panel.draw_line(c + Vector2(sx * 2, sy * 2), c + Vector2(sx * 2, sy * 12), g, 1.5)

		var x: float = 16 + PIC + 8
		_panel.draw_line(Vector2(x, 16), Vector2(x, r.size.y - 16), Color(UITheme.GOLD, 0.18), 1.0)

	func _draw_pic() -> void :
		var r: = Rect2(Vector2.ZERO, _pic.size)
		var bob: float = sin(_t * 1.6) * 1.0
		_pic.draw_rect(r, Color("090b13"))
		if _tex != null:
			_pic.draw_texture_rect(_tex, Rect2(r.position + Vector2(0, bob), r.size), false)
		else:

			UiFx.glow_at(_pic, r.get_center(), PIC * 0.5, Color(UITheme.GOLD, 0.25))
			UITheme.draw_fit(_pic, UITheme.font_title, Vector2(0, r.size.y * 0.5 + 14), "M", HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 40, Color("ffd37a"))
		_pic.draw_rect(r, Color(0, 0, 0, 0.9), false, 1.0)
		_pic.draw_rect(r.grow(-1), Color("c9a24a"), false, 1.0)

	func _draw_dots() -> void :
		var gap: float = minf(7.0, (_dots.size.x - 4.0) / maxf(1.0, float(_of - 1)))
		for i in _of:
			var c: = Vector2(3 + i * gap, 4)
			_dots.draw_circle(c, 2.6 if i == _n else 1.8, Color("ffd37a") if i == _n else (Color(UITheme.GOLD, 0.55) if i < _n else Color(1, 1, 1, 0.14)))
