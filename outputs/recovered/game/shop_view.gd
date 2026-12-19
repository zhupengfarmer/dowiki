class_name ShopView
extends Control







signal buy_requested(id: String, price: int, label: String)
signal pack_requested(pack_id: String)
signal follow_requested(cid: String)

const SIZE: = Vector2(940, 448)
const HEAD_H: = 58.0
const TAB_W: = 168.0
const TAB_H: = 33.0
const PAD: = 16.0
const TABS: Array[String] = ["supporter", "doompack", "special", "stars", "classes", "skins", "comps", "storage", "trade"]

var tab: = "supporter"
var shop: Dictionary = ShopData.empty()
var skins: Dictionary = {}
var currency: = "EUR"
var skin_cls: = "knight"
var cls_locked: = false
var hero_name: = ""
var skin_sel: = ""
var busy: = false
var follow: = ""
var has70: = false
var msg: = ""
var msg_col: = UITheme.TEXT_DIM

var _hits: Array = []
var _hover: = -1
var _t: = 0.0
var _tex: = {}
var _star: Texture2D

var _stage: Control
var _hold: Node2D
var _actor: Actor
var _actor_key: = ""
var _act_t: = 0.0
var _rank_lay: ColorRect
var _rank_top: Control
var _rank_row: = Rect2()


func _init() -> void :
	size = SIZE
	custom_minimum_size = SIZE
	mouse_filter = Control.MOUSE_FILTER_STOP
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_star = Art.tex("icons/ui/star_big")
	_stage = Control.new()
	_stage.clip_contents = true
	_stage.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_stage.visible = false
	_stage.draw.connect(_draw_stage_bg)
	add_child(_stage)
	_hold = Node2D.new()
	_stage.add_child(_hold)
	_rank_lay = ColorRect.new()
	_rank_lay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_rank_lay.visible = false
	var m: = ShaderMaterial.new()
	m.shader = load("res://game/rank_fx.gdshader")
	_rank_lay.material = m
	add_child(_rank_lay)
	_rank_top = Control.new()
	_rank_top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_rank_top.visible = false
	_rank_top.draw.connect(_draw_rank_row)
	add_child(_rank_top)


func set_state(sh: Dictionary, sk: Dictionary, cur_cls: String = "", cur: String = "") -> void :
	shop = ShopData.norm(sh)
	skins = sk if typeof(sk) == TYPE_DICTIONARY else {}
	cls_locked = cur_cls != "" and Profile.SKINS.has(cur_cls)
	if cls_locked and skin_cls != cur_cls:
		skin_cls = cur_cls
		skin_sel = ""
	if cur != "":
		currency = cur
	queue_redraw()


func show_tab(t: String) -> void :
	if t in TABS:
		tab = t
		msg = ""
		queue_redraw()


func set_msg(text: String, col: Color = UITheme.TEXT_DIM) -> void :
	msg = text
	msg_col = col
	queue_redraw()


func _process(delta: float) -> void :
	if not is_visible_in_tree():
		return
	_t += delta
	queue_redraw()
	var on: bool = tab == "skins"
	_stage.visible = on
	_rank_top.visible = on
	if not on:
		_rank_lay.visible = false
	if on:
		_rank_top.queue_redraw()
		_stage.queue_redraw()

		_act_t += delta
		if _actor != null and _act_t > 2.6:
			_act_t = 0.0
			_actor.attack()


func _gui_input(ev: InputEvent) -> void :
	if ev is InputEventMouseMotion:
		var h: = -1
		for i in _hits.size():
			if (_hits[i]["r"] as Rect2).has_point(ev.position):
				h = i
		if h != _hover:
			_hover = h
			mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if h >= 0 and not _dead(_hits[h]) else Control.CURSOR_ARROW
	elif ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
		for hit: Dictionary in _hits:
			if (hit["r"] as Rect2).has_point(ev.position):
				_click(hit)
				accept_event()
				return


func _notification(what: int) -> void :
	if what == NOTIFICATION_MOUSE_EXIT:
		_hover = -1



func _dead(hit: Dictionary) -> bool:
	return hit.get("dead", false) or (busy and str(hit["k"]) in ["pack", "buy"])


func _click(hit: Dictionary) -> void :
	if _dead(hit):
		return
	match str(hit["k"]):
		"tab":
			Sfx.play("click")
			show_tab(str(hit["id"]))
		"cls":
			Sfx.play("click")
			if not cls_locked:
				skin_cls = str(hit["id"])
				skin_sel = ""
		"skin":
			Sfx.play("click")
			skin_sel = str(hit["id"])
		"pack":
			Sfx.play("click")
			pack_requested.emit(str(hit["id"]))
		"follow":
			Sfx.play("click")
			follow_requested.emit("" if follow == str(hit["id"]) else str(hit["id"]))
		"buy":
			if int(shop["stars"]) < int(hit["price"]):
				Sfx.play("error")
				var need: String = L.t("shop_need_more", [ShopView.num(int(hit["price"]) - int(shop["stars"]))])
				show_tab("stars")
				set_msg(need, UITheme.BAD)
				return
			Sfx.play("click")
			buy_requested.emit(str(hit["id"]), int(hit["price"]), str(hit["label"]))
	queue_redraw()




func _draw() -> void :
	_hits.clear()
	var caps: Font = UITheme.caps_font()
	var title: Font = UITheme.font_title
	var body: Font = UITheme.font_body
	draw_rect(Rect2(Vector2.ZERO, SIZE), Color(0.028, 0.033, 0.047))
	_draw_sky(Rect2(Vector2.ZERO, Vector2(SIZE.x, HEAD_H)))

	UITheme.draw_fit_outline(self, title, Vector2(PAD, 30), L.t("shop_title"), HORIZONTAL_ALIGNMENT_LEFT, 360, 22, 4, Color(0, 0, 0, 0.85))
	UITheme.draw_fit(self, title, Vector2(PAD, 30), L.t("shop_title"), HORIZONTAL_ALIGNMENT_LEFT, 360, 22, UITheme.GOLD)
	UITheme.draw_fit(self, body, Vector2(PAD, 49), L.t("shop_sub"), HORIZONTAL_ALIGNMENT_LEFT, 470, 12, UITheme.TEXT_DIM)
	_draw_balance(Rect2(SIZE.x - 296, 11, 280, 36))
	draw_line(Vector2(0, HEAD_H), Vector2(SIZE.x, HEAD_H), Color(UITheme.BORDER_HI, 0.45), 1.0)

	for i in TABS.size():
		_draw_tab(TABS[i], Rect2(0, HEAD_H + 10 + i * (TAB_H + 5), TAB_W, TAB_H), caps)
	draw_line(Vector2(TAB_W + 8, HEAD_H + 10), Vector2(TAB_W + 8, SIZE.y - 34), Color(UITheme.BORDER, 0.6), 1.0)
	var area: = Rect2(TAB_W + 22, HEAD_H + 12, SIZE.x - TAB_W - 22 - PAD, SIZE.y - HEAD_H - 12 - 40)
	match tab:
		"supporter":
			_draw_supporter(area, caps, title, body)
		"doompack":
			_draw_doompack(area, caps, title, body)
		"special":
			_draw_special(area, caps, title, body)
		"stars":
			_draw_packs(area, caps, title, body)
		"classes":
			_draw_classes(area, caps, title, body)
		"skins":
			_draw_skins(area, caps, title, body)
		"comps":
			_draw_comps(area, caps, title, body)
		"storage":
			_draw_storage(area, caps, title, body)
		"trade":
			_draw_trade(area, caps, title, body)

	var foot: String = msg if msg != "" else (L.t("shop_wait") if busy else L.t("shop_foot_" + tab))
	var fcol: Color = msg_col if msg != "" else (UITheme.STEAM if busy else Color(UITheme.TEXT_DIM, 0.85))
	draw_line(Vector2(TAB_W + 22, SIZE.y - 30), Vector2(SIZE.x - PAD, SIZE.y - 30), Color(UITheme.BORDER, 0.4), 1.0)
	UITheme.draw_fit(self, body, Vector2(TAB_W + 22, SIZE.y - 11), foot, HORIZONTAL_ALIGNMENT_LEFT, SIZE.x - TAB_W - 22 - PAD, 12, fcol)



func _draw_sky(r: Rect2) -> void :
	draw_rect(r, Color(0.06, 0.045, 0.085))
	UiFx.glow_at(self, Vector2(r.size.x * 0.72, r.size.y * 0.5), 260.0, Color(0.45, 0.38, 0.95, 0.12))
	for k in 26:
		var x: float = fmod(k * 137.5 + 31.0, r.size.x)
		var y: float = fmod(k * 53.3 + 11.0, r.size.y - 6.0) + 3.0
		var a: float = 0.25 + 0.35 * (0.5 + 0.5 * sin(_t * (0.8 + fmod(k * 0.37, 1.4)) + k))
		draw_rect(Rect2(x, y, 1.5, 1.5), Color(0.86, 0.84, 1.0, a))


func _draw_balance(r: Rect2) -> void :
	var caps: Font = UITheme.caps_font()
	var title: Font = UITheme.font_title
	draw_rect(r, Color(0.03, 0.022, 0.05, 0.9))
	draw_rect(r.grow(-0.5), Color(0.62, 0.56, 1.0, 0.45), false, 1.0)
	_star_at(Vector2(r.position.x + 20, r.get_center().y), 13.0, 1.0)
	var n: String = ShopView.num(int(shop["stars"]))
	UITheme.draw_fit(self, title, Vector2(r.position.x + 40, r.position.y + 25), n, HORIZONTAL_ALIGNMENT_LEFT, 110, 19, Color(0.9, 0.88, 1.0))

	if tab == "stars":
		return
	var b: = Rect2(r.end.x - 124, r.position.y + 4, 120, r.size.y - 8)
	var hov: bool = _hits.size() == _hover
	_hits.append({"r": b, "k": "tab", "id": "stars"})
	_button(b, L.t("shop_get"), Color(0.5, 0.42, 0.95), hov, caps, 11)


