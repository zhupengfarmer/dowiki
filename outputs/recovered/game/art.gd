class_name Art
extends RefCounted


const ACTOR_SCALE: = 1.0
const BOSS_MAX_HEIGHT: = 132.0
const SHIFT_SCALE: = 1.45



const THEMES: = {
	"cemetery": {
		"layers": [
			{"tex": "cemetery_sky", "par": 0.02, "bottom": 28}, 
			{"tex": "cemetery_moon", "par": 0.01, "bottom": 28, "once": 0.62}, 
			{"tex": "cemetery_far", "par": 0.12, "bottom": 60}, 
			{"tex": "cemetery_mid", "par": 0.4, "bottom": 22}, 
		], 
		"ground": "cemetery_ground", "under": Color("0b0714"), 
	}, 
	"town": {
		"layers": [
			{"tex": "town_sky", "par": 0.03, "bottom": 80}, 
			{"tex": "town_mid", "par": 0.3, "bottom": 62}, 
		], 
		"ground": "town_ground", "under": Color("1b1014"), 
	}, 
	"grotto": {
		"layers": [
			{"tex": "grotto_sky", "par": 0.1, "bottom": 20}, 
			{"tex": "grotto_mid", "par": 0.35, "bottom": 4}, 
		], 
		"ground": "grotto_ground", "under": Color("06121c"), 
	}, 
	"caves": {
		"layers": [
			{"tex": "caves_sky", "par": 0.08, "bottom": 60, "scale": 2.0}, 
			{"tex": "caves_mid", "par": 0.3, "bottom": 40, "scale": 2.0}, 
		], 
		"ground": "caves_ground", "under": Color("1a0d33"), 
	}, 


	"uber": {
		"layers": [
			{"tex": "uber_sky", "par": 0.02, "bottom": 40, "scale": 2.0}, 
			{"tex": "uber_maw", "par": 0.003, "bottom": 10, "scale": 2.0, "once": 0.68, "frames": 16, "fps": 9.0, "core_y": 52}, 
			{"tex": "uber_far", "par": 0.12, "bottom": 30, "scale": 2.0}, 
			{"tex": "uber_mid", "par": 0.4, "bottom": 14, "scale": 2.0}, 
		], 
		"ground": "uber_ground", "under": Color("0a0410"), 
	}, 

	"shift": {
		"layers": [
			{"tex": "shift_sky", "par": 0.02, "bottom": 40, "scale": 2.0}, 
			{"tex": "shift_far", "par": 0.12, "bottom": 26, "scale": 2.0, "lights": [[28, 22], [84, 33], [140, 22], [196, 33]]}, 
			{"tex": "shift_mirror", "par": 0.003, "bottom": 16, "scale": 2.0, "once": 0.5, "frames": 24, "fps": 6.0, "core_y": 58}, 
			{"tex": "shift_mid", "par": 0.4, "bottom": 12, "scale": 2.0, "lights": [[132, 43], [10, 43]], "flame": true}, 
		], 
		"ground": "shift_ground", "under": Color("06030e"), 
	}, 
}


const ZONE_ART: = {
	"cemetery": {"theme": "cemetery", "tint": Color(1, 1, 1)}, 
	"town": {"theme": "town", "tint": Color(0.78, 0.74, 0.86)}, 
	"grotto": {"theme": "grotto", "tint": Color(1, 1, 1)}, 
	"caves": {"theme": "caves", "tint": Color(0.42, 0.55, 0.5)}, 
	"ashfields": {"theme": "cemetery", "tint": Color(1.0, 0.62, 0.42)}, 
	"stormspire": {"theme": "town", "tint": Color(0.42, 0.55, 0.78)}, 
	"sanctum": {"theme": "grotto", "tint": Color(1.0, 0.86, 0.6)}, 
	"frostreach": {"theme": "cemetery", "tint": Color(0.62, 0.84, 1.1)}, 
	"keep": {"theme": "town", "tint": Color(0.5, 0.62, 0.54)}, 
	"void": {"theme": "caves", "tint": Color(0.3, 0.26, 0.42)}, 
	"uber": {"theme": "uber", "tint": Color(1, 1, 1)}, 
	"shift": {"theme": "shift", "tint": Color(1, 1, 1)}, 
}

