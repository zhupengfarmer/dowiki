class_name MainMenu
extends Control




















signal char_create(slot: int, cls: String, hero_name: String)
signal char_play(slot: int)
signal char_delete(slot: int)
signal quit_requested
signal drag_started
signal retry_requested
signal terms_accepted
signal terms_declined
signal options_requested
signal home_started
signal music_toggled(on: bool)

signal class_shop(cls: String)

const GROUND_Y: = World.GROUND_Y
const BAND_Y: = 201.0
const SLOT_MAX: = 290.0
const FIG_MAX: = 168.0
const WARM: = Color(1.0, 0.72, 0.38)

var view: = "list"
var home_done: = false
var _after_home: = "list"
var _home: Control
var home_btns: Array = []
var home_head: Label
var home_discord: Button
var _home_pcx: = 0.0
var home_sub: Label
var home_retry: Button
var home_state: = "connecting"
var ban: = {}
var _ban_box: Control
const DISCORD_URL: = "https://discord.gg/MAauxCShV"
var chars: Array = Defs.empty_slots()
var last: = -1
var slot: = 0
var cls: = "knight"
var armed: = -1
var _armed_at: = 0
var btns: Array = []
var cls_cards: = {}
var name_edit: LineEdit
var create_btn: Button
var back_btn: Button
var traits: Label
var info: Panel

var _bg: Node2D
var _layers: Array = []
var _bg_zone: = ""
var _amb: Control
var _fx: Control
var _list: Control
var _new: Control
var _head: Control
var _slots: Array = []
var _caption: Label
var _caption_sub: Label
var _c_name: Label
var _c_res: Label
var _c_desc: Label
var _c_core: Label
var _text: VBoxContainer
var _note: Label
var _note_tween: Tween
var _quit: Button
var _move: Hud.MoveHandle
var _torches: Array = []
var _status: Control
var status_text: Label
var status_sub: Label
var retry_btn: Button
var _terms: Control
var terms_box: TermsView
var terms_title: Label
var terms_sub: Label
var accept_btn: Button
var decline_btn: Button
var _embers: Array = []
var _t: = 0.0
var _scroll: = 0.0
var _x0: = 0.0
var _title_w: = 250.0
var _slot_w: = 250.0

const FIGURE_SCALE: = 1.5
var debug_hover: = -2



class Slot:
	extends Control
	signal clicked
	func _enter_tree() -> void :
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	var filled: = false
	var is_last: = false
	var lit: = 0.0
	var want: = 0.0
	var t: = 0.0
	var actor: Actor
	var plate: Panel
	var card: Texture2D
	var accent: = UITheme.GOLD
	var pad: = 8.0
	var _box: StyleBoxFlat

	func _init() -> void :
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			clicked.emit()
			accept_event()

	func step(delta: float) -> void :
		t += delta
		var next: = move_toward(lit, want, delta * 5.0)
		if next != lit or not filled:
			lit = next
			queue_redraw()
		if plate != null:
			if _box == null:
				_box = UITheme.box(Color(0.019, 0.022, 0.032, 0.82), UITheme.BORDER, 1, 3)
				plate.add_theme_stylebox_override("panel", _box)
			_box.border_color = UITheme.BORDER.lerp(UITheme.GOLD, clampf(lit * 1.2, 0.0, 1.0))


	func _draw() -> void :
		var r: = Rect2(pad, 4, size.x - 2 * pad, MainMenu.BAND_Y - 73)
		if filled:
			var m: = 0.62 + 0.38 * lit
			draw_rect(r.grow(1), Color(0, 0, 0, 0.8))
			MainMenu.draw_cover(self, card, r, Color(m, m, m), 0.0)
			var cl: = Color(0, 0, 0, 0)
			var dk: = Color(0.02, 0.015, 0.02, 0.55)
			UITheme.polyc(self, PackedVector2Array([Vector2(r.position.x, r.end.y - 24), Vector2(r.end.x, r.end.y - 24), r.end, Vector2(r.position.x, r.end.y)]), PackedColorArray([cl, cl, dk, dk]))
			if lit > 0.02:
				UiFx.glow_at(self, Vector2(size.x * 0.5, r.end.y), size.x * 0.6, Color(accent, 0.18 * lit))
			var bc: Color = UITheme.BORDER.lerp(UITheme.GOLD, clampf(lit * 1.3, 0.0, 1.0))
			draw_rect(Rect2(r.position + Vector2(0.5, 0.5), r.size - Vector2.ONE), bc, false, 1.0)
			draw_rect(Rect2(r.position.x + 1, r.position.y + 1, r.size.x - 2, 2), Color(accent, 0.5 + 0.5 * lit))
			if is_last:
				for k in 4:
					var cx: float = r.position.x + 1.0 if k % 2 == 0 else r.end.x - 1.0
					var cy: float = r.position.y + 1.0 if k < 2 else r.end.y - 1.0
					var dx: float = 1.0 if k % 2 == 0 else -1.0
					var dy: float = 1.0 if k < 2 else -1.0
					draw_line(Vector2(cx, cy), Vector2(cx + dx * 14.0, cy), UITheme.GOLD, 2.0)
					draw_line(Vector2(cx, cy), Vector2(cx, cy + dy * 14.0), UITheme.GOLD, 2.0)
		else:
			r.size.y = MainMenu.BAND_Y - 9
			var pulse: = 0.5 + 0.5 * sin(t * 2.0)
			draw_rect(r, Color(0.021, 0.023, 0.032, 0.88))
			UiFx.glow_at(self, r.get_center(), r.size.x * 0.55, Color(MainMenu.WARM, 0.05 + 0.08 * lit))
			var col: = Color(UITheme.BORDER_HI, 0.35 + 0.45 * lit + 0.1 * pulse)
			for k in 4:
				var y0: float = r.position.y + 6.0 + k * 3.0
			draw_rect(Rect2(r.position + Vector2(0.5, 0.5), r.size - Vector2.ONE), Color(UITheme.BORDER, 0.5 + 0.4 * lit), false, 1.0)
			var c: = r.get_center() + Vector2(0, 22)
			draw_arc(c, 24.0, 0.0, TAU, 40, Color(col, col.a * 0.7), 1.5, true)
			var arm: = 11.0 + 2.0 * lit
			draw_line(c + Vector2( - arm, 0), c + Vector2(arm, 0), col, 2.5, true)
			draw_line(c + Vector2(0, - arm), c + Vector2(0, arm), col, 2.5, true)



class Figure:
	extends Control
	func _enter_tree() -> void :
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	var on: = false
	var lit: = 0.0
	var hover: = false
	var actor: Actor
	var title: Label
	var locked: = false
	var card: Texture2D
	var accent: = UITheme.GOLD

	func _init() -> void :
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

	func step(delta: float) -> void :
		var want: = 1.0 if on else (0.45 if hover else 0.0)
		var next: = move_toward(lit, want, delta * 5.0)
		if next != lit:
			lit = next
			queue_redraw()
		title.add_theme_color_override("font_color", UITheme.TEXT_DIM.lerp(UITheme.GOLD, lit))

	func _draw() -> void :
		var r: = Rect2(3, 42, size.x - 6, MainMenu.BAND_Y - 44)
		var m: float = (0.42 + 0.58 * lit) * (0.5 if locked else 1.0)
		draw_rect(r.grow(1), Color(0, 0, 0, 0.8))
		MainMenu.draw_cover(self, card, r, Color(m, m, m), 0.0)
		var cl: = Color(0, 0, 0, 0)
		var dk: = Color(0.02, 0.015, 0.02, 0.8)
		UITheme.polyc(self, PackedVector2Array([Vector2(r.position.x, r.end.y - 50), Vector2(r.end.x, r.end.y - 50), r.end, Vector2(r.position.x, r.end.y)]), PackedColorArray([cl, cl, dk, dk]))
		var bc: Color = UITheme.BORDER.lerp(UITheme.GOLD, clampf(lit * 1.2, 0.0, 1.0))
		draw_rect(Rect2(r.position + Vector2(0.5, 0.5), r.size - Vector2.ONE), bc, false, 2.0 if on else 1.0)
		if on:
			draw_rect(Rect2(r.position.x + 2, r.end.y - 3, r.size.x - 4, 3), accent)
			UiFx.glow_at(self, Vector2(size.x * 0.5, r.end.y + 10), size.x * 0.7, Color(accent, 0.25))



class ClassPreview:
	extends Control
	var cls: = ""
	var hero: Actor
	var dummy: Actor
	var _hold: Node2D
	var _t: = 0.0
	var _n: = 0
	var _bg: Texture2D
	var _shift: = 0.0

	func _init() -> void :
		clip_contents = true
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		_hold = Node2D.new()
		add_child(_hold)

	func set_class(c: String) -> void :
		if c == cls:
			return
		cls = c
		_bg = InvStage.splash_for(c)
		for ch in _hold.get_children():
			ch.queue_free()
		hero = Actor.new()
		_hold.add_child(hero)
		hero.setup(str(Defs.CLASSES[c]["sprite"]), false, 1.6)
		var rng: = DRng.new(5)
		var w: = Items.generate(rng, 10, 2, c, Defs.item_slot("weapon"), c, 0, 0, 0, 10)
		hero.set_weapon(w)
		hero.freeze()
		_shift = 0.0
		var ft: Texture2D = hero.sprite.sprite_frames.get_frame_texture("idle", 0)
		var img: Image = ft.get_image() if ft != null else null
		if img != null:
			var ur: = img.get_used_rect()
			var k: float = float(img.get_width()) / maxf(1.0, ft.get_width())
			var ccx: float = (ur.position.x + ur.size.x * 0.5) / k
			_shift = (ccx + hero.sprite.offset.x) * hero.sprite.scale.x
		hero.position = Vector2(roundf(size.x * 0.5 - _shift), size.y - 22)
		_t = 0.4
		_n = 0
		queue_redraw()

	func _process(delta: float) -> void :
		if hero == null or not is_visible_in_tree():
			return
		hero.position = Vector2(roundf(size.x * 0.5 - _shift), size.y - 22)

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r, Color(0.019, 0.022, 0.032))
		if _bg != null:
			MainMenu.draw_cover(self, _bg, r, Color(0.2, 0.19, 0.2), 0.35)
		var dk: = Color(0.02, 0.015, 0.02, 0.0)
		var dk2: = Color(0.02, 0.015, 0.02, 0.85)
		UITheme.polyc(self, PackedVector2Array([Vector2(0, size.y - 70), Vector2(size.x, size.y - 70), size, Vector2(0, size.y)]), PackedColorArray([dk, dk, dk2, dk2]))
		draw_rect(Rect2(0, size.y - 21, size.x, 1), Color(UITheme.BORDER_HI, 0.35))
		var col: Color = UiFx.CLASS_COL.get(cls, UITheme.GOLD)
		UiFx.glow_at(self, Vector2(size.x * 0.5, size.y - 60), size.x * 0.6, Color(col, 0.2))
		draw_set_transform(Vector2(size.x * 0.5, size.y - 21), 0.0, Vector2(1.0, 0.22))
		draw_circle(Vector2.ZERO, 34.0, Color(0, 0, 0, 0.55), true, -1.0, true)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(UITheme.BORDER_HI, 0.8), false, 1.0)
		draw_rect(Rect2(1, 1, size.x - 2, 2), col)



