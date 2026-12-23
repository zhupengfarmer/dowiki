class_name Actor
extends Node2D



var key: = ""
var sprite: AnimatedSprite2D
var height: = 60.0
var half_width: = 20.0
var target_x: = 0.0
var target_y: = 0.0
var follow_y: = false
var speed: = 120.0
var dying: = false
var fly: = 0.0
var pace: = true
var spin: = false
var _spin_a: = 0.0
var still: = false
var step_sound: = ""
var _step_fr: = -1
var portrait: Sprite2D
const PORTRAIT_SCALE: = 4.0
var face: = 1.0
var vel: = 0.0
var _base_scale: = 1.0
var _t: = 0.0
var _lunge: = 0.0
var _recoil: = 0.0
var _squash: = 0.0
var _lunge_tw: Tween



var _hop: = 0.0
var _rot: = 0.0
var _hop_dx: = 0.0
var _move_anim: = ""
var _move_tw: Tween
var smooth_t: = 0.11
var _bar_bg: ColorRect
var _bar: ColorRect
var bar_when_hurt: = false
var _attack_n: = 0
var _flash: Tween
var _status: Array = []
var _stacks: = {}
var _status_node: Node2D


var _mat: ShaderMaterial
var _shadow: Polygon2D
var _flash_v: = 0.0
var _lean: = 0.0
var _windup: = 0.0
var _dust_t: = 0.0
var _freeze_t: = 0.0
var dust: = true
static var animated_still: = true
static var hide_status: = false


func setup(actor_key: String, face_left: bool, scale_factor: float, fly_px: float = 0.0) -> void :
	key = actor_key
	fly = fly_px
	face = -1.0 if face_left else 1.0
	_base_scale = scale_factor
	_t = randf() * TAU
	sprite = AnimatedSprite2D.new()
	sprite.sprite_frames = Art.frames(key)
	sprite.centered = false
	sprite.flip_h = face_left
	sprite.scale = Vector2(scale_factor, scale_factor)
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS if ResourceLoader.exists("res://assets/" + key + "/hd/idle.png") else CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_mat = Art.actor_mat()
	sprite.material = _mat
	var db: Dictionary = Art.actor_db(key)
	var box: Array = db["_box"]
	var fw: float = float(db["idle"][1])

	var cx: float = floorf((float(box[0]) + float(box[2])) * 0.5)
	if face_left:
		cx = fw - cx
	sprite.offset = Vector2( - cx, - float(box[3]))
	sprite.position = Vector2(0, - fly)
	height = (float(box[3]) - float(box[1])) * scale_factor + fly
	half_width = (float(box[2]) - float(box[0])) * 0.5 * scale_factor
	add_child(sprite)
	sprite.animation_finished.connect(_on_anim_finished)
	play("idle")

	var sh: = Polygon2D.new()
	var pts: = PackedVector2Array()
	for i in 16:
		var a: = TAU * i / 16.0
		pts.append(Vector2(cos(a) * half_width * 0.8, sin(a) * 4.0))
	sh.polygon = pts
	sh.color = Color(0, 0, 0, 0.38)
	sh.z_index = -1
	add_child(sh)
	_shadow = sh





var weapon_spr: Sprite2D
var _wcls: = ""
var _wtype: = ""
var _wname: = ""

var weapon_attack_only: = false

const UNARMED: = {"base": "", "wtype": "_none"}
const HELD_ANGLE: = {
	"blade": {"hold": 62.0, "aim": -28.0, "raise": -62.0, "lie": 4.0, "run": -22.0}, 
	"pole": {"hold": -78.0, "aim": -12.0, "raise": -80.0, "lie": 2.0, "run": 22.0}, 
	"bow": {"hold": -84.0, "aim": -90.0, "raise": -84.0, "lie": 0.0, "run": -84.0}, 
}







static func weapon_style(wtype: String) -> String:
	match wtype:
		"bow":
			return "bow"
		"staff", "wand":
			return "cast"
		"knuckle":
			return "fist"
		"dagger":
			return "dagger"
	return "blade"


static func weapon_cat(wtype: String) -> String:
	if wtype in ["staff", "spear", "rod"]:
		return "pole"
	if wtype == "bow":
		return "bow"
	return "blade"


func set_weapon(item: Variant) -> void :
	var cls: String = key.get_file()
	var base: String = str(item.get("base", "")) if item is Dictionary else ""
	var wtype: String = str(item.get("wtype", "")) if item is Dictionary else ""
	var wname: String = base.get_file()
	var native: Array = WeaponPoses.NATIVE.get(cls, [])

	var bare: bool = WeaponPoses.POSES.has(cls) and wtype != "" and ( not (wtype in native) or HeldData.GRIP.has(wname))\
	and ResourceLoader.exists("res://assets/" + key + "/bare/idle.png")
	if not bare:
		wname = ""
	if cls == _wcls and wtype == _wtype and wname == _wname:
		return
	_wcls = cls
	_wtype = wtype
	_wname = wname
	var want_frames: SpriteFrames = Art.frames(key + "/bare") if bare else Art.frames(key)
	if sprite.sprite_frames != want_frames:
		var an: StringName = sprite.animation
		var fr: int = sprite.frame
		var playing: bool = sprite.is_playing()
		sprite.sprite_frames = want_frames
		sprite.animation = an
		sprite.frame = fr
		if playing:
			sprite.play(an)
	var vis: bool = bare and HeldData.GRIP.has(wname)
	if not vis:
		if weapon_spr != null:
			weapon_spr.queue_free()
			weapon_spr = null
		return
	if weapon_spr == null:
		weapon_spr = Sprite2D.new()
		weapon_spr.centered = false
		weapon_spr.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		weapon_spr.use_parent_material = true
		sprite.add_child(weapon_spr)
		sprite.frame_changed.connect(_place_weapon)
		sprite.animation_changed.connect(_place_weapon)
	weapon_spr.texture = Art.tex("held/" + wname)
	weapon_spr.set_meta("tex", wname)
	weapon_spr.offset = - HeldData.GRIP[wname]
	_place_weapon()