static var _frames: = {}
static var _tex: = {}
static var _add_mat: CanvasItemMaterial
static var _pixel_mat: ShaderMaterial










static func release_unused(root: Node = null) -> int:
	var n: = 0
	for k: String in _frames.keys():
		var sf: SpriteFrames = _frames[k]
		if sf == null or sf.get_reference_count() <= 2:
			_frames.erase(k)
			n += 1
	for p: String in _tex.keys():


		if p.begins_with("icons/"):
			continue
		var t: Texture2D = _tex[p]
		if t == null or t.get_reference_count() <= 2:
			_tex.erase(p)
			n += 1
	if n > 0 and root != null:
		_redraw_all(root)
	return n


static func _redraw_all(n: Node) -> void :
	if n is CanvasItem:
		(n as CanvasItem).queue_redraw()
	for c: Node in n.get_children(true):
		_redraw_all(c)


static func has_tex(path: String) -> bool:
	return ResourceLoader.exists("res://assets/" + path + ".png")


static func tex(path: String) -> Texture2D:
	if not _tex.has(path):
		_tex[path] = _hd_or(path)
	return _tex[path]




static func _hd_or(path: String) -> Texture2D:
	var orig: Texture2D = load("res://assets/" + path + ".png")
	var hd: = "res://assets/hd/" + path + ".png"
	if orig == null or not ResourceLoader.exists(hd):
		return orig
	var img: Image = (load(hd) as Texture2D).get_image()
	if img == null:
		return orig
	img.generate_mipmaps()
	var it: = ImageTexture.create_from_image(img)
	it.set_size_override(Vector2i(orig.get_width(), orig.get_height()))
	return it




const AVATAR_FPS: = 8.0
static func draw_avatar(ci: CanvasItem, key: String, r: Rect2, mod: Color = Color.WHITE) -> bool:
	if not has_tex(key):
		return false
	var t: Texture2D = tex(key)
	var h: float = t.get_height()
	var n: int = maxi(1, int(t.get_width() / h))
	if n <= 1:
		ci.draw_texture_rect(t, r, false, mod)
		return false
	var f: int = int(Time.get_ticks_msec() / 1000.0 * AVATAR_FPS) % n
	ci.draw_texture_rect_region(t, r, Rect2(f * h, 0, h, h), mod)
	return true


static func avatar_animated(key: String) -> bool:
	return has_tex(key) and tex(key).get_width() > tex(key).get_height()


static func icon(item: Dictionary) -> Texture2D:
	if str(item.get("slot", "")) == "stone":
		return tex("icons/k/" + stone_icon(str(item.get("sg", ""))))
	var base: String = str(item["base"])

	if base.ends_with("Ac_Medal01") and str(item.get("slot", "")) == "necklace":
		base = base.replace("Ac_Medal01", "Ac_Pendant01")
	return tex("icons/" + base)


static func stone_icon(sg: String) -> String:
	if SkillData.SKILLS.has(sg):
		return str(SkillData.SKILLS[sg]["icon"])
	if SkillData.SUPPORTS.has(sg):
		return str(SkillData.SUPPORTS[sg]["icon"])
	return "S_Buff01"


static func additive() -> CanvasItemMaterial:
	if _add_mat == null:
		_add_mat = CanvasItemMaterial.new()
		_add_mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	return _add_mat


static var _ramp_shader: Array = [null, null]




static func fx_material(ramp: Array, add: bool, gray: bool = true) -> ShaderMaterial:
	var k: int = 1 if add else 0
	if _ramp_shader[k] == null:
		var sh: = Shader.new()
		var code: String = (load("res://game/fx_ramp.gdshader") as Shader).code
		sh.code = code.replace("blend_mix", "blend_add") if add else code
		_ramp_shader[k] = sh
	var m: = ShaderMaterial.new()
	m.shader = _ramp_shader[k]
	m.set_shader_parameter("c_dark", ramp[0])
	m.set_shader_parameter("c_mid", ramp[1])
	m.set_shader_parameter("c_light", ramp[2])
	m.set_shader_parameter("gray", 1.0 if gray else 0.0)
	return m