class Ratings:
	extends Control
	var cls: = ""

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func set_class(c: String) -> void :
		if c != cls:
			cls = c
			queue_redraw()

	func _draw() -> void :
		if cls == "":
			return
		var col: Color = UiFx.CLASS_COL.get(cls, UITheme.GOLD)
		var tag: String = L.t("sel_tag_" + cls)
		var f: Font = UITheme.font_title
		var fs: = 19
		while fs > 13 and f.get_string_size(tag, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > size.x:
			fs -= 1
		UITheme.draw_fit_outline(self, f, Vector2(0, 20), tag, HORIZONTAL_ALIGNMENT_LEFT, size.x, fs, 4, Color(0, 0, 0, 0.6))
		UITheme.draw_fit(self, f, Vector2(0, 20), tag, HORIZONTAL_ALIGNMENT_LEFT, size.x, fs, col.lightened(0.3))
		var cl: = Color(col, 0.0)
		var gc: = Color(col, 0.6)
		UITheme.polyc(self, PackedVector2Array([Vector2(0, 28), Vector2(size.x * 0.7, 28), Vector2(size.x * 0.7, 29), Vector2(0, 29)]), PackedColorArray([gc, cl, cl, gc]))
		var lines: PackedStringArray = L.t("sel_how_" + cls).split("|")
		var y: = 40.0
		for i in lines.size():
			var last: bool = i == lines.size() - 1
			var c: = Vector2(5, y + 7)
			UITheme.poly(self, PackedVector2Array([c + Vector2(0, -4), c + Vector2(4, 0), c + Vector2(0, 4), c + Vector2(-4, 0)]), UITheme.GOLD if not last else col)
			var tcol: Color = Color(UITheme.TEXT, 0.92) if not last else UITheme.GOLD
			var tf: Font = UITheme.font_body if not last else UITheme.font_bold
			draw_multiline_string(tf, Vector2(16, y + 11), lines[i], HORIZONTAL_ALIGNMENT_LEFT, size.x - 18, 13, 2, tcol)
			var lh: float = tf.get_multiline_string_size(lines[i], HORIZONTAL_ALIGNMENT_LEFT, size.x - 18, 13).y
			y += minf(lh, 34.0) + 8.0


func _ready() -> void :
	mouse_filter = Control.MOUSE_FILTER_PASS
	_bg = Node2D.new()
	add_child(_bg)

	var drag: = Control.new()
	drag.set_anchors_preset(Control.PRESET_FULL_RECT)
	drag.mouse_filter = Control.MOUSE_FILTER_STOP
	drag.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			drag_started.emit())
	add_child(drag)

	_kn = Control.new()
	_kn.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_kn.draw.connect(_draw_knight)
	add_child(_kn)
	_kn_fx = Control.new()
	_kn_fx.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_kn_fx.material = Art.additive()
	_kn_fx.draw.connect(_draw_knight_fx)
	add_child(_kn_fx)
	_amb = Control.new()
	_amb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_amb.draw.connect(_draw_ambient)
	add_child(_amb)
	_air = UiFx.Motes.new("ember", Color(1.0, 0.62, 0.3), 26, 0.85)
	_air.big = 1.6
	add_child(_air)
	_fx = Control.new()
	_fx.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fx.material = Art.additive()
	_fx.draw.connect(_draw_fire)
	add_child(_fx)
	_list = Control.new()
	_list.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_list)
	_new = Control.new()
	_new.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_new)
	_build_head()
	_build_new()
	_build_status()
	_build_terms()
	_build_home()
	_build_mute()
	relayout()





func _build_head() -> void :
	_head = Control.new()
	_head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_head.draw.connect( func() -> void :

		var w: = _head.size.x
		var y: float = float(_head.get_meta("line_y", 96.0))
		var c: = Vector2(w * 0.5, y)
		for side: float in [-1.0, 1.0]:
			UITheme.polyc(_head, PackedVector2Array([c + Vector2(side * 10, -0.5), c + Vector2(side * (w * 0.5 - 22), -0.5), c + Vector2(side * (w * 0.5 - 22), 0.5), c + Vector2(side * 10, 0.5)]), 
				PackedColorArray([Color(UITheme.GOLD, 0.9), Color(UITheme.GOLD, 0.0), Color(UITheme.GOLD, 0.0), Color(UITheme.GOLD, 0.9)]))
		UITheme.poly(_head, PackedVector2Array([c + Vector2(0, -5), c + Vector2(5, 0), c + Vector2(0, 5), c + Vector2(-5, 0)]), UITheme.GOLD))
	add_child(_head)
	var words: PackedStringArray = L.t("title").to_upper().split(" ", false, 1)
	var big: = UITheme.outline(UITheme.label(words[0], 33, UITheme.GOLD, true), 8)
	big.name = "Big"
	big.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	big.position = Vector2(0, 24)
	_head.add_child(big)
	var small: = UITheme.outline(UITheme.label("  ".join((words[1] if words.size() > 1 else "").split("")), 14, UITheme.BORDER_HI, true), 5)
	small.name = "Small"
	small.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	small.position = Vector2(0, 66)
	_head.add_child(small)
	var sub: = UITheme.outline(UITheme.label(L.t("sel_pick"), 14, UITheme.TEXT), 4)
	sub.name = "Sub"
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.position = Vector2(0, 108)
	_head.add_child(sub)
	var ver: = UITheme.outline(UITheme.label("v" + Defs.BUILD, 11, UITheme.TEXT_DIM), 3)
	ver.name = "Ver"
	ver.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ver.position = Vector2(0, 130)
	_head.add_child(ver)
	_move = Hud.MoveHandle.new()
	_move.visible = false
	_head.add_child(_move)
	_quit = Button.new()
	_quit.text = L.t("opt_quit")
	_quit.focus_mode = Control.FOCUS_NONE
	_quit.add_theme_font_size_override("font_size", 13)
	_quit.pressed.connect( func() -> void : quit_requested.emit())
	_head.add_child(_quit)




var _mute: Button
var music_on: = true


func _build_mute() -> void :
	_mute = Button.new()
	_mute.flat = true
	_mute.focus_mode = Control.FOCUS_NONE
	_mute.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_mute.size = Vector2(30, 26)
	var none: = StyleBoxEmpty.new()
	for st: String in ["normal", "hover", "pressed", "focus"]:
		_mute.add_theme_stylebox_override(st, none)
	_mute.draw.connect(_draw_mute)
	_mute.mouse_entered.connect(_mute.queue_redraw)
	_mute.mouse_exited.connect(_mute.queue_redraw)
	_mute.pressed.connect( func() -> void :
		music_on = not music_on
		Sfx.play("click")
		_mute.tooltip_text = ""
		_mute.queue_redraw()
		music_toggled.emit(music_on))
	_mute.tooltip_text = ""
	add_child(_mute)


func set_music(on: bool) -> void :
	music_on = on
	if _mute != null:
		_mute.tooltip_text = ""
		_mute.queue_redraw()


func _draw_mute() -> void :
	var hov: bool = _mute.is_hovered()
	var col: Color = UITheme.GOLD.lightened(0.25) if hov else (UITheme.GOLD if music_on else UITheme.TEXT_DIM)
	var c: = Vector2(10, 13)
	UiFx.glow_at(_mute, Vector2(15, 13), 16.0, Color(0, 0, 0, 0.5))
	var body: = PackedVector2Array([c + Vector2(-6, -3), c + Vector2(-2, -3), c + Vector2(4, -8), c + Vector2(4, 8), c + Vector2(-2, 3), c + Vector2(-6, 3)])
	UITheme.poly(_mute, body, Color(0, 0, 0, 0.55))
	_mute.draw_polyline(body + PackedVector2Array([body[0]]), col, 1.6, true)
	if music_on:
		_mute.draw_arc(c + Vector2(5, 0), 5.0, -0.9, 0.9, 10, col, 1.6, true)
		_mute.draw_arc(c + Vector2(5, 0), 9.0, -0.85, 0.85, 14, Color(col, 0.75), 1.6, true)
	else:
		_mute.draw_line(c + Vector2(9, -4), c + Vector2(17, 4), Color(0.9, 0.4, 0.35), 2.0, true)
		_mute.draw_line(c + Vector2(9, 4), c + Vector2(17, -4), Color(0.9, 0.4, 0.35), 2.0, true)