func _place_weapon() -> void :
	if _string_line != null:
		_string_line.visible = false
	if weapon_spr == null or not is_instance_valid(weapon_spr):
		return
	var an: String = str(sprite.animation)
	var pose: Array = []
	var styled: bool = StylePoses.POSES.get(_wcls, {}).has(an)
	if styled:
		var sl: Array = StylePoses.POSES[_wcls][an]
		pose = sl[clampi(sprite.frame, 0, sl.size() - 1)]
	else:
		var list: Array = WeaponPoses.POSES.get(_wcls, {}).get(an, [])
		if list.is_empty():
			weapon_spr.visible = false
			return
		pose = list[clampi(sprite.frame, 0, list.size() - 1)]
	var hold: String = str(pose[2])
	if _wtype in TOOL_TYPES and hold == "none":

		var wl: Array = WeaponPoses.POSES.get(_wcls, {}).get("walk", [])
		if not wl.is_empty():
			pose = wl[0]
			hold = "hold"
	if hold == "none" or _wtype == "knuckle" or (weapon_attack_only and not an.begins_with("attack")):
		weapon_spr.visible = false
		return
	weapon_spr.visible = true
	var cat: String = weapon_cat(_wtype)
	var own_ang: bool = int(pose[3]) != -999 and (cat == "blade" or (WeaponPoses.ANGLE_ALL.has(_wcls) and cat != "bow"))
	if styled:
		own_ang = int(pose[3]) != -999 and cat != "bow"
	var ang: float = float(pose[3]) if own_ang else float(HELD_ANGLE[cat].get(hold, 0.0))
	if _wtype == "rod":
		ang = ROD_ANGLE + rod_tilt

	var tex_name: String = _wname + ("_ns" if styled and pose.size() > 4 and int(pose[4]) == 1 else "")

	var pull: bool = not styled and _wtype == "bow" and hold == "aim" and ("bow" in WeaponPoses.NATIVE.get(_wcls, []))
	if pull:
		tex_name = _wname + "_ns"
	if weapon_spr.get_meta("tex", "") != tex_name:
		weapon_spr.texture = Art.tex("held/" + tex_name) if ResourceLoader.exists("res://assets/held/" + tex_name + ".png") else Art.tex("held/" + _wname)
		weapon_spr.set_meta("tex", tex_name)
	var fw: float = float(Art.actor_db(key)["idle"][1])
	var p: = Vector2(float(pose[0]), float(pose[1]))

	if sprite.flip_h:
		weapon_spr.position = Vector2(fw - p.x, p.y) + sprite.offset
		weapon_spr.rotation_degrees = - (ang + 45.0)
		weapon_spr.scale = Vector2(-1, 1)
	else:
		weapon_spr.position = p + sprite.offset
		weapon_spr.rotation_degrees = ang + 45.0
		weapon_spr.scale = Vector2(1, 1)
	_place_string(pull, p, fw)



const ROD_ANGLE: = -38.0
const TOOL_TYPES: = ["axe", "pickaxe", "rod"]
var rod_tilt: = 0.0:
	set(v):
		rod_tilt = v
		_place_weapon()



func rod_tip() -> Vector2:
	if weapon_spr == null or not is_instance_valid(weapon_spr) or not weapon_spr.visible:
		return Vector2.INF
	var tex: = weapon_spr.texture
	return weapon_spr.get_global_transform() * (weapon_spr.offset + Vector2(tex.get_width() - 4.0, 4.0))


static var _tips: = {}


static func bow_tips(tex: Texture2D) -> Array:

	var k: String = tex.resource_path if tex.resource_path != "" else "rid:%d" % tex.get_rid().get_id()
	if _tips.has(k):
		return _tips[k]
	var img: Image = tex.get_image()
	var a: = Vector2.ZERO
	var b: = Vector2.ZERO
	var amin: = INF
	var bmax: = - INF
	if img != null:
		for y in img.get_height():
			for x in img.get_width():
				if img.get_pixel(x, y).a > 0.25:
					var v: float = float(y - x)
					if v < amin:
						amin = v
						a = Vector2(x + 0.5, y + 0.5)
					if v > bmax:
						bmax = v
						b = Vector2(x + 0.5, y + 0.5)

	if img != null and img.get_width() > 0 and img.get_height() > 0:
		var sc: = Vector2(tex.get_width() / float(img.get_width()), tex.get_height() / float(img.get_height()))
		a *= sc
		b *= sc
	_tips[k] = [a, b]
	return _tips[k]