func _draw_tab(id: String, r: Rect2, caps: Font) -> void :
	var on: bool = tab == id
	var idx: int = _hits.size()
	_hits.append({"r": r, "k": "tab", "id": id})
	var hov: bool = idx == _hover
	var col: Color = UITheme.GOLD if on else (UITheme.TEXT if hov else UITheme.TEXT_DIM)
	if on:
		draw_rect(r, Color(0.076, 0.099, 0.168, 0.95))
		draw_rect(Rect2(r.position, Vector2(3, r.size.y)), UITheme.GOLD)
	elif hov:
		draw_rect(r, Color(0.066, 0.081, 0.126, 0.8))
	var ic: Texture2D = _tab_icon(id)
	if ic != null:
		var s: float = 24.0
		draw_texture_rect(ic, Rect2(r.position + Vector2(14, (r.size.y - s) * 0.5), Vector2(s, s)), false, Color(1, 1, 1, 1.0 if on or hov else 0.75))

	var is_new: bool = (id == "doompack" or id == "classes") and not ShopData.class_owned(shop, "doomcaller")
	UITheme.draw_fit(self, caps, Vector2(r.position.x + 48, r.get_center().y + 5), L.t("shop_tab_" + id), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 56, 13, col)
	if is_new:
		_new_chip(Vector2(r.position.x + 26, r.position.y + 7), caps, false, 8)


func _tab_icon(id: String) -> Texture2D:
	match id:
		"supporter":
			return Art.tex("icons/ui/crown_big")
		"doompack":
			return Art.tex("skins/gilded/doomcaller/avatar")
		"special":
			return Art.tex("icons/ui/vet_tome")
		"stars":
			return _star
		"classes":
			return Art.tex("icons/ui/hud_char")
		"skins":
			return Art.tex("icons/ui/outfit")
		"comps":
			var ct: Texture2D = Art.tex("comp/finch")
			return ct if ct != null else Art.tex("icons/ui/hud_minion")
		"storage":
			return Art.tex("icons/ui/loot_chest")
		"trade":
			return Art.tex("icons/ui/hud_auction")
	return null




const SUP_GOLD: = Color("ffcf5a")


