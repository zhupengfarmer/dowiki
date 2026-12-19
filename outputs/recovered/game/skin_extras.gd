class_name SkinExtras
extends Node2D























const FX_COL: = {
	"feathers": [Color(1.0, 0.16, 0.22), Color(1.0, 0.72, 0.62)], 
	"shards": [Color(0.68, 0.3, 1.0), Color(0.95, 0.88, 1.0)], 
	"blades": [Color(1.0, 0.1, 0.16), Color(1.0, 0.82, 0.8)], 
	"stones": [Color(1.0, 0.45, 0.1), Color(1.0, 0.86, 0.5)], 
	"wings": [Color(1.0, 0.35, 0.05), Color(1.0, 0.9, 0.4)], 
	"dragon": [Color(1.0, 0.32, 0.06), Color(1.0, 0.85, 0.5)], 
	"frost": [Color(0.4, 0.75, 1.0), Color(0.9, 0.97, 1.0)], 
	"thorn": [Color(0.42, 0.92, 0.3), Color(0.86, 1.0, 0.7)], 
	"fox": [Color(0.55, 0.3, 1.0), Color(0.92, 0.85, 1.0)], 
	"tiger": [Color(1.0, 0.55, 0.12), Color(1.0, 0.95, 0.75)], 
	"prism": [Color(0.8, 0.8, 1.0), Color(1.0, 1.0, 1.0)], 
	"gilded": [Color(1.0, 0.76, 0.24), Color(1.0, 0.97, 0.82)], 
}


const ELEM: = [[Color(1.0, 0.38, 0.06), Color(1.0, 0.9, 0.45)], [Color(0.12, 0.5, 1.0), Color(0.7, 0.95, 1.0)], 
	[Color(0.45, 0.78, 0.18), Color(0.88, 1.0, 0.55)], [Color(0.7, 0.92, 1.0), Color(1.0, 1.0, 1.0)]]

var hero: Node2D
var spr: AnimatedSprite2D
var kind: = ""
var col: = Color(1, 0.3, 0.2)
var col2: = Color(1, 0.8, 0.5)
var t: = 0.0
var back: Node2D
var back_add: Node2D
var front_add: Node2D
var parts: Array = []
var _cache: = {}
var _spawn: = 0.0
var _rng: = RandomNumberGenerator.new()
var _box: = Rect2()
var _head: = Vector2.ZERO
var _face: = Vector2.ZERO
var _dir: = 1.0
var _ghosts: Array = []
var _mist: Array = []
var _gh_t: = 0.0
var _spin: = [0.0, 0.0]
var _spin_next: = 2.5
var _wings: ColorRect
var _dr: Array[ColorRect] = []
var _dr_h: = 0.0
var _dr_cx: = 0.0
var _dr_foot: = 0.0
var _dr_dir: = 1.0
var _prints: Array = []
var _step_t: = 0.0
var _step_side: = 1.0
var _atk_key: = ""
var _eyes_db: = {}
var _eye_tr: Array = [[], []]
var _floor: = 1.0
var _fr: ColorRect


func setup(h: Node2D, fx: String, c1: Color, c2: Color) -> void :
	hero = h
	spr = h.get("sprite")
	kind = fx
	col = c1
	col2 = c2
	_rng.randomize()
	var add: = CanvasItemMaterial.new()
	add.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	back = Node2D.new()
	back.draw.connect(_draw_back)
	h.add_child(back)
	h.move_child(back, 0)
	back_add = Node2D.new()
	back_add.material = add
	back_add.draw.connect(_draw_back_add)
	h.add_child(back_add)
	h.move_child(back_add, 1)
	if fx == "dragon":
		var ep: = "res://assets/%s/eyes.json" % str(h.get("key"))
		if FileAccess.file_exists(ep):
			var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(ep))
			if parsed is Dictionary:
				_eyes_db = parsed

		var am: Variant = h.get("_mat")
		if am is ShaderMaterial:
			(am as ShaderMaterial).set_shader_parameter("lava", 1.0)
		for i in 3:
			var cr: = ColorRect.new()
			cr.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var dm: = ShaderMaterial.new()
			dm.shader = load("res://game/skin_heat.gdshader" if i == 2 else "res://game/skin_dragon_aura.gdshader")
			if i < 2:
				dm.set_shader_parameter("layer", i)
			cr.material = dm
			h.add_child(cr)
			if i == 0:
				h.move_child(cr, 0)
			_dr.append(cr)

		for part: Array in [["dragon_wings", 0], ["dragon_tail", 1], ["dragon_wings", 0]]:
			var pr: = ColorRect.new()
			pr.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var pm: = ShaderMaterial.new()
			pm.shader = load("res://game/skin_fire_part.gdshader")
			var tx: Texture2D = load("res://assets/skins/dragon/fx/%s.png" % part[0])
			pm.set_shader_parameter("tex", tx)
			pm.set_shader_parameter("img", Vector2(tx.get_size()))
			pm.set_shader_parameter("mode", part[1])
			pm.set_shader_parameter("root", Vector2(505, 255) if int(part[1]) == 0 else Vector2(405, 95))
			pr.material = pm
			h.add_child(pr)
			h.move_child(pr, 0)
			_dr.append(pr)
	if fx == "gilded":
		var gm: Variant = h.get("_mat")
		if gm is ShaderMaterial:
			(gm as ShaderMaterial).set_shader_parameter("gilt", 1.0)
	if fx in ["frost", "thorn", "fox", "tiger", "prism", "gilded"]:
		var ep2: = "res://assets/%s/eyes.json" % str(h.get("key"))
		if FileAccess.file_exists(ep2):
			var parsed2: Variant = JSON.parse_string(FileAccess.get_file_as_string(ep2))
			if parsed2 is Dictionary:
				_eyes_db = parsed2
		_fr = ColorRect.new()
		_fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var fm: = ShaderMaterial.new()
		fm.shader = load({"thorn": "res://game/skin_thorn_floor.gdshader", "fox": "res://game/skin_fox_floor.gdshader", "tiger": "res://game/skin_tiger_floor.gdshader", "prism": "res://game/skin_prism_floor.gdshader", "gilded": "res://game/skin_gilded_floor.gdshader"}.get(fx, "res://game/skin_frost_floor.gdshader"))
		_fr.material = fm
		h.add_child(_fr)
		h.move_child(_fr, 0)
	if fx == "wings":
		_wings = ColorRect.new()
		_wings.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var sm: = ShaderMaterial.new()
		sm.shader = load("res://game/skin_wings.gdshader")
		_wings.material = sm
		h.add_child(_wings)
		h.move_child(_wings, 0)
	front_add = Node2D.new()
	front_add.material = add
	front_add.draw.connect(_draw_front_add)
	add_child(front_add)


func _exit_tree() -> void :
	if (kind == "frost" or kind == "thorn") and is_instance_valid(hero):
		var wsf: Variant = hero.get("weapon_spr")
		if wsf is Sprite2D and is_instance_valid(wsf) and (wsf as Sprite2D).material != null and (wsf as Sprite2D).material in [_ice_mat, _wood_mat]:
			(wsf as Sprite2D).material = null
			(wsf as Sprite2D).use_parent_material = true
	if kind == "dragon" and is_instance_valid(hero):
		var ws: Variant = hero.get("weapon_spr")
		if ws is Sprite2D and is_instance_valid(ws) and (ws as Sprite2D).material == _blade_mat:
			(ws as Sprite2D).material = null
			(ws as Sprite2D).use_parent_material = true
		var am: Variant = hero.get("_mat")
		if am is ShaderMaterial:
			(am as ShaderMaterial).set_shader_parameter("lava", 0.0)
	if kind == "gilded" and is_instance_valid(hero):
		var gm2: Variant = hero.get("_mat")
		if gm2 is ShaderMaterial:
			(gm2 as ShaderMaterial).set_shader_parameter("gilt", 0.0)
	for n: Node in [back, back_add, _wings, _fr] + _dr:
		if is_instance_valid(n):
			n.queue_free()



func _info(tex: Texture2D) -> Array:
	if _cache.has(tex):
		return _cache[tex]
	var img: Image = tex.get_image()
	var r: = Rect2(Vector2.ZERO, Vector2(tex.get_size()))
	var head: = r.get_center()
	var face: = head
	if img != null:
		if img.is_compressed():
			img.decompress()
		var k: float = img.get_width() / maxf(1.0, float(tex.get_width()))
		var u: Rect2i = img.get_used_rect()
		var sx: = 0.0
		var n: = 0
		for y in range(u.position.y, mini(u.position.y + maxi(2, int(u.size.y * 0.12)), img.get_height())):
			for x in range(u.position.x, u.end.x):
				if img.get_pixel(x, y).a > 0.5:
					sx += x
					n += 1
		r = Rect2(Vector2(u.position) / k, Vector2(u.size) / k)
		head = Vector2((sx / maxf(1.0, n)) / k, (u.position.y + u.size.y * 0.1) / k)
		if kind == "feathers":

			var hy: = -1
			var y_end: int = mini(u.position.y + int(u.size.y * 0.35), img.get_height())
			for y in range(u.position.y, y_end):
				for x in range(u.position.x, u.end.x):
					var c: Color = img.get_pixel(x, y)
					if c.a > 0.5 and c.s > 0.5 and c.v > 0.25 and (c.h < 0.04 or c.h > 0.94):
						hy = y
						break
				if hy >= 0:
					break
			if hy >= 0:
				var fx: = 0.0
				var fn: = 0
				for y in range(hy, mini(hy + int(u.size.y * 0.05) + 1, y_end)):
					for x in range(u.position.x, u.end.x):
						var c: Color = img.get_pixel(x, y)
						if c.a > 0.5 and c.s > 0.5 and c.v > 0.25 and (c.h < 0.04 or c.h > 0.94):
							fx += x
							fn += 1
				face = Vector2(fx / maxf(1, fn), hy) / k
	_cache[tex] = [r, head, face]
	return _cache[tex]


func _hp(tex: Texture2D, p: Vector2) -> Vector2:
	var lp: Vector2 = p
	if spr.centered:
		lp -= Vector2(tex.get_size()) * 0.5
	lp += spr.offset
	if spr.flip_h:
		lp.x = - lp.x
	return hero.to_local(spr.get_global_transform() * lp)


func _process(delta: float) -> void :
	if hero == null or not is_instance_valid(hero) or spr == null or spr.sprite_frames == null:
		return
	if not spr.sprite_frames.has_animation(spr.animation):
		return
	t += delta
	var tex: Texture2D = spr.sprite_frames.get_frame_texture(spr.animation, spr.frame)
	if tex == null:
		return
	var inf: Array = _info(tex)
	var a: Vector2 = _hp(tex, inf[0].position)
	var b: Vector2 = _hp(tex, inf[0].end)
	_box = Rect2(Vector2(minf(a.x, b.x), minf(a.y, b.y)), (b - a).abs())
	_head = _hp(tex, inf[1])
	_face = _hp(tex, inf[2])
	_dir = -1.0 if spr.flip_h else 1.0
	_spawn += delta
	var rate: float = {"feathers": 0.55, "shards": 0.09, "blades": 0.07, "stones": 0.1, "wings": 0.05, "dragon": 0.025, "frost": 0.04, "thorn": 0.05, "fox": 0.05, "tiger": 0.035, "prism": 0.035, "gilded": 0.03}.get(kind, 0.2)
	while _spawn > rate:
		_spawn -= rate
		_emit()
	for p: Array in parts:
		p[2] = float(p[2]) + delta
		p[0] = p[0] + p[1] * delta
		p[5] = float(p[5]) + delta * 2.0
	parts = parts.filter( func(p: Array) -> bool: return float(p[2]) < float(p[3]))
	position = Vector2.ZERO
	if kind == "blades":
		_blades_step(delta, tex)
	if _wings != null:
		var hh: float = _box.size.y
		var sp: float = hh * 1.15
		var sh: = _shoulder()
		var r: = Rect2(sh - Vector2(sp * 1.3, sp * 1.2), Vector2(sp * 2.6, sp * 1.8))
		_wings.position = r.position
		_wings.size = r.size
		var sm: ShaderMaterial = _wings.material
		sm.set_shader_parameter("rect_px", r.size)
		sm.set_shader_parameter("shoulder", sh - r.position)
		sm.set_shader_parameter("back_dir", - _dir)
		sm.set_shader_parameter("span", sp)
		sm.set_shader_parameter("t", t)
	if not _dr.is_empty():
		_dragon_step(delta)
		_dragon_fx(delta)
	if _fr != null:
		if kind == "thorn":
			_thorn_step(delta)
		elif kind == "fox":
			_fox_step(delta)
		elif kind == "tiger":
			_tiger_step(delta)
		elif kind == "prism":
			_prism_step(delta)
		elif kind == "gilded":
			_gilded_step(delta)
		else:
			_frost_step(delta)
	queue_redraw()
	for n: CanvasItem in [back, back_add, front_add]:
		n.queue_redraw()



var _blade_mat: ShaderMaterial