static var ui_scale: = 1.0






static func crisp(target: float, tol: float = 0.21) -> float:
	var n: float = maxf(1.0, floorf(target * ui_scale + 0.499))
	var s: float = n / ui_scale
	return s if absf(s - target) <= target * tol else target



static func has_portrait(key: String) -> bool:
	return ResourceLoader.exists("res://assets/" + key + "/portrait.png")






static func menu_scale(_key: String, target: float, up: float = 1.25, bias: float = 1.0) -> float:
	return crisp_round(target, up, bias)





static func crisp_round(target: float, up: float = 1.25, bias: float = 1.0) -> float:
	var n: float = maxf(1.0, floorf(target * ui_scale * bias + 0.5))
	if n / ui_scale > target * up:
		n -= 1.0
	if n < 1.0 or n / ui_scale < target * 0.75:
		return target
	return n / ui_scale



static func snap(node: Node2D) -> void :
	if node.is_inside_tree():
		node.global_position = (node.global_position * ui_scale).round() / ui_scale



static func pixel() -> ShaderMaterial:
	if _pixel_mat == null:
		_pixel_mat = ShaderMaterial.new()
		_pixel_mat.shader = load("res://game/pixel.gdshader")
	return _pixel_mat



static var _shiny_mat: ShaderMaterial
static func shiny() -> ShaderMaterial:
	if _shiny_mat == null:
		_shiny_mat = ShaderMaterial.new()
		_shiny_mat.shader = load("res://game/shiny_icon.gdshader")
	return _shiny_mat



static var _actor_shader: Shader
static func actor_mat() -> ShaderMaterial:
	if _actor_shader == null:
		_actor_shader = load("res://game/actor.gdshader")
	var m: = ShaderMaterial.new()
	m.shader = _actor_shader
	return m



static func boss_scale(key: String) -> float:
	var box: Array = AnimDB.ACTORS[key]["_box"]
	return minf(1.0, BOSS_MAX_HEIGHT / (float(box[3]) - float(box[1])))




const OWN_ACTORS: = {
	"summons/stone_sentinel": {"_box": [10, 6, 40, 46], "idle": [8, 56, 48, 8, 1], "run": [8, 56, 48, 10, 1], "attack": [8, 56, 48, 16, 0]}, 

	"summons/ballista": {"_box": [9, 6, 65, 47], "idle": [6, 70, 48, 6, 1], "run": [6, 70, 48, 12, 1], "attack": [10, 70, 48, 14, 0]}, 
	"summons/ember_imp": {"idle": [10, 69, 77, 10, 1], "run": [10, 69, 77, 15, 1], "attack": [10, 69, 77, 14, 0], "_box": [10, 13, 59, 71]}, 
	"summons/shade": {"idle": [10, 78, 94, 7, 1], "run": [10, 78, 94, 11, 1], "attack": [10, 78, 94, 12, 0], "_box": [14, 8, 64, 76]}, 
	"summons/spectral_squire": {"idle": [10, 86, 100, 8, 1], "run": [10, 86, 100, 14, 1], "attack": [10, 86, 100, 14, 0], "_box": [16, 16, 70, 82]}, 
	"summons/phantom_lord": {"idle": [10, 182, 238, 8, 1], "run": [10, 182, 238, 10, 1], "attack": [10, 182, 238, 13, 0], "_box": [17, 29, 167, 234]}, 
	"summons/grove_warden": {"idle": [10, 115, 118, 6, 1], "run": [10, 115, 118, 9, 1], "attack": [10, 115, 118, 11, 0], "_box": [18, 19, 97, 115]}, 
	"summons/ember_colossus": {"idle": [6, 292, 268, 7, 1], "run": [6, 292, 268, 8, 1], "attack": [6, 292, 268, 10, 0], "_box": [37, 34, 254, 265]}, 
	"summons/blood_bat": {"idle": [10, 63, 57, 14, 1], "run": [10, 63, 57, 18, 1], "attack": [10, 63, 57, 15, 0], "_box": [9, 13, 54, 49]}, 
	"summons/rune_spirit": {"idle": [10, 247, 213, 7, 1], "run": [10, 247, 213, 8, 1], "attack": [10, 247, 213, 11, 0], "_box": [42, 37, 205, 210]}, 
	"summons/aether_ooze": {"idle": [10, 70, 138, 8, 1], "run": [10, 70, 138, 12, 1], "attack": [10, 70, 138, 13, 0], "_box": [8, 39, 61, 134]}, 
	"summons/sky_hunter": {"idle": [10, 73, 50, 14, 1], "run": [10, 73, 50, 18, 1], "attack": [10, 73, 50, 15, 0], "_box": [15, 11, 60, 43]}, 
}