func _draw_supporter(area: Rect2, caps: Font, title: Font, body: Font) -> void :
	var own: bool = ShopData.is_supporter(shop)
	var col: Color = SUP_GOLD
	draw_rect(area, Color(0.07, 0.05, 0.035))
	UiFx.glow_at(self, area.position + Vector2(area.size.x * 0.25, area.size.y * 0.45), area.size.x * 0.42, Color(col, 0.14))
	UiFx.glow_at(self, area.position + Vector2(area.size.x * 0.8, 30), area.size.x * 0.35, Color(0.55, 0.42, 1.0, 0.1))

	var art: = Rect2(area.position + Vector2(18, 18), Vector2(area.size.x * 0.4, area.size.y - 36))
	var sup_cls: Array = Profile.CLASS_ORDER.filter( func(x: String) -> bool: return not (x in ShopData.NOT_SUPPORTER))
	var n: int = sup_cls.size()

	var fan: Array = []
	fan.resize(n)
	var mid: int = n / 2
	fan[mid] = sup_cls[n - 1]
	for k in n - 1:
		var off_k: int = (k / 2 + 1) * (-1 if k % 2 == 0 else 1)
		fan[mid + off_k] = sup_cls[k]

	var fan_x0: float = art.position.x + 26.0
	var fan_w: float = art.size.x - 52.0
	var cw: float = fan_w * 0.27
	var ch: float = art.size.y - 78.0
	var step: float = (fan_w - cw) / maxf(1.0, float(n - 1))
	var base_y: float = art.position.y + 44.0

	var order: Array = range(n)
	order.sort_custom( func(a: int, b: int) -> bool: return absi(a - mid) > absi(b - mid))
	for i: int in order:
		var c: String = fan[i]
		var d: int = i - mid
		var ang: float = deg_to_rad(d * 6.0)
		var front: bool = d == 0
		var sc: float = 1.08 if front else 1.0 - absi(d) * 0.03
		var cx: float = fan_x0 + cw * 0.5 + i * step
		var cy: float = base_y + ch * 0.5 + absi(d) * absi(d) * 4.0 + (-4.0 if front else 0.0)
		draw_set_transform(Vector2(cx, cy), ang, Vector2(sc, sc))
		var r: = Rect2( - cw * 0.5, - ch * 0.5, cw, ch)
		draw_rect(Rect2(r.position + Vector2(3, 5), r.size), Color(0, 0, 0, 0.55))
		var tex: Texture2D = _splash(c, "default")
		if tex != null:
			_cover(tex, r)
		else:
			draw_rect(r, Color(0.1, 0.08, 0.06))

		for g in 6:
			var gy: float = r.end.y - (6 - g) * 12.0
			draw_rect(Rect2(r.position.x, gy, r.size.x, 12.0), Color(0.04, 0.03, 0.02, 0.1 + g * 0.1))
		if not front:
			draw_rect(r, Color(0, 0, 0, 0.12 + absi(d) * 0.06))
		draw_rect(r.grow(-0.5), Color(col, 0.95 if front else 0.55), false, 2.0 if front else 1.0)
		if front:
			draw_rect(r.grow(2.5), Color(col, 0.35), false, 2.0)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


	var crown: Texture2D = Art.tex("icons/ui/crown_big")

	var cc: = Vector2(fan_x0 + cw * 0.5 + mid * step, base_y - 4.0 - 6.0)
	if crown != null:
		var cs: = Vector2(64, 64)
		UiFx.glow_at(self, cc + Vector2(0, 2), 46.0, Color(col, 0.22))
		draw_texture_rect(crown, Rect2(cc - Vector2(cs.x * 0.5, cs.y * 0.92) + Vector2(2, 3), cs), false, Color(0, 0, 0, 0.55))
		draw_texture_rect(crown, Rect2(cc - Vector2(cs.x * 0.5, cs.y * 0.92), cs), false)

	var x0: float = art.end.x + 26.0
	var rw: float = area.end.x - x0 - 18.0
	var tfs: int = _fit_fs(title, L.t("shop_sup_title"), rw, 26)
	UITheme.draw_fit_outline(self, title, Vector2(x0, area.position.y + 40), L.t("shop_sup_title"), HORIZONTAL_ALIGNMENT_LEFT, rw, tfs, 4, Color(0, 0, 0, 0.85))
	UITheme.draw_fit(self, title, Vector2(x0, area.position.y + 40), L.t("shop_sup_title"), HORIZONTAL_ALIGNMENT_LEFT, rw, tfs, col)
	UITheme.draw_fit(self, body, Vector2(x0, area.position.y + 60), L.t("shop_sup_sub"), HORIZONTAL_ALIGNMENT_LEFT, rw, 13, UITheme.TEXT)
	var n_skins: = 0
	for c2: String in Defs.CLASSES:
		for e: Dictionary in Profile.SKINS.get(c2, []):
			if bool(e.get("shop", false)):
				n_skins += 1
	var ct: Texture2D = Art.tex("comp/finch")
	var rows: Array = [
		[Art.tex("icons/ui/hud_char"), L.t("shop_sup_cls", [Defs.CLASSES.size() - ShopData.NOT_SUPPORTER.size()])], 
		[Art.tex("icons/ui/outfit"), L.t("shop_sup_skins", [n_skins])], 
		[ct if ct != null else Art.tex("icons/ui/hud_minion"), L.t("shop_sup_comps", [CompData.LIST.size()])], 
		[Art.tex("icons/ui/loot_chest"), L.t("shop_sup_pages", [ShopData.PAGES_MAX])], 
		[Art.tex("icons/ui/sigil_legendary"), L.t("shop_sup_pockets", [ShopData.CHARM_MAX, ShopData.SIGIL_MAX])], 
		[Art.tex("icons/ui/hud_auction"), L.t("shop_sup_market")], 
	]

	var have: Array = ShopData.supporter_have(shop, skins) if not own else ["", "", "", "", "", ""]
	var y: float = area.position.y + 78.0
	for i in rows.size():
		var rr: = Rect2(x0, y + i * 29.0, rw, 26)
		draw_rect(rr, Color(1, 1, 1, 0.035 if i % 2 == 0 else 0.015))
		if rows[i][0] != null:
			draw_texture_rect(rows[i][0], Rect2(rr.position + Vector2(6, 3), Vector2(20, 20)), false)
		var note: String = _have_text(i, have[i])
		UITheme.draw_fit(self, body, Vector2(rr.position.x + 34, rr.position.y + 18), str(rows[i][1]), HORIZONTAL_ALIGNMENT_LEFT, (rw * 0.56 if note != "" else rw - 64), 14, UITheme.TEXT)
		if note != "":
			UITheme.draw_fit(self, caps, Vector2(rr.position.x + rw * 0.56 + 40, rr.position.y + 17), note, HORIZONTAL_ALIGNMENT_RIGHT, rw * 0.44 - 66, 11, UITheme.GOLD)
		_check(Vector2(rr.end.x - 14, rr.get_center().y), UITheme.GOLD if note != "" else UITheme.GREEN)
	var by: float = area.end.y - 58.0
	if own:
		var tb: = Rect2(x0, by, rw, 40)
		draw_rect(tb, Color(0.1, 0.16, 0.08, 0.9))
		draw_rect(tb.grow(-0.5), Color(UITheme.GREEN, 0.6), false, 1.0)
		_text_c(title, L.t("shop_sup_thanks"), tb.get_center() + Vector2(0, 6), _fit_fs(title, L.t("shop_sup_thanks"), rw - 16, 16), UITheme.GREEN.lightened(0.25))
	else:
		var worth: String = L.t("shop_sup_worth", [ShopView.num(ShopData.supporter_worth())])
		var wl: PackedStringArray = [worth]
		if caps.get_string_size(worth, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x > rw * 0.42:
			wl = UITheme.split_two(caps, worth, rw * 0.42, 12)

		var sup_cost: int = ShopData.supporter_price(shop, skins)
		if sup_cost < ShopData.SUPPORTER_PRICE:
			var off: int = ShopData.SUPPORTER_PRICE - sup_cost
			var pct: int = int(round(100.0 * off / ShopData.SUPPORTER_PRICE))
			wl = [L.t("shop_sup_credit", [pct]), worth]
		for k in wl.size():
			UITheme.draw_fit(self, caps, Vector2(x0, by + 25 - (wl.size() - 1) * 8 + k * 16), wl[k], HORIZONTAL_ALIGNMENT_LEFT, rw * 0.42, 12, Color(col, 0.9))
		_price_button(Rect2(x0 + rw * 0.45, by, rw * 0.55, 40), "supporter", sup_cost, L.t("shop_sup_title"), false, caps, title)
		if sup_cost < ShopData.SUPPORTER_PRICE:

			var old_t: String = ShopView.num(ShopData.SUPPORTER_PRICE)
			var ow: float = caps.get_string_size(old_t, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
			var op: = Vector2(x0 + rw * 0.45 + 14.0, by + 25.0)
			draw_string(caps, op, old_t, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(UITheme.TEXT_DIM, 0.9))
			draw_line(op + Vector2(-2, -5), op + Vector2(ow + 2, -5), Color(UITheme.BAD, 0.9), 1.5)
	draw_rect(area.grow(-0.5), Color(col, 0.5), false, 1.0)
	_corners(area, Color(col, 0.9))



func _have_text(row: int, v: Variant) -> String:
	if row == 0 and v is Array and not (v as Array).is_empty():
		var names: PackedStringArray = []
		for c: String in v:
			names.append(L.t("cls_" + c))
		return L.t("shop_sup_have", [", ".join(names)])
	if row == 5 and v == true:
		return L.t("shop_sup_have_x")
	if v is String and v != "":
		return L.t("shop_sup_have", [v])
	return ""




const NEW_COL: = Color("ff5a3c")
const DOOM_COL: = Color("e0453a")
const VET_GOLD: = Color("ffcf5a")



func _new_chip(c: Vector2, caps: Font, right: bool = false, fs: int = 10) -> void :
	var t: String = L.t("shop_new")
	var tw: float = caps.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var w: float = tw + fs * 1.2
	var hh: float = fs * 1.8
	var r: = Rect2((c.x - w) if right else (c.x - w * 0.5), c.y - hh * 0.5, w, hh)
	var pulse: float = 0.5 + 0.5 * sin(_t * 3.2)
	UiFx.glow_at(self, r.get_center(), w * 0.9, Color(NEW_COL, 0.18 + 0.14 * pulse))
	draw_rect(r, Color(NEW_COL.darkened(0.35), 0.95))
	draw_rect(Rect2(r.position + Vector2(1, 1), Vector2(r.size.x - 2, 6)), Color(1, 1, 1, 0.14))
	draw_rect(r.grow(-0.5), NEW_COL.lightened(0.3), false, 1.0)
	_text_c(caps, t, r.get_center() + Vector2(0, fs * 0.35), fs, Color(1, 0.96, 0.9))


func _draw_doompack(area: Rect2, caps: Font, title: Font, body: Font) -> void :
	var col: Color = DOOM_COL
	var own: bool = ShopData.owned(shop, skins, ShopData.DOOM_PACK)
	draw_rect(area, Color(0.06, 0.035, 0.035))
	UiFx.glow_at(self, area.position + Vector2(area.size.x * 0.25, area.size.y * 0.5), area.size.x * 0.4, Color(col, 0.16))
	UiFx.glow_at(self, area.position + Vector2(area.size.x * 0.78, 40), area.size.x * 0.3, Color(VET_GOLD, 0.08))

	var art: = Rect2(area.position + Vector2(16, 16), Vector2(area.size.x * 0.42, area.size.y - 32))
	var cw: float = floorf((art.size.x - 8.0) * 0.5)
	var pics: Array = [[_splash("doomcaller", "default"), col, L.t("cls_doomcaller")], [_splash("doomcaller", "gilded"), VET_GOLD, L.t("shop_ult")]]
	for i in 2:
		var off: float = -6.0 if i == 0 else 6.0
		var r: = Rect2(art.position.x + i * (cw + 8.0), art.position.y + 8.0 + off, cw, art.size.y - 16.0)
		draw_rect(r.grow(2), Color(0, 0, 0, 0.6))
		if pics[i][0] != null:
			_cover(pics[i][0], r)
		draw_rect(Rect2(r.position.x, r.end.y - 34, r.size.x, 34), Color(0, 0, 0, 0.55))
		_text_c(caps, str(pics[i][2]), Vector2(r.get_center().x, r.end.y - 12), 11, (pics[i][1] as Color).lightened(0.25))
		draw_rect(r.grow(-0.5), Color(pics[i][1], 0.7), false, 1.0)

	var tome: Texture2D = Art.tex("icons/ui/vet_tome")
	if tome != null:
		var tc: = Vector2(art.get_center().x, art.end.y - 64)
		UiFx.glow_at(self, tc, 52.0, Color(VET_GOLD, 0.35 + 0.1 * sin(_t * 2.0)))
		draw_texture_rect(tome, Rect2(tc - Vector2(34, 34), Vector2(68, 68)), false)

	var x0: float = art.end.x + 24.0
	var rw: float = area.end.x - x0 - 16.0
	var head: String = L.t("shop_doom_title")
	var tfs: int = _fit_fs(title, head, rw - 60, 25)
	UITheme.draw_fit_outline(self, title, Vector2(x0, area.position.y + 38), head, HORIZONTAL_ALIGNMENT_LEFT, rw - 60, tfs, 4, Color(0, 0, 0, 0.85))
	UITheme.draw_fit(self, title, Vector2(x0, area.position.y + 38), head, HORIZONTAL_ALIGNMENT_LEFT, rw - 60, tfs, col.lightened(0.2))
	if not own:
		_new_chip(Vector2(area.end.x - 18, area.position.y + 30), caps, true)
	UITheme.draw_fit(self, body, Vector2(x0, area.position.y + 58), L.t("shop_doom_sub"), HORIZONTAL_ALIGNMENT_LEFT, rw, 13, UITheme.TEXT)
	var rows: Array = [
		[Art.tex("icons/ui/hud_char"), L.t("shop_doom_cls"), ShopData.class_owned(shop, "doomcaller"), ShopData.class_price("doomcaller")], 
		[Art.tex("icons/ui/outfit"), L.t("shop_doom_skin"), skins.has("doomcaller/gilded"), ShopData.SKIN_ULT_PRICE], 
		[Art.tex("icons/ui/vet_tome"), L.t("shop_doom_vet"), false, ShopData.VET_PRICE], 
	]
	var y: float = area.position.y + 76.0
	for i in rows.size():
		var rr: = Rect2(x0, y + i * 32.0, rw, 28)
		draw_rect(rr, Color(1, 1, 1, 0.04 if i % 2 == 0 else 0.02))
		if rows[i][0] != null:
			draw_texture_rect(rows[i][0], Rect2(rr.position + Vector2(6, 3), Vector2(22, 22)), false)
		UITheme.draw_fit(self, body, Vector2(rr.position.x + 36, rr.position.y + 19), str(rows[i][1]), HORIZONTAL_ALIGNMENT_LEFT, rw - 120, 14, UITheme.TEXT)
		var pv: String = L.t("shop_have_it") if bool(rows[i][2]) else ShopView.num(int(rows[i][3]))
		UITheme.draw_fit(self, caps, Vector2(rr.end.x - 124, rr.position.y + 18), pv, HORIZONTAL_ALIGNMENT_RIGHT, 90, 11, UITheme.GREEN if bool(rows[i][2]) else Color(UITheme.TEXT_DIM, 0.9))
		_check(Vector2(rr.end.x - 14, rr.get_center().y), UITheme.GREEN)

	var note: = Rect2(x0, y + 3 * 32.0 + 6.0, rw, 40)
	for k in 2:
		UITheme.draw_fit(self, body, Vector2(note.position.x, note.position.y + 13 + k * 16), L.t("shop_doom_note" + str(k + 1)), HORIZONTAL_ALIGNMENT_LEFT, rw, 12, Color(UITheme.TEXT_DIM, 0.95))
	var by: float = area.end.y - 56.0
	if own:
		var tb: = Rect2(x0, by, rw, 40)
		draw_rect(tb, Color(0.1, 0.16, 0.08, 0.9))
		draw_rect(tb.grow(-0.5), Color(UITheme.GREEN, 0.6), false, 1.0)
		_text_c(body, L.t("shop_doom_have"), tb.get_center() + Vector2(0, 5), _fit_fs(body, L.t("shop_doom_have"), rw - 16, 13), UITheme.GREEN.lightened(0.25))
	else:
		var worth: String = L.t("shop_sup_worth", [ShopView.num(ShopData.doom_pack_worth())])
		UITheme.draw_fit(self, caps, Vector2(x0, by + 25), worth, HORIZONTAL_ALIGNMENT_LEFT, rw * 0.42, 12, Color(col.lightened(0.3), 0.95))
		var pb: = Rect2(x0 + rw * 0.45, by, rw * 0.55, 40)
		if has70:
			_price_button(pb, ShopData.DOOM_PACK, ShopData.DOOM_PACK_PRICE, head, false, caps, title)
		else:

			_hits.append({"r": pb, "k": "lock", "id": ShopData.DOOM_PACK, "dead": true})
			draw_rect(pb, Color(0.12, 0.05, 0.05, 0.92))
			draw_rect(pb.grow(-0.5), Color(UITheme.BAD, 0.6), false, 1.0)
			_lock_at(Vector2(pb.position.x + 18, pb.get_center().y), UITheme.BAD.lightened(0.2), 0.7)
			var lt: String = L.t("vet_locked")
			_text_c(caps, lt, pb.get_center() + Vector2(10, 4), _fit_fs(caps, lt, pb.size.x - 44, 12), UITheme.BAD.lightened(0.3))
	draw_rect(area.grow(-0.5), Color(col, 0.55), false, 1.0)
	_corners(area, Color(col, 0.9))


func _draw_special(area: Rect2, caps: Font, title: Font, body: Font) -> void :
	var col: Color = VET_GOLD
	draw_rect(area, Color(0.055, 0.045, 0.03))
	UiFx.glow_at(self, area.position + Vector2(area.size.x * 0.22, area.size.y * 0.45), area.size.x * 0.34, Color(col, 0.14))

	var c: = area.position + Vector2(area.size.x * 0.22, area.size.y * 0.44)
	var bob: float = sin(_t * 1.5) * 3.0
	draw_set_transform(c + Vector2(0, 92), 0.0, Vector2(1.0, 0.22))
	draw_circle(Vector2.ZERO, 74.0, Color(0, 0, 0, 0.5), true, -1.0, true)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	UiFx.glow_at(self, c, 120.0, Color(col, 0.22 + 0.06 * sin(_t * 2.0)))
	for k in 10:
		var a: float = _t * 0.4 + k * TAU / 10.0
		var p: = c + Vector2(cos(a) * 92.0, sin(a) * 30.0 + 40.0 - fmod(_t * 18.0 + k * 13.0, 120.0))
		draw_circle(p, 1.6, Color(col.lightened(0.3), 0.55), true, -1.0, true)
	var tome: Texture2D = Art.tex("icons/ui/vet_tome")
	if tome != null:
		draw_texture_rect(tome, Rect2(c - Vector2(78, 78) + Vector2(0, bob), Vector2(156, 156)), false, Color(1, 1, 1, 1.0 if has70 else 0.6))
	if not has70:
		_lock_at(c + Vector2(52, 52 + bob), col)

	var x0: float = area.position.x + area.size.x * 0.44
	var rw: float = area.end.x - x0 - 18.0
	var head: String = L.t("vet_name")
	var tfs: int = _fit_fs(title, head, rw, 26)
	UITheme.draw_fit_outline(self, title, Vector2(x0, area.position.y + 40), head, HORIZONTAL_ALIGNMENT_LEFT, rw, tfs, 4, Color(0, 0, 0, 0.85))
	UITheme.draw_fit(self, title, Vector2(x0, area.position.y + 40), head, HORIZONTAL_ALIGNMENT_LEFT, rw, tfs, col)
	UITheme.draw_fit(self, body, Vector2(x0, area.position.y + 60), L.t("vet_sub"), HORIZONTAL_ALIGNMENT_LEFT, rw, 13, UITheme.TEXT)
	var lines: Array = [L.t("vet_l1"), L.t("vet_l2"), L.t("vet_l3"), L.t("vet_l4")]
	var y: float = area.position.y + 78.0
	for i in lines.size():
		var rr: = Rect2(x0, y + i * 30.0, rw, 26)
		draw_rect(rr, Color(1, 1, 1, 0.035 if i % 2 == 0 else 0.015))
		var bad: bool = i == 2 and not has70
		draw_circle(Vector2(rr.position.x + 12, rr.get_center().y), 3.0, UITheme.BAD if bad else col, true, -1.0, true)
		UITheme.draw_fit(self, body, Vector2(rr.position.x + 24, rr.position.y + 18), str(lines[i]), HORIZONTAL_ALIGNMENT_LEFT, rw - 30, 13, UITheme.BAD.lightened(0.2) if bad else UITheme.TEXT)
	var have_n: int = ShopData.vet_count(shop)
	var hv: = Rect2(x0, y + lines.size() * 30.0 + 8.0, rw, 22)
	UITheme.draw_fit(self, caps, Vector2(hv.position.x, hv.position.y + 15), L.t("vet_have", [have_n]), HORIZONTAL_ALIGNMENT_LEFT, rw, 12, UITheme.GREEN if have_n > 0 else Color(UITheme.TEXT_DIM, 0.9))
	var by: float = area.end.y - 56.0
	var b: = Rect2(x0 + rw * 0.4, by, rw * 0.6, 40)
	if has70:
		_price_button(b, "vet", ShopData.VET_PRICE, head, false, caps, title)
	else:

		_hits.append({"r": b, "k": "lock", "id": "vet", "dead": true})
		draw_rect(b, Color(0.12, 0.05, 0.05, 0.92))
		draw_rect(b.grow(-0.5), Color(UITheme.BAD, 0.6), false, 1.0)
		_lock_at(Vector2(b.position.x + 18, b.get_center().y), UITheme.BAD.lightened(0.2), 0.7)
		var lt: String = L.t("vet_locked")
		_text_c(caps, lt, b.get_center() + Vector2(10, 4), _fit_fs(caps, lt, b.size.x - 44, 12), UITheme.BAD.lightened(0.3))
	UITheme.draw_fit(self, caps, Vector2(x0, by + 25), L.t("vet_each"), HORIZONTAL_ALIGNMENT_LEFT, rw * 0.38, 11, Color(col, 0.85))
	draw_rect(area.grow(-0.5), Color(col, 0.5), false, 1.0)
	_corners(area, Color(col, 0.9))


func _lock_at(c: Vector2, col: Color, k: float = 1.0) -> void :
	draw_circle(c + Vector2(0, 2) * k, 17.0 * k, Color(0, 0, 0, 0.6), true, -1.0, true)
	draw_arc(c + Vector2(0, -4) * k, 6.0 * k, PI, TAU, 14, col, 3.0 * k, true)
	draw_rect(Rect2(c.x - 8.5 * k, c.y - 4.0 * k, 17.0 * k, 13.0 * k), col)
	draw_rect(Rect2(c.x - 1.5 * k, c.y, 3.0 * k, 5.0 * k), Color(0, 0, 0, 0.75))




func _draw_packs(area: Rect2, caps: Font, title: Font, body: Font) -> void :
	var n: int = ShopData.PACKS.size()
	var gap: float = 12.0
	var w: float = floorf((area.size.x - gap * (n - 1)) / n)
	var base_rate: float = float(ShopData.PACKS[0]["stars"]) / float(ShopData.PACKS[0]["USD"])
	for i in n:
		var p: Dictionary = ShopData.PACKS[i]
		var r: = Rect2(area.position.x + i * (w + gap), area.position.y, w, area.size.y)
		var idx: int = _hits.size()
		_hits.append({"r": r, "k": "pack", "id": str(p["id"])})
		var hov: bool = idx == _hover and not busy
		var accent: = Color(0.55, 0.5, 1.0).lerp(Color(1.0, 0.82, 0.45), float(i) / float(n - 1))
		draw_rect(r, Color(0.07, 0.055, 0.1))
		UiFx.glow_at(self, r.position + Vector2(w * 0.5, 104), w * (0.62 + 0.06 * i), Color(accent, 0.16 + (0.08 if hov else 0.0)))

		_star_pile(r.position + Vector2(w * 0.5, 100), i, accent)
		var amount: String = ShopView.num(int(p["stars"]))
		_text_c(title, amount, Vector2(r.get_center().x, r.position.y + 196), 26, Color(0.93, 0.91, 1.0))
		_text_c(caps, L.t("shop_stars_word"), Vector2(r.get_center().x, r.position.y + 216), 11, Color(accent, 0.95))
		var bonus: int = int(roundf((float(p["stars"]) / float(p["USD"]) / base_rate - 1.0) * 100.0))
		if bonus > 0:
			var rb: = Rect2(r.position.x + 10, r.position.y + 10, w - 20, 22)
			draw_rect(rb, Color(accent, 0.22))
			draw_rect(rb.grow(-0.5), Color(accent, 0.6), false, 1.0)
			_text_c(caps, L.t("shop_bonus", [bonus]), rb.get_center() + Vector2(0, 4), 10, accent.lightened(0.35))
		var price: Array = ShopData.pack_price(p, currency)
		var b: = Rect2(r.position.x + 12, r.end.y - 52, w - 24, 38)
		_button(b, ShopView.money(int(price[1]), str(price[0])), Color(0.48, 0.42, 0.95), hov, title, 17)
		draw_rect(r.grow(-0.5), Color(accent, 0.75 if hov else 0.35), false, 1.0 if not hov else 2.0)
		if hov:
			_corners(r, accent.lightened(0.2))


func _star_pile(c: Vector2, k: int, accent: Color) -> void :

	var spots: Array = [[[0, 0, 1.0]], [[-14, 6, 0.75], [10, -4, 1.0]], [[-20, 10, 0.7], [20, 10, 0.7], [0, -6, 1.0]], 
		[[-24, 14, 0.62], [24, 14, 0.62], [-12, -14, 0.7], [8, 2, 1.0]], 
		[[-30, 18, 0.55], [30, 18, 0.55], [-22, -16, 0.6], [22, -16, 0.6], [0, -28, 0.55], [0, 6, 1.05]]]
	var list: Array = spots[clampi(k, 0, spots.size() - 1)]
	for s: Array in list:
		var bob: float = sin(_t * 1.6 + float(s[0]) * 0.1) * 2.0
		_star_at(c + Vector2(float(s[0]), float(s[1]) + bob), 30.0 * float(s[2]), 1.0)
	UITheme.draw_sparkles(self, c + Vector2(34, -30), 1, 4.0, 0.0, Color(accent.lightened(0.5), 0.5 + 0.5 * sin(_t * 3.0)))


func _star_at(c: Vector2, r: float, a: float) -> void :
	if _star == null:
		return
	draw_texture_rect(_star, Rect2(c - Vector2(r, r), Vector2(r * 2.0, r * 2.0)), false, Color(1, 1, 1, a))




func _draw_classes(area: Rect2, caps: Font, title: Font, body: Font) -> void :
	var list: Array = []
	for c: String in Profile.CLASS_ORDER:
		if not (c in ShopData.FREE_CLASSES):
			list.append(c)
	var gap: float = 16.0
	var w: float = floorf((area.size.x - gap * (list.size() - 1)) / list.size())
	for i in list.size():
		var c: String = list[i]
		var r: = Rect2(area.position.x + i * (w + gap), area.position.y, w, area.size.y)
		var id: String = "cls:" + c
		var own: bool = ShopData.owned(shop, skins, id)
		_card_art(r, _splash(c, ""), UiFx.CLASS_COL.get(c, UITheme.GOLD), own, caps, title, L.t("cls_" + c), L.t("res_" + c), id, ShopData.class_price(c), false)
		if id in ShopData.NEW_IDS and not own:
			_new_chip(Vector2(r.end.x - 8, r.position.y + 18), caps, true)




func _shop_skins(c: String) -> Array:
	var list: Array = []
	for e: Dictionary in Profile.SKINS.get(c, []):
		if bool(e.get("shop", false)):
			list.append(e)
	return list


func _draw_skins(area: Rect2, caps: Font, title: Font, body: Font) -> void :
	var lw: = 236.0
	var top: float = area.position.y

	if not cls_locked:
		var cw: float = floorf((lw - 2 * 6.0) / 3.0)
		for i in Profile.CLASS_ORDER.size():
			var c: String = Profile.CLASS_ORDER[i]
			var r: = Rect2(area.position.x + (i % 3) * (cw + 6.0), top + (i / 3) * 26.0, cw, 22)
			var idx: int = _hits.size()
			_hits.append({"r": r, "k": "cls", "id": c})
			var on: bool = c == skin_cls
			var col: Color = UiFx.CLASS_COL.get(c, UITheme.GOLD)
			draw_rect(r, Color(col, 0.22) if on else Color(0.057, 0.066, 0.095, 0.9))
			draw_rect(r.grow(-0.5), Color(col, 0.85 if on else (0.5 if idx == _hover else 0.25)), false, 1.0)
			UITheme.draw_fit(self, caps, Vector2(r.position.x, r.get_center().y + 4), L.t("cls_" + c), HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 10, col.lightened(0.25) if on else UITheme.TEXT_DIM)
		top += 58.0
	else:
		var col0: Color = UiFx.CLASS_COL.get(skin_cls, UITheme.GOLD)
		UITheme.draw_fit(self, caps, Vector2(area.position.x + 2, top + 12), L.t("shop_skins_for", [L.t("cls_" + skin_cls)]).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, lw, 11, col0.lightened(0.2))
		top += 22.0
	var list: Array = _shop_skins(skin_cls)
	if list.is_empty():
		return
	if skin_sel == "" or not list.any( func(e: Dictionary) -> bool: return str(e["id"]) == skin_sel):
		skin_sel = str(list[0]["id"])
		for e: Dictionary in list:
			if not ShopData.owned(shop, skins, "skin:%s/%s" % [skin_cls, str(e["id"])]):
				skin_sel = str(e["id"])
				break

	var rh: float = minf(72.0, floorf((area.end.y - top - 6.0 * (list.size() - 1)) / list.size()))
	var sel_e: Dictionary = list[0]
	for i in list.size():
		var e: Dictionary = list[i]
		var sid: String = str(e["id"])
		var id: String = "skin:%s/%s" % [skin_cls, sid]
		var r: = Rect2(area.position.x, top + i * (rh + 6.0), lw, rh)
		var on: bool = sid == skin_sel
		if on:
			sel_e = e
		var idx: int = _hits.size()
		_hits.append({"r": r, "k": "skin", "id": sid})
		var acol: Color = _skin_col(e)
		draw_rect(r, Color(acol, 0.16) if on else (Color(0.066, 0.078, 0.116) if idx == _hover else Color(0.047, 0.055, 0.079)))
		draw_rect(r.grow(-0.5), Color(acol, 0.9 if on else 0.3), false, 1.5 if on else 1.0)
		if on:
			draw_rect(Rect2(r.position, Vector2(3, r.size.y)), acol)
		var pic: = Rect2(r.position + Vector2(8, (rh - (rh - 14)) * 0.5), Vector2(rh - 14, rh - 14))
		draw_rect(pic, Color("1a1e2c"))
		Art.draw_avatar(self, Profile.avatar_key(skin_cls, sid), pic.grow(-1))
		draw_rect(pic, Color(acol, 0.7), false, 1.0)
		var tx: float = pic.end.x + 10
		var nm: String = L.x(str(e["name"]))
		var nfs: = 16
		while nfs > 11 and title.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, nfs).x > r.end.x - tx - 8:
			nfs -= 1
		UITheme.draw_fit(self, title, Vector2(tx, r.position.y + rh * 0.5 - 2), nm, HORIZONTAL_ALIGNMENT_LEFT, r.end.x - tx - 8, nfs, UITheme.GOLD)
		var own: bool = ShopData.owned(shop, skins, id)
		var tag: String
		var tcol: Color
		if own:
			tag = L.t("shop_owned")
			tcol = UITheme.GREEN.lightened(0.2)
		elif ShopData.skin_needs_class(shop, id):
			tag = L.t("shop_cls_first")
			tcol = UITheme.TEXT_DIM
		else:
			tag = L.t("outfit_price", [ShopView.num(ShopData.price(id))])
			tcol = Color(0.82, 0.78, 1.0)
		if bool(e.get("ult", false)):
			tag = L.t("shop_ult") + "  ·  " + tag
		UITheme.draw_fit(self, caps, Vector2(tx, r.position.y + rh * 0.5 + 16), tag, HORIZONTAL_ALIGNMENT_LEFT, r.end.x - tx - 8, 10, tcol)

	var rx: float = area.position.x + lw + 16
	var rw: float = area.end.x - rx
	var sid2: String = str(sel_e["id"])
	var acol2: Color = _skin_col(sel_e)
	var stage: = Rect2(rx, area.position.y, rw, area.size.y - 116)
	_stage.position = stage.position
	_stage.size = stage.size
	_stage.set_meta("col", acol2)
	_stage.set_meta("tex", _splash(skin_cls, sid2))
	_ensure_actor(skin_cls, sid2, stage.size)
	draw_rect(stage.grow(1), Color(acol2, 0.5), false, 1.0)

	var lab_y: float = stage.end.y + 16
	UITheme.draw_fit(self, caps, Vector2(rx, lab_y), L.t("shop_rank_fx").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, rw, 10, Color(UITheme.TEXT_DIM, 0.9))
	_rank_row = Rect2(rx, lab_y + 6, rw, 44)
	var e_row: = {"cls": skin_cls, "skin": sid2, "rank": 1, "name": hero_name if hero_name != "" else L.t("shop_rank_you")}
	var fx: String = RankFx.style_of(e_row)
	var fx_col: Color = RankFx.color_of(e_row, fx)
	var sh: int = RankFx.shader_style(fx)
	_rank_lay.visible = tab == "skins" and sh > 0
	if sh > 0:
		_rank_lay.position = _rank_row.position
		_rank_lay.size = _rank_row.size
		var mat: ShaderMaterial = _rank_lay.material
		mat.set_shader_parameter("style", sh)
		mat.set_shader_parameter("et", SkinExtras.prism_clock())
		mat.set_shader_parameter("col", Vector3(fx_col.r, fx_col.g, fx_col.b))
		mat.set_shader_parameter("px", _rank_row.size)
		mat.set_shader_parameter("seed", 1.0)
	else:
		draw_style_box(UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 4), _rank_row)
	_rank_top.position = Vector2.ZERO
	_rank_top.size = SIZE
	_rank_top.set_meta("row", e_row)

	var by: float = area.end.y - 40
	var id2: String = "skin:%s/%s" % [skin_cls, sid2]
	var bw: = 200.0
	UITheme.draw_fit_outline(self, title, Vector2(rx, by + 26), L.x(str(sel_e["name"])), HORIZONTAL_ALIGNMENT_LEFT, rw - bw - 16, 22, 4, Color(0, 0, 0, 0.85))
	UITheme.draw_fit(self, title, Vector2(rx, by + 26), L.x(str(sel_e["name"])), HORIZONTAL_ALIGNMENT_LEFT, rw - bw - 16, 22, UITheme.GOLD)
	_price_button(Rect2(area.end.x - bw, by, bw, 40), id2, ShopData.price(id2), L.x(str(sel_e["name"])), ShopData.owned(shop, skins, id2), caps, title)