func _build_home() -> void :
	_home = Control.new()
	_home.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_home.visible = false
	_home.draw.connect(_draw_home)
	add_child(_home)
	for key: String in ["home_start", "home_options", "home_quit"]:
		var b: = Button.new()
		b.text = L.t(key).to_upper()
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_override("font", UITheme.font_title)
		b.add_theme_font_size_override("font_size", 17 if key == "home_start" else 14)
		if key == "home_start":
			_red(b, 6)
		else:
			_flat(b)
		b.mouse_entered.connect( func() -> void : _home.queue_redraw())
		b.mouse_exited.connect( func() -> void : _home.queue_redraw())
		_home.add_child(b)
		home_btns.append(b)
	home_btns[0].pressed.connect(start_home)
	home_btns[1].pressed.connect( func() -> void :
		Sfx.play("click")
		options_requested.emit())
	home_btns[2].pressed.connect( func() -> void : quit_requested.emit())
	home_head = UITheme.outline(UITheme.label("", 18, UITheme.TEXT_DIM, true), 5)
	_home.add_child(home_head)
	home_sub = UITheme.outline(UITheme.label("", 13, UITheme.TEXT), 4)
	home_sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_home.add_child(home_sub)
	home_retry = Button.new()
	home_retry.text = L.t("net_retry")
	home_retry.focus_mode = Control.FOCUS_NONE
	home_retry.visible = false
	home_retry.pressed.connect( func() -> void :
		Sfx.play("click")
		retry_requested.emit())
	_home.add_child(home_retry)

	home_discord = Button.new()
	home_discord.flat = true
	home_discord.focus_mode = Control.FOCUS_NONE
	home_discord.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	home_discord.tooltip_text = ""
	home_discord.mouse_entered.connect(home_discord.queue_redraw)
	home_discord.mouse_exited.connect(home_discord.queue_redraw)
	home_discord.pressed.connect( func() -> void :
		Sfx.play("click")
		OS.shell_open(DISCORD_URL))
	home_discord.draw.connect( func() -> void :
		var hot: bool = home_discord.is_hovered()
		var bl: = Color("5865f2")
		var r: = Rect2(Vector2.ZERO, home_discord.size)
		home_discord.draw_style_box(UITheme.box(bl.darkened(0.35 if hot else 0.5), bl.lightened(0.3) if hot else bl.darkened(0.05), 1, 5), r)
		var c: = Vector2(15, home_discord.size.y * 0.5 - 1)
		home_discord.draw_style_box(UITheme.box(Color.WHITE if hot else Color(0.92, 0.93, 1.0), Color(0, 0, 0, 0), 0, 4), Rect2(c - Vector2(8, 6), Vector2(16, 11)))
		UITheme.poly(home_discord, PackedVector2Array([c + Vector2(-5, 4), c + Vector2(-1, 4), c + Vector2(-6, 8)]), Color.WHITE if hot else Color(0.92, 0.93, 1.0))
		for k in 3:
			home_discord.draw_circle(c + Vector2(-4 + k * 4, -0.5), 1.2, bl.darkened(0.2), true, -1.0, true)
		UITheme.draw_fit(home_discord, UITheme.font_bold, Vector2(29, home_discord.size.y * 0.5 + 5), "Discord", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color.WHITE if hot else Color(0.88, 0.9, 1.0)))
	_home.add_child(home_discord)



func _draw_home() -> void :
	if home_btns.is_empty():
		return
	var l: Button = home_btns[1]
	var r0: Button = home_btns[2]
	var r: = Rect2(Vector2(l.position.x - 20, home_btns[0].position.y - 14), Vector2(r0.position.x + r0.size.x - l.position.x + 40, l.position.y + l.size.y - home_btns[0].position.y + 28.0))
	var cl: = Color(0.019, 0.025, 0.042, 0.0)
	var dk: = Color(0.019, 0.025, 0.042, 0.6)
	_home.draw_rect(r, dk)
	var gc: = Color(UITheme.GOLD, 0.5)
	for yy: float in [r.position.y, r.end.y]:
		UITheme.polyc(_home, PackedVector2Array([Vector2(r.position.x, yy), Vector2(r.get_center().x, yy), Vector2(r.get_center().x, yy + 1), Vector2(r.position.x, yy + 1)]), PackedColorArray([Color(gc, 0.0), gc, gc, Color(gc, 0.0)]))
		UITheme.polyc(_home, PackedVector2Array([Vector2(r.get_center().x, yy), Vector2(r.end.x, yy), Vector2(r.end.x, yy + 1), Vector2(r.get_center().x, yy + 1)]), PackedColorArray([gc, Color(gc, 0.0), Color(gc, 0.0), gc]))
	for yy2: float in [r.position.y, r.end.y]:
		var c: = Vector2(r.get_center().x, yy2 + 0.5)
		UITheme.poly(_home, PackedVector2Array([c + Vector2(0, -4), c + Vector2(4, 0), c + Vector2(0, 4), c + Vector2(-4, 0)]), UITheme.GOLD)
	if home_head != null and home_head.text != "":
		var tw: float = UITheme.font_title.get_string_size(home_head.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x
		var dc: = Vector2(home_head.position.x + (home_head.size.x - tw) * 0.5 - 12.0, home_head.position.y + 12.0)
		var col: Color = UITheme.GREEN if home_state == "online" else (UITheme.BAD if home_state == "error" else (UITheme.GOLD if home_state == "update" else Color(UITheme.GOLD, 0.55 + 0.45 * absf(sin(_t * 3.0)))))
		_home.draw_circle(dc, 4.5, Color(col, 0.25))
		_home.draw_circle(dc, 3.0, col)
	var vt: = "v" + Defs.BUILD
	var vw: float = UITheme.font_body.get_string_size(vt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
	UITheme.draw_fit(_home, UITheme.font_body, Vector2(_home.size.x - vw - 14, _home.size.y - 10), vt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(UITheme.TEXT_DIM, 0.8))
	for b2: Button in home_btns:
		if b2.is_hovered():
			var y: float = b2.position.y + b2.size.y + 4.0
			_home.draw_rect(Rect2(b2.position.x + 10, y, b2.size.x - 20, 2), UITheme.GOLD)




func _place_home_head() -> void :
	if home_head == null or home_discord == null:
		return
	var with_dc: bool = home_state in ["online", "connecting"]
	home_discord.visible = with_dc
	if with_dc:
		home_head.position = Vector2(_home_pcx - 46, 232)
		home_head.size = Vector2(196, 24)
	else:
		home_head.position = Vector2(_home_pcx - 160, 232)
		home_head.size = Vector2(320, 24)


func _home_note() -> void :
	if home_head == null:
		return
	if _after_home == "status":
		var err: bool = retry_btn.visible or status_text.text in [L.t("net_failed"), L.t("net_offline"), L.t("net_update")]
		home_state = ("update" if status_text.text == L.t("net_update") else "error") if err else "connecting"
		home_head.text = status_text.text
		home_sub.text = status_sub.text if err else ""
		home_retry.visible = retry_btn.visible
	else:
		home_state = "online"
		home_head.text = L.t("home_online")
		home_sub.text = ""
		home_retry.visible = false
	if not ban.is_empty():
		home_state = "error"
		home_head.text = L.t("net_banned_head")
		home_sub.text = L.t("ban_short_perm") if bool(ban.get("permanent", false)) else L.t("ban_short_time")
		home_retry.visible = false
	home_head.add_theme_color_override("font_color", UITheme.BAD.lightened(0.15) if home_state == "error" else (UITheme.GREEN if home_state == "online" else UITheme.GOLD.lightened(0.15 if home_state == "update" else 0.0)))
	_place_home_head()
	_home.queue_redraw()



func start_home() -> void :
	if not ban.is_empty():
		Sfx.play("error")
		_open_ban()
		return
	if home_done:
		return
	Sfx.play("click")
	home_done = true
	home_started.emit()
	_show(_after_home)




func set_ban(info: Dictionary) -> void :
	ban = info
	if ban.is_empty() and _ban_box != null:
		_ban_box.visible = false
	_home_note()



func _open_ban() -> void :
	if _ban_box != null:
		_ban_box.queue_free()
	var perm: bool = bool(ban.get("permanent", false))
	_ban_box = Control.new()
	_ban_box.set_anchors_preset(Control.PRESET_FULL_RECT)
	_ban_box.mouse_filter = Control.MOUSE_FILTER_STOP
	_ban_box.z_index = 50
	add_child(_ban_box)
	var shade: = ColorRect.new()
	shade.color = Color(0, 0, 0, 0.62)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ban_box.add_child(shade)
	var w: = 520.0
	var card: = Panel.new()
	card.add_theme_stylebox_override("panel", UITheme.box(Color("090c15"), Color("8a3a2e"), 1, 4))
	card.size = Vector2(w, 10)
	_ban_box.add_child(card)
	var stripe: = ColorRect.new()
	stripe.color = Color("c0392b")
	stripe.position = Vector2(14, 0)
	stripe.size = Vector2(w - 28, 2)
	card.add_child(stripe)
	var icon: = Control.new()
	icon.position = Vector2(22, 22)
	icon.size = Vector2(44, 52)
	icon.draw.connect( func() -> void : _draw_ban_icon(icon))
	card.add_child(icon)
	var x0: = 86.0
	var head: = UITheme.outline(UITheme.label(L.t("ban_title_perm") if perm else L.t("ban_title_time"), 20, Color("ff8f7f"), true), 4)
	head.position = Vector2(x0, 18)
	card.add_child(head)
	var body: = RichTextLabel.new()
	body.bbcode_enabled = true
	body.fit_content = true
	body.scroll_active = false
	body.mouse_filter = Control.MOUSE_FILTER_IGNORE
	body.add_theme_font_override("normal_font", UITheme.font_body)
	body.add_theme_font_override("bold_font", UITheme.font_bold)
	body.add_theme_font_size_override("normal_font_size", 14)
	body.add_theme_font_size_override("bold_font_size", 14)
	body.add_theme_color_override("default_color", UITheme.TEXT)
	body.position = Vector2(x0, 50)
	body.size = Vector2(w - x0 - 22, 20)
	var main_txt: String = L.t("ban_body_perm") if perm else str(ban.get("text", ""))

	body.text = main_txt + "\n\n" + L.t("ban_appeal").replace("#open-a-ticket", "#open⁠-⁠a⁠-⁠ticket")
	card.add_child(body)
	body.reset_size()
	body.size.x = w - x0 - 22
	var y: float = 50.0 + maxf(40.0, body.get_content_height()) + 16.0
	var link: = UITheme.label(DISCORD_URL.trim_prefix("https://"), 12, Color("8ea1ff"))
	link.position = Vector2(x0, y + 7)
	card.add_child(link)
	var close: = Button.new()
	close.text = L.t("ban_close")
	close.focus_mode = Control.FOCUS_NONE
	close.add_theme_font_override("font", UITheme.font_title)
	close.add_theme_font_size_override("font_size", 13)
	_flat(close)
	close.pressed.connect( func() -> void :
		Sfx.play("click")
		_ban_box.visible = false)
	card.add_child(close)
	var dc: = Button.new()
	dc.text = L.t("ban_discord")
	dc.focus_mode = Control.FOCUS_NONE
	dc.add_theme_font_override("font", UITheme.font_title)
	dc.add_theme_font_size_override("font_size", 13)
	dc.add_theme_stylebox_override("normal", UITheme.button_box(Color("3b44a8"), Color("6b75e8"), false, 6, 1))
	dc.add_theme_stylebox_override("hover", UITheme.button_box(Color("4752c4"), Color("8a93ff"), false, 6, 1))
	dc.add_theme_stylebox_override("pressed", UITheme.button_box(Color("2f3790"), Color("6b75e8"), true, 6, 1))
	dc.add_theme_color_override("font_color", Color("f2f3ff"))
	dc.add_theme_color_override("font_hover_color", Color.WHITE)
	dc.pressed.connect( func() -> void :
		Sfx.play("click")
		OS.shell_open(DISCORD_URL))
	card.add_child(dc)
	dc.size = Vector2(maxf(150.0, dc.get_combined_minimum_size().x + 10), 32)
	close.size = Vector2(maxf(96.0, close.get_combined_minimum_size().x + 10), 32)
	dc.position = Vector2(w - 22 - close.size.x - 8 - dc.size.x, y)
	close.position = Vector2(w - 22 - close.size.x, y)
	card.size = Vector2(w, y + 32 + 20)
	card.position = ((size - card.size) * 0.5).floor()
	_ban_box.visible = true



func _draw_ban_icon(c: Control) -> void :
	var red: = Color("e0564a")
	var dark: = Color("2a0f0c")
	var body: = Rect2(4, 22, 36, 28)
	c.draw_arc(Vector2(22, 22), 12.0, PI, TAU, 24, red, 4.0, true)
	c.draw_line(Vector2(10, 22), Vector2(10, 24), red, 4.0)
	c.draw_line(Vector2(34, 22), Vector2(34, 24), red, 4.0)
	c.draw_style_box(UITheme.box(red, red.darkened(0.4), 1, 4), body)
	c.draw_circle(Vector2(22, 33), 4.0, dark)
	c.draw_rect(Rect2(20.5, 34, 3, 8), dark)


func _build_status() -> void :
	_status = Control.new()
	_status.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_status.visible = false
	add_child(_status)
	status_text = UITheme.outline(UITheme.label("", 22, UITheme.GOLD, true), 6)
	status_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_status.add_child(status_text)
	status_sub = UITheme.outline(UITheme.label("", 14, UITheme.TEXT), 4)
	status_sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status_sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_status.add_child(status_sub)
	retry_btn = Button.new()
	retry_btn.text = L.t("net_retry")
	retry_btn.focus_mode = Control.FOCUS_NONE
	retry_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		retry_requested.emit())
	_status.add_child(retry_btn)



func _build_terms() -> void :
	_terms = Control.new()
	_terms.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_terms.visible = false
	add_child(_terms)
	terms_title = UITheme.outline(UITheme.label(L.t("terms_head"), 17, UITheme.GOLD, true), 5)
	_terms.add_child(terms_title)
	terms_sub = UITheme.outline(UITheme.label(L.t("terms_sub", [TermsView.version(), TermsView.updated()]), 13, UITheme.TEXT), 4)
	_terms.add_child(terms_sub)
	terms_box = TermsView.new()
	_terms.add_child(terms_box)
	decline_btn = Button.new()
	decline_btn.text = L.t("terms_decline")
	decline_btn.focus_mode = Control.FOCUS_NONE
	decline_btn.tooltip_text = ""
	_flat(decline_btn)
	decline_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		terms_declined.emit())
	_terms.add_child(decline_btn)
	accept_btn = Button.new()
	accept_btn.text = L.t("terms_accept")
	accept_btn.focus_mode = Control.FOCUS_NONE
	accept_btn.add_theme_font_override("font", UITheme.font_title)
	accept_btn.add_theme_font_size_override("font_size", 14)
	_red(accept_btn)
	accept_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		terms_accepted.emit())
	_terms.add_child(accept_btn)



