class_name OfflineView
extends Control







signal closed
signal life_requested

const SIZE: = Vector2(540, 330)
const TILE_W: = 166.0
const TILE_H: = 70.0
const MAX_WATCH_H: = 18

var rec: Dictionary = {}
var hero: Dictionary = {}
var _xp_frac: = 0.0
var _ok: Button
var _life: Button
var _animated: = false


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS


func _ready() -> void :
	_ok = Button.new()
	_ok.size = Vector2(170, 32)
	_ok.focus_mode = Control.FOCUS_NONE
	_ok.add_theme_font_override("font", UITheme.font_title)
	_ok.add_theme_font_size_override("font_size", 14)
	_ok.pressed.connect( func() -> void : closed.emit())
	add_child(_ok)
	_life = Button.new()
	_life.size = Vector2(150, 32)
	_life.focus_mode = Control.FOCUS_NONE
	_life.add_theme_font_size_override("font_size", 13)
	_life.pressed.connect( func() -> void : life_requested.emit())
	add_child(_life)
	_layout()



func set_data(r: Dictionary, sim: Sim) -> void :
	rec = r.duplicate(true)
	var h: Dictionary = sim.st["hero"]
	hero = {"name": str(h.get("name", "")), "cls": str(h["cls"]), "skin": Profile.skin_of(sim.st), "lvl": int(h["lvl"]), "plvl": int(h.get("plvl", 0))}
	if int(h["lvl"]) >= Defs.MAX_LEVEL:
		_xp_frac = float(h.get("pxp", 0)) / float(maxi(1, Defs.paragon_xp_need(int(h.get("plvl", 0)))))
	else:
		_xp_frac = float(h["xp"]) / float(maxi(1, Defs.xp_need(int(h["lvl"]))))
	_layout()
	queue_redraw()


func locked() -> bool:
	return bool(rec.get("locked", false))


func away_s() -> int:
	return maxi(int(rec.get("away", 0)), int(rec.get("minutes", 0)) * 60)



func capped() -> bool:
	return not locked() and away_s() / 60 > int(rec.get("minutes", 0)) + 1


func watch_text() -> String:
	if locked():
		return L.t("off_rested")
	var where: String = "%s (%d-%d)" % [L.zone(int(rec.get("zone", 1))), int(rec.get("zone", 1)), int(rec.get("depth", 1))]
	if capped():
		return L.t("off_watch_cap", [L.duration(int(rec["minutes"]) * 60), where])
	return L.t("off_watch", [L.duration(int(rec.get("minutes", 0)) * 60), where])


func tip_text() -> String:
	if locked():
		return L.t("off_tip_locked", [Defs.OFFLINE_BASE_HOURS])
	var cap_h: int = int(rec.get("cap", 0)) / 60
	if capped() and cap_h > 0 and cap_h < MAX_WATCH_H:
		return L.t("off_tip_longer", [cap_h, MAX_WATCH_H])
	if capped():
		return L.t("off_tip_max", [cap_h])
	return L.t("off_tip_rule")


func level_text() -> String:
	var up: int = int(rec.get("lvl", 0))
	var pup: int = int(rec.get("plvl", 0))
	if int(hero.get("lvl", 1)) >= Defs.MAX_LEVEL and (pup > 0 or up == 0):
		var z: int = int(hero.get("plvl", 0))
		return L.t("off_zenith_up", [z - pup, z]) if pup > 0 else L.t("off_zenith", [z])
	var lv: int = int(hero.get("lvl", 1))
	return L.t("off_level_up", [lv - up, lv]) if up > 0 else L.t("off_level", [lv])


func tiles() -> Array:
	return [["icons/ui/gold", "+" + L.num(int(rec.get("gold", 0))), L.t("off_gold"), UITheme.GOLD], 
		["", "+" + L.short(int(rec.get("xp", 0))), L.t("off_xp"), Color("6fb7e8")], 
		["", "≈ " + L.num(int(rec.get("mobs", 0))), L.t("off_mobs"), UITheme.TEXT]]


func _layout() -> void :
	if _ok == null:
		return
	_ok.text = L.t("off_continue")
	_life.text = L.t("tab_life")
	_life.visible = locked()
	if locked():
		_life.position = Vector2(SIZE.x * 0.5 - _life.size.x - 6.0, SIZE.y - 40.0)
		_ok.position = Vector2(SIZE.x * 0.5 + 6.0, SIZE.y - 40.0)
	else:
		_ok.position = Vector2((SIZE.x - _ok.size.x) * 0.5, SIZE.y - 40.0)