func _skin_col(e: Dictionary) -> Color:
	if bool(e.get("ult", false)):
		return Color("ff8a3d")
	var a: String = str(e.get("aura", ""))
	if SkinAura.PAL.has(a):
		return SkinAura.PAL[a]["mid"]
	var st: String = RankFx.style_of({"cls": skin_cls, "skin": str(e["id"])})
	return RankFx.color_of({"cls": skin_cls, "skin": str(e["id"])}, st) if st != "" else UiFx.CLASS_COL.get(skin_cls, UITheme.GOLD)



func _ensure_actor(c: String, sid: String, area_size: Vector2) -> void :
	var key: String = c + "/" + sid
	if key != _actor_key:
		_actor_key = key
		for ch in _hold.get_children():
			ch.queue_free()
		_actor = Actor.new()
		_hold.add_child(_actor)
		var sk: String = Profile.sprite_key(c, sid)
		var hd: bool = ResourceLoader.exists("res://assets/" + sk + "/hd/idle.png")
		_actor.setup(sk, false, Art.ACTOR_SCALE * (1.25 if hd else 1.0) * 1.35)
		_actor.weapon_attack_only = true
		var w: = Items.generate(DRng.new(7), 10, 2, c, Defs.item_slot("weapon"), c, 0, 0, 0, 10)
		_actor.set_weapon(w)
		_actor.pace = false
		var ak: String = Profile.skin_aura(c, sid)
		if ak != "":
			var sa: = SkinAura.new()
			_actor.add_child(sa)
			sa.setup(_actor, ak)
		var fk: String = Profile.skin_fx(c, sid)
		if fk != "":
			var se: = SkinExtras.new()
			_actor.add_child(se)
			var fc: Array = SkinExtras.FX_COL.get(fk, [Color.WHITE, Color.WHITE])
			se.setup(_actor, fk, fc[0], fc[1])
		_act_t = 1.2
	if _actor != null:
		_actor.position = Vector2(roundf(area_size.x * 0.5), area_size.y - 26.0)
		_actor.target_x = _actor.position.x