var _string_line: Line2D

func _place_string(on: bool, hand: Vector2, fw: float) -> void :
	if not on or weapon_spr == null or weapon_spr.texture == null:
		if _string_line != null:
			_string_line.visible = false
		return
	if _string_line == null:
		_string_line = Line2D.new()
		_string_line.width = 1.0
		_string_line.default_color = Color(0.74, 0.7, 0.6, 0.8)
		_string_line.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		_string_line.use_parent_material = true
		sprite.add_child(_string_line)
	var tips: Array = bow_tips(weapon_spr.texture)
	var tr: Transform2D = weapon_spr.transform
	var ta: Vector2 = tr * (tips[0] + weapon_spr.offset)
	var tb: Vector2 = tr * (tips[1] + weapon_spr.offset)
	var rear: = Vector2(hand.x - 27.0, hand.y - 1.0)
	if sprite.flip_h:
		rear = Vector2(fw - rear.x, rear.y)
	rear += sprite.offset
	_string_line.points = PackedVector2Array([ta, rear, tb])
	_string_line.visible = true


func add_hp_bar(width: float, color: Color) -> void :

	_bar_bg = ColorRect.new()
	_bar_bg.color = Color("05070f", 0.85)
	_bar_bg.size = Vector2(width + 4, 7)
	_bar_bg.position = Vector2( - width * 0.5 - 2, - height - 10).round()
	add_child(_bar_bg)
	_bar = ColorRect.new()
	_bar.color = color
	_bar.size = Vector2(width, 3)
	_bar.position = Vector2(2, 2)
	_bar_bg.add_child(_bar)
	var shine: = ColorRect.new()
	shine.color = Color(1, 1, 1, 0.35)
	shine.anchor_right = 1.0
	shine.offset_bottom = 1.0
	_bar.add_child(shine)
	var rim: = ReferenceRect.new()
	rim.border_color = Color("8a6a36")
	rim.border_width = 1.0
	rim.editor_only = false
	rim.anchor_right = 1.0
	rim.anchor_bottom = 1.0
	rim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_bar_bg.add_child(rim)



const SHIELD_COL: = Color("5fe3ff")
var _sh_bg: ColorRect
var _sh_bar: ColorRect
var _sh_lbl: Label
var _sh_left: = 0


func set_shield(layers: int, frac: float) -> void :
	if _bar_bg == null:
		return
	if layers <= 0:
		if _sh_bg != null:
			_sh_bg.visible = false
			_sh_lbl.visible = false
		_sh_left = 0
		return
	if _sh_bg == null:
		_sh_bg = ColorRect.new()
		_sh_bg.color = Color("05070f", 0.85)
		_sh_bg.size = Vector2(_bar_bg.size.x, 5)
		_sh_bg.position = _bar_bg.position + Vector2(0, -6)
		add_child(_sh_bg)
		_sh_bar = ColorRect.new()
		_sh_bar.color = SHIELD_COL
		_sh_bar.size = Vector2(_bar_bg.size.x - 4, 2)
		_sh_bar.position = Vector2(2, 2)
		_sh_bg.add_child(_sh_bar)
		_sh_lbl = Label.new()
		_sh_lbl.add_theme_font_override("font", UITheme.font_bold)
		_sh_lbl.add_theme_font_size_override("font_size", 11)
		_sh_lbl.add_theme_color_override("font_color", SHIELD_COL)
		_sh_lbl.add_theme_color_override("font_outline_color", Color("05070f"))
		_sh_lbl.add_theme_constant_override("outline_size", 4)
		_sh_lbl.position = _sh_bg.position + Vector2(_sh_bg.size.x + 3, -6)
		add_child(_sh_lbl)
	_sh_bg.visible = not dying
	_sh_lbl.visible = not dying
	_bar_bg.visible = not dying
	_sh_bar.size.x = maxf(0.0, (_sh_bg.size.x - 4) * clampf(frac, 0.0, 1.0))
	if layers != _sh_left:
		_sh_lbl.text = "x%d" % layers
		_sh_left = layers


func set_hp(frac: float) -> void :
	if _bar != null:
		_bar.size.x = maxf(0.0, (_bar_bg.size.x - 4) * clampf(frac, 0.0, 1.0))
		if bar_when_hurt and not dying:
			_bar_bg.visible = frac < 0.999