func _process(_delta: float) -> void :
	if _animated and is_visible_in_tree():
		queue_redraw()


func _draw() -> void :
	_animated = false
	if rec.is_empty():
		return

	var pic: = Rect2(6, 4, 62, 62)
	draw_rect(pic, Color("1a1e2c"))
	if Art.draw_avatar(self, Profile.avatar_key(str(hero.get("cls", "")), str(hero.get("skin", ""))), pic.grow(-1)):
		_animated = true
	draw_rect(pic, UITheme.BORDER_HI, false, 1.0)
	var nm: String = str(hero.get("name", ""))
	UITheme.draw_fit(self, UITheme.font_title, Vector2(82, 28), L.t("off_hello", [nm]) if nm != "" else L.t("offline_title"), HORIZONTAL_ALIGNMENT_LEFT, SIZE.x - 90.0, 21, UITheme.GOLD)
	UITheme.draw_fit(self, UITheme.font_body, Vector2(82, 50), L.t("off_away", [L.duration(away_s())]), HORIZONTAL_ALIGNMENT_LEFT, SIZE.x - 90.0, 15, UITheme.TEXT)
	draw_line(Vector2(0, 76), Vector2(SIZE.x, 76), Color(UITheme.BORDER_HI, 0.5), 1.0)

	UITheme.draw_fit(self, UITheme.font_body, Vector2(0, 98), watch_text(), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x, 14, Color("f0b060") if capped() else (UITheme.TEXT_DIM if locked() else UITheme.TEXT))
	if locked():
		draw_multiline_string(UITheme.font_body, Vector2(30, 150), tip_text(), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x - 60.0, 14, 4, UITheme.TEXT)
		return

	var list: Array = tiles()
	var gap: float = (SIZE.x - list.size() * TILE_W) / float(list.size() + 1)
	for i in list.size():
		var t: Array = list[i]
		var r: = Rect2(gap + i * (TILE_W + gap), 112, TILE_W, TILE_H)
		draw_style_box(UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 4), r)
		var tx: float = r.position.x
		if str(t[0]) != "" and Art.has_tex(str(t[0])):
			draw_texture_rect(Art.tex(str(t[0])), Rect2(r.position.x + 12.0, r.position.y + 14.0, 22, 22), false)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(tx, r.position.y + 32.0), str(t[1]), HORIZONTAL_ALIGNMENT_CENTER, TILE_W, 20, t[3])
		UITheme.draw_fit(self, UITheme.font_body, Vector2(tx, r.position.y + 54.0), str(t[2]).to_upper(), HORIZONTAL_ALIGNMENT_CENTER, TILE_W, 11, UITheme.TEXT_DIM)

	var up: bool = int(rec.get("lvl", 0)) + int(rec.get("plvl", 0)) > 0
	UITheme.draw_fit(self, UITheme.font_bold, Vector2(gap, 212), level_text(), HORIZONTAL_ALIGNMENT_LEFT, 240, 15, UITheme.GOLD if up else UITheme.TEXT)
	var bar: = Rect2(gap + 250.0, 200, SIZE.x - 2 * gap - 250.0, 14)
	draw_rect(bar, Color(0, 0, 0, 0.55))
	draw_rect(Rect2(bar.position, Vector2(bar.size.x * clampf(_xp_frac, 0.0, 1.0), bar.size.y)), Color("6fb7e8") if int(hero.get("lvl", 1)) >= Defs.MAX_LEVEL else UITheme.XP)
	draw_rect(bar, UITheme.BORDER, false, 1.0)
	UITheme.draw_fit(self, UITheme.font_body, Vector2(bar.position.x, bar.position.y + 11.0), "%d %%" % int(_xp_frac * 100.0), HORIZONTAL_ALIGNMENT_CENTER, bar.size.x, 10, UITheme.TEXT)

	draw_multiline_string(UITheme.font_body, Vector2(20, 246), tip_text(), HORIZONTAL_ALIGNMENT_CENTER, SIZE.x - 40.0, 12, 2, UITheme.TEXT_DIM)