func _draw_stage_bg() -> void :
	var r: = Rect2(Vector2.ZERO, _stage.size)
	var col: Color = _stage.get_meta("col", UITheme.GOLD)
	_stage.draw_rect(r, Color(0.021, 0.023, 0.032))
	var tex: Texture2D = _stage.get_meta("tex") if _stage.has_meta("tex") else null
	if tex != null:
		var ts: = Vector2(tex.get_size())
		var k: float = maxf(r.size.x / ts.x, r.size.y / ts.y)
		var src: = Rect2((ts.x * k - r.size.x) * 0.5 / k, (ts.y * k - r.size.y) * 0.3 / k, r.size.x / k, r.size.y / k)
		_stage.draw_texture_rect_region(tex, r, src, Color(0.32, 0.3, 0.32))
	var dk: = Color(0.02, 0.015, 0.02, 0.0)
	var dk2: = Color(0.02, 0.015, 0.02, 0.9)
	UITheme.polyc(_stage, PackedVector2Array([Vector2(0, r.size.y - 80), Vector2(r.size.x, r.size.y - 80), r.size, Vector2(0, r.size.y)]), PackedColorArray([dk, dk, dk2, dk2]))
	UiFx.glow_at(_stage, Vector2(r.size.x * 0.5, r.size.y - 60), r.size.x * 0.45, Color(col, 0.18))
	_stage.draw_rect(Rect2(0, r.size.y - 25, r.size.x, 1), Color(col, 0.35))
	_stage.draw_set_transform(Vector2(r.size.x * 0.5, r.size.y - 25), 0.0, Vector2(1.0, 0.22))
	_stage.draw_circle(Vector2.ZERO, 40.0, Color(0, 0, 0, 0.55), true, -1.0, true)
	_stage.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	UITheme.draw_fit_outline(_stage, UITheme.caps_font(), Vector2(10, 18), L.t("shop_in_game").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, 3, Color(0, 0, 0, 0.8))
	UITheme.draw_fit(_stage, UITheme.caps_font(), Vector2(10, 18), L.t("shop_in_game").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(col.lightened(0.3), 0.9))