func _dragon_fx(delta: float) -> void :

	var ws: Variant = hero.get("weapon_spr")
	if _blade_mat == null:
		_blade_mat = ShaderMaterial.new()
		_blade_mat.shader = load("res://game/skin_fire_blade.gdshader")
	if ws is Sprite2D and is_instance_valid(ws) and (ws as Sprite2D).material != _blade_mat:
		(ws as Sprite2D).use_parent_material = false
		(ws as Sprite2D).material = _blade_mat
	var h: float = _dr_h if _dr_h > 0.0 else _box.size.y
	var an: = str(spr.animation)
	var running: bool = an in ["run", "walk"]

	for fp: Array in _prints:
		fp[1] = float(fp[1]) + delta
		if running:
			fp[0] = fp[0] + Vector2( - _dir * 150.0 * delta, 0.0)
	_prints = _prints.filter( func(fp: Array) -> bool: return float(fp[1]) < 2.4)
	_floor = move_toward(_floor, 0.0 if running else 1.0, delta * 1.5)

	var eyes: Array = _eye_now()
	for j in 2:
		var tr: Array = _eye_tr[j]
		for tp: Array in tr:
			tp[1] = float(tp[1]) + delta
			tp[0] = tp[0] + Vector2( - _dir * (h * 0.35 + (45.0 if running else 0.0)), - h * 0.45) * delta
		_eye_tr[j] = tr.filter( func(tp: Array) -> bool: return float(tp[1]) < 0.42)
		if j < eyes.size():
			(_eye_tr[j] as Array).append([eyes[j], 0.0])

	(_dr[0].material as ShaderMaterial).set_shader_parameter("power", _floor)
	if running:
		_step_t += delta
		if _step_t > 0.2:
			_step_t = 0.0
			_step_side = - _step_side
			_prints.append([Vector2(_dr_cx + _dir * h * (0.05 + 0.06 * _step_side), _dr_foot - h * 0.01), 0.0])

	if an.begins_with("attack") or an.begins_with("x_"):
		var key: = "%s:%d" % [an, spr.frame]
		if key != _atk_key:
			_atk_key = key
			var n: int = maxi(1, spr.sprite_frames.get_frame_count(an))
			var k: float = float(spr.frame) / float(n)
			var c: = Vector2(_dr_cx, _dr_foot - h * 0.5)
			for i in 10:
				var ang: float = lerpf(-1.3, 0.9, k + _rng.randf() * 0.25)
				var dv: = Vector2(cos(ang) * _dir, sin(ang))
				var p: Vector2 = c + dv * h * _rng.randf_range(0.35, 0.6)
				parts.append([p, dv * _rng.randf_range(20, 60) + Vector2(0, -20), 0.0, _rng.randf_range(0.25, 0.5), h * _rng.randf_range(0.02, 0.035), 0.0, 
					Color(1.0, 0.35, 0.05), Color(1.0, 0.8, 0.4)])
			if spr.frame == int(n * 0.6):
				var hit: = c + Vector2(_dir * h * 0.6, 0.0)
				for i in 18:
					var a2: float = _rng.randf() * TAU
					parts.append([hit, Vector2(cos(a2), sin(a2) * 0.7) * _rng.randf_range(40, 110), 0.0, _rng.randf_range(0.3, 0.6), h * _rng.randf_range(0.015, 0.03), 0.0, 
						Color(1.0, 0.4, 0.06), Color(1.0, 0.9, 0.55)])
				_prints.append([hit, -0.6])
	else:
		_atk_key = ""



func _eye_now() -> Array:
	if _eyes_db.is_empty():
		return []
	var an: = str(spr.animation)
	var bare: bool = str(hero.get("_wname")) != ""
	var list: Variant = _eyes_db.get(("bare/" + an) if bare else an, _eyes_db.get(an))
	if not (list is Array) or spr.frame >= (list as Array).size() or not (list[spr.frame] is Array):
		return []
	var tex: Texture2D = spr.sprite_frames.get_frame_texture(spr.animation, spr.frame)
	var sz: = Vector2(tex.get_size())
	var out: Array = []
	for e: Variant in list[spr.frame]:
		out.append(_hp(tex, Vector2(float(e[0]) * sz.x, float(e[1]) * sz.y)))
	return out



func _dragon_step(delta: float) -> void :
	var k: float = 1.0 - exp( - delta * 6.0)
	if _dr_h <= 0.0:
		_dr_h = _box.size.y
		_dr_cx = _head.x
		_dr_foot = _box.end.y
	_dr_h = lerpf(_dr_h, clampf(_box.size.y, _dr_h * 0.8, _dr_h * 1.2), k * 0.3)
	_dr_cx = lerpf(_dr_cx, _head.x, k)
	_dr_foot = lerpf(_dr_foot, _box.end.y, k)
	_dr_dir = lerpf(_dr_dir, _dir, k)
	var h: float = _dr_h
	var dir: float = signf(_dr_dir) if absf(_dr_dir) > 0.01 else 1.0
	var r: = Rect2(_dr_cx - h * 1.9, _dr_foot - h * 2.05, h * 3.8, h * 2.35)
	var pts: = PackedVector2Array()
	var dep: = PackedFloat32Array()
	var n: = 28
	var bob: float = sin(t * 1.3) * h * 0.03
	var neck0: = 0.74
	var c0: = Vector2.ZERO
	var d0: = 0.0
	var hp: = Vector2(_dr_cx + dir * h * 0.42, _dr_foot - h * 1.5 + bob)
	var fwd: = Vector2(dir, 0.18 + sin(t * 0.9) * 0.08).normalized()
	var head_s: float = h * 0.4
	var hback: = hp - fwd * head_s * 0.35
	for i in n:
		var sv: float = float(i) / float(n - 1)
		var th: float = sv * PI * 2.4 + t * 0.85
		var rr: float = h * (0.48 - 0.12 * sv)
		var p: = Vector2(_dr_cx + rr * cos(th), _dr_foot - h * 0.04 - sv * h * 1.0 + sin(t * 1.3 + sv * 6.0) * h * 0.025)
		var dp: float = sin(th)
		if sv >= neck0:
			if c0 == Vector2.ZERO:
				c0 = p
				d0 = dp
			var u: float = (sv - neck0) / (1.0 - neck0)
			var ctrl: = Vector2(_dr_cx - dir * h * 0.45, _dr_foot - h * 1.75 + bob)
			p = c0.lerp(ctrl, u).lerp(ctrl.lerp(hback, u), u)
			dp = lerpf(d0, 1.0, smoothstep(0.0, 0.5, u))
		pts.append(p - r.position)
		dep.append(dp)

	var cyc: float = fposmod(t, 7.0)
	var br: float = smoothstep(5.4, 5.7, cyc) * (1.0 - smoothstep(6.6, 7.0, cyc))
	var jaw: float = smoothstep(5.1, 5.5, cyc) * (1.0 - smoothstep(6.7, 7.0, cyc))
	var sh: = _shoulder()
	for i in 2:
		var cr: ColorRect = _dr[i]
		cr.position = r.position
		cr.size = r.size
		var sm: ShaderMaterial = cr.material
		sm.set_shader_parameter("rect_px", r.size)
		sm.set_shader_parameter("pts", pts)
		sm.set_shader_parameter("dep", dep)
		sm.set_shader_parameter("body_w", h * 0.1)
		sm.set_shader_parameter("head", hp - r.position)
		sm.set_shader_parameter("head_dir", fwd)
		sm.set_shader_parameter("head_s", head_s)
		sm.set_shader_parameter("jaw", jaw)
		sm.set_shader_parameter("breath", br)
		sm.set_shader_parameter("foot", Vector2(_dr_cx, _dr_foot) - r.position)
		sm.set_shader_parameter("hh", h)
		sm.set_shader_parameter("shoulder", sh - r.position)
		sm.set_shader_parameter("span", h * 1.0)
		sm.set_shader_parameter("back_dir", - dir)
		sm.set_shader_parameter("t", t)

	var hip: = Vector2(_dr_cx - dir * h * 0.1, _dr_foot - h * 0.36)

	for i in 3:
		var pr: ColorRect = _dr[3 + i]
		var pm: ShaderMaterial = pr.material
		var isz: Vector2 = pm.get_shader_parameter("img")
		var rt: Vector2 = pm.get_shader_parameter("root")
		var sc: float = [h * 0.82 / isz.y, h * 1.25 / isz.x, h * 0.68 / isz.y][i]
		var mg: = 0.15
		var full: Vector2 = isz * sc / (1.0 - 2.0 * mg)
		var rx: float = rt.x if dir > 0.0 else isz.x - rt.x
		var at: Vector2 = [sh, hip, sh + Vector2(dir * h * 0.08, - h * 0.06)][i]
		pr.size = full
		pr.position = at - (Vector2(rx, rt.y) * sc + full * mg)
		pm.set_shader_parameter("t", t)
		pm.set_shader_parameter("flip", 0.0 if dir > 0.0 else 1.0)
		pm.set_shader_parameter("power", [1.0, 1.6, 0.55][i])
		pm.set_shader_parameter("phase", -0.5 if i == 2 else 0.0)
		pm.set_shader_parameter("tint", Vector3(1.0, 0.7, 0.55) if i == 2 else Vector3.ONE)
		pr.visible = OS.get_environment("DK_PART") == "" or OS.get_environment("DK_PART") == str(i)
	_dr[1].visible = false
	var ht: ColorRect = _dr[2]

	ht.visible = false
	ht.position = Vector2(_dr_cx - h * 0.9, _dr_foot - h * 1.5)
	ht.size = Vector2(h * 1.8, h * 1.55)
	var hm: ShaderMaterial = ht.material
	hm.set_shader_parameter("t", t)
	hm.set_shader_parameter("strength", h * 0.035)


func _emit() -> void :
	var h: float = _box.size.y
	match kind:
		"feathers":
			var p: = _face + Vector2( - _dir * _rng.randf_range(h * 0.02, h * 0.25), - _rng.randf_range(h * 0.0, h * 0.28))
			parts.append([p, Vector2( - _dir * _rng.randf_range(4, 14), _rng.randf_range(10, 22)), 0.0, _rng.randf_range(1.2, 2.0), h * 0.05, _rng.randf() * TAU])
		"wings":
			var p: = _shoulder() + Vector2( - _dir * _rng.randf_range(0, h * 0.5), - _rng.randf_range(0, h * 0.5))
			var ec: Array = ELEM[_rng.randi_range(0, 3)]
			parts.append([p, Vector2( - _dir * _rng.randf_range(4, 16), - _rng.randf_range(20, 45)), 0.0, _rng.randf_range(0.4, 0.9), h * 0.015, 0.0, ec[0], ec[1]])
		"dragon":

			var p: = _shoulder() + Vector2( - _dir * _rng.randf_range( - h * 0.1, h * 0.9), - _rng.randf_range( - h * 0.4, h * 0.6))

			var roll: float = _rng.randf()
			if roll < 0.25:
				p = _head + Vector2(_rng.randf_range( - h * 0.07, h * 0.07), _rng.randf_range(h * 0.02, h * 0.16))
			elif roll < 0.45:

				var cp: = Vector2(_head.x - _dir * h * _rng.randf_range(0.12, 0.3), _box.position.y + h * _rng.randf_range(0.3, 0.8))
				parts.append([cp, Vector2( - _dir * _rng.randf_range(4, 14), _rng.randf_range(8, 26)), 0.0, _rng.randf_range(0.5, 1.0), h * 0.01, 0.0, 
					Color(1.0, 0.22, 0.03), Color(1.0, 0.6, 0.2)])
				return
			var hot: bool = _rng.randf() < 0.35
			parts.append([p, Vector2( - _dir * _rng.randf_range(2, 10), - _rng.randf_range(18, 40)), 0.0, _rng.randf_range(0.6, 1.3), h * (0.012 if hot else 0.009), 0.0, 
				Color(1.0, 0.3, 0.05), Color(1.0, 0.85, 0.5) if hot else Color(1.0, 0.5, 0.15)])
		"frost":
			var roll: float = _rng.randf()
			if roll < 0.45:

				var sp: = Vector2(_rng.randf_range(_box.position.x - h * 0.5, _box.end.x + h * 0.5), _box.position.y - _rng.randf_range(0.0, h * 0.35))
				var big: bool = _rng.randf() < 0.2
				parts.append([sp, Vector2(_rng.randf_range(-6, 6), _rng.randf_range(14, 26)), 0.0, _rng.randf_range(1.6, 2.6), h * (0.012 if big else 0.007), 0.0, 
					Color(0.75, 0.9, 1.0), Color(1.0, 1.0, 1.0)])
			elif roll < 0.8:

				var mp: = Vector2(_rng.randf_range(_box.position.x - h * 0.3, _box.end.x + h * 0.3), _box.end.y - _rng.randf_range(0.0, h * 0.05))
				parts.append([mp, Vector2(_rng.randf_range(-4, 4), - _rng.randf_range(18, 34)), 0.0, _rng.randf_range(0.9, 1.6), h * 0.008, 0.0, 
					Color(0.4, 0.75, 1.0), Color(0.88, 0.97, 1.0)])
			else:

				var gp: Vector2 = (_shoulder() if _rng.randf() < 0.5 else _head) + Vector2(_rng.randf_range( - h * 0.14, h * 0.14), _rng.randf_range( - h * 0.1, h * 0.06))
				parts.append([gp, Vector2(0, -4), 0.0, _rng.randf_range(0.3, 0.55), h * 0.01, 0.0, Color(0.55, 0.85, 1.0), Color(1.0, 1.0, 1.0)])
		"thorn":
			_thorn_emit(h)
		"fox":
			_fox_emit(h)
		"tiger":
			_tiger_emit(h)
		"prism":
			_prism_emit(h)
		"gilded":
			_gilded_emit(h)
		"stones":
			var p: = Vector2(_rng.randf_range(_box.position.x, _box.end.x), _box.end.y - _rng.randf_range(0, h * 0.4))
			parts.append([p, Vector2(_rng.randf_range(-6, 6), - _rng.randf_range(15, 35)), 0.0, _rng.randf_range(0.5, 1.0), h * 0.014, 0.0])
		_:
			var p: = Vector2(_rng.randf_range(_box.position.x - h * 0.2, _box.end.x + h * 0.2), _rng.randf_range(_box.position.y, _box.end.y))
			parts.append([p, Vector2(_rng.randf_range(-5, 5), - _rng.randf_range(6, 18)), 0.0, _rng.randf_range(0.6, 1.2), h * 0.012, 0.0])




