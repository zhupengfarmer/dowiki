class_name InvStage
extends Control




const SPLASH_DIR: = "res://assets/ui/splash/"

var cls: = ""
var col: = UITheme.GOLD
var figure: Node2D
var feet: = Vector2.ZERO
var has_splash: = false

var _art: TextureRect
var _air: UiFx.Motes
var _top: Control
var _t: = 0.0
var _acc: = 0.0


func _init() -> void :
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	clip_contents = true
	_art = TextureRect.new()
	_art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_art.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	add_child(_art)
	_air = UiFx.Motes.new("ember", UITheme.GOLD, 16, 0.8)
	add_child(_air)
	_top = Control.new()
	_top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_top.draw.connect(_draw_top)
	add_child(_top)
	resized.connect(_fit)


func _ready() -> void :
	_fit()


func _fit() -> void :
	for c: Control in [_art, _air, _top]:
		c.position = Vector2.ZERO
		c.size = size
	_air.restart()
	queue_redraw()
	_top.queue_redraw()



static func splash_for(c: String, skin: String = "") -> Texture2D:
	var p: String = Profile.splash_path(c, skin)
	if p == "":
		p = SPLASH_DIR + c + ".png"
	if not ResourceLoader.exists(p):
		return null
	var t: Texture2D = load(p)
	if t == null:
		return null
	var img: = t.get_image()
	if img == null:
		return t
	img.generate_mipmaps()
	return ImageTexture.create_from_image(img)


var _skin: = ""


func set_class(c: String, skin: String = "") -> void :
	if c == cls and skin == _skin:
		return
	cls = c
	_skin = skin
	col = UiFx.CLASS_COL.get(c, UITheme.GOLD)
	var tex: = splash_for(c, skin)
	has_splash = tex != null
	_art.texture = tex
	_art.visible = has_splash
	if figure != null:
		figure.visible = not has_splash
	_air.col = col.lightened(0.35)
	_air.col2 = Color(1.0, 0.85, 0.6)
	_air.restart()
	queue_redraw()
	_top.queue_redraw()


func _process(delta: float) -> void :
	if not is_visible_in_tree():
		return
	_t += delta
	_acc += delta
	if _acc >= 1.0 / 20.0:
		_acc = 0.0
		_top.queue_redraw()
		if not has_splash:
			queue_redraw()



func _draw() -> void :
	var w: = size.x
	var h: = size.y
	var deep: = UiFx.dark(col, 0.1)
	draw_rect(Rect2(Vector2.ZERO, size), deep)
	if has_splash:
		return
	var floor_y: float = feet.y

	var arch: = UiFx.dark(col, 0.2)
	var aw: float = w * 0.42
	var pts: = PackedVector2Array()
	pts.append(Vector2(w * 0.5 - aw * 0.5, floor_y))
	for i in 25:
		var a: float = PI + PI * float(i) / 24.0
		pts.append(Vector2(w * 0.5 + cos(a) * aw * 0.5, h * 0.36 + sin(a) * h * 0.26))
	pts.append(Vector2(w * 0.5 + aw * 0.5, floor_y))
	UITheme.poly(self, pts, arch)

	for sx: float in [w * 0.5 - aw * 0.5 - 26.0, w * 0.5 + aw * 0.5 + 8.0]:
		draw_rect(Rect2(sx, h * 0.08, 18.0, floor_y - h * 0.08), UiFx.dark(col, 0.16))
		draw_rect(Rect2(sx + 12.0, h * 0.08, 6.0, floor_y - h * 0.08), UiFx.dark(col, 0.08))

	var g: float = 1.0 + 0.06 * sin(_t * 0.9)
	var beam: = PackedVector2Array([Vector2(w * 0.5 - 30.0, 0), Vector2(w * 0.5 + 30.0, 0), Vector2(w * 0.5 + 92.0, floor_y), Vector2(w * 0.5 - 92.0, floor_y)])
	UITheme.polyc(self, beam, PackedColorArray([Color(col, 0.16 * g), Color(col, 0.16 * g), Color(col, 0.02), Color(col, 0.02)]))
	UiFx.glow_at(self, Vector2(w * 0.5, floor_y - 70.0), 120.0, Color(col, 0.22 * g))

	draw_rect(Rect2(0, floor_y, w, h - floor_y), UiFx.dark(col, 0.07))
	draw_set_transform(Vector2(w * 0.5, floor_y), 0.0, Vector2(1.0, 0.2))
	UiFx.glow_at(self, Vector2.ZERO, 120.0, Color(col, 0.35 * g))
	draw_circle(Vector2.ZERO, 50.0, Color(0, 0, 0, 0.5), true, -1.0, true)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)



func _draw_top() -> void :
	var w: = size.x
	var h: = size.y
	var clear: = Color(0, 0, 0, 0)
	var sh: = Color(0.011, 0.014, 0.021, 0.86)
	var side: float = 92.0
	UITheme.polyc(_top, PackedVector2Array([Vector2(0, 0), Vector2(side, 0), Vector2(side, h), Vector2(0, h)]), PackedColorArray([sh, clear, clear, sh]))
	UITheme.polyc(_top, PackedVector2Array([Vector2(w - side, 0), Vector2(w, 0), Vector2(w, h), Vector2(w - side, h)]), PackedColorArray([clear, sh, sh, clear]))
	var tsh: = Color(0.011, 0.014, 0.021, 0.75)
	UITheme.polyc(_top, PackedVector2Array([Vector2(0, 0), Vector2(w, 0), Vector2(w, 64), Vector2(0, 64)]), PackedColorArray([tsh, tsh, clear, clear]))
	var bsh: = Color(0.011, 0.014, 0.021, 0.92)
	UITheme.polyc(_top, PackedVector2Array([Vector2(0, h - 70), Vector2(w, h - 70), Vector2(w, h), Vector2(0, h)]), PackedColorArray([clear, clear, bsh, bsh]))

	for i in 3:
		var fx: float = fposmod(_t * (6.0 + i * 3.0) + i * 160.0, w + 240.0) - 120.0
		_top.draw_set_transform(Vector2(fx, h - 30.0 - i * 8.0), 0.0, Vector2(1.0, 0.22))
		UiFx.glow_at(_top, Vector2.ZERO, 150.0, Color(col.lerp(Color.WHITE, 0.5), 0.07))
	_top.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	var r: = Rect2(Vector2(0.5, 0.5), size - Vector2.ONE)
	_top.draw_rect(r, Color(0, 0, 0, 0.9), false, 1.0)
	var r2: = r.grow(-2.0)
	_top.draw_rect(r2, Color(UITheme.BORDER_HI, 0.75), false, 1.0)
	_top.draw_rect(r2.grow(-2.0), Color(col, 0.18), false, 1.0)
	for k in 4:
		var cx: float = 3.0 if k % 2 == 0 else w - 3.0
		var cy: float = 3.0 if k < 2 else h - 3.0
		var dx: float = 1.0 if k % 2 == 0 else -1.0
		var dy: float = 1.0 if k < 2 else -1.0
		var c: = Vector2(cx, cy)
		_top.draw_line(c, c + Vector2(dx * 22.0, 0), UITheme.GOLD, 2.0)
		_top.draw_line(c, c + Vector2(0, dy * 22.0), UITheme.GOLD, 2.0)
		UITheme.poly(_top, PackedVector2Array([c + Vector2(dx * 5.0, dy * 5.0), c + Vector2(dx * 10.0, dy * 8.0), c + Vector2(dx * 5.0, dy * 11.0), c + Vector2(dx * 0.0, dy * 8.0)]), UITheme.GOLD)