func show_terms() -> void :
	terms_box.text.text = TermsView.bbcode()
	terms_sub.text = L.t("terms_sub", [TermsView.version(), TermsView.updated()])
	terms_box.text.scroll_to_line(0)
	accept_btn.disabled = false
	_show("terms")



func show_status(text: String, sub: String = "", retry: bool = false, retry_text: String = "") -> void :
	status_text.text = text
	status_sub.text = sub
	retry_btn.visible = retry
	retry_btn.text = retry_text if retry_text != "" else L.t("net_retry")
	_show("status")



func _build_new() -> void :
	back_btn = Button.new()
	back_btn.text = "‹  " + L.t("sel_back")
	back_btn.size = Vector2(78, 26)
	back_btn.focus_mode = Control.FOCUS_NONE
	back_btn.add_theme_font_size_override("font_size", 13)
	back_btn.pressed.connect(show_list)
	_new.add_child(back_btn)
	_caption = UITheme.outline(UITheme.label(L.t("sel_new_title").to_upper(), 19, UITheme.GOLD, true), 6)
	_new.add_child(_caption)
	_caption_sub = UITheme.outline(UITheme.label("", 12, UITheme.TEXT_DIM), 4)
	_new.add_child(_caption_sub)
	for c: String in Defs.CLASS_KEYS:
		var f: = Figure.new()
		var key: = c
		f.gui_input.connect( func(ev: InputEvent) -> void :
			if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
				cls = key
				Sfx.play("click")
				_refresh_new())
		f.mouse_entered.connect( func() -> void : f.hover = true)
		f.mouse_exited.connect( func() -> void : f.hover = false)
		var holder: = Node2D.new()
		holder.name = "Holder"
		f.add_child(holder)
		f.card = hero_card(c)
		f.accent = UiFx.CLASS_COL.get(c, UITheme.GOLD)
		f.title = UITheme.outline(UITheme.label(L.t("cls_" + c), 16, UITheme.TEXT_DIM, true), 5)
		f.title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		f.add_child(f.title)

		var lock_fx: = Control.new()
		lock_fx.name = "Lock"
		lock_fx.mouse_filter = Control.MOUSE_FILTER_IGNORE
		lock_fx.set_anchors_preset(Control.PRESET_FULL_RECT)
		lock_fx.draw.connect( func() -> void :
			if f.locked:
				var c2: = Vector2(lock_fx.size.x * 0.5, 66.0)
				var col: = Color(UITheme.GOLD, 0.95)
				lock_fx.draw_circle(c2 + Vector2(0, 2), 19.0, Color(0, 0, 0, 0.6), true, -1.0, true)
				lock_fx.draw_arc(c2 + Vector2(0, -4), 6.5, PI, TAU, 14, col, 3.0, true)
				lock_fx.draw_rect(Rect2(c2.x - 9.0, c2.y - 4.0, 18, 14), col)
				lock_fx.draw_rect(Rect2(c2.x - 1.5, c2.y, 3, 6), Color(0, 0, 0, 0.75)))
		f.add_child(lock_fx)
		var lock_lbl: = UITheme.outline(UITheme.label(L.t("sel_cls_full"), 11, UITheme.GOLD, true), 4)
		lock_lbl.name = "LockText"
		lock_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lock_lbl.visible = false
		f.add_child(lock_lbl)
		_new.add_child(f)
		cls_cards[c] = f
	info = Panel.new()
	info.mouse_filter = Control.MOUSE_FILTER_IGNORE
	info.add_theme_stylebox_override("panel", UITheme.box(Color(UITheme.BG_PANEL, 0.9), UITheme.BORDER, 1, 4))
	info.draw.connect( func() -> void : UITheme.draw_frame(info, info.size, 0.0, 0.9))
	_new.add_child(info)
	_c_name = UITheme.label("", 21, UITheme.GOLD, true)
	info.add_child(_c_name)
	_c_res = UITheme.label("", 13, UITheme.TEXT)
	_c_res.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	info.add_child(_c_res)
	_text = VBoxContainer.new()
	_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_text.add_theme_constant_override("separation", 5)
	info.add_child(_text)
	_c_desc = UITheme.label("", 13, UITheme.TEXT)
	_c_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_text.add_child(_c_desc)
	_c_core = UITheme.label("", 12, UITheme.TEXT_DIM)
	_c_core.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_text.add_child(_c_core)
	traits = UITheme.label("", 12, UITheme.GOLD)
	traits.name = "Traits"
	traits.clip_text = true
	_text.add_child(traits)
	_note = UITheme.label("", 12, UITheme.BAD)
	_note.modulate.a = 0.0
	info.add_child(_note)
	_preview = ClassPreview.new()
	info.add_child(_preview)
	_rate = Ratings.new()
	info.add_child(_rate)
	name_edit = LineEdit.new()
	name_edit.max_length = Defs.NAME_MAX
	name_edit.placeholder_text = L.t("sel_name_hint")
	name_edit.tooltip_text = ""
	name_edit.text_changed.connect( func(t: String) -> void :


		var c: String = NameFilter.clean(t, Defs.NAME_MAX)
		if t.strip_edges() != c and not (t.ends_with(" ") and t.strip_edges() == c):
			var cp: int = name_edit.caret_column
			name_edit.text = c
			name_edit.caret_column = mini(cp, c.length())
		_refresh_new())
	name_edit.text_submitted.connect( func(_text: String) -> void : _create())

	name_edit.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventKey and ev.pressed and ev.keycode == KEY_ESCAPE:
			name_edit.accept_event()
			back())
	info.add_child(name_edit)
	create_btn = Button.new()
	create_btn.focus_mode = Control.FOCUS_NONE
	create_btn.add_theme_font_override("font", UITheme.font_title)
	create_btn.add_theme_font_size_override("font_size", 15)
	_red(create_btn)
	create_btn.pressed.connect(_create)
	info.add_child(create_btn)
	_vet = VetToggle.new()
	_vet.visible = false
	_vet.toggled_on.connect( func(o: bool) -> void :
		vet_pick = o
		_refresh_new())
	info.add_child(_vet)


	_new.move_child(back_btn, _new.get_child_count() - 1)