func _crest(i: int) -> Array:
	var h: float = _box.size.y
	var root: = _face + Vector2( - _dir * h * (0.02 + i * 0.025), h * (0.045 + i * 0.01))
	var ang: float = - PI * 0.5 - _dir * (0.1 + i * 0.27) + sin(t * 2.2 + i * 1.3) * 0.04
	return [root, ang, h * (0.3 - i * 0.04)]



func _shoulder() -> Vector2:
	return Vector2(_head.x - _dir * _box.size.x * 0.18, _box.position.y + _box.size.y * 0.3)


func _soft(ci: CanvasItem, p: Vector2, r: float, c: Color) -> void :
	for i in 6:
		ci.draw_circle(p, r * (1.0 - i / 6.0), Color(c.r, c.g, c.b, c.a * 0.22))



func _xf(pts: PackedVector2Array, at: Vector2, ang: float, s: Vector2 = Vector2.ONE) -> PackedVector2Array:
	var out: = PackedVector2Array()
	for p: Vector2 in pts:
		out.append(at + (p * s).rotated(ang))
	return out



const FEATHER_TEX: = preload("res://assets/fx/skin/feather.png")
const FEATHER_GLOW: = preload("res://assets/fx/skin/feather_glow.png")


func _feather_tex(ci: CanvasItem, root: Vector2, ang: float, ln: float, a: float, glow: bool) -> void :
	var sc: float = ln / 480.0
	ci.draw_set_transform(root, ang, Vector2(sc, sc * _dir))
	if glow:
		ci.draw_texture(FEATHER_GLOW, Vector2(-40, -106), Color(1, 1, 1, a))
	else:
		ci.draw_texture(FEATHER_TEX, Vector2(0, -66), Color(1, 1, 1, a))
	ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _feather(ci: CanvasItem, root: Vector2, ang: float, ln: float, wd: float, c: Color, glow: bool, dk: float = 0.55, ga: float = 1.0) -> void :

	var pts: = PackedVector2Array([Vector2(0, 0), Vector2(ln * 0.3, - wd * 0.55), Vector2(ln * 0.75, - wd * 0.45), Vector2(ln, 0), Vector2(ln * 0.75, wd * 0.4), Vector2(ln * 0.3, wd * 0.5)])
	var poly: = _xf(pts, root, ang)
	if glow:
		UITheme.poly(ci, _xf(pts, root, ang, Vector2(1.12, 1.6)), Color(c, 0.22 * ga))
		UITheme.poly(ci, poly, Color(c, 0.42 * ga))
		ci.draw_line(root + Vector2(ln * 0.1, 0).rotated(ang), root + Vector2(ln * 0.85, 0).rotated(ang), Color(col2, 0.4 * ga), maxf(1.0, wd * 0.08), true)
	else:
		UITheme.poly(ci, poly, c.darkened(dk))
		ci.draw_polyline(poly + PackedVector2Array([poly[0]]), Color(0, 0, 0, 0.8), 1.0, true)


func _blade(ci: CanvasItem, mid: Vector2, ang: float, ln: float, glow: bool) -> void :
	var w: float = ln * 0.09
	var blade: = PackedVector2Array([Vector2( - ln * 0.2, - w * 0.5), Vector2(ln * 0.55, - w * 0.5), Vector2(ln * 0.8, 0), Vector2(ln * 0.55, w * 0.5), Vector2( - ln * 0.2, w * 0.5)])
	var guard: = PackedVector2Array([Vector2( - ln * 0.24, - w * 1.6), Vector2( - ln * 0.2, - w * 1.6), Vector2( - ln * 0.2, w * 1.6), Vector2( - ln * 0.24, w * 1.6)])
	var grip: = PackedVector2Array([Vector2( - ln * 0.45, - w * 0.4), Vector2( - ln * 0.24, - w * 0.4), Vector2( - ln * 0.24, w * 0.4), Vector2( - ln * 0.45, w * 0.4)])
	if glow:
		UITheme.poly(ci, _xf(blade, mid, ang, Vector2(1.08, 3.0)), Color(col, 0.25))
		UITheme.poly(ci, _xf(blade, mid, ang), Color(col, 0.6))
		ci.draw_line(mid + Vector2( - ln * 0.15, 0).rotated(ang), mid + Vector2(ln * 0.72, 0).rotated(ang), Color(col2, 0.95), maxf(1.0, w * 0.35), true)
	else:
		UITheme.poly(ci, _xf(grip, mid, ang), Color(0.12, 0.08, 0.08))
		UITheme.poly(ci, _xf(guard, mid, ang), Color(0.35, 0.3, 0.32))
		UITheme.poly(ci, _xf(blade, mid, ang), Color(0.16, 0.12, 0.16))


func _shard(ci: CanvasItem, p: Vector2, s: float, ang: float, a: float) -> void :
	var pts: = PackedVector2Array([Vector2(0, - s), Vector2(s * 0.42, 0), Vector2(0, s * 0.9), Vector2( - s * 0.42, 0)])
	_soft(ci, p, s * 1.4, Color(col, 0.35 * a))
	UITheme.poly(ci, _xf(pts, p, ang), Color(col, 0.75 * a))
	UITheme.poly(ci, _xf(pts, p, ang, Vector2(0.45, 0.55)), Color(col2, 0.95 * a))



const EMBER_STONE: = preload("res://assets/fx/skin/ember_stone.png")


func _stone_c() -> Vector2:
	return Vector2(_box.get_center().x, _box.position.y + _box.size.y * 0.5)


func _stone(ci: CanvasItem, p: Vector2, s: float, ang: float, shade: float) -> void :
	var sc: float = s * 2.0 / 128.0
	ci.draw_set_transform(p, ang, Vector2(sc, sc))
	ci.draw_texture(EMBER_STONE, Vector2(-64, -64), Color(shade, shade, shade, 1.0))
	ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)




func _halo_c() -> Vector2:
	return Vector2(_head.x - _dir * _box.size.y * 0.02, _box.position.y + _box.size.y * 0.085)


func _halo_ring(ci: CanvasItem, front: bool) -> void :
	var h: float = _box.size.y
	var c: = _halo_c()
	var pts: = PackedVector2Array()
	for k in 25:
		var an: float = (0.0 if front else PI) + k * PI / 24.0
		pts.append(c + Vector2(cos(an) * h * 0.21, sin(an) * h * 0.05))
	var pul: float = 0.8 + 0.2 * sin(t * 2.4)
	ci.draw_polyline(pts, Color(col, 0.18 * pul), h * 0.03, true)
	ci.draw_polyline(pts, Color(col, 0.55 * pul), maxf(1.0, h * 0.01), true)


func _orbit(i: int, n: int, c: Vector2, rx: float, ry: float, speed: float) -> Array:
	var an: float = t * speed + i * TAU / n
	return [c + Vector2(cos(an) * rx, sin(an) * ry), sin(an) > 0.0, an]


func _draw_back() -> void :
	if _box.size.y <= 0.0:
		return
	var h: float = _box.size.y
	if kind == "thorn":
		_thorn_grass(back)
		_snake_draw(back, false)
	if kind == "fox":
		_tails_draw(back)
	if kind == "tiger":
		_tails_draw(back, "tiger", "tail")
	if kind == "prism":
		_orbs_draw(back, false)
	match kind:
		"blades":
			_ghosts_draw()
			_mist_draw()
			pass
		"feathers":
			for i in [2, 1, 0]:
				var fa: Array = _crest(i)
				_feather_tex(back, fa[0], fa[1], fa[2], 1.0, false)

		"stones":
			for i in 5:
				var o: Array = _orbit(i, 5, _stone_c(), h * 0.38, h * 0.07, 1.0)
				if not bool(o[1]):
					_stone(back, o[0], h * 0.095, t * 0.8 + i * 1.7, 0.8)


func _draw_back_add() -> void :
	if _box.size.y <= 0.0:
		return
	var h: float = _box.size.y
	if kind == "dragon":
		for fp: Array in _prints:
			var age: float = float(fp[1])
			if age < 0.0:

				var f: float = 1.0 + age / 0.6
				_soft(back_add, fp[0], h * (0.25 + 0.2 * (1.0 - f)), Color(1.0, 0.5, 0.1, 0.5 * f))
				continue

			var cool: float = clampf(age / 2.4, 0.0, 1.0)
			var col: = Color(1.0, 0.8, 0.35).lerp(Color(1.0, 0.25, 0.03), clampf(cool * 1.8, 0.0, 1.0))
			back_add.draw_set_transform(fp[0], 0.0, Vector2(1.0, 0.32))
			_soft(back_add, Vector2.ZERO, h * 0.07, Color(col, 0.75 * (1.0 - cool)))
			back_add.draw_circle(Vector2.ZERO, h * 0.025, Color(col.lerp(Color.WHITE, 0.3), 0.9 * (1.0 - cool) * (1.0 - cool)))
			back_add.draw_set_transform(Vector2.ZERO)
	if kind == "thorn":
		_thorn_back_add(h)
	if kind == "fox":
		_foxfire(back_add, false)
	if kind == "prism":
		_orbs_glow(back_add, false)
	if kind == "gilded":
		_gilded_back(h)
	if kind == "frost":
		for fp: Array in _prints:
			var age: float = float(fp[1])
			if age < 0.0:

				var f2: float = 1.0 + age / 0.5
				_soft(back_add, fp[0], h * (0.22 + 0.2 * (1.0 - f2)), Color(0.45, 0.8, 1.0, 0.5 * f2))
				continue

			var fade: float = clampf(age / 2.6, 0.0, 1.0)
			back_add.draw_set_transform(fp[0], 0.0, Vector2(1.0, 0.3))
			_soft(back_add, Vector2.ZERO, h * 0.075, Color(0.4, 0.75, 1.0, 0.7 * (1.0 - fade)))
			back_add.draw_circle(Vector2.ZERO, h * 0.022, Color(0.85, 0.97, 1.0, 0.85 * (1.0 - fade) * (1.0 - fade)))
			back_add.draw_set_transform(Vector2.ZERO)
	match kind:
		"blades":
			pass
		"feathers":
			for i in 3:
				var fa: Array = _crest(i)
				_feather_tex(back_add, fa[0], fa[1], fa[2], 0.55 + 0.15 * sin(t * 3.0 + i), true)

		"shards":
			_halo_ring(back_add, false)
			for i in 5:
				var o: Array = _orbit(i, 5, _halo_c(), h * 0.2, h * 0.045, 0.9)
				if not bool(o[1]):
					_shard(back_add, o[0] + Vector2(0, - h * 0.05 + sin(t * 2.0 + i) * h * 0.012), h * 0.07, sin(t * 1.5 + i) * 0.08, 0.75)
		"stones":
			for i in 5:
				var o: Array = _orbit(i, 5, _stone_c(), h * 0.38, h * 0.07, 1.0)
				if not bool(o[1]):
					_soft(back_add, o[0], h * 0.08, Color(col, 0.14))


