class_name DRng
extends RefCounted




const MASK: = 4294967295

var s: int = 2654435769


func _init(seed_value: int = 1) -> void :
	set_state(seed_value)


func set_state(v: int) -> void :
	s = v & MASK
	if s == 0:
		s = 2654435769


func next() -> int:
	var x: = s
	x ^= (x << 13) & MASK
	x ^= x >> 17
	x ^= (x << 5) & MASK
	s = x
	return x



func range_i(a: int, b: int) -> int:
	if b <= a:
		return a
	return a + next() % (b - a + 1)



func chance_bp(bp: int) -> bool:
	return next() % 10000 < bp


func pick(arr: Array) -> Variant:
	return arr[next() % arr.size()]



func weighted(weights: Array) -> int:
	var total: = 0
	for w: int in weights:
		total += w
	if total <= 0:
		return 0
	var r: = next() % total
	for i in weights.size():
		r -= int(weights[i])
		if r < 0:
			return i
	return weights.size() - 1