func _red(b: Button, pad_y: int = 4) -> void :
	b.add_theme_stylebox_override("normal", UITheme.button_box(Color("5a1512"), Color("a8402f"), false, 8, pad_y))
	b.add_theme_stylebox_override("hover", UITheme.button_box(Color("7a1d18"), UITheme.BORDER_HI, false, 8, pad_y))
	b.add_theme_stylebox_override("pressed", UITheme.button_box(Color("3d0e0c"), UITheme.BORDER_HI, true, 8, pad_y))
	b.add_theme_stylebox_override("disabled", UITheme.button_box(Color("241816"), UITheme.BORDER, true, 8, pad_y))



func _flat(b: Button) -> void :
	b.add_theme_stylebox_override("normal", UITheme.button_box(Color(UITheme.BG_RAISED, 0.92), UITheme.BORDER, false, 6, 1))
	b.add_theme_stylebox_override("hover", UITheme.button_box(Color("1a2136"), UITheme.BORDER_HI, false, 6, 1))
	b.add_theme_stylebox_override("pressed", UITheme.button_box(UITheme.BG_SLOT, UITheme.BORDER_HI, true, 6, 1))



func _build_backdrop() -> void :

	var sig: = "pano/%d/%d" % [int(size.x), int(size.y)]
	if sig == _bg_zone:
		return
	_bg_zone = sig
	for c in _bg.get_children():
		_bg.remove_child(c)
		c.queue_free()
	_layers = []
	var fill: = ColorRect.new()
	fill.color = Color(0.03, 0.025, 0.03)
	fill.size = size
	fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_bg.add_child(fill)
	if _pano_tex == null:
		_pano_tex = _load_mip("res://assets/ui/title_pano.png")
	_pano = Sprite2D.new()
	_pano.texture = _pano_tex
	_pano.centered = true
	_pano.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	var k: float = maxf(size.x / _pano_tex.get_width(), size.y / _pano_tex.get_height()) * 1.06
	_pano_k = k
	_pano.scale = Vector2(k, k)
	_pano.position = size * 0.5
	_bg.add_child(_pano)


var _pano: Sprite2D
var _preview: ClassPreview
var _rate: Ratings
var _pano_tex: Texture2D
var _pano_k: = 1.0
var _pano_dim: = 1.0
var _air: UiFx.Motes


static func _load_mip(path: String) -> Texture2D:
	var t: Texture2D = load(path)
	var img: Image = t.get_image() if t != null else null
	if img == null:
		return t
	img.generate_mipmaps()
	return ImageTexture.create_from_image(img)


static var _busts: = {}


static func hero_bust(c: String, skin: String = "") -> Texture2D:
	if skin != "" and skin != "default":
		var sp: = "res://assets/skins/%s/%s/bust.png" % [skin, c]
		if ResourceLoader.exists(sp):
			if not _busts.has(c + "/" + skin):
				_busts[c + "/" + skin] = _load_mip(sp)
			return _busts[c + "/" + skin]
	if not _busts.has(c):
		var p: = "res://assets/ui/hero_bust/%s.png" % c
		_busts[c] = _load_mip(p) if ResourceLoader.exists(p) else null
	return _busts[c]


static var _cards: = {}
static func hero_card(c: String) -> Texture2D:
	if not _cards.has(c):
		var p: = "res://assets/ui/hero_card/%s.png" % c
		_cards[c] = _load_mip(p) if ResourceLoader.exists(p) else null
	return _cards[c]



static func draw_cover(ci: CanvasItem, tex: Texture2D, r: Rect2, mod: Color, top: float = 0.0) -> void :
	if tex == null:
		return
	var ts: = tex.get_size()
	var k: float = maxf(r.size.x / ts.x, r.size.y / ts.y)
	var src_sz: = r.size / k
	ci.draw_texture_rect_region(tex, r, Rect2(Vector2((ts.x - src_sz.x) * 0.5, (ts.y - src_sz.y) * top), src_sz), mod)


const KN_W: = 1624.0
const KN_H: = 294.0
const KN_A: = Vector2(470, 204)
const KN_B: = Vector2(900, 252)
const KN_PANEL: = 330.0
var _kn: Control
var _kn_fx: Control
var _kn_tex: Texture2D
var _kn_k: = 1.0
var _kn_o: = Vector2.ZERO
var _kn_flash: = 0.0
var _kn_next: = 4.0


func _kn_at(p: Vector2) -> Vector2:
	return _kn_o + p * _kn_k


func _kn_angle() -> float:
	return (KN_B - KN_A).angle()


func _draw_knight() -> void :
	if _kn_tex == null:
		return
	var r: = Rect2(_kn_o, Vector2(KN_W, KN_H) * _kn_k)
	_kn.draw_texture_rect(_kn_tex, r, false)

	if r.end.x < size.x:
		var bg: = Color(0.03, 0.025, 0.03)
		UITheme.polyc(_kn, PackedVector2Array([Vector2(r.end.x - 90, 0), Vector2(r.end.x, 0), Vector2(r.end.x, size.y), Vector2(r.end.x - 90, size.y)]), PackedColorArray([Color(bg, 0.0), bg, bg, Color(bg, 0.0)]))



func _draw_knight_fx() -> void :
	if _kn_tex == null:
		return
	var dot: Texture2D = UiFx.dot()
	var k: = _kn_k
	var ang: = _kn_angle()
	var a: = _kn_at(KN_A)
	var b: = _kn_at(KN_B)
	var hov: bool = not home_btns.is_empty() and home_btns[0].is_hovered()

	var fires: Array = [Vector2(40, 262), Vector2(150, 285), Vector2(150, 78), Vector2(405, 118), Vector2(548, 250)]
	for i in fires.size():
		var fl: float = 0.6 + 0.25 * sin(_t * 7.3 + i * 2.1) + 0.15 * sin(_t * 13.1 + i)
		var fp: Vector2 = _kn_at(fires[i])
		var fr: float = 46.0 * k
		_kn_fx.draw_texture_rect(dot, Rect2(fp - Vector2(fr, fr), Vector2(fr, fr) * 2.0), false, Color(1.0, 0.45, 0.12, 0.13 * fl))

	var tip: = _kn_at(Vector2(905, 248))
	var pu: float = 0.75 + 0.25 * sin(_t * 2.4)
	var tr: float = 70.0 * k
	_kn_fx.draw_texture_rect(dot, Rect2(tip - Vector2(tr, tr), Vector2(tr, tr) * 2.0), false, Color(1.0, 0.85, 0.55, 0.22 * pu))

	var mid: = (a + b) * 0.5
	var bl: float = a.distance_to(b)
	_kn_fx.draw_set_transform(mid, ang, Vector2(bl / 64.0 * 1.15, 26.0 * k / 64.0 * 1.6))
	_kn_fx.draw_texture_rect(dot, Rect2(-32, -32, 64, 64), false, Color(1.0, 0.8, 0.45, 0.32 if hov else 0.12 + 0.04 * pu))
	_kn_fx.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	var per: = 3.4
	var u: float = fposmod(_t, per) / 1.1
	if hov:
		u = fposmod(_t, 1.3) / 1.1
	if u < 1.0:
		var sp: Vector2 = a.lerp(b, lerpf(0.04, 1.0, u))
		var sa: float = sin(u * PI)
		_kn_fx.draw_set_transform(sp, ang, Vector2(2.6, 0.42) * k)
		_kn_fx.draw_texture_rect(dot, Rect2(-24, -24, 48, 48), false, Color(1.0, 1.0, 0.95, 0.75 * sa))
		_kn_fx.draw_set_transform(sp, ang, Vector2(0.9, 0.9) * k)
		_kn_fx.draw_texture_rect(dot, Rect2(-24, -24, 48, 48), false, Color(1.0, 0.95, 0.8, 0.35 * sa))
		_kn_fx.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	if _kn_flash > 0.0:
		var f: float = _kn_flash
		var on: float = 1.0 if (f > 0.3 or (f > 0.12 and f < 0.2)) else 0.25
		var lp: = _kn_at(Vector2(600, 100))
		var lr: float = 240.0 * k
		_kn_fx.draw_texture_rect(dot, Rect2(lp - Vector2(lr, lr), Vector2(lr, lr) * 2.0), false, Color(0.6, 0.75, 1.0, 0.3 * on))
		_kn_fx.draw_rect(Rect2(Vector2.ZERO, size), Color(0.55, 0.65, 0.9, 0.05 * on))



func _list_off() -> float:
	return maxf(0.0, floorf((size.y - (BAND_Y + 32.0)) * 0.5))