func _draw_front_add() -> void :
	if _box.size.y <= 0.0:
		return
	var h: float = _box.size.y
	front_add.position = Vector2.ZERO

	if kind == "dragon":
		_eyes_draw(h)
	if kind == "frost":
		_frost_eyes_draw(h)
	if kind == "thorn":
		_frost_eyes_draw(h, Color(0.4, 0.95, 0.3), Color(0.9, 1.0, 0.75))
		_snake_glow(front_add, true)
	if kind == "fox":
		_frost_eyes_draw(h, Color(0.55, 0.3, 1.0), Color(0.95, 0.88, 1.0))
		_foxfire(front_add, true)
		_fox_bolts(h)
	if kind == "tiger":
		_tiger_front(h)
	if kind == "prism":
		_prism_front(h)
	if kind == "gilded":
		_frost_eyes_draw(h, Color(1.0, 0.72, 0.2), Color(1.0, 0.97, 0.8), 1.4)

		for bb: Array in _pr_bolts:
			var pts: PackedVector2Array = bb[0]
			var w: float = 1.0 if bool(bb[1]) else 0.7
			var sf: float = (1.0 if fmod(_gl_small_age, 0.07) < 0.045 else 0.4) * (1.0 - _gl_small_age / 0.2)
			front_add.draw_polyline(pts, Color(1.0, 0.58, 0.1, 0.35 * sf), maxf(2.0, h * 0.022 * w), true)
			front_add.draw_polyline(pts, Color(1.0, 0.86, 0.42, 0.9 * sf), maxf(1.0, h * 0.006 * w), true)
			front_add.draw_polyline(pts, Color(1.0, 0.94, 0.66, 0.95 * sf), 1.0, true)
			if bool(bb[1]):
				_soft(front_add, pts[0], h * 0.04, Color(1.0, 0.72, 0.22, 0.45 * sf))

		if _gl_big_age < 0.22 and not _gl_big.is_empty():
			var fl: float = 1.0 if fmod(_gl_big_age, 0.08) < 0.05 else 0.35
			var fade: float = 1.0 - _gl_big_age / 0.22
			for j in _gl_big.size():
				var bp: PackedVector2Array = _gl_big[j]
				var wj: float = 1.0 if j == 0 else 0.6
				front_add.draw_polyline(bp, Color(1.0, 0.55, 0.1, 0.35 * fl * fade), maxf(3.0, h * 0.05 * wj), true)
				front_add.draw_polyline(bp, Color(1.0, 0.84, 0.4, 0.85 * fl * fade), maxf(1.5, h * 0.014 * wj), true)
				front_add.draw_polyline(bp, Color(1.0, 0.98, 0.86, fl * fade), maxf(1.0, h * 0.005 * wj), true)
			var hit_p: Vector2 = (_gl_big[0] as PackedVector2Array)[-1]
			_soft(front_add, hit_p, h * 0.16 * fade, Color(1.0, 0.75, 0.25, 0.5 * fl))
			_soft(front_add, Vector2(_dr_cx, _dr_foot - h * 0.5), h * 0.55, Color(1.0, 0.85, 0.45, 0.12 * fl * fade))
	match kind:
		"shards":
			_halo_ring(front_add, true)
			for i in 5:
				var o: Array = _orbit(i, 5, _halo_c(), h * 0.2, h * 0.045, 0.9)
				if bool(o[1]):
					_shard(front_add, o[0] + Vector2(0, - h * 0.05 + sin(t * 2.0 + i) * h * 0.012), h * 0.08, sin(t * 1.5 + i) * 0.08, 1.0)
		"stones":
			for i in 5:
				var o: Array = _orbit(i, 5, _stone_c(), h * 0.38, h * 0.07, 1.0)
				if bool(o[1]):
					_soft(front_add, o[0], h * 0.09, Color(col, 0.16))
	for p: Array in parts:
		var k: float = float(p[2]) / float(p[3])
		var a: float = 1.0 - k
		if kind == "feathers":
			var ang: float = float(p[5]) * 0.6
			_feather_tex(front_add, p[0], ang, float(p[4]) * 2.2, a * 0.8, false)
		else:
			var pc: Color = p[6] if p.size() > 6 else col
			var pc2: Color = p[7] if p.size() > 7 else col2
			if p.size() > 8 and bool(p[8]):

				var sz: float = float(p[4]) * 2.2 * sin(k * PI)
				_soft(front_add, p[0], sz * 2.2, Color(pc, 0.35 * sin(k * PI)))
				front_add.draw_circle(p[0], maxf(sz * 0.3, 1.2), Color(pc2, 0.95 * sin(k * PI)), true, -1.0, true)
				continue
			_soft(front_add, p[0], float(p[4]) * 3.0, Color(pc, a * 0.6))
			if kind == "gilded":
				front_add.draw_circle(p[0], maxf(float(p[4]) * 0.6, 1.2), Color(pc2, a), true, -1.0, true)
			else:
				front_add.draw_circle(p[0], float(p[4]) * 0.6, Color(pc2, a))



func _eyes_draw(h: float) -> void :
	for j in 2:
		var tr: Array = _eye_tr[j]
		if tr.is_empty():
			continue
		for strand in 2:
			var pts: = PackedVector2Array()
			var ks: Array[float] = []
			for i in range(tr.size() - 1, -1, -1):
				var tp: Array = tr[i]
				var age: float = float(tp[1])
				var wig: float = sin(age * 14.0 + float(strand) * 2.4 + float(j) * 1.3 + t * 4.0) * age * h * 0.2
				var wig2: float = cos(age * 9.0 + float(strand) * 1.7 + t * 2.3) * age * h * 0.12
				pts.append(tp[0] + Vector2(wig2 * _dir, wig + (float(strand) - 0.5) * age * h * 0.1))
				ks.append(1.0 - age / 0.42)
			for i in range(1, pts.size()):
				var k: float = ks[i]

				if sin(float(i) * 1.9 + float(strand) * 3.1 + t * 6.0) < (1.0 - k) * 1.2 - 0.6:
					continue
				var wd: float = h * 0.012 * k + 0.25
				front_add.draw_line(pts[i - 1], pts[i], Color(0.8, 0.03, 0.02, 0.2 * k), wd * 3.0, true)
				front_add.draw_line(pts[i - 1], pts[i], Color(1.0, 0.2, 0.12, 0.6 * k * k), wd, true)

		var e: Vector2 = (tr[tr.size() - 1] as Array)[0]
		_soft(front_add, e, h * 0.04, Color(1.0, 0.05, 0.02, 0.45))
		front_add.draw_circle(e, h * 0.008, Color(1.0, 0.6, 0.5, 0.95))


func _draw() -> void :
	if kind == "prism" and _box.size.y > 0.0:
		_orbs_draw(self, true)
	if kind == "thorn" and _box.size.y > 0.0:
		_snake_draw(self, true)
		_leaves_draw()

	if kind == "stones" and _box.size.y > 0.0:
		var h: float = _box.size.y
		for i in 5:
			var o: Array = _orbit(i, 5, _stone_c(), h * 0.38, h * 0.07, 1.0)
			if bool(o[1]):
				_stone(self, o[0], h * 0.11, t * 0.8 + i * 1.7, 1.0)




func _wing(ci: CanvasItem, w: int, glow: bool) -> void :
	var h: float = _box.size.y
	var root: = _shoulder() + (Vector2(_dir * h * 0.06, - h * 0.03) if w == 0 else Vector2.ZERO)
	var flap: float = sin(t * 3.0 + (0.5 if w == 0 else 0.0)) * 0.13
	var sc: float = 0.85 if w == 0 else 1.0
	var order: = [3, 3, 0, 0, 1, 1, 2, 2]
	for i in 8:
		var e: Array = ELEM[order[i]]
		var ang: float = - PI * 0.5 - _dir * (-0.05 + i * 0.26 + flap * (1.0 + i * 0.15)) - _dir * (0.15 if w == 0 else 0.0)
		var ln: float = h * (0.78 - absf(i - 2.5) * 0.06) * sc
		var fc: Color = e[0]
		if w == 0:
			fc = fc.darkened(0.25)
		if glow:

			var shim: float = 0.8 + 0.2 * sin(t * 5.0 + i * 1.3)
			_feather(ci, root, ang, ln, h * 0.14 * sc, e[1] if w == 1 else fc, true, 0.0, 0.32 * shim)
		else:
			_feather(ci, root, ang, ln, h * 0.14 * sc, fc, false, 0.05)
	if glow:
		_soft(ci, root, h * 0.1 * sc, Color(1.0, 0.95, 0.85, 0.35))




func _blades_step(delta: float, tex: Texture2D) -> void :
	var moving: bool = str(spr.animation) in ["run", "walk"] or str(spr.animation).begins_with("attack")
	_gh_t += delta
	if moving and _gh_t > 0.06:
		_gh_t = 0.0
		_ghosts.append([tex, spr.transform, spr.flip_h, 0.0, 0.0, spr.offset, spr.centered])
	var drift: float = - _dir * 140.0 * delta if str(spr.animation) in ["run", "walk"] else 0.0
	for g: Array in _ghosts:
		g[3] = float(g[3]) + delta
		g[4] = float(g[4]) + drift
	_ghosts = _ghosts.filter( func(g: Array) -> bool: return float(g[3]) < 0.35)
	if _rng.randf() < delta * 14.0:
		var h: float = _box.size.y
		_mist.append([Vector2(_rng.randf_range(_box.position.x - h * 0.1, _box.end.x + h * 0.1), _box.end.y - _rng.randf_range(0, h * 0.06)), 0.0, _rng.randf_range(0.8, 1.4), h * _rng.randf_range(0.08, 0.14)])
	for m: Array in _mist:
		m[1] = float(m[1]) + delta
		m[0] = m[0] + Vector2(drift / maxf(delta, 0.0001) * 0.4 * delta, -6.0 * delta)
	_mist = _mist.filter( func(m: Array) -> bool: return float(m[1]) < float(m[2]))

	_spin_next -= delta
	if _spin_next <= 0.0:
		_spin_next = _rng.randf_range(2.5, 4.5)
		_spin[_rng.randi_range(0, 1)] = 0.45
	for i in 2:
		_spin[i] = maxf(0.0, float(_spin[i]) - delta)



func _blade_pose(i: int) -> Array:
	var h: float = _box.size.y
	var bob: float = sin(t * 2.0 + i * 1.7) * h * 0.025

	var base: = Vector2(_head.x - _dir * _box.size.x * (0.22 + i * 0.22), _box.position.y + h * 0.5 + bob)
	var ang: float = - PI * 0.5 - _dir * (0.55 - i * 0.75) + sin(t * 1.6 + i) * 0.05
	if float(_spin[i]) > 0.0:
		ang += _dir * TAU * (1.0 - float(_spin[i]) / 0.45)
	return [base, ang]



func _dagger(ci: CanvasItem, at: Vector2, ang: float, ln: float, glow: bool) -> void :
	var w: float = ln * 0.18
	var top: = PackedVector2Array()
	var bot: = PackedVector2Array()
	var n: = 10
	for k in n + 1:
		var u: float = float(k) / n
		var x: float = ln * 0.25 + u * ln * 0.75
		var c: float = - ln * 0.1 * u * u
		var hw: float = w * 0.5 * (1.0 - pow(u, 1.6)) + 0.4
		top.append(Vector2(x, c - hw * 0.8))
		bot.append(Vector2(x, c + hw * 1.1))
	var blade: = PackedVector2Array(top)
	for k in range(bot.size() - 1, -1, -1):
		blade.append(bot[k])
	var edge: = PackedVector2Array(bot)
	if glow:

		UITheme.poly(ci, _xf(blade, at, ang, Vector2(1.03, 1.6)), Color(col, 0.1))
		ci.draw_polyline(_xf(edge, at, ang), Color(col, 0.35), maxf(1.5, w * 0.3), true)
		ci.draw_polyline(_xf(edge, at, ang), Color(col2, 0.7), maxf(1.0, w * 0.08), true)
		_soft(ci, at + Vector2(ln * 0.03, 0).rotated(ang), w * 0.9, Color(col, 0.7))
		ci.draw_circle(at + Vector2(ln * 0.03, 0).rotated(ang), maxf(1.0, w * 0.22), Color(col2, 1.0))
	else:

		var grip: = PackedVector2Array([Vector2(0, - w * 0.28), Vector2(ln * 0.22, - w * 0.28), Vector2(ln * 0.22, w * 0.28), Vector2(0, w * 0.28)])
		var guard: = PackedVector2Array([Vector2(ln * 0.21, - w * 1.1), Vector2(ln * 0.26, - w * 0.9), Vector2(ln * 0.26, w * 0.9), Vector2(ln * 0.21, w * 1.1)])
		UITheme.poly(ci, _xf(grip, at, ang), Color(0.1, 0.06, 0.07))
		for k in 4:
			var gx: float = ln * (0.03 + k * 0.05)
			ci.draw_line(at + Vector2(gx, - w * 0.28).rotated(ang), at + Vector2(gx + ln * 0.02, w * 0.28).rotated(ang), Color(0.35, 0.12, 0.12), 1.0, true)
		UITheme.poly(ci, _xf(guard, at, ang), Color(0.3, 0.26, 0.28))
		UITheme.poly(ci, _xf(blade, at, ang), Color(0.5, 0.46, 0.52))
		ci.draw_polyline(_xf(top, at, ang), Color(0.82, 0.78, 0.84), maxf(1.0, w * 0.22), true)
		var fuller: = PackedVector2Array()
		for k in 7:
			var u: float = float(k) / 8.0
			fuller.append(Vector2(ln * 0.3 + u * ln * 0.55, - ln * 0.1 * u * u))
		ci.draw_polyline(_xf(fuller, at, ang), Color(0.6, 0.06, 0.1), maxf(1.0, w * 0.16), true)
		ci.draw_polyline(_xf(blade, at, ang) + PackedVector2Array([_xf(blade, at, ang)[0]]), Color(0, 0, 0, 0.85), 1.0, true)
		ci.draw_circle(at, w * 0.32, Color(0.25, 0.2, 0.22))


func _ghosts_draw() -> void :
	for g: Array in _ghosts:
		var k: float = 1.0 - float(g[3]) / 0.35
		var tx: Texture2D = g[0]
		var sz: = Vector2(tx.get_size())
		var xf: Transform2D = (g[1] as Transform2D).translated(Vector2(float(g[4]), 0))
		if bool(g[2]):
			xf = xf * Transform2D(0.0, Vector2(-1, 1), 0.0, Vector2.ZERO)
		back.draw_set_transform_matrix(xf)
		var pos: Vector2 = ( - sz * 0.5 if bool(g[6]) else Vector2.ZERO) + (g[5] as Vector2)
		back.draw_texture_rect(tx, Rect2(pos, sz), false, Color(0.85, 0.06, 0.12, 0.55 * k))
	back.draw_set_transform_matrix(Transform2D.IDENTITY)


func _mist_draw() -> void :
	for m: Array in _mist:
		var k: float = float(m[1]) / float(m[2])
		var a: float = sin(k * PI) * 0.22
		_soft(back, m[0], float(m[3]) * (0.8 + k * 0.6), Color(0.55, 0.02, 0.06, a))




var _ice_mat: ShaderMaterial


