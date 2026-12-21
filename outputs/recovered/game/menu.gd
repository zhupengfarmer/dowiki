class_name MenuPanel
extends Node





signal intent(data: Dictionary)
signal setting_changed(key: String, value: Variant)
signal quit_requested
signal menu_requested
signal dev_done
signal windows_changed
signal error(code: String)
signal market_done
signal tutorial_requested

const W: = 880.0
const H: = 440.0

const TABS: Array[String] = ["inv", "stash", "skills", "life", "world", "opt", "char", "abil", "loot", "pouch", "paragon", "smith", "potion", "minion", "npc", "gem", "corrupt", "profile", "rank", "log", "offline", "auction", "trade", "mail", "alchemist", "relic", "guide", "terms", "dev", "bestiary", "exchange", "cshop", "outfit", "shop", "fuse", "cube", "news"]

const PAGE_SIZE: = {
	"inv": Vector2(976, 374), "stash": Vector2(STASH_SIDE + 820, 374), "skills": Vector2(760, 560), "life": Vector2(856, 374), 
	"world": Vector2(900, 408 + WD_H), "opt": Vector2(760, 544), "char": Vector2(940, CHAR_H), 
	"abil": ABIL_SIZE, "loot": Vector2(400, 296), "paragon": Vector2(620, 364), 
	"smith": Vector2(CR_W, CR_H), "potion": Vector2(400, 146), "alchemist": Vector2(ALC_W, ALC_STAGE_H + 8 + 2 * (ALC_HEAD_H + ALC_CARD_H) + 6 + 8 + 76), "dev": Vector2(580, 550), "minion": Vector2(704, MIN_WIN_H), 
	"profile": ProfileView.SIZE, "rank": RankView.SIZE, "log": LogView.SIZE, "offline": OfflineView.SIZE, "auction": Vector2(AUC_W, AUC_H), "trade": TradeView.SIZE, "mail": Vector2(MAIL_W, MAIL_H), 
	"npc": Vector2(NPC_W, 24 + NPC_CARD_H), "gem": Vector2(772, 540), "corrupt": Vector2(COR_W, COR_STAGE_H + 8 + 87 + 4 * COR_PITCH - 5), 
	"relic": Vector2(COR_W, COR_STAGE_H + 8 + 87 + REL_FLT_H + 4 * COR_PITCH - 5), "guide": GuideView.SIZE, 
	"terms": Vector2(720, 430), 
	"bestiary": BestiaryView.SIZE, 
	"exchange": Vector2(EXC_W, EXC_H), 
	"cshop": Vector2(CSH_W, CSH_H), 
	"fuse": Vector2(FUSE_W, FUSE_H), 
	"cube": Vector2(CubeView.W, CubeView.H), 
	"news": PatchNotesView.SIZE, 
	"pouch": Vector2(476, 274 - 108), 
	"outfit": OutfitView.SIZE, 
	"shop": ShopView.SIZE, 
	"lfilter": LootFilterView.SIZE, 
}




class OutfitBtn:
	extends Button

	func _init() -> void :
		focus_mode = Control.FOCUS_NONE
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		flat = true
		for st: String in ["normal", "hover", "pressed", "focus", "disabled"]:
			add_theme_stylebox_override(st, StyleBoxEmpty.new())
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)
		button_down.connect(queue_redraw)
		button_up.connect(queue_redraw)

	var _icon: Texture2D = Art.tex("icons/ui/outfit")
	var _shine: = -1.0

	func _process(_d: float) -> void :
		if not is_visible_in_tree() or not UiFx.on:
			if _shine >= 0.0:
				_shine = -1.0
				queue_redraw()
			return
		var at: int = Time.get_ticks_msec() % 7000
		var now: float = float(at) / 900.0 if at < 900 else -1.0
		if now >= 0.0 or _shine >= 0.0:
			_shine = now
			queue_redraw()

	func _ready() -> void :
		set_process(true)

	func _draw() -> void :
		var hov: bool = is_hovered()
		var down: bool = is_pressed() or button_pressed
		var lift: float = 1.0 if down else (-1.0 if hov else 0.0)
		var r: = Rect2(Vector2(0, 2 + lift), Vector2(size.x, size.y - 3))

		draw_rect(Rect2(Vector2(1, 4), Vector2(size.x - 2, size.y - 4)), Color(0, 0, 0, 0.55 if not down else 0.25))

		var top: = Color("2b385e") if hov else Color("232e4e")
		var bot: = Color("0e1320") if hov else Color("0b0f19")
		if down:
			top = Color("161c30")
			bot = Color("090c15")
		UITheme.polyc(self, PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]), 
			PackedColorArray([top, top, bot, bot]))
		if hov and not down:
			UiFx.glow_at(self, r.get_center(), size.x * 0.55, Color(UITheme.GOLD, 0.16))

		draw_line(r.position + Vector2(3, 1.5), Vector2(r.end.x - 3, r.position.y + 1.5), Color(1.0, 0.85, 0.55, 0.35 if not down else 0.1), 1.0)
		draw_rect(r, Color("8a6a32") if not hov else UITheme.GOLD, false, 1.5)
		draw_rect(r.grow(-3.5), Color(UITheme.GOLD, 0.18 if not hov else 0.35), false, 1.0)

		if _shine >= 0.0 and not down:
			var bx: float = lerpf(-30.0, size.x + 30.0, _shine)
			for k in 6:
				var u: float = float(k) / 5.0
				var x0: float = bx + u * 14.0
				var a: float = 0.22 * (1.0 - absf(u - 0.5) * 2.0)
				var p0: = Vector2(clampf(x0 + 10.0, r.position.x + 2, r.end.x - 2), r.position.y + 2)
				var p1: = Vector2(clampf(x0, r.position.x + 2, r.end.x - 2), r.end.y - 2)
				if p0.x > r.position.x + 2 and p1.x < r.end.x - 2:
					draw_line(p0, p1, Color(1.0, 0.95, 0.8, a), 3.0, true)

		var mc: = Vector2(r.position.x + 24.0, r.get_center().y)
		var mr: float = minf(17.0, r.size.y * 0.5 - 3.0)
		draw_circle(mc, mr + 1.5, Color(0, 0, 0, 0.6))
		draw_circle(mc, mr, Color("141a2c"))
		draw_arc(mc, mr, 0.0, TAU, 32, UITheme.GOLD if hov else Color("c9a25a"), 1.5, true)
		if _icon != null:
			var isz: float = mr * 1.45
			draw_texture_rect(_icon, Rect2(mc - Vector2(isz, isz) * 0.5, Vector2(isz, isz)), false)

		var tx: float = mc.x + mr + 10.0
		var f: Font = UITheme.caps_font()
		var title: String = L.t("outfit_btn")
		var tcol: Color = Color(1.0, 0.93, 0.76) if hov else UITheme.GOLD
		UITheme.draw_fit_outline(self, f, Vector2(tx, r.get_center().y - 1.0), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, 3, Color(0, 0, 0, 0.7))
		UITheme.draw_fit(self, f, Vector2(tx, r.get_center().y - 1.0), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, tcol)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(tx, r.get_center().y + 13.0), L.t("outfit_btn_sub"), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(UITheme.TEXT_DIM, 0.95 if hov else 0.8))

		var ax: float = r.end.x - 16.0 + (2.0 if hov else 0.0)
		var ay: float = r.get_center().y
		var ac: Color = Color(UITheme.GOLD, 0.9 if hov else 0.55)
		draw_line(Vector2(ax - 4, ay - 5), Vector2(ax + 1, ay), ac, 2.0, true)
		draw_line(Vector2(ax + 1, ay), Vector2(ax - 4, ay + 5), ac, 2.0, true)




class MultiBtn:
	extends Button

	const BLUE: = Color("6fb7ff")

	func _init() -> void :
		toggle_mode = true
		focus_mode = Control.FOCUS_NONE
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		flat = true
		for st: String in ["normal", "hover", "pressed", "focus", "disabled", "hover_pressed"]:
			add_theme_stylebox_override(st, StyleBoxEmpty.new())
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)
		button_down.connect(queue_redraw)
		button_up.connect(queue_redraw)
		toggled.connect( func(_on: bool) -> void : queue_redraw())

	func _draw() -> void :
		var hov: bool = is_hovered()
		var on: bool = button_pressed

		var lift: float = 1.0 if on else (-1.0 if hov else 0.0)
		var r: = Rect2(Vector2(0, 2 + lift), Vector2(size.x, size.y - 3))
		draw_rect(Rect2(Vector2(1, 4), Vector2(size.x - 2, size.y - 4)), Color(0, 0, 0, 0.55 if not on else 0.25))
		var top: = Color("223a5c") if (hov or on) else Color("1b2c48")
		var bot: = Color("0b1424") if (hov or on) else Color("090f1b")
		UITheme.polyc(self, PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]), 
			PackedColorArray([top, top, bot, bot]))
		if hov or on:
			UiFx.glow_at(self, r.get_center(), size.x * 0.55, Color(BLUE, 0.22 if on else 0.14))
		draw_line(r.position + Vector2(3, 1.5), Vector2(r.end.x - 3, r.position.y + 1.5), Color(0.75, 0.88, 1.0, 0.3), 1.0)
		draw_rect(r, BLUE if (hov or on) else Color("3f6a99"), false, 1.5)
		draw_rect(r.grow(-3.5), Color(BLUE, 0.35 if on else 0.16), false, 1.0)

		var mc: = Vector2(r.position.x + 24.0, r.get_center().y)
		var mr: float = minf(17.0, r.size.y * 0.5 - 3.0)
		draw_circle(mc, mr + 1.5, Color(0, 0, 0, 0.6))
		draw_circle(mc, mr, Color("101a2b"))
		draw_arc(mc, mr, 0.0, TAU, 32, BLUE if (hov or on) else Color("5d8fc4"), 1.5, true)
		var bs: = 6.0
		for k in 3:
			var c: = Vector2(mc.x - 3.0, mc.y + (k - 1) * 8.0)
			var box: = Rect2(c - Vector2(bs, bs) * 0.5, Vector2(bs, bs))
			var ticked: bool = k < 2 or on
			draw_rect(box, Color(BLUE, 0.25) if ticked else Color(0, 0, 0, 0.0), true)
			draw_rect(box, BLUE if ticked else Color(BLUE, 0.55), false, 1.0)
			if ticked:
				draw_polyline(PackedVector2Array([c + Vector2(-2, 0), c + Vector2(-0.5, 1.8), c + Vector2(2.5, -2.2)]), Color(1, 1, 1, 0.95), 1.3, true)
			draw_line(Vector2(c.x + 5.0, c.y), Vector2(c.x + 10.0, c.y), Color(BLUE, 0.6), 1.5)

		var tx: float = mc.x + mr + 10.0
		var tw: float = r.end.x - tx - 8.0
		var f: Font = UITheme.caps_font()
		var title: String = L.t("multi_done") if on else L.t("multi_btn")
		var tcol: Color = Color(0.88, 0.95, 1.0) if (hov or on) else Color("9fd0ff")
		UITheme.draw_fit_outline(self, f, Vector2(tx, r.get_center().y - 1.0), title, HORIZONTAL_ALIGNMENT_LEFT, tw, 16, 3, Color(0, 0, 0, 0.7))
		UITheme.draw_fit(self, f, Vector2(tx, r.get_center().y - 1.0), title, HORIZONTAL_ALIGNMENT_LEFT, tw, 16, tcol)
		var sub: String = L.t("multi_none") if on else L.t("multi_btn_sub")
		UITheme.draw_fit(self, UITheme.font_body, Vector2(tx, r.get_center().y + 13.0), sub, HORIZONTAL_ALIGNMENT_LEFT, tw, 11, Color(UITheme.TEXT_DIM, 0.95 if hov else 0.8))


class ItemSlot:
	extends Control
	signal hovered(slot: ItemSlot)
	signal unhovered(slot: ItemSlot)
	signal clicked(slot: ItemSlot, button: int, double: bool)
	var item: Variant = null
	var placeholder: = ""
	var selected: = false

	var picked: = 0
	var equip_slot: = ""
	var blocked: = false
	var closed: = false
	var tip: = false
	var ctx: = "inv"
	var tip_builder: Callable
	var ghost: Texture2D
	var dim: = false
	var drag_ok: Callable
	var drop_fn: Callable
	var _sig: = ""
	var _extra: = ""
	var _shine: = -1.0
	var hot: = false
	var gem_ok: = false
	var target: = false
	var gem_drop_fn: Callable
	var pocket: = Color(0, 0, 0, 0)

	static var sup_owned_fn: Callable

	static var tips_off: = false
	static var focus_id: = -1

	func _get_tooltip(_at: Vector2) -> String:
		return "" if tips_off and ctx in ["inv", "equip"] else tooltip_text


	const PICK_COL: = Color("4fe07a")

	func _draw_picked(o: CanvasItem) -> void :
		o.draw_rect(Rect2(Vector2.ZERO, size), Color(PICK_COL, 0.2))
		o.draw_rect(Rect2(1.5, 1.5, size.x - 3, size.y - 3), Color(0, 0, 0, 0.9), false, 4.0)
		o.draw_rect(Rect2(1.5, 1.5, size.x - 3, size.y - 3), PICK_COL, false, 3.0)
		var c: = Vector2(size.x - 9.5, 9.5)
		o.draw_circle(c, 8.0, Color(0, 0, 0, 0.9))
		o.draw_circle(c, 6.8, PICK_COL)
		o.draw_polyline(PackedVector2Array([c + Vector2(-3.6, 0.2), c + Vector2(-1.0, 2.8), c + Vector2(3.6, -2.6)]), Color.WHITE, 2.2, true)

	func _draw_focus(o: CanvasItem) -> void :
		if focus_id < 0 or not (ctx in ["inv", "equip"]):
			return
		if item != null and int(item.get("id", -1)) == focus_id:
			return
		o.draw_rect(Rect2(Vector2.ZERO, size), Color(0.025, 0.025, 0.035, 0.68))



	var _ico: = SlotLayer.new()
	var _ov: = SlotLayer.new()

	class SlotLayer:
		extends Control
		var fn: Callable
		func _draw() -> void :
			if fn.is_valid():
				fn.call(self)

	func _init(px: float) -> void :
		custom_minimum_size = Vector2(px, px)
		size = Vector2(px, px)
		set_process(false)
		for layer: SlotLayer in [_ico, _ov]:
			layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
			layer.set_anchors_preset(Control.PRESET_FULL_RECT)
			add_child(layer)
		_ico.material = Art.pixel()
		_ico.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		_ico.fn = _draw_icon
		_ov.fn = _draw_over
		draw.connect( func() -> void :
			_ico.queue_redraw()
			_ov.queue_redraw())
		mouse_entered.connect( func() -> void :
			hot = true
			queue_redraw()
			hovered.emit(self))
		mouse_exited.connect( func() -> void :
			hot = false
			queue_redraw()
			unhovered.emit(self))


	const SHINE_MS: Array[int] = [0, 0, 0, 5600, 4200, 3000]
	const SHINE_LEN_MS: = 620

	var _pend: = false



	func _notification(what: int) -> void :
		if what == NOTIFICATION_ENTER_TREE:
			var w: Window = get_window()
			if w != null and not w.visibility_changed.is_connected(_wake):
				w.visibility_changed.connect(_wake)
			_wake()
		elif what == NOTIFICATION_VISIBILITY_CHANGED or what == NOTIFICATION_READY:
			_wake.call_deferred()


	func _wake() -> void :
		var w: Window = get_window() if is_inside_tree() else null
		set_process(w != null and w.visible and is_visible_in_tree())

	func _process(_delta: float) -> void :
		var pend: bool = NetClient.is_pending(item)
		if (target or pend or pend != _pend) and is_visible_in_tree():
			_pend = pend
			queue_redraw()
		if item == null or not is_visible_in_tree():
			return
		var tier: int = clampi(UITheme.item_tier(item), 0, SHINE_MS.size() - 1)
		var period: int = SHINE_MS[tier]
		if ForgeData.is_shiny(item):
			queue_redraw()
			return
		if period <= 0:
			return
		var at: int = (Time.get_ticks_msec() + int(item.get("id", 0)) * 977) % period
		var now: float = float(at) / float(SHINE_LEN_MS) if at < SHINE_LEN_MS else -1.0
		if now >= 0.0 or _shine >= 0.0:
			_shine = now
			queue_redraw()


	func set_target(on: bool) -> void :
		if on != target:
			target = on
			set_process(on or (item != null and UITheme.item_tier(item) >= Defs.Rarity.LEGENDARY))
			queue_redraw()



	var target_n: = ""
	func _draw_target(ci: CanvasItem = null) -> void :
		if ci == null:
			ci = self
		if not target:
			return
		var pulse: float = 0.5 + 0.5 * sin(Time.get_ticks_msec() * 0.007)
		var hi: = Color("fff1c4")
		ci.draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(hi, 0.06 + 0.1 * pulse))
		var o: float = 3.0 + 1.5 * pulse
		var arm: float = size.x * 0.3
		var w: = 2.0
		var c: = Color(hi, 0.7 + 0.3 * pulse)
		for corner: Vector2 in [Vector2( - o, - o), Vector2(size.x + o, - o), Vector2( - o, size.y + o), Vector2(size.x + o, size.y + o)]:
			var sx: float = 1.0 if corner.x < size.x * 0.5 else -1.0
			var sy: float = 1.0 if corner.y < size.y * 0.5 else -1.0
			ci.draw_line(corner, corner + Vector2(arm * sx, 0), Color.BLACK, w + 2.0)
			ci.draw_line(corner, corner + Vector2(0, arm * sy), Color.BLACK, w + 2.0)
			ci.draw_line(corner, corner + Vector2(arm * sx, 0), c, w)
			ci.draw_line(corner, corner + Vector2(0, arm * sy), c, w)
		if target_n != "":
			var f: = UITheme.font_bold
			var p: = Vector2(size.x - 13, 15)
			ci.draw_circle(p + Vector2(4, -4.5), 8.0, Color(0, 0, 0, 0.85))
			ci.draw_arc(p + Vector2(4, -4.5), 8.0, 0.0, TAU, 20, c, 1.5, true)
			UITheme.draw_fit(ci, f, p + Vector2(0, 0), target_n, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, hi)

	func set_dim(on: bool) -> void :
		if on != dim:
			dim = on
			queue_redraw()

	func set_picked(v: int) -> void :
		if v != picked:
			picked = v
			queue_redraw()

	func set_item(it: Variant, sel: bool, is_blocked: bool = false, is_closed: bool = false, extra: String = "") -> void :
		var sig: = ("-" + str(is_closed)) if it == null else "%d/%d/%s/%s/%s/%s" % [int(it["id"]), int(it.get("up", 0)), str(it.get("lock", false)), str(sel), str(is_blocked), str(it.get("soc", "")) + str(it.get("cor", "")) + str(it.get("bound", "")) + str(it.get("dv", "")) + str(it.get("fn", "")) + str(it.get("ht", "")) + str(it.get("qn", "")) + str(it.get("n", "")) + str(it.get("nw", ""))]
		if sig == _sig and extra == _extra:
			return
		_sig = sig
		_extra = extra
		item = it
		closed = is_closed
		if true:
			tooltip_text = ""
			if it != null:
				var txt: String = "%s\n%s  ·  %s" % [L.item_name(it), L.rar_name(it), L.t("req_level", [int(it["ilvl"])])]
				if Items.is_stone(it):
					txt = L.stone_tip(null, it)
				elif Items.is_res(it):
					txt = "%s\n%s\n\n%s" % [L.item_name(it), L.t("mat_" + str(it.get("rid", "")) + "_tip").get_slice("\n", 1) if L.has("mat_" + str(it.get("rid", "")) + "_tip") else "", L.t("res_stack_hint")]
				elif Items.is_bless(it):
					txt = "%s\n%s\n%s" % [L.item_name(it), L.t("bless_type", [L.rar_name(it)]), L.uq_desc(BlessData.BLESSINGS[str(it["bl"])])]
				elif Items.is_pouch(it):
					txt = "%s\n%s" % [L.item_name(it), L.t("pouch_type", [L.rar_name(it)])]
				elif Items.is_minion(it):
					txt = "%s\n%s\n%s" % [L.item_name(it), L.t("minion_type", [MenuPanel.pet_rar_name(str(it["mn"]))]), L.x(str(MinionData.MINIONS[str(it["mn"])]["desc"]))]
				if int(it.get("dq", it.get("q", 0))) > 0 and not Items.is_kon(it):
					txt += "\n%s  ·  %s" % [L.t("item_level", [Items.item_level(it)]), L.t("diff_" + str(Defs.DIFFICULTIES[int(it.get("dq", it.get("q", 0)))]["id"]))]
				var bonus: = false
				for line: Array in L.item_lines(it):
					if str(line[2]) == "secondary" and not bonus:
						bonus = true
						txt += "\n– %s –" % L.t("item_bonus")
					txt += "\n" + str(line[0])
				for gem: Variant in Items.sockets(it):
					txt += "\n◇ " + (L.t("gem_empty") if str(gem) == "" else "%s: %s" % [L.gem(str(gem)), L.gem_line(str(gem), str(it["slot"]))])
				if Items.greater_count(it) > 0:
					txt += "\n" + L.greater_text(Items.greater_count(it))
				if Items.corrupted(it):
					txt += "\n" + L.t("tip_corrupted")
					for m: Array in Items.corrupt_mods(it):
						txt += "\n" + L.stat_line(str(m[0]), int(m[1]))
				tooltip_text = txt + extra
		selected = sel
		blocked = is_blocked
		if it != null:
			texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS if str(it["base"]).begins_with("w/") else CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		_shine = -1.0
		_ico.material = Art.shiny() if it != null and ForgeData.is_shiny(it) else Art.pixel()
		set_process(it != null and (UITheme.item_tier(it) >= Defs.Rarity.LEGENDARY or ForgeData.is_shiny(it)))
		queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			clicked.emit(self, ev.button_index, ev.double_click)
			accept_event()


	func _get_drag_data(_at: Vector2) -> Variant:
		if item == null or not drag_ok.is_valid() or not drag_ok.call(item):
			return null
		var pic: = TextureRect.new()
		pic.texture = Art.icon(item)
		pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		pic.size = Vector2(36, 36)
		pic.position = Vector2(-18, -18)
		var holder: = Control.new()
		holder.add_child(pic)
		if is_inside_tree() and get_viewport().gui_is_dragging():
			set_drag_preview(holder)
		else:
			holder.free()
		return {"item_id": int(item["id"])}

	func _can_drop_data(_at: Vector2, data: Variant) -> bool:
		if typeof(data) == TYPE_DICTIONARY and data.has("gem"):
			return gem_drop_fn.is_valid() and item != null and Items.free_socket(item) >= 0
		return drop_fn.is_valid() and typeof(data) == TYPE_DICTIONARY and data.has("item_id")

	func _drop_data(_at: Vector2, data: Variant) -> void :
		if data.has("gem"):
			gem_drop_fn.call(int(item["id"]), str(data["gem"]))
			return
		drop_fn.call(int(data["item_id"]))


	func _make_custom_tooltip(_for_text: String) -> Object:
		if item == null or not tip_builder.is_valid():
			return null
		Trail.note("tooltip " + str(item.get("base", "")))
		return tip_builder.call(item, ctx)

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r, UITheme.BG_SLOT)
		if item == null:
			if closed:
				draw_rect(r, UITheme.BG)
				draw_rect(r, Color(UITheme.BORDER, 0.25), false, 1.0)
				var c: = size * 0.5
				draw_rect(Rect2(c.x - 5, c.y - 1, 10, 8), Color(UITheme.BORDER, 0.55))
				draw_arc(Vector2(c.x, c.y - 1), 3.5, PI, TAU, 10, Color(UITheme.BORDER, 0.55), 1.5)
				return

			var e_top: = Color("070a14")
			var e_low: = Color("0d1324")
			if pocket.a > 0.0:
				e_top = e_top.lerp(pocket, 0.1)
				e_low = e_low.lerp(pocket, 0.22)
			UITheme.polyc(self, PackedVector2Array([Vector2(1, 1), Vector2(size.x - 1, 1), Vector2(size.x - 1, size.y - 1), Vector2(1, size.y - 1)]), PackedColorArray([e_top, e_top, e_low, e_low]))
			draw_rect(Rect2(0.5, 0.5, size.x - 1, size.y - 1), Color(0, 0, 0, 0.8), false, 1.0)
			var ef: = Color("5e4a2c") if not hot else Color("c9a052")
			if pocket.a > 0.0:
				ef = pocket.darkened(0.45) if not hot else pocket
			draw_rect(Rect2(1.5, 1.5, size.x - 3, size.y - 3), ef, false, 1.0)
			for ec: Vector2 in [Vector2(2, 2), Vector2(size.x - 2, 2), Vector2(2, size.y - 2), Vector2(size.x - 2, size.y - 2)]:
				UITheme.poly(self, PackedVector2Array([ec + Vector2(0, -2.5), ec + Vector2(2.5, 0), ec + Vector2(0, 2.5), ec + Vector2(-2.5, 0)]), ef)
			if hot:
				draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(1.0, 0.9, 0.7, 0.045))
			if selected:
				draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), UITheme.GOLD, false, 2.0)
			if ghost != null:
				pass
			elif placeholder != "":
				var f: = UITheme.font_body
				var ts: = f.get_string_size(placeholder, HORIZONTAL_ALIGNMENT_LEFT, -1, 11)
				UITheme.draw_fit(self, f, Vector2((size.x - ts.x) * 0.5, size.y * 0.5 + 4), placeholder, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(UITheme.TEXT_DIM, 0.6))
			_draw_target()
			return
		if pocket.a > 0.0:
			draw_rect(r, UITheme.BG_SLOT.lerp(pocket, 0.12))
		if Items.is_support(item):
			UITheme.draw_stone_socket(self, size, UITheme.ULT if Items.is_ultimate(item) else UITheme.SUP_TEAL)
			return
		var col: Color = UITheme.item_color(item)
		var rar: int = UITheme.item_tier(item)



		var glow: float = UITheme.SLOT_GLOW[rar]
		var n_top: = Color("0b1020")
		var n_bot: = Color("05070f")
		UITheme.polyc(self, PackedVector2Array([Vector2(1, 1), Vector2(size.x - 1, 1), Vector2(size.x - 1, size.y - 1), Vector2(1, size.y - 1)]), 
			PackedColorArray([n_top, n_top, n_bot, n_bot]))
		UiFx.glow_at(self, size * 0.5, size.x * 0.62, Color(col, glow * 1.1))
		var b_top: = Color(col, 0.0)
		var b_bot: = Color(col, glow * 0.55)
		UITheme.polyc(self, PackedVector2Array([Vector2(1, size.y * 0.55), Vector2(size.x - 1, size.y * 0.55), Vector2(size.x - 1, size.y - 1), Vector2(1, size.y - 1)]), 
			PackedColorArray([b_top, b_top, b_bot, b_bot]))


	func _draw_icon(o: CanvasItem) -> void :
		if item == null:
			if not closed and ghost != null:
				var gp: = size.x * 0.16
				o.draw_texture_rect(ghost, Rect2(gp, gp, size.x - gp * 2, size.y - gp * 2), false, Color(0.55, 0.5, 0.46, 0.4))
			return
		var pad: = 5.0
		if Items.is_support(item):
			pad = size.x * 0.27

		var pm: String = str(item.get("mn", "")) if str(item.get("slot", "")) == "minion" else ""
		if pm != "" and MinionData.MINIONS.has(pm):
			MenuPanel.draw_mob(o, pm, Rect2(3, 3, size.x - 6, size.y - 5), Art.mob_tint(pm), 0, 1.1)
			return
		if Items.is_sigil(item):

			MenuPanel.draw_sigil(o, item, Rect2(Vector2.ZERO, size), dim)
			return
		o.draw_texture_rect(Art.icon(item), Rect2(pad, pad, size.x - pad * 2, size.y - pad * 2), false)


	func _draw_over(o: CanvasItem) -> void :
		if item == null:
			_draw_focus(o)
			return
		var col: Color = UITheme.item_color(item)
		var rar: int = UITheme.item_tier(item)
		if _shine >= 0.0 and not dim:

			var bx: float = lerpf( - size.x * 0.5, size.x * 1.2, _shine)
			var bw: float = size.x * 0.2
			var lean: float = size.x * 0.35
			var c0: = Color(1, 1, 1, 0.0)
			var c1: = Color(col.lightened(0.7), 0.3)

			var steps: = 7
			for k in steps:
				var u: float = float(k) / float(steps - 1)
				var xt: float = bx + lean + bw * u
				var xb: float = bx + bw * u
				var s0: = 0.0
				var s1: = 1.0
				if absf(xb - xt) > 0.001:
					var sa: float = (1.0 - xt) / (xb - xt)
					var sb: float = (size.x - 1.0 - xt) / (xb - xt)
					s0 = clampf(minf(sa, sb), 0.0, 1.0)
					s1 = clampf(maxf(sa, sb), 0.0, 1.0)
				elif xt < 1.0 or xt > size.x - 1.0:
					continue
				if s1 - s0 < 0.02:
					continue
				var pa: = Vector2(lerpf(xt, xb, s0), lerpf(1.0, size.y - 1.0, s0))
				var pb: = Vector2(lerpf(xt, xb, s1), lerpf(1.0, size.y - 1.0, s1))
				o.draw_line(pa, pb, c0.lerp(c1, 1.0 - absf(u - 0.5) * 2.0), bw / float(steps - 1) + 0.6, true)
		var sup: bool = Items.is_support(item)
		if blocked and not sup:
			o.draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(0.55, 0.05, 0.05, 0.42))
		if Items.corrupted(item):

			var c1: = Color(UITheme.CORRUPT, 0.34)
			var c0: = Color(UITheme.CORRUPT, 0.0)
			UITheme.polyc(o, PackedVector2Array([Vector2(1, size.y * 0.45), Vector2(size.x - 1, size.y * 0.45), Vector2(size.x - 1, size.y - 1), Vector2(1, size.y - 1)]), PackedColorArray([c0, c0, c1, c1]))
			o.draw_rect(Rect2(2, 2, size.x - 4, size.y - 4), Color(UITheme.CORRUPT, 0.55), false, 1.0)
			var cc: = Vector2(size.x - 8.0, 8.0)
			UITheme.poly(o, PackedVector2Array([cc + Vector2(0, -5.5), cc + Vector2(5.5, 0), cc + Vector2(0, 5.5), cc + Vector2(-5.5, 0)]), Color.BLACK)
			UITheme.poly(o, PackedVector2Array([cc + Vector2(0, -4), cc + Vector2(4, 0), cc + Vector2(0, 4), cc + Vector2(-4, 0)]), UITheme.CORRUPT)
			UITheme.poly(o, PackedVector2Array([cc + Vector2(0, -2), cc + Vector2(2, 0), cc + Vector2(0, 2), cc + Vector2(-2, 0)]), Color("3a0612"))

		if sup:

			o.draw_rect(Rect2(0.5, 0.5, size.x - 1, size.y - 1), Color(0, 0, 0, 0.85), false, 1.0)
			o.draw_rect(Rect2(1.5, 1.5, size.x - 3, size.y - 3), UITheme.ULT if Items.is_ultimate(item) else UITheme.SUP_TEAL, false, 1.5)
			if selected:
				o.draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), UITheme.GOLD, false, 2.0)
			if ctx in ["inv", "loot", "stash", "chest", "mail"] and sup_owned_fn.is_valid():
				UITheme.draw_sup_badge(o, size, bool(sup_owned_fn.call(str(item.get("sg", "")))))
		else:
			UITheme.draw_slot_frame(o, size, col, rar, selected)

		var ga: int = Items.greater_count(item)
		if ga > 0:
			UITheme.draw_sparkles(o, Vector2(size.x * 0.5 - (ga - 1) * 3.75, 7.0), ga, 3.4, 7.5)
		var up: int = int(item.get("up", 0))
		if Items.is_res(item):
			var nt: String = L.short(int(item.get("n", 1)))
			var f3: = UITheme.font_bold
			var ts3: = f3.get_string_size(nt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12)
			var p3: = Vector2(size.x - ts3.x - 3, size.y - 4)
			UITheme.draw_fit_outline(o, f3, p3, nt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, 4, Color.BLACK)
			UITheme.draw_fit(o, f3, p3, nt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.TEXT)
		if up > 0:
			var txt: = "+%d" % up
			var f2: = UITheme.font_bold
			var ts2: = f2.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12)
			var p: = Vector2(size.x - ts2.x - 3, size.y - 4)
			UITheme.draw_fit_outline(o, f2, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, 4, Color.BLACK)
			UITheme.draw_fit(o, f2, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.GOLD)

		var soc: Array = Items.sockets(item)
		for i in soc.size():
			var c0: = Vector2(6.0 + i * 8.0, size.y - 6.0)
			var pts: = PackedVector2Array([c0 + Vector2(0, -3.5), c0 + Vector2(3.5, 0), c0 + Vector2(0, 3.5), c0 + Vector2(-3.5, 0)])
			UITheme.poly(o, pts, Color.BLACK)
			var inner: = PackedVector2Array([c0 + Vector2(0, -2.5), c0 + Vector2(2.5, 0), c0 + Vector2(0, 2.5), c0 + Vector2(-2.5, 0)])
			UITheme.poly(o, inner, UITheme.gem_color(str(soc[i])) if str(soc[i]) != "" else Color(0.246, 0.268, 0.336))
		if Items.steam_tradable(item) and soc.is_empty():
			UITheme.draw_market_tag(o, Vector2(2.0, size.y - 13.0), dim)
		if item.get("lock", false):

			o.draw_arc(Vector2(8.5, 8), 3.0, PI, TAU, 10, Color.BLACK, 4.0)
			o.draw_arc(Vector2(8.5, 8), 3.0, PI, TAU, 10, UITheme.GOLD, 2.0)
			o.draw_rect(Rect2(3, 7, 11, 8), Color.BLACK)
			o.draw_rect(Rect2(4, 8, 9, 6), UITheme.GOLD)
			o.draw_rect(Rect2(8, 10, 1, 2), Color.BLACK)
		if hot and not dim:

			o.draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(1.0, 0.95, 0.85, 0.1))
			o.draw_rect(Rect2(0.5, 0.5, size.x - 1, size.y - 1), Color(col.lightened(0.55), 0.9), false, 1.0)
		if ForgeData.is_shiny(item) and not dim:
			UITheme.draw_shiny_frame(o, size, Time.get_ticks_msec() * 0.001 + float(int(item.get("id", 0)) % 7) * 0.37)
		if dim:
			o.draw_rect(Rect2(Vector2.ZERO, size), Color(UITheme.BG, 0.74))
		if picked == 1:

			o.draw_rect(Rect2(Vector2.ZERO, size), Color(UITheme.BG, 0.42))
		elif picked == 2:
			_draw_picked(o)
		if NetClient.is_pending(item):

			o.draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.04, 0.08, 0.45))
			var ms: float = Time.get_ticks_msec() * 0.004
			var cc: Vector2 = size * 0.5
			var rr: float = size.x * 0.36
			o.draw_arc(cc, rr, ms, ms + PI * 1.3, 24, Color("8fd0ff", 0.85), 2.0, true)
			o.draw_arc(cc, rr, ms + PI * 1.3, ms + TAU, 12, Color("8fd0ff", 0.18), 2.0, true)
			var hp: = Vector2(size.x - 9.0, size.y - 10.0)
			UITheme.poly(o, PackedVector2Array([hp + Vector2(-4, -6), hp + Vector2(4, -6), hp, ]), Color("cfe9ff"))
			UITheme.poly(o, PackedVector2Array([hp + Vector2(-4, 6), hp + Vector2(4, 6), hp]), Color("cfe9ff", 0.7))
		_draw_target(o)
		if ctx == "chest" and item.has("nw") and not dim:

			o.draw_circle(Vector2(size.x - 5.0, 5.0), 4.0, Color.BLACK)
			o.draw_circle(Vector2(size.x - 5.0, 5.0), 3.0, UITheme.BAD)
		if gem_ok:

			var pulse: float = 0.55 + 0.45 * sin(Time.get_ticks_msec() * 0.008)
			o.draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(0.66, 0.47, 0.91, 0.1 * pulse))
			o.draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(0.78, 0.6, 1.0, 0.55 + 0.4 * pulse), false, 2.0)
		_draw_focus(o)









static func slot_icon(key: String) -> Texture2D:
	if key == "weapon":
		return Art.tex("icons/w/sword_1")
	if key in Defs.WEAPON_TYPES:
		return Art.tex("icons/w/%s_1" % key)
	var k: String = key.trim_suffix("2")
	if not Defs.GEAR_ICONS.has(k):
		return Art.tex("icons/ui/loot_chest")
	var pc: Dictionary = Defs.GEAR_ICONS[k]
	var arr: Array = pc["any"] if pc.has("any") else pc["knight"]
	return Art.tex("icons/g/" + str(arr[0]))


static func slot_name(key: String) -> String:
	if key == "all":
		return L.t("filter_all")
	if key in Defs.WEAPON_TYPES:
		return L.t("w_" + key)
	return L.t("slot_" + key.trim_suffix("2"))



static func slot_match(item: Dictionary, key: String) -> bool:
	if key == "all" or key == "":
		return true
	var sl: String = str(item.get("slot", "")).trim_suffix("2")
	if sl == "sigil":
		sl = str(Items.sigil_def(str(item.get("sig", ""))).get("slot", ""))
		return sl == key or (sl == "weapon" and key in Defs.WEAPON_TYPES)
	if key in Defs.WEAPON_TYPES:
		return sl == "weapon" and str(item.get("wtype", "")) == key
	return sl == key



static func draw_sigil(o: CanvasItem, item: Dictionary, r: Rect2, dim: = false) -> void :
	var d: Dictionary = Items.sigil_def(str(item.get("sig", "")))
	var col: Color = UITheme.RARITY[clampi(int(d.get("t", 3)), 0, UITheme.RARITY.size() - 1)]
	var w: float = r.size.x
	var sp: float = w * 0.06
	var ss: float = w * 0.72
	o.draw_texture_rect(Art.icon(item), Rect2(r.position + Vector2(sp, sp), Vector2(ss, ss)), false)
	var sl: String = str(d.get("slot", ""))
	if sl == "":
		return
	var rad: float = w * 0.25
	var c: Vector2 = r.position + Vector2(w - rad - w * 0.04, r.size.y - rad - w * 0.04)
	o.draw_circle(c, rad + 1.5, Color(0, 0, 0, 0.9), true, -1.0, true)
	o.draw_circle(c, rad, Color("17120e"), true, -1.0, true)
	o.draw_circle(c, rad * 0.86, Color(col, 0.22), true, -1.0, true)
	var ir: float = rad * 1.5
	o.draw_texture_rect(MenuPanel.slot_icon(sl), Rect2(c - Vector2(ir, ir) * 0.5, Vector2(ir, ir)), false, Color(1, 1, 1, 0.55 if dim else 1.0))
	o.draw_arc(c, rad, 0.0, TAU, 28, col.lightened(0.15), maxf(1.2, w * 0.03), true)



class SlotFilter:
	extends Control
	signal changed(key: String)
	var keys: Array = []
	var counts: Dictionary = {}
	var cur: = "all"
	var cols: = 10
	var cell: = Vector2(26, 26)
	var gap: = 3.0
	var tint: = UITheme.GOLD
	var _hot: = -1

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_exited.connect( func() -> void :
			_hot = -1
			queue_redraw())

	func setup(k: Array, c: int, px: Vector2) -> void :
		keys = k
		cols = c
		cell = px
		var rows: int = (keys.size() + cols - 1) / cols
		custom_minimum_size = Vector2(cols * (cell.x + gap) - gap, rows * (cell.y + gap) - gap)
		size = custom_minimum_size

	func set_counts(c: Dictionary) -> void :
		if c != counts:
			counts = c
			queue_redraw()

	func _rect(i: int) -> Rect2:
		return Rect2(Vector2((i % cols) * (cell.x + gap), (i / cols) * (cell.y + gap)), cell)

	func _at(p: Vector2) -> int:
		for i in keys.size():
			if _rect(i).has_point(p):
				return i
		return -1

	func _tip(i: int) -> String:
		if i < 0:
			return ""
		return MenuPanel.slot_name(keys[i])

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseMotion:
			var h: int = _at(ev.position)
			if h != _hot:
				_hot = h
				tooltip_text = _tip(h)
				queue_redraw()
		elif ev is InputEventMouseButton and ev.pressed:
			var i: int = _at(ev.position)
			if ev.button_index == MOUSE_BUTTON_RIGHT:
				cur = "all"
			elif ev.button_index == MOUSE_BUTTON_LEFT and i >= 0:
				var k: String = keys[i]
				cur = "all" if k == cur else k
			else:
				return
			Sfx.play("click")
			queue_redraw()
			changed.emit(cur)
			accept_event()

	func _draw() -> void :
		for i in keys.size():
			var r: Rect2 = _rect(i)
			var k: String = keys[i]
			var on: bool = k == cur
			var hot: bool = i == _hot
			var n: int = int(counts.get(k, 0))
			var bg: Color = Color(tint, 0.26) if on else (UITheme.BG_SLOT.lightened(0.06) if hot else UITheme.BG_SLOT)
			var bd: Color = tint if on else (UITheme.BORDER_HI if hot else UITheme.BORDER)
			draw_style_box(UITheme.box(bg, bd, 1, 4), r)
			if on:
				UiFx.glow_at(self, r.get_center(), r.size.x * 0.7, Color(tint, 0.18))
			if k == "all":

				var q: float = minf(r.size.x, r.size.y) * 0.2
				var cc: Vector2 = r.get_center()
				var qc: Color = tint.lightened(0.3) if on else (UITheme.TEXT if hot else UITheme.TEXT_DIM)
				for dx in [-1, 1]:
					for dy in [-1, 1]:
						draw_rect(Rect2(cc + Vector2(dx * (q * 0.6 + 1), dy * (q * 0.6 + 1)) - Vector2(q, q) * 0.5, Vector2(q, q)), qc)
				continue
			var a: float = 1.0 if (n > 0 or on) else 0.32
			draw_texture_rect(MenuPanel.slot_icon(k), r.grow(-3.0), false, Color(1, 1, 1, a))
			if n > 0:
				var t: String = str(mini(n, 99))
				var f: = UITheme.font_bold
				var ts: Vector2 = f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 10)
				var pp: = Vector2(r.end.x - ts.x - 2, r.end.y - 2)
				UITheme.draw_fit_outline(self, f, pp, t, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, 3, Color.BLACK)
				UITheme.draw_fit(self, f, pp, t, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, tint.lightened(0.4) if on else UITheme.TEXT)



class CurTile:
	extends Control
	signal picked(rid: String)
	var rid: = ""
	var count: = 0
	var hot: = false
	var col: = Color.WHITE
	var tip_builder: Callable

	func _init(px: float = 34.0) -> void :
		custom_minimum_size = Vector2(px, px)
		size = Vector2(px, px)
		mouse_filter = Control.MOUSE_FILTER_STOP
		mouse_entered.connect( func() -> void :
			hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			hot = false
			queue_redraw())

	func set_count(n: int) -> void :
		if n != count:
			count = n
			queue_redraw()
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if count > 0 and rid != "keys" else Control.CURSOR_ARROW

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT and count > 0 and rid != "keys":
			picked.emit(rid)
			accept_event()

	func _make_custom_tooltip(_for_text: String) -> Object:
		if rid == "keys" or not tip_builder.is_valid():
			return null
		return tip_builder.call(rid)

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		var tex: Texture2D = Art.tex("icons/ui/key" if rid == "keys" else "icons/ui/mat_" + rid)
		if count <= 0:
			draw_rect(r, UITheme.BG_SLOT)
			draw_rect(r.grow(-0.5), Color(col, 0.14), false, 1.0)
			draw_texture_rect(tex, Rect2(3, 3, size.x - 6, size.y - 6), false, Color(1, 1, 1, 0.16))
			return
		draw_rect(r, UITheme.BG_SLOT.lerp(col, 0.09))

		var c0: = Color(col, 0.0)
		var c1: = Color(col, 0.16 if hot else 0.1)
		UITheme.polyc(self, PackedVector2Array([Vector2(1, size.y * 0.5), Vector2(size.x - 1, size.y * 0.5), Vector2(size.x - 1, size.y - 1), Vector2(1, size.y - 1)]), PackedColorArray([c0, c0, c1, c1]))
		draw_rect(r.grow(-0.5), Color(col, 0.75 if hot else 0.38), false, 1.0)
		draw_texture_rect(tex, Rect2(3, 2, size.x - 6, size.y - 6), false)
		var f: = UITheme.font_bold
		var txt: String = str(count) if count < 1000 else (L.dec(count / 100, 1) + "k" if count < 1000000 else L.dec(count / 100000, 1) + "M")
		var ts: = f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12)
		var p: = Vector2(size.x - ts.x - 2, size.y - 3)
		UITheme.draw_fit_outline(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, 4, Color.BLACK)
		UITheme.draw_fit(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.TEXT)


class PouchGem:
	extends Control
	signal picked(id: String)
	var gem: = ""
	var count: = 0
	var armed: = false
	var hot: = false

	func _init(px: float = 34.0) -> void :
		custom_minimum_size = Vector2(px, px)
		size = Vector2(px, px)
		mouse_filter = Control.MOUSE_FILTER_STOP
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			hot = false
			queue_redraw())

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT and count > 0:
			picked.emit(gem)
			accept_event()

	func _get_drag_data(_at: Vector2) -> Variant:
		if gem == "" or count <= 0:
			return null
		var pic: = TextureRect.new()
		pic.texture = Art.tex("icons/gems/" + gem)
		pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		pic.size = Vector2(30, 30)
		pic.position = Vector2(-15, -15)
		var holder: = Control.new()
		holder.add_child(pic)
		set_drag_preview(holder)
		return {"gem": gem}

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		var gc: Color = UITheme.gem_color(gem)
		if count <= 0:

			draw_rect(r, UITheme.BG_SLOT)
			draw_rect(r.grow(-0.5), Color(gc, 0.16), false, 1.0)
			draw_texture_rect(Art.tex("icons/gems/" + gem), Rect2(3, 3, size.x - 6, size.y - 6), false, Color(1, 1, 1, 0.13))
			return
		draw_rect(r, UITheme.BG_SLOT.lerp(gc, 0.1))
		draw_rect(r.grow(-0.5), Color(gc, 0.95 if armed else (0.7 if hot else 0.4)), false, 2.0 if armed else 1.0)
		if armed:
			draw_rect(r.grow(-2), Color(gc, 0.18))
		draw_texture_rect(Art.tex("icons/gems/" + gem), Rect2(3, 2, size.x - 6, size.y - 6), false)
		var f: = UITheme.font_bold
		var txt: = str(count) if count < 1000 else "%dk" % (count / 1000)
		var fs: int = 11 if size.x < 30 else 12
		var ts: = f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs)
		var p: = Vector2(size.x - ts.x - 1, size.y - 2)
		UITheme.draw_fit_outline(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color.BLACK)
		UITheme.draw_fit(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, UITheme.TEXT)


var sim: Sim
var settings: Dictionary = {}
var wins: = {}
var tab: = ""
var scale: = 1.0
var area: = Rect2i()
var home: = Vector2i.ZERO
var strip_w: = 0
var strip_h: = 0


var positions: = {}
var _opt_quiet: = false
var _tab_btns: = {}
var _pages: = {}


var _eq_slots: = {}
var _inv_slots: Array = []
var _sel_id: = -1
var _sel_equip: = ""
var _hover: ItemSlot
var _mat_bar: Control
var _guide: GuideView
var _gem_bar: Control
var _pouch_cells: Array = []
var _gem_hint: Label
var _gem_more: Label
var _gem_arm: = ""
var _gem_sig: = ""
var _mat_cells: = {}
var _cur_groups: = {}
var _cur_hint: Label
const CUR_TILE: = 36.0
const CUR_ROW: = 56.0
const CUR_H: = 18.0 + 56.0 + 4.0
var _loot_salv: Button
var _detail: HBoxContainer
var _inv_panel: Panel
var _inv_banner: Control
var _inv_banner_text: = ""
var _inv_name: Label
var _inv_stat_k: Array[Label] = []
var _inv_stat_v: Array[Label] = []
var _inv_stage: InvStage
var _inv_char: Node2D
var _char_scene: UiFx.HeroScene
var _inv_char_cls: = ""
var _inv_char_key: = ""
var _inv_bar: Control
var _inv_gold: Label
var _inv_flame: Label
var _inv_rows: = 0
var _inv_count: Label
var _bag_title: Label
var _sort_btn: Button
var _sell_lbl: Label

var _loot_slots: Array = []
var _loot_rest: Control
var _loot_back: UiFx.Backdrop
var _loot_rows: = 0
var _loot_count: Label
var _loot_take: Button
var _loot_sell: Button
var _loot_salv_all: Button
var _loot_filter_lbl: Label
var _loot_filters: Array = []
var _loot_other: Button
var _loot_hint: Label
var _loot_keep_il: Label
var _loot_keep_minus: Button
var _loot_keep_plus: Button
var _loot_keep_stats: Button
var _loot_keep_tier: Button
var _loot_keep_list: Label
var _loot_keep_up: Button
var _loot_mode_sell: Button
var _loot_il_lbl: Label
var _loot_sum: RichTextLabel
var _loot_keep_view: Control
var _loot_rules_btn: Button
var _loot_rules_view: Panel
var _lr_slot: OptionButton
var _lr_stat: Button
var _lr_sel_stat: = ""
var _lr_slots: Array = []
var _lr_pick: Node
var _lr_tier: OptionButton
var _lr_il: = 0
var _lr_il_lbl: Label
var _lr_list: VBoxContainer
var _lr_sig: = ""
var _lr_keys: Array = []
var _loot_keep_grid: GridContainer
var _loot_keep_btns: = {}
var _loot_keep_note: Label
var _loot_keep_on: Button
var _loot_reset: Button
var _sell_btns: Array = []
var _salv_btns: Array = []
var _salv_lbl: Label

var _multi_on: = false
var _multi: = {}
var _multi_btn: MultiBtn
var _multi_lbl: Label
var _multi_sell: Button
var _multi_salv: Button
var _best_btn: Button
var _details_btn: Button
var _better_sig: = ""
var _better: = {}
var _cmp: = {}
var _detail_sig: = ""

var _char_holder: Node2D
var _char_cls: = ""
var _char_key: = ""
var _char_name: Label
var _char_lvl: Label
var _char_main: Label
var _char_attr_box: Panel
var _char_els: Chips
var _char_bar_l: Label
var _char_bar: Array = []
var _char_tiles: Array = []
var _char_tab_btns: Array = []
var _char_panels: Array = []
var _char_tab: = "off"

var _map: StageMap

var _stash_slots: Array = []
var _stash_inv_slots: Array = []
var _stash_page: = 0
var _stash_pages: Array = []
var _stash_side_box: Control
var _stash_buy_tab: Button
var _stash_buy_ctab: Button
var _stash_buy_stab: Button
var _stash_ctabs: Array = []
var _stash_stabs: Array = []
var _stash_ptabs: Array = []
var _stash_buy_ptab: Button
var _stash_open_btn: Button
var _stash_take_btn: Button
const POCKETS: Array[String] = ["charm", "sigil", "pouch"]
const POCKET_COL: = {"charm": Color("b58cff"), "sigil": Color("ffb45a"), "pouch": Color("8fd46a")}



static func pocket_per(sec: String) -> int:
	return Defs.CHARM_STASH if sec == "charm" else (Defs.POUCH_STASH if sec == "pouch" else Defs.SIGIL_STASH)


static func pocket_max(sec: String) -> int:
	return ShopData.CHARM_MAX if sec == "charm" else (ShopData.POUCH_MAX if sec == "pouch" else ShopData.SIGIL_MAX)


static func pocket_price(sec: String) -> int:
	return ShopData.CHARM_PRICE if sec == "charm" else (ShopData.POUCH_PRICE if sec == "pouch" else ShopData.SIGIL_PRICE)


static func pocket_name(sec: String) -> String:
	return L.t("stash_charms" if sec == "charm" else ("stash_pouches" if sec == "pouch" else "stash_sigils"))
var _stash_sec: = "gear"
var _stash_sub: = 0
var _stash_side_scroll: ScrollContainer
var _stash_charm_slots: Array = []
var _stash_title: Label
var _stash_count: Label
var _stash_auto_sw: Switch
var _stash_auto_l: Label
var _stash_seen_sent: = {}
var _stash_view: = ""


func _stash_view_to(v: String) -> void :
	if v == _stash_view:
		return
	var old: String = _stash_view
	_stash_view = v
	if old == "" or sim == null:
		return
	var sec: String = old.get_slice(":", 0)
	var pg: int = int(old.get_slice(":", 1))
	if sim.stash_new_n(sec, pg) > 0 and not _stash_seen_sent.has(old):
		_stash_seen_sent[old] = true
		_send.call_deferred({"a": "stash_seen", "name": sec, "page": pg})
var _stash_inv_title: Label
var _stash_inv_count: Label
var _stash_all: Button
var _stash_sort: Button
var _stash_hint: Label
var _stash_shared: Label
var _stash_search: LineEdit
var _stash_pen: Button
var _stash_rename: LineEdit
var _stash_query: = ""
var _stash_found: Label

var _abils: AbilityList
var _abil_detail: VBoxContainer
var _abil_back: UiFx.Backdrop
var _abil_hover: = ""
var _abil_sig: = ""

var _skills: TalentTree
var _tal_tabs: Array = []
var _pouch_btn: Button
var _skill_sig: = ""

var _pg_title: Label
var _pg_points: Label
var _pg_spent: Label
var _pg_bar: Hud.Bar
var _pg_hint: Label
var _pg_reset: Button
var _pg_heads: = {}
var _pg_rows: = {}

var _tree: LifeTree
var _life_detail: VBoxContainer
var _life_hover: = ""
var _life_sig: = ""
var _life_gold: Label
var _life_total: Label
var _life_box: Panel
var _life_coin: TextureRect

var _pot: = {}
var _alc: = {}
var _alc_sel: = "insight"
var _alc_dur: = 0

var _smith: = {}
var _smith_id: = -1
var _smith_eq: Array = []
var _smith_inv: Array = []
var _smith_msg: = ""
var _smith_t: = 0
var _smith_res: = ""
var _smith_mode: = "up"
var _rf_key: = ""
var _rf_new: = ""
var _forge_cur: = "c_raw"
var _forge_bind: = ""
var _forge_hit: = ""
var _rf_for: = -1

var _min: = {}
var _min_tiles: = {}
var _min_sel: = ""
var _min_sig: = ""

var _npc: = {}
var _gem: = {}
var clog: CombatLog
var _log: LogView
var _best: BestiaryView
var _outfit: OutfitView
var _outfit_btn: Button
var _off: OfflineView
var rank_of: Callable
var uber_first_of: Callable
var chars_of: Callable
var _profile: ProfileView
var _bless_row: Array = []
var market: Market
var market_locked: = false

var shop_client: ShopClient
var _shop: ShopView
var trade_locked: = false
var act_busy: = false
var _act_wait: = {}
var dev_apply: Callable
var _sel_bless: = -1
var _pick: = {}
var _pick_on: = false
var _ring_pick: = -1
static var defer_input: = true
var _auc: = {}
var _auc_id: = -1
var _auc_sel: = ""
var _auc_rpage: = 0
var _auc_lpage: = 0
var _auc_msg: = ""
var _auc_all: = -1
var _auc_all_got: = 0
var _auc_all_stop: = false
var _auc_msg_col: = UITheme.TEXT_DIM
var _mail: = {}
var _mail_sel: = -1
var _mail_sig: = ""
var _mail_seen: = 0
var _rank: RankView
var _gem_mode: = "socket"
var _gem_item: = -1
var _gem_sel: = ""
var _gem_pip: = -1
var _gem_eq: Array = []
var _gem_inv: Array = []
var _gem_cells: = {}
var _gem_msg: = ""
var _gem_t: = 0

var _cor: = {}
var _cor_id: = -1
var _cor_eq: Array = []
var _cor_inv: Array = []
var _cor_msg: = ""
var _rel: = {}
var _rel_id: = -1
var _rel_eq: Array = []
var _rel_inv: Array = []
var _rel_new: = ""
var _rel_mode: = "sigil"
var _rel_filter: = "all"
const REL_FLT_H: = 40.0
var _rel_sig: = -1
var _cor_t: = 0

var _seal_box: Panel
var _seal_id: = -1

var _dev_log: RichTextLabel
var _dev_in: LineEdit
var dev_speed: = 1
var dev_ok: = true

var _opt_nodes: = {}
var _reset_armed: = false



func _ready() -> void :
	_build_inventory()
	_build_stash()
	_build_loot()
	_build_character()
	_build_abilities()
	_build_skills()
	_build_paragon()
	_build_life()
	_build_world()
	_build_options()
	_build_potion()
	_build_smith()
	_build_minions()
	_build_npc()
	_build_gem()
	_build_corrupt()
	_build_relic()
	_build_alchemist()
	_build_exchange()
	_build_cshop()
	_build_fuse()
	_build_cube()
	_build_profile()
	_build_auction()
	_build_trade()
	_build_lfilter()
	_build_mail()
	_build_dev()

	for wid: String in wins:
		if wid != "corrupt":
			UiFx.tint_tree(wins[wid].page, UiFx.accent(wid))
	retranslate()
	_layout_life()



func _page(id: String) -> Control:
	var w: = GameWindow.new(id, PAGE_SIZE[id])
	w.close_pressed.connect(close, CONNECT_DEFERRED if defer_input else 0)
	w.moved.connect( func(win_id: String) -> void :
		positions[win_id] = [wins[win_id].position.x, wins[win_id].position.y]
		windows_changed.emit())
	w.window_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventKey and ev.pressed and not ev.echo:

			if w.gui_get_focus_owner() is LineEdit and ev.keycode != KEY_ESCAPE and ev.keycode != KEY_F1:
				return
			if not item_key(ev.keycode):
				key_pressed.emit(ev.keycode, id)
		elif ev is InputEventMouseButton and ev.pressed:
			tab = id)
	add_child(w)
	wins[id] = w
	_pages[id] = w.page
	w.anchored = true
	if id in BENCH_WINS:
		_bench_add(id, w)
	if not (id in NO_NAV):
		_nav_add(id, w)
	return w.page


signal key_pressed(keycode: int, win_id: String)
var terms_view: TermsView
var account_note: = ""




func esc_inner() -> bool:
	if _seal_box != null and _seal_box.visible and is_open("inv"):
		_seal_box.hide()
		return true
	if _multi_on and is_open("inv"):
		_multi_on = false
		_multi = {}
		refresh()
		return true
	if _pick_on and is_open("inv"):
		_pick_on = false
		refresh()
		return true
	if _ring_pick >= 0 and is_open("inv"):
		_ring_pick = -1
		refresh()
		return true
	return false


func bind(s: Sim) -> void :
	sim = s
	ItemSlot.sup_owned_fn = func(sg: String) -> bool: return sim != null and sim.support_owned(sg)
	_sel_id = -1
	_sel_equip = ""
	_sel_bless = -1
	_pick_on = false
	_ring_pick = -1
	_auc_id = -1
	_auc_sel = ""
	_auc_msg = ""
	_mail_sel = -1
	_mail_sig = ""
	_mail_seen = 0
	for wid: String in wins:
		wins[wid].ask_close()
	_end_rituals_of("smith")
	_end_rituals_of("fuse")
	_detail_sig = ""
	_life_sig = ""
	_skill_sig = ""
	_tree.sim = sim
	_skills.sim = sim
	_skills.scroll = 0.0
	_abils.sim = sim
	_abils.selected = ""
	_abil_sig = ""
	_better_sig = ""
	_smith_id = -1
	_smith_msg = ""
	if sim == null:

		for id: String in wins:
			_end_rituals_of(id)
			if is_open(id):
				wins[id].hide()
		windows_changed.emit()
	refresh()



func invalidate() -> void :
	_act_check()
	if not act_busy:
		_act_wait = {}
	_detail_sig = ""
	_life_sig = ""
	_skill_sig = ""
	_abil_sig = ""
	_better_sig = ""
	_min_sig = ""
	_mail_sig = ""
	refresh()


func is_open(id: String) -> bool:
	return wins.has(id) and wins[id].visible


func open_ids() -> Array:
	var out: Array = []
	for id: String in wins:
		if wins[id].visible:
			out.append(id)
	return out



func trade_level_locked() -> bool:
	return sim != null and int(sim.st["hero"]["lvl"]) < Defs.TH_MIN_LEVEL


func open(id: String) -> void :
	if not wins.has(id) or (sim == null and not (id in NO_HERO_WINS)):
		return
	if id == "paragon" and not paragon_unlocked():

		Sfx.play("error")
		show_error("paragon_locked")
		return

	if (id == "auction" and market_locked) or (id == "trade" and trade_locked):
		Sfx.play("error")
		show_error("market_locked" if id == "auction" else "trade_locked")
		return
	if id == "pouch" and not is_open("inv"):
		open("inv")
	tab = id
	var w: GameWindow = wins[id]
	Trail.note("fenster auf " + id)

	var swap: = false

	if not (id in OVERLAY) and not w.visible:
		for other: String in wins:
			if other != id and other != "dev" and wins[other].visible and not (id == "pouch" and other == "inv"):
				swap = true
				if _bench_lists.has(other):
					_bench_lists[other].hide()
				_end_rituals_of(other)
				wins[other].hide()
				positions.erase(other)
	if not (id in NO_NAV):
		last_main = id
	if not w.visible:
		_reset_armed = false
		_life_sig = ""
		_skill_sig = ""
		_abil_sig = ""
		_detail_sig = ""
		if id == "world":
			sync_world_selection()
		if id == "trade":
			_trade_t = -1000.0
		w.apply_scale(scale)
		w.open_at(_start_pos(id), area)
		if not swap:
			Sfx.play("chest" if id == "stash" else "open")
		Trail.note("  (auf: fertig)")
		windows_changed.emit()
	else:
		w.grab_focus()
	refresh()


func close(id: String) -> void :
	if id == "loot" and _lr_pick != null:
		_lr_pick.queue_free()
		_lr_pick = null
	if id == "smith" and _ritual != null and _ritual.busy:
		return
	if id == "fuse" and _fu_rit != null and _fu_rit.busy:
		return
	if id == "inv":
		close("pouch")
		_hide_item_actions()
	positions.erase(id)
	if is_open(id):
		Trail.note("fenster zu " + id)
		wins[id].hide()
		Trail.note("  (zu: fertig)")
		Sfx.play("close")
		windows_changed.emit()
	if id == "dev" and _dev_in != null:
		_dev_in.release_focus()



const NO_HERO_WINS: Array[String] = ["opt", "guide", "terms", "shop", "news"]


func toggle(id: String) -> void :
	if id == "npc":

		if bench_open():
			close_bench()
		elif is_open("npc"):
			close("npc")
		else:
			open("npc")
		return
	if is_open(id):
		close(id)
	else:
		open(id)


func close_all() -> void :
	for id: String in TABS:
		close(id)


func paragon_unlocked() -> bool:
	return sim != null and int(sim.st["hero"]["lvl"]) >= Defs.MAX_LEVEL




func _start_pos(id: String) -> Vector2i:
	var w: GameWindow = wins[id]
	var gap: = int(6 * scale)
	var ps: Vector2i = w.px_size()

	var y: int = home.y - ps.y - gap
	if y < area.position.y and area.size.y > 0:
		var below: int = home.y + strip_h + gap
		if area.end.y - below >= home.y - gap - area.position.y:
			y = below
	if id == "dev":
		return Vector2i(home.x - strip_w, y)

	if id == "pouch" and wins["inv"].visible:
		var iw: GameWindow = wins["inv"]
		var ip: Vector2i = iw.screen_pos
		var isz: Vector2i = iw.px_size()
		var px: int = ip.x + isz.x + gap
		if area.size.x > 0 and px + ps.x > area.end.x:
			px = ip.x - gap - ps.x
		var py: int = ip.y + isz.y - ps.y if ip.y < home.y else ip.y
		return Vector2i(px, py)


	return Vector2i(home.x - strip_w / 2 - ps.x / 2, y)



func below_strip() -> bool:
	for id: String in wins:
		if wins[id].visible and id != "dev" and wins[id].screen_pos.y >= home.y:
			return true
	return false




func _keep_anchored() -> void :
	for id: String in wins:
		var w: GameWindow = wins[id]
		if not w.visible or id == "dev" or id == "loot":
			continue
		var pos: Vector2i = _start_pos(id)
		var ps: Vector2i = w.px_size()
		if area.size.x > 0:
			pos.x = clampi(pos.x, area.position.x, maxi(area.position.x, area.end.x - ps.x))
			pos.y = clampi(pos.y, area.position.y, maxi(area.position.y, area.end.y - ps.y))
		if w.screen_pos != pos:
			w.screen_pos = pos
			windows_changed.emit()



func _hit(r: Rect2i, taken: Array[Rect2i]) -> int:
	for i in taken.size():
		if taken[i].intersects(r):
			return i
	return -1



func apply_layout(sc: float, usable: Rect2i, strip_top_right: Vector2i, strip_width: int, strip_height: int = 0) -> void :
	scale = sc
	area = usable
	home = strip_top_right
	strip_w = strip_width
	strip_h = strip_height

	var room: = Vector2(usable.size) / sc

	var life: = Vector2(clampf(room.x - 40.0, 856.0, 976.0), clampf(room.y - 232.0 - 70.0, 374.0, 440.0))
	wins["life"].set_page_size(life)
	_layout_life()
	for id: String in wins:
		var w: GameWindow = wins[id]
		w.apply_scale(sc)

		if w.visible:
			positions.erase(id)
			w.open_at(_start_pos(id), area)
		Trail.note("  (auf: fertig)")




signal note(text: String, col: Color)


func toast_msg(text: String, col: Color = UITheme.GOLD) -> void :
	note.emit(text, col)


func show_error(code: String) -> void :
	if code == "":
		return
	if str(_act_wait.get("kind", "")) == "fuse" and _fu_rit != null and _fu_rit.busy:

		_act_wait = {}

		var kept: bool = not (code in ["out_of_sync", "network", "busy"])
		_fu_rit.reveal(false, L.t("rit_fail"), L.t("err_" + code), {"head": L.t("err_" + code), "rows": ["[color=#b8ab98]%s[/color]" % L.t("fuse_kept")] if kept else []})
		_fu_pool_sig = ""
		return
	if is_open(tab):
		wins[tab].flash(L.t("err_" + code))
	else:
		error.emit(code)


var _pending_note_at: = 0


func _pending_note() -> void :
	if Time.get_ticks_msec() - _pending_note_at > 1500:
		_pending_note_at = Time.get_ticks_msec()
		Sfx.play("error", 0.0)
		error.emit("verify_wait")


func _send(d: Dictionary) -> void :

	if not NetClient.pending.is_empty() and str(d.get("a", "")) != "dev":
		for k: String in ["id", "item", "target", "src"]:
			if d.has(k) and NetClient.pending.has(int(d[k])):
				_pending_note()
				return
		for k: String in ["ids", "items"]:
			if typeof(d.get(k)) == TYPE_ARRAY:
				for v: Variant in d[k]:
					if NetClient.pending.has(int(v)):
						_pending_note()
						return
	intent.emit(d)
	_detail_sig = ""
	_life_sig = ""
	_skill_sig = ""
	_abil_sig = ""
	refresh()






const INV_W: = 476.0
const STASH_SIDE: = 168.0
const STASH_TAB_W: = 138.0
const TIP_BLUE: = Color("9ec3ff")
const TIP_TAG_H: = 20.0
const INV_TOP_H: = 326.0
const INV_STATS_W: = 330.0
const INV_RX: = INV_W + 16.0
const INV_HEAD_Y: = 0.0
const INV_GRID_Y: = INV_HEAD_Y + 36.0
const POUCH_PITCH: = 25.0
const INV_PITCH: = Vector2(48, 46)
const INV_SLOT: = 43.0
const GEAR_SLOT: = 48.0


const GEAR_POS: = {"helm": Vector2(10, 10), "shoulders": Vector2(10, 62), "chest": Vector2(10, 114), "gloves": Vector2(10, 166), 
	"pants": Vector2(10, 218), "boots": Vector2(10, 270), 
	"necklace": Vector2(418, 10), "ring": Vector2(418, 62), "ring2": Vector2(418, 114), "belt": Vector2(418, 166), 
	"weapon": Vector2(402, 224)}
const WEAPON_SLOT: = 64.0


func _build_inventory() -> void :
	var p: = _page("inv")



	var stage: = InvStage.new()
	stage.position = Vector2.ZERO
	stage.size = Vector2(INV_W, INV_TOP_H)
	stage.feet = Vector2(INV_W * 0.5, INV_TOP_H - 46.0)
	p.add_child(stage)
	_inv_stage = stage
	_inv_char = Node2D.new()
	_inv_char.position = Vector2(INV_W * 0.5, INV_TOP_H - 46.0)
	p.add_child(_inv_char)
	stage.figure = _inv_char

	_inv_banner = Control.new()
	_inv_banner.position = Vector2(INV_W * 0.5 - 115.0, 10)
	_inv_banner.size = Vector2(230, 30)
	_inv_banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_inv_banner.draw.connect(_draw_banner)
	p.add_child(_inv_banner)
	_inv_name = UITheme.label("", 18, UITheme.TEXT)
	_inv_name.add_theme_font_override("font", UITheme.font_title)
	_inv_name.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
	_inv_name.add_theme_constant_override("outline_size", 6)
	_inv_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_inv_name.position = Vector2(INV_W * 0.5 - 110.0, 40)
	_inv_name.size = Vector2(220, 26)
	_inv_name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_inv_name.visible = false
	p.add_child(_inv_name)


	_inv_panel = Panel.new()
	_inv_panel.add_theme_stylebox_override("panel", UITheme.box(Color("090a10"), UITheme.BORDER, 1, 3))
	_inv_panel.position = Vector2(0, INV_TOP_H + 6.0)
	_inv_panel.size = Vector2(INV_STATS_W, 42)
	_inv_panel.draw.connect( func() -> void :
		var cw: float = INV_STATS_W / 5.0
		for i in range(1, 5):
			var x: float = roundf(cw * i) + 0.5
			_inv_panel.draw_line(Vector2(x, 8), Vector2(x, 34), Color(UITheme.BORDER, 0.7), 1.0)
		_inv_panel.draw_line(Vector2(6, 1.5), Vector2(INV_STATS_W - 6, 1.5), Color(UITheme.GOLD, 0.12), 1.0))
	p.add_child(_inv_panel)
	for i in 5:
		var cw: float = INV_STATS_W / 5.0
		var k: = UITheme.label("", 9, UITheme.TEXT_DIM)
		k.add_theme_font_override("font", UITheme.caps_font())
		k.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		k.position = Vector2(cw * i, 5)
		k.size = Vector2(cw, 14)
		k.clip_text = true
		k.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_inv_panel.add_child(k)
		var v: = UITheme.label("", 16, UITheme.GOLD if i == 0 else UITheme.TEXT)
		v.add_theme_font_override("font", UITheme.font_bold)
		v.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		v.position = Vector2(cw * i, 18)
		v.size = Vector2(cw, 20)
		v.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_inv_panel.add_child(v)
		_inv_stat_k.append(k)
		_inv_stat_v.append(v)


	_pouch_btn = Button.new()
	_pouch_btn.position = Vector2(INV_STATS_W + 6.0, INV_TOP_H + 6.0)
	_pouch_btn.size = Vector2(38, 42)
	_pouch_btn.focus_mode = Control.FOCUS_NONE
	_pouch_btn.toggle_mode = true
	_pouch_btn.icon = Art.tex("icons/ui/currency_bag")
	_pouch_btn.expand_icon = false
	_pouch_btn.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_pouch_btn.add_theme_constant_override("icon_max_width", 26)
	_pouch_btn.add_theme_stylebox_override("normal", UITheme.box(Color("141a2c"), Color("8a6a32"), 1, 3))
	_pouch_btn.add_theme_stylebox_override("hover", UITheme.box(Color("1b243d"), UITheme.GOLD, 1, 3))
	_pouch_btn.add_theme_stylebox_override("pressed", UITheme.box(Color("0d111d"), UITheme.GOLD, 2, 3))
	_pouch_btn.toggled.connect( func(on: bool) -> void :
		if on:
			open("pouch")
		else:
			close("pouch"))
	p.add_child(_pouch_btn)

	_details_btn = Button.new()
	_details_btn.position = Vector2(INV_W - 96.0, INV_TOP_H + 6.0)
	_details_btn.size = Vector2(96, 42)
	_details_btn.focus_mode = Control.FOCUS_NONE
	_details_btn.add_theme_font_override("font", UITheme.font_title)
	_details_btn.add_theme_font_size_override("font_size", 14)
	_details_btn.add_theme_stylebox_override("normal", UITheme.box(Color("5a1512"), Color("a8402f"), 1, 3, 8, 4))
	_details_btn.add_theme_stylebox_override("hover", UITheme.box(Color("7a1d18"), UITheme.BORDER_HI, 1, 3, 8, 4))
	_details_btn.add_theme_stylebox_override("pressed", UITheme.box(Color("3d0e0c"), UITheme.BORDER_HI, 1, 3, 8, 4))
	_details_btn.pressed.connect( func() -> void : toggle("char"))
	p.add_child(_details_btn)


	_outfit_btn = OutfitBtn.new()
	_outfit_btn.tooltip_text = ""
	_outfit_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		toggle("outfit"))

	for slot: String in Defs.EQUIP_SLOTS:
		var s: = ItemSlot.new(WEAPON_SLOT if slot == "weapon" else GEAR_SLOT)
		s.equip_slot = slot
		s.position = GEAR_POS[slot]
		_wire_slot(s)
		p.add_child(s)
		_eq_slots[slot] = s

	_build_bless_row(p)

	_best_btn = Button.new()
	_best_btn.position = Vector2(INV_W - 100.0, 12)
	_best_btn.size = Vector2(32, 32)
	_best_btn.focus_mode = Control.FOCUS_NONE
	_best_btn.pressed.connect(_equip_best)
	_best_btn.draw.connect( func() -> void :
		var col: = Color(UITheme.TEXT_DIM, 0.35) if _best_btn.disabled else UITheme.GREEN
		var c: = _best_btn.size * 0.5
		UITheme.poly(_best_btn, PackedVector2Array([c + Vector2(0, -9), c + Vector2(9, 1), c + Vector2(4, 1), c + Vector2(4, 9), 
			c + Vector2(-4, 9), c + Vector2(-4, 1), c + Vector2(-9, 1)]), col))
	p.add_child(_best_btn)
	_best_btn.visible = false


	_detail = HBoxContainer.new()
	_detail.position = Vector2(INV_RX, INV_HEAD_Y)
	_detail.size = Vector2(INV_W - 96, 30)
	_detail.add_theme_constant_override("separation", 6)
	p.add_child(_detail)

	_bag_title = UITheme.label("", 14, UITheme.GOLD, true)
	_bag_title.position = Vector2(INV_RX + 2, INV_HEAD_Y + 6)
	_bag_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.add_child(_bag_title)
	_inv_count = UITheme.label("", 14, UITheme.TEXT_DIM)
	_inv_count.add_theme_font_override("font", UITheme.font_bold)
	_inv_count.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_inv_count.position = Vector2(INV_RX + INV_W - 94, INV_HEAD_Y + 8)
	_inv_count.size = Vector2(56, 20)
	p.add_child(_inv_count)
	_sort_btn = Button.new()
	_sort_btn.position = Vector2(INV_RX + INV_W - 32, INV_HEAD_Y + 2)
	_sort_btn.size = Vector2(30, 30)
	_sort_btn.focus_mode = Control.FOCUS_NONE
	_sort_btn.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG_RAISED, UITheme.BORDER, 1, 4))
	_sort_btn.add_theme_stylebox_override("hover", UITheme.box(UITheme.BG_RAISED.lightened(0.08), UITheme.BORDER_HI, 1, 4))
	_sort_btn.add_theme_stylebox_override("pressed", UITheme.box(UITheme.BG_SLOT, UITheme.GOLD, 1, 4))
	_sort_btn.pressed.connect( func() -> void : _send({"a": "sort"}))
	_sort_btn.draw.connect( func() -> void :

		var col: Color = UITheme.GOLD.lightened(0.2) if _sort_btn.is_hovered() else UITheme.GOLD
		var c: = _sort_btn.size * 0.5
		for k in 2:
			var x: float = c.x - 5.0 + k * 10.0
			var up: bool = k == 0
			var y0: float = c.y + (7.0 if up else -7.0)
			var y1: float = c.y + (-7.0 if up else 7.0)
			_sort_btn.draw_line(Vector2(x, y0), Vector2(x, y1), Color(0, 0, 0, 0.6), 4.0)
			_sort_btn.draw_line(Vector2(x, y0), Vector2(x, y1), col, 2.0)
			var tip: = Vector2(x, y1)
			var d: float = -1.0 if up else 1.0
			UITheme.poly(_sort_btn, PackedVector2Array([tip + Vector2(0, d * 2.0), tip + Vector2(-4.5, - d * 3.5), tip + Vector2(4.5, - d * 3.5)]), col))
	p.add_child(_sort_btn)


	for n in Defs.INV_CAP:
		var s: = ItemSlot.new(INV_SLOT)
		s.position = Vector2(INV_RX + (n % 10) * INV_PITCH.x, INV_GRID_Y + (n / 10) * INV_PITCH.y)
		_wire_slot(s)
		p.add_child(s)
		_inv_slots.append(s)


	_inv_bar = Control.new()
	_inv_bar.size = Vector2(INV_W, 58)
	p.add_child(_inv_bar)
	var bar_bg: = Panel.new()
	bar_bg.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 3))
	bar_bg.size = Vector2(124, 28)
	bar_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_inv_bar.add_child(bar_bg)
	var coin: = TextureRect.new()
	coin.texture = Art.tex("icons/ui/gold")
	coin.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	coin.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	coin.position = Vector2(5, 3)
	coin.size = Vector2(22, 22)
	coin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_inv_bar.add_child(coin)
	_inv_gold = UITheme.label("0", 15, UITheme.GOLD)
	_inv_gold.add_theme_font_override("font", UITheme.font_bold)
	_inv_gold.position = Vector2(32, 4)
	_inv_bar.add_child(_inv_gold)

	var df_bg: = Panel.new()
	df_bg.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 3))
	df_bg.position = Vector2(0, 30)
	df_bg.size = Vector2(124, 28)
	df_bg.tooltip_text = ""
	_inv_bar.add_child(df_bg)
	var df_ic: = TextureRect.new()
	df_ic.texture = Art.tex("icons/ui/mat_dawnflame")
	df_ic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	df_ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	df_ic.position = Vector2(5, 33)
	df_ic.size = Vector2(22, 22)
	df_ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_inv_bar.add_child(df_ic)
	_inv_flame = UITheme.label("0", 15, Color("ff9a5a"))
	_inv_flame.add_theme_font_override("font", UITheme.font_bold)
	_inv_flame.position = Vector2(32, 34)
	_inv_flame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_inv_bar.add_child(_inv_flame)
	_sell_lbl = UITheme.label("", 12, UITheme.TEXT_DIM)
	_sell_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_sell_lbl.position = Vector2(126, 6)
	_sell_lbl.size = Vector2(46, 18)
	_inv_bar.add_child(_sell_lbl)
	for r in Defs.BULK_BTN_MAX_RAR + 1:
		var b: = Button.new()
		b.position = Vector2(176 + r * 76, 2)
		b.size = Vector2(73, 24)
		b.add_theme_font_size_override("font_size", 12)
		b.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG_RAISED, UITheme.BORDER, 1, 3, 2, 2))
		b.add_theme_stylebox_override("hover", UITheme.box(UITheme.BG_RAISED.lightened(0.08), UITheme.BORDER_HI, 1, 3, 2, 2))
		b.add_theme_stylebox_override("pressed", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER_HI, 1, 3, 2, 2))
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_color_override("font_color", UITheme.RARITY[r])
		var rr: = r
		b.pressed.connect( func() -> void : _quick_sell(rr))
		_inv_bar.add_child(b)
		_sell_btns.append(b)

	_salv_lbl = UITheme.label("", 12, UITheme.TEXT_DIM)
	_salv_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_salv_lbl.position = Vector2(100, 36)
	_salv_lbl.size = Vector2(72, 18)
	_inv_bar.add_child(_salv_lbl)
	for r in Defs.BULK_BTN_MAX_RAR + 1:
		var sb: = Button.new()
		sb.position = Vector2(176 + r * 76, 32)
		sb.size = Vector2(73, 24)
		sb.add_theme_font_size_override("font_size", 12)
		sb.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG_RAISED, UITheme.BORDER, 1, 3, 2, 2))
		sb.add_theme_stylebox_override("hover", UITheme.box(UITheme.BG_RAISED.lightened(0.08), UITheme.BORDER_HI, 1, 3, 2, 2))
		sb.add_theme_stylebox_override("pressed", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER_HI, 1, 3, 2, 2))
		sb.focus_mode = Control.FOCUS_NONE
		sb.add_theme_color_override("font_color", UITheme.RARITY[r])
		var sr: = r
		sb.pressed.connect( func() -> void : _quick_salvage(sr))
		_inv_bar.add_child(sb)
		_salv_btns.append(sb)

	var more: = Button.new()
	more.position = Vector2(176 + (Defs.BULK_BTN_MAX_RAR + 1) * 76, 2)
	more.size = Vector2(INV_W - more.position.x, 54)
	more.add_theme_font_size_override("font_size", 12)
	more.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG_RAISED, UITheme.GOLD.darkened(0.3), 1, 3, 2, 2))
	more.add_theme_stylebox_override("hover", UITheme.box(UITheme.BG_RAISED.lightened(0.08), UITheme.GOLD, 1, 3, 2, 2))
	more.add_theme_stylebox_override("pressed", UITheme.box(UITheme.BG_SLOT, UITheme.GOLD, 1, 3, 2, 2))
	more.add_theme_color_override("font_color", UITheme.GOLD)
	more.focus_mode = Control.FOCUS_NONE
	more.name = "inv_more"
	more.pressed.connect( func() -> void : _inv_more_menu(more))
	_inv_bar.add_child(more)
	_outfit_btn.position = Vector2(0, 66)
	_outfit_btn.size = Vector2(floorf((INV_W - 6.0) * 0.5), 46)
	_inv_bar.add_child(_outfit_btn)
	_build_multi()

	var pp: = _page("pouch")

	_mat_bar = Control.new()
	_mat_bar.size = Vector2(INV_W, CUR_H)
	pp.add_child(_mat_bar)
	_cur_hint = UITheme.label(L.t("cur_tab_hint"), 11, UITheme.TEXT_DIM)
	_cur_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_cur_hint.position = Vector2(4, 0)
	_cur_hint.size = Vector2(INV_W - 8, 16)
	_cur_hint.clip_text = true
	_mat_bar.add_child(_cur_hint)

	var groups: Dictionary = {"trade": [], "forge": [], "herbs": [], "cinders": [], "echoes": []}
	for mid0: String in Defs.ALL_MATS:
		groups[cur_group(mid0)].append(mid0)
	groups["forge"].append("keys")
	var rows: Array = [["trade", "forge", "herbs"]]

	var n_tiles: = 0
	for g0: String in rows[0]:
		n_tiles += (groups[g0] as Array).size()
	var cgap: = 10.0
	var pitch: float = minf(CUR_TILE + 4.0, floorf((INV_W - 8.0 - cgap * (rows[0].size() - 1)) / maxf(1.0, float(n_tiles))))
	var tile_px: float = minf(CUR_TILE, pitch - 3.0)
	for ri in rows.size():
		var gx: float = 4.0
		var gy: float = 18.0 + ri * CUR_ROW
		for g: String in rows[ri]:
			var gl: = UITheme.label(L.t("cur_group_" + g).to_upper(), 10, Color(UITheme.TEXT_DIM, 0.9))
			gl.add_theme_font_override("font", UITheme.caps_font())
			gl.position = Vector2(gx, gy)
			_mat_bar.add_child(gl)
			_cur_groups[g] = gl
			var ids: Array = groups[g]
			for k in ids.size():
				var mid: String = ids[k]
				var cell: = CurTile.new(tile_px)
				cell.rid = mid
				cell.col = _cur_color(mid)
				cell.position = Vector2(gx + k * pitch, gy + 15)
				cell.tip_builder = func(r: String) -> Control: return _res_card(Items.make_res(r, maxi(1, sim.mat(r) if sim != null else 1)), "cur")
				cell.picked.connect(_cur_pick)
				_mat_bar.add_child(cell)
				_mat_cells[mid] = cell
			gx += ids.size() * pitch + cgap



	_gem_bar = Panel.new()
	_gem_bar.add_theme_stylebox_override("panel", UITheme.box(Color(UITheme.BG_SLOT, 0.85), Color(UITheme.BORDER, 0.8), 1, 3))
	_gem_bar.size = Vector2(INV_W, 22 + 2 * POUCH_PITCH + 6)
	_gem_bar.position = Vector2(0, CUR_H + 6)
	pp.add_child(_gem_bar)
	var gtitle: = UITheme.label(L.t("gem_pouch").to_upper(), 11, UiFx.accent("gem").lightened(0.3))
	gtitle.add_theme_font_override("font", UITheme.font_bold)
	gtitle.position = Vector2(8, 3)
	_gem_bar.add_child(gtitle)
	_gem_hint = UITheme.label("", 12, UITheme.TEXT_DIM)
	_gem_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

	var gtw: float = UITheme.font_bold.get_string_size(gtitle.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
	_gem_hint.position = Vector2(maxf(110.0, 8.0 + gtw + 12.0), 2)
	_gem_hint.size = Vector2(INV_W - 8.0 - _gem_hint.position.x, 18)
	_gem_hint.clip_text = true
	_gem_bar.add_child(_gem_hint)
	_gem_more = UITheme.label("", 12, UITheme.TEXT_DIM)
	_gem_more.visible = false
	_gem_bar.add_child(_gem_more)
	var group_w: float = (INV_W - 12.0) / GemData.TYPES.size()
	for t in GemData.TYPES.size():
		var gx: float = 6.0 + t * group_w + (group_w - 3 * POUCH_PITCH + 2) * 0.5
		var tint: = ColorRect.new()
		tint.color = Color(UITheme.gem_color(GemData.TYPES[t] + "1"), 0.55)
		tint.position = Vector2(gx, 20)
		tint.size = Vector2(3 * POUCH_PITCH - 2, 1)
		tint.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_gem_bar.add_child(tint)
		for tier in GemData.TIERS:
			var gc: = PouchGem.new(POUCH_PITCH - 2)
			gc.gem = "%s%d" % [GemData.TYPES[t], tier + 1]
			gc.position = Vector2(gx + (tier % 3) * POUCH_PITCH, 23 + (tier / 3) * POUCH_PITCH)
			gc.picked.connect(_on_gem_picked)
			_gem_bar.add_child(gc)
			_pouch_cells.append(gc)
	_layout_inventory(Defs.INV_BASE / 10)



func _draw_banner() -> void :
	var w: = _inv_banner.size.x
	var h: = _inv_banner.size.y
	var red: = Color("8a1f1a")
	UITheme.poly(_inv_banner, PackedVector2Array([Vector2(0, 4), Vector2(14, 4), Vector2(14, h), Vector2(0, h), Vector2(6, h * 0.5 + 2)]), red.darkened(0.45))
	UITheme.poly(_inv_banner, PackedVector2Array([Vector2(w, 4), Vector2(w - 14, 4), Vector2(w - 14, h), Vector2(w, h), Vector2(w - 6, h * 0.5 + 2)]), red.darkened(0.45))
	_inv_banner.draw_rect(Rect2(10, 0, w - 20, h - 4), red)
	_inv_banner.draw_rect(Rect2(10, 0, w - 20, (h - 4) * 0.45), red.lightened(0.08))
	_inv_banner.draw_rect(Rect2(10, 0, w - 20, h - 4), Color("c9573f"), false, 1.0)
	var f: = UITheme.font_title
	var ts: = f.get_string_size(_inv_banner_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 15)
	var pos: = Vector2((w - ts.x) * 0.5, (h - 4 + f.get_ascent(15) - f.get_descent(15)) * 0.5)
	UITheme.draw_fit_outline(_inv_banner, f, pos, _inv_banner_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, 4, Color(0, 0, 0, 0.6))
	UITheme.draw_fit(_inv_banner, f, pos, _inv_banner_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, UITheme.GOLD)



func _layout_inventory(rows: int) -> void :
	if rows == _inv_rows:
		return
	_inv_rows = rows
	for n in _inv_slots.size():
		_inv_slots[n].visible = n / 10 < rows
	_inv_bar.position = Vector2(INV_RX, INV_GRID_Y + rows * INV_PITCH.y + 4)
	wins["inv"].set_page_size(Vector2(INV_RX + INV_W + 4.0, maxf(INV_TOP_H + 48.0, _inv_bar.position.y + 116)))




func _equip_best() -> void :
	var any: = false
	var changed: = true
	var rounds: = 0
	while changed and rounds < 40:
		rounds += 1
		changed = false
		for it: Dictionary in sim.st["inv"]:
			if sim.is_upgrade(it):
				var eid: int = int(it["id"])
				intent.emit({"a": "equip", "id": eid})


				if sim.st["inv"].any( func(x: Dictionary) -> bool: return int(x["id"]) == eid):
					changed = false
					break
				changed = true
				any = true
				break
	if not any:
		show_error("nothing_better")
	_detail_sig = ""
	refresh()


func _update_better() -> void :
	var h: Dictionary = sim.st["hero"]
	var sig: = "%d/%d/%d/%d/%d" % [int(h["lvl"]), int(sim.st["next_id"]), int(sim.st["zone"]), sim.st["inv"].size(), int(sim.st["depth"])]
	for slot: String in Defs.EQUIP_SLOTS:
		var e: Variant = h["equip"].get(slot)
		sig += "/%d.%d" % [int(e["id"]), int(e.get("up", 0))] if e != null else "/-"
	if sig == _better_sig:
		return
	_better_sig = sig
	_cmp = {}
	_better = {}
	for it: Dictionary in sim.st["inv"]:
		if sim.is_upgrade(it):
			_better[int(it["id"])] = true



func _compare_text(it: Dictionary) -> String:
	var id: int = it["id"]
	if _cmp.has(id):
		return _cmp[id]
	var hero: Dictionary = sim.st["hero"]
	var out: = ""
	if Items.is_fixed(it):
		_cmp[id] = ""
		return _cmp[id]
	var err: = Items.equip_error(it, str(hero["cls"]), int(hero["lvl"]))
	if err != "":
		out = "\n\n" + L.t("err_" + err)
	_cmp[id] = out
	return out


func _wire_slot(s: ItemSlot) -> void :
	s.ctx = "equip" if s.equip_slot != "" else "inv"
	s.gem_drop_fn = _gem_into
	if s.equip_slot == "":
		s.drag_ok = func(it: Dictionary) -> bool: return str(it.get("slot", "")) == "ring"
	elif s.equip_slot in RING_SLOTS:
		var to: String = s.equip_slot
		s.drop_fn = func(id: int) -> void : _ring_to(id, to)
	_wire_hover(s)
	s.clicked.connect(_on_slot_clicked)



func _wire_hover(s: ItemSlot) -> void :
	s.tip_builder = item_tip
	s.hovered.connect( func(sl: ItemSlot) -> void : _hover = sl)
	s.unhovered.connect( func(sl: ItemSlot) -> void :
		if _hover == sl:
			_hover = null)






func can_craft_here(item: Dictionary, ctx: String) -> bool:
	return ctx in ["inv", "equip"] and item.has("id") and Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2"))\
	and Items.bench_item_error(item) == "" and (sim.find_item(int(item["id"])) != null)


func craft_open_item(item: Dictionary) -> void :
	var err: String = Items.bench_item_error(item)
	if err != "":
		Sfx.play("error")
		show_error(err)
		return
	Sfx.play("click")
	open_bench("upgrade")
	_smith_id = int(item["id"])
	_smith_msg = ""
	_cr_for = -1
	_cr_sel = {"g": "", "i": -1}
	_cr_note = ""
	refresh()


func item_key(keycode: int) -> bool:
	if keycode == KEY_E and not stone_key(keycode) and sim != null and _hover != null and is_instance_valid(_hover) and _hover.item != null\
	and _hover.is_visible_in_tree() and can_craft_here(_hover.item, _hover.ctx):
		if _cr_running:
			return true
		craft_open_item(_hover.item)
		return true
	if keycode != KEY_L and keycode != KEY_X and keycode != KEY_Z:
		return false
	if stone_key(keycode):
		return true
	if sim == null or _hover == null or not is_instance_valid(_hover) or _hover.item == null or not _hover.is_visible_in_tree():
		return false
	if _hover.ctx in ["listed", "mail", "th"]:
		return false
	var id: int = int(_hover.item["id"])
	if keycode == KEY_L:
		if _hover.ctx != "bless":
			_send({"a": "lock", "id": id})
	elif _hover.ctx == "equip" or _hover.ctx == "bless":
		show_error("sell_worn")
	elif _hover.ctx == "chest":
		show_error("sell_chest")
	elif keycode == KEY_Z:
		var zwin: = _hover.get_window()
		_salvage(_hover.item, zwin.id if zwin is GameWindow else tab)
	else:
		var win: = _hover.get_window()
		_sell(_hover.item, _hover.ctx == "loot", win.id if win is GameWindow else tab)
	return true




static func precious(item: Dictionary) -> bool:
	return Items.tradable(item) and ( not Items.is_minion(item) or int(item["rar"]) >= Defs.Rarity.LEGENDARY)




static func treasured(item: Dictionary) -> bool:
	return not Items.is_fixed(item) and (int(item["rar"]) >= Defs.Rarity.MYTHIC or item.get("aby", false) or Items.is_uber_rare(item))



func _sell(item: Dictionary, from_loot: bool = false, win_id: String = "inv") -> void :
	var d: = {"a": "loot_sell" if from_loot else "sell", "id": int(item["id"])}
	if precious(item) and not item.get("lock", false) and wins.has(win_id):
		wins[win_id].ask(L.t("ask_sell_tradable", [L.item_name(item), L.num(sim.sell_price(item))]), L.t("ask_sell"), L.t("ask_cancel"), func() -> void : _send(d))
		return
	if treasured(item) and not item.get("lock", false) and wins.has(win_id):
		wins[win_id].ask(L.t("ask_sell_gear", [L.item_name(item), L.num(sim.sell_price(item))]), L.t("ask_sell"), L.t("ask_cancel"), func() -> void : _send(d))
		return
	_send(d)



func _salvage(item: Dictionary, win_id: String = "inv", run: Callable = Callable()) -> void :
	var d: = {"a": "salvage", "id": int(item["id"])}
	var go: Callable = run if run.is_valid() else ( func() -> void : _send(d))
	if treasured(item) and not item.get("lock", false) and wins.has(win_id):
		wins[win_id].ask(L.t("ask_salvage_gear", [L.item_name(item), mats_text(sim.salvage_yield(item))]), L.t("salvage"), L.t("ask_cancel"), go)
		return
	go.call()







class ClaimStars:
	extends Control
	var have: = 0
	var after: = 1
	var total: = 5
	var r: = 9.0

	func _ready() -> void :
		set_process(true)

	func _process(_d: float) -> void :
		if is_visible_in_tree():
			queue_redraw()

	func _draw() -> void :
		var step: float = r * 2.5
		var x0: float = (size.x - (total - 1) * step) * 0.5
		var pulse: float = 0.5 + 0.5 * sin(Time.get_ticks_msec() * 0.006)
		for k in total:
			var c: = Vector2(x0 + k * step, size.y * 0.5)
			if k < have:
				MenuPanel.draw_star(self, c, r, UITheme.GOLD)
			elif k < after:
				draw_circle(c, r * (1.25 + 0.25 * pulse), Color(UITheme.GOLD, 0.16 + 0.14 * pulse))
				MenuPanel.draw_star(self, c, r * (1.0 + 0.12 * pulse), Color("fff1c4").lerp(UITheme.GOLD, 1.0 - pulse))
			else:
				MenuPanel.draw_star(self, c, r, Color(UITheme.TEXT_DIM, 0.6), false)



class SigilBindCard:
	extends Control
	var sig: Dictionary
	var item: Dictionary
	var old_sig: = ""

	func _init(sg: Dictionary, it: Dictionary, old: String) -> void :
		sig = sg
		item = it
		old_sig = old
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		custom_minimum_size = Vector2(360, 240 + (30 if old != "" else 0))

	func _frame(c: Vector2, it: Dictionary, col: Color) -> void :
		var r: = Rect2(c - Vector2(34, 34), Vector2(68, 68))
		UiFx.glow_at(self, c, 54.0, Color(col, 0.28))
		draw_style_box(UITheme.box(Color(0.06, 0.055, 0.07, 0.95), Color(col, 0.9), 2, 8), r)
		draw_rect(Rect2(r.position + Vector2(3, 3), Vector2(r.size.x - 6, 18)), Color(1, 1, 1, 0.035))
		var tex: Texture2D = Art.icon(it)
		if tex != null:
			draw_texture_rect(tex, r.grow(-9), false)

	func _draw() -> void :
		var w: float = size.x
		var scol: Color = UITheme.item_color(sig)
		var icol: Color = UITheme.item_color(item)
		var rkey: String = Defs.RARITY_KEYS[clampi(int(sig.get("rar", 3)), 0, Defs.RARITY_KEYS.size() - 1)]
		UITheme.draw_fit(self, UITheme.caps_font(), Vector2(0, 16), L.t("sigil_btn").to_upper(), HORIZONTAL_ALIGNMENT_CENTER, w, 15, UITheme.GOLD)
		draw_line(Vector2(w * 0.12, 26), Vector2(w * 0.88, 26), Color(UITheme.BORDER_HI, 0.35), 1.0)

		var cy: = 76.0
		var lc: = Vector2(w * 0.24, cy)
		var rc: = Vector2(w * 0.76, cy)
		_frame(lc, sig, scol)
		_frame(rc, item, scol)
		for k in 3:
			var ax: float = w * 0.5 - 16.0 + k * 11.0
			var a: float = 0.35 + 0.3 * k
			draw_polyline(PackedVector2Array([Vector2(ax, cy - 8), Vector2(ax + 7, cy), Vector2(ax, cy + 8)]), Color(scol, a), 2.5, true)
		var nw: float = w * 0.46
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(lc.x - nw * 0.5, 130), L.item_name(sig), HORIZONTAL_ALIGNMENT_CENTER, nw, 13, scol.lightened(0.1))
		UITheme.draw_fit(self, UITheme.font_body, Vector2(lc.x - nw * 0.5, 147), L.t("sigil_type", [L.t("rar_" + rkey), L.t("slot_" + str(Items.sigil_def(str(sig.get("sig", ""))).get("slot", "")))]), HORIZONTAL_ALIGNMENT_CENTER, nw, 11, UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(rc.x - nw * 0.5, 130), L.item_name(item), HORIZONTAL_ALIGNMENT_CENTER, nw, 13, icol.lightened(0.1))
		UITheme.draw_fit(self, UITheme.font_body, Vector2(rc.x - nw * 0.5, 147), L.t("sigil_becomes", [L.t("rar_" + rkey)]), HORIZONTAL_ALIGNMENT_CENTER, nw, 11, scol)
		var y: = 162.0
		if old_sig != "":
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(8, y + 16), L.t("sigil_ask_replace", [L.x(Items.sigil_name(old_sig))]), HORIZONTAL_ALIGNMENT_CENTER, w - 16, 12, UITheme.BAD)
			y += 30.0

		var box: = Rect2(Vector2(10, y), Vector2(w - 20, 52))
		draw_style_box(UITheme.box(Color(0.28, 0.07, 0.06, 0.55), Color(UITheme.BAD, 0.7), 1, 6), box)
		var lk: = box.position + Vector2(24, 26)
		draw_arc(lk + Vector2(0, -4), 6.0, PI, TAU, 14, Color("ffb3a6"), 2.4, true)
		draw_style_box(UITheme.box(Color("ffb3a6"), Color("ffb3a6"), 0, 2), Rect2(lk + Vector2(-9, -4), Vector2(18, 13)))
		draw_rect(Rect2(lk + Vector2(-1, 0), Vector2(2, 5)), Color(0.28, 0.07, 0.06))
		UITheme.draw_fit(self, UITheme.font_bold, box.position + Vector2(46, 21), L.t("sigil_lock_t"), HORIZONTAL_ALIGNMENT_LEFT, box.size.x - 56, 13, Color("ffcfc6"))
		UITheme.draw_fit(self, UITheme.font_body, box.position + Vector2(46, 39), L.t("sigil_lock_d"), HORIZONTAL_ALIGNMENT_LEFT, box.size.x - 56, 11, Color(UITheme.TEXT, 0.85))

		var f: Font = UITheme.font_body
		draw_multiline_string(f, Vector2(14, box.end.y + 22), L.t("sigil_breaker_note"), HORIZONTAL_ALIGNMENT_CENTER, w - 28, 11, 3, Color(UITheme.TEXT_DIM, 0.9))


class ClaimPic:
	extends Control
	var tex: Texture2D
	var glow: = Color(0, 0, 0, 0)
	var socket: = false
	var fc: = UITheme.SUP_TEAL

	func _draw() -> void :
		var c: Vector2 = size * 0.5
		var s: float = minf(size.x, size.y)
		if glow.a > 0.0:
			UiFx.glow_at(self, c, s * 0.75, glow)
		if socket:
			var box: = Vector2(s, s)
			draw_set_transform(c - box * 0.5)
			UITheme.draw_stone_socket(self, box, fc)
			draw_set_transform(Vector2.ZERO)
			if tex != null:
				var p: float = s * 0.27
				draw_texture_rect(tex, Rect2(c - box * 0.5 + Vector2(p, p), box - Vector2(p, p) * 2.0), false)
			draw_rect(Rect2(c - box * 0.5 + Vector2(1.5, 1.5), box - Vector2(3, 3)), fc, false, 1.5)
			return
		if tex != null:
			draw_texture_rect(tex, Rect2(c - Vector2(s, s) * 0.42, Vector2(s, s) * 0.84), false)


class ClaimLock:
	extends Control

	func _draw() -> void :
		var o: = Vector2(size.x * 0.5 - 6.0, size.y * 0.5 - 7.0)
		draw_arc(o + Vector2(6, 6), 4.0, PI, TAU, 12, Color.BLACK, 4.0)
		draw_arc(o + Vector2(6, 6), 4.0, PI, TAU, 12, Color("ff9a8a"), 2.0)
		draw_rect(Rect2(o + Vector2(0, 5), Vector2(12, 9)), Color.BLACK)
		draw_rect(Rect2(o + Vector2(1, 6), Vector2(10, 7)), Color("ff9a8a"))
		draw_rect(Rect2(o + Vector2(5.5, 8), Vector2(1, 3)), Color.BLACK)


func _claim_label(text: String, fsize: int, col: Color, bold: bool = false) -> Label:
	var l: = UITheme.label(text, fsize, col, bold)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(300, 0)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


func _claim_card(item: Dictionary) -> Control:
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 3)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var col: Color = UITheme.item_color(item)
	var pet: bool = Items.is_minion(item)
	var sup: bool = Items.is_stone(item) and Items.is_support(item)
	var pouch: bool = Items.is_pouch(item)
	var mid: String = str(item.get("mn", ""))
	var have: int = sim.pet_stars(mid) if pet else 0
	var title_key: String = "claim_title_pouch"
	var uprint: bool = Items.is_uprint(item)
	if uprint:
		title_key = "claim_title_uprint"
	elif pet:
		title_key = "claim_title_star" if have > 0 else "claim_title_pet"
	elif Items.is_stone(item):
		title_key = "claim_title_sup" if sup else "stone_redeem"
	box.add_child(_claim_label(L.t(title_key).to_upper(), 15, UITheme.GOLD, true))

	if pet and MinionData.MINIONS.has(mid):
		var mv: = MobView.new()
		mv.mob = mid
		mv.owned = true
		mv.live = true
		mv.glow = Color(col, 0.55)
		mv.custom_minimum_size = Vector2(96, 64)
		mv.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		mv.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(mv)
	else:
		var pic: = ClaimPic.new()
		pic.name = "ClaimPic"
		pic.tex = Art.icon(item)
		pic.socket = sup
		pic.fc = UITheme.UBER_RARE if Items.is_uprint(item) or Items.is_uber_key(item) else (UITheme.ULT if Items.is_ultimate(item) else UITheme.SUP_TEAL)
		pic.glow = Color((pic.fc if sup else col), 0.35)
		pic.custom_minimum_size = Vector2(0, 58)
		pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(pic)
	box.add_child(_claim_label(L.item_name(item), 16, col, true))
	var kind: = ""
	if pet:
		kind = L.t("minion_type", [pet_rar_name(mid)])
	elif sup:
		kind = "%s  ·  %s" % [L.t("stone_support_ult" if Items.is_ultimate(item) else "stone_support"), L.support_req(str(item["sg"]))]
	elif uprint:
		kind = L.t("uprint_type", [L.t("slot_" + str(Items.pouch_info(item)["urp"]))])
	elif pouch:
		kind = L.t("pouch_type", [L.rar_name(item)])
	if kind != "":
		box.add_child(_claim_label(kind, 12, UITheme.TEXT_DIM))

	var mp: = PanelContainer.new()
	mp.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mp.add_theme_stylebox_override("panel", UITheme.box(Color(0, 0, 0, 0.35), Color(UITheme.BORDER, 0.6), 1, 4, 10, 6))
	var mb: = VBoxContainer.new()
	mb.add_theme_constant_override("separation", 2)
	mb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mp.add_child(mb)
	if pet and MinionData.MINIONS.has(mid):
		var d: Dictionary = MinionData.MINIONS[mid]
		var cs: = ClaimStars.new()
		cs.name = "ClaimStars"
		cs.have = have
		cs.after = mini(have + 1, MinionData.max_stars(mid))
		cs.total = MinionData.max_stars(mid)
		cs.custom_minimum_size = Vector2(0, 24)
		cs.mouse_filter = Control.MOUSE_FILTER_IGNORE
		mb.add_child(cs)
		mb.add_child(_claim_label(L.t("claim_new_pet") if have <= 0 else L.t("claim_star_up", [have, have + 1]), 13, UITheme.GREEN if have <= 0 else UITheme.GOLD))
		mb.add_child(_claim_label("%s: %s" % [L.x(str(d["trick"])), L.x(str(d["desc"]))], 12, UITheme.TEXT))
		var vals: Array = []
		for tk: String in d.get("tok", {}):
			var t: Array = d["tok"][tk]
			var nm: String = L.t("pk_" + tk) if L.has("pk_" + tk) else tk.capitalize()
			var v1: String = pet_tok_text(t, Sim.pet_tok_value(mid, tk, t, have + 1))
			vals.append("%s: %s" % [nm, v1] if have <= 0 else "%s: %s → %s" % [nm, pet_tok_text(t, Sim.pet_tok_value(mid, tk, t, have)), v1])
		if not vals.is_empty():
			mb.add_child(_claim_label("   ".join(vals), 12, TIP_BLUE))
		var mls: Array = minion_lines(mid, have + 1)
		if not mls.is_empty():
			mb.add_child(_claim_label("   ".join(mls), 12, TIP_BLUE))
	elif Items.is_stone(item):
		var sg: String = str(item["sg"])
		if sup:
			mb.add_child(_claim_label(L.support_desc(sg, 1, false), 13, UITheme.TEXT))
			var f: String = str(SkillData.SUPPORTS[sg]["for"])
			mb.add_child(_claim_label(L.t("claim_sup_goes", [L.ab(f) if Defs.ABILITIES.has(f) else f]), 12, UITheme.SUP_TEAL))
		else:
			mb.add_child(_claim_label(L.t("ask_stone_redeem", [L.item_name(item)]), 13, UITheme.TEXT))
	elif uprint:
		var upd: Dictionary = Items.pouch_info(item)
		mb.add_child(_claim_label(L.t("uprint_becomes", [L.t("slot_" + str(upd["urp"])), L.t("cls_" + str(sim.st["hero"]["cls"]))]), 13, UITheme.TEXT))
		mb.add_child(_claim_label(L.t("uprint_il", [L.num(Items.uprint_il(int(upd["b"]))), L.num(int(upd["b"]))]), 13, UITheme.UBER_RARE.lightened(0.25)))
		mb.add_child(_claim_label(L.t("uprint_shiny"), 12, UITheme.SHINY))
		mb.add_child(_claim_label(L.t("uprint_fx"), 12, TIP_BLUE))
	elif pouch:
		var pd: Dictionary = Items.pouch_info(item)
		var mat: String = str(pd.get("mat", "small_taz"))
		var row: = HBoxContainer.new()
		row.alignment = BoxContainer.ALIGNMENT_CENTER
		row.add_theme_constant_override("separation", 6)
		row.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var ic: = TextureRect.new()
		ic.texture = Art.tex("icons/ui/gold" if mat == "gold" else "icons/ui/mat_" + mat)
		ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		ic.custom_minimum_size = Vector2(26, 26)
		ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(ic)
		var amt: = UITheme.label("+" + L.num(int(pd.get("n", 0))), 18, UITheme.GOLD, true)
		amt.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(amt)
		var mn: = UITheme.label(L.t("mat_" + mat), 14, UITheme.TEXT)
		mn.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(mn)
		mb.add_child(row)
		var own_n: int = int(sim.st["hero"]["gold"]) if mat == "gold" else sim.mat(mat)
		mb.add_child(_claim_label(L.t("claim_have", [L.num(own_n)]), 12, UITheme.TEXT_DIM))
		var perr: String = sim.pouch_error(item)
		if perr != "":
			mb.add_child(_claim_label(L.t("err_" + perr), 12, UITheme.BAD))
	box.add_child(mp)

	var wp: = PanelContainer.new()
	wp.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wp.add_theme_stylebox_override("panel", UITheme.box(Color(0.35, 0.06, 0.05, 0.45), Color("a8463c"), 1, 4, 8, 5))
	var wr: = HBoxContainer.new()
	wr.add_theme_constant_override("separation", 6)
	wr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var lk: = ClaimLock.new()
	lk.name = "ClaimLock"
	lk.custom_minimum_size = Vector2(16, 18)
	lk.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wr.add_child(lk)
	var wkey: String = "claim_bound_uprint" if uprint else ("claim_bound_pouch" if pouch else ("claim_bound_steam" if Items.steam_tradable(item) else "claim_bound"))
	var wl: = UITheme.label(L.t(wkey), 12, Color("ffc2b8"))
	wl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	wl.custom_minimum_size = Vector2(260, 0)
	wl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	wl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wr.add_child(wl)
	wp.add_child(wr)
	box.add_child(wp)
	return box



func _claim_win(from: String = "inv") -> GameWindow:
	if wins.has(from) and is_open(from) and (wins[from] as GameWindow).logical.y >= 360.0:
		return wins[from]
	if not is_open("inv"):
		open("inv")
	return wins["inv"]



func _claim_here(item: Dictionary, alt: String, on_alt: Callable, from: String) -> bool:
	if Items.is_minion(item):
		_use_minion(item, alt, on_alt, from)
		return true
	if Items.is_pouch(item):
		_open_pouch(item, alt, on_alt, from)
		return true
	if Items.is_sigil(item):
		open_relic(-1, "", int(item["id"]))
		return true
	if Items.is_stone(item) and Items.is_support(item):
		_redeem_stone(item, alt, on_alt, from)
		return true
	return false



func _open_pouch(item: Dictionary, alt: String = "", on_alt: Callable = Callable(), from: String = "inv") -> void :
	if Items.is_uprint(item):

		var ud: = {"a": "uprint_open", "id": int(item["id"])}
		_claim_win(from).ask_card(_claim_card(item), L.t("uprint_open"), L.t("ask_cancel"), func() -> void : _send(ud), L.t(alt) if alt != "" else "", on_alt)
		return
	var err: String = sim.pouch_error(item)
	if err != "" and alt == "":
		Sfx.play("error")
		show_error(err)
		return
	var d: = {"a": "pouch_open", "id": int(item["id"])}
	_claim_win(from).ask_card(_claim_card(item), L.t("pouch_open"), L.t("ask_cancel"), func() -> void :
		if sim.pouch_error(item) != "":
			Sfx.play("error")
			show_error(sim.pouch_error(item))
			return
		_send(d), L.t(alt) if alt != "" else "", on_alt)


func _use_minion(item: Dictionary, alt: String = "", on_alt: Callable = Callable(), from: String = "inv") -> void :
	var mid: String = str(item["mn"])
	var d: = {"a": "minion_use", "id": int(item["id"])}
	if sim.pet_stars(mid) >= MinionData.max_stars(mid):
		if alt != "" and on_alt.is_valid():
			on_alt.call()
			return
		Sfx.play("error")
		show_error("minion_ult_have" if MinionData.is_ult(mid) else "minion_max")
		return
	var ok: String = L.t("claim_star_btn") if sim.pet_stars(mid) > 0 else L.t("min_claim")
	_claim_win(from).ask_card(_claim_card(item), ok, L.t("ask_cancel"), func() -> void : _send(d), L.t(alt) if alt != "" else "", on_alt)



func _redeem_stone(item: Dictionary, alt: String = "", on_alt: Callable = Callable(), from: String = "inv") -> void :
	var d: = {"a": "stone_redeem", "id": int(item["id"])}
	if Items.is_support(item) and sim.support_owned(str(item["sg"])):

		if alt != "" and on_alt.is_valid():
			on_alt.call()
			return
		Sfx.play("error")
		show_error("stone_have_sup")
		return
	if not Items.is_support(item):
		_claim_win(from).ask(L.t("ask_stone_redeem", [L.item_name(item)]), L.t("stone_redeem"), L.t("ask_cancel"), func() -> void : _send(d))
		return
	_claim_win(from).ask_card(_claim_card(item), L.t("stone_redeem"), L.t("ask_cancel"), func() -> void : _send(d), L.t(alt) if alt != "" else "", on_alt)


const RING_SLOTS: Array[String] = ["ring", "ring2"]





func _equip_item(it: Dictionary) -> void :
	if str(it.get("slot", "")) == "ring" and Items.equip_error(it, str(sim.st["hero"]["cls"]), int(sim.st["hero"]["lvl"])) == "":
		var eq: Dictionary = sim.st["hero"]["equip"]
		if RING_SLOTS.any( func(rs: String) -> bool: return eq.get(rs) != null):
			_ring_pick = int(it["id"])
			_sel_id = int(it["id"])
			_sel_equip = ""
			_pick_on = false
			Sfx.play("click")
			refresh()
			return
	_ring_pick = -1
	_send({"a": "equip", "id": int(it["id"])})



func _ring_to(id: int, to: String) -> void :
	_ring_pick = -1
	var it: Variant = null
	for x: Dictionary in sim.st["inv"]:
		if int(x["id"]) == id:
			it = x
	if it == null or str(it.get("slot", "")) != "ring":
		Sfx.play("error")
		refresh()
		return
	_sel_id = -1
	_send({"a": "equip", "id": id, "to": to})



func _place_rune(item: Dictionary, slot: int) -> void :
	var err: String = sim.bless_error(item, slot)
	if err != "":
		Sfx.play("error")
		show_error(err)
		return
	var d: = {"a": "equip", "id": int(item["id"]), "to": slot}
	_pick_on = false
	_sel_id = -1
	_send(d)


func _on_slot_clicked(s: ItemSlot, button: int, double: bool) -> void :
	if _gem_arm != "":

		if button == MOUSE_BUTTON_LEFT and s.item != null and (s.ctx == "inv" or s.ctx == "equip"):
			_gem_into(int(s.item["id"]), _gem_arm)
		else:
			_gem_arm = ""
			_refresh_gem_bar()
		return
	if _ring_pick >= 0:

		if button == MOUSE_BUTTON_LEFT and s.equip_slot in RING_SLOTS:
			_ring_to(_ring_pick, s.equip_slot)
			return
		_ring_pick = -1
		if s.equip_slot != "" or s.item == null:
			refresh()
			return
	if s.item == null:
		return
	var it: Dictionary = s.item
	if _multi_on and s.ctx == "inv" and s.equip_slot == "" and button == MOUSE_BUTTON_LEFT:
		_multi_toggle(it)
		return
	if s.equip_slot != "":
		if button == MOUSE_BUTTON_LEFT:
			_pick_on = false
			_sel_bless = -1
			if double:
				_send({"a": "unequip", "slot": s.equip_slot})
			else:
				_sel_equip = s.equip_slot
				_sel_id = -1
		refresh()
		if button == MOUSE_BUTTON_LEFT and not double:
			_show_item_actions(s)
		return
	if button == MOUSE_BUTTON_LEFT:
		_sel_bless = -1
		if Items.is_bless(it):

			_sel_id = int(it["id"])
			_sel_equip = ""
			_pick_on = true
		elif Items.is_stone(it):

			_sel_id = int(it["id"])
			_sel_equip = ""
			_pick_on = false
			_redeem_stone(it)
		elif Items.is_minion(it):


			_sel_id = int(it["id"])
			_sel_equip = ""
			_pick_on = false
			if double:
				_use_minion(it)
		elif Items.is_pouch(it):
			_sel_id = int(it["id"])
			_sel_equip = ""
			_pick_on = false
			if double:
				_open_pouch(it)
		elif double:
			_pick_on = false
			_equip_item(it)
		else:
			_pick_on = false
			_sel_id = int(it["id"])
			_sel_equip = ""
	refresh()
	if button == MOUSE_BUTTON_LEFT and not double and s.ctx == "inv" and not Items.is_stone(it):
		_show_item_actions(s)


func _selected_item() -> Variant:
	if sim == null:
		return null
	if _sel_bless >= 0:
		return sim.bless_at(_sel_bless)
	if _sel_equip != "":
		return sim.st["hero"]["equip"].get(_sel_equip)
	if _sel_id >= 0:
		for it: Dictionary in sim.st["inv"]:
			if int(it["id"]) == _sel_id:
				return it
	return null


func _refresh_inventory() -> void :
	_pouch_btn.set_pressed_no_signal(is_open("pouch"))
	var h: Dictionary = sim.st["hero"]
	var inv: Array = sim.st["inv"]
	var cap: int = sim.inv_cap()
	var cls: String = h["cls"]
	_layout_inventory((cap + 9) / 10)
	if _selected_item() == null:
		_sel_id = -1
		_sel_equip = ""
		_sel_bless = -1
	_inv_stage.set_class(cls, Profile.skin_of(sim.st))
	for fig: Node in _inv_char.get_children():
		if fig is Actor and not fig.is_queued_for_deletion() and Defs.CLASSES.has(str(_inv_char_cls)):
			fig.rescale(_hero_fig_scale(str(_inv_char_cls)))
			fig.set_weapon(Actor.UNARMED)
			Art.snap(fig)
	var inv_key: String = Profile.sprite_key(cls, Profile.skin_of(sim.st))
	if _inv_char_cls != cls or _inv_char_key != inv_key:
		_inv_char_cls = cls
		_inv_char_key = inv_key
		for c in _inv_char.get_children():
			c.queue_free()
		var a: = Actor.new()
		_inv_char.add_child(a)

		a.setup(inv_key, false, _hero_fig_scale(cls))
		a.freeze()
		a.set_weapon(Actor.UNARMED)
		Art.snap.call_deferred(a)

		for slot: String in Defs.EQUIP_SLOTS:
			var kind: String = Defs.item_slot(slot)
			if kind == "weapon":
				_eq_slots[slot].ghost = Art.tex("icons/w/%s_1" % str(Defs.CLASSES[cls]["weapons"][0]))
			else:
				var per_class: Dictionary = Defs.GEAR_ICONS[kind]
				_eq_slots[slot].ghost = Art.tex("icons/g/" + str((per_class[cls] if per_class.has(cls) else per_class["any"])[0]))
			_eq_slots[slot].queue_redraw()
	for slot: String in Defs.EQUIP_SLOTS:
		var s: ItemSlot = _eq_slots[slot]
		s.placeholder = L.t("slot_" + Defs.item_slot(slot))
		s.set_item(h["equip"].get(slot), _sel_equip == slot)
		if _ring_pick >= 0 and not inv.any( func(x: Dictionary) -> bool: return int(x["id"]) == _ring_pick):
			_ring_pick = -1
		s.target_n = "1" if slot == "ring" else ("2" if slot == "ring2" else "")
		s.set_target(_ring_pick >= 0 and slot in RING_SLOTS)
		s.set_dim(_ring_pick >= 0 and not (slot in RING_SLOTS))
	_update_better()
	for n in _inv_slots.size():
		var it: Variant = inv[n] if n < inv.size() else null
		var blocked: bool = it != null and Items.equip_error(it, str(h["cls"]), int(h["lvl"])) != ""
		if _multi_on:

			_inv_slots[n].set_item(it, false, it != null and not _multi_ok(it), n >= cap)
			_inv_slots[n].set_picked(0 if it == null or not _multi_ok(it) else (2 if _multi.has(int(it["id"])) else 1))
		else:
			_inv_slots[n].set_item(it, it != null and int(it["id"]) == _sel_id, blocked, n >= cap)
			_inv_slots[n].set_picked(0)
	_refresh_multi()
	_best_btn.disabled = _better.is_empty()
	_best_btn.queue_redraw()
	_refresh_bless_row()
	_refresh_pick()
	_inv_count.text = L.t("inv_count", [inv.size(), cap])
	_inv_count.add_theme_color_override("font_color", UITheme.BAD if inv.size() >= cap else UITheme.TEXT_DIM)
	_bag_title.text = L.t("bag_title").to_upper()
	_bag_title.visible = _selected_item() == null
	_inv_gold.text = L.short(int(h["gold"])) if int(h["gold"]) >= 1000000 else L.num(int(h["gold"]))
	_inv_flame.text = L.num(sim.mat(Defs.TH_CUR2_MAT))
	for mid: String in Defs.ALL_MATS:
		_mat_cells[mid].set_count(sim.mat(mid))
		_mat_cells[mid].tooltip_text = L.t("mat_%s_tip" % mid).get_slice("\n", 0) if L.has("mat_%s_tip" % mid) else L.t("mat_" + mid)
	var k_n: int = sim.keys()
	_mat_cells["keys"].col = UITheme.DIFF[sim.difficulty()]
	_mat_cells["keys"].set_count(k_n)
	_mat_cells["keys"].tooltip_text = L.t("tip_keys")
	_refresh_gem_bar()

	var hs: Dictionary = sim.hs
	var who: String = str(h.get("name", "")) if str(h.get("name", "")) != "" else L.t("cls_" + cls)
	var banner: String = who + "  ·  " + (L.t("lvl_paragon", [int(h["lvl"]), sim.paragon_level()]) if int(h["lvl"]) >= Defs.MAX_LEVEL else L.t("lvl_short", [int(h["lvl"])]))
	if banner != _inv_banner_text:
		_inv_banner_text = banner
		_inv_banner.queue_redraw()
	_inv_name.text = str(h.get("name", "")) if str(h.get("name", "")) != "" else L.t("cls_" + cls)
	var sk: Array = [L.t("inv_health"), L.t("inv_attack"), L.t("inv_toughness"), L.t("inv_recovery"), L.t("attr_" + str(Defs.CLASSES[cls]["primary"]))]
	var sv: Array = [L.short(int(hs["max_hp"])), L.short(int(hs["dps10"]) / 10), L.short(sim.toughness(hs)), L.short(int(hs["regen"])), L.num(int(hs["primary"]))]
	for i in 5:
		_inv_stat_k[i].text = str(sk[i]).to_upper()
		_inv_stat_v[i].text = str(sv[i])
	_refresh_detail()




func _refresh_gem_bar() -> void :
	if _gem_bar == null or sim == null:
		return
	var have: Array = []
	for t: String in GemData.TYPES:
		for tier in range(GemData.TIERS, 0, -1):
			var gid: = "%s%d" % [t, tier]
			if sim.gem_count(gid) > 0:
				have.append(gid)
	if _gem_arm != "" and sim.gem_count(_gem_arm) <= 0:
		_gem_arm = ""
	var free_n: = 0
	var targets: Array = sim.st["inv"] + sim.st["hero"]["equip"].values()
	for it: Variant in targets:
		if it != null and Items.free_socket(it) >= 0:
			free_n += 1
	var sig: = "%s|%s|%d|%s" % [str(have), _gem_arm, free_n, str(have.map( func(g: String) -> int: return sim.gem_count(g)))]
	if sig != _gem_sig:
		_gem_sig = sig
		for gc: PouchGem in _pouch_cells:
			gc.count = sim.gem_count(gc.gem)
			gc.armed = gc.gem == _gem_arm
			gc.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if gc.count > 0 else Control.CURSOR_ARROW
			gc.tooltip_text = "" if gc.count <= 0 else "%s  ×%d\n%s: %s\n%s: %s\n%s: %s\n\n%s" % [L.gem(gc.gem), gc.count, 
				L.t("gem_in_weapon"), L.gem_line(gc.gem, "weapon"), L.t("gem_in_armor"), L.gem_line(gc.gem, "helm"), 
				L.t("gem_in_acc"), L.gem_line(gc.gem, "ring"), L.t("gem_pouch_tip")]
			gc.queue_redraw()
		_gem_hint.visible = have.is_empty() or _gem_arm != ""
		if have.is_empty():
			_gem_hint.text = L.t("gem_pouch_empty")
		elif _gem_arm != "":
			_gem_hint.text = L.t("gem_pouch_armed") if free_n > 0 else L.t("gem_pouch_nofree")
	for s: ItemSlot in _inv_slots + _eq_slots.values():
		var ok: bool = _gem_arm != "" and s.item != null and Items.free_socket(s.item) >= 0 and not Items.corrupted(s.item)
		if ok != s.gem_ok:
			s.gem_ok = ok
			s.set_process(ok or (s.item != null and UITheme.item_tier(s.item) >= Defs.Rarity.LEGENDARY))
			s.queue_redraw()


func _on_gem_picked(id: String) -> void :
	_gem_arm = "" if _gem_arm == id else id
	Sfx.play("click")
	_refresh_gem_bar()



func _gem_into(item_id: int, gem: String) -> void :
	var it: Variant = sim.find_item(item_id)
	if it == null:
		return
	if Items.sockets(it).is_empty():
		show_error("gem_no_sockets")
		return
	if Items.free_socket(it) < 0:
		show_error("no_socket")
		return
	_send({"a": "gem_set", "id": item_id, "gem": gem})
	if sim.gem_count(gem) <= 0:
		_gem_arm = ""
	_refresh_gem_bar()




func _refresh_detail() -> void :
	if sim == null or not is_open("inv"):
		return
	var it: Variant = _selected_item()
	var worn: String = sim.equip_slot_of(it) if it != null and _sel_bless < 0 else ""
	var is_eq: bool = worn != ""


	var cost_sig: String = (str(int(sim.st["hero"]["gold"]) / 50) + str(sim.st["mats"])) if (it != null and it.get("aby", false)) else ""
	var sig: = "none" if it == null else "%d/%d/%s/%s/%d/%d/%d" % [int(it["id"]), int(it.get("up", 0)), str(it.get("lock", false)), str(is_eq), int(sim.st["hero"]["lvl"]), int(it.get("seals", 0)), _sel_bless] + cost_sig + str(it.get("soc", "")) + str(sim.st["minions"].size()) + "/r%d" % _ring_pick
	if _seal_box != null and _seal_box.visible and (it == null or int(it["id"]) != _seal_id or int(it.get("seals", 0)) <= 0):
		_seal_box.hide()
	if sig == _detail_sig:
		return
	_detail_sig = sig
	for c in _detail.get_children():
		_detail.remove_child(c)
		c.queue_free()
	if it == null:
		_hide_item_actions()
		var hint: = UITheme.label("", 12, UITheme.TEXT_DIM)
		hint.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		hint.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		hint.clip_text = true
		_detail.add_child(hint)
		return


	if _sel_bless < 0 and _ring_pick < 0:
		return
	var item: Dictionary = it
	var hero: Dictionary = sim.st["hero"]
	var name_l: = UITheme.label(L.item_name(item), 14, UITheme.item_color(item))
	name_l.add_theme_font_override("font", UITheme.font_bold)
	name_l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	name_l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	name_l.clip_text = true
	_detail.add_child(name_l)
	if item.get("aby", false) and int(item.get("seals", 0)) > 0:
		var seal_b: = _detail_btn(L.t("seal_btn", [int(item["seals"])]))
		seal_b.add_theme_color_override("font_color", UITheme.ABYSSAL)
		seal_b.set_meta("seal", true)
		var seal_item: int = int(item["id"])
		seal_b.pressed.connect( func() -> void : _show_seals(seal_item))
	if is_eq and Items.is_kon(item):

		var k_slot: String = worn
		var kue: = _detail_btn(L.t("unequip"))
		kue.pressed.connect( func() -> void : _send({"a": "unequip", "slot": k_slot}))
	elif is_eq:

		var up: int = int(item.get("up", 0))
		var ub: = _detail_btn(L.t("upgrade_max") if up >= Defs.MAX_UPGRADE else L.t("upgrade_at_smith"))
		ub.disabled = up >= Defs.MAX_UPGRADE
		ub.tooltip_text = ""
		var up_id: int = int(item["id"])
		ub.pressed.connect( func() -> void :
			_smith_id = up_id
			_smith_msg = ""
			_cr_tab = "upgrade"
			open("smith"))

		if Items.max_sockets(item) > 0 or not Items.sockets(item).is_empty():
			var gb: = _detail_btn(L.t("gems_btn"))
			gb.tooltip_text = ""
			gb.set_meta("gems", true)
			gb.pressed.connect( func() -> void : open_gem("socket", up_id))
		var slot_name: String = worn
		var ue: = _detail_btn(L.t("unequip"))
		ue.pressed.connect( func() -> void : _send({"a": "unequip", "slot": slot_name}))
	elif _sel_bless >= 0:

		var b_slot: int = _sel_bless
		var tb: = _detail_btn(L.t("bless_remove"))
		tb.pressed.connect( func() -> void :
			_sel_bless = -1
			_send({"a": "bless_unequip", "slot": b_slot}))
	elif Items.is_bless(item):

		var bid: int = item["id"]
		var pb: = _detail_btn(L.t("bless_choose"))
		pb.tooltip_text = ""
		pb.pressed.connect( func() -> void :
			_pick_on = true
			refresh())
		var sb2: = _detail_btn(L.t("sell", [sim.sell_price(item)]))
		sb2.disabled = item.get("lock", false)
		sb2.pressed.connect( func() -> void :
			var cur: Variant = _selected_item()
			if cur != null:
				_sell(cur))
		var lb3: = _detail_btn(L.t("unlock") if item.get("lock", false) else L.t("lock"))
		lb3.pressed.connect( func() -> void : _send({"a": "lock", "id": bid}))
	elif Items.is_pouch(item):
		var po_id: int = item["id"]
		var pe: String = sim.pouch_error(item)
		var ob: = _detail_btn(L.t("uprint_open") if Items.is_uprint(item) else L.t("pouch_open"))
		ob.disabled = pe != "" or item.get("lock", false)
		ob.tooltip_text = L.t("err_" + pe) if pe != "" else ""
		ob.pressed.connect( func() -> void :
			var cur: Variant = _selected_item()
			if cur != null:
				_open_pouch(cur))
		var plb: = _detail_btn(L.t("unlock") if item.get("lock", false) else L.t("lock"))
		plb.pressed.connect( func() -> void : _send({"a": "lock", "id": po_id}))
	elif Items.is_minion(item):

		var m_id: int = item["id"]
		var pst: int = sim.pet_stars(str(item["mn"]))
		var known: bool = pst >= MinionData.max_stars(str(item["mn"]))
		var ub2: = _detail_btn(L.t("min_maxed") if known else L.t("min_claim"))
		ub2.disabled = known
		ub2.tooltip_text = (L.t("err_minion_ult_have") if MinionData.is_ult(str(item["mn"])) else L.t("err_minion_max")) if known else ""
		ub2.pressed.connect( func() -> void :
			var cur: Variant = _selected_item()
			if cur != null:
				_use_minion(cur))
		var sb3: = _detail_btn(L.t("sell", [sim.sell_price(item)]))
		sb3.disabled = item.get("lock", false)
		sb3.pressed.connect( func() -> void :
			var cur: Variant = _selected_item()
			if cur != null:
				_sell(cur))
		var lb4: = _detail_btn(L.t("unlock") if item.get("lock", false) else L.t("lock"))
		lb4.pressed.connect( func() -> void : _send({"a": "lock", "id": m_id}))
	else:
		var id: int = item["id"]
		var picking: bool = _ring_pick == id
		var eb: = _detail_btn(L.t("ring_pick") if picking else L.t("equip"))
		eb.disabled = Items.equip_error(item, str(hero["cls"]), int(hero["lvl"])) != ""
		if picking:
			eb.tooltip_text = ""
		eb.pressed.connect( func() -> void :
			var cur: Variant = _selected_item()
			if _ring_pick >= 0:
				_ring_pick = -1
				refresh()
			elif cur != null:
				_equip_item(cur))
		var sb: = _detail_btn(L.t("sell", [sim.sell_price(item)]))
		sb.disabled = item.get("lock", false)
		sb.pressed.connect( func() -> void : _sell(item))
		if item.get("aby", false) or Items.is_kon(item):

			var lb2: = _detail_btn(L.t("unlock") if item.get("lock", false) else L.t("lock"))
			lb2.pressed.connect( func() -> void : _send({"a": "lock", "id": id}))
			return
		var vb: = _detail_btn(L.t("salvage"))
		vb.disabled = item.get("lock", false)
		vb.tooltip_text = L.t("salvage_tip", [mats_text(sim.salvage_yield(item))])
		vb.pressed.connect( func() -> void : _salvage(item))
		var lb: = _detail_btn(L.t("unlock") if item.get("lock", false) else L.t("lock"))
		lb.pressed.connect( func() -> void : _send({"a": "lock", "id": id}))






var _act: ActMenu



func _show_item_actions(s: ItemSlot) -> void :
	if sim == null or s.item == null:
		return
	var item: Dictionary = s.item
	var hero: Dictionary = sim.st["hero"]
	var id: int = int(item["id"])
	var locked: bool = item.get("lock", false)
	var acts: Array = []
	if s.ctx == "equip":
		var slot_name: String = s.equip_slot
		if item.get("aby", false) and int(item.get("seals", 0)) > 0:
			acts.append(["icons/ui/seal", L.t("seal_act"), str(int(item["seals"])) + " / " + str(Defs.ABYSSAL_SEALS), true, func() -> void : _show_seals(id), L.t("seal_act_tip")])
		acts.append(["icons/ui/hud_inv", L.t("unequip"), "", true, func() -> void : _send({"a": "unequip", "slot": slot_name}), ""])
		if not Items.is_kon(item):
			acts.append(["icons/ui/anvil", L.t("act_craft"), "E", can_craft_here(item, "equip"), func() -> void : craft_open_item(item), ""])
			if Items.max_sockets(item) > 0 or not Items.sockets(item).is_empty():
				acts.append(["icons/gems/ruby3", L.t("gems_btn"), "", true, func() -> void : open_gem("socket", id), ""])
		acts.append(["lock", L.t("unlock") if locked else L.t("lock"), "L", true, func() -> void : _send({"a": "lock", "id": id}), ""])
	elif Items.is_bless(item):
		acts.append(["icons/bless/kindling", L.t("bless_choose"), "", true, func() -> void :
			_pick_on = true
			refresh(), ""])
		acts.append(["icons/ui/loot_chest", L.t("act_stash"), "", sim.stash_room(item), func() -> void : _stash_item(id), ""])
		acts.append(["icons/ui/gold", L.t("act_sell"), L.short(sim.sell_price(item)), not locked, func() -> void : _sell(item), ""])
		acts.append(["lock", L.t("unlock") if locked else L.t("lock"), "L", true, func() -> void : _send({"a": "lock", "id": id}), ""])
	elif Items.is_pouch(item):
		var pd: Dictionary = Items.pouch_info(item)
		var perr: String = sim.pouch_error(item)
		if Items.is_uprint(item):
			acts.append(["icons/ui/pouch_uber_key", L.t("uprint_open"), "", not locked, func() -> void : _open_pouch(item), L.t("act_locked_tip") if locked else ""])
		else:
			acts.append(["icons/ui/gold" if str(pd.get("mat", "")) == "gold" else "icons/ui/mat_" + str(pd.get("mat", "small_taz")), L.t("pouch_open"), "+" + L.short(int(pd.get("n", 0))), perr == "" and not locked, func() -> void : _open_pouch(item), 
				L.t("err_" + perr) if perr != "" else (L.t("act_locked_tip") if locked else "")])
		acts.append(["icons/ui/loot_chest", L.t("act_stash"), "", sim.stash_room(item), func() -> void : _stash_item(id), ""])
		acts.append(["lock", L.t("unlock") if locked else L.t("lock"), "L", true, func() -> void : _send({"a": "lock", "id": id}), ""])
	elif Items.is_sigil(item):

		acts.append(["icons/ui/sigil_legendary", L.t("sigil_btn"), "", sim.reliquary_open(), func() -> void : open_relic(-1, "", id), ""])
		acts.append(["icons/ui/loot_chest", L.t("act_stash"), "", sim.stash_room(item), func() -> void : _stash_item(id), ""])
		acts.append(["icons/ui/gold", L.t("act_sell"), L.short(sim.sell_price(item)), not locked, func() -> void : _sell(item), L.t("act_locked_tip") if locked else ""])
		acts.append(["lock", L.t("unlock") if locked else L.t("lock"), "L", true, func() -> void : _send({"a": "lock", "id": id}), ""])
	elif Items.is_minion(item):
		var known: bool = sim.pet_stars(str(item["mn"])) >= MinionData.max_stars(str(item["mn"]))
		acts.append(["icons/ui/hud_minion", L.t("min_claim"), "", not known, func() -> void : _use_minion(item), ""])
		acts.append(["icons/ui/loot_chest", L.t("act_stash"), "", sim.stash_room(item), func() -> void : _stash_item(id), ""])
		acts.append(["icons/ui/gold", L.t("act_sell"), L.short(sim.sell_price(item)), not locked, func() -> void : _sell(item), ""])
		acts.append(["lock", L.t("unlock") if locked else L.t("lock"), "L", true, func() -> void : _send({"a": "lock", "id": id}), ""])
	else:
		if item.get("aby", false) and int(item.get("seals", 0)) > 0:
			acts.append(["icons/ui/seal", L.t("seal_act"), str(int(item["seals"])) + " / " + str(Defs.ABYSSAL_SEALS), true, func() -> void : _show_seals(id), L.t("seal_act_tip")])
		var err: String = Items.equip_error(item, str(hero["cls"]), int(hero["lvl"]))
		acts.append(["icons/ui/hud_inv", L.t("equip"), "", err == "", func() -> void : _equip_item(item), L.t("err_" + err) if err != "" and L.has("err_" + err) else ""])
		if not Items.is_kon(item):
			acts.append(["icons/ui/anvil", L.t("act_craft"), "E", can_craft_here(item, "inv"), func() -> void : craft_open_item(item), ""])
		acts.append(["icons/ui/loot_chest", L.t("act_stash"), "", sim.stash_room(item), func() -> void : _stash_item(id), ""])
		acts.append(["icons/ui/gold", L.t("act_sell"), L.short(sim.sell_price(item)), not locked, func() -> void : _sell(item), L.t("act_locked_tip") if locked else ""])
		if not (item.get("aby", false) or Items.is_kon(item)):
			acts.append(["icons/ui/mat_iron", L.t("salvage"), "Z", not locked, func() -> void : _salvage(item), L.t("act_locked_tip") if locked else ""])
		acts.append(["lock", L.t("unlock") if locked else L.t("lock"), "L", true, func() -> void : _send({"a": "lock", "id": id}), ""])
	var page: Control = _pages["inv"]
	if _act == null:
		_act = ActMenu.new()
		_act.z_index = 30
		_act.closed.connect( func() -> void : pass)
		_act.visibility_changed.connect( func() -> void :
			if not _act.visible:
				ItemSlot.tips_off = false
				ItemSlot.focus_id = -1
				_focus_redraw())
		page.add_child(_act)
	_act.build(L.item_name(item), UITheme.item_color(item), acts)
	ItemSlot.tips_off = true
	ItemSlot.focus_id = id
	_focus_redraw()
	_close_tooltips()

	var w: float = _act.size.x
	var h: float = _act.size.y
	var x: float = s.position.x + s.size.x + 4.0
	if x + w > page.size.x:
		x = s.position.x - w - 4.0
	var y: float = clampf(s.position.y - 4.0, 0.0, maxf(0.0, page.size.y - h))
	_act.position = Vector2(x, y)
	_act.show()



func _close_tooltips() -> void :
	var vp: Viewport = get_viewport()
	if vp == null:
		return
	for sw: Window in vp.get_embedded_subwindows():
		if not sw.visible or sw is GameWindow or not (sw is PopupPanel):
			continue
		var tip: bool = sw.theme_type_variation == &"TooltipPanel"
		for c: Node in sw.get_children():
			if c is Label and (c as Label).theme_type_variation == &"TooltipLabel":
				tip = true
		if tip or sw.get_child_count() > 0 and sw.get_child(0) is PanelContainer:
			sw.hide()


func _focus_redraw() -> void :
	for sl: Variant in _inv_slots + _eq_slots.values():
		var isl: ItemSlot = sl
		isl.queue_redraw()
		isl._ov.queue_redraw()


func _hide_item_actions() -> void :
	if _act != null and _act.visible:
		_act.hide()



class StashTab:
	extends Button
	signal rename_asked
	var page: = 0
	var charms: = false
	var nm: = ""
	var fallback: = ""
	var used: = 0
	var cap: = 40
	var locked: = false
	var kind: = "gear"
	var price: = 0
	var hits: = 0
	var fresh: = 0
	var drop_fn: Callable
	var drop_hot: = false

	func _can_drop_data(_at: Vector2, data: Variant) -> bool:
		var ok: bool = kind == "gear" and not locked and drop_fn.is_valid() and typeof(data) == TYPE_DICTIONARY and data.has("item_id")
		if ok != drop_hot:
			drop_hot = ok
			queue_redraw()
		return ok

	func _drop_data(_at: Vector2, data: Variant) -> void :
		drop_hot = false
		queue_redraw()
		drop_fn.call(int(data["item_id"]))

	func _notification(what: int) -> void :
		if what == NOTIFICATION_DRAG_END and drop_hot:
			drop_hot = false
			queue_redraw()

	func _init() -> void :
		toggle_mode = true
		focus_mode = Control.FOCUS_NONE
		flat = true
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)
		toggled.connect( func(_on: bool) -> void : queue_redraw())
		gui_input.connect( func(ev: InputEvent) -> void :
			if kind == "gear" and ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT and ev.double_click:
				rename_asked.emit())

	func set_hits(n: int) -> void :
		if n != hits:
			hits = n
			queue_redraw()

	func set_info(n: String, fb: String, u: int, c: int) -> void :
		if n != nm or fb != fallback or u != used or c != cap:
			nm = n
			fallback = fb
			used = u
			cap = c
			queue_redraw()

	func _draw() -> void :
		var on: = button_pressed or drop_hot
		var hot: = is_hovered() or drop_hot
		var r: = Rect2(Vector2.ZERO, size)
		var accent: Color = Color("b58cff") if kind == "charm" else (Color("ffb45a") if kind == "sigil" else (Color("8fd46a") if kind == "pouch" else UITheme.GOLD))
		if on:
			var t0: = UiFx.dark(accent, 0.28)
			var t1: = UiFx.dark(accent, 0.12)
			UITheme.polyc(self, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), size, Vector2(0, size.y)]), PackedColorArray([t0, t1, t1, t0]))
			draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(accent, 0.7), false, 1.0)
			draw_rect(Rect2(0, 0, 3, size.y), accent)
		elif hot:
			draw_rect(r, Color(1, 1, 1, 0.05))
			draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(UITheme.BORDER_HI, 0.5), false, 1.0)

		var c: = Vector2(14, size.y * 0.5 - 1)
		draw_circle(c, 9.0, Color(0, 0, 0, 0.55), true, -1.0, true)
		draw_arc(c, 9.0, 0.0, TAU, 20, Color(accent, 0.8 if on else 0.4), 1.0, true)
		var num: String = str(page + 1)
		var nf: Font = UITheme.font_bold
		var nw: float = nf.get_string_size(num, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		UITheme.draw_fit(self, nf, Vector2(c.x - nw * 0.5, c.y + 4), num, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, accent if on else UITheme.TEXT)

		var label: String = nm if nm != "" else fallback
		var col: Color = accent.lightened(0.15) if on else (UITheme.GOLD if nm != "" else (UITheme.TEXT if used > 0 else UITheme.TEXT_DIM))
		if kind == "charm":
			col = Color("d6c2ff") if on else Color("c9a7ff")
		elif kind == "sigil":
			col = Color("ffd9a6") if on else Color("f0b878")
		elif kind == "pouch":
			col = Color("d2f2bd") if on else Color("a9dc8c")
		var tf: Font = UITheme.font_bold
		var fs: = 13
		var maxw: float = size.x - 30.0 - (22.0 if hits > 0 else 0.0)
		while fs > 10 and tf.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > maxw:
			fs -= 1
		UITheme.draw_fit(self, tf, Vector2(28, size.y * 0.5 + 2), label, HORIZONTAL_ALIGNMENT_LEFT, maxw, fs, col)

		var bw: float = size.x - 32.0
		var fill: float = clampf(float(used) / float(maxi(1, cap)), 0.0, 1.0)
		draw_rect(Rect2(28, size.y - 7, bw, 2), Color(0, 0, 0, 0.6))
		if fill > 0.0:
			var fc: Color = UITheme.BAD if used >= cap else Color(accent, 0.75)
			draw_rect(Rect2(28, size.y - 7, bw * fill, 2), fc)
		if locked:

			draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.35))
			var pt: String = ShopView.num(price)
			var pf: Font = UITheme.font_bold
			var pw: float = pf.get_string_size(pt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
			draw_rect(Rect2(size.x - pw - 34, 4, pw + 30, size.y - 8), Color(0.08, 0.06, 0.14, 0.95))
			draw_texture_rect(Art.tex("icons/ui/star"), Rect2(size.x - pw - 30, size.y * 0.5 - 8, 16, 16), false)
			UITheme.draw_fit(self, pf, Vector2(size.x - pw - 10, size.y * 0.5 + 5), pt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.85, 0.82, 1.0))
		if fresh > 0 and hits == 0 and not locked:
			UITheme.draw_alert(self, Vector2(size.x - 12.0, size.y * 0.5 - 1.0), str(mini(fresh, 99)), 8.0)
		if hits > 0 and not locked:

			var ht: String = str(mini(hits, 99))
			var hf: Font = UITheme.font_bold
			var hw: float = maxf(16.0, hf.get_string_size(ht, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x + 8.0)
			var hr: = Rect2(size.x - hw - 4, size.y * 0.5 - 9, hw, 16)
			draw_style_box(UITheme.box(Color(UITheme.GOLD, 0.9), UITheme.GOLD.lightened(0.3), 1, 8), hr)
			UITheme.draw_fit(self, hf, Vector2(hr.position.x, hr.position.y + 12), ht, HORIZONTAL_ALIGNMENT_CENTER, hr.size.x, 11, Color("1a1208"))


class ActMenu:
	extends Panel
	signal closed
	var _box: VBoxContainer
	var _just: = 0

	func _init() -> void :
		visible = false
		add_theme_stylebox_override("panel", StyleBoxEmpty.new())
		_box = VBoxContainer.new()
		_box.position = Vector2(6, 28)
		_box.add_theme_constant_override("separation", 3)
		add_child(_box)

	var _title: = ""
	var _col: = UITheme.GOLD

	func build(title: String, col: Color, acts: Array, w: float = 150.0) -> void :
		_title = title
		_col = col
		for c in _box.get_children():
			_box.remove_child(c)
			c.queue_free()
		var hgt: = 0.0
		for a: Array in acts:
			if a.size() == 2:

				var hl: = UITheme.label(str(a[1]).to_upper(), 10, Color(UITheme.TEXT_DIM, 0.9), true)
				hl.custom_minimum_size = Vector2(w, 18)
				hl.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
				_box.add_child(hl)
				hgt += 21.0
				continue
			hgt += 33.0
			var b: = ActBtn.new()
			b.icon_path = str(a[0])
			b.text_main = str(a[1])
			b.text_side = str(a[2])
			b.disabled = not bool(a[3])
			b.tooltip_text = str(a[5])
			b.custom_minimum_size = Vector2(w, 30)
			if a.size() > 6:
				b.col_main = a[6]
			var fn: Callable = a[4]
			b.pressed.connect( func() -> void :
				Sfx.play("click")
				hide()
				closed.emit()
				fn.call())
			_box.add_child(b)
		size = Vector2(w + 12.0, 34 + hgt)
		_just = Engine.get_process_frames()
		queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(Rect2(r.position + Vector2(3, 5), r.size), Color(0, 0, 0, 0.45))
		var top: = Color("0f131e")
		var low: = Color("07080e")
		UITheme.polyc(self, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), size, Vector2(0, size.y)]), PackedColorArray([top, top, low, low]))
		draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), UITheme.BORDER_HI, false, 1.0)
		draw_rect(Rect2(1, 1, size.x - 2, 2), Color(_col, 0.8))
		var f: Font = UITheme.font_bold
		UITheme.draw_fit(self, f, Vector2(9, 19), _title, HORIZONTAL_ALIGNMENT_LEFT, size.x - 16, 13, _col)
		draw_line(Vector2(8, 25.5), Vector2(size.x - 8, 25.5), Color(UITheme.BORDER, 0.8), 1.0)

	func _input(ev: InputEvent) -> void :
		if not visible:
			return
		if ev is InputEventKey and ev.pressed and ev.keycode == KEY_ESCAPE:
			hide()
			get_viewport().set_input_as_handled()
			return
		if ev is InputEventMouseButton and ev.pressed and Engine.get_process_frames() != _just:
			if not get_global_rect().has_point(get_global_mouse_position()):
				hide()


class ActBtn:
	extends Button
	var icon_path: = ""
	var text_main: = ""
	var text_side: = ""
	var col_main: Variant = null

	func _init() -> void :
		focus_mode = Control.FOCUS_NONE
		flat = true
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func _draw() -> void :
		var hot: = is_hovered() and not disabled
		var r: = Rect2(Vector2.ZERO, size)
		if hot:
			draw_rect(r, Color(UITheme.GOLD, 0.12))
			draw_rect(Rect2(0, 0, 2, size.y), UITheme.GOLD)
		var ic: = Rect2(6, (size.y - 22) * 0.5, 22, 22)
		var m: = Color(1, 1, 1, 0.35) if disabled else Color.WHITE
		if icon_path == "lock":
			var c: = ic.get_center() + Vector2(0, 2)
			var lc: Color = Color(UITheme.GOLD, m.a)
			draw_arc(c + Vector2(0, -4), 5.0, PI, TAU, 12, lc, 2.2, true)
			draw_rect(Rect2(c.x - 7, c.y - 4, 14, 10), lc)
			draw_rect(Rect2(c.x - 1, c.y, 2, 3), Color(0, 0, 0, 0.8))
		else:
			draw_texture_rect(Art.tex(icon_path), ic, false, m)
		var col: Color = UITheme.GOLD if hot else (Color(UITheme.TEXT_DIM, 0.6) if disabled else UITheme.TEXT)
		if col_main != null and not hot:
			col = Color(col_main, 0.4) if disabled else col_main
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(36, size.y * 0.5 + 5), text_main, HORIZONTAL_ALIGNMENT_LEFT, size.x - 70, 13, col)
		if text_side != "":
			var tw: float = UITheme.font_body.get_string_size(text_side, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
			UITheme.draw_fit(self, UITheme.font_body, Vector2(size.x - tw - 8, size.y * 0.5 + 4), text_side, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(UITheme.TEXT_DIM, 0.8 if not disabled else 0.4))


func _show_seals(item_id: int) -> void :

	var it: Variant = sim.find_item(item_id)
	if it == null:
		return
	var item: Dictionary = it
	var opts: Array = Items.seal_options(item, str(sim.st["hero"]["cls"]))
	if opts.is_empty():
		return
	_hide_item_actions()
	var page: Control = _pages["inv"]
	const BW: = 520.0
	const BH: = 236.0
	if _seal_box == null:
		_seal_box = Panel.new()
		_seal_box.z_index = 40
		page.add_child(_seal_box)
	var sb: = UITheme.box(Color(0.06, 0.04, 0.1, 0.98), UITheme.ABYSSAL, 2, 8)
	sb.shadow_color = Color(0, 0, 0, 0.6)
	sb.shadow_size = 18
	_seal_box.add_theme_stylebox_override("panel", sb)
	_seal_box.size = Vector2(BW, BH)
	_seal_box.position = ((page.size - _seal_box.size) * 0.5).floor()
	for c in _seal_box.get_children():
		_seal_box.remove_child(c)
		c.queue_free()
	_seal_id = item_id
	var left: int = int(item["seals"])
	var done: int = Defs.ABYSSAL_SEALS - left
	var name_l: = UITheme.label(L.item_name(item), 15, UITheme.ABYSSAL, true)
	name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_l.position = Vector2(12, 10)
	name_l.size = Vector2(BW - 24, 20)
	name_l.clip_text = true
	_seal_box.add_child(name_l)
	var title: = UITheme.label(L.t("seal_title", [done + 1, Defs.ABYSSAL_SEALS]), 13, UITheme.TEXT, true)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.position = Vector2(12, 31)
	title.size = Vector2(BW - 24, 18)
	_seal_box.add_child(title)

	var pips: = Control.new()
	pips.position = Vector2((BW - Defs.ABYSSAL_SEALS * 26.0) * 0.5, 54)
	pips.size = Vector2(Defs.ABYSSAL_SEALS * 26.0, 24)
	pips.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pips.draw.connect( func() -> void :
		var tex: = Art.tex("icons/ui/seal")
		for k in Defs.ABYSSAL_SEALS:
			var r: = Rect2(k * 26.0 + 1.0, 1.0, 22.0, 22.0)
			if k < done:
				pips.draw_texture_rect(tex, r, false, Color(0.45, 0.4, 0.5, 0.45))
			elif k == done:
				pips.draw_circle(r.get_center(), 14.0, Color(UITheme.ABYSSAL, 0.25))
				pips.draw_texture_rect(tex, r.grow(2.0), false, Color.WHITE)
			else:
				pips.draw_texture_rect(tex, r, false, Color(1, 1, 1, 0.8)))
	_seal_box.add_child(pips)
	for k in opts.size():
		var o: Array = opts[k]
		var b: = Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.position = Vector2(14 + k * ((BW - 40.0) * 0.5 + 12.0), 88)
		b.size = Vector2((BW - 40.0) * 0.5, 74)
		var n_sb: = UITheme.box(Color(0.12, 0.07, 0.2, 1.0), Color(UITheme.ABYSSAL, 0.55), 1, 6)
		var h_sb: = UITheme.box(Color(0.2, 0.1, 0.32, 1.0), UITheme.ABYSSAL, 2, 6)
		b.add_theme_stylebox_override("normal", n_sb)
		b.add_theme_stylebox_override("hover", h_sb)
		b.add_theme_stylebox_override("pressed", h_sb)
		b.set_meta("pick", k)
		var kind: = UITheme.label(L.t("seal_secondary" if bool(o[2]) else "seal_primary").to_upper(), 11, Color(UITheme.ABYSSAL, 0.9), true)
		kind.position = Vector2(0, 10)
		kind.size = Vector2(b.size.x, 14)
		kind.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		kind.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(kind)
		var val: = UITheme.label(L.stat_line(str(o[0]), int(o[1])), 15, UITheme.TEXT, true)
		val.position = Vector2(8, 30)
		val.size = Vector2(b.size.x - 16, 36)
		val.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		val.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		val.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(val)
		var pick: int = k
		b.pressed.connect( func() -> void :
			_seal_box.hide()
			_send({"a": "seal", "id": item_id, "pick": pick})
			Sfx.play("legend", 0.0)
			_detail_sig = ""

			if left > 1:
				get_tree().create_timer(0.25).timeout.connect( func() -> void :
					if is_open("inv"):
						_show_seals(item_id)))
		_seal_box.add_child(b)
	var note: = UITheme.label(L.t("seal_note") + "  " + L.t("seal_left", [left, Defs.ABYSSAL_SEALS]), 12, Color(UITheme.TEXT_DIM, 0.9))
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.position = Vector2(12, 170)
	note.size = Vector2(BW - 24, 18)
	_seal_box.add_child(note)
	var later: = Button.new()
	later.text = L.t("seal_cancel")
	later.position = Vector2((BW - 110.0) * 0.5, 196)
	later.size = Vector2(110, 28)
	later.focus_mode = Control.FOCUS_NONE
	later.add_theme_font_size_override("font_size", 13)
	later.pressed.connect( func() -> void : _seal_box.hide())
	_seal_box.add_child(later)
	_seal_box.show()






static func draw_mob(ci: CanvasItem, mob: String, rect: Rect2, mod: Color, frame: int = 0, max_sc: float = 99.0) -> void :
	var key: String = MinionData.sprite(mob) if MinionData.MINIONS.has(mob) else str(Defs.MOBS[mob]["sprite"])
	var box: Array = Art.actor_db(key)["_box"]
	var src: = Rect2(float(box[0]), float(box[1]), float(box[2]) - float(box[0]), float(box[3]) - float(box[1]))
	if frame > 0:

		var idle: Array = Art.actor_db(key)["idle"]
		src.position.x += float((frame % int(idle[0])) * int(idle[1]))
	var sc: float = minf(minf(rect.size.x / src.size.x, rect.size.y / src.size.y), max_sc)
	var dst_size: Vector2 = src.size * sc
	var dst: = Rect2(rect.position + Vector2((rect.size.x - dst_size.x) * 0.5, rect.size.y - dst_size.y), dst_size)
	ci.draw_texture_rect_region(Art.tex(key + "/idle"), dst, src, mod)


class MinionTile:
	extends Control
	signal pressed(id: String)
	var id: = ""
	var owned: = 0
	var stars: = 0
	var active: = false
	var selected: = false
	var _hover: = false

	func _init(minion_id: String) -> void :
		id = minion_id
		size = Vector2(44, 44)
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func set_state(n: int, is_active: bool, is_selected: bool, n_stars: int = 0) -> void :
		if n != owned or is_active != active or is_selected != selected or n_stars != stars:
			owned = n
			active = is_active
			selected = is_selected
			stars = n_stars
			queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			pressed.emit(id)

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r, UITheme.BG_SLOT)
		if owned <= 0:

			if _hover:
				draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(1, 1, 1, 0.05))
			var qf: = UITheme.font_bold
			if MinionData.is_ult(id):

				draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(UITheme.ULT, 0.1))
				var qs2: = qf.get_string_size("??", HORIZONTAL_ALIGNMENT_LEFT, -1, 20)
				UITheme.draw_fit(self, qf, Vector2((size.x - qs2.x) * 0.5, size.y * 0.5 + 7.0), "??", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(UITheme.ULT, 0.9))
				draw_rect(r, UITheme.GOLD if selected else Color(UITheme.ULT, 0.6), false, 2.0 if selected else 1.0)
				return
			var qs: = qf.get_string_size("?", HORIZONTAL_ALIGNMENT_LEFT, -1, 22)
			UITheme.draw_fit(self, qf, Vector2((size.x - qs.x) * 0.5, size.y * 0.5 + 8.0), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color(UITheme.TEXT_DIM, 0.55))
			draw_rect(r, UITheme.GOLD if selected else Color(UITheme.BORDER, 0.55), false, 2.0 if selected else 1.0)
			return
		var col: Color = UITheme.pet_col(id)
		draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(col, 0.16))
		if MinionData.is_ult(id):
			UiFx.glow_at(self, size * 0.5, size.x * 0.55, Color(col, 0.45))
		MenuPanel.draw_mob(self, id, Rect2(5, 5, size.x - 10, size.y - 10), Art.mob_tint(id), 0, 1.0)
		if _hover:
			draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(1, 1, 1, 0.06))
		draw_rect(r, UITheme.GOLD if selected else Color(col, 0.85), false, 2.0 if selected else 1.0)
		if active:
			draw_circle(Vector2(8, 8), 4.5, Color(0, 0, 0, 0.7))
			draw_circle(Vector2(8, 8), 3.0, UITheme.GOLD)
		if stars > 0:

			var sw: float = 6.0
			var x0: float = (size.x - stars * sw) * 0.5 + sw * 0.5
			for k in stars:
				MenuPanel.draw_star(self, Vector2(x0 + k * sw, size.y - 5.0), 3.2, UITheme.GOLD)



static func draw_star(ci: CanvasItem, c: Vector2, r: float, col: Color, filled: bool = true) -> void :
	var pts: = PackedVector2Array()
	for k in 10:
		var a: float = - PI * 0.5 + k * PI / 5.0
		pts.append(c + Vector2(cos(a), sin(a)) * (r if k % 2 == 0 else r * 0.45))
	if filled:
		UITheme.poly(ci, pts, Color(0, 0, 0, 0.6) if col.a < 0 else col)
		var o: = pts.duplicate()
		o.append(pts[0])
		ci.draw_polyline(o, Color(0, 0, 0, 0.55), 1.0)
	else:
		var o2: = pts.duplicate()
		o2.append(pts[0])
		ci.draw_polyline(o2, col, 1.0)


class StarRow:
	extends Control
	var n: = 0
	var total: = 5
	var r: = 7.0

	func _draw() -> void :
		var step: float = r * 2.4
		var x0: float = (size.x - (total - 1) * step) * 0.5
		for k in total:
			var c: = Vector2(x0 + k * step, size.y * 0.5)
			if k < n:
				MenuPanel.draw_star(self, c, r, UITheme.GOLD)
			else:
				MenuPanel.draw_star(self, c, r, Color(UITheme.TEXT_DIM, 0.6), false)


class MobView:
	extends Control
	var mob: = ""
	var owned: = true
	var ult: = false
	var glow: = Color(0, 0, 0, 0)
	var live: = false
	var _t: = 0.0
	var _frame: = 0


	func _process(_delta: float) -> void :
		set_process(false)

	func _draw() -> void :
		if mob == "":
			return
		if live:
			if glow.a > 0.0:
				UiFx.glow_at(self, Vector2(size.x * 0.5, size.y * 0.55), size.x * 0.75, Color(glow, 0.34))
			draw_set_transform(Vector2(size.x * 0.5, size.y - 2.0), 0.0, Vector2(1.0, 0.22))
			draw_circle(Vector2.ZERO, size.x * 0.36, Color(0, 0, 0, 0.55), true, -1.0, true)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		if owned:
			MenuPanel.draw_mob(self, mob, Rect2(Vector2.ZERO, size - Vector2(0, 4.0 if live else 0.0)), Art.mob_tint(mob), _frame if live else 0, 1.2)
		else:
			var qf: = UITheme.font_title
			var q: String = "??" if ult else "?"
			var qs: = qf.get_string_size(q, HORIZONTAL_ALIGNMENT_LEFT, -1, 64)
			UITheme.draw_fit(self, qf, Vector2((size.x - qs.x) * 0.5, size.y * 0.5 + 24.0), q, HORIZONTAL_ALIGNMENT_LEFT, -1, 64, Color(UITheme.ULT, 0.85) if ult else Color(UITheme.TEXT_DIM, 0.5))


const MIN_COLS: = 10
const MIN_GRID_W: = 476.0
const MIN_WIN_H: = 542.0

func _build_minions() -> void :
	var p: = _page("minion")
	_min["progress"] = UITheme.label("", 15, UITheme.GOLD, true)
	_min["progress"].position = Vector2(0, 0)
	p.add_child(_min["progress"])

	var uinfo: = InfoMark.new()
	uinfo.col = UITheme.ULT
	uinfo.position = Vector2(150, -2)
	uinfo.size = Vector2(22, 22)
	p.add_child(uinfo)
	_min["ult_info"] = uinfo
	_min["active"] = UITheme.label("", 14, UITheme.TEXT)
	_min["active"].position = Vector2(0, 2)
	_min["active"].size = Vector2(MIN_GRID_W, 20)
	_min["active"].horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	p.add_child(_min["active"])
	for i in MinionData.ORDER.size():
		var id: String = MinionData.ORDER[i]
		var tile: = MinionTile.new(id)
		tile.position = Vector2((i % MIN_COLS) * 48, 28 + (i / MIN_COLS) * 48)
		tile.pressed.connect( func(mid: String) -> void :
			_min_sel = mid
			Sfx.play("click")
			_refresh_minions())
		p.add_child(tile)
		_min_tiles[id] = tile
	var hint: = UITheme.label("", 12, Color(UITheme.TEXT_DIM, 0.9))
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.position = Vector2(0, 28 + ((MinionData.ORDER.size() + MIN_COLS - 1) / MIN_COLS) * 48 + 2)
	hint.size = Vector2(MIN_GRID_W, 48)
	p.add_child(hint)
	_min["hint"] = hint
	_build_pet_pull(p, 28 + ((MinionData.ORDER.size() + MIN_COLS - 1) / MIN_COLS) * 48 + 6)

	var side: = Panel.new()
	side.position = Vector2(MIN_GRID_W + 12, 0)
	side.size = Vector2(704 - MIN_GRID_W - 12, MIN_WIN_H)
	p.add_child(side)
	UiFx.stage(side, UiFx.accent("minion"), Vector2(0.5, 50.0 / MIN_WIN_H), 0.36, "mote", 8, 0.6)
	var view: = MobView.new()
	view.live = true
	view.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	view.position = Vector2((side.size.x - 92) / 2, 2)
	view.size = Vector2(92, 86)
	view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	side.add_child(view)
	_min["view"] = view
	var scroll: = ScrollContainer.new()
	scroll.position = Vector2(10, 90)
	scroll.size = Vector2(side.size.x - 14, MIN_WIN_H - 132)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	side.add_child(scroll)
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 1)
	box.custom_minimum_size = Vector2(side.size.x - 26, 0)
	box.size = Vector2(side.size.x - 26, 0)
	scroll.add_child(box)
	_min["box"] = box
	_min["scroll"] = scroll
	var btn: = Button.new()
	btn.position = Vector2(10, MIN_WIN_H - 38)
	btn.size = Vector2(side.size.x - 20, 28)
	btn.focus_mode = Control.FOCUS_NONE
	btn.pressed.connect( func() -> void :
		if sim == null or _min_sel == "":
			return
		_send({"a": "minion", "id": "" if str(sim.st["minion"]) == _min_sel else _min_sel})
		_refresh_minions())
	UITheme.accent_btn(btn, UITheme.GOLD)
	btn.add_theme_font_override("font", UITheme.font_bold)
	side.add_child(btn)
	_min["btn"] = btn




static func pet_rar_name(mid: String) -> String:
	if MinionData.is_ult(mid):
		return L.t("rar_ultimate")
	return L.t("rar_" + Defs.RARITY_KEYS[int(MinionData.MINIONS.get(mid, {}).get("rar", 1))])


static func minion_lines(id: String, stars: int = 1) -> Array:
	var out: Array = []
	for m: Array in Sim.pet_def(id, maxi(1, stars))["mods"]:
		out.append(L.stat_line(str(m[0]), int(m[1])))
	return out



static func pet_tok_text(t: Array, v: int) -> String:
	match str(t[2]):
		"s":
			return L.dec(v / 1000) + " s"
		"n":
			return L.dec(v / 1000)
	return L.pct(v) + "%"



func _pet_star_table(box: VBoxContainer, id: String, stars: int) -> void :
	var head: = UITheme.label(L.t("pet_star_head"), 13, UITheme.GOLD, true)
	box.add_child(head)
	var d: Dictionary = MinionData.MINIONS[id]
	var lines: Array = []
	for tk: String in d.get("tok", {}):
		var t: Array = d["tok"][tk]
		var parts: Array = []
		for k in range(1, Defs.PET_MAX_STARS + 1):
			var txt: String = pet_tok_text(t, Sim.pet_tok_value(id, tk, t, k))
			parts.append(("[color=#%s][b]%s[/b][/color]" % [UITheme.GOLD.to_html(false), txt]) if k == maxi(1, stars) else txt)
		lines.append("%s  %s" % [L.t("pk_" + tk) if L.has("pk_" + tk) else tk.capitalize(), " · ".join(parts)])
	for m: Array in d.get("mods", []):
		var parts2: Array = []
		for k in range(1, Defs.PET_MAX_STARS + 1):
			var v: int = int(m[1]) * (10000 + (k - 1) * Defs.PET_STAR_POWER_BP) / 10000
			var txt2: String = L.pct(v) + "%" if str(m[0]).ends_with("_bp") else str(v)
			parts2.append(("[color=#%s][b]%s[/b][/color]" % [UITheme.GOLD.to_html(false), txt2]) if k == maxi(1, stars) else txt2)
		lines.append("%s  %s" % [L.stat_name(str(m[0])), " · ".join(parts2)])
	for line: String in lines:
		var rl: = RichTextLabel.new()
		rl.bbcode_enabled = true
		rl.fit_content = true
		rl.scroll_active = false
		rl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		rl.custom_minimum_size = Vector2(box.size.x, 0)
		rl.add_theme_font_override("normal_font", UITheme.font_body)
		rl.add_theme_font_override("bold_font", UITheme.font_bold)
		rl.add_theme_font_size_override("normal_font_size", 12)
		rl.add_theme_font_size_override("bold_font_size", 12)
		rl.add_theme_color_override("default_color", UITheme.TEXT)
		rl.text = line
		box.add_child(rl)
	var note: = UITheme.label(L.t("pet_star_note"), 11, UITheme.TEXT_DIM)
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.custom_minimum_size = Vector2(box.size.x, 0)
	box.add_child(note)
	if stars >= Defs.PET_MAX_STARS:
		box.add_child(UITheme.label(L.t("pet_star_max"), 12, UITheme.GREEN))
	else:
		var nx: = UITheme.label(L.t("pet_star_next", [stars + 1]), 12, UITheme.TEXT_DIM)
		nx.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		nx.custom_minimum_size = Vector2(box.size.x, 0)
		box.add_child(nx)



class PullAltar:
	extends Control
	var t: = 0.0
	var flash: = 0.0
	var col: = Color("7fe0d0")
	var lit: = true

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		t += delta
		flash = maxf(0.0, flash - delta * 1.6)
		queue_redraw()

	func _draw() -> void :
		var c: = size * 0.5
		var r: float = minf(size.x, size.y) * 0.5 - 2.0
		var k: float = 0.5 + 0.5 * sin(t * 2.2)
		var live: float = (0.55 + 0.25 * k) if lit else 0.25
		UiFx.glow_at(self, c, r * (1.25 + 0.5 * flash), Color(col, 0.25 * live + 0.5 * flash))
		draw_circle(c, r, Color(0.04, 0.05, 0.06, 0.85))
		draw_arc(c, r, 0, TAU, 64, Color(col, 0.35 + 0.3 * live), 1.5, true)
		draw_arc(c, r - 5.0, 0, TAU, 64, Color(col, 0.18), 1.0, true)

		for n in 12:
			var a: float = t * 0.35 + n * TAU / 12.0
			var p0: = c + Vector2(cos(a), sin(a)) * (r - 4.0)
			var p1: = c + Vector2(cos(a), sin(a)) * (r - 9.0)
			draw_line(p0, p1, Color(col, 0.35 + 0.4 * live * (0.5 + 0.5 * sin(t * 3.0 + n))), 1.5, true)
		for n in 6:
			var a2: float = - t * 0.6 + n * TAU / 6.0
			draw_arc(c, r - 15.0, a2, a2 + 0.6, 10, Color(col, 0.5 * live + 0.4 * flash), 2.0, true)
		var tex: Texture2D = Art.tex("icons/ui/mat_" + Defs.PET_STONE)
		if tex != null:
			var s: float = r * 1.05 * (1.0 + 0.04 * sin(t * 2.0) + 0.25 * flash)
			var y: float = -2.0 + 2.0 * sin(t * 1.6)
			draw_texture_rect(tex, Rect2(c - Vector2(s, s) * 0.5 + Vector2(0, y), Vector2(s, s)), false, Color(1, 1, 1, 1.0 if lit else 0.45))
		if flash > 0.0:
			draw_arc(c, r * (1.0 + (1.0 - flash) * 0.6), 0, TAU, 48, Color(col.lightened(0.4), flash), 2.0, true)



class PityBar:
	extends Control
	var have: = 0
	var total: = 10
	var col: = UITheme.RARITY[3]

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP

	func _draw() -> void :
		var gap: = 3.0
		var w: float = (size.x - gap * (total - 1)) / total
		for n in total:
			var r: = Rect2(n * (w + gap), 0, w, size.y)
			draw_rect(r, Color(0, 0, 0, 0.5))
			if n < have:
				draw_rect(r.grow(-1.0), Color(col, 0.85))
				draw_rect(Rect2(r.position + Vector2(1, 1), Vector2(r.size.x - 2, 2)), Color(1, 1, 1, 0.25))
			draw_rect(r, Color(col, 0.5 if n < have else 0.22), false, 1.0)



class PullCard:
	extends Control
	signal pressed(id: String)
	var id: = ""
	var tag: = ""
	var delay: = 0.0
	var t: = 0.0
	var shown: = false
	var _hover: = false

	func _init(mid: String, tag_text: String, wait: float) -> void :
		id = mid
		tag = tag_text
		delay = wait
		custom_minimum_size = Vector2(40, 46)
		size = custom_minimum_size
		pivot_offset = size * 0.5
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func rar() -> int:
		return int(MinionData.MINIONS[id]["rar"])

	func _gui_input(ev: InputEvent) -> void :
		if shown and ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			pressed.emit(id)

	func _process(delta: float) -> void :
		t += delta
		if not shown and t >= delay:
			shown = true
			var tw: = create_tween()
			scale = Vector2(0.05, 1.0)
			tw.tween_property(self, "scale", Vector2(1.12, 1.12), 0.12).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
			tw.tween_property(self, "scale", Vector2.ONE, 0.1)
			Sfx.play("legend" if rar() >= Defs.Rarity.LEGENDARY else ("loot_rare" if rar() >= Defs.Rarity.RARE else "take"))
		queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		if not shown:
			draw_rect(r, Color(0.06, 0.08, 0.09))
			draw_rect(r, Color("7fe0d0", 0.45), false, 1.0)
			var tex: Texture2D = Art.tex("icons/ui/mat_" + Defs.PET_STONE)
			if tex != null:
				draw_texture_rect(tex, Rect2(size * 0.5 - Vector2(12, 12), Vector2(24, 24)), false, Color(1, 1, 1, 0.55 + 0.3 * sin(t * 6.0)))
			return
		var col: Color = UITheme.RARITY[rar()]
		var legend: bool = rar() >= Defs.Rarity.LEGENDARY
		if legend:
			UiFx.glow_at(self, size * 0.5, size.x * (0.9 + 0.1 * sin(t * 4.0)), Color(col, 0.45))
		draw_rect(r, Color(col, 0.18).lerp(Color(0.05, 0.04, 0.04), 0.35))
		MenuPanel.draw_mob(self, id, Rect2(3, 2, size.x - 6, size.y - 14), Art.mob_tint(id), 0, 1.1)
		if legend:
			UITheme.draw_sparkles(self, Vector2(6, 6), 1, 3.0 + sin(t * 5.0), 8.0, col.lightened(0.3))
		draw_rect(r, col if not _hover else col.lightened(0.35), false, 2.0 if legend else 1.0)
		var f: = UITheme.font_bold
		var tw: float = f.get_string_size(tag, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
		var tr: = Rect2((size.x - tw) * 0.5 - 3.0, size.y - 11.0, tw + 6.0, 11.0)
		draw_rect(tr, Color(0, 0, 0, 0.75))
		UITheme.draw_fit(self, f, Vector2(tr.position.x + 3.0, size.y - 2.5), tag, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, UITheme.GREEN if tag == "NEW" else UITheme.GOLD)


const PULL_H: = 220.0


func _build_pet_pull(p: Control, y: float) -> void :
	var acc: = Color("7fe0d0")
	var panel: = Panel.new()
	panel.position = Vector2(0, y)
	panel.size = Vector2(MIN_GRID_W, PULL_H)
	panel.mouse_filter = Control.MOUSE_FILTER_PASS
	p.add_child(panel)
	UiFx.stage(panel, acc, Vector2(0.12, 0.38), 0.32, "mote", 6, 0.55)
	var title: = UITheme.label(L.t("pet_pull_title").to_upper(), 14, UITheme.GOLD, true)
	title.position = Vector2(12, 6)
	panel.add_child(title)

	var stones: = HBoxContainer.new()
	stones.position = Vector2(MIN_GRID_W - 172, 4)
	stones.size = Vector2(160, 24)
	stones.alignment = BoxContainer.ALIGNMENT_END
	stones.add_theme_constant_override("separation", 5)
	stones.mouse_filter = Control.MOUSE_FILTER_STOP
	stones.tooltip_text = L.t("mat_pet_stone_tip")
	panel.add_child(stones)
	var sic: = TextureRect.new()
	sic.texture = Art.tex("icons/ui/mat_" + Defs.PET_STONE)
	sic.custom_minimum_size = Vector2(22, 22)
	sic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	sic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	sic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	sic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stones.add_child(sic)
	var sl: = UITheme.label("", 16, UITheme.TEXT, true)
	sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stones.add_child(sl)
	_min["stones"] = sl

	var altar: = PullAltar.new()
	altar.col = acc
	altar.position = Vector2(10, 30)
	altar.size = Vector2(92, 92)
	panel.add_child(altar)
	_min["altar"] = altar

	var x0: = 116.0
	var wr: float = MIN_GRID_W - x0 - 12.0
	var chance: = RichTextLabel.new()
	chance.bbcode_enabled = true
	chance.fit_content = true
	chance.scroll_active = false
	chance.position = Vector2(x0, 32)
	chance.size = Vector2(wr, 20)
	chance.add_theme_font_override("normal_font", UITheme.font_body)
	chance.add_theme_font_override("bold_font", UITheme.font_bold)
	chance.add_theme_font_size_override("normal_font_size", 13)
	chance.add_theme_font_size_override("bold_font_size", 15)
	chance.add_theme_color_override("default_color", UITheme.TEXT_DIM)
	chance.mouse_filter = Control.MOUSE_FILTER_STOP
	chance.tooltip_text = ""
	panel.add_child(chance)
	_min["odds"] = chance
	var pity: = PityBar.new()
	pity.position = Vector2(x0, 56)
	pity.size = Vector2(wr, 9)
	pity.tooltip_text = ""
	panel.add_child(pity)
	_min["pity"] = pity
	var pl: = UITheme.label("", 11, UITheme.TEXT_DIM)
	pl.position = Vector2(x0, 66)
	pl.size = Vector2(wr, 16)
	panel.add_child(pl)
	_min["pity_l"] = pl
	var bw: float = (wr - 8.0) / 2.0

	for k in 4:
		var n: int = 1 if k % 2 == 0 else 10
		var pay: String = "stone" if k < 2 else "gold"
		var b: = Button.new()
		b.position = Vector2(x0 + (k % 2) * (bw + 8.0), 84.0 + (k / 2) * 38.0)
		b.size = Vector2(bw, 32)
		b.focus_mode = Control.FOCUS_NONE
		b.icon = Art.tex("icons/ui/mat_" + Defs.PET_STONE if pay == "stone" else "icons/ui/gold")
		b.expand_icon = false
		b.add_theme_constant_override("icon_max_width", 20)
		b.add_theme_font_override("font", UITheme.font_bold)
		b.add_theme_font_size_override("font_size", 14 if pay == "stone" else 13)

		UITheme.accent_btn(b, Color("6fe0d0") if pay == "stone" else UITheme.RARITY[3])
		b.pressed.connect( func() -> void : _pet_pull(n, pay))
		panel.add_child(b)
		_min[["pull1", "pull10", "pullg1", "pullg10"][k]] = b

	var shelf: = Panel.new()
	shelf.position = Vector2(10, 164)
	shelf.size = Vector2(MIN_GRID_W - 20, 50)
	shelf.add_theme_stylebox_override("panel", UITheme.box(Color(0, 0, 0, 0.35), Color(acc, 0.18), 1, 3))
	shelf.mouse_filter = Control.MOUSE_FILTER_PASS
	panel.add_child(shelf)
	var row: = HBoxContainer.new()
	row.position = Vector2(0, 0)
	row.size = shelf.size
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 4)
	shelf.add_child(row)
	_min["pulled"] = row
	var empty: = UITheme.label(L.t("pet_pull_empty"), 12, Color(UITheme.TEXT_DIM, 0.8))
	empty.position = Vector2(0, 16)
	empty.size = Vector2(shelf.size.x, 18)
	empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	shelf.add_child(empty)
	_min["pull_empty"] = empty


func _pet_pull(n: int, pay: String = "stone") -> void :
	if sim == null:
		return
	var err: String = sim.pet_pull_error(n, pay)
	if err != "":
		Sfx.play("error")
		show_error(err)
		return
	_send({"a": "pet_pull", "n": n, "pay": pay})



func show_pet_pulls(ids: Array) -> void :
	if not _min.has("pulled"):
		return
	var row: HBoxContainer = _min["pulled"]
	for c in row.get_children():
		row.remove_child(c)
		c.queue_free()
	var seen: = {}
	var best: = 0
	var i: = 0
	for mid: Variant in ids:
		var m: String = str(mid)
		if not MinionData.MINIONS.has(m):
			continue
		var stars: int = sim.pet_stars(m) + int(seen.get(m, 0))
		seen[m] = int(seen.get(m, 0)) + 1
		var tag: String = "NEW" if stars == 0 else ("MAX" if stars >= MinionData.max_stars(m) else "+STAR")
		var card: = PullCard.new(m, tag, 0.25 + i * 0.13)
		var md: Dictionary = MinionData.MINIONS[m]
		card.tooltip_text = "%s  ·  %s" % [L.x(str(md["name"])), pet_rar_name(m)]
		card.pressed.connect( func(pm: String) -> void :
			_min_sel = pm
			_refresh_minions())
		row.add_child(card)
		best = maxi(best, int(md["rar"]))
		i += 1
	_min["pull_empty"].visible = row.get_child_count() == 0
	if _min.has("altar"):
		var al: PullAltar = _min["altar"]
		al.flash = 1.0
		al.col = UITheme.RARITY[3] if best >= Defs.Rarity.LEGENDARY else Color("7fe0d0")
	Sfx.play("open")
	_refresh_minions()


func _refresh_pet_pull() -> void :
	if not _min.has("stones"):
		return
	var have: int = sim.mat(Defs.PET_STONE)
	_min["stones"].text = L.num(have)
	var gold: String = UITheme.RARITY[3].to_html(false)
	_min["odds"].text = L.t("pet_chance_line", [gold, L.pct(sim.pet_legend_bp())])
	var left: int = sim.pet_pity_left()
	_min["pity"].have = Defs.PET_LEG_STEP_PULLS - left
	_min["pity"].total = Defs.PET_LEG_STEP_PULLS
	_min["pity"].queue_redraw()
	_min["pity_l"].text = L.t("pet_pity_line", [left])
	_min["pull1"].text = L.t("pet_pull_1")
	_min["pull10"].text = L.t("pet_pull_10")

	_min["pull1"].modulate.a = 1.0 if have >= 1 else 0.5
	_min["pull10"].modulate.a = 1.0 if have >= 10 else 0.5
	_min["pull1"].tooltip_text = ""
	_min["pull10"].tooltip_text = ""
	var g: int = int(sim.st["hero"]["gold"])
	for gk: Array in [["pullg1", 1], ["pullg10", 10]]:
		var gb: Button = _min[gk[0]]
		gb.text = "%s  ·  %s" % [L.t("pet_pull_1" if int(gk[1]) == 1 else "pet_pull_10"), L.short(int(gk[1]) * Defs.PET_PULL_GOLD)]
		_fit_btn_font(gb, 13, 10)
		gb.modulate.a = 1.0 if g >= int(gk[1]) * Defs.PET_PULL_GOLD else 0.5
		gb.tooltip_text = ""
	if _min.has("altar"):
		_min["altar"].lit = have > 0


func _refresh_minions() -> void :
	if sim == null:
		return
	var st: Dictionary = sim.st
	var active: String = str(st["minion"])
	if _min_sel == "" or not MinionData.MINIONS.has(_min_sel):
		_min_sel = active if active != "" else MinionData.ORDER[0]
	var found: = 0
	for id: String in MinionData.ORDER:
		var n: int = sim.minion_count(id)
		if n > 0:
			found += 1
		_min_tiles[id].set_state(n, id == active, id == _min_sel, sim.pet_stars(id))
	_min["progress"].text = L.t("min_progress", [found, MinionData.ORDER.size()])
	_min["ult_info"].tooltip_text = L.t("ult_pet_info")
	_min["ult_info"].position.x = _min["progress"].get_minimum_size().x + 8.0
	_min["active"].text = L.t("min_active", [L.x(str(MinionData.MINIONS[active]["name"]))]) if active != "" else L.t("min_none")
	_min["hint"].visible = false
	_min["progress"].tooltip_text = ""
	_min["progress"].mouse_filter = Control.MOUSE_FILTER_STOP
	_refresh_pet_pull()
	var sig: = "%s/%d/%s" % [_min_sel, sim.pet_stars(_min_sel), active]
	if sig == _min_sig:
		return
	_min_sig = sig
	var d: Dictionary = MinionData.MINIONS[_min_sel]
	var owned: int = sim.minion_count(_min_sel)
	var col: Color = UITheme.pet_col(_min_sel)
	_min["view"].mob = _min_sel
	_min["view"].owned = owned > 0
	_min["view"].ult = MinionData.is_ult(_min_sel)
	_min["view"].glow = col if owned > 0 else Color(0, 0, 0, 0)
	_min["view"].queue_redraw()
	var box: VBoxContainer = _min["box"]
	for c in box.get_children():
		box.remove_child(c)
		c.queue_free()
	if owned <= 0:

		var is_u: bool = MinionData.is_ult(_min_sel)
		var q_name: = UITheme.label(L.t("rar_ultimate") if is_u else "???", 17, UITheme.ULT if is_u else UITheme.TEXT_DIM, true)
		q_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(q_name)
		box.add_child(_spacer(8))
		var q_text: = UITheme.label(L.t("ult_pet_unknown") if is_u else L.t("min_unknown"), 13, UITheme.ULT.lightened(0.2) if is_u else UITheme.BAD)
		q_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		q_text.custom_minimum_size = Vector2(box.size.x, 0)
		q_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(q_text)
		q_text.mouse_filter = Control.MOUSE_FILTER_STOP
		q_text.tooltip_text = ""
	else:
		var name_l: = UITheme.label(L.x(str(d["name"])), 17, col, true)
		name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		box.add_child(name_l)
		var kind: = UITheme.label("%s  ·  %s" % [pet_rar_name(_min_sel), L.t("fam_" + str(d["fam"]))], 13, col.darkened(0.1))
		kind.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(kind)
		var srow: = StarRow.new()
		srow.n = sim.pet_stars(_min_sel)
		srow.total = MinionData.max_stars(_min_sel)
		srow.custom_minimum_size = Vector2(box.size.x, 20)
		srow.mouse_filter = Control.MOUSE_FILTER_STOP
		srow.tooltip_text = ""
		box.add_child(srow)
		box.add_child(_spacer(2))

		var trick: = UITheme.label(L.x(str(d["trick"])), 14, UITheme.GOLD, true)
		trick.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(trick)
		var what: = UITheme.label(L.uq_desc(d), 12, UITheme.TEXT)
		what.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		what.custom_minimum_size = Vector2(box.size.x, 0)
		box.add_child(what)
		box.add_child(_spacer(4))
		for line: String in minion_lines(_min_sel, sim.pet_stars(_min_sel)):
			var ml: = UITheme.label(line, 13, TIP_BLUE)
			ml.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			ml.custom_minimum_size = Vector2(box.size.x, 0)
			box.add_child(ml)
		box.add_child(_spacer(6))
		if MinionData.is_ult(_min_sel):
			var un: = UITheme.label(L.t("ult_pet_tip"), 12, UITheme.ULT.lightened(0.25))
			un.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			un.custom_minimum_size = Vector2(box.size.x, 0)
			box.add_child(un)
		else:
			_pet_star_table(box, _min_sel, sim.pet_stars(_min_sel))
	var btn: Button = _min["btn"]
	btn.text = L.t("min_dismiss") if active == _min_sel else L.t("min_summon")
	btn.disabled = owned <= 0






func item_tip(item: Dictionary, ctx: String = "inv") -> Control:
	var hero: Dictionary = sim.st["hero"]
	var row: = HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	if Items.is_fixed(item):

		row.add_child(_with_market(_minion_card(item, ctx) if Items.is_minion(item) else (_stone_card(item, ctx) if Items.is_stone(item) else (_res_card(item, ctx) if Items.is_res(item) else (_pouch_card(item, ctx) if Items.is_pouch(item) else (_sigil_card(item, ctx) if Items.is_sigil(item) else _bless_card(item, ctx))))), item))
		row.tree_entered.connect( func() -> void :
			var pp: = row.get_parent()
			if pp is PopupPanel:
				pp.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_SLOT, UITheme.BG_SLOT, 0, 0, 0, 0)))
		return row
	var worn: bool = sim.equip_slot_of(item) != ""
	var can_wear: bool = Items.equip_error(item, str(hero["cls"]), int(hero["lvl"])) in ["", "level"]
	var cmp: Variant = null
	if not worn and can_wear:
		cmp = hero["equip"].get(sim.equip_target(item))
	var ribbon: bool = Items.steam_tradable(item)
	if cmp != null:
		var cc: Control = _item_card(cmp, null, "", true, false)
		if ribbon:
			var cv: = VBoxContainer.new()
			cv.add_theme_constant_override("separation", 0)
			cv.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var pad: = Control.new()
			pad.custom_minimum_size = Vector2(0, MARKET_RIBBON_H)
			cv.add_child(pad)
			cv.add_child(cc)
			cc = cv
		row.add_child(cc)
	row.add_child(_with_market(_item_card(item, cmp, ctx, worn, not worn and can_wear), item))

	row.tree_entered.connect( func() -> void :
		var p: = row.get_parent()
		if p is PopupPanel:
			p.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_SLOT, UITheme.BG_SLOT, 0, 0, 0, 0)))
	return row



const MARKET_RIBBON_H: = 22



func _with_market(card: Control, item: Dictionary) -> Control:
	if not Items.steam_tradable(item):
		return card
	var v: = VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(_market_ribbon(item))
	v.add_child(card)
	return v


func _market_ribbon(item: Dictionary) -> Control:
	var p: = PanelContainer.new()
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.custom_minimum_size = Vector2(0, MARKET_RIBBON_H)
	var sb: = UITheme.box(UITheme.STEAM_BG, Color(UITheme.STEAM, 0.85), 1, 0, 8, 2)
	sb.corner_radius_top_left = 4
	sb.corner_radius_top_right = 4
	sb.border_width_bottom = 0
	p.add_theme_stylebox_override("panel", sb)
	p.set_meta("market_ribbon", true)
	var h: = HBoxContainer.new()
	h.add_theme_constant_override("separation", 6)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.add_child(h)
	var ic: = Control.new()
	ic.custom_minimum_size = Vector2(16, 13)
	ic.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ic.draw.connect( func() -> void : UITheme.draw_market_tag(ic, Vector2(1, 1)))
	h.add_child(ic)
	var cap: = UITheme.label(L.t("tip_market"), 11, UITheme.STEAM.lightened(0.2))
	cap.add_theme_font_override("font", UITheme.caps_font())
	cap.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	h.add_child(cap)
	var gap: = Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gap.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(gap)
	var held: int = _hold_of(item)
	var txt: String = L.t("tip_trade_hold", [L.duration(held)]) if held > 0 else (L.t("tip_market_sealed") if Items.is_blank(item) else L.t("min_tradable"))
	var st: = UITheme.label(txt, 11, UITheme.GOLD if held > 0 else Color(0.82, 0.9, 0.96))
	st.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	st.set_meta("market_state", txt)
	h.add_child(st)
	return p



func _tip_diff(key: String, d: int) -> String:
	var s: String
	if key == "wspd":
		s = L.hundredths(absi(d))
	elif key == "dps":
		s = L.dec(absi(d))
	elif key.ends_with("_bp"):
		s = L.pct(absi(d)) + "%"
	else:
		s = L.num(absi(d))
	if d == 0 or s == "0" or s == "0%":
		return ""
	return "(%s%s)" % ["+" if d > 0 else "-", s]



func _tip_line(box: Control, text: String, font_size: int, col: Color, key: String = "", d: int = 0) -> HBoxContainer:
	var h: = HBoxContainer.new()
	h.add_theme_constant_override("separation", 5)
	h.alignment = BoxContainer.ALIGNMENT_CENTER
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(UITheme.label(text, font_size, col))
	var diff: String = ""
	if diff != "":
		var dl: = UITheme.label(diff, mini(font_size, 14), UITheme.GREEN if d > 0 else UITheme.BAD)
		dl.size_flags_vertical = Control.SIZE_SHRINK_END
		dl.set_meta("diff", key)
		h.add_child(dl)
	box.add_child(h)
	return h



const TIER_COLS: Array = ["ff7a3d", "ff9a3d", "c86bff", "4aa8ff", "5fd35f", "c9ced8"]



class ILvlBadge:
	extends Control


	var il: = 0
	var tc: = Color.WHITE
	var kon: = false

	static func make(level: int, best: int, kon_col: Variant = null) -> ILvlBadge:
		var b: = ILvlBadge.new()
		b.il = level
		b.tc = Color(str(TIER_COLS[clampi(best, 0, 5)]))
		if kon_col != null:

			b.kon = true
			b.tc = kon_col
		b.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		b.size_flags_horizontal = Control.SIZE_SHRINK_END
		b.custom_minimum_size = Vector2(58, 62)
		b.set_meta("ilvl", level)
		return b

	func _draw() -> void :
		var w: float = size.x
		var h: float = size.y
		var shield: = PackedVector2Array([Vector2(1, 1), Vector2(w - 1, 1), Vector2(w - 1, h * 0.62), Vector2(w * 0.5, h - 1), Vector2(1, h * 0.62)])
		UiFx.glow_at(self, Vector2(w * 0.5, h * 0.5), w * 0.75, Color(tc, 0.18))
		var top: = Color("16203a")
		var low: = Color("070a14")
		UITheme.polyc(self, shield, PackedColorArray([top, top, low, low, low]))
		var rim: = Color("c9a052").lerp(tc, 0.75 if kon else 0.35)
		var closed: = shield.duplicate()
		closed.append(shield[0])
		draw_polyline(closed, Color.BLACK, 3.0, true)
		draw_polyline(closed, rim, 1.5, true)
		draw_line(Vector2(6, 17), Vector2(w - 6, 17), Color(rim, 0.6), 1.0)
		var cf: Font = UITheme.caps_font()
		var cap: String = L.t("tip_il_cap").to_upper()
		var cs: = 9
		var cw: float = cf.get_string_size(cap, HORIZONTAL_ALIGNMENT_LEFT, -1, cs).x
		if cw > w - 6:
			cs = 8
			cw = cf.get_string_size(cap, HORIZONTAL_ALIGNMENT_LEFT, -1, cs).x
		draw_string(cf, Vector2((w - cw) * 0.5, 13), cap, HORIZONTAL_ALIGNMENT_LEFT, -1, cs, Color("d9b870"))
		var nf: Font = UITheme.font_title
		var txt: = "KON" if kon else str(il)
		var fs: = 17 if kon else (22 if il < 100 else 18)
		var tw: float = nf.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var p: = Vector2((w - tw) * 0.5, 40)
		draw_string_outline(nf, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 5, Color(0, 0, 0, 0.85))
		draw_string(nf, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, tc.lightened(0.35))
		var d: = Vector2(w * 0.5, h - 12)
		UITheme.poly(self, PackedVector2Array([d + Vector2(0, -3.5), d + Vector2(3.5, 0), d + Vector2(0, 3.5), d + Vector2(-3.5, 0)]), rim)




class UpBadge:
	extends Control
	var up: = 0
	var t: = 0.0

	static func make(level: int) -> UpBadge:
		var b: = UpBadge.new()
		b.up = level
		b.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		b.custom_minimum_size = Vector2(58, 62)
		b.set_meta("up_badge", level)
		return b

	static func up_col(level: int) -> Color:
		if level >= 12:
			return Color("ff5a2e")
		if level >= 9:
			return Color("ff9330")
		if level >= 5:
			return Color("ffc94a")
		return Color("e9d9a6")

	func _process(dt: float) -> void :
		t += dt
		if up >= 9 and is_visible_in_tree():
			queue_redraw()

	func _draw() -> void :
		var w: float = size.x
		var h: float = size.y
		var c: Color = up_col(up)
		var pulse: float = 0.5 + 0.5 * sin(t * 3.0) if up >= 9 else 0.5
		UiFx.glow_at(self, Vector2(w * 0.5, h * 0.52), w * (0.8 + 0.15 * pulse), Color(c, 0.16 + 0.14 * pulse * (1.0 if up >= 9 else 0.0)))

		var m: = Vector2(w * 0.5, h * 0.52)
		var r: float = w * 0.47
		var pts: = PackedVector2Array()
		for i in 8:
			pts.append(m + Vector2.from_angle(TAU * (i + 0.5) / 8.0) * r)
		var cols: = PackedColorArray()
		for i in 8:
			cols.append(Color("2a1d10") if pts[i].y < m.y else Color("0c0805"))
		UITheme.polyc(self, pts, cols)
		var closed: = pts.duplicate()
		closed.append(pts[0])
		draw_polyline(closed, Color.BLACK, 3.0, true)
		draw_polyline(closed, c.darkened(0.15), 1.6, true)
		var inner: = PackedVector2Array()
		for i in 9:
			inner.append(m + Vector2.from_angle(TAU * (i + 0.5) / 8.0) * (r - 4.0))
		draw_polyline(inner, Color(c, 0.35), 1.0, true)

		for yy: float in [m.y - r + 1.0, m.y + r - 1.0]:
			var d: = Vector2(m.x, yy)
			UITheme.poly(self, PackedVector2Array([d + Vector2(0, -3.5), d + Vector2(3.5, 0), d + Vector2(0, 3.5), d + Vector2(-3.5, 0)]), c)
		var nf: Font = UITheme.font_title
		var txt: = "+%d" % up
		var fs: = 25 if up < 10 else 21
		var tw: float = nf.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var p: = Vector2((w - tw) * 0.5 - 1.0, m.y + fs * 0.36)
		draw_string_outline(nf, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 6, Color(0, 0, 0, 0.9))
		draw_string(nf, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, c.lightened(0.25 + 0.15 * pulse))



class T0Badge:
	extends PanelContainer
	var _t: = 0.0
	var _box: StyleBoxFlat
	var _lab: Label

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		size_flags_vertical = Control.SIZE_SHRINK_CENTER
		_box = UITheme.box(Color(UITheme.GREATER, 0.22), UITheme.GREATER, 1, 2, 4, 0)
		add_theme_stylebox_override("panel", _box)
		_lab = UITheme.label("T0", 11, UITheme.GREATER.lightened(0.25), true)
		add_child(_lab)

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		_t += delta
		var k: float = 0.5 + 0.5 * sin(_t * 4.2)
		_box.bg_color = Color(UITheme.GREATER, 0.14 + 0.26 * k)
		_box.border_color = UITheme.GREATER.lerp(Color("ffd0c8"), 0.45 * k)
		_box.shadow_color = Color(UITheme.GREATER, 0.45 * k)
		_box.shadow_size = int(1.0 + 3.0 * k)
		_lab.add_theme_color_override("font_color", UITheme.GREATER.lightened(0.15 + 0.35 * k))

	func _draw() -> void :

		var x: float = fposmod(_t * 26.0, size.x + 24.0) - 8.0
		if x >= 2.0 and x + 5.0 <= size.x - 2.0:
			draw_line(Vector2(x, 2), Vector2(x + 4, size.y - 2), Color(1, 0.9, 0.85, 0.35), 2.0)
		queue_redraw()


func _tier_badge(t: int, bound: bool = false) -> Control:
	if t == 0:
		return T0Badge.new()

	var col: = Color("b0a0ff") if bound else Color(str(TIER_COLS[clampi(t, 0, 5)]))
	var c: = Control.new()
	c.custom_minimum_size = Vector2(30, 18)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	c.draw.connect( func() -> void :
		var m: = Vector2(15, 9)
		if t <= 2 or bound:
			UiFx.glow_at(c, m, 16.0, Color(col, 0.45 if t == 1 else 0.3))
		var outer: = PackedVector2Array([m + Vector2(-14, 0), m + Vector2(-9, -8.5), m + Vector2(9, -8.5), m + Vector2(14, 0), m + Vector2(9, 8.5), m + Vector2(-9, 8.5)])
		UITheme.poly(c, outer, Color.BLACK)
		var inner: = PackedVector2Array([m + Vector2(-12.5, 0), m + Vector2(-8.2, -7.2), m + Vector2(8.2, -7.2), m + Vector2(12.5, 0), m + Vector2(8.2, 7.2), m + Vector2(-8.2, 7.2)])
		var hi: = col.lightened(0.1)
		var mid: = col.darkened(0.35)
		var lo: = col.darkened(0.7)
		UITheme.polyc(c, inner, PackedColorArray([mid, hi, hi, mid, lo, lo]))

		UITheme.poly(c, PackedVector2Array([m + Vector2(-8.2, -7.2), m + Vector2(8.2, -7.2), m + Vector2(6, -3.5), m + Vector2(-6, -3.5)]), Color(col.lightened(0.55), 0.55))
		c.draw_polyline(PackedVector2Array([m + Vector2(-12.5, 0), m + Vector2(-8.2, -7.2), m + Vector2(8.2, -7.2), m + Vector2(12.5, 0)]), Color(col.lightened(0.6), 0.9), 1.0, true)
		var rim: Color = Color("e0d4ff") if bound else Color("c9a052")
		var closed: = inner.duplicate()
		closed.append(inner[0])
		c.draw_polyline(closed, Color(rim, 0.55), 1.0, true)
		var txt: = "T%d" % t
		var f: = UITheme.font_bold
		var tw: float = f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		c.draw_string_outline(f, m + Vector2( - tw * 0.5, 4.5), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, 4, Color(0, 0, 0, 0.9))
		c.draw_string(f, m + Vector2( - tw * 0.5, 4.5), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color.WHITE))
	return c


func _tip_rule(box: Control) -> void :
	box.add_child(_spacer(4))
	var r: = Control.new()
	r.custom_minimum_size = Vector2(0, 7)
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	r.draw.connect( func() -> void :
		var w: float = r.size.x
		var y: float = 3.5
		var g: = Color("c9a052")
		var c0: = Color(g, 0.0)
		UITheme.polyc(r, PackedVector2Array([Vector2(0, y - 0.5), Vector2(w * 0.5, y - 0.5), Vector2(w * 0.5, y + 0.5), Vector2(0, y + 0.5)]), PackedColorArray([c0, g, g, c0]))
		UITheme.polyc(r, PackedVector2Array([Vector2(w * 0.5, y - 0.5), Vector2(w, y - 0.5), Vector2(w, y + 0.5), Vector2(w * 0.5, y + 0.5)]), PackedColorArray([g, c0, c0, g]))
		var m: = Vector2(w * 0.5, y)
		UITheme.poly(r, PackedVector2Array([m + Vector2(0, -3.5), m + Vector2(3.5, 0), m + Vector2(0, 3.5), m + Vector2(-3.5, 0)]), g))
	box.add_child(r)
	box.add_child(_spacer(3))



func _tip_head(text: String) -> Control:
	var h: = HBoxContainer.new()
	h.add_theme_constant_override("separation", 6)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for side in 2:
		var ln: = Control.new()
		ln.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		ln.custom_minimum_size = Vector2(10, 14)
		ln.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var left: bool = side == 0
		ln.draw.connect( func() -> void :
			var g: = Color("c9a052", 0.75)
			var c0: = Color(g, 0.0)
			var y: float = ln.size.y * 0.5 + 1.0
			var a: Color = c0 if left else g
			var b: Color = g if left else c0
			UITheme.polyc(ln, PackedVector2Array([Vector2(0, y - 0.5), Vector2(ln.size.x, y - 0.5), Vector2(ln.size.x, y + 0.5), Vector2(0, y + 0.5)]), PackedColorArray([a, b, b, a])))
		h.add_child(ln)
		if left:
			var l: = UITheme.label(text.to_upper(), 11, Color("d9b870"))
			l.add_theme_font_override("font", UITheme.caps_font())
			h.add_child(l)
	return h


func _center_box(v: Control) -> void :
	for c: Node in v.get_children():
		if c is Label:
			(c as Label).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		elif c is HBoxContainer:
			(c as HBoxContainer).alignment = BoxContainer.ALIGNMENT_CENTER





var _rm_box: Panel
var _rm_at: = 0


func removed_shown() -> bool:
	return _rm_box != null and _rm_box.visible and Time.get_ticks_msec() - _rm_at < 3000


func show_removed(items: Array) -> void :
	if items.is_empty():
		return
	if not is_open("inv"):
		open("inv")
	_rm_at = Time.get_ticks_msec()
	var page: Control = _pages["inv"]
	const BW: = 440.0
	var rows: int = mini(items.size(), 4)
	var bh: float = 98.0 + rows * 34.0 + (18.0 if items.size() > 4 else 0.0) + 44.0
	if _rm_box == null:
		_rm_box = Panel.new()
		_rm_box.z_index = 45
		page.add_child(_rm_box)
	var sb: = UITheme.box(Color(0.043, 0.056, 0.095, 0.98), Color("d9774a"), 2, 8)
	sb.shadow_color = Color(0, 0, 0, 0.6)
	sb.shadow_size = 18
	_rm_box.add_theme_stylebox_override("panel", sb)
	_rm_box.size = Vector2(BW, bh)
	_rm_box.position = ((page.size - _rm_box.size) * 0.5).floor()
	for c in _rm_box.get_children():
		_rm_box.remove_child(c)
		c.queue_free()
	var title: = UITheme.label(L.t("rm_title" if items.size() == 1 else "rm_title_n"), 16, Color("ffb98f"), true)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.position = Vector2(12, 12)
	title.size = Vector2(BW - 24, 22)
	_rm_box.add_child(title)
	var txt: = UITheme.label(L.t("rm_text" if items.size() == 1 else "rm_text_n"), 12, UITheme.TEXT_DIM)
	txt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	txt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	txt.position = Vector2(20, 40)
	txt.size = Vector2(BW - 40, 40)
	_rm_box.add_child(txt)
	var y: = 84.0
	for k in rows:
		var it: Dictionary = items[k]
		var row: = Control.new()
		row.position = Vector2(30, y)
		row.size = Vector2(BW - 60, 30)
		row.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var icon_it: Dictionary = it
		row.draw.connect( func() -> void :
			row.draw_style_box(UITheme.box(Color(0, 0, 0, 0.35), Color(UITheme.item_color(icon_it), 0.5), 1, 4), Rect2(Vector2.ZERO, row.size))
			row.draw_texture_rect(Art.icon(icon_it), Rect2(4, 3, 24, 24), false, Color(1, 1, 1, 0.75))

			row.draw_line(Vector2(36, 15), Vector2(row.size.x - 8, 15), Color(0.85, 0.45, 0.3, 0.5), 1.0))
		_rm_box.add_child(row)
		var nl: = UITheme.label(L.item_name(it), 13, UITheme.item_color(it))
		nl.position = Vector2(66, y + 6)
		nl.size = Vector2(BW - 110, 18)
		nl.clip_text = true
		_rm_box.add_child(nl)
		y += 34.0
	if items.size() > 4:
		var more: = UITheme.label(L.t("rm_more", [items.size() - 4]), 12, UITheme.TEXT_DIM)
		more.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		more.position = Vector2(12, y)
		more.size = Vector2(BW - 24, 16)
		_rm_box.add_child(more)
		y += 18.0
	var ok: = Button.new()
	ok.text = L.t("rm_ok")
	ok.focus_mode = Control.FOCUS_NONE
	ok.size = Vector2(120, 30)
	ok.position = Vector2((BW - 120.0) * 0.5, bh - 42.0)
	ok.add_theme_font_size_override("font_size", 13)
	ok.pressed.connect( func() -> void : _rm_box.hide())
	_rm_box.add_child(ok)
	_rm_box.show()
	Sfx.play("error", 0.0)


func _verify_badge() -> Control:
	var pc: = PanelContainer.new()
	var sb: = UITheme.box(Color(0.06, 0.12, 0.2, 0.95), Color("8fd0ff", 0.7), 1, 5)
	sb.content_margin_left = 8
	sb.content_margin_right = 10
	sb.content_margin_top = 5
	sb.content_margin_bottom = 6
	pc.add_theme_stylebox_override("panel", sb)
	pc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var row: = HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	pc.add_child(row)

	var spin: = Control.new()
	spin.custom_minimum_size = Vector2(22, 22)
	spin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	spin.draw.connect( func() -> void :
		var ms: float = Time.get_ticks_msec() * 0.004
		var c: = Vector2(11, 11)
		spin.draw_arc(c, 9.0, ms, ms + PI * 1.3, 20, Color("8fd0ff"), 2.0, true)
		spin.draw_arc(c, 9.0, ms + PI * 1.3, ms + TAU, 10, Color("8fd0ff", 0.2), 2.0, true)
		UITheme.poly(spin, PackedVector2Array([c + Vector2(-3.5, -5), c + Vector2(3.5, -5), c]), Color("cfe9ff"))
		UITheme.poly(spin, PackedVector2Array([c + Vector2(-3.5, 5), c + Vector2(3.5, 5), c]), Color("cfe9ff", 0.7)))
	var tw: = spin.create_tween().set_loops()
	tw.tween_callback(spin.queue_redraw).set_delay(0.03)
	row.add_child(spin)
	var col: = VBoxContainer.new()
	col.add_theme_constant_override("separation", 0)
	row.add_child(col)
	col.add_child(UITheme.label(L.t("verify_head"), 13, Color("cfe9ff"), true))
	col.add_child(UITheme.label(L.t("verify_sub"), 11, Color("8fb8d8")))
	return pc


func _item_card(item: Dictionary, cmp: Variant, ctx: String, equipped: bool, effect: bool) -> Control:
	var hero: Dictionary = sim.st["hero"]
	var col: Color = UITheme.item_color(item)
	var card: = PanelContainer.new()
	UITheme.style_card(card, col, UITheme.item_tier(item))
	card.custom_minimum_size = Vector2(262, 0)
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.set_meta("equipped", equipped)
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 0)
	card.add_child(box)
	if equipped:
		var tag: = PanelContainer.new()
		var tsb: = UITheme.box(Color("3a2a10"), Color("c9a052"), 1, 2, 10, 0)
		tag.add_theme_stylebox_override("panel", tsb)
		tag.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		tag.custom_minimum_size = Vector2(0, TIP_TAG_H - 2)
		tag.add_child(UITheme.label(L.t("tip_equipped"), 12, UITheme.GOLD))
		box.add_child(tag)
		box.add_child(_spacer(2))
	elif cmp != null:
		box.add_child(_spacer(TIP_TAG_H))

	var band: = PanelContainer.new()
	var band_box: = UITheme.box(Color(0, 0, 0, 0), Color(0, 0, 0, 0), 0, 0, 14, 5)
	band.add_theme_stylebox_override("panel", band_box)
	band.draw.connect( func() -> void :
		var bw: float = band.size.x
		var bh: float = band.size.y
		var dk: = Color(col.darkened(0.7), 0.95)
		var md: = Color(col.darkened(0.45), 0.95)
		UITheme.polyc(band, PackedVector2Array([Vector2(8, 0), Vector2(bw - 8, 0), Vector2(bw, bh * 0.5), Vector2(bw - 8, bh), Vector2(8, bh), Vector2(0, bh * 0.5)]), 
			PackedColorArray([md, md, dk, dk, dk, dk]))
		var gl: = Color("ffd76a") if ForgeData.is_shiny(item) else Color("c9a052")
		band.draw_polyline(PackedVector2Array([Vector2(8, 0), Vector2(bw - 8, 0), Vector2(bw, bh * 0.5), Vector2(bw - 8, bh), Vector2(8, bh), Vector2(0, bh * 0.5), Vector2(8, 0)]), gl, 1.5, true)
		band.draw_line(Vector2(10, 2.5), Vector2(bw - 10, 2.5), Color(col.lightened(0.3), 0.35), 1.0)
		for ex: float in [5.0, bw - 5.0]:
			var e: = Vector2(ex, bh * 0.5)
			UITheme.poly(band, PackedVector2Array([e + Vector2(0, -4), e + Vector2(4, 0), e + Vector2(0, 4), e + Vector2(-4, 0)]), gl.lightened(0.2)))
	band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	band.set_meta("band", true)
	var title: = UITheme.outline(UITheme.label(L.item_name(item), 17, col.lightened(0.18), true), 5, Color(0, 0, 0, 0.85))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.set_meta("title", true)
	band.add_child(title)
	if ForgeData.is_shiny(item):
		band.add_child(ShinyGlint.new("band"))
	box.add_child(band)
	box.add_child(_spacer(3))
	if Items.greater_count(item) > 0:

		var grow: = HBoxContainer.new()
		grow.alignment = BoxContainer.ALIGNMENT_CENTER
		grow.add_theme_constant_override("separation", 6)
		grow.mouse_filter = Control.MOUSE_FILTER_IGNORE
		grow.set_meta("greater", Items.greater_count(item))
		var gst: = Sparkles.new()
		gst.count = Items.greater_count(item)
		grow.add_child(gst)
		var gtag: = UITheme.label(L.greater_text(Items.greater_count(item)).to_upper(), 12, UITheme.GREATER)
		gtag.add_theme_font_override("font", UITheme.font_bold)
		grow.add_child(gtag)
		box.add_child(grow)
	if Items.corrupted(item):
		var ctag: = UITheme.label(L.t("tip_corrupted").to_upper(), 12, UITheme.CORRUPT)
		ctag.add_theme_font_override("font", UITheme.font_bold)
		ctag.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		ctag.set_meta("corrupted", true)
		box.add_child(ctag)
	box.add_child(_spacer(5))

	var head: = VBoxContainer.new()
	head.add_theme_constant_override("separation", 4)
	head.alignment = BoxContainer.ALIGNMENT_CENTER
	head.set_meta("hlo_head", true)
	box.add_child(head)
	var icon_row: = HBoxContainer.new()
	icon_row.alignment = BoxContainer.ALIGNMENT_CENTER
	icon_row.add_theme_constant_override("separation", 0)
	icon_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(icon_row)
	var frame: = Panel.new()
	frame.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	frame.draw.connect( func() -> void :
		frame.draw_rect(Rect2(Vector2.ZERO, frame.size), Color("070a14"))
		UiFx.glow_at(frame, frame.size * 0.5, frame.size.x * 0.66, Color(col, UITheme.SLOT_GLOW[UITheme.item_tier(item)] * 1.3))
		frame.draw_arc(frame.size * 0.5, frame.size.x * 0.44, 0, TAU, 48, Color(col, 0.18), 1.0, true)
		UITheme.draw_slot_frame(frame, frame.size, col, UITheme.item_tier(item)))
	frame.custom_minimum_size = Vector2(84, 84)
	frame.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	frame.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	var icon: = TextureRect.new()
	icon.texture = Art.icon(item)
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS if str(item["base"]).begins_with("w/") else CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.position = Vector2(7, 7)
	icon.size = Vector2(70, 70)
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	frame.add_child(icon)
	if ForgeData.is_shiny(item):
		icon.material = Art.shiny()
		frame.add_child(ShinyGlint.new("frame"))
	icon_row.add_child(frame)
	var info: = VBoxContainer.new()
	info.add_theme_constant_override("separation", -2)
	info.alignment = BoxContainer.ALIGNMENT_CENTER
	head.add_child(info)
	if Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")) and item.has("ilvl"):

		var ilb: = ILvlBadge.make(Items.item_level(item), ForgeData.craft_best(item), UITheme.item_color(item) if Items.is_kon(item) else null)
		ilb.size_flags_horizontal = Control.SIZE_SHRINK_END
		var ilr: = Control.new()
		ilr.custom_minimum_size = Vector2(10, 0)
		ilr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var pad_l: = Control.new()
		pad_l.custom_minimum_size = Vector2(68, 0)
		pad_l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		if int(item.get("up", 0)) > 0:

			var upb: = UpBadge.make(int(item["up"]))
			upb.position = Vector2(0, 0)
			upb.size = Vector2(58, 62)
			pad_l.add_child(upb)
		icon_row.add_child(ilr)
		icon_row.add_child(ilb)
		icon_row.add_child(pad_l)
		icon_row.move_child(pad_l, 0)
	if NetClient.is_pending(item):

		box.add_child(_spacer(4))
		box.add_child(_verify_badge())
	var rar_text: String = L.t("rar_kon") if Items.is_kon(item) else (L.t("rar_abyssal") if item.get("aby", false) else L.rar_name(item))

	var kind_text: String = L.t("w_" + str(item["wtype"])) if str(item.get("slot", "")) == "weapon" and str(item.get("wtype", "")) != "" else L.t("slot_" + str(item["slot"]))
	info.add_child(UITheme.label("%s %s" % [rar_text, kind_text], 13, col.darkened(0.1)))
	if Items.is_uber_rare(item):

		info.add_child(_spacer(4))
		info.add_child(UberChip.new(L.t("rar_uber_rare").to_upper()))
	if ForgeData.is_shiny(item):
		info.add_child(_spacer(4))
		var chip: = ShinyGlint.new("chip", L.t("shiny").to_upper())
		chip.set_meta("shiny_chip", true)
		info.add_child(chip)
	var st: Dictionary = item["stats"]
	var old: Dictionary = cmp["stats"] if cmp != null else {}


	var kon_lines: Array = kon_base_lines(item) if Items.is_kon(item) else []
	var kon_new: = {}
	for kl: Array in kon_lines:
		kon_new[str(kl[0])] = int(kl[1])
	var kon_old: = {}
	if cmp != null and Items.is_kon(cmp):
		for kl: Array in kon_base_lines(cmp):
			kon_old[str(kl[0])] = int(kl[1])
		old = kon_old
	var val_old: = func(key: String) -> int:
		return int(kon_old.get(key, 0)) if not kon_old.is_empty() else Items.stat_of(cmp, key)
	var d: = func(key: String) -> int:
		if cmp == null:
			return 0
		return (int(kon_new.get(key, 0)) if not kon_new.is_empty() else Items.stat_of(item, key)) - int(val_old.call(key))

	var cor_key: String = str(item["cor"].get("k", "")) if Items.corrupted(item) and int(item["cor"].get("o", 0)) == 1 else ""
	var shown: Array = []
	if st.has("wdmg"):
		shown = ["wdmg", "wspd"]
		var dmg: int = Items.stat_of(item, "wdmg")
		var spd: int = Items.stat_of(item, "wspd")
		_tip_line(info, L.t("tip_damage", [L.num(dmg)]), 19, UITheme.CORRUPT if cor_key == "wdmg" else UITheme.TEXT, "wdmg", d.call("wdmg")).get_child(0).add_theme_font_override("font", UITheme.font_bold)
		_tip_line(info, L.t("tip_speed", [L.hundredths(spd)]), 13, UITheme.CORRUPT if cor_key == "wspd" else UITheme.TEXT_DIM, "wspd", d.call("wspd"))
		var dps_d: int = dmg * spd / 10 - Items.stat_of(cmp, "wdmg") * Items.stat_of(cmp, "wspd") / 10 if cmp != null else 0
		_tip_line(info, L.t("tip_dps", [L.dec(dmg * spd / 10)]), 13, UITheme.TEXT_DIM, "dps", dps_d)
	elif kon_new.has("armor"):

		shown = ["armor"]
		_tip_line(info, L.t("tip_armor", [L.num(int(kon_new["armor"]))]), 19, UITheme.TEXT, "armor", d.call("armor")).get_child(0).add_theme_font_override("font", UITheme.font_bold)
	elif st.has("armor") and not ("armor" in item["affixes"]):
		shown = ["armor"]
		_tip_line(info, L.t("tip_armor", [L.num(Items.stat_of(item, "armor"))]), 19, UITheme.CORRUPT if cor_key == "armor" else UITheme.TEXT, "armor", d.call("armor")).get_child(0).add_theme_font_override("font", UITheme.font_bold)

	_center_box(info)
	var group_now: = "fixed"
	for line: Array in L.item_lines(item):
		var key: String = line[1]
		if key in shown:
			continue
		var group: String = line[2]
		if group != group_now:
			group_now = group
			box.add_child(_spacer(5))
			box.add_child(_tip_head(L.t("tip_" + group)))
		elif group == "fixed" and box.get_child_count() > 0 and box.get_child(-1) == head:
			box.add_child(_spacer(5))
		var line_col: Color = UITheme.CORRUPT if key == cor_key else (UITheme.TEXT if group == "fixed" else TIP_BLUE)
		var great: bool = Items.is_greater(item, key)
		if great and key != cor_key:
			line_col = UITheme.GREATER
		var stat_row: = _tip_line(box, str(line[0]), 14, line_col, key, d.call(key))
		stat_row.set_meta("stat", key)

		var tr: int = ForgeData.tier(item, key)
		if (tr >= 1 or great) and group != "fixed":
			stat_row.add_child(_tier_badge(0 if great else tr, str(item.get("bd", "")) == key))
			stat_row.move_child(stat_row.get_child(-1), 0)

			var rg: Array = ForgeData.tier_range(item, key) if not great else []
			if not rg.is_empty() and int(rg[1]) > int(rg[0]):
				var rgl: = UITheme.label("[%s-%s]" % [L.stat_num(key, int(rg[0])), L.stat_num(key, int(rg[1]))], 12, Color(UITheme.TEXT_DIM, 0.85))
				rgl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
				rgl.set_meta("range", key)
				stat_row.add_child(rgl)
				stat_row.move_child(rgl, 2)
		if great:
			stat_row.set_meta("greater", true)
	if not kon_lines.is_empty():

		box.add_child(_spacer(5))
		box.add_child(_tip_head(L.t("tip_secondary")))
		for kl: Array in kon_lines:
			if str(kl[0]) == "armor":
				continue
			_tip_line(box, L.stat_line(str(kl[0]), int(kl[1])), 14, TIP_BLUE, str(kl[0]), d.call(str(kl[0]))).get_child(0).set_meta("kon_base", str(kl[0]))

	if Items.forge_item_error(item) == "":

		if str(item.get("slot", "")) == "weapon" and str(item.get("wtype", "")) != "":
			var wt: String = str(item["wtype"])
			var miss: int = 0
			for sid: Variant in sim.ability_slots():
				if str(sid) != "" and Defs.ABILITIES.has(str(sid)) and not (wt in Defs.ABILITIES[str(sid)].get("wt", [])):
					miss += 1
			if miss > 0:
				box.add_child(_spacer(5))
				var ml: = UITheme.label(L.t("tip_wmiss_1") if miss == 1 else L.t("tip_wmiss_n", [miss]), 12, UITheme.BAD)
				ml.set_meta("wmiss", miss)
				ml.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
				box.add_child(ml)
	elif Items.forge_item_error(item) == "forge_legendary" and not item["affixes"].is_empty():
		box.add_child(_spacer(5))
		box.add_child(UITheme.label(L.t("tip_legend_fixed"), 12, Color(0.75, 0.78, 0.85)))

	for m: Array in Items.corrupt_mods(item):
		box.add_child(_spacer(5))
		box.add_child(_tip_head(L.t("tip_cor_extra")))
		var cl: = UITheme.label(L.stat_line(str(m[0]), int(m[1])), 14, UITheme.CORRUPT)
		cl.set_meta("cor_extra", str(m[0]))
		box.add_child(cl)

	var seals: int = int(item.get("seals", 0))
	if item.get("aby", false) and seals > 0:
		box.add_child(_spacer(5))
		box.add_child(_tip_head(L.t("tip_sealed")))
		for i in seals:
			var sl: = UITheme.label(L.t("tip_seal_line"), 14, UITheme.ABYSSAL)
			sl.set_meta("seal", i)
			box.add_child(sl)
		var how: = UITheme.label(L.t("tip_seal_how"), 12, Color(UITheme.TEXT_DIM, 0.85))
		box.add_child(how)

	if Items.is_divine(item):
		box.add_child(_spacer(5))
		var dcol: Color = UITheme.RARITY[clampi(Defs.Rarity.DIVINE, 0, UITheme.RARITY.size() - 1)]
		var deff: Dictionary = Items.divine_effect(item)
		if deff.is_empty():
			box.add_child(_tip_head(L.t("tip_unique_divine")))
			var blank: bool = Items.is_primal_blank(item)
			var dl: = UITheme.label(L.t("tip_primal_blank" if blank else "tip_divine_unknown"), 14, Color(dcol, 0.75))
			dl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			dl.custom_minimum_size = Vector2(232, 0)
			dl.set_meta("divine_unknown", true)
			box.add_child(dl)
		else:
			box.add_child(UITheme.label(L.t("tip_divine_known", [L.x(str(deff["name"]))]), 12, UITheme.TEXT_DIM))
			var dk: = UITheme.label(L.uq_desc(deff), 14, dcol)
			dk.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			dk.custom_minimum_size = Vector2(232, 0)
			dk.set_meta("unique", str(item["dv"]))
			box.add_child(dk)

	if Items.is_mythic_blank(item):
		box.add_child(_spacer(5))
		var mcol: Color = UITheme.RARITY[Defs.Rarity.MYTHIC]
		box.add_child(_tip_head(L.t("tip_unique_mythic")))
		var ml: = UITheme.label(L.t("tip_mythic_blank"), 14, Color(mcol, 0.8))
		ml.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		ml.custom_minimum_size = Vector2(232, 0)
		ml.set_meta("mythic_unknown", true)
		box.add_child(ml)

	if Items.bound_sigil(item) != "":
		_sigil_lines(box, Items.bound_sigil(item), true)
	_uber_lines(box, item)
	var unique: Dictionary = {} if Items.is_divine(item) or Items.bound_sigil(item) != "" else Sim.unique_of(item)
	if not unique.is_empty():
		box.add_child(_spacer(5))
		var urar: int = int(unique.get("rar", 3))
		var is_kon: bool = Items.is_kon(item)
		box.add_child(UITheme.label(L.t("tip_kon" if is_kon else ("tip_unique_divine" if urar >= Defs.Rarity.DIVINE else ("tip_unique_mythic" if urar == Defs.Rarity.MYTHIC else "tip_unique"))), 12, UITheme.TEXT_DIM))
		var ul: = UITheme.label(L.uq_desc(unique), 14, UITheme.KON.lightened(0.18) if is_kon else UITheme.RARITY[clampi(int(unique.get("rar", 3)), 3, UITheme.RARITY.size() - 1)])
		ul.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		ul.custom_minimum_size = Vector2(232, 0)
		ul.set_meta("unique", str(item["kon"]) if is_kon else str(item["uq"]))
		box.add_child(ul)
		if is_kon:
			box.add_child(_spacer(5))
			var kr: = UITheme.label(L.t("tip_kon_rules"), 12, Color(UITheme.KON, 0.8))
			kr.set_meta("kon_rules", true)
			box.add_child(kr)

	var soc: Array = Items.sockets(item)
	if not soc.is_empty():
		box.add_child(_spacer(5))
		box.add_child(_tip_head(L.t("tip_sockets")))
		for i in soc.size():
			var gem: String = str(soc[i])
			var row: = HBoxContainer.new()
			row.add_theme_constant_override("separation", 5)
			row.mouse_filter = Control.MOUSE_FILTER_IGNORE
			row.set_meta("socket", i)
			if gem != "":
				var gi: = TextureRect.new()
				gi.texture = Art.tex("icons/gems/" + gem)
				gi.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
				gi.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
				gi.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
				gi.custom_minimum_size = Vector2(17, 17)
				gi.mouse_filter = Control.MOUSE_FILTER_IGNORE
				row.add_child(gi)
				row.add_child(UITheme.label(L.gem_line(gem, str(item["slot"])), 14, UITheme.gem_color(gem)))
			else:
				row.add_child(UITheme.label("◇  " + L.t("gem_empty"), 14, Color(UITheme.TEXT_DIM, 0.9)))
			box.add_child(row)




	_tip_rule(box)
	var foot: = HBoxContainer.new()
	box.add_child(foot)
	var price: = HBoxContainer.new()
	price.add_theme_constant_override("separation", 3)
	price.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	price.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	var coin: = TextureRect.new()
	coin.texture = Art.tex("icons/ui/gold")
	coin.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	coin.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	coin.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	coin.custom_minimum_size = Vector2(16, 16)
	coin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	price.add_child(coin)
	price.add_child(UITheme.label(L.num(sim.sell_price(item)), 14, UITheme.GOLD))
	var pchip: = PanelContainer.new()
	pchip.add_theme_stylebox_override("panel", UITheme.box(Color("1a1408"), Color("6a5226"), 1, 3, 8, 2))
	pchip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pchip.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	pchip.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	price.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	pchip.add_child(price)
	foot.add_child(pchip)
	var fgap: = Control.new()
	fgap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fgap.mouse_filter = Control.MOUSE_FILTER_IGNORE
	foot.add_child(fgap)
	var req: = VBoxContainer.new()
	req.add_theme_constant_override("separation", -2)
	foot.add_child(req)
	var right: = func(text: String, c: Color) -> void :
		var l: = UITheme.label(text, 13, c)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		req.add_child(l)
	if Items.is_kon(item):
		right.call(L.t("tip_kon_req"), UITheme.TEXT)
	else:
		right.call(L.t("tip_req_level", [int(item["ilvl"])]), UITheme.BAD if int(item["ilvl"]) > int(hero["lvl"]) else UITheme.TEXT)



	if Items.corrupted(item):
		var cn: = UITheme.label(L.t("tip_cor_note"), 12, Color(UITheme.CORRUPT, 0.85))
		cn.set_meta("cor_note", true)
		box.add_child(cn)

	if ctx in ["inv", "chest", "loot"] and ((Items.is_divine(item) and not Items.divine_known(item)) or Items.is_mythic_blank(item)):
		box.add_child(_spacer(5))
		var rs: = PanelContainer.new()
		rs.add_theme_stylebox_override("panel", UITheme.box(Color(UITheme.item_color(item), 0.14), Color(UITheme.item_color(item), 0.7), 1, 3, 8, 4))
		rs.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var rl: = UITheme.label(L.t("itip_mythic_research" if Items.is_mythic_blank(item) else "itip_divine_research"), 14, UITheme.item_color(item).lightened(0.35))
		rl.add_theme_font_override("font", UITheme.font_bold)
		rs.add_child(rl)
		rs.set_meta("research", true)
		box.add_child(rs)
	return card



static var _wfit_n: = {}
static func _skills_for_weapon(wt: String) -> int:
	if not _wfit_n.has(wt):
		var n: = 0
		for id: String in Defs.ABILITIES:
			if wt in Defs.ABILITIES[id].get("wt", []) and SkillData.SKILLS.has(id):
				n += 1
		_wfit_n[wt] = n
	return int(_wfit_n[wt])


func kon_base_lines(item: Dictionary) -> Array:
	var out: Array = []
	var primary: String = str(Defs.CLASSES[str(sim.st["hero"]["cls"])]["primary"])
	for m: Array in Items.kon_mods(item):
		out.append([primary if str(m[0]) == "main" else str(m[0]), int(m[1])])
	return out



func mats_text(d: Dictionary) -> String:
	var parts: Array = []
	for id: String in Defs.ALL_MATS:
		if d.has(id):
			parts.append("%d %s" % [int(d[id]), L.t("mat_" + id)])
	return ", ".join(parts)


func _detail_btn(text: String, parent: Control = null) -> Button:
	var b: = Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(0, 28)
	if parent == null:

		b.focus_mode = Control.FOCUS_NONE
		b.custom_minimum_size = Vector2(58, 28)
		b.add_theme_font_size_override("font_size", 13)
	(_detail if parent == null else parent).add_child(b)
	return b


func _spacer(h: float) -> Control:
	var c: = Control.new()
	c.custom_minimum_size = Vector2(0, h)
	return c






func _build_loot() -> void :
	var p: = _page("loot")
	_loot_count = UITheme.label("", 14, UITheme.TEXT_DIM)
	_loot_count.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_loot_count.position = Vector2(280, 0)
	_loot_count.size = Vector2(98, 20)
	p.add_child(_loot_count)

	_loot_back = UiFx.Backdrop.new(UiFx.accent("loot"))
	_loot_back.position = Vector2(-6, 16)
	_loot_back.size = Vector2(388, 120)
	_loot_back.focus = Vector2(0.5, 0.5)
	_loot_back.glow = 0.9
	_loot_back.glow_a = 0.8
	p.add_child(_loot_back)
	var loot_air: = UiFx.Motes.new("mote", Color("ffe08a"), 8, 0.8)
	loot_air.set_anchors_preset(Control.PRESET_FULL_RECT)
	_loot_back.add_child(loot_air)

	for n in ((Defs.LOOT_CAP_MAX + 6) / 7) * 7:
		var s: = ItemSlot.new(50)
		s.ctx = "loot"
		_wire_hover(s)
		s.position = Vector2((n % 7) * 54, 22 + (n / 7) * 54)
		s.clicked.connect(_on_loot_clicked)
		p.add_child(s)
		_loot_slots.append(s)

	_loot_rest = Control.new()
	_loot_rest.size = Vector2(400, 264)
	p.add_child(_loot_rest)
	_loot_take = Button.new()
	_loot_take.position = Vector2(0, 0)
	_loot_take.size = Vector2(116, 28)
	_loot_take.pressed.connect( func() -> void : _send({"a": "take_all"}))
	_loot_rest.add_child(_loot_take)

	_loot_salv_all = Button.new()
	_loot_salv_all.position = Vector2(120, 0)
	_loot_salv_all.size = Vector2(118, 28)
	_loot_salv_all.pressed.connect( func() -> void : _send({"a": "loot_salvage_all"}))
	_loot_rest.add_child(_loot_salv_all)
	_loot_sell = Button.new()
	_loot_sell.position = Vector2(242, 0)
	_loot_sell.size = Vector2(136, 28)
	_loot_sell.pressed.connect( func() -> void : _send({"a": "loot_sell_all"}))
	_loot_rest.add_child(_loot_sell)
	_loot_filter_lbl = UITheme.label("", 14, UITheme.TEXT_DIM)
	_loot_filter_lbl.position = Vector2(2, 38)
	_loot_rest.add_child(_loot_filter_lbl)
	for r in 4:
		var b: = Button.new()
		b.toggle_mode = true
		b.position = Vector2(r * 126, 62)
		b.size = Vector2(70, 28)
		b.add_theme_font_size_override("font_size", 12)
		b.visible = r < 3
		var rr: = r
		b.toggled.connect( func(on: bool) -> void : _send({"a": "sellfilter", "rar": rr, "on": on}))
		_loot_rest.add_child(b)
		_loot_filters.append(b)

	_loot_other = Button.new()
	_loot_other.toggle_mode = true
	_loot_other.position = Vector2(0, 94)
	_loot_other.size = Vector2(378, 28)
	_loot_other.toggled.connect( func(on: bool) -> void : _send({"a": "sellfilter", "other": true, "on": on}))
	_loot_rest.add_child(_loot_other)

	_loot_salv = Button.new()
	_loot_salv.toggle_mode = true
	_loot_salv.position = Vector2(0, 126)
	_loot_salv.size = Vector2(378, 28)
	_loot_salv.toggled.connect( func(on: bool) -> void : _send({"a": "salvagefilter", "on": on}))
	_loot_rest.add_child(_loot_salv)
	_build_loot_keep()
	_style_loot()
	_relayout_loot()
	_loot_hint = UITheme.label("", 12, Color(UITheme.TEXT_DIM, 0.8))
	_loot_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_loot_hint.position = Vector2(0, 300)
	_loot_hint.size = Vector2(400, 32)
	_loot_rest.add_child(_loot_hint)
	_layout_loot(2)



const LOOT_REST_H: = 244.0
const LOOT_IL_STEP: = 10



func _build_loot_keep() -> void :
	var head: = UITheme.label(L.t("loot_adv_head"), 13, UITheme.GOLD, true)
	head.position = Vector2(2, 172)
	head.set_meta("keep_head", true)
	_loot_rest.add_child(head)
	_loot_keep_on = _loot_small_btn("", Vector2(298, 168), Vector2(80, 24))
	_loot_keep_on.toggle_mode = true
	_loot_keep_on.toggled.connect( func(on: bool) -> void : _send({"a": "sellfilter", "keep_on": on}))
	_loot_reset = _loot_small_btn(L.t("loot_reset"), Vector2(268, 34), Vector2(110, 24))
	_loot_reset.clip_text = true
	_loot_reset.add_theme_font_size_override("font_size", 12)

	_loot_keep_up = _loot_small_btn("", Vector2(0, 198), Vector2(378, 28))
	_loot_keep_up.toggle_mode = true
	_loot_keep_up.toggled.connect( func(on: bool) -> void : _send({"a": "sellfilter", "keep_up": on}))
	_loot_reset.set_meta("loot_reset", true)
	_loot_reset.pressed.connect( func() -> void :
		if wins.has("loot"):
			wins["loot"].ask(L.t("loot_reset_ask"), L.t("loot_reset"), L.t("ask_cancel"), func() -> void : _send({"a": "sellfilter", "reset": true})))
	var il_l: = UITheme.label(L.t("loot_keep_il"), 14, UITheme.TEXT_DIM)
	il_l.position = Vector2(2, 235)
	il_l.set_meta("fit_w", 82.0)
	il_l.set_meta("keep_il_l", true)
	_loot_rest.add_child(il_l)
	_loot_keep_minus = _loot_small_btn("−", Vector2(86, 230), Vector2(30, 28))
	_loot_keep_minus.pressed.connect( func() -> void : _loot_step_il(-1))
	_loot_keep_plus = _loot_small_btn("+", Vector2(226, 230), Vector2(30, 28))
	_loot_keep_plus.pressed.connect( func() -> void : _loot_step_il(1))
	var ilbox: = Panel.new()
	ilbox.add_theme_stylebox_override("panel", UITheme.box(Color(0, 0, 0, 0.35), UITheme.BORDER, 1, 3))
	ilbox.position = Vector2(120, 230)
	ilbox.size = Vector2(102, 28)
	ilbox.mouse_filter = Control.MOUSE_FILTER_STOP
	ilbox.tooltip_text = ""
	ilbox.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			if ev.button_index == MOUSE_BUTTON_WHEEL_UP:
				_loot_step_il(1)
			elif ev.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_loot_step_il(-1)
			elif ev.button_index == MOUSE_BUTTON_RIGHT:
				_send({"a": "sellfilter", "keep_il": 0}))
	_loot_rest.add_child(ilbox)
	_loot_keep_il = UITheme.label("", 15, UITheme.TEXT)
	_loot_keep_il.add_theme_font_override("font", UITheme.font_bold)
	_loot_keep_il.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_loot_keep_il.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_loot_keep_il.size = ilbox.size
	_loot_keep_il.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ilbox.add_child(_loot_keep_il)
	var hint: = UITheme.label("", 11, Color(UITheme.TEXT_DIM, 0.75))
	hint.position = Vector2(262, 229)
	hint.size = Vector2(118, 30)
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hint.max_lines_visible = 2
	hint.set_meta("keep_il_hint", true)
	_loot_rest.add_child(hint)
	var st_l: = UITheme.label(L.t("loot_keep_stats_l"), 14, UITheme.TEXT_DIM)
	st_l.position = Vector2(2, 267)
	st_l.set_meta("fit_w", 82.0)
	st_l.set_meta("keep_st_l", true)
	_loot_rest.add_child(st_l)
	_loot_keep_stats = _loot_small_btn("", Vector2(86, 262), Vector2(190, 28))
	_loot_keep_stats.pressed.connect( func() -> void : _loot_keep_open(true))
	_loot_keep_tier = _loot_small_btn("", Vector2(282, 262), Vector2(96, 28))
	_loot_keep_tier.tooltip_text = ""
	_loot_keep_tier.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_RIGHT and sim != null:
			_send({"a": "sellfilter", "keep_tier": (int(sim.st["sellk"]["tier"]) + 1) % (ForgeData.TIERS + 1)}))
	_loot_keep_tier.pressed.connect( func() -> void :
		if sim != null:
			_send({"a": "sellfilter", "keep_tier": (int(sim.st["sellk"]["tier"]) + ForgeData.TIERS) % (ForgeData.TIERS + 1)}))
	_loot_keep_list = UITheme.label("", 12, Color(UITheme.TEXT_DIM, 0.9))
	_loot_keep_list.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_loot_keep_list.position = Vector2(0, 230)
	_loot_keep_list.size = Vector2(378, 30)
	_loot_keep_list.visible = false

	_loot_sum = RichTextLabel.new()
	_loot_sum.bbcode_enabled = true
	_loot_sum.fit_content = false
	_loot_sum.scroll_active = false
	_loot_sum.position = Vector2(2, 304)
	_loot_sum.size = Vector2(376, 40)
	_loot_sum.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_loot_sum.add_theme_font_size_override("normal_font_size", 12)
	_loot_sum.add_theme_font_size_override("bold_font_size", 12)
	_loot_sum.add_theme_font_override("bold_font", UITheme.font_bold)
	_loot_rest.add_child(_loot_sum)
	_loot_keep_list.max_lines_visible = 2
	_loot_keep_list.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	_loot_rest.add_child(_loot_keep_list)


	var p: Control = _loot_rest.get_parent()
	_loot_keep_view = Panel.new()
	_loot_keep_view.add_theme_stylebox_override("panel", UITheme.box(Color(0.043, 0.048, 0.063, 0.98), UITheme.BORDER, 1, 4))
	_loot_keep_view.position = Vector2(-6, -4)
	_loot_keep_view.size = Vector2(400, 300)
	_loot_keep_view.visible = false
	_loot_keep_view.z_index = 5
	p.add_child(_loot_keep_view)
	var vt: = UITheme.label(L.t("loot_keep_pick"), 15, UITheme.GOLD, true)
	vt.position = Vector2(12, 8)
	vt.set_meta("keep_pick_t", true)
	_loot_keep_view.add_child(vt)
	var sc: = ScrollContainer.new()
	sc.position = Vector2(6, 34)
	sc.size = Vector2(388, 220)
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_loot_keep_view.add_child(sc)
	_loot_keep_grid = GridContainer.new()
	_loot_keep_grid.columns = 2
	_loot_keep_grid.add_theme_constant_override("h_separation", 4)
	_loot_keep_grid.add_theme_constant_override("v_separation", 4)
	sc.add_child(_loot_keep_grid)
	var keys: Array = Sim.sell_keep_keys().duplicate()
	keys.sort_custom( func(a: String, b: String) -> bool: return _keep_name(a).naturalnocasecmp_to(_keep_name(b)) < 0)
	for k: String in keys:
		var b: = Button.new()
		b.toggle_mode = true
		b.focus_mode = Control.FOCUS_NONE
		b.custom_minimum_size = Vector2(186, 26)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.clip_text = true
		b.add_theme_font_size_override("font_size", 12)
		b.text = _keep_name(k)
		b.tooltip_text = _keep_name(k)
		var kk: String = k
		b.toggled.connect( func(on: bool) -> void : _loot_keep_toggle(kk, on))
		_loot_keep_grid.add_child(b)
		_loot_keep_btns[k] = b
	_loot_keep_note = UITheme.label("", 12, UITheme.TEXT_DIM)
	_loot_keep_note.position = Vector2(12, 0)
	_loot_keep_view.add_child(_loot_keep_note)
	var done: = _loot_small_btn(L.t("loot_keep_done"), Vector2(286, 0), Vector2(100, 28))
	done.reparent(_loot_keep_view)
	done.set_meta("keep_done", true)
	done.pressed.connect( func() -> void : _loot_keep_open(false))
	var clear: = _loot_small_btn(L.t("loot_keep_clear"), Vector2(180, 0), Vector2(100, 28))
	clear.reparent(_loot_keep_view)
	clear.set_meta("keep_clear", true)
	clear.pressed.connect( func() -> void : _send({"a": "sellfilter", "keep_clear": true}))
	_loot_keep_view.resized.connect( func() -> void :
		var y: float = _loot_keep_view.size.y - 36
		_loot_keep_note.position.y = y + 6
		for c: Node in _loot_keep_view.get_children():
			if c is Button:
				c.position.y = y)


static func _keep_name(k: String) -> String:
	if k == "main":
		return L.t("loot_keep_main")
	var n: String = L.stat_name(k)

	if k.ends_with("_bp"):
		var base: String = k.trim_suffix("_bp")
		if L.has("a_" + base) and L.stat_name(base) == n:
			return n + " %"
		for o: String in Sim.sell_keep_keys():
			if o != k and not o.ends_with("_bp") and L.stat_name(o) == n:
				return n + " %"
	return n



const LOOT_TAKE_COL: = Color("7fcf7a")
const LOOT_SELL_COL: = Color("e9b85a")
const LOOT_MODE_COL: = Color("8fb4ff")
const LOOT_KEEP_COL: = Color("e0c070")


func _style_loot() -> void :
	for pr: Array in [[30.0, 130.0], [164.0, 132.0]]:
		var bg: = Panel.new()
		bg.add_theme_stylebox_override("panel", UITheme.box(Color(0.03, 0.035, 0.05, 0.6), Color(UITheme.BORDER_HI, 0.22), 1, 6))
		bg.position = Vector2(-4, float(pr[0]))
		bg.size = Vector2(386, float(pr[1]))
		bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
		bg.set_meta("loot_bg", true)
		_loot_rest.add_child(bg)
		_loot_rest.move_child(bg, 0)
	UITheme.accent_btn(_loot_take, LOOT_TAKE_COL)
	_loot_take.icon = Art.tex("icons/ui/loot_chest")
	UITheme.accent_btn(_loot_sell, LOOT_SELL_COL)
	_loot_sell.icon = Art.tex("icons/ui/gold")
	UITheme.accent_btn(_loot_salv_all, Color("c9a0ff"))
	_loot_salv_all.icon = Art.tex("icons/ui/mat_ash")
	for b: Button in [_loot_take, _loot_salv_all, _loot_sell]:
		b.expand_icon = true
		b.add_theme_constant_override("icon_max_width", 18)
		b.add_theme_font_override("font", UITheme.font_bold)
		b.add_theme_font_size_override("font_size", 13)
		b.clip_text = true
	for r in _loot_filters.size():
		UITheme.accent_btn(_loot_filters[r], UITheme.RARITY[r], true)
		_loot_filters[r].add_theme_font_override("font", UITheme.font_bold)
	UITheme.accent_btn(_loot_other, LOOT_MODE_COL, true)
	UITheme.accent_btn(_loot_salv, Color("c9a0ff"), true)
	UITheme.accent_btn(_loot_reset, Color("e0675a"))
	UITheme.accent_btn(_loot_keep_on, UITheme.GREEN, true)
	UITheme.accent_btn(_loot_keep_up, UITheme.GREEN, true)
	_loot_keep_up.add_theme_font_override("font", UITheme.font_bold)
	for b: Button in [_loot_keep_minus, _loot_keep_plus]:
		UITheme.accent_btn(b, Color("9aa6c0"))
	UITheme.accent_btn(_loot_keep_stats, LOOT_KEEP_COL)
	UITheme.accent_btn(_loot_keep_tier, LOOT_KEEP_COL)
	_loot_filter_lbl.add_theme_font_override("font", UITheme.font_title)
	_loot_filter_lbl.add_theme_font_size_override("font_size", 13)
	_loot_filter_lbl.add_theme_color_override("font_color", UITheme.GOLD)




func _relayout_loot() -> void :
	var place: = func(c: Control, x: float, y: float, w: float, h: float) -> void :
		c.position = Vector2(x, y)
		c.size = Vector2(w, h)
	_loot_mode_sell = _loot_small_btn("", Vector2.ZERO, Vector2(10, 10))
	_loot_mode_sell.toggle_mode = true
	_loot_mode_sell.toggled.connect( func(on: bool) -> void : _send({"a": "salvagefilter", "on": not on}))
	UITheme.accent_btn(_loot_mode_sell, LOOT_SELL_COL, true)
	for b: Button in [_loot_mode_sell, _loot_salv]:
		b.add_theme_font_override("font", UITheme.font_bold)
		b.add_theme_font_size_override("font_size", 12)
		b.clip_text = true
	place.call(_loot_mode_sell, 228.0, 34.0, 74.0, 24.0)
	place.call(_loot_salv, 304.0, 34.0, 74.0, 24.0)
	_loot_filter_lbl.position = Vector2(2, 38)
	place.call(_loot_filters[0], 0.0, 64.0, 186.0, 28.0)
	place.call(_loot_filters[1], 192.0, 64.0, 186.0, 28.0)
	place.call(_loot_filters[2], 0.0, 96.0, 110.0, 28.0)
	_loot_il_lbl = UITheme.label("", 12, UITheme.TEXT_DIM)
	_loot_il_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_loot_il_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	place.call(_loot_il_lbl, 112.0, 96.0, 76.0, 28.0)
	_loot_rest.add_child(_loot_il_lbl)
	place.call(_loot_keep_minus, 190.0, 96.0, 28.0, 28.0)
	var ilbox: Control = _loot_keep_il.get_parent()
	place.call(ilbox, 222.0, 96.0, 124.0, 28.0)
	_loot_keep_il.size = ilbox.size
	place.call(_loot_keep_plus, 350.0, 96.0, 28.0, 28.0)
	_loot_other.visible = false
	place.call(_loot_reset, 288.0, 138.0, 90.0, 22.0)

	for c3: Control in [_loot_keep_up, _loot_keep_stats, _loot_keep_tier]:
		c3.visible = false
		c3.position = Vector2(-2000, 0)
	_loot_rules_btn = _loot_small_btn("", Vector2(0, 168), Vector2(378, 28))
	UITheme.accent_btn(_loot_rules_btn, LOOT_KEEP_COL)
	_loot_rules_btn.add_theme_font_override("font", UITheme.font_bold)
	_loot_rules_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		open("lfilter"))
	_build_loot_rules()
	for c: Node in _loot_rest.get_children():
		if c.has_meta("keep_head"):
			c.position = Vector2(2, 142)
		elif c.has_meta("keep_il_l") or c.has_meta("keep_st_l") or c.has_meta("keep_il_hint"):
			c.visible = false
		elif c.has_meta("loot_bg"):
			var first: bool = c.position.y < 100.0
			c.position = Vector2(-4, 30.0 if first else 132.0)
			c.size = Vector2(386, 100.0 if first else 72.0)
	for c2: Control in [_loot_keep_on, _loot_sum, _loot_keep_list]:
		c2.visible = false



func _build_loot_rules() -> void :
	var p: Control = _loot_rest.get_parent()
	_loot_rules_view = Panel.new()
	_loot_rules_view.add_theme_stylebox_override("panel", UITheme.box(Color(0.043, 0.048, 0.063, 0.99), UITheme.BORDER, 1, 4))
	_loot_rules_view.position = Vector2(-6, -4)
	_loot_rules_view.size = Vector2(400, 380)
	_loot_rules_view.visible = false
	_loot_rules_view.z_index = 6
	p.add_child(_loot_rules_view)
	var v: Panel = _loot_rules_view
	var t: = UITheme.label(L.t("loot_keep_head2"), 15, UITheme.GOLD, true)
	t.position = Vector2(12, 8)
	t.set_meta("lr_title", true)
	v.add_child(t)
	var mk_opt: = func(pos: Vector2, w: float) -> OptionButton:
		var ob: = OptionButton.new()
		ob.focus_mode = Control.FOCUS_NONE
		ob.position = pos
		ob.size = Vector2(w, 30)
		ob.fit_to_longest_item = false
		ob.clip_text = true
		ob.add_theme_font_size_override("font_size", 12)
		v.add_child(ob)
		return ob
	_lr_slot = mk_opt.call(Vector2(12, 40), 180.0)

	_lr_stat = Button.new()
	_lr_stat.focus_mode = Control.FOCUS_NONE
	_lr_stat.position = Vector2(198, 40)
	_lr_stat.size = Vector2(190, 30)
	_lr_stat.clip_text = true
	_lr_stat.alignment = HORIZONTAL_ALIGNMENT_LEFT
	_lr_stat.add_theme_font_size_override("font_size", 12)
	_lr_stat.pressed.connect( func() -> void : _lr_pick_open())
	v.add_child(_lr_stat)
	_lr_tier = mk_opt.call(Vector2(12, 76), 96.0)
	_lr_keys = Sim.sell_keep_keys().duplicate()
	_lr_keys.sort_custom( func(a: String, b: String) -> bool: return _keep_name(a).naturalnocasecmp_to(_keep_name(b)) < 0)
	var mk_btn: = func(txt: String, pos: Vector2, sz: Vector2) -> Button:
		var b: = Button.new()
		b.text = txt
		b.focus_mode = Control.FOCUS_NONE
		b.position = pos
		b.size = sz
		b.add_theme_font_size_override("font_size", 13)
		v.add_child(b)
		return b
	var minus: Button = mk_btn.call("−", Vector2(114, 76), Vector2(28, 30))
	var plus: Button = mk_btn.call("+", Vector2(240, 76), Vector2(28, 30))
	for b2: Button in [minus, plus]:
		UITheme.accent_btn(b2, Color("9aa6c0"))
	var ilbox: = Panel.new()
	ilbox.add_theme_stylebox_override("panel", UITheme.box(Color(0, 0, 0, 0.35), UITheme.BORDER, 1, 3))
	ilbox.position = Vector2(146, 76)
	ilbox.size = Vector2(90, 30)
	ilbox.mouse_filter = Control.MOUSE_FILTER_STOP
	ilbox.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			if ev.button_index == MOUSE_BUTTON_WHEEL_UP:
				_lr_step(1)
			elif ev.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_lr_step(-1)
			elif ev.button_index == MOUSE_BUTTON_RIGHT:
				_lr_il = 0
				_lr_show_il())
	v.add_child(ilbox)
	_lr_il_lbl = UITheme.label("", 14, UITheme.TEXT)
	_lr_il_lbl.add_theme_font_override("font", UITheme.font_bold)
	_lr_il_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_lr_il_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_lr_il_lbl.size = ilbox.size
	_lr_il_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ilbox.add_child(_lr_il_lbl)
	minus.pressed.connect( func() -> void : _lr_step(-1))
	plus.pressed.connect( func() -> void : _lr_step(1))
	var add: Button = mk_btn.call("", Vector2(274, 76), Vector2(114, 30))
	add.set_meta("lr_add", true)
	UITheme.accent_btn(add, UITheme.GREEN)
	add.add_theme_font_override("font", UITheme.font_bold)
	add.pressed.connect( func() -> void :
		var sl: String = "" if _lr_slot.selected <= 0 else str(_lr_slots[_lr_slot.selected - 1])
		var sk: String = _lr_sel_stat
		if sl == "" and sk == "" and _lr_il <= 0:
			show_error("sell_rule_empty")
			return
		Sfx.play("click")
		_send({"a": "sellfilter", "rule_set": -1, "rs": sl, "rk": sk, "rt": ForgeData.TIERS - _lr_tier.selected, "ri": _lr_il})
		_lr_slot.select(0)
		_lr_sel_stat = ""
		_lr_show_stat()
		_lr_tier.select(0)
		_lr_il = 0
		_lr_show_il())
	var sep: = ColorRect.new()
	sep.color = Color(UITheme.BORDER_HI, 0.3)
	sep.position = Vector2(12, 116)
	sep.size = Vector2(376, 1)
	v.add_child(sep)
	var sc: = ScrollContainer.new()
	sc.position = Vector2(12, 124)
	sc.size = Vector2(376, 200)
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	sc.set_meta("lr_scroll", true)
	v.add_child(sc)
	_lr_list = VBoxContainer.new()
	_lr_list.custom_minimum_size = Vector2(366, 0)
	_lr_list.add_theme_constant_override("separation", 4)
	sc.add_child(_lr_list)
	var done: Button = mk_btn.call("", Vector2(288, 0), Vector2(100, 28))
	done.set_meta("lr_done", true)
	done.pressed.connect( func() -> void : _loot_rules_open(false))
	_loot_rules_view.resized.connect( func() -> void :
		sc.size = Vector2(376, maxf(60.0, _loot_rules_view.size.y - 124 - 44))
		done.position.y = _loot_rules_view.size.y - 36)
	_lr_texts()


func _lr_texts() -> void :

	_lr_slots = ["weapon"]
	for wt: String in Defs.WEAPON_TYPES:
		_lr_slots.append("w:" + wt)
	for sl: String in Defs.SLOTS:
		if sl != "weapon":
			_lr_slots.append(sl)
	_lr_slot.clear()
	_lr_slot.add_item(L.t("loot_rule_any_slot"))
	for sl2: String in _lr_slots:
		_lr_slot.add_item(slot_rule_name(sl2))
	_lr_show_stat()
	_lr_tier.clear()
	for t in range(ForgeData.TIERS, -1, -1):
		_lr_tier.add_item(L.t("loot_rule_any_tier") if t == ForgeData.TIERS else "T%d+" % t if t > 0 else "T0")
	for c: Node in _loot_rules_view.get_children():
		if c.has_meta("lr_add"):
			c.text = "+ " + L.t("loot_rule_add")
		elif c.has_meta("lr_done"):
			c.text = L.t("loot_keep_done")
		elif c.has_meta("lr_title"):
			c.text = L.t("loot_keep_head2")
	_lr_show_il()
	_lr_sig = ""


func _lr_show_stat() -> void :
	_lr_stat.text = (_keep_name(_lr_sel_stat) if _lr_sel_stat != "" else L.t("loot_rule_any_val")) + "  ▾"



func _lr_pick_open() -> void :
	Sfx.play("click")
	if _lr_pick != null:
		_lr_pick.queue_free()

	var lw: Window = wins["loot"]
	var w: = 900.0
	var h: = 540.0
	var win: = Window.new()
	win.borderless = true
	win.unresizable = true
	win.transient = true
	win.wrap_controls = false
	win.size = Vector2i(int(w), int(h))
	_lr_pick = win
	var vr: Vector2 = get_viewport().get_visible_rect().size
	var lp: = Vector2(lw.position)
	var lsz: = Vector2(lw.size)
	var pos: Vector2 = lp + Vector2((lsz.x - w) * 0.5, lsz.y - h)
	win.position = Vector2i(pos.clamp(Vector2.ZERO, (vr - Vector2(w, h)).max(Vector2.ZERO)))
	win.close_requested.connect( func() -> void :
		win.queue_free()
		_lr_pick = null)
	lw.get_parent().add_child(win)
	var pn: = Panel.new()
	pn.add_theme_stylebox_override("panel", UITheme.box(Color(0.043, 0.048, 0.063, 0.99), UITheme.BORDER_HI, 2, 6))
	pn.size = Vector2(w, h)
	win.add_child(pn)
	win.show()
	var close: = UITheme.close_button()
	close.position = Vector2(w - 16 - 30, 10)
	close.pressed.connect( func() -> void :
		Sfx.play("click")
		_lr_pick.queue_free()
		_lr_pick = null)
	pn.add_child(close)
	var t: = UITheme.label(L.t("loot_rule_pick_val"), 15, UITheme.GOLD, true)
	t.position = Vector2(16, 12)
	pn.add_child(t)
	var q: = LineEdit.new()
	q.placeholder_text = L.t("th_search_short")
	q.position = Vector2(w - 16 - 30 - 8 - 220, 10)
	q.size = Vector2(220, 28)
	q.clear_button_enabled = true
	q.add_theme_font_size_override("font_size", 13)
	pn.add_child(q)
	var sc: = ScrollContainer.new()
	sc.position = Vector2(16, 48)
	sc.size = Vector2(w - 32, h - 64)
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	pn.add_child(sc)
	var grid: = GridContainer.new()
	grid.columns = 5
	grid.add_theme_constant_override("h_separation", 6)
	grid.add_theme_constant_override("v_separation", 5)
	sc.add_child(grid)
	var bw: float = (w - 32 - 18 - 24) / 5.0
	var all: Array = [""] + _lr_keys
	for k: String in all:
		var b: = Button.new()
		b.text = _keep_name(k) if k != "" else L.t("loot_rule_any_val")
		b.custom_minimum_size = Vector2(bw, 28)
		b.focus_mode = Control.FOCUS_NONE
		b.clip_text = true
		b.tooltip_text = b.text
		b.add_theme_font_size_override("font_size", 12 if b.text.length() <= 20 else 11)
		UITheme.accent_btn(b, UITheme.GOLD if k == _lr_sel_stat else Color("9aa6c0"))
		if k == _lr_sel_stat:
			b.add_theme_font_override("font", UITheme.font_bold)
		b.set_meta("k", k)
		b.pressed.connect( func() -> void :
			Sfx.play("click")
			_lr_sel_stat = k
			_lr_show_stat()
			_lr_pick.queue_free()
			_lr_pick = null)
		grid.add_child(b)
	q.text_changed.connect( func(txt: String) -> void :
		var needle: String = txt.strip_edges().to_lower()
		for c: Node in grid.get_children():
			c.visible = needle == "" or (c as Button).text.to_lower().contains(needle))
	q.grab_focus()


func _lr_step(dir: int) -> void :
	var step: int = LOOT_IL_STEP * (5 if Input.is_key_pressed(KEY_SHIFT) else 1)
	if _lr_il <= 0 and dir > 0 and sim != null:
		_lr_il = maxi(LOOT_IL_STEP, _gear_avg_il())
	else:
		_lr_il = clampi((_lr_il + dir * step) / LOOT_IL_STEP * LOOT_IL_STEP, 0, Defs.SELL_KEEP_IL_MAX)
	Sfx.play("click")
	_lr_show_il()


func _lr_show_il() -> void :
	_lr_il_lbl.text = L.t("loot_rule_any_il") if _lr_il <= 0 else "i%d+" % _lr_il
	_lr_il_lbl.add_theme_color_override("font_color", UITheme.GOLD if _lr_il > 0 else UITheme.TEXT_DIM)


func _gear_avg_il() -> int:
	var sum: = 0
	var n: = 0
	for e: Variant in sim.st["hero"]["equip"].values():
		if typeof(e) == TYPE_DICTIONARY and Defs.ITEM_POOLS.has(str(e.get("slot", "")).trim_suffix("2")):
			sum += Items.item_level(e)
			n += 1
	return 0 if n == 0 else sum / n / LOOT_IL_STEP * LOOT_IL_STEP


func _loot_rules_open(on: bool) -> void :
	Sfx.play("click")
	if not on and _lr_pick != null:
		_lr_pick.queue_free()
		_lr_pick = null
	_loot_rules_view.size = _loot_rules_view.get_parent().size + Vector2(12, 8) if _loot_rules_view.get_parent().size.y > 100 else _loot_rules_view.size
	_loot_rules_view.visible = on
	_lr_sig = ""
	refresh()


static func slot_rule_name(sl: String) -> String:
	if sl.begins_with("w:"):
		return "   " + L.t("w_" + sl.substr(2))
	return L.t("slot_" + sl)


static func rule_text(r: Array) -> String:
	var parts: Array = []
	parts.append(slot_rule_name(str(r[0])).strip_edges() if str(r[0]) != "" else L.t("loot_rule_any_slot"))
	if str(r[1]) != "":
		parts.append(_keep_name(str(r[1])) + ("" if int(r[2]) >= ForgeData.TIERS else ("  T%d+" % int(r[2]) if int(r[2]) > 0 else "  T0")))
	if int(r[3]) > 0:
		parts.append("i%d+" % int(r[3]))
	return "  ·  ".join(parts)


func _refresh_loot_rules() -> void :
	var rules: Array = sim.st["sellk"].get("rules", [])
	var sig: String = JSON.stringify(rules)
	if sig == _lr_sig:
		return
	_lr_sig = sig
	for c: Node in _lr_list.get_children():
		c.queue_free()
	if rules.is_empty():
		var e: = UITheme.label(L.t("loot_rule_none"), 13, UITheme.TEXT_DIM)
		_lr_list.add_child(e)
		return
	for i in rules.size():
		var row: = Panel.new()
		row.add_theme_stylebox_override("panel", UITheme.box(Color(0.06, 0.065, 0.085, 0.9), Color(LOOT_KEEP_COL, 0.35), 1, 4))
		row.custom_minimum_size = Vector2(364, 30)
		var lb: = UITheme.label(rule_text(rules[i]), 13, UITheme.TEXT)
		lb.position = Vector2(10, 0)
		lb.size = Vector2(320, 30)
		lb.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		lb.clip_text = true
		row.add_child(lb)
		var x: = Button.new()
		x.text = "×"
		x.focus_mode = Control.FOCUS_NONE
		x.position = Vector2(334, 3)
		x.size = Vector2(26, 24)
		x.add_theme_font_override("font", UITheme.font_bold)
		x.add_theme_font_size_override("font_size", 16)
		UITheme.accent_btn(x, Color("e0675a"))
		var idx: = i
		x.pressed.connect( func() -> void :
			Sfx.play("click")
			_send({"a": "sellfilter", "rule_del": idx}))
		row.add_child(x)
		_lr_list.add_child(row)


func _loot_small_btn(text: String, pos: Vector2, sz: Vector2) -> Button:
	var b: = Button.new()
	b.text = text
	b.focus_mode = Control.FOCUS_NONE
	b.position = pos
	b.size = sz
	b.add_theme_font_size_override("font_size", 13)
	_loot_rest.add_child(b)
	return b


func _loot_step_il(dir: int) -> void :
	if sim == null:
		return
	var step: int = LOOT_IL_STEP * (5 if Input.is_key_pressed(KEY_SHIFT) else 1)
	var cur: int = int(sim.st["sellk"]["il"])
	var nv: int = clampi((cur + dir * step) / LOOT_IL_STEP * LOOT_IL_STEP, 0, Defs.SELL_KEEP_IL_MAX)
	if cur <= 0 and dir > 0:

		var sum: = 0
		var n: = 0
		for e: Variant in sim.st["hero"]["equip"].values():
			if typeof(e) == TYPE_DICTIONARY and Defs.ITEM_POOLS.has(str(e.get("slot", "")).trim_suffix("2")):
				sum += Items.item_level(e)
				n += 1
		if n > 0:
			nv = clampi(sum / n / LOOT_IL_STEP * LOOT_IL_STEP, LOOT_IL_STEP, Defs.SELL_KEEP_IL_MAX)
	if nv != cur:
		Sfx.play("click")
		_send({"a": "sellfilter", "keep_il": nv})


func _loot_keep_open(on: bool) -> void :
	Sfx.play("click")
	_loot_keep_view.visible = on
	refresh()


func _loot_keep_toggle(k: String, on: bool) -> void :
	if sim == null:
		return
	var cur: Array = sim.st["sellk"]["stats"]
	if on and not (k in cur) and cur.size() >= Defs.SELL_KEEP_STATS_MAX:
		show_error("sell_keep_max")
		_refresh_loot()
		return
	_send({"a": "sellfilter", "keep_stat": k, "on": on})


func _refresh_loot_keep(can_filter: bool) -> void :
	var k: Dictionary = sim.st["sellk"]
	var il: int = int(k["il"])
	_loot_keep_il.text = "—" if il <= 0 else "i%d" % il
	_loot_il_lbl.text = L.t("loot_below") if il > 0 else L.t("loot_all")
	_loot_keep_il.add_theme_color_override("font_color", UITheme.GOLD if il > 0 else UITheme.TEXT_DIM)
	var stats: Array = k["stats"]
	_loot_keep_stats.text = L.t("loot_vals_n", [stats.size()]) if not stats.is_empty() else L.t("loot_vals")
	var t: int = int(k["tier"])
	_loot_keep_tier.text = "T%d+" % mini(t, ForgeData.TIERS)
	_loot_keep_tier.visible = not stats.is_empty()
	_loot_keep_tier.add_theme_color_override("font_color", Color(str(TIER_COLS[clampi(t, 0, 5)])) if t < ForgeData.TIERS else UITheme.TEXT)
	var names: Array = []
	for s2: String in stats:
		names.append(_keep_name(s2))

	_loot_keep_list.text = "" if not bool(k.get("on", true)) else ((L.t("loot_keep_list", [", ".join(names)])) if not names.is_empty() else "")
	var on: = true
	var up: bool = bool(k.get("up", true))
	_loot_keep_up.set_pressed_no_signal(up)
	_loot_keep_up.text = ("✓  " if up else "") + L.t("loot_up_short")
	_loot_keep_up.disabled = not can_filter
	var nr: int = sim.st.get("lf", {}).get("rules", []).size()
	_loot_rules_btn.text = L.t("loot_rules_btn_n", [nr]) if nr > 0 else L.t("loot_rules_btn")
	_loot_rules_btn.disabled = not can_filter
	if _loot_rules_view.visible:
		_refresh_loot_rules()
	_loot_keep_on.set_pressed_no_signal(on)
	_loot_keep_on.text = L.t("on") if on else L.t("off")
	_loot_keep_on.disabled = not can_filter
	_loot_keep_on.tooltip_text = ""

	_loot_reset.disabled = not can_filter
	_loot_reset.tooltip_text = ""
	for b: Button in [_loot_keep_minus, _loot_keep_plus, _loot_keep_stats, _loot_keep_tier]:
		b.disabled = not can_filter or not on
		if not can_filter:
			b.tooltip_text = L.t("loot_need_autosell")
	_loot_keep_minus.disabled = not can_filter or not on or il <= 0
	_loot_keep_plus.disabled = not can_filter or not on or il >= Defs.SELL_KEEP_IL_MAX
	var rare_on: bool = bool(sim.st["sellf"][Defs.Rarity.RARE])
	for c: Control in [_loot_keep_il.get_parent(), _loot_il_lbl, _loot_keep_minus, _loot_keep_plus]:
		c.modulate.a = 1.0 if rare_on else 0.45
	_loot_keep_list.modulate.a = 1.0 if on else 0.45
	if can_filter:
		_loot_keep_tier.tooltip_text = ""
		_loot_keep_stats.tooltip_text = ""
	if _loot_keep_view.visible:
		for key: String in _loot_keep_btns:
			var b: Button = _loot_keep_btns[key]
			var picked: bool = key in stats
			b.set_pressed_no_signal(picked)
			b.add_theme_color_override("font_color", UITheme.GOLD if picked else UITheme.TEXT_DIM)
			b.add_theme_color_override("font_pressed_color", UITheme.GOLD)
			b.add_theme_color_override("font_hover_pressed_color", UITheme.GOLD.lightened(0.2))
		_loot_keep_note.text = L.t("loot_keep_note", [stats.size(), Defs.SELL_KEEP_STATS_MAX])
		if not can_filter:
			_loot_keep_view.visible = false



func _loot_summary(can_filter: bool) -> String:
	if not can_filter:
		return "[color=#%s]%s[/color]" % [Color(UITheme.TEXT_DIM, 0.8).to_html(false), L.t("loot_need_autosell")]
	var parts: Array = []
	for r in 3:
		if bool(sim.st["sellf"][r]):
			parts.append("[color=#%s]%s[/color]" % [UITheme.RARITY[r].to_html(false), L.t("rar_" + Defs.RARITY_KEYS[r])])
	if parts.is_empty():
		return "[color=#%s]%s[/color]" % [UITheme.TEXT_DIM.to_html(false), L.t("loot_sum_none")]
	var out: String = "[b]%s[/b] %s" % [L.t("loot_sum_salv" if bool(sim.st["salv"]) else "loot_sum_sell"), ", ".join(parts)]
	var k: Dictionary = sim.st["sellk"]
	var keep: Array = []
	if bool(k.get("on", true)):
		if bool(k.get("up", true)):
			keep.append(L.t("loot_sum_better"))
		if int(k.get("il", 0)) > 0:
			keep.append(L.t("loot_sum_il", [int(k["il"])]))
		if not k.get("stats", []).is_empty():
			keep.append(L.t("loot_sum_vals", [k["stats"].size()]))
	if not keep.is_empty():
		out += "\n[color=#%s][b]%s[/b] %s[/color]" % [UITheme.GREEN.lightened(0.15).to_html(false), L.t("loot_sum_keep"), "  ·  ".join(keep)]
	elif bool(sim.st["sellf"][Defs.Rarity.RARE]):
		out += "\n[color=#%s]%s[/color]" % [Color("ff8a7a").to_html(false), L.t("loot_sum_warn")]
	return out



func _layout_loot_filters() -> void :
	pass


func _layout_loot(rows: int) -> void :
	if rows == _loot_rows:
		return
	_loot_rows = rows
	for n in _loot_slots.size():
		_loot_slots[n].visible = n / 7 < rows
	_loot_rest.position = Vector2(0, 22 + rows * 54 + 6)
	_loot_back.size = Vector2(388, rows * 54 + 8)
	wins["loot"].set_page_size(Vector2(400, _loot_rest.position.y + LOOT_REST_H))
	if _loot_keep_view != null:
		_loot_keep_view.size = Vector2(400, _loot_rest.position.y + LOOT_REST_H)
		_loot_keep_view.get_child(1).size = Vector2(388, _loot_keep_view.size.y - 74)


func _on_loot_clicked(s: ItemSlot, button: int, _double: bool) -> void :
	if s.item == null:
		return
	if button == MOUSE_BUTTON_LEFT:
		var lid: int = int(s.item["id"])
		var take: = func() -> void : _send({"a": "take", "id": lid})

		if _claim_here(s.item, "claim_to_bag", take, "loot"):
			return
		take.call()


func _refresh_loot() -> void :
	var h: Dictionary = sim.st["hero"]
	var loot: Array = sim.st["loot"]
	var worth: = 0
	var sellable: = 0
	_update_better()
	var lcap: int = sim.loot_cap()
	_layout_loot((lcap + 6) / 7)
	for n in _loot_slots.size():
		var it: Variant = loot[n] if n < loot.size() else null
		var blocked: bool = it != null and Items.equip_error(it, str(h["cls"]), int(h["lvl"])) != ""
		var cmp: String = _compare_text(it) if it != null else ""
		_loot_slots[n].set_item(it, false, blocked, n >= lcap, cmp)
		if it != null and int(it["rar"]) <= Defs.BULK_SELL_MAX_RAR and not Items.is_fixed(it) and not Items.tradable(it) and not it.get("lock", false):
			worth += sim.sell_price(it)
			sellable += 1
	_loot_count.text = L.t("loot_count", [loot.size(), lcap])
	_loot_count.add_theme_color_override("font_color", UITheme.BAD if loot.size() >= lcap else UITheme.TEXT_DIM)
	_loot_hint.visible = false
	_loot_count.tooltip_text = ""
	_loot_count.mouse_filter = Control.MOUSE_FILTER_STOP

	var can_filter: bool = sim.lfv("f_autosell") > 0
	var can_salv: bool = sim.lfv("f_salvage") > 0
	for fb: Button in _loot_filters:
		fb.disabled = not can_filter
		fb.tooltip_text = "" if can_filter else L.t("loot_need_autosell")
	_loot_salv.disabled = not can_salv
	_loot_take.disabled = loot.is_empty()
	_loot_sell.disabled = sellable == 0
	_loot_sell.text = L.t("loot_sell_all", [L.short(worth)])
	var salv_n: = 0
	for it2: Variant in loot:
		if it2 != null and int(it2["rar"]) <= Defs.BULK_SELL_MAX_RAR and not it2.get("lock", false) and not Items.is_fixed(it2) and not Items.tradable(it2)\
		and not Items.is_kon(it2) and str(it2.get("slot", "")) in Defs.SLOTS and Items.bulk_ok(it2):
			salv_n += 1
	_loot_salv_all.disabled = salv_n == 0
	_loot_salv_all.text = L.t("loot_salvage_all_btn")
	_refresh_loot_keep(can_filter)
	for r in 4:
		var on: bool = sim.st["sellf"][r]
		_loot_filters[r].set_pressed_no_signal(on)
	var salv: bool = sim.st["salv"]
	_loot_salv.set_pressed_no_signal(salv)
	_loot_salv.text = L.t("loot_salvage_mats")
	_loot_mode_sell.set_pressed_no_signal( not salv)
	_loot_mode_sell.text = L.t("loot_salvage_sell")
	_loot_mode_sell.disabled = not can_filter
	_loot_salv.tooltip_text = "" if can_salv else L.t("loot_need_salvage")
	_loot_sum.text = _loot_summary(can_filter)





func _build_stash() -> void :
	var p: = _page("stash")

	var chest: = Panel.new()
	chest.add_theme_stylebox_override("panel", UITheme.box(Color("0c101b"), Color("8a6234"), 2, 4))
	chest.position = Vector2(STASH_SIDE, 0)
	chest.size = Vector2(360, H - 66)
	p.add_child(chest)
	chest.set_meta("keep_box", true)
	var lid: = ColorRect.new()
	lid.color = Color("141a2c")
	lid.position = Vector2(2, 2)
	lid.size = Vector2(356, 36)
	lid.mouse_filter = Control.MOUSE_FILTER_IGNORE
	chest.add_child(lid)

	var chest_dust: = UiFx.Motes.new("mote", Color("f2c84b"), 10, 0.7)
	chest_dust.position = Vector2(4, 40)
	chest_dust.size = Vector2(352, H - 66 - 44)
	chest_dust.z_index = 1
	chest.add_child(chest_dust)
	var icon: = TextureRect.new()
	icon.texture = Art.tex("icons/ui/loot_chest")
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.position = Vector2(8, 4)
	icon.size = Vector2(32, 32)
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	chest.add_child(icon)
	_stash_title = UITheme.label("", 18, UITheme.GOLD, true)
	_stash_title.position = Vector2(46, 8)
	chest.add_child(_stash_title)
	_stash_count = UITheme.label("", 14, UITheme.TEXT_DIM)
	_stash_count.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_stash_count.position = Vector2(262, 11)
	_stash_count.size = Vector2(86, 20)
	chest.add_child(_stash_count)

	_stash_sort = Button.new()
	_stash_sort.position = Vector2(226, 7)
	_stash_sort.size = Vector2(28, 26)

	_stash_sort.draw.connect( func() -> void :
		var col: Color = UITheme.GOLD.lightened(0.2) if _stash_sort.is_hovered() else UITheme.GOLD
		var c: = _stash_sort.size * 0.5
		for k in 2:
			var x: float = c.x - 5.0 + k * 10.0
			var up: bool = k == 0
			var y0: float = c.y + (6.0 if up else -6.0)
			var y1: float = c.y + (-6.0 if up else 6.0)
			_stash_sort.draw_line(Vector2(x, y0), Vector2(x, y1), Color(0, 0, 0, 0.6), 4.0)
			_stash_sort.draw_line(Vector2(x, y0), Vector2(x, y1), col, 2.0)
			var tip: = Vector2(x, y1)
			var d: float = -1.0 if up else 1.0
			UITheme.poly(_stash_sort, PackedVector2Array([tip + Vector2(0, d * 2.0), tip + Vector2(-4.5, - d * 3.5), tip + Vector2(4.5, - d * 3.5)]), col))
	_stash_sort.add_theme_font_size_override("font_size", 12)
	_stash_sort.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG_RAISED, UITheme.BORDER, 1, 3, 2, 2))
	_stash_sort.add_theme_stylebox_override("hover", UITheme.box(UITheme.BG_RAISED.lightened(0.08), UITheme.BORDER_HI, 1, 3, 2, 2))
	_stash_sort.focus_mode = Control.FOCUS_NONE
	_stash_sort.pressed.connect( func() -> void : _send({"a": "sort", "to": "stash"}))
	chest.add_child(_stash_sort)
	for n in Defs.STASH_PAGE:
		var s: = ItemSlot.new(40)
		s.ctx = "chest"
		_wire_hover(s)
		s.position = Vector2(13 + (n % 8) * 42, 46 + (n / 8) * 42)
		s.clicked.connect(_on_stash_clicked.bind(true))
		s.drag_ok = func(it: Dictionary) -> bool: return sim != null and sim.stash_kind(it) == "gear"
		chest.add_child(s)
		_stash_slots.append(s)
	for n in Defs.CHARM_STASH:
		var cs: = ItemSlot.new(32)
		cs.ctx = "chest"
		_wire_hover(cs)
		cs.position = Vector2(13 + (n % 10) * 34, 46 + (n / 10) * 34)
		cs.clicked.connect(_on_stash_clicked.bind(true))
		cs.visible = false
		chest.add_child(cs)
		_stash_charm_slots.append(cs)

	_stash_auto_sw = Switch.new()
	_stash_auto_sw.position = Vector2(13, 228)
	_stash_auto_sw.size = Vector2(46, 22)
	_stash_auto_sw.custom_minimum_size = Vector2(46, 22)
	_stash_auto_sw.visible = false
	_stash_auto_sw.toggled.connect( func(on: bool) -> void :
		if _stash_sec in POCKETS:
			Sfx.play("click")
			_send({"a": "auto_stash", "name": _stash_sec, "on": on}))
	chest.add_child(_stash_auto_sw)
	_stash_auto_l = UITheme.label("", 13, UITheme.TEXT)
	_stash_auto_l.position = Vector2(66, 229)
	_stash_auto_l.size = Vector2(282, 20)
	_stash_auto_l.clip_text = true
	_stash_auto_l.mouse_filter = Control.MOUSE_FILTER_STOP
	_stash_auto_l.visible = false
	chest.add_child(_stash_auto_l)

	_stash_open_btn = Button.new()
	_stash_open_btn.text = L.t("stash_open_pouches")
	_stash_open_btn.add_theme_font_size_override("font_size", 12)
	_stash_open_btn.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG_RAISED, Color("8fd46a").darkened(0.3), 1, 3, 2, 2))
	_stash_open_btn.add_theme_stylebox_override("hover", UITheme.box(UITheme.BG_RAISED.lightened(0.08), Color("8fd46a"), 1, 3, 2, 2))
	_stash_open_btn.add_theme_stylebox_override("pressed", UITheme.box(UITheme.BG_SLOT, Color("8fd46a"), 1, 3, 2, 2))
	_stash_open_btn.add_theme_stylebox_override("disabled", UITheme.box(UITheme.BG_SLOT, Color(1, 1, 1, 0.1), 1, 3, 2, 2))
	_stash_open_btn.add_theme_color_override("font_color", Color("c8efb0"))
	_stash_open_btn.focus_mode = Control.FOCUS_NONE
	_stash_open_btn.position = Vector2(260, 226)
	_stash_open_btn.size = Vector2(88, 26)
	_stash_open_btn.clip_text = true
	_stash_open_btn.tooltip_text = L.t("stash_open_pouches_tip")
	_stash_open_btn.visible = false
	_stash_open_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		var npp: int = 0
		for pp2: Dictionary in sim.st["stash"]:
			if sim.stash_kind(pp2) == "pouch" and not pp2.get("lock", false) and not Items.is_uprint(pp2) and not Items.is_uber_key(pp2):
				npp += 1
		wins["stash"].ask(L.t("ask_open_pouches_st", [npp]) + "\n" + L.t("claim_bound_pouch"), L.t("stash_open_pouches"), L.t("ask_cancel"), func() -> void :
			var got2: Array = _pouch_preview([sim.st["stash"]], true)
			_send({"a": "pouch_open_all", "name": "stash"})
			_pouch_sum_popup("stash", got2)))
	chest.add_child(_stash_open_btn)

	_stash_take_btn = Button.new()
	_stash_take_btn.text = L.t("stash_take_pouches")
	_stash_take_btn.tooltip_text = L.t("stash_take_pouches_tip")
	_stash_take_btn.clip_text = true
	_stash_take_btn.add_theme_font_size_override("font_size", 12)
	_stash_take_btn.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG_RAISED, UITheme.BORDER, 1, 3, 2, 2))
	_stash_take_btn.add_theme_stylebox_override("hover", UITheme.box(UITheme.BG_RAISED.lightened(0.08), UITheme.BORDER_HI, 1, 3, 2, 2))
	_stash_take_btn.add_theme_stylebox_override("pressed", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER_HI, 1, 3, 2, 2))
	_stash_take_btn.add_theme_stylebox_override("disabled", UITheme.box(UITheme.BG_SLOT, Color(1, 1, 1, 0.1), 1, 3, 2, 2))
	_stash_take_btn.focus_mode = Control.FOCUS_NONE
	_stash_take_btn.position = Vector2(168, 226)
	_stash_take_btn.size = Vector2(88, 26)
	_stash_take_btn.visible = false
	_stash_take_btn.pressed.connect( func() -> void :
		Sfx.play("click")
		_send({"a": "unstash_pocket", "name": "pouch"}))
	chest.add_child(_stash_take_btn)

	var n_pages: int = maxi(Defs.STASH_FREE_PAGES, ShopData.BASE_PAGES + ShopData.PAGES_MAX)

	var side: = Panel.new()
	side.add_theme_stylebox_override("panel", UITheme.box(Color("090c15"), Color("32416f"), 1, 4))
	side.position = Vector2(0, 0)
	side.size = Vector2(STASH_SIDE - 8, H - 66)
	p.add_child(side)
	var scroll: = ScrollContainer.new()
	scroll.position = Vector2(0, 1)
	scroll.size = side.size - Vector2(0, 2)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED

	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	var vb: VScrollBar = scroll.get_v_scroll_bar()
	vb.custom_minimum_size = Vector2(8, 0)
	vb.add_theme_stylebox_override("scroll", UITheme.box(Color(0, 0, 0, 0.35), Color(0, 0, 0, 0), 0, 4))
	vb.add_theme_stylebox_override("grabber", UITheme.box(Color(UITheme.GOLD, 0.45), Color(0, 0, 0, 0), 0, 4))
	vb.add_theme_stylebox_override("grabber_highlight", UITheme.box(Color(UITheme.GOLD, 0.75), Color(0, 0, 0, 0), 0, 4))
	vb.add_theme_stylebox_override("grabber_pressed", UITheme.box(UITheme.GOLD, Color(0, 0, 0, 0), 0, 4))
	side.add_child(scroll)
	_stash_side_scroll = scroll
	_stash_side_box = Control.new()
	_stash_side_box.custom_minimum_size = Vector2(STASH_TAB_W + 10, side.size.y - 2)
	scroll.add_child(_stash_side_box)
	_stash_buy_tab = _stash_mk_buy("stash_buy_page", ShopData.PAGE_PRICE, Color(0.62, 0.56, 1.0), func() -> void :
		shop_buy("page", ShopData.PAGE_PRICE, L.t("shop_page"), "stash"))
	_stash_buy_ctab = _stash_mk_buy("stash_buy_pocket", ShopData.CHARM_PRICE, Color("b58cff"), func() -> void :
		shop_buy("charm", ShopData.CHARM_PRICE, L.t("shop_charm"), "stash"))
	_stash_buy_stab = _stash_mk_buy("stash_buy_pocket", ShopData.SIGIL_PRICE, Color("ffb45a"), func() -> void :
		shop_buy("sigil", ShopData.SIGIL_PRICE, L.t("shop_sigil"), "stash"))
	_stash_buy_ptab = _stash_mk_buy("stash_buy_pocket", ShopData.POUCH_PRICE, POCKET_COL["pouch"], func() -> void :
		shop_buy("pouch", ShopData.POUCH_PRICE, L.t("shop_pouch"), "stash"))
	for i in n_pages:
		var b: = StashTab.new()
		b.page = i
		b.size = Vector2(STASH_TAB_W, 29)
		var page: = i
		b.pressed.connect( func() -> void :
			_stash_sec = "gear"
			_stash_page = page
			_stash_rename_end(false)
			refresh())
		b.rename_asked.connect( func() -> void :
			_stash_sec = "gear"
			_stash_page = page
			refresh()
			_stash_rename_begin())
		b.drop_fn = func(id: int) -> void : _stash_drop_on_page(id, page)
		_stash_side_box.add_child(b)
		_stash_pages.append(b)

	for sec: String in POCKETS:
		var mx: int = pocket_max(sec)
		for k in mx:
			var t: = StashTab.new()
			t.kind = sec
			t.charms = sec == "charm"
			t.page = k
			t.price = pocket_price(sec)
			t.size = Vector2(STASH_TAB_W, 29)
			var kk: = k
			var sc: = sec
			t.pressed.connect( func() -> void :
				if t.locked:
					t.set_pressed_no_signal(false)
					shop_buy(sc, pocket_price(sc), L.t("shop_" + sc), "stash")
					return
				_stash_sec = sc
				_stash_sub = kk
				_stash_rename_end(false)
				refresh())
			_stash_side_box.add_child(t)
			(_stash_ctabs if sec == "charm" else (_stash_ptabs if sec == "pouch" else _stash_stabs)).append(t)

	_stash_title.size = Vector2(132, 24)
	_stash_title.clip_text = true
	_stash_title.mouse_filter = Control.MOUSE_FILTER_STOP
	_stash_title.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT and ev.double_click:
			_stash_rename_begin())
	_stash_pen = Button.new()
	_stash_pen.flat = true
	_stash_pen.focus_mode = Control.FOCUS_NONE
	_stash_pen.position = Vector2(180, 8)
	_stash_pen.size = Vector2(26, 24)
	_stash_pen.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_stash_pen.draw.connect( func() -> void :
		var col: Color = UITheme.GOLD if _stash_pen.is_hovered() else Color(UITheme.GOLD, 0.6)
		var c: = _stash_pen.size * 0.5 + Vector2(0, 1)
		var a: = c + Vector2(-6, 6)
		var b2: = c + Vector2(5, -5)
		_stash_pen.draw_line(a, b2, Color(0, 0, 0, 0.6), 5.0, true)
		_stash_pen.draw_line(a, b2, col, 3.0, true)
		UITheme.poly(_stash_pen, PackedVector2Array([a + Vector2(-1.5, 1.5), a + Vector2(2.5, 0.5), a + Vector2(-0.5, -2.5)]), col.lightened(0.3)))
	_stash_pen.pressed.connect( func() -> void :
		if _stash_rename.visible:
			_stash_rename_end(true)
		else:
			_stash_rename_begin())
	chest.add_child(_stash_pen)
	_stash_rename = LineEdit.new()
	_stash_rename.visible = false
	_stash_rename.position = Vector2(44, 6)
	_stash_rename.size = Vector2(134, 28)
	_stash_rename.max_length = Defs.STASH_NAME_MAX

	_stash_rename.text_changed.connect( func(t: String) -> void :
		var c: String = Sim.clean_stash_name(t)
		if t.strip_edges() != c and not (t.ends_with(" ") and t.strip_edges() == c):
			var cp: int = _stash_rename.caret_column
			_stash_rename.text = c
			_stash_rename.caret_column = mini(cp, c.length()))
	_stash_rename.add_theme_font_size_override("font_size", 14)
	_stash_rename.add_theme_stylebox_override("normal", UITheme.box(Color("070910"), UITheme.GOLD, 1, 3, 8, 2))
	_stash_rename.add_theme_stylebox_override("focus", UITheme.box(Color("090c15"), UITheme.GOLD, 1, 3, 8, 2))
	_stash_rename.text_submitted.connect( func(_t: String) -> void : _stash_rename_end(true))
	_stash_rename.focus_exited.connect( func() -> void : _stash_rename_end(true))
	_stash_rename.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventKey and ev.pressed and ev.keycode == KEY_ESCAPE:
			_stash_rename_end(false)
			_stash_rename.accept_event())
	chest.add_child(_stash_rename)
	_stash_hint = UITheme.label("", 13, UITheme.TEXT_DIM)
	_stash_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_stash_hint.position = Vector2(13, 296)
	_stash_hint.size = Vector2(334, 70)
	chest.add_child(_stash_hint)

	_stash_shared = UITheme.label("", 11, Color(UITheme.GOLD, 0.8))
	_stash_shared.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_stash_shared.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_stash_shared.position = Vector2(13, 333)
	_stash_shared.size = Vector2(334, 28)
	chest.add_child(_stash_shared)


	_stash_search = LineEdit.new()

	_stash_search.visibility_changed.connect( func() -> void :
		if not _stash_search.is_visible_in_tree() and _stash_search.text != "":
			_stash_search.text = ""
			_stash_query = ""
			_stash_search.release_focus())
	_stash_search.position = Vector2(13, 264)
	_stash_search.size = Vector2(298, 30)
	_stash_search.clear_button_enabled = false
	_stash_search.right_icon = Art.tex("icons/ls/search")
	_stash_search.expand_to_text_length = false
	_stash_search.add_theme_font_size_override("font_size", 14)
	_stash_search.add_theme_stylebox_override("normal", UITheme.box(Color("070910"), Color("32416f"), 1, 4, 10, 4))
	_stash_search.add_theme_stylebox_override("focus", UITheme.box(Color("090c15"), UITheme.GOLD, 1, 4, 10, 4))
	_stash_search.add_theme_color_override("font_placeholder_color", Color(UITheme.TEXT_DIM, 0.7))
	_stash_search.text_changed.connect( func(t: String) -> void :
		_stash_query = t.strip_edges().to_lower()
		refresh())
	_stash_search.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventKey and ev.pressed and ev.keycode == KEY_ESCAPE:
			_stash_search.text = ""
			_stash_query = ""
			_stash_search.release_focus()
			refresh())
	chest.add_child(_stash_search)

	var sx: = Button.new()
	sx.text = "✕"
	sx.focus_mode = Control.FOCUS_NONE
	sx.position = Vector2(315, 264)
	sx.size = Vector2(32, 30)
	sx.add_theme_font_size_override("font_size", 15)
	sx.add_theme_stylebox_override("normal", UITheme.box(Color("070910"), Color("32416f"), 1, 4, 2, 2))
	sx.add_theme_stylebox_override("hover", UITheme.box(Color("0d111d"), UITheme.GOLD, 1, 4, 2, 2))
	sx.add_theme_stylebox_override("pressed", UITheme.box(Color("090c15"), UITheme.GOLD, 1, 4, 2, 2))
	sx.add_theme_color_override("font_color", UITheme.TEXT_DIM)
	sx.add_theme_color_override("font_hover_color", UITheme.GOLD)
	sx.tooltip_text = ""
	sx.pressed.connect( func() -> void :
		_stash_search.text = ""
		_stash_query = ""
		_stash_search.release_focus()
		refresh())
	chest.add_child(sx)
	_stash_found = UITheme.label("", 12, UITheme.GOLD)
	_stash_found.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_stash_found.position = Vector2(13, 300)
	_stash_found.size = Vector2(334, 20)
	_stash_found.mouse_filter = Control.MOUSE_FILTER_IGNORE
	chest.add_child(_stash_found)

	var gx: = 396.0 + STASH_SIDE
	_stash_inv_title = UITheme.label("", 14, UITheme.TEXT_DIM)
	_stash_inv_title.position = Vector2(gx, 0)
	p.add_child(_stash_inv_title)
	_stash_inv_count = UITheme.label("", 14, UITheme.TEXT_DIM)
	_stash_inv_count.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_stash_inv_count.position = Vector2(gx + 318, 0)
	_stash_inv_count.size = Vector2(100, 20)
	p.add_child(_stash_inv_count)
	for n in Defs.INV_CAP:
		var s: = ItemSlot.new(40)
		s.ctx = "stash"
		_wire_hover(s)
		s.position = Vector2(gx + (n % 10) * 42, 22 + (n / 10) * 42)
		s.clicked.connect(_on_stash_clicked.bind(false))
		p.add_child(s)
		_stash_inv_slots.append(s)
	_stash_all = Button.new()
	_stash_all.position = Vector2(gx, 22 + 6 * 42 + 8)
	_stash_all.size = Vector2(180, 28)
	_stash_all.pressed.connect(_stash_all_pressed)
	p.add_child(_stash_all)



func _stash_mk_buy(key: String, price: int, col: Color, cb: Callable) -> Button:
	var bt: = Button.new()
	bt.flat = true
	bt.focus_mode = Control.FOCUS_NONE
	bt.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	bt.size = Vector2(STASH_TAB_W, 29)
	bt.mouse_entered.connect(bt.queue_redraw)
	bt.mouse_exited.connect(bt.queue_redraw)
	bt.draw.connect( func() -> void :
		var hot: bool = bt.is_hovered()
		bt.draw_rect(Rect2(Vector2(0.5, 0.5), bt.size - Vector2.ONE), Color(col, 0.75 if hot else 0.4), false, 1.0)
		if hot:
			bt.draw_rect(Rect2(Vector2.ZERO, bt.size), Color(col, 0.08))
		var c: = Vector2(14, bt.size.y * 0.5 - 1)
		bt.draw_line(c + Vector2(-5, 0), c + Vector2(5, 0), col, 2.0)
		bt.draw_line(c + Vector2(0, -5), c + Vector2(0, 5), col, 2.0)
		var f: Font = UITheme.font_bold
		var lc: Color = col.lightened(0.35)
		var lt: String = L.t(key)
		var lfs: = 12
		while lfs > 9 and f.get_string_size(lt, HORIZONTAL_ALIGNMENT_LEFT, -1, lfs).x > bt.size.x - 82:
			lfs -= 1
		UITheme.draw_fit(bt, f, Vector2(30, bt.size.y * 0.5 + 4), lt, HORIZONTAL_ALIGNMENT_LEFT, bt.size.x - 80, lfs, lc)
		var pt: String = ShopView.num(price)
		var pw: float = f.get_string_size(pt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		bt.draw_texture_rect(Art.tex("icons/ui/star"), Rect2(bt.size.x - pw - 26, bt.size.y * 0.5 - 8, 16, 16), false)
		UITheme.draw_fit(bt, f, Vector2(bt.size.x - pw - 7, bt.size.y * 0.5 + 5), pt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, lc))
	bt.pressed.connect(cb)
	_stash_side_box.add_child(bt)
	return bt


func _stash_page_label(i: int) -> String:
	var nm: String = sim.stash_name(i) if sim != null else ""
	return nm if nm != "" else L.t("stash_page", [i + 1])


func _stash_rename_begin() -> void :
	if sim == null or _stash_sec != "gear":
		return
	_stash_rename.text = sim.stash_name(_stash_page)
	_stash_rename.placeholder_text = L.t("stash_page", [_stash_page + 1])
	_stash_rename.visible = true
	_stash_title.visible = false
	_stash_rename.grab_focus()
	_stash_rename.select_all()


func _stash_rename_end(keep: bool) -> void :
	if _stash_rename == null or not _stash_rename.visible:
		return
	_stash_rename.visible = false
	_stash_title.visible = true
	if keep and sim != null:
		var nm: String = Sim.clean_stash_name(_stash_rename.text)
		if nm != sim.stash_name(_stash_page):
			_send({"a": "stash_name", "page": _stash_page, "name": nm})
			Sfx.play("click")
	refresh()




static var _match_cache: = {}
func stash_match(it: Dictionary, q: String) -> bool:
	var key: String = "%s/%d/%d/%s/%s" % [L.lang, int(it.get("id", 0)), int(it.get("up", 0)), str(it.get("bsg", "")), str(it.get("soc", ""))]
	var hay: String = _match_cache.get(key, "")
	if hay == "":
		var parts: PackedStringArray = [L.item_name(it)]
		var both: = func(k: String, en: String) -> void :
			parts.append(L.t(k) if L.has(k) else en)
			parts.append(en)
		var rk: String = Defs.RARITY_KEYS[clampi(int(it.get("rar", 0)), 0, Defs.RARITY_KEYS.size() - 1)]
		both.call("rar_" + rk, "primal" if rk == "divine" else rk)
		var slot: String = str(it.get("slot", "")).trim_suffix("2")
		if slot != "":
			both.call("slot_" + slot, slot)
		if str(it.get("wtype", "")) != "":
			both.call("w_" + str(it["wtype"]), str(it["wtype"]))
		if Items.is_sigil(it):
			var sd: Dictionary = Items.sigil_def(str(it.get("sig", "")))
			both.call("stash_sigils", "sigil")
			if str(sd.get("slot", "")) != "":
				both.call("slot_" + str(sd["slot"]), str(sd["slot"]))
			var sn: String = Items.sigil_name(str(it.get("sig", "")))
			if sn != "":
				parts.append(L.x(sn))
				parts.append(sn)
			for c: Variant in sd.get("cls", []):
				both.call("cls_" + str(c), str(c))
		if Items.bound_sigil(it) != "":
			var bn: String = Items.sigil_name(Items.bound_sigil(it))
			parts.append(L.x(bn))
			parts.append(bn)
			both.call("stash_sigils", "sigil")
		if ForgeData.is_shiny(it):
			both.call("shiny", "shiny")
		if Items.greater_count(it) > 0:
			parts.append("t0")
		if int(it.get("up", 0)) > 0:
			parts.append("+%d" % int(it["up"]))
		if Items.is_kon(it):
			both.call("rar_kon", "kon")
		if Items.is_bless(it):
			both.call("stash_charms", "charm")
		if Items.is_stone(it):
			parts.append("stone gem")
		if Items.is_minion(it):
			parts.append("pet print")
		if Items.is_pouch(it):
			both.call("slot_pouch", "pouch")
			parts.append("bag taz currency")
		if Items.steam_tradable(it):
			parts.append("steam market tradable")
		var stats: Dictionary = it.get("stats", {})
		for k: String in stats:
			parts.append(L.stat_line(k, int(stats[k])))
		hay = " ".join(parts).to_lower()
		if _match_cache.size() > 4000:
			_match_cache.clear()
		_match_cache[key] = hay
	for w: String in q.split(" ", false):
		if not hay.contains(w):
			return false
	return true


func _on_stash_clicked(s: ItemSlot, button: int, _double: bool, from_stash: bool) -> void :
	if s.item == null or button != MOUSE_BUTTON_LEFT:
		return
	var sid2: int = int(s.item["id"])
	if from_stash:
		var out: = func() -> void : _send({"a": "unstash", "id": sid2})


		if not Items.is_sigil(s.item) and _claim_here(s.item, "claim_to_bag", out, "stash"):
			return
	if from_stash:
		_send({"a": "unstash", "id": sid2})
	else:
		_stash_item(sid2)




func _stash_pocket_blocks(item: Dictionary) -> bool:
	if sim == null or not is_open("stash") or not (_stash_sec in POCKETS):
		return false
	if sim.stash_pocket_of(item) == _stash_sec:
		return false
	wins["stash"].flash(L.t("stash_only_" + _stash_sec))
	return true



func _stash_all_pressed() -> void :
	if sim == null:
		return
	if not (_stash_sec in POCKETS):
		_send({"a": "stash_all", "page": _stash_page})
		return
	var n: = 0
	for it: Dictionary in sim.st["inv"].duplicate():
		if sim.stash_pocket_of(it) == _stash_sec and not it.get("lock", false) and sim._pocket_room(_stash_sec):
			_send({"a": "stash", "id": int(it["id"]), "page": _stash_page, "to": "pocket"})
			n += 1
	if n == 0:
		wins["stash"].flash(L.t("stash_none_" + _stash_sec))



func _stash_item(id: int) -> void :
	if sim == null:
		return
	var idx: int = sim._inv_index(id)
	if idx >= 0 and _stash_pocket_blocks(sim.st["inv"][idx]):
		return

	if is_open("stash") and _stash_sec in POCKETS:
		_send({"a": "stash", "id": id, "page": _stash_page, "to": "pocket"})
	else:
		_send({"a": "stash", "id": id, "page": _stash_page})



func _stash_drop_on_page(id: int, page: int) -> void :
	if sim == null:
		return
	for sit: Dictionary in sim.st["stash"]:
		if int(sit["id"]) == id:
			_send({"a": "stash_move", "id": id, "page": page})
			return
	_send({"a": "stash", "id": id, "page": page})


func _refresh_stash() -> void :
	var h: Dictionary = sim.st["hero"]
	var stash: Array = []
	var charms: Array = []
	var sigils: Array = []
	var pouches: Array = []
	for sit: Dictionary in sim.st["stash"]:
		match sim.stash_kind(sit):
			"charm":
				charms.append(sit)
			"sigil":
				sigils.append(sit)
			"pouch":
				pouches.append(sit)
			_:
				stash.append(sit)
	var lay: Array = sim.stash_layout()
	var inv: Array = sim.st["inv"]
	var cap: int = sim.stash_cap()
	var shop: Dictionary = sim.st.get("shop", {})
	var c_pages: int = ShopData.charm_pages(shop)
	var s_pages: int = ShopData.sigil_pages(shop)
	var p_pages: int = ShopData.pouch_pages(shop)
	_update_better()
	var pages: int = _stash_pages.size()


	var shown: int = clampi(maxi(cap / Defs.STASH_PAGE, lay.size()), 1, pages)
	var c_shown: int = clampi(maxi(c_pages, ceili(charms.size() / float(Defs.CHARM_STASH))), 0, _stash_ctabs.size())
	var s_shown: int = clampi(maxi(s_pages, ceili(sigils.size() / float(Defs.SIGIL_STASH))), 0, _stash_stabs.size())
	var p_shown: int = clampi(maxi(p_pages, ceili(pouches.size() / float(Defs.POUCH_STASH))), 0, _stash_ptabs.size())
	var pk_list: = {"charm": charms, "sigil": sigils, "pouch": pouches}
	var pk_owned: = {"charm": c_pages, "sigil": s_pages, "pouch": p_pages}
	var pk_shown: = {"charm": c_shown, "sigil": s_shown, "pouch": p_shown}
	var pk_tabs: = {"charm": _stash_ctabs, "sigil": _stash_stabs, "pouch": _stash_ptabs}
	var pk_buy: = {"charm": _stash_buy_ctab, "sigil": _stash_buy_stab, "pouch": _stash_buy_ptab}

	if _stash_sec in POCKETS and int(pk_shown[_stash_sec]) == 0:
		_stash_sec = "gear"
	_stash_page = clampi(_stash_page, 0, shown - 1)
	if _stash_sec in POCKETS:
		_stash_sub = clampi(_stash_sub, 0, int(pk_shown[_stash_sec]) - 1)
	var active: bool = ShopData.active()

	var q: String = _stash_query
	var y: = 6.0
	for i in pages:
		var tab: StashTab = _stash_pages[i]
		tab.visible = i < shown
		if tab.visible:
			tab.position = Vector2(5, y)
			y += 31.0
		var pg_items: Array = lay[i] if i < lay.size() else []
		var used: int = pg_items.size()
		tab.set_info(sim.stash_name(i), L.t("stash_page", [i + 1]), used, Defs.STASH_PAGE)
		tab.set_pressed_no_signal(_stash_sec == "gear" and i == _stash_page)
		tab.tooltip_text = ""
		tab.locked = false
		var hn: = 0
		if q != "":
			for pit: Dictionary in pg_items:
				if stash_match(pit, q):
					hn += 1
		tab.set_hits(hn)
	_stash_buy_tab.visible = active and ShopData.extra_pages(shop) < ShopData.PAGES_MAX
	if _stash_buy_tab.visible:
		_stash_buy_tab.position = Vector2(5, y)
		y += 31.0
	for sec: String in POCKETS:
		var tabs: Array = pk_tabs[sec]
		var list: Array = pk_list[sec]
		var owned: int = pk_owned[sec]
		var n_show: int = pk_shown[sec]
		var per: int = pocket_per(sec)
		var mx: int = pocket_max(sec)
		var buy: Button = pk_buy[sec]
		y += 8.0
		for k in tabs.size():
			var t: StashTab = tabs[k]

			var lock_tab: bool = n_show == 0 and k == 0 and active
			t.visible = k < n_show or lock_tab
			t.locked = lock_tab
			if not t.visible:
				continue
			t.position = Vector2(5, y)
			y += 31.0
			var used2: int = clampi(list.size() - k * per, 0, per)
			var nm: String = pocket_name(sec)
			t.set_info("", nm if n_show <= 1 else "%s %d" % [nm, k + 1], used2, per)
			t.set_pressed_no_signal(_stash_sec == sec and k == _stash_sub and not lock_tab)
			t.tooltip_text = ""
			var hn2: = 0
			if q != "" and not lock_tab:
				for n in used2:
					if stash_match(list[k * per + n], q):
						hn2 += 1
			t.set_hits(hn2)
			t.fresh = sim.stash_new_n(sec, k) if not lock_tab else 0
			t.queue_redraw()
		buy.visible = active and owned > 0 and owned < mx
		if buy.visible:
			buy.position = Vector2(5, y)
			y += 31.0
	_stash_side_box.custom_minimum_size.y = maxf(y + 4.0, _stash_side_scroll.size.y - 2.0)
	var on_pocket: bool = _stash_sec != "gear"
	var plist: Array = pk_list.get(_stash_sec, [])
	var pper: int = pocket_per(_stash_sec)
	var pcap: int = sim.charm_cap() if _stash_sec == "charm" else (sim.pouch_cap() if _stash_sec == "pouch" else sim.sigil_cap())
	_stash_found.visible = false
	if on_pocket:
		var pn: String = pocket_name(_stash_sec)
		var many: int = pk_shown[_stash_sec]
		_stash_title.text = pn if many <= 1 else "%s %d" % [pn, _stash_sub + 1]
	else:
		_stash_title.text = _stash_page_label(_stash_page)
	var tfs: = 18
	while tfs > 11 and UITheme.font_title.get_string_size(_stash_title.text, HORIZONTAL_ALIGNMENT_LEFT, -1, tfs).x > _stash_title.size.x:
		tfs -= 1
	_stash_title.add_theme_font_size_override("font_size", tfs)
	_stash_pen.visible = not on_pocket
	_stash_pen.tooltip_text = ""
	_stash_shared.visible = false
	for n in _stash_slots.size():
		_stash_slots[n].visible = not on_pocket
		var cur_pg: Array = lay[_stash_page] if _stash_page < lay.size() else []
		var it: Variant = cur_pg[n] if n < cur_pg.size() and not on_pocket else null
		var blocked: bool = it != null and Items.equip_error(it, str(h["cls"]), int(h["lvl"])) != ""
		_stash_slots[n].set_item(it, false, blocked, _stash_page * Defs.STASH_PAGE + n >= cap, _compare_text(it) if it != null else "")
		_stash_slots[n].set_dim(q != "" and it != null and not stash_match(it, q))
	var pk_col: Color = POCKET_COL.get(_stash_sec, Color("ffb45a"))
	_stash_title.add_theme_color_override("font_color", pk_col if on_pocket else UITheme.GOLD)
	for n in _stash_charm_slots.size():
		_stash_charm_slots[n].visible = on_pocket
		if _stash_charm_slots[n].pocket != pk_col:
			_stash_charm_slots[n].pocket = pk_col
			_stash_charm_slots[n].queue_redraw()
		var pidx: int = _stash_sub * pper + n
		var cit: Variant = plist[pidx] if on_pocket and pidx < plist.size() else null
		_stash_charm_slots[n].set_item(cit, false, false, false, _compare_text(cit) if cit != null else "")
		_stash_charm_slots[n].set_dim(q != "" and cit != null and not stash_match(cit, q))
	_stash_auto_sw.visible = on_pocket
	_stash_auto_l.visible = on_pocket

	_stash_open_btn.visible = on_pocket and _stash_sec == "pouch"
	_stash_take_btn.visible = _stash_open_btn.visible
	if _stash_open_btn.visible:
		var any_p: = false
		for pp: Dictionary in pouches:
			if not pp.get("lock", false) and not Items.is_uprint(pp) and not Items.is_uber_key(pp):
				any_p = true
				break
		_stash_open_btn.disabled = not any_p
		_stash_take_btn.disabled = pouches.is_empty() or sim.st["inv"].size() >= sim.inv_cap()
	if on_pocket:
		var aon: bool = sim.auto_stash_on(_stash_sec)
		if _stash_auto_sw.on != aon:
			_stash_auto_sw.on = aon
		_stash_auto_l.text = L.t("stash_auto_" + _stash_sec)
		_stash_auto_l.size.x = 98.0 if _stash_sec == "pouch" else 282.0
		_stash_auto_l.add_theme_color_override("font_color", UITheme.TEXT if aon else UITheme.TEXT_DIM)
		_stash_auto_l.tooltip_text = L.t("stash_auto_tip")
		_stash_auto_sw.tooltip_text = _stash_auto_l.tooltip_text


	_stash_view_to("%s:%d" % [_stash_sec, _stash_sub] if on_pocket and is_open("stash") else "")
	for ks: String in _stash_seen_sent.keys():
		if sim.stash_new_n(ks.get_slice(":", 0), int(ks.get_slice(":", 1))) == 0:
			_stash_seen_sent.erase(ks)
	if on_pocket:
		_stash_count.text = L.t("stash_count", [plist.size(), pcap])
		_stash_count.add_theme_color_override("font_color", UITheme.BAD if plist.size() >= pcap else UITheme.TEXT_DIM)
	else:
		_stash_count.text = L.t("stash_count", [stash.size(), cap])
		_stash_count.add_theme_color_override("font_color", UITheme.BAD if stash.size() >= cap else UITheme.TEXT_DIM)
	var icap: int = sim.inv_cap()
	for n in _stash_inv_slots.size():
		var it: Variant = inv[n] if n < inv.size() else null
		var blocked: bool = it != null and Items.equip_error(it, str(h["cls"]), int(h["lvl"])) != ""
		_stash_inv_slots[n].set_item(it, false, blocked, n >= icap, _compare_text(it) if it != null else "")
		_stash_inv_slots[n].set_dim(q != "" and it != null and not stash_match(it, q))
	_stash_inv_count.text = L.t("inv_count", [inv.size(), icap])
	_stash_inv_count.add_theme_color_override("font_color", UITheme.BAD if inv.size() >= icap else UITheme.TEXT_DIM)
	var any_room: = false
	for it2: Dictionary in inv:
		if sim.stash_room(it2):
			any_room = true
			break
	_stash_all.disabled = inv.is_empty() or not any_room
	_stash_sort.disabled = stash.size() < 2






func _build_skills() -> void :
	var p: = _page("skills")
	var size: Vector2 = PAGE_SIZE["skills"]
	var tabs: Array = [["tal_tab_combat", ""], ["tal_tab_life", "life"], ["tal_tab_paragon", "paragon"]]
	var tw: = 150.0
	var x0: float = (size.x - tw * tabs.size() - 6.0 * (tabs.size() - 1)) * 0.5
	for i in tabs.size():
		var b: = Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.position = Vector2(x0 + i * (tw + 6.0), 0)
		b.size = Vector2(tw, 30)
		b.add_theme_font_override("font", UITheme.font_title)
		b.add_theme_font_size_override("font_size", 13)
		var active: bool = str(tabs[i][1]) == ""
		var st: = UITheme.box(Color("1b243d") if active else Color("2a1614"), UITheme.GOLD if active else Color("2d3a5e"), 1, 3, 8, 4)
		b.add_theme_stylebox_override("normal", st)
		b.add_theme_stylebox_override("pressed", st)
		b.add_theme_stylebox_override("hover", st if active else UITheme.box(Color("3a201c"), UITheme.BORDER_HI, 1, 3, 8, 4))
		b.add_theme_color_override("font_color", UITheme.GOLD if active else UITheme.TEXT)
		var target: String = tabs[i][1]
		if target != "":
			b.pressed.connect( func() -> void : open(target))
		p.add_child(b)
		b.visible = false
		_tal_tabs.append([b, str(tabs[i][0])])
	_skills = TalentTree.new()
	_skills.position = Vector2(0, 0)
	_skills.size = Vector2(size.x, size.y)

	var skill_air: = UiFx.Motes.new("mote", UiFx.accent("skills").lightened(0.2), 14, 0.7)
	skill_air.size = _skills.size
	_skills.add_child(skill_air)
	_skills.move_child(skill_air, 0)
	_skills.learn.connect( func(id: String) -> void : _send({"a": "skill", "id": id}))
	_skills.refund.connect( func(id: String) -> void :
		if sim != null and sim.skill_rank(id) > 0:
			_send({"a": "unskill", "id": id}))
	_skills.reset_pressed.connect( func() -> void : _send({"a": "respec"}))
	_skills.slot_pick.connect( func(idx: int, board: String) -> void :
		_send({"a": "star_slot", "idx": idx, "to": board})
		Sfx.play("learn")
		refresh())
	_skills.asc_pick.connect( func(aid: String) -> void :
		_send({"a": "asc", "to": aid})
		Sfx.play("learn" if aid != "" else "click")
		refresh())
	_skills.asc_node.connect( func(id: String, on: bool) -> void :
		var err: String = sim.asc_node_error(id) if on else ""
		if err != "":
			Sfx.play("error")
			error.emit(err)
			return
		_send({"a": "asc_node", "id": id, "on": on})
		Sfx.play("learn" if on else "click")
		refresh())
	p.add_child(_skills)




func _refresh_paragon_tab() -> void :
	var b: Button = _tal_tabs[2][0]
	var open_now: bool = paragon_unlocked()
	var free: int = sim.paragon_points_free() if open_now else 0
	b.text = L.t("tal_tab_paragon").to_upper() + ("  (%d)" % free if free > 0 else "")
	b.tooltip_text = "" if open_now else L.t("paragon_locked_tip", [Defs.MAX_LEVEL])
	b.modulate.a = 1.0 if open_now else 0.5
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		b.add_theme_color_override(cname, UITheme.GOLD if free > 0 else UITheme.TEXT)


func _refresh_skills() -> void :
	_refresh_paragon_tab()
	_skills.sim = sim
	_skills.refresh()





const PARAGON_ICON: = {"move": "life/travel_pct", "mana": "life/skill_bp", "crit": "life/crit_bp", "critdmg": "life/critdmg_bp", 
	"aspd": "life/aspd_bp", "cdr": "life/cdr_bp", "armor": "life/armor_pct", "mres": "life/block_bp", "hp": "life/hp_bp", 
	"regen": "life/regen_pct", "loh": "life/loh_bp", "potion": "ui/potion"}




func _build_paragon() -> void :
	var p: = _page("paragon")
	var pw: float = PAGE_SIZE["paragon"].x
	_pg_title = UITheme.label("", 20, UITheme.GOLD, true)
	_pg_title.position = Vector2(0, 0)
	p.add_child(_pg_title)
	_pg_points = UITheme.label("", 16, UITheme.GOLD)
	_pg_points.add_theme_font_override("font", UITheme.font_bold)
	_pg_points.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_pg_points.position = Vector2(pw - 260, 4)
	_pg_points.size = Vector2(170, 22)
	p.add_child(_pg_points)
	_pg_spent = UITheme.label("", 13, UITheme.TEXT_DIM)
	_pg_spent.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_pg_spent.position = Vector2(pw - 84, 6)
	_pg_spent.size = Vector2(84, 20)
	p.add_child(_pg_spent)
	_pg_bar = Hud.Bar.new()
	_pg_bar.fill = Color("6fb7e8")
	_pg_bar.font_size = 12
	_pg_bar.position = Vector2(0, 32)
	_pg_bar.size = Vector2(pw, 18)
	p.add_child(_pg_bar)
	var col_w: = (pw - 12.0) * 0.5
	var layout: Array = [["core", 0, 60.0], ["offense", 0, 60.0 + 24.0 + 3 * 30.0 + 8.0], ["defense", 1, 60.0], ["utility", 1, 60.0 + 24.0 + 4 * 30.0 + 8.0]]
	for entry: Array in layout:
		var cat: String = entry[0]
		var x: float = int(entry[1]) * (col_w + 12.0)
		var y: float = entry[2]
		var head: = UITheme.label("", 14, UITheme.GOLD, true)
		head.position = Vector2(x, y)
		p.add_child(head)
		_pg_heads[cat] = head
		var line: = ColorRect.new()
		line.color = UITheme.BORDER
		line.position = Vector2(x, y + 21)
		line.size = Vector2(col_w, 1)
		p.add_child(line)
		y += 24.0
		for key: String in Defs.PARAGON_KEYS:
			if str(Defs.PARAGON[key]["cat"]) != cat:
				continue
			var icon: = TextureRect.new()
			icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
			icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			icon.position = Vector2(x, y + 2)
			icon.size = Vector2(26, 26)
			icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
			p.add_child(icon)
			var nm: = UITheme.label("", 15, UITheme.TEXT)
			nm.position = Vector2(x + 32, y + 5)
			nm.size = Vector2(col_w - 32 - 156, 20)
			p.add_child(nm)
			var val: = UITheme.label("", 15, UITheme.TEXT)
			val.add_theme_font_override("font", UITheme.font_bold)
			val.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
			val.position = Vector2(x + col_w - 152, y + 5)
			val.size = Vector2(64, 20)
			p.add_child(val)
			var rank: = UITheme.label("", 13, UITheme.TEXT_DIM)
			rank.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
			rank.position = Vector2(x + col_w - 84, y + 7)
			rank.size = Vector2(48, 20)
			p.add_child(rank)
			var b: = Button.new()
			b.text = "+"
			b.position = Vector2(x + col_w - 30, y + 2)
			b.size = Vector2(30, 26)
			b.focus_mode = Control.FOCUS_NONE
			var k: = key
			b.pressed.connect( func() -> void : _send({"a": "paragon", "id": k, "n": 10 if Input.is_key_pressed(KEY_SHIFT) else 1}))
			p.add_child(b)
			_pg_rows[key] = {"icon": icon, "name": nm, "val": val, "rank": rank, "btn": b}
			y += 30.0

	_pg_hint = UITheme.label("", 13, UITheme.TEXT_DIM)
	_pg_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_pg_hint.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	_pg_hint.add_theme_constant_override("line_spacing", 0)
	_pg_hint.position = Vector2(0, PAGE_SIZE["paragon"].y - 40)
	_pg_hint.size = Vector2(pw - 166, 40)
	p.add_child(_pg_hint)
	_pg_reset = Button.new()
	_pg_reset.position = Vector2(pw - 150, PAGE_SIZE["paragon"].y - 30)
	_pg_reset.size = Vector2(150, 28)
	_pg_reset.focus_mode = Control.FOCUS_NONE
	_pg_reset.pressed.connect( func() -> void : _send({"a": "paragon_reset"}))
	p.add_child(_pg_reset)


func _refresh_paragon() -> void :
	var h: Dictionary = sim.st["hero"]
	var cls: Dictionary = Defs.CLASSES[h["cls"]]
	var unlocked: bool = int(h["lvl"]) >= Defs.MAX_LEVEL
	var plvl: int = sim.paragon_level()
	var free: int = sim.paragon_points_free()
	_pg_title.text = L.t("pg_level", [plvl])
	_pg_points.text = L.t("pg_points", [free])
	_pg_points.add_theme_color_override("font_color", UITheme.GOLD if free > 0 else UITheme.TEXT_DIM)
	_pg_spent.text = L.t("pg_spent", [sim.paragon_points_spent()])
	if unlocked:
		var need: int = Defs.paragon_xp_need(plvl)
		_pg_bar.set_value(float(h["pxp"]) / float(need), L.t("pg_xp", [L.short(int(h["pxp"])), L.short(need)]))
	else:
		_pg_bar.set_value(0.0, L.t("level", [int(h["lvl"])]) + " / %d" % Defs.MAX_LEVEL)
	for cat: String in _pg_heads:
		_pg_heads[cat].text = L.t("pgc_" + cat)
	for key: String in _pg_rows:
		var row: Dictionary = _pg_rows[key]
		var node: Dictionary = Defs.PARAGON[key]
		var rank: int = sim.paragon_rank(key)
		var cap: int = node["max"]
		row["icon"].texture = Art.tex("icons/" + str(PARAGON_ICON.get(key, "ui/attr_" + str(cls["primary"]))))
		row["name"].text = L.t("pg_" + key, [L.t("attr_" + str(cls["primary"]))]) if key == "main" else L.t("pg_" + key)
		_fit_label(row["name"], 15, 11)
		row["val"].text = L.paragon_value(key, rank)
		row["val"].add_theme_color_override("font_color", UITheme.GREEN if rank > 0 else UITheme.TEXT_DIM)
		row["rank"].text = L.t("pg_rank", [rank, cap]) if cap > 0 else L.t("pg_rank_open", [rank])
		row["btn"].disabled = sim.paragon_error(key) != ""
		row["btn"].tooltip_text = ""
	_pg_reset.disabled = sim.paragon_points_spent() == 0
	_pg_hint.text = "" if unlocked else L.t("pg_locked", [Defs.MAX_LEVEL])
	_pg_reset.text = L.t("pg_reset")





class StatTile:
	extends Control
	var caption: = ""
	var value: = ""
	var sub: = ""
	var col: = UITheme.GOLD

	func set_values(c: String, v: String, s: String) -> void :
		if c != caption or v != value or s != sub:
			caption = c
			value = v
			sub = s
			queue_redraw()

	func _draw() -> void :
		draw_style_box(UITheme.box(UITheme.BG_RAISED, UITheme.BORDER, 1, 4), Rect2(Vector2.ZERO, size))
		draw_rect(Rect2(1, 1, 3, size.y - 2), Color(col, 0.85))
		UITheme.draw_fit(self, UITheme.font_body, Vector2(14, 17), caption.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, size.x - 20, 11, UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_title, Vector2(14, 41), value, HORIZONTAL_ALIGNMENT_LEFT, size.x - 20, 21, col)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(14, 57), sub, HORIZONTAL_ALIGNMENT_LEFT, size.x - 20, 12, UITheme.TEXT_DIM)




class StatPanel:
	extends Control
	const ROW_H: = 21.0
	const TOP: = 32.0
	var title: = ""
	var rows: Array = []
	var empty: = ""

	func set_rows(t: String, r: Array, e: String = "") -> void :
		if t != title or r != rows or e != empty:
			title = t
			rows = r
			empty = e
			queue_redraw()

	func row_h() -> float:
		return minf(ROW_H, (size.y - TOP - 6.0) / maxf(1.0, float(rows.size())))

	func _draw() -> void :
		draw_style_box(UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 4), Rect2(Vector2.ZERO, size))
		UITheme.draw_fit(self, UITheme.font_title, Vector2(12, 21), title.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, size.x - 24, 13, UITheme.GOLD)
		draw_line(Vector2(10, 27), Vector2(size.x - 10, 27), Color(UITheme.BORDER_HI, 0.5), 1.0)
		if rows.is_empty():
			draw_multiline_string(UITheme.font_body, Vector2(12, TOP + 18.0), empty, HORIZONTAL_ALIGNMENT_LEFT, size.x - 24, 13, 4, UITheme.TEXT_DIM)
			return
		var rh: = row_h()
		var fs: = 14 if rh >= 19.0 else 13
		for i in rows.size():
			var y: = TOP + i * rh
			if i % 2 == 0:
				draw_rect(Rect2(6, y, size.x - 12, rh), Color(1, 1, 1, 0.035))
			var dim: bool = rows[i][2]
			var base: = y + rh * 0.5 + 5.0
			UITheme.draw_fit(self, UITheme.font_body, Vector2(12, base), str(rows[i][0]), HORIZONTAL_ALIGNMENT_LEFT, size.x - 110, fs, Color(UITheme.TEXT_DIM, 0.6) if dim else UITheme.TEXT_DIM)
			var v: = str(rows[i][1])
			var vw: = UITheme.font_bold.get_string_size(v, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(size.x - 12 - vw, base), v, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(UITheme.TEXT_DIM, 0.55) if dim else UITheme.TEXT)


const CHAR_TABS: Array[String] = ["off", "def", "util"]
const ELEMENT_COL: = {"fire": Color("ff8a3d"), "bleed": Color("e0453a"), "poison": Color("9be85a"), "cold": Color("8fd6ff"), "lightning": Color("f2e36b")}
const CHAR_LEFT: = 236.0
const CHAR_H: = 408.0






func _build_character() -> void :
	var p: = _page("char")
	var left: = Panel.new()
	left.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 4))
	left.size = Vector2(CHAR_LEFT, CHAR_H)
	p.add_child(left)
	_char_scene = UiFx.HeroScene.new()
	_char_scene.position = Vector2(8, 8)
	_char_scene.size = Vector2(CHAR_LEFT - 16, 190)
	_char_scene.feet = Vector2(CHAR_LEFT * 0.5 - 8, 182)
	left.add_child(_char_scene)
	_char_holder = Node2D.new()
	_char_holder.position = Vector2(CHAR_LEFT * 0.5, 190)
	left.add_child(_char_holder)
	_char_scene.figure = _char_holder
	_char_name = UITheme.label("", 21, UITheme.GOLD, true)
	_char_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_char_name.clip_text = true
	_char_name.position = Vector2(8, 202)
	_char_name.size = Vector2(CHAR_LEFT - 16, 28)
	left.add_child(_char_name)
	_char_lvl = UITheme.label("", 13, UITheme.TEXT)
	_char_lvl.add_theme_font_override("font", UITheme.font_bold)
	_char_lvl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_char_lvl.clip_text = true
	_char_lvl.position = Vector2(4, 230)
	_char_lvl.size = Vector2(CHAR_LEFT - 8, 18)
	left.add_child(_char_lvl)

	_char_els = Chips.new()
	_char_els.mouse_filter = Control.MOUSE_FILTER_STOP
	_char_els.position = Vector2(12, 252)
	_char_els.size = Vector2(CHAR_LEFT - 24, 22)
	left.add_child(_char_els)

	var attr: = Panel.new()
	attr.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_RAISED, UITheme.BORDER_HI, 1, 4))
	attr.position = Vector2(12, 262)
	attr.size = Vector2(CHAR_LEFT - 24, 52)
	left.add_child(attr)
	_char_attr_box = attr
	_char_main = UITheme.label("", 16, UITheme.GOLD)
	_char_main.add_theme_font_override("font", UITheme.font_bold)
	_char_main.add_theme_constant_override("line_spacing", 2)
	_char_main.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_char_main.position = Vector2(0, 3)
	_char_main.size = Vector2(attr.size.x, 46)
	attr.add_child(_char_main)

	_char_bar_l = UITheme.label("", 12, UITheme.TEXT_DIM)
	_char_bar_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_char_bar_l.position = Vector2(0, 330)
	_char_bar_l.size = Vector2(CHAR_LEFT, 16)
	left.add_child(_char_bar_l)
	for i in Defs.ABILITY_SLOTS:
		var tile: = Panel.new()
		tile.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG, UITheme.BORDER_HI, 1, 2))
		tile.position = Vector2((CHAR_LEFT - Defs.ABILITY_SLOTS * 46 + 2) * 0.5 + i * 46, 348)
		tile.size = Vector2(44, 44)
		tile.mouse_filter = Control.MOUSE_FILTER_STOP
		left.add_child(tile)
		var icon: = TextureRect.new()
		icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		icon.position = Vector2(5, 5)
		icon.size = Vector2(34, 34)
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tile.add_child(icon)
		var lv: = UITheme.outline(UITheme.label("", 11, UITheme.TEXT), 4)
		lv.add_theme_font_override("font", UITheme.font_bold)
		lv.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		lv.position = Vector2(0, 28)
		lv.size = Vector2(41, 14)
		tile.add_child(lv)
		_char_bar.append({"tile": tile, "icon": icon, "lv": lv})


	var x0: = CHAR_LEFT + 12.0
	var rw: = 940.0 - x0
	var tw: = (rw - 3 * 8.0) / 4.0
	for i in 4:
		var t: = StatTile.new()
		t.position = Vector2(x0 + i * (tw + 8.0), 0)
		t.size = Vector2(tw, 66)
		p.add_child(t)
		_char_tiles.append(t)
	for i in CHAR_TABS.size():
		var b: = Button.new()
		b.toggle_mode = true
		b.position = Vector2(x0 + i * 126, 76)
		b.size = Vector2(122, 28)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_override("font", UITheme.font_title)
		b.add_theme_font_size_override("font_size", 13)
		var id: String = CHAR_TABS[i]
		b.pressed.connect( func() -> void :
			_char_tab = id
			Sfx.play("click")
			refresh())
		p.add_child(b)
		_char_tab_btns.append(b)
	var pw: = (rw - 8.0) / 2.0
	for i in 2:
		var sp: = StatPanel.new()
		sp.position = Vector2(x0 + i * (pw + 8.0), 112)
		sp.size = Vector2(pw, CHAR_H - 112)
		p.add_child(sp)
		_char_panels.append(sp)




func detail_rows(tab_id: String) -> Array:
	var h: Dictionary = sim.st["hero"]
	var hs: Dictionary = sim.hs
	var cls: String = h["cls"]
	var enemy_lvl: int = Defs.enemy_level(int(sim.st["zone"]), int(sim.st["depth"]), sim.difficulty())
	var plus: = func(name: String, bp: int) -> Array: return [L.t(name), "+" + L.pct(bp) + " %", bp == 0]
	var share: = func(name: String, bp: int) -> Array: return [L.t(name), L.pct(bp) + " %", bp == 0]
	var count: = func(name: String, n: int) -> Array: return [L.t(name), L.num(n), n == 0]

	var capped: = func(name: String, bp: int, cap: int) -> Array: return [L.t(name), L.t("st_capped", [L.pct(bp) + " %", L.pct(cap) + " %"]), bp == 0]
	match tab_id:
		"off":
			var attack: Array = [
				[L.t("st_damage"), "%s – %s" % [L.short(int(hs["dmg_min"])), L.short(int(hs["dmg_max"]))], false], 
				[L.t("st_wspd"), L.hundredths(int(hs["wspd"])), false], 
				[L.t("st_aspd"), L.dec(int(hs["aspd"]) * 100 / int(hs["atk_need"])), false], 
				capped.call("st_crit", int(hs["crit_bp"]), Defs.CAP_CRIT_BP), 
				share.call("st_critdmg", int(hs["critdmg_bp"])), 
				[L.t("st_cdmg"), "%d %%" % Defs.class_dmg_shown(cls), false], 
				plus.call("st_basic", int(hs["basic_bp"])), 
				plus.call("st_strong", int(hs["strong_bp"])), 
				plus.call("st_special", int(hs["special_bp"])), 
				plus.call("st_dot", int(hs["dot_bp"])), 
				capped.call("st_cdr", int(hs["cdr_bp"]), Defs.CAP_CDR_BP), 
				count.call("st_thorns", int(hs["thorns"])), 
			]

			var bonus: Array = []
			for t: String in Defs.DMG_TYPES:
				if int(hs["dmg_%s_bp" % t]) != 0:
					bonus.append([L.t("st_tdmg", [L.t("dt_" + t)]), "+" + L.pct(int(hs["dmg_%s_bp" % t])) + " %", false])
			for k: String in ["boss_bp", "vuln_bp"] + Sim.COND_KEYS:
				if int(hs[k]) != 0:
					bonus.append(plus.call("st_" + k.trim_suffix("_bp"), int(hs[k])))
			if int(hs.get("minion_bp", 0)) != 0:
				bonus.append(plus.call("st_minion", int(hs["minion_bp"])))
			return [[L.t("st_head_attack"), attack], [L.t("st_head_bonus"), bonus, L.t("st_no_bonus")]]
		"def":
			var red: int = Defs.armor_reduction_bp(int(hs["armor"]), enemy_lvl)
			var mred: int = Defs.armor_reduction_bp(int(hs["mres"]), enemy_lvl)
			var guard: int = Defs.class_guard_bp(cls, int(sim.st["hero"]["lvl"]))
			var protect: Array = [
				count.call("st_armor", int(hs["armor"])), 
				share.call("st_reduction", red), 
				count.call("st_mres", int(hs["mres"])), 
				share.call("st_mreduction", mred), 
				capped.call("st_dodge", int(hs["dodge_bp"]), Defs.CAP_DODGE_BP), 
				share.call("st_critres", int(hs["critres_bp"])), 
				share.call("st_guard", guard), 
				capped.call("st_lessdmg", int(hs.get("dr_bp", 0)) - guard, Defs.CAP_DR_BP), 
				capped.call("st_bigdr", int(hs.get("bigdr_bp", 0)), Defs.CAP_BIGDR_BP), 
				count.call("st_regen", int(hs["regen"])), 
				count.call("st_loh", int(hs["loh"])), 
				count.call("st_lok", int(hs["lok"])), 
				[L.t("st_potions"), str(sim.max_potions()), false], 
			]
			var resist: Array = []
			for t: String in Defs.DMG_TYPES:


				var rtxt: String = L.t("st_capped", [L.pct(int(hs["res_%s_bp" % t])) + " %", L.pct(Defs.CAP_RES_BP) + " %"])
				var over: int = int(hs.get("res_%s_raw" % t, 0)) - Defs.CAP_RES_BP
				if over > 0:
					rtxt += "  +" + L.pct(over) + " %"
				resist.append([L.stat_name("res_%s_bp" % t), rtxt, int(hs["res_%s_bp" % t]) == 0])

			var rec: Array = [
				plus.call("st_healrec", int(hs.get("heal_bp", 0))), 
				plus.call("st_barrier", int(hs.get("shield_bp", 0))), 
				count.call("st_lodge", int(hs.get("lodge", 0))), 
				plus.call("st_potheal", int(hs.get("potheal_bp", 0))), 
				capped.call("st_potcd", int(hs.get("potcd_bp", 0)), Defs.CAP_POTCD_BP), 
				capped.call("st_revive", int(hs.get("revive_bp", 0)), Defs.CAP_REVIVE_BP), 
			]
			for r: Array in rec:
				if not bool(r[2]):
					resist.append(r)
			return [[L.t("st_head_protect"), protect], [L.t("st_head_resist2") if resist.size() > Defs.DMG_TYPES.size() else L.t("st_head_resist"), resist]]
		_:
			var res_name: String = L.t("res_" + cls)
			var resource: Array = [
				[L.t("st_res_max", [res_name]), L.num(int(hs["max_mana"])), false], 
				[L.t("st_res_sec", [res_name]), L.num(int(hs["mana_regen"])), int(hs["mana_regen"]) == 0], 
				[L.t("st_res_kill", [res_name]), L.num(int(hs["mok"])), int(hs["mok"]) == 0], 
				[L.t("st_res_crit", [res_name]), L.num(int(hs.get("moc", 0))), int(hs.get("moc", 0)) == 0], 
				capped.call("st_mcr", int(hs["mcr_bp"]), Defs.CAP_MCR_BP), 
			]
			var finds: Array = [
				plus.call("st_gf", int(hs["gf_bp"])), 
				plus.call("st_mf", int(hs["mf_bp"])), 
				plus.call("st_dq", sim.drop_qty_bp()), 
				plus.call("st_xp", int(hs["xp_bp"])), 
				plus.call("st_potionfind", int(hs["potion_bp"])), 
				plus.call("st_move", int(hs["move_bp"]) + sim.lfv("travel_pct") * 100), 
			]
			return [[L.t("st_head_resource"), resource], [L.t("st_head_finds"), finds]]



func _hero_fig_scale(cls: String) -> float:
	var hero_box: Array = AnimDB.ACTORS[str(Defs.CLASSES[cls]["sprite"])]["_box"]
	return Art.menu_scale(str(Defs.CLASSES[cls]["sprite"]), 150.0 / (float(hero_box[3]) - float(hero_box[1])))


func _refresh_character() -> void :
	var h: Dictionary = sim.st["hero"]
	var hs: Dictionary = sim.hs
	var cls: String = h["cls"]
	var char_key: String = Profile.sprite_key(cls, Profile.skin_of(sim.st))
	if _char_cls != cls or _char_key != char_key:
		_char_cls = cls
		_char_key = char_key
		for c in _char_holder.get_children():
			c.queue_free()
		var a: = Actor.new()
		_char_holder.add_child(a)
		a.setup(char_key, false, Art.menu_scale(char_key, 2.0))
		a.freeze()
		Art.snap.call_deferred(a)
	for fig: Node in _char_holder.get_children():
		if fig is Actor and not fig.is_queued_for_deletion():
			fig.rescale(Art.menu_scale(fig.key, 2.0))
			fig.set_weapon(Actor.UNARMED)
			Art.snap(fig)
	var primary: String = Defs.CLASSES[cls]["primary"]
	var hero_name: String = str(h.get("name", ""))
	_char_name.text = hero_name if hero_name != "" else L.t("cls_" + cls)
	var cls_tag: String = L.t("cls_" + cls) + "  ·  " if hero_name != "" else ""
	if int(h["lvl"]) >= Defs.MAX_LEVEL:
		_char_lvl.text = cls_tag + L.t("level_paragon", [int(h["lvl"]), sim.paragon_level()])
	else:
		_char_lvl.text = cls_tag + L.t("level", [int(h["lvl"])])
	_char_lvl.tooltip_text = "" if int(h["lvl"]) >= Defs.MAX_LEVEL else "%s / %s XP" % [L.short(int(h["xp"])), L.short(Defs.xp_need(int(h["lvl"])))]


	_char_els.visible = false
	_char_main.text = "%s  %d\n+%d%% %s" % [L.t("attr_" + primary), int(hs["primary"]), int(hs["primary"]) * Defs.PRIMARY_DMG_BP / 100, L.t("st_damage")]
	_char_attr_box.tooltip_text = ""
	_char_scene.set_zone(str(Defs.ZONES[int(sim.st["zone"]) - 1]["id"]))
	_char_scene.col = UiFx.CLASS_COL.get(cls, UITheme.GOLD)

	_char_bar_l.text = L.t("abil_bar")
	var slots: Array = sim.ability_slots()
	for i in _char_bar.size():
		var id: String = str(slots[i]) if i < slots.size() else ""
		var slot: Dictionary = _char_bar[i]
		slot["icon"].texture = Art.tex("icons/k/" + str(Defs.ABILITIES[id]["icon"])) if id != "" else null
		slot["lv"].text = str(sim.ability_base_level(id)) if id != "" else ""
		slot["tile"].tooltip_text = "%s\n%s  ·  %s" % [L.ab(id), L.t("abk_" + str(Defs.ABILITIES[id]["kind"])), L.t("abil_level", [sim.ability_base_level(id), Defs.MAX_ABILITY_LEVEL])] if id != "" else L.t("abil_empty")

	var enemy_lvl: int = Defs.enemy_level(int(sim.st["zone"]), int(sim.st["depth"]), sim.difficulty())
	_char_tiles[0].col = UITheme.GOLD
	_char_tiles[0].set_values(L.t("st_dps"), L.short(int(hs["dps10"]) / 10), "%s – %s %s" % [L.short(int(hs["dmg_min"])), L.short(int(hs["dmg_max"])), L.t("st_per_hit")])
	_char_tiles[1].col = Color("d6553f")
	_char_tiles[1].set_values(L.t("st_hp"), L.num(int(hs["max_hp"])), L.t("st_regen_n", [L.num(int(hs["regen"]))]))
	_char_tiles[2].col = Color("b9c0cc")
	_char_tiles[2].set_values(L.t("st_armor"), L.num(int(hs["armor"])), L.t("st_less_phys", [L.pct(Defs.armor_reduction_bp(int(hs["armor"]), enemy_lvl))]))
	_char_tiles[3].col = Color("8f7fe0")
	_char_tiles[3].set_values(L.t("st_mres"), L.num(int(hs["mres"])), L.t("st_less_magic", [L.pct(Defs.armor_reduction_bp(int(hs["mres"]), enemy_lvl))]))

	for i in CHAR_TABS.size():
		_char_tab_btns[i].text = L.t("st_tab_" + CHAR_TABS[i])
		_char_tab_btns[i].set_pressed_no_signal(CHAR_TABS[i] == _char_tab)
	var lists: Array = detail_rows(_char_tab)
	for i in 2:
		_char_panels[i].set_rows(str(lists[i][0]), lists[i][1], str(lists[i][2]) if lists[i].size() > 2 else "")




const ABIL_SIZE: = Vector2(980, 480)
const ABIL_LIST_W: = 550.0
const ABIL_TYPE_COL: = {"physical": Color("e8c98f"), "fire": Color("ff8a3d"), "cold": Color("8fd6ff"), "lightning": Color("c7e4ff"), 
	"poison": Color("9be85a"), "arcane": Color("c98cff")}




class AbilHead:
	extends Control
	var icon: Texture2D
	var title: = ""
	var kind: = ""
	var type_name: = ""
	var type_col: = Color.WHITE
	var state: = ""
	var state_col: = UITheme.TEXT_DIM
	var locked: = false

	func _init() -> void :
		custom_minimum_size = Vector2(0, 76)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _draw() -> void :
		var box: = Rect2(0, 0, 76, 76)
		draw_style_box(UITheme.box(UITheme.BG, Color(UITheme.BORDER, 0.7) if locked else UITheme.BORDER_HI, 1, 4), box)
		if icon != null:
			draw_texture_rect(icon, Rect2(4, 4, 68, 68), false, Color(0.3, 0.29, 0.28, 0.85) if locked else Color.WHITE)
		var x: = 90.0
		UITheme.draw_fit(self, UITheme.font_title, Vector2(x, 22), title, HORIZONTAL_ALIGNMENT_LEFT, size.x - x, 18, UITheme.GOLD)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x, 44), kind, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.TEXT_DIM)
		var kw: = UITheme.font_body.get_string_size(kind, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		draw_circle(Vector2(x + kw + 14, 40), 4.0, type_col, true, -1.0, true)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(x + kw + 24, 44), type_name, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, type_col.lerp(UITheme.TEXT, 0.35))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(x, 68), state, HORIZONTAL_ALIGNMENT_LEFT, size.x - x, 13, state_col)



class AbilXp:
	extends Control
	var left: = ""
	var right: = ""
	var frac: = 0.0
	var col: = UITheme.XP
	var resting: = false

	func _init() -> void :
		custom_minimum_size = Vector2(0, 38)
		mouse_filter = Control.MOUSE_FILTER_STOP

	func _draw() -> void :
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(0, 14), left, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, UITheme.TEXT)
		var rw: = UITheme.font_body.get_string_size(right, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		UITheme.draw_fit(self, UITheme.font_body, Vector2(size.x - rw, 14), right, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, col.lerp(UITheme.TEXT, 0.3) if frac >= 1.0 else UITheme.TEXT_DIM)
		var bar: = Rect2(0, 22, size.x, 12)
		draw_rect(bar, Color(0, 0, 0, 0.6))
		var fill: = Rect2(bar.position + Vector2(1, 1), Vector2(roundf((bar.size.x - 2) * clampf(frac, 0.0, 1.0)), bar.size.y - 2))
		var c: = Color(col.darkened(0.35), 0.85) if resting else col
		draw_rect(fill, c.darkened(0.25))
		draw_rect(Rect2(fill.position, Vector2(fill.size.x, fill.size.y * 0.5)), c)

		for k in range(1, 10):
			var x: = roundf(bar.size.x * k / 10.0)
			draw_line(Vector2(x, bar.position.y + 1), Vector2(x, bar.end.y - 1), Color(0, 0, 0, 0.35), 1.0)
		draw_rect(bar, UITheme.BORDER_HI if frac > 0.0 else UITheme.BORDER, false, 1.0)



class Sparkles:
	extends Control
	var count: = 1:
		set(v):
			count = v
			custom_minimum_size = Vector2(maxf(1.0, v) * 11.0, 14.0)
			queue_redraw()

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		custom_minimum_size = Vector2(11.0, 14.0)
		size_flags_vertical = Control.SIZE_SHRINK_CENTER

	func _draw() -> void :
		UITheme.draw_sparkles(self, Vector2(5.5, size.y * 0.5 + 0.5), count, 4.2, 11.0)





class ShinyGlint:
	extends Control
	var mode: = "band"
	var text: = ""

	func _init(m: String = "band", t: String = "") -> void :
		mode = m
		text = t
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		if mode == "chip":
			var w: float = UITheme.font_bold.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
			custom_minimum_size = Vector2(w + 44.0, 20.0)
			size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		else:
			set_anchors_preset(Control.PRESET_FULL_RECT)

	func _process(_d: float) -> void :
		if is_visible_in_tree():
			queue_redraw()

	func _draw() -> void :
		var t: float = Time.get_ticks_msec() * 0.001
		var w: float = size.x
		var h: float = size.y
		match mode:
			"band":

				var p: float = fmod(t / 5.0, 1.0) * 1.6 - 0.3
				var cx: float = p * w
				for k in 9:
					var u: float = (float(k) - 4.0) / 4.0
					var x: float = cx + u * 26.0
					var a: float = (1.0 - absf(u)) * 0.16
					if x > 8.0 and x < w - 8.0:
						draw_line(Vector2(x + 5.0, 1.5), Vector2(x - 5.0, h - 1.5), Color(UITheme.SHINY_HI, a), 3.0)
				var pl: float = 0.5 + 0.5 * sin(t * 1.5)
				UITheme.draw_sparkle(self, Vector2(16.0, 5.0), 4.0 + 2.0 * pl, 0.6 + 0.4 * pl, t * 0.25)
				UITheme.draw_sparkle(self, Vector2(w - 16.0, h - 5.0), 4.0 + 2.0 * (1.0 - pl), 0.6 + 0.4 * (1.0 - pl), - t * 0.25)
			"frame":
				UITheme.draw_shiny_frame(self, size, t)
			"chip":
				var r: = Rect2(Vector2(14.0, 2.0), Vector2(w - 28.0, h - 4.0))
				draw_rect(r, Color("2b2008"))
				draw_rect(r, Color(UITheme.SHINY_GOLD, 0.55 + 0.25 * sin(t * 1.5)), false, 1.0)
				var tw: float = UITheme.font_bold.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
				draw_string(UITheme.font_bold, Vector2((w - tw) * 0.5, h * 0.5 + 4.5), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.SHINY_GOLD)
				var pl: float = 0.5 + 0.5 * sin(t * 1.5)
				UITheme.draw_sparkle(self, Vector2(8.0, h * 0.5), 4.5 + 1.5 * pl, 0.7 + 0.3 * pl, t * 0.25)
				UITheme.draw_sparkle(self, Vector2(w - 8.0, h * 0.5), 4.5 + 1.5 * (1.0 - pl), 0.7 + 0.3 * (1.0 - pl), - t * 0.25)


class Chips:
	extends Control
	var items: Array = []
	var _spots: Array = []

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE


	func row_w() -> float:
		var w: = 0.0
		for r: Rect2 in _spots:
			if r.position.y == 0.0:
				w = maxf(w, r.end.x)
		return w

	func set_items(list: Array, width: float) -> void :
		items = list
		_spots = []
		var x: = 0.0
		var y: = 0.0
		for it: Array in items:
			var w: float = UITheme.font_body.get_string_size(str(it[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 18.0
			if x > 0.0 and x + w > width:
				x = 0.0
				y += 26.0
			_spots.append(Rect2(x, y, w, 22))
			x += w + 6.0
		custom_minimum_size = Vector2(0, y + 22.0 if not items.is_empty() else 0.0)
		queue_redraw()

	func _draw() -> void :
		for i in items.size():
			var r: Rect2 = _spots[i]
			var c: Color = items[i][1]
			draw_style_box(UITheme.box(Color(c, 0.1), Color(c, 0.55), 1, 3), r)
			UITheme.draw_fit(self, UITheme.font_body, r.position + Vector2(9, 15), str(items[i][0]), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, c.lerp(UITheme.TEXT, 0.5))




func _build_abilities() -> void :
	var p: = _page("abil")
	_abils = AbilityList.new()
	_abils.position = Vector2(0, 0)
	_abils.size = Vector2(ABIL_LIST_W, ABIL_SIZE.y)
	_abils.node_hovered.connect( func(id: String) -> void :
		_abil_hover = id
		_refresh_ability_detail())
	_abils.node_clicked.connect(_stone_click)
	_abils.node_right.connect(_stone_take)
	p.add_child(_abils)
	var box: = Panel.new()
	box.position = Vector2(ABIL_LIST_W + 10, 0)
	box.size = Vector2(ABIL_SIZE.x - ABIL_LIST_W - 10, ABIL_SIZE.y)
	p.add_child(box)
	_abil_back = UiFx.stage(box, UiFx.accent("abil"), Vector2(52.0 / box.size.x, 50.0 / box.size.y), 0.34, "ember", 7, 0.7)
	_abil_detail = VBoxContainer.new()
	_abil_detail.position = Vector2(14, 12)
	_abil_detail.size = Vector2(box.size.x - 28, box.size.y - 24)
	_abil_detail.add_theme_constant_override("separation", 4)
	box.add_child(_abil_detail)




func _aura_detail(id: String) -> void :
	var ak: String = ""
	var slot: int = -1
	if id.begins_with("aura:"):
		slot = int(id.substr(5))
		ak = str(sim.aura_slots()[slot]) if slot < sim.aura_slots().size() else ""
	else:
		ak = id.substr(5)
	var sig: = "A/%s/%s/%s/%s/%s" % [id, ak, sim.aura_cur(), str(sim.st["hero"]["lvl"]), JSON.stringify(sim.aura_slots())]
	if sig == _abil_sig:
		return
	_abil_sig = sig
	for c in _abil_detail.get_children():
		_abil_detail.remove_child(c)
		c.queue_free()
	if id == "aurahelp:":
		_abil_label(L.t("aura_bar"), 18, Color("f0a060"), true)
		_abil_rule()
		_abil_label(L.t("aura_help"), 13, UITheme.TEXT)
		return
	if ak == "":
		_abil_label(L.t("aura_slot_n", [slot + 1]) if slot >= 0 else L.t("aura_clear"), 18, UITheme.GOLD, true)
		_abil_rule()
		if slot >= 0 and not sim.aura_slot_open(slot):
			_abil_label(L.t("stone_slot_locked_at", [KitData.WYRM_AURA_SLOT_LVL[slot]]), 14, UITheme.BAD)
		_abil_label(L.t("aura_hint"), 13, UITheme.TEXT_DIM)
		return
	var a: Dictionary = KitData.WYRM_AURAS[ak]
	var col: = Color(str(a["col"]))
	var head: = AbilHead.new()
	head.icon = Art.tex("icons/k/" + str(a["icon"]))
	head.title = L.x(str(a["name"]))
	head.kind = "  ·  ".join([L.t("aura_kind"), L.t("abk_special"), L.t("prop_aoe")])
	head.type_name = L.t("dt_fire") if ak == "ember" else L.t("dt_physical")
	head.type_col = col
	if _abil_back.col != col:
		_abil_back.col = col
		_abil_back.queue_redraw()
	if not sim.aura_unlocked(ak):
		head.state = L.t("stone_need_lvl", [int(a["lvl"])])
		head.state_col = UITheme.BAD
	elif sim.aura_cur() == ak:
		head.state = L.t("aura_live")
		head.state_col = UITheme.GREEN
	elif ak in sim.aura_list():
		head.state = L.t("aura_in_slot")
		head.state_col = UITheme.GOLD
	else:
		head.state = L.t("stone_free")
		head.state_col = UITheme.TEXT_DIM
	_abil_detail.add_child(head)
	_abil_rule()
	_abil_rich(L.aura_desc(ak, sim.aura_level()))
	if ak in ["ember", "torment", "dread"]:
		_abil_detail.add_child(_spacer(2))
		_abil_label(L.t("aura_counts"), 12, Color("f0c080"))
	_abil_detail.add_child(_spacer(4))
	_abil_label(L.t("aura_hint"), 12, UITheme.TEXT_DIM)


static func _stone_target(id: String) -> Array:
	var p: = id.split(":")
	if p[0] == "slot":
		return [int(p[1]), -1]
	if p[0] == "sock":
		return [int(p[1]), int(p[2])]
	return []




func _stone_click(id: String, double: bool) -> void :
	var sel: String = _abils.selected

	if id == "aurahelp:":
		return
	if id.begins_with("aura:"):
		if not sim.aura_slot_open(int(id.substr(5))):
			error.emit("aura_slot_locked")
			return
		_abils.selected = id
		_abils.open_shop(id)
		_abil_sig = ""
		_refresh_ability_detail()
		return
	if id.begins_with("aopt:"):
		var at: String = _abils.target
		if at.begins_with("aura:"):
			var ak: String = id.substr(5)
			if ak != "" and not sim.aura_unlocked(ak):
				error.emit("aura_level")
				return
			_send({"a": "aura_set", "slot": int(at.substr(5)), "id": ak})
		_abils.selected = ""
		_abils.open_shop("")
		_abil_sig = ""
		_refresh_ability_detail()
		return
	if id == "back:":
		_abil_sig = ""
		_refresh_ability_detail()
		return
	if id.begins_with("bag:"):
		var iid: int = int(id.substr(4))
		if double:
			_stone_auto(iid)
			_abils.selected = ""
		elif not _stone_target(sel).is_empty():
			var t: Array = _stone_target(sel)
			_send({"a": "stone_put", "id": iid, "slot": int(t[0]), "pick": int(t[1])})
			_abils.selected = ""
		else:
			_abils.selected = id if sel != id else ""
	elif id.begins_with("shop:"):
		var sid: String = id.substr(5)
		if double:
			_stone_get(sid, true)
		else:
			_abils.selected = id if sel != id else ""
	else:
		var t: Array = _stone_target(id)
		if sel.begins_with("bag:"):
			_send({"a": "stone_put", "id": int(sel.substr(4)), "slot": int(t[0]), "pick": int(t[1])})
			_abils.selected = ""
		elif sel.begins_with("shop:") and _abils.mode == "bag" and int(t[1]) < 0:

			_send({"a": "stone_get", "id": sel.substr(5), "slot": int(t[0]), "pick": -1})
			_abils.selected = ""
		elif sel.begins_with("slot:") and id.begins_with("slot:") and sel != id and Defs.SLOT_KINDS[int(_stone_target(sel)[0])] == Defs.SLOT_KINDS[int(t[0])]:
			_send({"a": "stone_move", "slot": int(_stone_target(sel)[0]), "idx": int(t[0])})
			_abils.selected = ""
		elif not sim.slot_open(int(t[0])):
			error.emit("stone_slot_locked")
		elif int(t[1]) >= 0 and (sim.stone_at(int(t[0])) == null or int(t[1]) >= Sim.stone_sockets(int(sim.stone_at(int(t[0]))["gl"]))):
			error.emit("stone_socket" if sim.stone_at(int(t[0])) != null else "stone_no_skill")
		else:

			_abils.selected = id
			_abils.open_shop(id)
	_abil_sig = ""
	_abils.refresh()
	_refresh_ability_detail()



func _stone_get(sid: String, equip: bool) -> void :
	var t: Array = _stone_target(_abils.target)
	if equip and t.is_empty() and Defs.ABILITIES.has(sid):

		t = sim.stone_auto_target({"sg": sid}, -1)
		if t.is_empty():
			for i in Defs.ABILITY_SLOTS:
				if Defs.SLOT_KINDS[i] == str(Defs.ABILITIES[sid]["kind"]) and sim.slot_open(i):
					t = [i, -1]
					break
		if t.is_empty():
			error.emit("stone_level" if int(sim.st["hero"]["lvl"]) < int(Defs.ABILITIES[sid]["lvl"]) else "stone_slot_locked")
			return
	var sup: bool = SkillData.SUPPORTS.has(sid)
	if sup and not sim.support_owned(sid):
		error.emit("stone_drop_only")
		return
	if equip and not t.is_empty():


		var bit: Variant = sim.best_in_bag(sid, not sup)
		if bit != null:
			_send({"a": "stone_put", "id": int(bit["id"]), "slot": int(t[0]), "pick": int(t[1])})
			return
		_send({"a": "stone_get", "id": sid, "slot": int(t[0]), "pick": int(t[1])})
	else:
		_send({"a": "stone_get", "id": sid})
	Sfx.play("learn")



func _stone_take(id: String) -> void :
	if id.begins_with("aura:"):
		_send({"a": "aura_set", "slot": int(id.substr(5)), "id": ""})
		_abil_sig = ""
		return
	var t: Array = _stone_target(id)
	if t.is_empty():
		return
	_send({"a": "stone_take", "slot": int(t[0]), "pick": int(t[1])})
	_abils.selected = ""
	_abil_sig = ""



func _stone_auto(iid: int) -> void :
	var it: Variant = sim.sbag_item(iid)
	if it == null:
		return
	var t: Array = _stone_target(_abils.target if _abils.mode == "shop" else _abils.selected)
	var tgt: Array = sim.stone_auto_target(it, int(t[0]) if not t.is_empty() else -1)
	if tgt.is_empty() or not sim.slot_open(int(tgt[0])):
		error.emit("stone_fit" if Items.is_support(it) else ("stone_dupe" if sim.stone_slot_of(str(it["sg"])) >= 0 else "stone_full"))
		return
	_send({"a": "stone_put", "id": iid, "slot": int(tgt[0]), "pick": int(tgt[1])})



func stone_key(keycode: int) -> bool:
	if sim == null or not is_open("abil") or not _abil_hover.begins_with("bag:"):
		return false
	var iid: int = int(_abil_hover.substr(4))
	if keycode == KEY_L:
		_send({"a": "stone_lock", "id": iid})
		return true
	if keycode == KEY_X:
		var xs: Variant = sim.sbag_item(iid)
		if xs != null and not Items.is_support(xs):
			error.emit("stone_keep")
			return true
		_send({"a": "stone_del", "id": iid})
		_abil_hover = ""
		return true
	return false


func _refresh_abilities() -> void :
	_abils.sim = sim
	_abils.refresh()
	_refresh_ability_detail()


func _abil_label(text: String, font_size: int, col: Color, title: bool = false) -> Label:
	var l: = UITheme.label(text, font_size, col, title)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_abil_detail.add_child(l)
	return l


func _abil_rule() -> void :
	var line: = ColorRect.new()
	line.color = Color(UITheme.BORDER_HI, 0.4)
	line.custom_minimum_size = Vector2(0, 1)
	line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_abil_detail.add_child(_spacer(3))
	_abil_detail.add_child(line)
	_abil_detail.add_child(_spacer(3))




static func ability_statuses(id: String) -> Array:
	var ab: Dictionary = Defs.ABILITIES[id]
	var seen: = {}
	for g: Dictionary in ab.get("hits", []) + ab.get("end", []):
		for s: Array in g.get("st", []):
			seen[str(s[0])] = true
	for b: Variant in ab.get("buffs", []):
		seen[str(b[0]) if b is Array else str(b)] = true
	return seen.keys()


func _abil_rich(text: String, font_size: int = 14) -> void :
	var rt: = RichTextLabel.new()
	rt.bbcode_enabled = true
	rt.fit_content = true
	rt.scroll_active = false
	rt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rt.add_theme_font_size_override("normal_font_size", font_size)
	rt.add_theme_color_override("default_color", UITheme.TEXT)
	rt.text = text
	_abil_detail.add_child(rt)



func _owned_stone(sid: String) -> Variant:
	if sim == null or not Defs.ABILITIES.has(sid):
		return null
	var best: Variant = null
	for b: Dictionary in sim.stone_bag():
		if str(b["sg"]) == sid and (best == null or int(b.get("gl", 1)) > int(best.get("gl", 1))):
			best = b
	for place: Dictionary in sim.gems():
		var g: Variant = place["g"]
		if g != null and str(g["sg"]) == sid and (best == null or int(g.get("gl", 1)) > int(best.get("gl", 1))):
			best = g
	return best


func _refresh_ability_detail() -> void :
	if sim == null or not is_open("abil"):
		return
	var id: String = _abil_hover if _abil_hover != "" else _abils.selected
	if id == "":

		for i in Defs.ABILITY_SLOTS:
			if sim.stone_at(i) != null:
				id = "slot:%d" % i
				break
	if id.begins_with("aura:") or id.begins_with("aopt:") or id == "aurahelp:":
		_aura_detail(id)
		return
	var it: Variant = _abils.stone_of(id)
	var shop_id: = ""
	if id.begins_with("shop:"):
		shop_id = id.substr(5)
		it = Items.make_stone(shop_id)

		var own: Variant = _owned_stone(shop_id)
		if own != null:
			it = own
	var is_sel: bool = id != "" and id == _abils.selected
	var sig: = "%s/%s/%s/%s/%s/%s/%s/%s/%s" % [id, str(is_sel), JSON.stringify(it), JSON.stringify(sim.ability_slots()), str(sim.st["hero"]["lvl"]), _abils.target, sim.stone_bag().size(), 
		str(sim.st["hero"]["equip"].get("weapon", {}).get("id", 0) if sim.st["hero"]["equip"].get("weapon") != null else 0), JSON.stringify(sim.gems()).hash()]
	if sig == _abil_sig:
		return
	_abil_sig = sig
	for c in _abil_detail.get_children():
		_abil_detail.remove_child(c)
		c.queue_free()
	var t: Array = _stone_target(id)
	if it == null:
		_abil_label(L.t("tab_abil") if t.is_empty() else (L.t("stone_slot_n", [int(t[0]) + 1]) if int(t[1]) < 0 else L.t("stone_support")), 18, UITheme.GOLD, true)
		_abil_rule()
		if not t.is_empty() and not sim.slot_open(int(t[0])):
			_abil_label(L.t("stone_slot_locked_at", [int(Defs.STONE_SLOT_LVL[int(t[0])])]), 14, UITheme.BAD)
		elif not t.is_empty() and int(t[1]) < 0:
			_abil_label(L.t("stone_slot_pick"), 14, UITheme.TEXT)
		if not t.is_empty() and int(t[1]) >= 0:
			var host: Variant = sim.stone_at(int(t[0]))
			if host == null or int(t[1]) >= Sim.stone_sockets(int(host["gl"])):
				_abil_label(L.t("stone_closed", [int(Defs.STONE_SOCKET_AT[int(t[1])])]), 14, UITheme.TEXT_DIM)
		_abil_label(L.t("abil_hint_wyrm" if sim.is_wyrm() else "abil_hint"), 13, UITheme.TEXT_DIM)
		return
	var sg: String = str(it["sg"])
	var gl: int = int(it["gl"])
	var skill: bool = Defs.ABILITIES.has(sg)
	var slotted: bool = not t.is_empty()
	var usable: bool = skill and slotted and int(t[1]) < 0 and str(sim.ability_slots()[int(t[0])]) == sg
	var head: = AbilHead.new()
	head.icon = Art.tex("icons/k/" + Art.stone_icon(sg))
	head.title = L.item_name(it)
	if skill:
		var ab: Dictionary = Defs.ABILITIES[sg]
		head.kind = L.t("abk_" + str(ab["kind"]))
		head.type_name = L.t("dt_" + str(ab["type"]))
		head.type_col = ABIL_TYPE_COL.get(str(ab["type"]), UITheme.TEXT)
	else:
		head.kind = L.t("stone_support")
		head.type_name = L.support_req(sg)
		head.type_col = UITheme.GOLD
	if _abil_back.col != head.type_col:
		_abil_back.col = head.type_col
		_abil_back.queue_redraw()
	var block: String = L.stone_block(sim, sg) if skill else ""
	head.locked = skill and block != ""
	if usable:
		head.state = L.t("abil_equipped")
		head.state_col = UITheme.GREEN
	elif skill and block != "":
		head.state = L.t("stone_unusable")
		head.state_col = UITheme.BAD
	elif slotted and not skill:
		var host2: Variant = sim.stone_at(int(t[0]))
		if host2 != null and Sim.support_fits(sg, str(host2["sg"])):
			head.state = L.t("stone_linked", [L.ab(str(host2["sg"]))])
			head.state_col = UITheme.GREEN
		else:
			head.state = L.t("stone_unfit", [L.ab(str(host2["sg"])) if host2 != null else "-"])
			head.state_col = UITheme.BAD
	elif shop_id != "":
		var owned: bool = sim.stone_get_error(shop_id) == "stone_owned" or (skill and _owned_stone(shop_id) != null)
		head.state = L.t("stone_owned") if owned else L.t("stone_free")
		head.state_col = UITheme.GREEN if owned else UITheme.GOLD
		if skill:

			var need_lv: int = int(Defs.ABILITIES[shop_id]["lvl"]) if Defs.ABILITIES.has(shop_id) else 0
			if sim.stone_slot_of(shop_id) >= 0:
				head.state = L.t("abil_equipped")
				head.state_col = UITheme.GREEN
			elif int(sim.st["hero"]["lvl"]) < need_lv:
				head.state = L.t("stone_need_lvl", [need_lv])
				head.state_col = UITheme.BAD
			elif not sim.weapon_fits(shop_id):
				head.state = L.t("stone_need_weapon")
				head.state_col = UITheme.BAD
			elif owned:
				head.state = L.t("stone_owned")
				head.state_col = UITheme.GREEN
			else:
				head.state = L.t("stone_free")
				head.state_col = UITheme.GOLD
		if not skill and not owned:
			head.state = L.t("stone_sup_locked", [Defs.STONE_SUP_LVL])
			head.state_col = UITheme.TEXT_DIM
		if not skill:
			var host3: Variant = sim.stone_at(int(_stone_target(_abils.target)[0])) if not _stone_target(_abils.target).is_empty() else null
			if host3 != null and not Sim.support_fits(shop_id, str(host3["sg"])):
				head.state = L.t("stone_unfit", [L.ab(str(host3["sg"]))])
				head.state_col = UITheme.BAD
	else:
		head.state = L.t("abil_resting")
	_abil_detail.add_child(head)
	if skill and L.ab_props(sg) != "":
		_abil_label(L.ab_props(sg), 12, Color("b9d4ff"))
	if skill and block != "":
		_abil_label(block, 13, UITheme.BAD)
	_abil_detail.add_child(_spacer(2))
	var maxed: bool = gl >= Defs.MAX_ABILITY_LEVEL
	var xp: = AbilXp.new()
	xp.visible = skill
	xp.left = L.t("stone_lvl", [gl, Defs.MAX_ABILITY_LEVEL])
	xp.right = L.t("abil_max") if maxed else L.t("abil_kills", [L.num(int(it.get("gx", 0))), L.num(Defs.ability_xp_need(gl))])
	xp.frac = 1.0 if maxed else clampf(float(it.get("gx", 0)) / float(maxi(1, Defs.ability_xp_need(gl))), 0.0, 1.0)
	xp.col = UITheme.GREEN if maxed else UITheme.XP
	xp.resting = not slotted and not maxed
	xp.tooltip_text = ""
	_abil_detail.add_child(xp)
	_abil_rule()
	var facts: Array = []
	if skill:
		var ab2: Dictionary = Defs.ABILITIES[sg]
		var eff_lv: int = sim.ability_level(sg) if usable else 1 + (gl - 1) * 9 / 19
		_abil_rich(L.ability_desc(sg, eff_lv, true))
		var res: String = L.t("res_mage")
		if usable:
			if sim.ability_gain(sg) > 0:
				facts.append([L.t("ab_gain", [sim.ability_gain(sg), res]), UITheme.GREEN])
			if int(ab2["cost"]) > 0:
				facts.append([L.t("ab_cost", [sim.ability_cost(sg), res]), Color("7fb2ff")])
			if sim.ability_cd_total(sg) > 0:
				facts.append([L.t("ab_cd", [L.dec(sim.ability_cd_total(sg) * 100 / int(sim.hs["cd_rate_bp"]))]), UITheme.GOLD])
		else:
			if int(ab2.get("gain", 0)) > 0:
				facts.append([L.t("ab_gain", [int(ab2["gain"]), res]), UITheme.GREEN])
			if int(ab2["cost"]) > 0:
				facts.append([L.t("ab_cost", [int(ab2["cost"]), res]), Color("7fb2ff")])
			if int(ab2["cd"]) > 0:
				facts.append([L.t("ab_cd", [L.dec(int(ab2["cd"]) / 100)]), UITheme.GOLD])
		var ws: Array = []
		for w: String in ab2["wt"]:
			ws.append(L.t("w_" + w))
		facts.append([" / ".join(ws), UITheme.TEXT_DIM])
		if gl > 1:
			facts.append([L.t("stone_lvl_dmg", [L.kit_num((gl - 1) * Defs.STONE_LVL_DMG_BP, "%")]), UITheme.GREEN])
		if int(it.get("gq", 0)) > 0:
			facts.append([L.t("stone_more", [L.kit_num(int(it["gq"]), "%")]), UITheme.GOLD])
		var socks: int = Sim.stone_sockets(gl)
		facts.append([L.t("stone_socks", [socks, Defs.STONE_SOCKETS]), UITheme.TEXT_DIM])
	else:
		_abil_rich(L.support_desc(sg, gl, true))
		_abil_label(L.t("stone_fits", [L.support_req(sg)]), 12, UITheme.TEXT_DIM)
	if not facts.is_empty():
		_abil_detail.add_child(_spacer(2))
		var chips: = Chips.new()
		chips.set_items(facts, _abil_detail.size.x)
		_abil_detail.add_child(chips)
	if skill:
		var first: = true
		for sid: String in ability_statuses(sg):
			var d: = L.status_desc(sid, 1 + (gl - 1) * 9 / 19)
			if d != "" and d != "None":
				if first:
					_abil_detail.add_child(_spacer(2))
					first = false
				_abil_label("%s: %s" % [L.status_name(sid), d], 12, Color(UITheme.TEXT_DIM, 0.9))
	if not is_sel:
		return
	_abil_rule()
	if shop_id != "" and not skill and not sim.support_owned(shop_id):

		_abil_label(L.t("stone_sup_locked", [Defs.STONE_SUP_LVL]), 13, UITheme.TEXT_DIM)
	elif shop_id != "":

		var row: = HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)
		_abil_detail.add_child(row)
		var owned2: bool = sim.stone_get_error(shop_id) == "stone_owned"
		var on_bar: bool = skill and sim.stone_slot_of(shop_id) >= 0
		var eb: = _detail_btn(L.t("abil_equipped") if on_bar else (L.t("abil_equip") if skill else L.t("stone_get_equip")), row)
		eb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var tt: Array = _stone_target(_abils.target)
		eb.disabled = ( not tt.is_empty() and not sim.slot_open(int(tt[0]))) or (tt.is_empty() and not skill) or (skill and sim.stone_slot_of(shop_id) >= 0)
		if skill:
			eb.tooltip_text = _abil_equip_tip(shop_id)
		eb.pressed.connect( func() -> void : _stone_get(shop_id, true))
		var gb: = _detail_btn(L.t("stone_owned") if owned2 else L.t("stone_get"), row)
		gb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		gb.disabled = owned2
		gb.visible = false
		gb.pressed.connect( func() -> void : _stone_get(shop_id, false))
		if skill:
			_abil_label(L.t("stone_shop_hint"), 12, UITheme.TEXT_DIM)
	elif slotted and int(t[1]) < 0 and Defs.SLOT_KINDS[int(t[0])] == "basic":
		_abil_label(L.t("stone_main_note"), 12, UITheme.TEXT_DIM)
	elif slotted:
		var rb: = _detail_btn(L.t("abil_remove"), _abil_detail)
		rb.pressed.connect( func() -> void : _stone_take(id))
	else:
		var row2: = HBoxContainer.new()
		row2.add_theme_constant_override("separation", 8)
		_abil_detail.add_child(row2)
		var b: = _detail_btn(L.t("abil_equip"), row2)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		if skill:
			b.tooltip_text = _abil_equip_tip(sg)
		var iid: int = int(it["id"])
		b.pressed.connect( func() -> void : _stone_auto(iid))
		var locked: bool = bool(it.get("lock", false))
		var lb: = _detail_btn(L.t("unlock" if locked else "lock"), row2)
		lb.pressed.connect( func() -> void : _send({"a": "stone_lock", "id": iid}))
		lb.visible = not skill
		var db: = _detail_btn(L.t("stone_delete"), row2)
		db.disabled = locked
		db.visible = not skill
		db.pressed.connect( func() -> void :
			_abils.selected = ""
			_send({"a": "stone_del", "id": iid}))
		_abil_label(L.t("stone_bag_hint"), 12, UITheme.TEXT_DIM)




func _abil_equip_tip(id: String) -> String:
	var cd_ms: int = sim.ability_cd_total(id)
	if cd_ms <= 0:
		return ""
	return L.t("abil_equip_tip", [L.dec(cd_ms * 100 / maxi(1, int(sim.hs["cd_rate_bp"])))])




func _build_life() -> void :
	var p: = _page("life")
	_tree = LifeTree.new()
	_tree.node_hovered.connect( func(id: String) -> void : _life_hover = id)

	_tree.node_clicked.connect( func(id: String) -> void :
		if sim != null and sim.life_level(id) == 0:
			tab = "life"
			_send({"a": "life", "id": id}))
	p.add_child(_tree)

	var life_air: = UiFx.Motes.new("firefly", Color("b8f08a"), 16, 0.85)
	life_air.size = PAGE_SIZE["life"]
	life_air.big = 1.3
	_tree.add_child(life_air)
	_tree.move_child(life_air, 0)

	_life_box = Panel.new()
	_life_box.add_theme_stylebox_override("panel", UITheme.box(Color(UITheme.BG, 0.9), UITheme.BORDER, 1, 4))
	_life_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_life_box.position = Vector2(10, 10)
	p.add_child(_life_box)
	_life_detail = VBoxContainer.new()
	_life_detail.add_theme_constant_override("separation", 2)
	_life_detail.position = Vector2(12, 8)
	_life_detail.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_life_box.add_child(_life_detail)

	_life_coin = TextureRect.new()
	_life_coin.texture = Art.tex("icons/ui/gold")
	_life_coin.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_life_coin.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_life_coin.size = Vector2(24, 24)
	_life_coin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.add_child(_life_coin)
	_life_gold = UITheme.outline(UITheme.label("", 18, UITheme.GOLD), 5)
	_life_gold.add_theme_font_override("font", UITheme.font_bold)
	p.add_child(_life_gold)
	_life_total = UITheme.outline(UITheme.label("", 13, UITheme.TEXT_DIM), 4)
	p.add_child(_life_total)


func _layout_life() -> void :
	var p: Control = _pages["life"]
	_tree.position = Vector2.ZERO
	_tree.size = p.size
	_life_coin.position = Vector2(12, p.size.y - 36)
	_life_gold.position = Vector2(42, p.size.y - 37)
	_life_total.position = Vector2(170, p.size.y - 31)



const LIFE_SUMMARY: Array = [["gf_bp", "+", "bp"], ["mf_bp", "+", "bp"], ["xp_bp", "+", "bp"], ["potion_bp", "+", "bp"], 
	["matfind_pct", "+", "pct"], ["cap", "+", "int"], ["offline_h", "+", "h"], ["revive_ticks", "-", "s"], ["stash_pages", "+", "int"], 
	["soul_cap", "+", "int"], ["fish_bp", "+", "bp"], ["fishtime_bp", "-", "bp"]]



func life_summary() -> Array:
	var got: = 0
	var sums: = {}
	var features: Array = []
	for id: String in Defs.LIFE_KEYS:
		if sim.life_level(id) <= 0:
			continue
		got += 1
		var node: Dictionary = sim.lnode(id)
		var key: String = node["stat"]
		if key.begins_with("f_") or key.begins_with("slot_"):
			features.append(L.x(str(node["name"])))
		else:
			sums[key] = int(sums.get(key, 0)) + int(node["per"])
	var out: Array = [L.t("life_progress", [got, Defs.LIFE_KEYS.size(), got * 100 / Defs.LIFE_KEYS.size()])]
	for row: Array in LIFE_SUMMARY:
		var v: int = int(sums.get(row[0], 0))
		if v == 0:
			continue
		var val: = str(v)
		match str(row[2]):
			"bp":
				val = L.pct(v) + "%"
			"pct":
				val = str(v) + "%"
			"h":
				val = str(v) + " h"
			"s":
				val = L.dec(v) + "s"
		out.append("%s  %s%s" % [L.t("lsn_" + str(row[0])), row[1], val])
	if not features.is_empty():
		out.append(L.t("life_features") + ":")
		for f: String in features:
			out.append("  " + f)
	return out


func _refresh_life() -> void :
	_tree.sim = sim
	_tree.refresh()
	_life_gold.text = L.num(int(sim.st["hero"]["gold"]))
	_life_total.text = ""
	_life_total.visible = false
	var lines: Array = life_summary()
	var sig: = "\n".join(lines)
	if sig == _life_sig:
		return
	_life_sig = sig
	for c in _life_detail.get_children():
		_life_detail.remove_child(c)
		c.queue_free()
	var head: = UITheme.label(L.t("life_summary"), 16, UITheme.GOLD, true)
	_life_detail.add_child(head)
	for i in lines.size():
		var line: String = lines[i]
		var col: = UITheme.TEXT_DIM if i == 0 else (UITheme.GOLD if line.ends_with(":") else UITheme.TEXT)
		_life_detail.add_child(UITheme.label(line, 13, col))
	_life_detail.reset_size()
	_life_box.size = Vector2(maxf(220.0, _life_detail.get_combined_minimum_size().x + 24.0), _life_detail.get_combined_minimum_size().y + 16.0)





const WD_H: = 238.0
const WD_LEFT: = 262.0


class ZoneDrops:
	extends Control
	var sim: Sim
	var map: StageMap
	var kind: = "normal"
	var _zone: = -1
	var _diff: = -1
	var _kind: = ""
	var _mobs: = {}
	var _first: = {}
	var _unl: = -1
	var _stage: = -1
	var _here: = ""
	var travel_btn: Button
	var travel: Callable
	var _kinds: Array = []
	var _drops: Array = []
	var _scroll: = 0.0
	var _hot_row: = -1
	var _hot_card: = -1
	var _t: = 0.0
	var _acc: = 0.0
	var special: = ""
	var _special_sig: = ""

	const ROW_H: = 46.0
	const CARD_H: = 40.0
	const CARD_GAP: = 6.0
	const COLS: = 3

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP
		clip_contents = true
		travel_btn = Button.new()
		travel_btn.focus_mode = Control.FOCUS_NONE
		travel_btn.size = Vector2(150, 26)
		travel_btn.add_theme_font_override("font", UITheme.font_title)
		travel_btn.add_theme_font_size_override("font_size", 13)
		for sn: String in ["normal", "hover", "pressed", "disabled"]:
			var bg: Color = Color("232e4e") if sn == "normal" else (Color("32416f") if sn == "hover" else (Color("141a2c") if sn == "pressed" else Color(0.057, 0.064, 0.084, 0.9)))
			travel_btn.add_theme_stylebox_override(sn, UITheme.box(bg, Color(UITheme.GOLD, 0.3 if sn == "disabled" else 0.9), 1, 4))
		travel_btn.add_theme_color_override("font_color", Color("ffe6a3"))
		travel_btn.add_theme_color_override("font_hover_color", Color.WHITE)
		travel_btn.add_theme_color_override("font_disabled_color", Color(UITheme.TEXT_DIM, 0.8))
		travel_btn.pressed.connect( func() -> void :
			if travel.is_valid():
				travel.call(_zone, _stage))
		add_child(travel_btn)
		resized.connect( func() -> void : travel_btn.position = Vector2(size.x - travel_btn.size.x - 12, 8))

	func _process(delta: float) -> void :
		if not is_visible_in_tree() or sim == null or map == null:
			return
		travel_btn.position = Vector2(size.x - travel_btn.size.x - 12, 6)
		var here_sig: String = "%d/%d/%d" % [int(sim.st["zone"]), int(sim.st["depth"]), sim.difficulty()]
		var sp_sig: String = ("uber" if map.uber_mode else ("endless:%d" % map.en_pick if map.endless_mode else "")) + ("/" + kind)
		if sp_sig != _special_sig:
			_special_sig = sp_sig
			special = "uber" if map.uber_mode else ("endless" if map.endless_mode else "")
			_rebuild()
		elif special == "" and (map.zone != _zone or map.diff != _diff or kind != _kind or map.unlocked(map.zone) != _unl or map.sel != _stage or here_sig != _here):
			_here = here_sig
			_rebuild()
		_t += delta
		_acc += delta
		if _acc >= 0.12:
			_acc = 0.0
			queue_redraw()

	func _rebuild() -> void :
		if special != "":
			_rebuild_special()
			return
		var new_stage: bool = map.zone != _zone or map.sel != _stage or map.diff != _diff
		_zone = map.zone
		_diff = map.diff
		_stage = clampi(map.sel, 1, Defs.DEPTHS_PER_ZONE)
		_unl = map.unlocked(_zone)
		_mobs = {}
		_kinds = []
		_first = {}

		for k: String in ["normal", "elite", "mini", "boss"]:
			var m: Array = sim.zone_mobs(_zone, k, _stage, _stage)
			if not m.is_empty():
				_mobs[k] = m
				_kinds.append(k)
				_first[k] = _stage
		if new_stage:
			kind = "boss" if "boss" in _kinds else ("mini" if "mini" in _kinds else "normal")
		if not (kind in _kinds):
			kind = "normal" if "normal" in _kinds else (str(_kinds[0]) if not _kinds.is_empty() else "normal")
		_kind = kind
		_drops = sim.zone_drops(_zone, _diff, kind, _stage, _stage).filter( func(d: Dictionary) -> bool: return str(d["id"]) != "potion") if known(kind) else []
		_scroll = 0.0
		if travel_btn != null:
			travel_btn.visible = true
			var here: bool = sim != null and int(sim.st["zone"]) == _zone and int(sim.st["depth"]) == _stage and sim.difficulty() == _diff
			var open: bool = map.stage_state(_zone, _stage) > 0 and sim.diff_open(_diff)
			travel_btn.disabled = here or not open
			travel_btn.text = L.t("wd_here") if here else (L.t("wd_travel") if open else L.t("wd_locked"))
		queue_redraw()



	func _rebuild_special() -> void :
		_scroll = 0.0
		_mobs = {}
		_kinds = []
		_first = {}
		_diff = 2
		travel_btn.visible = false
		if special == "uber":
			var at: Array = UberData.BOSSES[(map.ub_id() if map != null else str(UberData.ORDER[0]))]["at"]
			_zone = int(at[0])
			_stage = int(at[1])
			_drops = sim.zone_drops(_zone, int(at[2]), "boss", _stage, _stage).filter( func(d: Dictionary) -> bool: return not (str(d["id"]) in ["key", "sig_legendary", "potion"]))
			if str(UberData.BOSSES[(map.ub_id() if map != null else str(UberData.ORDER[0]))].get("key", "")) != "":
				_drops = []
		else:
			var n: int = maxi(1, map.en_pick)
			var zd: Array = EndlessData.zd(n)
			_zone = int(zd[0])
			_stage = int(zd[1])
			for k: String in ["normal", "elite", "mini", "boss"]:
				var m: Array = sim.zone_mobs(_zone, k, _stage, _stage)
				if not m.is_empty():
					_mobs[k] = m
					_kinds.append(k)
					_first[k] = _stage
			if not (kind in _kinds):
				kind = "boss" if "boss" in _kinds else ("mini" if "mini" in _kinds else "normal")
			_kind = kind
			_drops = sim.endless_drops(n, kind).filter( func(d: Dictionary) -> bool: return str(d["id"]) != "potion")
		queue_redraw()


	func known(_k: String) -> bool:
		if special != "":
			return true
		return _unl >= _stage

	func _grid_rect() -> Rect2:
		return Rect2(WD_LEFT + 14, 52, size.x - WD_LEFT - 30, size.y - 60)

	func _content_h() -> float:
		var rows: int = (_drops.size() + COLS - 1) / COLS
		return rows * (CARD_H + CARD_GAP) - CARD_GAP

	func _card_rect(i: int) -> Rect2:
		var g: = _grid_rect()
		var cw: float = (g.size.x - (COLS - 1) * CARD_GAP) / COLS
		return Rect2(g.position.x + (i % COLS) * (cw + CARD_GAP), g.position.y + (i / COLS) * (CARD_H + CARD_GAP) - _scroll, cw, CARD_H)

	func _row_rect(i: int) -> Rect2:
		return Rect2(10, 40 + i * (ROW_H + 4), WD_LEFT - 18, ROW_H)

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseMotion:
			var hr: = -1
			for i in _kinds.size():
				if _row_rect(i).has_point(ev.position):
					hr = i
			var hc: = -1
			if _grid_rect().has_point(ev.position):
				for i in _drops.size():
					if _card_rect(i).has_point(ev.position):
						hc = i
			if hr != _hot_row or hc != _hot_card:
				_hot_row = hr
				_hot_card = hc
				mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if hr >= 0 else Control.CURSOR_ARROW
				queue_redraw()
		elif ev is InputEventMouseButton and ev.pressed:
			if ev.button_index == MOUSE_BUTTON_LEFT:
				for i in _kinds.size():
					if _row_rect(i).has_point(ev.position) and str(_kinds[i]) != kind:
						kind = str(_kinds[i])
						Sfx.play("click")
						accept_event()
						return
			elif ev.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN] and _grid_rect().has_point(ev.position):
				var top: float = maxf(0.0, _content_h() - _grid_rect().size.y)
				_scroll = clampf(_scroll + (-44.0 if ev.button_index == MOUSE_BUTTON_WHEEL_UP else 44.0), 0.0, top)
				queue_redraw()
				accept_event()

	func _mouse_exit() -> void :
		_hot_row = -1
		_hot_card = -1

	func _notification(what: int) -> void :
		if what == NOTIFICATION_MOUSE_EXIT:
			_mouse_exit()
			queue_redraw()

	static func chance_text(ppm: int) -> String:
		var p: float = ppm / 10000.0
		if p >= 99.95:
			return "100%"
		if p >= 10.0:
			return "%d%%" % roundi(p)
		if p >= 1.0:
			return String.num(p, 1) + "%"
		if p >= 0.1:
			return String.num(p, 2) + "%"
		if p >= 0.01:
			return String.num(p, 3) + "%"
		return "1 in %s" % L.num(roundi(1000000.0 / maxf(1.0, ppm)))

	func range_text(d: Dictionary) -> String:
		var lo: int = int(d["lo"])
		var hi: int = int(d["hi"])
		if lo == hi or chance_text(lo) == chance_text(hi):
			return chance_text(hi)
		return "%s – %s" % [chance_text(lo), chance_text(hi)]

	static func drop_name(id: String) -> String:
		if id.begins_with("rar_"):
			return L.t("wd_gear", [L.t(id)])
		if id.begins_with("mat_"):
			return L.t(id)
		if id.begins_with("uq:"):
			var u: Dictionary = WikiData.UNIQUES.get(id.substr(3), {})
			return L.t("sigil_name", [L.x(str(u.get("name", id)))])
		return L.t("wd_" + id)

	static func drop_col(c: String) -> Color:
		var rk: int = Defs.RARITY_KEYS.find(c)
		if rk >= 0:
			return UITheme.RARITY[rk]
		match c:
			"abyssal":
				return UITheme.ABYSSAL
			"uber":
				return UITheme.UBER_RARE
			"kon":
				return UITheme.KON
			"pouch":
				return Color("ffb35a")
			"gold", "key":
				return UITheme.GOLD
			"charm":
				return Color("c9a0ff")
			"support":
				return Color("8fd0ff")
			"gem":
				return Color("ff7a6a")
			"potion":
				return Color("ff6a6a")
		return UITheme.TEXT


	static func il_text(d: Dictionary) -> String:
		if not d.has("il"):
			return ""
		var lo: int = int(d["il"][0])
		var hi: int = int(d["il"][1])
		return L.t("wd_il", [str(hi) if lo == hi else "%d–%d" % [lo, hi]])

	static func info_text(d: Dictionary) -> String:
		var id: String = str(d["id"])
		if d.has("il"):
			return il_text(d)
		return L.t("wd_wave" if str(d["per"]) == "wave" else "wd_kill")

	func tip_at(at: Vector2) -> String:
		for i in _drops.size():
			if _card_rect(i).has_point(at) and _grid_rect().has_point(at):
				var d: Dictionary = _drops[i]
				var head: String = drop_name(str(d["id"]))
				var per: String = L.t("wd_per_wave" if str(d["per"]) == "wave" else "wd_per_kill")
				var extra: = ""
				if str(d["id"]).begins_with("uq:"):
					var u: Dictionary = WikiData.UNIQUES.get(str(d["id"]).substr(3), {})
					extra = "\n\n" + L.uq_desc(u) + "\n\n" + L.t("wd_sig_tip")
				elif str(d["id"]).begins_with("sig_"):
					extra = "\n\n" + L.t("wd_sig_tip")
				elif L.has("wd_%s_tip" % str(d["id"])):
					extra = "\n\n" + L.t("wd_%s_tip" % str(d["id"]))
				var il: String = il_text(d)
				return "%s\n%s%s%s" % [head, (il + "  ·  ") if il != "" else "", per, extra]
		return ""


	func _get_tooltip(_at: Vector2) -> String:
		return ""



	func _draw_uber_key_reward(id: String) -> void :
		var ud: Dictionary = UberData.BOSSES[id]
		var pcol: Color = UITheme.UBER_RARE
		UITheme.draw_fit(self, UITheme.font_title, Vector2(14, 26), L.t("uber_reward_win").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, WD_LEFT - 20, 13, pcol)
		var r: = Rect2(10, 40, WD_LEFT - 18, size.y - 50)
		draw_style_box(UITheme.box(Color(pcol, 0.08), Color(pcol, 0.65), 1, 6), r)
		var rows: Array = []
		for lp: String in ud.get("loot", []):
			rows.append(["icons/ui/pouch_" + lp, L.t("pouch_" + lp), "100 %", UITheme.ULT])
		rows.append(["icons/ui/pouch_urp_any", L.t("wd_uprint"), "1 : %d" % int(ud.get("print_in", 10)), pcol])
		var y: float = r.position.y + 10
		for row: Array in rows:
			var tex: Texture2D = Art.tex(str(row[0]))
			if tex != null:
				draw_texture_rect(tex, Rect2(r.position.x + 10, y, 30, 30), false)
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(r.position.x + 46, y + 14), str(row[1]), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 56, 12, (row[3] as Color).lightened(0.2))
			UITheme.draw_fit(self, UITheme.font_body, Vector2(r.position.x + 46, y + 28), str(row[2]), HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 56, 11, UITheme.TEXT_DIM)
			y += 38
		var keys: int = sim.mat(str(ud["key"]))
		var st_txt: String = L.t("uber_key_have", [keys]) if keys > 0 else L.t("uber_key_none")
		var sc: Color = UITheme.GREEN if keys > 0 else UITheme.BAD
		var sb: = Rect2(r.position.x + 12, r.end.y - 34, r.size.x - 24, 24)
		draw_style_box(UITheme.box(Color(sc, 0.12), Color(sc, 0.55), 1, 4), sb)
		var kt: Texture2D = Art.tex("icons/ui/mat_uber_key")
		if kt != null:
			draw_texture_rect(kt, Rect2(sb.position.x + 4, sb.position.y + 2, 20, 20), false)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(sb.position.x + 28, sb.position.y + 17), st_txt, HORIZONTAL_ALIGNMENT_LEFT, sb.size.x - 32, 12, sc.lightened(0.2))

	func _draw_uber_reward() -> void :
		var id: String = (map.ub_id() if map != null else str(UberData.ORDER[0]))
		if str(UberData.BOSSES.get(id, {}).get("key", "")) != "":
			_draw_uber_key_reward(id)
			return
		var pcol: Color = UITheme.RARITY[Defs.Rarity.DIVINE]
		UITheme.draw_fit(self, UITheme.font_title, Vector2(14, 26), L.t("uber_reward_head").to_upper(), HORIZONTAL_ALIGNMENT_LEFT, WD_LEFT - 20, 13, UITheme.UBER)
		var r: = Rect2(10, 40, WD_LEFT - 18, size.y - 50)
		draw_style_box(UITheme.box(Color(pcol, 0.08), Color(pcol, 0.65), 1, 6), r)
		var c: = Vector2(r.get_center().x, r.position.y + 62)
		var pulse: float = 0.5 + 0.5 * sin(_t * 2.0)
		for k in 5:
			draw_circle(c, 26.0 + k * 9.0, Color(pcol, 0.05 + 0.02 * pulse))
		var tex: Texture2D = Art.tex("icons/ui/sigil_primal")
		if tex != null:
			draw_texture_rect(tex, Rect2(c - Vector2(30, 30), Vector2(60, 60)), false)
		var nm: String = L.t("wd_sig_primal")
		var fs: int = 17
		while fs > 11 and UITheme.font_title.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > r.size.x - 16:
			fs -= 1
		var w0: float = UITheme.font_title.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		UITheme.draw_fit_outline(self, UITheme.font_title, Vector2(c.x - w0 * 0.5, r.position.y + 124), nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 3, Color(0, 0, 0, 0.8))
		UITheme.draw_fit(self, UITheme.font_title, Vector2(c.x - w0 * 0.5, r.position.y + 124), nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, pcol.lightened(0.15))
		var sub: String = L.t("uber_reward_sure")
		var w1: float = UITheme.font_body.get_string_size(sub, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		UITheme.draw_fit(self, UITheme.font_body, Vector2(c.x - minf(w1, r.size.x - 16) * 0.5, r.position.y + 143), sub, HORIZONTAL_ALIGNMENT_LEFT, r.size.x - 16, 12, UITheme.TEXT)
		var today: bool = sim.uber_killed_today(id)
		var st_txt: String = L.t("uber_reward_done", [StageMap._clock(sim.uber_reset_in())]) if today else L.t("uber_reward_ready")
		var sc: Color = UITheme.TEXT_DIM if today else UITheme.GREEN
		var sb: = Rect2(r.position.x + 12, r.end.y - 34, r.size.x - 24, 24)
		draw_style_box(UITheme.box(Color(sc, 0.12), Color(sc, 0.55), 1, 4), sb)
		var w2: float = UITheme.font_bold.get_string_size(st_txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(sb.get_center().x - minf(w2, sb.size.x - 10) * 0.5, sb.position.y + 17), st_txt, HORIZONTAL_ALIGNMENT_LEFT, sb.size.x - 10, 12, sc.lightened(0.2))

	func _draw() -> void :
		var bg: = UITheme.box(Color(0.052, 0.057, 0.074, 0.95), Color(UITheme.BORDER, 0.6), 1, 6)
		draw_style_box(bg, Rect2(Vector2.ZERO, size))
		if sim == null or _zone < 0:
			return
		var dcol: Color = UITheme.DIFF[clampi(_diff, 0, 2)]
		if special == "endless":
			dcol = UITheme.endless_col(map.en_pick if map != null else 0)

		draw_rect(Rect2(WD_LEFT, 10, 1, size.y - 20), Color(UITheme.BORDER_HI, 0.25))
		if special == "uber":
			_draw_uber_reward()
		else:
			var lhead: String = L.t("wd_monsters_at", ["%d-%d" % [_zone, _stage]]) if special == "" else L.t("wd_monsters_at", [L.t("endless_stage", [map.en_pick])])
			UITheme.draw_fit(self, UITheme.font_title, Vector2(14, 26), lhead.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, WD_LEFT - 20, 13, UITheme.GOLD)
		for i in _kinds.size():
			var k: String = _kinds[i]
			var r: = _row_rect(i)
			var on: bool = k == kind
			var hot: bool = i == _hot_row
			draw_style_box(UITheme.box(Color(dcol, 0.16) if on else Color(0, 0, 0, 0.35 if not hot else 0.5), Color(dcol, 0.9) if on else Color(UITheme.BORDER, 0.6 if hot else 0.35), 1, 4), r)
			var mobs: Array = _mobs[k]
			var big: bool = k in ["mini", "boss"]
			if not known(k):
				var qb: = Rect2(r.position.x + 6, r.position.y + 5, 36, ROW_H - 10)
				draw_style_box(UITheme.box(Color(0, 0, 0, 0.5), Color(UITheme.BORDER, 0.6), 1, 3), qb)
				var qw: float = UITheme.font_title.get_string_size("?", HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x
				UITheme.draw_fit(self, UITheme.font_title, Vector2(qb.position.x + (qb.size.x - qw) * 0.5, qb.position.y + 28), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color(UITheme.TEXT_DIM, 0.9))
				UITheme.draw_fit(self, UITheme.font_bold, Vector2(r.position.x + 52, r.position.y + 20), "???", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(UITheme.TEXT_DIM, 0.9))
				UITheme.draw_fit(self, UITheme.font_body, Vector2(r.position.x + 52, r.position.y + 37), L.t("wd_reach", ["%d-%d" % [_zone, int(_first.get(k, 1))]]), HORIZONTAL_ALIGNMENT_LEFT, r.end.x - r.position.x - 58, 12, Color(UITheme.TEXT_DIM, 0.7))
				continue
			var n: int = 1 if big else mini(3, mobs.size())
			var sw: float = 40.0 if big else 30.0
			for m in n:
				var mr: = Rect2(r.position.x + 6 + m * (sw - 6), r.position.y + 4, sw, ROW_H - 8)
				MenuPanel.draw_mob(self, str(mobs[m]), mr, Color.WHITE if on or hot else Color(0.8, 0.78, 0.75), 0)
			var tx: float = r.position.x + 12 + (sw if big else n * (sw - 6) + 6)
			var title: String = L.t("wd_kind_" + k)
			var sub: String = L.x(str(Defs.MOBS[str(mobs[0])]["name"])) if big else L.t("wd_kinds_n", [mobs.size()])
			var tcol: Color = Color("ff8a6a") if k == "boss" else (Color("cfd8e6") if k == "mini" else (UITheme.ELITE if k == "elite" else UITheme.TEXT))
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(tx, r.position.y + 20), title, HORIZONTAL_ALIGNMENT_LEFT, r.end.x - tx - 6, 14, tcol)
			UITheme.draw_fit(self, UITheme.font_body, Vector2(tx, r.position.y + 37), sub, HORIZONTAL_ALIGNMENT_LEFT, r.end.x - tx - 6, 12, UITheme.TEXT_DIM)

		var head: String = L.t("wd_drops", [L.t("wd_kind_" + kind) if known(kind) else "???"])
		var key_boss: bool = special == "uber" and map != null and str(UberData.BOSSES.get(map.ub_id(), {}).get("key", "")) != ""
		if special == "uber":
			head = L.t("uber_also")
		if key_boss:
			head = L.t("uber_key_nothing_h")
		UITheme.draw_fit(self, UITheme.font_title, Vector2(WD_LEFT + 16, 26), head.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.GOLD if special != "uber" else UITheme.UBER)
		var note: String = "%s  ·  %s" % [L.t("map_stage", [_zone, _stage]), L.t("diff_" + str(Defs.DIFFICULTIES[_diff]["id"]))]
		if key_boss:
			note = ""
		elif special == "uber":
			note = L.t("uber_drop_note")
		elif special == "endless":
			note = L.t("endless_drop_note", [map.en_pick])
		var nw: float = UITheme.font_body.get_string_size(note, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		var nx: float = size.x - 28 - (travel_btn.size.x if special == "" else -8.0) - nw
		UITheme.draw_fit(self, UITheme.font_body, Vector2(nx, 26), note, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(dcol, 0.85) if special != "uber" else Color(UITheme.UBER, 0.85))
		draw_line(Vector2(WD_LEFT + 14, 36), Vector2(size.x - 14, 36), Color(UITheme.BORDER_HI, 0.25), 1.0)
		var g: = _grid_rect()
		if key_boss:
			var kmsg: String = L.t("uber_key_nothing")
			var kc: = g.get_center()
			var kw: float = UITheme.font_body.get_string_size(kmsg, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
			UITheme.draw_fit(self, UITheme.font_body, Vector2(kc.x - minf(kw, g.size.x - 20) * 0.5, kc.y), kmsg, HORIZONTAL_ALIGNMENT_LEFT, g.size.x - 20, 13, UITheme.TEXT_DIM)
			return
		if not known(kind):
			var c: = g.get_center()
			var qw2: float = UITheme.font_title.get_string_size("?", HORIZONTAL_ALIGNMENT_LEFT, -1, 54).x
			UITheme.draw_fit(self, UITheme.font_title, Vector2(c.x - qw2 * 0.5, c.y + 4), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, 54, Color(UITheme.GOLD, 0.35 + 0.15 * sin(_t * 2.0)))
			var msg: String = L.t("wd_hidden", ["%d-%d" % [_zone, int(_first.get(kind, 1))]])
			var mw: float = UITheme.font_body.get_string_size(msg, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
			UITheme.draw_fit(self, UITheme.font_body, Vector2(c.x - mw * 0.5, c.y + 34), msg, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.TEXT_DIM)
			return
		for i in _drops.size():
			var cr: = _card_rect(i)
			if cr.end.y < g.position.y or cr.position.y > g.end.y:
				continue
			var d: Dictionary = _drops[i]
			var col: Color = drop_col(str(d["col"]))
			var hot2: bool = i == _hot_card
			var fade: float = 1.0
			if cr.position.y < g.position.y:
				fade = clampf(1.0 - (g.position.y - cr.position.y) / CARD_H, 0.0, 1.0)
			elif cr.end.y > g.end.y:
				fade = clampf(1.0 - (cr.end.y - g.end.y) / CARD_H, 0.0, 1.0)
			draw_style_box(UITheme.box(Color(0.08, 0.089, 0.116, 0.95 * fade) if not hot2 else Color(0.104, 0.12, 0.168, fade), Color(col, (0.55 if hot2 else 0.28) * fade), 1, 4), cr)
			draw_rect(Rect2(cr.position.x + 1, cr.position.y + 1, 3, cr.size.y - 2), Color(col, 0.85 * fade))
			var ib: = Rect2(cr.position.x + 9, cr.position.y + 4, 32, 32)
			draw_rect(ib, Color(0, 0, 0, 0.45 * fade))
			var tex: Texture2D = Art.tex("icons/" + str(d["icon"]))
			if tex != null:
				draw_texture_rect(tex, ib.grow(-1), false, Color(1, 1, 1, fade))
			var nm: String = drop_name(str(d["id"]))
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(cr.position.x + 48, cr.position.y + 17), nm, HORIZONTAL_ALIGNMENT_LEFT, cr.size.x - 54, 13, Color(col.lerp(UITheme.TEXT, 0.25), fade))
			var sub: String = info_text(d)
			UITheme.draw_fit(self, UITheme.font_body, Vector2(cr.position.x + 48, cr.position.y + 33), sub, HORIZONTAL_ALIGNMENT_LEFT, cr.size.x - 54, 12, Color(UITheme.TEXT_DIM.lightened(0.15), fade))

		var ch: float = _content_h()
		if ch > g.size.y:
			var tr: = Rect2(size.x - 9, g.position.y, 3, g.size.y)
			draw_rect(tr, Color(1, 1, 1, 0.06))
			var th: float = maxf(24.0, g.size.y * g.size.y / ch)
			var ty: float = g.position.y + (g.size.y - th) * (_scroll / maxf(1.0, ch - g.size.y))
			draw_rect(Rect2(tr.position.x, ty, 3, th), Color(UITheme.GOLD, 0.6))
			if _scroll < ch - g.size.y - 1.0:
				var ay: float = g.end.y + 2.0
				var ax: float = WD_LEFT + (size.x - WD_LEFT) * 0.5
				UITheme.poly(self, PackedVector2Array([Vector2(ax - 6, ay - 2), Vector2(ax + 6, ay - 2), Vector2(ax, ay + 4)]), Color(UITheme.GOLD, 0.55 + 0.3 * sin(_t * 4.0)))


var _wdrops: ZoneDrops


func _build_world() -> void :

	var p: = _page("world")
	_map = StageMap.new()
	_map.position = Vector2(0, 0)
	_map.size = Vector2(900, 400)
	_wdrops = ZoneDrops.new()
	_wdrops.position = Vector2(0, 408)
	_wdrops.size = Vector2(900, WD_H)
	_wdrops.map = _map
	_wdrops.travel = func(z: int, d: int) -> void :
		Sfx.play("click")
		_on_stage_clicked(z, d)
	p.add_child(_wdrops)
	_map.stage_clicked.connect(_on_stage_clicked)
	_map.diff_changed.connect(refresh)
	_map.uber_clicked.connect( func(id: String) -> void :
		Sfx.play("click")
		_send({"a": "uber", "id": id}))
	_map.endless_clicked.connect( func(n: int) -> void :
		_send({"a": "endless", "n": n}))
	p.add_child(_map)




func _on_stage_clicked(z: int, d: int) -> void :


	if sim != null and z == int(sim.st["zone"]) and d == int(sim.st["depth"]) and _map.diff == sim.difficulty() and str(sim.st["phase"]) in ["travel", "fight", "dead"]:
		Sfx.play("click")
		return
	if sim != null and Defs.stage_needs_key(z, d) and sim.keys(_map.diff) < 1 and sim.diff_open(_map.diff) and d <= int(sim.unlocked_arr(_map.diff)[z - 1]):
		Sfx.play("error")
		_map.notice_key()
		return
	_send({"a": "goto", "zone": z, "depth": d, "diff": _map.diff})



func sync_world_selection() -> void :
	if sim != null:
		_map.sim = sim
		_map.diff = sim.difficulty()
		_map.uber_mode = sim.is_uber()
		_map.endless_mode = sim.is_endless()
		if sim.is_endless():
			_map.en_pick = int(sim.st["endless"])
		_map.wf_fetch = uber_first_of
		_map.show_zone(int(sim.st["zone"]))
		_map.sel = int(sim.st["depth"])


func _refresh_world() -> void :
	_map.sim = sim
	_map.refresh()
	if _wdrops != null:
		_wdrops.sim = sim

		_wdrops.visible = ( not _map.uber_mode or sim.uber_open(_map.ub_id())) and ( not _map.endless_mode or sim.endless_open())





class Switch:
	extends Control
	signal toggled(on: bool)
	var on: = false:
		set(v):
			on = v
			set_process(true)
			queue_redraw()
	var _hover: = false
	var _k: = -1.0

	func _init() -> void :
		custom_minimum_size = Vector2(50, 24)
		size = Vector2(50, 24)
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func _process(delta: float) -> void :
		var tgt: float = 1.0 if on else 0.0
		if _k < 0.0:
			_k = tgt
		_k = move_toward(_k, tgt, delta * 7.0)
		queue_redraw()
		if is_equal_approx(_k, tgt):
			set_process(false)

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			on = not on
			toggled.emit(on)
			accept_event()


	static func capsule(rr: Rect2, seg: int = 14) -> PackedVector2Array:
		var rad: float = rr.size.y * 0.5
		var pts: = PackedVector2Array()
		var cl: = Vector2(rr.position.x + rad, rr.position.y + rad)
		var cr: = Vector2(rr.end.x - rad, rr.position.y + rad)
		for i in seg + 1:
			var a: float = - PI * 0.5 + PI * i / seg
			pts.append(cr + Vector2(cos(a), sin(a)) * rad)
		for i in seg + 1:
			var a: float = PI * 0.5 + PI * i / seg
			pts.append(cl + Vector2(cos(a), sin(a)) * rad)
		return pts

	func _grad_fill(pts: PackedVector2Array, top: Color, low: Color, y0: float, y1: float) -> void :
		var cols: = PackedColorArray()
		for pt: Vector2 in pts:
			cols.append(top.lerp(low, clampf((pt.y - y0) / maxf(1.0, y1 - y0), 0.0, 1.0)))
		UITheme.polyc(self, pts, cols)

	func _draw() -> void :


		if _k < 0.0:
			_k = 1.0 if on else 0.0
		var w: float = size.x
		var h: float = size.y
		var r: float = h * 0.5
		var k: float = _k
		var outer: = Rect2(0.5, 0.5, w - 1.0, h - 1.0)
		var inner: = outer.grow(-2.5)

		UITheme.poly(self, capsule(Rect2(outer.position + Vector2(0, 1.5), outer.size)), Color(0, 0, 0, 0.45))

		var mc: Array = [UiMetal.GOLD_DARK, UiMetal.GOLD_MID, UiMetal.GOLD_LIGHT] if (_hover or k > 0.5) else [Color("231c10"), Color("6a5530"), Color("b39558")]
		var op: = capsule(outer)
		_grad_fill(op, mc[2], mc[0], outer.position.y, outer.end.y)

		var ip: = capsule(inner)
		var off_t: = Color("05070d")
		var off_b: = Color("1a2033")
		var on_t: = Color("5c1a10")
		var on_b: = Color("d8692e")
		_grad_fill(ip, off_t.lerp(on_t, k), off_b.lerp(on_b, k), inner.position.y, inner.end.y)

		var sh: = capsule(Rect2(inner.position, Vector2(inner.size.x, inner.size.y * 0.55)))
		_grad_fill(sh, Color(0, 0, 0, 0.55), Color(0, 0, 0, 0.0), inner.position.y, inner.position.y + inner.size.y * 0.55)

		var ga: float = k
		draw_line(Vector2(inner.position.x + 8.0, r - 3.5), Vector2(inner.position.x + 8.0, r + 3.5), Color(1, 0.9, 0.7, 0.85 * ga), 1.6, true)
		draw_arc(Vector2(inner.end.x - 8.0, r), 3.4, 0.0, TAU, 20, Color(0.62, 0.66, 0.76, 0.75 * (1.0 - ga)), 1.3, true)

		draw_arc(Vector2(inner.position.x + inner.size.y * 0.5, r), inner.size.y * 0.5 - 0.6, PI * 0.55, PI * 0.95, 8, Color(1, 1, 1, 0.08), 1.0, true)
		draw_line(Vector2(inner.position.x + r, inner.end.y - 0.8), Vector2(inner.end.x - r, inner.end.y - 0.8), Color(1, 1, 1, 0.07 + 0.12 * k), 1.0, true)

		draw_polyline(op + PackedVector2Array([op[0]]), Color(0, 0, 0, 0.9), 1.0, true)
		draw_polyline(ip + PackedVector2Array([ip[0]]), Color(0, 0, 0, 0.75), 1.0, true)

		var kr: float = r - 1.5
		var kx: float = lerpf(r, w - r, k)
		var kc: = Vector2(kx, r)
		if k > 0.01:
			UiFx.glow_at(self, kc, h * 1.15, Color(1.0, 0.7, 0.35, 0.35 * k))
		draw_circle(kc + Vector2(0, 1.5), kr + 0.5, Color(0, 0, 0, 0.55), true, -1.0, true)
		UiMetal.radial_fill(self, kc, kr - 1.0, Color("fbe7b0").lerp(Color("d0d5df"), 1.0 - k), Color("7a5a26").lerp(Color("4a505e"), 1.0 - k), Vector2(-1.5, -2.0))
		var rc0: Color = UiMetal.GOLD_DARK.lerp(Color("23262f"), 1.0 - k)
		var rc1: Color = UiMetal.GOLD_MID.lerp(Color("7c8291"), 1.0 - k)
		var rc2: Color = UiMetal.GOLD_LIGHT.lerp(Color("e6eaf2"), 1.0 - k)
		UiMetal.ring(self, kc, kr - 0.8, 2.2, rc0, rc1, rc2)

		var gc: Color = Color("ff8a3a").lerp(Color("7f8fb3"), 1.0 - k)
		var g: = 3.6
		UITheme.poly(self, PackedVector2Array([kc + Vector2(0, - g - 0.8), kc + Vector2(g + 0.8, 0), kc + Vector2(0, g + 0.8), kc + Vector2( - g - 0.8, 0)]), Color(0, 0, 0, 0.7))
		UITheme.poly(self, PackedVector2Array([kc + Vector2(0, - g), kc + Vector2(g, 0), kc + Vector2(0, g), kc + Vector2( - g, 0)]), gc.darkened(0.25))
		UITheme.poly(self, PackedVector2Array([kc + Vector2(0, - g), kc + Vector2(g, 0), kc, kc + Vector2( - g, 0)]), gc.lightened(0.2))
		draw_circle(kc + Vector2(-0.9, -1.4), 0.9, Color(1, 1, 1, 0.85), true, -1.0, true)
		if _hover:
			draw_arc(kc, kr + 0.4, 0.0, TAU, 32, Color(UiMetal.GOLD_LIGHT, 0.5), 1.0, true)




class OptSlider:
	extends HSlider
	var col: = Color("e2b866")
	var _hover: = false
	const KNOB: = 18.0

	func _init() -> void :
		for st in ["slider", "grabber_area", "grabber_area_highlight"]:
			add_theme_stylebox_override(st, StyleBoxEmpty.new())
		var img: = Image.create(int(KNOB), int(KNOB), false, Image.FORMAT_RGBA8)
		var blank: = ImageTexture.create_from_image(img)
		for ic in ["grabber", "grabber_highlight", "grabber_disabled", "tick"]:
			add_theme_icon_override(ic, blank)
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		value_changed.connect( func(_v: float) -> void : queue_redraw())
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func _draw() -> void :
		var w: float = size.x
		var cy: float = size.y * 0.5
		var span: float = max_value - min_value
		var t: float = 0.0 if span <= 0.0 else clampf((value - min_value) / span, 0.0, 1.0)
		var x0: float = KNOB * 0.5
		var x1: float = w - KNOB * 0.5
		var kx: float = x0 + (x1 - x0) * t
		var g: = Rect2(x0 - 4.0, cy - 4.0, x1 - x0 + 8.0, 8.0)

		var gp: = Switch.capsule(g.grow(1.5), 8)
		var gc: = PackedColorArray()
		for pt: Vector2 in gp:
			gc.append(Color("8a6a36").lerp(Color("2a1f10"), clampf((pt.y - g.position.y + 1.5) / (g.size.y + 3.0), 0.0, 1.0)))
		UITheme.polyc(self, gp, gc)
		var ip: = Switch.capsule(g, 8)
		UITheme.poly(self, ip, Color("05070d"))
		if kx > g.position.x + 1.0:
			var fr: = Rect2(g.position.x + 1.0, g.position.y + 1.0, maxf(g.size.y - 2.0, kx - g.position.x - 1.0), g.size.y - 2.0)
			var fp: = Switch.capsule(fr, 8)
			var fc: = PackedColorArray()
			for pt: Vector2 in fp:
				var tx: float = clampf((pt.x - fr.position.x) / maxf(1.0, fr.size.x), 0.0, 1.0)
				var ty: float = clampf((pt.y - fr.position.y) / fr.size.y, 0.0, 1.0)
				fc.append(col.darkened(0.55).lerp(col.darkened(0.02), tx).darkened(0.3 * ty))
			UITheme.polyc(self, fp, fc)
			draw_line(Vector2(fr.position.x + 3.0, fr.position.y + 1.0), Vector2(fr.end.x - 3.0, fr.position.y + 1.0), Color(1, 1, 1, 0.3), 1.0, true)
		var sh: = Switch.capsule(Rect2(g.position, Vector2(g.size.x, 3.5)), 6)
		UITheme.poly(self, sh, Color(0, 0, 0, 0.35))
		draw_polyline(gp + PackedVector2Array([gp[0]]), Color(0, 0, 0, 0.9), 1.0, true)
		var steps: int = 0 if step <= 0.0 else roundi(span / step)
		if steps > 0 and steps <= 16:
			for i in steps + 1:
				var tx: float = x0 + (x1 - x0) * float(i) / float(steps)
				var lit: bool = tx <= kx + 0.5
				draw_line(Vector2(tx, g.end.y + 3.0), Vector2(tx, g.end.y + 6.0), Color(col, 0.7) if lit else Color(0.35, 0.37, 0.45, 0.6), 1.0)
		var kc: = Vector2(kx, cy)
		if _hover:
			UiFx.glow_at(self, kc, 20.0, Color(col, 0.35))

		draw_circle(kc + Vector2(0, 1.5), 8.8, Color(0, 0, 0, 0.55), true, -1.0, true)
		UiMetal.radial_fill(self, kc, 7.6, Color("fbe7b0"), Color("7a5a26"), Vector2(-1.5, -2.0))
		UiMetal.ring(self, kc, 7.6, 2.4)
		var gm: = 3.4
		UITheme.poly(self, PackedVector2Array([kc + Vector2(0, - gm - 0.8), kc + Vector2(gm + 0.8, 0), kc + Vector2(0, gm + 0.8), kc + Vector2( - gm - 0.8, 0)]), Color(0, 0, 0, 0.7))
		UITheme.poly(self, PackedVector2Array([kc + Vector2(0, - gm), kc + Vector2(gm, 0), kc + Vector2(0, gm), kc + Vector2( - gm, 0)]), col.darkened(0.1))
		UITheme.poly(self, PackedVector2Array([kc + Vector2(0, - gm), kc + Vector2(gm, 0), kc, kc + Vector2( - gm, 0)]), col.lightened(0.3))
		draw_circle(kc + Vector2(-0.9, -1.4), 0.9, Color(1, 1, 1, 0.85), true, -1.0, true)


const OPT_SCALES: Array[float] = [1.0, 1.05, 1.1, 1.15, 1.2, 1.25, 1.3, 1.35, 1.4, 1.45, 1.5, 1.75, 2.0]
const OPT_WIDTH_MIN: = 1000
const OPT_WIDTH_MAX: = 2600
const OPT_WIDTH_STEP: = 20
const OPT_LEFT_W: = 430.0




var _opt_cards: Array = []
func _opt_col_at(y: float) -> Color:
	for c: Array in _opt_cards:
		if y >= float(c[2]) and y < float(c[2]) + 40.0 + int(c[3]) * OPT_ROW:
			return c[4]
	return UITheme.GOLD



var _opt_caps: Array = []


func _opt_head(p: Control, key: String, y: float, col: Color = UITheme.GOLD) -> Label:
	var head: = UITheme.label("", 14, col.lerp(UITheme.GOLD, 0.55).lightened(0.1), true)
	UITheme.outline(head, 3)
	head.position = Vector2(46, y + 6)
	head.set_meta("text", key)
	p.add_child(head)
	return head



func _opt_row(p: Control, key: String, text_key: String, y: float) -> Dictionary:
	var lbl: = UITheme.label("", 15, UITheme.TEXT)
	lbl.position = Vector2(20, y + 6)
	p.add_child(lbl)
	var val: = UITheme.label("", 14, UITheme.GOLD)
	val.add_theme_font_override("font", UITheme.font_bold)
	val.position = Vector2(OPT_LEFT_W - 22 - 72, y + 6)
	val.size = Vector2(66, 20)
	val.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	p.add_child(val)
	_opt_nodes[key] = {"label": lbl, "value": val, "text": text_key}
	return _opt_nodes[key]




func _opt_slider(p: Control, key: String, text_key: String, y: float, lo: float, hi: float, step: float, live: bool) -> HSlider:
	var n: = _opt_row(p, key, text_key, y)
	var sl: = OptSlider.new()
	sl.col = _opt_col_at(y)
	sl.min_value = lo
	sl.max_value = hi
	sl.step = step
	sl.position = Vector2(176, y + 4)
	sl.size = Vector2(OPT_LEFT_W - 176 - 22 - 84, 24)
	sl.focus_mode = Control.FOCUS_NONE
	sl.value_changed.connect( func(v: float) -> void :
		_opt_show(key, v)
		if live and not _opt_quiet:
			setting_changed.emit(key, _opt_value(key, v)))
	if not live:
		sl.drag_ended.connect( func(changed: bool) -> void :
			if changed and not _opt_quiet:
				setting_changed.emit(key, _opt_value(key, sl.value)))
	p.add_child(sl)
	n["slider"] = sl
	_opt_caps.append(Rect2(OPT_LEFT_W - 22 - 76, y + 5, 74, 22))
	return sl




const OPT_FPS: Array[int] = [0, 30, 60, 120, 144, 165]


func _opt_value(key: String, v: float) -> Variant:
	match key:
		"fps":
			return OPT_FPS[clampi(roundi(v), 0, OPT_FPS.size() - 1)]
		"scale":
			return OPT_SCALES[clampi(roundi(v), 0, OPT_SCALES.size() - 1)]
		"width":
			return 0 if v >= float(OPT_WIDTH_MAX) else int(v)
	return int(v)



func _opt_pos(key: String, value: Variant) -> float:
	match key:
		"fps":
			return float(maxi(0, OPT_FPS.find(int(value))))
		"scale":
			var best: = 0
			for i in OPT_SCALES.size():
				if absf(OPT_SCALES[i] - float(value)) < absf(OPT_SCALES[best] - float(value)):
					best = i
			return float(best)
		"width":
			return float(OPT_WIDTH_MAX) if int(value) <= 0 else float(clampi(int(value), OPT_WIDTH_MIN, OPT_WIDTH_MAX - OPT_WIDTH_STEP))
	return float(value)



func _opt_show(key: String, v: float) -> void :
	var val: Label = _opt_nodes[key]["value"]
	match key:
		"scale":
			val.text = "%d %%" % roundi(float(_opt_value(key, v)) * 100.0)
		"width":
			val.text = L.t("opt_full") if int(_opt_value(key, v)) == 0 else "%d px" % int(v)
		"vol", "ui_vol", "drums":
			val.text = L.t("off") if int(v) <= 0 else "%d %%" % int(v)
		"fps":
			var f: int = int(_opt_value(key, v))
			val.text = L.t("opt_fps_mon") if f <= 0 else L.t("opt_fps_n", [f])



func _build_options() -> void :

	var p: = _page("opt")
	var ph: float = PAGE_SIZE["opt"].y
	var cards: Array = [["h_display", "opt_h_display", 0.0, 4, Color("e2b866"), "display"], ["h_sound", "opt_h_sound", 172.0, 6, Color("7aa8ff"), "sound"], ["h_fx", "opt_h_fx", 408.0, 3, Color("ff8a4a"), "fx"]]
	_opt_cards = cards
	_opt_caps = []
	var bg: = Control.new()
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bg.size = PAGE_SIZE["opt"]
	bg.draw.connect( func() -> void :
		for c: Array in cards:
			_opt_card(bg, Rect2(0, float(c[2]), OPT_LEFT_W, 30.0 + int(c[3]) * OPT_ROW + 8.0), c[4], int(c[3]), str(c[5]))
		for cr: Rect2 in _opt_caps:
			_opt_capsule(bg, cr)
		var rx0: = OPT_LEFT_W + 14.0
		_opt_card(bg, Rect2(rx0, 152.0, PAGE_SIZE["opt"].x - rx0, 156.0), UITheme.GOLD, 0, "game"))
	p.add_child(bg)

	for c: Array in cards:
		_opt_nodes[str(c[0])] = _opt_head(p, str(c[1]), float(c[2]), c[4])
	var y: = 0.0 + 32.0
	_opt_slider(p, "scale", "opt_scale", y, 0, OPT_SCALES.size() - 1, 1, false)
	y += OPT_ROW
	_opt_slider(p, "width", "opt_width", y, OPT_WIDTH_MIN, OPT_WIDTH_MAX, OPT_WIDTH_STEP, false)
	y += OPT_ROW
	_opt_switch(p, "ontop", "opt_ontop", y)
	y += OPT_ROW

	_opt_slider(p, "fps", "opt_fps", y, 0, OPT_FPS.size() - 1, 1, true)
	y = 172.0 + 32.0
	_opt_slider(p, "vol", "opt_volume", y, 0, 100, 5, true)
	y += OPT_ROW
	_opt_slider(p, "ui_vol", "opt_ui_volume", y, 0, 100, 5, true)
	y += OPT_ROW
	_opt_slider(p, "drums", "opt_drums", y, 0, 100, 5, true)
	y += OPT_ROW
	_opt_switch(p, "music_menu", "opt_music_menu", y)
	y += OPT_ROW
	_opt_switch(p, "music_game", "opt_music_game", y)
	y += OPT_ROW
	_opt_switch(p, "combat", "opt_combat", y)
	y = 408.0 + 32.0
	for key: String in ["shake", "names", "anim"]:
		_opt_switch(p, key, "opt_" + key, y)
		y += OPT_ROW

	var rx: = OPT_LEFT_W + 14.0
	var rw: float = PAGE_SIZE["opt"].x - rx

	var guide: = GuideCard.new()
	guide.position = Vector2(rx, 0)
	guide.size = Vector2(rw, 140)
	guide.pressed.connect( func() -> void : toggle("guide"))
	p.add_child(guide)
	_opt_nodes["guide"] = guide

	var game_head: = UITheme.label("", 14, UITheme.GOLD.lightened(0.1), true)
	UITheme.outline(game_head, 3)
	game_head.position = Vector2(rx + 46, 158)
	game_head.set_meta("text", "opt_h_game")
	p.add_child(game_head)
	_opt_nodes["h_game"] = game_head
	var reset: = _opt_button("icons/ui/hud_profile", false)
	reset.position = Vector2(rx + 12, 188)
	reset.size = Vector2(rw - 24, 34)
	reset.pressed.connect( func() -> void : menu_requested.emit())
	p.add_child(reset)
	var dev: = _opt_button("icons/ui/hud_dev", false)
	dev.position = Vector2(rx + 12, 226)
	dev.size = Vector2((rw - 32) * 0.5, 34)
	dev.pressed.connect( func() -> void : toggle("dev"))
	p.add_child(dev)
	var quit: = _opt_button("", true)
	quit.position = Vector2(rx + 12 + (rw - 32) * 0.5 + 8, 226)
	quit.size = Vector2((rw - 32) * 0.5, 34)
	quit.pressed.connect( func() -> void : quit_requested.emit())
	p.add_child(quit)

	var tour: = _opt_button("icons/ui/hud_world", false)
	tour.position = Vector2(rx + 12, 266)
	tour.size = Vector2(rw - 24, 34)
	tour.text = L.t("tut_restart")
	tour.tooltip_text = ""
	tour.pressed.connect( func() -> void : tutorial_requested.emit())
	p.add_child(tour)
	_opt_nodes["tour"] = tour
	_opt_nodes["reset"] = reset
	_opt_nodes["quit"] = quit
	_opt_nodes["dev"] = dev


	var dcard: = DiscordCard.new()
	dcard.position = Vector2(rx, 322)
	dcard.size = Vector2(rw, 74)
	dcard.tooltip_text = ""
	dcard.pressed.connect( func() -> void :
		Sfx.play("click")
		OS.shell_open(MainMenu.DISCORD_URL))
	p.add_child(dcard)



	var wcard: = WikiCard.new()
	wcard.position = Vector2(rx, 404)
	wcard.size = Vector2((rw - 8) * 0.5, 62)
	wcard.tooltip_text = ""
	wcard.pressed.connect( func() -> void :
		Sfx.play("click")
		OS.shell_open(WIKI_URL + ("" if L.lang == "en" else "?lang=" + L.lang.uri_encode())))
	p.add_child(wcard)
	var ncard: = WikiCard.new()
	ncard.news = true
	ncard.position = Vector2(rx + (rw - 8) * 0.5 + 8, 404)
	ncard.size = Vector2((rw - 8) * 0.5, 62)
	ncard.tooltip_text = ""
	ncard.pressed.connect( func() -> void :
		Sfx.play("click")
		toggle("news"))
	p.add_child(ncard)


	var langb: = _opt_button("icons/ui/hud_world", false)
	langb.position = Vector2(rx + 12, 476)
	langb.size = Vector2(rw - 24, 34)
	langb.pressed.connect(_open_lang_picker)
	p.add_child(langb)
	_opt_nodes["lang"] = langb

	var note: = UITheme.label("", 12, Color(UITheme.TEXT_DIM, 0.85))
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.position = Vector2(rx, 518)
	note.size = Vector2(rw, ph - 518)
	p.add_child(note)
	_opt_nodes["note"] = note


const OPT_ROW: = 32.0



func _open_lang_picker() -> void :
	var p: Control = _opt_nodes["lang"].get_parent()
	var shade: = ColorRect.new()
	shade.color = Color(0, 0, 0, 0.6)
	shade.size = PAGE_SIZE["opt"]
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	p.add_child(shade)
	var pick: = LangPicker.new()
	shade.add_child(pick)
	pick.position = ((PAGE_SIZE["opt"] - LangPicker.needed_size()) * 0.5).floor()
	shade.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			shade.queue_free())
	pick.chosen.connect( func(code: String) -> void :
		shade.queue_free()
		if code == L.lang:
			return
		setting_changed.emit("lang", code)
		var gw: GameWindow = wins.get("opt")
		if gw != null:
			gw.ask(L.t_in(code, "lang_restart"), L.t_in(code, "lang_quit_now"), L.t_in(code, "lang_later"), 
				func() -> void : quit_requested.emit()))


func _opt_switch(p: Control, key: String, text_key: String, y: float) -> void :
	var row: = _opt_row(p, key, text_key, y)
	var sw: = Switch.new()
	sw.position = Vector2(OPT_LEFT_W - 22 - 52, y + 4)
	sw.toggled.connect( func(on: bool) -> void : setting_changed.emit(key, on))
	p.add_child(sw)
	row["switch"] = sw
	row["value"].position.x = OPT_LEFT_W - 22 - 52 - 78
	row["value"].horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT


func _opt_button(icon_path: String, danger: bool) -> Button:
	var b: = Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	if icon_path != "":
		b.icon = Art.tex(icon_path)
		b.expand_icon = true
		b.add_theme_constant_override("icon_max_width", 20)
	b.add_theme_constant_override("h_separation", 8)
	b.add_theme_font_override("font", UITheme.font_bold)
	b.add_theme_font_size_override("font_size", 14)

	var base: = Color("4a1a14") if danger else Color("1a2238")
	var edge: = Color("a0482e") if danger else Color("7a5e30")
	var hi: = Color("f07a5a") if danger else UITheme.GOLD
	b.add_theme_stylebox_override("normal", UITheme.button_tex(base, edge, false, 12, 6))
	b.add_theme_stylebox_override("hover", UITheme.button_tex(base.lightened(0.1), hi, false, 12, 6))
	b.add_theme_stylebox_override("pressed", UITheme.button_tex(base.darkened(0.2), hi, true, 12, 6))
	b.add_theme_stylebox_override("disabled", UITheme.button_tex(Color(base, 0.5), Color(edge, 0.4), false, 12, 6))
	b.add_theme_color_override("font_color", Color("f0c8c0") if danger else UITheme.TEXT)
	b.add_theme_color_override("font_hover_color", hi.lightened(0.2))
	return b




func _opt_card(ci: CanvasItem, r: Rect2, col: Color, rows: int, glyph: String = "") -> void :
	var p0: = r.position
	var w: float = r.size.x
	var h: float = r.size.y
	var t0: = Color("111830")
	var t1: = Color("070a14")
	UITheme.polyc(ci, PackedVector2Array([p0, p0 + Vector2(w, 0), p0 + Vector2(w, h), p0 + Vector2(0, h)]), PackedColorArray([t0, t0, t1, t1]))
	ci.draw_texture_rect(UITheme.grain(), Rect2(p0 + Vector2(3, 3), r.size - Vector2(6, 6)), true, Color(1, 1, 1, 0.05))
	var hb: = 28.0
	var gc: = Color(col, 0.22)
	var g0: = Color(col, 0.04)
	UITheme.polyc(ci, PackedVector2Array([p0 + Vector2(3, 3), p0 + Vector2(w - 3, 3), p0 + Vector2(w - 3, hb), p0 + Vector2(3, hb)]), PackedColorArray([gc, Color(col, 0.08), g0, Color(col, 0.12)]))
	UiFx.glow_at(ci, p0 + Vector2(28, 15), 44.0, Color(col, 0.14))
	for i in rows:
		var ry: float = p0.y + 32.0 + i * OPT_ROW
		if i % 2 == 1:
			ci.draw_rect(Rect2(p0.x + 7, ry, w - 14, OPT_ROW), Color(1, 1, 1, 0.025))
		if i > 0:
			var lc: = Color(col, 0.13)
			UITheme.polyc(ci, PackedVector2Array([Vector2(p0.x + 16, ry), Vector2(p0.x + w * 0.5, ry), Vector2(p0.x + w * 0.5, ry + 1), Vector2(p0.x + 16, ry + 1)]), PackedColorArray([Color(lc, 0), lc, lc, Color(lc, 0)]))
			UITheme.polyc(ci, PackedVector2Array([Vector2(p0.x + w * 0.5, ry), Vector2(p0.x + w - 16, ry), Vector2(p0.x + w - 16, ry + 1), Vector2(p0.x + w * 0.5, ry + 1)]), PackedColorArray([lc, Color(lc, 0), Color(lc, 0), lc]))
	var bronze: = Color("9a7638")
	var fr: Color = bronze.lerp(col, 0.2)
	ci.draw_rect(Rect2(p0 + Vector2(0.5, 0.5), r.size - Vector2.ONE), Color(0, 0, 0, 0.9), false, 1.0)
	ci.draw_rect(Rect2(p0 + Vector2(2, 2), r.size - Vector2(4, 4)), fr, false, 2.0)
	ci.draw_rect(Rect2(p0 + Vector2(5.5, 5.5), r.size - Vector2(11, 11)), Color(fr, 0.3), false, 1.0)

	var ly: float = p0.y + hb + 1.0
	var lg: = Color(UITheme.GOLD, 0.55)
	UITheme.polyc(ci, PackedVector2Array([Vector2(p0.x + 10, ly), Vector2(p0.x + w * 0.5, ly), Vector2(p0.x + w * 0.5, ly + 1), Vector2(p0.x + 10, ly + 1)]), PackedColorArray([Color(lg, 0), lg, lg, Color(lg, 0)]))
	UITheme.polyc(ci, PackedVector2Array([Vector2(p0.x + w * 0.5, ly), Vector2(p0.x + w - 10, ly), Vector2(p0.x + w - 10, ly + 1), Vector2(p0.x + w * 0.5, ly + 1)]), PackedColorArray([lg, Color(lg, 0), Color(lg, 0), lg]))
	var m: = Vector2(p0.x + w * 0.5, ly + 0.5)
	UITheme.poly(ci, PackedVector2Array([m + Vector2(-6, 0), m + Vector2(0, -3.5), m + Vector2(6, 0), m + Vector2(0, 3.5)]), Color.BLACK)
	UITheme.poly(ci, PackedVector2Array([m + Vector2(-4.5, 0), m + Vector2(0, -2.2), m + Vector2(4.5, 0), m + Vector2(0, 2.2)]), UITheme.GOLD)
	for c: Vector2 in [p0 + Vector2(3, 3), p0 + Vector2(w - 3, 3), p0 + Vector2(3, h - 3), p0 + Vector2(w - 3, h - 3)]:
		UITheme.poly(ci, PackedVector2Array([c + Vector2(0, -6), c + Vector2(6, 0), c + Vector2(0, 6), c + Vector2(-6, 0)]), Color.BLACK)
		UITheme.poly(ci, PackedVector2Array([c + Vector2(0, -4.5), c + Vector2(4.5, 0), c + Vector2(0, 4.5), c + Vector2(-4.5, 0)]), UITheme.GOLD)
		UITheme.poly(ci, PackedVector2Array([c + Vector2(0, -2), c + Vector2(2, 0), c + Vector2(0, 2), c + Vector2(-2, 0)]), col.lightened(0.2))
	if glyph != "":
		_opt_medal(ci, p0 + Vector2(27, 16), col, glyph)



func _opt_medal(ci: CanvasItem, c: Vector2, col: Color, glyph: String) -> void :
	ci.draw_circle(c, 12.0, Color.BLACK)
	ci.draw_circle(c, 10.8, Color("8a6a36"))
	ci.draw_circle(c, 9.4, Color("0c1222"))
	ci.draw_arc(c, 9.4, 0, TAU, 28, Color(col, 0.6), 1.0, true)
	ci.draw_circle(c + Vector2(0, -2), 6.0, Color(col, 0.1))
	var lc: Color = col.lightened(0.25)
	match glyph:
		"display":
			ci.draw_rect(Rect2(c + Vector2(-5.5, -4.5), Vector2(11, 7.5)), lc, false, 1.5)
			ci.draw_rect(Rect2(c + Vector2(-4, -3), Vector2(8, 4.5)), Color(lc, 0.25))
			ci.draw_line(c + Vector2(0, 3), c + Vector2(0, 5), lc, 1.5)
			ci.draw_line(c + Vector2(-3, 5.5), c + Vector2(3, 5.5), lc, 1.5)
		"sound":
			UITheme.poly(ci, PackedVector2Array([c + Vector2(-6, -2), c + Vector2(-3.5, -2), c + Vector2(0, -5.5), c + Vector2(0, 5.5), c + Vector2(-3.5, 2), c + Vector2(-6, 2)]), lc)
			ci.draw_arc(c + Vector2(0.5, 0), 3.2, -0.9, 0.9, 8, lc, 1.3, true)
			ci.draw_arc(c + Vector2(0.5, 0), 6.0, -0.9, 0.9, 10, Color(lc, 0.7), 1.3, true)
		"fx":
			UITheme.poly(ci, UITheme.sparkle(c, 6.5), lc)
			UITheme.poly(ci, UITheme.sparkle(c + Vector2(5, -5), 2.5), Color(lc, 0.8))
		"game":
			for k in 8:
				var an: float = TAU * k / 8.0
				ci.draw_line(c + Vector2(cos(an), sin(an)) * 3.5, c + Vector2(cos(an), sin(an)) * 6.5, lc, 2.2)
			ci.draw_circle(c, 4.2, lc)
			ci.draw_circle(c, 1.8, Color("0c1222"))



func _opt_capsule(ci: CanvasItem, r: Rect2) -> void :
	ci.draw_rect(r.grow(1.0), Color.BLACK)
	ci.draw_rect(r, Color("070a12"))
	ci.draw_rect(Rect2(r.position, Vector2(r.size.x, 2)), Color(0, 0, 0, 0.7))
	ci.draw_rect(r, Color(Color("8a6a36"), 0.55), false, 1.0)
	ci.draw_line(Vector2(r.position.x + 3, r.end.y - 0.5), Vector2(r.end.x - 3, r.end.y - 0.5), Color(UITheme.GOLD, 0.25), 1.0)



class GuideCard:
	extends Button
	func _init() -> void :
		flat = true
		focus_mode = Control.FOCUS_NONE
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func _process(_d: float) -> void :
		if is_visible_in_tree():
			queue_redraw()

	func _draw() -> void :
		var hot: = is_hovered()
		var r: = Rect2(Vector2.ZERO, size)
		var t: = Time.get_ticks_msec() / 1000.0
		var top: = Color("141a2c") if hot else Color("101423")
		var low: = Color("07090f")
		UITheme.polyc(self, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), size, Vector2(0, size.y)]), PackedColorArray([top, top, low, low]))
		UiFx.glow_at(self, Vector2(62, size.y * 0.5), 70.0 + 4.0 * sin(t * 1.6), Color(UITheme.GOLD, 0.22 if hot else 0.14))
		draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(0, 0, 0, 0.9), false, 1.0)
		draw_rect(Rect2(Vector2(1.5, 1.5), size - Vector2(3, 3)), UITheme.GOLD if hot else UITheme.BORDER_HI, false, 1.0)
		draw_rect(Rect2(2, 2, size.x - 4, 2), UITheme.GOLD)
		var bob: float = sin(t * 1.8) * 2.0
		var mira: Texture2D = Tutorial.portrait()
		if mira != null:

			var pr: = Rect2(22, size.y * 0.5 - 40, 80, 80)
			draw_rect(pr, Color("090b13"))
			draw_texture_rect(mira, pr, false)
			draw_rect(pr, Color(0, 0, 0, 0.9), false, 1.0)
			draw_rect(pr.grow(-1), UITheme.GOLD if hot else Color("c9a24a"), false, 1.0)
		else:
			draw_texture_rect(Art.tex("icons/ls/book"), Rect2(28, size.y * 0.5 - 34 + bob, 68, 68), false)
		var f: Font = UITheme.font_title
		UITheme.draw_fit(self, f, Vector2(112, size.y * 0.5 - 6), L.t("opt_guide"), HORIZONTAL_ALIGNMENT_LEFT, size.x - 120, 22, UITheme.GOLD.lightened(0.15) if hot else UITheme.GOLD)
		draw_multiline_string(UITheme.font_body, Vector2(112, size.y * 0.5 + 14), L.t("opt_guide_tip"), HORIZONTAL_ALIGNMENT_LEFT, size.x - 134, 12, 2, UITheme.TEXT_DIM)
		var key_t: = "F2" if false else ""
		var arrow_x: float = size.x - 22.0 + (3.0 if hot else 0.0)
		var ay: float = size.y * 0.5 + 34
		UITheme.poly(self, PackedVector2Array([Vector2(arrow_x - 6, ay - 6), Vector2(arrow_x, ay), Vector2(arrow_x - 6, ay + 6)]), UITheme.GOLD if hot else Color(UITheme.GOLD, 0.5))
		for k in 4:
			var cx: float = 2.0 if k % 2 == 0 else size.x - 2.0
			var cy: float = 2.0 if k < 2 else size.y - 2.0
			var dx: float = 1.0 if k % 2 == 0 else -1.0
			var dy: float = 1.0 if k < 2 else -1.0
			draw_line(Vector2(cx, cy), Vector2(cx + dx * 14.0, cy), UITheme.GOLD, 2.0)
			draw_line(Vector2(cx, cy), Vector2(cx, cy + dy * 14.0), UITheme.GOLD, 2.0)



const WIKI_URL: = "https://dungekon.com/wiki/"



class WikiCard:
	extends Button
	const GOLD: = Color("d9a441")
	const NEWS: = Color("c08cff")
	var news: = false

	func _init() -> void :
		flat = true
		focus_mode = Control.FOCUS_NONE
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func _draw() -> void :
		var hot: = is_hovered()
		var acc: Color = NEWS if news else GOLD
		var top: = (Color("2a1f3a") if hot else Color("1f1730")) if news else (Color("3a2b14") if hot else Color("2c210f"))
		var low: = Color("0f0a16") if news else Color("140e06")
		UITheme.polyc(self, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), size, Vector2(0, size.y)]), PackedColorArray([top, top, low, low]))
		UiFx.glow_at(self, Vector2(32, size.y * 0.5), 30.0, Color(acc, 0.32 if hot else 0.18))
		draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(0, 0, 0, 0.9), false, 1.0)
		draw_rect(Rect2(Vector2(1.5, 1.5), size - Vector2(3, 3)), acc.lightened(0.2) if hot else acc.darkened(0.3), false, 1.0)
		var c: = Vector2(32, size.y * 0.5 + 1)
		if news:
			_scroll(c, hot)
		else:
			_book(c, hot)
		var f: Font = UITheme.font_title
		var tx: float = 56.0
		UITheme.draw_fit(self, f, Vector2(tx, size.y * 0.5 + 6), L.t("opt_news") if news else L.t("opt_wiki"), HORIZONTAL_ALIGNMENT_LEFT, size.x - tx - 8, 16, 
			Color.WHITE if hot else Color(1.0, 0.95, 0.86))


	func _book(c: Vector2, hot: bool) -> void :
		var pg: = Color("f1e3c2") if hot else Color("e2d1aa")
		var edge: = GOLD.darkened(0.35)
		for sd in [-1.0, 1.0]:
			var pts: = PackedVector2Array([c + Vector2(0, -8), c + Vector2(15 * sd, -11), c + Vector2(15 * sd, 8), c + Vector2(0, 11)])
			UITheme.poly(self, pts, pg)
			pts.append(pts[0])
			draw_polyline(pts, edge, 1.2, true)
			for k in 3:
				var y: float = -5.0 + k * 4.5
				draw_line(c + Vector2(3.5 * sd, y - 1.0), c + Vector2(11.5 * sd, y - 2.3), Color(edge, 0.7), 1.0, true)
		draw_line(c + Vector2(0, -8), c + Vector2(0, 11), edge, 1.6, true)


	func _scroll(c: Vector2, hot: bool) -> void :
		var pg: = Color("f1e3c2") if hot else Color("e2d1aa")
		var edge: = Color("8a6a3a")
		var r: = Rect2(c + Vector2(-11, -11), Vector2(22, 22))
		draw_rect(r, pg)
		draw_rect(r, edge, false, 1.2)
		for yy in [r.position.y, r.end.y]:
			draw_rect(Rect2(r.position.x - 3, yy - 2.5, r.size.x + 6, 5), Color("c9a86a"))
			draw_rect(Rect2(r.position.x - 3, yy - 2.5, r.size.x + 6, 5), edge, false, 1.0)
		for k in 3:
			var y: float = r.position.y + 6.0 + k * 4.5
			draw_line(Vector2(r.position.x + 4, y), Vector2(r.end.x - 4 - (5.0 if k == 2 else 0.0), y), Color(edge, 0.75), 1.0, true)
		var st: = c + Vector2(12, -12)
		draw_circle(st, 5.0, Color(0, 0, 0, 0.75))
		draw_circle(st, 4.0, NEWS.lightened(0.25))


class DiscordCard:
	extends Button
	const BLURPLE: = Color("5865f2")

	func _init() -> void :
		flat = true
		focus_mode = Control.FOCUS_NONE
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func _draw() -> void :
		var hot: = is_hovered()
		var top: = BLURPLE.darkened(0.55 if hot else 0.62)
		var low: = BLURPLE.darkened(0.82)
		UITheme.polyc(self, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), size, Vector2(0, size.y)]), PackedColorArray([top, top, low, low]))
		UiFx.glow_at(self, Vector2(44, size.y * 0.5), 46.0, Color(BLURPLE, 0.35 if hot else 0.22))
		draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(0, 0, 0, 0.9), false, 1.0)
		draw_rect(Rect2(Vector2(1.5, 1.5), size - Vector2(3, 3)), BLURPLE.lightened(0.25) if hot else BLURPLE.darkened(0.15), false, 1.0)

		var c: = Vector2(44, size.y * 0.5 - 2)
		var bub: = Rect2(c - Vector2(20, 14), Vector2(40, 26))
		draw_style_box(UITheme.box(BLURPLE.lightened(0.1 if hot else 0.0), BLURPLE.lightened(0.35), 1, 9), bub)
		UITheme.poly(self, PackedVector2Array([bub.position + Vector2(8, 25), bub.position + Vector2(17, 25), bub.position + Vector2(6, 33)]), BLURPLE.lightened(0.1 if hot else 0.0))
		for k in 3:
			draw_circle(c + Vector2(-10 + k * 10, -1), 3.0, Color.WHITE, true, -1.0, true)
		var f: Font = UITheme.font_title

		var tw: = size.x - 110.0
		var tip: = L.t("opt_discord_tip")
		var two: bool = UITheme.font_body.get_string_size(tip, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x > tw
		var ty: = size.y * 0.5 - (12.0 if two else 4.0)
		UITheme.draw_fit(self, f, Vector2(80, ty), L.t("opt_discord"), HORIZONTAL_ALIGNMENT_LEFT, tw, 20, Color.WHITE if hot else Color(0.9, 0.92, 1.0))
		if two:
			draw_multiline_string(UITheme.font_body, Vector2(80, ty + 18), tip, HORIZONTAL_ALIGNMENT_LEFT, tw, 11, 2, Color(0.75, 0.78, 0.95))
		else:
			UITheme.draw_fit(self, UITheme.font_body, Vector2(80, ty + 20), tip, HORIZONTAL_ALIGNMENT_LEFT, tw, 12, Color(0.75, 0.78, 0.95))
		var ax: float = size.x - 22.0 + (3.0 if hot else 0.0)
		var ay: float = size.y * 0.5
		UITheme.poly(self, PackedVector2Array([Vector2(ax - 6, ay - 7), Vector2(ax + 1, ay), Vector2(ax - 6, ay + 7)]), Color.WHITE if hot else Color(1, 1, 1, 0.55))


func refresh_options_if_open() -> void :
	if is_open("opt"):
		_refresh_options()


func _refresh_options() -> void :
	_opt_quiet = true
	for key: String in ["scale", "width", "fps", "vol", "ui_vol", "drums"]:
		var n: Dictionary = _opt_nodes[key]
		n["label"].text = L.t(n["text"])
		var sl: HSlider = n["slider"]
		var want: float = _opt_pos(key, settings.get(key, 0))

		if not is_equal_approx(sl.value, want) and not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			sl.value = want
		_opt_show(key, sl.value)
	_opt_quiet = false
	for key: String in ["ontop", "music_menu", "music_game", "combat", "shake", "names", "anim"]:
		var n2: Dictionary = _opt_nodes[key]
		var is_on: bool = bool(settings.get(key, key != "names"))
		n2["label"].text = L.t(n2["text"])
		n2["label"].tooltip_text = ""
		n2["label"].mouse_filter = Control.MOUSE_FILTER_STOP if key in ["names", "ontop"] else Control.MOUSE_FILTER_IGNORE
		n2["switch"].on = is_on
		n2["value"].text = L.t("on") if is_on else L.t("off")
		n2["value"].add_theme_color_override("font_color", UITheme.GOLD if is_on else UITheme.TEXT_DIM)
	for hk: String in ["h_display", "h_sound", "h_fx", "h_game"]:
		_opt_nodes[hk].text = L.t(str(_opt_nodes[hk].get_meta("text"))).to_upper()
	_opt_nodes["reset"].disabled = sim == null
	_opt_nodes["dev"].disabled = sim == null
	_opt_nodes["reset"].text = L.t("opt_menu")
	_opt_nodes["reset"].tooltip_text = ""
	_opt_nodes["dev"].text = L.t("opt_dev")
	_opt_nodes["dev"].tooltip_text = ""

	var dev_btn: Button = _opt_nodes["dev"]
	var quit_btn: Button = _opt_nodes["quit"]
	if dev_btn.visible != dev_ok:
		dev_btn.visible = dev_ok
		var full_w: float = _opt_nodes["reset"].size.x
		quit_btn.position.x = _opt_nodes["reset"].position.x + ((full_w - 8) * 0.5 + 8 if dev_ok else 0.0)
		quit_btn.size.x = (full_w - 8) * 0.5 if dev_ok else full_w
	_opt_nodes["quit"].text = L.t("opt_quit")
	_opt_nodes["guide"].queue_redraw()

	_opt_nodes["lang"].text = "%s:  %s" % [L.t("opt_lang"), L.lang_name(L.lang)]
	_opt_nodes["note"].text = "%s  ·  %s" % [L.t("opt_version", [str(ProjectSettings.get_setting("application/config/version", Defs.BUILD))]), L.t("opt_credits_head")]
	if account_note != "":
		_opt_nodes["note"].text += "\n" + L.t("opt_account", [account_note])
	_opt_nodes["note"].tooltip_text = L.t("opt_credits")
	_opt_nodes["note"].mouse_filter = Control.MOUSE_FILTER_STOP






func _build_potion() -> void :
	var p: = _page("potion")

	var pot_col: Color = UiFx.accent("potion")
	var pot_stage: = UiFx.Backdrop.new(pot_col)
	pot_stage.position = Vector2(-4, -4)
	pot_stage.size = Vector2(408, 76)
	pot_stage.focus = Vector2(38.0 / 408.0, 0.5)
	pot_stage.glow = 0.75
	p.add_child(pot_stage)
	var bubbles: = UiFx.Motes.new("bubble", pot_col.lightened(0.25), 9, 0.9)
	bubbles.position = Vector2(4, 0)
	bubbles.size = Vector2(72, 70)
	pot_stage.add_child(bubbles)
	var icon: = TextureRect.new()
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.position = Vector2(2, 2)
	icon.size = Vector2(64, 64)
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.add_child(icon)
	var bob: = icon.create_tween().set_loops()
	bob.tween_property(icon, "position:y", -1.0, 1.4).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	bob.tween_property(icon, "position:y", 4.0, 1.4).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	var name_l: = UITheme.label("", 19, UITheme.GOLD, true)
	name_l.position = Vector2(78, 6)
	p.add_child(name_l)
	var charges: = UITheme.label("", 15, UITheme.TEXT)
	charges.add_theme_font_override("font", UITheme.font_bold)
	charges.position = Vector2(78, 36)
	charges.mouse_filter = Control.MOUSE_FILTER_STOP
	p.add_child(charges)

	var box: = Panel.new()
	box.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 4))
	box.position = Vector2(0, 80)
	box.size = Vector2(400, 66)
	p.add_child(box)
	var head: = UITheme.label("", 15, UITheme.GOLD, true)
	head.position = Vector2(10, 7)
	head.set_meta("fit_w", 215.0)
	box.add_child(head)
	var val: = UITheme.label("", 16, UITheme.TEXT)
	val.add_theme_font_override("font", UITheme.font_bold)
	val.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	val.position = Vector2(228, 6)
	val.size = Vector2(162, 22)
	box.add_child(val)
	var slider: = HSlider.new()
	slider.min_value = 0
	slider.max_value = 95
	slider.step = 5
	slider.position = Vector2(10, 34)
	slider.size = Vector2(380, 22)
	slider.focus_mode = Control.FOCUS_NONE
	slider.value_changed.connect( func(v: float) -> void :
		if sim != null and int(v) != int(sim.st["pot_at"]):
			_send({"a": "potion_at", "pct": int(v)}))
	box.add_child(slider)
	_pot = {"icon": icon, "name": name_l, "charges": charges, "head": head, "val": val, "slider": slider}


func _refresh_potion() -> void :
	var st: Dictionary = sim.st
	var tier: int = st["pot_tier"]
	var pd: Array = sim.potion_def()
	_pot["icon"].texture = Art.tex("icons/ui/potion_%d" % (tier + 1))
	_pot["name"].text = L.x(str(pd[6]))
	_pot["charges"].text = L.t("pot_charges", [int(st["potions"]), sim.max_potions()])
	_pot["charges"].add_theme_color_override("font_color", UITheme.BAD if int(st["potions"]) == 0 else UITheme.TEXT)
	_pot["charges"].tooltip_text = ""
	_pot["head"].text = L.t("pot_auto")
	var at: int = st["pot_at"]
	_pot["val"].text = L.t("pot_auto_off") if at <= 0 else L.t("pot_auto_at", [at])
	_pot["val"].add_theme_color_override("font_color", UITheme.TEXT_DIM if at <= 0 else UITheme.GREEN)
	if int(_pot["slider"].value) != at:
		_pot["slider"].set_value_no_signal(at)
	_pot["slider"].tooltip_text = ""




const ALC_W: = 772.0
const ALC_STAGE_H: = 282.0
const ALC_COL: = Color("c8e04a")
const ALC_CARD_H: = 54.0
const ALC_HEAD_H: = 20.0



class Cauldron:


	extends Control
	var tint: = Color("6fa8ff")
	var lit: = true
	var _t: = 0.0
	var _acc: = 0.0
	var _splash: = -1.0
	var _add: Control
	static var _tex: = {}
	const IMG: = Vector2(512, 611)
	const LIQ_C: = Vector2(256, 236)
	const LIQ_R: = Vector2(160, 44)
	const FIRE: = Vector2(256, 540)

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		_add = Control.new()
		_add.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_add.material = Art.additive()
		_add.draw.connect(_draw_add)
		add_child(_add)
		resized.connect( func() -> void : _add.size = size)

	static func _img(n: String) -> Texture2D:
		if not _tex.has(n):
			var t: Texture2D = load("res://assets/ui/alchemy/cauldron_" + n + ".png")
			var im: = t.get_image() if t != null else null
			if im != null:
				im.generate_mipmaps()
				t = ImageTexture.create_from_image(im)
			_tex[n] = t
		return _tex[n]

	func splash() -> void :
		_splash = 0.0
		queue_redraw()

	func splashing() -> bool:
		return _splash >= 0.0

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		_t += delta
		_acc += delta
		if _splash >= 0.0:
			_splash += delta
			if _splash > 1.2:
				_splash = -1.0
		if _acc >= 1.0 / 30.0:
			_acc = 0.0
			queue_redraw()
			_add.queue_redraw()

	func _k() -> float:
		return size.y / IMG.y

	func _o() -> Vector2:
		return Vector2(roundf((size.x - IMG.x * _k()) * 0.5), 0.0)

	func _at(p: Vector2) -> Vector2:
		return _o() + p * _k()

	func _liq() -> Color:

		return tint.lightened(0.12) if lit else tint.lerp(Color(0.62, 0.66, 0.7), 0.55).darkened(0.25)

	func _draw() -> void :
		var k: = _k()
		var dot: Texture2D = UiFx.dot()
		var fl: float = 0.85 + 0.15 * sin(_t * 9.0) * sin(_t * 5.3 + 1.0)
		var lc: = _at(LIQ_C)

		var gr: float = 210.0 * k * (1.0 + 0.04 * sin(_t * 1.6))
		draw_texture_rect(dot, Rect2(lc - Vector2(gr, gr), Vector2(gr, gr) * 2.0), false, Color(_liq(), 0.22 if lit else 0.08))
		var fp: = _at(FIRE)
		draw_set_transform(fp + Vector2(0, 14.0 * k), 0.0, Vector2(1.0, 0.22))
		draw_texture_rect(dot, Rect2(Vector2(-230, -230) * k, Vector2(460, 460) * k), false, Color(0, 0, 0, 0.75))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		var r: = Rect2(_o(), IMG * k)
		draw_texture_rect(_img("base"), r, false)
		draw_texture_rect(_img("liquid"), r, false, _liq())

		for i in 3:
			var ph: float = fposmod(_t * 0.18 + i / 3.0, 1.0)
			var rr: = LIQ_R * k * (0.25 + 0.65 * ph)
			draw_set_transform(lc, 0.0, Vector2(1.0, rr.y / rr.x))
			draw_arc(Vector2.ZERO, rr.x, 0, TAU, 48, Color(_liq().lightened(0.5), 0.18 * sin(ph * PI)), 1.5, true)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

		for i in 7:
			var life: float = 1.1 + 0.35 * (i % 4)
			var ph2: float = fposmod(_t + i * 0.53, life) / life
			var u: float = fposmod(i * 0.381, 1.0) * 2.0 - 1.0
			var v: float = fposmod(i * 0.617, 1.0) * 1.4 - 0.7
			var bp: = lc + Vector2(u * LIQ_R.x * 0.75, v * LIQ_R.y * 0.6) * k
			var bc: Color = _liq().lightened(0.55)
			if ph2 < 0.8:
				var br: float = (2.0 + 4.0 * ph2 + (i % 3)) * k * 1.1
				draw_circle(bp - Vector2(0, br * 0.5), br, Color(bc, 0.18), true, -1.0, true)
				draw_arc(bp - Vector2(0, br * 0.5), br, PI * 1.05, PI * 1.95, 12, Color(bc, 0.85), 1.2, true)
				draw_circle(bp - Vector2(br * 0.35, br * 0.95), maxf(0.8, br * 0.2), Color(1, 1, 1, 0.65))
			else:
				var f2: float = (ph2 - 0.8) / 0.2
				for d: int in 5:
					var a2: float = - PI * 0.5 + (d - 2) * 0.5
					draw_circle(bp + Vector2(cos(a2), sin(a2)) * (4.0 + 12.0 * f2) * k * 1.6 + Vector2(0, 6.0 * f2 * f2), 1.3, Color(bc, (1.0 - f2) * 0.9))

		var sp: = _at(Vector2(256, 236))
		for j in 2:
			var sk: float = 0.06 * sin(_t * 0.7 + j * 2.1)
			var sa: float = (0.45 + 0.25 * sin(_t * 0.9 + j * 1.7)) * (1.0 if lit else 0.55)
			draw_set_transform_matrix(Transform2D(0.0, Vector2(1.0 + 0.03 * j, 1.0 + 0.04 * sin(_t * 0.5 + j)), sk, sp))
			draw_texture_rect(_img("steam"), Rect2( - sp + _o(), IMG * k), false, Color(Color.WHITE.lerp(_liq(), 0.45), sa))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

		if _splash >= 0.0:
			var f: float = clampf(_splash / 0.9, 0.0, 1.0)
			for i in 18:
				var a3: float = - PI * 0.5 + (i - 8.5) * 0.16
				var sp2: float = 60.0 + 30.0 * fposmod(i * 0.37, 1.0)
				var drop: = lc + Vector2(cos(a3), sin(a3)) * sp2 * f * k * 2.2 + Vector2(0, 260.0 * f * f * k)
				draw_circle(drop, (2.4 - 1.4 * f) * k * 2.0, Color(_liq().lightened(0.35), 1.0 - f), true, -1.0, true)

	func _draw_add() -> void :
		var k: = _k()
		var dot: Texture2D = UiFx.dot()
		var lc: = _at(LIQ_C)
		var pu: float = 0.8 + 0.2 * sin(_t * 2.2)
		var lv: float = 1.0 if lit else 0.35

		_add.draw_set_transform(lc, 0.0, Vector2(1.0, 0.36))
		_add.draw_texture_rect(dot, Rect2( - Vector2(190, 190) * k, Vector2(380, 380) * k), false, Color(_liq(), 0.45 * pu * lv))
		_add.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		_add.draw_texture_rect(dot, Rect2(lc - Vector2(120, 170) * k, Vector2(240, 220) * k), false, Color(_liq(), 0.16 * pu * lv))

		var fp: = _at(FIRE)
		var fl: float = 0.75 + 0.25 * sin(_t * 8.7) * sin(_t * 5.1 + 0.6)
		_add.draw_set_transform(fp, 0.0, Vector2(1.0, 0.45))
		_add.draw_texture_rect(dot, Rect2( - Vector2(170, 170) * k, Vector2(340, 340) * k), false, Color(1.0, 0.45, 0.12, 0.42 * fl))
		_add.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		for i in 5:
			var gx: float = (i - 2) * 46.0
			var ga: float = 0.5 + 0.5 * sin(_t * (3.1 + i * 0.8) + i * 1.7)
			var gp: = _at(FIRE + Vector2(gx, -8.0))
			_add.draw_texture_rect(dot, Rect2(gp - Vector2(30, 22) * k, Vector2(60, 44) * k), false, Color(1.0, 0.6, 0.2, 0.35 * ga))

		for i in 12:
			var life: float = 1.6 + 0.5 * (i % 4)
			var ph: float = fposmod(_t + i * 0.37, life) / life
			var side: float = -1.0 if i % 2 == 0 else 1.0
			var x0: float = side * (150.0 + 40.0 * fposmod(i * 0.29, 1.0))
			var ep: = _at(FIRE + Vector2(x0 + side * 30.0 * ph + sin(_t * 2.0 + i) * 8.0, -20.0 - 260.0 * ph))
			var es: float = (5.0 - 3.0 * ph) * k * 1.6
			_add.draw_texture_rect(dot, Rect2(ep - Vector2(es, es), Vector2(es, es) * 2.0), false, Color(1.0, 0.65, 0.25, (1.0 - ph) * 0.9))

		for i in 10:
			var life2: float = 1.4 + 0.4 * (i % 3)
			var ph2: float = fposmod(_t * 0.8 + i * 0.29, life2) / life2
			var u: float = fposmod(i * 0.437, 1.0) * 2.0 - 1.0
			var gp2: = lc + Vector2(u * LIQ_R.x * 0.9, -20.0 - 120.0 * ph2 - 20.0 * fposmod(i * 0.71, 1.0)) * k
			var a: float = sin(ph2 * PI) * lv
			var sz: float = (3.0 + 3.0 * (i % 2)) * k * 1.8
			var dz: float = sz * 0.45
			UITheme.poly(_add, PackedVector2Array([gp2 + Vector2(0, - dz), gp2 + Vector2(dz * 0.55, 0), gp2 + Vector2(0, dz), gp2 + Vector2( - dz * 0.55, 0)]), Color(_liq().lightened(0.6), 0.85 * a))
			_add.draw_texture_rect(dot, Rect2(gp2 - Vector2(sz, sz), Vector2(sz, sz) * 2.0), false, Color(_liq(), 0.5 * a))

		if _splash >= 0.0:
			var f: float = clampf(_splash / 1.0, 0.0, 1.0)
			var fr: float = (80.0 + 260.0 * f) * k
			_add.draw_texture_rect(dot, Rect2(lc - Vector2(fr, fr), Vector2(fr, fr) * 2.0), false, Color(_liq().lightened(0.3), (1.0 - f) * 0.9))
			_add.draw_set_transform(lc, 0.0, Vector2(1.0, 0.33))
			_add.draw_arc(Vector2.ZERO, (40.0 + 300.0 * f) * k, 0, TAU, 64, Color(_liq().lightened(0.5), (1.0 - f) * 0.9), 3.0, true)
			_add.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
			for i in 24:
				var a4: float = TAU * i / 24.0 + 0.3
				var d4: float = (30.0 + 330.0 * f * (0.6 + 0.4 * fposmod(i * 0.53, 1.0))) * k
				var pp: = lc + Vector2(cos(a4), sin(a4) * 0.6 - 0.8) * d4
				var ps: float = (7.0 - 5.0 * f) * k * 1.6
				_add.draw_texture_rect(dot, Rect2(pp - Vector2(ps, ps), Vector2(ps, ps) * 2.0), false, Color(_liq().lightened(0.5), 1.0 - f))



class ElixirCard:
	extends Control
	signal pressed(id: String)
	var id: = ""
	var selected: = false
	var active: = false
	var title: = ""
	var effect: = ""
	var _hover: = false

	func _init(elixir: String) -> void :
		id = elixir
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func set_state(t: String, e: String, sel: bool, on: bool) -> void :
		if t != title or e != effect or sel != selected or on != active:
			title = t
			effect = e
			selected = sel
			active = on
			queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			pressed.emit(id)
			accept_event()

	var _t: = 0.0
	var _acc: = 0.0

	func _process(delta: float) -> void :
		if not active or not is_visible_in_tree():
			return
		_t += delta
		_acc += delta
		if _acc >= 1.0 / 20.0:
			_acc = 0.0
			queue_redraw()

	func _draw() -> void :
		var col: = Color(str(Defs.ELIXIRS[id]["col"]))
		var hot: bool = selected or _hover
		var r: = Rect2(Vector2.ZERO, size)
		draw_style_box(UITheme.box(Color("0a0d13") if not selected else UiFx.dark(col, 0.16), col.lightened(0.1) if selected else (Color(col, 0.7) if _hover else UITheme.BORDER), 1, 3), r)
		if selected:
			draw_rect(Rect2(1, 1, 3, size.y - 2), col)

		var slot: = Rect2(7, roundf((size.y - 38.0) * 0.5), 38, 38)
		draw_rect(slot, Color("06070a"))

		if hot or active:
			var gl: float = 0.45 if selected else (0.3 if _hover else 0.0)
			if active:
				gl = maxf(gl, 0.32 + 0.14 * sin(_t * 3.0))
			draw_texture_rect(UiFx.dot(), slot.grow(10.0), false, Color(col, gl))
		draw_rect(slot, Color(col, 0.45 if hot else 0.25), false, 1.0)
		draw_texture_rect(Art.tex("icons/elixir/" + id), Rect2(slot.position + Vector2(2, 2 - (1.0 if _hover else 0.0)), Vector2(34, 34)), false)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(52, size.y * 0.5 - 3), title, HORIZONTAL_ALIGNMENT_LEFT, size.x - 55, 12, UITheme.TEXT if hot else Color(UITheme.TEXT, 0.88))
		UITheme.draw_fit(self, UITheme.font_body, Vector2(52, size.y * 0.5 + 13), effect, HORIZONTAL_ALIGNMENT_LEFT, size.x - 55, 11, UITheme.GREEN)
		if active:

			var pa: float = 0.5 + 0.35 * sin(_t * 3.0)
			draw_rect(Rect2(Vector2(1, 1), size - Vector2(2, 2)), Color(col, pa), false, 1.5)
			draw_texture_rect(UiFx.dot(), Rect2(Vector2(size.x - 18, 0), Vector2(18, 18)), false, Color(col, 0.6 * pa + 0.2))
			draw_circle(Vector2(size.x - 9, 9), 3.0, col.lightened(0.3))



class DurPick:

	extends Control
	signal picked(i: int)
	var sel: = 0
	var col: = Color.WHITE
	var _hover: = -1

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP

	func _cell(i: int) -> Rect2:
		var n: int = Defs.ELIXIR_DURS.size()
		var w: float = (size.x - (n - 1) * 6.0) / n
		return Rect2(i * (w + 6.0), 0, w, size.y)

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseMotion:
			var h: = -1
			for i in Defs.ELIXIR_DURS.size():
				if _cell(i).has_point(ev.position):
					h = i
			if h != _hover:
				_hover = h
				queue_redraw()
		elif ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			for i in Defs.ELIXIR_DURS.size():
				if _cell(i).has_point(ev.position):
					picked.emit(i)
					accept_event()

	func _notification(what: int) -> void :
		if what == NOTIFICATION_MOUSE_EXIT:
			_hover = -1
			queue_redraw()

	func _draw() -> void :
		for i in Defs.ELIXIR_DURS.size():
			var r: Rect2 = _cell(i)
			var on: bool = i == sel
			draw_style_box(UITheme.box(UiFx.dark(col, 0.2) if on else Color("090b11"), col if on else (Color(col, 0.6) if i == _hover else UITheme.BORDER), 1, 3), r)
			var hrs: int = int(Defs.ELIXIR_DURS[i][0])
			UITheme.draw_fit(self, UITheme.font_title, Vector2(r.position.x, r.position.y + 19), L.t("alc_hours", [hrs]), HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 15, 
				col.lightened(0.3) if on else UITheme.TEXT)
			var pct: int = int(Defs.ELIXIR_DURS[i][1])
			var per_h: int = pct / hrs
			var sub: String = L.t("alc_herbs_x", [L.dec(pct / 10)]) if i > 0 else L.t("alc_base")
			UITheme.draw_fit(self, UITheme.font_body, Vector2(r.position.x, r.position.y + 33), sub, HORIZONTAL_ALIGNMENT_CENTER, r.size.x, 10, 
				UITheme.GREEN if per_h < 100 and i > 0 else UITheme.TEXT_DIM)



class ElixirBar:
	extends Control
	var frac: = 0.0
	var text: = ""
	var col: = UITheme.GOLD

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_PASS

	func set_state(f: float, t: String, c: Color) -> void :
		if not is_equal_approx(f, frac) or t != text or c != col:
			frac = f
			text = t
			col = c
			queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_rect(r, Color(0, 0, 0, 0.55))
		if frac > 0.0:
			var w: float = maxf(1.0, (size.x - 2.0) * clampf(frac, 0.0, 1.0))
			UITheme.polyc(self, PackedVector2Array([Vector2(1, 1), Vector2(1 + w, 1), Vector2(1 + w, size.y - 1), Vector2(1, size.y - 1)]), 
				PackedColorArray([col.lightened(0.15), col.lightened(0.15), col.darkened(0.4), col.darkened(0.4)]))
		draw_rect(r, Color(UITheme.BORDER.lerp(col, 0.4), 0.9), false, 1.0)
		var f: = UITheme.font_bold
		var ts: = f.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12)
		var p: = Vector2(roundf((size.x - ts.x) * 0.5), roundf(size.y * 0.5 + 4.0))
		UITheme.draw_fit_outline(self, f, p, text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, 4, Color(0, 0, 0, 0.85))
		UITheme.draw_fit(self, f, p, text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.TEXT)






func _build_alchemist() -> void :



	var p: = _page("alchemist")
	var stage: = UiFx.Backdrop.new(ALC_COL)
	stage.size = Vector2(ALC_W, ALC_STAGE_H)
	stage.focus = Vector2(356.0 / ALC_W, 0.4)
	stage.glow = 0.35
	stage.fill = 0.05
	stage.rise = 0.16
	stage.lines = [206.0, 506.0]
	p.add_child(stage)

	var port: = NpcPortrait.new()
	port.position = Vector2(14, 14)
	port.size = Vector2(80, 92)
	stage.add_child(port)
	if not port.use_avatar("alchemist", Color("9fc84a")):
		port.set_emblem("brew", Color("9fc84a"))
	var who: = UITheme.label("", 16, ALC_COL.lightened(0.25), true)
	who.position = Vector2(102, 16)
	who.size = Vector2(100, 22)
	stage.add_child(who)
	var role: = UITheme.label("", 11, UITheme.TEXT_DIM)
	role.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	role.position = Vector2(102, 38)
	role.size = Vector2(100, 60)
	stage.add_child(role)
	var stock_l: = UITheme.label("", 11, UITheme.TEXT_DIM)
	stock_l.position = Vector2(14, 118)
	stock_l.size = Vector2(184, 16)
	stage.add_child(stock_l)
	var mats: = MatRow.new()
	mats.centered = false
	mats.gap = 300.0
	mats.line_h = 26.0
	mats.icon_px = 22.0
	mats.position = Vector2(14, 138)
	mats.size = Vector2(184, 84)
	stage.add_child(mats)
	var herb_tip: = UITheme.label("", 10, Color(UITheme.TEXT_DIM, 0.85))
	herb_tip.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	herb_tip.position = Vector2(14, ALC_STAGE_H - 50)
	herb_tip.size = Vector2(184, 40)
	stage.add_child(herb_tip)

	var pot: = Cauldron.new()
	pot.position = Vector2(356 - 150, -18)
	pot.size = Vector2(300, 236)
	stage.add_child(pot)
	var act_l: = UITheme.label("", 14, UITheme.TEXT)
	act_l.add_theme_font_override("font", UITheme.font_bold)
	act_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	act_l.clip_text = true
	act_l.position = Vector2(212, 214)
	act_l.size = Vector2(288, 20)
	UITheme.outline(act_l, 4, Color(0, 0, 0, 0.7))
	stage.add_child(act_l)
	var act_fx: = UITheme.label("", 13, UITheme.GREEN)
	act_fx.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	act_fx.clip_text = true
	act_fx.position = Vector2(212, 233)
	act_fx.size = Vector2(288, 18)
	stage.add_child(act_fx)
	var bar: = ElixirBar.new()
	bar.position = Vector2(236, 254)
	bar.size = Vector2(240, 20)
	stage.add_child(bar)

	var rx: = 518.0
	var rw: = ALC_W - rx - 14.0
	var sel_icon: = TextureRect.new()
	sel_icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	sel_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	sel_icon.position = Vector2(rx, 12)
	sel_icon.size = Vector2(34, 34)
	sel_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(sel_icon)
	var sel_name: = UITheme.label("", 15, UITheme.GOLD, true)
	sel_name.position = Vector2(rx + 42, 10)
	sel_name.size = Vector2(rw - 42, 22)
	sel_name.clip_text = true
	stage.add_child(sel_name)
	var sel_fx: = UITheme.label("", 13, UITheme.GREEN)
	sel_fx.add_theme_font_override("font", UITheme.font_bold)
	sel_fx.position = Vector2(rx + 42, 30)
	sel_fx.size = Vector2(rw - 42, 18)
	stage.add_child(sel_fx)
	var sel_rule: = UITheme.label("", 11, UITheme.TEXT_DIM)
	sel_rule.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sel_rule.position = Vector2(rx, 54)
	sel_rule.size = Vector2(rw, 44)
	stage.add_child(sel_rule)
	var dur_l: = UITheme.label("", 11, UITheme.TEXT_DIM)
	dur_l.position = Vector2(rx, 104)
	dur_l.size = Vector2(rw, 16)
	stage.add_child(dur_l)
	var dur: = DurPick.new()
	dur.position = Vector2(rx, 122)
	dur.size = Vector2(rw, 40)
	dur.picked.connect( func(i: int) -> void :
		_alc_dur = i
		Sfx.play("click")
		refresh())
	stage.add_child(dur)
	var cost: = MatRow.new()
	cost.position = Vector2(rx, 168)
	cost.size = Vector2(rw, 30)
	stage.add_child(cost)
	var note: = UITheme.label("", 12, UITheme.BAD)
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	note.position = Vector2(rx, 198)
	note.size = Vector2(rw, 34)
	stage.add_child(note)
	var glow: = UiFx.Pulse.new(ALC_COL)
	glow.position = Vector2(rx + 8, ALC_STAGE_H - 46)
	glow.size = Vector2(rw - 16, 34)
	stage.add_child(glow)
	var brew: = Button.new()
	brew.position = Vector2(rx + 8, ALC_STAGE_H - 46)
	brew.size = Vector2(rw - 16, 34)
	brew.focus_mode = Control.FOCUS_NONE
	brew.add_theme_font_override("font", UITheme.font_title)
	brew.add_theme_font_size_override("font_size", 15)
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		brew.add_theme_color_override(cname, ALC_COL.lightened(0.45))
	for sname: String in ["normal", "hover", "pressed"]:
		brew.add_theme_stylebox_override(sname, UITheme.box(Color(ALC_COL, 0.3 if sname == "hover" else (0.1 if sname == "pressed" else 0.18)), ALC_COL.lightened(0.15 if sname == "hover" else 0.0), 1, 4))
	brew.pressed.connect(_alchemist_brew)
	stage.add_child(brew)


	var cards: Array = []
	var cw: float = floorf((ALC_W - 5 * 6.0) / 6.0)
	var y0: float = ALC_STAGE_H + 8.0
	var heads: Array = [["fortune", 0, 0], ["battle", 3, 0], ["ward", 0, 1]]
	for hd: Array in heads:
		var col_i: int = int(hd[1])
		var row_i: int = int(hd[2])
		var n_in: int = 6 if str(hd[0]) == "ward" else 3
		var head: = GroupHead.new()
		head.text = L.t("alc_group_" + str(hd[0]))
		head.position = Vector2(col_i * (cw + 6.0), y0 + row_i * (ALC_HEAD_H + ALC_CARD_H + 6.0))
		head.size = Vector2(n_in * cw + (n_in - 1) * 6.0, ALC_HEAD_H)
		p.add_child(head)
	var idx: = {"fortune": 0, "battle": 3, "ward": 0}
	for eid: String in Defs.ELIXIR_ORDER:
		var grp: String = str(Defs.ELIXIRS[eid]["group"])
		var row: int = 1 if grp == "ward" else 0
		var col: int = int(idx[grp])
		idx[grp] = col + 1
		var card: = ElixirCard.new(eid)
		card.position = Vector2(col * (cw + 6.0), y0 + row * (ALC_HEAD_H + ALC_CARD_H + 6.0) + ALC_HEAD_H)
		card.size = Vector2(cw, ALC_CARD_H)
		card.pressed.connect( func(e: String) -> void :
			_alc_sel = e
			Sfx.play("click")
			refresh())
		p.add_child(card)
		cards.append(card)

	var py: float = y0 + 2 * (ALC_HEAD_H + ALC_CARD_H) + 6.0 + 8.0
	var hp: = Panel.new()
	hp.position = Vector2(0, py)
	hp.size = Vector2(ALC_W, 76)
	p.add_child(hp)
	UiFx.stage(hp, UiFx.accent("potion"), Vector2(40.0 / ALC_W, 0.5), 0.9, "bubble", 6, 0.8)
	var hp_icon: = TextureRect.new()
	hp_icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	hp_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	hp_icon.position = Vector2(10, 8)
	hp_icon.size = Vector2(60, 60)
	hp_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hp.add_child(hp_icon)
	var hp_name: = UITheme.label("", 16, UITheme.GOLD, true)
	hp_name.position = Vector2(80, 6)
	hp_name.size = Vector2(300, 22)
	hp.add_child(hp_name)
	var hp_tier: = UITheme.label("", 12, UITheme.TEXT_DIM)
	hp_tier.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	hp_tier.position = Vector2(390, 8)
	hp_tier.size = Vector2(ALC_W - 252 - 390, 18)
	hp.add_child(hp_tier)
	var hp_desc: = UITheme.label("", 13, UITheme.TEXT)
	hp_desc.position = Vector2(80, 30)
	hp_desc.size = Vector2(ALC_W - 80 - 252, 18)
	hp_desc.clip_text = true
	hp.add_child(hp_desc)
	var hp_next: = UITheme.label("", 13, UITheme.TEXT_DIM)
	hp_next.position = Vector2(80, 50)
	hp_next.size = Vector2(ALC_W - 80 - 252, 18)
	hp_next.clip_text = true
	hp.add_child(hp_next)
	var hp_up: = Button.new()
	hp_up.position = Vector2(ALC_W - 242, 34)
	hp_up.size = Vector2(230, 32)
	hp_up.focus_mode = Control.FOCUS_NONE
	hp_up.pressed.connect( func() -> void : _send({"a": "potion_up"}))
	hp.add_child(hp_up)

	var hp_herbs: = MatRow.new()
	hp_herbs.position = Vector2(ALC_W - 242, 5)
	hp_herbs.size = Vector2(230, 26)
	hp_herbs.icon_px = 20.0
	hp_herbs.gap = 10.0
	hp.add_child(hp_herbs)
	_alc = {"stage": stage, "portrait": port, "who": who, "role": role, "stock_l": stock_l, "mats": mats, "herb_tip": herb_tip, "pot": pot, 
		"act": act_l, "act_fx": act_fx, "bar": bar, "sel_icon": sel_icon, "sel_name": sel_name, "sel_fx": sel_fx, "sel_rule": sel_rule, 
		"dur_l": dur_l, "dur": dur, "note": note, "cost": cost, 
		"glow": glow, "brew": brew, "cards": cards, "hp": hp, "hp_icon": hp_icon, "hp_name": hp_name, "hp_tier": hp_tier, "hp_desc": hp_desc, 
		"hp_next": hp_next, "hp_up": hp_up, "hp_herbs": hp_herbs}



class GroupHead:
	extends Control
	var text: = ""

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _draw() -> void :
		var f: Font = UITheme.font_title
		var w: float = f.get_string_size(text.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		UITheme.draw_fit(self, f, Vector2(2, 14), text.to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.GOLD)
		draw_line(Vector2(w + 10, 9.5), Vector2(size.x, 9.5), Color(UITheme.BORDER, 0.8), 1.0)


static func elixir_line(id: String) -> String:
	var parts: Array = []
	for m: Array in Defs.ELIXIRS[id]["mods"]:
		parts.append(L.stat_line(str(m[0]), int(m[1])))
	return ", ".join(parts)




static func elixir_clock(ticks: int) -> String:
	var secs: int = (ticks + Defs.TICKS_PER_SEC - 1) / Defs.TICKS_PER_SEC
	if secs >= 3600:
		return "%d:%02d:%02d" % [secs / 3600, (secs / 60) % 60, secs % 60]
	return "%d:%02d" % [secs / 60, secs % 60]


func _alchemist_brew() -> void :
	if sim == null or sim.brew_error(_alc_sel, _alc_dur) != "":
		return
	var d: = {"a": "brew", "id": _alc_sel, "dur": _alc_dur}
	var active: String = sim.elixir_id()
	var go: = func() -> void :
		_send(d)
		if sim.elixir_id() == str(d["id"]):
			_alc["pot"].splash()
			Sfx.play("upgrade_ok")
		refresh()
	if active != "" and wins.has("alchemist"):

		wins["alchemist"].ask(L.t("ask_brew_replace", [L.t("elixir_" + active), elixir_clock(sim.elixir_left())]), L.t("alc_brew"), L.t("ask_cancel"), go)
	else:
		go.call()


func _refresh_alchemist() -> void :
	var n: = _alc
	if not Defs.ELIXIRS.has(_alc_sel):
		_alc_sel = Defs.ELIXIR_ORDER[0]
	_alc_dur = clampi(_alc_dur, 0, Defs.ELIXIR_DURS.size() - 1)
	var active: String = sim.elixir_id()
	n["who"].text = L.t("bench_alchemy")
	n["role"].text = L.t("alc_role")
	n["stock_l"].text = L.t("alc_stock")
	var stock: Array = []
	for mid: String in Defs.HERBS:
		stock.append(["icons/ui/mat_" + mid, "%s  %s" % [L.num(sim.mat(mid)), L.t("mat_" + mid)], UITheme.TEXT, L.t("mat_" + mid)])
	n["mats"].set_entries(stock)
	n["herb_tip"].text = L.t("alc_herb_tip")

	for card: ElixirCard in n["cards"]:
		card.set_state(L.t("elixir_s_" + card.id), L.t("alc_fx_" + card.id), card.id == _alc_sel, card.id == active)
		card.tooltip_text = "%s\n%s" % [L.t("elixir_" + card.id), elixir_line(card.id)]

	var sel_col: = Color(str(Defs.ELIXIRS[_alc_sel]["col"]))
	n["pot"].tint = Color(str(Defs.ELIXIRS[active]["col"])) if active != "" else sel_col
	n["pot"].lit = active != ""
	if active != "":
		var a_col: = Color(str(Defs.ELIXIRS[active]["col"]))
		n["act"].text = L.t("elixir_" + active)
		n["act"].add_theme_color_override("font_color", a_col.lightened(0.2))
		n["act_fx"].text = elixir_line(active)
		n["bar"].visible = true
		n["bar"].set_state(float(sim.elixir_left()) / float(sim.elixir_total()), L.t("alc_left", [elixir_clock(sim.elixir_left())]), a_col)
		n["bar"].tooltip_text = ""
	else:
		n["act"].text = L.t("alc_none")
		n["act"].add_theme_color_override("font_color", UITheme.TEXT_DIM)
		n["act_fx"].text = ""
		n["bar"].visible = false

	n["sel_icon"].texture = Art.tex("icons/elixir/" + _alc_sel)
	n["sel_name"].text = L.t("elixir_s_" + _alc_sel)
	n["sel_name"].tooltip_text = ""
	n["sel_name"].add_theme_color_override("font_color", sel_col.lightened(0.25))
	n["sel_fx"].text = elixir_line(_alc_sel)
	n["sel_rule"].text = L.t("alc_d_" + str(Defs.ELIXIRS[_alc_sel]["group"]))
	n["dur_l"].text = L.t("alc_dur")
	n["dur"].sel = _alc_dur
	n["dur"].col = sel_col
	n["dur"].queue_redraw()
	n["cost"].set_entries(_mat_entries(Defs.elixir_mats(_alc_sel, _alc_dur), true))
	var err: String = sim.brew_error(_alc_sel, _alc_dur)
	n["brew"].text = L.t("alc_brew_h", [int(Defs.ELIXIR_DURS[_alc_dur][0])])
	n["brew"].disabled = err != ""
	n["brew"].tooltip_text = L.t("err_" + err) if err != "" else ""
	n["glow"].set_active(err == "")
	var note: = ""
	var warn: = false
	if err == "elixir_level":
		note = L.t("alc_level", [Defs.ELIXIR_MIN_LEVEL])
		warn = true
	elif err in ["no_herbs", "no_mats"]:
		note = L.t("alc_short")
		warn = true
	elif active != "" and active != _alc_sel:
		note = L.t("alc_replaces", [L.t("elixir_" + active)])
	elif active == _alc_sel:
		note = L.t("alc_renews")
	n["note"].text = note
	n["note"].add_theme_color_override("font_color", UITheme.BAD if warn else Color(UITheme.GOLD, 0.9))

	var tier: int = sim.st["pot_tier"]
	var pd: Array = sim.potion_def()
	n["hp_icon"].texture = Art.tex("icons/ui/potion_%d" % (tier + 1))
	n["hp_name"].text = L.x(str(pd[6]))
	n["hp_tier"].text = L.t("pot_tier", [tier + 1, Defs.POTIONS.size()])
	n["hp_desc"].text = L.t("pot_desc", [L.num(int(pd[2])), L.pct(int(pd[3])), L.dec(int(pd[4]) / 100), L.num(sim.potion_heal()), L.dec(int(pd[5]) / 100)])
	if tier + 1 >= Defs.POTIONS.size():
		n["hp_next"].text = L.t("pot_max")
		n["hp_up"].visible = false
		n["hp_herbs"].set_entries([])
	else:
		var nd: Array = Defs.POTIONS[tier + 1]
		n["hp_next"].text = L.t("pot_next", [L.x(str(nd[6])), L.num(int(nd[2])), L.pct(int(nd[3])), int(nd[0])])
		n["hp_up"].visible = true
		n["hp_up"].text = L.t("pot_upgrade_herbs")
		var perr: String = sim.potion_up_error()
		n["hp_up"].disabled = perr != ""
		var herbs: Dictionary = Sim.potion_herbs(tier + 1)
		n["hp_herbs"].set_entries(_mat_entries(herbs, true))
		var htip: String = "" if herbs.is_empty() else L.t("pot_herbs", [mats_text(herbs)])
		n["hp_up"].tooltip_text = htip if perr == "" else (L.t("err_" + perr) + ("" if htip == "" else "\n" + htip))




const SMITH_COLS: = 11
const SMITH_LEFT: = 250.0




class MatRow:
	extends Control
	var entries: Array = []
	var centered: = true
	var icon_px: = 22.0
	var font_px: = 13
	var gap: = 14.0
	var line_h: = 26.0
	var _spots: Array = []
	var _sig: = ""

	func _init() -> void :
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_filter = Control.MOUSE_FILTER_PASS

	func set_entries(list: Array) -> void :
		var sig: = str(list) + str(size.x)
		if sig == _sig:
			return
		_sig = sig
		entries = list
		_spots = []
		var lines: Array = [[]]
		var x: = 0.0
		for i in entries.size():
			var w: float = icon_px + 5.0 + UITheme.font_bold.get_string_size(str(entries[i][1]), HORIZONTAL_ALIGNMENT_LEFT, -1, font_px).x
			if x > 0.0 and x + w > size.x:
				lines.append([])
				x = 0.0
			lines[-1].append([i, x, w])
			x += w + gap
		_spots.resize(entries.size())
		for ln in lines.size():
			var row: Array = lines[ln]
			var total: float = 0.0 if row.is_empty() else float(row[-1][1]) + float(row[-1][2])
			var off: float = floorf((size.x - total) * 0.5) if centered else 0.0
			for e: Array in row:
				_spots[int(e[0])] = Rect2(off + float(e[1]), ln * line_h, float(e[2]), line_h)
		custom_minimum_size = Vector2(0, lines.size() * line_h)
		queue_redraw()

	func rows() -> int:
		return 0 if _spots.is_empty() else int(_spots[-1].position.y / line_h) + 1

	func _get_tooltip(at: Vector2) -> String:
		for i in _spots.size():
			if _spots[i].has_point(at) and entries[i].size() > 3:
				return str(entries[i][3])
		return ""

	func _draw() -> void :
		for i in entries.size():
			var r: Rect2 = _spots[i]
			var e: Array = entries[i]
			var cy: float = r.position.y + r.size.y * 0.5
			draw_texture_rect(Art.tex(str(e[0])), Rect2(r.position.x, roundf(cy - icon_px * 0.5), icon_px, icon_px), false)
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(r.position.x + icon_px + 5.0, roundf(cy + font_px * 0.36)), str(e[1]), HORIZONTAL_ALIGNMENT_LEFT, -1, font_px, e[2])



class SectionHead:
	extends Control
	var text: = ""
	var dim: = false

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func set_text(t: String, is_dim: bool = false) -> void :
		if t != text or is_dim != dim:
			text = t
			dim = is_dim
			queue_redraw()

	func _draw() -> void :
		var col: Color = UITheme.TEXT_DIM if dim else UITheme.GOLD
		var w: float = UITheme.font_title.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		UITheme.draw_fit(self, UITheme.font_title, Vector2(0, 14), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, col)
		var y: = 9.0
		draw_line(Vector2(w + 8.0, y), Vector2(size.x, y), Color(UITheme.BORDER_HI, 0.2 if dim else 0.5), 1.0)
		draw_rect(Rect2(size.x - 3.0, y - 1.5, 3, 3), Color(UITheme.BORDER_HI, 0.3 if dim else 0.8))



const CR_W: = 900.0
const CR_H: = 560.0
const CR_SPLIT: = 600.0
const CR_LEFT: = 340.0
const CR_RX: = 356.0
const CR_ROW_H: = 38.0
const CR_LIST_H: = 330.0
const CR_EMBER: = Color("ff8a3c")
const CR_STEEL: = Color("a9bedf")
const CR_AUTO_GAP: = 0.09
const CR_AUTO_GAP_MAX: = 1.5
var _cr_sent_ms: = 0





const CRAFT_TAB_COLS: Array[String] = ["7fb6ff", "ffc24a", "ff4d5e", "5fd3b8"]

class CraftTab:
	extends Button
	var active: = false
	var accent: = Color.WHITE
	var t: = 0.0

	func _init() -> void :
		flat = true
		focus_mode = Control.FOCUS_NONE
		clip_text = true
		for k: String in ["font_color", "font_hover_color", "font_pressed_color", "font_disabled_color", "font_hover_pressed_color"]:
			add_theme_color_override(k, Color(0, 0, 0, 0))
		for sn: String in ["normal", "hover", "pressed", "disabled", "focus", "hover_pressed"]:
			add_theme_stylebox_override(sn, StyleBoxEmpty.new())
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func _process(dt: float) -> void :
		if active and is_visible_in_tree():
			t += dt
			queue_redraw()

	func _draw() -> void :
		var w: float = size.x
		var h: float = size.y
		var hov: bool = is_hovered() and not disabled
		var cut: = 7.0
		var shape: = PackedVector2Array([Vector2(cut, 1), Vector2(w - cut, 1), Vector2(w - 1, cut), Vector2(w - 1, h - 1), Vector2(1, h - 1), Vector2(1, cut)])
		var top: Color
		var low: Color
		if active:
			top = Color("3a2c1a").lerp(accent.darkened(0.6), 0.35)
			low = Color("140e08")
		elif hov:
			top = Color("262230")
			low = Color("0e0c12")
		else:
			top = Color("1a1820")
			low = Color("0a090d")
		if disabled:
			top = top.darkened(0.4)
			low = low.darkened(0.4)
		UITheme.polyc(self, shape, PackedColorArray([top, top, top, low, low, top]))
		var rim: Color = Color("e8c070") if active else (Color("8a7650") if hov else Color("4a4436"))
		if disabled:
			rim = Color("2c2a26")
		var closed: = shape.duplicate()
		closed.append(shape[0])
		draw_polyline(closed, Color.BLACK, 3.0, true)
		draw_polyline(closed, rim, 1.2, true)
		if active:
			var k: float = 0.5 + 0.5 * sin(t * 2.4)
			UiFx.glow_at(self, Vector2(w * 0.5, h), w * 0.55, Color(accent, 0.12 + 0.08 * k))
			draw_line(Vector2(10, h - 2), Vector2(w - 10, h - 2), accent.lightened(0.2), 2.0, true)
			draw_line(Vector2(24, h - 2), Vector2(w - 24, h - 2), Color(1, 1, 1, 0.55 + 0.3 * k), 1.0, true)

		var g: = Vector2(15, h * 0.5)
		var gc: Color = accent if not disabled else Color("3a3a40")
		var gem: = PackedVector2Array([g + Vector2(0, -6), g + Vector2(5, 0), g + Vector2(0, 6), g + Vector2(-5, 0)])
		UITheme.poly(self, gem, gc.darkened(0.15 if active else 0.45))
		UITheme.poly(self, PackedVector2Array([g + Vector2(0, -6), g + Vector2(5, 0), g]), Color(gc.lightened(0.4), 0.9 if active else 0.4))
		draw_polyline(gem + PackedVector2Array([gem[0]]), Color.BLACK, 1.0, true)

		var cf: Font = UITheme.caps_font()
		var txt: String = text.to_upper()
		var fs: = 13
		var tw: float = cf.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		while tw > w - 34 and fs > 9:
			fs -= 1
			tw = cf.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var p: = Vector2(24 + (w - 28 - tw) * 0.5, h * 0.5 + fs * 0.36)
		var tc: Color = Color("fff1cf") if active else (Color("e6d3a8") if hov else Color("a89a80"))
		if disabled:
			tc = Color("5a554c")
		draw_string_outline(cf, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0, 0, 0, 0.8))
		draw_string(cf, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, tc)




class ItemShowcase:
	extends Control
	var slot: ItemSlot
	var up_b: Control
	var name_l: Label
	var info_l: Label
	var base_l: Label
	var hint_l: Label
	var t: = 0.0
	var accent: = Color("ffc24a")

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		slot = ItemSlot.new(96)
		slot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(slot)
		name_l = _lab(18, true)
		info_l = _lab(13, false)
		base_l = _lab(22, true)
		hint_l = _lab(13, false)
		hint_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		hint_l.add_theme_color_override("font_color", Color("a89c86"))

	func _lab(fs: int, title: bool) -> Label:
		var l: = UITheme.label("", fs, UITheme.TEXT, title)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.add_theme_constant_override("outline_size", 4)
		l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.8))
		add_child(l)
		return l

	func show_item(it: Dictionary, hint: String, col: Color) -> void :
		accent = col
		slot.set_item(it, false)
		var w: float = size.x
		slot.position = Vector2((w - 96) * 0.5, 34)
		if up_b != null:
			up_b.queue_free()
			up_b = null
		if int(it.get("up", 0)) > 0:
			up_b = UpBadge.make(int(it["up"]))
			up_b.position = Vector2(slot.position.x - 74, 52)
			up_b.size = Vector2(58, 62)
			add_child(up_b)
		name_l.text = L.item_name(it)
		name_l.add_theme_color_override("font_color", UITheme.item_color(it))
		name_l.position = Vector2(8, 150)
		name_l.size = Vector2(w - 16, 26)
		name_l.clip_text = true
		name_l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		info_l.text = L.t("cr_ilvl_slot", [Items.item_level(it), L.t("slot_" + str(it["slot"]).trim_suffix("2"))])
		info_l.add_theme_color_override("font_color", Color("c9d2e2"))
		info_l.position = Vector2(8, 176)
		info_l.size = Vector2(w - 16, 20)
		var base_k: = ""
		for k: String in ["wdmg", "armor"]:
			if it.get("stats", {}).has(k):
				base_k = k
		base_l.text = L.stat_line(base_k, Items.stat_of(it, base_k)).trim_prefix("+") if base_k != "" else ""
		base_l.add_theme_color_override("font_color", Color("f3e6c8"))
		base_l.position = Vector2(8, 206)
		base_l.size = Vector2(w - 16, 30)
		hint_l.text = hint
		hint_l.position = Vector2(24, 262)
		hint_l.size = Vector2(w - 48, 60)

	func _process(dt: float) -> void :
		if is_visible_in_tree():
			t += dt
			queue_redraw()

	func _draw() -> void :
		var c: = Vector2(size.x * 0.5, 82)
		var k: float = 0.5 + 0.5 * sin(t * 1.8)
		UiFx.glow_at(self, c, 120.0 + 10.0 * k, Color(accent, 0.16 + 0.06 * k))

		var base_c: = Vector2(c.x, c.y + 56)
		for i in 3:
			var rx: float = 70.0 + i * 16.0
			var pts: = PackedVector2Array()
			for j in 49:
				var a: float = TAU * j / 48.0
				pts.append(base_c + Vector2(cos(a) * rx, sin(a) * rx * 0.22))
			draw_polyline(pts, Color(accent, 0.45 - i * 0.12), 1.5, true)
		draw_line(Vector2(30, 246), Vector2(size.x - 30, 246), Color(accent, 0.25), 1.0)


class UpgradePips:
	extends Control
	var up: = 0
	var t: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _process(dt: float) -> void :
		t += dt
		if is_visible_in_tree():
			queue_redraw()

	func _draw() -> void :
		for i in Defs.MAX_UPGRADE:
			var c: = Vector2(15 + i * 30, size.y * 0.5)
			var pts: = PackedVector2Array([c + Vector2(0, -9), c + Vector2(8, 0), c + Vector2(0, 9), c + Vector2(-8, 0)])
			var hot: bool = i >= 9
			var full: = Color("ff8a3c") if hot else Color("ffc24a")
			if i < up:
				UITheme.poly(self, pts, full)
				draw_polyline(pts + PackedVector2Array([pts[0]]), full.lightened(0.4), 1.5, true)
			else:
				var a: float = 0.35
				if i == up:
					a = 0.55 + 0.35 * sin(t * 4.0)
				UITheme.poly(self, pts, Color(0.08, 0.08, 0.1, 0.9))
				draw_polyline(pts + PackedVector2Array([pts[0]]), Color(full, a), 1.5, true)





class ForgeRitual:
	extends Control
	signal finished
	var busy: = false
	var mode: = "up"
	var col: = Color("ffc24a")
	var t: = 0.0
	var reveal_t: = -1.0
	var ok: = false
	var have_result: = false
	var slot: Control
	var btn: Button
	var fx_back: Control
	var fx_front: Control
	var fx_norm: Control
	var l_head: Label
	var l_sub: Label
	var l_res: Label
	var l_line: Label
	var card: PanelContainer
	var card_head: Label
	var card_rows: RichTextLabel
	var has_card: = false
	var lift: = 0.0
	var sparks: Array = []
	var bursts: Array = []
	var shards: Array = []
	var smokes: Array = []
	var shake: = 0.0
	var tex: = {}
	const CHARGE: = 1.9
	const MIN_SHOW: = 0.8
	var charge: = CHARGE

	var orbit_tex: Texture2D
	var orbit_n: = 0
	var orbit_col: = Color.WHITE
	var fuse_col: = Color.WHITE
	var orbit: Array = []

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP
		visible = false
		set_process(false)
		for n: String in ["ring_outer", "ring_inner", "glow", "rays", "spark", "flare", "shock", "smoke", "shard0", "shard1", "shard2", "vignette"]:
			tex[n] = load("res://assets/fx/ritual/%s.png" % n)
		var add_mat: = CanvasItemMaterial.new()
		add_mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
		fx_back = Control.new()
		fx_back.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fx_back.material = add_mat
		fx_back.draw.connect(_draw_back)
		add_child(fx_back)
		fx_norm = Control.new()
		fx_norm.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fx_norm.draw.connect(_draw_norm)
		add_child(fx_norm)
		fx_front = Control.new()
		fx_front.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fx_front.material = add_mat
		fx_front.draw.connect(_draw_front)
		add_child(fx_front)
		l_head = _mk_label(30, true)
		l_sub = _mk_label(15, false)
		l_res = _mk_label(40, true)
		l_line = _mk_label(17, false)

		card = PanelContainer.new()
		card.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var vb: = VBoxContainer.new()
		vb.add_theme_constant_override("separation", 2)
		vb.mouse_filter = Control.MOUSE_FILTER_IGNORE
		card.add_child(vb)
		card_head = _mk_label(30, true)
		card_head.add_theme_constant_override("outline_size", 8)
		vb.add_child(card_head)
		card_rows = RichTextLabel.new()
		card_rows.bbcode_enabled = true
		card_rows.fit_content = true
		card_rows.scroll_active = false
		card_rows.mouse_filter = Control.MOUSE_FILTER_IGNORE
		card_rows.add_theme_font_override("normal_font", UITheme.font_body)
		card_rows.add_theme_font_override("bold_font", UITheme.font_bold)
		card_rows.add_theme_font_size_override("normal_font_size", 17)
		card_rows.add_theme_font_size_override("bold_font_size", 19)
		card_rows.add_theme_constant_override("outline_size", 4)
		card_rows.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.8))
		card_rows.add_theme_constant_override("line_separation", 3)
		vb.add_child(card_rows)

	func _mk_label(fs: int, title: bool) -> Label:
		var l: = Label.new()
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		l.add_theme_font_override("font", UITheme.font_title if title else UITheme.font_body)
		l.add_theme_font_size_override("font_size", fs)
		l.add_theme_constant_override("outline_size", 6 if title else 4)
		l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
		l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.6))
		l.add_theme_constant_override("shadow_offset_y", 2)
		return l

	func _layout() -> void :
		for n: Control in [fx_back, fx_norm, fx_front]:
			n.position = Vector2.ZERO
			n.size = size
		var c: = _center()
		l_head.position = Vector2(0, 30)
		l_head.size = Vector2(size.x, 44)
		l_sub.position = Vector2(0, 72)
		l_sub.size = Vector2(size.x, 26)

		l_res.size = Vector2(size.x, 56)
		l_res.pivot_offset = l_res.size * 0.5
		l_res.position = Vector2(0, 22)
		l_line.position = Vector2(0, 72)
		l_line.size = Vector2(size.x, 28)

	func start(_it: Dictionary, kind: String, h: String, s: String, item_slot: Control) -> void :
		mode = kind
		col = Color("ffbf4d") if kind == "up" else Color("ff4d5e")
		charge = CHARGE
		orbit = []
		if kind == "fuse":
			col = fuse_col
			charge = 3.4
			var ro: = RandomNumberGenerator.new()
			ro.randomize()
			for i in orbit_n:

				orbit.append({"a": TAU * i / float(maxi(1, orbit_n)) + ro.randf_range(-0.03, 0.03), "r": 150.0 + float(i % 3) * 34.0 + ro.randf_range(-8.0, 8.0), 
					"at": 0.18 + 0.62 * float(i) / float(maxi(1, orbit_n)) + ro.randf_range(-0.04, 0.04), "s": ro.randf_range(20.0, 27.0), "w": ro.randf_range(0.8, 1.25)})
		t = 0.0
		reveal_t = -1.0
		have_result = false
		ok = false
		shards = []
		smokes = []
		bursts = []
		sparks = []
		shake = 0.0
		var r: = RandomNumberGenerator.new()
		r.randomize()
		for i in 90:
			sparks.append({"a": r.randf() * TAU, "r": r.randf_range(200.0, 360.0), "d": r.randf_range(0.0, 1.0), "s": r.randf_range(10.0, 26.0), "sp": r.randf_range(0.7, 1.3)})
		for i in 70:
			bursts.append({"a": r.randf() * TAU, "v": r.randf_range(160.0, 520.0), "s": r.randf_range(10.0, 30.0), "l": r.randf_range(0.6, 1.4)})
		if slot != null:
			slot.queue_free()
		slot = item_slot
		slot.modulate = Color.WHITE
		add_child(slot)
		move_child(slot, fx_front.get_index())
		for l: Label in [l_head, l_sub, l_res, l_line]:
			if l.get_parent() == null:
				add_child(l)
			move_child(l, get_child_count() - 1)
		if btn == null:
			btn = Button.new()
			btn.focus_mode = Control.FOCUS_NONE
			btn.add_theme_font_override("font", UITheme.font_title)
			btn.add_theme_font_size_override("font_size", 16)
			for sn: String in ["normal", "hover", "pressed"]:
				btn.add_theme_stylebox_override(sn, UITheme.box(Color("1d1a24").lightened(0.08 if sn == "hover" else 0.0), Color(UITheme.GOLD, 0.95 if sn == "hover" else 0.55), 1, 5))
			btn.add_theme_color_override("font_color", Color("f3e6c8"))
			btn.add_theme_color_override("font_hover_color", UITheme.GOLD)
			btn.pressed.connect(_close)
			add_child(btn)
		move_child(btn, get_child_count() - 1)
		btn.visible = false
		btn.text = L.t("rit_continue")
		btn.size = Vector2(220, 42)
		btn.position = Vector2((size.x - 220) * 0.5, size.y - 66)
		if card.get_parent() == null:
			add_child(card)
		move_child(card, btn.get_index())
		card.visible = false
		has_card = false
		lift = 0.0
		l_head.text = h
		l_sub.text = s
		l_res.text = ""
		l_line.text = ""
		l_res.modulate.a = 0.0
		l_line.modulate.a = 0.0
		l_head.modulate.a = 1.0
		l_sub.modulate.a = 1.0
		l_head.add_theme_color_override("font_color", Color("f6ead0"))
		l_sub.add_theme_color_override("font_color", Color("b9ad98"))
		_layout()
		busy = true
		visible = true
		set_process(true)
		Sfx.play("ab_magic")
		_place_slot(1.0)


	func reveal(success: bool, title: String, line: String, info: Dictionary = {}) -> void :
		ok = success
		l_res.text = title
		l_line.text = "" if not info.is_empty() else line
		has_card = not info.is_empty()
		if has_card:
			card_head.text = str(info.get("head", ""))
			card_rows.text = "[center]" + "\n".join(info.get("rows", [])) + "[/center]"
		have_result = true


	func set_result(it: Dictionary) -> void :
		if slot != null and slot.has_method("set_item"):
			slot.set_item(it, false)



	func force_end() -> void :
		if not busy:
			return
		busy = false
		visible = false
		set_process(false)
		finished.emit()

	func _close() -> void :
		if not busy or reveal_t < 0.0 or t - reveal_t < MIN_SHOW:
			return
		busy = false
		visible = false
		set_process(false)
		Sfx.play("click")
		finished.emit()

	func _center() -> Vector2:
		return Vector2(size.x * 0.5, size.y * 0.5 + 6.0 - 78.0 * lift)

	func _place_slot(sc: float) -> void :
		if slot == null:
			return
		if mode == "fuse":

			slot.modulate.a = 0.0 if (reveal_t < 0.0 or not ok) else clampf((t - reveal_t) * 4.0, 0.0, 1.0)
		slot.pivot_offset = slot.size * 0.5
		slot.scale = Vector2(sc, sc)
		slot.position = _center() - slot.size * 0.5 + Vector2(randf_range( - shake, shake), randf_range( - shake, shake))

	func _do_reveal() -> void :
		reveal_t = t
		var r: = RandomNumberGenerator.new()
		r.randomize()
		if ok:
			Sfx.play("legend")
			Sfx.play("upgrade_ok")
			l_res.add_theme_color_override("font_color", col.lightened(0.35))
		else:
			Sfx.play("upgrade_fail")
			shake = 12.0
			l_res.add_theme_color_override("font_color", Color("ff6b5e"))
			if slot != null:
				slot.modulate = Color(0.85, 0.55, 0.55)
			for i in 22:
				var a: float = TAU * i / 22.0 + r.randf_range(-0.1, 0.1)
				shards.append({"p": _center() + Vector2.from_angle(a) * r.randf_range(120.0, 175.0), "v": Vector2.from_angle(a + r.randf_range(-0.35, 0.35)) * r.randf_range(140, 380), 
					"a": r.randf() * TAU, "w": r.randf_range(-7, 7), "s": r.randf_range(20, 44), "k": r.randi() % 3})
			for i in 9:
				smokes.append({"p": _center() + Vector2(r.randf_range(-70, 70), r.randf_range(-30, 40)), "v": Vector2(r.randf_range(-25, 25), r.randf_range(-70, -30)), 
					"s": r.randf_range(140, 230), "a": r.randf() * TAU, "w": r.randf_range(-0.6, 0.6)})
		l_line.add_theme_color_override("font_color", Color("ece2cc"))
		if has_card:
			var cc: Color = col if ok else Color("b8463c")
			var bx: = UITheme.box(Color(0.05, 0.04, 0.05, 0.92), Color(cc, 0.85), 1, 6, 18, 10)
			bx.shadow_color = Color(cc, 0.35)
			bx.shadow_size = 10
			card.add_theme_stylebox_override("panel", bx)
			card_head.add_theme_color_override("font_color", cc.lightened(0.35) if ok else Color("d9c9c0"))
			card.visible = true
			card.modulate.a = 0.0
			card.custom_minimum_size = Vector2(minf(size.x - 80.0, 560.0 if mode == "fuse" else 460.0), 0)
			card.reset_size()

	func _ready() -> void :

		set_process(busy)

	func _process(dt: float) -> void :
		if not busy or btn == null:
			set_process(false)
			return
		t += dt
		if reveal_t < 0.0:
			if have_result and t >= charge:
				_do_reveal()
			elif t > 9.0:
				l_res.text = L.t("rit_wait")
				reveal_t = t
		else:
			var e: float = t - reveal_t
			shake = maxf(0.0, shake - dt * 26.0)
			for sh: Dictionary in shards:
				sh["v"] = sh["v"] * (1.0 - dt * 0.6) + Vector2(0, 520) * dt
				sh["p"] = sh["p"] + sh["v"] * dt
				sh["a"] = float(sh["a"]) + float(sh["w"]) * dt
			for sm: Dictionary in smokes:
				sm["p"] = sm["p"] + sm["v"] * dt
				sm["a"] = float(sm["a"]) + float(sm["w"]) * dt
			if has_card:
				lift = clampf((e - 0.15) / 0.35, 0.0, 1.0)
				lift = lift * lift * (3.0 - 2.0 * lift)
				var ca: float = clampf((e - 0.35) * 4.0, 0.0, 1.0)
				card.modulate.a = ca
				card.size = card.get_combined_minimum_size()
				card.position = Vector2((size.x - card.size.x) * 0.5, size.y - 78.0 - card.size.y + 18.0 * (1.0 - ca))
			var pop: float = 1.0 + 0.35 * exp( - e * 7.0) * (1.0 if ok else 0.4)
			l_res.scale = Vector2(pop, pop)
			l_res.modulate.a = clampf(e * 5.0, 0.0, 1.0)
			l_line.modulate.a = clampf((e - 0.25) * 4.0, 0.0, 1.0)
			l_head.modulate.a = clampf(1.0 - e * 6.0, 0.0, 1.0)
			l_sub.modulate.a = l_head.modulate.a
			if e >= MIN_SHOW and not btn.visible:
				btn.visible = true
		var pulse: float = 1.0
		if reveal_t < 0.0:
			var k: float = clampf(t / charge, 0.0, 1.0)
			pulse = 1.0 + sin(t * (5.0 + 26.0 * k)) * 0.035 * k + 0.08 * k * k
		elif ok:
			pulse = 1.08 + 0.3 * exp( - (t - reveal_t) * 6.0)
		_place_slot(1.7 * pulse * (1.0 - 0.25 * lift))
		fx_back.queue_redraw()
		fx_front.queue_redraw()
		fx_norm.queue_redraw()
		queue_redraw()


	func _tex(ci: CanvasItem, name: String, p: Vector2, sz: Vector2, rot: float, c: Color) -> void :
		ci.draw_set_transform(p, rot, Vector2.ONE)
		ci.draw_texture_rect(tex[name], Rect2( - sz * 0.5, sz), false, c)
		ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	func _draw() -> void :

		draw_rect(Rect2(Vector2.ZERO, size), Color(0.02, 0.016, 0.026, 0.97))
		var c: = _center()
		var k: float = clampf(t / charge, 0.0, 1.0) if reveal_t < 0.0 else 1.0
		draw_texture_rect(tex["glow"], Rect2(c - Vector2(520, 520), Vector2(1040, 1040)), false, Color(col.darkened(0.55), 0.35 + 0.25 * k))
		draw_texture_rect(tex["vignette"], Rect2(Vector2(-40, -40), size + Vector2(80, 80)), false, Color(1, 1, 1, 1))

	func _draw_back() -> void :
		var ci: = fx_back
		var c: = _center()
		var charging: bool = reveal_t < 0.0
		var k: float = clampf(t / charge, 0.0, 1.0) if charging else 1.0
		var e: float = 0.0 if charging else t - reveal_t
		var fade: float = 1.0 if (charging or ok) else clampf(1.0 - e * 3.0, 0.0, 1.0)
		var spin: float = t * (0.25 + 2.6 * k * k)
		var ring_c: = Color(col, (0.35 + 0.6 * k) * fade)

		var grow: float = (1.0 + (0.1 * (1.0 - exp( - e * 5.0)) if ( not charging and ok) else 0.0)) * (1.0 - 0.28 * lift)
		_tex(ci, "glow", c, Vector2(420, 420) * (0.8 + 0.5 * k), 0.0, Color(col, 0.45 * k * fade))
		_tex(ci, "ring_outer", c, Vector2(380, 380) * grow, spin, ring_c)
		_tex(ci, "ring_inner", c, Vector2(210, 210) * grow, - spin * 1.6, Color(col.lightened(0.2), (0.3 + 0.6 * k) * fade))
		if charging:

			for sp: Dictionary in sparks:
				var u: float = fmod(t * (0.45 + 1.4 * k) * float(sp["sp"]) + float(sp["d"]), 1.0)
				var rad: float = lerpf(float(sp["r"]), 34.0, u * u)
				var a: float = float(sp["a"]) + u * 2.6
				var pp: = c + Vector2.from_angle(a) * rad
				var sz: float = float(sp["s"]) * (0.5 + u)
				_tex(ci, "spark", pp, Vector2(sz, sz), 0.0, Color(col.lightened(0.45), (0.25 + 0.75 * u) * (0.4 + 0.6 * k)))

			if k > 0.7:
				var q: float = (k - 0.7) / 0.3
				_tex(ci, "flare", c, Vector2(700 * q, 70), 0.0, Color(col.lightened(0.5), 0.5 * q))
			return
		if ok:
			_tex(ci, "rays", c, Vector2(900, 900) * (0.6 + 0.4 * clampf(e * 3.0, 0.0, 1.0)), t * 0.12, Color(col.lightened(0.25), 0.75))
			_tex(ci, "rays", c, Vector2(700, 700), - t * 0.2 + 1.3, Color(col.lightened(0.5), 0.45))
			var sw: float = clampf(e / 0.7, 0.0, 1.0)
			_tex(ci, "shock", c, Vector2(120, 120) + Vector2(900, 900) * sw, 0.0, Color(col.lightened(0.4), 0.9 * (1.0 - sw)))

	func _draw_norm() -> void :
		var ci: = fx_norm
		if reveal_t < 0.0 or ok:
			return
		var e: float = t - reveal_t
		for sm: Dictionary in smokes:
			var sz: float = float(sm["s"]) * (0.7 + e * 0.5)
			_tex(ci, "smoke", sm["p"], Vector2(sz, sz), float(sm["a"]), Color(0.18, 0.15, 0.17, maxf(0.0, 0.55 - e * 0.22)))
		for sh: Dictionary in shards:
			var s: float = float(sh["s"])
			_tex(ci, "shard%d" % int(sh["k"]), sh["p"], Vector2(s, s), float(sh["a"]), Color(Color("ffd38a").darkened(0.15), maxf(0.0, 1.0 - e * 0.7)))


	func _draw_orbit(ci: CanvasItem, c: Vector2, k: float) -> void :
		if orbit_tex == null:
			return
		var ts: Vector2 = orbit_tex.get_size()
		var in_k: float = clampf(k / 0.12, 0.0, 1.0)
		for o: Dictionary in orbit:
			var at: float = float(o["at"])
			var q: float = clampf((k - at) / 0.16, 0.0, 1.0)
			if q >= 1.0:
				continue
			q = q * q * (3.0 - 2.0 * q)
			var spin: float = t * (0.35 + 2.4 * k * k) * float(o["w"])
			var a: float = float(o["a"]) + spin + q * 2.2
			var rad: float = lerpf(float(o["r"]) * (0.75 + 0.25 * in_k), 6.0, q)
			var pp: = c + Vector2.from_angle(a) * rad
			var sz: float = float(o["s"]) * (1.0 - 0.55 * q)
			var al: float = in_k * (1.0 - q * q)

			if q > 0.02:
				ci.draw_line(pp, pp.lerp(c, 0.35 * q), Color(orbit_col.lightened(0.4), 0.45 * al), 2.0, true)
			_tex(ci, "glow", pp, Vector2(sz, sz) * 2.4, 0.0, Color(orbit_col, 0.35 * al))
			ci.draw_texture_rect(orbit_tex, Rect2(pp - Vector2(sz, sz) * 0.5, Vector2(sz, sz)), false, Color(1, 1, 1, al))

		var eaten: = 0
		for o2: Dictionary in orbit:
			if k >= float(o2["at"]) + 0.16:
				eaten += 1
		var f: float = float(eaten) / float(maxi(1, orbit.size()))
		_tex(ci, "glow", c, Vector2(90, 90) + Vector2(260, 260) * f, 0.0, Color(col.lightened(0.35), 0.25 + 0.45 * f))
		_tex(ci, "flare", c, Vector2(120 + 380 * f, 26 + 30 * f), t * 0.6, Color(col.lightened(0.55), 0.25 * f))

	func _draw_front() -> void :
		var ci: = fx_front
		var c: = _center()
		if reveal_t < 0.0:
			var k: float = clampf(t / charge, 0.0, 1.0)
			_tex(ci, "glow", c, Vector2(160, 160) * (0.6 + k), 0.0, Color(col.lightened(0.3), 0.25 * k * k))
			if mode == "fuse":
				_draw_orbit(ci, c, k)
			return
		var e: float = t - reveal_t
		if ok:

			var fl: float = clampf(1.0 - e / 0.4, 0.0, 1.0)
			if fl > 0.0:
				_tex(ci, "glow", c, Vector2(900, 900), 0.0, Color(1.0, 0.95, 0.85, 0.55 * fl))
				_tex(ci, "flare", c, Vector2(1100, 120), 0.0, Color(col.lightened(0.6), fl))
			for b: Dictionary in bursts:
				var life: float = float(b["l"])
				if e > life:
					continue
				var q: float = e / life
				var pp: = c + Vector2.from_angle(float(b["a"])) * (40.0 + float(b["v"]) * e * (1.0 - q * 0.45)) + Vector2(0, 90.0 * e * e)
				var sz: float = float(b["s"]) * (1.0 - q * 0.6)
				_tex(ci, "spark", pp, Vector2(sz, sz), 0.0, Color(col.lightened(0.5), 1.0 - q))
		else:
			var fl2: float = clampf(1.0 - e / 0.3, 0.0, 1.0)
			if fl2 > 0.0:
				_tex(ci, "glow", c, Vector2(700, 700), 0.0, Color(0.9, 0.25, 0.2, 0.55 * fl2))


class CraftAltar:
	extends Control
	var hint: = ""
	var sub: = ""
	var _t: = 0.0
	var _acc: = 0.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		clip_contents = true

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		_t += delta
		_acc += delta
		if _acc >= 0.05:
			_acc = 0.0
			queue_redraw()

	func _draw() -> void :
		var w: float = size.x
		var h: float = size.y
		draw_style_box(UITheme.box(Color("0b111b"), Color(CR_STEEL, 0.28), 1, 6), Rect2(Vector2.ZERO, size))
		var c: = Vector2(w * 0.5, h * 0.43)

		for i in 16:
			draw_circle(c, 250.0 - i * 14.0, Color(0.22, 0.34, 0.55, 0.018 + i * 0.002), true, -1.0, true)

		draw_set_transform(c, 0.0, Vector2(1.0, 0.78))
		draw_arc(Vector2.ZERO, 232.0, 0, TAU, 96, Color(CR_STEEL, 0.1), 2.0, true)
		draw_arc(Vector2.ZERO, 214.0, 0, TAU, 96, Color(CR_STEEL, 0.16), 1.0, true)
		draw_arc(Vector2.ZERO, 168.0, 0, TAU, 96, Color(CR_STEEL, 0.09), 1.0, true)
		for i in 36:
			var a: float = _t * 0.05 + i * TAU / 36.0
			var d: = Vector2(cos(a), sin(a))
			var l: float = 14.0 if i % 3 == 0 else 7.0
			draw_line(d * 236.0, d * (236.0 + l), Color(Color("c9a65a"), 0.28 if i % 3 == 0 else 0.16), 2.0, true)
		for i in 18:
			var a2: float = - _t * 0.08 + i * TAU / 18.0
			var p: = Vector2(cos(a2), sin(a2)) * 191.0
			var gc: = Color(CR_STEEL, 0.22 + 0.12 * sin(_t * 1.3 + i))
			match i % 4:
				0:
					draw_line(p + Vector2(-4, -6), p + Vector2(4, 6), gc, 1.5, true)
					draw_line(p + Vector2(4, -6), p + Vector2(0, 0), gc, 1.5, true)
				1:
					draw_arc(p, 5.0, 0.4, TAU - 0.4, 10, gc, 1.5, true)
				2:

					draw_line(p + Vector2(0, -7), p + Vector2(0, 7), gc, 1.5, true)
					draw_line(p + Vector2(0, -7), p + Vector2(-5, -1), gc, 1.5, true)
					draw_line(p + Vector2(0, -7), p + Vector2(5, -1), gc, 1.5, true)
				_:
					draw_polyline(PackedVector2Array([p + Vector2(-5, 5), p + Vector2(0, -6), p + Vector2(5, 5)]), gc, 1.5, true)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

		for i in 10:
			var a3: float = _t * (0.15 + 0.03 * i) + i * 1.7
			var r3: float = 150.0 + 22.0 * sin(_t * 0.6 + i)
			var sp: = c + Vector2(cos(a3) * r3, sin(a3) * r3 * 0.7)
			var sc: float = 3.0 + (i % 3)
			UITheme.poly(self, PackedVector2Array([sp + Vector2(0, - sc), sp + Vector2(sc * 0.6, 0), sp + Vector2(0, sc), sp + Vector2( - sc * 0.6, 0)]), Color(0.8, 0.88, 1.0, 0.18 + 0.1 * sin(_t * 2.0 + i)))

		var r: float = 104.0
		var pulse: float = 0.5 + 0.5 * sin(_t * 2.2)
		for i in 6:
			var rr: float = r + 10.0 + i * 5.0
			draw_polyline(PackedVector2Array([c + Vector2(0, - rr), c + Vector2(rr, 0), c + Vector2(0, rr), c + Vector2( - rr, 0), c + Vector2(0, - rr)]), Color(0.75, 0.85, 1.0, (0.06 - i * 0.009) * (0.7 + 0.3 * pulse)), 3.0, true)
		UITheme.poly(self, PackedVector2Array([c + Vector2(0, - r), c + Vector2(r, 0), c + Vector2(0, r), c + Vector2( - r, 0)]), Color("101722"))
		UITheme.poly(self, PackedVector2Array([c + Vector2(0, - r + 18), c + Vector2(r - 18, 0), c + Vector2(0, r - 18), c + Vector2( - r + 18, 0)]), Color("070b12"))
		draw_polyline(PackedVector2Array([c + Vector2(0, - r), c + Vector2(r, 0), c + Vector2(0, r), c + Vector2( - r, 0), c + Vector2(0, - r)]), Color("c8d4e8"), 3.0, true)
		draw_polyline(PackedVector2Array([c + Vector2(0, - r + 9), c + Vector2(r - 9, 0), c + Vector2(0, r - 9), c + Vector2( - r + 9, 0), c + Vector2(0, - r + 9)]), Color(0.55, 0.62, 0.75, 0.8), 1.5, true)
		draw_line(c + Vector2( - r, 0), c + Vector2( - r * 0.5, - r * 0.5), Color(1, 1, 1, 0.35), 2.0, true)

		var card: = Rect2(c - Vector2(40, 54), Vector2(80, 108))
		for i in 5:
			draw_rect(card.grow(2.0 + i * 2.0), Color(1, 1, 1, (0.07 - i * 0.012) * (0.6 + 0.4 * pulse)), false, 2.0)
		draw_rect(card, Color("0a0f18"))
		draw_rect(card, Color(0.95, 0.97, 1.0, 0.85 + 0.15 * pulse), false, 3.0)
		draw_line(c + Vector2(-16, 0), c + Vector2(16, 0), Color(0.85, 0.88, 0.95), 3.0)
		draw_line(c + Vector2(0, -16), c + Vector2(0, 16), Color(0.85, 0.88, 0.95), 3.0)

		var ty: float = c.y + r + 34.0
		var fs: = 15
		var tw: float = UITheme.font_bold.get_string_size(hint, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		draw_rect(Rect2(c.x - tw * 0.5 - 14, ty - 18, tw + 28, 26), Color(0, 0, 0, 0.55))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(c.x - tw * 0.5, ty), hint, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color("e6ecf5"))
		var sw: float = UITheme.font_body.get_string_size(sub, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		UITheme.draw_fit(self, UITheme.font_body, Vector2(c.x - sw * 0.5, ty + 22), sub, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(CR_STEEL, 0.75))

		var by: float = h - 34.0
		var bw: float = 190.0
		UITheme.poly(self, PackedVector2Array([Vector2(c.x - bw, by - 34), Vector2(c.x + bw, by - 34), Vector2(c.x + bw - 26, by + 10), Vector2(c.x - bw + 26, by + 10)]), Color(0.42, 0.48, 0.6, 0.55))
		draw_polyline(PackedVector2Array([Vector2(c.x - bw, by - 34), Vector2(c.x + bw, by - 34), Vector2(c.x + bw - 26, by + 10), Vector2(c.x - bw + 26, by + 10), Vector2(c.x - bw, by - 34)]), Color(0.85, 0.9, 1.0, 0.7), 2.0, true)


class CraftSlotRow:
	extends Control
	signal pressed
	var text: = ""
	var tier: = -1
	var sel: = false
	var hot: = false
	var flash: = -1.0
	var flash_col: = Color("ffd36b")
	var _t: = 0.0
	var plain: = false
	var delta: = ""
	var delta_col: = Color.WHITE

	func set_plain(on: bool, d: String = "", dc: Color = Color.WHITE) -> void :
		if on != plain or d != delta or dc != delta_col:
			plain = on
			delta = d
			delta_col = dc
			mouse_filter = Control.MOUSE_FILTER_PASS if on else Control.MOUSE_FILTER_STOP
			mouse_default_cursor_shape = Control.CURSOR_ARROW if on else Control.CURSOR_POINTING_HAND
			queue_redraw()

	func _init() -> void :
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			hot = false
			queue_redraw())


	func _text_w() -> float:
		if not plain:
			return size.x - 92.0
		if delta == "":
			return size.x - 60.0
		var dw: float = UITheme.font_bold.get_string_size(delta, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x + 14.0
		return size.x - 52.0 - dw - 18.0

	func _gui_input(ev: InputEvent) -> void :
		if plain:
			return
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			pressed.emit()
			accept_event()

	func set_row(t: String, ti: int, s: bool) -> void :
		if t != text or ti != tier or s != sel:
			text = t
			tier = ti
			sel = s
			queue_redraw()

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		if tier == 0 or flash >= 0.0:
			_t += delta
			if flash >= 0.0:
				flash += delta
				if flash > 1.2:
					flash = -1.0
			queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		var filled: bool = tier >= 0
		var bg: = Color(0.09, 0.08, 0.075, 0.95) if filled else Color(0.038, 0.041, 0.053, 0.8)
		if hot and not plain:
			bg = bg.lightened(0.05)
		var edge: Color = Color("e9eef7") if sel else Color(UITheme.BORDER, 0.55 if filled else 0.35)
		draw_style_box(UITheme.box(bg, edge, 2 if sel else 1, 3), r)
		var tcol: = Color(str(TIER_COLS[clampi(tier, 0, 5)])) if tier > 0 else UITheme.GREATER
		if filled:
			draw_rect(Rect2(1, 1, 3, size.y - 2), Color(tcol, 0.9))

			var br: = Rect2(12, (size.y - 20) * 0.5, 30, 20)
			var k: float = 0.5 + 0.5 * sin(_t * 4.2)
			if tier == 0:
				draw_rect(br, Color(UITheme.GREATER, 0.18 + 0.25 * k))
				draw_rect(br, UITheme.GREATER.lerp(Color("ffd0c8"), 0.45 * k), false, 1.0)
			else:
				draw_rect(br, Color(tcol, 0.16))
				draw_rect(br, Color(tcol, 0.75), false, 1.0)
			var tt: = "T%d" % tier
			var tw: float = UITheme.font_bold.get_string_size(tt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(br.position.x + (br.size.x - tw) * 0.5, br.position.y + 15), tt, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, 
				UITheme.GREATER.lightened(0.2 + 0.3 * k) if tier == 0 else tcol.lightened(0.15))
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(52, size.y * 0.5 + 5), text, HORIZONTAL_ALIGNMENT_LEFT, _text_w(), 14, UITheme.TEXT)
		else:
			draw_rect(Rect2(12, (size.y - 20) * 0.5, 30, 20), Color(1, 1, 1, 0.05))
			draw_rect(Rect2(12, (size.y - 20) * 0.5, 30, 20), Color(1, 1, 1, 0.12), false, 1.0)
			UITheme.draw_fit(self, UITheme.font_body, Vector2(52, size.y * 0.5 + 5), text, HORIZONTAL_ALIGNMENT_LEFT, size.x - 92, 14, Color(UITheme.TEXT_DIM, 0.85))
		if plain:

			if delta != "":
				var df: Font = UITheme.font_bold
				var dw: float = df.get_string_size(delta, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x + 14.0
				var dr: = Rect2(size.x - dw - 8.0, (size.y - 22.0) * 0.5, dw, 22.0)
				draw_style_box(UITheme.box(Color(delta_col, 0.14), Color(delta_col, 0.7), 1, 4), dr)
				UITheme.draw_fit(self, df, Vector2(dr.position.x, dr.position.y + 16), delta, HORIZONTAL_ALIGNMENT_CENTER, dr.size.x, 13, delta_col.lightened(0.15))
			if flash >= 0.0:
				var f0: float = clampf(1.0 - flash / 1.2, 0.0, 1.0)
				draw_style_box(UITheme.box(Color(flash_col, 0.22 * f0), Color(flash_col, 0.9 * f0), 2, 3), r)
			return

		var cc: = Vector2(size.x - 20, size.y * 0.5)
		draw_circle(cc, 9.0, Color(0, 0, 0, 0.55), true, -1.0, true)
		draw_arc(cc, 9.0, 0, TAU, 24, Color(1, 1, 1, 0.25), 1.0, true)
		if sel:
			draw_circle(cc, 9.0, Color("2f7fd8"), true, -1.0, true)
			draw_arc(cc, 9.0, 0, TAU, 24, Color("cfe4ff"), 1.5, true)
			draw_polyline(PackedVector2Array([cc + Vector2(-4, 0), cc + Vector2(-1, 3), cc + Vector2(4, -3)]), Color.WHITE, 2.0, true)
		if flash >= 0.0:
			var f: float = clampf(1.0 - flash / 1.2, 0.0, 1.0)
			draw_style_box(UITheme.box(Color(flash_col, 0.22 * f), Color(flash_col, 0.9 * f), 2, 3), r)


class CraftAffixRow:
	extends Control
	var text: = ""
	var sub: = ""
	var badge: = ""
	var dim: = false
	var hot: = false
	var flash: = -1.0
	var pick: OptionButton

	func _init() -> void :
		mouse_entered.connect( func() -> void :
			hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			hot = false
			queue_redraw())

	func _process(delta: float) -> void :
		if flash >= 0.0 and is_visible_in_tree():
			flash += delta
			if flash > 1.4:
				flash = -1.0
			queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		var bg: = Color(0.16, 0.15, 0.14, 0.92) if not dim else Color(0.1, 0.095, 0.09, 0.8)
		if hot and not dim:
			bg = bg.lightened(0.05)
		draw_style_box(UITheme.box(bg, Color(UITheme.BORDER, 0.45), 1, 3), r)
		var a: float = 0.45 if dim else 1.0
		var ic: = Vector2(20, size.y * 0.5)
		draw_circle(ic, 9.0, Color(0.85, 0.85, 0.82, 0.8 * a), true, -1.0, true)
		UITheme.draw_fit(self, UITheme.font_bold, ic + Vector2(-2, 5), "i", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(0.12, 0.11, 0.1, a))
		if sub != "":
			UITheme.draw_fit(self, UITheme.font_body, Vector2(38, size.y * 0.5 - 3), text, HORIZONTAL_ALIGNMENT_LEFT, size.x - 130, 14, Color(UITheme.TEXT, a))
			UITheme.draw_fit(self, UITheme.font_body, Vector2(38, size.y * 0.5 + 14), sub, HORIZONTAL_ALIGNMENT_LEFT, size.x - 130, 12, Color(UITheme.TEXT_DIM, a))
		else:
			UITheme.draw_fit(self, UITheme.font_body, Vector2(38, size.y * 0.5 + 5), text, HORIZONTAL_ALIGNMENT_LEFT, size.x - 130, 14, Color(UITheme.TEXT, a))
		if badge != "" and (pick == null or not pick.visible):
			var col: = Color("b78cff")
			var br: = Rect2(size.x - 46, (size.y - 20) * 0.5, 34, 20)
			draw_rect(br, Color(col, 0.22 * a))
			draw_rect(br, Color(col, 0.85 * a), false, 1.0)
			var tw: float = UITheme.font_bold.get_string_size(badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(br.position.x + (br.size.x - tw) * 0.5, br.position.y + 15), badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(col.lightened(0.35), a))
		if flash >= 0.0:
			var f: float = clampf(1.0 - flash / 1.4, 0.0, 1.0)
			draw_style_box(UITheme.box(Color(UITheme.GOLD, 0.2 * f), Color(UITheme.GOLD, 0.9 * f), 2, 3), r)


class CraftSwitch:
	extends Control
	signal toggled(on: bool)
	var on: = false
	var hot: = false

	func _init() -> void :
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			hot = false
			queue_redraw())

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			on = not on
			queue_redraw()
			toggled.emit(on)
			accept_event()

	func _draw() -> void :
		var r: = Rect2(0, 0, 46, 22)
		draw_style_box(UITheme.box(Color("1d6b3a") if on else Color(0.06, 0.06, 0.06, 0.9), Color("5fd08a") if on else Color(1, 1, 1, 0.25 if hot else 0.15), 1, 11), r)
		var kx: float = 34.0 if on else 12.0
		draw_circle(Vector2(kx, 11), 8.0, Color("e8ece8") if on else Color("8a8f8a"), true, -1.0, true)


class CraftCost:
	extends Control
	var entries: Array = []
	var title: = ""

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_PASS

	func set_entries(t: String, e: Array) -> void :
		title = t
		entries = e
		var tip: = ""
		for x: Array in e:
			tip += ("\n" if tip != "" else "") + str(x[3])
		tooltip_text = tip
		queue_redraw()

	func _draw() -> void :
		draw_style_box(UITheme.box(Color(0, 0, 0, 0.25), Color(UITheme.BORDER, 0.5), 1, 3), Rect2(Vector2.ZERO, size))
		var tw: float = UITheme.font_bold.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		UITheme.draw_fit(self, UITheme.font_bold, Vector2((size.x - tw) * 0.5, 18), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.TEXT_DIM)
		var n: int = entries.size()
		var ew: = 150.0
		var x0: float = (size.x - n * ew - (n - 1) * 16.0) * 0.5
		for i in n:
			var e: Array = entries[i]
			var x: float = x0 + i * (ew + 16.0)
			var y: float = 26.0
			draw_rect(Rect2(x, y, ew, 26), Color(0, 0, 0, 0.35))
			var tex: Texture2D = Art.tex(str(e[0]))
			if tex != null:
				draw_texture_rect(tex, Rect2(x + 2, y - 2, 30, 30), false)
			var ok: bool = int(e[1]) >= int(e[2])
			var txt: = "%s / %s" % [L.num(int(e[1])), L.num(int(e[2]))]
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(x + 42, y + 19), txt, HORIZONTAL_ALIGNMENT_LEFT, ew - 46, 15, UITheme.TEXT if ok else Color("ff7a6a"))


var _cr: = {}
var _cr_sel: = {"g": "", "i": -1}
var _cr_for: = -1
var _cr_tab: = "craft"
const CR_TABS: Array[String] = ["craft", "upgrade", "t0", "tools"]
var _ritual: ForgeRitual
var _up: Dictionary = {}
var _cr_auto: = false
var _cr_targets: = {}
var _cr_running: = false
var _cr_rolls: = 0
var _cr_note: = ""
var _cr_note_col: = Color.WHITE
var _cr_flash: = ""
var _tl_before: = {}
var _tl_diff: = {}
var _cr_sig: = ""
var _cr_step_ok: = false
var _cr_pick_slots: Array = []
var _cr_filter: = "all"


func _cr_cls() -> String:

	return Items._reforge_cls(_smith_item() if _smith_item() != null else {}, str(sim.st["hero"]["cls"]))


func _cr_btn(text: String, gold: bool) -> Button:
	var b: = Button.new()
	b.text = text
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_override("font", UITheme.font_title)
	b.add_theme_font_size_override("font_size", 16)
	var base: = Color("242a3d") if gold else Color("181a21")
	for sn: String in ["normal", "hover", "pressed", "disabled"]:
		var bg: Color = base.lightened(0.08) if sn == "hover" else (base.darkened(0.2) if sn == "pressed" else (Color(0.08, 0.075, 0.07, 0.9) if sn == "disabled" else base))
		b.add_theme_stylebox_override(sn, UITheme.box(bg, Color(UITheme.GOLD, 0.25 if sn == "disabled" else (0.95 if sn == "hover" else 0.6)), 1, 4))
	b.add_theme_color_override("font_color", Color("f3e6c8"))
	b.add_theme_color_override("font_hover_color", UITheme.GOLD)
	b.add_theme_color_override("font_disabled_color", Color(UITheme.TEXT_DIM, 0.6))
	return b


func _build_smith() -> void :
	var p: = _page("smith")

	var altar: = CraftAltar.new()
	altar.size = Vector2(CR_SPLIT, CR_H)
	p.add_child(altar)
	var pick_panel: = Control.new()
	pick_panel.position = Vector2(CR_SPLIT + 10, 0)
	pick_panel.size = Vector2(CR_W - CR_SPLIT - 10, CR_H)
	p.add_child(pick_panel)
	var pick_bg: = Panel.new()
	pick_bg.add_theme_stylebox_override("panel", UITheme.box(Color(0.07, 0.065, 0.06, 0.9), Color(UITheme.BORDER, 0.5), 1, 6))
	pick_bg.size = pick_panel.size
	pick_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pick_panel.add_child(pick_bg)
	var pick_t: = UITheme.label("", 16, Color("e3dccb"))
	pick_t.position = Vector2(14, 10)
	pick_t.size = Vector2(pick_panel.size.x - 28, 22)
	pick_panel.add_child(pick_t)

	var cr_filter: = SlotFilter.new()
	cr_filter.tint = CR_EMBER
	cr_filter.setup(["all"] + Array(Defs.WEAPON_TYPES) + ["helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring"], 7, Vector2(36, 36))
	cr_filter.position = Vector2(roundf((pick_panel.size.x - cr_filter.size.x) * 0.5), 38)
	cr_filter.cur = _cr_filter
	cr_filter.changed.connect( func(k: String) -> void :
		_cr_filter = k
		refresh())
	pick_panel.add_child(cr_filter)
	var scroll: = ScrollContainer.new()
	scroll.position = Vector2(10, 38 + cr_filter.size.y + 8)
	scroll.size = Vector2(pick_panel.size.x - 16, CR_H - scroll.position.y - 10)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	pick_panel.add_child(scroll)
	var grid: = GridContainer.new()
	grid.columns = 4
	grid.add_theme_constant_override("h_separation", 8)
	grid.add_theme_constant_override("v_separation", 8)
	scroll.add_child(grid)
	var none_l: = UITheme.label("", 13, UITheme.TEXT_DIM)
	none_l.position = Vector2(14, 38 + cr_filter.size.y + 14)
	none_l.size = Vector2(pick_panel.size.x - 28, 40)
	none_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	pick_panel.add_child(none_l)


	var detail: = Control.new()
	detail.size = Vector2(CR_W, CR_H)
	p.add_child(detail)
	var lbg: = Panel.new()
	lbg.add_theme_stylebox_override("panel", UITheme.box(Color(0.06, 0.07, 0.09, 0.92), Color(CR_STEEL, 0.25), 1, 6))
	lbg.position = Vector2(0, 0)
	lbg.size = Vector2(CR_LEFT, CR_H)
	lbg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	detail.add_child(lbg)
	var icon: = ItemSlot.new(64)
	icon.position = Vector2(14, 12)
	icon.ctx = "smith"
	_wire_hover(icon)
	detail.add_child(icon)
	var change: = Button.new()
	change.position = Vector2(62, 54)
	change.size = Vector2(26, 26)
	change.focus_mode = Control.FOCUS_NONE
	change.tooltip_text = ""
	change.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	for sn: String in ["normal", "hover", "pressed"]:
		change.add_theme_stylebox_override(sn, UITheme.box(Color(0.05, 0.05, 0.06, 0.95), Color(1, 1, 1, 0.9 if sn == "hover" else 0.55), 1, 13))
	change.draw.connect( func() -> void :
		var c: = change.size * 0.5
		var col: Color = UITheme.GOLD if change.is_hovered() else Color(0.92, 0.94, 0.98)
		change.draw_arc(c, 7.0, - PI * 0.35, PI * 1.45, 18, col, 2.0, true)
		var tip: = c + Vector2.from_angle( - PI * 0.35) * 7.0
		UITheme.poly(change, PackedVector2Array([tip + Vector2(-4, -3), tip + Vector2(4, -2), tip + Vector2(0, 4)]), col))
	change.pressed.connect( func() -> void :
		_cr_stop("")
		_smith_id = -1
		Sfx.play("click")
		refresh())
	detail.add_child(change)
	var name_l: = UITheme.label("", 17, UITheme.TEXT, true)
	name_l.position = Vector2(94, 12)
	name_l.size = Vector2(CR_LEFT - 104, 24)
	name_l.clip_text = true
	detail.add_child(name_l)
	var ilvl_l: = UITheme.label("", 12, Color("c9d2e2"))
	ilvl_l.position = Vector2(94, 38)
	ilvl_l.size = Vector2(CR_LEFT - 104, 18)
	detail.add_child(ilvl_l)
	var reach_l: = UITheme.label("", 12, CR_EMBER.lightened(0.15))
	reach_l.position = Vector2(94, 56)
	reach_l.size = Vector2(CR_LEFT - 104, 18)
	reach_l.clip_text = true
	detail.add_child(reach_l)
	var p_head: = UITheme.label("", 15, Color("e3dccb"), true)
	p_head.position = Vector2(14, 92)
	detail.add_child(p_head)
	var rows: Array = []
	for i in ForgeData.PREFIX_MAX + ForgeData.SUFFIX_MAX:
		var row: = CraftSlotRow.new()
		var y: float = 118.0 + i * (CR_ROW_H + 4.0) + (30.0 if i >= ForgeData.PREFIX_MAX else 0.0)
		row.position = Vector2(12, y)
		row.size = Vector2(CR_LEFT - 24, CR_ROW_H)
		row.pressed.connect(_cr_pick_row.bind(i))
		detail.add_child(row)
		rows.append(row)
	var s_head: = UITheme.label("", 15, Color("e3dccb"), true)
	s_head.position = Vector2(14, 118.0 + ForgeData.PREFIX_MAX * (CR_ROW_H + 4.0) + 4.0)
	detail.add_child(s_head)
	var note: = RichTextLabel.new()
	note.bbcode_enabled = true
	note.scroll_active = false
	note.fit_content = true
	note.mouse_filter = Control.MOUSE_FILTER_IGNORE
	note.add_theme_font_size_override("normal_font_size", 13)
	note.position = Vector2(14, 118.0 + 7 * (CR_ROW_H + 4.0) + 38.0)
	note.size = Vector2(CR_LEFT - 28, 60)
	detail.add_child(note)
	var show: = ItemShowcase.new()
	show.position = Vector2(0, 88)
	show.size = Vector2(CR_LEFT, CR_H - 88)
	show.visible = false
	detail.add_child(show)


	var tabs: Array = []
	for ti in CR_TABS.size():
		var tid: String = CR_TABS[ti]
		var tb: = CraftTab.new()
		tb.accent = Color(CRAFT_TAB_COLS[ti])
		tb.position = Vector2(CR_RX + ti * 136, 2)
		tb.size = Vector2(133, 38)
		tb.pressed.connect( func() -> void :
			if _cr_running or (_ritual != null and _ritual.busy):
				return
			_cr_tab = tid
			Sfx.play("click")
			refresh())
		detail.add_child(tb)
		tabs.append(tb)
	var box: = Panel.new()
	box.add_theme_stylebox_override("panel", UITheme.box(Color(0.06, 0.07, 0.09, 0.85), Color(CR_STEEL, 0.35), 1, 4))
	box.position = Vector2(CR_RX, 42)
	box.size = Vector2(CR_W - CR_RX, 396)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	detail.add_child(box)
	var what: = UITheme.label("", 15, Color("d6dbe4"))
	what.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	what.position = Vector2(CR_RX, 52)
	what.size = Vector2(CR_W - CR_RX, 20)
	detail.add_child(what)
	var col_l: = UITheme.label("", 14, Color("b9c0cc"))
	col_l.position = Vector2(CR_RX + 14, 78)
	detail.add_child(col_l)
	var col_r: = UITheme.label("", 14, Color("b9c0cc"))
	col_r.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	col_r.position = Vector2(CR_W - 214, 78)
	col_r.size = Vector2(200, 20)
	detail.add_child(col_r)
	var list_sc: = ScrollContainer.new()
	list_sc.position = Vector2(CR_RX + 10, 102)
	list_sc.size = Vector2(CR_W - CR_RX - 16, CR_LIST_H)
	list_sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	detail.add_child(list_sc)
	var list: = VBoxContainer.new()
	list.add_theme_constant_override("separation", 4)
	list.custom_minimum_size = Vector2(CR_W - CR_RX - 30, 0)
	list_sc.add_child(list)
	var t0_box: = Control.new()
	t0_box.position = Vector2(CR_RX + 24, 86)
	t0_box.size = Vector2(CR_W - CR_RX - 48, 340)
	detail.add_child(t0_box)
	var t0_title: = UITheme.label("", 18, UITheme.GREATER.lightened(0.2), true)
	t0_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	t0_title.size = Vector2(t0_box.size.x, 26)
	t0_box.add_child(t0_title)
	var t0_text: = UITheme.label("", 13, UITheme.TEXT_DIM)
	t0_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	t0_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	t0_text.position = Vector2(10, 34)
	t0_text.size = Vector2(t0_box.size.x - 20, 70)
	t0_box.add_child(t0_text)
	var t0_val: = CraftSlotRow.new()
	t0_val.mouse_filter = Control.MOUSE_FILTER_IGNORE
	t0_val.position = Vector2(40, 130)
	t0_val.size = Vector2(t0_box.size.x - 80, 42)
	t0_box.add_child(t0_val)
	var t0_arrow: = UITheme.label("", 16, UITheme.GREATER.lightened(0.3), true)
	t0_arrow.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	t0_arrow.position = Vector2(0, 186)
	t0_arrow.size = Vector2(t0_box.size.x, 24)
	t0_box.add_child(t0_arrow)
	var t0_count: = UITheme.label("", 13, UITheme.TEXT_DIM)
	t0_count.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	t0_count.position = Vector2(0, 224)
	t0_count.size = Vector2(t0_box.size.x, 20)
	t0_box.add_child(t0_count)


	var tl_box: = Control.new()
	tl_box.position = Vector2(CR_RX + 14, 52)
	tl_box.size = Vector2(CR_W - CR_RX - 28, 380)
	detail.add_child(tl_box)
	var tl_head: = UITheme.label("", 13, UITheme.TEXT_DIM)
	tl_head.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	tl_head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tl_head.size = Vector2(tl_box.size.x, 38)
	tl_box.add_child(tl_head)
	var tl_rows: Dictionary = {}
	for ti in Defs.TOOLS.size():
		var tid2: String = Defs.TOOLS[ti]
		var tcol: Color = Color(TOOL_COLS[ti])
		var card: = Panel.new()
		card.position = Vector2(0, 46 + ti * 112)
		card.size = Vector2(tl_box.size.x, 104)
		card.add_theme_stylebox_override("panel", UITheme.box(Color(0.05, 0.05, 0.07, 0.9), Color(tcol, 0.45), 1, 5))
		tl_box.add_child(card)
		var ic: = TextureRect.new()
		ic.texture = Art.tex("icons/ui/mat_" + tid2)
		ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		ic.position = Vector2(10, 12)
		ic.size = Vector2(52, 52)
		card.add_child(ic)
		var have: = UITheme.label("", 12, UITheme.TEXT_DIM)
		have.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		have.position = Vector2(0, 70)
		have.size = Vector2(72, 18)
		card.add_child(have)
		var nm: = UITheme.label("", 15, tcol.lightened(0.25), true)
		nm.position = Vector2(80, 8)
		nm.size = Vector2(card.size.x - 80 - 150, 20)
		card.add_child(nm)
		var ds: = UITheme.label("", 12, Color("b9c0cc"))
		ds.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		ds.position = Vector2(80, 30)
		ds.size = Vector2(card.size.x - 80 - 150, 66)
		card.add_child(ds)
		var use: = _cr_btn("", true)
		use.position = Vector2(card.size.x - 140, 16)
		use.size = Vector2(128, 40)
		use.pressed.connect(_cr_tool.bind(tid2))
		card.add_child(use)
		var why: = UITheme.label("", 11, UITheme.BAD)
		why.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		why.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		why.position = Vector2(card.size.x - 148, 60)
		why.size = Vector2(144, 42)
		why.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		card.add_child(why)
		tl_rows[tid2] = {"name": nm, "desc": ds, "have": have, "use": use, "why": why}

	var tl_res: = Panel.new()
	tl_res.position = Vector2(0, 46 + Defs.TOOLS.size() * 112 + 6)
	tl_res.size = Vector2(tl_box.size.x, 66)
	tl_res.add_theme_stylebox_override("panel", UITheme.box(Color(0.05, 0.06, 0.08, 0.9), Color(TOOL_COLS[0], 0.35), 1, 5))
	tl_res.visible = false
	tl_box.add_child(tl_res)
	var tl_res_t: = UITheme.label("", 13, Color(TOOL_COLS[0]).lightened(0.3), true)
	tl_res_t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tl_res_t.position = Vector2(0, 8)
	tl_res_t.size = Vector2(tl_res.size.x, 20)
	tl_res.add_child(tl_res_t)
	var tl_res_v: = RichTextLabel.new()
	tl_res_v.bbcode_enabled = true
	tl_res_v.scroll_active = false
	tl_res_v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tl_res_v.position = Vector2(0, 34)
	tl_res_v.size = Vector2(tl_res.size.x, 24)
	tl_res_v.add_theme_font_override("normal_font", UITheme.font_bold)
	tl_res_v.add_theme_font_size_override("normal_font_size", 14)
	tl_res.add_child(tl_res_v)


	var up_box: = Control.new()
	up_box.position = Vector2(CR_RX + 14, 50)
	up_box.size = Vector2(CR_W - CR_RX - 28, 380)
	detail.add_child(up_box)
	var up_lvl: = UITheme.label("", 30, Color("ffc24a"), true)
	up_lvl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	up_lvl.position = Vector2(0, 8)
	up_lvl.size = Vector2(up_box.size.x, 40)
	up_box.add_child(up_lvl)
	var up_pips: = UpgradePips.new()
	up_pips.position = Vector2((up_box.size.x - 12 * 30) * 0.5, 54)
	up_pips.size = Vector2(12 * 30, 22)
	up_box.add_child(up_pips)
	var up_text: = UITheme.label("", 13, UITheme.TEXT_DIM)
	up_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	up_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	up_text.position = Vector2(10, 84)
	up_text.size = Vector2(up_box.size.x - 20, 40)
	up_box.add_child(up_text)
	var up_list: = RichTextLabel.new()
	up_list.bbcode_enabled = true
	up_list.scroll_active = false
	up_list.mouse_filter = Control.MOUSE_FILTER_IGNORE
	up_list.add_theme_font_size_override("normal_font_size", 14)
	up_list.add_theme_font_size_override("bold_font_size", 14)
	up_list.position = Vector2(30, 132)
	up_list.size = Vector2(up_box.size.x - 60, 240)
	up_box.add_child(up_list)

	var cost: = CraftCost.new()
	cost.position = Vector2(CR_RX + 60, 436)
	cost.size = Vector2(CR_W - CR_RX - 120, 56)
	detail.add_child(cost)
	var rate: = UITheme.label("", 14, Color("b9c0cc"))
	rate.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	rate.position = Vector2(CR_RX, 493)
	rate.size = Vector2(CR_W - CR_RX, 18)
	detail.add_child(rate)
	var sw: = CraftSwitch.new()
	sw.position = Vector2(CR_RX + 14, 520)
	sw.size = Vector2(46, 22)
	sw.toggled.connect( func(on: bool) -> void :
		if _cr_running:
			sw.on = true
			return
		_cr_auto = on
		Sfx.play("click")
		refresh())
	detail.add_child(sw)
	var sw_l: = UITheme.label("", 14, Color("6fc7ff"))
	sw_l.position = Vector2(CR_RX + 66, 521)
	detail.add_child(sw_l)
	var go: = _cr_btn("", true)
	go.position = Vector2(CR_W - 270, 516)
	go.size = Vector2(256, 40)
	go.pressed.connect(_cr_go)
	detail.add_child(go)
	_ritual = ForgeRitual.new()
	_ritual.size = Vector2(CR_W, CR_H)
	_ritual.finished.connect( func() -> void :
		_better_sig = ""
		_detail_sig = ""
		_cr_sig = ""
		refresh())
	p.add_child(_ritual)

	_smith = {"altar": altar, "pick_panel": pick_panel, "pick_t": pick_t, "grid": grid, "filter": cr_filter, "scroll": scroll, "none_l": none_l, "detail": detail, 
		"icon": icon, "name": name_l, "ilvl": ilvl_l, "reach": reach_l, "p_head": p_head, "s_head": s_head, "rows": rows, "note": note, 
		"tabs": tabs, "what": what, "col_l": col_l, "col_r": col_r, "list_sc": list_sc, "list": list, "t0_box": t0_box, "t0_title": t0_title, 
		"t0_text": t0_text, "t0_val": t0_val, "t0_arrow": t0_arrow, "t0_count": t0_count, "cost": cost, "rate": rate, "sw": sw, "sw_l": sw_l, "go": go, 
		"tl_box": tl_box, "tl_head": tl_head, "tl_rows": tl_rows, "tl_res": tl_res, "tl_res_t": tl_res_t, "tl_res_v": tl_res_v, 
		"show": show, "up_box": up_box, "up_lvl": up_lvl, "up_pips": up_pips, "up_text": up_text, "up_list": up_list, 
		"aff_rows": []}


func _smith_item() -> Variant:
	if sim == null or _smith_id < 0:
		return null
	return sim.find_item(_smith_id)


func smith_place_selected() -> void :
	var it: Variant = _selected_item()
	if it != null and _smith_item() == null and Items.bench_item_error(it) == "":
		_smith_id = int(it["id"])
		_smith_msg = ""
		_cr_for = -1
		refresh()


func _on_smith_clicked(s: ItemSlot, button: int, _double: bool) -> void :
	if s.item == null or button != MOUSE_BUTTON_LEFT:
		return
	var err: String = Items.bench_item_error(s.item)
	if err != "":
		Sfx.play("error")
		show_error(err)
		return
	_smith_id = int(s.item["id"])
	_smith_msg = ""
	_cr_for = -1
	Sfx.play("equip")
	refresh()



func _cr_keys(it: Dictionary, g: String) -> Array:
	return Items.primary_keys(it) if g == "p" else Items.secondary_keys(it)


func _cr_pick_row(i: int) -> void :
	if _cr_running:
		return
	var g: String = "p" if i < ForgeData.PREFIX_MAX else "s"
	_cr_sel = {"g": g, "i": i if g == "p" else i - ForgeData.PREFIX_MAX}
	_cr_note = ""
	Sfx.play("click")
	refresh()



func _cr_op(it: Dictionary) -> Array:
	var g: String = str(_cr_sel["g"])
	var i: int = int(_cr_sel["i"])
	if g == "" or i < 0:
		return ["", ""]
	var keys: Array = _cr_keys(it, g)
	if i < keys.size():
		return ["t0" if _cr_tab == "t0" else "reroll", str(keys[i])]
	if _cr_tab == "t0":
		return ["t0", ""]
	return ["add_p" if g == "p" else "add_s", ""]


func _cr_range_text(it: Dictionary, pk: String, best: int) -> String:
	var cls: String = _cr_cls()
	var lo: int = Items.value_at(pk, int(it["ilvl"]), int(it["rar"]), int(ForgeData.TIER_BANDS[ForgeData.TIERS][0]), int(it.get("q", 0)), int(it.get("ix", 0))) if pk != "potions" else 1
	var hi: int = Items.value_at(pk, int(it["ilvl"]), int(it["rar"]), int(ForgeData.TIER_BANDS[best][1]), int(it.get("q", 0)), int(it.get("ix", 0))) if pk != "potions" else 1
	var key: String = Items._stat_key(pk, cls)
	var bp: bool = pk == "edmg" or key.ends_with("_bp")
	var rng_t: String = "(%s-%s)" % [L.pct(lo) if bp else str(lo), L.pct(hi) if bp else str(hi)]
	if pk == "edmg":

		var dts: PackedStringArray = []
		for t: String in Items.craft_dmg_types(_smith_item() if _smith_item() != null else {}, str(sim.st["hero"]["cls"])):
			dts.append(L.t("dt_" + t))
		return L.t("cr_edmg2", [rng_t.trim_prefix("(").trim_suffix(")"), " / ".join(dts)])
	if pk == "potions":
		return L.stat_line("potions", 1)
	var txt: String = L.t("a_" + key, [rng_t])
	return txt if txt.begins_with("+") or txt.begins_with("-") else "+" + txt


func _cr_tier_tip(it: Dictionary, pk: String, best: int) -> String:
	var cls: String = _cr_cls()
	var key: String = Items._stat_key(pk, cls)
	var bp: bool = pk == "edmg" or key.ends_with("_bp")
	var lines: Array = []
	var odds: Array = ForgeData.craft_odds(best)
	for o: Array in odds:
		var t: int = int(o[0])
		var b: Array = ForgeData.TIER_BANDS[t]
		var lo: int = Items.value_at(pk, int(it["ilvl"]), int(it["rar"]), int(b[0]), int(it.get("q", 0)), int(it.get("ix", 0))) if pk != "potions" else 1
		var hi: int = Items.value_at(pk, int(it["ilvl"]), int(it["rar"]), int(b[1]), int(it.get("q", 0)), int(it.get("ix", 0))) if pk != "potions" else 1
		lines.append("T%d   %s – %s   (%s %%)" % [t, L.pct(lo) if bp else str(lo), L.pct(hi) if bp else str(hi), String.num(float(o[1]), 1)])
	return "\n".join(lines)


func _refresh_smith() -> void :
	var it: Variant = _smith_item()
	if it != null and Items.bench_item_error(it) != "":
		it = null
	if it == null:
		_smith_id = -1
		_cr_stop("")
	var n: = _smith
	var pick_view: bool = it == null
	n["altar"].visible = pick_view
	n["pick_panel"].visible = pick_view
	n["detail"].visible = not pick_view
	if pick_view:
		_cr_refresh_pick()
	else:
		_cr_refresh_detail(it)


func _cr_refresh_pick() -> void :
	var n: = _smith
	var h: Dictionary = sim.st["hero"]
	n["altar"].hint = L.t("cr_altar_hint")
	n["altar"].sub = L.t("cr_altar_sub")
	n["pick_t"].text = L.t("cr_pick_title")
	var gear: Array = []
	for slot: String in Defs.EQUIP_SLOTS:
		var e: Variant = h["equip"].get(slot)
		if e != null:
			gear.append(e)
	for item: Dictionary in sim.st["inv"]:
		if Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")):
			gear.append(item)

	var flt: SlotFilter = n["filter"]
	var counts: = {"all": gear.size()}
	for g0: Dictionary in gear:
		var sk: String = str(g0.get("slot", "")).trim_suffix("2")
		if sk == "weapon":
			sk = str(g0.get("wtype", ""))
		counts[sk] = int(counts.get(sk, 0)) + 1
	flt.set_counts(counts)
	flt.cur = _cr_filter
	flt.queue_redraw()
	var all_n: int = gear.size()
	if _cr_filter != "all":
		gear = gear.filter( func(x: Dictionary) -> bool: return MenuPanel.slot_match(x, _cr_filter))
	var grid: GridContainer = n["grid"]
	while _cr_pick_slots.size() < gear.size():
		var s: = ItemSlot.new(62)
		s.ctx = "smith"
		_wire_hover(s)
		s.clicked.connect(_on_smith_clicked)
		grid.add_child(s)
		_cr_pick_slots.append(s)
	for i in _cr_pick_slots.size():
		var s2: ItemSlot = _cr_pick_slots[i]
		s2.visible = i < gear.size()
		if i < gear.size():
			var g: Dictionary = gear[i]
			var bad: bool = Items.bench_item_error(g) != ""
			s2.set_item(g, false, false, false, "E" if i < gear.size() and _is_worn(g) else "")
			s2.set_dim(bad)
	n["none_l"].visible = gear.is_empty()
	n["none_l"].text = L.t("cr_filter_none", [MenuPanel.slot_name(_cr_filter)]) if all_n > 0 else L.t("cr_cant")


func _is_worn(item: Dictionary) -> bool:
	for slot: String in Defs.EQUIP_SLOTS:
		var e: Variant = sim.st["hero"]["equip"].get(slot)
		if e != null and int(e["id"]) == int(item["id"]):
			return true
	return false


func _cr_refresh_detail(it: Dictionary) -> void :
	var n: = _smith
	var cls: String = _cr_cls()
	var best: int = ForgeData.craft_best(it)

	var primal: bool = ForgeData.is_shiny(it) and int(it["rar"]) == Defs.Rarity.RARE
	if _cr_tab == "t0" and not primal:
		_cr_tab = "craft"
	var prim: Array = Items.primary_keys(it)
	var sec: Array = Items.secondary_keys(it)
	if _cr_for != int(it["id"]):
		_cr_for = int(it["id"])
		_cr_note = ""
		_cr_flash = ""
		_tl_diff = {}
		if int(_tl_before.get("id", -1)) != int(it["id"]):
			_tl_before = {}
		if prim.size() < ForgeData.PREFIX_MAX:
			_cr_sel = {"g": "p", "i": prim.size()}
		elif sec.size() < ForgeData.SUFFIX_MAX:
			_cr_sel = {"g": "s", "i": sec.size()}
		else:
			_cr_sel = {"g": "p", "i": 0}
	if _cr_tab == "t0" and not _cr_running:

		var cur_k: String = str(_cr_op(it)[1])
		if cur_k == "" or ForgeData.tier(it, cur_k) != 1:
			var found: = false
			for gg: String in ["p", "s"]:
				var ks: Array = prim if gg == "p" else sec
				for ii in ks.size():
					if not found and ForgeData.tier(it, str(ks[ii])) == 1:
						_cr_sel = {"g": gg, "i": ii}
						found = true

	n["icon"].set_item(it, false)
	n["name"].text = L.item_name(it)
	n["name"].add_theme_color_override("font_color", UITheme.item_color(it))
	n["ilvl"].text = ("KON  ·  " + L.t("slot_" + str(it["slot"]).trim_suffix("2"))) if Items.is_kon(it) else L.t("cr_ilvl_slot", [Items.item_level(it), L.t("slot_" + str(it["slot"]).trim_suffix("2"))])
	var cost0: Dictionary = ForgeData.craft_cost(it)
	var parts0: Array = []
	for cur0: String in cost0:
		parts0.append("%d %s" % [int(cost0[cur0]), L.t("mat_" + cur0)])
	n["reach"].text = "T%d  ·  %s" % [best, "  ·  ".join(parts0)]
	n["reach"].tooltip_text = L.t("cr_odds", ["  ".join(ForgeData.craft_odds(best).map( func(o: Array) -> String: return "T%d %s%%" % [int(o[0]), String.num(float(o[1]), 1)]))])
	n["reach"].mouse_filter = Control.MOUSE_FILTER_PASS
	n["p_head"].text = L.t("cr_prefix", [prim.size(), ForgeData.PREFIX_MAX])
	n["s_head"].text = L.t("cr_suffix", [sec.size(), ForgeData.SUFFIX_MAX])
	var rows: Array = n["rows"]
	for i in rows.size():
		var g: String = "p" if i < ForgeData.PREFIX_MAX else "s"
		var gi: int = i if g == "p" else i - ForgeData.PREFIX_MAX
		var keys: Array = prim if g == "p" else sec
		var row: CraftSlotRow = rows[i]
		var on: bool = str(_cr_sel["g"]) == g and int(_cr_sel["i"]) == gi
		if gi < keys.size():
			var k: String = str(keys[gi])
			row.set_row(L.stat_line(k, Items.stat_of(it, k)), ForgeData.tier(it, k), on and _cr_tab != "tools")
			if _cr_tab == "tools":
				var dv: int = int(_tl_diff.get(k, 0))
				row.set_plain(true, _tl_delta_text(k, Items.stat_of(it, k), dv) if dv != 0 else (L.t("tool_row_same") if _tl_diff.has(k) else ""), UITheme.GREEN if dv > 0 else (UITheme.BAD if dv < 0 else Color("9aa4b4")))
				row.tooltip_text = L.t("tool_res_was", [L.stat_line(k, Items.stat_of(it, k) - dv)]) if _tl_diff.has(k) else ""
			else:
				row.set_plain(false)
				row.tooltip_text = ""
			if k == _cr_flash and row.flash < 0.0 and _cr_flash != "":
				row.flash_col = UITheme.GREATER if Items.is_greater(it, k) else UITheme.GOLD
				row.flash = 0.0
		else:
			row.set_row(L.t("cr_empty"), -1, on and _cr_tab != "tools")
			row.set_plain(_cr_tab == "tools")
		row.set_process(true)
	_cr_flash = ""

	n["tabs"][0].text = L.t("cr_tab_craft")
	n["tabs"][1].text = L.t("cr_tab_up")
	n["tabs"][2].text = L.t("cr_tab_t0")
	n["tabs"][2].disabled = not primal
	n["tabs"][2].tooltip_text = "" if primal else L.t("cr_t0_only")
	n["tabs"][3].text = L.t("cr_tab_tools")
	for ti in CR_TABS.size():
		var tb: Button = n["tabs"][ti]
		tb.active = _cr_tab == CR_TABS[ti]
		tb.queue_redraw()
	var opk: Array = _cr_op(it)
	var op: String = str(opk[0])
	var key: String = str(opk[1])
	var err: String = Items.craft_error(it, op, key, str(sim.st["hero"]["cls"])) if op != "" else "forge_pick"
	var cost: Dictionary = ForgeData.craft_cost(it, op)
	var craft_tab: bool = _cr_tab == "craft"
	var tools_tab: bool = _cr_tab == "tools"
	var up_tab: bool = _cr_tab == "upgrade"
	n["up_box"].visible = up_tab

	var whole: bool = up_tab
	n["show"].visible = whole
	for wn: Control in [n["p_head"], n["s_head"], n["note"]]:
		wn.visible = not whole
	n["note"].visible = not whole and not tools_tab
	for wr: Control in n["rows"]:
		wr.visible = not whole
	if whole:
		n["show"].show_item(it, L.t("cr_up_whole"), Color("ffc24a"))
	if up_tab:
		err = Items.upgrade_error(it)
		cost = {} if err == "max_level" else {ForgeData.FLAME_TAZ: Items.upgrade_cost(it)}
		_cr_refresh_up(it, err)
	n["list_sc"].visible = craft_tab
	n["col_l"].visible = craft_tab
	n["col_r"].visible = craft_tab
	n["t0_box"].visible = _cr_tab == "t0"
	n["tl_box"].visible = tools_tab
	n["what"].visible = not tools_tab and not up_tab
	for k_vis: String in ["cost", "rate", "go"]:
		n[k_vis].visible = not tools_tab
	if tools_tab:

		if not _tl_before.is_empty() and int(_tl_before["id"]) == int(it["id"]) and int(it.get("fn", 0)) != int(_tl_before["fn"]):
			_tl_diff = {}
			var bv: Dictionary = _tl_before["vals"]
			for i2 in n["rows"].size():
				var g2: String = "p" if i2 < ForgeData.PREFIX_MAX else "s"
				var ks2: Array = prim if g2 == "p" else sec
				var gi2: int = i2 if g2 == "p" else i2 - ForgeData.PREFIX_MAX
				if gi2 >= ks2.size():
					continue
				var k2: String = str(ks2[gi2])
				var d2: int = Items.stat_of(it, k2) - int(bv.get(k2, Items.stat_of(it, k2)))
				_tl_diff[k2] = d2
				var rw: CraftSlotRow = n["rows"][i2]
				rw.flash_col = UITheme.GREEN if d2 > 0 else (UITheme.BAD if d2 < 0 else Color("9aa4b4"))
				rw.flash = 0.0
				rw.delta = ""
			_tl_before = {}
			_cr_sig = ""
			refresh.call_deferred()
		var up_n: = 0
		var dn_n: = 0
		var eq_n: = 0
		for dk: String in _tl_diff:
			var dd: int = int(_tl_diff[dk])
			if dd > 0:
				up_n += 1
			elif dd < 0:
				dn_n += 1
			else:
				eq_n += 1
		n["tl_res"].visible = not _tl_diff.is_empty()
		n["tl_res_t"].text = L.t("tool_res_title")
		n["tl_res_v"].text = "[center][color=#%s]%s[/color]     [color=#%s]%s[/color]     [color=#%s]%s[/color][/center]" % [
			UITheme.GREEN.to_html(false), L.t("tool_res_up", [up_n]), UITheme.BAD.to_html(false), L.t("tool_res_down", [dn_n]), "9aa4b4", L.t("tool_res_same", [eq_n])]
		n["tl_head"].text = L.t("tool_head")
		for tid: String in n["tl_rows"]:
			var r: Dictionary = n["tl_rows"][tid]
			var terr: String = Items.tool_error(it, tid)
			if terr == "" and sim.mat(tid) < 1:
				terr = "no_tool"
			r["name"].text = L.t("mat_" + tid)
			r["desc"].text = L.t("tool_%s_d" % tid)
			r["have"].text = L.t("tool_have", [L.num(sim.mat(tid))])
			r["use"].text = L.t("tool_use")
			r["use"].disabled = terr != "" or act_busy
			r["why"].text = L.t("err_" + terr) if terr != "" and L.has("err_" + terr) else ""
	n["sw"].visible = craft_tab
	n["sw_l"].visible = craft_tab
	if not craft_tab:
		_cr_auto = false
	if up_tab:
		pass
	elif craft_tab:
		n["what"].text = L.t("cr_pick_slot") if op == "" else (L.t("cr_replace") if op == "reroll" else L.t("cr_add"))
		n["col_l"].text = L.t("cr_possible")
		n["col_r"].text = L.t("cr_target") if _cr_auto else L.t("cr_highest")
		var group: String = "primary" if str(_cr_sel["g"]) == "p" else "secondary"
		var entries: Array = Items.craft_list(it, group, cls, key if op == "reroll" else "") if op != "" else []
		var sig: String = "%d/%d/%s/%s/%s/%s/%d" % [int(it["id"]), int(it.get("fn", 0)), str(_cr_sel), str(_cr_auto), str(_cr_running), str(entries), best]
		if sig != _cr_sig:
			_cr_sig = sig
			_cr_build_list(it, entries, best)
	else:
		n["what"].text = L.t("cr_t0_title")
		n["t0_title"].text = ""
		n["t0_text"].text = L.t("cr_t0_text")
		var tv: CraftSlotRow = n["t0_val"]
		if key != "":
			tv.set_row(L.stat_line(key, Items.stat_of(it, key)), ForgeData.tier(it, key), true)
			tv.visible = true
		else:
			tv.visible = false
		var has_t1: = false
		for tk: String in prim + sec:
			if ForgeData.tier(it, tk) == 1:
				has_t1 = true
		if not has_t1:
			err = "craft_t0_none"
		n["t0_arrow"].text = "T1  →  T0" if err == "" else (L.t("err_" + err) if L.has("err_" + err) else "")
		n["t0_arrow"].add_theme_font_override("font", UITheme.font_title if err == "" else UITheme.font_body)
		n["t0_arrow"].add_theme_font_size_override("font_size", 18 if err == "" else 14)
		n["t0_count"].text = L.t("cr_t0_left", [Items.greater_count(it), ForgeData.SHINY_T0_MAX])

	var ce: Array = []
	for m: String in cost:
		ce.append(["icons/ui/mat_" + m, sim.mat(m), int(cost[m]), "%s: %s / %s" % [L.t("mat_" + m), L.num(sim.mat(m)), L.num(int(cost[m]))]])
	n["cost"].set_entries(L.t("cr_cost"), ce)
	n["rate"].text = L.t("cr_success", ["%d%%" % (Items.upgrade_chance(it) if up_tab else (ForgeData.T0_BP / 100 if op == "t0" else 100))])
	if up_tab and err == "max_level":
		n["rate"].text = ""
	n["sw"].on = _cr_auto
	n["sw"].queue_redraw()
	n["sw_l"].text = L.t("cr_auto")
	var go: Button = n["go"]
	if _cr_running:
		go.text = L.t("cr_auto_stop")
		go.disabled = false
	else:
		go.text = L.t("cr_up_btn") if up_tab else (L.t("cr_t0_btn") if not craft_tab else (L.t("cr_auto_start") if _cr_auto else L.t("cr_craft")))
		go.disabled = err != "" or not sim.has_mats(cost) or act_busy or (_ritual != null and _ritual.busy)
		go.tooltip_text = (L.t("err_" + err) if L.has("err_" + err) else "") if err != "" else ("" if sim.has_mats(cost) else L.t("err_" + ForgeData.missing_error(cost, sim.mat)))
	var nt: String = _cr_note
	if _cr_running:
		nt = "[color=#9fd0ff]%s[/color]" % L.t("cr_rolls", [_cr_rolls])
	n["note"].text = nt



func _cr_refresh_up(it: Dictionary, err: String) -> void :
	var n: = _smith
	var up: int = int(it.get("up", 0))
	n["up_pips"].up = up
	n["up_pips"].set_process(true)
	if err == "upg_not_gear":
		n["up_lvl"].text = ""
		n["up_text"].text = L.t("err_upg_not_gear")
		n["up_list"].text = ""
		return
	n["up_lvl"].text = ("+%d" % up) if err == "max_level" else ("+%d  →  +%d" % [up, up + 1])
	n["up_text"].text = L.t("cr_up_max") if err == "max_level" else L.t("cr_up_text", [Defs.UPG_PCT])
	var nxt: Dictionary = it.duplicate(true)
	nxt["up"] = mini(up + 1, Defs.MAX_UPGRADE)
	var lines: Array = []
	var shown: = 0
	for k: String in Items.upgrade_order(it):
		if shown >= 7 or k == "potions" or k == "wspd":
			continue
		var now_v: int = Items.stat_of(it, k)
		var nxt_v: int = Items.stat_of(nxt, k)
		var line: String = L.stat_line(k, now_v)
		if err != "max_level" and nxt_v != now_v:
			var diff: String = L.stat_num(k, nxt_v)
			line += "  [color=#7fe08a]→ %s[/color]" % diff
		lines.append("[center]%s[/center]" % line)
		shown += 1
	n["up_list"].text = "\n".join(lines)


func _cr_build_list(it: Dictionary, entries: Array, best: int) -> void :
	var n: = _smith
	var list: VBoxContainer = n["list"]
	for c: Node in list.get_children():
		c.queue_free()
	var out: Array = []
	for e: Array in entries:
		var pk: String = str(e[0])
		var have: bool = str(e[1]) != ""
		var row: = CraftAffixRow.new()
		row.custom_minimum_size = Vector2(CR_W - CR_RX - 30, 46.0 if have else 36.0)
		row.text = _cr_range_text(it, pk, best)
		row.sub = L.t("cr_have") if have else ""
		row.dim = have
		row.badge = "" if have else "T%d" % best
		row.tooltip_text = "" if have else _cr_tier_tip(it, pk, best)
		if _cr_auto and not have:
			var ob: = OptionButton.new()
			ob.focus_mode = Control.FOCUS_NONE
			ob.position = Vector2(row.custom_minimum_size.x - 96, 5)
			ob.size = Vector2(88, 26)
			ob.add_theme_font_size_override("font_size", 13)
			for sn: String in ["normal", "hover", "pressed", "focus"]:
				ob.add_theme_stylebox_override(sn, UITheme.box(Color(0.05, 0.05, 0.06, 0.95), Color(1, 1, 1, 0.35 if sn == "hover" else 0.18), 1, 3, 8, 0))
			ob.add_item(L.t("cr_none"), 0)
			for t in range(best, ForgeData.TIERS + 1):
				ob.add_item("T%d" % t, t)
			var want: int = int(_cr_targets.get(pk, 0))
			ob.select(maxi(0, ob.get_item_index(want)) if want > 0 else 0)
			if _cr_running:
				ob.disabled = true
			ob.item_selected.connect( func(idx: int) -> void :
				var tv: int = ob.get_item_id(idx)
				if tv <= 0:
					_cr_targets.erase(pk)
				else:
					_cr_targets[pk] = tv
				refresh())
			row.add_child(ob)
			row.pick = ob
		list.add_child(row)
		out.append(row)
	n["aff_rows"] = out


func _cr_go() -> void :
	if _cr_running:
		_cr_stop("")
		refresh()
		return
	var it: Variant = _smith_item()
	if it == null or act_busy:
		return
	if _cr_tab == "upgrade":
		_cr_upgrade(it)
		return
	var opk: Array = _cr_op(it)
	var op: String = str(opk[0])
	var key: String = str(opk[1])
	if op == "":
		return
	if _cr_auto and op != "t0":
		var any: = false
		for k: String in _cr_targets:
			if int(_cr_targets[k]) > 0:
				any = true
		if not any:
			_cr_note = "[color=#ff9a7a]%s[/color]" % L.t("cr_auto_pick")
			Sfx.play("error")
			refresh()
			return
	var start: = func() -> void :
		if _cr_auto and op != "t0":
			_cr_running = true
			_cr_rolls = 0
			_cr_note = ""
		_cr_step()
	if op == "reroll" and ForgeData.tier(it, key) <= 1:
		var tn: String = "T%d" % ForgeData.tier(it, key)
		wins["smith"].ask("%s\n\n%s" % [L.t("cr_warn_title", [tn]), L.t("cr_warn_text", [L.stat_line(key, Items.stat_of(it, key)), tn])], 
			L.t("cr_warn_ok"), L.t("cr_warn_cancel"), start)
		return
	start.call()



func _cr_upgrade(it: Dictionary) -> void :
	if _ritual == null or _ritual.busy:
		return
	var err: String = Items.upgrade_error(it)
	if err == "" and sim.mat(ForgeData.FLAME_TAZ) < Items.upgrade_cost(it):
		err = "no_flame"
	if err != "":
		Sfx.play("error")
		show_error(err)
		return
	var up: int = int(it.get("up", 0))
	_ritual_start(it, "up", "+%d  →  +%d" % [up, up + 1], L.t("rit_chance", ["%d%%" % Items.upgrade_chance(it)]))
	_act_wait = {"kind": "upgrade", "id": int(it["id"]), "fn": int(it.get("fn", 0)), "up": up, "snap": it.duplicate(true)}
	_send({"a": "upgrade", "id": int(it["id"])})
	_act_check()
	refresh()


var _rit_before: Dictionary = {}



func _rit_up_rows(old: Dictionary, now: Dictionary) -> Array:
	var rows: Array = []
	for k: String in Items.upgrade_order(now):
		if rows.size() >= 3 or k == "potions" or k == "wspd":
			continue
		var a: int = Items.stat_of(old, k) if not old.is_empty() else 0
		var b: int = Items.stat_of(now, k)
		if b == a:
			continue
		var old_txt: String = L.stat_num(k, a) + ("%" if k.ends_with("_bp") else "")
		rows.append("[color=#8f8474]%s[/color]  [color=#c9b27a]➜[/color]  [b][color=#9dffae]%s[/color][/b]" % [old_txt, L.stat_line(k, b)])
	return rows


func _rit_icon(mat_id: String) -> String:
	var path: = "res://assets/icons/ui/mat_%s.png" % mat_id
	return "[img=22x22]%s[/img]" % path if ResourceLoader.exists(path) else L.t("mat_" + mat_id)


func _ritual_start(it: Dictionary, kind: String, head: String, sub: String) -> void :
	var sl: = ItemSlot.new(64)
	sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sl.set_item(it, false)
	_ritual.start(it, kind, head, sub, sl)




func _tl_num(k: String, v: int) -> String:
	var rx: = RegEx.create_from_string("[0-9][0-9.,]*\\s?%?")
	var m: RegExMatch = rx.search(L.stat_line(k, v))
	return m.get_string().strip_edges() if m != null else L.stat_num(k, v)


func _tl_delta_text(k: String, now_v: int, dv: int) -> String:
	if dv == 0:
		return ""
	return "%s → %s" % [_tl_num(k, now_v - dv), _tl_num(k, now_v)]


func _cr_tool(tid: String) -> void :
	var it: Variant = _smith_item()
	if it == null or sim == null or act_busy:
		return
	var err: String = Items.tool_error(it, tid)
	if err == "" and sim.mat(tid) < 1:
		err = "no_tool"
	if err != "":
		Sfx.play("error")
		show_error(err)
		return
	var item_id: int = int(it["id"])
	var q: String = L.t("tool_%s_ask" % tid, [L.item_name(it)])
	if tid == "tool_unbind":
		q = L.t("tool_tool_unbind_ask", [L.item_name(it), L.x(Items.sigil_name(Items.bound_sigil(it)))])
	var before: = {}
	for bk: String in it.get("affixes", []):
		before[bk] = Items.stat_of(it, bk)
	wins["smith"].ask("%s\n\n%s" % [L.t("mat_" + tid), q], L.t("tool_use"), L.t("ask_cancel"), func() -> void :
		_tl_diff = {}
		if tid == "tool_reroll":
			_tl_before = {"id": item_id, "fn": int(it.get("fn", 0)), "vals": before}
		_send({"a": "tool_use", "id": item_id, "to": tid})
		Sfx.play("upgrade_ok")
		_cr_note = "[color=#9fe0a0]%s[/color]" % L.t("tool_done_" + tid)
		refresh())


func _cr_step() -> void :
	var it: Variant = _smith_item()
	if it == null:
		_cr_stop("")
		return
	var opk: Array = _cr_op(it)
	var op: String = str(opk[0])
	var key: String = str(opk[1])
	if op == "":
		_cr_stop("")
		return
	if not sim.has_mats(ForgeData.craft_cost(it, op)):
		_cr_stop("[color=#ff9a7a]%s[/color]" % L.t("cr_auto_out") if _cr_running else "")
		show_error(ForgeData.missing_error(ForgeData.craft_cost(it, op), sim.mat))
		refresh()
		return
	_cr_step_ok = false
	if op == "t0" and _ritual != null and not _ritual.busy:
		_rit_before = {"k": key, "v": Items.stat_of(it, key)}
		_ritual_start(it, "t0", "T1  →  T0", L.stat_line(key, Items.stat_of(it, key)) + "   ·   " + L.t("rit_chance", ["%d%%" % (ForgeData.T0_BP / 100)]))
	_act_wait = {"kind": "forge", "id": _smith_id, "fn": int(it.get("fn", 0)), "op": op, "g": str(_cr_sel["g"]), "i": int(_cr_sel["i"])}
	_cr_sent_ms = Time.get_ticks_msec()
	_send({"a": "forge", "id": _smith_id, "gem": op, "to": key})
	_act_check()
	if not act_busy:
		_act_wait = {}
		if not _cr_step_ok:
			_cr_stop("")
	refresh()


func _cr_stop(note: String) -> void :
	if _cr_running:
		_cr_running = false
		if note != "":
			_cr_note = note
		_cr_sig = ""



func _cr_after(after: Dictionary, w: Dictionary) -> void :
	_cr_step_ok = true
	var res: String = str(sim.last_forge)
	var op: String = str(w.get("op", ""))
	var g: String = str(w.get("g", "p"))
	if op == "add_p" or op == "add_s" or op == "reroll":

		var keys: Array = _cr_keys(after, g)
		var at: int = keys.find(res)
		if at >= 0:
			_cr_sel = {"g": g, "i": at}
	if op == "t0":
		var k0: String = res.trim_prefix("!")
		if res.begins_with("!"):
			_cr_note = "[color=#ff9a7a]%s[/color]" % L.t("cr_t0_fail")
			if _ritual != null and _ritual.busy:
				var t0c: Dictionary = ForgeData.craft_cost(after, "t0")
				var lost: Array = []
				for ck: String in t0c:
					lost.append("[b][color=#ff8a6a]−%s[/color][/b] %s" % [L.num(int(t0c[ck])), _rit_icon(ck)])
				_ritual.reveal(false, L.t("rit_fail"), L.t("rit_t0_fail"), {"head": L.stat_line(k0, Items.stat_of(after, k0)), 
					"rows": ["   ".join(lost), "[color=#b8ab98]%s[/color]" % L.t("rit_t0_stay")]})
			else:
				Sfx.play("error")
		else:
			_cr_note = "[color=#ff8a7a]%s[/color]" % L.t("cr_t0_ok", [L.stat_line(k0, Items.stat_of(after, k0))])
			_cr_flash = k0
			if _ritual != null and _ritual.busy:
				var before_v: int = int(_rit_before.get("v", 0)) if str(_rit_before.get("k", "")) == k0 else 0
				var t0rows: Array = ["[b][color=#ff6b7a]T0  ·  %s[/color][/b]" % L.t("rit_greater")]
				if before_v > 0:
					t0rows.append("[color=#9a9080]%s[/color]" % L.t("rit_before", [L.stat_num(k0, before_v) + ("%" if k0.ends_with("_bp") else "")]))
				_ritual.reveal(true, L.t("rit_ok"), L.stat_line(k0, Items.stat_of(after, k0)) + "   T0", {"head": L.stat_line(k0, Items.stat_of(after, k0)), "rows": t0rows})
			else:
				Sfx.play("upgrade_ok")
		_better_sig = ""
		_detail_sig = ""
		return
	_cr_flash = res
	_better_sig = ""
	_detail_sig = ""
	_cr_sig = ""
	var t: int = ForgeData.tier(after, res)
	var line: String = "%s  [color=#%s]T%d[/color]" % [L.stat_line(res, Items.stat_of(after, res)), str(TIER_COLS[clampi(t, 0, 5)]).trim_prefix("#"), t]
	if not _cr_running:
		_cr_note = "→ " + line
		Sfx.play("upgrade_ok")
		return
	_cr_rolls += 1
	var pk: String = Items.pool_key(res)
	if pk == "main":
		pk = "main"
	var want: int = int(_cr_targets.get(pk, 0))
	if want > 0 and t <= want:
		_cr_stop("[color=#9fe08a]%s[/color]" % L.t("cr_auto_hit", [line]) + "  ·  " + L.t("cr_rolls", [_cr_rolls]))
		Sfx.play("upgrade_ok")
		return
	if t <= 1:
		_cr_stop("[color=#ffd36b]%s[/color]" % L.t("cr_auto_t1", ["T%d" % t]) + "\n" + line)
		Sfx.play("learn")
		return
	if not is_open("smith"):
		_cr_stop("")
		return


	var took: float = float(Time.get_ticks_msec() - _cr_sent_ms) / 1000.0
	var gap: float = clampf(took, CR_AUTO_GAP, CR_AUTO_GAP_MAX)
	get_tree().create_timer(gap).timeout.connect( func() -> void :
		if _cr_running and not act_busy:
			_cr_step())




func _layout_bulk_btns() -> void :
	var f: Font = _sell_lbl.get_theme_font("font")
	var lw: = 0.0
	for l: Label in [_sell_lbl, _salv_lbl]:
		lw = maxf(lw, f.get_string_size(l.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x)

	var x0: = maxf(124.0 + 6.0 + lw + 6.0, 176.0)
	var more_w: = 58.0
	var bw: = floorf((INV_W - x0 - 9.0 - more_w - 12.0) / float(_sell_btns.size()))
	var inv_more: Button = _inv_bar.get_node_or_null("inv_more")
	if inv_more != null:
		inv_more.position = Vector2(INV_W - 9.0 - more_w, 2)
		inv_more.size = Vector2(more_w, 54)
		_fit_btn_font(inv_more, 12, 9)
	for l: Label in [_sell_lbl, _salv_lbl]:
		l.position.x = x0 - 6.0 - lw
		l.size.x = lw + 2.0
	for r in _sell_btns.size():
		for b: Button in [_sell_btns[r], _salv_btns[r]]:
			b.position.x = x0 + r * (bw + 3.0)
			b.size.x = bw
			_fit_btn_font(b, 12, 9)



func _fit_label(l: Label, big: int, small: int) -> void :
	var f: Font = l.get_theme_font("font")
	var fs: = big
	while fs > small and f.get_string_size(l.text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > l.size.x:
		fs -= 1
	l.add_theme_font_size_override("font_size", fs)
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS if f.get_string_size(l.text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > l.size.x else TextServer.OVERRUN_NO_TRIMMING



func _fit_btn_font(b: Button, big: int, small: int) -> void :
	var f: Font = b.get_theme_font("font")
	var fs: = big
	while fs > small and f.get_string_size(b.text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > b.size.x - 8.0:
		fs -= 1
	b.add_theme_font_size_override("font_size", fs)
	b.clip_text = f.get_string_size(b.text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > b.size.x - 4.0


func _build_multi() -> void :

	_multi_btn = MultiBtn.new()
	_multi_btn.size = Vector2(floorf((INV_W - 6.0) * 0.5), 46)
	_multi_btn.position = Vector2(INV_W - _multi_btn.size.x, 66)
	_multi_btn.toggled.connect( func(on: bool) -> void :
		Sfx.play("click")
		_multi_on = on
		_multi = {}
		_sel_id = -1
		refresh())
	_inv_bar.add_child(_multi_btn)
	_multi_lbl = UITheme.label("", 12, UITheme.TEXT)
	_multi_lbl.add_theme_font_override("font", UITheme.font_bold)
	_multi_lbl.position = Vector2(132, 4)
	_multi_lbl.size = Vector2(INV_W - 132 - 9, 20)
	_multi_lbl.clip_text = true
	_multi_lbl.visible = false
	_inv_bar.add_child(_multi_lbl)
	_multi_sell = Button.new()
	_multi_salv = Button.new()
	var bw: float = floorf((INV_W - 132.0 - 9.0 - 4.0) * 0.5)
	for k in 2:
		var b: Button = _multi_sell if k == 0 else _multi_salv
		b.focus_mode = Control.FOCUS_NONE
		b.position = Vector2(132 + k * (bw + 4.0), 30)
		b.size = Vector2(bw, 26)
		b.add_theme_font_size_override("font_size", 12)
		UITheme.accent_btn(b, UITheme.GOLD if k == 0 else Color("c58cff"))
		b.visible = false
		var salv: bool = k == 1
		b.pressed.connect( func() -> void : _multi_go(salv))
		_inv_bar.add_child(b)




func _multi_ok(it: Dictionary) -> bool:

	return not it.get("lock", false) and not Items.is_res(it) and not Items.is_pouch(it) and not Items.is_stone(it)



static func _multi_salv_ok(it: Dictionary) -> bool:
	return not Items.is_fixed(it) and not Items.is_kon(it) and not Items.is_blank(it)




static func _multi_rare(it: Dictionary) -> bool:
	return int(it["rar"]) >= Defs.Rarity.LEGENDARY or Items.tradable(it) or not Items.bulk_ok(it) or it.get("aby", false)


func _multi_toggle(it: Dictionary) -> void :
	if it.get("lock", false):
		show_error("item_locked")
		return
	if not _multi_ok(it):
		show_error("multi_no")
		return
	var id: int = int(it["id"])
	if _multi.has(id):
		_multi.erase(id)
	else:
		_multi[id] = true
	Sfx.play("click")
	refresh()


func _multi_items() -> Array:
	var out: Array = []
	for it: Dictionary in sim.st["inv"]:
		if _multi.has(int(it["id"])) and _multi_ok(it):
			out.append(it)
	return out


func _refresh_multi() -> void :
	var on: bool = _multi_on
	_multi_btn.set_pressed_no_signal(on)
	_multi_btn.queue_redraw()
	for c: Control in [_sell_lbl, _salv_lbl] + _sell_btns + _salv_btns:
		c.visible = not on
	if _inv_bar.get_node_or_null("inv_more") != null:
		_inv_bar.get_node("inv_more").visible = not on
	for c2: Control in [_multi_lbl, _multi_sell, _multi_salv]:
		c2.visible = on
	if not on:
		return
	var items: Array = _multi_items()
	var gold: = 0
	var salv_ok: = true
	for it: Dictionary in items:
		gold += sim.sell_price(it)
		salv_ok = salv_ok and _multi_salv_ok(it)
	_multi_lbl.text = L.t("multi_none") if items.is_empty() else L.t("multi_n", [items.size()])
	_multi_sell.text = L.t("multi_sell", [L.num(gold)])
	_multi_salv.text = L.t("multi_salv")
	_multi_sell.disabled = items.is_empty()
	_multi_salv.disabled = items.is_empty() or not salv_ok
	_multi_salv.tooltip_text = "" if salv_ok else L.t("multi_salv_no")
	_fit_btn_font(_multi_sell, 12, 9)
	_fit_btn_font(_multi_salv, 12, 9)


func _multi_go(salv: bool) -> void :
	var items: Array = _multi_items()
	if items.is_empty():
		return
	var ids: Array = []
	var gold: = 0
	var total: = {}
	var rare: Array = []
	for it: Dictionary in items:
		ids.append(int(it["id"]))
		gold += sim.sell_price(it)
		if _multi_rare(it):
			rare.append(L.item_name(it))
		if not salv:
			continue
		var y: Dictionary = sim.salvage_yield(it)
		for m: String in y:
			total[m] = int(total.get(m, 0)) + int(y[m])
	var q: String = L.t("multi_ask_salv", [ids.size(), mats_text(total)]) if salv else L.t("multi_ask_sell", [ids.size(), L.num(gold)])
	if not rare.is_empty():

		var names: String = ", ".join(rare.slice(0, 4))
		if rare.size() > 4:
			names += " " + L.t("multi_ask_more", [rare.size() - 4])
		q = L.t("multi_ask_rare", [rare.size()]) + "\n" + names + "\n\n" + q
	wins["inv"].ask(q, L.t("salvage") if salv else L.t("ask_sell"), L.t("ask_cancel"), func() -> void :
		_send({"a": "salvage_ids" if salv else "sell_ids", "ids": ids})
		_multi = {}
		_multi_on = false
		Sfx.play("sell_all")
		refresh())


func _quick_sell(max_rar: int) -> void :
	if max_rar < 3:
		_send({"a": "sell_all", "max_rar": max_rar})
		return
	var n: = 0
	var legs: = 0
	var gold: = 0
	for it: Dictionary in sim.st["inv"]:
		if int(it["rar"]) <= max_rar and not it.get("lock", false) and not Items.is_fixed(it):
			n += 1
			gold += sim.sell_price(it)
			if int(it["rar"]) >= 3:
				legs += 1
	if n == 0:
		show_error("no_item")
		return
	if legs == 0:
		_send({"a": "sell_all", "max_rar": max_rar})
		return
	wins["inv"].ask(L.t("ask_sell_leg", [n, legs, L.num(gold)]), L.t("ask_sell"), L.t("ask_cancel"), func() -> void :
		_send({"a": "sell_all", "max_rar": max_rar})
		Sfx.play("sell_all"))




func _pouch_preview(lists: Array, pocket: bool) -> Array:
	var got: = {}
	var n: = 0
	var small: int = sim.mat(ForgeData.SMALL_TAZ)
	for li: Array in lists:
		for it: Dictionary in li:
			if not Items.is_pouch(it) or it.get("lock", false) or (pocket and sim.stash_kind(it) != "pouch"):
				continue
			if Items.is_uprint(it) or Items.is_uber_key(it):
				continue
			var pd: Dictionary = Items.pouch_info(it)
			if pd.is_empty():
				continue
			var mt: String = str(pd["mat"])
			if mt == ForgeData.SMALL_TAZ:
				if small + int(pd["n"]) > ForgeData.SMALL_TAZ_MAX:
					continue
				small += int(pd["n"])
			got[mt] = int(got.get(mt, 0)) + int(pd["n"])
			n += 1
	return [n, got]



func _pouch_sum_popup(win_key: String, got: Array) -> void :
	if int(got[0]) <= 0 or not wins.has(win_key):
		return
	var page: Control = _pages[win_key]
	var old: Node = page.get_node_or_null("pouch_sum")
	if old != null:
		old.queue_free()
	var box: = PanelContainer.new()
	box.name = "pouch_sum"
	box.z_index = 45
	var sb: = UITheme.box(Color(0.05, 0.06, 0.09, 0.97), UITheme.GOLD.darkened(0.2), 2, 8)
	sb.shadow_color = Color(0, 0, 0, 0.55)
	sb.shadow_size = 16
	sb.content_margin_left = 22
	sb.content_margin_right = 22
	sb.content_margin_top = 14
	sb.content_margin_bottom = 16
	box.add_theme_stylebox_override("panel", sb)
	var vb: = VBoxContainer.new()
	vb.add_theme_constant_override("separation", 6)
	box.add_child(vb)
	var tl: = UITheme.label(L.t("pouch_sum_title", [int(got[0])]).to_upper(), 15, UITheme.GOLD, true)
	tl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(tl)
	var sep: = ColorRect.new()
	sep.color = Color(UITheme.GOLD, 0.35)
	sep.custom_minimum_size = Vector2(220, 1)
	vb.add_child(sep)
	var order: Array = ["gold", ForgeData.FLAME_TAZ, ForgeData.SMALL_TAZ, "cube_taz", "ult_cube", "pet_stone"]
	var keys: Array = (got[1] as Dictionary).keys()
	keys.sort_custom( func(a: Variant, b: Variant) -> bool: return order.find(str(a)) < order.find(str(b)))
	for mt: Variant in keys:
		var hb: = HBoxContainer.new()
		hb.add_theme_constant_override("separation", 10)
		var ic: = TextureRect.new()
		ic.texture = Art.tex("icons/ui/gold" if str(mt) == "gold" else "icons/ui/mat_" + str(mt))
		ic.custom_minimum_size = Vector2(28, 28)
		ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		hb.add_child(ic)
		var nm: String = L.t("mat_gold") if str(mt) == "gold" else (L.t("mat_" + str(mt) + "_pl") if L.has("mat_" + str(mt) + "_pl") else L.t("mat_" + str(mt)))
		var lb: = UITheme.label("+" + L.num_full(int(got[1][mt])) + "  " + nm, 15, Color(str(ForgeData.COLORS.get(str(mt), "ffd76a"))) if str(mt) != "gold" else UITheme.GOLD, true)
		lb.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		hb.add_child(lb)
		vb.add_child(hb)
	page.add_child(box)
	box.reset_size()
	box.position = ((page.size - box.get_combined_minimum_size()) * 0.5).floor()
	box.mouse_filter = Control.MOUSE_FILTER_STOP
	box.gui_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			box.queue_free())
	Sfx.play("sell_all")
	box.modulate.a = 0.0
	box.scale = Vector2(0.92, 0.92)
	box.pivot_offset = box.get_combined_minimum_size() * 0.5
	var tw: = box.create_tween()
	tw.tween_property(box, "modulate:a", 1.0, 0.18)
	tw.parallel().tween_property(box, "scale", Vector2.ONE, 0.18)
	tw.tween_interval(3.2)
	tw.tween_property(box, "modulate:a", 0.0, 0.6)
	tw.tween_callback(box.queue_free)



func _inv_more_menu(anchor: Control) -> void :

	var acts: Array = []
	var np: = 0
	for it: Dictionary in sim.st["inv"]:
		if Items.is_pouch(it) and not it.get("lock", false):
			np += 1
	acts.append(["icons/ui/pouch_gold_1m", L.t("stash_open_pouches"), str(np) if np > 0 else "", np > 0, func() -> void :
		wins["inv"].ask(L.t("ask_open_pouches", [np]) + "\n" + L.t("claim_bound_pouch"), L.t("stash_open_pouches"), L.t("ask_cancel"), func() -> void :
			var got: Array = _pouch_preview([sim.st["inv"]], false)
			_send({"a": "pouch_open_all"})
			_pouch_sum_popup("inv", got)), L.t("inv_open_pouches", [np])])
	for kk: String in ["bless", "sigil"]:
		acts.append(["head", L.t("act_sell") + ": " + L.t("lf_k_charm" if kk == "bless" else "lf_k_sigil")])
		for rr in range(Defs.Rarity.RARE if kk == "bless" else Defs.Rarity.LEGENDARY, Defs.Rarity.DIVINE):
			var n: = 0
			var g: = 0
			for it2: Dictionary in sim.st["inv"]:
				var is_k: bool = Items.is_bless(it2) if kk == "bless" else Items.is_sigil(it2)
				if is_k and int(it2["rar"]) == rr and not it2.get("lock", false) and not Items.is_blank(it2) and not Items.is_ultimate(it2):
					n += 1
					g += sim.sell_price(it2)
			var k2: String = kk
			var r2: int = rr
			var n2: int = n
			var g2: int = g
			var ic: String = ("icons/ui/sigil_" + ("primal" if rr == Defs.Rarity.DIVINE else Defs.RARITY_KEYS[rr])) if kk == "sigil" else "icons/ui/gold"
			acts.append([ic, L.t("rar_" + Defs.RARITY_KEYS[rr]), ("%d · %s" % [n, L.short(g)]) if n > 0 else "", n > 0, func() -> void :
				var q: String = L.t("ask_sell_" + k2, [n2, L.t("rar_" + Defs.RARITY_KEYS[r2]), L.num(g2)])
				wins["inv"].ask(q, L.t("ask_sell"), L.t("ask_cancel"), func() -> void :
					_send({"a": "sell_trade", "to": k2, "rar": r2})
					Sfx.play("sell_all")), 
				L.t("inv_sell_" + kk, [L.t("rar_" + Defs.RARITY_KEYS[rr]), n, L.num(g)]), UITheme.RARITY[clampi(rr, 0, Defs.Rarity.DIVINE)]])
	var page: Control = _pages["inv"]
	if _act == null:
		_act = ActMenu.new()
		_act.z_index = 30
		_act.visibility_changed.connect( func() -> void :
			if not _act.visible:
				ItemSlot.tips_off = false
				ItemSlot.focus_id = -1
				_focus_redraw())
		page.add_child(_act)
	_act.build(L.t("inv_more"), UITheme.GOLD, acts, 190.0)
	_close_tooltips()

	var a_pos: Vector2 = page.get_global_transform().affine_inverse() * anchor.get_global_position()
	var x: float = clampf(a_pos.x + anchor.size.x - _act.size.x, 0.0, maxf(0.0, page.size.x - _act.size.x))
	var y: float = a_pos.y - _act.size.y - 4.0
	if y < 0.0:
		y = clampf(a_pos.y + anchor.size.y + 4.0, 0.0, maxf(0.0, page.size.y - _act.size.y))
	_act.position = Vector2(x, y)
	_act.show()


func _quick_salvage(max_rar: int) -> void :
	var total: = {}
	var n: = 0
	for it: Dictionary in sim.st["inv"]:
		if int(it["rar"]) <= max_rar and not it.get("lock", false) and not Items.is_fixed(it) and not Items.is_kon(it):
			n += 1
			var y: Dictionary = sim.salvage_yield(it)
			for m: String in y:
				total[m] = int(total.get(m, 0)) + int(y[m])
	if n == 0:
		show_error("no_item")
		return
	var legs: = 0
	for it: Dictionary in sim.st["inv"]:
		if int(it["rar"]) >= 3 and int(it["rar"]) <= max_rar and not it.get("lock", false) and not Items.is_fixed(it) and not Items.is_kon(it):
			legs += 1
	var q: String = L.t("ask_salvage_all", [n, L.t("rar_" + Defs.RARITY_KEYS[max_rar]), mats_text(total)])
	if legs > 0:
		q = L.t("ask_salvage_leg", [legs]) + "\n" + q
	wins["inv"].ask(q, L.t("salvage"), L.t("ask_cancel"), func() -> void :
		_send({"a": "salvage_all", "max_rar": max_rar})
		Sfx.play("sell_all"))


func _act_check() -> void :
	if _act_wait.is_empty() or sim == null:
		return
	match str(_act_wait["kind"]):
		"fuse":
			if int(sim.st["stats"].get("sigil_fuse", 0)) <= int(_act_wait["n"]):
				return
			_act_wait = {}
			_fuse_reveal()
			return
		"upgrade":
			var up_after: Variant = sim.find_item(int(_act_wait["id"]))
			if up_after == null or int(up_after.get("fn", 0)) <= int(_act_wait["fn"]):
				return
			var was: int = int(_act_wait["up"])
			var now: int = int(up_after.get("up", 0))
			var snap: Dictionary = _act_wait.get("snap", {})
			if now > was:
				_cr_note = "[color=#ffd36b]%s[/color]" % L.t("rit_up_ok", [now])
				_ritual.reveal(true, L.t("rit_ok"), L.t("rit_up_ok", [now]), {"head": "+%d  ➜  +%d" % [was, now], "rows": _rit_up_rows(snap, up_after)})
			else:
				_cr_note = "[color=#ff9a7a]%s[/color]" % L.t("rit_up_fail", [was])
				_ritual.reveal(false, L.t("rit_fail"), L.t("rit_up_fail", [was]), {"head": "+%d" % was, 
					"rows": ["[b][color=#ff8a6a]−%d[/color][/b] %s" % [Items.upgrade_cost(snap), _rit_icon(ForgeData.FLAME_TAZ)], "[color=#b8ab98]%s[/color]" % L.t("rit_up_stay", [was])]})
			_act_wait = {}
			_better_sig = ""
			_detail_sig = ""
			return
		"forge":
			var fo_after: Variant = sim.find_item(int(_act_wait["id"]))
			if fo_after == null or int(fo_after.get("fn", 0)) <= int(_act_wait["fn"]):
				return
			var w: Dictionary = _act_wait
			_act_wait = {}
			_cr_after(fo_after, w)
			return
		"research":
			var rs_after: Variant = sim.find_item(int(_act_wait["id"]))
			if rs_after == null or Items.is_blank(rs_after) or (Items.is_divine(rs_after) and not Items.divine_known(rs_after)):
				return
			_rel_new = str(rs_after["dv"]) if Items.is_divine(rs_after) else str(rs_after.get("uq", "m"))
			_rel["circle"].burst()
			Sfx.play("upgrade_ok")
			_better_sig = ""
			_detail_sig = ""
		"corrupt":
			var cor_after: Variant = sim.find_item(int(_act_wait["id"]))
			if cor_after == null or not Items.corrupted(cor_after):
				return
			_cor_msg = corrupt_result_text(cor_after)
			_cor_t = Time.get_ticks_msec()
			_cor["circle"].burst()
			Sfx.play("upgrade_ok" if int(cor_after["cor"].get("o", 0)) > 0 else "learn")
			_better_sig = ""
			_detail_sig = ""
	_act_wait = {}


func _mat_entries(d: Dictionary, as_cost: bool) -> Array:
	var out: Array = []
	for mid: String in Defs.ALL_MATS:
		if not d.has(mid):
			continue
		var n: int = int(d[mid])
		if as_cost:
			out.append(["icons/ui/mat_" + mid, "%s / %s" % [L.short(sim.mat(mid)), L.num(n)], UITheme.GREEN if sim.mat(mid) >= n else UITheme.BAD, 
				"%s\n%s" % [L.t("mat_" + mid), L.t("smith_have", [L.num(sim.mat(mid)), L.num(n)])]])
		else:
			out.append(["icons/ui/mat_" + mid, "+%s" % L.num(n), UITheme.TEXT, L.t("mat_" + mid)])
	return out



class NpcPortrait:
	extends Control
	var glow: = Color("e08a3c")
	var fig: TextureRect
	var kind: = ""

	var avatar: Texture2D
	var tint: = Color.WHITE
	var bleed: = Color(0, 0, 0, 0)

	static func avatar_for(id: String) -> Texture2D:
		var p: = "res://assets/ui/npc_avatar/" + id + ".png"
		if not ResourceLoader.exists(p):
			return null
		var t: Texture2D = load(p)
		var img: Image = t.get_image() if t != null else null
		if img == null:
			return t
		img.generate_mipmaps()
		return ImageTexture.create_from_image(img)


	func use_avatar(id: String, col: Color) -> bool:
		var t: = avatar_for(id)
		if t == null:
			return false
		avatar = t
		glow = col
		kind = ""
		clip_contents = true
		if fig != null:
			fig.visible = false
		queue_redraw()
		return true
	var _t: = 0.0
	var _acc: = 0.0
	var _base: = Vector2.ZERO

	func set_emblem(k: String, col: Color) -> void :
		kind = k
		glow = col
		clip_contents = true
		queue_redraw()


	func _process(delta: float) -> void :
		if kind != "" and UiFx.on and is_visible_in_tree():
			_t += delta
			queue_redraw()
			return
		if fig == null or not UiFx.on or not is_visible_in_tree():
			return
		_t += delta
		_acc += delta
		if _acc < 0.05:
			return
		_acc = 0.0
		var b: float = sin(_t * 2.0 + size.x) * 0.012
		fig.pivot_offset = Vector2(fig.size.x * 0.5, fig.size.y)
		fig.scale = Vector2(1.0 - b * 0.5, 1.0 + b)
		queue_redraw()

	func setup(tex: Texture2D, col: Color, sc: float) -> void :
		glow = col
		clip_contents = true
		if fig == null:
			fig = TextureRect.new()
			fig.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
			fig.material = Art.pixel()
			fig.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			fig.stretch_mode = TextureRect.STRETCH_SCALE
			fig.mouse_filter = Control.MOUSE_FILTER_IGNORE
			add_child(fig)
		fig.texture = tex
		fig.size = (tex.get_size() * sc).round()
		fig.position = Vector2(roundf((size.x - fig.size.x) * 0.5), maxf(2.0, size.y - 5.0 - fig.size.y))
		queue_redraw()

	func _draw() -> void :
		if avatar != null:
			_draw_avatar()
			return
		draw_style_box(UITheme.box(UITheme.BG, UITheme.BORDER_HI, 1, 4), Rect2(Vector2.ZERO, size))

		var c: = Vector2(size.x * 0.5, size.y * 0.56)
		var g: float = 1.0 + 0.12 * sin(_t * 1.5 + size.y)
		UiFx.glow_at(self, c, size.x * 0.78, Color(glow, 0.36 * g))
		draw_rect(Rect2(1, size.y - 18.0, size.x - 2, 17.0), Color(0, 0, 0, 0.35))
		draw_line(Vector2(1, size.y - 18.0), Vector2(size.x - 1, size.y - 18.0), Color(glow, 0.3), 1.0)
		draw_set_transform(Vector2(size.x * 0.5, size.y - 7.0), 0.0, Vector2(1.0, 0.2))
		draw_circle(Vector2.ZERO, size.x * 0.34, Color(0, 0, 0, 0.6), true, -1.0, true)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		if kind != "":

			var sc: = minf(1.8, size.x / 46.0)
			var bob: float = sin(_t * 1.8) * 2.5 if UiFx.on else 0.0
			var at: = Vector2(size.x * 0.5 - 20.0 * sc, size.y * 0.5 - 26.0 * sc * 0.5 - 8.0 + bob)
			draw_set_transform(at, 0.0, Vector2(sc, sc))
			ServiceBtn.draw_icon(self, kind, Rect2(0, 0, 40, 40))
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


	func _draw_avatar() -> void :
		if bleed.a > 0.0:
			_draw_bleed()
			return
		var r: = Rect2(Vector2.ONE, size - Vector2(2, 2))
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0))

		var ts: = avatar.get_size()
		var k: float = maxf(r.size.x / ts.x, r.size.y / ts.y)
		var src_sz: = r.size / k
		var src: = Rect2(Vector2((ts.x - src_sz.x) * 0.5, (ts.y - src_sz.y) * 0.3), src_sz)
		draw_texture_rect_region(avatar, r, src, tint)

		var clear: = Color(0, 0, 0, 0)
		var dk: = Color(0, 0, 0, 0.55)
		UITheme.polyc(self, PackedVector2Array([Vector2(r.position.x, r.end.y - 30.0), Vector2(r.end.x, r.end.y - 30.0), r.end, Vector2(r.position.x, r.end.y)]), PackedColorArray([clear, clear, dk, dk]))
		draw_rect(r.grow(-1.0), Color(glow, 0.35), false, 1.0)
		draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), UITheme.BORDER_HI, false, 1.0)

	func _draw_bleed() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		var ts: = avatar.get_size()
		var k: float = maxf(r.size.x / ts.x, r.size.y / ts.y)
		var src_sz: = r.size / k
		var src: = Rect2(Vector2((ts.x - src_sz.x) * 0.5, (ts.y - src_sz.y) * 0.22), src_sz)
		draw_texture_rect_region(avatar, r, src, tint)
		var clear: = Color(bleed, 0.0)
		var fade: float = minf(96.0, size.y * 0.5)
		UITheme.polyc(self, PackedVector2Array([Vector2(0, size.y - fade), Vector2(size.x, size.y - fade), size, Vector2(0, size.y)]), 
			PackedColorArray([clear, clear, bleed, bleed]))
		var sd: = Color(0, 0, 0, 0.45)
		var cl: = Color(0, 0, 0, 0)
		UITheme.polyc(self, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), Vector2(size.x, 36), Vector2(0, 36)]), PackedColorArray([sd, sd, cl, cl]))
		for sx: float in [0.0, size.x - 22.0]:
			var l: = sx == 0.0
			UITheme.polyc(self, PackedVector2Array([Vector2(sx, 0), Vector2(sx + 22, 0), Vector2(sx + 22, size.y), Vector2(sx, size.y)]), 
				PackedColorArray([sd if l else cl, cl if l else sd, cl if l else sd, sd if l else cl]))


class ServiceBtn:
	extends Button
	var accent: = Color(0, 0, 0, 0)
	var title: = ""
	var desc: = ""
	var kind: = ""
	var badge: = 0

	func set_badge(n: int) -> void :
		if n != badge:
			badge = n
			queue_redraw()

	func _init() -> void :
		focus_mode = Control.FOCUS_NONE
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func set_texts(t: String, d: String) -> void :
		if t != title or d != desc:
			title = t
			desc = d
			queue_redraw()

	func _draw() -> void :
		var hot: = is_hovered() and not disabled
		if accent.a > 0.0:

			var top: = UiFx.dark(accent, 0.22 if hot else 0.14)
			var low: = UiFx.dark(accent, 0.07)
			UITheme.polyc(self, PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), size, Vector2(0, size.y)]), PackedColorArray([top, top, low, low]))
			draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(accent, 0.7) if hot else Color(UITheme.BORDER, 0.9), false, 1.0)
			draw_line(Vector2(1, 1.5), Vector2(size.x - 1, 1.5), Color(1, 1, 1, 0.06 if not hot else 0.12), 1.0)
			draw_rect(Rect2(1, 1, 2, size.y - 2), Color(accent, 0.9 if hot else 0.45))
		var box: = Rect2(8, (size.y - 40.0) * 0.5, 40, 40)
		draw_style_box(UITheme.box(UITheme.BG_SLOT, UITheme.BORDER_HI if hot else UITheme.BORDER, 1, 3), box)
		ServiceBtn.draw_icon(self, kind, box, disabled, badge)
		var x: = 58.0

		var tcol: Color = UITheme.GOLD if hot else (UITheme.TEXT_DIM if disabled else UITheme.TEXT)
		var tw: float = size.x - x - 8

		if desc == "" and UITheme.font_bold.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x > tw:
			var parts: PackedStringArray = UITheme.split_two(UITheme.font_bold, title, tw, 14)
			var cy: float = roundf(size.y * 0.5)
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(x, cy - 3), parts[0], HORIZONTAL_ALIGNMENT_LEFT, tw, 14, tcol)
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(x, cy + 13), parts[1], HORIZONTAL_ALIGNMENT_LEFT, tw, 14, tcol)
		else:
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(x, 23 if desc != "" else roundf(size.y * 0.5 + 5.0)), title, HORIZONTAL_ALIGNMENT_LEFT, tw, 15, tcol)
		if desc != "":
			UITheme.draw_fit(self, UITheme.font_body, Vector2(x, 41), desc, HORIZONTAL_ALIGNMENT_LEFT, size.x - x - 8, 12, UITheme.TEXT_DIM)

	static func _socket(ci: CanvasItem, c: Vector2, r: float) -> void :
		ci.draw_circle(c, r, Color("06070a"), true, -1.0, true)
		ci.draw_arc(c, r, 0.0, TAU, 28, UITheme.BORDER_HI, 2.0, true)
		ci.draw_arc(c, r - 3.0, PI * 1.05, PI * 1.6, 10, Color(1, 1, 1, 0.16), 1.5, true)


	static func draw_icon(ci: CanvasItem, kind: String, box: Rect2, disabled: bool = false, badge: int = 0) -> void :
		var ic: = Rect2(box.position + Vector2(3, 3), Vector2(34, 34))
		var mid: = box.get_center()
		match kind:

			"socket":
				ci.draw_texture_rect(Art.tex("icons/ui/bench_socket"), ic, false)
			"remove":
				ci.draw_texture_rect(Art.tex("icons/ui/bench_remove"), ic, false)
			"upgrade":
				ci.draw_texture_rect(Art.tex("icons/ui/anvil"), ic, false)
			"salvage":
				ci.draw_texture_rect(Art.tex("icons/ui/mat_iron"), ic, false)
			"reforge":

				ci.draw_texture_rect(Art.tex("icons/ui/anvil"), ic, false, Color(1, 1, 1, 0.55))
				ci.draw_arc(mid, 12.0, - PI * 0.85, PI * 0.1, 14, UITheme.GOLD, 2.0, true)
				ci.draw_arc(mid, 12.0, PI * 0.15, PI * 1.1, 14, UITheme.GOLD, 2.0, true)
				var a0: = mid + Vector2.from_angle(PI * 0.1) * 12.0
				var a1: = mid + Vector2.from_angle(PI * 1.1) * 12.0
				UITheme.poly(ci, PackedVector2Array([a0 + Vector2(-4, -3), a0 + Vector2(4, -2), a0 + Vector2(0, 5)]), UITheme.GOLD)
				UITheme.poly(ci, PackedVector2Array([a1 + Vector2(4, 3), a1 + Vector2(-4, 2), a1 + Vector2(0, -5)]), UITheme.GOLD)
			"trade":
				ci.draw_texture_rect(Art.tex("icons/ui/bench_trade"), ic, false)
			"cut":
				ci.draw_texture_rect(Art.tex("icons/ui/bench_cut"), ic, false)
			"corrupt":
				ci.draw_texture_rect(Art.tex("icons/shards/defiled"), ic, false)
			"research_m":

				ci.draw_circle(mid, 15.0, Color(UITheme.RARITY[Defs.Rarity.MYTHIC], 0.22 if not disabled else 0.06), true, -1.0, true)
				ci.draw_texture_rect(Art.tex("icons/" + str(Items.make_mythic("helm")["base"])), ic, false, Color(0.75, 1.0, 1.0) if not disabled else Color(0.4, 0.4, 0.4, 0.6))
			"research":
				ci.draw_texture_rect(Art.tex("icons/ui/bench_sigil"), ic, false, Color.WHITE if not disabled else Color(0.4, 0.4, 0.4, 0.6))
			"auction":
				ci.draw_texture_rect(Art.tex("icons/ui/hud_auction"), ic, false)
			"trade_house":
				ci.draw_texture_rect(Art.tex("icons/ui/hud_trade"), ic, false)
				if badge > 0:
					ci.draw_circle(Vector2(box.end.x - 5, box.position.y + 6), 5.0, Color.BLACK)
					ci.draw_circle(Vector2(box.end.x - 5, box.position.y + 6), 4.0, UITheme.GOLD)
			"brew":
				ci.draw_texture_rect(Art.tex("icons/elixir/insight"), ic, false)
			"cube":

				ci.draw_texture_rect(Art.tex("icons/ui/mat_cube_taz"), ic, false, Color.WHITE if not disabled else Color(0.4, 0.4, 0.4, 0.6))
			"fuse":

				var fm: float = 1.0 if not disabled else 0.45
				MenuPanel.draw_hex_sigil(ci, ic.position + Vector2(5, 26), 8.0, UITheme.RARITY[Defs.Rarity.LEGENDARY], 0.9 * fm)
				MenuPanel.draw_hex_sigil(ci, ic.position + Vector2(5, 8), 8.0, UITheme.RARITY[Defs.Rarity.LEGENDARY], 0.9 * fm)
				MenuPanel.draw_hex_sigil(ci, ic.position + Vector2(24, 17), 13.0, UITheme.RARITY[Defs.Rarity.MYTHIC], fm)
			"cshop":
				ci.draw_texture_rect(Art.tex("icons/ui/mat_tool_reroll"), Rect2(ic.position + Vector2(-3, 6), Vector2(26, 26)), false)
				ci.draw_texture_rect(Art.tex("icons/ui/sigil_legendary"), Rect2(ic.position + Vector2(12, -3), Vector2(28, 28)), false)
			"exchange":
				ci.draw_texture_rect(Art.tex("icons/ui/bench_exchange"), ic, false)
			"potion":
				ci.draw_texture_rect(Art.tex("icons/ui/potion_3"), ic, false)
			"mail":
				ci.draw_texture_rect(Art.tex("icons/ui/hud_mail"), ic, false)
				if badge > 0:
					var bc: = Vector2(box.end.x - 3, box.position.y + 4)
					ci.draw_circle(bc, 8.0, Color.BLACK)
					ci.draw_circle(bc, 7.0, UITheme.BAD)
					var bt: = str(mini(badge, 99))
					var bw: = UITheme.font_bold.get_string_size(bt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
					UITheme.draw_fit(ci, UITheme.font_bold, bc + Vector2( - bw * 0.5, 4), bt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color.WHITE)



class ShardStrip:
	extends Control
	var counts: Array = []

	func _init() -> void :
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_filter = Control.MOUSE_FILTER_STOP

	func set_counts(list: Array) -> void :
		if list != counts:
			counts = list
			queue_redraw()

	func _draw() -> void :
		draw_style_box(UITheme.box(UITheme.BG, UITheme.BORDER, 1, 3), Rect2(Vector2.ZERO, size))
		var n: = Defs.SHARDS.size()
		var w: = (size.x - 12.0) / n
		for i in n:
			var have: int = int(counts[i]) if i < counts.size() else 0
			var x: = 6.0 + i * w
			draw_texture_rect(Art.tex("icons/shards/" + str(Defs.SHARDS[i]["id"])), Rect2(roundf(x + (w - 26.0) * 0.5), 5, 26, 26), false, Color.WHITE if have > 0 else Color(0.4, 0.38, 0.38, 0.6))
			var txt: = str(have)
			var tw: = UITheme.font_bold.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(roundf(x + (w - tw) * 0.5), size.y - 9.0), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, UITheme.TEXT if have > 0 else UITheme.TEXT_DIM)






const NPCS: Array = [
	{"id": "smith", "fig": "npc/smith", "glow": "e08a3c", "services": [["npc_upgrade", "smith", "up", "upgrade"], ["npc_exchange", "exchange", "", "exchange"], ["npc_cshop", "cshop", "", "cshop"], ["npc_cube", "cube", "", "cube"]]}, 
	{"id": "gem", "fig": "npc/gem", "glow": "a678e8", "services": [["npc_trade", "gem", "trade", "trade"], ["npc_socket", "gem", "socket", "socket"], 
		["npc_remove", "gem", "remove", "remove"], ["npc_cut", "gem", "cut", "cut"]]}, 


	{"id": "alchemist", "fig": "npc/alchemist", "glow": "9fc84a", "services": [["npc_brew", "alchemist", "", "brew"], ["npc_potion", "alchemist", "", "potion"]]}, 


	{"id": "relic", "fig": "npc/relic", "glow": "f2d27a", "services": [["npc_sigil", "relic", "sigil", "research"], ["npc_fuse", "fuse", "", "fuse"]]}, 
]
const NPC_W: = 860.0
const NPC_CARD_H: = 470.0
var _npc_head: Label
const NPC_ROW_H: = 116.0
const NPC_GAP: = 8.0
const NPC_PORTRAIT: = Vector2(120, 120)
const NPC_ART_H: = 184.0
const NPC_TEXT_W: = 226.0
const NPC_TILE_H: = 50.0



func _build_npc() -> void :
	var p: = _page("npc")
	var cards: Array = []
	var n: int = NPCS.size()
	var cw: float = floorf((NPC_W - (n - 1) * NPC_GAP) / n)
	var head: = UITheme.label("", 13, UITheme.TEXT_DIM)
	head.position = Vector2(0, 0)
	head.size = Vector2(NPC_W, 18)
	head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	p.add_child(head)
	_npc_head = head
	for i in n:
		var npc: Dictionary = NPCS[i]
		var glow: = Color(str(npc["glow"]))
		var card: = Panel.new()
		card.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
		card.position = Vector2(i * (cw + NPC_GAP), 24)
		card.size = Vector2(cw, NPC_CARD_H)
		card.clip_contents = true
		p.add_child(card)

		var deep: = UiFx.dark(glow, 0.09)
		var bg: = Control.new()
		bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
		bg.size = card.size
		bg.draw.connect( func() -> void :
			var top: = UiFx.dark(glow, 0.16)
			UITheme.polyc(bg, PackedVector2Array([Vector2.ZERO, Vector2(bg.size.x, 0), bg.size, Vector2(0, bg.size.y)]), PackedColorArray([top, top, deep, deep]))
			UiFx.glow_at(bg, Vector2(bg.size.x * 0.5, NPC_ART_H + 20.0), bg.size.x * 0.7, Color(glow, 0.1)))
		card.add_child(bg)
		UiFx.stage(card, glow, Vector2(0.5, 0.2), 0.3, "mote", 4, 0.5)
		var port: = NpcPortrait.new()
		port.position = Vector2(0, 0)
		port.size = Vector2(cw, NPC_ART_H)
		card.add_child(port)
		if port.use_avatar(str(npc["id"]), glow):
			port.bleed = Color(UiFx.dark(glow, 0.16), 1.0)
		else:
			port.position = Vector2((cw - NPC_PORTRAIT.x) * 0.5, 12)
			port.size = NPC_PORTRAIT
			port.setup(Art.tex(str(npc["fig"])), glow, 1.2)
		var name_l: = UITheme.label("", 20, UITheme.GOLD, true)
		name_l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
		name_l.add_theme_constant_override("outline_size", 6)
		name_l.position = Vector2(4, NPC_ART_H - 30)
		name_l.size = Vector2(cw - 8, 26)
		name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_l.clip_text = true
		card.add_child(name_l)
		var role: = UITheme.label("", 11, glow.lightened(0.35))
		role.add_theme_font_override("font", UITheme.caps_font())
		role.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
		role.add_theme_constant_override("outline_size", 4)
		role.position = Vector2(4, NPC_ART_H - 4)
		role.size = Vector2(cw - 8, 16)
		role.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		role.clip_text = true
		card.add_child(role)
		var rule: = Control.new()
		rule.mouse_filter = Control.MOUSE_FILTER_IGNORE
		rule.position = Vector2(14, NPC_ART_H + 18)
		rule.size = Vector2(cw - 28, 7)
		rule.draw.connect( func() -> void :
			var m: float = rule.size.x * 0.5
			var cl: = Color(glow, 0.0)
			var gc: = Color(glow, 0.55)
			UITheme.polyc(rule, PackedVector2Array([Vector2(0, 3), Vector2(m, 3), Vector2(m, 4), Vector2(0, 4)]), PackedColorArray([cl, gc, gc, cl]))
			UITheme.polyc(rule, PackedVector2Array([Vector2(m, 3), Vector2(rule.size.x, 3), Vector2(rule.size.x, 4), Vector2(m, 4)]), PackedColorArray([gc, cl, cl, gc]))
			UITheme.poly(rule, PackedVector2Array([Vector2(m, 0), Vector2(m + 3.5, 3.5), Vector2(m, 7), Vector2(m - 3.5, 3.5)]), UITheme.GOLD))
		card.add_child(rule)
		var say: = UITheme.label("", 12, Color(UITheme.TEXT_DIM, 0.9))
		say.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		say.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		say.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
		say.position = Vector2(10, NPC_CARD_H - 74)
		say.size = Vector2(cw - 20, 62)
		card.add_child(say)
		var frame: = Control.new()
		frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
		frame.size = card.size
		frame.draw.connect( func() -> void :
			var r: = Rect2(Vector2(0.5, 0.5), frame.size - Vector2.ONE)
			frame.draw_rect(r, Color(0, 0, 0, 0.9), false, 1.0)
			frame.draw_rect(r.grow(-1.0), Color(glow, 0.55), false, 1.0)
			frame.draw_rect(r.grow(-2.0), Color(UITheme.GOLD, 0.1), false, 1.0)
			for k in 4:
				var cx: float = 2.0 if k % 2 == 0 else frame.size.x - 2.0
				var cy: float = 2.0 if k < 2 else frame.size.y - 2.0
				var dx: float = 1.0 if k % 2 == 0 else -1.0
				var dy: float = 1.0 if k < 2 else -1.0
				var c: = Vector2(cx, cy)
				frame.draw_line(c, c + Vector2(dx * 16.0, 0), UITheme.GOLD, 2.0)
				frame.draw_line(c, c + Vector2(0, dy * 16.0), UITheme.GOLD, 2.0))
		card.add_child(frame)
		var btns: Array = []
		var services: Array = npc["services"]
		var y0: float = NPC_ART_H + 34.0
		for k in services.size():
			var b: = ServiceBtn.new()
			b.kind = str(services[k][3])
			b.accent = glow
			b.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
			b.add_theme_stylebox_override("hover", StyleBoxEmpty.new())
			b.add_theme_stylebox_override("pressed", StyleBoxEmpty.new())
			b.add_theme_stylebox_override("disabled", StyleBoxEmpty.new())
			b.position = Vector2(8, y0 + k * (NPC_TILE_H + 6.0))
			b.size = Vector2(cw - 16, NPC_TILE_H)
			var tool: String = ""
			for bt: Array in BENCH:
				if str(bt[1]) == str(services[k][1]) and str(bt[2]) == str(services[k][2]) and str(bt[3]) == str(services[k][3]):
					tool = str(bt[0])
			if tool == "" and str(services[k][3]) == "potion":
				tool = "alchemy"
			var win: String = services[k][1]
			var mode: String = services[k][2]
			var kind: String = services[k][3]
			b.pressed.connect( func() -> void :
				Sfx.play("click")
				close("npc")
				if kind == "potion":
					open_bench("alchemy")
				elif tool != "":
					open_bench(tool)
				else:
					if win == "smith":
						_smith_mode = mode
					open(win))
			card.add_child(b)
			btns.append(b)
		var used: float = y0 + (services.size() + (1 if str(npc["id"]) == "corrupt" else 0)) * (NPC_TILE_H + 6.0)
		say.position.y = maxf(used + 4.0, NPC_CARD_H - 74.0)
		say.size.y = NPC_CARD_H - 10.0 - say.position.y
		say.visible = say.size.y >= 30.0
		var entry: = {"card": card, "portrait": port, "name": name_l, "role": role, "say": say, "btns": btns}
		if str(npc["id"]) == "relic":
			var lock: = UITheme.label("?", 64, Color(UITheme.RARITY[Defs.Rarity.DIVINE], 0.85), true)
			lock.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			lock.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			lock.position = port.position
			lock.size = port.size
			lock.mouse_filter = Control.MOUSE_FILTER_IGNORE
			card.add_child(lock)
			entry["lock"] = lock
		if str(npc["id"]) == "corrupt":
			var strip: = ShardStrip.new()
			strip.position = Vector2(8, y0 + services.size() * (NPC_TILE_H + 6.0))
			strip.size = Vector2(cw - 16, NPC_TILE_H)
			card.add_child(strip)
			entry["shards"] = strip
		cards.append(entry)
	_npc = {"cards": cards}


func _refresh_npc() -> void :
	if _npc_head != null:
		_npc_head.text = ""
	for i in NPCS.size():
		var npc: Dictionary = NPCS[i]
		var c: Dictionary = _npc["cards"][i]
		c["name"].text = L.t("npc_%s_n" % str(npc["id"]))
		c["role"].text = L.t("npc_%s_role" % str(npc["id"]))
		var say_key: = "npc_%s_say" % str(npc["id"])
		c["say"].text = ""
		if c.has("lock"):

			var open_r: bool = sim.reliquary_open()
			c["lock"].visible = not open_r

			var port: NpcPortrait = c["portrait"]
			if port.fig != null:
				port.fig.modulate = Color.WHITE if open_r else Color(0.03, 0.025, 0.04, 0.92)
			port.tint = Color.WHITE if open_r else Color(0.12, 0.1, 0.14)
			port.queue_redraw()
			port.glow = Color(str(npc["glow"])) if open_r else Color("444b5e")
			if not open_r:
				c["name"].text = "???"
				c["role"].text = L.t("npc_relic_locked_role")
				c["say"].text = L.t("npc_relic_locked")
			for b: Variant in c["btns"]:
				b.disabled = not open_r
		for k in npc["services"].size():
			var key: String = npc["services"][k][0]
			c["btns"][k].set_texts(L.t(key), "")
			c["btns"][k].tooltip_text = ""
			if str(npc["services"][k][3]) == "mail":
				c["btns"][k].set_badge(sim.mail_unclaimed())
			elif str(npc["services"][k][3]) == "trade_house":
				c["btns"][k].set_badge(trade_box_count())
		if c.has("shards"):
			var counts: Array = []
			var tip: String = L.t("cor_shards_camp")
			for sh: Dictionary in Defs.SHARDS:
				counts.append(sim.shard_count(str(sh["id"])))
				tip += "\n%s  ×  %d" % [L.t("shard_" + str(sh["id"])), sim.shard_count(str(sh["id"]))]
			c["shards"].set_counts(counts)
			c["shards"].tooltip_text = tip








const BENCH: Array = [
	["upgrade", "smith", "up", "upgrade"], 
	["socket", "gem", "socket", "socket"], ["remove", "gem", "remove", "remove"], 
	["cut", "gem", "cut", "cut"], ["trade", "gem", "trade", "trade"], 
	["alchemy", "alchemist", "", "brew"], 
	["sigil", "relic", "sigil", "research"], 
	["exchange", "exchange", "", "exchange"], 
	["cshop", "cshop", "", "cshop"], 
	["fuse", "fuse", "", "fuse"], 
	["cube", "cube", "", "cube"], 
]
const BENCH_WINS: Array[String] = ["smith", "gem", "corrupt", "alchemist", "relic", "exchange", "cshop", "fuse", "cube"]
const BENCH_ROW: = Vector2(258, 46)
var _bench_last: = "upgrade"
var _bench_picks: = {}
var _bench_lists: = {}



class BenchPick:
	extends Button
	var kind: = ""
	var label: = ""
	var open: = false

	func _init() -> void :
		focus_mode = Control.FOCUS_NONE
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func set_tool(k: String, l: String) -> void :
		if k != kind or l != label:
			kind = k
			label = l
			queue_redraw()

	func _draw() -> void :
		var hot: = is_hovered() or open
		draw_style_box(UITheme.box(UITheme.BG_SLOT.lightened(0.04 if hot else 0.0), UITheme.BORDER_HI if hot else UITheme.BORDER, 1, 4), Rect2(Vector2.ZERO, size))
		draw_set_transform(Vector2(4, (size.y - 40.0 * 0.62) * 0.5), 0.0, Vector2(0.62, 0.62))
		ServiceBtn.draw_icon(self, kind, Rect2(0, 0, 40, 40))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(36, size.y * 0.5 + 5.0), label, HORIZONTAL_ALIGNMENT_LEFT, size.x - 36 - 24, 14, 
			UITheme.GOLD if hot else UITheme.TEXT)

		var c: = Vector2(size.x - 14, size.y * 0.5)
		var d: = -1.0 if open else 1.0
		UITheme.poly(self, PackedVector2Array([c + Vector2(-5, -2.5 * d), c + Vector2(5, -2.5 * d), c + Vector2(0, 3.5 * d)]), 
			UITheme.GOLD if hot else UITheme.TEXT_DIM)



class BenchList:
	extends Control
	signal picked(tool: String)
	var panel: Panel
	var btns: = {}

	func _init() -> void :
		visible = false
		mouse_filter = Control.MOUSE_FILTER_STOP
		z_index = 50
		panel = Panel.new()
		var sb: = UITheme.box(Color(UITheme.BG, 0.98), UITheme.BORDER_HI, 1, 5, 8, 8)
		sb.shadow_color = Color(0, 0, 0, 0.6)
		sb.shadow_size = 10
		panel.add_theme_stylebox_override("panel", sb)
		add_child(panel)
		var rows: = (MenuPanel.BENCH.size() + 1) / 2
		panel.size = Vector2(MenuPanel.BENCH_ROW.x * 2 + 8 * 3, rows * (MenuPanel.BENCH_ROW.y + 6) - 6 + 16)
		for i in MenuPanel.BENCH.size():
			var b: = ServiceBtn.new()
			var tool: String = MenuPanel.BENCH[i][0]
			b.kind = str(MenuPanel.BENCH[i][3])
			b.position = Vector2(8 + (i % 2) * (MenuPanel.BENCH_ROW.x + 8), 8 + (i / 2) * (MenuPanel.BENCH_ROW.y + 6))
			b.size = MenuPanel.BENCH_ROW
			b.pressed.connect( func() -> void : picked.emit(tool))
			panel.add_child(b)
			btns[tool] = b

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			hide()
			accept_event()


func _bench_add(id: String, w: GameWindow) -> void :

	var back: = Button.new()
	back.position = Vector2(10, 5)
	back.size = Vector2(30, 28)
	back.focus_mode = Control.FOCUS_NONE
	back.tooltip_text = ""
	back.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	back.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 4))
	back.add_theme_stylebox_override("hover", UITheme.box(UITheme.BG_SLOT.lightened(0.05), UITheme.BORDER_HI, 1, 4))
	back.add_theme_stylebox_override("pressed", UITheme.box(UITheme.BG_SLOT, UITheme.GOLD, 1, 4))
	back.draw.connect( func() -> void :
		var col: Color = UITheme.GOLD if back.is_hovered() else UITheme.TEXT
		var c: = back.size * 0.5
		UITheme.poly(back, PackedVector2Array([c + Vector2(-6, 0), c + Vector2(2, -7), c + Vector2(2, 7)]), col)
		back.draw_rect(Rect2(c + Vector2(1, -2), Vector2(6, 4)), col))
	back.pressed.connect( func() -> void :
		if (_fu_rit != null and _fu_rit.busy) or (_ritual != null and _ritual.busy):
			return
		Sfx.play("click")
		close_bench()
		open("npc"))
	w.body.add_child(back)
	var pick: = BenchPick.new()
	pick.position = Vector2(44, 5)
	pick.size = Vector2(224, 28)
	w.body.add_child(pick)
	var list: = BenchList.new()
	w.body.add_child(list)
	pick.pressed.connect( func() -> void :
		if list.visible:
			list.hide()
		else:
			_bench_fill(list)
			list.size = w.logical
			list.panel.position = Vector2(10, 36)
			list.show()
		pick.open = list.visible
		pick.queue_redraw())
	list.visibility_changed.connect( func() -> void :
		pick.open = list.visible
		pick.queue_redraw())
	list.picked.connect( func(tool: String) -> void :
		list.hide()
		Sfx.play("click")
		open_bench(tool))
	_bench_picks[id] = pick
	_bench_lists[id] = list


func _bench_fill(list: BenchList) -> void :
	var cur: = bench_tool()
	for b: Array in BENCH:
		var btn: ServiceBtn = list.btns[b[0]]
		btn.set_texts(L.t("bench_" + str(b[0])), L.t("bench_%s_d" % str(b[0])))
		var ok: = _bench_tool_ok(str(b[0]))
		btn.disabled = not ok or str(b[0]) == cur
		btn.tooltip_text = "" if ok else L.t("bench_locked_relic")



func _bench_tool_of(wid: String) -> String:
	match wid:
		"smith":
			return "upgrade"
		"gem":
			return _gem_mode
		"corrupt":
			return "corrupt"
		"alchemist":
			return "alchemy"
		"relic":
			return _rel_mode
		"exchange":
			return "exchange"
		"cshop":
			return "cshop"
		"fuse":
			return "fuse"
		"cube":
			return "cube"
	return "upgrade"


func bench_tool() -> String:
	for wid: String in BENCH_WINS:
		if is_open(wid):
			return _bench_tool_of(wid)
	return _bench_last


func bench_open() -> bool:
	for wid: String in BENCH_WINS:
		if is_open(wid):
			return true
	return false


func _bench_tool_ok(tool: String) -> bool:
	if tool == "sigil" or tool == "fuse":
		return sim == null or sim.reliquary_open()
	return true





func _end_rituals_of(win_id: String) -> void :
	if win_id == "smith" and _ritual != null and _ritual.busy:
		_ritual.force_end()
	if win_id == "fuse" and _fu_rit != null and _fu_rit.busy:
		_fu_rit.force_end()


func open_bench(tool: String) -> void :

	if _ritual != null and _ritual.busy and not is_open("smith"):
		_ritual.force_end()
	if _fu_rit != null and _fu_rit.busy and not is_open("fuse"):
		_fu_rit.force_end()
	if (_fu_rit != null and _fu_rit.busy) or (_ritual != null and _ritual.busy):
		return
	if not _bench_tool_ok(tool):
		tool = "upgrade"
	for b: Array in BENCH:
		if str(b[0]) != tool:
			continue
		match str(b[1]):
			"smith":
				_smith_mode = str(b[2])
				open("smith")
			"gem":
				open_gem(str(b[2]))
			"corrupt":
				open_corrupt()
			"relic":
				open_relic(-1, str(b[2]))
			_:
				open(str(b[1]))
		return


func close_bench() -> void :
	for wid: String in BENCH_WINS:
		close(wid)


func _refresh_bench() -> void :
	for wid: String in BENCH_WINS:
		if not is_open(wid):
			continue
		var tool: = _bench_tool_of(wid)
		_bench_last = tool
		for b: Array in BENCH:
			if str(b[0]) == tool:
				_bench_picks[wid].set_tool(str(b[3]), L.t("bench_" + tool))








const NAV_TABS: Array[String] = ["inv", "skills", "abil", "npc", "minion", "stash", "world", "trade"]
const NAV_TOP: Array[String] = ["profile", "rank", "bestiary", "mail", "log", "guide", "opt"]
const NAV_ICON: = {"life": "icons/ui/nav_life", "paragon": "icons/ui/nav_paragon", "inv": "icons/ui/nav_inv", "skills": "icons/ui/nav_skills", "abil": "icons/ui/nav_abil", "npc": "icons/ui/nav_npc", 
	"minion": "icons/ui/nav_minion", "stash": "icons/ui/nav_stash", "world": "icons/ui/nav_world", "auction": "icons/ui/hud_auction", "trade": "icons/ui/nav_trade", 
	"profile": "icons/ui/hud_profile", "rank": "icons/ui/nav_rank", "mail": "icons/ui/hud_mail", "log": "icons/ui/nav_log", "guide": "icons/ls/search", "bestiary": "icons/ui/nav_bestiary", 
	"opt": "icons/ui/nav_opt", "shop": "icons/ui/nav_shop", "loot": "icons/ui/nav_loot"}
const OVERLAY: Array[String] = ["dev", "offline", "terms"]
const NO_NAV: Array[String] = ["loot", "potion", "offline", "dev", "terms", "pouch", "lfilter", "news"]
const NAV_TOP_H: = 34.0
const NAV_BOT_H: = 4.0
var _nav: = {}
signal nav_requested(id: String)
var last_main: = "inv"



static func nav_tab_of(id: String) -> String:
	match id:
		"char":
			return "inv"
		"smith", "gem", "corrupt", "alchemist", "relic", "fuse", "cube":
			return "npc"
		"mail", "auction":
			return "trade"
	return id


func _nav_add(id: String, w: GameWindow) -> void :
	var top: = Control.new()
	top.mouse_filter = Control.MOUSE_FILTER_PASS
	top.draw.connect( func() -> void :

		var r: = Rect2(Vector2(8, 2), top.size - Vector2(16, 6))
		top.draw_style_box(UITheme.box(Color(UITheme.BG, 0.94), UITheme.BORDER_HI, 1, 5), r)
		top.draw_line(r.position + Vector2(10, r.size.y - 1), r.end - Vector2(10, 1), Color(UITheme.GOLD, 0.25), 1.0))
	var gold_ic: = TextureRect.new()
	gold_ic.texture = Art.tex("icons/ui/gold")
	gold_ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	gold_ic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	gold_ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(gold_ic)
	gold_ic.position = Vector2(18, 7)
	gold_ic.size = Vector2(18, 18)
	var gold: = UITheme.label("", 14, UITheme.GOLD)
	gold.add_theme_font_override("font", UITheme.font_bold)
	gold.position = Vector2(40, 6)
	gold.size = Vector2(110, 20)
	top.add_child(gold)
	var key_ic: = TextureRect.new()
	key_ic.texture = Art.tex("icons/ui/key")
	key_ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	key_ic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	key_ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(key_ic)
	key_ic.size = Vector2(16, 16)
	var keys: = UITheme.label("", 14, UITheme.TEXT)
	keys.add_theme_font_override("font", UITheme.font_bold)
	top.add_child(keys)

	var star_btn: = Button.new()
	star_btn.flat = true
	star_btn.focus_mode = Control.FOCUS_NONE
	star_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	star_btn.size = Vector2(96, 22)
	star_btn.tooltip_text = ""
	star_btn.mouse_entered.connect(star_btn.queue_redraw)
	star_btn.mouse_exited.connect(star_btn.queue_redraw)
	star_btn.pressed.connect( func() -> void : open_shop("stars"))
	star_btn.draw.connect( func() -> void :
		var hot: bool = star_btn.is_hovered()
		if hot:
			star_btn.draw_rect(Rect2(Vector2.ZERO, star_btn.size), Color(0.6, 0.55, 1.0, 0.12))
		star_btn.draw_texture_rect(Art.tex("icons/ui/star"), Rect2(2, 2, 18, 18), false)
		var n: int = int(ShopData.norm(sim.st.get("shop", {}))["stars"]) if sim != null else 0
		UITheme.draw_fit(star_btn, UITheme.font_bold, Vector2(24, 17), L.num(n), HORIZONTAL_ALIGNMENT_LEFT, star_btn.size.x - 26, 14, Color(0.86, 0.83, 1.0) if not hot else Color.WHITE))
	top.add_child(star_btn)
	var tops: = {}
	for k in NAV_TOP.size():
		var tid: String = NAV_TOP[k]
		var b: = Hud.HudIconBtn.new()
		b.tex = Art.tex(str(NAV_ICON[tid]))
		b.size = Vector2(28, 24)
		b.pressed.connect( func() -> void : nav_requested.emit(tid))
		b.visible = false
		top.add_child(b)
		tops[tid] = b
	var mail: = UITheme.outline(UITheme.label("", 11, Color.WHITE), 3)
	mail.visible = false
	mail.add_theme_font_override("font", UITheme.font_bold)
	mail.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(mail)
	var bot: = Control.new()
	bot.mouse_filter = Control.MOUSE_FILTER_PASS
	bot.draw.connect( func() -> void :

		var r: = Rect2(Vector2(0, 1), bot.size - Vector2(0, 3))
		bot.draw_style_box(UITheme.box(Color(0.023, 0.026, 0.037, 0.92), Color(UITheme.BORDER, 0.85), 1, 4), r)
		var m: float = r.size.x * 0.5
		var cl: = Color(UITheme.GOLD, 0.0)
		var gc: = Color(UITheme.GOLD, 0.35)
		UITheme.polyc(bot, PackedVector2Array([Vector2(8, 2), Vector2(m, 2), Vector2(m, 3), Vector2(8, 3)]), PackedColorArray([cl, gc, gc, cl]))
		UITheme.polyc(bot, PackedVector2Array([Vector2(m, 2), Vector2(r.size.x - 8, 2), Vector2(r.size.x - 8, 3), Vector2(m, 3)]), PackedColorArray([gc, cl, cl, gc])))
	var tabs: = {}
	bot.visible = false
	for k in (0 if NAV_BOT_H < 20.0 else NAV_TABS.size()):
		var tid2: String = NAV_TABS[k]
		var b2: = NavTab.new(Art.tex(str(NAV_ICON[tid2])), 56.0)
		b2.pressed.connect( func() -> void :
			Sfx.play("click")
			nav_requested.emit(tid2))
		bot.add_child(b2)
		tabs[tid2] = b2
	w.set_nav(top, NAV_TOP_H, bot, NAV_BOT_H)
	w.anchored = true
	_nav[id] = {"top_c": top, "bot_c": bot, "gold": gold, "keys": keys, "key_ic": key_ic, "tabs": tabs, "top": tops, "mail": mail, "stars": star_btn}
	top.resized.connect( func() -> void : _nav_layout(id))
	bot.resized.connect( func() -> void : _nav_layout(id))
	_nav_layout(id)


func _nav_layout(id: String) -> void :
	var n: Dictionary = _nav[id]
	var top: Control = n["top_c"]
	var bot: Control = n["bot_c"]
	var x: float = top.size.x - 14.0
	for k in range(NAV_TOP.size() - 1, -1, -1):
		var b: Control = n["top"][NAV_TOP[k]]
		x -= b.size.x
		b.position = Vector2(x, 5)
		x -= 3.0
	var mb: Control = n["top"]["mail"]
	(n["mail"] as Label).position = mb.position + Vector2(mb.size.x - 10, -4)
	(n["key_ic"] as Control).position = Vector2(150, 8)
	(n["keys"] as Control).position = Vector2(170, 6)
	(n["stars"] as Control).position = Vector2(206, 5)
	var tw: float = minf(56.0, floorf((bot.size.x - 8.0) / NAV_TABS.size()) - 2.0)
	var gap: = 2.0
	if n["tabs"].is_empty():
		return
	for t3: String in NAV_TABS:
		(n["tabs"][t3] as Control).size.x = tw
	var total: float = NAV_TABS.size() * tw + (NAV_TABS.size() - 1) * gap
	if total > bot.size.x:
		gap = maxf(1.0, (bot.size.x - NAV_TABS.size() * tw) / float(NAV_TABS.size() - 1))
		total = NAV_TABS.size() * tw + (NAV_TABS.size() - 1) * gap
	var x0: float = roundf((bot.size.x - total) * 0.5)
	for k in NAV_TABS.size():
		(n["tabs"][NAV_TABS[k]] as Control).position = Vector2(x0 + k * (tw + gap), 4)
	bot.queue_redraw()




func nav_state(tid: String, cur: String = "") -> Array:
	if sim == null:
		return [false, "", UITheme.TEXT, false]
	if cur == "":
		for id: String in open_ids():
			if id != "dev":
				cur = nav_tab_of(id)
	var st: Dictionary = sim.st
	var badge: = ""
	var bcol: = UITheme.TEXT
	var mark: = false
	match tid:
		"inv":
			badge = str(st["inv"].size())
			if st["inv"].size() >= sim.inv_cap():
				bcol = UITheme.BAD
		"skills":
			var free: int = sim.skill_points_free()
			badge = str(free) if free > 0 else ""
			bcol = UITheme.GOLD
			mark = free > 0
		"life":
			mark = sim.life_any_learnable()
		"paragon":
			var pfree: int = sim.paragon_points_free() if paragon_unlocked() else 0
			badge = str(pfree) if pfree > 0 else ""
			bcol = UITheme.GOLD
			mark = pfree > 0
		"stash":
			badge = ""

			var fresh: int = sim.stash_new_n("sigil") + sim.stash_new_n("charm")
			if fresh > 0:
				mark = true
				badge = str(mini(fresh, 99))
		"trade":
			var ready: int = trade_box_count() + sim.mail_unclaimed()
			mark = ready > 0
			badge = str(mini(ready, 99)) if ready > 0 else ""
	return [tid == cur, badge, bcol, mark]


func _refresh_nav() -> void :

	for nid: String in _nav:
		(_nav[nid]["top_c"] as Control).visible = sim != null
		(_nav[nid]["bot_c"] as Control).visible = sim != null
	if sim == null:
		return
	var st: Dictionary = sim.st
	for id: String in _nav:
		if not is_open(id):
			continue
		var n: Dictionary = _nav[id]
		var cur: = nav_tab_of(id)
		var gold: int = int(st["hero"]["gold"])
		UiFx.roll_number(n["gold"] as Label, gold)
		(n["keys"] as Label).text = str(sim.keys())
		var sb: Control = n["stars"]
		sb.visible = shop_client != null and shop_client.active()
		sb.queue_redraw()
		for tid: String in (NAV_TABS if not n["tabs"].is_empty() else []):
			var b: Hud.IconBtn = n["tabs"][tid]
			var ns: = nav_state(tid, cur)
			b.set_state(ns[0], ns[1], ns[2], ns[3])
			b.locked = tid == "trade" and trade_locked
			b.tooltip_text = L.t("trade_locked_tip") if b.locked else ""
			(b as NavTab).set_label(L.t("nav_" + tid).to_upper())
		for tid2: String in NAV_TOP:
			var tb: Hud.HudIconBtn = n["top"][tid2]
			tb.on = tid2 == id or (tid2 == "profile" and id == "profile")
			tb.tooltip_text = ""
			tb.queue_redraw()
		var mails: int = sim.mail_unclaimed()
		(n["mail"] as Label).text = str(mails) if mails > 0 else ""





class NavTab:
	extends Hud.IconBtn
	var label: = ""

	func _init(tex: Texture2D, width: float = 56.0) -> void :
		super (tex, width)
		size = Vector2(width, 54)

	func set_label(t: String) -> void :
		if t != label:
			label = t
			queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		if active:
			var t0: = UiFx.dark(UITheme.GOLD, 0.26)
			var t1: = UiFx.dark(UITheme.GOLD, 0.08)
			UITheme.polyc(self, PackedVector2Array([r.position, Vector2(r.end.x, 0), r.end, Vector2(0, r.end.y)]), PackedColorArray([t1, t1, t0, t0]))
			draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(UITheme.GOLD, 0.55), false, 1.0)
			draw_rect(Rect2(6, size.y - 3, size.x - 12, 2), UITheme.GOLD)
		elif _hover and not locked:
			draw_rect(r, Color(1, 1, 1, 0.05))
			draw_rect(Rect2(Vector2(0.5, 0.5), size - Vector2.ONE), Color(UITheme.BORDER_HI, 0.6), false, 1.0)
		if (_hover or active) and not locked:
			UiFx.glow_at(self, Vector2(size.x * 0.5, 19.0), 24.0, Color(UITheme.GOLD, 0.28 if _hover else 0.2))
		var m: = Color.WHITE if _hover or active else Color(0.78, 0.75, 0.7)
		if locked:
			m = Color(0.45, 0.43, 0.42, 0.75)
		var ts0: = icon.get_size()
		var k: float = minf(1.0, 30.0 / maxf(ts0.x, ts0.y))
		var isz: = ts0 * k
		draw_texture_rect(icon, Rect2(floorf((size.x - isz.x) * 0.5), floorf(4.0 + (30.0 - isz.y) * 0.5) - (1.0 if _hover else 0.0), isz.x, isz.y), false, m)
		if label != "":
			var f: Font = UITheme.caps_font()
			var fs: = 9
			var tw: float = f.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
			if tw > size.x - 4.0:
				fs = 8
				tw = f.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
			var col: Color = UITheme.GOLD if active else (UITheme.TEXT if _hover else UITheme.TEXT_DIM)
			if locked:
				col = Color(UITheme.TEXT_DIM, 0.5)
			UITheme.draw_fit(self, f, Vector2(roundf((size.x - tw) * 0.5), size.y - 8.0), label, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)
		if mark and not locked:
			UITheme.draw_alert(self, Vector2(size.x - 10.0, 9.0), badge, 7.5)
		elif badge != "":
			var bf: = UITheme.font_bold
			var bs: = bf.get_string_size(badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 11)
			var bp: = Vector2(size.x - bs.x - 4, 15)
			UITheme.draw_fit_outline(self, bf, bp, badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, 4, Color.BLACK)
			UITheme.draw_fit(self, bf, bp, badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, badge_col)
		if locked:
			var c: = Vector2(size.x * 0.5, 22.0)
			draw_arc(c + Vector2(0, -4), 5.0, PI, TAU, 12, Color.BLACK, 4.5, true)
			draw_arc(c + Vector2(0, -4), 5.0, PI, TAU, 12, UITheme.GOLD, 2.2, true)
			draw_rect(Rect2(c.x - 8, c.y - 4, 16, 12), Color.BLACK)
			draw_rect(Rect2(c.x - 7, c.y - 3, 14, 10), UITheme.GOLD)


class GemCell:
	extends Control
	signal pressed(id: String)
	var id: = ""
	var count: = 0
	var selected: = false
	var craftable: = false
	var label: = ""
	var label_ok: = true

	func _init(gem: String, px: float) -> void :
		id = gem
		custom_minimum_size = Vector2(px, px)
		size = Vector2(px, px)
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

	func set_state(n: int, sel: bool, is_ready: bool = false) -> void :
		if n == count and sel == selected and is_ready == craftable and tooltip_text != "":
			return
		count = n
		selected = sel
		craftable = is_ready
		tooltip_text = L.gem_tip(id, n)
		queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			pressed.emit(id)
			accept_event()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		var col: Color = UITheme.gem_color(id)
		var lit: bool = count > 0 or label != ""
		draw_rect(r, UITheme.BG_SLOT)
		if lit:
			draw_rect(Rect2(1, 1, size.x - 2, size.y - 2), Color(col, 0.1))
		var pad: = 3.0
		draw_texture_rect(Art.tex("icons/gems/" + id), Rect2(pad, pad, size.x - pad * 2, size.y - pad * 2), false, Color(1, 1, 1, 1.0 if lit else 0.22))
		draw_rect(r, UITheme.GOLD if selected else Color(col if lit else UITheme.BORDER, 0.6), false, 2.0 if selected else 1.0)
		if lit:
			var txt: = label if label != "" else str(count)
			var fs: = 14 if label != "" else 12
			var f: = UITheme.font_bold
			var ts: = f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs)
			var p: = Vector2(size.x - ts.x - 3, size.y - 4)
			UITheme.draw_fit_outline(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color.BLACK)
			UITheme.draw_fit(self, f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, UITheme.TEXT if label == "" else (UITheme.GOLD if label_ok else UITheme.BAD))
		if craftable:

			UITheme.poly(self, PackedVector2Array([Vector2(1, 1), Vector2(13, 1), Vector2(1, 13)]), UITheme.GOLD)
			draw_line(Vector2(13, 1), Vector2(1, 13), Color("1b243d"), 1.0)



class SocketPip:
	extends Control
	signal pressed(idx: int)
	var idx: = 0
	var gem: = ""
	var selected: = false

	func _init(i: int, px: float) -> void :
		idx = i
		custom_minimum_size = Vector2(px, px)
		size = Vector2(px, px)

	func set_state(g: String, sel: bool, tip: String) -> void :
		gem = g
		selected = sel
		tooltip_text = tip
		queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			pressed.emit(idx)
			accept_event()

	func _draw() -> void :
		var c: = size * 0.5
		var rad: = size.x * 0.5 - 2.0
		draw_circle(c, rad, UITheme.BG)
		draw_arc(c, rad, 0, TAU, 28, UITheme.GOLD if selected else (UITheme.gem_color(gem) if gem != "" else UITheme.BORDER), 2.0 if selected else 1.5)
		if gem != "":
			var pad: = 5.0
			draw_texture_rect(Art.tex("icons/gems/" + gem), Rect2(pad, pad, size.x - pad * 2, size.y - pad * 2), false)
		else:
			draw_arc(c, rad * 0.35, 0, TAU, 16, Color(UITheme.BORDER, 0.7), 1.0)



class ShopCard:
	extends Control
	signal buy(id: String, n: int)
	const LOTS: Array[int] = [1, 10, 100]
	var id: = ""
	var owned: = -1
	var gold: = -1
	var btns: Array = []

	func _init(gem: String, sz: Vector2) -> void :
		id = gem
		size = sz
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		var bw: = floorf((sz.x - 20.0 - 5.0 * (LOTS.size() - 1)) / LOTS.size())
		for i in LOTS.size():
			var b: = Button.new()
			b.focus_mode = Control.FOCUS_NONE
			b.clip_text = true
			b.add_theme_font_size_override("font_size", 12)
			b.size = Vector2(bw, 26)
			b.position = Vector2(10 + i * (bw + 5.0), sz.y - 34.0)
			var lot: int = LOTS[i]
			b.pressed.connect( func() -> void : buy.emit(id, lot))
			add_child(b)
			btns.append(b)

	func price() -> int:
		return int(GemData.GEMS[id]["value"])

	func set_state(n_owned: int, n_gold: int) -> void :
		if n_owned == owned and n_gold == gold:
			return
		owned = n_owned
		gold = n_gold
		for i in LOTS.size():
			btns[i].text = L.t("gem_buy_n", [LOTS[i]])
			btns[i].disabled = gold < price() * LOTS[i]
			btns[i].tooltip_text = ""
		queue_redraw()

	func _draw() -> void :
		var col: Color = UITheme.gem_color(id)
		draw_style_box(UITheme.box(UITheme.BG_SLOT, Color(col, 0.42), 1, 4), Rect2(Vector2.ZERO, size))
		draw_rect(Rect2(1, 1, size.x - 2, 60), Color(col, 0.055))
		draw_line(Vector2(10, 61), Vector2(size.x - 10, 61), Color(col, 0.22), 1.0)
		var ib: = Rect2(10, 8, 46, 46)
		draw_style_box(UITheme.box(UITheme.BG, Color(col, 0.6), 1, 3), ib)
		draw_texture_rect(Art.tex("icons/gems/" + id), ib.grow(-3), false)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(66, 26), L.gem(id), HORIZONTAL_ALIGNMENT_LEFT, size.x - 76, 15, col.lerp(UITheme.TEXT, 0.25))
		draw_texture_rect(Art.tex("icons/ui/gold"), Rect2(65, 33, 17, 17), false)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(86, 47), L.num(price()), HORIZONTAL_ALIGNMENT_LEFT, -1, 14, UITheme.GOLD)
		var have: = L.t("gem_have", [owned])
		UITheme.draw_fit(self, UITheme.font_body, Vector2(10, 47), have, HORIZONTAL_ALIGNMENT_RIGHT, size.x - 20, 12, UITheme.TEXT if owned > 0 else UITheme.TEXT_DIM)
		var g: Dictionary = GemData.GEMS[id]
		var kinds: Array[String] = ["weapon", "armor", "acc"]
		for i in kinds.size():
			var y: = 78.0 + i * 16.0
			UITheme.draw_fit(self, UITheme.font_body, Vector2(12, y), L.t("gem_short_" + kinds[i]), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, UITheme.TEXT_DIM)
			UITheme.draw_fit(self, UITheme.font_body, Vector2(66, y), L.stat_line(str(g[kinds[i]][0]), int(g[kinds[i]][1])), HORIZONTAL_ALIGNMENT_LEFT, size.x - 76, 12, UITheme.TEXT)




class CraftGrid:
	extends Control
	const LABEL_W: = 92.0
	const PITCH: = 68.0
	const ROW: = 54.0
	const CELL: = 44.0
	const TOP: = 40.0
	var sel: = ""

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS

	static func cell_pos(type_idx: int, tier: int) -> Vector2:
		return Vector2(LABEL_W + (tier - 1) * PITCH, TOP + type_idx * ROW)

	func set_sel(id: String) -> void :
		if id != sel:
			sel = id
			queue_redraw()

	func _draw() -> void :
		for tier in range(1, GemData.TIERS + 1):
			var x: = LABEL_W + (tier - 1) * PITCH
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(x - 12, 12), L.t("gem_tier_%d" % tier), HORIZONTAL_ALIGNMENT_CENTER, CELL + 24, 12, UITheme.TEXT)
			if tier >= 2:
				var cost: String = L.short(int(GemData.CRAFT_GOLD[tier - 2]))
				var cw: float = UITheme.font_body.get_string_size(cost, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
				var cx: = roundf(x + CELL * 0.5 - (cw + 14.0) * 0.5)
				draw_texture_rect(Art.tex("icons/ui/gold"), Rect2(cx, 17, 12, 12), false)
				UITheme.draw_fit(self, UITheme.font_body, Vector2(cx + 14.0, 27), cost, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, UITheme.TEXT_DIM)
		draw_line(Vector2(0, 33), Vector2(size.x, 33), Color(UITheme.BORDER_HI, 0.3), 1.0)
		for ti in GemData.TYPES.size():
			var type: String = GemData.TYPES[ti]
			var col: Color = UITheme.gem_color(type + "1")
			var y: = TOP + ti * ROW
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(0, y + CELL * 0.5 + 5.0), L.t("gem_" + type), HORIZONTAL_ALIGNMENT_LEFT, LABEL_W - 8, 14, col.lerp(UITheme.TEXT, 0.2))
			for tier in range(1, GemData.TIERS):
				var live: bool = sel == "%s%d" % [type, tier]
				var c: Color = UITheme.GOLD if live else Color(UITheme.BORDER_HI, 0.55)
				var a: = Vector2(LABEL_W + (tier - 1) * PITCH + CELL + 5.0, y + CELL * 0.5)
				var b: = a + Vector2(PITCH - CELL - 10.0, 0)
				draw_line(a, b - Vector2(4, 0), c, 2.0 if live else 1.0)
				UITheme.poly(self, PackedVector2Array([b, b + Vector2(-6, -4), b + Vector2(-6, 4)]), c)


const GEM_MODES: Array[String] = ["trade", "socket", "remove", "cut"]
const GEM_TOP: = 36.0
const GEM_CELL: = 36.0
const GEM_W: = 772.0
const GEM_SHOP_H: = 150.0








func _build_gem() -> void :
	var p: = _page("gem")
	var tabs: Array = []
	for k in GEM_MODES.size():
		var tb: = Button.new()
		tb.toggle_mode = true
		tb.position = Vector2(k * 144, 0)
		tb.size = Vector2(140, 28)
		tb.focus_mode = Control.FOCUS_NONE
		tb.add_theme_font_size_override("font_size", 13)
		var mode: String = GEM_MODES[k]
		tb.pressed.connect( func() -> void : open_gem(mode))
		p.add_child(tb)
		tabs.append(tb)
	var purse: = MatRow.new()
	purse.centered = false
	purse.position = Vector2(4 * 144 + 6, 1)
	purse.size = Vector2(GEM_W - 4 * 144 - 6, 26)
	p.add_child(purse)
	var box: = Panel.new()
	box.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	box.set_meta("keep_box", true)
	box.position = Vector2(0, GEM_TOP)
	box.size = Vector2(SMITH_LEFT, 540 - GEM_TOP)
	p.add_child(box)

	var gem_col: Color = UiFx.accent("gem")
	var back: = UiFx.Backdrop.new(gem_col)
	back.size = box.size
	back.focus = Vector2(0.5, 74.0 / box.size.y)
	back.glow = 0.5
	box.add_child(back)
	var gmotes: = UiFx.Motes.new("rune", gem_col.lightened(0.25), 7, 0.55)
	gmotes.position = Vector2(4, 4)
	gmotes.size = box.size - Vector2(8, 8)
	gmotes.seed_n = 11
	box.add_child(gmotes)
	var halo: = UiFx.Halo.new()
	halo.col = gem_col
	halo.cols = GemData.TYPES.map( func(t: String) -> Color: return UITheme.GEM[t])
	halo.size = Vector2(236, 120)
	halo.position = Vector2((SMITH_LEFT - 236) * 0.5, 74 - 60)
	halo.ring = 0.44
	halo.squash = 0.26
	box.add_child(halo)
	var head: = UITheme.label("", 16, gem_col.lightened(0.35), true)
	head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	head.position = Vector2(0, 8)
	head.size = Vector2(SMITH_LEFT, 22)
	UITheme.outline(head, 4, Color(0, 0, 0, 0.6))
	box.add_child(head)
	var slot: = ItemSlot.new(72)
	slot.ctx = "gem"
	slot.position = Vector2((SMITH_LEFT - 72) * 0.5, 38)
	_wire_hover(slot)
	slot.clicked.connect( func(_s: ItemSlot, _b: int, _d: bool) -> void :
		_gem_item = -1
		_gem_pip = -1
		_gem_msg = ""
		refresh())
	box.add_child(slot)

	var src: = GemCell.new("ruby1", 48)
	src.position = Vector2(34, 50)
	src.mouse_default_cursor_shape = Control.CURSOR_ARROW
	box.add_child(src)
	var arrow: = UITheme.label("→", 24, UITheme.GOLD)
	arrow.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	arrow.position = Vector2(84, 56)
	arrow.size = Vector2(56, 30)
	box.add_child(arrow)
	var big: = GemCell.new("ruby1", 72)
	big.position = Vector2(142, 38)
	big.mouse_default_cursor_shape = Control.CURSOR_ARROW
	box.add_child(big)
	var place: = UITheme.label("", 14, UITheme.TEXT_DIM)
	place.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	place.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	place.position = Vector2(14, 122)
	place.size = Vector2(SMITH_LEFT - 28, 120)
	box.add_child(place)
	var name_l: = UITheme.label("", 15, UITheme.TEXT)
	name_l.add_theme_font_override("font", UITheme.font_bold)
	name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_l.clip_text = true
	name_l.position = Vector2(8, 116)
	name_l.size = Vector2(SMITH_LEFT - 16, 20)
	box.add_child(name_l)
	var sub: = UITheme.label("", 13, UITheme.TEXT_DIM)
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sub.position = Vector2(10, 138)
	sub.size = Vector2(SMITH_LEFT - 20, 36)
	box.add_child(sub)
	var pips: Array = []
	for i in 3:
		var pip: = SocketPip.new(i, 40)
		pip.position = Vector2(SMITH_LEFT * 0.5 - 66 + i * 46, 178)
		pip.pressed.connect(_on_gem_pip)
		box.add_child(pip)
		pips.append(pip)
	var info: = RichTextLabel.new()
	info.bbcode_enabled = true
	info.scroll_active = false
	info.mouse_filter = Control.MOUSE_FILTER_IGNORE
	info.position = Vector2(14, 226)
	info.size = Vector2(SMITH_LEFT - 28, 150)
	box.add_child(info)
	var btns: Array = []
	for i in 3:
		var b: = Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_size_override("font_size", 14)
		var n: = i
		b.pressed.connect( func() -> void : _on_gem_btn(n))
		box.add_child(b)
		btns.append(b)
	btns[0].position = Vector2(20, 384)
	btns[0].size = Vector2(SMITH_LEFT - 40, 34)
	btns[1].position = Vector2(20, 424)
	btns[1].size = Vector2(SMITH_LEFT - 40, 30)
	btns[2].position = Vector2(20, 458)
	btns[2].size = Vector2(SMITH_LEFT - 40, 26)
	btns[2].add_theme_font_size_override("font_size", 13)
	var result: = UITheme.label("", 14, UITheme.GREEN)
	result.add_theme_font_override("font", UITheme.font_bold)
	result.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	result.clip_text = true
	p.add_child(result)

	var x0: = SMITH_LEFT + 14.0
	var eq_l: = UITheme.label("", 14, UITheme.TEXT_DIM)
	eq_l.position = Vector2(x0, GEM_TOP)
	p.add_child(eq_l)
	for n2 in Defs.EQUIP_SLOTS.size():
		var s: = ItemSlot.new(INV_SLOT)
		s.ctx = "gem"
		s.position = Vector2(x0 + n2 * 46.0, GEM_TOP + 20)
		_wire_hover(s)
		s.clicked.connect(_on_gem_item_clicked)
		p.add_child(s)
		_gem_eq.append(s)
	var inv_l: = UITheme.label("", 14, UITheme.TEXT_DIM)
	inv_l.position = Vector2(x0, GEM_TOP + 70)
	p.add_child(inv_l)
	for n3 in Defs.INV_CAP:
		var s2: = ItemSlot.new(INV_SLOT)
		s2.ctx = "gem"
		s2.position = Vector2(x0 + (n3 % SMITH_COLS) * 46.0, GEM_TOP + 90 + (n3 / SMITH_COLS) * 46.0)
		_wire_hover(s2)
		s2.clicked.connect(_on_gem_item_clicked)
		p.add_child(s2)
		_gem_inv.append(s2)

	var shop: = Control.new()
	shop.position = Vector2(0, GEM_TOP)
	shop.size = Vector2(GEM_W, 24 + 2 * GEM_SHOP_H + 8)
	p.add_child(shop)
	var shop_head: = SectionHead.new()
	shop_head.position = Vector2(0, 2)
	shop_head.size = Vector2(GEM_W, 18)
	shop.add_child(shop_head)
	var cards: Array = []
	var card_w: = floorf((GEM_W - 16.0) / 3.0)
	for ti in GemData.TYPES.size():
		var card: = ShopCard.new("%s%d" % [GemData.TYPES[ti], GemData.SHOP_TIER], Vector2(card_w, GEM_SHOP_H))
		card.position = Vector2((ti % 3) * (card_w + 8.0), 24 + (ti / 3) * (GEM_SHOP_H + 8.0))
		card.buy.connect(_gem_buy)
		shop.add_child(card)
		cards.append(card)

	var pouch: = Control.new()
	p.add_child(pouch)
	var pouch_head: = SectionHead.new()
	pouch_head.position = Vector2(0, 2)
	pouch.add_child(pouch_head)
	var grid: = CraftGrid.new()
	grid.position = Vector2(0, 26)
	pouch.add_child(grid)
	for ti in GemData.TYPES.size():
		for tier in range(1, GemData.TIERS + 1):
			var gid: = "%s%d" % [GemData.TYPES[ti], tier]
			var cell: = GemCell.new(gid, GEM_CELL)
			cell.pressed.connect(_on_gem_cell)
			pouch.add_child(cell)
			_gem_cells[gid] = cell
	var craft_note: = UITheme.label("", 13, UITheme.TEXT_DIM)
	craft_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	pouch.add_child(craft_note)

	var sell: = Panel.new()
	sell.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 4))
	sell.position = Vector2(0, 488)
	sell.size = Vector2(GEM_W, 52)
	p.add_child(sell)
	var sell_cell: = GemCell.new("ruby1", 40)
	sell_cell.position = Vector2(6, 6)
	sell_cell.mouse_default_cursor_shape = Control.CURSOR_ARROW
	sell.add_child(sell_cell)
	var sell_name: = UITheme.label("", 14, UITheme.TEXT)
	sell_name.add_theme_font_override("font", UITheme.font_bold)
	sell_name.position = Vector2(56, 6)
	sell_name.size = Vector2(300, 20)
	sell.add_child(sell_name)
	var sell_sub: = UITheme.label("", 13, UITheme.TEXT_DIM)
	sell_sub.position = Vector2(56, 26)
	sell_sub.size = Vector2(330, 18)
	sell.add_child(sell_sub)
	var sell_hint: = UITheme.label("", 14, UITheme.TEXT_DIM)
	sell_hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	sell_hint.position = Vector2(14, 0)
	sell_hint.size = Vector2(GEM_W - 28, 52)
	sell.add_child(sell_hint)
	var sell_btns: Array = []
	for i in 2:
		var sb: = Button.new()
		sb.focus_mode = Control.FOCUS_NONE
		sb.add_theme_font_size_override("font_size", 13)
		sb.size = Vector2(150, 32)
		sb.position = Vector2(GEM_W - 10 - (2 - i) * 150 - (1 - i) * 8, 10)
		var all: = i == 1
		sb.pressed.connect( func() -> void : _gem_sell(all))
		sell.add_child(sb)
		sell_btns.append(sb)
	_gem = {"back": back, "gmotes": gmotes, "halo": halo, "tabs": tabs, "purse": purse, "box": box, "head": head, "slot": slot, "src": src, "arrow": arrow, "big": big, "place": place, "name": name_l, "sub": sub, 
		"pips": pips, "info": info, "btns": btns, "result": result, "eq_l": eq_l, "inv_l": inv_l, "shop": shop, "shop_head": shop_head, "cards": cards, 
		"pouch": pouch, "pouch_head": pouch_head, "grid": grid, "craft_note": craft_note, 
		"sell": sell, "sell_cell": sell_cell, "sell_name": sell_name, "sell_sub": sell_sub, "sell_hint": sell_hint, "sell_btns": sell_btns, "laid": ""}




func _layout_gem(rows: int) -> void :
	var n: = _gem
	var key: = "%s/%d" % [_gem_mode, rows]
	if n["laid"] == key:
		return
	n["laid"] = key
	var x0: = SMITH_LEFT + 14.0
	var item_mode: bool = _gem_mode == "socket" or _gem_mode == "remove"
	var w: float = GEM_W if _gem_mode == "trade" else GEM_W - x0
	match _gem_mode:
		"trade":
			n["pouch"].position = Vector2(0, GEM_TOP + 24 + 2 * GEM_SHOP_H + 8 + 10)
		"cut":
			n["pouch"].position = Vector2(x0, GEM_TOP)
		_:
			n["pouch"].position = Vector2(x0, GEM_TOP + 90 + rows * 46.0 + 8.0)
	n["pouch"].size = Vector2(w, 540 - n["pouch"].position.y)
	n["pouch_head"].size = Vector2(w, 18)
	n["grid"].visible = _gem_mode == "cut"
	n["grid"].size = Vector2(w, CraftGrid.TOP + GemData.TYPES.size() * CraftGrid.ROW)
	n["craft_note"].visible = _gem_mode == "cut"
	n["craft_note"].position = Vector2(0, 26 + CraftGrid.TOP + GemData.TYPES.size() * CraftGrid.ROW + 4)
	n["craft_note"].size = Vector2(w, 60)
	var per_row: int = 3 if _gem_mode == "trade" else 2
	var group: float = 6 * (GEM_CELL + 3.0) - 3.0
	var step: float = (w - per_row * group) / (per_row - 1) + group if _gem_mode == "trade" else group + 17.0
	for ti in GemData.TYPES.size():
		for tier in range(1, GemData.TIERS + 1):
			var cell: GemCell = _gem_cells["%s%d" % [GemData.TYPES[ti], tier]]
			if _gem_mode == "cut":
				cell.size = Vector2(CraftGrid.CELL, CraftGrid.CELL)
				cell.position = Vector2(0, 26) + CraftGrid.cell_pos(ti, tier)
			else:
				cell.size = Vector2(GEM_CELL, GEM_CELL)
				cell.position = Vector2(roundf((ti % per_row) * step) + (tier - 1) * (GEM_CELL + 3), 26 + (ti / per_row) * (GEM_CELL + 3))
			cell.queue_redraw()
	n["box"].visible = _gem_mode != "trade"
	n["info"].position.y = 172.0 if _gem_mode == "cut" else 226.0
	n["info"].size.y = 204.0 if _gem_mode == "cut" else 150.0
	n["shop"].visible = _gem_mode == "trade"
	n["sell"].visible = _gem_mode == "trade"
	n["eq_l"].visible = item_mode
	n["inv_l"].visible = item_mode
	for s: ItemSlot in _gem_eq:
		s.visible = item_mode

	if _gem_mode == "trade":
		n["result"].position = Vector2(GEM_W - 10 - 308 - 230, 488 + 16)
		n["result"].size = Vector2(220, 20)
		n["result"].horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	else:
		n["result"].position = Vector2(4, GEM_TOP + 486)
		n["result"].size = Vector2(SMITH_LEFT - 8, 20)
		n["result"].horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER



func open_gem(mode: String, item_id: int = -1) -> void :
	if mode in GEM_MODES:
		_gem_mode = mode
	if item_id >= 0:
		_gem_item = item_id
	_gem_pip = -1
	_gem_msg = ""
	open("gem")
	refresh()


func _gem_target() -> Variant:
	if sim == null or _gem_item < 0:
		return null
	return sim.find_item(_gem_item)


func _on_gem_item_clicked(s: ItemSlot, button: int, _double: bool) -> void :
	if s.item == null or button != MOUSE_BUTTON_LEFT:
		return
	if Items.is_sealed(s.item):
		Sfx.play("error")
		show_error("kon_fixed" if Items.is_kon(s.item) else "bless_fixed")
		return
	_gem_item = int(s.item["id"])
	_gem_pip = -1
	_gem_msg = ""

	if _gem_mode != "socket" and _gem_mode != "remove":
		_gem_mode = "socket"
	Sfx.play("equip")
	refresh()


func _on_gem_cell(id: String) -> void :
	_gem_sel = "" if _gem_sel == id else id
	_gem_msg = ""
	Sfx.play("click")
	refresh()


func _on_gem_pip(idx: int) -> void :
	var it: Variant = _gem_target()
	if it == null or idx >= Items.sockets(it).size():
		return
	if _gem_mode == "remove" and str(Items.sockets(it)[idx]) != "":
		_gem_pip = -1 if _gem_pip == idx else idx
		Sfx.play("click")
		refresh()



func _gem_done(text: String, good: bool = true) -> void :
	_gem_msg = text
	_gem_t = Time.get_ticks_msec()
	_gem["result"].add_theme_color_override("font_color", UITheme.GREEN if good else UITheme.BAD)



func _gem_send(d: Dictionary) -> bool:
	var before: = "%d/%s/%s" % [int(sim.st["hero"]["gold"]), str(sim.st["gems"]), str(_gem_target().get("soc", "")) if _gem_target() != null else ""]
	_send(d)
	return before != "%d/%s/%s" % [int(sim.st["hero"]["gold"]), str(sim.st["gems"]), str(_gem_target().get("soc", "")) if _gem_target() != null else ""]



func _gem_buy(id: String, n: int) -> void :
	if _gem_send({"a": "gem_buy", "gem": id, "n": n}):
		Sfx.play("sell")
		_gem_done(L.t("gem_done_buy", [n, L.gem(id)]))
	refresh()



func _gem_sell(all: bool) -> void :
	if _gem_sel == "" or not GemData.GEMS.has(_gem_sel):
		return
	var n: int = sim.gem_count(_gem_sel) if all else 1
	if n > 0 and _gem_send({"a": "gem_sell", "gem": _gem_sel, "n": n}):
		Sfx.play("sell")
		_gem_done(L.t("gem_done_sell", [L.num(Sim.gem_sell_price(_gem_sel) * n)]))
	refresh()


func _on_gem_btn(n: int) -> void :
	var it: Variant = _gem_target()
	match _gem_mode:
		"socket":
			if n == 0 and it != null:
				if _gem_send({"a": "socket_add", "id": _gem_item}):
					Sfx.play("upgrade_ok")
					_gem_done(L.t("gem_done_socket"))
			elif n == 1 and it != null and _gem_sel != "":
				if _gem_send({"a": "gem_set", "id": _gem_item, "gem": _gem_sel}):
					Sfx.play("equip")
					_gem_done(L.t("gem_done_set"))
		"remove":
			if n == 0 and it != null and _gem_pip >= 0:
				if _gem_send({"a": "gem_remove", "id": _gem_item, "idx": _gem_pip}):
					_gem_pip = -1
					_gem_done(L.t("gem_done_remove"))
		"cut":
			if _gem_sel != "" and int(GemData.GEMS[_gem_sel]["tier"]) < GemData.TIERS:
				var out: = "%s%d" % [str(GemData.GEMS[_gem_sel]["type"]), int(GemData.GEMS[_gem_sel]["tier"]) + 1]
				var count: int = 1 if n == 0 else _gem_cut_max(_gem_sel)
				if count > 0 and _gem_send({"a": "gem_craft", "gem": out, "n": count}):
					Sfx.play("upgrade_ok")
					_gem_done(L.t("gem_done_cut", [count, L.gem(out)]))
	refresh()



func _gem_cut_max(id: String) -> int:
	var tier: int = GemData.GEMS[id]["tier"]
	if tier >= GemData.TIERS:
		return 0
	var by_gems: int = sim.gem_count(id) / GemData.CRAFT_COUNT
	var by_gold: int = int(sim.st["hero"]["gold"]) / int(GemData.CRAFT_GOLD[tier - 1])
	return mini(by_gems, by_gold)





const GEM_THEME: = {"trade": Color("c9a24a"), "socket": Color("3fcf8e"), "remove": Color("e0703a"), "cut": Color("a678e8")}


func _gem_theme() -> void :
	var n: = _gem
	var col: Color = GEM_THEME.get(_gem_mode, UiFx.accent("gem"))

	for k in GEM_MODES.size():
		var tb: Button = n["tabs"][k]
		var tcol: Color = GEM_THEME.get(GEM_MODES[k], col)
		tb.add_theme_color_override("font_pressed_color", tcol.lightened(0.3))
		tb.add_theme_color_override("font_hover_pressed_color", tcol.lightened(0.3))
		tb.add_theme_stylebox_override("pressed", UITheme.box(Color(tcol, 0.18), tcol, 2, 4, 4, 2))
	var back: UiFx.Backdrop = n["back"]
	if back.col == col:
		return
	back.col = col
	back.queue_redraw()
	n["gmotes"].col = col.lightened(0.25)
	n["head"].add_theme_color_override("font_color", col.lightened(0.35))
	var halo: UiFx.Halo = n["halo"]
	halo.col = col
	match _gem_mode:
		"socket":
			halo.cols = [col, col.lightened(0.3), Color("9af0c8")]
			halo.squash = 0.26
		"remove":
			halo.cols = [col, Color("ffb070"), col.darkened(0.2)]
			halo.squash = 0.18
		_:
			halo.cols = GemData.TYPES.map( func(t: String) -> Color: return UITheme.GEM[t])
			halo.squash = 0.26


func _refresh_gem() -> void :
	var h: Dictionary = sim.st["hero"]
	var n: = _gem
	var it: Variant = _gem_target()
	if it == null:
		_gem_item = -1
		_gem_pip = -1
	if _gem_sel != "" and not GemData.GEMS.has(_gem_sel):
		_gem_sel = ""
	var item_mode: bool = _gem_mode == "socket" or _gem_mode == "remove"
	_gem_theme()
	var good: = UITheme.GREEN.to_html(false)
	var bad: = UITheme.BAD.to_html(false)
	var dim: = UITheme.TEXT_DIM.to_html(false)
	var inv: Array = sim.st["inv"]
	var cap2: int = sim.inv_cap()
	var rows: int = (cap2 + SMITH_COLS - 1) / SMITH_COLS
	_layout_gem(rows)
	for k in GEM_MODES.size():
		n["tabs"][k].text = L.t("npc_" + GEM_MODES[k])
		n["tabs"][k].set_pressed_no_signal(GEM_MODES[k] == _gem_mode)
	n["head"].text = L.t("gem_head_" + _gem_mode)
	n["eq_l"].text = L.t("equipped")
	n["inv_l"].text = L.t("inventory")
	n["pouch_head"].set_text(L.t("gem_pouch_" + _gem_mode))
	n["shop_head"].set_text(L.t("gem_shop"))
	n["craft_note"].text = L.t("gem_craft_note", [GemData.CRAFT_COUNT])
	n["purse"].set_entries([["icons/ui/gold", L.num(int(h["gold"])), UITheme.GOLD, L.t("smith_gold")], 
		["icons/ui/mat_" + GemData.SOCKET_MAT, L.num(sim.mat(GemData.SOCKET_MAT)), UITheme.TEXT, L.t("mat_" + GemData.SOCKET_MAT)]])
	n["slot"].visible = item_mode
	n["big"].visible = _gem_mode == "cut" and _gem_sel != ""
	n["halo"].armed = (item_mode and it != null) or n["big"].visible
	n["src"].visible = n["big"].visible
	n["arrow"].visible = n["big"].visible
	n["grid"].set_sel(_gem_sel if _gem_mode == "cut" else "")
	var txt: = ""
	var btn_text: = ["", "", ""]
	var btn_on: = [false, false, false]
	var btn_tip: = ["", "", ""]
	var pip_count: = 0
	if item_mode:
		n["slot"].set_item(it, false)
		n["place"].visible = it == null
		n["place"].text = L.t("gem_place_" + _gem_mode)
		n["name"].visible = it != null
		n["sub"].visible = it != null
		if it != null:
			var item: Dictionary = it
			var soc: Array = Items.sockets(item)
			var cap: int = Items.max_sockets(item)
			pip_count = soc.size()
			n["name"].text = L.item_name(item)
			n["name"].add_theme_color_override("font_color", UITheme.item_color(item))
			n["sub"].text = L.t("gem_sockets", [soc.size(), maxi(cap, soc.size())])
			if _gem_mode == "socket":
				var err: String = Items.socket_error(item)
				var gold: int = Items.socket_gold(item)
				if err == "corrupted":
					txt += "[color=#%s]%s[/color]\n" % [UITheme.CORRUPT.to_html(false), L.t("gem_corrupted")]
				elif err == "socket_level":
					txt += "[color=#%s]%s[/color]\n" % [dim, L.t("gem_level_low", [GemData.MIN_SOCKET_LEVEL])]
				elif err == "socket_max":
					txt += "[color=#%s]%s[/color]\n" % [dim, L.t("gem_no_sockets") if cap <= 0 else L.t("gem_sockets_max")]
				elif err == "socket_sealed":
					txt += "[color=#%s]%s[/color]\n" % [dim, L.t("gem_sealed")]
				else:
					txt += "%s  [color=#%s][b]%d / %d[/b][/color]\n" % [L.t("mat_" + GemData.SOCKET_MAT), good if sim.mat(GemData.SOCKET_MAT) >= GemData.SOCKET_MAT_AMOUNT else bad, 
						sim.mat(GemData.SOCKET_MAT), GemData.SOCKET_MAT_AMOUNT]
					txt += "%s  [color=#%s][b]%s[/b][/color]\n" % [L.t("smith_gold"), good if int(h["gold"]) >= gold else bad, L.num(gold)]
				btn_text[0] = L.t("gem_add_btn")
				btn_on[0] = err == "" and int(h["gold"]) >= gold and sim.mat(GemData.SOCKET_MAT) >= GemData.SOCKET_MAT_AMOUNT

				var free: int = Items.free_socket(item)
				if _gem_sel != "":
					btn_text[1] = L.t("gem_set_btn", [L.gem(_gem_sel)])
					txt += "\n[color=#%s]%s[/color]\n" % [UITheme.gem_color(_gem_sel).to_html(false), L.t("gem_set_here", [L.gem_line(_gem_sel, str(item["slot"]))])]
					if free < 0:
						txt += "[color=#%s]%s[/color]\n" % [bad, L.t("gem_no_empty")]
					else:
						txt += "[color=#%s]%s[/color]" % [dim, L.t("gem_destroy")]
				else:
					btn_text[1] = L.t("gem_set_none")
				btn_on[1] = _gem_sel != "" and free >= 0 and sim.gem_count(_gem_sel) > 0 and not Items.corrupted(item)
				btn_tip[1] = L.t("gem_set_tip")
			else:
				var any: = false
				for g: Variant in soc:
					if str(g) != "":
						any = true
				if not any:
					txt += "[color=#%s]%s[/color]\n" % [dim, L.t("gem_none_set")]
				elif _gem_pip < 0 or _gem_pip >= soc.size() or str(soc[_gem_pip]) == "":
					_gem_pip = -1
					txt += "[color=#%s]%s[/color]\n" % [dim, L.t("gem_pick_pip")]
				else:
					var g2: String = str(soc[_gem_pip])
					txt += "[color=#%s][b]%s[/b]\n%s[/color]\n" % [UITheme.gem_color(g2).to_html(false), L.gem(g2), L.gem_line(g2, str(item["slot"]))]
					txt += "%s  [color=#%s][b]%s[/b][/color]\n" % [L.t("smith_gold"), good if int(h["gold"]) >= GemData.REMOVE_GOLD else bad, L.num(GemData.REMOVE_GOLD)]
				txt += "\n[color=#%s]%s[/color]" % [bad if any else dim, L.t("gem_destroy")]
				if Items.corrupted(item):
					txt = "[color=#%s]%s[/color]\n" % [UITheme.CORRUPT.to_html(false), L.t("gem_corrupted")]
				btn_text[0] = L.t("gem_remove_btn")
				btn_on[0] = _gem_pip >= 0 and int(h["gold"]) >= GemData.REMOVE_GOLD and not Items.corrupted(item)
			for i in mini(3, soc.size()):
				var g3: String = str(soc[i])
				n["pips"][i].set_state(g3, _gem_mode == "remove" and i == _gem_pip, 
					L.t("gem_empty") if g3 == "" else "%s\n%s" % [L.gem(g3), L.gem_line(g3, str(item["slot"]))])
	elif _gem_mode == "cut":

		n["place"].visible = _gem_sel == ""
		n["place"].text = L.t("gem_pick_cut", [GemData.CRAFT_COUNT])
		n["name"].visible = _gem_sel != ""
		n["sub"].visible = _gem_sel != ""
		if _gem_sel != "":
			var g: Dictionary = GemData.GEMS[_gem_sel]
			var tier: int = g["tier"]
			var top: bool = tier >= GemData.TIERS
			var shown: String = _gem_sel if top else "%s%d" % [str(g["type"]), tier + 1]
			n["src"].visible = not top
			n["arrow"].visible = not top
			n["big"].position.x = (SMITH_LEFT - 72) * 0.5 if top else 142.0

			n["src"].id = _gem_sel
			n["src"].label = "" if top else "×%d" % GemData.CRAFT_COUNT
			n["src"].label_ok = sim.gem_count(_gem_sel) >= GemData.CRAFT_COUNT
			n["src"].set_state(sim.gem_count(_gem_sel), false)
			n["src"].queue_redraw()
			n["big"].id = shown
			n["big"].label = "" if top else "×1"
			n["big"].set_state(sim.gem_count(shown), false)
			n["big"].queue_redraw()
			n["name"].text = L.gem(shown)
			n["name"].add_theme_color_override("font_color", UITheme.gem_color(shown))
			var gs: Dictionary = GemData.GEMS[shown]
			for kind: String in ["weapon", "armor", "acc"]:
				txt += "[color=#%s]%s[/color]  %s\n" % [dim, L.t("gem_in_" + kind), L.stat_line(str(gs[kind][0]), int(gs[kind][1]))]
			btn_text[0] = L.t("gem_cut_one")
			if top:
				n["sub"].text = L.t("gem_cut_top")
			else:
				var cost: int = GemData.CRAFT_GOLD[tier - 1]
				n["sub"].text = L.t("gem_cut_need", [GemData.CRAFT_COUNT, L.gem(_gem_sel), L.num(cost)])

				txt += "\n[color=#%s]%s[/color]\n" % [dim, L.t("gem_cut_cost")]
				txt += "%s  [color=#%s][b]%d[/b][/color]  [color=#%s]%s[/color]\n" % [L.gem(_gem_sel), good if sim.gem_count(_gem_sel) >= GemData.CRAFT_COUNT else bad, GemData.CRAFT_COUNT, 
					dim, L.t("gem_cut_have", [L.num(sim.gem_count(_gem_sel))])]
				txt += "%s  [color=#%s][b]%s[/b][/color]  [color=#%s]%s[/color]" % [L.t("smith_gold"), good if int(h["gold"]) >= cost else bad, L.num(cost), dim, L.t("gem_cut_have", [L.short(int(h["gold"]))])]
				var times: int = _gem_cut_max(_gem_sel)
				btn_on[0] = times >= 1
				btn_text[1] = L.t("gem_cut_all", [times])
				btn_on[1] = times >= 2
	else:

		for card: ShopCard in n["cards"]:
			card.set_state(sim.gem_count(card.id), int(h["gold"]))
		var have: int = sim.gem_count(_gem_sel) if _gem_sel != "" else 0
		n["sell_hint"].visible = _gem_sel == ""
		n["sell_hint"].text = L.t("gem_pick_trade")
		for node: String in ["sell_cell", "sell_name", "sell_sub"]:
			n[node].visible = _gem_sel != ""
		for sb: Button in n["sell_btns"]:
			sb.visible = _gem_sel != ""
		if _gem_sel != "":
			n["sell_cell"].id = _gem_sel
			n["sell_cell"].set_state(have, false)
			n["sell_cell"].queue_redraw()
			n["sell_name"].text = L.gem(_gem_sel)
			n["sell_name"].add_theme_color_override("font_color", UITheme.gem_color(_gem_sel))
			n["sell_sub"].text = L.t("gem_sell_sub", [have, L.num(Sim.gem_sell_price(_gem_sel))])
			n["sell_btns"][0].text = L.t("gem_sell_btn", [L.num(Sim.gem_sell_price(_gem_sel))])
			n["sell_btns"][0].disabled = have < 1
			n["sell_btns"][1].text = L.t("gem_sell_all", [L.num(Sim.gem_sell_price(_gem_sel) * have)])
			n["sell_btns"][1].disabled = have < 2
	for i in 3:
		n["pips"][i].visible = item_mode and i < pip_count
		n["btns"][i].visible = btn_text[i] != ""
		n["btns"][i].text = btn_text[i]
		n["btns"][i].disabled = not btn_on[i]
		n["btns"][i].tooltip_text = btn_tip[i]
	n["info"].visible = txt != ""
	if n["info"].get_meta("txt", "") != txt:
		n["info"].set_meta("txt", txt)
		n["info"].text = txt
	var age: int = Time.get_ticks_msec() - _gem_t
	n["result"].visible = _gem_msg != "" and age < 4000
	n["result"].text = _gem_msg

	for i in Defs.EQUIP_SLOTS.size():
		var e: Variant = h["equip"].get(Defs.EQUIP_SLOTS[i])
		_gem_eq[i].set_item(e, e != null and int(e["id"]) == _gem_item)
	for i in _gem_inv.size():
		var s: ItemSlot = _gem_inv[i]
		s.visible = item_mode and i / SMITH_COLS < rows
		var item2: Variant = inv[i] if i < inv.size() else null
		s.set_item(item2, item2 != null and int(item2["id"]) == _gem_item, false, i >= cap2)
	for gid: String in _gem_cells:
		var ready: bool = _gem_mode == "cut" and int(GemData.GEMS[gid]["tier"]) < GemData.TIERS and _gem_cut_max(gid) >= 1
		_gem_cells[gid].set_state(sim.gem_count(gid), gid == _gem_sel, ready)













func _res_card(item: Dictionary, ctx: String) -> Control:
	var rid: String = str(item.get("rid", ""))
	var col: Color = _cur_color(rid)
	var card: = PanelContainer.new()
	UITheme.style_card(card, UITheme.GOLD)
	card.custom_minimum_size = Vector2(280, 0)
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 0)
	card.add_child(box)
	var head: = HBoxContainer.new()
	head.add_theme_constant_override("separation", 10)
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pic: = TextureRect.new()
	pic.texture = Art.tex("icons/ui/mat_" + rid)
	pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	pic.custom_minimum_size = Vector2(40, 40)
	pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(pic)
	var tk: String = "mat_" + rid + "_tip"
	var tip: String = L.t(tk) if L.has(tk) else L.t("mat_" + rid)
	var nm: String = tip.get_slice("\n", 0)
	var kind: = VBoxContainer.new()
	kind.add_theme_constant_override("separation", -2)
	kind.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kind.add_child(UITheme.outline(UITheme.label(nm, 16, col.lightened(0.1), true), 3, Color(0, 0, 0, 0.7)))
	kind.add_child(UITheme.label(L.t("cur_group_" + cur_group(rid)), 12, UITheme.TEXT_DIM))
	head.add_child(kind)
	box.add_child(head)
	box.add_child(_spacer(6))

	var desc: = ""
	if desc != "":
		var dl: = UITheme.label(desc, 13, UITheme.TEXT)
		dl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		dl.custom_minimum_size = Vector2(260, 0)
		box.add_child(dl)
	_tip_rule(box)
	var foot: = HBoxContainer.new()
	foot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var have: int = sim.mat(rid) if ctx == "cur" else int(item.get("n", 1))
	foot.add_child(UITheme.label(L.t("cur_have" if ctx == "cur" else "cur_stack", [L.num(have)]), 13, UITheme.GOLD))
	var gap: = Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(gap)
	foot.add_child(UITheme.label(L.t("cur_tradable") if rid != "keys" else "", 12, UITheme.GREEN))
	box.add_child(foot)
	var hint: String = L.t("cur_hint_tile") if ctx == "cur" else (L.t("res_stack_hint") if ctx == "inv" else "")
	hint = ""
	if hint != "":
		box.add_child(_spacer(3))
		var hl: = UITheme.label(hint, 11, UITheme.TEXT_DIM)
		hl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		hl.custom_minimum_size = Vector2(260, 0)
		box.add_child(hl)
	return card




func _pouch_card(item: Dictionary, ctx: String) -> Control:
	var pd: Dictionary = Items.pouch_info(item)
	var rid: String = str(pd.get("mat", ForgeData.SMALL_TAZ))
	var rcol: Color = UITheme.item_color(item)
	var card: = PanelContainer.new()
	UITheme.style_card(card, rcol)
	card.custom_minimum_size = Vector2(280, 0)
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 0)
	card.add_child(box)
	var head: = HBoxContainer.new()
	head.add_theme_constant_override("separation", 10)
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pic: = TextureRect.new()
	pic.texture = Art.icon(item)
	pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	pic.custom_minimum_size = Vector2(44, 44)
	pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(pic)
	var kind: = VBoxContainer.new()
	kind.add_theme_constant_override("separation", -2)
	kind.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kind.add_child(UITheme.outline(UITheme.label(L.item_name(item), 16, rcol.lightened(0.1), true), 3, Color(0, 0, 0, 0.7)))
	var is_up: bool = Items.is_uprint(item)
	kind.add_child(UITheme.label(L.t("uprint_type", [L.t("slot_" + str(pd.get("urp", "")))]) if is_up else L.t("pouch_type", [L.rar_name(item)]), 12, UITheme.TEXT_DIM))
	head.add_child(kind)
	box.add_child(head)
	box.add_child(_spacer(8))
	if is_up:

		box.add_child(UberChip.new(L.t("rar_uber_rare").to_upper()))
		box.add_child(_spacer(6))
		for ln: Array in [[L.t("uprint_il", [L.num(Items.uprint_il(int(pd["b"]))), L.num(int(pd["b"]))]), UITheme.UBER_RARE.lightened(0.3)], 
				[L.t("uprint_shiny"), UITheme.SHINY], [L.t("uprint_fx"), TIP_BLUE], [L.t("uprint_how"), UITheme.TEXT]]:
			var ul: = UITheme.label(str(ln[0]), 13, ln[1])
			ul.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			ul.custom_minimum_size = Vector2(260, 0)
			box.add_child(ul)
			box.add_child(_spacer(3))
		_tip_rule(box)
		var ufoot: = HBoxContainer.new()
		ufoot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		ufoot.add_child(UITheme.label(L.t("uprint_steam_only"), 12, UITheme.STEAM.lightened(0.2)))
		box.add_child(ufoot)
		return card
	var holds: = HBoxContainer.new()
	holds.add_theme_constant_override("separation", 6)
	holds.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var mi: = TextureRect.new()
	mi.texture = Art.tex("icons/ui/gold" if rid == "gold" else "icons/ui/mat_" + rid)
	mi.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	mi.custom_minimum_size = Vector2(22, 22)
	mi.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	mi.mouse_filter = Control.MOUSE_FILTER_IGNORE
	holds.add_child(mi)
	holds.add_child(UITheme.outline(UITheme.label(L.t("pouch_holds", [L.num(int(pd.get("n", 0))), L.t("mat_" + rid + "_pl") if L.has("mat_" + rid + "_pl") and int(pd.get("n", 0)) != 1 else L.t("mat_" + rid)]), 15, _cur_color(rid).lightened(0.15), true), 2, Color(0, 0, 0, 0.6)))
	box.add_child(holds)
	box.add_child(_spacer(6))
	var dl: = UITheme.label(L.t("uber_key_tip") if Items.is_uber_key(item) else L.t("pouch_open_tip"), 13, UITheme.TEXT)
	dl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dl.custom_minimum_size = Vector2(260, 0)
	box.add_child(dl)
	_tip_rule(box)
	var foot: = HBoxContainer.new()
	foot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	foot.add_child(UITheme.label(L.t("cur_have", [L.num(int(sim.st["hero"]["gold"]) if rid == "gold" else sim.mat(rid))]) + " " + (L.t("mat_" + rid + "_pl") if L.has("mat_" + rid + "_pl") else L.t("mat_" + rid)), 13, UITheme.GOLD))
	var gap: = Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(gap)
	foot.add_child(UITheme.label(L.t("uprint_steam_only") if Items.is_ultimate(item) else L.t("cur_tradable"), 12, UITheme.STEAM.lightened(0.2) if Items.is_ultimate(item) else UITheme.GREEN))
	box.add_child(foot)
	var err: String = sim.pouch_error(item)
	if ctx in ["inv", "loot", "stash"] and err != "":
		box.add_child(_spacer(3))
		var hl: = UITheme.label(L.t("err_" + err), 11, UITheme.RED)
		hl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		hl.custom_minimum_size = Vector2(260, 0)
		box.add_child(hl)
	return card




func _uber_lines(box: Control, item: Dictionary) -> void :
	if ForgeData.is_shiny(item) and Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2")):

		box.add_child(_spacer(4))
		var shd: = UITheme.label(L.t("tip_shiny_d", [ForgeData.SHINY_T0_MAX]), 11, Color(UITheme.SHINY, 0.8))
		shd.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		shd.custom_minimum_size = Vector2(232, 0)
		shd.set_meta("shiny_d", true)
		box.add_child(shd)
	if int(item.get("lfk", 0)) > 0:
		box.add_child(_spacer(3))
		box.add_child(UITheme.label(L.t("tip_lf_kept", [int(item["lfk"])]), 11, Color("8fd46a")))
	if item.get("ue", false) and not Items.is_uber_rare(item):
		box.add_child(_spacer(4))
		var ul0: = UITheme.label(L.t("tip_uberforged"), 12, Color(UITheme.UBER_RARE.lightened(0.3), 0.9))
		ul0.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		ul0.custom_minimum_size = Vector2(232, 0)
		ul0.set_meta("uberforged", true)
		box.add_child(ul0)
	if item.get("ue", false) or Items.is_uber_rare(item):
		box.add_child(_spacer(2))
		var uc: = UITheme.label(L.t("tip_uber_craft"), 11, Color(UITheme.UBER_RARE.lightened(0.3), 0.75))
		uc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		uc.custom_minimum_size = Vector2(232, 0)
		box.add_child(uc)
	if not Items.is_uber_rare(item):
		return
	var f: Array = Items.uber_fx(item)
	if f.size() == 2:
		box.add_child(_spacer(5))
		var hd: = UITheme.label(L.t("tip_uber_fx").to_upper(), 12, UITheme.UBER_RARE.lightened(0.15))
		hd.add_theme_font_override("font", UITheme.font_bold)
		hd.set_meta("uber_fx", str(item["uf"]))
		box.add_child(hd)
		if str(f[0]) == "s":
			_sigil_lines(box, str(f[1]), true)
		elif BlessData.BLESSINGS.has(str(f[1])):
			var bd: Dictionary = BlessData.BLESSINGS[str(f[1])]
			var bcol: Color = UITheme.ULT if bd.get("ult", false) else UITheme.RARITY[clampi(int(bd["rar"]), 0, UITheme.RARITY.size() - 1)]
			var nl: = UITheme.label(L.t("tip_uber_charm", [L.x(str(bd["name"]))]), 14, bcol.lightened(0.15))
			nl.add_theme_font_override("font", UITheme.font_bold)
			box.add_child(nl)
			var dl: = UITheme.label(L.uq_desc(bd), 13, bcol.lightened(0.1))
			dl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			dl.custom_minimum_size = Vector2(232, 0)
			box.add_child(dl)
			var bc: String = str(bd.get("cls", ""))
			if bc != "" and bc != str(sim.st["hero"]["cls"]):
				box.add_child(UITheme.label(L.t("tip_uber_charm_cls", [L.t("cls_" + bc)]), 12, UITheme.BAD))
	box.add_child(_spacer(4))
	var bl: = UITheme.label(L.t("tip_uber_bound"), 12, Color(UITheme.UBER_RARE.lightened(0.35), 0.9))
	bl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	bl.custom_minimum_size = Vector2(232, 0)
	box.add_child(bl)



class UberChip extends Control:
	var text: = ""
	var _t: = 0.0

	func _init(txt: String = "") -> void :
		text = txt
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		custom_minimum_size = Vector2(UITheme.font_bold.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 44, 20)
		size_flags_horizontal = Control.SIZE_SHRINK_CENTER

	func _process(delta: float) -> void :
		_t += delta
		queue_redraw()

	func _draw() -> void :
		var w: float = size.x
		var h: float = size.y
		var c: Color = UITheme.UBER_RARE
		var p: float = 0.5 + 0.5 * sin(_t * 2.4)
		var pts: = PackedVector2Array([Vector2(10, 0), Vector2(w - 10, 0), Vector2(w, h * 0.5), Vector2(w - 10, h), Vector2(10, h), Vector2(0, h * 0.5)])
		UITheme.poly(self, pts, Color(c.darkened(0.72), 0.95))
		draw_polyline(pts + PackedVector2Array([pts[0]]), Color(c.lightened(0.2), 0.6 + 0.4 * p), 1.5, true)
		for sx: float in [4.0, w - 4.0]:
			var dir: float = 1.0 if sx < w * 0.5 else -1.0
			for k in 3:
				var y: float = h * (0.25 + 0.25 * k)
				draw_line(Vector2(sx, y), Vector2(sx + dir * (4.0 + 2.0 * p), y), Color(c, 0.75), 1.0, true)
		var tw: float = UITheme.font_bold.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		UITheme.draw_fit_outline(self, UITheme.font_bold, Vector2((w - tw) * 0.5, h * 0.5 + 4.5), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, 3, Color(0, 0, 0, 0.8))
		UITheme.draw_fit(self, UITheme.font_bold, Vector2((w - tw) * 0.5, h * 0.5 + 4.5), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, c.lightened(0.45))


func _sigil_lines(box: Control, sid: String, bound: bool) -> void :
	var d: Dictionary = Items.sigil_def(sid)
	var e: Array = Items.sigil_effect(sid)
	if d.is_empty() or e.is_empty():
		return
	var t: int = int(d["t"])
	var scol: Color = UITheme.RARITY[clampi(t, 0, UITheme.RARITY.size() - 1)]
	box.add_child(_spacer(5))
	if bound:

		var srow: = HBoxContainer.new()
		srow.mouse_filter = Control.MOUSE_FILTER_IGNORE
		srow.add_theme_constant_override("separation", 8)
		srow.set_meta("sigil", sid)
		var sitem: Dictionary = Items.make_sigil(sid)
		var spic: = Control.new()
		spic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		spic.custom_minimum_size = Vector2(38, 38)
		spic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		spic.draw.connect( func() -> void :
			var rr: = Rect2(Vector2.ZERO, spic.size)
			spic.draw_rect(rr.grow(-1), Color(scol, 0.12))
			spic.draw_rect(rr.grow(-1), Color(scol, 0.7), false, 1.0)
			MenuPanel.draw_sigil(spic, sitem, rr.grow(-3)))
		srow.add_child(spic)
		var scol2: = VBoxContainer.new()
		scol2.mouse_filter = Control.MOUSE_FILTER_IGNORE
		scol2.alignment = BoxContainer.ALIGNMENT_CENTER
		scol2.add_theme_constant_override("separation", -2)
		var nl: = UITheme.label(L.x(str(e[1].get("name", ""))), 14, scol.lightened(0.15))
		nl.add_theme_font_override("font", UITheme.font_bold)
		scol2.add_child(nl)
		scol2.add_child(UITheme.label(L.t("sigil_type", [L.t("rar_" + Defs.RARITY_KEYS[t]), L.t("slot_sigil")]).split(" · ")[0], 11, UITheme.TEXT_DIM))
		srow.add_child(scol2)
		box.add_child(srow)
		box.add_child(_spacer(3))
	var dl: = UITheme.label(L.uq_desc(e[1]), 14, scol.lightened(0.1))
	dl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dl.custom_minimum_size = Vector2(232, 0)
	dl.set_meta("unique", sid)
	box.add_child(dl)
	var mods: Array = d.get("mods", [])
	if not mods.is_empty():
		box.add_child(_spacer(3))
		var primary: String = str(Defs.CLASSES[str(sim.st["hero"]["cls"])]["primary"])
		for m: Array in mods:
			var k: String = primary if str(m[0]) == "main" else str(m[0])
			_tip_line(box, L.stat_line(k, int(m[1])), 14, scol.lightened(0.35), k, 0)



func _sigil_card(item: Dictionary, ctx: String) -> Control:
	var sid: String = str(item.get("sig", ""))
	var d: Dictionary = Items.sigil_def(sid)
	var t: int = int(d.get("t", 3))
	var rcol: Color = UITheme.RARITY[clampi(t, 0, UITheme.RARITY.size() - 1)]
	var card: = PanelContainer.new()
	UITheme.style_card(card, rcol)
	card.custom_minimum_size = Vector2(290, 0)
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 0)
	card.add_child(box)
	var head: = HBoxContainer.new()
	head.add_theme_constant_override("separation", 10)
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pic: = Control.new()
	pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	pic.custom_minimum_size = Vector2(52, 52)
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pic.draw.connect( func() -> void : MenuPanel.draw_sigil(pic, item, Rect2(Vector2.ZERO, pic.size)))
	head.add_child(pic)
	var kind: = VBoxContainer.new()
	kind.add_theme_constant_override("separation", -2)
	kind.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kind.add_child(UITheme.outline(UITheme.label(L.item_name(item), 16, rcol.lightened(0.1), true), 3, Color(0, 0, 0, 0.7)))
	var slot_t: String = L.t("slot_" + str(d.get("slot", "")))
	kind.add_child(UITheme.label(L.t("sigil_type", [L.t("rar_" + Defs.RARITY_KEYS[clampi(t, 3, 5)]), slot_t]), 12, UITheme.TEXT_DIM))
	var cls: Array = d.get("cls", [])
	var ct: Array = []
	for c: String in cls:
		ct.append(L.t("cls_" + c))

	kind.add_child(UITheme.label(L.t("sigil_for", [", ".join(PackedStringArray(ct))]) if not ct.is_empty() else L.t("sigil_for_all"), 12, UITheme.TEXT_DIM))
	head.add_child(kind)
	box.add_child(head)

	var sl: String = str(d.get("slot", ""))
	if sl != "":
		box.add_child(_spacer(6))
		var ban: = PanelContainer.new()
		ban.mouse_filter = Control.MOUSE_FILTER_IGNORE
		ban.add_theme_stylebox_override("panel", UITheme.box(Color(rcol, 0.14), Color(rcol, 0.6), 1, 4, 8, 3))
		var br: = HBoxContainer.new()
		br.add_theme_constant_override("separation", 8)
		br.mouse_filter = Control.MOUSE_FILTER_IGNORE
		ban.add_child(br)
		var bi: = TextureRect.new()
		bi.texture = MenuPanel.slot_icon(sl)
		bi.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		bi.custom_minimum_size = Vector2(28, 28)
		bi.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		bi.mouse_filter = Control.MOUSE_FILTER_IGNORE
		br.add_child(bi)
		var bl: = UITheme.label(L.t("sigil_slot_for", [L.t("slot_" + sl)]), 15, rcol.lightened(0.35))
		bl.add_theme_font_override("font", UITheme.font_bold)
		bl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		bl.custom_minimum_size = Vector2(0, 28)
		br.add_child(bl)
		box.add_child(ban)
	_sigil_lines(box, sid, false)

	_tip_rule(box)
	var foot: = HBoxContainer.new()
	foot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var gap: = Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(gap)
	foot.add_child(UITheme.label(L.t("cur_tradable"), 12, UITheme.GREEN))
	box.add_child(foot)
	return card


static func _cur_color(rid: String) -> Color:
	if ForgeData.COLORS.has(rid):
		return Color(str(ForgeData.COLORS[rid]))
	match rid:
		"dawnflame":
			return Color("ff9a5a")
		"ash":
			return Color("b8aea4")
		"sunsteel":
			return Color("ffd56e")
		"keys":
			return UITheme.GOLD
	return Color("8fd08a")



func _cur_pick(rid: String) -> void :
	if sim == null or sim.mat(rid) <= 0:
		return
	Sfx.play("click")
	open("trade")
	if trade_view != null:
		trade_view.detail.hide()
		trade_view.lister.open_mat(rid)



static func cur_group(rid: String) -> String:
	if rid == Defs.TH_CUR2_MAT or rid == Defs.PET_STONE:
		return "trade"
	if rid.begins_with("c_"):
		return "cinders"
	if rid.begins_with("e_"):
		return "echoes"
	if rid in ["bloodroot", "moonpetal", "duskcap"] or rid.ends_with("root") or rid.ends_with("petal") or rid.ends_with("cap"):
		return "herbs"
	return "forge"


func _stone_card(item: Dictionary, ctx: String) -> Control:
	var col: Color = UITheme.item_color(item)
	var card: = PanelContainer.new()
	UITheme.style_card(card, UITheme.GOLD)
	card.custom_minimum_size = Vector2(300, 0)
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 0)
	card.add_child(box)
	var band: = PanelContainer.new()
	var band_box: = UITheme.box(Color(0, 0, 0, 0), Color(0, 0, 0, 0), 0, 0, 14, 5)
	band.add_theme_stylebox_override("panel", band_box)
	band.draw.connect( func() -> void :
		var bw: float = band.size.x
		var bh: float = band.size.y
		var dk: = Color(col.darkened(0.7), 0.95)
		var md: = Color(col.darkened(0.45), 0.95)
		UITheme.polyc(band, PackedVector2Array([Vector2(8, 0), Vector2(bw - 8, 0), Vector2(bw, bh * 0.5), Vector2(bw - 8, bh), Vector2(8, bh), Vector2(0, bh * 0.5)]), 
			PackedColorArray([md, md, dk, dk, dk, dk]))
		var gl: = Color("c9a052")
		band.draw_polyline(PackedVector2Array([Vector2(8, 0), Vector2(bw - 8, 0), Vector2(bw, bh * 0.5), Vector2(bw - 8, bh), Vector2(8, bh), Vector2(0, bh * 0.5), Vector2(8, 0)]), gl, 1.5, true)
		band.draw_line(Vector2(10, 2.5), Vector2(bw - 10, 2.5), Color(col.lightened(0.3), 0.35), 1.0))
	band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var title: = UITheme.outline(UITheme.label(L.item_name(item), 16, col.lightened(0.12), true), 4, Color(0, 0, 0, 0.75))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	band.add_child(title)
	box.add_child(band)
	box.add_child(_spacer(4))
	var head: = HBoxContainer.new()
	head.add_theme_constant_override("separation", 8)
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pic: = TextureRect.new()
	pic.texture = Art.icon(item)
	pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	pic.custom_minimum_size = Vector2(34, 34)
	pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(pic)
	var lines: PackedStringArray = L.stone_tip(sim, item, false).split("\n")
	var kind: = VBoxContainer.new()
	kind.add_theme_constant_override("separation", -2)
	kind.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kind.add_child(UITheme.label(lines[1] if lines.size() > 1 else "", 13, col))
	kind.add_child(UITheme.label(lines[2] if lines.size() > 2 else "", 12, UITheme.TEXT_DIM))
	if Items.is_support(item) and ctx in ["inv", "loot", "stash", "chest", "mail"]:

		var have_s: bool = sim.support_owned(str(item["sg"]))
		kind.add_child(UITheme.label(L.t("claim_sup_have" if have_s else "claim_sup_new"), 12, Color("9aa3ab") if have_s else UITheme.GREEN))
	head.add_child(kind)
	box.add_child(head)
	box.add_child(_spacer(5))

	var plain: PackedStringArray = L.stone_tip(sim, item, false).split("\n")
	for li in range(3, plain.size()):
		var line: String = plain[li]
		if line.strip_edges() == "":
			box.add_child(_spacer(4))
			continue
		var red: bool = line == L.stone_block(sim, str(item["sg"])) and line != ""
		var ll: = UITheme.label(line, 13, UITheme.BAD if red else UITheme.TEXT)
		ll.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		ll.custom_minimum_size = Vector2(280, 0)
		box.add_child(ll)
	_tip_rule(box)
	var foot: = HBoxContainer.new()
	foot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var coin: = TextureRect.new()
	coin.texture = Art.tex("icons/ui/gold")
	coin.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	coin.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	coin.custom_minimum_size = Vector2(16, 16)
	coin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	foot.add_child(coin)
	foot.add_child(UITheme.label(" " + L.num(sim.sell_price(item)), 13, UITheme.GOLD))
	var gap: = Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(gap)
	foot.add_child(UITheme.label(_trade_text(item), 12, UITheme.GREEN))
	box.add_child(foot)
	var hint: = ""
	match ctx:
		"inv":
			hint = L.t("itip_stone_inv") + "\n" + (L.t("itip_locked") if item.get("lock", false) else L.t("itip_sell", [L.num(sim.sell_price(item))]))\
			+ "  ·  " + L.t("itip_unlock" if item.get("lock", false) else "itip_lock")
		"loot":
			hint = L.t("itip_loot")
		"stash":
			hint = L.t("itip_stash")
	hint = ""
	if hint != "":
		box.add_child(_spacer(3))
		var hl: = UITheme.label(hint, 11, UITheme.TEXT_DIM)
		hl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		hl.custom_minimum_size = Vector2(280, 0)
		box.add_child(hl)
	return card


func _bless_card(item: Dictionary, ctx: String) -> Control:
	var d: Dictionary = BlessData.BLESSINGS[str(item["bl"])]
	var col: Color = UITheme.item_color(item)
	var card: = PanelContainer.new()
	UITheme.style_card(card, UITheme.GOLD)
	card.custom_minimum_size = Vector2(280, 0)
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.set_meta("bless", str(item["bl"]))
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 0)
	card.add_child(box)
	var band: = PanelContainer.new()
	var band_box: = UITheme.box(Color(0, 0, 0, 0), Color(0, 0, 0, 0), 0, 0, 14, 5)
	band.add_theme_stylebox_override("panel", band_box)
	band.draw.connect( func() -> void :
		var bw: float = band.size.x
		var bh: float = band.size.y
		var dk: = Color(col.darkened(0.7), 0.95)
		var md: = Color(col.darkened(0.45), 0.95)
		UITheme.polyc(band, PackedVector2Array([Vector2(8, 0), Vector2(bw - 8, 0), Vector2(bw, bh * 0.5), Vector2(bw - 8, bh), Vector2(8, bh), Vector2(0, bh * 0.5)]), 
			PackedColorArray([md, md, dk, dk, dk, dk]))
		var gl: = Color("c9a052")
		band.draw_polyline(PackedVector2Array([Vector2(8, 0), Vector2(bw - 8, 0), Vector2(bw, bh * 0.5), Vector2(bw - 8, bh), Vector2(8, bh), Vector2(0, bh * 0.5), Vector2(8, 0)]), gl, 1.5, true)
		band.draw_line(Vector2(10, 2.5), Vector2(bw - 10, 2.5), Color(col.lightened(0.3), 0.35), 1.0))
	band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	band.set_meta("band", true)
	var title: = UITheme.outline(UITheme.label(L.item_name(item), 16, col.lightened(0.12), true), 4, Color(0, 0, 0, 0.75))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.set_meta("title", true)
	band.add_child(title)
	box.add_child(band)
	box.add_child(_spacer(4))
	var head: = HBoxContainer.new()
	head.add_theme_constant_override("separation", 8)
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pic: = TextureRect.new()
	pic.texture = Art.icon(item)
	pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	pic.custom_minimum_size = Vector2(34, 34)
	pic.stretch_mode = TextureRect.STRETCH_KEEP_CENTERED
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(pic)
	var kind: = VBoxContainer.new()
	kind.add_theme_constant_override("separation", -2)
	kind.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kind.add_child(UITheme.label(L.t("bless_type", [L.rar_name(item)]), 13, col))
	var who: = UITheme.label(L.t("bless_only", [L.t("cls_" + str(d["cls"]))]) if str(d["cls"]) != "" else L.t("bless_school_" + str(d["school"])), 12, 
		UITheme.TEXT_DIM if str(d["cls"]) == "" or str(d["cls"]) == str(sim.st["hero"]["cls"]) else UITheme.BAD)
	who.set_meta("who", true)
	kind.add_child(who)
	head.add_child(kind)
	box.add_child(head)
	box.add_child(_spacer(5))
	var desc: = UITheme.label(L.uq_desc(d), 14, UITheme.TEXT)
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc.custom_minimum_size = Vector2(260, 0)
	desc.set_meta("desc", true)
	box.add_child(desc)
	_tip_rule(box)
	var foot: = HBoxContainer.new()
	foot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var coin: = TextureRect.new()
	coin.texture = Art.tex("icons/ui/gold")
	coin.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	coin.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	coin.custom_minimum_size = Vector2(16, 16)
	coin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	foot.add_child(coin)
	foot.add_child(UITheme.label(" " + L.num(sim.sell_price(item)), 13, UITheme.GOLD))
	var gap: = Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(gap)
	var can_trade: bool = Items.tradable(item)
	var tl: = UITheme.label(_trade_text(item), 12, UITheme.GREEN if can_trade else UITheme.TEXT_DIM)
	tl.set_meta("trade", true)
	foot.add_child(tl)
	box.add_child(foot)

	var err: String = sim.bless_error(item) if ctx != "bless" else ""
	if err != "" and err != "bless_full":
		box.add_child(UITheme.label(L.t("err_" + err), 12, UITheme.BAD))
	var hint: = ""
	match ctx:
		"inv":
			hint = L.t("itip_bless_inv") + "\n" + (L.t("itip_locked") if item.get("lock", false) else L.t("itip_sell", [L.num(sim.sell_price(item))]))\
			+ "  ·  " + L.t("itip_unlock" if item.get("lock", false) else "itip_lock")
		"bless":
			hint = L.t("itip_bless_slot")
		"loot":
			hint = L.t("itip_loot")
		"stash":
			hint = L.t("itip_stash")
		"chest":
			hint = L.t("itip_chest")
		"auction":
			hint = L.t("itip_auction" if can_trade else "itip_auction_no")
	hint = ""
	if hint != "":
		box.add_child(_spacer(3))
		var hl: = UITheme.label(hint, 12, Color(UITheme.TEXT_DIM, 0.85))
		hl.set_meta("hint", true)
		box.add_child(hl)
	return card




func _minion_card(item: Dictionary, ctx: String) -> Control:
	var d: Dictionary = MinionData.MINIONS[str(item["mn"])]
	var col: Color = UITheme.item_color(item)
	var card: = PanelContainer.new()
	UITheme.style_card(card, UITheme.GOLD)
	card.custom_minimum_size = Vector2(280, 0)
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.set_meta("minion", str(item["mn"]))
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 0)
	card.add_child(box)
	var band: = PanelContainer.new()
	var band_box: = UITheme.box(Color(0, 0, 0, 0), Color(0, 0, 0, 0), 0, 0, 14, 5)
	band.add_theme_stylebox_override("panel", band_box)
	band.draw.connect( func() -> void :
		var bw: float = band.size.x
		var bh: float = band.size.y
		var dk: = Color(col.darkened(0.7), 0.95)
		var md: = Color(col.darkened(0.45), 0.95)
		UITheme.polyc(band, PackedVector2Array([Vector2(8, 0), Vector2(bw - 8, 0), Vector2(bw, bh * 0.5), Vector2(bw - 8, bh), Vector2(8, bh), Vector2(0, bh * 0.5)]), 
			PackedColorArray([md, md, dk, dk, dk, dk]))
		var gl: = Color("c9a052")
		band.draw_polyline(PackedVector2Array([Vector2(8, 0), Vector2(bw - 8, 0), Vector2(bw, bh * 0.5), Vector2(bw - 8, bh), Vector2(8, bh), Vector2(0, bh * 0.5), Vector2(8, 0)]), gl, 1.5, true)
		band.draw_line(Vector2(10, 2.5), Vector2(bw - 10, 2.5), Color(col.lightened(0.3), 0.35), 1.0))
	band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var title: = UITheme.outline(UITheme.label(L.item_name(item), 16, col.lightened(0.12), true), 4, Color(0, 0, 0, 0.75))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.set_meta("title", true)
	band.add_child(title)
	box.add_child(band)
	box.add_child(_spacer(4))
	var head: = HBoxContainer.new()
	head.add_theme_constant_override("separation", 8)
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var pic: = MobView.new()
	pic.mob = str(item["mn"])
	pic.live = true
	pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	pic.custom_minimum_size = Vector2(46, 46)
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(pic)
	var kind: = VBoxContainer.new()
	kind.add_theme_constant_override("separation", -2)
	kind.alignment = BoxContainer.ALIGNMENT_CENTER
	kind.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kind.add_child(UITheme.label(L.t("minion_type", [pet_rar_name(str(item["mn"]))]), 13, col))
	kind.add_child(UITheme.label(L.t("fam_" + str(d["fam"])), 12, UITheme.TEXT_DIM))
	head.add_child(kind)
	box.add_child(head)
	box.add_child(_spacer(5))
	box.add_child(UITheme.label(L.x(str(d["trick"])), 14, UITheme.GOLD, true))
	var desc: = UITheme.label(L.uq_desc(d), 14, UITheme.TEXT)
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc.custom_minimum_size = Vector2(260, 0)
	desc.set_meta("desc", true)
	box.add_child(desc)
	for line: String in minion_lines(str(item["mn"])):
		box.add_child(UITheme.label(line, 13, TIP_BLUE))
	_tip_rule(box)
	var foot: = HBoxContainer.new()
	foot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var coin: = TextureRect.new()
	coin.texture = Art.tex("icons/ui/gold")
	coin.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	coin.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	coin.custom_minimum_size = Vector2(16, 16)
	coin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	foot.add_child(coin)
	foot.add_child(UITheme.label(" " + L.num(sim.sell_price(item)), 13, UITheme.GOLD))
	var gap: = Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(gap)
	var can_trade: bool = Items.tradable(item)
	var tl: = UITheme.label(_trade_text(item), 12, UITheme.GREEN if can_trade else UITheme.TEXT_DIM)
	tl.set_meta("trade", true)
	foot.add_child(tl)
	box.add_child(foot)
	var pst2: int = sim.pet_stars(str(item["mn"]))
	var pmax2: int = MinionData.max_stars(str(item["mn"]))
	var known: bool = pst2 >= pmax2
	if MinionData.is_ult(str(item["mn"])):

		var ul: = UITheme.label(L.t("ult_pet_tip"), 12, UITheme.ULT.lightened(0.25))
		ul.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		ul.custom_minimum_size = Vector2(260, 0)
		box.add_child(ul)
	if pst2 > 0:
		var stl: = UITheme.label(L.t("min_star_have", [pst2, pmax2]) if not known else (L.t("err_minion_ult_have") if pmax2 == 1 else L.t("err_minion_max")), 12, UITheme.GREEN if not known else UITheme.TEXT_DIM)
		stl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		stl.custom_minimum_size = Vector2(260, 0)
		box.add_child(stl)
	var hint: = ""
	match ctx:
		"inv":
			hint = ("" if known else L.t("itip_minion_inv") + "\n") + (L.t("itip_locked") if item.get("lock", false) else L.t("itip_sell", [L.num(sim.sell_price(item))]))\
			+ "  ·  " + L.t("itip_unlock" if item.get("lock", false) else "itip_lock")
		"loot":
			hint = L.t("itip_loot")
		"stash":
			hint = L.t("itip_stash")
		"chest":
			hint = L.t("itip_chest")
		"auction":
			hint = L.t("itip_auction" if can_trade else "itip_auction_no")
	hint = ""
	if hint != "":
		box.add_child(_spacer(3))
		var hl: = UITheme.label(hint, 12, Color(UITheme.TEXT_DIM, 0.85))
		hl.set_meta("hint", true)
		box.add_child(hl)
	return card





func _build_bless_row(p: Control) -> void :
	var n: int = Defs.BLESS_SLOT_LEVELS.size()
	var x0: float = INV_W * 0.5 - (n * 34.0 + (n - 1) * 6.0) * 0.5
	for i in n:
		var s: = ItemSlot.new(34)
		s.ctx = "bless"
		s.position = Vector2(roundf(x0 + i * 40.0), INV_TOP_H - 44.0)
		s.ghost = Art.tex("icons/bless/kindling")
		_wire_hover(s)
		var slot: = i
		s.clicked.connect( func(_s: ItemSlot, button: int, double: bool) -> void :
			if button != MOUSE_BUTTON_LEFT or sim == null:
				return
			var picked: Variant = _pick_rune()
			if picked != null:
				_place_rune(picked, slot)
				return
			if sim.bless_at(slot) == null:
				return
			if double:
				_sel_bless = -1
				_send({"a": "bless_unequip", "slot": slot})
			else:
				_sel_bless = slot
				_sel_id = -1
				_sel_equip = ""
				refresh())
		p.add_child(s)
		_bless_row.append(s)
	_build_pick(p)


func _refresh_bless_row() -> void :
	var open_n: int = sim.bless_slots()
	for i in _bless_row.size():
		var s: ItemSlot = _bless_row[i]
		var it: Variant = sim.bless_at(i)
		s.set_item(it, _sel_bless == i, false, i >= open_n)
		if it == null:
			s.tooltip_text = L.t("bless_slot_locked", [Defs.BLESS_SLOT_LEVELS[i]]) if i >= open_n else ""



class PickTile:
	extends Control
	signal pressed(slot: int)
	var slot: = 0
	var item: Variant = null
	var state: = "ok"
	var note: = ""
	var _hover: = false

	func _init(n: int) -> void :
		slot = n
		size = Vector2(90, 52)
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func set_state(it: Variant, st: String, text: String) -> void :
		var changed: bool = st != state or text != note or (it == null) != (item == null) or (it != null and item != null and int(it["id"]) != int(item["id"]))
		item = it
		state = st
		note = text
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if st == "ok" else Control.CURSOR_ARROW
		if changed:
			queue_redraw()

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			pressed.emit(slot)
			accept_event()

	func _draw() -> void :
		var hot: bool = _hover and state == "ok"
		draw_style_box(UITheme.box(UITheme.BG_RAISED if hot else UITheme.BG_SLOT, UITheme.GOLD if hot else (UITheme.BORDER_HI if state == "ok" else Color(UITheme.BORDER, 0.5)), 1, 3), Rect2(Vector2.ZERO, size))
		var dimmed: bool = state != "ok"
		var f: = UITheme.font_bold
		UITheme.draw_fit(self, f, Vector2(7, 16), L.t("bless_slot_n", [slot + 1]), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(UITheme.TEXT_DIM, 0.55) if dimmed else UITheme.GOLD)
		var box: = Rect2(size.x - 34, 5, 28, 28)
		if state == "locked":
			var c: = box.get_center()
			draw_rect(Rect2(c.x - 6, c.y - 1, 12, 9), Color(UITheme.BORDER, 0.7))
			draw_arc(Vector2(c.x, c.y - 1), 4.0, PI, TAU, 10, Color(UITheme.BORDER, 0.7), 1.5)
		elif item != null:
			var col: Color = UITheme.item_color(item)
			draw_rect(box, Color(col, 0.16))
			draw_texture_rect(Art.icon(item), box.grow(-1), false, Color(1, 1, 1, 0.45) if dimmed else Color.WHITE)
			draw_rect(box, Color(col, 0.8), false, 1.0)
		else:
			draw_rect(box, Color(UITheme.BORDER, 0.5), false, 1.0)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(7, size.y - 8), note, HORIZONTAL_ALIGNMENT_LEFT, size.x - 12, 11, UITheme.BAD if state == "no" else (Color(UITheme.TEXT_DIM, 0.7) if dimmed else UITheme.TEXT))




func _build_pick(p: Control) -> void :
	var panel: = Panel.new()
	panel.add_theme_stylebox_override("panel", UITheme.box(Color(UITheme.BG, 0.97), UITheme.GOLD, 1, 4))
	panel.position = Vector2(236, 46)
	panel.size = Vector2(190, 170)
	panel.visible = false
	p.add_child(panel)
	var head: = UITheme.label("", 13, UITheme.GOLD, true)
	head.position = Vector2(8, 5)
	head.size = Vector2(150, 18)
	panel.add_child(head)
	var name_l: = UITheme.label("", 12, UITheme.TEXT)
	name_l.position = Vector2(8, 23)
	name_l.size = Vector2(174, 16)
	name_l.clip_text = true
	panel.add_child(name_l)
	var close_b: = Button.new()
	close_b.text = "×"
	close_b.flat = true
	close_b.focus_mode = Control.FOCUS_NONE
	close_b.add_theme_font_size_override("font_size", 16)
	close_b.position = Vector2(164, 0)
	close_b.size = Vector2(24, 24)
	close_b.pressed.connect( func() -> void :
		_pick_on = false
		refresh())
	panel.add_child(close_b)
	var tiles: Array = []
	for i in Defs.BLESS_SLOT_LEVELS.size():
		var t: = PickTile.new(i)
		t.position = Vector2(4 + (i % 2) * 92, 44 + (i / 2) * 56)
		t.pressed.connect( func(slot: int) -> void :
			var picked: Variant = _pick_rune()
			if picked != null:
				_place_rune(picked, slot))
		panel.add_child(t)
		tiles.append(t)
	_pick = {"panel": panel, "head": head, "name": name_l, "tiles": tiles, "close": close_b}



func _pick_rune() -> Variant:
	if sim == null or not _pick_on or _sel_id < 0:
		return null
	for it: Dictionary in sim.st["inv"]:
		if int(it["id"]) == _sel_id and Items.is_bless(it):
			return it
	return null


func _refresh_pick() -> void :
	var rune: Variant = _pick_rune()
	_pick["panel"].visible = rune != null
	if rune == null:
		_pick_on = false
		return
	_pick["head"].text = L.t("bless_pick_head")
	_pick["name"].text = L.item_name(rune)
	_pick["name"].add_theme_color_override("font_color", UITheme.item_color(rune))
	_pick["close"].tooltip_text = ""
	var open_n: int = sim.bless_slots()
	for i in _pick["tiles"].size():
		var t: PickTile = _pick["tiles"][i]
		var there: Variant = sim.bless_at(i)
		if i >= open_n:
			t.set_state(null, "locked", L.t("bless_at_level", [Defs.BLESS_SLOT_LEVELS[i]]))
			t.tooltip_text = L.t("bless_slot_locked", [Defs.BLESS_SLOT_LEVELS[i]])
			continue
		var err: String = sim.bless_error(rune, i)
		if err != "":
			t.set_state(there, "no", L.t("pick_" + err) if err in ["bless_same", "bless_class"] else L.t("pick_no"))
			t.tooltip_text = L.t("err_" + err)
		else:
			t.set_state(there, "ok", L.t("pick_swap") if there != null else L.t("pick_empty"))
			t.tooltip_text = ""








const AUC_W: = 814.0
const AUC_H: = 404.0
const AUC_LEFT: = 372.0
const AUC_PER: = 8
const AUC_SLOT: = 40.0
const AUC_PITCH: = 43.0


func _build_auction() -> void :
	var p: = _page("auction")
	var up: = Panel.new()
	up.size = Vector2(AUC_LEFT, 112)
	p.add_child(up)

	var auc_col: Color = UiFx.accent("auction")
	UiFx.stage(up, auc_col, Vector2(0.34, 0.5), 0.9, "mote", 7, 0.6)
	var orlen: = NpcPortrait.new()
	orlen.position = Vector2(8, 8)
	orlen.size = Vector2(78, 96)
	up.add_child(orlen)
	if not orlen.use_avatar("auction", Color("5fb86a")):
		orlen.set_emblem("auction", Color("5fb86a"))
	var up_glow: = UiFx.Pulse.new(auc_col)
	up_glow.position = Vector2(94, 24)
	up_glow.size = Vector2(64, 64)
	up_glow.radius = 2
	up.add_child(up_glow)
	var slot: = ItemSlot.new(64)
	slot.ctx = "auction"
	slot.position = Vector2(94, 24)
	slot.ghost = Art.tex("icons/ui/hud_auction")
	_wire_hover(slot)
	slot.clicked.connect( func(_s: ItemSlot, _b: int, _d: bool) -> void :

		if _auc_id >= 0:
			_auc_id = -1
			_auc_msg = ""
			Sfx.play("unequip")
			refresh())
	slot.drop_fn = _auction_place
	up.add_child(slot)
	var up_name: = UITheme.label("", 15, UITheme.TEXT, true)
	up_name.position = Vector2(170, 12)
	up_name.size = Vector2(AUC_LEFT - 170 - 34, 20)
	up_name.clip_text = true
	up.add_child(up_name)
	var up_text: = UITheme.label("", 13, UITheme.TEXT_DIM)
	up_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	up_text.position = Vector2(170, 34)
	up_text.size = Vector2(AUC_LEFT - 170 - 10, 40)
	up.add_child(up_text)
	var up_btn: = Button.new()
	up_btn.focus_mode = Control.FOCUS_NONE
	up_btn.position = Vector2(170, 76)
	up_btn.size = Vector2(120, 28)
	up_btn.add_theme_font_size_override("font_size", 14)
	up_btn.pressed.connect(_auction_upload)
	up.add_child(up_btn)
	var help: = UITheme.label("?", 15, UITheme.GOLD, true)
	help.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	help.position = Vector2(AUC_LEFT - 30, 6)
	help.size = Vector2(22, 22)
	help.mouse_filter = Control.MOUSE_FILTER_STOP
	help.mouse_default_cursor_shape = Control.CURSOR_HELP
	help.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG, UITheme.BORDER_HI, 1, 11))
	up.add_child(help)

	var heads: Array = []
	var rows: Array = []
	for r in 2:
		var head: = SectionHead.new()
		head.position = Vector2(0, 122 + r * 74)
		head.size = Vector2(AUC_LEFT, 18)
		p.add_child(head)
		heads.append(head)
		var row: Array = []
		for i in AUC_PER:
			var s: = ItemSlot.new(AUC_SLOT)
			s.ctx = "listed"
			s.position = Vector2(i * 46.5, 144 + r * 74)
			_wire_hover(s)
			var is_recv: bool = r == 1
			var idx: = i
			s.clicked.connect( func(sl: ItemSlot, button: int, _d: bool) -> void :
				if sl.item == null or button != MOUSE_BUTTON_LEFT or sim == null:
					return
				var key: String = _auction_key(is_recv, idx + (_auc_rpage if is_recv else _auc_lpage) * AUC_PER)
				_auc_sel = "" if key == _auc_sel else key
				_auc_msg = ""
				Sfx.play("click")
				refresh())
			p.add_child(s)
			row.append(s)
		rows.append(row)



	var pagers: Array = []
	var page_lbls: Array = []
	for r in 2:
		var pager: Array = []
		var is_recv: bool = r == 1
		for k in 2:
			var pb: = Button.new()
			pb.focus_mode = Control.FOCUS_NONE
			pb.text = "‹" if k == 0 else "›"
			pb.size = Vector2(30, 22)
			pb.position = Vector2(AUC_LEFT - 30 - (1 - k) * 70, 114 + r * 74)
			pb.add_theme_font_size_override("font_size", 15)
			var step: int = -1 if k == 0 else 1
			pb.pressed.connect( func() -> void :
				if is_recv:
					_auc_rpage += step
				else:
					_auc_lpage += step
				_auc_sel = ""
				Sfx.play("click")
				refresh())
			p.add_child(pb)
			pager.append(pb)
		pagers.append(pager)
		var page_lbl: = UITheme.label("", 12, UITheme.TEXT_DIM)
		page_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		page_lbl.position = Vector2(AUC_LEFT - 70, 116 + r * 74)
		page_lbl.size = Vector2(40, 18)
		p.add_child(page_lbl)
		page_lbls.append(page_lbl)

	var sel: = Panel.new()
	sel.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 4))
	sel.position = Vector2(0, 268)
	sel.size = Vector2(AUC_LEFT, 62)
	p.add_child(sel)
	var sel_name: = UITheme.label("", 14, UITheme.TEXT, true)
	sel_name.position = Vector2(10, 8)
	sel_name.size = Vector2(AUC_LEFT - 150, 20)
	sel_name.clip_text = true
	sel.add_child(sel_name)
	var sel_text: = UITheme.label("", 12, UITheme.TEXT_DIM)
	sel_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sel_text.position = Vector2(10, 28)
	sel_text.size = Vector2(AUC_LEFT - 150, 32)
	sel.add_child(sel_text)
	var wd_btn: = Button.new()
	wd_btn.focus_mode = Control.FOCUS_NONE
	wd_btn.position = Vector2(AUC_LEFT - 132, 4)
	wd_btn.size = Vector2(122, 26)
	wd_btn.add_theme_font_size_override("font_size", 13)
	wd_btn.pressed.connect(_auction_withdraw)
	sel.add_child(wd_btn)

	var wd_all: = Button.new()
	wd_all.focus_mode = Control.FOCUS_NONE
	wd_all.position = Vector2(AUC_LEFT - 132, 33)
	wd_all.size = Vector2(122, 26)
	wd_all.add_theme_font_size_override("font_size", 13)
	wd_all.pressed.connect(_auction_withdraw_all)
	sel.add_child(wd_all)

	var links: Array = []
	for k in 3:
		var b: = Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.position = Vector2(k * 125.3, 338)
		b.size = Vector2(121, 28)
		b.add_theme_font_size_override("font_size", 13)
		var which: = k
		b.pressed.connect( func() -> void : _auction_link(which))
		p.add_child(b)
		links.append(b)
	var note: = UITheme.label("", 11, Color(UITheme.TEXT_DIM, 0.8))
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.position = Vector2(0, 372)
	note.size = Vector2(AUC_LEFT, 30)
	p.add_child(note)

	var x0: = AUC_LEFT + 12.0
	var inv_head: = SectionHead.new()
	inv_head.position = Vector2(x0, 0)
	inv_head.size = Vector2(AUC_W - x0, 18)
	p.add_child(inv_head)
	var grid: Array = []
	for n in Defs.INV_CAP:
		var s: = ItemSlot.new(AUC_SLOT)
		s.ctx = "auction"
		s.position = Vector2(x0 + (n % 10) * AUC_PITCH, 22 + (n / 10) * AUC_PITCH)
		_wire_hover(s)
		s.drag_ok = func(it: Dictionary) -> bool: return sim != null and Items.tradable(it)
		s.clicked.connect( func(sl: ItemSlot, button: int, _d: bool) -> void :
			if sl.item != null and button == MOUSE_BUTTON_LEFT:
				_auction_place(int(sl.item["id"])))
		p.add_child(s)
		grid.append(s)
	var msg: = UITheme.label("", 13, UITheme.TEXT_DIM)
	msg.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	msg.position = Vector2(x0, 22 + (Defs.INV_CAP / 10) * AUC_PITCH + 4)
	msg.size = Vector2(AUC_W - x0, 36)
	p.add_child(msg)
	_auc = {"glow": up_glow, "slot": slot, "name": up_name, "text": up_text, "upload": up_btn, "help": help, "heads": heads, "rows": rows, 
		"sel_name": sel_name, "sel_text": sel_text, "withdraw": wd_btn, "withdraw_all": wd_all, "links": links, "note": note, "inv_head": inv_head, 
		"grid": grid, "msg": msg, "shown": [[], []], "pager": pagers, "page_lbl": page_lbls}



func _auction_key(is_recv: bool, idx: int) -> String:
	var list: Array = sim.st["auction"]["recv" if is_recv else "list"]
	if idx < 0 or idx >= list.size():
		return ""
	return "r" + str(list[idx]["iid"]) if is_recv else "l%d" % int(list[idx]["lid"])



func _auction_place(item_id: int) -> void :
	if sim == null:
		return
	var it: Variant = sim.find_item(item_id)
	if it == null or sim.equip_slot_of(it) != "":
		return
	var err: String = sim.auction_error(it)
	var held: int = market.hold_left(item_id) if market != null else 0
	if err == "" and held > 0:
		Sfx.play("error")
		_auc_msg = L.t("err_trade_hold_t", [L.duration(held)])
		_auc_msg_col = UITheme.BAD
		refresh()
		return
	if err != "" and err != "auction_full":
		Sfx.play("error")
		_auc_msg = L.t("err_" + err)
		_auc_msg_col = UITheme.BAD
		refresh()
		return
	_auc_id = item_id
	_auc_msg = ""
	Sfx.play("equip")
	refresh()



func _hold_of(item: Dictionary) -> int:
	if market == null or not item.has("id") or not Items.tradable(item):
		return 0
	return market.hold_left(int(item["id"]))



func _trade_text(item: Dictionary) -> String:
	if not Items.tradable(item):
		return L.t("min_bound")

	return L.t("min_tradable")


var _auc_locked: = false


func _auction_upload() -> void :
	if _auc_locked:
		open_shop("trade")
		return
	if sim == null or market == null or _auc_id < 0:
		return
	var it: Variant = sim.find_item(_auc_id)
	var item_name: String = L.item_name(it) if it != null else ""
	var err: String = await market.upload(_auc_id)


	_auction_upload_done(err, item_name)
	if is_inside_tree():
		await get_tree().process_frame
		await get_tree().process_frame
		Trail.note("auction upload: Bild danach gezeichnet")


func _auction_upload_done(err: String, item_name: String) -> void :
	if sim == null:
		return
	Trail.note("auction upload: zurueck (%s)" % ("ok" if err == "" else err))
	if err != "":
		Sfx.play("error")
		_auc_msg = L.t("err_" + err)
		_auc_msg_col = UITheme.BAD
	else:
		Sfx.play("take")
		_auc_msg = L.t("auc_uploaded", [item_name])
		_auc_msg_col = UITheme.GREEN
		_auc_id = -1
		var listed: Array = sim.st["auction"]["list"]
		_auc_sel = ("l" + str(int(listed[-1]["lid"]))) if not listed.is_empty() else ""
		_auc_lpage = maxi(0, (listed.size() - 1) / AUC_PER)
	Trail.note("auction upload: Auswahl gesetzt")
	market_done.emit()
	Trail.note("auction upload: HUD aktualisiert")
	refresh()
	Trail.note("auction upload fertig (%s)" % (err if err != "" else "ok"))


func _auction_withdraw() -> void :
	if sim == null or market == null or _auc_sel == "" or _auc_all >= 0:
		return
	var err: String = await market.withdraw_received(_auc_sel.substr(1)) if _auc_sel.begins_with("r") else await market.withdraw(int(_auc_sel.substr(1)))
	if sim == null:
		return
	if err != "":
		Sfx.play("error")
		_auc_msg = L.t("err_" + err)
		_auc_msg_col = UITheme.BAD
	else:
		Sfx.play("take")
		_auc_msg = L.t("auc_withdrawn")
		_auc_msg_col = UITheme.GREEN
		_auc_sel = ""
	market_done.emit()
	refresh()



func _mail_items_open() -> int:
	var n: = 0
	for m: Dictionary in sim.st["mail"]:
		if int(m["done"]) == 0:
			n += m["items"].size()
	return n




func _auction_withdraw_all() -> void :
	if _auc_all >= 0:

		_auc_all_stop = true
		Sfx.play("click")
		refresh()
		return
	if sim == null or market == null:
		return
	var total: int = sim.auction_ready().size()
	if total <= 0:
		return
	_auc_all = total
	_auc_all_got = 0
	_auc_all_stop = false
	_auc_sel = ""
	_auc_msg = ""
	Sfx.play("click")
	refresh()
	var err: = ""
	while sim != null:
		var before: int = sim.auction_ready().size()
		if before <= 0:
			break
		var m0: int = _mail_items_open()
		var t_round: int = Time.get_ticks_msec()
		err = await market.withdraw_all()
		if sim == null:
			return
		var after: int = sim.auction_ready().size()
		_auc_all_got += maxi(0, _mail_items_open() - m0)
		refresh()
		if err != "" or after >= before or _auc_all_stop or after <= 0:
			break


		var pause: float = clampf(float(Time.get_ticks_msec() - t_round) / 2000.0, 0.5, 2.0)
		await get_tree().create_timer(pause).timeout
		if sim == null:
			return
		if _auc_all_stop:
			break
	var got: int = _auc_all_got
	_auc_all = -1
	if err != "" and err != "auction_none":
		Sfx.play("error")
		_auc_msg = L.t("err_" + err) + ("  " + L.t("auc_withdrawn_n", [got]) if got > 0 else "")
		_auc_msg_col = UITheme.BAD
	else:
		Sfx.play("take")
		_auc_msg = L.t("auc_withdrawn_n", [got])
		_auc_msg_col = UITheme.GREEN
	market_done.emit()
	refresh()


func _auction_link(which: int) -> void :
	if which == 2:
		open("mail")
		return
	var url: String = SteamLink.inventory_url() if which == 0 else SteamLink.market_url()
	if url == "":
		Sfx.play("error")
		_auc_msg = L.t("auc_no_steam")
		_auc_msg_col = UITheme.TEXT_DIM
		refresh()
	else:
		OS.shell_open(url)



static func clock_text(secs: int) -> String:
	return "%d:%02d" % [secs / 60, secs % 60]




var trade_view: TradeView
var lf_view: LootFilterView


func _build_lfilter() -> void :
	var p: = _page("lfilter")
	lf_view = LootFilterView.new()
	lf_view.send.connect( func(d: Dictionary) -> void : _send(d))
	lf_view.note.connect( func(text: String, _bad: bool) -> void :
		wins["lfilter"].ask(text, L.t("lf_clear"), L.t("ask_cancel"), func() -> void : lf_view.clear_all()))
	p.add_child(lf_view)
var _trade_t: = -1000.0
var _trade_loading: = false


func _build_trade() -> void :
	var p: = _page("trade")
	trade_view = TradeView.new()
	trade_view.tip_builder = item_tip
	trade_view.wire_hover = _wire_hover
	trade_view.sim = sim
	trade_view.act.connect( func(kind: String, args: Dictionary) -> void : _trade_act(kind, args))
	trade_view.query_changed.connect( func() -> void : _trade_load())
	trade_view.price_wanted.connect( func(hk: String, cur: String) -> void : _trade_price(hk, cur))
	p.add_child(trade_view)



func trade_box_count() -> int:
	if trade_view == null:
		return 0
	var b: Dictionary = trade_view.view.get("box", {})
	return b.get("items", []).size() + (1 if int(b.get("gold", 0)) > 0 else 0)


var _trade_again: = false


func _trade_load() -> void :
	if market == null or trade_view == null:
		return
	if _trade_loading:

		_trade_again = true
		return
	_trade_loading = true
	_trade_again = false
	_trade_t = Time.get_ticks_msec() / 1000.0
	var v: Dictionary = await market.th_view(trade_view.query.duplicate())
	_trade_loading = false
	if trade_view == null or not is_instance_valid(trade_view):
		return
	if _trade_again:

		_trade_load()
		return
	trade_view.sim = sim
	trade_view.set_view(v)
	if is_open("npc"):
		_refresh_npc()
	_refresh_nav()


func _trade_price(hk: String, cur: String) -> void :
	if market == null or trade_view == null:
		return
	var info: Dictionary = await market.th_price(hk, cur)
	if trade_view != null and is_instance_valid(trade_view):
		trade_view.set_price(info)


func _refresh_trade() -> void :
	trade_view.sim = sim
	trade_view.steam_locked = market_locked
	if not _trade_loading and Time.get_ticks_msec() / 1000.0 - _trade_t > 30.0:
		_trade_load()
	trade_view.refresh()


func _trade_act(kind: String, args: Dictionary) -> void :
	if kind == "steam":

		if market_locked:
			Sfx.play("error")
			trade_view.flash(L.t("err_market_locked"), true)
			return
		open("auction")
		return
	if market == null or sim == null or trade_view.busy:
		return
	trade_view.busy = true
	trade_view.msg = ""
	trade_view.refresh()
	var err: = ""
	var ok: = ""
	match kind:
		"list":
			Trail.note("th: list %s %s" % [str(args.get("id", "")), str(args.get("price", ""))])
			var lid_item: int = int(args["id"])
			var packed: = -1
			if args.has("mat"):

				var inv_n: int = sim.st["inv"].size()
				_send({"a": "mat_pack", "gem": str(args["mat"]), "n": int(args["n"])})
				if sim.st["inv"].size() > inv_n:
					packed = int(sim.st["inv"].back()["id"])
					lid_item = packed
			var it: Variant = sim.find_item(lid_item)
			var nm: String = L.item_name(it) if it != null else ""
			if args.has("mat") and packed < 0:
				err = "no_mats"
			else:
				err = await market.th_list(lid_item, int(args["price"]), str(args["cur"]), str(args.get("type", "fix")), int(args.get("dur", 0)), int(args.get("start", 0)))
			if err != "" and packed >= 0 and sim != null and sim.find_item(packed) != null:
				_send({"a": "mat_unpack", "id": packed})
			if err == "":
				ok = L.t("th_ok_list", [nm])
				trade_view.clear_price()
		"cancel":
			err = await market.th_cancel(int(args["lid"]))
			ok = L.t("th_ok_cancel")
		"buy":
			err = await market.th_buy(int(args["lid"]))
			ok = L.t("th_ok_buy")
		"bid":
			err = await market.th_bid(int(args["lid"]), int(args["amount"]))
			ok = L.t("th_ok_bid")
		"collect":
			err = await market.th_collect()
			ok = L.t("th_ok_collect")
	Trail.note("th: %s -> '%s'" % [kind, err])
	if sim == null or trade_view == null:
		return
	trade_view.busy = false
	if err != "":
		Sfx.play("error")
		trade_view.flash(L.t("err_" + err), true)
	else:
		Sfx.play("take" if kind != "buy" else "sell")
		if kind != "collect":
			trade_view.close_dialogs()
		trade_view.flash(ok, false)
	Trail.note("th: done, reload")
	market_done.emit()
	_trade_t = -1000.0
	await _trade_load()
	Trail.note("th: reloaded")
	refresh()


func _refresh_auction() -> void :
	sim.now = Market.clock()
	var auc: Dictionary = sim.st["auction"]
	var inv: Array = sim.st["inv"]

	var up_item: Variant = null
	if _auc_id >= 0:
		for it: Dictionary in inv:
			if int(it["id"]) == _auc_id:
				up_item = it
		if up_item == null:
			_auc_id = -1
	_auc["slot"].set_item(up_item, false)
	_auc["glow"].set_active(up_item == null)
	if up_item == null:
		_auc["slot"].tooltip_text = ""
	_auc["name"].text = L.item_name(up_item) if up_item != null else L.t("auc_upload_head")
	_auc["name"].add_theme_color_override("font_color", UITheme.item_color(up_item) if up_item != null else UITheme.GOLD)
	var full: bool = auc["list"].size() >= Defs.AUCTION_MAX
	_auc["text"].text = L.t("auc_full") if full else (L.t("auc_ready") if up_item != null else L.t("auc_place"))
	UITheme.fit_lines(_auc["text"], 2)
	_auc["text"].add_theme_color_override("font_color", UITheme.BAD if full else UITheme.TEXT_DIM)
	_auc["upload"].text = L.t("auc_upload")
	_auc["upload"].disabled = up_item == null or full


	_auc_locked = shop_client != null and shop_client.active() and not ShopData.market_open(sim.st.get("shop", {}))
	if _auc_locked:
		_auc["text"].text = L.t("auc_license_need", [ShopView.num(ShopData.MARKET_PRICE)])
		UITheme.fit_lines(_auc["text"], 2)
		_auc["text"].add_theme_color_override("font_color", UITheme.STEAM)
		_auc["upload"].text = L.t("auc_license_btn", [ShopView.num(ShopData.MARKET_PRICE)])
		_auc["upload"].disabled = false
	_auc["help"].tooltip_text = L.t("auc_help", [Defs.AUCTION_MAX])

	_auc["heads"][0].set_text(L.t("auc_listed", [auc["list"].size(), Defs.AUCTION_MAX]))

	var per: int = AUC_PER
	_auc["heads"][1].set_text(L.t("auc_received", [auc["recv"].size()]), auc["recv"].is_empty())

	var page_of: Array = [_auc_lpage, _auc_rpage]
	for r in 2:
		var n_items: int = auc["recv" if r == 1 else "list"].size()
		var pages: int = maxi(1, int(ceil(n_items / float(per))))
		page_of[r] = clampi(int(page_of[r]), 0, pages - 1)
		for k in 2:
			var pb: Button = _auc["pager"][r][k]
			pb.visible = pages > 1
			pb.disabled = (int(page_of[r]) == 0) if k == 0 else (int(page_of[r]) >= pages - 1)
		_auc["page_lbl"][r].visible = pages > 1
		_auc["heads"][r].size.x = AUC_LEFT - (108 if pages > 1 else 0)
		_auc["page_lbl"][r].text = str(int(page_of[r]) + 1) + "/" + str(pages)
	_auc_lpage = int(page_of[0])
	_auc_rpage = int(page_of[1])
	var sel_item: Variant = null
	var sel_state: = ""
	var can_withdraw: = false
	for r in 2:
		var list: Array = auc["recv" if r == 1 else "list"]
		var off: int = (_auc_rpage if r == 1 else _auc_lpage) * per
		for i in _auc["rows"][r].size():
			var s: ItemSlot = _auc["rows"][r][i]
			var entry: Variant = list[i + off] if i + off < list.size() else null
			var it: Variant = null
			if entry != null:
				it = entry["item"] if r == 0 else _auction_recv_item(entry)
			var key: String = _auction_key(r == 1, i + off)
			s.set_item(it, key != "" and key == _auc_sel)
			if it == null:
				s.tooltip_text = ""
			elif key == _auc_sel:
				sel_item = it
				if r == 1:
					sel_state = L.t("auc_recv_ready")
					can_withdraw = true
				else:
					var wait: int = sim.auction_wait(entry)
					sel_state = L.t("auc_pending") if wait < 0 else (L.t("auc_cooldown", [clock_text(wait)]) if wait > 0 else L.t("auc_withdrawable"))
					can_withdraw = wait == 0
	if sel_item == null:
		_auc_sel = ""
	_auc["sel_name"].text = L.item_name(sel_item) if sel_item != null else L.t("auc_select")

	_auc["sel_name"].add_theme_font_override("font", UITheme.font_title if sel_item != null else UITheme.font_body)
	_auc["sel_name"].add_theme_color_override("font_color", UITheme.item_color(sel_item) if sel_item != null else UITheme.TEXT_DIM)
	_auc["sel_text"].text = sel_state
	_auc["withdraw"].text = L.t("auc_withdraw")
	_auc["withdraw"].disabled = not can_withdraw or _auc_all >= 0
	_auc["withdraw"].tooltip_text = ""
	var ready_n: int = sim.auction_ready().size()
	if _auc_all >= 0:

		_auc["withdraw_all"].text = L.t("auc_withdraw_stopping") if _auc_all_stop else L.t("auc_withdraw_busy_stop", [mini(_auc_all_got, _auc_all), _auc_all])
		_auc["withdraw_all"].disabled = _auc_all_stop
	else:
		_auc["withdraw_all"].text = L.t("auc_withdraw_all", [ready_n])
		_auc["withdraw_all"].disabled = ready_n <= 0
	_auc["withdraw_all"].tooltip_text = ""
	for k in 3:
		_auc["links"][k].text = L.t(["auc_my_inv", "auc_buy", "tab_mail"][k])
	_auc["links"][0].tooltip_text = ""
	_auc["links"][1].tooltip_text = ""
	var waiting: int = sim.mail_unclaimed()
	_auc["links"][2].text = L.t("tab_mail") + (" (%d)" % waiting if waiting > 0 else "")
	_auc["links"][2].add_theme_color_override("font_color", UITheme.GOLD if waiting > 0 else UITheme.TEXT)
	_auc["note"].text = ""

	var cap: int = sim.inv_cap()
	var tradable_n: = 0
	for n in _auc["grid"].size():
		var s: ItemSlot = _auc["grid"][n]
		var it: Variant = inv[n] if n < inv.size() else null
		s.visible = n / 10 < (cap + 9) / 10
		s.set_item(it, it != null and int(it["id"]) == _auc_id, false, n >= cap)
		s.set_dim(it != null and not Items.tradable(it))
		if it != null and Items.tradable(it):
			tradable_n += 1
	_auc["inv_head"].set_text(L.t("auc_backpack", [tradable_n]))
	_auc["msg"].position.y = 22 + ((cap + 9) / 10) * AUC_PITCH + 4
	_auc["msg"].text = _auc_msg
	_auc["msg"].add_theme_color_override("font_color", _auc_msg_col)



func _auction_recv_item(entry: Dictionary) -> Variant:
	var it: Dictionary = Items.from_game_id(str(entry["gid"]))
	if it.is_empty():
		return null
	it["id"] = -1000 - absi(hash(str(entry["iid"])) % 100000)
	return it




const MAIL_W: = 640.0
const MAIL_H: = 330.0
const MAIL_LIST_W: = 236.0


class MailRow:
	extends Control
	signal pressed(id: int)
	var mail_id: = -1
	var title: = ""
	var sub: = ""
	var fresh: = false
	var selected: = false
	var _hover: = false

	func _init() -> void :
		custom_minimum_size = Vector2(MenuPanel.MAIL_LIST_W - 12, 42)
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		mouse_entered.connect( func() -> void :
			_hover = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hover = false
			queue_redraw())

	func _gui_input(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			pressed.emit(mail_id)

	func _draw() -> void :
		draw_style_box(UITheme.box(UITheme.BG_RAISED if selected or _hover else UITheme.BG_SLOT, UITheme.GOLD if selected else UITheme.BORDER, 1, 3), Rect2(Vector2.ZERO, size))
		if fresh:
			draw_circle(Vector2(12, size.y * 0.5), 4.0, UITheme.GOLD)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(24, 17), title, HORIZONTAL_ALIGNMENT_LEFT, size.x - 30, 13, UITheme.TEXT if fresh else UITheme.TEXT_DIM)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(24, 34), sub, HORIZONTAL_ALIGNMENT_LEFT, size.x - 30, 11, Color(UITheme.TEXT_DIM, 0.85))


func _build_mail() -> void :
	var p: = _page("mail")
	var scroll: = ScrollContainer.new()
	scroll.position = Vector2(0, 0)
	scroll.size = Vector2(MAIL_LIST_W, MAIL_H - 76)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	p.add_child(scroll)
	var clear: = Button.new()
	clear.focus_mode = Control.FOCUS_NONE
	clear.position = Vector2(0, MAIL_H - 32)
	clear.size = Vector2(MAIL_LIST_W - 12, 30)
	clear.add_theme_font_size_override("font_size", 13)
	clear.tooltip_text = ""
	clear.pressed.connect( func() -> void :
		Sfx.play("click")
		_send({"a": "mail_delete_read"})
		_mail_sig = "")
	p.add_child(clear)

	var claim_all: = Button.new()
	claim_all.focus_mode = Control.FOCUS_NONE
	claim_all.position = Vector2(0, MAIL_H - 68)
	claim_all.size = Vector2(MAIL_LIST_W - 12, 32)
	claim_all.add_theme_font_size_override("font_size", 14)
	claim_all.pressed.connect(_mail_claim_all)
	p.add_child(claim_all)
	var list: = VBoxContainer.new()
	list.add_theme_constant_override("separation", 4)
	scroll.add_child(list)
	var empty: = UITheme.label("", 14, UITheme.TEXT_DIM)
	empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	empty.position = Vector2(0, MAIL_H * 0.5 - 12)
	empty.size = Vector2(MAIL_W, 24)
	p.add_child(empty)
	var side: = Panel.new()
	side.position = Vector2(MAIL_LIST_W + 10, 0)
	side.size = Vector2(MAIL_W - MAIL_LIST_W - 10, MAIL_H)
	p.add_child(side)
	UiFx.stage(side, UiFx.accent("mail"), Vector2(0.5, 0.1), 0.6, "mote", 7, 0.5).glow_a = 0.6
	var w: float = side.size.x - 24
	var title: = UITheme.label("", 16, UITheme.GOLD, true)
	title.position = Vector2(12, 8)
	title.size = Vector2(w, 22)
	title.clip_text = true
	side.add_child(title)
	var from: = UITheme.label("", 12, UITheme.TEXT_DIM)
	from.position = Vector2(12, 31)
	from.size = Vector2(w, 16)
	from.clip_text = true
	side.add_child(from)
	var rule: = ColorRect.new()
	rule.color = Color(UITheme.BORDER_HI, 0.45)
	rule.position = Vector2(12, 52)
	rule.size = Vector2(w, 1)
	rule.mouse_filter = Control.MOUSE_FILTER_IGNORE
	side.add_child(rule)
	var body: = UITheme.label("", 13, UITheme.TEXT)
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.position = Vector2(12, 60)
	body.size = Vector2(w, 70)
	side.add_child(body)


	var slot_box: = ScrollContainer.new()
	slot_box.position = Vector2(12, 132)
	slot_box.size = Vector2(w, 137)
	slot_box.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	var svb: VScrollBar = slot_box.get_v_scroll_bar()
	svb.custom_minimum_size = Vector2(8, 0)
	svb.add_theme_stylebox_override("scroll", UITheme.box(Color(0, 0, 0, 0.35), Color(0, 0, 0, 0), 0, 4))
	svb.add_theme_stylebox_override("grabber", UITheme.box(Color(UITheme.GOLD, 0.45), Color(0, 0, 0, 0), 0, 4))
	svb.add_theme_stylebox_override("grabber_highlight", UITheme.box(Color(UITheme.GOLD, 0.75), Color(0, 0, 0, 0), 0, 4))
	svb.add_theme_stylebox_override("grabber_pressed", UITheme.box(UITheme.GOLD, Color(0, 0, 0, 0), 0, 4))
	side.add_child(slot_box)
	var slot_area: = Control.new()
	slot_area.custom_minimum_size = Vector2(8 * 45, 45)
	slot_box.add_child(slot_area)
	var slots: Array = []
	for i in Defs.MAIL_BUNDLE:
		var s: = ItemSlot.new(40)
		s.ctx = "mail"
		s.position = Vector2((i % 8) * 45, 2 + (i / 8) * 45)
		_wire_hover(s)
		var at: = i
		s.clicked.connect( func(sl: ItemSlot, button: int, _d: bool) -> void :
			if sl.item != null and button == MOUSE_BUTTON_LEFT:
				_mail_take(int(sl.item.get("id", -1)), at))
		slot_area.add_child(s)
		slots.append(s)
	var hint: = UITheme.label("", 11, Color(UITheme.TEXT_DIM, 0.85))
	hint.position = Vector2(12, MAIL_H - 60)
	hint.size = Vector2(w, 15)
	hint.clip_text = true
	side.add_child(hint)
	var coin: = TextureRect.new()
	coin.texture = Art.tex("icons/ui/gold")
	coin.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	coin.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	coin.position = Vector2(12, MAIL_H - 40)
	coin.size = Vector2(22, 22)
	coin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	side.add_child(coin)
	var gold: = UITheme.label("", 15, UITheme.GOLD, true)
	gold.position = Vector2(40, MAIL_H - 39)
	side.add_child(gold)
	var claim: = Button.new()
	claim.focus_mode = Control.FOCUS_NONE
	claim.position = Vector2(side.size.x - 142, MAIL_H - 44)
	claim.size = Vector2(130, 32)
	claim.add_theme_font_size_override("font_size", 15)
	claim.pressed.connect(_mail_claim)
	side.add_child(claim)

	var del: = Button.new()
	del.focus_mode = Control.FOCUS_NONE
	del.position = Vector2(side.size.x - 142 - 8 - 120, MAIL_H - 44)
	del.size = Vector2(120, 32)
	del.add_theme_font_size_override("font_size", 14)
	del.pressed.connect(_mail_delete)
	side.add_child(del)
	_mail = {"list": list, "scroll": scroll, "empty": empty, "side": side, "title": title, "from": from, "body": body, "slots": slots, 
		"coin": coin, "gold": gold, "claim": claim, "del": del, "clear": clear, "rows": [], "claim_all": claim_all, "slot_box": slot_box, 
		"slot_area": slot_area, "hint": hint}


var _mail_arm: = -1


func _mail_delete() -> void :
	if sim == null or _mail_sel < 0:
		return
	var m: Variant = sim.mail_by_id(_mail_sel)
	if m == null:
		return
	if not Sim.mail_read(m):

		Sfx.play("error")
		wins["mail"].flash(L.t("err_mail_has_items"))
		return
	_mail_arm = -1
	Sfx.play("click")
	_send({"a": "mail_delete", "id": _mail_sel})
	_mail_sel = -1
	_mail_sig = ""
	refresh()


func _mail_claim() -> void :
	if sim == null or market == null or _mail_sel < 0 or _mail_busy:
		return
	_mail_busy = true
	var sel_id: int = _mail_sel
	var err: String = await market.claim(_mail_sel)
	_mail_busy = false
	if sim == null:
		return
	if err != "":
		Sfx.play("error")
		wins["mail"].flash(L.t("err_" + err))
	else:
		Sfx.play("take")

		var left: Variant = sim.mail_by_id(sel_id)
		if left != null and int(left["done"]) == 0 and not left["items"].is_empty():
			wins["mail"].flash(L.t("mail_took_part", [left["items"].size()]))
			_mail_sig = ""
			market_done.emit()
			refresh()
			return

		for m: Dictionary in sim.st["mail"]:
			if int(m["done"]) == 0:
				_mail_sel = int(m["id"])
				break
	_mail_sig = ""
	market_done.emit()
	refresh()




func _mail_claim_all() -> void :
	if sim == null or market == null or _mail_busy:
		return
	_mail_busy = true
	var need: = 0
	for m: Dictionary in sim.st["mail"]:
		if int(m["done"]) == 0:
			need += m["items"].size()
	var err: String = await market.claim_all()
	_mail_busy = false
	if sim == null:
		return
	if err == "mail_space_all":
		Sfx.play("error")
		wins["mail"].flash(L.t("err_mail_space_all", [need, maxi(0, sim.inv_cap() - sim.st["inv"].size())]))
	elif err != "":
		Sfx.play("error")
		wins["mail"].flash(L.t("err_" + err))
	else:
		Sfx.play("take")
	_mail_sig = ""
	market_done.emit()
	refresh()



func _mail_take(item_id: int, idx: int = -1) -> void :
	if sim == null or market == null or _mail_sel < 0 or _mail_busy:
		return
	var m: Variant = sim.mail_by_id(_mail_sel)
	if m == null or int(m["done"]) != 0:
		return
	_mail_busy = true
	var err: String = await market.take(_mail_sel, item_id, idx)
	_mail_busy = false
	if sim == null:
		return
	if err != "":
		Sfx.play("error")
		wins["mail"].flash(L.t("err_" + err))
	else:
		Sfx.play("take")
	_mail_sig = ""
	market_done.emit()
	refresh()


var _mail_busy: = false
var _mail_shown: = -1


static func mail_date(at: int) -> String:
	if at <= 0:
		return ""
	var d: Dictionary = Time.get_datetime_dict_from_unix_time(at + Time.get_time_zone_from_system()["bias"] * 60)
	return "%d %s %d, %02d:%02d" % [int(d["day"]), ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"][int(d["month"]) - 1], int(d["year"]), int(d["hour"]), int(d["minute"])]


func _refresh_mail() -> void :

	var now_ms: int = int(Time.get_unix_time_from_system() * 1000.0)
	var mails: Array = sim.st["mail"].filter( func(mm: Dictionary) -> bool: return not Sim.mail_expired(mm, now_ms))

	var order: Array = mails.duplicate()
	order.reverse()

	if not order.is_empty() and int(order[0]["id"]) > _mail_seen:
		if _mail_seen > 0 and int(order[0]["done"]) == 0:
			_mail_sel = int(order[0]["id"])
		_mail_seen = int(order[0]["id"])
	if not mails.any( func(mm: Dictionary) -> bool: return int(mm["id"]) == _mail_sel):
		_mail_sel = -1
		for m: Dictionary in order:
			if int(m["done"]) == 0:
				_mail_sel = int(m["id"])
				break
		if _mail_sel < 0 and not order.is_empty():
			_mail_sel = int(order[0]["id"])
	var sig: = "%d/" % _mail_sel
	var open_n: = 0
	for m: Dictionary in order:
		sig += "%d.%d.%d," % [int(m["id"]), int(m["done"]), m["items"].size()]
		open_n += 1 if int(m["done"]) == 0 else 0
	_mail["claim_all"].visible = not order.is_empty()
	_mail["claim_all"].disabled = open_n == 0
	_mail["claim_all"].text = L.t("mail_claim_all") + (" (%d)" % open_n if open_n > 0 else "")
	_mail["empty"].visible = order.is_empty()
	_mail["empty"].text = L.t("mail_empty")
	_mail["side"].visible = not order.is_empty()
	_mail["scroll"].visible = not order.is_empty()
	var n_read: = 0
	for m: Dictionary in order:
		n_read += 1 if Sim.mail_read(m) else 0
	_mail["clear"].visible = not order.is_empty()
	_mail["clear"].disabled = n_read == 0
	_mail["clear"].text = L.t("mail_delete_read") + (" (%d)" % n_read if n_read > 0 else "")
	if _mail_arm != _mail_sel:
		_mail_arm = -1
	sig += "%d/" % _mail_arm
	if sig == _mail_sig:
		return
	_mail_sig = sig
	var list: VBoxContainer = _mail["list"]
	for c in list.get_children():
		list.remove_child(c)
		c.queue_free()
	_mail["rows"] = []
	for m: Dictionary in order:
		var row: = MailRow.new()
		row.mail_id = int(m["id"])
		row.title = L.t(str(m["sub"]))
		row.sub = "%s  ·  %s" % [L.t("mail_from_" + str(m["from"])), mail_date(int(m["at"]))]
		row.fresh = int(m["done"]) == 0
		row.selected = int(m["id"]) == _mail_sel
		row.pressed.connect( func(id: int) -> void :
			_mail_sel = id
			_mail_sig = ""
			Sfx.play("click")
			refresh())
		list.add_child(row)
		_mail["rows"].append(row)
	var cur: Variant = sim.mail_by_id(_mail_sel)
	if cur == null or Sim.mail_expired(cur, now_ms):
		return
	var mail: Dictionary = cur
	var done: bool = int(mail["done"]) != 0
	_mail["title"].text = L.t(str(mail["sub"]))
	_mail["from"].text = "%s  ·  %s" % [L.t("mail_from_" + str(mail["from"])), mail_date(int(mail["at"]))]
	var gone: int = Sim.mail_gone_at(mail)
	if gone > 0:
		var left_min: int = maxi(1, (gone - now_ms) / 60000)
		_mail["from"].text += "  ·  " + L.t("mail_gone_in", [("%d h" % ceili(left_min / 60.0)) if left_min >= 60 else ("%d min" % left_min)])
	_mail["body"].text = L.t(str(mail["sub"]) + "_d")
	for i in _mail["slots"].size():
		var s: ItemSlot = _mail["slots"][i]
		var it: Variant = mail["items"][i] if i < mail["items"].size() else null
		s.visible = it != null
		s.set_item(it, false)
		s.set_dim(done)
	var n_it: int = mini(mail["items"].size(), _mail["slots"].size())
	if int(mail["id"]) != _mail_shown:
		_mail_shown = int(mail["id"])
		_mail["slot_box"].scroll_vertical = 0
	_mail["slot_area"].custom_minimum_size = Vector2(8 * 45, 2 + maxi(1, (n_it + 7) / 8) * 45)
	_mail["hint"].text = L.t("mail_take_hint") if not done and mail["items"].size() > 1 else ""
	_mail["coin"].visible = int(mail["gold"]) > 0
	_mail["gold"].text = L.num(int(mail["gold"])) if int(mail["gold"]) > 0 else ""
	_mail["claim"].text = L.t("mail_claimed") if done else L.t("mail_claim")
	_mail["claim"].disabled = done
	_mail["del"].text = L.t("mail_delete_sure") if _mail_arm == _mail_sel else L.t("mail_delete")
	_mail["del"].tooltip_text = ""





func _build_profile() -> void :
	var p: = _page("profile")
	_profile = ProfileView.new()
	_profile.skin_requested.connect( func(sk: String) -> void : _send({"a": "skin", "id": sk}))
	_profile.rank_requested.connect( func() -> void : toggle("rank"))
	p.add_child(_profile)
	var r: = _page("rank")
	_rank = RankView.new()
	r.add_child(_rank)

	_log = LogView.new()
	_page("log").add_child(_log)

	_guide = GuideView.new()
	_guide.tour_requested.connect( func() -> void : tutorial_requested.emit())
	_page("guide").add_child(_guide)

	_page("news").add_child(PatchNotesView.new())

	_best = BestiaryView.new()
	_page("bestiary").add_child(_best)

	_outfit = OutfitView.new()
	_outfit.skin_requested.connect( func(sk: String) -> void : _send({"a": "skin", "id": sk}))
	_outfit.buy_requested.connect( func(sk: String) -> void :
		if sim == null:
			return
		var c: String = str(sim.st["hero"]["cls"])
		var id: String = "skin:%s/%s" % [c, sk]
		if ShopData.price(id) < 0 or shop_client == null or not shop_client.active():
			Sfx.play("error")
			show_error("shop_closed")
			return
		shop_buy(id, ShopData.price(id), L.x(Profile.skin_name(c, sk)), "outfit"))
	_page("outfit").add_child(_outfit)

	_shop = ShopView.new()
	_shop.buy_requested.connect( func(id: String, price: int, label: String) -> void : shop_buy(id, price, label, "shop"))
	_shop.pack_requested.connect(_shop_pack)
	_shop.follow_requested.connect( func(cid: String) -> void :

		setting_changed.emit("comp", cid)
		_shop.follow = cid)
	_page("shop").add_child(_shop)

	var tv: = TermsView.new()
	tv.position = Vector2.ZERO
	tv.size = PAGE_SIZE["terms"]
	_page("terms").add_child(tv)
	terms_view = tv
	_off = OfflineView.new()
	_off.closed.connect( func() -> void : close("offline"))
	_off.life_requested.connect( func() -> void :
		close("offline")
		open("life"))
	_page("offline").add_child(_off)





func _refresh_shop() -> void :
	if _shop == null:
		return
	var sh: Dictionary = sim.st.get("shop", {}) if sim != null else (shop_client.shop() if shop_client != null else {})
	var sk: Dictionary = sim.st.get("skins", {}) if sim != null and typeof(sim.st.get("skins")) == TYPE_DICTIONARY else (shop_client.skins() if shop_client != null else {})
	_shop.busy = shop_client != null and shop_client.busy
	_shop.hero_name = str(sim.st["hero"].get("name", "")) if sim != null else ""
	_shop.follow = str(settings.get("comp", "")) if settings != null else ""
	_shop.has70 = (sim != null and int(sim.st["hero"]["lvl"]) >= Defs.MAX_LEVEL) or (shop_client != null and bool(shop_client.net.shop.get("has70", false)))
	_shop.set_state(sh, sk, str(sim.st["hero"]["cls"]) if sim != null else "", shop_client.currency() if shop_client != null else "EUR")



func open_shop(tab_id: String = "") -> void :
	if shop_client == null or not shop_client.active():
		Sfx.play("error")
		show_error("shop_soon" if Profile.free_skins else "shop_closed")
		return
	if not is_open("shop"):
		open("shop")

		if tab_id == "":
			var sh0: Dictionary = ShopData.norm(sim.st.get("shop", {}) if sim != null else shop_client.shop())
			tab_id = "stars" if ShopData.is_supporter(sh0) else "supporter"
	if tab_id != "":
		_shop.show_tab(tab_id)
	_refresh_shop()
	if not shop_client.busy:
		await shop_client.check()
		_refresh_shop()



func shop_buy(id: String, price: int, label: String, from: String) -> void :
	if shop_client == null or not shop_client.active():
		Sfx.play("error")
		show_error("shop_closed")
		return
	var sh: Dictionary = ShopData.norm(sim.st.get("shop", {}) if sim != null else shop_client.shop())
	if ShopData.skin_needs_class(sh, id):

		Sfx.play("error")
		open_shop("classes")
		_shop.set_msg(L.t("err_shop_class_first"), UITheme.BAD)
		return
	var have: int = int(sh["stars"])
	if have < price:
		open_shop("stars")
		_shop.set_msg(L.t("shop_need_more", [ShopView.num(price - have)]), UITheme.BAD)
		return
	var w: GameWindow = wins[from] if wins.has(from) else wins["shop"]
	w.ask(L.t("ask_shop_buy", [label, ShopView.num(price)]), L.t("shop_buy"), L.t("ask_cancel"), func() -> void :
		var err: String = await shop_client.buy(id)
		if err != "":
			Sfx.play("error")
			show_error(err)
			if _shop != null:
				_shop.set_msg(L.t("err_" + err) if L.has("err_" + err) else err, UITheme.BAD)
		else:
			Sfx.play("levelup")
			toast_msg(L.t("shop_bought", [label]), UITheme.GREEN)
			if _shop != null:
				_shop.set_msg(L.t("shop_bought", [label]), UITheme.GREEN)
		refresh())




func _shop_pack(pack_id: String) -> void :
	if shop_client == null or shop_client.busy:
		return
	var p: Dictionary = ShopData.pack(pack_id)
	if shop_client.test_mode():
		var pr: Array = ShopData.pack_price(p, shop_client.currency())
		wins["shop"].ask(L.t("ask_shop_test", [ShopView.num(int(p.get("stars", 0))), ShopView.money(int(pr[1]), str(pr[0]))]), 
			L.t("shop_buy"), L.t("ask_cancel"), func() -> void : _shop_pack_go(pack_id))
		return
	_shop_pack_go(pack_id)


func _shop_pack_go(pack_id: String) -> void :
	if shop_client == null or shop_client.busy:
		return
	var p: Dictionary = ShopData.pack(pack_id)
	_shop.set_msg(L.t("shop_wait"), UITheme.STEAM)
	var err: String = await shop_client.purchase(pack_id)
	if err == "":
		Sfx.play("levelup")
		_shop.set_msg(L.t("shop_thanks", [ShopView.num(int(p.get("stars", 0)))]), UITheme.GREEN)
		toast_msg(L.t("shop_thanks", [ShopView.num(int(p.get("stars", 0)))]), UITheme.GREEN)
	elif err == "txn_cancel":
		_shop.set_msg(L.t("err_txn_cancel"), UITheme.TEXT_DIM)
	else:
		Sfx.play("error")
		_shop.set_msg(L.t("err_" + err) if L.has("err_" + err) else err, UITheme.BAD)
	refresh()


func show_log(deaths: bool = false) -> void :
	open("log")
	if is_open("log"):
		_log.set_log(clog)
		if deaths:
			_log.show_death()



func show_offline(r: Dictionary) -> void :
	if sim == null:
		return
	_off.set_data(r, sim)
	open("offline")


func _refresh_profile() -> void :
	var data: Array = chars_of.call() if chars_of.is_valid() else [[sim.st], 0]
	if is_open("profile"):
		_profile.set_data(data[0], settings, int(data[1]))
	if is_open("rank"):
		if rank_of.is_valid() and not _rank.fetch.is_valid():
			_rank.set_fetch(rank_of)
		_rank.set_data(data[0], settings, int(data[1]))




const COR_COLS: = 16
const COR_W: = 772.0
const COR_STAGE_H: = 268.0
const COR_SLOT: = 43.0
const COR_PITCH: = 48.25
const COR_OUTCOMES: Array[String] = ["tainted", "empowered", "twisted"]




class ShardPouch:
	extends Control
	var counts: Array = []
	var lit: = ""

	func _init() -> void :
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_filter = Control.MOUSE_FILTER_STOP

	func set_state(list: Array, need: String) -> void :
		if list != counts or need != lit:
			counts = list
			lit = need
			queue_redraw()

	func cell(i: int) -> Rect2:
		var w: = size.x / Defs.SHARDS.size()
		return Rect2(roundf(i * w) + 1.0, 0, floorf(w) - 2.0, size.y)

	func _draw() -> void :
		for i in Defs.SHARDS.size():
			var id: String = str(Defs.SHARDS[i]["id"])
			var have: int = int(counts[i]) if i < counts.size() else 0
			var r: = cell(i)
			var col: = Color(str(Defs.SHARDS[i]["col"]))
			var on: bool = id == lit
			draw_style_box(UITheme.box(Color(col, 0.16) if on else Color(0, 0, 0, 0.35), col if on else Color(UITheme.BORDER, 0.7), 2 if on else 1, 3), r)
			draw_texture_rect(Art.tex("icons/shards/" + id), Rect2(roundf(r.position.x + (r.size.x - 26.0) * 0.5), 3, 26, 26), false, 
				Color.WHITE if have > 0 else Color(0.42, 0.4, 0.4, 0.6))
			var txt: = str(have)
			var tw: = UITheme.font_bold.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(roundf(r.position.x + (r.size.x - tw) * 0.5), size.y - 5.0), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, 
				UITheme.TEXT if have > 0 else UITheme.TEXT_DIM)




class RitualCircle:
	extends Control
	var armed: = false
	var tint: = UITheme.CORRUPT
	var pattern: = "tri"
	var _t: = 0.0
	var _burst: = -1.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func burst() -> void :
		_burst = 0.0

	func bursting() -> bool:
		return _burst >= 0.0

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		_t += delta * (1.0 if armed else 0.35)
		if _burst >= 0.0:
			_burst += delta
			if _burst > 1.1:
				_burst = -1.0
		queue_redraw()

	func _draw() -> void :
		var c: = size * 0.5
		var r: = minf(size.x, size.y) * 0.5 - 4.0
		var k: = 1.0 if armed else 0.45
		var col: = tint if armed else UITheme.CORRUPT.darkened(0.25)

		for i in 6:
			draw_circle(c, r * (1.0 - i * 0.12), Color(col, (0.035 + 0.02 * i) * k), true, -1.0, true)

		draw_arc(c, r, 0.0, TAU, 72, Color(col, 0.75 * k), 2.0, true)
		draw_arc(c, r - 14.0, 0.0, TAU, 64, Color(col, 0.4 * k), 1.0, true)
		for i in 12:
			var a: = _t * 0.5 + i * TAU / 12.0
			var p: = c + Vector2(cos(a), sin(a)) * (r - 7.0)
			var d: = Vector2(cos(a), sin(a))
			var s: = d.orthogonal()
			if i % 3 == 0:
				UITheme.poly(self, PackedVector2Array([p + d * 5.0, p + s * 4.0, p - d * 5.0, p - s * 4.0]), Color(col.lightened(0.3), 0.9 * k))
			else:
				draw_line(p - d * 4.0, p + d * 4.0, Color(col.lightened(0.2), 0.7 * k), 1.5, true)
		if pattern == "star":

			for w in 2:
				var tri2: = PackedVector2Array()
				for i in 4:
					var a4: = ( - _t * 0.3 if w == 0 else _t * 0.3) - PI * 0.5 + (i % 3) * TAU / 3.0 + (PI if w == 1 else 0.0)
					tri2.append(c + Vector2(cos(a4), sin(a4)) * (r - 16.0))
				draw_polyline(tri2, Color(col, 0.5 * k), 1.5, true)
				for i in 3:
					draw_arc(tri2[i], 4.5, 0.6, PI + 0.6, 10, Color(col.lightened(0.4), 0.9 * k), 2.0, true)
		elif pattern == "sun":

			draw_arc(c, r * 0.42, 0.0, TAU, 48, Color(col, 0.55 * k), 2.0, true)
			for i in 16:
				var a5: = _t * 0.25 + i * TAU / 16.0
				var l5: float = (r - 18.0) if i % 2 == 0 else (r * 0.62)
				draw_line(c + Vector2(cos(a5), sin(a5)) * r * 0.46, c + Vector2(cos(a5), sin(a5)) * l5, Color(col.lightened(0.25), (0.75 if i % 2 == 0 else 0.4) * k), 2.0 if i % 2 == 0 else 1.2, true)
		else:

			var tri: = PackedVector2Array()
			for i in 4:
				var a2: = - _t * 0.35 - PI * 0.5 + (i % 3) * TAU / 3.0
				tri.append(c + Vector2(cos(a2), sin(a2)) * (r - 16.0))
			draw_polyline(tri, Color(col, 0.5 * k), 1.5, true)
			for i in 3:
				draw_circle(tri[i], 3.5, Color(col.lightened(0.35), 0.9 * k), true, -1.0, true)

		if _burst >= 0.0:
			var f: = clampf(_burst / 0.8, 0.0, 1.0)
			draw_arc(c, r * (0.3 + 0.9 * f), 0.0, TAU, 72, Color(1.0, 0.75, 0.8, (1.0 - f) * 0.9), 4.0 * (1.0 - f) + 1.0, true)
			for i in 16:
				var a3: = i * TAU / 16.0 + 0.2
				draw_line(c + Vector2(cos(a3), sin(a3)) * r * 0.45, c + Vector2(cos(a3), sin(a3)) * r * (0.5 + 0.6 * f), Color(tint.lightened(0.4), (1.0 - f) * 0.8), 2.0, true)
			draw_circle(c, r * 0.5, Color(1.0, 0.6, 0.7, (1.0 - f) * 0.35), true, -1.0, true)




class OutcomeCard:
	extends Control
	var kind: = ""
	var title: = ""
	var desc: = ""
	var detail: = ""
	var state: = 0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_STOP

	func set_state(t: String, d: String, st: int, what: String = "") -> void :
		if t != title or d != desc or st != state or what != detail:
			title = t
			desc = d
			state = st
			detail = what
			queue_redraw()

	func _glyph(c: Vector2, col: Color) -> void :
		match kind:
			"tainted":

				UITheme.poly(self, PackedVector2Array([c + Vector2(0, -12), c + Vector2(10, 0), c + Vector2(0, 12), c + Vector2(-10, 0)]), col)
				UITheme.poly(self, PackedVector2Array([c + Vector2(0, -6), c + Vector2(5, 0), c + Vector2(0, 6), c + Vector2(-5, 0)]), Color("2a0610"))
			"empowered":

				for k in 2:
					var y: = c.y + 7.0 - k * 10.0
					draw_polyline(PackedVector2Array([Vector2(c.x - 10, y), Vector2(c.x, y - 9), Vector2(c.x + 10, y)]), col, 3.0, true)
			"twisted":

				draw_line(c + Vector2(-9, 0), c + Vector2(9, 0), col, 3.0, true)
				draw_line(c + Vector2(0, -9), c + Vector2(0, 9), col, 3.0, true)
				UITheme.poly(self, PackedVector2Array([c + Vector2(8, -13), c + Vector2(13, -8), c + Vector2(8, -3), c + Vector2(3, -8)]), col.lightened(0.3))

	func _draw() -> void :
		var hit: = state == 1
		var dim: = state == 2
		var col: = UITheme.CORRUPT if not dim else UITheme.CORRUPT.darkened(0.45)
		draw_style_box(UITheme.box(Color(UITheme.CORRUPT, 0.18) if hit else Color(0, 0, 0, 0.32), UITheme.CORRUPT.lightened(0.2) if hit else Color(col, 0.55), 2 if hit else 1, 4), 
			Rect2(Vector2.ZERO, size))
		var ic: = Vector2(26, size.y * 0.5)
		draw_circle(ic, 18.0, Color(0, 0, 0, 0.45), true, -1.0, true)
		draw_arc(ic, 18.0, 0.0, TAU, 32, Color(col, 0.7), 1.5, true)
		_glyph(ic, col.lightened(0.25) if hit else col)
		var x: = 54.0
		UITheme.draw_fit(self, UITheme.font_title, Vector2(x, 21), title, HORIZONTAL_ALIGNMENT_LEFT, size.x - x - 6, 14, UITheme.TEXT if not dim else UITheme.TEXT_DIM)
		var body: = detail if hit and detail != "" else desc
		draw_multiline_string(UITheme.font_bold if hit and detail != "" else UITheme.font_body, Vector2(x, 38), body, HORIZONTAL_ALIGNMENT_LEFT, size.x - x - 8, 12, 2, 
			UITheme.CORRUPT.lightened(0.35) if hit else (Color(UITheme.TEXT_DIM, 0.55) if dim else UITheme.TEXT_DIM))





func _build_corrupt() -> void :
	var p: = _page("corrupt")
	var stage: = Panel.new()
	stage.add_theme_stylebox_override("panel", UITheme.box(Color("120608"), Color(UITheme.CORRUPT, 0.5), 1, 5))
	stage.size = Vector2(COR_W, COR_STAGE_H)
	stage.clip_contents = true
	stage.draw.connect( func() -> void :

		var top: = Color(0.3, 0.02, 0.08, 0.0)
		var low: = Color(0.45, 0.04, 0.12, 0.35)
		UITheme.polyc(stage, PackedVector2Array([Vector2(1, 60), Vector2(COR_W - 1, 60), Vector2(COR_W - 1, COR_STAGE_H - 1), Vector2(1, COR_STAGE_H - 1)]), PackedColorArray([top, top, low, low]))
		stage.draw_line(Vector2(206, 14), Vector2(206, COR_STAGE_H - 14), Color(UITheme.CORRUPT, 0.22), 1.0)
		stage.draw_line(Vector2(506, 14), Vector2(506, COR_STAGE_H - 14), Color(UITheme.CORRUPT, 0.22), 1.0))
	p.add_child(stage)

	var port: = NpcPortrait.new()
	port.position = Vector2(14, 14)
	port.size = Vector2(96, 112)
	stage.add_child(port)
	if not port.use_avatar("corrupt", Color("c8284a")):
		port.set_emblem("corrupt", Color("c8284a"))
	var who: = UITheme.label("", 16, UITheme.CORRUPT.lightened(0.2), true)
	who.position = Vector2(118, 16)
	who.size = Vector2(84, 22)
	who.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	stage.add_child(who)
	var role: = UITheme.label("", 12, UITheme.TEXT_DIM)
	role.position = Vector2(118, 38)
	role.size = Vector2(84, 64)

	role.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	role.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	role.max_lines_visible = 4
	stage.add_child(role)
	var say: = UITheme.label("", 13, UITheme.TEXT)
	say.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	say.position = Vector2(14, 132)
	say.size = Vector2(184, 56)
	stage.add_child(say)
	var pouch_l: = UITheme.label("", 11, UITheme.TEXT_DIM)
	pouch_l.position = Vector2(14, COR_STAGE_H - 76)
	pouch_l.size = Vector2(184, 16)
	pouch_l.clip_text = true
	stage.add_child(pouch_l)
	var pouch: = ShardPouch.new()
	pouch.position = Vector2(14, COR_STAGE_H - 58)
	pouch.size = Vector2(184, 46)
	stage.add_child(pouch)

	var circle: = RitualCircle.new()
	circle.position = Vector2(356 - 88, 12)
	circle.size = Vector2(176, 176)
	stage.add_child(circle)
	var slot: = ItemSlot.new(72)
	slot.ctx = "corrupt"
	slot.position = Vector2(356 - 36, 12 + 88 - 36)
	_wire_hover(slot)
	slot.clicked.connect( func(_s: ItemSlot, _b: int, _d: bool) -> void :
		_cor_id = -1
		_cor_msg = ""
		refresh())
	stage.add_child(slot)
	var name_l: = UITheme.label("", 15, UITheme.TEXT)
	name_l.add_theme_font_override("font", UITheme.font_bold)
	name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_l.clip_text = true
	name_l.position = Vector2(212, 187)
	name_l.size = Vector2(288, 20)
	stage.add_child(name_l)
	var cost: = UITheme.label("", 13, UITheme.TEXT)
	cost.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cost.clip_text = true
	cost.position = Vector2(212, 207)
	cost.size = Vector2(288, 18)
	stage.add_child(cost)
	var go: = Button.new()
	go.position = Vector2(356 - 90, COR_STAGE_H - 36)
	go.size = Vector2(180, 30)
	go.focus_mode = Control.FOCUS_NONE
	go.add_theme_font_override("font", UITheme.font_title)
	go.add_theme_font_size_override("font_size", 15)
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		go.add_theme_color_override(cname, UITheme.CORRUPT.lightened(0.3))
	for sname: String in ["normal", "hover", "pressed"]:
		go.add_theme_stylebox_override(sname, UITheme.box(Color(UITheme.CORRUPT, 0.3 if sname == "hover" else 0.18), UITheme.CORRUPT.lightened(0.1 if sname == "hover" else 0.0), 1, 4))
	go.pressed.connect(_corrupt_go)
	stage.add_child(go)

	var cards: Array = []
	for i in COR_OUTCOMES.size():
		var card: = OutcomeCard.new()
		card.kind = COR_OUTCOMES[i]
		card.position = Vector2(516, 14 + i * 64)
		card.size = Vector2(COR_W - 516 - 12, 58)
		stage.add_child(card)
		cards.append(card)
	var warn: = UITheme.label("", 11, Color(UITheme.CORRUPT.lightened(0.15), 0.9))
	warn.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	warn.position = Vector2(516, 14 + 3 * 64 + 2)
	warn.size = Vector2(COR_W - 516 - 12, COR_STAGE_H - (14 + 3 * 64 + 2) - 6)
	stage.add_child(warn)

	var y0: = COR_STAGE_H + 8.0
	var eq_l: = UITheme.label("", 13, UITheme.TEXT_DIM)
	eq_l.position = Vector2(0, y0)
	p.add_child(eq_l)
	for n in Defs.EQUIP_SLOTS.size():
		var s: = ItemSlot.new(COR_SLOT)
		s.ctx = "corrupt"
		s.position = Vector2(n * COR_PITCH, y0 + 19)
		_wire_hover(s)
		s.clicked.connect(_on_corrupt_clicked)
		p.add_child(s)
		_cor_eq.append(s)
	var inv_l: = UITheme.label("", 13, UITheme.TEXT_DIM)
	inv_l.position = Vector2(0, y0 + 68)
	p.add_child(inv_l)
	for n in Defs.INV_CAP:
		var s: = ItemSlot.new(COR_SLOT)
		s.ctx = "corrupt"
		s.position = Vector2((n % COR_COLS) * COR_PITCH, y0 + 87 + (n / COR_COLS) * COR_PITCH)
		_wire_hover(s)
		s.clicked.connect(_on_corrupt_clicked)
		p.add_child(s)
		_cor_inv.append(s)
	_cor = {"stage": stage, "portrait": port, "who": who, "role": role, "say": say, "pouch_l": pouch_l, "pouch": pouch, "circle": circle, 
		"slot": slot, "name": name_l, "cost": cost, "go": go, "cards": cards, "warn": warn, "eq_l": eq_l, "inv_l": inv_l}



func _corrupt_item() -> Variant:
	if sim == null or _cor_id < 0:
		return null
	return sim.find_item(_cor_id)



func open_corrupt(item_id: int = -1) -> void :
	if item_id >= 0:
		_cor_id = item_id
		_cor_msg = ""
	open("corrupt")


func _on_corrupt_clicked(s: ItemSlot, button: int, _double: bool) -> void :
	if s.item == null or button != MOUSE_BUTTON_LEFT:
		return
	if Items.is_sealed(s.item):
		Sfx.play("error")
		show_error("kon_fixed" if Items.is_kon(s.item) else "bless_fixed")
		return
	_cor_id = int(s.item["id"])
	_cor_msg = ""
	Sfx.play("equip")
	refresh()



func corrupt_result_text(item: Dictionary) -> String:
	if not Items.corrupted(item):
		return ""
	var cor: Dictionary = item["cor"]
	match int(cor.get("o", 0)):
		1:
			return L.t("cor_res_1", [L.stat_line(str(cor["k"]), Items.stat_of(item, str(cor["k"]))), Defs.CORRUPT_BUFF_PCT])
		2:
			return L.t("cor_res_2", [L.stat_line(str(cor["k"]), Items.corrupt_mods(item)[0][1] if not Items.corrupt_mods(item).is_empty() else int(cor["v"]))])
	return L.t("cor_res_0")


func _corrupt_go() -> void :
	var it: Variant = _corrupt_item()
	if it == null or Items.corrupted(it) or act_busy:
		return
	_act_wait = {"kind": "corrupt", "id": _cor_id}
	_send({"a": "corrupt", "id": _cor_id})
	_act_check()
	if not act_busy:
		_act_wait = {}
	refresh()


func _refresh_corrupt() -> void :
	var h: Dictionary = sim.st["hero"]
	var it: Variant = _corrupt_item()
	if it == null:
		_cor_id = -1
	var n: = _cor
	n["who"].text = L.t("bench_corrupt")
	n["role"].text = L.t("bench_corrupt_d")
	UITheme.stack_below(n["who"], n["role"])
	UITheme.stack_below.call_deferred(n["who"], n["role"])
	n["pouch_l"].text = L.t("cor_pouch")
	n["eq_l"].text = L.t("equipped")
	n["inv_l"].text = L.t("inventory")
	n["go"].text = L.t("cor_btn")
	n["warn"].text = L.t("cor_warn")
	n["slot"].set_item(it, false)
	n["cost"].visible = true
	var need: = ""
	var outcome: = -1
	var say: = "cor_say_idle"
	var say_args: Array = []
	if it == null:
		n["name"].text = L.t("cor_place")
		n["name"].add_theme_color_override("font_color", UITheme.TEXT_DIM)
		n["cost"].text = ""
		n["go"].disabled = true
		n["go"].tooltip_text = ""
	else:
		var item: Dictionary = it
		need = Items.shard_of(item)
		var have: int = sim.shard_count(need)
		var err: String = Items.corrupt_error(item)
		n["name"].text = L.item_name(item)
		n["name"].add_theme_color_override("font_color", UITheme.item_color(item))
		if err == "cor_done":
			outcome = int(item["cor"].get("o", 0))
			need = ""
			n["cost"].text = L.t("tip_corrupted")
			n["cost"].add_theme_color_override("font_color", UITheme.CORRUPT)
			say = "cor_say_done_%d" % outcome if _cor_msg != "" else "cor_say_already"
		else:
			n["cost"].text = L.t("cor_cost", [Defs.CORRUPT_SHARD_COST, L.t("shard_" + need), have])
			n["cost"].add_theme_color_override("font_color", UITheme.GREEN if have >= Defs.CORRUPT_SHARD_COST else UITheme.BAD)
			if err == "cor_sealed":
				say = "cor_sealed"
			elif have < Defs.CORRUPT_SHARD_COST:
				say = "cor_say_none"
				say_args = [L.t("shard_" + need)]
			else:
				say = "cor_say_ready"
				say_args = [L.t("shard_" + need)]
		n["go"].disabled = err != "" or have < Defs.CORRUPT_SHARD_COST
		n["go"].tooltip_text = L.t("cor_warn") if err == "" else ""
	n["say"].text = L.t(say, say_args) if say != "cor_say_idle" else ""

	var circle: RitualCircle = n["circle"]
	circle.armed = it != null
	circle.tint = Color(str(Defs.shard_def(need)["col"])).lightened(0.1) if need != "" else UITheme.CORRUPT

	for i in n["cards"].size():
		var card: OutcomeCard = n["cards"][i]
		var key: String = COR_OUTCOMES[i]
		var detail: = ""
		if outcome == i and it != null:
			var cor: Dictionary = it["cor"]
			if i == 1:
				detail = "%s  (+%d%%)" % [L.stat_line(str(cor["k"]), Items.stat_of(it, str(cor["k"]))), Defs.CORRUPT_BUFF_PCT]
			elif i == 2:
				detail = L.stat_line(str(cor["k"]), Items.corrupt_mods(it)[0][1] if not Items.corrupt_mods(it).is_empty() else int(cor["v"]))
		card.set_state(L.t("cor_card_" + key), L.t("cor_card_%s_d" % key, [Defs.CORRUPT_BUFF_PCT] if i == 1 else []), 0 if outcome < 0 else (1 if outcome == i else 2), detail)
		card.tooltip_text = L.t("cor_card_%s_tip" % key, [Defs.CORRUPT_BUFF_PCT] if i == 1 else [])

	var counts: Array = []
	var tip: String = L.t("cor_shards")
	for i in Defs.SHARDS.size():
		var sh: Dictionary = Defs.SHARDS[i]
		counts.append(sim.shard_count(str(sh["id"])))
		var band: String = L.t("shard_band_up", [int(sh["min"])]) if i == Defs.SHARDS.size() - 1 else L.t("shard_band", [int(sh["min"]), int(sh["max"])])
		tip += "\n%s  ×  %d  ·  %s" % [L.t("shard_" + str(sh["id"])), sim.shard_count(str(sh["id"])), band.trim_prefix("Corrupts items of ")]
	n["pouch"].set_state(counts, need)
	n["pouch"].tooltip_text = tip + "\n" + L.t("shard_from")

	for i in Defs.EQUIP_SLOTS.size():
		var e: Variant = h["equip"].get(Defs.EQUIP_SLOTS[i])
		_cor_eq[i].set_item(e, e != null and int(e["id"]) == _cor_id)
	var inv: Array = sim.st["inv"]
	var cap: int = sim.inv_cap()
	var rows: int = (cap + COR_COLS - 1) / COR_COLS
	for i in _cor_inv.size():
		var s: ItemSlot = _cor_inv[i]
		s.visible = i / COR_COLS < rows
		var item2: Variant = inv[i] if i < inv.size() else null
		s.set_item(item2, item2 != null and int(item2["id"]) == _cor_id, false, i >= cap)







func _build_relic() -> void :
	var p: = _page("relic")
	var dcol: Color = UITheme.RARITY[Defs.Rarity.DIVINE]
	var stage: = Panel.new()
	stage.add_theme_stylebox_override("panel", UITheme.box(Color("090b13"), Color(dcol, 0.5), 1, 5))
	stage.set_meta("keep_box", true)
	stage.size = Vector2(COR_W, COR_STAGE_H)
	stage.clip_contents = true
	stage.draw.connect( func() -> void :

		var col: Color = stage.get_meta("col", dcol)
		var top: = Color(col.darkened(0.6), 0.0)
		var low: = Color(col.darkened(0.45), 0.3)
		UITheme.polyc(stage, PackedVector2Array([Vector2(1, 60), Vector2(COR_W - 1, 60), Vector2(COR_W - 1, COR_STAGE_H - 1), Vector2(1, COR_STAGE_H - 1)]), PackedColorArray([top, top, low, low]))
		stage.draw_line(Vector2(206, 14), Vector2(206, COR_STAGE_H - 14), Color(col, 0.22), 1.0)
		stage.draw_line(Vector2(506, 14), Vector2(506, COR_STAGE_H - 14), Color(col, 0.22), 1.0)
		if bool(stage.get_meta("mythic", false)):

			for i in 26:
				var sx: float = fmod(float(i) * 137.0 + 31.0, float(COR_W - 20)) + 10.0
				var sy: float = fmod(float(i) * 61.0 + 17.0, 70.0) + 6.0
				stage.draw_circle(Vector2(sx, sy), 1.0 + float(i % 3) * 0.5, Color(col.lightened(0.4), 0.22 + 0.08 * float(i % 4)), true, -1.0, true)
		else:

			for i in 7:
				var bx: float = 240.0 + float(i) * 40.0
				UITheme.poly(stage, PackedVector2Array([Vector2(bx, 0), Vector2(bx + 14.0, 0), Vector2(bx + 50.0 - float(i) * 6.0, COR_STAGE_H), Vector2(bx + 20.0 - float(i) * 6.0, COR_STAGE_H)]), Color(col, 0.035)))
	p.add_child(stage)
	var port: = NpcPortrait.new()
	port.position = Vector2(14, 14)
	port.size = Vector2(96, 112)
	stage.add_child(port)
	if not port.use_avatar("relic", Color("f2d27a")):
		port.set_emblem("research", Color("f2d27a"))
	var who: = UITheme.label("", 16, dcol.lightened(0.2), true)
	who.position = Vector2(118, 16)
	who.size = Vector2(140, 22)
	who.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	stage.add_child(who)
	var role: = UITheme.label("", 12, UITheme.TEXT_DIM)
	role.position = Vector2(118, 38)
	role.size = Vector2(140, 64)

	role.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	role.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	role.max_lines_visible = 4
	stage.add_child(role)
	var say: = UITheme.label("", 13, UITheme.TEXT)
	say.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	say.position = Vector2(14, 132)
	say.size = Vector2(184, COR_STAGE_H - 140)
	stage.add_child(say)
	var circle: = RitualCircle.new()
	circle.tint = dcol

	circle.position = Vector2(356 - 80, 4)
	circle.size = Vector2(160, 160)
	stage.add_child(circle)
	var slot: = ItemSlot.new(64)
	slot.ctx = "relic"
	slot.position = Vector2(356 - 70, 4 + 80 - 32)
	_wire_hover(slot)
	slot.clicked.connect( func(_s: ItemSlot, _b: int, _d: bool) -> void :
		_rel_id = -1
		_rel_new = ""
		refresh())
	stage.add_child(slot)

	var sslot: = ItemSlot.new(64)
	sslot.ctx = "relic"
	sslot.position = Vector2(356 + 6, 4 + 80 - 32)
	_wire_hover(sslot)
	sslot.clicked.connect( func(_s: ItemSlot, _b: int, _d: bool) -> void :
		_rel_sig = -1
		_rel_new = ""
		refresh())
	stage.add_child(sslot)
	var name_l: = UITheme.label("", 15, UITheme.TEXT)
	name_l.add_theme_font_override("font", UITheme.font_bold)
	name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_l.clip_text = true
	name_l.position = Vector2(212, 176)
	name_l.size = Vector2(288, 20)
	stage.add_child(name_l)
	var cost: = UITheme.label("", 13, UITheme.TEXT)
	cost.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cost.clip_text = true
	cost.position = Vector2(212, 198)
	cost.size = Vector2(288, 18)
	stage.add_child(cost)
	var go: = Button.new()
	go.position = Vector2(356 - 90, COR_STAGE_H - 36)
	go.size = Vector2(180, 30)
	go.focus_mode = Control.FOCUS_NONE
	go.add_theme_font_override("font", UITheme.font_title)
	go.add_theme_font_size_override("font_size", 15)
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		go.add_theme_color_override(cname, dcol.lightened(0.3))
	go.add_theme_color_override("font_disabled_color", Color(dcol, 0.35))
	for sname: String in ["normal", "hover", "pressed", "disabled"]:
		go.add_theme_stylebox_override(sname, UITheme.box(Color(dcol, 0.3 if sname == "hover" else (0.06 if sname == "disabled" else 0.18)), dcol.lightened(0.1 if sname == "hover" else 0.0).darkened(0.5 if sname == "disabled" else 0.0), 1, 4))
	go.pressed.connect(_relic_go)
	stage.add_child(go)

	var r_title: = UITheme.label("", 14, dcol.lightened(0.15), true)
	r_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	r_title.position = Vector2(516, 14)
	r_title.size = Vector2(COR_W - 516 - 12, 40)
	stage.add_child(r_title)

	var r_info: = InfoMark.new()
	r_info.position = Vector2(COR_W - 12 - 22, 14)
	r_info.col = UITheme.RARITY[Defs.Rarity.LEGENDARY]
	stage.add_child(r_info)
	var r_body: = UITheme.label("", 13, UITheme.TEXT)
	r_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	r_body.position = Vector2(516, 58)
	r_body.size = Vector2(COR_W - 516 - 12, COR_STAGE_H - 58 - 8)
	stage.add_child(r_body)
	var y0: = COR_STAGE_H + 8.0
	var eq_l: = UITheme.label("", 13, UITheme.TEXT_DIM)
	eq_l.position = Vector2(0, y0)
	p.add_child(eq_l)
	for n in Defs.EQUIP_SLOTS.size():
		var s: = ItemSlot.new(COR_SLOT)
		s.ctx = "relic"
		s.position = Vector2(n * COR_PITCH, y0 + 19)
		_wire_hover(s)
		s.clicked.connect(_on_relic_clicked)
		p.add_child(s)
		_rel_eq.append(s)

	var flt_l: = UITheme.label("", 13, UITheme.TEXT_DIM)
	flt_l.position = Vector2(0, y0 + 72)
	flt_l.size = Vector2(150, 20)
	flt_l.clip_text = true
	p.add_child(flt_l)
	var flt: = SlotFilter.new()
	flt.tint = UITheme.RARITY[Defs.Rarity.LEGENDARY]
	flt.setup(["all"] + Array(Defs.SLOTS), 11, Vector2(30, 30))
	flt.position = Vector2(156, y0 + 66)
	flt.cur = _rel_filter
	flt.changed.connect( func(k: String) -> void :
		_rel_filter = k
		refresh())
	p.add_child(flt)
	var flt_n: = UITheme.label("", 12, UITheme.TEXT_DIM)
	flt_n.position = Vector2(156 + flt.size.x + 12, y0 + 72)
	flt_n.size = Vector2(COR_W - (156 + flt.size.x + 12), 20)
	flt_n.clip_text = true
	p.add_child(flt_n)
	y0 += REL_FLT_H
	var inv_l: = UITheme.label("", 13, UITheme.TEXT_DIM)
	inv_l.position = Vector2(0, y0 + 68)
	p.add_child(inv_l)
	for n in Defs.INV_CAP:
		var s: = ItemSlot.new(COR_SLOT)
		s.ctx = "relic"
		s.position = Vector2((n % COR_COLS) * COR_PITCH, y0 + 87 + (n / COR_COLS) * COR_PITCH)
		_wire_hover(s)
		s.clicked.connect(_on_relic_clicked)
		p.add_child(s)
		_rel_inv.append(s)
	_rel = {"stage": stage, "portrait": port, "who": who, "role": role, "say": say, "circle": circle, "slot": slot, "sslot": sslot, "name": name_l, "cost": cost, 
		"go": go, "r_title": r_title, "r_body": r_body, "r_info": r_info, "eq_l": eq_l, "inv_l": inv_l, "flt": flt, "flt_l": flt_l, "flt_n": flt_n}




func _relic_theme(mythic: bool) -> void :
	var n: = _rel
	var col: Color = UITheme.RARITY[Defs.Rarity.MYTHIC if mythic else Defs.Rarity.DIVINE]
	var stage: Panel = n["stage"]
	if stage.has_meta("mythic") and stage.get_meta("mythic") == mythic:
		return
	stage.set_meta("mythic", mythic)
	stage.set_meta("col", col)
	stage.add_theme_stylebox_override("panel", UITheme.box(Color("06101a") if mythic else Color("090b13"), Color(col, 0.5), 1, 5))
	stage.queue_redraw()
	n["circle"].tint = col
	n["circle"].pattern = "star" if mythic else "sun"
	n["who"].add_theme_color_override("font_color", col.lightened(0.2))
	n["r_title"].add_theme_color_override("font_color", col.lightened(0.15))
	var port: NpcPortrait = n["portrait"]
	port.glow = col
	if port.avatar == null:
		port.kind = "research_m" if mythic else "research"
	port.tint = Color(0.82, 0.97, 1.0) if mythic else Color.WHITE
	if port.fig != null:
		port.fig.modulate = Color(0.78, 0.97, 1.0) if mythic else Color.WHITE
	var go: Button = n["go"]
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		go.add_theme_color_override(cname, col.lightened(0.3))
	go.add_theme_color_override("font_disabled_color", Color(col, 0.35))
	for sname: String in ["normal", "hover", "pressed", "disabled"]:
		go.add_theme_stylebox_override(sname, UITheme.box(Color(col, 0.3 if sname == "hover" else (0.06 if sname == "disabled" else 0.18)), col.lightened(0.1 if sname == "hover" else 0.0).darkened(0.5 if sname == "disabled" else 0.0), 1, 4))


func _relic_item() -> Variant:
	if sim == null or _rel_id < 0:
		return null
	return sim.find_item(_rel_id)



func open_relic(item_id: int = -1, _mode: String = "", sigil_id: int = -1) -> void :
	if sim != null and not sim.reliquary_open():
		Sfx.play("error")
		show_error("reliquary_closed")
		return
	_rel_mode = "sigil"
	if item_id >= 0:
		_rel_id = item_id
		_rel_new = ""
	if sigil_id >= 0:
		_rel_sig = sigil_id
		_rel_new = ""
	open("relic")



func _relic_fits(item: Dictionary) -> bool:
	if Items.is_sigil(item):
		return true
	return not Items.is_fixed(item) and not Items.is_kon(item) and int(item.get("rar", 0)) == Defs.Rarity.RARE\
	and Defs.ITEM_POOLS.has(str(item.get("slot", "")).trim_suffix("2"))


func _relic_sigil() -> Variant:
	if sim == null or _rel_sig < 0:
		return null
	for list: Array in [sim.st["inv"], sim.st["loot"], sim.st["stash"]]:
		for it: Dictionary in list:
			if int(it.get("id", -1)) == _rel_sig and Items.is_sigil(it):
				return it
	return null


func _on_relic_clicked(s: ItemSlot, button: int, _double: bool) -> void :
	if s.item == null or button != MOUSE_BUTTON_LEFT:
		return
	if not _relic_fits(s.item):
		Sfx.play("error")
		show_error("sigil_need_rare")
		return
	if Items.is_sigil(s.item):
		_rel_sig = int(s.item["id"])
	else:
		_rel_id = int(s.item["id"])

		for sk: String in Defs.SLOTS:
			if MenuPanel.slot_match(s.item, sk):
				_rel_filter = sk
				break
		var sg0: Variant = _relic_sigil()
		if sg0 != null and not MenuPanel.slot_match(sg0, _rel_filter):
			_rel_sig = -1
	_rel_new = ""
	Sfx.play("equip")
	refresh()


func _relic_go() -> void :
	var it: Variant = _relic_item()
	var sg: Variant = _relic_sigil()
	if it == null or sg == null or act_busy:
		return

	wins["relic"].ask_card(SigilBindCard.new(sg, it, Items.bound_sigil(it)), L.t("sigil_btn"), L.t("ask_cancel"), _relic_do)


func _relic_do() -> void :
	var it: Variant = _relic_item()
	var sg: Variant = _relic_sigil()
	if it == null or sg == null or act_busy:
		return
	_send({"a": "sigil_bind", "id": _rel_id, "pick": _rel_sig})
	if Items.bound_sigil(it) == str(sg.get("sig", "")):
		_rel_new = str(sg["sig"])
		_rel_sig = -1
		_rel["circle"].burst()
		Sfx.play("upgrade_ok")
		_better_sig = ""
		_detail_sig = ""
	refresh()


func _refresh_relic() -> void :
	var h: Dictionary = sim.st["hero"]
	var it: Variant = _relic_item()
	if it != null and not _relic_fits(it):
		it = null
	if it == null:
		_rel_id = -1
	var sg: Variant = _relic_sigil()
	if sg == null:
		_rel_sig = -1
	var n: = _rel
	var scol: Color = UITheme.RARITY[clampi(int(sg["rar"]) if sg != null else Defs.Rarity.LEGENDARY, 0, UITheme.RARITY.size() - 1)]
	_relic_theme(sg != null and int(sg["rar"]) == Defs.Rarity.MYTHIC)
	n["who"].text = L.t("bench_sigil")
	n["role"].text = L.t("bench_sigil_d")
	UITheme.stack_below(n["who"], n["role"])
	UITheme.stack_below.call_deferred(n["who"], n["role"])
	n["eq_l"].text = L.t("equipped")
	n["inv_l"].text = L.t("bag_title")
	n["go"].text = L.t("sigil_btn")
	n["slot"].set_item(it, false)
	n["sslot"].set_item(sg, false)
	n["circle"].armed = it != null and sg != null
	var say: = "sigil_say_idle"
	var err: = ""
	if it == null or sg == null:
		err = "need"
		n["name"].text = L.t("sigil_place" if it == null else "sigil_place_sigil")
		n["name"].add_theme_color_override("font_color", UITheme.TEXT_DIM)
		n["cost"].text = ""
	else:
		n["name"].text = L.item_name(it)
		n["name"].add_theme_color_override("font_color", UITheme.item_color(it))
		err = Items.sigil_error(it, str(sg["sig"]), str(h["cls"]))
		var cost: Dictionary = sim.sigil_bind_cost(str(sg["sig"]))
		var need: int = int(cost.get(ForgeData.SMALL_TAZ, 0))
		if err == "" and not sim.has_mats(cost):
			err = "no_taz"
		if err != "" and err != "no_taz":
			n["cost"].text = L.t("err_" + err)
		else:
			n["cost"].text = L.t("sigil_cost_have", [L.num(need), L.num(sim.mat(ForgeData.SMALL_TAZ))])
		n["cost"].add_theme_color_override("font_color", UITheme.GREEN if err == "" else UITheme.BAD)
		say = "sigil_say_ready" if err == "" else ("sigil_say_poor" if err == "no_taz" else "sigil_say_wrong")
		if Items.bound_sigil(it) != "" and err == "":
			say = "sigil_say_replace"
	if _rel_new != "" and it != null and Items.bound_sigil(it) == _rel_new:
		say = "sigil_say_done"
	n["go"].disabled = err != ""

	n["say"].text = "" if say == "sigil_say_idle" or say == "sigil_say_ready" else L.t(say)

	if sg != null:
		n["r_title"].text = L.item_name(sg)
		n["r_title"].add_theme_color_override("font_color", scol.lightened(0.15))
		var d: Dictionary = Items.sigil_def(str(sg["sig"]))
		var e: Array = Items.sigil_effect(str(sg["sig"]))
		var body: String = L.uq_desc(e[1]) if not e.is_empty() else ""
		var primary: String = str(Defs.CLASSES[str(h["cls"])]["primary"])
		for m: Array in d.get("mods", []):
			body += "\n" + L.stat_line(primary if str(m[0]) == "main" else str(m[0]), int(m[1]))
		body += "\n\n" + L.t("sigil_fits", [L.t("slot_" + str(d.get("slot", "")))])
		n["r_body"].text = body
	else:

		n["r_title"].text = L.t("sigil_what")
		n["r_title"].add_theme_color_override("font_color", UITheme.RARITY[Defs.Rarity.LEGENDARY].lightened(0.15))
		n["r_body"].text = ""
		n["r_info"].tooltip_text = L.t("sigil_what_d")
		var tw0: float = UITheme.font_title.get_string_size(n["r_title"].text, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
		n["r_info"].position = Vector2(minf(516.0 + tw0 + 8.0, COR_W - 12 - 24), 11)
	n["r_info"].visible = sg == null
	var fk: String = _rel_filter
	for i in Defs.EQUIP_SLOTS.size():
		var e2: Variant = h["equip"].get(Defs.EQUIP_SLOTS[i])
		_rel_eq[i].set_item(e2, e2 != null and int(e2["id"]) == _rel_id, e2 != null and not _relic_fits(e2))
		_rel_eq[i].set_dim(fk != "all" and not (Defs.EQUIP_SLOTS[i].trim_suffix("2") == fk))
	var inv: Array = sim.st["inv"]
	var cap: int = sim.inv_cap()
	var rows: int = (cap + COR_COLS - 1) / COR_COLS

	var counts: = {"all": 0}
	var st_sig: Array = sim.st["stash"].filter( func(x: Dictionary) -> bool: return Items.is_sigil(x))
	for x: Dictionary in inv + st_sig:
		if not _relic_fits(x):
			continue
		counts["all"] = int(counts["all"]) + 1
		for sk: String in Defs.SLOTS:
			if MenuPanel.slot_match(x, sk):
				counts[sk] = int(counts.get(sk, 0)) + 1
				break
	var flt: SlotFilter = n["flt"]
	flt.set_counts(counts)
	flt.cur = fk
	flt.queue_redraw()
	n["flt_l"].text = L.t("sigil_filter")
	var shown: Array = inv
	if fk != "all":
		shown = (inv + st_sig).filter( func(x: Dictionary) -> bool: return _relic_fits(x) and MenuPanel.slot_match(x, fk))
		var ns: int = shown.filter( func(x: Dictionary) -> bool: return Items.is_sigil(x)).size()
		n["flt_n"].text = L.t("sigil_filter_n", [MenuPanel.slot_name(fk), shown.size() - ns, ns])
	else:
		n["flt_n"].text = ""
	for i in _rel_inv.size():
		var s: ItemSlot = _rel_inv[i]
		s.visible = i / COR_COLS < rows
		var item2: Variant = shown[i] if i < shown.size() else null
		var picked: bool = item2 != null and (int(item2["id"]) == _rel_id or int(item2["id"]) == _rel_sig)
		s.set_item(item2, picked, item2 != null and not _relic_fits(item2), i >= cap and fk == "all")




const DEV_QUICK: Array = [
	["Crafting test kit", "kit"], ["30 random Sigils", "sigils"], ["100 Legendary Sigils", "sigils 100 legendary"], ["100 Mythic Sigils", "sigils 100 mythic"], ["Max level", "level 70"], ["+1 level", "level +1"], ["+5 levels", "level +5"], ["Zenith +10", "paragon +10"], 
	["+100k gold", "gold 100000"], ["+10M gold", "gold 10000000"], ["+500 materials", "mats 500"], ["+10 boss keys", "keys 10"], 
	["Legendary set", "set legendary"], ["Mythic set", "set mythic"], ["Primal set", "set primal"], ["Refill potions", "potions"], 
	["Mythic set (stats)", "set mythic researched"], ["Primal set (stats)", "set primal researched"], ["+1 Mythic (sealed)", "item mythic"], ["+1 Primal (sealed)", "item primal"], 
	["Potion tier +1", "potion +1"], 
	["Unlock all", "unlock"], ["Kill encounter", "kill"], ["Clear stage", "clear"], ["Beast Mode", "beast"], 
	["All life skills", "life on"], ["Max abilities", "abilities"], ["Reset talents", "talents"], ["Full heal", "heal"], 
	["Primal, 4 greater", "item primal researched ga4"], ["+1 KON item", "kon"], 
	["+1 Rare Charm", "rune rare"], ["+1 Legendary Charm", "rune legendary"], ["+1 Mythic Charm", "rune mythic"], ["+1 Primal Charm", "rune primal"], 
	["+1 Charm each", "rune"], ["All pets", "pet all"], ["Unlock all skins", "skins"], 
	["Ultimate kit", "ultimate"], ["Ultimate Charms (list)", "ucharm list"], ["All Ultimate Charm items", "urune all"], ["Ultimate Ruin (my class)", "uruin mine"], ["Endless 4000", "endless 4000"], ["+3 Ultimate Gold pouches", "pouch ult_gold 3"], 
	["+10 Pet Stones", "petstones 10"], ["+100 Pet Stones", "petstones 100"], ["Pet pity 0", "petpity 0"], 
	["+1 Pet Print", "pet drop herald"], ["Test mail", "mail 5000"], ["Steam: buy a charm", "steam buy phoenix"], ["Steam: sell a listing", "steam sold"], 
]
const DEV_HELP: = """sigils [legendary|mythic|primal] [slot]  (a random Sigil of each rarity for every slot, 30 without filter)
""" + "kit  (everything to test crafting, T0, tools and Sigils: level 70, materials, Shiny gear, Sigils)\n"\
+ "level <n|+n>   xp <n>   paragon <n|+n>   gold <n>   setgold <n>   mats <n>   keys <n>   endless <n> (furthest Endless stage)\n"\
+ "bestiary <kills|max|reset> (every monster in the Bestiary)\n"\
+ "potions [n]   potion <tier 1-8|+1>   heal   beast [on|off]   talents   life [on|off]   abilities [lvl]\n"\
+ "item <common|uncommon|rare|legendary|mythic|primal> [slot] [level] [count] [+up] [ancient] [ga<n>] [researched]\n"\
+ "shiny [slot] [itemlevel] [count] [ga<n>] (shiny Rare, default item level 1100; ga<n> = n T0 values)\n"\
+ "   (Mythic and Primal come sealed, as they drop - add \"researched\" for one with stats and effect)\n"\
+ "unique <id or part of the name>   set <rarity> [level] [researched]   clearinv\n"\
+ "pet <all | name>  (unlocks)   pet drop <name>  (a Pet Print)   petstones [n]   petpity [n]   abyssal [slot] [class]\n"\
+ "gems [n] | gems <ruby1..amethyst6> [n]   sockets   mail [gold] | mail <charm or pet>  (a test letter)\n"\
+ "steam  (what lies in the stand-in Steam Inventory)   steam buy <charm or pet>   steam sold [n]   steam clear\n"\
+ "th_demo [n]  (listings from other traders in the offline Trading House)\n"\
+ "rune [rare|legendary|mythic|primal | part of a name] [count]   (no argument: one of each rarity)\n"\
+ "kon [slot | part of a name] [count]   (no argument: a random KON item)\n"\
+ "ultimate  (both Ultimate Pets + a print of each, 3 of every Ultimate pouch, 100 Ultimate Cubes, 100B gold, Ultimate Cube with all 60 stages)\n"\
+ "ucharm <list | part of a name>  (puts that Ultimate Charm on stage 60 of the Ultimate Cube)\n"\
+ "urune <all | part of a name>  (an Ultimate Charm as an item in your backpack, to wear and look at)\n"\
+ "uruin <all | mine | skill name>  (Ultimate Ruin support stones in your backpack)\n"\
+ "unlock (every stage, both difficulties, every pet, Endless up to 4000)   goto <zone> <stage> [normal|dusk|bloodmoon]   kill   clear   speed <1-50>\n"\
+ "uber (opens the Uber bosses and lifts today's lock)   skins (unlocks every skin of every class - wear them in the profile)\n"\
+ "corrupt [off]  (the stage restarts corrupted)   shards [n] | shards <tainted|blighted|defiled|dread|void> [n]   auto [on|off]\n"\
+ "slots: weapon helm shoulders chest gloves belt pants boots necklace ring"




func _build_dev() -> void :
	var p: = _page("dev")
	for i in DEV_QUICK.size():
		var b: = Button.new()
		b.text = str(DEV_QUICK[i][0])
		b.position = Vector2((i % 4) * 146, (i / 4) * 30)
		b.size = Vector2(142, 26)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_size_override("font_size", 13)
		var cmd: String = DEV_QUICK[i][1]
		b.tooltip_text = cmd
		b.pressed.connect( func() -> void : dev_run(cmd))
		p.add_child(b)
	var y: = float((DEV_QUICK.size() + 3) / 4) * 30.0 + 6.0
	_dev_log = RichTextLabel.new()
	_dev_log.bbcode_enabled = true
	_dev_log.scroll_following = true
	_dev_log.selection_enabled = true
	_dev_log.position = Vector2(0, y)
	_dev_log.size = Vector2(580, PAGE_SIZE["dev"].y - y - 38)
	_dev_log.add_theme_stylebox_override("normal", UITheme.box(UITheme.BG_SLOT, UITheme.BORDER, 1, 3, 8, 6))
	_dev_log.add_theme_font_size_override("normal_font_size", 13)
	p.add_child(_dev_log)
	_dev_in = LineEdit.new()
	_dev_in.position = Vector2(0, PAGE_SIZE["dev"].y - 32)
	_dev_in.size = Vector2(580, 32)
	_dev_in.text_submitted.connect( func(text: String) -> void :
		_dev_in.clear()
		dev_run(text))
	p.add_child(_dev_in)
	_dev_print("[color=#%s]Developer console – type [b]help[/b]. Prototype only.[/color]" % UITheme.TEXT_DIM.to_html(false))


func _dev_print(line: String) -> void :
	_dev_log.append_text(line + "\n")


func _refresh_dev() -> void :
	_dev_in.placeholder_text = L.t("dev_placeholder")


const DEV_SLOTS: Array[String] = ["weapon", "helm", "shoulders", "chest", "gloves", "belt", "pants", "boots", "necklace", "ring"]
const DEV_RARITY: = {"common": 0, "uncommon": 1, "rare": 2, "legendary": 3, "mythic": 4, "primal": 5}
const DEV_DIFF: = {"normal": 0, "nightmare": 1, "inferno": 2, "dusk": 1, "bloodmoon": 2}



static func _dev_num(text: String, base: int = 0) -> int:
	return base + int(text.substr(1)) if text.begins_with("+") else int(text)



func dev_run(line: String) -> String:
	line = line.strip_edges()
	if line == "" or sim == null:
		return ""
	_dev_print("[color=#%s]> %s[/color]" % [UITheme.GOLD.to_html(false), line])
	var w: PackedStringArray = line.to_lower().split(" ", false)
	var h: Dictionary = sim.st["hero"]
	var arg: String = w[1] if w.size() > 1 else ""
	var sends: Array = []
	var note: = ""
	match w[0]:
		"help", "?":
			_dev_print(DEV_HELP)
			return ""
		"level", "lvl":
			sends.append({"c": "level", "n": _dev_num(arg, int(h["lvl"])) if arg != "" else Defs.MAX_LEVEL})
		"xp":
			sends.append({"c": "xp", "n": int(arg)})
		"bestiary", "best":
			sends.append({"c": "bestiary", "n": -1 if arg in ["", "max"] else (0 if arg == "reset" else int(arg))})
		"paragon":
			sends.append({"c": "paragon", "n": _dev_num(arg, sim.paragon_level()) if arg != "" else 100})
		"gold":
			sends.append({"c": "gold", "n": int(arg) if arg != "" else 1000000})
		"setgold":
			sends.append({"c": "setgold", "n": int(arg)})
		"stars":
			sends.append({"c": "stars", "n": int(arg) if arg != "" else 1000})
		"mats":
			sends.append({"c": "mats", "n": int(arg) if arg != "" else 500})
		"keys":
			sends.append({"c": "keys", "n": int(arg) if arg != "" else 10})
		"endless":
			sends.append({"c": "endless", "n": int(arg) if arg != "" else 50})
		"petstones", "petstone", "stones":
			sends.append({"c": "petstones", "n": int(arg) if arg != "" else 10})
		"petpity", "pity":
			sends.append({"c": "petpity", "n": int(arg) if arg != "" else 0})
		"shards":

			var shard_ids: Array = []
			for sh: Dictionary in Defs.SHARDS:
				shard_ids.append(str(sh["id"]))
			if arg in shard_ids:
				sends.append({"c": "shards", "id": arg, "n": int(w[2]) if w.size() > 2 and w[2].lstrip("+-").is_valid_int() else 10})
			elif arg == "" or arg.lstrip("+-").is_valid_int():
				sends.append({"c": "shards", "n": int(arg) if arg != "" else 10})
			else:
				return _dev_fail("no such shard – tainted, blighted, defiled, dread or void")
		"auto":

			intent.emit({"a": "auto", "on": arg != "off"})
			note = "auto rerun " + ("off" if arg == "off" else "on")
		"corrupt":

			sends.append({"c": "corrupt", "on": arg != "off"})
			note = "corruption off" if arg == "off" else "the stage restarts corrupted"
		"potions":
			sends.append({"c": "potions"} if arg == "" else {"c": "potions", "n": int(arg)})
		"potion":
			sends.append({"c": "potion_tier", "n": (int(sim.st["pot_tier"]) + int(arg.substr(1))) if arg.begins_with("+") else int(arg) - 1})
		"sigils", "sigil":



			var sgc: = {"c": "sigils"}
			for i in range(1, w.size()):
				if w[i] in ["legendary", "mythic", "primal"]:
					sgc["t"] = int(DEV_RARITY[w[i]])
				elif w[i].is_valid_int() and int(w[i]) > 0:
					sgc["n"] = int(w[i])
				elif w[i] in DEV_SLOTS:
					sgc["slot"] = w[i]
				else:
					return _dev_fail("usage: sigils [n] [legendary|mythic|primal] [slot]")
			sends.append(sgc)
			note = "random Sigils into the stash (backpack when the stash is full)"
		"kit", "testkit":
			sends.append({"c": "kit"})
			note = "level 70, 20,000 of every material, 50 of each tool, 11 Shiny Rares (two T1 values each, the helm with 2 T0), Rares of five bands, a Sigil item, 30 Sigils in the stash"
		"heal", "kill", "clear", "unlock", "talents", "clearinv", "uber", "skins":
			sends.append({"c": w[0]})
			if w[0] == "unlock":
				note = "every stage, Dusk, Bloodmoon, Endless up to %d, all %d pets and all skins" % [EndlessData.MAX, MinionData.ORDER.size()]
		"ultimate", "ult":
			sends.append({"c": "ultimate"})
			note = "all three Ultimate Pets (+ a print each), 3 of every Ultimate pouch, 100 Ultimate Cubes, 100B gold, Ultimate Cube with 60 stages"
		"urune", "ucharm_item":

			var ur: String = " ".join(w.slice(1))
			if ur == "":
				return _dev_fail("usage: urune <all | part of a name>   (ucharm list shows them)")
			var ur_ids: Array = []
			for ubid3: String in BlessData.ULT_ORDER:
				if ur == "all" or ubid3 == ur or str(BlessData.BLESSINGS[ubid3]["name"]).to_lower().contains(ur):
					ur_ids.append(ubid3)
					if ur != "all":
						break
			if ur_ids.is_empty():
				return _dev_fail("no such Ultimate Charm, try: ucharm list")
			for ubid4: String in ur_ids:
				sends.append({"c": "bless", "id": ubid4, "n": 1})
			note = "%d Ultimate Charm item(s) in your backpack" % ur_ids.size()
		"uruin":

			var urn: String = " ".join(w.slice(1)).to_lower()
			if urn == "":
				return _dev_fail("usage: uruin <all | mine | part of a skill name>")
			var urn_ids: Array = []
			for usp: String in SkillData.ULT_SUPS:
				var usn: String = str(SkillData.SUPPORTS[usp]["name"]).to_lower()
				if urn == "all" or (urn == "mine" and SkillData.skill_fam(usp) == str(sim.st["hero"]["cls"])) or usp == urn or usn.contains(urn):
					urn_ids.append(usp)
			if urn_ids.is_empty():
				return _dev_fail("no Ultimate Ruin matches '%s'" % urn)
			for usp2: String in urn_ids:
				sends.append({"c": "stone", "id": usp2, "n": 1})
			note = "%d Ultimate Ruin stone(s) in your backpack" % urn_ids.size()
		"ucharm":
			var u_needle: String = " ".join(w.slice(1))
			var u_list: Array = []
			for ubid: String in BlessData.ULT_ORDER:
				var ucls: String = str(BlessData.BLESSINGS[ubid].get("cls", ""))
				u_list.append("%s (%s)%s" % [ubid, str(BlessData.BLESSINGS[ubid]["name"]), "" if ucls == "" else " [" + ucls + "]"])
			if u_needle == "" or u_needle == "list":
				_dev_print("Ultimate Charms (only your class or classless ones work):\n" + "\n".join(u_list))
				return ""
			var u_id: = ""
			for ubid2: String in BlessData.ULT_ORDER:
				if u_id == "" and (ubid2 == u_needle or str(BlessData.BLESSINGS[ubid2]["name"]).to_lower().contains(u_needle)):
					u_id = ubid2
			if u_id == "":
				return _dev_fail("no such Ultimate Charm, try: ucharm list")
			sends.append({"c": "ucharm", "id": u_id})
			note = str(BlessData.BLESSINGS[u_id]["name"]) + " on stage 60"
		"rune", "runes":

			var b_n: int = 1
			var b_words: Array = Array(w.slice(1))
			if not b_words.is_empty() and str(b_words[-1]).is_valid_int():
				b_n = clampi(int(b_words.pop_back()), 1, 40)
			var b_arg: String = " ".join(b_words)
			if b_arg == "":
				sends.append({"c": "bless", "n": b_n})
				note = "one Charm of each rarity"
			elif DEV_RARITY.has(b_arg) and int(DEV_RARITY[b_arg]) >= Defs.Rarity.RARE:
				sends.append({"c": "bless", "rar": int(DEV_RARITY[b_arg]), "n": b_n})
			else:
				var b_id: = ""
				for bid: String in BlessData.ORDER:
					if b_id == "" and (bid == b_arg or str(BlessData.BLESSINGS[bid]["name"]).to_lower().contains(b_arg)):
						b_id = bid
				if b_id == "":
					return _dev_fail("no such Charm – rare, legendary, mythic, primal or part of a name")
				sends.append({"c": "bless", "id": b_id, "n": b_n})
				note = str(BlessData.BLESSINGS[b_id]["name"])
		"pouch":


			var pw: Array = Array(w.slice(1))
			var pn: int = 1
			if not pw.is_empty() and str(pw[-1]).is_valid_int():
				pn = clampi(int(pw.pop_back()), 1, 20)
			var pid: String = " ".join(pw).strip_edges()
			if pid != "" and not ForgeData.POUCHES.has(pid):
				return _dev_fail("no such pouch: " + ", ".join(ForgeData.POUCH_ORDER))
			sends.append({"c": "pouch", "id": pid, "n": pn})
			note = "Taz pouches"
		"kon":

			var k_n: int = 1
			var k_words: Array = Array(w.slice(1))
			if not k_words.is_empty() and str(k_words[-1]).is_valid_int():
				k_n = clampi(int(k_words.pop_back()), 1, 40)
			var k_arg: String = " ".join(k_words)
			if k_arg == "":
				sends.append({"c": "kon", "n": k_n})
				note = "a random KON item"
			elif k_arg in KonData.SLOTS:
				sends.append({"c": "kon", "slot": k_arg, "n": k_n})
			else:
				var k_id: = ""
				for kid: String in KonData.ORDER:
					if k_id == "" and (kid == k_arg or str(KonData.ITEMS[kid]["name"]).to_lower().contains(k_arg)):
						k_id = kid
				if k_id == "":
					return _dev_fail("no such KON item – a slot (helm, ring …) or part of a name")
				sends.append({"c": "kon", "id": k_id, "n": k_n})
				note = str(KonData.ITEMS[k_id]["name"])
		"beast":
			sends.append({"c": "beast"} if arg == "" else {"c": "beast", "on": arg == "on"})
		"shift":
			sends.append({"c": "shift"})
		"life":
			sends.append({"c": "life", "on": arg != "off"})
		"abilities":
			sends.append({"c": "abilities", "n": int(arg) if arg != "" else Defs.MAX_ABILITY_LEVEL})
		"goto":
			if w.size() < 3:
				return _dev_fail("usage: goto <zone> <stage> [difficulty]")
			var g: = {"c": "goto", "zone": int(w[1]), "depth": int(w[2])}
			if w.size() > 3:
				g["diff"] = int(DEV_DIFF.get(w[3], int(w[3])))
			sends.append(g)
		"item":
			if not DEV_RARITY.has(arg):
				return _dev_fail("usage: item <rarity> [slot] [level] [count] [+up] [ancient] [ga<n>] [researched]")
			var it: = {"c": "item", "rar": int(DEV_RARITY[arg])}
			var nums: Array = []
			for i in range(2, w.size()):
				if w[i] == "ancient":
					it["ancient"] = true
				elif w[i] in ["researched", "res"]:
					it["res"] = true
				elif w[i].begins_with("+"):
					it["up"] = int(w[i].substr(1))
				elif w[i].begins_with("ga") and (w[i].length() == 2 or w[i].substr(2).is_valid_int()):
					it["ga"] = int(w[i].substr(2)) if w[i].length() > 2 else 4
				elif w[i].is_valid_int():
					nums.append(int(w[i]))
				elif w[i] in DEV_SLOTS:
					it["slot"] = w[i]
				else:
					return _dev_fail("unknown word: " + w[i])
			if nums.size() > 0:
				it["lvl"] = nums[0]
			if nums.size() > 1:
				it["n"] = nums[1]
			sends.append(it)
		"shiny":

			var sh: = {"c": "item", "rar": 2, "sh": true, "il": 1100, "lvl": Defs.MAX_LEVEL}
			var snums: Array = []
			for i in range(1, w.size()):
				if w[i].begins_with("ga") and (w[i].length() == 2 or w[i].substr(2).is_valid_int()):
					sh["ga"] = int(w[i].substr(2)) if w[i].length() > 2 else ForgeData.SHINY_T0_MAX
				elif w[i].is_valid_int():
					snums.append(int(w[i]))
				elif w[i] in DEV_SLOTS:
					sh["slot"] = w[i]
				else:
					return _dev_fail("usage: shiny [slot] [itemlevel] [count] [ga<n>]")
			if snums.size() > 0:
				sh["il"] = clampi(int(snums[0]), 1, 9999)
			if snums.size() > 1:
				sh["n"] = int(snums[1])
			sends.append(sh)
			note = "item level %d" % int(sh["il"])
		"unique":
			var want: = line.substr(line.find(" ") + 1).strip_edges().to_lower() if arg != "" else ""
			var hit: = ""
			for id: String in WikiData.UNIQUES:
				if id == want.replace(" ", "_") or (want != "" and str(WikiData.UNIQUES[id]["name"]).to_lower().contains(want)):
					hit = id
					break
			if hit == "":
				return _dev_fail("no named item matches – try a part of its name")
			sends.append({"c": "item", "rar": int(WikiData.UNIQUES[hit]["rar"]), "uq": hit})
			note = str(WikiData.UNIQUES[hit]["name"])
		"set":

			if not DEV_RARITY.has(arg):
				return _dev_fail("usage: set <rarity> [level] [researched]")
			for slot: String in DEV_SLOTS:
				var one: = {"c": "item", "rar": int(DEV_RARITY[arg]), "slot": slot, "n": 2 if slot == "ring" else 1}
				for wi in range(2, w.size()):
					if w[wi].is_valid_int():
						one["lvl"] = int(w[wi])
					elif w[wi] in ["researched", "res"]:
						one["res"] = true
				sends.append(one)
		"gems":

			if GemData.GEMS.has(arg):
				sends.append({"c": "gems", "id": arg, "n": int(w[2]) if w.size() > 2 and w[2].is_valid_int() else 1})
			else:
				sends.append({"c": "gems", "n": int(arg) if arg.is_valid_int() else 10})
		"th_demo":

			if market is NetMarket:
				return _dev_fail("only offline – the online Trading House belongs to the server")
			var made: int = Market.th_demo(int(arg) if arg.is_valid_int() else 14, int(h["lvl"]))
			_trade_t = -1000.0
			_dev_print("%d listings from other traders are in the Trading House" % made)
			refresh()
			return ""
		"sockets":
			sends.append({"c": "sockets"})
		"minion", "pet":

			var as_item: bool = arg == "drop" or arg == "item"
			var m_words: PackedStringArray = w.slice(2 if as_item else 1)
			var m_arg: String = m_words[0] if m_words.size() > 0 else ""
			var want_min: = "all" if (m_arg == "all" or m_arg == "") and not as_item else ""
			var needle: String = " ".join(m_words)
			for mid: String in MinionData.ORDER:
				if want_min == "" and needle != "" and (mid == m_arg or str(MinionData.MINIONS[mid]["name"]).to_lower().contains(needle)):
					want_min = mid
			if want_min == "":
				return _dev_fail("no such pet")
			sends.append({"c": "minion", "id": want_min, "item": as_item})
		"mail":

			if arg == "" or arg.is_valid_int():
				sends.append({"c": "mail", "gold": int(arg) if arg != "" else 1000})
			else:
				var mail_gid: String = _dev_gid(" ".join(w.slice(1)))
				if mail_gid == "":
					return _dev_fail("no such charm or pet")
				sends.append({"c": "mail", "gid": mail_gid})
		"steam":

			if market == null:
				return _dev_fail("no market")
			var box: Dictionary = market.steam.acct["steam"]
			if arg == "buy":
				var buy_gid: String = _dev_gid(" ".join(w.slice(2)))
				if buy_gid == "" or market.steam.add(buy_gid) == "":
					return _dev_fail("no such charm or pet")
				_dev_print("bought on the market: %s - it will show up under Received Items" % buy_gid)
			elif arg == "sold":
				var listed: Array = sim.st["auction"]["list"]
				var nth: int = clampi(int(w[2]) if w.size() > 2 and w[2].is_valid_int() else 1, 1, maxi(1, listed.size())) - 1
				if nth >= listed.size() or not market.steam.consume(str(listed[nth]["iid"])):
					return _dev_fail("nothing listed")
				_dev_print("sold on the market: %s" % str(listed[nth]["gid"]))
			elif arg == "clear":
				box["items"].clear()
			for entry: Dictionary in box["items"]:
				_dev_print("  %s  %s" % [str(entry["iid"]), str(entry["gid"])])
			_dev_print("%d item(s) in the stand-in Steam Inventory" % box["items"].size())
			_dev_sync()
			return ""
		"abyssal":
			var aby_cmd: = {"c": "abyssal"}
			for part: String in w.slice(1):
				if part in Defs.SLOTS:
					aby_cmd["slot"] = part
				elif Defs.CLASSES.has(part):
					aby_cmd["cls"] = part
			sends.append(aby_cmd)
		"speed":

			dev_speed = clampi(int(arg) if arg != "" else 1, 1, 50)
			_dev_print("game speed ×%d" % dev_speed)
			return ""
		_:
			return _dev_fail("unknown command – type help")
	if dev_apply.is_valid():

		_dev_send(sends)
		return ""
	for d: Dictionary in sends:
		d["a"] = "dev"
		var err: String = sim.apply_intent(d)
		if err != "":
			return _dev_fail(L.t("err_" + err))
	if w[0] == "shards":

		var have: Array = []
		for sh: Dictionary in Defs.SHARDS:
			have.append("%d %s" % [sim.shard_count(str(sh["id"])), L.t("shard_" + str(sh["id"])).trim_suffix(" Shard")])
		note = ", ".join(have)
	dev_done.emit()
	_dev_print("[color=#%s]ok%s[/color]" % [UITheme.GREEN.to_html(false), "" if note == "" else "  ·  " + note])
	_detail_sig = ""
	_life_sig = ""
	_skill_sig = ""
	_abil_sig = ""
	_better_sig = ""
	_min_sig = ""
	refresh()
	return ""



func _dev_send(sends: Array) -> void :
	for d: Dictionary in sends:
		d["a"] = "dev"
		var err: String = await dev_apply.call(d)
		if sim == null:
			return
		if err != "":
			_dev_fail(L.t("err_" + err) if L.has("err_" + err) else err)
			return
	dev_done.emit()
	_dev_print("[color=#%s]ok[/color]" % UITheme.GREEN.to_html(false))
	invalidate()



func _dev_sync() -> void :
	await market.sync()
	if sim == null:
		return
	market_done.emit()
	refresh()



func _dev_gid(needle: String) -> String:
	needle = needle.strip_edges().to_lower()
	if needle == "":
		return ""
	for bid: String in BlessData.ORDER:
		if bid == needle:
			return "bless:" + bid
	for mid: String in MinionData.ORDER:
		if mid == needle and bool(MinionData.MINIONS[mid]["trade"]):
			return "minion:" + mid
	for bid: String in BlessData.ORDER:
		if str(BlessData.BLESSINGS[bid]["name"]).to_lower().contains(needle):
			return "bless:" + bid
	for mid: String in MinionData.ORDER:
		if bool(MinionData.MINIONS[mid]["trade"]) and str(MinionData.MINIONS[mid]["name"]).to_lower().contains(needle):
			return "minion:" + mid
	return ""


func _dev_fail(msg: String) -> String:
	_dev_print("[color=#%s]%s[/color]" % [UITheme.BAD.to_html(false), msg])
	return msg




func retranslate() -> void :
	for id: String in wins:
		wins[id].set_caption(L.t("tab_bench" if id in BENCH_WINS else "tab_" + id))
	for pair: Array in _tal_tabs:
		pair[0].text = L.t(str(pair[1])).to_upper()
	_details_btn.text = L.t("details")
	_details_btn.tooltip_text = ""
	_best_btn.tooltip_text = L.t("equip_best")
	_sort_btn.text = ""
	_pouch_btn.text = ""
	_pouch_btn.tooltip_text = ""
	_sort_btn.tooltip_text = L.t("sort_tip")
	_sell_lbl.text = L.t("sell_all")
	var inv_more: Button = _inv_bar.get_node_or_null("inv_more")
	if inv_more != null:
		inv_more.text = L.t("inv_more")
		inv_more.tooltip_text = L.t("inv_more_tip")
	_inv_panel.tooltip_text = ""
	_loot_take.text = L.t("loot_take_all")
	if lf_view != null:
		lf_view.retranslate()
	_loot_filter_lbl.text = L.t("loot_filter")
	if _loot_rules_view != null:
		_lr_texts()
	_stash_title.text = L.t("stash_title") if sim == null else _stash_page_label(_stash_page)
	_stash_inv_title.text = L.t("inventory")
	_stash_all.text = L.t("stash_all")
	_stash_sort.text = ""
	_stash_sort.tooltip_text = L.t("stash_sort_tip")
	_stash_hint.visible = false
	_stash_shared.text = L.t("stash_shared")
	_stash_search.placeholder_text = L.t("stash_search")
	for r in _sell_btns.size():
		_sell_btns[r].text = L.t("rar_" + Defs.RARITY_KEYS[r])
		_sell_btns[r].tooltip_text = ""
	_salv_lbl.text = L.t("salvage_all_lbl")
	for r in _salv_btns.size():
		_salv_btns[r].text = L.t("rar_" + Defs.RARITY_KEYS[r])
		_salv_btns[r].tooltip_text = ""
	for r in 4:
		_loot_filters[r].text = L.t("rar_" + Defs.RARITY_KEYS[r])
	_layout_bulk_btns()
	_layout_loot_filters()
	_detail_sig = ""
	refresh()


func refresh() -> void :
	if not is_inside_tree():
		return
	if sim == null:
		if is_open("opt"):
			_refresh_options()
		_refresh_nav()
		return
	if is_open("inv"):
		_refresh_inventory()
	if is_open("stash"):
		_refresh_stash()
	elif _stash_view != "":
		_stash_view_to("")
	if is_open("loot"):
		_refresh_loot()
	if is_open("char"):
		_refresh_character()
	if is_open("abil"):
		_refresh_abilities()
	if is_open("skills"):
		_refresh_skills()
	if is_open("paragon"):
		_refresh_paragon()
	if is_open("life"):
		_refresh_life()
	if is_open("world"):
		_refresh_world()
	if is_open("opt"):
		_refresh_options()
	if is_open("potion"):
		_refresh_potion()
	if is_open("smith"):
		_refresh_smith()
	if is_open("exchange"):
		_refresh_exchange()
	if is_open("cshop"):
		_refresh_cshop()
	if is_open("fuse"):
		_refresh_fuse()
	if is_open("cube"):
		_cube_view.sim = sim
		_cube_view.refresh()
	if is_open("alchemist"):
		_refresh_alchemist()
	if is_open("minion"):
		_refresh_minions()
	if is_open("npc"):
		_refresh_npc()
	_refresh_bench()
	_refresh_nav()
	_keep_anchored()
	if is_open("gem"):
		_refresh_gem()
	if is_open("corrupt"):
		_refresh_corrupt()
	if is_open("relic"):
		_refresh_relic()
	if is_open("lfilter") and lf_view != null:
		lf_view.sim = sim
		lf_view.refresh()
	if is_open("profile") or is_open("rank"):
		_refresh_profile()
	if is_open("shop"):
		_refresh_shop()
	if is_open("outfit") and sim != null:
		_outfit.shop_on = shop_client != null and shop_client.active()
		_outfit.cls_owned = ShopData.class_owned(ShopData.norm(sim.st.get("shop", {})), str(sim.st["hero"]["cls"]))
		_outfit.set_state(str(sim.st["hero"]["cls"]), Profile.skin_of(sim.st), sim.st.get("skins", {}) if typeof(sim.st.get("skins")) == TYPE_DICTIONARY else {})
	if is_open("bestiary"):
		if _best.sim != sim:
			_best.set_sim(sim)
		else:
			_best.refresh()
	if is_open("log"):
		if _log.clog != clog:
			_log.set_log(clog)
		_log.refresh()
	if is_open("auction"):
		_refresh_auction()
	if is_open("trade"):
		_refresh_trade()
	if is_open("mail"):
		_refresh_mail()
	if is_open("dev"):
		_refresh_dev()






const TOOL_COLS: Array[String] = ["ffb15a", "ff7a6a"]
const EXC_W: = 772.0
const EXC_H: = 300.0
const EXC_COL: = Color("ff9a4a")
var _exc: = {}
var _exc_n: = 1
var _exc_pay: = "taz"



func _exc_can() -> int:
	if sim == null:
		return 0
	if _exc_pay == "gold":
		return mini(int(sim.st["hero"]["gold"]) / Defs.TAZ_GOLD, Sim.INTENT_N_MAX)
	return mini(sim.mat("small_taz") / Defs.TAZ_RATE, Sim.INTENT_N_MAX)


class TazScale:
	extends Control
	var small: = 0
	var flame: = 0
	var n: = 1
	var gold: = 0
	var pay: = "taz"
	var _t: = 0.0
	var _flash: = -1.0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS

	func pulse() -> void :
		_flash = 0.0

	func _process(delta: float) -> void :
		if is_visible_in_tree():
			_t += delta
			if _flash >= 0.0:
				_flash += delta
				if _flash > 0.8:
					_flash = -1.0
			queue_redraw()

	func _side(cx: float, icon: String, count: int, name: String, delta: String, dcol: Color) -> void :
		var cy: = 70.0
		UiFx.glow_at(self, Vector2(cx, cy), 52.0, Color(EXC_COL if icon.ends_with("dawnflame") else (UITheme.GOLD if icon.ends_with("/gold") else Color("c9b99a")), 0.18))
		var box: = Rect2(cx - 40, cy - 40, 80, 80)
		draw_style_box(UITheme.box(Color("07080c"), UITheme.BORDER, 1, 4), box)
		draw_texture_rect(Art.tex(icon), Rect2(cx - 34, cy - 34, 68, 68), false)
		UITheme.draw_fit(self, UITheme.font_bold, Vector2(cx - 120, cy + 64), L.num(count), HORIZONTAL_ALIGNMENT_CENTER, 240, 18, UITheme.TEXT)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(cx - 120, cy + 82), name, HORIZONTAL_ALIGNMENT_CENTER, 240, 12, UITheme.TEXT_DIM)
		if delta != "":
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(cx - 120, cy + 100), delta, HORIZONTAL_ALIGNMENT_CENTER, 240, 13, dcol)

	func _draw() -> void :
		var lx: float = size.x * 0.27
		var rx: float = size.x * 0.73
		if pay == "gold":
			_side(lx, "icons/ui/gold", gold, L.t("mat_gold"), "-" + L.num(n * Defs.TAZ_GOLD), UITheme.BAD)
		else:
			_side(lx, "icons/ui/mat_small_taz", small, L.t("mat_small_taz"), "-" + L.num(n * Defs.TAZ_RATE), UITheme.BAD)
		_side(rx, "icons/ui/mat_dawnflame", flame, L.t("mat_dawnflame"), "+" + L.num(n), UITheme.GREEN)

		var y: = 70.0
		var x0: float = lx + 62.0
		var x1: float = rx - 62.0
		draw_line(Vector2(x0, y), Vector2(x1 - 10, y), Color(UITheme.BORDER_HI, 0.8), 2.0)
		UITheme.poly(self, PackedVector2Array([Vector2(x1, y), Vector2(x1 - 12, y - 7), Vector2(x1 - 12, y + 7)]), UITheme.BORDER_HI)
		for k in 4:
			var f: float = fposmod(_t * 0.6 + k * 0.25, 1.0)
			var px: float = lerpf(x0, x1 - 14, f)
			draw_rect(Rect2(px - 2, y - 2, 4, 4), Color(EXC_COL.lerp(Color("c9b99a"), 1.0 - f), sin(f * PI)))
		UITheme.draw_fit(self, UITheme.font_title, Vector2(x0, y - 14), L.t("exc_rate", [L.num(Defs.TAZ_GOLD if pay == "gold" else Defs.TAZ_RATE)]), HORIZONTAL_ALIGNMENT_CENTER, x1 - x0, 15, UITheme.GOLD)
		if _flash >= 0.0:
			var k2: float = _flash / 0.8
			UiFx.glow_at(self, Vector2(rx, 70), 40.0 + 60.0 * k2, Color(EXC_COL, 0.5 * (1.0 - k2)))


func _build_exchange() -> void :
	var p: = _page("exchange")
	var stage: = UiFx.Backdrop.new(EXC_COL)
	stage.size = Vector2(EXC_W, EXC_H)
	stage.focus = Vector2(0.5, 0.3)
	stage.glow = 0.3
	p.add_child(stage)
	var title: = UITheme.label("", 16, EXC_COL.lightened(0.2), true)
	title.position = Vector2(16, 12)
	title.size = Vector2(EXC_W - 32, 22)
	stage.add_child(title)
	var sub: = UITheme.label("", 12, UITheme.TEXT_DIM)
	sub.position = Vector2(16, 34)
	sub.size = Vector2(EXC_W - 32, 18)
	stage.add_child(sub)

	var tabs: = {}
	for k in 2:
		var key: String = ["taz", "gold"][k]
		var tb: = Button.new()
		tb.toggle_mode = true
		tb.focus_mode = Control.FOCUS_NONE
		tb.position = Vector2(EXC_W - 16 - 2 * 128 - 6 + k * 134, 12)
		tb.size = Vector2(128, 30)
		tb.add_theme_font_override("font", UITheme.font_bold)
		tb.add_theme_font_size_override("font_size", 13)
		tb.expand_icon = false
		tb.icon = Art.tex("icons/ui/mat_small_taz" if key == "taz" else "icons/ui/gold")
		tb.add_theme_constant_override("icon_max_width", 18)
		for sname: String in ["normal", "hover", "pressed", "hover_pressed"]:
			var on: bool = sname.contains("pressed")
			tb.add_theme_stylebox_override(sname, UITheme.box(Color(EXC_COL, 0.28 if on else (0.12 if sname == "hover" else 0.05)), EXC_COL if on else UITheme.BORDER, 1, 4))
		for cname: String in ["font_color", "font_hover_color", "font_pressed_color", "font_hover_pressed_color"]:
			tb.add_theme_color_override(cname, EXC_COL.lightened(0.45) if cname.contains("pressed") else UITheme.TEXT_DIM)
		tb.pressed.connect( func() -> void :
			if _exc_pay != key:
				_exc_pay = key
				_exc_n = 1
				Sfx.play("click")
			refresh())
		stage.add_child(tb)
		tabs[key] = tb
	var sc: = TazScale.new()
	sc.position = Vector2(0, 56)
	sc.size = Vector2(EXC_W, 176)
	stage.add_child(sc)

	var row: = HBoxContainer.new()
	row.add_theme_constant_override("separation", 6)
	row.position = Vector2(EXC_W * 0.5 - 200, EXC_H - 50)
	row.size = Vector2(160, 34)
	stage.add_child(row)
	var mk: = func(t: String, w: float, cb: Callable) -> Button:
		var b: = Button.new()
		b.text = t
		b.custom_minimum_size = Vector2(w, 34)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_override("font", UITheme.font_bold)
		b.pressed.connect(cb)
		row.add_child(b)
		return b
	var minus: Button = mk.call("−", 34, func() -> void :
		_exc_n = maxi(1, _exc_n - 1)
		Sfx.play("click")
		refresh())
	var amt: = UITheme.label("", 15, UITheme.TEXT, true)
	amt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	amt.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	amt.custom_minimum_size = Vector2(52, 34)
	row.add_child(amt)
	var plus: Button = mk.call("+", 34, func() -> void :
		_exc_n = mini(maxi(1, _exc_can()), _exc_n + 1)
		Sfx.play("click")
		refresh())
	var maxb: Button = mk.call(L.t("exc_max"), 54, func() -> void :
		_exc_n = maxi(1, _exc_can())
		Sfx.play("click")
		refresh())
	var glow: = UiFx.Pulse.new(EXC_COL)
	glow.position = Vector2(EXC_W * 0.5 + 20, EXC_H - 50)
	glow.size = Vector2(180, 34)
	stage.add_child(glow)
	var go: = Button.new()
	go.position = Vector2(EXC_W * 0.5 + 20, EXC_H - 50)
	go.size = Vector2(180, 34)
	go.focus_mode = Control.FOCUS_NONE
	go.add_theme_font_override("font", UITheme.font_title)
	go.add_theme_font_size_override("font_size", 15)
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		go.add_theme_color_override(cname, EXC_COL.lightened(0.45))
	for sname: String in ["normal", "hover", "pressed"]:
		go.add_theme_stylebox_override(sname, UITheme.box(Color(EXC_COL, 0.3 if sname == "hover" else (0.1 if sname == "pressed" else 0.18)), EXC_COL.lightened(0.15 if sname == "hover" else 0.0), 1, 4))
	go.pressed.connect( func() -> void :
		if sim == null:
			return
		var terr: String = sim.taz_up_error(_exc_n, _exc_pay)
		if terr != "":
			Sfx.play("error")
			show_error(terr)
			return
		var before: int = sim.mat("dawnflame")
		_send({"a": "taz_up", "n": _exc_n, "pay": _exc_pay})
		if sim.mat("dawnflame") > before:
			sc.pulse()
			Sfx.play("upgrade_ok")
		_exc_n = 1
		refresh())
	stage.add_child(go)
	_exc = {"title": title, "sub": sub, "scale": sc, "amt": amt, "minus": minus, "plus": plus, "max": maxb, "go": go, "glow": glow, "tabs": tabs}


func _refresh_exchange() -> void :
	var n: = _exc
	var small: int = sim.mat("small_taz")
	var gold: int = int(sim.st["hero"]["gold"])
	var by_gold: bool = _exc_pay == "gold"
	var can: int = _exc_can()
	_exc_n = clampi(_exc_n, 1, maxi(1, can))
	n["title"].text = L.t("bench_exchange")
	n["sub"].text = L.t("exc_sub_gold", [L.num(Defs.TAZ_GOLD)]) if by_gold else L.t("exc_sub", [L.num(Defs.TAZ_RATE)])
	for key: String in n["tabs"]:
		var tb: Button = n["tabs"][key]
		tb.text = L.t("exc_tab_" + key)
		tb.button_pressed = key == _exc_pay
		_fit_btn_font(tb, 13, 10)
	var sc: TazScale = n["scale"]
	sc.small = small
	sc.gold = gold
	sc.pay = _exc_pay
	sc.flame = sim.mat("dawnflame")
	sc.n = _exc_n
	n["amt"].text = "× " + L.num(_exc_n)
	n["minus"].disabled = _exc_n <= 1
	n["plus"].disabled = _exc_n >= can
	n["max"].disabled = can <= 1
	var ok: bool = can >= _exc_n and can > 0
	n["go"].text = L.t("exc_go")
	n["go"].disabled = false
	n["go"].modulate.a = 1.0 if ok else 0.5
	if by_gold:
		n["go"].tooltip_text = "" if ok else L.t("exc_short_gold", [L.num(_exc_n * Defs.TAZ_GOLD), L.num(gold)])
	else:
		n["go"].tooltip_text = "" if ok else L.t("exc_short", [L.num(_exc_n * Defs.TAZ_RATE), L.num(small)])
	n["glow"].set_active(ok)





const CSH_W: = 772.0
const CSH_HEAD: = 74.0
const CSH_CARD_H: = 214.0
const CSH_H: = CSH_HEAD + 10.0 + CSH_CARD_H
const CSH_COL: = Color("e08a3c")
var _csh: = {}



class InfoMark:
	extends Control

	var col: = UITheme.GOLD
	var _hot: = false

	func _init() -> void :
		size = Vector2(24, 24)
		custom_minimum_size = size
		mouse_filter = Control.MOUSE_FILTER_STOP
		mouse_default_cursor_shape = Control.CURSOR_HELP
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_entered.connect( func() -> void :
			_hot = true
			queue_redraw())
		mouse_exited.connect( func() -> void :
			_hot = false
			queue_redraw())

	func _make_custom_tooltip(for_text: String) -> Object:
		if for_text == "":
			return null
		var pc: = PanelContainer.new()
		pc.add_theme_stylebox_override("panel", UITheme.box(Color(0.045, 0.05, 0.07, 0.97), Color(col, 0.7), 1, 6, 12, 10))
		var lb: = UITheme.label(for_text, 13, UITheme.TEXT)
		lb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		lb.custom_minimum_size = Vector2(320, 0)
		pc.add_child(lb)
		return pc

	func _draw() -> void :
		var c: Vector2 = size * 0.5
		var r: float = minf(size.x, size.y) * 0.5 - 1.0
		draw_circle(c + Vector2(0, 1), r + 0.5, Color(0, 0, 0, 0.55), true, -1.0, true)

		draw_circle(c, r, col.darkened(0.72), true, -1.0, true)
		draw_circle(c - Vector2(0, r * 0.18), r * 0.78, Color(col.darkened(0.45), 0.9 if _hot else 0.7), true, -1.0, true)
		draw_arc(c, r - 0.6, 0.0, TAU, 32, col.lightened(0.25 if _hot else 0.0), 1.6, true)
		draw_arc(c, r - 2.6, PI * 1.1, PI * 1.9, 16, Color(1, 1, 1, 0.22), 1.0, true)

		var tc: Color = Color(1.0, 0.97, 0.88) if _hot else col.lightened(0.55)
		var top: float = c.y - r * 0.62
		var bot: float = c.y + r * 0.2
		var w0: float = r * 0.2
		var w1: float = r * 0.08
		var pts: = PackedVector2Array([Vector2(c.x - w0, top), Vector2(c.x + w0, top), Vector2(c.x + w1, bot), Vector2(c.x - w1, bot)])
		UITheme.poly(self, PackedVector2Array([pts[0] + Vector2(0, 1), pts[1] + Vector2(0, 1), pts[2] + Vector2(0, 1), pts[3] + Vector2(0, 1)]), Color(0, 0, 0, 0.5))
		UITheme.poly(self, pts, tc)
		draw_circle(Vector2(c.x, top + 0.2), w0, tc, true, -1.0, true)
		draw_circle(Vector2(c.x, c.y + r * 0.47) + Vector2(0, 1), r * 0.15, Color(0, 0, 0, 0.5), true, -1.0, true)
		draw_circle(Vector2(c.x, c.y + r * 0.47), r * 0.15, tc, true, -1.0, true)


class ShopWare:
	extends Control
	var col: = UITheme.GOLD
	var icons: Array = []
	var _t: = 0.0
	var _flash: = -1.0
	var _hot: = false

	func _init() -> void :
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		mouse_filter = Control.MOUSE_FILTER_PASS
		mouse_entered.connect( func() -> void : _hot = true)
		mouse_exited.connect( func() -> void : _hot = false)

	func flash() -> void :
		_flash = 0.0

	func _process(delta: float) -> void :
		if is_visible_in_tree():
			_t += delta
			if _flash >= 0.0:
				_flash += delta
				if _flash > 0.9:
					_flash = -1.0
			queue_redraw()

	func _draw() -> void :
		var r: = Rect2(Vector2.ZERO, size)
		draw_style_box(UITheme.box(Color("100c09"), Color(col, 0.75 if _hot else 0.45), 1, 6), r)

		var top: = Color(col, 0.16 if _hot else 0.1)
		var low: = Color(col, 0.0)
		UITheme.polyc(self, PackedVector2Array([Vector2(1, 1), Vector2(size.x - 1, 1), Vector2(size.x - 1, 130), Vector2(1, 130)]), PackedColorArray([top, top, low, low]))
		var c: = Vector2(size.x * 0.5, 62.0)
		var breathe: float = 0.5 + 0.5 * sin(_t * 1.6)
		UiFx.glow_at(self, c, 58.0 + 6.0 * breathe, Color(col, 0.2 + 0.08 * breathe))

		for k in 3:
			draw_line(c + Vector2(-50 + k * 8, 42 + k * 2), c + Vector2(50 - k * 8, 42 + k * 2), Color(col, 0.3 - k * 0.09), 1.0, true)
		var lift: float = sin(_t * 1.3) * 2.0
		if icons.size() > 1:
			for k in range(1, icons.size()):
				var side: float = -1.0 if k == 1 else 1.0
				var sp: = Vector2(c.x + side * 44.0 - 20.0, c.y - 18.0 + lift * 0.5)
				draw_texture_rect(Art.tex(str(icons[k])), Rect2(sp, Vector2(40, 40)), false, Color(1, 1, 1, 0.85))
		if not icons.is_empty():
			draw_texture_rect(Art.tex(str(icons[0])), Rect2(c - Vector2(36, 38 - lift), Vector2(72, 72)), false)

		for k in 5:
			var f: float = fposmod(_t * 0.35 + k * 0.2, 1.0)
			var px: float = c.x + sin(k * 2.3 + _t * 0.7) * 50.0
			var py: float = c.y + 30.0 - f * 70.0
			draw_circle(Vector2(px, py), 1.4, Color(col.lightened(0.4), sin(f * PI) * 0.7), true, -1.0, true)
		if _flash >= 0.0:
			var k2: float = _flash / 0.9
			UiFx.glow_at(self, c, 40.0 + 80.0 * k2, Color(col.lightened(0.3), 0.55 * (1.0 - k2)))


func _csh_btn(col: Color) -> Button:
	var b: = Button.new()
	b.custom_minimum_size = Vector2(0, 36)
	b.focus_mode = Control.FOCUS_NONE
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_font_override("font", UITheme.font_title)
	b.add_theme_font_size_override("font_size", 15)
	b.icon = Art.tex("icons/ui/mat_dawnflame")
	b.expand_icon = false
	b.add_theme_constant_override("icon_max_width", 20)
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		b.add_theme_color_override(cname, col.lightened(0.5))
	for sname: String in ["normal", "hover", "pressed", "disabled"]:
		b.add_theme_stylebox_override(sname, UITheme.box(Color(col, 0.34 if sname == "hover" else (0.08 if sname == "pressed" else 0.18)), col.lightened(0.2 if sname == "hover" else 0.0), 1, 4))
	return b


func _build_cshop() -> void :
	var p: = _page("cshop")
	var head: = UiFx.Backdrop.new(CSH_COL)
	head.size = Vector2(CSH_W, CSH_HEAD)
	head.focus = Vector2(0.15, 0.5)
	head.glow = 0.5
	p.add_child(head)
	var port: = NpcPortrait.new()
	port.position = Vector2(10, 6)
	port.size = Vector2(56, 62)
	head.add_child(port)
	if not port.use_avatar("smith", CSH_COL):
		port.set_emblem("upgrade", CSH_COL)
	var title: = UITheme.outline(UITheme.label("", 19, CSH_COL.lightened(0.3), true), 3, Color(0, 0, 0, 0.6))
	title.add_theme_font_override("font", UITheme.font_title)
	title.position = Vector2(76, 22)
	title.size = Vector2(460, 26)
	head.add_child(title)
	var sub: = UITheme.label("", 12, UITheme.TEXT_DIM)
	sub.visible = false
	sub.position = Vector2(76, 33)
	sub.size = Vector2(CSH_W - 196 - 76 - 12, 38)
	sub.max_lines_visible = 2
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	head.add_child(sub)

	var purse: = PanelContainer.new()
	purse.add_theme_stylebox_override("panel", UITheme.box(Color(0, 0, 0, 0.45), Color(EXC_COL, 0.6), 1, 5, 10, 4))
	purse.position = Vector2(CSH_W - 196, 16)
	purse.custom_minimum_size = Vector2(180, 42)
	purse.set_meta("keep_box", true)
	head.add_child(purse)
	var prow: = HBoxContainer.new()
	prow.add_theme_constant_override("separation", 8)
	prow.alignment = BoxContainer.ALIGNMENT_CENTER
	purse.add_child(prow)
	var pic: = TextureRect.new()
	pic.texture = Art.tex("icons/ui/mat_dawnflame")
	pic.custom_minimum_size = Vector2(30, 30)
	pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	pic.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	prow.add_child(pic)
	var pcol: = VBoxContainer.new()
	pcol.add_theme_constant_override("separation", -3)
	prow.add_child(pcol)
	var p_n: = UITheme.label("", 17, EXC_COL.lightened(0.35), true)
	pcol.add_child(p_n)
	var p_l: = UITheme.label("", 11, UITheme.TEXT_DIM)
	pcol.add_child(p_l)

	var wares: Array = [["sigil", UITheme.RARITY[Defs.Rarity.LEGENDARY], ["icons/ui/sigil_legendary", "icons/ui/sigil_mythic", "icons/ui/sigil_primal"]]]
	for ti in Defs.TOOLS.size():
		wares.append([Defs.TOOLS[ti], Color(TOOL_COLS[ti]), ["icons/ui/mat_" + Defs.TOOLS[ti]]])
	wares.append([CubeData.MAT, CubeView.COL_BASE, ["icons/ui/mat_cube_taz"]])
	wares.append([CubeData.ULT_MAT, CubeView.COL_ULT, ["icons/ui/mat_ult_cube"]])
	var cw: float = floorf((CSH_W - 10.0 * (wares.size() - 1)) / wares.size())
	var cards: = {}
	for wi in wares.size():
		var wid: String = wares[wi][0]
		var col: Color = wares[wi][1]
		var ware: = ShopWare.new()
		ware.col = col
		ware.icons = wares[wi][2]
		ware.position = Vector2(wi * (cw + 10.0), CSH_HEAD + 10.0)
		ware.size = Vector2(cw, CSH_CARD_H)
		p.add_child(ware)
		var nm: = UITheme.outline(UITheme.label("", 17, col.lightened(0.3), true), 3, Color(0, 0, 0, 0.6))
		nm.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		nm.position = Vector2(10, 112)
		nm.size = Vector2(cw - 20, 24)
		nm.clip_text = true
		ware.add_child(nm)
		var hv: = UITheme.label("", 13, UITheme.TEXT_DIM)
		hv.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		hv.position = Vector2(10, 138)
		hv.size = Vector2(cw - 20, 20)
		ware.add_child(hv)

		var info: = InfoMark.new()
		info.col = col
		info.position = Vector2(cw - 30, 8)
		ware.add_child(info)
		var buy: = _csh_btn(col)
		buy.position = Vector2(14, CSH_CARD_H - 50)
		buy.size = Vector2(cw - 28, 36)
		buy.pressed.connect(_csh_buy.bind(wid))
		ware.add_child(buy)
		cards[wid] = {"ware": ware, "name": nm, "have": hv, "info": info, "buy": buy}
	_csh = {"title": title, "sub": sub, "p_n": p_n, "p_l": p_l, "cards": cards}


func _csh_buy(wid: String) -> void :
	if sim == null or act_busy:
		return
	var c: Dictionary = _csh["cards"][wid]
	if wid == "sigil":
		var serr: String = sim.sigil_buy_error()
		if serr != "":
			Sfx.play("error")
			show_error(serr)
			return
		_send({"a": "sigil_buy"})
	else:
		if sim.mat(ForgeData.FLAME_TAZ) < (CubeData.SHOP_FLAME if wid == CubeData.MAT else (CubeData.ULT_SHOP_FLAME if wid == CubeData.ULT_MAT else Defs.TOOL_FLAME)):
			Sfx.play("error")
			show_error("no_flame")
			return
		_send({"a": "tool_buy", "to": wid})
	Sfx.play("upgrade_ok")
	c["ware"].flash()
	refresh()


func _refresh_cshop() -> void :
	var n: = _csh
	var flame: int = sim.mat(ForgeData.FLAME_TAZ)
	n["title"].text = L.t("bench_cshop")
	n["sub"].text = L.t("cshop_sub")
	n["p_n"].text = L.num(flame)
	n["p_l"].text = L.t("mat_dawnflame")
	for wid: String in n["cards"]:
		var c: Dictionary = n["cards"][wid]
		var price: int = Defs.SIGIL_BUY_FLAME if wid == "sigil" else (CubeData.SHOP_FLAME if wid == CubeData.MAT else (CubeData.ULT_SHOP_FLAME if wid == CubeData.ULT_MAT else Defs.TOOL_FLAME))
		var err: = ""
		if wid == "sigil":
			c["name"].text = L.t("cshop_sigil_name")
			c["have"].text = ""
			c["info"].tooltip_text = L.t("cshop_sigil_info")
			err = sim.sigil_buy_error()
		else:
			c["name"].text = L.t("mat_" + wid)
			c["have"].text = L.t("tool_have", [L.num(sim.mat(wid))])
			c["info"].tooltip_text = L.t("mat_%s_tip" % wid)
			err = "" if flame >= price else "no_flame"
		c["ware"].tooltip_text = ""
		var b: Button = c["buy"]
		b.text = L.t("sigil_buy_btn", [price])
		b.modulate.a = 1.0 if err == "" else 0.55
		b.tooltip_text = "" if err == "" else L.t("err_" + err)








const FUSE_W: = 772.0
const FUSE_STAGE_H: = 300.0
const FUSE_SRC_H: = 40.0
const FUSE_ROWS: = 4
const FUSE_H: = FUSE_STAGE_H + 8.0 + FUSE_SRC_H + FUSE_ROWS * COR_PITCH + 2.0
const FUSE_SRCS: Array[String] = ["all", "inv", "stash"]
var _fu: = {}
var _fu_t: = Defs.Rarity.LEGENDARY
var _fu_src: = "all"
var _fu_sel: = {}
var _fu_slots: Array = []
var _fu_rit: ForgeRitual
var _fu_pool_sig: = ""
var _fu_pool: Array = []


static func fuse_col(t: int) -> Color:
	return UITheme.RARITY[clampi(t, 0, UITheme.RARITY.size() - 1)]


static func fuse_icon(t: int) -> String:
	return "icons/ui/sigil_" + str(Items.SIGIL_TIERS.get(t, "legendary"))



static func draw_hex_sigil(ci: CanvasItem, c: Vector2, r: float, col: Color, dim: float = 1.0, rot: float = 0.0) -> void :
	var rim: = PackedVector2Array()
	var inner: = PackedVector2Array()
	var face: = PackedVector2Array()
	for i in 6:
		var a: float = rot + PI / 6.0 + TAU * i / 6.0
		rim.append(c + Vector2.from_angle(a) * r)
		inner.append(c + Vector2.from_angle(a) * r * 0.86)
		face.append(c + Vector2.from_angle(a) * r * 0.74)
	var gold: = Color("e9c46a").lerp(Color("4a4036"), 1.0 - dim)
	UITheme.poly(ci, rim, Color(0, 0, 0, 0.85))
	UITheme.poly(ci, PackedVector2Array(Array(rim).map( func(p: Vector2) -> Vector2: return c + (p - c) * 0.96)), gold)
	UITheme.poly(ci, inner, gold.darkened(0.45))
	var top: Color = col.darkened(0.25).lerp(Color("201c22"), 1.0 - dim)
	var low: Color = col.darkened(0.62).lerp(Color("100e12"), 1.0 - dim)
	var cols: = PackedColorArray()
	for p: Vector2 in face:
		cols.append(top.lerp(low, clampf((p.y - (c.y - r)) / (2.0 * r), 0.0, 1.0)))
	UITheme.polyc(ci, face, cols)

	var d: = r * 0.42
	var dia: = PackedVector2Array([c + Vector2(0, - d), c + Vector2(d * 0.62, 0), c + Vector2(0, d), c + Vector2( - d * 0.62, 0)])
	var lc: Color = Color(col.lightened(0.55), 0.95 * dim + 0.15)
	ci.draw_polyline(PackedVector2Array(Array(dia) + [dia[0]]), lc, maxf(1.5, r * 0.07), true)
	var d2: = d * 0.45
	UITheme.poly(ci, PackedVector2Array([c + Vector2(0, - d2), c + Vector2(d2 * 0.62, 0), c + Vector2(0, d2), c + Vector2( - d2 * 0.62, 0)]), Color(col.lightened(0.35), 0.9 * dim + 0.1))
	for sx: float in [-1.0, 1.0]:
		ci.draw_line(c + Vector2(sx * d * 0.82, 0), c + Vector2(sx * d * 1.25, 0), lc, maxf(1.2, r * 0.05), true)
		ci.draw_circle(c + Vector2(sx * d * 1.38, 0), maxf(1.0, r * 0.045), lc, true, -1.0, true)



class FuseAltar:
	extends Control
	var n: = 0
	var need: = 100
	var t_from: = 3
	var t_to: = 4
	var _t: = 0.0
	var _acc: = 0.0
	var _pop: = {}
	var _last_n: = 0

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS

	func set_n(v: int) -> void :
		if v > _last_n:
			for i in range(_last_n, mini(v, need)):
				_pop[i] = 0.0
		_last_n = v
		n = v
		queue_redraw()

	func _process(delta: float) -> void :
		if not is_visible_in_tree():
			return
		_t += delta
		for k: int in _pop.keys():
			_pop[k] = float(_pop[k]) + delta
			if float(_pop[k]) > 0.6:
				_pop.erase(k)
		_acc += delta
		if _acc >= (0.033 if UiFx.on else 0.5):
			_acc = 0.0
			queue_redraw()

	func center() -> Vector2:
		return Vector2(size.x * 0.5, 122.0)

	func _draw() -> void :
		var c: = center()
		var cf: Color = MenuPanel.fuse_col(t_from)
		var ct: Color = MenuPanel.fuse_col(t_to)
		var full: bool = n >= need
		var k: float = float(mini(n, need)) / float(need)
		var R: = 96.0

		UiFx.glow_at(self, c, 150.0, Color(cf.darkened(0.2), 0.1 + 0.12 * k))
		UiFx.glow_at(self, c, 70.0 + 30.0 * k, Color(ct, 0.1 + 0.25 * k + (0.08 * sin(_t * 3.0) if full else 0.0)))

		draw_arc(c, R + 16.0, 0.0, TAU, 96, Color(cf, 0.22), 1.5, true)
		draw_arc(c, R - 14.0, 0.0, TAU, 96, Color(cf, 0.14), 1.0, true)
		var spin: float = _t * (0.12 + 0.5 * k)
		for i in 24:
			var a: float = spin + TAU * i / 24.0
			var l: float = 7.0 if i % 3 == 0 else 3.5
			draw_line(c + Vector2.from_angle(a) * (R + 16.0), c + Vector2.from_angle(a) * (R + 16.0 + l), Color(cf, 0.35), 1.2, true)

		for i in need:
			var a2: float = - PI * 0.5 + TAU * i / float(need)
			var p: Vector2 = c + Vector2.from_angle(a2) * R
			if i < n:
				var fl: float = 0.75 + 0.25 * sin(_t * 4.0 + i * 0.7)
				var pc: Color = cf.lightened(0.35) if not full else ct.lightened(0.3)
				var s: float = 3.6
				if _pop.has(i):
					var q: float = float(_pop[i]) / 0.6
					s += 4.0 * (1.0 - q)
					UiFx.glow_at(self, p, 14.0 * (1.0 - q) + 4.0, Color(pc, 0.6 * (1.0 - q)))
				UiFx.glow_at(self, p, 7.0, Color(pc, 0.3 * fl))
				UITheme.poly(self, PackedVector2Array([p + Vector2(0, - s), p + Vector2(s * 0.7, 0), p + Vector2(0, s), p + Vector2( - s * 0.7, 0)]), Color(pc, fl))
			else:
				draw_circle(p, 1.6, Color(cf, 0.22), true, -1.0, true)

		if full:
			for i in 12:
				var a3: float = - _t * 0.8 + TAU * i / 12.0
				var p3: Vector2 = c + Vector2.from_angle(a3) * (R - 6.0)
				draw_line(p3, c + Vector2.from_angle(a3) * 44.0, Color(ct.lightened(0.3), 0.22 + 0.12 * sin(_t * 5.0 + i)), 1.5, true)

		var pulse: float = 1.0 + (0.05 * sin(_t * 4.0) if full else 0.0)
		MenuPanel.draw_hex_sigil(self, c, 40.0 * pulse, ct, 0.35 + 0.65 * (1.0 if full else k * 0.6), 0.0)
		if not full:
			var q2: = "?"
			var f: = UITheme.font_title
			var ts: Vector2 = f.get_string_size(q2, HORIZONTAL_ALIGNMENT_LEFT, -1, 34)
			UITheme.draw_fit_outline(self, f, c + Vector2( - ts.x * 0.5, 12), q2, HORIZONTAL_ALIGNMENT_LEFT, -1, 34, 6, Color(0, 0, 0, 0.8))
			UITheme.draw_fit(self, f, c + Vector2( - ts.x * 0.5, 12), q2, HORIZONTAL_ALIGNMENT_LEFT, -1, 34, Color(ct.lightened(0.5), 0.85))



class FuseModeBtn:
	extends Button
	var t_from: = 3
	var t_to: = 4
	var on: = false
	var have: = 0
	var line: = ""
	var sub: = ""

	func _init() -> void :
		focus_mode = Control.FOCUS_NONE
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		flat = true
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		for sn: String in ["normal", "hover", "pressed", "focus", "disabled"]:
			add_theme_stylebox_override(sn, StyleBoxEmpty.new())
		mouse_entered.connect(queue_redraw)
		mouse_exited.connect(queue_redraw)

	func _draw() -> void :
		var cf: Color = MenuPanel.fuse_col(t_from)
		var ct: Color = MenuPanel.fuse_col(t_to)
		var hot: bool = is_hovered()
		var r: = Rect2(Vector2.ZERO, size)
		draw_style_box(UITheme.box(Color(ct, 0.2 if on else (0.1 if hot else 0.04)), Color(ct, 0.95) if on else Color(UITheme.BORDER.lerp(ct, 0.3), 0.9 if hot else 0.6), 2 if on else 1, 5), r)
		var cy: float = 20.0
		var cx: float = size.x * 0.5
		MenuPanel.draw_hex_sigil(self, Vector2(cx - 34, cy), 13.0, cf, 1.0 if on or hot else 0.7)
		var ac: = Color(UITheme.GOLD, 0.9 if on else 0.55)
		draw_line(Vector2(cx - 15, cy), Vector2(cx + 13, cy), ac, 2.0, true)
		UITheme.poly(self, PackedVector2Array([Vector2(cx + 15, cy), Vector2(cx + 9, cy - 5), Vector2(cx + 9, cy + 5)]), ac)
		MenuPanel.draw_hex_sigil(self, Vector2(cx + 34, cy), 15.0, ct, 1.0 if on or hot else 0.7)
		var f: = UITheme.font_bold
		var lw: float = size.x - 10.0
		var fs: = 13
		while fs > 9 and f.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > lw:
			fs -= 1
		UITheme.draw_fit(self, f, Vector2(5, 50), line, HORIZONTAL_ALIGNMENT_CENTER, lw, fs, ct.lightened(0.35) if on else UITheme.TEXT)
		UITheme.draw_fit(self, UITheme.font_body, Vector2(5, 65), sub, HORIZONTAL_ALIGNMENT_CENTER, lw, 11, UITheme.TEXT_DIM)



class FuseMark:
	extends Control
	var on: = false

	func _init() -> void :
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _draw() -> void :
		if not on:
			return
		var c: = Vector2(size.x - 9.0, 9.0)
		draw_circle(c, 7.5, Color(0, 0, 0, 0.85), true, -1.0, true)
		draw_circle(c, 6.3, Color("57c76a"), true, -1.0, true)
		draw_polyline(PackedVector2Array([c + Vector2(-3.2, 0.2), c + Vector2(-0.8, 2.6), c + Vector2(3.4, -2.4)]), Color.WHITE, 1.8, true)


func _fu_btn(col: Color, fs: int = 14) -> Button:
	var b: = Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_font_override("font", UITheme.font_title)
	b.add_theme_font_size_override("font_size", fs)
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		b.add_theme_color_override(cname, col.lightened(0.45))
	b.add_theme_color_override("font_disabled_color", Color(col, 0.35))
	for sname: String in ["normal", "hover", "pressed", "disabled"]:
		b.add_theme_stylebox_override(sname, UITheme.box(Color(col, 0.32 if sname == "hover" else (0.05 if sname == "disabled" else (0.1 if sname == "pressed" else 0.18))), 
			col.lightened(0.2 if sname == "hover" else 0.0).darkened(0.55 if sname == "disabled" else 0.0), 1, 4))
	return b



var _cube_view: CubeView


func _build_cube() -> void :
	var p: = _page("cube")
	_cube_view = CubeView.new()
	_cube_view.send_fn = func(d: Dictionary) -> void : _send(d)
	_cube_view.ask_fn = func(text: String, ok: String, cb: Callable) -> void : wins["cube"].ask(text, ok, L.t("ask_cancel"), cb)
	_cube_view.ask_card_fn = func(card: Control, ok: String, cb: Callable) -> void : wins["cube"].ask_card(card, ok, L.t("ask_cancel"), cb)
	_cube_view.err_fn = func(code: String) -> void : show_error(code)
	_cube_view.busy_fn = func() -> bool: return act_busy
	p.add_child(_cube_view)


func _build_fuse() -> void :
	var p: = _page("fuse")
	var ct: Color = fuse_col(Defs.Rarity.MYTHIC)
	var stage: = Panel.new()
	stage.set_meta("keep_box", true)
	stage.size = Vector2(FUSE_W, FUSE_STAGE_H)
	stage.clip_contents = true
	stage.add_theme_stylebox_override("panel", UITheme.box(Color("080a12"), Color(ct, 0.45), 1, 5))
	stage.draw.connect( func() -> void :
		var col: Color = fuse_col(int(Defs.FUSE_NEXT.get(_fu_t, 4)))
		var top: = Color(col.darkened(0.6), 0.0)
		var low: = Color(col.darkened(0.45), 0.28)
		UITheme.polyc(stage, PackedVector2Array([Vector2(1, 70), Vector2(FUSE_W - 1, 70), Vector2(FUSE_W - 1, FUSE_STAGE_H - 1), Vector2(1, FUSE_STAGE_H - 1)]), PackedColorArray([top, top, low, low]))
		stage.draw_line(Vector2(206, 14), Vector2(206, FUSE_STAGE_H - 14), Color(col, 0.2), 1.0)
		stage.draw_line(Vector2(FUSE_W - 206, 14), Vector2(FUSE_W - 206, FUSE_STAGE_H - 14), Color(col, 0.2), 1.0))
	p.add_child(stage)

	var port: = NpcPortrait.new()
	port.position = Vector2(14, 14)
	port.size = Vector2(96, 112)
	stage.add_child(port)
	if not port.use_avatar("relic", Color("f2d27a")):
		port.set_emblem("research", Color("f2d27a"))
	var who: = UITheme.label("", 16, ct.lightened(0.2), true)
	who.position = Vector2(118, 16)
	who.size = Vector2(84, 44)
	who.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	stage.add_child(who)
	var info: = InfoMark.new()
	info.col = ct
	info.position = Vector2(118, 70)
	stage.add_child(info)
	var say: = UITheme.label("", 13, UITheme.TEXT)
	say.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	say.position = Vector2(14, 134)
	say.size = Vector2(184, FUSE_STAGE_H - 142)
	stage.add_child(say)

	var altar: = FuseAltar.new()
	altar.position = Vector2(206, 0)
	altar.size = Vector2(FUSE_W - 412, FUSE_STAGE_H)
	altar.need = Defs.FUSE_N
	stage.add_child(altar)
	var cnt: = UITheme.outline(UITheme.label("", 22, UITheme.TEXT, true), 5, Color(0, 0, 0, 0.85))
	cnt.add_theme_font_override("font", UITheme.font_title)
	cnt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cnt.position = Vector2(206, 222)
	cnt.size = Vector2(FUSE_W - 412, 28)
	stage.add_child(cnt)
	var res_l: = UITheme.label("", 12, UITheme.TEXT_DIM)
	res_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	res_l.clip_text = true
	res_l.position = Vector2(206, 206)
	res_l.size = Vector2(FUSE_W - 412, 18)
	res_l.visible = false
	stage.add_child(res_l)
	var go: = _fu_btn(ct, 17)
	go.position = Vector2(FUSE_W * 0.5 - 100, FUSE_STAGE_H - 46)
	go.size = Vector2(200, 36)
	go.pressed.connect(_fuse_go)
	stage.add_child(go)

	var modes: = {}
	var rx: float = FUSE_W - 200.0 + 6.0
	for i in 2:
		var mb: = FuseModeBtn.new()
		mb.t_from = [Defs.Rarity.LEGENDARY, Defs.Rarity.MYTHIC][i]
		mb.t_to = int(Defs.FUSE_NEXT[mb.t_from])
		mb.position = Vector2(rx, 14 + i * 84)
		mb.size = Vector2(188, 76)
		var tf: int = mb.t_from
		mb.pressed.connect( func() -> void :
			if _fu_t != tf and (_fu_rit == null or not _fu_rit.busy):
				_fu_t = tf
				_fu_sel = {}
				_fu_pool_sig = ""
				Sfx.play("click")
			refresh())
		stage.add_child(mb)
		modes[tf] = mb
	var auto: = _fu_btn(UITheme.GOLD, 14)
	auto.position = Vector2(rx, 186)
	auto.size = Vector2(188, 32)
	auto.icon = Art.tex("icons/ui/sigil_legendary")
	auto.expand_icon = false
	auto.add_theme_constant_override("icon_max_width", 18)
	auto.pressed.connect(_fuse_auto)
	stage.add_child(auto)
	var clr: = _fu_btn(Color("9a8c78"), 13)
	clr.position = Vector2(rx, 224)
	clr.size = Vector2(188, 28)
	clr.pressed.connect( func() -> void :
		if not _fu_sel.is_empty() and (_fu_rit == null or not _fu_rit.busy):
			_fu_sel = {}
			Sfx.play("click")
		refresh())
	stage.add_child(clr)
	var have_l: = UITheme.label("", 12, UITheme.TEXT_DIM)
	have_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	have_l.position = Vector2(rx, 258)
	have_l.size = Vector2(188, 34)
	have_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	have_l.max_lines_visible = 2
	stage.add_child(have_l)

	var y0: float = FUSE_STAGE_H + 8.0
	var src_l: = UITheme.label("", 13, UITheme.TEXT_DIM)
	src_l.position = Vector2(0, y0 + 6)
	src_l.size = Vector2(70, 22)
	src_l.clip_text = true
	p.add_child(src_l)
	var srcs: = {}
	for i in FUSE_SRCS.size():
		var key: String = FUSE_SRCS[i]
		var tb: = Button.new()
		tb.toggle_mode = true
		tb.focus_mode = Control.FOCUS_NONE
		tb.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		tb.position = Vector2(72 + i * 166, y0 + 2)
		tb.size = Vector2(160, 30)
		tb.add_theme_font_override("font", UITheme.font_bold)
		tb.add_theme_font_size_override("font_size", 13)

		tb.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		tb.draw.connect( func() -> void :
			var on: bool = tb.button_pressed
			var md: = Color(1, 1, 1, 1.0 if on or tb.is_hovered() else 0.72)
			var bag: Texture2D = Art.tex("icons/ui/hud_inv")
			var box: Texture2D = Art.tex("icons/ui/chest")
			var cy: float = tb.size.y * 0.5
			if key == "all":
				tb.draw_texture_rect(box, Rect2(Vector2(19, cy - 11), Vector2(24, 24)), false, md)
				tb.draw_texture_rect(bag, Rect2(Vector2(5, cy - 13), Vector2(22, 22)), false, md)
			elif key == "inv":
				tb.draw_texture_rect(bag, Rect2(Vector2(10, cy - 12), Vector2(24, 24)), false, md)
			else:
				tb.draw_texture_rect(box, Rect2(Vector2(10, cy - 12), Vector2(24, 24)), false, md))
		for sname: String in ["normal", "hover", "pressed", "hover_pressed"]:
			var on: bool = sname.contains("pressed")
			var sb: StyleBox = UITheme.box(Color(ct, 0.24 if on else (0.1 if sname == "hover" else 0.04)), ct if on else UITheme.BORDER, 1, 4)
			sb.content_margin_left = 46.0
			sb.content_margin_right = 6.0
			tb.add_theme_stylebox_override(sname, sb)
		for cname: String in ["font_color", "font_hover_color", "font_pressed_color", "font_hover_pressed_color"]:
			tb.add_theme_color_override(cname, ct.lightened(0.45) if cname.contains("pressed") else UITheme.TEXT_DIM)
		tb.pressed.connect( func() -> void :
			if _fu_src != key and (_fu_rit == null or not _fu_rit.busy):
				_fu_src = key
				_fu_pool_sig = ""
				Sfx.play("click")
			refresh())
		p.add_child(tb)
		srcs[key] = tb
	var sel_l: = UITheme.label("", 13, UITheme.TEXT_DIM)
	sel_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	sel_l.position = Vector2(72 + 3 * 166, y0 + 6)
	sel_l.size = Vector2(FUSE_W - (72 + 3 * 166), 22)
	sel_l.clip_text = true
	p.add_child(sel_l)

	var scroll: = ScrollContainer.new()
	scroll.position = Vector2(0, y0 + FUSE_SRC_H)
	scroll.size = Vector2(FUSE_W, FUSE_ROWS * COR_PITCH)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	p.add_child(scroll)
	var grid: = Control.new()
	grid.custom_minimum_size = Vector2(FUSE_W - 14, FUSE_ROWS * COR_PITCH)
	scroll.add_child(grid)
	var empty: = UITheme.label("", 14, UITheme.TEXT_DIM)
	empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	empty.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	empty.position = Vector2(0, y0 + FUSE_SRC_H)
	empty.size = Vector2(FUSE_W, FUSE_ROWS * COR_PITCH)
	empty.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	p.add_child(empty)

	_fu_rit = ForgeRitual.new()
	_fu_rit.size = PAGE_SIZE["fuse"]
	_fu_rit.finished.connect( func() -> void :
		_fu_pool_sig = ""
		refresh())
	p.add_child(_fu_rit)
	_fu = {"stage": stage, "port": port, "who": who, "info": info, "say": say, "altar": altar, "cnt": cnt, "res": res_l, "go": go, "modes": modes, 
		"auto": auto, "clr": clr, "have": have_l, "src_l": src_l, "srcs": srcs, "sel_l": sel_l, "scroll": scroll, "grid": grid, "empty": empty}



func _fuse_list() -> Array:
	var pool: Array = sim.fuse_pool(_fu_t, _fu_src)
	var cnt: = {}
	for x: Dictionary in pool:
		var sid: String = str(x.get("sig", ""))
		cnt[sid] = int(cnt.get(sid, 0)) + 1
	var order: = {}
	for i in pool.size():
		order[int(pool[i]["id"])] = i
	pool.sort_custom( func(a: Dictionary, b: Dictionary) -> bool:
		var ca: int = int(cnt[str(a.get("sig", ""))])
		var cb: int = int(cnt[str(b.get("sig", ""))])
		if ca != cb:
			return ca > cb
		if str(a.get("sig", "")) != str(b.get("sig", "")):
			return str(a.get("sig", "")) < str(b.get("sig", ""))
		return int(order[int(a["id"])]) < int(order[int(b["id"])]))
	return pool


func _fuse_ids() -> Array:
	var out: Array = []
	for x: Dictionary in _fu_pool:
		if _fu_sel.has(int(x["id"])):
			out.append(int(x["id"]))
	return out


func _fuse_toggle(s: ItemSlot) -> void :
	if s.item == null or (_fu_rit != null and _fu_rit.busy):
		return
	var id: int = int(s.item["id"])
	if _fu_sel.has(id):
		_fu_sel.erase(id)
		Sfx.play("click")
	elif _fu_sel.size() >= Defs.FUSE_N:
		Sfx.play("error")
		wins["fuse"].flash(L.t("fuse_full", [Defs.FUSE_N]))
		return
	else:
		_fu_sel[id] = true
		Sfx.play("take")
	refresh()


func _fuse_auto() -> void :
	if sim == null or (_fu_rit != null and _fu_rit.busy):
		return
	var before: int = _fu_sel.size()
	for x: Dictionary in _fu_pool:
		if _fu_sel.size() >= Defs.FUSE_N:
			break
		_fu_sel[int(x["id"])] = true
	if _fu_sel.size() == before:
		Sfx.play("error")
		if _fu_pool.size() < Defs.FUSE_N:
			wins["fuse"].flash(L.t("fuse_not_enough", [L.num(_fu_pool.size()), Defs.FUSE_N]))
	else:
		Sfx.play("take")
	refresh()


func _fuse_go() -> void :
	if sim == null or act_busy or (_fu_rit != null and _fu_rit.busy):
		return
	var ids: Array = _fuse_ids()
	var err: String = sim.sigil_fuse_error(_fu_t, ids)
	if err != "":
		Sfx.play("error")
		show_error(err)
		return
	for v: Variant in ids:
		if NetClient.pending.has(int(v)):
			_pending_note()
			return
	var t_to: int = int(Defs.FUSE_NEXT[_fu_t])
	var q: String = L.t("fuse_ask", [Defs.FUSE_N, L.t("rar_" + Defs.RARITY_KEYS[_fu_t]), L.t("rar_" + Defs.RARITY_KEYS[t_to])])
	var t_from: int = _fu_t
	wins["fuse"].ask(q, L.t("fuse_go"), L.t("ask_cancel"), func() -> void :
		if sim == null or act_busy or _fu_rit.busy:
			return
		var ids2: Array = _fuse_ids()
		if sim.sigil_fuse_error(t_from, ids2) != "":
			Sfx.play("error")
			refresh()
			return

		var ph: = Items.make_sigil(Items.roll_sigil(DRng.new(1), t_to))
		ph["id"] = -1
		var sl: = ItemSlot.new(64)
		sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		sl.set_item(ph, false)
		_fu_rit.fuse_col = fuse_col(t_to)
		_fu_rit.orbit_col = fuse_col(t_from)
		_fu_rit.orbit_tex = Art.tex(fuse_icon(t_from))
		_fu_rit.orbit_n = Defs.FUSE_N
		_fu_rit.size = wins["fuse"].page.size
		_fu_rit.start(ph, "fuse", L.t("bench_fuse"), L.t("fuse_rit_sub", [Defs.FUSE_N, L.t("rar_" + Defs.RARITY_KEYS[t_from])]), sl)
		_act_wait = {"kind": "fuse", "n": int(sim.st["stats"].get("sigil_fuse", 0)), "to": t_to}
		_send({"a": "sigil_fuse", "rar": t_from, "ids": ids2})
		_act_check()
		refresh())



func _fuse_reveal() -> void :
	var nid: int = int(sim.last_fuse.get("id", -1))
	var it: Variant = sim.find_item(nid)
	_fu_sel = {}
	_fu_pool_sig = ""
	if it == null or _fu_rit == null or not _fu_rit.busy:
		return
	_fu_rit.set_result(it)
	var sid: String = str(it.get("sig", ""))
	var d: Dictionary = Items.sigil_def(sid)
	var t: int = int(d.get("t", 4))
	var e: Array = Items.sigil_effect(sid)
	var rows: Array = []
	rows.append("[color=#b9ad98]%s[/color]" % L.t("sigil_type", [L.t("rar_" + Defs.RARITY_KEYS[clampi(t, 3, 5)]), L.t("slot_" + str(d.get("slot", "")))]))
	if not e.is_empty():
		rows.append("[b][color=#%s]%s[/color][/b]" % [fuse_col(t).lightened(0.3).to_html(false), L.x(str(e[1].get("name", "")))])
		rows.append("[color=#ece2cc]%s[/color]" % L.uq_desc(e[1]))
	var cls: Array = d.get("cls", [])
	if not cls.is_empty():
		var ct2: Array = []
		for c2: String in cls:
			ct2.append(L.t("cls_" + c2))
		rows.append("[color=#8f8474]%s[/color]" % L.t("sigil_for", [", ".join(PackedStringArray(ct2))]))
	_fu_rit.reveal(true, L.t("fuse_ok"), L.item_name(it), {"head": L.item_name(it), "rows": rows})


func _refresh_fuse() -> void :
	var n: = _fu
	if n.is_empty() or sim == null:
		return
	var t_to: int = int(Defs.FUSE_NEXT.get(_fu_t, Defs.Rarity.MYTHIC))
	var cf: Color = fuse_col(_fu_t)
	var ct: Color = fuse_col(t_to)


	var n_lock: = 0
	for ll: Array in ([sim.st["inv"]] if _fu_src == "inv" else ([sim.st["stash"]] if _fu_src == "stash" else [sim.st["inv"], sim.st["stash"]])):
		for lx: Variant in ll:
			if typeof(lx) == TYPE_DICTIONARY and Items.is_sigil(lx) and int(lx.get("rar", 0)) == _fu_t and lx.get("lock", false):
				n_lock += 1
	var psig: String = "%d/%s/%d/%d/%d/%d" % [_fu_t, _fu_src, sim.st["inv"].size(), sim.st["stash"].size(), int(sim.st["next_id"]), n_lock]
	var all_inv: = 0
	var all_st: = 0
	for x: Dictionary in sim.fuse_pool(_fu_t, "inv"):
		all_inv += 1
	for x2: Dictionary in sim.fuse_pool(_fu_t, "stash"):
		all_st += 1
	if psig != _fu_pool_sig:
		_fu_pool_sig = psig
		_fu_pool = _fuse_list()
		var keep: = {}
		for x3: Dictionary in _fu_pool:
			if _fu_sel.has(int(x3["id"])):
				keep[int(x3["id"])] = true
		_fu_sel = keep
	var picked: int = _fu_sel.size()
	var full: bool = picked >= Defs.FUSE_N
	n["who"].text = L.t("bench_fuse")
	n["info"].tooltip_text = L.t("fuse_info", [Defs.FUSE_N])
	var have_all: int = sim.fuse_pool(_fu_t, "all").size()
	if have_all < Defs.FUSE_N:
		n["say"].text = L.t("fuse_say_few", [L.t("rar_" + Defs.RARITY_KEYS[_fu_t])])
	elif full:
		n["say"].text = L.t("fuse_say_ready", [L.t("rar_" + Defs.RARITY_KEYS[t_to])])
	else:
		n["say"].text = L.t("fuse_say_idle", [Defs.FUSE_N])
	var altar: FuseAltar = n["altar"]
	altar.t_from = _fu_t
	altar.t_to = t_to
	altar.set_n(picked)
	n["cnt"].text = "%d / %d" % [picked, Defs.FUSE_N]
	n["cnt"].add_theme_color_override("font_color", ct.lightened(0.35) if full else cf.lightened(0.3))
	n["res"].text = L.t("fuse_result", [L.t("rar_" + Defs.RARITY_KEYS[t_to])])
	var go: Button = n["go"]
	go.text = L.t("fuse_go")
	for cname: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		go.add_theme_color_override(cname, ct.lightened(0.45))
	go.add_theme_color_override("font_disabled_color", Color(ct, 0.35))
	for sname: String in ["normal", "hover", "pressed", "disabled"]:
		go.add_theme_stylebox_override(sname, UITheme.box(Color(ct, 0.36 if sname == "hover" else (0.05 if sname == "disabled" else (0.12 if sname == "pressed" else 0.22))), 
			ct.lightened(0.2 if sname == "hover" else 0.0).darkened(0.55 if sname == "disabled" else 0.0), 2 if sname != "disabled" else 1, 5))
	go.disabled = not full or act_busy or (_fu_rit != null and _fu_rit.busy)
	go.tooltip_text = "" if full else L.t("err_fuse_need")
	for tf: int in n["modes"]:
		var mb: FuseModeBtn = n["modes"][tf]
		mb.on = tf == _fu_t
		mb.have = sim.fuse_pool(tf, "all").size()
		mb.line = "%s  →  %s" % [L.t("rar_" + Defs.RARITY_KEYS[tf]), L.t("rar_" + Defs.RARITY_KEYS[int(Defs.FUSE_NEXT[tf])])]
		mb.sub = L.t("fuse_owned", [L.num(mb.have)])
		mb.tooltip_text = ""
		mb.queue_redraw()
	var auto: Button = n["auto"]
	auto.text = L.t("fuse_auto")
	auto.icon = Art.tex(fuse_icon(_fu_t))
	auto.disabled = full or _fu_pool.size() <= picked
	_fit_btn_font(auto, 14, 10)
	var clr: Button = n["clr"]
	clr.text = L.t("fuse_clear")
	clr.disabled = picked == 0
	_fit_btn_font(clr, 13, 10)
	n["have"].text = L.t("fuse_where", [L.num(all_inv), L.num(all_st)])
	n["src_l"].text = L.t("fuse_from")
	for key: String in n["srcs"]:
		var tb: Button = n["srcs"][key]
		tb.text = L.t({"all": "th_src_all", "inv": "th_src_bag", "stash": "th_src_stash"}[key])
		tb.button_pressed = key == _fu_src
		var tf: Font = tb.get_theme_font("font")
		var tfs: = 13
		while tfs > 9 and tf.get_string_size(tb.text, HORIZONTAL_ALIGNMENT_LEFT, -1, tfs).x > tb.size.x - 50.0:
			tfs -= 1
		tb.add_theme_font_size_override("font_size", tfs)
		tb.queue_redraw()
	n["sel_l"].text = L.t("fuse_sel", [picked, Defs.FUSE_N, L.num(_fu_pool.size())]) + (("  ·  " + L.t("fuse_locked", [L.num(n_lock)])) if n_lock > 0 else "")
	n["stage"].queue_redraw()

	var grid: Control = n["grid"]
	var rows: int = maxi(FUSE_ROWS, (_fu_pool.size() + COR_COLS - 1) / COR_COLS)
	grid.custom_minimum_size = Vector2(FUSE_W - 14, rows * COR_PITCH)
	while _fu_slots.size() < _fu_pool.size():
		var s: = ItemSlot.new(COR_SLOT)
		s.ctx = "fuse"
		var k: int = _fu_slots.size()
		s.position = Vector2((k % COR_COLS) * COR_PITCH * (FUSE_W - 14) / FUSE_W, (k / COR_COLS) * COR_PITCH)
		_wire_hover(s)
		s.clicked.connect( func(sl: ItemSlot, _b: int, _d: bool) -> void : _fuse_toggle(sl))
		var mk: = FuseMark.new()
		mk.size = Vector2(COR_SLOT, COR_SLOT)
		s.add_child(mk)
		s.set_meta("mark", mk)
		grid.add_child(s)
		_fu_slots.append(s)
	for i in _fu_slots.size():
		var s2: ItemSlot = _fu_slots[i]
		if i >= _fu_pool.size():
			s2.visible = false
			continue
		s2.visible = true
		var it: Dictionary = _fu_pool[i]
		var on: bool = _fu_sel.has(int(it["id"]))
		s2.set_item(it, on)
		var dim: bool = full and not on
		if s2.dim != dim:
			s2.dim = dim
			s2.queue_redraw()
		s2.modulate = Color(1, 1, 1, 0.45) if dim else Color.WHITE
		var mk2: FuseMark = s2.get_meta("mark")
		if mk2.on != on:
			mk2.on = on
			mk2.queue_redraw()
	n["empty"].visible = _fu_pool.is_empty()
	n["empty"].text = L.t("fuse_empty", [L.t("rar_" + Defs.RARITY_KEYS[_fu_t])])
	n["scroll"].visible = not _fu_pool.is_empty()