const STATUS_FX: = {
	"deepfreeze": ["st_freeze", 0.22, 0.4, 0.3, 1.25, 0.34, ""], "frozen": ["st_freeze", 0.22, 0.4, 0.3, 1.25, 0.34, ""], 
	"burn": ["st_burn", 0.0, 1.0, 1.1, 1.05, 0.3, ""], "e_burn": ["st_burn", 0.0, 1.0, 1.1, 1.05, 0.3, ""], 
	"poison": ["st_poison", 0.0, 1.0, 0.8, 1.0, 0.28, ""], "e_poison": ["st_poison", 0.0, 1.0, 0.8, 1.0, 0.28, ""], 
	"static": ["st_shock", 0.0, 1.0, 1.4, 1.05, 0.26, ""], 
	"bleed": ["st_poison", 0.0, 1.0, 0.7, 0.95, 0.26, "e0202c"], "rupture": ["st_poison", 0.0, 1.0, 0.9, 1.0, 0.28, "b0101c"], 
	"e_bleed": ["st_poison", 0.0, 1.0, 0.7, 0.95, 0.26, "e0202c"], 
	"chill": ["st_freeze", 0.12, 0.28, 0.3, 1.2, 0.26, ""], "e_chill": ["st_freeze", 0.12, 0.28, 0.3, 1.2, 0.26, ""], 
}
const STATUS_FX_H_MAX: = 30.0
const STATUS_FX_MAX: = 2
var _status_fx: Dictionary = {}





const TRAIT_FX: = {
	"swift": ["st_shock", 1.6, 1.1, 0.26, "sig_c", 0.9, false, Vector2(0.0, 1.0)], 
	"brutal": ["eruption", 0.35, 1.5, 0.3, "sig_d", 0.9, true, Vector2(0.3, 0.62)], 
	"ironhide": ["", 1.0, 1.0, 1.0, "sig_e", 1.0, true, Vector2(0.0, 1.0)], 
	"leeching": ["st_poison", 0.8, 1.05, 0.28, "sig_f", 0.9, false, Vector2(0.0, 1.0)], 
	"enraged": ["", 1.0, 1.0, 1.0, "sig_h", 1.0, true, Vector2(0.0, 1.0)], 
	"warded": ["circle_hold", 0.5, 1.0, 1.0, "sig_j", 0.95, true, Vector2(0.0, 1.0)], 
}
var trait_id: = ""
var _trait_col: = Color.WHITE
var _trait_fx: Fx
var _trait_sig: Fx
var _trait_extra: Fx
var _trait_on: = true
var _trait_calm: = Color.WHITE




func set_endless(col: Color) -> void :
	var wide: float = maxf(36.0, half_width * 2.1)
	var f: = Fx.loop(self, "circle_hold", Vector2(0, 1), Color(col.darkened(0.25), 0.28), wide, {"h": wide * 0.26, "loops": 0.5, "gray": 1, "add": true})
	f.z_index = -1



func set_ult_glow(uber: bool = false) -> void :
	var wide: float = maxf(44.0, half_width * 2.6)

	var c1: Color = Color(0.7, 0.25, 1.0, 0.34) if uber else Color(1.0, 0.16, 0.1, 0.32)
	var c2: Color = Color(0.78, 0.4, 1.0, 0.58) if uber else Color(1.0, 0.25, 0.15, 0.55)
	var body: = Fx.loop(self, "circle_hold", Vector2(0, - height * 0.42), c1, wide * 1.25, {"h": wide * 1.05, "loops": 0.7, "gray": 1, "add": true})
	body.z_index = -1
	var ring: = Fx.loop(self, "circle_hold", Vector2(0, 1), c2, wide, {"h": wide * 0.28, "loops": 0.9, "gray": 1, "add": true})
	ring.z_index = -1


func set_trait(id: String, col: Color) -> void :
	if not TRAIT_FX.has(id):
		return
	trait_id = id
	_trait_col = col
	_trait_on = id != "enraged"
	var look: Array = TRAIT_FX[id]
	var wide: float = maxf(44.0, half_width * 2.6)
	_trait_sig = Fx.loop(self, str(look[4]), Vector2(0, 1), Color(col, 0.85), wide, {"h": wide * 0.3, "gray": 1, "add": true})
	_trait_sig.z_index = -1
	if str(look[0]) == "":
		return
	_trait_fx = _trait_ground(look)



func _trait_ground(look: Array) -> Fx:
	var f: Fx
	if str(look[0]) == "circle_hold":
		var wide: float = maxf(52.0, half_width * 3.1)
		f = Fx.loop(self, "circle_hold", Vector2(0, 1), Color(_trait_col.lightened(0.25), float(look[5])), wide, {"h": wide * 0.3, "loops": float(look[1]), "gray": 1, "add": true})
	else:
		f = Fx.loop(self, str(look[0]), Vector2(0, 3), Color(_trait_col, float(look[5])), clampf(half_width * 2.0 * float(look[2]), 26.0, 96.0), 
			{"anchor": Vector2(0.5, 1.0), "h": clampf(minf(height, 110.0) * float(look[3]), 14.0, STATUS_FX_H_MAX), "loops": float(look[1]), "gray": 1, "span": look[7]})
	if look[6]:
		f.z_index = -1
	return f