func _frost_step(delta: float) -> void :

	var ws: Variant = hero.get("weapon_spr")
	if _ice_mat == null:
		_ice_mat = ShaderMaterial.new()
		_ice_mat.shader = load("res://game/skin_ice_weapon.gdshader")
	_ice_mat.set_shader_parameter("t", t)
	if ws is Sprite2D and is_instance_valid(ws) and (ws as Sprite2D).material != _ice_mat:
		(ws as Sprite2D).use_parent_material = false
		(ws as Sprite2D).material = _ice_mat
	var k: float = 1.0 - exp( - delta * 6.0)
	if _dr_h <= 0.0:
		_dr_h = _box.size.y
		_dr_cx = _head.x
		_dr_foot = _box.end.y
	_dr_h = lerpf(_dr_h, clampf(_box.size.y, _dr_h * 0.8, _dr_h * 1.2), k * 0.3)
	_dr_cx = lerpf(_dr_cx, _head.x, k)
	_dr_foot = lerpf(_dr_foot, _box.end.y, k)
	var h: float = _dr_h
	var an: = str(spr.animation)
	var running: bool = an in ["run", "walk"]
	_floor = move_toward(_floor, 0.0 if running else 1.0, delta * 1.5)
	var r: = Rect2(_dr_cx - h * 1.0, _dr_foot - h * 0.2, h * 2.0, h * 0.4)
	_fr.position = r.position
	_fr.size = r.size
	var fm: ShaderMaterial = _fr.material
	fm.set_shader_parameter("rect_px", r.size)
	fm.set_shader_parameter("foot", Vector2(_dr_cx, _dr_foot) - r.position)
	fm.set_shader_parameter("rx", h * 0.9)
	fm.set_shader_parameter("ry", h * 0.16)
	fm.set_shader_parameter("t", t)
	fm.set_shader_parameter("power", _floor)

	for fp: Array in _prints:
		fp[1] = float(fp[1]) + delta
		if running:
			fp[0] = fp[0] + Vector2( - _dir * 150.0 * delta, 0.0)
	_prints = _prints.filter( func(fp: Array) -> bool: return float(fp[1]) < 2.6)
	if running:
		_step_t += delta
		if _step_t > 0.2:
			_step_t = 0.0
			_step_side = - _step_side
			_prints.append([Vector2(_dr_cx + _dir * h * (0.05 + 0.06 * _step_side), _dr_foot - h * 0.01), 0.0])

	var eyes: Array = _eye_now()
	var tr: Array = _eye_tr[0]
	for tp: Array in tr:
		tp[1] = float(tp[1]) + delta
		tp[0] = tp[0] + Vector2( - _dir * (h * 0.75 + (45.0 if running else 0.0)), - h * 0.07) * delta
	_eye_tr[0] = tr.filter( func(tp: Array) -> bool: return float(tp[1]) < 0.55)
	if not eyes.is_empty():
		(_eye_tr[0] as Array).append([eyes[0], 0.0])

	if an.begins_with("attack") or an.begins_with("x_"):
		var key: = "%s:%d" % [an, spr.frame]
		if key != _atk_key:
			_atk_key = key
			var n: int = maxi(1, spr.sprite_frames.get_frame_count(an))
			var kk: float = float(spr.frame) / float(n)
			var c: = Vector2(_dr_cx, _dr_foot - h * 0.5)
			for i in 8:
				var ang: float = lerpf(-1.3, 0.9, kk + _rng.randf() * 0.25)
				var dv: = Vector2(cos(ang) * _dir, sin(ang))
				parts.append([c + dv * h * _rng.randf_range(0.35, 0.6), dv * _rng.randf_range(20, 60), 0.0, _rng.randf_range(0.25, 0.5), h * _rng.randf_range(0.014, 0.024), 0.0, 
					Color(0.35, 0.72, 1.0), Color(0.9, 0.98, 1.0)])
			if spr.frame == int(n * 0.6):
				var hit: = c + Vector2(_dir * h * 0.6, 0.0)
				for i in 14:
					var a2: float = _rng.randf() * TAU
					parts.append([hit, Vector2(cos(a2), sin(a2) * 0.7) * _rng.randf_range(40, 100), 0.0, _rng.randf_range(0.3, 0.6), h * _rng.randf_range(0.012, 0.022), 0.0, 
						Color(0.4, 0.78, 1.0), Color(0.95, 1.0, 1.0)])
				_prints.append([hit, -0.5])
	else:
		_atk_key = ""




func _frost_eyes_draw(h: float, c1: Color = Color(0.35, 0.72, 1.0), c2: Color = Color(0.85, 0.97, 1.0), minr: float = 0.0) -> void :
	var tr: Array = _eye_tr[0]
	if tr.is_empty():
		return
	for i in tr.size():
		var tp: Array = tr[i]
		var age: float = float(tp[1]) / 0.55
		var wob: float = sin(age * 9.0 + float(i) * 0.7 + t * 3.0) * age * h * 0.03
		var p: Vector2 = tp[0] + Vector2(0.0, wob)
		_soft(front_add, p, h * (0.012 + 0.05 * age), Color(c1, 0.32 * (1.0 - age)))
		if age < 0.35:
			if minr <= 0.0:
				front_add.draw_circle(p, h * 0.006 * (1.0 - age), Color(c2, 0.7 * (1.0 - age / 0.35)))
	var e: Vector2 = (tr[tr.size() - 1] as Array)[0]
	_soft(front_add, e, h * 0.035, Color(c1, 0.45))
	front_add.draw_circle(e, maxf(h * 0.007, minr), Color(c2, 0.95))




var _wood_mat: ShaderMaterial
var _sn: Array = []
var _leaves: Array = []
static var _snake_tex: Texture2D
const SNAKE_ORIGIN: = Vector2(62, 62)
const SNAKE_UNIT: = 12.0
const SN_N: = 56
const LEAF_COLS: = [Color(0.16, 0.4, 0.13), Color(0.26, 0.52, 0.17), Color(0.38, 0.64, 0.22), Color(0.3, 0.46, 0.14)]


func _thorn_step(delta: float) -> void :

	var ws: Variant = hero.get("weapon_spr")
	if _wood_mat == null:
		_wood_mat = ShaderMaterial.new()
		_wood_mat.shader = load("res://game/skin_wood_weapon.gdshader")
	_wood_mat.set_shader_parameter("t", t)
	if ws is Sprite2D and is_instance_valid(ws) and (ws as Sprite2D).material != _wood_mat:
		(ws as Sprite2D).use_parent_material = false
		(ws as Sprite2D).material = _wood_mat
	var k: float = 1.0 - exp( - delta * 6.0)
	if _dr_h <= 0.0:
		_dr_h = _box.size.y
		_dr_cx = _head.x
		_dr_foot = _box.end.y
	_dr_h = lerpf(_dr_h, clampf(_box.size.y, _dr_h * 0.8, _dr_h * 1.2), k * 0.3)
	_dr_cx = lerpf(_dr_cx, _head.x, k)
	_dr_foot = lerpf(_dr_foot, _box.end.y, k)
	var h: float = _dr_h
	var an: = str(spr.animation)
	var running: bool = an in ["run", "walk"]
	_floor = move_toward(_floor, 0.0 if running else 1.0, delta * 1.5)
	var r: = Rect2(_dr_cx - h * 1.05, _dr_foot - h * 0.22, h * 2.1, h * 0.44)
	_fr.position = r.position
	_fr.size = r.size
	var fm: ShaderMaterial = _fr.material
	fm.set_shader_parameter("rect_px", r.size)
	fm.set_shader_parameter("foot", Vector2(_dr_cx, _dr_foot) - r.position)
	fm.set_shader_parameter("rx", h * 0.9)
	fm.set_shader_parameter("ry", h * 0.16)
	fm.set_shader_parameter("t", t)
	fm.set_shader_parameter("power", _floor)

	var eyes: Array = _eye_now()
	var tr: Array = _eye_tr[0]
	for tp: Array in tr:
		tp[1] = float(tp[1]) + delta
		tp[0] = tp[0] + Vector2( - _dir * (h * 0.6 + (45.0 if running else 0.0)), - h * 0.09) * delta
	_eye_tr[0] = tr.filter( func(tp: Array) -> bool: return float(tp[1]) < 0.55)
	if not eyes.is_empty():
		(_eye_tr[0] as Array).append([eyes[0], 0.0])

	for lf: Array in _leaves:
		lf[2] = float(lf[2]) + delta
		var v: Vector2 = lf[1]
		v.x += sin(t * 2.0 + float(lf[5]) * 3.0) * h * 0.25 * delta
		v.y = minf(v.y + h * 0.35 * delta, h * 0.3)
		lf[1] = v
		lf[0] = lf[0] + v * delta + (Vector2( - _dir * 150.0 * delta, 0.0) if running else Vector2.ZERO)
		lf[5] = float(lf[5]) + float(lf[6]) * delta
	_leaves = _leaves.filter( func(lf: Array) -> bool: return float(lf[2]) < float(lf[3]))

	for fp: Array in _prints:
		fp[1] = float(fp[1]) + delta
	_prints = _prints.filter( func(fp: Array) -> bool: return float(fp[1]) < 0.0)
	_snake_update(h)

	if an.begins_with("attack") or an.begins_with("x_"):
		var key: = "%s:%d" % [an, spr.frame]
		if key != _atk_key:
			_atk_key = key
			var n: int = maxi(1, spr.sprite_frames.get_frame_count(an))
			if spr.frame == int(n * 0.5):
				var bp: = Vector2(_dr_cx + _dir * h * 0.34, _dr_foot - h * 0.6)
				_prints.append([bp, -0.4])
				for i in 12:
					var a2: float = _rng.randf_range(-1.0, 1.0)
					var dv: = Vector2(cos(a2) * _dir, sin(a2) * 0.8)
					parts.append([bp, dv * _rng.randf_range(50, 130), 0.0, _rng.randf_range(0.25, 0.5), h * _rng.randf_range(0.01, 0.018), 0.0, 
						Color(0.4, 0.95, 0.3), Color(0.9, 1.0, 0.7)])
				for i in 7:
					var a3: float = _rng.randf_range(-0.9, 0.9)
					_leaves.append([bp, Vector2(cos(a3) * _dir, sin(a3) * 0.7) * h * _rng.randf_range(0.6, 1.3), 0.0, _rng.randf_range(0.5, 0.9), 
						h * _rng.randf_range(0.045, 0.06), _rng.randf() * TAU, _rng.randf_range(-8, 8), LEAF_COLS[_rng.randi_range(0, 3)]])
	else:
		_atk_key = ""


func _thorn_emit(h: float) -> void :
	var roll: float = _rng.randf()
	if roll < 0.22:

		if _leaves.size() < 22:
			var lp: = Vector2(_rng.randf_range(_box.position.x - h * 0.6, _box.end.x + h * 0.6), _box.position.y - _rng.randf_range(0.0, h * 0.3))
			_leaves.append([lp, Vector2(_rng.randf_range(-6, 6), h * _rng.randf_range(0.08, 0.16)), 0.0, _rng.randf_range(2.2, 3.4), 
				h * _rng.randf_range(0.05, 0.07), _rng.randf() * TAU, _rng.randf_range(-3, 3), LEAF_COLS[_rng.randi_range(0, 3)]])
	elif roll < 0.5:

		var fp: = Vector2(_dr_cx + _rng.randf_range( - h * 0.7, h * 0.7), _dr_foot - _rng.randf_range(h * 0.1, h * 1.0))
		parts.append([fp, Vector2(_rng.randf_range(-10, 10), _rng.randf_range(-10, 4)), 0.0, _rng.randf_range(1.0, 1.8), h * 0.011, 0.0, 
			Color(0.55, 1.0, 0.3), Color(0.95, 1.0, 0.75)])
	else:

		var mp: = Vector2(_rng.randf_range(_dr_cx - h * 0.7, _dr_cx + h * 0.7), _dr_foot - _rng.randf_range(0.0, h * 0.05))
		parts.append([mp, Vector2(_rng.randf_range(-4, 4), - _rng.randf_range(16, 30)), 0.0, _rng.randf_range(0.9, 1.6), h * 0.007, 0.0, 
			Color(0.5, 0.9, 0.3), Color(0.92, 1.0, 0.7)])



func _snake_update(h: float) -> void :
	_sn.clear()
	var c: = Vector2(_dr_cx, _dr_foot - h * 0.39)
	var om: float = TAU / 3.0
	var raw: Array = []
	for i in SN_N + 1:
		var u: float = float(i) / SN_N
		var th: float = om * t - u * 4.4
		var dep: float = sin(th)
		var p: = Vector2(c.x + cos(th) * h * 0.33 * _dir, c.y + dep * h * 0.09 + cos(th) * h * 0.1 + sin(th * 2.0 + t * 1.5) * h * 0.02)
		raw.append([p, dep])
	for i in SN_N + 1:
		var a: Vector2 = raw[mini(i + 1, SN_N)][0]
		var b: Vector2 = raw[maxi(i - 1, 0)][0]
		var tg: Vector2 = (a - b).normalized()
		var nrm: = Vector2( - tg.y, tg.x)
		var u: float = float(i) / SN_N
		var o: float = sin(u * 13.0 - t * 7.0) * h * 0.016 * minf(1.0, u * 5.0)
		_sn.append([raw[i][0] + nrm * o, raw[i][1]])


func _sn_rad(i: int, h: float) -> float:
	var u: float = float(i) / SN_N
	return (h * 0.026 * pow(1.0 - u, 0.8) + h * 0.003) * (1.0 + 0.15 * float(_sn[i][1]))