func relayout() -> void :
	if _list == null:
		return
	var w: = size.x
	_amb.size = size
	_fx.size = size
	if _air != null:
		_air.size = size
		_air.restart()
	_list.size = size
	_new.size = size
	_build_backdrop()

	_title_w = 250.0 if w >= 1100.0 else 196.0
	_slot_w = floorf(minf((w - _title_w - 14.0) / maxf(1.0, float(chars.size())), SLOT_MAX))
	_x0 = floorf((w - _title_w - _slot_w * chars.size()) * 0.5)
	_list.position.y = _list_off()
	_head.position = Vector2(_x0, _list_off())
	_head.size = Vector2(_title_w, size.y)
	for n: String in ["Big", "Small", "Sub", "Ver"]:
		var l: Label = _head.get_node(n)
		l.size.x = _title_w
	(_head.get_node("Big") as Label).add_theme_font_size_override("font_size", 33 if _title_w >= 250.0 else 26)
	var sm: Label = _head.get_node("Small")
	sm.add_theme_font_size_override("font_size", _fit_size(sm.text, UITheme.font_title, 14, 9, _title_w - 16))
	_move.position = Vector2(_title_w * 0.5 - 62, 168)
	_quit.position = Vector2(_title_w * 0.5 - 28, 168)
	_quit.size = Vector2(90, 28)

	var pw: = clampf(w * 0.46, 430.0, 620.0)
	var fw: = floorf(minf((w - pw - 44.0) / float(Defs.CLASS_KEYS.size()), FIG_MAX))
	var x1: = floorf((w - (fw * float(Defs.CLASS_KEYS.size()) + pw + 20.0)) * 0.5)
	back_btn.position = Vector2(x1 + 4, 9)
	_caption.position = Vector2(x1 + 94, 8)
	_caption_sub.position = Vector2(x1 + 96, 31)
	var i: = 0
	for c: String in Defs.CLASS_KEYS:
		var f: Figure = cls_cards[c]
		f.position = Vector2(x1 + i * fw, 0)
		f.size = Vector2(fw, size.y)
		(f.get_node("Holder") as Node2D).position = Vector2(fw * 0.5, GROUND_Y)
		f.title.position = Vector2(0, BAND_Y + 3)
		f.title.size = Vector2(fw, 22)
		f.title.add_theme_font_size_override("font_size", _fit_size(f.title.text, UITheme.font_title, 16, 11, fw - 4))
		var ll: Label = f.get_node("LockText")
		ll.position = Vector2(0, BAND_Y - 16)
		ll.size = Vector2(fw, 16)
		(f.get_node("Lock") as Control).queue_redraw()
		f.queue_redraw()
		i += 1
	info.position = Vector2(x1 + fw * float(Defs.CLASS_KEYS.size()) + 20.0, 9)
	info.size = Vector2(pw, size.y - 18)
	var pvw: float = clampf(pw * 0.36, 170.0, 220.0)
	_preview.position = Vector2(10, 10)
	_preview.size = Vector2(pvw, info.size.y - 20)
	var tx0: float = pvw + 24.0
	var iw: = pw - tx0 - 14.0
	_c_name.position = Vector2(tx0, 8)
	_c_name.size = Vector2(iw, 28)
	_c_res.position = Vector2(tx0, 14)
	_c_res.size = Vector2(iw, 18)
	_text.position = Vector2(tx0, 38)
	_text.size = Vector2(iw, 104)
	_c_desc.add_theme_font_size_override("font_size", 13)
	_c_core.add_theme_font_size_override("font_size", 12)
	traits.add_theme_font_size_override("font_size", 12)
	for l: Label in [_c_desc, _c_core, traits]:
		l.custom_minimum_size.x = iw
	_text.visible = false
	_c_res.visible = false
	_rate.position = Vector2(tx0, 40)
	_rate.size = Vector2(iw, info.size.y - 40 - 52)
	_note.position = Vector2(tx0, 200)
	_note.size = Vector2(iw, 18)
	name_edit.position = Vector2(tx0, info.size.y - 44)
	name_edit.size = Vector2(iw - 156, 32)
	create_btn.position = Vector2(pw - 14 - 148, info.size.y - 44)
	create_btn.size = Vector2(148, 32)
	_vet.position = Vector2(tx0, info.size.y - 88)
	_vet.size = Vector2(iw, 38)
	if vet_have() > 0:
		_rate.size.y = maxf(40.0, info.size.y - 40 - 96)
	if _preview.cls != "":
		var keep: = _preview.cls
		_preview.cls = ""
		_preview.set_class(keep)

	var sx: float = _x0 + _title_w + 10.0
	var sw: float = maxf(200.0, w - sx - _x0 - 10.0)
	_status.position = Vector2(sx, 0)
	_status.size = Vector2(sw, size.y)
	status_text.position = Vector2(0, 62)
	status_text.size = Vector2(sw, 30)
	status_sub.position = Vector2(sw * 0.5 - minf(sw, 520.0) * 0.5, 98)
	status_sub.size = Vector2(minf(sw, 520.0), 44)
	retry_btn.position = Vector2(sw * 0.5 - 70, 150)
	retry_btn.size = Vector2(140, 32)

	_mute.position = Vector2(size.x - 38, 4)
	_home.position = Vector2.ZERO
	_home.size = size

	if _kn_tex == null:
		_kn_tex = _load_mip("res://assets/ui/title_knight.png")
	_kn.size = size
	_kn_fx.size = size
	_kn_k = size.y / KN_H
	_kn_o = Vector2(minf(0.0, w - KN_PANEL - 12.0 - 915.0 * _kn_k), 0.0)
	var pcx: float = floorf(w - KN_PANEL * 0.5)
	var sb: Button = home_btns[0]
	sb.size = Vector2(276, 42)
	sb.position = Vector2(pcx - 138, 132)
	for oi in 2:
		var hb2: Button = home_btns[1 + oi]
		hb2.size = Vector2(132, 32)
		hb2.position = Vector2(pcx - 138 + oi * 144, 182)
	home_discord.size = Vector2(88, 26)
	home_discord.position = Vector2(pcx - 138, 231)
	_home_pcx = pcx
	_place_home_head()
	home_head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	home_head.add_theme_font_size_override("font_size", 15)
	home_sub.position = Vector2(pcx - 160, 254)
	home_sub.size = Vector2(320, 40)
	home_sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	home_retry.position = Vector2(pcx + 60, 232)
	home_retry.size = Vector2(110, 28)

	var tw: float = minf(sw, 820.0)
	var tx: float = sx + floorf((sw - tw) * 0.5)
	_terms.position = Vector2(tx, 0)
	_terms.size = Vector2(tw, size.y)
	terms_title.position = Vector2(0, 8)
	terms_title.size = Vector2(tw, 24)
	terms_sub.position = Vector2(0, 31)
	terms_sub.size = Vector2(tw, 18)
	terms_box.position = Vector2(0, 52)
	terms_box.size = Vector2(tw, size.y - 52 - 46)
	accept_btn.size = Vector2(170, 32)
	accept_btn.position = Vector2(tw - 170, size.y - 40)
	decline_btn.size = Vector2(110, 28)
	decline_btn.position = Vector2(tw - 170 - 10 - 110, size.y - 38)
	_show(view)





func set_chars(list: Array, last_slot: int) -> void :
	chars = list
	last = last_slot
	armed = -1
	if is_inside_tree():
		relayout()



var shop_info: Dictionary = {}
var vet_pick: = false
var _vet: VetToggle



func has70() -> bool:
	for d: Variant in chars:
		if typeof(d) != TYPE_DICTIONARY:
			continue
		var lv: int = int(d["hero"].get("lvl", 0)) if d.has("hero") and typeof(d["hero"]) == TYPE_DICTIONARY else int(d.get("lvl", 0))
		if lv >= Defs.MAX_LEVEL:
			return true
	return false


func vet_have() -> int:
	return ShopData.vet_count(shop_info)


func vet_ok() -> bool:
	return vet_have() > 0 and has70()



class VetToggle:
	extends Control
	signal toggled_on(on: bool)
	var on: = false
	var can: = true
	var have: = 0
	var _hov: = false

	func _init() -> void :
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_entered.connect( func() -> void :
			_hov = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hov = false
			queue_redraw())

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			if not can:
				Sfx.play("error")
				return
			on = not on
			Sfx.play("click")
			toggled_on.emit(on)
			queue_redraw()

	func _draw() -> void :
		var gold: = Color("ffcf5a")
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r, Color(0.16, 0.11, 0.03, 0.75) if on else Color(0.05, 0.05, 0.07, 0.75))
		draw_rect(r.grow(-0.5), Color(gold, 0.85 if on or _hov else 0.4), false, 1.0)
		var tex: Texture2D = Art.tex("icons/ui/vet_tome")
		if tex != null:
			if on:
				UiFx.glow_at(self, Vector2(18, size.y * 0.5), 22.0, Color(gold, 0.45))
			draw_texture_rect(tex, Rect2(4, (size.y - 26) * 0.5, 26, 26), false, Color(1, 1, 1, 1.0 if can else 0.45))

		var b: = Rect2(size.x - 24, (size.y - 16) * 0.5, 16, 16)
		draw_rect(b, Color(0, 0, 0, 0.6))
		draw_rect(b.grow(-0.5), Color(gold, 0.9 if can else 0.35), false, 1.0)
		if on:
			draw_polyline(PackedVector2Array([b.position + Vector2(3.5, 8.5), b.position + Vector2(6.5, 11.5), b.position + Vector2(12.5, 4.5)]), gold, 2.0, true)
		var f: Font = UITheme.font_bold
		var t1: String = L.t("vet_start")
		var t2: String = L.t("vet_have", [have]) if can else L.t("vet_need70")
		UITheme.draw_fit(self, f, Vector2(36, size.y * 0.5 - 1), t1, HORIZONTAL_ALIGNMENT_LEFT, size.x - 66, 13, gold if can else UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(36, size.y * 0.5 + 13), t2, HORIZONTAL_ALIGNMENT_LEFT, size.x - 66, 11, UITheme.TEXT_DIM if can else UITheme.BAD)
var shop_on: = false


func shop_locked(c: String) -> bool:
	return shop_on and not ShopData.class_owned(shop_info, c)


func refresh_shop() -> void :
	if view == "new":
		_refresh_new()


func show_list() -> void :
	armed = -1
	_show("list")



func show_create(n: int) -> void :
	slot = clampi(n, 0, chars.size() - 1)
	name_edit.text = ""
	vet_pick = false
	if not Sim.class_open(cls):
		cls = str(Sim.cap_classes[0])
	_show("new")
	if is_visible_in_tree():
		name_edit.grab_focus()



func back() -> bool:
	if view == "new":
		Sfx.play("close")
		show_list()
		return true
	if armed >= 0:
		show_list()
		return true
	return false


func _create() -> void :
	var nm: String = NameFilter.clean(name_edit.text, Defs.NAME_MAX)
	if not Sim.class_open(cls):
		_flash(L.t("sel_cls_locked"))
		Sfx.play("error")
		return
	if shop_locked(cls):
		Sfx.play("click")
		class_shop.emit(cls)
		return
	if NameFilter.width(nm) < 2:
		_flash(L.t("err_name"))
		Sfx.play("error")
		return
	if not NameFilter.ok(nm):
		_flash(L.t("err_name_bad"))
		Sfx.play("error")
		return
	char_create.emit(slot, cls, nm)




func _flash(text: String) -> void :
	if view != "new":
		var sub: = _head.get_node("Sub") as Label
		sub.text = text
		sub.add_theme_color_override("font_color", UITheme.BAD)
		if _note_tween != null:
			_note_tween.kill()
		_note_tween = create_tween()
		_note_tween.tween_interval(2.6)
		_note_tween.tween_callback( func() -> void :
			sub.text = L.t("sel_pick")
			sub.add_theme_color_override("font_color", UITheme.TEXT))
		return
	_note.text = text
	if _note_tween != null:
		_note_tween.kill()
	_note.modulate.a = 1.0
	_note_tween = create_tween()
	_note_tween.tween_interval(1.6)
	_note_tween.tween_property(_note, "modulate:a", 0.0, 0.3)