func set_trait_state(on: bool, quiet: bool = false) -> void :
	if trait_id == "" or on == _trait_on or dying:
		return
	_trait_on = on
	var look: Array = TRAIT_FX[trait_id]
	match trait_id:
		"warded":
			if is_instance_valid(_trait_fx):
				_trait_fx.stop()
			_trait_fx = null
			if on:

				_trait_fx = _trait_ground(look)
			elif not quiet:

				var ring_w: float = maxf(70.0, half_width * 4.2)
				var br: = Fx.anim(self, "burst", Vector2(0, 1), _trait_col.lightened(0.2), ring_w, 0.45, {"h": ring_w * 0.3, "gray": 1, "add": true})
				br.z_index = -1
		"enraged":
			if is_instance_valid(_trait_extra):
				_trait_extra.stop()
			_trait_extra = null
			if on:

				_trait_extra = Fx.loop(self, "st_burn", Vector2(0, 3), Color(_trait_col.lerp(Color(1.0, 0.2, 0.1), 0.5), 0.95), clampf(half_width * 2.3, 28.0, 96.0), 
					{"anchor": Vector2(0.5, 1.0), "h": clampf(minf(height, 110.0) * 0.32, 16.0, STATUS_FX_H_MAX + 4.0), "loops": 1.6, "gray": 1})
				_trait_calm = sprite.self_modulate
				sprite.self_modulate = _trait_calm * Color(1.25, 0.8, 0.75)
			else:
				sprite.self_modulate = _trait_calm


func _trait_stop() -> void :
	for f: Variant in [_trait_fx, _trait_sig, _trait_extra]:
		if f != null and is_instance_valid(f):
			f.stop()




func set_status(ids: Array, stacks: Dictionary = {}) -> void :
	if ids == _status and stacks == _stacks:
		return
	var same_ids: bool = ids == _status
	_status = ids.duplicate()
	_stacks = stacks.duplicate()
	if same_ids:
		if _status_node != null:
			_status_node.queue_redraw()
		return
	var want: Array = []
	for sid: String in STATUS_FX:
		if _status.has(sid) and want.size() < STATUS_FX_MAX and not dying:

			var dup: = false
			for other: String in want:
				if str(STATUS_FX[other][0]) == str(STATUS_FX[sid][0]) and float(STATUS_FX[other][1]) == float(STATUS_FX[sid][1]):
					dup = true
			if not dup:
				want.append(sid)
	for sid: String in _status_fx.keys():
		if not want.has(sid):
			if is_instance_valid(_status_fx[sid]):
				_status_fx[sid].stop()
			_status_fx.erase(sid)
	for sid: String in want:
		if not _status_fx.has(sid):
			var look: Array = STATUS_FX[sid]
			var tall: float = minf(height, 110.0)
			var opt: = {"anchor": Vector2(0.5, 1.0), "h": clampf(tall * float(look[5]), 14.0, STATUS_FX_H_MAX), "span": Vector2(float(look[1]), float(look[2])), "loops": float(look[3])}
			var tint: = Color(1, 1, 1, 0.92)
			if str(look[6]) != "":
				tint = Color(Color(str(look[6])), 0.92)
				opt["gray"] = 1
			_status_fx[sid] = Fx.loop(self, str(look[0]), Vector2(0, 3), tint, clampf(half_width * 2.0 * float(look[4]), 24.0, 84.0), opt)
	if _status_node == null:
		_status_node = Node2D.new()
		_status_node.draw.connect(_draw_status)
		add_child(_status_node)
	_status_node.visible = not dying
	_status_node.queue_redraw()





const STATUS_ICON: = 13.0
const STATUS_GAP: = 2.0
const STATUS_MAX: = 6


func _draw_status() -> void :
	if hide_status:
		return
	var list: Array = []
	for sid: String in _status:
		if int(_stacks.get(sid, 0)) < 0:
			list.append(sid)
	for sid: String in _status:
		if int(_stacks.get(sid, 0)) >= 0:
			list.append(sid)
	var n: = mini(list.size(), STATUS_MAX)
	if n == 0:
		return
	var w: = n * STATUS_ICON + (n - 1) * STATUS_GAP
	var y: = - minf(height, 110.0) - 26.0
	var font: Font = UITheme.font_bold
	for i in n:
		var sid: String = list[i]
		var r: = Rect2(roundf( - w * 0.5 + i * (STATUS_ICON + STATUS_GAP)), roundf(y), STATUS_ICON, STATUS_ICON)
		var own: bool = int(_stacks.get(sid, 0)) < 0
		var col: Color = Color(1.0, 0.3, 0.25) if own else World.STATUS_COLORS.get(sid, Color(0.8, 0.8, 0.8))
		_status_node.draw_rect(r.grow(1.5), Color(0, 0, 0, 0.85))
		_status_node.draw_rect(r.grow(1.0), col, false, 1.0)
		var icon: = ""
		if Defs.STATUS.has(sid):
			icon = str(Defs.STATUS[sid].get("icon", ""))
		elif World.SELF_STATUS_ICONS.has(sid):
			icon = str(World.SELF_STATUS_ICONS[sid])
		if icon != "" and Art.has_tex("icons/k/" + icon):
			_status_node.draw_texture_rect(Art.tex("icons/k/" + icon), r, false)
		else:
			_status_node.draw_rect(r.grow(-2.0), col)
		var k: int = absi(int(_stacks.get(sid, 0)))
		if k > 1:
			var t: = str(k)
			var p: = Vector2(r.end.x - 4.0, r.end.y + 2.0)
			UITheme.draw_fit_outline(_status_node, font, p, t, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, 3, Color(0, 0, 0, 0.95))
			UITheme.draw_fit(_status_node, font, p, t, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color.WHITE)
	if list.size() > STATUS_MAX:
		var more: = "+%d" % (list.size() - STATUS_MAX)
		var p2: = Vector2(w * 0.5 + 3.0, y + STATUS_ICON - 2.0)
		UITheme.draw_fit_outline(_status_node, font, p2, more, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, 3, Color(0, 0, 0, 0.95))
		UITheme.draw_fit(_status_node, font, p2, more, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(0.9, 0.9, 0.9))