func _draw_rank_row() -> void :
	if not _rank_top.has_meta("row"):
		return
	var e: Dictionary = _rank_top.get_meta("row")
	var r: Rect2 = _rank_row
	var now: float = Time.get_ticks_msec() / 1000.0
	var fx: String = RankFx.style_of(e)
	var fx_col: Color = RankFx.color_of(e, fx)
	var cy: float = r.position.y + r.size.y * 0.5
	UITheme.draw_fit(_rank_top, UITheme.font_bold, Vector2(r.position.x, cy + 5.0), "#1", HORIZONTAL_ALIGNMENT_CENTER, 44, 15, UITheme.GOLD)
	var pic: = Rect2(r.position.x + 46, r.position.y + 5.0, 34, 34)
	_rank_top.draw_rect(pic, Color("1a1e2c"))
	Art.draw_avatar(_rank_top, Profile.avatar_key(str(e["cls"]), str(e["skin"])), pic.grow(-1))
	_rank_top.draw_rect(pic, UITheme.BORDER_HI, false, 1.0)
	var npos: = Vector2(pic.end.x + 12, cy + 5.0)
	if RankFx.name(_rank_top, npos, str(e["name"]), fx, fx_col, now):
		RankFx.particles(_rank_top, npos, UITheme.font_bold.get_string_size(str(e["name"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x, fx, fx_col, now)
	else:
		UITheme.draw_fit(_rank_top, UITheme.font_bold, npos, str(e["name"]), HORIZONTAL_ALIGNMENT_LEFT, 200, 15, UITheme.TEXT)




func _draw_comps(area: Rect2, caps: Font, title: Font, body: Font) -> void :
	var n: int = CompData.LIST.size()
	var gap: float = 16.0
	var w: float = floorf((area.size.x - gap * (n - 1)) / float(n))
	for i in n:
		var d: Dictionary = CompData.LIST[i]
		var cid: String = str(d["id"])
		var r: = Rect2(area.position.x + i * (w + gap), area.position.y, w, area.size.y)
		var col: = Color(str(d["col"]))
		var own: bool = CompData.owned(shop, cid)
		var fol: bool = own and follow == cid
		draw_rect(r, Color(0.07, 0.055, 0.06))

		var sky: = Rect2(r.position, Vector2(w, 150))
		var bg: Texture2D = Art.tex(str(d["tex"]) + "_bg")
		if bg != null:

			var bs: = Vector2(bg.get_size())
			var k_s: float = maxf(sky.size.x / bs.x, sky.size.y / bs.y)
			var vis: = sky.size / k_s
			var bsrc: = Rect2(Vector2((bs.x - vis.x) * 0.5, bs.y - vis.y), vis)
			draw_texture_rect_region(bg, sky, bsrc)
		else:
			draw_rect(sky, UiFx.dark(col, 0.1))
		UiFx.glow_at(self, sky.get_center() + Vector2(0, -2), w * 0.34, Color(col, 0.1 + 0.04 * sin(_t * 1.6 + i)))

		for k in 7:
			var sx: float = sky.position.x + 8.0 + fmod(k * 61.0 + i * 29.0, w - 16.0)
			var sy: float = sky.position.y + 8.0 + fmod(k * 37.0 + i * 17.0, 80.0)
			var tw: float = 0.5 + 0.5 * sin(_t * (1.3 + k * 0.37) + k * 2.1 + i)
			draw_rect(Rect2(Vector2(sx, sy).round(), Vector2(1, 1)), Color(1, 1, 1, 0.25 + 0.6 * tw * tw))
		for k in 8:
			var ph: float = fposmod(_t * 0.22 + k * 0.125 + i * 0.33, 1.0)
			var px: float = sky.position.x + fmod(k * 47.0 + i * 13.0, w - 20.0) + 10.0 + sin(_t * 0.9 + k) * 4.0
			var py: float = sky.end.y - 22.0 - ph * 110.0
			draw_rect(Rect2(Vector2(px, py).round(), Vector2(1, 1) if k % 3 else Vector2(2, 2)), Color(col.lightened(0.45), 0.55 * sin(ph * PI)))


		var tex: Texture2D = Art.tex(str(d["tex"]))
		var c: Vector2 = (sky.get_center() + Vector2(0, -6)).round()
		if tex != null:
			var src: = Rect2(Vector2.ZERO, Vector2(tex.get_size()))

			var sc: float = maxf(1.0, floorf(108.0 * float(d.get("scale", 1.0)) / maxf(src.size.x, src.size.y) * 2.0) / 2.0)
			var sz: = (src.size * sc).round()

			draw_set_transform(Vector2(c.x, sky.end.y - 18.0), 0.0, Vector2(1.0, 0.22))
			draw_circle(Vector2.ZERO, sz.x * 0.28, Color(0, 0, 0, 0.28))
			draw_set_transform(c, 0.0, Vector2.ONE)
			draw_texture_rect_region(tex, Rect2(( - sz * 0.5).round(), sz), src, Color(1, 1, 1, 1.0 if own else 0.94))
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		else:
			draw_circle(c, 18.0, col)
		draw_line(Vector2(r.position.x + 12, sky.end.y), Vector2(r.end.x - 12, sky.end.y), Color(col, 0.5), 1.0)

		var nm: String = L.t("comp_name_" + cid)
		_text_c(title, nm, Vector2(r.get_center().x, sky.end.y + 28), _fit_fs(title, nm, w - 20, 19), UITheme.GOLD)
		var bt: String = L.t("comp_b_" + str(d["kind"]), [int(d["bp"]) / 100])
		_text_c(title, bt, Vector2(r.get_center().x, sky.end.y + 56), _fit_fs(title, bt, w - 24, 20), UITheme.GREEN.lightened(0.15))
		var desc: String = L.t("comp_d_" + str(d["kind"]))
		var lines: PackedStringArray = [desc]
		if body.get_string_size(desc, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x > w - 24:
			lines = UITheme.split_two(body, desc, w - 24, 12)
		for k in lines.size():
			_text_c(body, lines[k], Vector2(r.get_center().x, sky.end.y + 80 + k * 16), 12, Color(UITheme.TEXT, 0.9))
		var b: = Rect2(r.position.x + 14, r.end.y - 50, w - 28, 38)
		if not own:
			_price_button(b, "comp:" + cid, CompData.PRICE, L.t("comp_name_" + cid), false, caps, title)
		else:
			_text_c(caps, L.t("comp_active").to_upper(), Vector2(r.get_center().x, b.position.y - 10), 10, UITheme.GREEN.lightened(0.2))
			var idx: int = _hits.size()
			_hits.append({"r": b, "k": "follow", "id": cid})
			_button(b, "", col if fol else Color(0.45, 0.42, 0.38), idx == _hover, caps, 12)
			_text_c(caps, L.t("comp_following") if fol else L.t("comp_follow"), b.get_center() + Vector2(0, 4.5), 13, Color(0.97, 0.96, 1.0))
		draw_rect(r.grow(-0.5), Color(col, 0.7 if fol else 0.35), false, 2.0 if fol else 1.0)




func _draw_storage(area: Rect2, caps: Font, title: Font, body: Font) -> void :
	var gap: float = 18.0

	gap = 12.0
	var w: float = floorf((area.size.x - gap * 3.0) / 4.0)
	var pages: int = ShopData.extra_pages(shop)
	var items: = [
		{"id": "page", "icon": "icons/ui/loot_chest", "name": L.t("shop_page"), "d": L.t("shop_page_d", [Defs.STASH_PAGE]), 
			"state": L.t("shop_page_n", [pages, ShopData.PAGES_MAX]), "price": ShopData.PAGE_PRICE, "col": UITheme.GOLD}, 
		{"id": "charm", "icon": "", 
			"name": L.t("shop_charm"), "d": L.t("shop_charm_d", [Defs.CHARM_STASH]), "auto": L.t("shop_charm_auto"), 
			"state": L.t("shop_page_n", [int(shop.get("charm", 0)), ShopData.CHARM_MAX]), "price": ShopData.CHARM_PRICE, "col": Color("c99cff")}, 
		{"id": "sigil", "icon": "", 
			"name": L.t("shop_sigil"), "d": L.t("shop_sigil_d", [Defs.SIGIL_STASH]), "auto": L.t("shop_sigil_auto"), 
			"state": L.t("shop_page_n", [int(shop.get("sigil", 0)), ShopData.SIGIL_MAX]), "price": ShopData.SIGIL_PRICE, "col": Color("ffb45a")}, 
		{"id": "pouch", "icon": "", 
			"name": L.t("shop_pouch"), "d": L.t("shop_pouch_d", [Defs.POUCH_STASH]), "auto": L.t("shop_pouch_auto"), 
			"state": L.t("shop_page_n", [int(shop.get("pouch", 0)), ShopData.POUCH_MAX]), "price": ShopData.POUCH_PRICE, "col": POUCH_COL}, 
	]
	for i in items.size():
		var it: Dictionary = items[i]
		var r: = Rect2(area.position.x + i * (w + gap), area.position.y, w, area.size.y)
		var own: bool = ShopData.owned(shop, skins, str(it["id"]))
		var col: Color = it["col"]
		draw_rect(r, Color(0.047, 0.055, 0.079))
		UiFx.glow_at(self, r.position + Vector2(w * 0.5, 96), w * 0.5, Color(col, 0.12))
		if str(it["id"]) == "charm":
			_draw_charm_art(Vector2(r.position.x + w * 0.5, r.position.y + 96), col)
		elif str(it["id"]) == "sigil":
			_draw_sigil_art(Vector2(r.position.x + w * 0.5, r.position.y + 96), col)
		elif str(it["id"]) == "pouch":
			_draw_pouch_art(Vector2(r.position.x + w * 0.5, r.position.y + 96), col)
		else:
			_draw_page_art(Vector2(r.position.x + w * 0.5, r.position.y + 96), col)
		_text_c(title, str(it["name"]), Vector2(r.get_center().x, r.position.y + 178), 21, UITheme.GOLD)
		var lines: PackedStringArray = [str(it["d"])]
		if body.get_string_size(str(it["d"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x > w - 40:
			lines = UITheme.split_two(body, str(it["d"]), w - 40, 13)
		for k in lines.size():
			_text_c(body, lines[k], Vector2(r.get_center().x, r.position.y + 204 + k * 18), 13, UITheme.TEXT)
		if str(it["state"]) != "":
			_text_c(caps, str(it["state"]), Vector2(r.get_center().x, r.position.y + (240 if str(it.get("auto", "")) != "" else 250)), 11, Color(col, 0.9))
		if str(it.get("auto", "")) != "":

			for k in 2:
				var at: String = str(it["auto"]) if k == 0 else L.t("shop_auto_off")
				var afs: = 13 if k == 0 else 12
				var lo: = afs - 2
				while afs > lo and body.get_string_size(at, HORIZONTAL_ALIGNMENT_LEFT, -1, afs).x > w - 30:
					afs -= 1
				_text_c(body, at, Vector2(r.get_center().x, r.position.y + 259 + k * 16), afs, col.lightened(0.3) if k == 0 else UITheme.TEXT_DIM)
		_price_button(Rect2(r.position.x + 24, r.end.y - 54, w - 48, 40), str(it["id"]), int(it["price"]), str(it["name"]), own, caps, title)
		draw_rect(r.grow(-0.5), Color(col, 0.35), false, 1.0)



func _draw_charm_art(c: Vector2, col: Color) -> void :
	UiFx.glow_at(self, c + Vector2(0, -10), 90.0, Color(col, 0.16 + 0.05 * sin(_t * 1.8)))
	var chest: Texture2D = Art.tex("icons/ui/loot_chest")
	if chest != null:
		draw_texture_rect(chest, Rect2(c + Vector2(-32, -2), Vector2(64, 64)), false)
	var runes: Array = ["charm_art_1", "charm_art_2", "charm_art_3"]
	var offs: Array = [Vector2(-50, -30), Vector2(0, -52), Vector2(50, -30)]
	for i in 3:
		var tex: Texture2D = Art.tex("icons/ui/" + str(runes[i]))
		if tex == null:
			continue
		var bob: float = sin(_t * 1.6 + i * 1.9) * 3.0
		var p: Vector2 = c + offs[i] + Vector2(0, bob)
		var sz: float = 76.0 if i == 1 else 64.0
		draw_texture_rect(tex, Rect2(p - Vector2(sz, sz) * 0.5, Vector2(sz, sz)), false)

	for k in 7:
		var ph: float = fposmod(_t * 0.45 + k * 0.143, 1.0)
		var x: float = c.x + sin(k * 2.3 + _t * 0.7) * 26.0
		var y: float = c.y + 8.0 - ph * 70.0
		draw_circle(Vector2(x, y), 1.4, Color(col.lightened(0.4), 0.8 * (1.0 - ph)))



func _draw_sigil_art(c: Vector2, col: Color) -> void :
	UiFx.glow_at(self, c + Vector2(0, -10), 90.0, Color(col, 0.16 + 0.05 * sin(_t * 1.8)))
	var chest: Texture2D = Art.tex("icons/ui/loot_chest")
	if chest != null:
		draw_texture_rect(chest, Rect2(c + Vector2(-32, -2), Vector2(64, 64)), false)
	var sg: Array = ["legendary", "primal", "mythic"]
	var offs: Array = [Vector2(-50, -30), Vector2(0, -52), Vector2(50, -30)]
	for i in 3:
		var tex: Texture2D = Art.tex("icons/ui/sigil_" + str(sg[i]))
		if tex == null:
			continue
		var bob: float = sin(_t * 1.6 + i * 1.9) * 3.0
		var p: Vector2 = c + offs[i] + Vector2(0, bob)
		var sz: float = 50.0 if i == 1 else 42.0
		RankFx._blob(self, p, sz * 0.55, Color(col, 0.22))
		draw_texture_rect(tex, Rect2(p - Vector2(sz, sz) * 0.5, Vector2(sz, sz)), false)
	for k in 7:
		var ph: float = fposmod(_t * 0.45 + k * 0.143, 1.0)
		var x: float = c.x + sin(k * 2.3 + _t * 0.7) * 26.0
		var y: float = c.y + 8.0 - ph * 70.0
		draw_circle(Vector2(x, y), 1.4, Color(col.lightened(0.4), 0.8 * (1.0 - ph)))



const POUCH_COL: = Color("8fd46a")


func _draw_pouch_art(c: Vector2, col: Color) -> void :
	UiFx.glow_at(self, c + Vector2(0, -10), 90.0, Color(col, 0.16 + 0.05 * sin(_t * 1.8)))
	var chest: Texture2D = Art.tex("icons/ui/loot_chest")
	if chest != null:
		draw_texture_rect(chest, Rect2(c + Vector2(-32, -2), Vector2(64, 64)), false)
	var pk: Array = ["pouch_gold_1m", "pouch_ult_gold", "pouch_flame_15"]
	var offs: Array = [Vector2(-48, -30), Vector2(0, -52), Vector2(48, -30)]
	for i in 3:
		var tex: Texture2D = Art.tex("icons/ui/" + str(pk[i]))
		if tex == null:
			continue
		var bob: float = sin(_t * 1.6 + i * 1.9) * 3.0
		var p: Vector2 = c + offs[i] + Vector2(0, bob)
		var sz: float = 54.0 if i == 1 else 44.0
		RankFx._blob(self, p, sz * 0.55, Color(col, 0.2))
		draw_texture_rect(tex, Rect2(p - Vector2(sz, sz) * 0.5, Vector2(sz, sz)), false)
	for k in 7:
		var ph: float = fposmod(_t * 0.45 + k * 0.143, 1.0)
		var x: float = c.x + sin(k * 2.3 + _t * 0.7) * 26.0
		var y: float = c.y + 8.0 - ph * 70.0
		draw_circle(Vector2(x, y), 1.4, Color(col.lightened(0.4), 0.8 * (1.0 - ph)))



func _draw_page_art(c: Vector2, col: Color) -> void :
	UiFx.glow_at(self, c + Vector2(0, -6), 80.0, Color(col, 0.12))
	var chest: Texture2D = Art.tex("icons/ui/loot_chest")
	if chest != null:
		draw_texture_rect(chest, Rect2(c + Vector2(-46, -50), Vector2(92, 92)), false)
	var b: = Rect2(c + Vector2(22, -58), Vector2(52, 26))
	draw_rect(b, Color(0.076, 0.099, 0.168, 0.95))
	draw_rect(b.grow(-0.5), Color(col, 0.9), false, 1.0)
	_text_c(UITheme.font_title, "+%d" % Defs.STASH_PAGE, b.get_center() + Vector2(0, 6), 16, UITheme.GOLD)




func _draw_trade(area: Rect2, caps: Font, title: Font, body: Font) -> void :
	var col: Color = UITheme.STEAM
	var own: bool = ShopData.owned(shop, skins, "market")
	draw_rect(area, Color(0.06, 0.06, 0.075))
	draw_rect(area.grow(-0.5), Color(col, 0.4), false, 1.0)

	var ac: = Vector2(area.position.x + 150, area.get_center().y - 10)
	UiFx.glow_at(self, ac, 150.0, Color(col, 0.15 + 0.04 * sin(_t * 1.5)))
	var bob: float = sin(_t * 1.2) * 2.0

	var lic: Texture2D = Art.tex("icons/ui/license_big")
	if lic != null:
		draw_texture_rect(lic, Rect2(ac + Vector2(-132, -112 + bob), Vector2(264, 198)), false)

	var gold: Texture2D = Art.tex("icons/ui/gold")
	if gold != null:
		for k in 3:
			var gp: = ac + Vector2(-62 + k * 34, 84 + sin(_t * 2.0 + k * 1.3) * 2.5)
			draw_texture_rect(gold, Rect2(gp - Vector2(16, 16), Vector2(32, 32)), false)

	for k in 9:
		var ph: float = fposmod(_t * 0.3 + k * 0.111, 1.0)
		var px: float = ac.x + sin(k * 2.7) * 120.0
		var py: float = ac.y + 90.0 - ph * 190.0
		draw_circle(Vector2(px, py), 1.5, Color(col.lightened(0.4), 0.7 * sin(ph * PI)))

	var x0: float = area.position.x + 310
	var tw: float = area.end.x - x0 - 24
	UITheme.draw_fit_outline(self, title, Vector2(x0, area.position.y + 48), L.t("shop_mkt_t"), HORIZONTAL_ALIGNMENT_LEFT, tw, 24, 4, Color(0, 0, 0, 0.85))
	UITheme.draw_fit(self, title, Vector2(x0, area.position.y + 48), L.t("shop_mkt_t"), HORIZONTAL_ALIGNMENT_LEFT, tw, 24, UITheme.GOLD)
	UITheme.draw_fit(self, body, Vector2(x0, area.position.y + 70), L.t("shop_mkt_d"), HORIZONTAL_ALIGNMENT_LEFT, tw, 13, Color(col.lightened(0.3), 0.95))
	var y: float = area.position.y + 104
	for k in 4:
		var lines: PackedStringArray = [L.t("shop_mkt_%d" % (k + 1))]
		if body.get_string_size(lines[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x > tw - 22:
			lines = UITheme.split_two(body, lines[0], tw - 22, 13)
		_check(Vector2(x0 + 7, y - 4), col)
		for j in lines.size():
			UITheme.draw_fit(self, body, Vector2(x0 + 22, y + j * 17), lines[j], HORIZONTAL_ALIGNMENT_LEFT, tw - 22, 13, UITheme.TEXT)
		y += 17 * lines.size() + 12
	_price_button(Rect2(area.end.x - 24 - 220, area.end.y - 60, 220, 40), "market", ShopData.MARKET_PRICE, L.t("shop_mkt_t"), own, caps, title)
	if own:
		UITheme.draw_fit(self, caps, Vector2(x0, area.end.y - 34), L.t("shop_mkt_have").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, tw - 240, 11, UITheme.GREEN.lightened(0.2))



func _fit_fs(f: Font, txt: String, w: float, fs: int) -> int:
	while fs > 10 and f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > w:
		fs -= 1
	return fs


func _check(c: Vector2, col: Color) -> void :
	draw_line(c + Vector2(-5, 0), c + Vector2(-1.5, 4), col.lightened(0.3), 2.0, true)
	draw_line(c + Vector2(-1.5, 4), c + Vector2(6, -5), col.lightened(0.3), 2.0, true)




func _splash(c: String, skin: String) -> Texture2D:
	var key: String = c + "/" + skin
	if not _tex.has(key):
		_tex[key] = InvStage.splash_for(c, skin)
	return _tex[key]



func _card_art(r: Rect2, tex: Texture2D, acol: Color, own: bool, caps: Font, title: Font, name: String, sub: String, id: String, price: int, ult: bool) -> void :
	draw_rect(r, UiFx.dark(acol, 0.12))
	var img: = Rect2(r.position, Vector2(r.size.x, r.size.y - 96.0))
	if tex != null:
		_cover(tex, img)
	draw_rect(Rect2(r.position.x, img.end.y - 40, r.size.x, 40), Color(0, 0, 0, 0.35))
	draw_rect(Rect2(r.position.x, img.end.y, r.size.x, 96), Color(0.028, 0.034, 0.053, 0.97))
	draw_line(Vector2(r.position.x + 10, img.end.y), Vector2(r.end.x - 10, img.end.y), Color(acol, 0.6), 1.0)
	var fs: = 18
	while fs > 11 and title.get_string_size(name, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > r.size.x - 14:
		fs -= 1
	_text_c(title, name, Vector2(r.get_center().x, img.end.y + 24), fs, UITheme.GOLD)
	_text_c(caps, sub, Vector2(r.get_center().x, img.end.y + 41), 10, Color(acol.lightened(0.25), 0.9))
	if ult:
		var rb: = Rect2(r.position.x + 8, r.position.y + 8, 92, 20)
		draw_rect(rb, Color(0.165, 0.216, 0.367, 0.92))
		draw_rect(rb.grow(-0.5), Color("ff9a4d"), false, 1.0)
		_text_c(caps, L.t("shop_ult"), rb.get_center() + Vector2(0, 4), 10, Color("ffd2a8"))
	_price_button(Rect2(r.position.x + 12, r.end.y - 48, r.size.x - 24, 36), id, price, name, own, caps, title)
	draw_rect(r.grow(-0.5), Color(acol, 0.4), false, 1.0)


func _price_button(b: Rect2, id: String, price: int, label: String, own: bool, caps: Font, title: Font) -> void :
	var idx: int = _hits.size()
	_hits.append({"r": b, "k": "buy", "id": id, "price": price, "label": label, "dead": own})
	if own:
		draw_rect(b, Color(0.1, 0.16, 0.08, 0.9))
		draw_rect(b.grow(-0.5), Color(UITheme.GREEN, 0.6), false, 1.0)
		_text_c(caps, L.t("shop_owned"), b.get_center() + Vector2(0, 4), 12, UITheme.GREEN.lightened(0.2))
		return
	var hov: bool = idx == _hover and not busy
	if ShopData.skin_needs_class(shop, id):

		_hits[idx] = {"r": b, "k": "tab", "id": "classes"}
		_button(b, "", Color(0.283, 0.318, 0.42), hov, caps, 12)
		var t: String = L.t("shop_cls_first")
		var fs: = 13
		while fs > 9 and caps.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > b.size.x - 12:
			fs -= 1
		_text_c(caps, t, b.get_center() + Vector2(0, fs * 0.35), fs, Color(0.9, 0.86, 0.78))
		return
	var afford: bool = int(shop["stars"]) >= price
	_button(b, "", Color(0.5, 0.42, 0.95) if afford else Color(0.35, 0.3, 0.5), hov, caps, 12)
	var txt: String = ShopView.num(price)
	var tw: float = title.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
	var x0: float = b.get_center().x - (tw + 24.0) * 0.5
	_star_at(Vector2(x0 + 9, b.get_center().y), 10.0, 1.0 if afford else 0.6)
	UITheme.draw_fit(self, title, Vector2(x0 + 24, b.get_center().y + 6), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color(0.95, 0.94, 1.0) if afford else UITheme.TEXT_DIM)


func _button(b: Rect2, text: String, col: Color, hov: bool, font: Font, fs: int) -> void :
	var top: Color = col.darkened(0.45) if not hov else col.darkened(0.25)
	var low: Color = col.darkened(0.7) if not hov else col.darkened(0.5)
	UITheme.polyc(self, PackedVector2Array([b.position, Vector2(b.end.x, b.position.y), b.end, Vector2(b.position.x, b.end.y)]), PackedColorArray([top, top, low, low]))
	draw_rect(b.grow(-0.5), Color(col.lightened(0.25), 0.85 if hov else 0.55), false, 1.0)
	draw_line(b.position + Vector2(2, 1.5), Vector2(b.end.x - 2, b.position.y + 1.5), Color(1, 1, 1, 0.12), 1.0)
	if text != "":
		_text_c(font, text, b.get_center() + Vector2(0, fs * 0.35), fs, Color(0.96, 0.95, 1.0))


func _cover(tex: Texture2D, r: Rect2) -> void :
	var ts: = Vector2(tex.get_size())
	var s: float = maxf(r.size.x / ts.x, r.size.y / ts.y)
	var src: = Rect2((ts.x * s - r.size.x) * 0.5 / s, 0.02 * ts.y, r.size.x / s, r.size.y / s)
	draw_texture_rect_region(tex, r, src)


func _text_c(f: Font, s: String, c: Vector2, fs: int, color: Color) -> void :
	var w: float = f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	UITheme.draw_fit_outline(self, f, Vector2(c.x - w * 0.5, c.y), s, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0, 0, 0, 0.85))
	UITheme.draw_fit(self, f, Vector2(c.x - w * 0.5, c.y), s, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, color)


func _corners(r: Rect2, c: Color) -> void :
	for k in 4:
		var cx: float = r.position.x + 2.0 if k % 2 == 0 else r.end.x - 2.0
		var cy: float = r.position.y + 2.0 if k < 2 else r.end.y - 2.0
		var dx: float = 1.0 if k % 2 == 0 else -1.0
		var dy: float = 1.0 if k < 2 else -1.0
		draw_line(Vector2(cx, cy), Vector2(cx + dx * 12.0, cy), c, 2.0)
		draw_line(Vector2(cx, cy), Vector2(cx, cy + dy * 12.0), c, 2.0)



static func num(n: int) -> String:
	return L.num(n)



static func money(cents: int, cur: String) -> String:
	var whole: int = cents / 100
	var frac: int = cents % 100
	match cur:
		"EUR":
			return "%d,%02d €" % [whole, frac]
		"GBP":
			return "£%d.%02d" % [whole, frac]
	return "$%d.%02d" % [whole, frac]



static func currency_for(country: String) -> String:
	var c: String = country.to_upper()
	if c in ["DE", "AT", "FR", "ES", "IT", "NL", "BE", "LU", "IE", "PT", "FI", "GR", "SK", "SI", "EE", "LV", "LT", "MT", "CY", "HR"]:
		return "EUR"
	if c == "GB":
		return "GBP"
	return "USD"
