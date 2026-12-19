class_name AbilityList
extends Control











signal node_hovered(id: String)
signal node_clicked(id: String, double: bool)
signal node_right(id: String)

const TILE: = 52.0
const SOCK: = 22.0
const SOCK_GAP: = 3.0
const BAG: = 40.0
const BAG_GAP: = 4.0
const HEAD: = 24.0
const XP_H: = 5.0
const PAD: = 10.0
const BAG_FILTERS: Array[String] = ["all", "skill", "sup", "mine"]
const SHOP_FILTERS: Array[String] = ["all", "usable"]

const SIDE_W: = 104.0
const SIDE_ROW: = 16.0
const TAG_GROUPS: = [["sf_elem", ["physical", "fire", "cold", "lightning", "poison"]], 
	["sf_type", ["attack", "spell", "melee", "projectile", "aoe", "duration", "summon", "channel"]]]
const TAG_COL: = {"physical": Color("e8c98f"), "fire": Color("ff8a3d"), "cold": Color("8fd6ff"), "lightning": Color("c7e4ff"), 
	"poison": Color("9be85a")}

var sim: Sim
var selected: = ""
var mode: = "bag"
var target: = ""
var filter: = "all"
var shop_filter: = "all"
var tag: = ""
var tag_el: = ""
var tag_ty: = ""
var tag_wp: = ""
var tag_kd: = ""
const GROUPS: = ["el", "ty", "wp", "kd"]
const KINDS: = ["basic", "strong", "special"]
const WP_W: = 92.0
var _grid_r: = 0.0
var _tag_rects: = {}
var _counts: = {}
var _tag_heads: = []
var _grid_x: = PAD
var _hover: = ""
var _icons: Control
var _slot_rects: Array = []

var _aura_rects: Array = []
var _aura_top: = 0.0
const AURA_D: = 58.0
const AURA_GAP: = 92.0
const AURA_ROW: = 118.0
var _aura_help: = Rect2()

const WB_BG: = Color("140808")
const WB_BORDER: = Color("5c241c")
const WB_EDGE: = Color("d0703a")
const AOPT: = 48.0
const AURA_COL: = {"ember": Color("ff5a2a"), "scale": Color("c8b48a"), "blood": Color("c03060"), "torment": Color("b8c4d8"), 
	"dread": Color("8a5cc8"), "fervor": Color("e8c060")}
var _sock_rects: Array = []
var _bag_rects: = {}
var _filter_rects: = {}
var _back_rect: = Rect2()
var _bag_top: = 0.0

const SB_W: = 14.0
var _rows_needed: = 0
var _sb_track: = Rect2()
var _sb_up: = Rect2()
var _sb_down: = Rect2()
var _sb_thumb: = Rect2()
var _sb_drag: = -1.0
var _scroll: = 0
var _bag_rows: = 0


func _init() -> void :
	clip_contents = true
	_icons = Control.new()
	_icons.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_icons.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	_icons.draw.connect(_draw_icons)
	add_child(_icons)
	mouse_exited.connect( func() -> void :
		if _hover != "":
			_hover = ""
			node_hovered.emit("")
			queue_redraw())


var _sig: = ""



func _gem_shape() -> Array:
	var out: Array = []
	for g: Dictionary in sim.gems():
		var gem: Variant = g["g"]
		var socks: Array = []
		for sk: Variant in g.get("s", []):
			socks.append([str(sk["sg"]), int(sk.get("gl", 1)), bool(sk.get("lock", false))] if sk != null else null)
		out.append([[str(gem["sg"]), int(gem.get("gl", 1))] if gem != null else null, socks])
	return out
var _count_sig: = ""



func _count_tags() -> void :
	var w: Variant = sim.st["hero"]["equip"].get("weapon")
	var csig: = JSON.stringify([mode, target, filter, shop_filter, cur_tags(), sim.st["hero"]["lvl"], 
		str(w.get("wtype", "")) if w is Dictionary else "", sim.ability_slots(), sim.stone_bag().size()])
	if csig == _count_sig and not _counts.is_empty():
		return
	_count_sig = csig
	_counts = {}
	var base: Array = bag(["", "", "", ""], false) if mode == "bag" else shop(["", "", "", ""], false)
	var cur: Array = cur_tags()
	var all_vals: Array = [TAG_GROUPS[0][1], TAG_GROUPS[1][1], Defs.WEAPON_TYPES, KINDS]
	for e: Variant in base:
		var sid: String = str(e["sg"]) if e is Dictionary else str(e)
		var sup: bool = (e is Dictionary and not e.has("virtual") and Items.is_support(e)) or not Defs.ABILITIES.has(sid)
		var have: Array = [[], [], [], []]
		var ok: Array = [false, false, false, false]
		if not sup:
			var ab: Dictionary = Defs.ABILITIES[sid]
			var tags: Array = ab.get("tags", [])
			have = [tags, tags, ab.get("wt", []), [str(ab.get("kind", ""))]]
		for g in 4:
			ok[g] = cur[g] == "" or ( not sup and cur[g] in have[g])
		for g in 4:
			var others: = true
			for h in 4:
				if h != g and not ok[h]:
					others = false
			if not others:
				continue
			var gk: String = GROUPS[g] + ":"
			_counts[gk] = int(_counts.get(gk, 0)) + 1
			if sup:
				continue
			for k: Variant in all_vals[g]:
				if k in have[g]:
					_counts[gk + str(k)] = int(_counts.get(gk + str(k), 0)) + 1




func refresh() -> void :
	var sig: = ""
	if sim != null:
		var w: Variant = sim.st["hero"]["equip"].get("weapon")
		sig = JSON.stringify([mode, target, filter, shop_filter, cur_tags(), _scroll, size, selected, 
			sim.st["hero"]["lvl"], str(w.get("wtype", "")) if w is Dictionary else "", _gem_shape(), JSON.stringify(sim.stone_bag()).hash(), 
			sim.aura_slots() if sim.is_wyrm() else []])
	if sig != "" and sig == _sig:

		queue_redraw()
		return
	_sig = sig
	_layout()
	queue_redraw()
	_icons.queue_redraw()



func open_shop(t: String) -> void :
	if t == "":
		mode = "bag"
		target = ""
	else:
		mode = "shop"
		target = t
	_scroll = 0
	refresh()



static func has_tag(sid: String, t: String) -> bool:
	return t == "" or (Defs.ABILITIES.has(sid) and t in Defs.ABILITIES[sid].get("tags", []))



func cur_tags() -> Array:
	return [tag_el, tag_ty, tag_wp, tag_kd]


func tags_with(group: String, v: String) -> Array:
	var t: Array = cur_tags()
	t[GROUPS.find(group)] = v
	return t


static func passes(sid: String, t: Array) -> bool:
	if t.is_empty():
		return true
	var kd: String = str(t[3]) if t.size() > 3 else ""
	if not Defs.ABILITIES.has(sid):
		return str(t[0]) == "" and str(t[1]) == "" and str(t[2]) == "" and kd == ""
	return has_tag(sid, str(t[0])) and has_tag(sid, str(t[1])) and (str(t[2]) == "" or str(t[2]) in Defs.ABILITIES[sid].get("wt", []))\
	and (kd == "" or kd == str(Defs.ABILITIES[sid].get("kind", "")))


func any_tag() -> bool:
	return tag_el != "" or tag_ty != "" or tag_wp != "" or tag_kd != ""