func has_anim(anim: String) -> bool:
	return sprite.sprite_frames.has_animation(anim)



func freeze() -> void :
	still = true
	set_process(false)
	sprite.scale = Vector2(_base_scale, _base_scale)
	dust = false


	if animated_still:

		_pick_filter()

		sprite.stop()
		sprite.animation = "idle"
		sprite.frame = 0
		sprite.position = Vector2(0, - fly)
		return
	sprite.stop()
	sprite.animation = "idle"
	sprite.frame = 0

	if portrait == null and Art.has_portrait(key):
		portrait = Sprite2D.new()
		portrait.texture = Art.tex(key + "/portrait")
		portrait.centered = false
		portrait.flip_h = sprite.flip_h
		portrait.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		portrait.offset = sprite.offset * PORTRAIT_SCALE
		add_child(portrait)
	if portrait != null:
		portrait.scale = sprite.scale / PORTRAIT_SCALE
		sprite.visible = false
	sprite.position = Vector2(0, - fly)




func _pick_filter() -> void :
	var px: float = _base_scale * Art.ui_scale
	var whole: bool = absf(px - roundf(px)) < 0.02
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS if whole else CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS


func rescale(scale_factor: float) -> void :
	if is_equal_approx(scale_factor, _base_scale):
		return
	height = (height - fly) / _base_scale * scale_factor + fly
	half_width = half_width / _base_scale * scale_factor
	_base_scale = scale_factor
	sprite.scale = Vector2(scale_factor, scale_factor)
	if still and animated_still:
		_pick_filter()
	if portrait != null:
		portrait.scale = sprite.scale / PORTRAIT_SCALE


func play(anim: String) -> void :
	if dying or still:
		return
	if has_anim(anim) and (sprite.animation != anim or not sprite.is_playing()):
		sprite.play(anim)


func play_move(moving: bool) -> void :
	if dying or _busy():
		return
	if moving:
		play("run" if has_anim("run") else "walk")
	else:
		play("idle")


func _busy() -> bool:
	if _move_anim != "":
		return true
	var a: = String(sprite.animation)
	return sprite.is_playing() and (a.begins_with("attack") or a == "cleave" or a == "hurt")




func somersault(back_px: float, up: float, dur: float) -> void :
	if dying or still:
		return
	_start_move("dodge" if has_anim("dodge") else "jump")
	_move_tw = create_tween()
	_move_tw.tween_method( func(u: float) -> void :
		_hop = sin(u * PI) * up
		_hop_dx = - sin(u * PI) * back_px
		_rot = - TAU * face * (u * u * (3.0 - 2.0 * u)), 0.0, 1.0, dur)
	_move_tw.tween_callback(_land)




func leap_arc(fwd_px: float, up: float, dur: float) -> void :
	if dying or still:
		return
	_start_move("jump" if has_anim("jump") else "")
	_move_tw = create_tween()
	_move_tw.tween_method( func(u: float) -> void :
		_hop = sin(u * PI) * up
		_hop_dx = sin(u * PI) * fwd_px
		if u > 0.5 and _move_anim == "jump" and has_anim("fall"):
			_move_anim = "fall"
			sprite.play("fall"), 0.0, 1.0, dur)
	_move_tw.tween_callback(_land)



func duck(dur: float) -> void :
	if dying or still or not has_anim("dodge"):
		return
	_start_move("dodge")
	_move_tw = create_tween()
	_move_tw.tween_interval(dur)
	_move_tw.tween_callback( func() -> void :
		_move_anim = ""
		play("idle"))


func _start_move(anim: String) -> void :
	if _move_tw != null:
		_move_tw.kill()
	if _lunge_tw != null:
		_lunge_tw.kill()
	_lunge = 0.0
	_move_anim = anim if anim != "" else "move"
	if anim != "":
		sprite.play(anim)


func _land() -> void :
	_hop = 0.0
	_rot = 0.0
	_hop_dx = 0.0
	_squash = 1.0
	_puff(1.6)
	if has_anim("land"):
		_move_anim = "land"
		sprite.play("land")
		_move_tw = create_tween()
		_move_tw.tween_interval(0.14)
		_move_tw.tween_callback( func() -> void :
			_move_anim = ""
			play("idle"))
	else:
		_move_anim = ""


