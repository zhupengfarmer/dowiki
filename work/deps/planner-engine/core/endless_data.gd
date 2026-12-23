



class_name EndlessData
extends RefCounted

const MAX: = 12000




const ABYSS_FROM: = 6001
const OLD6_MAX: = 6000
const SH_LAYER: = 1000000000000000
const SH_START: = 5.0
const SH_GROW: = 0.0011
const SH_KIND: = {"normal": 1, "elite": 3, "mini": 6, "boss": 12}
const SH_DMG_PCT: = 130
const ABYSS_DMG_GROW: = 1

const ABYSS_MODS: Array[String] = ["a_pierce", "a_sure", "a_venom", "a_crush", "a_unstop"]
const ABYSS_MODS_AT: Array = [[6001, 1], [7000, 2], [8500, 3], [10000, 4], [11000, 5]]
const A_VENOM_STACKS: = 2
const A_CRUSH_BP: = 150



const UBER_FROM: = 4001
const UBER_HP_PCT: = 115
const UBER_DMG_PCT: = 110
const UBER_HP_GROW: = 8
const UBER_DMG_GROW: = 5
const OLD_MAX: = 4000


const UBER_ODDS: = 400000

const LATE_FROM: = 300


const HP_LATE_PM: = 22
const DMG_LATE_PM: = 20

const HP_CAP: = 600000000000000

const IL_LATE_PER_STAGE: = 1
const DIFF: = 2



const HP_START: = 120
const HP_GROW_PM: = 25
const DMG_START: = 115
const DMG_GROW_PM: = 12


const LEG_MULT: = 3
const RARE_MULT_PCT: = 200
const GOLD_MULT_PCT: = 200
const GEM_MULT_PCT: = 200
const XP_PCT: = 150



const ULT_PET_FROM: = 500
const ULT_PET_LATE: = 1000



const ULT_PET_ODDS: Array = [[500, 717000], [1000, 674000], [2000, 574000]]
const ULT_PET_STEP: = 50
const ULT_PET_ODDS_BASE: = 717000
const DQ_FROM: = 2000
const DQ_STEP: = 50
const DQ_BP: = 50


static func dq_bonus_bp(n: int) -> int:
	n = mini(n, OLD6_MAX)
	return 0 if n < DQ_FROM else ((n - DQ_FROM) / DQ_STEP + 1) * DQ_BP


const ULT_POUCH_ODDS_500: = 617000


static func ult_pet_odds(n: int) -> int:
	var at: int = maxi(ULT_PET_FROM, n) / ULT_PET_STEP * ULT_PET_STEP
	for i in range(ULT_PET_ODDS.size() - 1):
		var a: Array = ULT_PET_ODDS[i]
		var b: Array = ULT_PET_ODDS[i + 1]
		if at < int(b[0]):
			return int(a[1]) + (int(b[1]) - int(a[1])) * (at - int(a[0])) / (int(b[0]) - int(a[0]))
	return int(ULT_PET_ODDS[-1][1])


const MODS: Array[String] = ["swift", "brutal", "ironhide", "leeching", "enraged", "warded"]
const MODS_AT: Array = [[1, 1], [50, 2], [150, 3], [700, 4], [1400, 5], [2000, 6]]





const BONUS_UP_PPM: = 15000
const BONUS_UP_W: Array = [1000, 450, 200, 80, 30, 10]
const BONUS_T0_PPM: = 7500
const BONUS_STEP_PCT: = 5





const CURSE_FROM: = 2000

const AFFIX_FROM: = 2000
const AFFIX_BP: = {"normal": 2000, "elite": 5000, "big": 10000}
const CURSES: = {
	"c_frail": {"dr_bp": -1000}, 
	"c_weak": {"hp_bp": -2000}, 
	"c_wither": {"heal_bp": -3000}, 
	"c_exposed": {"res_physical_bp": -2000, "res_fire_bp": -2000, "res_cold_bp": -2000, "res_lightning_bp": -2000, "res_poison_bp": -2000, "res_arcane_bp": -2000}, 
	"c_slow": {"aspd_bp": -1500}, 
	"c_dull": {"crit_bp": -1000}, 
}
const CURSE_ORDER: Array[String] = ["c_frail", "c_weak", "c_wither", "c_exposed", "c_slow", "c_dull"]


static func curse_pick(h: int) -> String:
	return CURSE_ORDER[absi(h) % CURSE_ORDER.size()]



static func curse_mods(c: String, n: int) -> Array:
	var out: Array = []
	if not CURSES.has(c):
		return out
	var pct: int = 100 + 100 * clampi(n - CURSE_FROM, 0, OLD_MAX - CURSE_FROM) / maxi(1, OLD_MAX - CURSE_FROM)
	for k: String in CURSES[c]:
		out.append([k, int(CURSES[c][k]) * pct / 100])
	return out


static func bonus_mult_pct(n: int) -> int:
	return 100 + BONUS_STEP_PCT * (clampi(n, 0, OLD6_MAX) / 100)