func _snake_draw(ci: CanvasItem, front: bool) -> void :
	if _sn.size() < SN_N + 1:
		return
	var h: float = _dr_h
	var dim: float = 1.0 if front else 0.55
	var passes: = [[Color(0.03, 0.16, 0.06), 1.0, 0.0], [Color(0.11, 0.42, 0.14), 0.8, -0.1], [Color(0.26, 0.64, 0.22), 0.48, -0.3], 
		[Color(0.6, 0.9, 0.48), 0.16, -0.55]]
	for ps: Array in passes:
		var pc: Color = (ps[0] as Color) * Color(dim, dim, dim, 1.0)
		for i in range(SN_N, 0, -1):
			var d0: float = float(_sn[i][1])
			if (d0 >= 0.0) != front:
				continue
			var r: float = _sn_rad(i, h) * float(ps[1])
			var oy: float = float(ps[2])
			var p0: Vector2 = _sn[i][0] + Vector2(0, _sn_rad(i, h) * oy)
			var p1: Vector2 = _sn[i - 1][0] + Vector2(0, _sn_rad(i - 1, h) * oy)
			var tail: float = float(i) / SN_N
			var c2: = Color(pc, (1.0 - 0.5 * tail * tail) * (1.0 if front else 0.7))
			ci.draw_line(p0, p1, c2, maxf(1.0, 2.0 * r), true)
			ci.draw_circle(p1, r, c2)

	for i in range(5, SN_N - 6, 3):
		var d1: float = float(_sn[i][1])
		if (d1 >= 0.0) != front:
			continue
		var p: Vector2 = _sn[i][0]
		var tg: Vector2 = (_sn[i + 1][0] - p).normalized()
		var r2: float = _sn_rad(i, h) * 0.5
		var nv: = Vector2( - tg.y, tg.x)
		UITheme.poly(ci, PackedVector2Array([p + tg * r2, p + nv * r2 * 0.5, p - tg * r2, p - nv * r2 * 0.5]), Color(0.08, 0.36, 0.13, 0.55 * dim))

	var hd: float = float(_sn[0][1])
	if (hd >= 0.0) != front:
		return
	if _snake_tex == null:
		_snake_tex = load("res://assets/skins/thorn/fx/snake_head.png")
	var hp: Vector2 = _sn[0][0]
	var dirv: Vector2 = (hp - (_sn[3][0] as Vector2)).normalized()
	var ang: float = dirv.angle()
	var s: float = h / 160.0 * 2.0 * (1.0 + 0.18 * hd)
	var sc: float = s / SNAKE_UNIT
	var fy: float = -1.0 if cos(ang) < 0.0 else 1.0
	var tl: float = sin(t * 9.0)
	if tl > 0.05:
		var ext: float = 6.3 + 3.2 * tl
		var tc: = Color(0.92, 1.0, 0.7, 0.9 * dim)
		var b0: Vector2 = hp + dirv * s * 5.9
		var b1: Vector2 = hp + dirv * s * ext
		var nv2: = Vector2( - dirv.y, dirv.x)
		ci.draw_line(b0, b1, tc, maxf(1.0, s * 0.3), true)
		ci.draw_line(b1, b1 + dirv * s * 1.3 + nv2 * s * 0.75, tc, maxf(1.0, s * 0.25), true)
		ci.draw_line(b1, b1 + dirv * s * 1.3 - nv2 * s * 0.75, tc, maxf(1.0, s * 0.25), true)
	ci.draw_set_transform(hp, ang, Vector2(sc, sc * fy))
	ci.draw_texture(_snake_tex, - SNAKE_ORIGIN, Color(dim, dim, dim, 1.0))
	ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)



func _snake_glow(ci: CanvasItem, front: bool) -> void :
	if _sn.size() < SN_N + 1:
		return
	var h: float = _dr_h
	for i in range(0, SN_N, 3):
		var d0: float = float(_sn[i][1])
		if (d0 >= 0.0) != front:
			continue
		_soft(ci, _sn[i][0], _sn_rad(i, h) * 2.6, Color(0.3, 0.95, 0.25, (0.07 if front else 0.05) * (1.0 - float(i) / SN_N * 0.6)))
	var hd: float = float(_sn[0][1])
	if (hd >= 0.0) == front:
		var hp: Vector2 = _sn[0][0]
		_soft(ci, hp, h * 0.06, Color(0.6, 1.0, 0.3, 0.3))


func _thorn_back_add(h: float) -> void :
	_snake_glow(back_add, false)

	var pw: float = _floor
	if pw > 0.01:
		for m: Array in _mush():
			_soft(back_add, m[0] + Vector2(0, - float(m[1]) * 1.1), float(m[1]) * 2.6, Color(0.6, 1.0, 0.35, 0.28 * pw * (0.7 + 0.3 * sin(t * 2.5 + float(m[2])))))

	for fp: Array in _prints:
		var f: float = 1.0 + float(fp[1]) / 0.4
		var rr: float = h * (0.05 + 0.25 * (1.0 - f))
		back_add.draw_set_transform(fp[0], 0.0, Vector2(0.45, 1.0))
		back_add.draw_arc(Vector2.ZERO, rr, 0.0, TAU, 32, Color(0.7, 1.0, 0.5, 0.8 * f), maxf(1.0, h * 0.012), true)
		back_add.draw_set_transform(Vector2.ZERO)
		_soft(back_add, fp[0], h * 0.12 * f, Color(0.45, 1.0, 0.3, 0.4 * f))



func _mush() -> Array:
	var h: float = _dr_h
	var out: Array = []
	for i in 4:
		var a: float = 0.6 + i * 1.55
		var p: = Vector2(_dr_cx + cos(a) * h * 0.62 * (0.85 + 0.1 * float(i % 2)), _dr_foot + sin(a) * h * 0.1)
		out.append([p, h * (0.016 + 0.004 * (i % 2)), float(i) * 1.7])
	return out



func _thorn_grass(ci: CanvasItem) -> void :
	var h: float = _dr_h
	var pw: float = _floor
	if pw <= 0.01:
		return
	var rng: = RandomNumberGenerator.new()
	rng.seed = 7
	for i in 44:
		var a: float = rng.randf() * TAU
		var rr: float = pow(rng.randf_range(0.35, 1.0), 0.6)
		var base: = Vector2(_dr_cx + cos(a) * h * 0.82 * rr, _dr_foot + sin(a) * h * 0.13 * rr)
		var hg: float = h * rng.randf_range(0.035, 0.075) * (1.15 - rr * 0.5) * pw
		var bend: float = sin(t * 2.0 + base.x * 0.05) * h * 0.012 + rng.randf_range(-1, 1) * h * 0.01
		var gc: Color = [Color(0.16, 0.38, 0.12), Color(0.26, 0.52, 0.16), Color(0.4, 0.66, 0.22)][rng.randi_range(0, 2)]
		var w: float = h * 0.0045
		UITheme.poly(ci, PackedVector2Array([base + Vector2( - w, 0), base + Vector2(bend, - hg), base + Vector2(w, 0)]), Color(gc, pw))
	for m: Array in _mush():
		var p: Vector2 = m[0]
		var s: float = float(m[1]) * pw
		ci.draw_rect(Rect2(p + Vector2( - s * 0.2, - s * 1.1), Vector2(s * 0.4, s * 1.1)), Color(0.78, 0.8, 0.66, pw))
		var cap: = PackedVector2Array()
		for j in 9:
			var an: float = PI + PI * j / 8.0
			cap.append(p + Vector2(cos(an) * s, - s * 1.05 + sin(an) * s * 0.7))
		UITheme.poly(ci, cap, Color(0.35, 0.62, 0.25, pw))
		ci.draw_circle(p + Vector2( - s * 0.3, - s * 1.45), s * 0.16, Color(0.85, 1.0, 0.6, pw))



func _leaves_draw() -> void :
	for lf: Array in _leaves:
		var k: float = float(lf[2]) / float(lf[3])
		var a: float = clampf(minf(k * 8.0, (1.0 - k) * 4.0), 0.0, 1.0)
		var s: float = float(lf[4])
		var ang: float = float(lf[5])
		var flip: float = 0.3 + 0.7 * absf(cos(t * 2.2 + float(lf[6])))
		var pts: = PackedVector2Array()
		for j in 9:
			var u: float = float(j) / 8.0
			pts.append(Vector2(u * s - s * 0.5, - sin(u * PI) * s * 0.36 * flip))
		for j in range(7, 0, -1):
			var u: float = float(j) / 8.0
			pts.append(Vector2(u * s - s * 0.5, sin(u * PI) * s * 0.36 * flip))
		var c: Color = lf[7]
		UITheme.poly(self, _xf(pts, lf[0], ang), Color(c, a))
		draw_line(lf[0] + Vector2( - s * 0.5, 0).rotated(ang), lf[0] + Vector2(s * 0.4, 0).rotated(ang), Color(c.lightened(0.35), a * 0.8), maxf(1.0, s * 0.06), true)





static var _tails_tex_d: Dictionary = {}
static var _tails_inf_d: Dictionary = {}
var _bolt_key: = -1
var _bolt_pts: Array = []


func _fox_step(delta: float) -> void :
	var k: float = 1.0 - exp( - delta * 6.0)
	if _dr_h <= 0.0:
		_dr_h = _box.size.y
		_dr_cx = _head.x
		_dr_foot = _box.end.y
	_dr_h = lerpf(_dr_h, clampf(_box.size.y, _dr_h * 0.8, _dr_h * 1.2), k * 0.3)
	_dr_cx = lerpf(_dr_cx, _head.x, k)
	_dr_foot = lerpf(_dr_foot, _box.end.y, k)
	var h: float = _dr_h
	var running: bool = str(spr.animation) in ["run", "walk"]
	_floor = move_toward(_floor, 0.0 if running else 1.0, delta * 1.5)
	var r: = Rect2(_dr_cx - h * 0.95, _dr_foot - h * 0.5, h * 1.9, h * 0.66)
	_fr.position = r.position
	_fr.size = r.size
	var fm: ShaderMaterial = _fr.material
	fm.set_shader_parameter("rect_px", r.size)
	fm.set_shader_parameter("foot", Vector2(_dr_cx, _dr_foot) - r.position)
	fm.set_shader_parameter("rx", h * 0.62)
	fm.set_shader_parameter("ry", h * 0.11)
	fm.set_shader_parameter("t", t)
	fm.set_shader_parameter("power", _floor)

	var eyes: Array = _eye_now()
	var tr: Array = _eye_tr[0]
	for tp: Array in tr:
		tp[1] = float(tp[1]) + delta
		tp[0] = tp[0] + Vector2( - _dir * (h * 0.6 + (45.0 if running else 0.0)), - h * 0.07) * delta
	_eye_tr[0] = tr.filter( func(tp: Array) -> bool: return float(tp[1]) < 0.5)
	if not eyes.is_empty():
		(_eye_tr[0] as Array).append([eyes[0], 0.0])


func _fox_emit(h: float) -> void :
	var roll: float = _rng.randf()
	var root: Vector2 = _tail_root()
	if roll < 0.55:

		var sp: = root + Vector2( - _dir * _rng.randf_range(0.0, h * 0.7), - _rng.randf_range(h * 0.1, h * 0.75))
		var red: bool = _rng.randf() < 0.35
		parts.append([sp, Vector2(_rng.randf_range(-8, 8), - _rng.randf_range(14, 30)), 0.0, _rng.randf_range(0.7, 1.3), h * 0.009, 0.0, 
			Color(1.0, 0.18, 0.3) if red else Color(0.6, 0.35, 1.0), Color(1.0, 0.85, 0.9) if red else Color(0.95, 0.88, 1.0)])
	else:

		var mp: = Vector2(_rng.randf_range(_box.position.x, _box.end.x), _box.end.y - _rng.randf_range(0.0, h * 0.6))
		parts.append([mp, Vector2(_rng.randf_range(-5, 5), - _rng.randf_range(12, 24)), 0.0, _rng.randf_range(0.8, 1.4), h * 0.03, 0.0, 
			Color(0.35, 0.15, 0.75), Color(0.6, 0.4, 1.0)])



func _tail_root(skin: String = "fox") -> Vector2:
	var tex: Texture2D = spr.sprite_frames.get_frame_texture(spr.animation, spr.frame)
	var inf: Dictionary = _tails_inf_d.get(skin, {})
	if tex == null or inf.is_empty():
		return _box.get_center()
	var rf: Array = inf["root_frame"]
	return _hp(tex, Vector2(float(rf[0]), float(rf[1])) * Vector2(tex.get_size()))



func _tails_draw(ci: CanvasItem, skin: String = "fox", file: String = "tails") -> void :
	if not _tails_tex_d.has(skin):
		_tails_tex_d[skin] = load("res://assets/skins/%s/fx/%s.png" % [skin, file])
		var js: Variant = JSON.parse_string(FileAccess.get_file_as_string("res://assets/skins/%s/fx/%s.json" % [skin, file]))
		_tails_inf_d[skin] = js if js is Dictionary else {}
	var _tails_tex: Texture2D = _tails_tex_d[skin]
	var _tails_inf: Dictionary = _tails_inf_d[skin]
	if _tails_tex == null or _tails_inf.is_empty():
		return
	var tex: Texture2D = spr.sprite_frames.get_frame_texture(spr.animation, spr.frame)
	if tex == null:
		return

	var px_w: float = (_hp(tex, Vector2(1, 0)) - _hp(tex, Vector2.ZERO)).length() * float(tex.get_height()) / 224.0
	var k: float = float(_tails_inf["k"])
	var w: float = float(_tails_inf["w"])
	var hgt: float = float(_tails_inf["h"])
	var n: int = int(_tails_inf["n"])
	var cols: int = int(_tails_inf["cols"])
	var rt: Array = _tails_inf["root"]
	var ph: float = fposmod(t, float(_tails_inf["period"])) / float(_tails_inf["period"]) * n
	var i0: int = int(ph) % n
	var i1: int = (i0 + 1) % n
	var fb: float = ph - floor(ph)
	var root: Vector2 = _tail_root(skin)
	var sc: float = px_w / k
	ci.draw_set_transform(root, 0.0, Vector2(sc * _dir, sc))
	var org: = - Vector2(float(rt[0]), float(rt[1])) * k
	for pair: Array in [[i0, 1.0], [i1, fb]]:
		var fi: int = int(pair[0])
		var src: = Rect2(float(fi % cols) * w, float(fi / cols) * hgt, w, hgt)
		ci.draw_texture_rect_region(_tails_tex, Rect2(org, Vector2(w, hgt)), src, Color(1, 1, 1, float(pair[1])))
	ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)