func _show(v: String) -> void :
	if not home_done and v != "home":
		_after_home = v
		v = "home"
	view = v
	if v == "home":
		_home_note()
	_home.visible = v == "home"
	_kn.visible = v == "home"
	_kn_fx.visible = v == "home"
	_quit.visible = v != "home"
	if v == "home":
		_home.queue_redraw()
	_list.visible = v == "list"
	_head.visible = v != "new"
	_new.visible = v == "new"
	_status.visible = v == "status"
	_terms.visible = v == "terms"
	(_head.get_node("Sub") as Label).visible = v == "list"
	_head.position = Vector2(floorf(size.x - KN_PANEL * 0.5 - _title_w * 0.5), 2.0) if v == "home" else Vector2(_x0, _list_off())
	(_head.get_node("Big") as Label).add_theme_font_size_override("font_size", 40 if v == "home" else (33 if _title_w >= 250.0 else 26))
	_pano_dim = 1.0 if v == "home" else (0.42 if v == "list" else 0.3)
	(_head.get_node("Ver") as Label).visible = v != "home"
	(_head.get_node("Small") as Label).position.y = 76.0 if v == "home" else 66.0
	(_head.get_node("Big") as Label).position.y = 22.0 if v == "home" else 24.0
	_head.set_meta("line_y", -100.0 if v == "home" else 96.0)
	_head.queue_redraw()
	if v == "new":
		_refresh_new()
	elif v == "list":
		_refresh_list()
	_amb.queue_redraw()


func _refresh_new() -> void :
	_caption_sub.text = L.t("sel_slot", [slot + 1]) + "  ·  " + L.t("sel_pick_cls")
	for c: String in cls_cards:
		cls_cards[c].on = c == cls

		var lk: bool = not Sim.class_open(c) or shop_locked(c)
		var lt: Label = cls_cards[c].get_node("LockText")
		lt.text = L.t("sel_cls_price", [L.num(ShopData.class_price(c))]) if shop_locked(c) and Sim.class_open(c) else L.t("sel_cls_full")
		if cls_cards[c].locked != lk:
			cls_cards[c].locked = lk
			cls_cards[c].tooltip_text = (L.t("sel_cls_shop_tip") if shop_locked(c) and Sim.class_open(c) else L.t("sel_cls_locked")) if lk else ""
			lt.visible = lk
			(cls_cards[c].get_node("Lock") as Control).queue_redraw()
	_c_name.text = L.t("cls_" + cls)
	_c_res.text = L.t("res_" + cls)
	_c_res.add_theme_color_override("font_color", Hud.RES_COLORS.get(cls, UITheme.TEXT))
	_c_desc.text = L.t("cls_" + cls + "_d")
	_c_core.text = L.t("sel_core_" + cls)
	traits.text = "   ·   ".join(class_traits(cls))
	traits.visible = traits.text != ""

	_vet.visible = vet_have() > 0
	_vet.have = vet_have()
	_vet.can = has70()
	if not _vet.can or not _vet.visible:
		vet_pick = false
	_vet.on = vet_pick
	_vet.queue_redraw()
	if info != null:
		_rate.size.y = maxf(40.0, info.size.y - 40 - (96 if _vet.visible else 52))
	create_btn.text = L.t("sel_create", [L.t("cls_" + cls)])
	create_btn.disabled = NameFilter.width(name_edit.text.strip_edges()) < 2
	if not Sim.class_open(cls):
		create_btn.text = L.t("sel_cls_steam")
		create_btn.disabled = true
		_c_core.text = L.t("sel_cls_locked")
	elif shop_locked(cls):
		create_btn.text = L.t("sel_cls_unlock", [L.num(ShopData.class_price(cls))])
		create_btn.disabled = false
		_c_core.text = L.t("sel_cls_shop_tip")
	_torches = []
	if _preview != null:
		_preview.set_class(cls)
	if _rate != null:
		_rate.set_class(cls)



static func class_traits(c: String) -> Array:

	var tr: Array = []
	if int(Defs.CLASS_GUARD_BP.get(c, 0)) > 0:
		tr.append(L.t("cls_trait_guard", [int(Defs.CLASS_GUARD_BP[c]) / 100]))
	if int(Defs.CLASS_DODGE_BP.get(c, 0)) > 0:
		tr.append(L.t("cls_trait_dodge", [int(Defs.CLASS_DODGE_BP[c]) / 100]))
	if int(Defs.CLASS_BOSS_BP.get(c, 0)) > 0:
		tr.append(L.t("cls_trait_boss", [int(Defs.CLASS_BOSS_BP[c]) / 100]))
	if Defs.class_dmg_shown(c) != 100:
		tr.append(L.t("cls_trait_dmg", [Defs.class_dmg_shown(c)]))
	return tr



func info_fits() -> bool:
	return _text.get_combined_minimum_size().y <= _text.size.y and _text.position.y + _text.size.y <= name_edit.position.y