static func bonus_roll(a: int, b: int, c: int, n: int) -> Array:
	var m: int = bonus_mult_pct(n)
	var up: = 0
	if a <= BONUS_UP_PPM * m / 100:
		var sum: = 0
		for w: int in BONUS_UP_W:
			sum += w
		var at: int = (c - 1) % sum
		for i in BONUS_UP_W.size():
			at -= int(BONUS_UP_W[i])
			if at < 0:
				up = i + 1
				break
	return [up, b <= BONUS_T0_PPM * m / 100]



static func zd(n: int) -> Array:
	var i: int = maxi(0, n - 1) % (Defs.ZONE_COUNT * Defs.DEPTHS_PER_ZONE)
	return [i / Defs.DEPTHS_PER_ZONE + 1, i % Defs.DEPTHS_PER_ZONE + 1]


static func is_uber(n: int) -> bool:
	return n >= UBER_FROM


static func hp_pct(n: int) -> int:
	var k: int = clampi(n, 1, OLD_MAX)
	var v: float = float(HP_START) * pow(1.0 + HP_GROW_PM / 1000.0, float(mini(k, LATE_FROM) - 1))
	if k > LATE_FROM:
		v *= pow(1.0 + HP_LATE_PM / 10000.0, float(k - LATE_FROM))
	v *= _uber_mult(mini(n, OLD6_MAX), UBER_HP_PCT, UBER_HP_GROW)
	return int(round(v))



static func _uber_mult(n: int, pct: int, grow: int) -> float:
	var k: int = clampi(n, 1, MAX)
	if k < UBER_FROM:
		return 1.0
	return float(pct) / 100.0 * pow(1.0 + grow / 10000.0, float(k - OLD_MAX - 1))


const DMG_SOFT_UNTIL: = 2000
const DMG_SOFT_PCT: = 90




const DMG_CAP_START: = 376
const DMG_CAP_END: = 3380
const DMG_CAP_AT: = 2000

static func dmg_cap_pct(n: int) -> float:
	var k: int = clampi(n, 1, MAX)
	return float(DMG_CAP_START) * pow(float(DMG_CAP_END) / float(DMG_CAP_START), float(k - 1) / float(DMG_CAP_AT - 1))


static func dmg_pct(n: int) -> int:
	var k: int = clampi(n, 1, OLD_MAX)
	var v: float = float(DMG_START) * pow(1.0 + DMG_GROW_PM / 1000.0, float(mini(k, LATE_FROM) - 1))
	if k > LATE_FROM:
		v *= pow(1.0 + DMG_LATE_PM / 10000.0, float(k - LATE_FROM))

	if k < DMG_SOFT_UNTIL:
		v *= float(DMG_SOFT_PCT) / 100.0
	return int(round(minf(v, dmg_cap_pct(k)) * _uber_mult(mini(n, OLD6_MAX), UBER_DMG_PCT, UBER_DMG_GROW) * _abyss_dmg(n)))



static func _abyss_dmg(n: int) -> float:
	if n < ABYSS_FROM:
		return 1.0
	return pow(1.0 + ABYSS_DMG_GROW / 10000.0, float(mini(n, MAX) - OLD6_MAX))


static func is_abyss(n: int) -> bool:
	return n >= ABYSS_FROM



static func shield_layers(n: int, kind: String) -> int:
	if n < ABYSS_FROM:
		return 0
	var base: float = SH_START * pow(1.0 + SH_GROW, float(mini(n, MAX) - ABYSS_FROM))
	return maxi(1, int(round(base))) * int(SH_KIND.get(kind, 1))


static func abyss_mod_count(n: int) -> int:
	var k: = 0
	for m: Array in ABYSS_MODS_AT:
		if n >= int(m[0]):
			k = int(m[1])
	return k


static func abyss_mods(n: int) -> Array:
	if n < ABYSS_FROM:
		return []
	var r: = DRng.new(Sim.mix32(n * 15485863 + 32452843))
	var pool: Array = ABYSS_MODS.duplicate()
	var out: Array = []
	for i in mini(abyss_mod_count(n), pool.size()):
		var j: int = r.range_i(0, pool.size() - 1)
		out.append(pool[j])
		pool.remove_at(j)
	return out



static func il_bonus(n: int) -> int:
	var k: int = clampi(n, 0, MAX)
	return mini(k, LATE_FROM) * Defs.ENDLESS_IL_PER_STAGE + maxi(0, k - LATE_FROM) * IL_LATE_PER_STAGE


static func mod_count(n: int) -> int:
	var k: = 1
	for m: Array in MODS_AT:
		if n >= int(m[0]):
			k = int(m[1])
	return k



static func mods(n: int) -> Array:
	if n <= 0:
		return []
	var r: = DRng.new(Sim.mix32(n * 7919 + 104729))
	var pool: Array = MODS.duplicate()
	var out: Array = []
	for i in mini(mod_count(n), pool.size()):
		var j: int = r.range_i(0, pool.size() - 1)
		out.append(pool[j])
		pool.remove_at(j)
	return out