func _foxfire(ci: CanvasItem, front: bool) -> void :
	var h: float = _dr_h if _dr_h > 0.0 else _box.size.y
	var c: = Vector2(_dr_cx, _dr_foot - h * 0.48)
	for i in 4:
		var th: float = t * 0.9 + i * TAU / 4.0
		if (sin(th) > 0.0) != front:
			continue
		var p: = c + Vector2(cos(th) * h * 0.4, sin(th) * h * 0.07 + sin(t * 2.0 + i) * h * 0.03)
		var r: float = h * (0.022 + 0.004 * sin(t * 5.0 + i))
		_soft(ci, p, r * 4.0, Color(0.5, 0.25, 1.0, 0.35 if front else 0.2))
		_soft(ci, p + Vector2(0, - r * 0.6), r * 1.6, Color(0.7, 0.45, 1.0, 0.8))
		ci.draw_circle(p, r * 0.45, Color(0.98, 0.92, 1.0, 0.95))



func _fox_bolts(h: float) -> void :
	var slot: int = int(t * 6.0)
	if slot != _bolt_key:
		_bolt_key = slot
		_bolt_pts.clear()
		if _rng.randf() < 0.4:
			var a: float = _rng.randf() * TAU
			var p: = _box.get_center() + Vector2(cos(a) * _box.size.x * 0.5, sin(a) * _box.size.y * 0.45)
			var pts: = PackedVector2Array([p])
			var ang: float = _rng.randf() * TAU
			for j in 6:
				ang += _rng.randf_range(-0.9, 0.9)
				p += Vector2(cos(ang), sin(ang)) * h * 0.035 + Vector2(0, - h * 0.012)
				pts.append(p)
			_bolt_pts.append(pts)
	for pts: PackedVector2Array in _bolt_pts:
		front_add.draw_polyline(pts, Color(0.55, 0.3, 1.0, 0.5), maxf(2.0, h * 0.02), true)
		front_add.draw_polyline(pts, Color(0.95, 0.88, 1.0, 0.95), maxf(1.0, h * 0.006), true)





var _fist_tr: Array = []


func _fists_now() -> Array:
	if _eyes_db.is_empty():
		return []
	var an: = str(spr.animation)
	var bare: bool = str(hero.get("_wname")) != ""
	var list: Variant = _eyes_db.get("fist:" + (("bare/" + an) if bare else an), _eyes_db.get("fist:" + an))
	if not (list is Array) or spr.frame >= (list as Array).size() or not (list[spr.frame] is Array):
		return []
	var tex: Texture2D = spr.sprite_frames.get_frame_texture(spr.animation, spr.frame)
	var sz: = Vector2(tex.get_size())
	var out: Array = []
	for e: Variant in list[spr.frame]:
		out.append(_hp(tex, Vector2(float(e[0]) * sz.x, float(e[1]) * sz.y)))
	return out


func _tiger_step(delta: float) -> void :
	var k: float = 1.0 - exp( - delta * 6.0)
	if _dr_h <= 0.0:
		_dr_h = _box.size.y
		_dr_cx = _head.x
		_dr_foot = _box.end.y
	_dr_h = lerpf(_dr_h, clampf(_box.size.y, _dr_h * 0.8, _dr_h * 1.2), k * 0.3)
	_dr_cx = lerpf(_dr_cx, _head.x, k)
	_dr_foot = lerpf(_dr_foot, _box.end.y, k)
	var h: float = _dr_h
	var running: bool = str(spr.animation) in ["run", "walk"]
	_floor = move_toward(_floor, 0.0 if running else 1.0, delta * 1.5)
	var r: = Rect2(_dr_cx - h * 1.2, _dr_foot - h * 0.3, h * 2.4, h * 0.6)
	_fr.position = r.position
	_fr.size = r.size
	var fm: ShaderMaterial = _fr.material
	fm.set_shader_parameter("rect_px", r.size)
	fm.set_shader_parameter("foot", Vector2(_dr_cx, _dr_foot) - r.position)
	fm.set_shader_parameter("rx", h * 0.55)
	fm.set_shader_parameter("ry", h * 0.1)
	fm.set_shader_parameter("t", t)
	fm.set_shader_parameter("power", _floor)

	var eyes: Array = _eye_now()
	var tr: Array = _eye_tr[0]
	for tp: Array in tr:
		tp[1] = float(tp[1]) + delta
		tp[0] = tp[0] + Vector2( - _dir * (h * 0.75 + (45.0 if running else 0.0)), - h * 0.12) * delta
	_eye_tr[0] = tr.filter( func(tp: Array) -> bool: return float(tp[1]) < 0.7)
	if not eyes.is_empty():
		(_eye_tr[0] as Array).append([eyes[0], 0.0])

	for fp: Array in _fist_tr:
		fp[1] = float(fp[1]) + delta
		fp[0] = fp[0] + Vector2(0, - h * 0.25) * delta
	_fist_tr = _fist_tr.filter( func(fp: Array) -> bool: return float(fp[1]) < 0.35)
	for f: Vector2 in _fists_now():
		_fist_tr.append([f, 0.0])


func _tiger_emit(h: float) -> void :
	var roll: float = _rng.randf()
	if roll < 0.6:

		var sp: = Vector2(_rng.randf_range(_box.position.x - h * 0.2, _box.end.x + h * 0.2), _box.end.y - _rng.randf_range(0.0, h * 0.9))
		parts.append([sp, Vector2(_rng.randf_range(-10, 10), - _rng.randf_range(25, 55)), 0.0, _rng.randf_range(0.6, 1.2), h * 0.008, 0.0, 
			Color(1.0, 0.55, 0.12), Color(1.0, 0.95, 0.7)])
	else:

		var fs: Array = _fists_now()
		if not fs.is_empty():
			var f: Vector2 = fs[_rng.randi() % fs.size()]
			parts.append([f, Vector2(_rng.randf_range(-20, 20), - _rng.randf_range(30, 70)), 0.0, _rng.randf_range(0.3, 0.6), h * 0.01, 0.0, 
				Color(1.0, 0.6, 0.15), Color(1.0, 0.97, 0.8)])



func _tiger_front(h: float) -> void :

	var tr: Array = _eye_tr[0]
	for tp: Array in tr:
		var age: float = float(tp[1]) / 0.7
		var p: Vector2 = tp[0] + Vector2(0, sin(age * 8.0 - t * 3.0) * h * 0.02 * age)
		_soft(front_add, p, h * (0.012 + 0.05 * age), Color(1.0, 0.4, 0.05, 0.28 * (1.0 - age)))
		if age < 0.6:
			front_add.draw_circle(p, h * 0.006 * (1.0 - age), Color(1.0, 0.85, 0.5, 0.8 * (1.0 - age / 0.6)))
	var eyes: Array = _eye_now()
	if not eyes.is_empty():
		_soft(front_add, eyes[0], h * 0.04, Color(1.0, 0.6, 0.1, 0.55))

	for fp: Array in _fist_tr:
		var a2: float = 1.0 - float(fp[1]) / 0.35
		_soft(front_add, fp[0], h * 0.05 * a2, Color(1.0, 0.45, 0.05, 0.35 * a2))
	var ph: float = fposmod(t, 1.6) / 1.6
	var burst: float = exp( - ph * 5.0)
	for f: Vector2 in _fists_now():
		var fl: float = 0.85 + 0.15 * sin(t * 13.0 + f.x)
		var s: float = h * (0.06 + 0.03 * burst) * fl
		_soft(front_add, f, s * 2.2, Color(1.0, 0.4, 0.04, 0.45))
		_soft(front_add, f + Vector2(0, - s * 0.5), s * 1.3, Color(1.0, 0.65, 0.15, 0.7))
		for j in 4:
			var ox: float = sin(t * 7.0 + j * 1.7) * s * 0.35
			var up: float = fposmod(t * 2.2 + j * 0.25, 1.0)
			_soft(front_add, f + Vector2(ox, - s * (0.4 + up * 1.4)), s * 0.55 * (1.0 - up), Color(1.0, 0.75, 0.25, 0.6 * (1.0 - up)))
		front_add.draw_circle(f, s * 0.28, Color(1.0, 0.97, 0.85, 0.95))







const PRISM_EC: = [Color(1.0, 0.43, 0.08), Color(0.24, 0.78, 1.0), Color(0.78, 0.55, 1.0), Color(0.35, 0.86, 0.35)]
const PRISM_EH: = [Color(1.0, 0.86, 0.47), Color(0.82, 0.96, 1.0), Color(0.96, 0.88, 1.0), Color(0.82, 1.0, 0.67)]
const PRISM_CYCLE: = 2.4

static var _orb_tex: Texture2D
static var _orb_inf: Dictionary = {}
var _pr_bolts: Array = []
var _pr_key: = -1


static func prism_clock() -> float:
	return float(Time.get_ticks_msec()) / 1000.0



static func prism_elem(c: float) -> Array:
	var ph: float = c / PRISM_CYCLE
	var i: int = int(floor(ph)) % 4
	var f: float = ph - floor(ph)
	return [i, (i + 1) % 4, maxf(0.0, (f - 0.85) / 0.15), f * PRISM_CYCLE]


static func prism_col(c: float, hi: bool = false) -> Color:
	var e: Array = prism_elem(c)
	var pal: Array = PRISM_EH if hi else PRISM_EC
	return (pal[int(e[0])] as Color).lerp(pal[int(e[1])], float(e[2]))


func _prism_step(delta: float) -> void :
	var k: float = 1.0 - exp( - delta * 6.0)
	if _dr_h <= 0.0:
		_dr_h = _box.size.y
		_dr_cx = _head.x
		_dr_foot = _box.end.y
	_dr_h = lerpf(_dr_h, clampf(_box.size.y, _dr_h * 0.8, _dr_h * 1.2), k * 0.3)
	_dr_cx = lerpf(_dr_cx, _head.x, k)
	_dr_foot = lerpf(_dr_foot, _box.end.y, k)
	var h: float = _dr_h
	var running: bool = str(spr.animation) in ["run", "walk"]
	_floor = move_toward(_floor, 0.0 if running else 1.0, delta * 1.5)
	var r: = Rect2(_dr_cx - h * 0.9, _dr_foot - h * 0.3, h * 1.8, h * 0.6)
	_fr.position = r.position
	_fr.size = r.size
	var fm: ShaderMaterial = _fr.material
	fm.set_shader_parameter("rect_px", r.size)
	fm.set_shader_parameter("foot", Vector2(_dr_cx, _dr_foot) - r.position)
	fm.set_shader_parameter("rx", h * 0.5)
	fm.set_shader_parameter("ry", h * 0.09)
	fm.set_shader_parameter("t", t)
	fm.set_shader_parameter("et", prism_clock())
	fm.set_shader_parameter("power", _floor)

	var eyes: Array = _eye_now()
	if eyes.size() == 2 and (eyes[0] as Vector2).x > (eyes[1] as Vector2).x:
		eyes = [eyes[1], eyes[0]]
	for j in 2:
		var side: float = -1.0 if j == 0 else 1.0
		var tr: Array = _eye_tr[j]
		for tp: Array in tr:
			tp[1] = float(tp[1]) + delta
			tp[0] = tp[0] + Vector2(side * h * 0.5 - _dir * (45.0 if running else 0.0), - h * 0.09) * delta
		_eye_tr[j] = tr.filter( func(tp: Array) -> bool: return float(tp[1]) < 0.6)
		if eyes.size() > j:
			(_eye_tr[j] as Array).append([eyes[j], 0.0])

	var slot: int = int(t * 9.0)
	if slot != _pr_key:
		_pr_key = slot
		_pr_bolts.clear()
		var c: = Vector2(_dr_cx, _dr_foot - h * 0.5)
		for b in 4:
			if _rng.randf() < 0.45:
				continue
			var an: float = _rng.randf() * TAU
			var p: = c + Vector2(cos(an) * h * 0.24, sin(an) * h * 0.45)
			_pr_bolt(p, an + _rng.randf_range(-0.6, 0.6), 7, h * 0.05, true)
		if _rng.randf() < 0.35:
			var gp: = Vector2(_dr_cx + _rng.randf_range( - h * 0.35, h * 0.35), _dr_foot)
			_pr_bolt(gp, - PI * 0.5 + _rng.randf_range(-0.4, 0.4), 7, h * 0.05, true)


func _pr_bolt(p: Vector2, ang: float, n: int, step: float, main: bool) -> void :
	var pts: = PackedVector2Array([p])
	for q in n:
		ang += _rng.randf_range(-0.7, 0.7)
		p += Vector2(cos(ang), sin(ang)) * step
		pts.append(p)
		if main and q == n / 2 and _rng.randf() < 0.6:
			_pr_bolt(p, ang + (0.9 if _rng.randf() < 0.5 else -0.9), n / 2, step * 0.8, false)
	_pr_bolts.append([pts, main])