func _fit_text(opts: Array, font: Font, fs: int, w: float) -> String:
	for o: String in opts:
		if font.get_string_size(o, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x <= w:
			return o
	return str(opts[-1])



func _fit_size(t: String, font: Font, hi: int, lo: int, w: float) -> int:
	var fs: = hi
	while fs > lo and font.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > w:
		fs -= 1
	return fs


func _refresh_list() -> void :
	for c in _list.get_children():
		_list.remove_child(c)
		c.queue_free()
	btns = []
	_slots = []
	_torches = []
	var sw: = _slot_w
	var pad: = 10.0 if sw >= 150.0 else 5.0
	for i in chars.size():
		var s: = Slot.new()
		s.pad = pad + 2.0
		s.position = Vector2(_x0 + _title_w + i * sw, 0)
		s.size = Vector2(sw, size.y)
		s.is_last = i == last
		_list.add_child(s)
		_slots.append(s)
		var n: = i
		var data: Variant = chars[i]
		if data == null:
			s.clicked.connect( func() -> void :
				Sfx.play("click")
				show_create(n))
			var tag: = UITheme.outline(UITheme.label(L.t("sel_slot", [i + 1]), 12, UITheme.TEXT_DIM), 4)
			tag.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			tag.position = Vector2(0, 16)
			tag.size = Vector2(sw, 16)
			s.add_child(tag)
			var empty: = UITheme.outline(UITheme.label(L.t("sel_empty"), 15, UITheme.TEXT_DIM, true), 5)
			empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			empty.position = Vector2(0, 32)
			empty.add_theme_font_size_override("font_size", _fit_size(L.t("sel_empty"), UITheme.font_title, 15, 11, sw - 2 * pad - 8))
			empty.size = Vector2(sw, 22)
			s.add_child(empty)
			var nb: = Button.new()
			nb.text = L.t("sel_new")
			nb.position = Vector2(pad + 2, BAND_Y)
			nb.size = Vector2(sw - 2 * pad - 4, 26)
			nb.focus_mode = Control.FOCUS_NONE
			nb.add_theme_font_size_override("font_size", 13)
			_flat(nb)
			nb.pressed.connect( func() -> void : show_create(n))
			s.add_child(nb)
			btns.append({"new": nb})
			continue
		var d: Dictionary = data
		var c2: String = d["cls"]
		s.filled = true
		s.clicked.connect( func() -> void : char_play.emit(n))
		var diff: int = clampi(int(d["diff"]), 0, Defs.DIFFICULTIES.size() - 1)
		var played: String = L.t("sel_played", [L.duration(int(d["ticks"]) / Defs.TICKS_PER_SEC)])
		s.tooltip_text = played + ("" if diff == 0 else "\n" + L.t("diff_" + str(Defs.DIFFICULTIES[diff]["id"])))

		var plate: = Panel.new()
		plate.mouse_filter = Control.MOUSE_FILTER_IGNORE
		plate.mouse_filter = Control.MOUSE_FILTER_IGNORE
		plate.position = Vector2(pad + 2, BAND_Y - 66)
		plate.size = Vector2(sw - 2 * pad - 4, 60)
		s.add_child(plate)
		s.plate = plate
		var pw: = plate.size.x
		var accent: = ColorRect.new()
		accent.visible = false
		accent.color = Color(Hud.RES_COLORS.get(c2, UITheme.GOLD), 0.85)
		accent.position = Vector2(pw * 0.5 - 22, 60)
		accent.size = Vector2(44, 2)
		accent.mouse_filter = Control.MOUSE_FILTER_IGNORE
		plate.add_child(accent)
		var nm_text: String = str(d["name"]) if str(d["name"]) != "" else L.t("cls_" + c2)
		var nm: = UITheme.label(nm_text, _fit_size(nm_text, UITheme.font_title, 17, 13, pw - 14), UITheme.GOLD, true)
		nm.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		nm.clip_text = true
		nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		nm.position = Vector2(6, 2)
		nm.size = Vector2(pw - 12, 24)
		plate.add_child(nm)

		var cn: String = L.t("cls_" + c2)
		var lv_opts: Array = [L.t("sel_level", [int(d["lvl"]), cn]), L.t("sel_level_s", [int(d["lvl"]), cn]), L.t("sel_level_xs", [int(d["lvl"])])]
		if int(d["lvl"]) >= Defs.MAX_LEVEL:
			lv_opts = [L.t("sel_level_p", [int(d["lvl"]), int(d["plvl"]), cn]), L.t("sel_level_ps", [int(d["lvl"]), int(d["plvl"]), cn]), 
				L.t("sel_level_pxs", [int(d["lvl"]), int(d["plvl"])])]
		var lv: String = _fit_text(lv_opts.slice(0, 2), UITheme.font_bold, 10, pw - 8)
		var lvl_l: = UITheme.label(lv, _fit_size(lv, UITheme.font_bold, 13, 10, pw - 8), UITheme.TEXT)
		lvl_l.add_theme_font_override("font", UITheme.font_bold)
		lvl_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lvl_l.clip_text = true
		lvl_l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		lvl_l.position = Vector2(3, 25)
		lvl_l.size = Vector2(pw - 6, 17)
		plate.add_child(lvl_l)
		var stage: String = "%d-%d" % [int(d["zone"]), int(d["depth"])]
		var where_opts: Array = ["%s  %s   ·   %s" % [L.zone(int(d["zone"])), stage, L.duration(int(d["ticks"]) / Defs.TICKS_PER_SEC)], 
			"%s  %s" % [L.zone(int(d["zone"])), stage], L.t("sel_stage", [stage])]

		var where: String = where_opts[1] if UITheme.font_body.get_string_size(where_opts[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x > pw - 8 else where_opts[0]
		var where_l: = UITheme.label(where, _fit_size(where, UITheme.font_body, 12, 9, pw - 8), UITheme.DIFF[diff] if diff > 0 else Color(UITheme.TEXT, 0.75))
		where_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		where_l.clip_text = true
		where_l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		where_l.position = Vector2(3, 42)
		where_l.size = Vector2(pw - 6, 16)
		plate.add_child(where_l)

		s.card = hero_bust(c2, str(d.get("skin", "")))
		s.accent = UiFx.CLASS_COL.get(c2, UITheme.GOLD)

		var is_armed: bool = armed == i
		var play: = Button.new()
		play.text = L.t("sel_continue") if s.is_last and sw >= 150.0 else L.t("sel_play")
		play.position = Vector2(pad + 2, BAND_Y)
		play.size = Vector2(sw - 2 * pad - 4 - 28, 26)
		play.focus_mode = Control.FOCUS_NONE
		play.add_theme_font_override("font", UITheme.font_title)
		play.add_theme_font_size_override("font_size", 14 if sw >= 160.0 else 12)
		_red(play, 1)
		play.pressed.connect( func() -> void : char_play.emit(n))
		s.add_child(play)



		var del: = Button.new()
		del.tooltip_text = ""
		del.position = Vector2(sw - pad - 2 - 24, BAND_Y)
		del.size = Vector2(24, 26)
		del.focus_mode = Control.FOCUS_NONE
		_flat(del)
		del.draw.connect( func() -> void :
			var c: = del.size * 0.5
			var col: = UITheme.BAD if (del.is_hovered() or is_armed) else UITheme.TEXT_DIM
			del.draw_line(c + Vector2(-4, -4), c + Vector2(4, 4), col, 1.6, true)
			del.draw_line(c + Vector2(-4, 4), c + Vector2(4, -4), col, 1.6, true))
		del.pressed.connect( func() -> void :
			armed = -1 if armed == n else n
			_armed_at = Time.get_ticks_msec()
			Sfx.play("click")
			_refresh_list())
		s.add_child(del)
		var entry: = {"play": play, "delete": del}
		if is_armed:
			var ask: = Panel.new()
			ask.add_theme_stylebox_override("panel", UITheme.box(Color(0.06, 0.03, 0.03, 0.94), UITheme.BAD.darkened(0.3), 1, 4, 0, 0))
			ask.position = Vector2(pad + 4, BAND_Y - 64)
			ask.size = Vector2(sw - 2 * pad - 8, 58)
			s.add_child(ask)
			var q: = UITheme.label(L.t("sel_delete_q", [str(data.get("name", ""))]), 12, UITheme.TEXT)
			q.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			q.clip_text = true
			q.position = Vector2(4, 5)
			q.size = Vector2(ask.size.x - 8, 18)
			ask.add_child(q)
			var bw: float = (ask.size.x - 20) * 0.5
			var yes: = Button.new()
			yes.text = L.t("sel_delete_yes")
			yes.position = Vector2(6, 27)
			yes.size = Vector2(bw, 24)
			yes.focus_mode = Control.FOCUS_NONE
			yes.add_theme_font_size_override("font_size", 12)
			for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
				yes.add_theme_color_override(cname, UITheme.BAD)
			yes.pressed.connect( func() -> void :

				if Time.get_ticks_msec() - _armed_at < 600:
					return
				armed = -1
				char_delete.emit(n))
			ask.add_child(yes)
			var no: = Button.new()
			no.text = L.t("sel_delete_no")
			no.position = Vector2(6 + bw + 8, 27)
			no.size = Vector2(bw, 24)
			no.focus_mode = Control.FOCUS_NONE
			no.add_theme_font_size_override("font_size", 12)
			no.pressed.connect( func() -> void :
				armed = -1
				_refresh_list())
			ask.add_child(no)
			entry["q"] = q
			entry["yes"] = yes
			entry["no"] = no
		btns.append(entry)
	_light_slots(0.0, true)




func _process(delta: float) -> void :
	if not is_visible_in_tree():
		return
	_t += delta
	if view == "home":
		_home.queue_redraw()
		_kn_fx.queue_redraw()
		_kn_flash = maxf(0.0, _kn_flash - delta)
		_kn_next -= delta
		if _kn_next <= 0.0:
			_kn_flash = 0.42
			_kn_next = randf_range(6.0, 11.0)

	_scroll += delta * 14.0
	if _pano != null:
		_pano.visible = view != "home"
		var dx: float = sin(_t * 0.05) * size.x * 0.02
		_pano.position = size * 0.5 + Vector2(dx, sin(_t * 0.07) * 3.0)
		var cur: float = _bg.modulate.r
		var nm: float = move_toward(cur, _pano_dim, delta * 1.8)
		_bg.modulate = Color(nm, nm, nm)
	for ld: Dictionary in _layers:
		var sp: Sprite2D = ld["sp"]
		sp.region_rect.position.x = _scroll * float(ld["par"]) / float(ld["sc"])
	if view == "list":
		_light_slots(delta, false)
	else:
		for c: String in cls_cards:
			cls_cards[c].step(delta)

	for fig: Variant in _slots + cls_cards.values():
		if fig.actor != null and is_instance_valid(fig.actor):
			fig.actor.rescale(Art.menu_scale(fig.actor.key, FIGURE_SCALE))
			Art.snap(fig.actor)

	if not _torches.is_empty() and randf() < delta * 9.0:
		var tx: float = _torches[randi() % _torches.size()]
		_embers.append([Vector2(tx + randf_range(-3, 3), GROUND_Y - 52.0), Vector2(randf_range(-9, 9), randf_range(-34, -18)), 0.0, randf_range(1.2, 2.4)])
	var keep: Array = []
	for e: Array in _embers:
		e[2] += delta
		if e[2] < e[3]:
			e[1].x += randf_range(-30, 30) * delta
			e[0] += e[1] * delta
			keep.append(e)
	_embers = keep
	_fx.queue_redraw()



func _light_slots(delta: float, snap: bool) -> void :
	var hover: = -1
	var inside: = Rect2(Vector2.ZERO, size).has_point(get_local_mouse_position())
	for i in _slots.size():
		var s: Slot = _slots[i]
		if inside and Rect2(Vector2.ZERO, s.size).has_point(s.get_local_mouse_position()):
			hover = i
	if debug_hover > -2:
		hover = debug_hover
	if armed >= 0 and hover != armed and hover >= 0:

		armed = -1
		_refresh_list()
		return
	for i in _slots.size():
		var s: Slot = _slots[i]
		s.want = 1.0 if i == hover else (0.55 if (hover < 0 and i == last) else 0.0)
		if snap:
			s.lit = s.want
		s.step(delta)



func _draw_ambient() -> void :
	var w: = size.x
	var h: = size.y
	var none: = Color(0.02, 0.015, 0.02, 0.0)
	var dark: = Color(0.02, 0.015, 0.02, 0.7)
	UITheme.polyc(_amb, PackedVector2Array([Vector2(0, 0), Vector2(w, 0), Vector2(w, 70), Vector2(0, 70)]), PackedColorArray([dark, dark, none, none]))
	UITheme.polyc(_amb, PackedVector2Array([Vector2(0, h - 90), Vector2(w, h - 90), Vector2(w, h), Vector2(0, h)]), PackedColorArray([none, none, dark, dark]))
	for side in 2:
		var x0: = 0.0 if side == 0 else w
		var x1: = 120.0 if side == 0 else w - 120.0
		UITheme.polyc(_amb, PackedVector2Array([Vector2(x0, 0), Vector2(x1, 0), Vector2(x1, h), Vector2(x0, h)]), PackedColorArray([dark, none, none, dark]))
	if view == "home":

		var px: float = w - KN_PANEL
		var mid: = Color(0.02, 0.015, 0.02, 0.62)
		UITheme.polyc(_amb, PackedVector2Array([Vector2(px - 110, 0), Vector2(px + 30, 0), Vector2(px + 30, h), Vector2(px - 110, h)]), PackedColorArray([none, mid, mid, none]))
		_amb.draw_rect(Rect2(px + 30, 0, KN_PANEL, h), mid)
	elif view == "list" and _title_w > 0.0:
		var a: = _x0
		var b: = _x0 + _title_w
		var mid2: = Color(0.02, 0.015, 0.02, 0.6)
		UITheme.polyc(_amb, PackedVector2Array([Vector2(a - 40, 0), Vector2(a + 30, 0), Vector2(a + 30, h), Vector2(a - 40, h)]), PackedColorArray([none, mid2, mid2, none]))
		_amb.draw_rect(Rect2(a + 30, 0, b - a - 60, h), mid2)
		UITheme.polyc(_amb, PackedVector2Array([Vector2(b - 30, 0), Vector2(b + 30, 0), Vector2(b + 30, h), Vector2(b - 30, h)]), PackedColorArray([mid2, none, none, mid2]))



func _draw_fire() -> void :
	return
	for n in _torches.size():
		var x: float = roundf(_torches[n])
		var base: = Vector2(x, GROUND_Y - 53.0)
		var ph: = _t * 9.0 + n * 1.7
		var flick: = 0.8 + 0.2 * sin(ph) * sin(ph * 0.37 + 1.0)
		for i in 4:
			_fx.draw_circle(base + Vector2(0, -6), 52.0 - i * 11.0, Color(1.0, 0.5, 0.18, 0.02 * flick * (i + 1)), true, -1.0, true)
		for i in 6:
			var k: = i / 5.0
			var p: = base + Vector2(sin(ph * 0.8 + i * 1.3) * (1.0 + 2.2 * k), -2.0 - k * 15.0 * flick)
			_fx.draw_circle(p, 5.6 - 4.2 * k, Color(1.0, 0.36 + 0.42 * (1.0 - k), 0.1 + 0.22 * (1.0 - k), 0.55 - 0.3 * k), true, -1.0, true)
	for e: Array in _embers:
		var f: float = 1.0 - float(e[2]) / float(e[3])
		_fx.draw_rect(Rect2(e[0], Vector2(1.6, 1.6)), Color(1.0, 0.62, 0.22, 0.85 * f))