static func actor_db(key: String) -> Dictionary:
	if key.ends_with("/bare"):
		key = key.trim_suffix("/bare")
	if OWN_ACTORS.has(key):
		return OWN_ACTORS[key]
	if key.ends_with("_ult"):
		key = key.trim_suffix("_ult")
	if OWN_ACTORS.has(key):
		return OWN_ACTORS[key]

	if key.begins_with("bosses/ss_"):
		return AnimDB.ACTORS["chars/" + key.get_file().trim_prefix("ss_")]

	if not AnimDB.ACTORS.has(key) and key.begins_with("skins/"):
		return AnimDB.ACTORS["chars/" + key.get_file()]
	return AnimDB.ACTORS[key]



static func frames(key: String) -> SpriteFrames:
	if _frames.has(key):
		return _frames[key]
	var sf: = SpriteFrames.new()
	sf.remove_animation("default")
	var db: Dictionary = actor_db(key)
	for anim: String in db:
		if anim.begins_with("_"):
			continue
		var a: Array = db[anim]
		var sheet: = tex(key + "/" + anim)
		sf.add_animation(anim)
		sf.set_animation_speed(anim, float(a[3]))
		sf.set_animation_loop(anim, int(a[4]) == 1)


		var hd_path: = "res://assets/" + key + "/hd/" + anim + ".png"
		if ResourceLoader.exists(hd_path):
			var img: Image = (load(hd_path) as Texture2D).get_image()
			var k: int = maxi(1, img.get_width() / (int(a[0]) * int(a[1])))
			for i in int(a[0]):
				var part: = img.get_region(Rect2i(i * int(a[1]) * k, 0, int(a[1]) * k, int(a[2]) * k))
				part.generate_mipmaps()
				var it: = ImageTexture.create_from_image(part)
				it.set_size_override(Vector2i(int(a[1]), int(a[2])))
				sf.add_frame(anim, it)
			continue
		for i in int(a[0]):
			var at: = AtlasTexture.new()
			at.atlas = sheet
			at.region = Rect2(i * int(a[1]), 0, int(a[1]), int(a[2]))
			sf.add_frame(anim, at)
	_frames[key] = sf
	return sf



static func actor_key(e: Dictionary) -> String:
	if e.has("ub") and UberData.BOSSES.has(str(e["ub"])) and str(UberData.BOSSES[str(e["ub"])].get("kind", "")) != "shift":
		return str(UberData.BOSSES[str(e["ub"])]["sprite"])
	return str(Defs.MOBS[str(e["t"])]["sprite"])


static func mob_tint(type: String) -> Color:
	if MinionData.is_ult(type):
		return Color.WHITE
	if not Defs.MOBS.has(type):
		return Color(str(Defs.MOBS[MinionData.mob(type)]["tint"]))
	return Color(str(Defs.MOBS[type]["tint"]))




static func mob_scale(e: Dictionary) -> float:
	var key: = actor_key(e)
	var sc: float = float(Defs.MOBS[str(e["t"])]["scale"]) / 100.0 * ACTOR_SCALE
	if e["elite"]:
		sc *= 1.1
	if e.has("tr"):
		sc *= float(Defs.CHAMP_SIZE_PCT) / 100.0
	var box: Array = actor_db(key)["_box"]
	if Defs.MOBS[str(e["t"])].has("nobest"):
		return sc * SHIFT_SCALE
	return minf(sc, BOSS_MAX_HEIGHT / (float(box[3]) - float(box[1])))