func _prism_emit(h: float) -> void :
	var e: Array = prism_elem(prism_clock())
	var i: int = int(e[0])
	var c1: Color = PRISM_EC[i]
	var c2: Color = PRISM_EH[i]
	var x: float = _rng.randf_range(_dr_cx - h * 0.5, _dr_cx + h * 0.5)
	match i:
		0:
			parts.append([Vector2(x, _dr_foot - _rng.randf_range(0.0, h * 0.8)), Vector2(_rng.randf_range(-8, 8), - _rng.randf_range(35, 70)), 0.0, _rng.randf_range(0.5, 1.0), h * 0.009, 0.0, c1, c2])
		1:
			parts.append([Vector2(x, _dr_foot - h * _rng.randf_range(0.9, 1.25)), Vector2(_rng.randf_range(-8, 8), _rng.randf_range(16, 30)), 0.0, _rng.randf_range(1.2, 2.0), h * (0.011 if _rng.randf() < 0.25 else 0.007), 0.0, c1, Color(0.95, 0.99, 1.0)])
		2:
			parts.append([Vector2(x, _dr_foot - _rng.randf_range(0.0, h * 0.9)), Vector2(_rng.randf_range(-40, 40), - _rng.randf_range(20, 60)), 0.0, _rng.randf_range(0.2, 0.45), h * 0.007, 0.0, c1, Color(1.0, 1.0, 1.0)])
		_:
			parts.append([Vector2(x, _dr_foot - _rng.randf_range(0.0, h * 0.2)), Vector2(_rng.randf_range(-5, 5), - _rng.randf_range(12, 26)), 0.0, _rng.randf_range(1.0, 1.8), h * 0.012, 0.0, c1, c2])



func _orb_pose(i: int, back_off: float = 0.0) -> Array:
	var h: float = _dr_h if _dr_h > 0.0 else _box.size.y
	var c: = Vector2(_dr_cx, _dr_foot - h * 0.55)
	var th: float = t * 1.2 + i * TAU / 4.0 - back_off
	var dep: float = sin(th)
	var p: = c + Vector2(cos(th) * h * 0.45, dep * h * 0.09 - cos(th) * h * 0.13)
	return [p, dep > 0.0, 1.0 + 0.25 * dep]



func _orbs_draw(ci: CanvasItem, front: bool) -> void :
	if _orb_tex == null:
		_orb_tex = load("res://assets/skins/prism/fx/orbs.png")
		var js: Variant = JSON.parse_string(FileAccess.get_file_as_string("res://assets/skins/prism/fx/orbs.json"))
		_orb_inf = js if js is Dictionary else {}
	if _orb_tex == null or _orb_inf.is_empty():
		return
	var h: float = _dr_h if _dr_h > 0.0 else _box.size.y
	var n: int = int(_orb_inf["n"])
	var s: float = float(_orb_inf["size"])
	var per: float = float(_orb_inf["period"])
	var e: Array = prism_elem(prism_clock())
	for i in 4:
		var o: Array = _orb_pose(i)
		if bool(o[1]) != front:
			continue
		var big: float = 1.0 + (0.45 * (1.0 - exp( - float(e[3]) * 4.0)) if i == int(e[0]) else 0.0)
		var rad: float = h * 0.068 * float(o[2]) * big
		var sc: float = rad / float(_orb_inf["r"])
		var fi: int = int(fposmod(t + i * 0.37, per) / per * n) % n
		var src: = Rect2(fi * s, i * s, s, s)
		var dim: float = 1.0 if front else 0.6
		ci.draw_texture_rect_region(_orb_tex, Rect2(o[0] - Vector2(s, s) * sc * 0.5, Vector2(s, s) * sc), src, Color(dim, dim, dim, 1.0))



func _orbs_glow(ci: CanvasItem, front: bool) -> void :
	var h: float = _dr_h if _dr_h > 0.0 else _box.size.y
	for i in 4:
		var col_i: Color = PRISM_EC[i]
		for tr in range(10, 0, -1):
			var o: Array = _orb_pose(i, tr * 0.06)
			if bool(o[1]) != front:
				continue
			var a: float = 1.0 - tr / 11.0
			_soft(ci, o[0], h * 0.04 * a * float(o[2]), Color(col_i, 0.4 * a * a * (1.0 if front else 0.6)))
		var o0: Array = _orb_pose(i)
		if bool(o0[1]) == front:
			_soft(ci, o0[0], h * 0.12, Color(col_i, 0.3 if front else 0.18))


func _prism_front(h: float) -> void :
	var ec: Color = prism_col(prism_clock())
	var eh: Color = prism_col(prism_clock(), true)

	for j in 2:
		for tp: Array in _eye_tr[j]:
			var age: float = float(tp[1]) / 0.6
			var p: Vector2 = tp[0] + Vector2(0, sin(age * 8.0 - t * 3.0 + j) * h * 0.02 * age)
			_soft(front_add, p, h * (0.01 + 0.045 * age), Color(ec, 0.3 * (1.0 - age)))
			if age < 0.65:
				front_add.draw_circle(p, h * 0.005 * (1.0 - age), Color(eh, 0.85 * (1.0 - age / 0.65)))
	for ep: Vector2 in _eye_now():
		_soft(front_add, ep, h * 0.05, Color(ec, 0.6))
		_soft(front_add, ep, h * 0.018, Color(eh, 0.8))

	for bb: Array in _pr_bolts:
		var pts: PackedVector2Array = bb[0]
		var w: float = 1.0 if bool(bb[1]) else 0.7
		front_add.draw_polyline(pts, Color(ec, 0.4), maxf(2.0, h * 0.03 * w), true)
		front_add.draw_polyline(pts, Color(0.95, 0.92, 1.0, 0.95), maxf(1.0, h * 0.007 * w), true)
	_orbs_glow(front_add, true)




func _gilded_step(delta: float) -> void :
	var k: float = 1.0 - exp( - delta * 6.0)
	if _dr_h <= 0.0:
		_dr_h = _box.size.y
		_dr_cx = _head.x
		_dr_foot = _box.end.y
	_dr_h = lerpf(_dr_h, clampf(_box.size.y, _dr_h * 0.8, _dr_h * 1.2), k * 0.3)
	_dr_cx = lerpf(_dr_cx, _head.x, k)
	_dr_foot = lerpf(_dr_foot, _box.end.y, k)
	var h: float = _dr_h
	var running: bool = str(spr.animation) in ["run", "walk"]
	_floor = move_toward(_floor, 0.45 if running else 1.0, delta * 1.5)
	var r: = Rect2(_dr_cx - h * 0.9, _dr_foot - h * 0.3, h * 1.8, h * 0.6)
	_fr.position = r.position
	_fr.size = r.size
	var fm: ShaderMaterial = _fr.material
	fm.set_shader_parameter("rect_px", r.size)
	fm.set_shader_parameter("foot", Vector2(_dr_cx, _dr_foot) - r.position)
	fm.set_shader_parameter("rx", h * 0.5)
	fm.set_shader_parameter("ry", h * 0.09)
	fm.set_shader_parameter("t", t)
	fm.set_shader_parameter("power", _floor)

	var eyes: Array = _eye_now()
	var tr: Array = _eye_tr[0]
	for tp: Array in tr:
		tp[1] = float(tp[1]) + delta
		tp[0] = tp[0] + Vector2( - _dir * h * (0.35 + (0.4 if running else 0.0)), - h * 0.05) * delta
	_eye_tr[0] = tr.filter( func(tp: Array) -> bool: return float(tp[1]) < 0.55)
	if not eyes.is_empty():
		var front: Vector2 = eyes[0]
		for e: Variant in eyes:
			if (e as Vector2).x * _dir > front.x * _dir:
				front = e
		(_eye_tr[0] as Array).append([front, 0.0])


	_gl_small_age += delta
	if _gl_small_age > 0.16:
		_pr_bolts.clear()
	_gl_small_t -= delta
	if _gl_small_t <= 0.0:
		_gl_small_t = _rng.randf_range(0.5, 1.6)
		_gl_small_age = 0.0
		_pr_bolts.clear()
		var c: = Vector2(_dr_cx, _dr_foot - h * 0.5)
		var n_b: int = 2 if _rng.randf() < 0.25 else 1
		for b in n_b:

			var an: float = _gl_last_an + _rng.randf_range(1.2, TAU - 1.2)
			_gl_last_an = an
			var p: = c + Vector2(cos(an) * h * 0.26, sin(an) * h * 0.44)

			var dir_a: float = an + _rng.randf_range(-0.35, 0.35)
			if sin(an) > 0.3:
				dir_a = (0.0 if cos(an) >= 0.0 else PI) + _rng.randf_range(-0.4, 0.2) * (1.0 if cos(an) >= 0.0 else -1.0)
			_gl_bolt(p, dir_a, 7, h * 0.036, true)

	_gl_big_t -= delta
	if _gl_big_t <= 0.0:
		_gl_big_t = _rng.randf_range(5.0, 9.0)
		var side: float = -1.0 if _rng.randf() < 0.5 else 1.0
		var from: = Vector2(_dr_cx + side * h * _rng.randf_range(0.12, 0.22), _dr_foot - h * _rng.randf_range(0.55, 0.8))
		var to: = Vector2(_dr_cx + side * h * _rng.randf_range(0.45, 0.7), _dr_foot - h * 0.02)
		_gl_big = [_gl_path(from, to, h * 0.09, 5), _gl_path(from, to, h * 0.07, 4)]
		_gl_big_age = 0.0
		for i in 14:
			var a3: float = - PI * _rng.randf_range(0.05, 0.95)
			parts.append([to, Vector2(cos(a3), sin(a3)) * _rng.randf_range(30, 90), 0.0, _rng.randf_range(0.25, 0.55), h * _rng.randf_range(0.006, 0.011), 0.0, 
				Color(1.0, 0.7, 0.2), Color(1.0, 0.96, 0.75)])
	_gl_big_age += delta




var _gl_small_t: = 0.8
var _gl_small_age: = 9.0
var _gl_last_an: = 0.0
var _gl_big: Array = []
var _gl_big_age: = 9.0
var _gl_big_t: = 1.0



func _gl_path(a: Vector2, b: Vector2, amp: float, depth: int) -> PackedVector2Array:
	var pts: Array[Vector2] = [a, b]
	var off: float = amp
	for d in depth:
		var nxt: Array[Vector2] = [pts[0]]
		for i in range(1, pts.size()):
			var p0: Vector2 = pts[i - 1]
			var p1: Vector2 = pts[i]
			var n: Vector2 = (p1 - p0).orthogonal().normalized()
			nxt.append((p0 + p1) * 0.5 + n * _rng.randf_range( - off, off))
			nxt.append(p1)
		pts = nxt
		off *= 0.55
	return PackedVector2Array(pts)



func _gl_bolt(p: Vector2, ang: float, n: int, step: float, main: bool) -> void :
	var pts: = PackedVector2Array([p])
	for q in n:
		var a2: float = ang + _rng.randf_range(-0.85, 0.85)
		p += Vector2(cos(a2), sin(a2)) * step * _rng.randf_range(0.6, 1.5)
		pts.append(p)
		if main and q == n / 2 and _rng.randf() < 0.55:
			_gl_bolt(p, ang + (0.7 if _rng.randf() < 0.5 else -0.7), n / 2, step * 0.8, false)
	_pr_bolts.append([pts, main])


func _gilded_emit(h: float) -> void :
	var roll: float = _rng.randf()
	if roll < 0.55:

		var mp: = Vector2(_dr_cx + _rng.randf_range( - h * 0.45, h * 0.45), _box.end.y - _rng.randf_range(0.0, h * 0.06))
		parts.append([mp, Vector2(_rng.randf_range(-3, 3), - _rng.randf_range(16, 36)), 0.0, _rng.randf_range(0.9, 1.7), h * 0.008, 0.0, 
			Color(1.0, 0.68, 0.18), Color(1.0, 0.93, 0.7)])
	elif roll < 0.85:

		var gp: = Vector2(_rng.randf_range(_box.position.x, _box.end.x), _rng.randf_range(_box.position.y + h * 0.1, _box.end.y - h * 0.1))
		parts.append([gp, Vector2(0, -6), 0.0, _rng.randf_range(0.35, 0.6), h * 0.012, 0.0, Color(1.0, 0.8, 0.3), Color(1.0, 0.99, 0.9), true])
	else:

		var hp: = _head + Vector2(_rng.randf_range( - h * 0.2, h * 0.2), - _rng.randf_range(0.0, h * 0.1))
		parts.append([hp, Vector2(_rng.randf_range(-5, 5), - _rng.randf_range(20, 34)), 0.0, _rng.randf_range(0.6, 1.1), h * 0.01, 0.0, 
			Color(1.0, 0.75, 0.25), Color(1.0, 0.97, 0.85)])



func _gilded_back(h: float) -> void :
	var c: = Vector2(_dr_cx if _dr_h > 0.0 else _head.x, _box.position.y + h * 0.42)
	var breath: float = 0.75 + 0.25 * sin(t * 1.6)
	_soft(back_add, c, h * 0.62, Color(1.0, 0.7, 0.2, 0.16 * breath))
	_soft(back_add, c, h * 0.34, Color(1.0, 0.85, 0.45, 0.18 * breath))
	var n: = 14
	for i in n:
		var ang: float = t * 0.12 + float(i) * TAU / float(n)
		var ln: float = h * (0.62 + 0.14 * sin(t * 1.3 + float(i) * 2.1))
		var wd: float = 0.07 + 0.03 * sin(t * 0.9 + float(i))
		var al: float = (0.1 + 0.07 * sin(t * 2.0 + float(i) * 1.7)) * breath
		var tip: = c + Vector2(cos(ang), sin(ang)) * ln
		var l: = c + Vector2(cos(ang - wd), sin(ang - wd)) * h * 0.16
		var r: = c + Vector2(cos(ang + wd), sin(ang + wd)) * h * 0.16
		UITheme.poly(back_add, PackedVector2Array([l, tip, r]), Color(1.0, 0.8, 0.35, al))