func set_tag(v: String) -> void :
	if v in TAG_GROUPS[0][1]:
		tag_el = v
	elif v in TAG_GROUPS[1][1]:
		tag_ty = v
	elif v in Defs.WEAPON_TYPES:
		tag_wp = v
	elif v in KINDS:
		tag_kd = v



func has_side() -> bool:
	if sim != null and sim.is_wyrm():
		return false
	return mode == "bag" or target.begins_with("slot:")


func bag(t: Array = [], sort: bool = true) -> Array:
	if sim == null:
		return []
	if t.is_empty():
		t = cur_tags()
	var tagged: = false
	for tv: Variant in t:
		if str(tv) != "":
			tagged = true
	var out: Array = []
	var have: = {}
	for it: Dictionary in sim.stone_bag():
		have[str(it["sg"])] = true
		var sup: bool = Items.is_support(it)
		if (filter == "skill" and sup) or (filter == "sup" and not sup):
			continue
		if filter == "mine" and (sup or not sim.weapon_fits(str(it["sg"]))):
			continue
		if tagged and (sup or not passes(str(it["sg"]), t)):
			continue
		out.append(it)


	if filter != "sup":
		var hcls: String = str(sim.st["hero"]["cls"])
		for sid: String in SkillData.ORDER:
			if have.has(sid) or sim.stone_slot_of(sid) >= 0 or not passes(sid, t) or not SkillData.cls_ok(sid, hcls):
				continue
			if filter == "mine" and not sim.weapon_fits(sid):
				continue
			out.append({"sg": sid, "gl": 1, "id": -1, "virtual": true})
	if not sort:
		return out

	var use: = {}
	for it2: Dictionary in out:
		var sg2: String = str(it2["sg"])
		if not use.has(sg2) and (it2.has("virtual") or not Items.is_support(it2)):
			use[sg2] = sim.stone_usable_error(sg2) == ""
	out.sort_custom( func(a: Dictionary, b: Dictionary) -> bool:
		var sa: bool = Items.is_support(a) if not a.has("virtual") else false
		var sb: bool = Items.is_support(b) if not b.has("virtual") else false
		if sa != sb:
			return not sa
		if not sa:

			var ua: bool = bool(use.get(str(a["sg"]), false))
			var ub: bool = bool(use.get(str(b["sg"]), false))
			if ua != ub:
				return ua
			var la: int = int(Defs.ABILITIES[str(a["sg"])]["lvl"])
			var lb: int = int(Defs.ABILITIES[str(b["sg"])]["lvl"])
			if la != lb:
				return la < lb
			if int(a["gl"]) != int(b["gl"]):
				return int(a["gl"]) > int(b["gl"])
			return str(a["sg"]) < str(b["sg"])
		var na: = L.item_name(a)
		var nb: = L.item_name(b)
		if na != nb:
			return na < nb
		return int(a["gl"]) > int(b["gl"]))
	return out



func shop(t: Array = [], sort: bool = true) -> Array:
	if sim == null or target == "":
		return []
	if t.is_empty():
		t = cur_tags()
	var p: = target.split(":")
	var out: Array = []
	if p[0] == "aura":
		return []
	if p[0] == "slot":
		var kind: String = Defs.SLOT_KINDS[int(p[1])]
		var scls: String = str(sim.st["hero"]["cls"])
		for sid: String in SkillData.ORDER:
			if str(Defs.ABILITIES[sid]["kind"]) != kind or not SkillData.cls_ok(sid, scls):
				continue
			if shop_filter == "usable" and not sim.weapon_fits(sid):
				continue
			if not passes(sid, t):
				continue
			out.append(sid)

		if not sort:
			return out
		out.sort_custom( func(a: String, b: String) -> bool:
			var fa: bool = sim.weapon_fits(a)
			var fb: bool = sim.weapon_fits(b)
			if fa != fb:
				return fa
			return int(Defs.ABILITIES[a]["lvl"]) < int(Defs.ABILITIES[b]["lvl"]))
	else:

		var host: Variant = sim.stone_at(int(p[1]))
		if host != null and Defs.ABILITIES.has(str(host["sg"])):
			for sid: Variant in Defs.ABILITIES[str(host["sg"])].get("sups", []):
				if shop_filter == "usable" and not sim.support_owned(str(sid)):
					continue
				out.append(str(sid))

			for usid: String in SkillData.ULT_SUPS:
				if Sim.support_fits(usid, str(host["sg"])) and sim.support_owned(usid):
					out.append(usid)
	return out



