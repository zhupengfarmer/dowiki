class_name DSecret
extends DRng





var key: = ""
var n: = 0


func _init(secret_key: String = "", start: int = 0) -> void :
	key = secret_key
	n = start


func next() -> int:
	n += 1
	return value(key, "r", n)



static func value(secret_key: String, purpose: String, index: int) -> int:
	return maxi(1, ("%s:%s:%d" % [secret_key, purpose, index]).sha256_buffer().decode_u32(0))