func attack() -> void :
	if dying or still:
		return

	if _lunge_tw != null:
		_lunge_tw.kill()
	_lunge_tw = create_tween()

	_lunge_tw.tween_property(self, "_lunge", -2.5, 0.05).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_lunge_tw.parallel().tween_property(self, "_windup", 1.0, 0.05)
	_lunge_tw.tween_property(self, "_lunge", minf(14.0, 6.0 + half_width * 0.18), 0.07).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_lunge_tw.parallel().tween_property(self, "_windup", -0.6, 0.07)
	_lunge_tw.tween_property(self, "_lunge", 0.0, 0.22).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	_lunge_tw.parallel().tween_property(self, "_windup", 0.0, 0.22)
	var anim: = "attack"
	if has_anim("cleave"):
		anim = "cleave"
	elif has_anim("attack1"):
		anim = _pick_attack()
	sprite.stop()
	sprite.play(anim)




func _pick_attack() -> String:
	var cls: String = key.get_file()
	var style: String = weapon_style(_wtype)
	var own: Dictionary = StylePoses.POSES.get(cls, {})
	if _wtype == "" or _wtype == "_none" or _wname == "" and _wtype != "knuckle" or not own.has("attack_%s1" % style):
		_attack_n = (_attack_n % 3) + 1
		return "attack%d" % _attack_n
	_attack_n = (_attack_n % 3) + 1
	var nm: String = "attack_%s%d" % [style, _attack_n]
	var sf: SpriteFrames = sprite.sprite_frames
	if not sf.has_animation(nm):
		var sheet: Texture2D = Art.tex(key + "/bare/x_%s%d" % [style, _attack_n])
		if sheet == null:
			return "attack%d" % _attack_n
		sf.add_animation(nm)
		sf.set_animation_speed(nm, float(StylePoses.FPS.get(str(_attack_n), 18)))
		sf.set_animation_loop(nm, false)
		for i in int(sheet.get_width() / 144):
			var at: = AtlasTexture.new()
			at.atlas = sheet
			at.region = Rect2(i * 144, 0, 144, sheet.get_height())
			sf.add_frame(nm, at)
	return nm


func dash(px: float, out_s: float = 0.08, hold_s: float = 0.12, back_s: float = 0.2) -> void :
	if dying or still:
		return
	if _lunge_tw != null:
		_lunge_tw.kill()
	_lunge_tw = create_tween()
	_lunge_tw.tween_property(self, "_lunge", px, out_s).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_lunge_tw.tween_interval(hold_s)
	_lunge_tw.tween_property(self, "_lunge", 0.0, back_s).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)



func hurt(power: float = 1.0) -> void :
	if dying:
		return
	if _flash != null:
		_flash.kill()

	_flash_v = 0.85 if power <= 1.2 else 1.0
	_set_flash(_flash_v)
	_flash = create_tween()
	_flash.tween_method(_set_flash, _flash_v, 0.0, 0.16 if power <= 1.2 else 0.24).set_ease(Tween.EASE_IN)
	if power > 1.2:
		hitstop(0.07)
	_recoil = minf(_recoil + 4.0 * power, 7.0 * maxf(1.0, power))
	_squash = 1.0
	if has_anim("hurt") and not _busy():
		sprite.play("hurt")


func _set_flash(v: float) -> void :
	_flash_v = v
	if _mat != null:
		_mat.set_shader_parameter("flash", v)




var _lit_a: = 0.0
func light_up(col: Color, strength: float, side: float) -> void :
	if _mat == null or dying:
		return
	if strength <= _lit_a:
		return
	_lit_a = minf(strength, 0.7)
	_mat.set_shader_parameter("light_col", Color(col.r, col.g, col.b, _lit_a))
	_mat.set_shader_parameter("light_side", side)


func hitstop(sec: float) -> void :
	if dying or still:
		return
	_freeze_t = maxf(_freeze_t, sec)
	sprite.speed_scale = 0.0



func set_rim(col: Color) -> void :

	if _mat != null:
		_mat.set_shader_parameter("rim_col", Color(col.r, col.g, col.b, 0.0))


func die(free_after: bool = true) -> void :
	_trait_stop()
	for sid: String in _status_fx:
		if is_instance_valid(_status_fx[sid]):
			_status_fx[sid].stop()
	_status_fx = {}
	if dying:
		return
	dying = true
	if _bar_bg != null:
		_bar_bg.hide()
	if _status_node != null:
		_status_node.hide()
	sprite.stop()
	sprite.play("death")
	sprite.scale = Vector2(_base_scale, _base_scale)
	sprite.position = Vector2(0, - fly)
	sprite.rotation = 0.0
	sprite.skew = 0.0
	_set_flash(0.0)
	if free_after:

		var tw: = create_tween()
		tw.tween_interval(0.5)
		tw.tween_callback(_death_embers)
		if _mat != null:
			tw.tween_method( func(v: float) -> void : _mat.set_shader_parameter("dissolve", v), 0.0, 1.05, 0.6).set_ease(Tween.EASE_IN)
		else:
			tw.tween_property(self, "modulate:a", 0.0, 0.5)
		if _shadow != null:
			tw.parallel().tween_property(_shadow, "modulate:a", 0.0, 0.5)

		if fly > 0.0:
			tw.parallel().tween_property(sprite, "position:y", 0.0, 0.5).set_ease(Tween.EASE_IN)
		tw.tween_callback(queue_free)