func _layout() -> void :
	_slot_rects = []
	_sock_rects = []
	_bag_rects = {}
	_filter_rects = {}
	_tag_rects = {}
	_tag_heads = []
	_back_rect = Rect2()
	if sim == null:
		return
	var col_w: float = (size.x - PAD * 2.0) / Defs.ABILITY_SLOTS
	var y: = 8.0 + HEAD
	for i in Defs.ABILITY_SLOTS:
		var cx: float = PAD + col_w * (i + 0.5)
		_slot_rects.append(Rect2(roundf(cx - TILE * 0.5), y + 14.0, TILE, TILE))
		var socks: Array = []
		var sw: float = SOCK * Defs.STONE_SOCKETS + SOCK_GAP * (Defs.STONE_SOCKETS - 1)
		for j in Defs.STONE_SOCKETS:
			socks.append(Rect2(roundf(cx - sw * 0.5 + j * (SOCK + SOCK_GAP)), y + 14.0 + TILE + 4.0 + XP_H + 6.0, SOCK, SOCK))
		_sock_rects.append(socks)
	y += 14.0 + TILE + 4.0 + XP_H + 6.0 + SOCK + 18.0
	_aura_rects = []
	if sim.is_wyrm():

		_aura_top = y - 6.0
		var n_a: int = KitData.WYRM_AURA_SLOT_LVL.size()
		var span: float = n_a * AURA_D + (n_a - 1) * AURA_GAP
		var ax0: float = size.x * 0.5 - span * 0.5
		for i in n_a:
			_aura_rects.append(Rect2(roundf(ax0 + i * (AURA_D + AURA_GAP)), _aura_top + 30.0, AURA_D, AURA_D))

		var tt: String = L.t("aura_bar").to_upper()
		var tw0: float = UITheme.font_title.get_string_size(tt, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
		_aura_help = Rect2(roundf(size.x * 0.5 + tw0 * 0.5 + 8.0), _aura_top + 1.0, 22.0, 22.0)
		y += AURA_ROW - 6.0
	_bag_top = y

	var fx: float = size.x - PAD
	var keys: Array = BAG_FILTERS if mode == "bag" else SHOP_FILTERS
	for k in range(keys.size() - 1, -1, -1):
		var label: String = _filter_label(str(keys[k]))
		var w: float = UITheme.font_body.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x + 14.0
		fx -= w
		_filter_rects[str(keys[k])] = Rect2(fx, y + 3.0, w, 17.0)
		fx -= 4.0
	if mode == "shop":
		var bl: String = L.t("stone_to_bag")
		var bw: float = UITheme.font_body.get_string_size(bl, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x + 14.0
		fx -= bw + 6.0
		_back_rect = Rect2(fx, y + 3.0, bw, 17.0)
	y += HEAD + 2.0
	_grid_x = PAD
	_grid_r = size.x - PAD
	if has_side():
		var sy: = y + 3.0
		var gk: Array = ["el", "ty"]
		for gi in TAG_GROUPS.size():
			var grp: Array = TAG_GROUPS[gi]
			_tag_heads.append([str(grp[0]), sy, PAD, SIDE_W])
			sy += SIDE_ROW
			_tag_rects[str(gk[gi]) + ":"] = Rect2(PAD, sy, SIDE_W, SIDE_ROW)
			sy += SIDE_ROW
			for k: String in grp[1]:
				_tag_rects[str(gk[gi]) + ":" + k] = Rect2(PAD, sy, SIDE_W, SIDE_ROW)
				sy += SIDE_ROW
			sy += 6.0
		_grid_x = PAD + SIDE_W + 10.0

		var wx: float = size.x - PAD - WP_W
		var wy: = y + 3.0
		_tag_heads.append(["sf_weapon", wy, wx, WP_W])
		wy += SIDE_ROW
		_tag_rects["wp:"] = Rect2(wx, wy, WP_W, SIDE_ROW)
		wy += SIDE_ROW
		for w: String in Defs.WEAPON_TYPES:
			_tag_rects["wp:" + w] = Rect2(wx, wy, WP_W, SIDE_ROW)
			wy += SIDE_ROW

		if mode == "bag":
			wy += 6.0
			_tag_heads.append(["sf_kind", wy, wx, WP_W])
			wy += SIDE_ROW
			_tag_rects["kd:"] = Rect2(wx, wy, WP_W, SIDE_ROW)
			wy += SIDE_ROW
			for kd: String in KINDS:
				_tag_rects["kd:" + kd] = Rect2(wx, wy, WP_W, SIDE_ROW)
				wy += SIDE_ROW
		elif tag_kd != "":
			tag_kd = ""
		_grid_r = wx - 8.0

		_count_tags()
	elif any_tag():
		tag_el = ""
		tag_ty = ""
		tag_wp = ""
		tag_kd = ""
	var ids: Array = []
	if target.begins_with("aura:"):

		_filter_rects = {}
		var opts: Array = []
		for ak: String in KitData.WYRM_AURA_ORDER:
			opts.append("aopt:" + ak)
		if str(sim.aura_slots()[int(target.split(":")[1])]) != "":
			opts.append("aopt:")

		var ogap: = 26.0
		var per: int = opts.size() if opts.size() * (AOPT + ogap) <= size.x - 24.0 else 4
		for oi in opts.size():
			var row: int = oi / per
			var n_row: int = mini(per, opts.size() - row * per)
			var ax: float = size.x * 0.5 - (n_row * AOPT + (n_row - 1) * ogap) * 0.5 + (oi % per) * (AOPT + ogap)
			_bag_rects[opts[oi]] = Rect2(roundf(ax), y + 14.0 + row * (AOPT + 36.0), AOPT, AOPT)
		_rows_needed = 1
		_bag_rows = 1
		_scroll = 0
		_sb_track = Rect2()
		_sb_thumb = Rect2()
		_sb_up = Rect2()
		_sb_down = Rect2()
		return
	if mode == "bag":
		for it: Dictionary in bag():
			ids.append("shop:" + str(it["sg"]) if it.has("virtual") else "bag:%d" % int(it["id"]))
	else:
		for sid: String in shop():
			ids.append("shop:" + sid)
	_bag_rows = maxi(1, int((size.y - y - 6.0 + BAG_GAP) / (BAG + BAG_GAP)))
	var per_row: int = maxi(1, int((_grid_r - _grid_x + BAG_GAP) / (BAG + BAG_GAP)))
	var rows_needed: int = (ids.size() + per_row - 1) / per_row
	_sb_track = Rect2()
	_sb_thumb = Rect2()
	_sb_up = Rect2()
	_sb_down = Rect2()
	if rows_needed > _bag_rows:

		per_row = maxi(1, int((_grid_r - _grid_x - SB_W - 6.0 + BAG_GAP) / (BAG + BAG_GAP)))
		rows_needed = (ids.size() + per_row - 1) / per_row
		var gh: float = _bag_rows * (BAG + BAG_GAP) - BAG_GAP
		var sx: float = _grid_x + per_row * (BAG + BAG_GAP) - BAG_GAP + 6.0
		_sb_up = Rect2(sx, y, SB_W, SB_W)
		_sb_down = Rect2(sx, y + gh - SB_W, SB_W, SB_W)
		_sb_track = Rect2(sx, y + SB_W + 2.0, SB_W, maxf(8.0, gh - 2.0 * SB_W - 4.0))
	_rows_needed = rows_needed
	_scroll = clampi(_scroll, 0, maxi(0, rows_needed - _bag_rows))
	if _sb_track.size.y > 0.0:
		var max_s: int = maxi(1, rows_needed - _bag_rows)
		var th: float = maxf(18.0, _sb_track.size.y * float(_bag_rows) / float(rows_needed))
		var ty: float = _sb_track.position.y + (_sb_track.size.y - th) * float(_scroll) / float(max_s)
		_sb_thumb = Rect2(_sb_track.position.x, ty, SB_W, th)
	for n in ids.size():
		var row: int = n / per_row - _scroll
		if row < 0 or row >= _bag_rows:
			continue
		_bag_rects[ids[n]] = Rect2(_grid_x + (n % per_row) * (BAG + BAG_GAP), y + row * (BAG + BAG_GAP), BAG, BAG)


func _filter_label(k: String) -> String:
	if k == "mine":
		return L.t("stone_filter_usable")
	if k == "usable":
		return L.t("stone_filter_usable" if target.begins_with("slot:") else "stone_filter_fits")
	return L.t("stone_filter_" + k)



func stone_of(id: String) -> Variant:
	if sim == null or id == "":
		return null
	var p: = id.split(":")
	if p[0] == "slot":
		return sim.stone_at(int(p[1]))
	if p[0] == "sock":
		return sim.gems()[int(p[1])]["s"][int(p[2])]
	if p[0] == "bag":
		return sim.sbag_item(int(p[1]))
	return null


func node_at(p: Vector2) -> String:
	if _aura_help.size.x > 0.0 and _aura_help.grow(3.0).has_point(p):
		return "aurahelp:"
	for ai in _aura_rects.size():
		if (_aura_rects[ai] as Rect2).grow(4.0).has_point(p):
			return "aura:%d" % ai
	for i in _slot_rects.size():
		if (_slot_rects[i] as Rect2).has_point(p):
			return "slot:%d" % i
		for j in _sock_rects[i].size():
			if (_sock_rects[i][j] as Rect2).has_point(p):
				return "sock:%d:%d" % [i, j]
	for nid: String in _bag_rects:
		if (_bag_rects[nid] as Rect2).has_point(p):
			return nid
	for f: String in _filter_rects:
		if (_filter_rects[f] as Rect2).has_point(p):
			return "filter:" + f
	for tk: String in _tag_rects:
		if (_tag_rects[tk] as Rect2).has_point(p):
			return "tag:" + tk
	if _back_rect.has_point(p):
		return "back:"
	return ""


func _scroll_to(v: int) -> void :
	var n: int = clampi(v, 0, maxi(0, _rows_needed - _bag_rows))
	if n != _scroll:
		_scroll = n
		refresh()


func _scroll_input(ev: InputEvent) -> bool:
	if _sb_track.size.y <= 0.0:
		_sb_drag = -1.0
		return false
	if ev is InputEventMouseMotion and _sb_drag >= 0.0:
		var free: float = maxf(1.0, _sb_track.size.y - _sb_thumb.size.y)
		var rel: float = clampf((ev.position.y - _sb_drag - _sb_track.position.y) / free, 0.0, 1.0)
		_scroll_to(roundi(rel * float(maxi(1, _rows_needed - _bag_rows))))
		return true
	if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT:
		if not ev.pressed:
			if _sb_drag >= 0.0:
				_sb_drag = -1.0
				return true
			return false
		if _sb_up.has_point(ev.position):
			_scroll_to(_scroll - 1)
			return true
		if _sb_down.has_point(ev.position):
			_scroll_to(_scroll + 1)
			return true
		if _sb_thumb.has_point(ev.position):
			_sb_drag = ev.position.y - _sb_thumb.position.y
			return true
		if _sb_track.has_point(ev.position):
			_scroll_to(_scroll + (_bag_rows if ev.position.y > _sb_thumb.position.y else - _bag_rows))
			return true
	return false


func _draw_scrollbar() -> void :
	if _sb_track.size.y <= 0.0:
		return
	var hov_up: bool = _sb_up.has_point(get_local_mouse_position())
	var hov_dn: bool = _sb_down.has_point(get_local_mouse_position())
	draw_style_box(UITheme.box(Color(0, 0, 0, 0.35), Color(UITheme.BORDER, 0.6), 1, 3), _sb_track)
	var tc: Color = UITheme.GOLD if _sb_drag >= 0.0 or _sb_thumb.has_point(get_local_mouse_position()) else Color(UITheme.GOLD, 0.6)
	draw_style_box(UITheme.box(Color(tc, 0.35), tc, 1, 3), _sb_thumb.grow_individual(-2.0, -1.0, -2.0, -1.0))
	for k in 2:
		var r: Rect2 = _sb_up if k == 0 else _sb_down
		var on: bool = (_scroll > 0) if k == 0 else (_scroll < _rows_needed - _bag_rows)
		var hov: bool = hov_up if k == 0 else hov_dn
		draw_style_box(UITheme.box(UITheme.BG_SLOT.lightened(0.08 if hov and on else 0.0), Color(UITheme.BORDER_HI if on else UITheme.BORDER, 0.9), 1, 3), r)
		var c: Vector2 = r.get_center()
		var d: float = 4.0
		var pts: = PackedVector2Array([c + Vector2( - d, d * 0.5), c + Vector2(d, d * 0.5), c + Vector2(0, - d * 0.6)]) if k == 0\
		else PackedVector2Array([c + Vector2( - d, - d * 0.5), c + Vector2(d, - d * 0.5), c + Vector2(0, d * 0.6)])
		UITheme.poly(self, pts, UITheme.GOLD if on else Color(UITheme.TEXT_DIM, 0.4))


func _gui_input(ev: InputEvent) -> void :
	if sim == null:
		return
	if _scroll_input(ev):
		queue_redraw()
		accept_event()
		return
	if ev is InputEventMouseMotion:
		var h: = node_at(ev.position)
		if h != _hover:
			_hover = h
			mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if h != "" else Control.CURSOR_ARROW
			node_hovered.emit(h if not (h.begins_with("filter:") or h.begins_with("back:") or h.begins_with("tag:")) else "")
			queue_redraw()
	elif ev is InputEventMouseButton and ev.pressed:
		if ev.button_index == MOUSE_BUTTON_WHEEL_DOWN or ev.button_index == MOUSE_BUTTON_WHEEL_UP:
			if ev.position.y >= _bag_top:
				_scroll += 1 if ev.button_index == MOUSE_BUTTON_WHEEL_DOWN else -1
				refresh()
				accept_event()
			return
		var id: = node_at(ev.position)
		if id == "":
			return
		if id.begins_with("filter:"):
			if mode == "bag":
				filter = id.substr(7)
			else:
				shop_filter = id.substr(7)
			_scroll = 0
			refresh()
			accept_event()
			return
		if id.begins_with("tag:"):
			var tp: PackedStringArray = id.substr(4).split(":")
			match tp[0]:
				"el":
					tag_el = tp[1]
				"ty":
					tag_ty = tp[1]
				"wp":
					tag_wp = tp[1]
				"kd":
					tag_kd = tp[1]
			_scroll = 0
			refresh()
			accept_event()
			return
		if id == "back:":
			selected = ""
			open_shop("")
			node_clicked.emit("back:", false)
			accept_event()
			return
		if ev.button_index == MOUSE_BUTTON_RIGHT:
			node_right.emit(id)
			accept_event()
		elif ev.button_index == MOUSE_BUTTON_LEFT:
			node_clicked.emit(id, ev.double_click)
			accept_event()


func _tile(r: Rect2, id: String, state: String, rar: int = -1) -> void :

	var bg: = UITheme.BG
	if state in ["empty", "closed", "shop_off"]:
		bg = Color(UITheme.BG, 0.55)
	if id != "" and id == _hover:
		bg = bg.lightened(0.12)
	draw_rect(r, bg)
	var border: = Color(WB_BORDER if sim != null and sim.is_wyrm() else UITheme.BORDER, 0.5 if not (sim != null and sim.is_wyrm()) else 0.9)
	match state:
		"on":
			border = UITheme.GOLD
		"off", "unfit":
			border = UITheme.BAD
		"bag", "shop":
			border = UITheme.BORDER_HI
		"owned":
			border = Color(UITheme.GREEN, 0.75)
	if rar >= 0 and state == "bag":
		border = UITheme.RARITY[clampi(rar, 0, UITheme.RARITY.size() - 1)]
	draw_rect(r, border, false, 2.0 if state == "on" else 1.0)
	if id != "" and (id == selected or id == target):
		draw_rect(r.grow(2.0), UITheme.TEXT, false, 1.0)


func _head(y: float, text: String, note: String) -> void :
	var ft: = UITheme.font_title
	var tw: = ft.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
	UITheme.draw_fit(self, ft, Vector2(PAD, y + 16), text, HORIZONTAL_ALIGNMENT_LEFT, size.x * 0.55, 13, UITheme.GOLD)
	tw = minf(tw, size.x * 0.55)
	var nw: = UITheme.font_body.get_string_size(note, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
	if note != "":
		UITheme.draw_fit(self, UITheme.font_body, Vector2(size.x - PAD - nw, y + 15), note, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, UITheme.TEXT_DIM)
	var x1: float = size.x - PAD - nw - (8.0 if note != "" else 0.0)
	if x1 > PAD + tw + 16.0:
		draw_line(Vector2(PAD + tw + 8, y + 11), Vector2(x1, y + 11), Color(UITheme.BORDER_HI, 0.4), 1.0)


func _chip(r: Rect2, text: String, on: bool) -> void :
	draw_style_box(UITheme.box(Color(UITheme.GOLD, 0.16) if on else Color(UITheme.BG, 0.7), UITheme.GOLD if on else UITheme.BORDER, 1, 3), r)
	UITheme.draw_fit(self, UITheme.font_body, r.position + Vector2(7, 13), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, UITheme.TEXT if on else UITheme.TEXT_DIM)


func _draw() -> void :
	var wyrm: bool = sim != null and sim.is_wyrm()
	draw_style_box(UITheme.box(WB_BG if wyrm else UITheme.BG_SLOT, WB_BORDER if wyrm else UITheme.BORDER, 1, 4), Rect2(Vector2.ZERO, size))
	if wyrm:

		var gy: float = _aura_top + AURA_ROW * 0.5
		for k in 6:
			var hh2: float = AURA_ROW * (1.0 - k * 0.14)
			draw_rect(Rect2(2.0, gy - hh2 * 0.5, size.x - 4.0, hh2), Color(0.55, 0.12, 0.04, 0.025))
	if sim == null:
		return
	var f: = UITheme.font_body
	var slots: Array = sim.ability_slots()
	var g: Array = sim.gems()
	_head(8.0, L.t("stone_bar").to_upper(), L.t("stone_cast_order"))
	for i in _slot_rects.size():
		var r: Rect2 = _slot_rects[i]
		var gem: Variant = g[i]["g"]
		var sid: = "slot:%d" % i
		var open: bool = sim.slot_open(i)
		var kind: String = Defs.SLOT_KINDS[i]
		var num: = "%d · %s" % [i + 1, L.t("stone_slot_main") if kind == "basic" else L.t("abk_" + kind)]
		var nw: = f.get_string_size(num, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		UITheme.draw_fit(self, f, Vector2(r.position.x + (TILE - nw) * 0.5, r.position.y - 4.0), num, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, 
			UITheme.GOLD if kind == "basic" else UITheme.TEXT_DIM)
		var picked: Variant = stone_of(selected) if selected.begins_with("bag:") else null
		if open and picked != null and Defs.ABILITIES.has(str(picked["sg"])) and str(Defs.ABILITIES[str(picked["sg"])]["kind"]) == kind:
			draw_rect(r.grow(4.0), Color(UITheme.GOLD, 0.7), false, 1.0)
		if not open:
			_tile(r, sid, "closed")
		elif gem == null:
			_tile(r, sid, "empty")
			UITheme.draw_fit(self, UITheme.font_bold, Vector2(r.position.x + TILE * 0.5 - 6.0, r.position.y + TILE * 0.5 + 8.0), "+", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(UITheme.TEXT_DIM, 0.5))
		else:
			_tile(r, sid, "on" if str(slots[i]) != "" else "off")

		var xr: = Rect2(r.position.x, r.end.y + 4.0, TILE, XP_H)
		draw_rect(xr, Color(0, 0, 0, 0.55))
		if gem != null:
			var gl: int = int(gem["gl"])
			var maxed: bool = gl >= Defs.MAX_ABILITY_LEVEL
			var frac: float = 1.0 if maxed else clampf(float(gem.get("gx", 0)) / float(maxi(1, Defs.ability_xp_need(gl))), 0.0, 1.0)
			var col: = UITheme.GREEN if maxed else UITheme.XP
			if str(slots[i]) == "" and not maxed:
				col = Color(col.darkened(0.35), 0.8)
			draw_rect(Rect2(xr.position, Vector2(roundf(xr.size.x * frac), xr.size.y)), col)
		draw_rect(xr, Color(UITheme.BORDER, 0.9 if gem != null else 0.4), false, 1.0)

		var socks_open: int = Sim.stone_sockets(int(gem["gl"])) if gem != null and open else 0
		for j in _sock_rects[i].size():
			var sr: Rect2 = _sock_rects[i][j]
			var sup: Variant = g[i]["s"][j]
			var kid: = "sock:%d:%d" % [i, j]
			if j >= socks_open:
				_tile(sr, kid, "closed")
			elif sup == null:
				_tile(sr, kid, "empty")
			elif gem != null and not Sim.support_fits(str(sup["sg"]), str(gem["sg"])):
				_tile(sr, kid, "unfit")
			else:
				_tile(sr, kid, "on")

	if mode == "bag":
		var n_sup: = 0
		for bs: Dictionary in sim.stone_bag():
			if Items.is_support(bs):
				n_sup += 1
		var n_sk: int = SkillData.ORDER.size()
		if sim.is_wyrm() or SkillData.EXCLUSIVE.size() > 0:
			n_sk = 0
			for sk_id: String in SkillData.ORDER:
				if SkillData.cls_ok(sk_id, str(sim.st["hero"]["cls"])):
					n_sk += 1
		_head(_bag_top, L.t("stone_bag").to_upper() + "  " + L.t("stone_bag_count", [n_sk, n_sup]), "")
	else:
		var p: = target.split(":")
		var title: = ""
		if p[0] == "aura":
			title = L.t("aura_pick", [int(p[1]) + 1])
		elif p[0] == "slot":
			var k: String = Defs.SLOT_KINDS[int(p[1])]
			title = L.t("stone_shop_slot", [int(p[1]) + 1, L.t("stone_slot_main") if k == "basic" else L.t("abk_" + k)])
		else:
			var host: Variant = sim.stone_at(int(p[1]))
			title = L.t("stone_shop_sup", [L.stone_name(str(host["sg"])) if host != null else "-"])
		_head(_bag_top, title.to_upper(), "")
		_chip(_back_rect, L.t("stone_to_bag"), false)
	for fk: String in _filter_rects:
		_chip(_filter_rects[fk], _filter_label(fk), fk == (filter if mode == "bag" else shop_filter))
	if _bag_rects.is_empty():
		var empty_key: = "stone_bag_none" if mode == "bag" else "stone_shop_none"
		draw_multiline_string(f, Vector2(_grid_x, _bag_top + HEAD + 22.0), L.t(empty_key if not any_tag() else "sf_none"), HORIZONTAL_ALIGNMENT_LEFT, size.x - _grid_x - PAD, 12, -1, UITheme.TEXT_DIM)
	if has_side():
		_draw_side()
	_draw_scrollbar()
	if sim.is_wyrm():
		_draw_auras()
	for nid: String in _bag_rects:
		if nid.begins_with("aopt:"):
			_draw_aura_opt(nid)
		elif nid.begins_with("bag:"):
			var it: Variant = stone_of(nid)
			_tile(_bag_rects[nid], nid, "bag", int(it["rar"]) if it != null else -1)
		else:
			var ssid: String = nid.substr(5)
			var ok: bool = _shop_usable(ssid)
			var own: bool = sim.stone_slot_of(ssid) >= 0 if not SkillData.SUPPORTS.has(ssid) else sim.stone_get_error(ssid) == "stone_owned"
			_tile(_bag_rects[nid], nid, ("owned" if own else "shop") if ok else "shop_off")



func _draw_side() -> void :
	var f: = UITheme.font_body

	for side in ["left", "right"]:
		var top: = INF
		var bot: = - INF
		var bx: = 0.0
		var bw: = 0.0
		for tk: String in _tag_rects:
			var is_r: bool = tk.begins_with("wp:") or tk.begins_with("kd:")
			if is_r != (side == "right"):
				continue
			var rr: Rect2 = _tag_rects[tk]
			top = minf(top, rr.position.y)
			bot = maxf(bot, rr.end.y)
			bx = rr.position.x
			bw = rr.size.x
		for hd: Array in _tag_heads:
			if (float(hd[2]) > PAD + 1.0) == (side == "right"):
				top = minf(top, float(hd[1]))
		if top < bot:
			draw_style_box(UITheme.box(Color(0, 0, 0, 0.22), Color(UITheme.BORDER, 0.55), 1, 3), Rect2(bx, top - 3, bw, bot - top + 7))
	for hd: Array in _tag_heads:
		var hy: float = float(hd[1])
		var hx: float = float(hd[2])
		var hw: float = float(hd[3])
		UITheme.draw_fit(self, UITheme.font_title, Vector2(hx + 8, hy + 12), L.t(str(hd[0])).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, hw - 12, 10, UITheme.GOLD.darkened(0.15))
		draw_line(Vector2(hx + 6, hy + SIDE_ROW - 1), Vector2(hx + hw - 6, hy + SIDE_ROW - 1), Color(UITheme.BORDER_HI, 0.25), 1.0)
	for tk: String in _tag_rects:
		var r: Rect2 = _tag_rects[tk]
		var tp: PackedStringArray = tk.split(":")
		var grp: String = tp[0]
		var val: String = tp[1]
		var on: bool = val == str(cur_tags()[GROUPS.find(grp)])
		var hov: bool = ("tag:" + tk) == _hover
		var n: int = int(_counts.get(tk, 0))
		if on:
			draw_rect(r, Color(UITheme.GOLD, 0.15))
			draw_rect(Rect2(r.position, Vector2(2, r.size.y)), UITheme.GOLD)
		elif hov:
			draw_rect(r, Color(1, 1, 1, 0.05))
		var tx: float = r.position.x + 8.0
		if TAG_COL.has(val):
			var c: = Vector2(tx + 3.0, r.position.y + 8.0)
			UITheme.poly(self, PackedVector2Array([c + Vector2(0, -3.5), c + Vector2(3.5, 0), c + Vector2(0, 3.5), c + Vector2(-3.5, 0)]), 
				Color(TAG_COL[val], 1.0 if n > 0 else 0.4))
			tx += 11.0
		var label: String = L.t("sf_all") if val == "" else (L.t("dt_" + val) if TAG_COL.has(val) else (L.t("w_" + val) if grp == "wp" else (L.t("abk_" + val) if grp == "kd" else L.t("prop_" + val))))
		var col: Color = UITheme.GOLD if on else (UITheme.TEXT if n > 0 else Color(UITheme.TEXT_DIM, 0.55))
		UITheme.draw_fit(self, f, Vector2(tx, r.position.y + 12), label, HORIZONTAL_ALIGNMENT_LEFT, r.end.x - tx - 22, 11, col)
		var ns: = str(n)
		var nw: = f.get_string_size(ns, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
		UITheme.draw_fit(self, f, Vector2(r.end.x - 6 - nw, r.position.y + 12), ns, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(UITheme.TEXT_DIM, 0.8 if n > 0 else 0.4))



func owned_level(sid: String) -> int:
	if sim == null or not Defs.ABILITIES.has(sid):
		return 0
	var best: = 0
	for b: Dictionary in sim.stone_bag():
		if str(b["sg"]) == sid:
			best = maxi(best, int(b.get("gl", 1)))
	for place: Dictionary in sim.gems():
		if place["g"] != null and str(place["g"]["sg"]) == sid:
			best = maxi(best, int(place["g"].get("gl", 1)))
	return best


func _shop_usable(sid: String) -> bool:
	if Defs.ABILITIES.has(sid):
		return sim.stone_usable_error(sid) == ""
	var p: = target.split(":")
	var host: Variant = sim.stone_at(int(p[1])) if p.size() > 1 else null
	return host != null and Sim.support_fits(sid, str(host["sg"])) and sim.support_owned(sid)



func _badge(r: Rect2, text: String, col: Color, fsize: int = 12) -> void :
	var fb: = UITheme.font_bold
	var ts: = fb.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, fsize)
	var at: = Vector2(r.end.x - ts.x - 3.0, r.end.y - 4.0)
	UITheme.draw_fit_outline(_icons, fb, at, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fsize, 4, Color(0, 0, 0, 0.92))
	UITheme.draw_fit(_icons, fb, at, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fsize, col)



func _stone_icon(r: Rect2, sg: String, gq: int, dim: bool) -> void :
	var inset: float = roundf(r.size.x * 0.12)
	var ir: = Rect2((r.position + Vector2(inset, inset)).round(), (r.size - Vector2(inset, inset) * 2.0).round())
	var m: = Color(0.42, 0.4, 0.38, 0.85) if dim else Color.WHITE
	_icons.draw_texture_rect(Art.tex("icons/k/" + Art.stone_icon(sg)), ir, false, m)
	if SkillData.SUPPORTS.has(sg):
		_icons.draw_arc(r.get_center(), r.size.x * 0.5 - 2.0, 0.0, TAU, 28, Color(UITheme.GOLD, 0.55), 1.0)
	if gq > 0:
		_icons.draw_rect(r.grow(-1.0), Color(UITheme.GOLD, 0.65), false, 1.0)



func _lock_icon(r: Rect2) -> void :
	var c: = r.position + Vector2(8, 9)
	_icons.draw_arc(c + Vector2(0, -2), 3.0, PI, TAU, 10, UITheme.GOLD, 1.5)
	_icons.draw_rect(Rect2(c + Vector2(-4, -1), Vector2(8, 6)), UITheme.GOLD)



func _tick(r: Rect2) -> void :
	var o: = r.position + Vector2(5, r.size.y - 9)
	_icons.draw_polyline(PackedVector2Array([o, o + Vector2(3, 3), o + Vector2(9, -4)]), Color(0, 0, 0, 0.9), 4.0)
	_icons.draw_polyline(PackedVector2Array([o, o + Vector2(3, 3), o + Vector2(9, -4)]), UITheme.GREEN, 2.0)


func _draw_icons() -> void :
	if sim == null:
		return
	var slots: Array = sim.ability_slots()
	var g: Array = sim.gems()
	for i in _slot_rects.size():
		var gem: Variant = g[i]["g"]
		var r: Rect2 = _slot_rects[i]
		if not sim.slot_open(i):
			var t: = L.t("lvl_short", [int(Defs.STONE_SLOT_LVL[i])])
			var fb: = UITheme.font_bold
			var tw: = fb.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
			UITheme.draw_fit(_icons, fb, Vector2(r.position.x + (TILE - tw) * 0.5, r.position.y + TILE * 0.5 + 5.0), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("e58f86"))
			continue
		if gem != null:
			_stone_icon(r, str(gem["sg"]), int(gem.get("gq", 0)), str(slots[i]) == "")
			var gl: int = int(gem["gl"])
			_badge(r, str(gl), UITheme.GREEN if gl >= Defs.MAX_ABILITY_LEVEL else UITheme.TEXT)
		var open: int = Sim.stone_sockets(int(gem["gl"])) if gem != null else 0
		for j in _sock_rects[i].size():
			var sr: Rect2 = _sock_rects[i][j]
			var sup: Variant = g[i]["s"][j]
			if j >= open and gem == null:
				pass
			elif j >= open:
				var need: = str(int(Defs.STONE_SOCKET_AT[j]))
				var fbd: = UITheme.font_body
				var tw2: = fbd.get_string_size(need, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
				UITheme.draw_fit(_icons, fbd, Vector2(sr.position.x + (SOCK - tw2) * 0.5, sr.position.y + 15.0), need, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(UITheme.TEXT_DIM, 0.7))
			elif sup != null:
				_stone_icon(sr, str(sup["sg"]), int(sup.get("gq", 0)), gem == null or not Sim.support_fits(str(sup["sg"]), str(gem["sg"])))
			else:
				var c: = sr.get_center()
				var d: = 4.0
				UITheme.poly(_icons, PackedVector2Array([c + Vector2(0, - d), c + Vector2(d, 0), c + Vector2(0, d), c + Vector2( - d, 0)]), Color(UITheme.GOLD, 0.55))
	for ai in _aura_rects.size():
		var ak: String = str(sim.aura_slots()[ai])
		if ak != "" and sim.aura_slot_open(ai):
			var ar: Rect2 = _aura_rects[ai]
			_round_icon(_icons, ar.get_center(), AURA_D * 0.5 - 6.0, "icons/k/" + str(KitData.WYRM_AURAS[ak]["icon"]), 
				Color.WHITE if sim.aura_unlocked(ak) else Color(0.4, 0.4, 0.4, 0.8))
	for nid: String in _bag_rects:
		var r: Rect2 = _bag_rects[nid]
		if nid.begins_with("aopt:"):
			var ok2: String = nid.substr(5)
			if ok2 != "":
				_round_icon(_icons, r.get_center(), r.size.x * 0.5 - 7.0, "icons/k/" + str(KitData.WYRM_AURAS[ok2]["icon"]), 
					Color.WHITE if sim.aura_unlocked(ok2) else Color(0.35, 0.35, 0.35, 0.8))
			continue
		if nid.begins_with("bag:"):
			var it: Variant = stone_of(nid)
			if it == null:
				continue
			var dim: = false
			if Defs.ABILITIES.has(str(it["sg"])):
				dim = not sim.weapon_fits(str(it["sg"])) or int(sim.st["hero"]["lvl"]) < int(Defs.ABILITIES[str(it["sg"])]["lvl"])
			_stone_icon(r, str(it["sg"]), int(it.get("gq", 0)), dim)
			if not Items.is_support(it):
				_badge(r, str(int(it["gl"])), UITheme.TEXT, 11)
			if it.get("lock", false):
				_lock_icon(r)
		else:
			var ssid: String = nid.substr(5)
			_stone_icon(r, ssid, 0, not _shop_usable(ssid))

			var own_gl: int = owned_level(ssid)
			if own_gl > 0:
				_badge(r, str(own_gl), UITheme.GREEN if own_gl >= Defs.MAX_ABILITY_LEVEL else UITheme.TEXT, 11)
			if SkillData.SUPPORTS.has(ssid) and sim.stone_get_error(ssid) == "stone_owned":
				_tick(r)
			elif not SkillData.SUPPORTS.has(ssid) and sim.stone_slot_of(ssid) >= 0:
				_tick(r)
			elif SkillData.SUPPORTS.has(ssid):
				_lock_icon(r)





static func _round_icon(ci: CanvasItem, c: Vector2, rad: float, path: String, mod: Color) -> void :
	var pts: = PackedVector2Array()
	var uvs: = PackedVector2Array()
	for k in 40:
		var a: float = TAU * k / 40.0
		var d: = Vector2(cos(a), sin(a))
		pts.append(c + d * rad)
		uvs.append(Vector2(0.5, 0.5) + d * 0.47)
	UITheme.poly(ci, pts, mod, uvs, Art.tex(path))


func _ring(c: Vector2, rad: float, col: Color, w: float) -> void :
	draw_arc(c, rad, 0.0, TAU, 56, col, w, true)


func _draw_auras() -> void :
	var ft: = UITheme.font_title
	var f: = UITheme.font_body
	var now: float = Time.get_ticks_msec() / 1000.0

	var lbl: String = L.t("aura_bar").to_upper()
	var lw: float = ft.get_string_size(lbl, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
	var ty: float = _aura_top + 17.0
	UITheme.draw_fit(self, ft, Vector2(size.x * 0.5 - lw * 0.5, ty), lbl, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("f0a060"))
	for sd in [-1.0, 1.0]:
		var x0: float = size.x * 0.5 + sd * (lw * 0.5 + (40.0 if sd > 0.0 else 10.0))
		var x1: float = size.x * 0.5 + sd * (size.x * 0.5 - PAD - 6.0)
		draw_line(Vector2(x0, ty - 5.0), Vector2(x1, ty - 5.0), Color(WB_EDGE, 0.35), 1.0)
		var dm: = Vector2(x1, ty - 5.0)
		UITheme.poly(self, PackedVector2Array([dm + Vector2(0, -3), dm + Vector2(3, 0), dm + Vector2(0, 3), dm + Vector2(-3, 0)]), Color(WB_EDGE, 0.6))
	var hc: Vector2 = _aura_help.get_center()
	var hov_h: bool = _hover == "aurahelp:"

	var pulse: float = 0.5 + 0.5 * sin(now * 2.2)
	for k in 4:
		var gr: float = 13.0 + k * 2.2 + (pulse * 1.5 if not hov_h else 2.5)
		UITheme.poly(self, _diamond(hc, gr), Color(1.0, 0.45, 0.15, (0.05 + (0.05 if hov_h else 0.025 * pulse)) * (4 - k) / 4.0))
	UITheme.poly(self, _diamond(hc, 11.5), Color(0.06, 0.02, 0.01, 0.95))
	UITheme.poly(self, _diamond(hc, 10.0), Color("5a160c") if not hov_h else Color("7a2210"))
	UITheme.poly(self, _diamond(hc + Vector2(0, -2.0), 6.5), Color(1.0, 0.55, 0.3, 0.16))
	var dcol: Color = Color("e8a05a") if not hov_h else Color("ffd08a")
	var dpts: PackedVector2Array = _diamond(hc, 10.5)
	dpts.append(dpts[0])
	draw_polyline(dpts, dcol, 1.4, true)
	var ic: Color = Color("fff0d0")
	draw_line(hc + Vector2(0, -5.0), hc + Vector2(0, 1.2), ic, 2.2, true)
	draw_circle(hc + Vector2(0, 4.2), 1.3, ic)
	var list: Array = sim.aura_list()
	var cur: String = sim.aura_cur()
	var slots: Array = sim.aura_slots()

	for i in _aura_rects.size() - 1:
		var r0: Rect2 = _aura_rects[i]
		var r1: Rect2 = _aura_rects[i + 1]
		var a0: = Vector2(r0.end.x + 6.0, r0.get_center().y)
		var a1: = Vector2(r1.position.x - 6.0, r1.get_center().y)
		var k0: String = str(slots[i]) if i < slots.size() else ""
		var k1: String = str(slots[i + 1]) if i + 1 < slots.size() else ""
		var on: bool = k0 in list and k1 in list and list.size() > 1
		var lc: Color = Color(AURA_COL.get(k0, WB_EDGE), 0.75) if on else Color(WB_BORDER, 0.9)
		draw_line(a0, a1, lc, 2.0 if on else 1.0, true)
		var mid: Vector2 = (a0 + a1) * 0.5
		if on:

			var tpos: float = fposmod(now * 0.6 + i * 0.3, 1.0)
			draw_circle(a0.lerp(a1, tpos), 2.5, Color(AURA_COL.get(k0, WB_EDGE).lightened(0.3), 0.9))
		var d: float = 5.0
		UITheme.poly(self, PackedVector2Array([mid + Vector2( - d, 0), mid + Vector2(0, - d), mid + Vector2(d, 0), mid + Vector2(0, d)]), lc)
	for i in _aura_rects.size():
		var r: Rect2 = _aura_rects[i]
		var c: Vector2 = r.get_center()
		var rad: float = AURA_D * 0.5
		var open: bool = sim.aura_slot_open(i)
		var ak: String = str(slots[i]) if i < slots.size() else ""
		var col: Color = AURA_COL.get(ak, WB_EDGE)
		var hov: bool = _hover == "aura:%d" % i or "aura:%d" % i == target
		var live: bool = open and ak != "" and ak == cur
		if live:
			var pul: float = 0.5 + 0.5 * sin(now * 2.6)
			for k in 5:
				draw_circle(c, rad + 12.0 - k * 2.6, Color(col, 0.035 + 0.03 * k + 0.04 * pul))

		draw_circle(c, rad + 3.0, Color(0, 0, 0, 0.55))
		draw_circle(c, rad - 1.0, Color(0.09, 0.035, 0.03, 1.0) if open else Color(0.05, 0.03, 0.03, 1.0))

		var frame: Color = Color("e0a060") if open else Color("5a3a30")
		if ak != "" and open:
			frame = frame.lerp(col, 0.45)
		if hov and open:
			frame = frame.lightened(0.25)
		_ring(c, rad + 1.0, Color(frame, 0.95), 2.5)
		_ring(c, rad - 3.0, Color(0, 0, 0, 0.6), 1.5)
		_ring(c, rad + 4.5, Color(frame, 0.3), 1.0)
		for k in 4:
			var a: float = PI * 0.25 + k * PI * 0.5
			var p: Vector2 = c + Vector2(cos(a), sin(a)) * (rad + 1.0)
			var dd: = 3.5
			UITheme.poly(self, PackedVector2Array([p + Vector2( - dd, 0), p + Vector2(0, - dd), p + Vector2(dd, 0), p + Vector2(0, dd)]), frame)

		if live and sim.aura_left() >= 0:
			var frac: float = clampf(float(sim.aura_left()) / float(maxi(1, sim.aura_ms())), 0.0, 1.0)
			draw_arc(c, rad + 7.5, - PI * 0.5, - PI * 0.5 + TAU * frac, 48, Color(col.lightened(0.3), 0.95), 2.5, true)
		if not open:

			var lc2: = c + Vector2(0, -4)
			draw_arc(lc2 + Vector2(0, -3), 4.0, PI, TAU, 12, Color("a06a50"), 2.0)
			draw_rect(Rect2(lc2 + Vector2(-5.5, -2), Vector2(11, 8)), Color("a06a50"))
			var t: String = L.t("lvl_short", [KitData.WYRM_AURA_SLOT_LVL[i]])
			var tw: float = UITheme.font_bold.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
			UITheme.draw_fit(self, UITheme.font_bold, c + Vector2( - tw * 0.5, 17.0), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("e58f86"))
		elif ak == "":

			var fa: float = 0.45 if not hov else 0.95
			var fl_t: float = sin(now * 5.0) * (0.08 if hov else 0.03)
			for layer in 2:

				var r0: float = 8.0 if layer == 0 else 4.5
				var base: Vector2 = c + Vector2(0, 7.0 if layer == 0 else 8.5)
				var tip: Vector2 = base + Vector2(fl_t * 30.0, - r0 * 2.9)
				var fl: = PackedVector2Array()
				for k in 21:
					var ang: float = deg_to_rad(-35.0 + 250.0 * k / 20.0)
					fl.append(base + Vector2(cos(ang), sin(ang)) * r0)
				for k in range(1, 8):
					var u: float = k / 8.0
					var from: Vector2 = base + Vector2(cos(deg_to_rad(215.0)), sin(deg_to_rad(215.0))) * r0
					var ctrl: Vector2 = base + Vector2( - r0 * 0.9, - r0 * 1.6)
					fl.append(from.lerp(ctrl, u).lerp(ctrl.lerp(tip, u), u))
				fl.append(tip)
				for k in range(1, 8):
					var u2: float = k / 8.0
					var ctrl2: Vector2 = base + Vector2(r0 * 1.1, - r0 * 1.3)
					var to: Vector2 = base + Vector2(cos(deg_to_rad(-35.0)), sin(deg_to_rad(-35.0))) * r0
					fl.append(tip.lerp(ctrl2, u2).lerp(ctrl2.lerp(to, u2), u2))
				var lcol: Color = Color(WB_EDGE, fa * 0.85) if layer == 0 else Color(1.0, 0.85, 0.55, fa)
				UITheme.poly(self, fl, lcol)

		var nm: String = L.x(str(KitData.WYRM_AURAS[ak]["name"])) if ak != "" else (L.t("aura_choose") if open else L.t("aura_slot_n", [i + 1]))
		var nw: float = f.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		UITheme.draw_fit(self, f, Vector2(c.x - minf(nw, 120.0) * 0.5, r.end.y + 19.0), nm, HORIZONTAL_ALIGNMENT_LEFT, 120.0, 11, 
			col if ak != "" and open else Color("b08a70", 0.85 if open else 0.5))


func _draw_aura_opt(nid: String) -> void :
	var r: Rect2 = _bag_rects[nid]
	var c: Vector2 = r.get_center()
	var rad: float = r.size.x * 0.5
	var ak: String = nid.substr(5)
	var hov: bool = _hover == nid
	var f: = UITheme.font_body
	if ak == "":
		draw_circle(c, rad - 1.0, Color(0.09, 0.035, 0.03, 1.0))
		_ring(c, rad, Color(UITheme.BAD, 0.6 if not hov else 1.0), 2.0)
		draw_line(c + Vector2(-9, -9), c + Vector2(9, 9), Color(UITheme.BAD, 0.8), 2.5)
		draw_line(c + Vector2(9, -9), c + Vector2(-9, 9), Color(UITheme.BAD, 0.8), 2.5)
		var rt: String = L.t("aura_clear")
		UITheme.draw_fit(self, f, Vector2(c.x - f.get_string_size(rt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x * 0.5, r.end.y + 16.0), rt, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, UITheme.TEXT_DIM)
		return
	var col: Color = AURA_COL[ak]
	var ok: bool = sim.aura_unlocked(ak)
	var placed: bool = ak in sim.aura_slots()
	if hov and ok:
		for k in 5:
			draw_circle(c, rad + 12.0 - k * 2.6, Color(col, 0.05 + 0.035 * k))
	draw_circle(c, rad + 3.0, Color(0, 0, 0, 0.55))
	draw_circle(c, rad - 1.0, Color(0.09, 0.035, 0.03, 1.0))
	var frame: Color = Color("e0a060").lerp(col, 0.45) if ok else Color("5a3a30")
	_ring(c, rad + 1.0, frame.lightened(0.2) if hov else frame, 2.5 if placed else 2.0)
	_ring(c, rad - 3.0, Color(0, 0, 0, 0.6), 1.5)
	var nm: String = L.x(str(KitData.WYRM_AURAS[ak]["name"]))
	var lw: float = AOPT + 22.0
	var nw: float = minf(lw, UITheme.font_bold.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x)
	UITheme.draw_fit(self, UITheme.font_bold, Vector2(c.x - nw * 0.5, r.end.y + 16.0), nm, HORIZONTAL_ALIGNMENT_LEFT, lw, 12, col if ok else UITheme.TEXT_DIM)
	var sub: String = L.t("lvl_short", [int(KitData.WYRM_AURAS[ak]["lvl"])]) if not ok else (L.t("aura_in_slot") if placed else "")
	if sub != "":
		var sw: float = minf(AOPT + 22.0, f.get_string_size(sub, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x)
		UITheme.draw_fit(self, f, Vector2(c.x - sw * 0.5, r.end.y + 29.0), sub, HORIZONTAL_ALIGNMENT_LEFT, AOPT + 22.0, 10, Color("e58f86") if not ok else Color(UITheme.GREEN, 0.9))


static func _diamond(c: Vector2, r: float) -> PackedVector2Array:
	return PackedVector2Array([c + Vector2(0, - r), c + Vector2(r, 0), c + Vector2(0, r), c + Vector2( - r, 0)])
