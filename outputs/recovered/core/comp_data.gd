class_name CompData
extends RefCounted





const PRICE: = 150



const LIST: Array = [
	{"id": "finch", "name": "Gilded Finch", "kind": "gold", "bp": 500, "col": "f2c14e", "tex": "comp/finch", "scale": 1.0, "fps": 13.0}, 
	{"id": "owl", "name": "Lore Owl", "kind": "xp", "bp": 500, "col": "8fb8ff", "tex": "comp/owl", "scale": 0.92, "fps": 11.0}, 
	{"id": "moth", "name": "Dream Moth", "kind": "offline", "bp": 1000, "col": "c79cff", "tex": "comp/moth", "scale": 0.92, "fps": 12.0}, 
]




const FLAP_FRAMES: = 8
const FLAP_FPS: = 12.0



static func flap_src(sheet: Texture2D, t: float, phase: float = 0.0, fps: float = FLAP_FPS) -> Rect2:
	var fw: float = sheet.get_width() / float(FLAP_FRAMES)
	var k: int = int(floor((t + phase) * fps)) % FLAP_FRAMES
	return Rect2(k * fw, 0, fw, sheet.get_height())


static func get_def(id: String) -> Dictionary:
	for c: Dictionary in LIST:
		if str(c["id"]) == id:
			return c
	return {}


static func exists(id: String) -> bool:
	return not get_def(id).is_empty()


static func owned(shop: Variant, id: String) -> bool:
	if typeof(shop) != TYPE_DICTIONARY or typeof(shop.get("comp")) != TYPE_DICTIONARY:
		return false
	return shop["comp"].has(id)



static func bonus_bp(shop: Variant, kind: String) -> int:
	if typeof(shop) != TYPE_DICTIONARY or typeof(shop.get("comp")) != TYPE_DICTIONARY:
		return 0
	var n: = 0
	for c: Dictionary in LIST:
		if str(c["kind"]) == kind and shop["comp"].has(str(c["id"])):
			n += int(c["bp"])
	return n