func _death_embers() -> void :
	var p: Node = get_parent()
	if p == null or not is_inside_tree():
		return
	var mid: = position + Vector2(0, - minf(height, 120.0) * 0.45)
	Fx.burst(p, mid, Color(1.0, 0.62, 0.25), clampi(int(half_width * 0.5), 6, 18), 55.0, -40.0, 0.9, 2.0)


func revive() -> void :
	dying = false
	modulate.a = 1.0
	if _mat != null:
		_mat.set_shader_parameter("dissolve", 0.0)
	if _shadow != null:
		_shadow.modulate.a = 1.0
	sprite.play("idle")


func _on_anim_finished() -> void :
	if not dying:
		sprite.play("idle")





const SMOOTH_TIME: = 0.11



func _puff(power: float) -> void :
	if not dust or still or fly > 0.0 or not is_inside_tree():
		return
	var p: Node = get_parent()
	if p == null:
		return
	var back: float = - face * half_width * 0.4
	Fx.smoke(p, position + Vector2(back, -2), Color(0.62, 0.56, 0.5, 0.42 * minf(power, 1.5)), int(2 + power * 2), 8.0 + 6.0 * power, 6.0 + 5.0 * power, 0.45, 0.45 + 0.15 * power)


func _process(delta: float) -> void :
	if _lit_a > 0.0 and _mat != null:
		_lit_a *= exp( - delta * 7.0)
		if _lit_a < 0.005:
			_lit_a = 0.0
		var lc: Color = _mat.get_shader_parameter("light_col")
		_mat.set_shader_parameter("light_col", Color(lc.r, lc.g, lc.b, _lit_a))
	if dying or still:
		return
	if _freeze_t > 0.0:
		_freeze_t -= delta
		if _freeze_t > 0.0:
			return
		sprite.speed_scale = 1.0
	_t += delta
	var before: = position.x
	var omega: = 2.0 / maxf(0.02, smooth_t)
	var x: = omega * delta
	var k: = 1.0 / (1.0 + x + 0.48 * x * x + 0.235 * x * x * x)
	var change: = position.x - target_x
	var temp: = (vel + omega * change) * delta
	vel = (vel - omega * temp) * k
	position.x = target_x + (change + temp) * k
	if absf(position.x - target_x) < 0.05 and absf(vel) < 1.0:
		position.x = target_x
		vel = 0.0
	if delta > 0.0:
		vel = (position.x - before) / delta
	if follow_y:
		position.y = move_toward(position.y, target_y, delta * 60.0)

	var a: = String(sprite.animation)
	if pace:
		sprite.speed_scale = clampf(absf(vel) / maxf(40.0, speed), 0.6, 1.8) if (a == "run" or a == "walk") else 1.0
	_recoil = move_toward(_recoil, 0.0, delta * 40.0)
	_squash = move_toward(_squash, 0.0, delta * 7.0)
	var breathe: = sin(_t * 2.6) * 0.012
	var sq: = _squash * _squash * 0.07 + _windup * 0.035
	sprite.scale = Vector2(_base_scale * (1.0 - breathe * 0.6 + sq), _base_scale * (1.0 + breathe - sq))

	var run_lean: float = clampf(vel / 900.0, -0.14, 0.14)
	if not pace and a == "run":
		run_lean = 0.07 * face
	elif not (a == "run" or a == "walk"):
		run_lean *= 0.3
	_lean = lerpf(_lean, run_lean - _recoil * face * 0.012, minf(1.0, delta * 10.0))
	sprite.skew = - _lean if _rot == 0.0 else 0.0


	if step_sound != "" and a == "run" and (absf(vel) > 40.0 or not pace) and Sfx.inst != null and Sfx.inst.music_mode == "game" and is_visible_in_tree():
		var fr: int = sprite.frame
		if fr != _step_fr:
			_step_fr = fr
			var fc: int = sprite.sprite_frames.get_frame_count("run") if sprite.sprite_frames != null else 0
			if fc > 0 and (fr == 0 or fr == fc / 2):
				Sfx.play(step_sound, 0.07)
	if a == "run" and (absf(vel) > 60.0 or not pace):
		_dust_t -= delta
		if _dust_t <= 0.0:
			_dust_t = 0.32 + randf() * 0.12
			_puff(0.6)

	if _shadow != null:
		var lift: float = clampf(_hop / maxf(30.0, height), 0.0, 1.0)
		_shadow.scale = Vector2(1.0 - lift * 0.5 + _squash * 0.08, 1.0 - lift * 0.4)
		_shadow.self_modulate.a = 1.0 - lift * 0.6
	if spin:

		_spin_a += delta * 17.0
		var c: = cos(_spin_a)
		sprite.scale.x *= (signf(c) if c != 0.0 else 1.0) * maxf(0.18, absf(c))
	elif _spin_a != 0.0:
		_spin_a = 0.0
	var hover: = sin(_t * 3.1) * 3.0 if fly > 0.0 else 0.0
	var pos: = Vector2((_lunge - _recoil + _hop_dx) * face, - fly + hover - _hop)
	if _rot != 0.0:

		var pv: = Vector2(0, - height * 0.5)
		pos += pv - pv.rotated(_rot)
	sprite.rotation = _rot
	sprite.position = pos
