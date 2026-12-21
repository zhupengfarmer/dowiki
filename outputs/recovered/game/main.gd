extends Control









const WORLD_H: = 232
const STRIP_H: = WORLD_H + Hud.DOCK_H
const MIN_W: = 900
const AUTOSAVE_SEC: = 30.0

var sim: Sim
var chars: Array = Defs.empty_slots()


var acct: Dictionary = Account.empty()
var market: Market
var _sync_in: = 3.0
var _merged: = false
var cur: = -1
var _last_cur: = -1
var _away: = 0
const FPS: = 60
var settings: = {"scale": 1.0, "width": 1280, "vol": 50, "ui_vol": 100, "drums": 60, "music_menu": true, "music_game": true, "combat": true, "shake": true, "names": false, "anim": true, "ontop": true}
var sfx: Sfx
var strip: Control
var world: World
var hud: Hud
var menu: MenuPanel
var _acc: = 0.0
var _anchor: = Vector2i(-1, -1)
var _dragging: = false
var _win_pos: = Vector2i(-2000000, 0)
var _drag_off: = Vector2i.ZERO
var _save_in: = AUTOSAVE_SEC
var clog: = CombatLog.new()
var _deaths_saved: = 0
var title: MainMenu
var _save_path: = SaveGame.PATH
var _shot_path: = ""
var _tip_win: Window
var _strip_rect: = Rect2i()
var _strip_off: = Vector2i.ZERO
var _lay_sig: = ""
var _win_lp: = {}
var _shot_in: = -1.0
var _demo_done: = false
var tut: Tutorial
var _tut_checked: = false
var _tut_sim: Object = null
var _hold: = false
var _burst_n: = 0
var _dev: = {}
var _dev_override: = {}
var itch: = false
var _args: = {}
var net: NetClient
var _line: NetHttp
var _srv: RefCounted
var _srv_http: RefCounted
var _srv_steam: RefCounted
var steam: SteamSession
var _srv_tick: = 0.0
var _net_user: = ""
var _net_note: Label
var _stall_t: = 0.0
var _entering: = false
const SETTINGS_PATH: = "user://settings.json"

const GUEST_KEY_PATH: = "user://playtest_key.txt"
const NO_RETRY: = ["banned", "family_shared", "client_outdated", "steam_missing", "steam_no_app", "terms_version"]


func _enter_tree() -> void :

	get_tree().node_added.connect(UITheme.on_node_added)


func _ready() -> void :

	get_tree().node_added.connect( func(n: Node) -> void :
		if n is BaseButton:
			( func() -> void :
				if is_instance_valid(n) and n is BaseButton:
					UiFx.juice_button(n as BaseButton)).call_deferred())

	if OS.is_debug_build():
		for a: String in OS.get_cmdline_user_args():
			var kv: = a.trim_prefix("--").split("=")
			_dev[kv[0]] = kv[1] if kv.size() > 1 else "1"
	if not _dev_override.is_empty():
		_dev = _dev_override
	if _dev_override.is_empty():
		Trail.start(Defs.BUILD)


	var allowed: Array = ["server", "user", "data", "steam-app", "steam-check", "admin", "playtest"] if OS.is_debug_build() or OS.has_feature("dk_test") else ["steam-check"]
	for a: String in OS.get_cmdline_user_args():
		for key: String in allowed:
			if a.begins_with("--%s=" % key):
				_args[key] = a.substr(key.length() + 3)
			elif a == "--" + key:
				_args[key] = ""
	for key: String in ["server", "user", "data", "steam-app", "steam-check", "admin", "playtest"]:
		if _dev_override.has(key):
			_args[key] = str(_dev_override[key])
	if _dev.has("save"):
		_save_path = str(_dev["save"])

	itch = OS.has_feature("itch") or _args.has("playtest")

	if itch:
		Profile.free_skins = true
	if OS.has_feature("itch") or OS.has_feature("steam"):
		get_window().title = "Dungekon Online"
	TermsView.playtest = itch


	var online: bool = not (OS.is_debug_build() and not _dev.is_empty() and not _dev.has("online"))
	Sim.dev_enabled = not online
	var data: Dictionary = SaveGame.load_file("" if _dev.has("fresh") else _save_path)
	if online and FileAccess.file_exists(SETTINGS_PATH):
		var own: Variant = JSON.parse_string(FileAccess.get_file_as_string(SETTINGS_PATH))
		if typeof(own) == TYPE_DICTIONARY and typeof(own.get("settings")) == TYPE_DICTIONARY:
			data["settings"] = own["settings"]
	if data.has("settings"):
		for k: String in data["settings"]:
			settings[k] = data["settings"][k]
	settings["scale"] = float(settings["scale"])
	settings["width"] = int(settings["width"])
	settings["vol"] = clampi(int(settings["vol"]), 0, 100)
	settings["ui_vol"] = clampi(int(settings.get("ui_vol", 100)), 0, 100)
	settings["drums"] = clampi(int(settings.get("drums", 60)), 0, 100)

	settings["fps"] = int(settings.get("fps", 0))
	settings["combat"] = bool(settings["combat"])
	settings["shake"] = bool(settings["shake"])
	settings["names"] = bool(settings.get("names", false))
	settings["anim"] = bool(settings.get("anim", true))
	if not data.has("settings"):
		settings["scale"] = _default_scale()

	if _dev.has("lang"):
		settings["lang"] = str(_dev["lang"])
	L.set_lang(str(settings.get("lang", "en")))
	for k: String in ["scale", "width", "vol"]:
		if _dev.has(k):
			settings[k] = float(_dev[k]) if k == "scale" else int(_dev[k])
	theme = UITheme.init()

	if not settings.has("lang") and _dev.is_empty() and _dev_override.is_empty():
		await _first_lang()
	RichTip.install(get_tree())
	sfx = Sfx.new()
	add_child(sfx)
	get_viewport().transparent_bg = true
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	strip = Control.new()
	strip.clip_contents = true
	add_child(strip)
	var back: = ColorRect.new()
	back.color = UITheme.BG
	back.set_anchors_preset(Control.PRESET_FULL_RECT)
	strip.add_child(back)
	world = World.new()
	strip.add_child(world)
	title = MainMenu.new()
	title.visible = false
	strip.add_child(title)
	hud = Hud.new()
	hud.z_index = 20
	strip.add_child(hud)
	var frame: = Panel.new()
	frame.add_theme_stylebox_override("panel", _frame_style())
	frame.set_anchors_preset(Control.PRESET_FULL_RECT)
	frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	strip.add_child(frame)
	acct = data["account"]
	_merged = bool(data.get("merged", false))
	market = Market.new(SteamLink.new(acct))
	MenuPanel.defer_input = _dev.is_empty() and _dev_override.is_empty()
	menu = MenuPanel.new()
	menu.settings = settings
	menu.chars_of = all_chars
	menu.market = market
	settings.erase("win")
	add_child(menu)





	var later: int = CONNECT_DEFERRED if MenuPanel.defer_input else 0
	hud.tab_requested.connect(_on_tab_requested, later)
	hud.dock_state = func(id: String) -> Array:
		if sim == null:
			return [false, "", UITheme.TEXT, false]
		if id == "paragon" and not menu.paragon_unlocked():
			return [false, "", UITheme.TEXT, false, true, L.t("paragon_locked_tip", [Defs.MAX_LEVEL])]
		if id == "shop" and (menu.shop_client == null or not menu.shop_client.active()):
			return [false, "", UITheme.TEXT, false, true, L.t("shop_locked_tip") if Profile.free_skins else L.t("err_shop_closed")]
		if id in MenuPanel.NAV_TABS or id in ["life", "paragon"]:
			return menu.nav_state(id)
		return [menu.is_open(id), "", UITheme.TEXT, false]
	hud.notice_open.connect( func(tab: String) -> void :
		if sim == null:
			return
		var tname: String = tab.get_slice(":", 0)
		if not menu.is_open(tname):
			menu.open(tname)
		if tab.contains(":") and menu._skills != null:
			menu._skills.show_tab(int(tab.get_slice(":", 1)))
		, later)
	menu.nav_requested.connect(_on_nav, later)
	hud.clog = clog
	menu.clog = clog
	hud.intent.connect( func(d: Dictionary) -> void : _on_intent(d, true))
	hud.drag_started.connect(_begin_drag)

	for hid: Variant in (settings.get("hints", []) if typeof(settings.get("hints")) == TYPE_ARRAY else []):
		hud.hints_seen[str(hid)] = true
	hud.hints_on = _dev.is_empty() or _dev.has("hints")

	for aid: Variant in (settings.get("advice", []) if typeof(settings.get("advice")) == TYPE_ARRAY else []):
		hud.advice_seen[str(aid)] = true
	hud.advice_seen_changed.connect( func() -> void :
		settings["advice"] = hud.advice_seen.keys()
		_save_in = minf(_save_in, 2.0))
	hud.hint_shown.connect( func(_id: String) -> void :
		settings["hints"] = hud.hints_seen.keys()
		_save_in = minf(_save_in, 2.0))
	menu.intent.connect(_on_intent)
	menu.windows_changed.connect( func() -> void :
		if not _dragging:
			_relayout()
		hud.set_active(menu.open_ids())
		if menu.is_open("auction") or menu.is_open("mail"):
			_sync_in = minf(_sync_in, 0.3)
		_save_in = minf(_save_in, 2.0))
	menu.error.connect( func(code: String) -> void : hud.toast(L.t("err_" + code), UITheme.BAD))
	menu.note.connect( func(text: String, col: Color) -> void : hud.toast(text, col))
	menu.key_pressed.connect(_on_key, CONNECT_DEFERRED if MenuPanel.defer_input else 0)
	menu.market_done.connect( func() -> void :
		if sim == null:
			return
		hud.apply_events(market.take_events())
		hud.refresh()
		_save_in = minf(_save_in, 1.0))
	menu.setting_changed.connect(_on_setting)
	title.char_create.connect(_on_char_create)
	title.char_play.connect(_on_char_play)
	title.char_delete.connect(_on_char_delete)
	title.quit_requested.connect(_quit)
	title.options_requested.connect( func() -> void : menu.toggle("opt"))
	title.class_shop.connect( func(_c: String) -> void : menu.open_shop("classes"))
	title.music_toggled.connect( func(on: bool) -> void :
		settings["music_menu"] = on
		_apply_settings()
		menu.refresh_options_if_open()
		_save())
	title.home_started.connect( func() -> void :
		for wid: String in MenuPanel.NO_HERO_WINS:
			menu.close(wid))
	title.drag_started.connect(_begin_drag)
	menu.menu_requested.connect(_to_main_menu)
	menu.dev_done.connect( func() -> void :
		world.refresh_layout()
		hud.refresh()
		Sfx.play("learn")
		_save_in = minf(_save_in, 2.0))
	menu.quit_requested.connect(_quit)
	tut = Tutorial.new(self)
	add_child(tut)
	tut.finished.connect( func(skipped: bool) -> void :

		var seen: Array = settings.get("tour_heroes", []) if typeof(settings.get("tour_heroes")) == TYPE_ARRAY else []
		if sim != null and not seen.has(_tour_key()):
			seen.append(_tour_key())
		settings["tour_heroes"] = seen.slice(-50)
		_save()
		if skipped:
			hud.toast(L.t("tut_skipped"), UITheme.GOLD, 4000))
	menu.tutorial_requested.connect( func() -> void :
		menu.close_all()
		_tut_checked = true
		tut.start())
	get_window().close_requested.connect(_quit)
	get_window().window_input.connect( func(ev: InputEvent) -> void :
		if ev is InputEventMouseButton and ev.pressed:
			Trail.note("klick leiste %d,%d" % [int(ev.position.x), int(ev.position.y)]))
	title.retry_requested.connect(_on_title_retry)
	title.terms_accepted.connect(_on_terms_accepted)
	title.terms_declined.connect(_quit)
	_net_note = UITheme.outline(UITheme.label(L.t("net_reconnect"), 15, UITheme.GOLD, true), 5)
	_net_note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_net_note.set_anchors_preset(Control.PRESET_TOP_WIDE)
	_net_note.position.y = 6
	_net_note.z_index = 40
	_net_note.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_net_note.visible = false
	strip.add_child(_net_note)
	if online:
		if _dev.has("width"):
			settings["width"] = int(_dev["width"])
		_apply_window()
		_apply_settings()
		_net_begin(data)
		if _dev.has("shot"):
			_shot_path = str(_dev["shot"])
			_shot_in = float(_dev.get("after", "3"))
		return


	chars = data["chars"]
	for i in chars.size():
		if chars[i] != null:
			var ver: int = int(chars[i].get("v", 0))
			if ver < Sim.OLDEST_LOADABLE or ver > Sim.VERSION:
				chars[i] = null
	_last_cur = int(data["cur"]) if int(data["cur"]) >= 0 and chars[int(data["cur"])] != null else -1
	_away = int(Time.get_unix_time_from_system()) - int(data["saved_at"]) if _last_cur >= 0 else 0
	if _dev.has("away"):
		_away = int(_dev["away"])


	if _dev.has("class"):
		_on_char_create(int(_dev.get("slot", "0")), str(_dev["class"]), str(_dev.get("name", "")))
	elif _last_cur >= 0 and not _dev.is_empty() and not _dev.has("menu"):
		_on_char_play(_last_cur)
	else:
		_start(null)
	if _dev.has("fast") and sim != null:
		var left: = int(_dev["fast"])
		while left > 0:
			sim.run(mini(left, 600))
			left -= 600
			if _dev.has("best"):
				menu._equip_best()
				sim.apply_intent({"a": "sell_all", "max_rar": 0})
				sim.apply_intent({"a": "auto", "on": true})
		world.bind(sim)
		if _dev.has("select") and not sim.st["inv"].is_empty():
			menu._sel_id = int(sim.st["inv"][int(_dev["select"]) % sim.st["inv"].size()]["id"])

		if _dev.has("selslot"):
			sim.apply_intent({"a": "take_all"})
		for it: Dictionary in sim.st["inv"]:
			if str(it["slot"]) == str(_dev.get("selslot", "")) and Items.equip_error(it, str(sim.st["hero"]["cls"]), 99) == "":
				menu._sel_id = int(it["id"])
				break
	if _dev.has("champ") and Defs.TRAITS.has(str(_dev["champ"])):
		Sim.champions = false
		Sim.force_trait = str(_dev["champ"])
	if _dev.has("zone") and sim != null:
		for i in Defs.ZONE_COUNT:
			sim.st["unlocked"][i] = Defs.DEPTHS_PER_ZONE

		var dev_diff: int = clampi(int(_dev.get("diff", "0")), 0, Defs.DIFFICULTIES.size() - 1)
		for d in range(1, dev_diff + 1):
			for i in Defs.ZONE_COUNT:
				sim.unlocked_arr(d)[i] = Defs.DEPTHS_PER_ZONE
		sim.st["keys"][dev_diff] = maxi(int(sim.st["keys"][dev_diff]), int(_dev.get("keys", "3")))
		sim.apply_intent({"a": "goto", "zone": int(_dev["zone"]), "depth": int(_dev.get("depth", "1")), "diff": dev_diff})
		sim.st["wave"] = int(_dev.get("wave", "0"))
		sim.st["hero"]["lvl"] = mini(Defs.MAX_LEVEL, Defs.enemy_level(int(_dev["zone"]), int(_dev.get("depth", "1")), dev_diff) + 6)
		var gear_rng: = DRng.new(77)
		for slot: String in Defs.EQUIP_SLOTS:
			var it: = Items.generate(gear_rng, int(sim.st["hero"]["lvl"]), int(_dev.get("rar", "2")), str(sim.st["hero"]["cls"]), Defs.item_slot(slot), str(sim.st["hero"]["cls"]), 
				Defs.ANCIENT_BP, Defs.OWN_CLASS_BP, 0, Defs.stage_item_level(int(_dev["zone"]), int(_dev.get("depth", "1")), dev_diff))
			it["id"] = int(sim.st["next_id"])
			sim.st["next_id"] = int(sim.st["next_id"]) + 1
			sim.st["hero"]["equip"][slot] = it
		sim._auto_slot()
		sim.recompute()
		sim.st["hero"]["hp"] = sim.hs["max_hp"]
		world.bind(sim)
	if _dev.has("plvl") and sim != null:

		sim.st["hero"]["lvl"] = Defs.MAX_LEVEL
		sim.st["hero"]["xp"] = 0
		sim.st["hero"]["plvl"] = int(_dev["plvl"])
		sim.st["hero"]["pxp"] = Defs.paragon_xp_need(int(_dev["plvl"])) * 2 / 5
		if _dev.has("pspend"):
			var i: = 0
			while sim.paragon_points_free() > int(_dev["pspend"]):
				sim.apply_intent({"a": "paragon", "id": Defs.PARAGON_KEYS[i % Defs.PARAGON_KEYS.size()]})
				i += 1
		sim._auto_slot()
		sim.recompute()
	if _dev.has("gold") and sim != null:
		sim.st["hero"]["gold"] = int(_dev["gold"])
	if _dev.has("petstones") and sim != null:
		sim.st["mats"][Defs.PET_STONE] = int(_dev["petstones"])
	if _dev.has("pettoken") and sim != null and MinionData.MINIONS.has(str(_dev["pettoken"])):
		sim.st["inv"].insert(0, sim._new_item(Items.make_minion(str(_dev["pettoken"]))))
	if _dev.has("petstars") and sim != null:
		var pp: PackedStringArray = str(_dev["petstars"]).split(":")
		sim.st["minions"][pp[0]] = int(pp[1])
		sim.st["minion"] = pp[0]
		sim.recompute()
	if _dev.has("life") and sim != null:

		var arg: = str(_dev["life"])
		var parts: = arg.split(",")
		var n_life: = 0
		for id: String in Defs.LIFE_KEYS:
			if arg == "all" or (arg.is_valid_int() and n_life < int(arg)) or id in parts:
				sim.st["life"][id] = 1
				n_life += 1
		sim.recompute()
	if _dev.has("stars") and sim != null:

		var sl: PackedStringArray = str(_dev["stars"]).split(",")
		for k in mini(sl.size(), StarData.SLOTS):
			sim.apply_intent({"a": "star_slot", "idx": k, "to": sl[k]})
		var al: Array = Defs.asc_list(str(sim.st["hero"]["cls"]))
		if not al.is_empty() and sim.apply_intent({"a": "asc", "to": str(al[0])}) == "":
			for row in range(1, Defs.ASC_ROWS + 1):
				for nid: String in Defs.asc_row(str(al[0]), row):
					sim.apply_intent({"a": "asc_node", "id": nid, "on": true})
	if _dev.has("skills") and sim != null:


		var left: int = 9999 if str(_dev["skills"]) == "auto" else int(_dev["skills"])
		var spent: = true
		while spent and left > 0:
			spent = false
			for id: String in StarData.ALL:
				if left > 0 and sim.skill_error(id) == "" and sim.apply_intent({"a": "skill", "id": id}) == "":
					spent = true
					left -= 1
	if _dev.has("elixir") and sim != null and Defs.ELIXIRS.has(str(_dev["elixir"])):

		sim.st["elixir"] = {"id": str(_dev["elixir"]), "t": int(sim.st["tick"]) + Defs.ELIXIR_TICKS * 3 / 4}
		sim.recompute()
	if _dev.has("weapon") and sim != null:

		var wn: String = str(_dev["weapon"])
		var ww: Dictionary = sim.st["hero"]["equip"]["weapon"]
		ww["base"] = "w/" + wn
		ww["wtype"] = wn.replace("legend_", "").rsplit("_", true, 1)[0]
	if _dev.has("slots") and sim != null:

		sim.st["hero"]["ab"]["slots"] = Array(str(_dev["slots"]).split(","))
		sim.recompute()
	if _dev.has("pockets") and sim != null:
		sim.st["shop"]["charm"] = 1
		sim.st["shop"]["sigil"] = 1
	if _dev.has("stash") and sim != null:
		for i in int(_dev["stash"]):
			if not sim.st["inv"].is_empty():
				sim.apply_intent({"a": "stash", "id": int(sim.st["inv"][0]["id"])})
	if _dev.has("fillstash") and sim != null:
		var frng: = DRng.new(99)
		var lv: int = int(sim.st["hero"]["lvl"])
		var slots: Array = Defs.EQUIP_SLOTS
		var want: int = int(_dev["fillstash"]) if str(_dev["fillstash"]) != "full" else maxi(0, sim.stash_cap() - sim.stash_gear_n())
		for i in want:
			var sl: String = str(slots[i % slots.size()])
			var ocls: String = str(Defs.CLASSES.keys()[i % Defs.CLASSES.size()]) if i % 3 == 2 else str(sim.st["hero"]["cls"])
			var it: = Items.generate(frng, lv, i % 6 if i % 6 < 5 else 4, ocls, Defs.item_slot(sl), ocls, Defs.ANCIENT_BP, Defs.OWN_CLASS_BP, 0, lv)
			it["id"] = int(sim.st["next_id"])
			sim.st["next_id"] = int(sim.st["next_id"]) + 1
			sim.st["stash"].append(it)
	if _dev.has("fillcharms") and sim != null:
		var bids: Array = BlessData.BLESSINGS.keys()
		var ncharm: int = mini(int(_dev["fillcharms"]), sim.charm_cap() - sim.stash_charm_n())
		for i in ncharm:
			var b: Dictionary = Items.make_bless(str(bids[(i * 7) % bids.size()]))
			b["id"] = int(sim.st["next_id"])
			sim.st["next_id"] = int(sim.st["next_id"]) + 1
			sim.st["stash"].append(b)
	if _dev.has("fillinv") and sim != null:
		var irng: = DRng.new(7)
		var ilv: int = int(sim.st["hero"]["lvl"])
		for i in mini(int(_dev["fillinv"]), sim.inv_cap() - sim.st["inv"].size()):
			var isl: String = str(Defs.EQUIP_SLOTS[(i * 3) % Defs.EQUIP_SLOTS.size()])
			var iit: = Items.generate(irng, ilv, i % 5, str(sim.st["hero"]["cls"]), Defs.item_slot(isl), str(sim.st["hero"]["cls"]), Defs.ANCIENT_BP, Defs.OWN_CLASS_BP, 0, ilv)
			iit["id"] = int(sim.st["next_id"])
			sim.st["next_id"] = int(sim.st["next_id"]) + 1
			sim.st["inv"].append(iit)
	if _dev.has("savequit") and sim != null:
		world.bind(sim)
		_save()
		get_tree().quit()
		return
	if _dev.has("clickinv") and sim != null:
		var ck: = str(_dev["clickinv"])
		var cs: Control = menu._eq_slots[ck.substr(1)] if ck.begins_with("e") else menu._inv_slots[int(ck)]
		menu._on_slot_clicked.call_deferred(cs, MOUSE_BUTTON_LEFT, false)
	if _dev.has("lootrules") and sim != null:
		get_tree().create_timer(3.0).timeout.connect( func() -> void : menu._loot_rules_open(true))
	if _dev.has("stashitem") and sim != null:
		var si_id: int = int(sim.st["inv"][int(_dev["stashitem"])]["id"])
		get_tree().create_timer(4.0).timeout.connect( func() -> void : menu._stash_item(si_id))
	if _dev.has("stashq") and sim != null:
		menu._stash_search.text = str(_dev["stashq"])
		menu._stash_query = str(_dev["stashq"]).to_lower()
	if _dev.has("done") and sim != null:

		sim.st["enemies"] = []
		sim.st["wave"] = Defs.stage_waves(int(sim.st["zone"]), int(sim.st["depth"]))
		sim.st["auto"] = str(_dev["done"]) == "auto"
		sim.st["tick"] = int(sim.st["tick"]) + 470
		sim._wave_cleared()
		hud.apply_events(sim.events)
		world.bind(sim)
	if _dev.has("selequip") and sim != null:
		menu._sel_equip = str(_dev["selequip"])
	if _dev.has("lzoom"):
		menu._tree.zoom_i = int(_dev["lzoom"])
	if _dev.has("pick") and sim != null:
		menu._tree.selected = str(_dev["pick"])
	if _dev.has("width"):
		settings["width"] = int(_dev["width"])
	_apply_window()
	_apply_settings()
	if sim == null:
		menu.bind(null)
	if _dev.has("cmd") and sim != null:

		for line: String in str(_dev["cmd"]).split(","):
			menu.dev_run(line.replace("_", " "))
	if _dev.has("thdemo") and sim != null and not (market is NetMarket):
		Market.th_demo(int(_dev["thdemo"]), int(sim.st["hero"]["lvl"]))
	if _dev.has("mlock"):
		menu.market_locked = true
	if _dev.has("open") and sim != null:
		if _dev.has("stashpage"):
			menu._stash_page = int(_dev["stashpage"])
		if _dev.has("stashsec"):
			menu._stash_sec = str(_dev["stashsec"])
		menu.open(str(_dev["open"]))
		if _dev.has("board"):
			menu._skills.show_tab(int(_dev["board"]))
		if _dev.has("alcsel"):
			menu._alc_sel = str(_dev["alcsel"])
			menu._alc_dur = int(_dev.get("alcdur", "0"))
		if _dev.has("bact"):
			menu._best.act = int(_dev["bact"])
		if _dev.has("noticeclick"):
			get_tree().create_timer(2.0).timeout.connect( func() -> void :
				hud.advice_update()
				var ni: int = int(_dev["noticeclick"])
				if ni < hud._notices.items.size():
					hud._notice_pick(hud._notices.items[ni]))
		if _dev.has("abfilter") and menu._abils != null:
			menu._abils.filter = str(_dev["abfilter"])
			for tk: String in ["abtag", "abtag2", "abtag3"]:
				if _dev.has(tk):
					menu._abils.set_tag(str(_dev[tk]))
			menu._abils.refresh()
		if _dev.has("abshop") and menu._abils != null:
			menu._abils.set_tag(str(_dev.get("abtag", "")))
			if _dev.has("abtag2"):
				menu._abils.set_tag(str(_dev["abtag2"]))
			if _dev.has("abtag3"):
				menu._abils.set_tag(str(_dev["abtag3"]))
			menu._abils.open_shop(str(_dev["abshop"]))
		if _dev.has("absel") and menu._abils != null:
			menu._stone_click(str(_dev["absel"]), false)
		if _dev.has("petpull") and sim != null:
			_on_intent({"a": "pet_pull", "n": int(_dev["petpull"])})
		if _dev.has("petsel"):
			menu._min_sel = str(_dev["petsel"])
			menu._refresh_minions()
		if _dev.has("lister") and menu.trade_view != null:
			menu.trade_view.open_lister()
	if _dev.has("minsel"):
		menu._min_sel = str(_dev["minsel"])
	if _dev.has("gemmode") and sim != null:

		var gslot: String = str(_dev.get("gemslot", "weapon"))
		menu._equip_best()
		if _dev.has("gemsockets"):
			sim.apply_intent({"a": "dev", "c": "sockets"})
		var worn: Variant = sim.st["hero"]["equip"].get(gslot)
		if worn != null:
			for gset: String in str(_dev.get("gemset", "")).split("+", false):
				sim.apply_intent({"a": "gem_set", "slot": gslot, "gem": gset})
		menu._gem_sel = str(_dev.get("gemsel", ""))
		menu.open_gem(str(_dev["gemmode"]), int(worn["id"]) if worn != null else -1)
		if _dev.has("gempip"):
			menu._gem_pip = int(_dev["gempip"])
	if _dev.has("abydemo") and sim != null:

		for aby_it: Dictionary in sim.st["inv"]:
			if aby_it.get("aby", false):
				menu._sel_id = int(aby_it["id"])
				for n in int(_dev["abydemo"]):
					sim.apply_intent({"a": "seal", "id": int(aby_it["id"]), "pick": n % 2})
				break
	if _dev.has("mhover"):
		title.debug_hover = int(_dev["mhover"])
	if _dev.has("mclass"):
		title.cls = str(_dev["mclass"])
	if _dev.has("mlist"):
		title.home_done = true
		title.show_list()
	if _dev.has("newchar"):
		title.home_done = true
		title.show_create(int(_dev["newchar"]))
	if _dev.has("tab"):
		for t: String in str(_dev["tab"]).split(","):
			_on_tab_requested(t)
		if _dev.has("logtab") and menu.is_open("log"):

			menu._log.tab = str(_dev["logtab"])
			menu._log.refresh(true)
	if _dev.has("bench"):

		var bp: PackedStringArray = str(_dev["bench"]).split(",")
		menu.open_bench(bp[0])
		if bp.size() > 1:
			for bw: String in MenuPanel.BENCH_WINS:
				if menu.is_open(bw):
					menu._bench_picks[bw].pressed.emit()
	if _dev.has("proftab"):

		menu._profile.tab = str(_dev["proftab"])
		menu.refresh()
	if _dev.has("mapzone") and sim != null:

		menu._map.show_zone(int(_dev["mapzone"]))
	if _dev.has("mapnote") and sim != null:

		sim.apply_intent({"a": "dev", "c": "unlock"})
		sim.st["keys"] = [0, 0, 0]
		menu._on_stage_clicked(int(sim.st["zone"]), Defs.DEPTHS_PER_ZONE)
	if _dev.has("talent") and sim != null:

		menu._skills.sim = sim
		menu._skills.show_talent(str(_dev["talent"]))
		menu._skills._set_hover(str(_dev["talent"]))
	if _dev.has("coritem") and sim != null:

		var ci: int = int(_dev["coritem"])
		if ci < sim.st["inv"].size():
			menu.open_corrupt(int(sim.st["inv"][ci]["id"]))
			menu._sel_id = int(sim.st["inv"][ci]["id"])
			if _dev.has("corgo"):
				menu._corrupt_go()
	if _dev.has("relitem") and sim != null:

		var ri: int = int(_dev["relitem"])
		if ri < sim.st["inv"].size():
			menu.open_relic(int(sim.st["inv"][ri]["id"]))
			menu._sel_id = int(sim.st["inv"][ri]["id"])
			if _dev.has("relgo"):
				menu._relic_go()
	if _dev.has("sfxtest") and sim != null:
		sim.st["hero"]["equip"]["belt"] = {"id": 9077, "slot": "belt", "rar": 2, "ilvl": 40, "lvl": 1, "q": 0, "base": "", "wtype": "", 
			"stats": {"heal_bp": 1500, "shield_bp": 2000, "lodge": 60, "potheal_bp": 1800, "potcd_bp": 1200, "revive_bp": 2500, "dr_bp": 300, "bigdr_bp": 800, "moc": 4, "minion_bp": 2500}, 
			"affixes": [], "sec": []}
		sim.recompute()
	if _dev.has("chartab") and sim != null:

		menu._char_tab = str(_dev["chartab"])
	if _dev.has("ability") and sim != null:

		menu._abils.selected = str(_dev["ability"])
		menu._abil_sig = ""
	if _dev.has("tipdemo") and sim != null:


		var td: = str(_dev["tipdemo"]).split(",")
		var td_rng: = DRng.new(int(td[1]) if td.size() > 1 else 7)
		var td_lvl: int = int(td[2]) if td.size() > 2 else 24
		var td_cls: String = str(sim.st["hero"]["cls"])
		sim.st["hero"]["lvl"] = td_lvl
		for td_rar: int in [2, 3]:
			var td_it: = Items.generate(td_rng, td_lvl - 6 + td_rar * 2, td_rar, td_cls, td[0], td_cls)
			td_it["id"] = int(sim.st["next_id"])
			sim.st["next_id"] = int(sim.st["next_id"]) + 1
			if td_rar == 2:
				sim.st["hero"]["equip"]["ring2" if td[0] == "ring" and sim.st["hero"]["equip"].get("ring") != null else td[0]] = td_it
			else:
				td_it["lock"] = _dev.has("lock")
				sim.st["inv"].append(td_it)
				menu._sel_id = int(td_it["id"])
		sim.recompute()
	if _dev.has("blesseq") and sim != null:

		var left: int = int(_dev["blesseq"]) if str(_dev["blesseq"]) != "" else 9
		for b_it: Dictionary in sim.st["inv"].duplicate():
			if Items.is_bless(b_it) and left > 0 and sim.apply_intent({"a": "equip", "id": int(b_it["id"])}) == "":
				left -= 1
		menu.refresh()
	if _dev.has("usemin") and sim != null and int(_dev["usemin"]) < sim.st["inv"].size():

		menu._sel_id = int(sim.st["inv"][int(_dev["usemin"])]["id"])
		menu._use_minion(sim.st["inv"][int(_dev["usemin"])])
	if _dev.has("aucup") and sim != null:

		var up_left: int = int(_dev["aucup"])
		for up_it: Dictionary in sim.st["inv"].duplicate():
			if up_left > 0 and Items.tradable(up_it) and market.upload(int(up_it["id"])) == "":
				up_left -= 1
		if _dev.has("aucsel") and not sim.st["auction"]["list"].is_empty():
			menu._auc_sel = "l%d" % int(sim.st["auction"]["list"][0]["lid"])
		if _dev.has("aucplace"):
			for pl_it: Dictionary in sim.st["inv"]:
				if Items.tradable(pl_it):
					menu._auc_id = int(pl_it["id"])
					break
	if _dev.has("blesssel") and sim != null and int(_dev["blesssel"]) < sim.st["inv"].size():

		menu._sel_id = int(sim.st["inv"][int(_dev["blesssel"])]["id"])
		menu._pick_on = true
		menu.refresh()
	if _dev.has("forge") and sim != null:
		if _dev.has("flvl"):
			sim.st["hero"]["lvl"] = int(_dev["flvl"])
		sim.st["mats"]["small_taz"] = 400
		sim.st["mats"]["dawnflame"] = 120
		sim.st["mats"]["ash"] = 380
		if sim.st["inv"].is_empty():
			for k in 4:
				var gi: Dictionary = Items.generate(DRng.new(700 + k), maxi(1, int(sim.st["hero"]["lvl"])), [1, 2, 2, 5][k], str(sim.st["hero"]["cls"]), ["chest", "weapon", "ring", "boots"][k])
				gi["id"] = 9000 + k
				if k == 1 and Items.item_level(gi) >= ForgeData.SHINY_MIN_IL:
					gi["sh"] = true
				sim.st["inv"].append(gi)
	if _dev.has("mapsel") and menu._map != null:
		menu._map.sel = int(_dev["mapsel"])
		menu._map.queue_redraw()
	if _dev.has("wdkind") and menu._wdrops != null:
		menu._wdrops.kind = str(_dev["wdkind"])
	if _dev.has("wddiff") and menu._map != null:
		menu._map.diff = int(_dev["wddiff"])
		menu._map.refresh()
	if _dev.has("dragtest"):
		get_tree().create_timer(2.0).timeout.connect( func() -> void :
			var r: Rect2 = hud._drag.get_global_rect()
			var ev: = InputEventMouseButton.new()
			ev.button_index = MOUSE_BUTTON_LEFT
			ev.pressed = true
			ev.position = r.position + Vector2(r.size.x * 0.5, r.size.y - 6)
			ev.global_position = ev.position
			get_viewport().push_input(ev)
			print("DRAGTEST rect=", r, " dragging=", _dragging))
	if _dev.has("guide") and menu._guide != null:
		menu._guide.show_chapter(str(_dev["guide"]))
		if _dev.has("gscroll"):
			menu._guide._text.scroll_to_line(int(_dev["gscroll"]))
	if _dev.has("ttslot") and sim != null:
		sim.set_star_slot(0, str(StarData.STARS[0]["main"]))
		sim.recompute()
	if _dev.has("tttab") and menu._skills != null:
		menu._skills.show_tab(int(_dev["tttab"]))
	if _dev.has("ttbrowse") and menu._skills != null:
		menu._skills.browse = true
		menu._skills.browse_main = true
		menu._skills.refresh()
	if _dev.has("ttpeek") and menu._skills != null:
		menu._skills.peek = str(_dev["ttpeek"])
		menu._skills.refresh()
	if _dev.has("crtab"):
		menu._cr_tab = str(_dev["crtab"])
	if _dev.has("crauto"):
		menu._cr_auto = true
		menu._cr_targets = {"hp": 2, "main": 3, "critdmg_bp": 4}
	if _dev.has("crgo"):
		get_tree().create_timer(1.0).timeout.connect( func() -> void : menu._cr_go())
	if _dev.has("sel") and sim != null and int(_dev["sel"]) < sim.st["inv"].size():
		menu._sel_id = int(sim.st["inv"][int(_dev["sel"])]["id"])
		if menu.is_open("smith"):
			menu.smith_place_selected()
	if _dev.has("ecraft") and sim != null and menu._selected_item() != null:
		menu.craft_open_item(menu._selected_item())
	if _dev.has("lootkeep") and sim != null:
		sim.st["sellk"] = {"on": true, "il": 300, "stats": ["critdmg_bp", "main", "minion_bp"], "tier": 2}
		sim.st["sellf"][3] = true
		if str(_dev["lootkeep"]) == "view":
			menu._loot_keep_view.visible = true
		menu.refresh()
	if _dev.has("crsel"):
		menu._cr_pick_row(int(_dev["crsel"]))
	if _dev.has("tip") and sim != null and menu._selected_item() != null:


		var at: = str(_dev["tip"]).split(",")
		var pc: = PanelContainer.new()
		pc.add_theme_stylebox_override("panel", UITheme.box(UITheme.BG_SLOT, UITheme.BG_SLOT, 0, 0, 0, 0))
		pc.add_child(menu.item_tip(menu._selected_item(), "equip" if menu._sel_equip != "" else "inv"))
		_tip_win = Window.new()
		_tip_win.visible = false
		_tip_win.force_native = true
		_tip_win.borderless = true
		_tip_win.always_on_top = true
		_tip_win.unfocusable = true
		_tip_win.theme = UITheme.theme
		_tip_win.add_child(pc)
		add_child(_tip_win)
		_tip_win.size = Vector2i(pc.get_combined_minimum_size())
		_tip_win.position = Vector2i(int(at[0]), int(at[1]) if at.size() > 1 else 0)
		_tip_win.show()
	if _dev.has("seal") and sim != null and menu._sel_id >= 0:
		menu._show_seals(menu._sel_id)
	if _dev.has("mouse"):

		var mouse_at: = str(_dev["mouse"]).split(",")
		var mouse_timer: = Timer.new()
		mouse_timer.wait_time = 0.25
		add_child(mouse_timer)
		var mouse_n: = [0]
		mouse_timer.timeout.connect( func() -> void :
			mouse_n[0] += 1
			DisplayServer.warp_mouse(Vector2i(int(mouse_at[0]) + mouse_n[0] %2, int(mouse_at[1]))))
		mouse_timer.start()
	if _dev.has("hover") and sim != null:

		var hk: = str(_dev["hover"])
		var hover_slot: Control = menu._bless_row[int(hk.substr(1))] if hk.begins_with("b") else (menu._eq_slots[hk.substr(1)] if hk.begins_with("e") else menu._inv_slots[int(hk)])
		var hover_step: = [0]
		var hover_timer: = Timer.new()
		hover_timer.wait_time = 0.3
		add_child(hover_timer)
		hover_timer.timeout.connect( func() -> void :
			hover_step[0] += 1
			if hover_step[0] <= 3:

				var at_screen: Vector2 = Vector2(menu.wins["inv"].position) + menu.wins["inv"].get_final_transform() * (hover_slot.get_global_rect().get_center() + Vector2(hover_step[0], 0))
				DisplayServer.warp_mouse(Vector2i(at_screen) - get_window().position))
		hover_timer.start()
	if _dev.has("shot"):
		_shot_path = str(_dev["shot"])
		_shot_in = float(_dev.get("after", "3"))


func _frame_style() -> StyleBoxFlat:
	var s: = UITheme.box(Color(0, 0, 0, 0), UITheme.BORDER_HI, 1, 0)
	s.draw_center = false
	return s


func _default_scale() -> float:
	var h: = DisplayServer.screen_get_size().y
	if h >= 2000:
		return 2.0
	if h >= 1400:
		return 1.25
	return 1.0





func _usable_rect() -> Rect2i:
	var pick: = DisplayServer.get_primary_screen()
	for i in DisplayServer.get_screen_count():
		var r: = Rect2i(DisplayServer.screen_get_position(i), DisplayServer.screen_get_size(i))
		if _anchor.x >= 0 and r.has_point(Vector2i(_anchor.x, _anchor.y - 8)):
			pick = i
	var usable: = DisplayServer.screen_get_usable_rect(pick)
	if usable.size.x <= 0:
		usable = Rect2i(0, 0, 1920, 1080)
	return usable





func _apply_window() -> void :
	var win: = get_window()
	var sc: float = settings["scale"]
	if not is_equal_approx(win.content_scale_factor, sc):
		win.content_scale_factor = sc
	Art.ui_scale = sc
	if _anchor.x < 0 and settings.has("pos"):
		_anchor = Vector2i(int(settings["pos"][0]), int(settings["pos"][1]))
	var usable: = _usable_rect()
	if _anchor.x < 0:
		_anchor = Vector2i(usable.position.x + usable.size.x / 2, usable.end.y)
	var max_w: = int(usable.size.x / sc)
	var w: int = int(settings["width"]) if int(settings["width"]) > 0 else max_w
	w = clampi(w, MIN_W, maxi(max_w, MIN_W))
	var new_size: = Vector2i(roundi(w * sc), roundi(STRIP_H * sc))
	var x: = clampi(_anchor.x - new_size.x / 2, usable.position.x, maxi(usable.position.x, usable.end.x - new_size.x))
	var y: = clampi(_anchor.y - new_size.y, usable.position.y, maxi(usable.position.y, usable.end.y - new_size.y))
	_strip_rect = Rect2i(x, y, new_size.x, new_size.y)
	strip.size = Vector2(w, STRIP_H)
	world.position = Vector2.ZERO
	world.size = Vector2(w, WORLD_H)
	hud.position = Vector2.ZERO
	hud.size = strip.size
	title.position = Vector2.ZERO
	title.size = strip.size
	title.relayout()
	world.refresh_layout()
	menu.apply_layout(sc, usable, Vector2i(x + new_size.x, y), new_size.x, new_size.y)
	_relayout()





func _relayout() -> void :
	var win: = get_window()
	var sc: float = float(settings["scale"])
	var u: Rect2i = _strip_rect
	var menu_r: = Rect2i()
	for id: String in menu.wins:
		var gw: GameWindow = menu.wins[id]
		if gw.visible:
			var r: = Rect2i(gw.screen_pos, gw.px_size())
			u = u.merge(r)
			menu_r = r if menu_r.size.x == 0 else menu_r.merge(r)


	var ghost: = Rect2i()
	if menu.wins.has("pouch") and menu.wins["inv"].visible and not menu.wins["pouch"].visible:
		ghost = Rect2i(menu.call("_start_pos", "pouch"), (menu.wins["pouch"] as GameWindow).px_size())
		u = u.merge(ghost)




	var rsv: = _reserve_rect()
	if rsv.size.x > 0:
		u = u.merge(rsv)
	if menu.area.size.x > 0 and u.size.x >= menu.area.size.x and u.size.y >= menu.area.size.y:
		u = Rect2i(u.position.x, u.position.y + 1, u.size.x, u.size.y - 1)
	_lay_sig = _layout_sig()
	if _strip_rect.size.x <= 0:
		return
	if win.position != u.position:
		win.position = u.position
	if win.size != u.size:
		win.size = u.size
	_win_pos = u.position
	_strip_off = _strip_rect.position - u.position
	strip.position = Vector2(_strip_off) / sc
	_win_lp = {}
	for id: String in menu.wins:
		var gw2: GameWindow = menu.wins[id]
		if gw2.visible:
			var lp: = Vector2i((Vector2(gw2.screen_pos - u.position) / sc).round())
			_win_lp[id] = lp
			if gw2.position != lp:
				gw2.position = lp
	_geo_note(u)

	if DisplayServer.get_name() == "headless":
		return
	var sr: = Rect2(Vector2(_strip_off), Vector2(_strip_rect.size))
	var rects: Array[Rect2] = []
	for id3: String in menu.wins:
		var gw3: GameWindow = menu.wins[id3]
		if gw3.visible:
			rects.append(Rect2(Vector2(gw3.screen_pos - u.position), Vector2(gw3.px_size())))
	if ghost.size.x > 0:
		rects.append(Rect2(Vector2(ghost.position - u.position), Vector2(ghost.size)))
	var poly: PackedVector2Array = mouse_shape(sr, rects)
	_pt_poly = poly
	if not _pt_open:
		_set_passthrough(poly)
	else:
		_pt_sig = "~"








static func mouse_shape(sr: Rect2, rects: Array[Rect2]) -> PackedVector2Array:
	if rects.is_empty():
		return box_shape(sr)
	var above: = true
	for r: Rect2 in rects:
		if r.end.y > sr.position.y + 1.0:
			above = false
	var below: = true
	for r: Rect2 in rects:
		if r.position.y < sr.end.y - 1.0:
			below = false
	if not above and not below:
		var bb: Rect2 = sr
		for r2: Rect2 in rects:
			bb = bb.merge(r2)
		return box_shape(bb)
	var xs: Array[float] = [sr.position.x, sr.end.x]
	for r: Rect2 in rects:
		xs.append(r.position.x)
		xs.append(r.end.x)
	xs.sort()
	var edge: float = sr.position.y if above else sr.end.y

	var steps: Array = []
	for i in xs.size() - 1:
		var x0: float = xs[i]
		var x1: float = xs[i + 1]
		if x1 - x0 < 0.5:
			continue
		var y: float = edge
		var inside: bool = x0 >= sr.position.x - 0.5 and x1 <= sr.end.x + 0.5
		var hit: = false
		for r: Rect2 in rects:
			if r.position.x <= x0 + 0.01 and r.end.x >= x1 - 0.01:
				hit = true
				y = minf(y, r.position.y) if above else maxf(y, r.end.y)
		if not hit and not inside:
			y = NAN
		steps.append([x0, x1, y])
	var pts: = PackedVector2Array()
	var far: float = sr.end.y if above else sr.position.y
	for st2: Array in steps:
		if is_nan(float(st2[2])):
			continue
		pts.append(Vector2(st2[0], st2[2]))
		pts.append(Vector2(st2[1], st2[2]))
	if pts.is_empty():
		return box_shape(sr)

	var x_r: float = maxf(sr.end.x, pts[pts.size() - 1].x)
	var x_l: float = minf(sr.position.x, pts[0].x)
	pts.append(Vector2(x_r, edge))
	pts.append(Vector2(sr.end.x, edge))
	pts.append(Vector2(sr.end.x, far))
	pts.append(Vector2(sr.position.x, far))
	pts.append(Vector2(sr.position.x, edge))
	pts.append(Vector2(x_l, edge))
	if below:
		pts.reverse()
	return pts


static func box_shape(r: Rect2) -> PackedVector2Array:
	return PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)])





func _reserve_rect() -> Rect2i:
	if menu == null or menu.area.size.x <= 0 or _strip_rect.size.x <= 0:
		return Rect2i()
	var w: int = _strip_rect.size.x
	var h: = 0
	for id: String in menu.wins:
		if id == "dev":
			continue
		var ps: Vector2i = (menu.wins[id] as GameWindow).px_size()
		w = maxi(w, ps.x)
		h = maxi(h, ps.y)
	var area: Rect2i = menu.area
	var gap: = int(6 * float(settings["scale"]))


	if menu.wins.has("inv") and menu.wins.has("pouch"):
		var iw: int = (menu.wins["inv"] as GameWindow).px_size().x
		var pw: int = (menu.wins["pouch"] as GameWindow).px_size().x
		w = maxi(w, iw + 2 * (gap + pw))
	w = mini(w, area.size.x - 2)
	var cx: int = _strip_rect.position.x + _strip_rect.size.x / 2
	var x: int = clampi(cx - w / 2, area.position.x, maxi(area.position.x, area.end.x - w))
	var above: int = _strip_rect.position.y - gap - area.position.y
	var below: int = area.end.y - (_strip_rect.end.y + gap)
	if h <= above or above >= below:
		var ha: int = maxi(0, mini(h, above))
		return Rect2i(x, _strip_rect.position.y - gap - ha, w, ha + gap)
	var hb: int = maxi(0, mini(h, below))
	return Rect2i(x, _strip_rect.end.y, w, hb + gap)








var _pt_poly: = PackedVector2Array()
var _pt_last: = PackedVector2Array([Vector2(-1, -1)])
var _pt_last_ws: = Vector2i(-1, -1)



func _set_passthrough(poly: PackedVector2Array) -> void :
	var ws: Vector2i = get_window().size
	if poly == _pt_last and ws == _pt_last_ws:
		return
	_pt_last = poly
	_pt_last_ws = ws
	DisplayServer.window_set_mouse_passthrough(poly)

var _pt_open: = false
var _pt_sig: = ""

var _tips_shown: = {}


static func _is_tooltip(sw: Window) -> bool:
	if not (sw is PopupPanel):
		return false
	if sw.theme_type_variation == &"TooltipPanel":
		return true
	for c: Node in sw.get_children():
		if c is Label and (c as Label).theme_type_variation == &"TooltipLabel":
			return true
	return false



static func _tip_spot(vp: Viewport, sz: Vector2, vr: Rect2) -> Vector2:
	var m: Vector2 = vp.get_mouse_position()
	var at: = m + Vector2(14, 18)
	if at.x + sz.x > vr.end.x:
		at.x = m.x - 10.0 - sz.x
	if at.y + sz.y > vr.end.y:
		at.y = m.y - 8.0 - sz.y
	return Vector2(clampf(at.x, vr.position.x, maxf(vr.position.x, vr.end.x - sz.x)), clampf(at.y, vr.position.y, maxf(vr.position.y, vr.end.y - sz.y)))


func _fit_popups() -> void :
	var vp: = get_viewport()
	var vr: Rect2 = vp.get_visible_rect()
	var any: = false
	var pop_box: = Rect2()
	var tips_now: = {}
	for sw: Window in vp.get_embedded_subwindows():
		if sw is GameWindow or not sw.visible:
			continue
		any = true

		if _is_tooltip(sw):
			tips_now[sw.get_instance_id()] = true
			if not _tips_shown.has(sw.get_instance_id()):
				sw.position = Vector2i(_tip_spot(vp, Vector2(sw.size), vr).round())
		var p: = Vector2(sw.position)
		var sz: = Vector2(sw.size)
		var np: = Vector2(clampf(p.x, vr.position.x, maxf(vr.position.x, vr.end.x - sz.x)), clampf(p.y, vr.position.y, maxf(vr.position.y, vr.end.y - sz.y)))
		if np != p:
			sw.position = Vector2i(np.round())
		var sr2: = Rect2(np * get_window().content_scale_factor, sz * get_window().content_scale_factor)
		pop_box = sr2 if pop_box.size.x <= 0.0 else pop_box.merge(sr2)


	_tips_shown = tips_now


	if steam != null and steam.overlay_on and DisplayServer.get_name() != "headless":
		_pt_sig = "overlay"
		_set_passthrough(PackedVector2Array())
		return
	var sig: String = str(pop_box) if any else ""
	if sig != _pt_sig and DisplayServer.get_name() != "headless":
		_pt_sig = sig
		_pt_open = any
		if any:
			var bb: = pop_box
			for v: Vector2 in _pt_poly:
				bb = bb.expand(v)
			_set_passthrough(box_shape(bb))
		else:
			_set_passthrough(_pt_poly)




var _geo_last: = ""
func _geo_note(want: Rect2i) -> void :
	var win: = get_window()
	var parts: Array = ["soll %s" % str(want), "pos %s" % str(win.position), "size %s" % str(win.size), 
		"ds %s/%s" % [str(DisplayServer.window_get_position()), str(DisplayServer.window_get_size())], 
		"vp %s" % str(get_viewport().get_visible_rect().size), "sc %.3f/%.3f" % [float(settings["scale"]), win.content_scale_factor], 
		"dpi %d" % DisplayServer.screen_get_dpi(DisplayServer.window_get_current_screen()), "scr %s" % str(DisplayServer.screen_get_usable_rect(DisplayServer.window_get_current_screen())), 
		"strip %s" % str(_strip_rect)]
	for id: String in menu.wins:
		var gw: GameWindow = menu.wins[id]
		if gw.visible:
			parts.append("%s sp%s ps%s p%s s%s" % [id, str(gw.screen_pos), str(gw.px_size()), str(gw.position), str(gw.size)])
	var line: String = " | ".join(parts)
	if line != _geo_last:
		_geo_last = line
		Trail.note("geo " + line)
		get_tree().create_timer(0.5).timeout.connect( func() -> void :
			Trail.note("geo+0.5s pos %s size %s ds %s/%s vp %s" % [str(win.position), str(win.size), str(DisplayServer.window_get_position()), str(DisplayServer.window_get_size()), str(get_viewport().get_visible_rect().size)]))



func _layout_sig() -> String:
	var parts: Array = [_strip_rect]
	for id: String in menu.wins:
		var gw: GameWindow = menu.wins[id]
		if gw.visible:
			parts.append([id, gw.screen_pos, gw.px_size()])
	return str(parts)



const WINDOW_KEYS: Array[String] = ["scale", "width", "lang"]


func _apply_settings() -> void :
	sfx.volume = float(settings["vol"]) / 100.0
	sfx.combat = bool(settings["combat"])
	sfx.ui_volume = float(settings.get("ui_vol", 100)) / 100.0
	sfx.drum_volume = float(settings.get("drums", 60)) / 100.0
	sfx.music_menu = bool(settings.get("music_menu", true))
	sfx.music_game = bool(settings.get("music_game", true))
	if title != null:
		title.set_music(sfx.music_menu)
	sfx.update_drums()
	world.shake_on = bool(settings["shake"])
	world.names_on = bool(settings.get("names", false))
	world.set_companion(str(settings.get("comp", "")))


	if DisplayServer.get_name() != "headless":
		var top: bool = bool(settings.get("ontop", true))
		if get_window().always_on_top != top:
			get_window().always_on_top = top
		if DisplayServer.window_get_vsync_mode() != DisplayServer.VSYNC_ENABLED:
			DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
	UiFx.on = bool(settings.get("anim", true))
	var cap: int = fps_cap()
	if Engine.max_fps != cap:
		Engine.max_fps = cap




const MIN_FPS: = 10
var _min_t: = 0.0


func _min_check() -> void :
	if DisplayServer.get_name() == "headless":
		return
	var mini_now: bool = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED
	var want: int = MIN_FPS if mini_now else fps_cap()
	if Engine.max_fps != want:
		Engine.max_fps = want


func fps_cap() -> int:
	var want: int = int(settings.get("fps", 0))
	if want > 0:
		return want
	var hz: float = DisplayServer.screen_get_refresh_rate(DisplayServer.window_get_current_screen()) if DisplayServer.get_name() != "headless" else 60.0
	return clampi(roundi(hz), 60, 240) if hz > 1.0 else 60


func _begin_drag() -> void :
	_dragging = true
	_drag_off = DisplayServer.mouse_get_position() - get_window().position


func _update_drag() -> void :
	var win: = get_window()
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var p: = DisplayServer.mouse_get_position() - _drag_off
		if p != win.position:
			win.position = p

		_anchor = Vector2i(p.x + _strip_off.x + _strip_rect.size.x / 2, p.y + _strip_off.y + _strip_rect.size.y)
	else:
		_dragging = false
		settings["pos"] = [_anchor.x, _anchor.y]
		_save_in = minf(_save_in, 1.0)


		_apply_window()



const TAB_DEBOUNCE_MS: = 180
var _tab_at: = {}




func _on_nav(tab: String) -> void :
	if sim == null:
		return
	for id: String in menu.open_ids():
		if id == tab or (tab == "npc" and id in MenuPanel.BENCH_WINS):
			return

	menu.open(tab)



func toggle_menu() -> void :
	if sim == null:
		return
	var open_any: = false
	for id: String in menu.open_ids():
		if id != "dev":
			open_any = true
	if open_any:
		for id2: String in menu.open_ids():
			if id2 != "dev":
				menu.close(id2)
	else:
		menu.open("inv")



func _on_shop_changed() -> void :
	if net != null:
		title.shop_on = bool(net.shop.get("shop_on", false)) and ShopData.active()
		title.shop_info = ShopData.norm(net.shop.get("shop", {}))
		title.refresh_shop()
	if menu.is_open("shop"):
		menu._refresh_shop()


func _on_tab_requested(tab: String) -> void :

	var now_ms: int = Time.get_ticks_msec()
	if MenuPanel.defer_input and now_ms - int(_tab_at.get(tab, -100000)) < TAB_DEBOUNCE_MS:
		Trail.note("knopf %s zu schnell - uebergangen" % tab)
		return
	_tab_at[tab] = now_ms
	if sim != null and tab == "menu":
		toggle_menu()
	elif sim != null and tab == "deathlog":
		menu.show_log(true)
	elif sim != null and tab == "shop" and not menu.is_open("shop"):
		menu.open_shop()
	elif sim != null:
		menu.toggle(tab)
		if tab == "smith" and menu.is_open("smith"):
			menu.smith_place_selected()




func npc_window(id: String) -> void :
	if sim == null:
		return
	match id:
		"smith":
			_on_tab_requested("smith")
		"gem":
			if menu.is_open("gem"):
				menu.close("gem")
			else:
				menu.open_gem("")
		_:
			menu.toggle(id)


func _unhandled_key_input(ev: InputEvent) -> void :
	if ev.pressed and not ev.echo:
		if MenuPanel.defer_input:
			_on_key.call_deferred(ev.keycode, "")
		else:
			_on_key(ev.keycode, "")




func _on_key(keycode: int, win_id: String) -> void :
	if keycode == KEY_F1 and sim != null:
		if not itch and (net == null or net.server_dev):
			menu.toggle("dev")
		return
	if sim == null:
		if keycode == KEY_ESCAPE:
			if menu.is_open("opt"):
				menu.close("opt")
			else:
				title.back()
		elif (keycode == KEY_ENTER or keycode == KEY_KP_ENTER or keycode == KEY_SPACE) and title.view == "home":
			title.start_home()
		elif keycode == KEY_O and title.view == "home":
			menu.toggle("opt")
		return
	if tut != null and tut.active:
		tut.key(keycode)
		return


	if win_id == "" and menu.item_key(keycode):
		return
	match keycode:


		KEY_V:
			menu.toggle("npc")
		KEY_U:
			menu.toggle("auction")
		KEY_J:
			menu.toggle("trade")
		KEY_M:
			menu.toggle("minion")
		KEY_H:
			menu.toggle("potion")
		KEY_Q:
			_on_intent({"a": "potion_use"}, true)
		KEY_I:
			menu.toggle("inv")
		KEY_C:
			menu.toggle("char")
		KEY_A:
			menu.toggle("abil")
		KEY_G:
			menu.toggle("loot")
		KEY_S:
			menu.toggle("stash")
		KEY_K, KEY_T:
			menu.toggle("skills")
		KEY_L:
			menu.toggle("life")
		KEY_W:
			menu.toggle("world")
		KEY_O:
			menu.toggle("opt")
		KEY_P:
			menu.toggle("paragon")
		KEY_F:
			menu.toggle("profile")
		KEY_Y:
			menu.toggle("rank")
		KEY_E:
			menu.toggle("bestiary")
		KEY_K:
			if menu.is_open("shop"):
				menu.close("shop")
			else:
				menu.open_shop()
		KEY_B:
			if menu.is_open("log"):
				menu.close("log")
			else:
				menu.show_log()
		KEY_R:
			_on_intent(Hud.next_auto(sim.st), true)
		KEY_N:
			_on_intent({"a": "next"}, true)
		KEY_ESCAPE:


			if menu.is_open("offline"):
				menu.close("offline")
			elif win_id != "" and menu.wins.has(win_id) and menu.wins[win_id].asking():
				menu.wins[win_id].ask_close()
			elif menu.esc_inner():
				pass
			elif win_id != "":
				menu.close(win_id)
			elif menu.is_open(menu.tab):
				menu.close(menu.tab)
			else:
				menu.close_all()




func _start(s: Sim) -> void :
	sim = s
	market.sim = sim
	if sim != null:
		sim.now = Market.clock()
		for m: Dictionary in sim.st["mail"]:
			if int(m["at"]) == 0:
				m["at"] = sim.now
		_sync_in = 1.0
	world.visible = sim != null
	hud.visible = sim != null
	title.visible = sim == null
	if sim != null:
		title.home_done = true
	if menu.is_open("offline"):
		menu.close("offline")
	if sim != null:
		world.bind(sim)
		hud.bind(sim)

		clog.clear()
		clog.load_deaths(settings.get("deaths", {}).get(_death_key()) if typeof(settings.get("deaths")) == TYPE_DICTIONARY else null)
		_deaths_saved = clog.death_n
	else:
		cur = -1
	title.set_chars(_summaries(), _last_cur)
	if sim == null:
		title.show_list()
	menu.dev_ok = not itch and (net == null or net.server_dev)
	menu.market_locked = net != null and not net.market_on
	menu.trade_locked = net != null and not net.trade_on
	hud.dev_ok = menu.dev_ok
	menu.bind(sim)

	if sim != null and sim.st.has("kit_reset"):

		hud.toast(L.t("msg_kit_reset", [int(sim.st["kit_reset"][0])]), UITheme.GOLD)
		sim.st.erase("kit_reset")
	if sim != null and int(sim.st.get("life_refund", 0)) > 0:
		hud.toast(L.t("msg_life_refund", [L.num(int(sim.st["life_refund"]))]), UITheme.GOLD)
	if sim != null:
		sim.st.erase("life_refund")
		if _merged:
			_merged = false
			hud.toast(L.t("msg_account_merged"), UITheme.GOLD)




func all_chars() -> Array:
	var out: Array = []
	for i in chars.size():


		if i == cur and sim != null:
			out.append(sim.st)
		elif net == null:
			out.append(chars[i])
		else:
			var sm: Variant = net.chars[i] if i < net.chars.size() else null
			out.append(Sim._ints(sm["lite"]) if typeof(sm) == TYPE_DICTIONARY and typeof(sm.get("lite")) == TYPE_DICTIONARY else null)
	return [out, cur if sim != null else -1]


func _summary_of(st: Dictionary) -> Dictionary:
	var h: Dictionary = st["hero"]
	return {"name": str(h.get("name", "")), "cls": str(h["cls"]), "skin": Profile.skin_of(st), "lvl": int(h["lvl"]), "plvl": int(h.get("plvl", 0)), 
		"zone": int(st.get("zone", 1)), "depth": int(st.get("depth", 1)), "diff": int(st.get("diff", 0)), "ticks": int(st.get("tick", 0)), 
		"wpn": Profile.weapon_look(st)}


func _summaries() -> Array:
	if net != null:

		var list: Array = []
		for i in chars.size():
			var one: Variant = Sim._ints(net.chars[i]) if i < net.chars.size() and typeof(net.chars[i]) == TYPE_DICTIONARY else null
			list.append(_summary_of(sim.st) if (i == cur and sim != null) else one)
		return list
	var out: Array = []
	for i in chars.size():
		var st: Variant = sim.st if (i == cur and sim != null) else chars[i]
		if st == null:
			out.append(null)
			continue
		out.append(_summary_of(st))
	return out



func _on_char_create(slot: int, cls: String, hero_name: String) -> void :
	if net != null:
		_net_enter(slot, cls, hero_name)
		return
	if slot < 0 or slot >= chars.size() or chars[slot] != null or not Defs.CLASSES.has(cls):
		return

	var want: String = hero_name.strip_edges().to_lower()
	for other: Variant in chars:
		if typeof(other) == TYPE_DICTIONARY and str(other["hero"].get("name", "")).strip_edges().to_lower() == want:
			Sfx.play("error")
			title._flash(L.t("err_name_taken"))
			return
	var seed_value: int = int(_dev["seed"]) if _dev.has("seed") else (randi() ^ int(Time.get_unix_time_from_system()))
	cur = slot
	_last_cur = slot
	var fresh: Dictionary = Sim.new_state(seed_value, cls, hero_name.strip_edges().left(Defs.NAME_MAX))
	fresh["adv"] = true
	var local_vet: bool = title.vet_pick and title.vet_ok() and ShopData.vet_take(acct["shop"])
	Account.inject_new(acct, fresh)
	var lsim: = Sim.new(fresh)
	if local_vet:
		lsim.veteran_boost(int(Time.get_unix_time_from_system()))
		title.vet_pick = false
	_start(lsim)
	_save()


func _on_char_play(slot: int) -> void :
	Trail.note("_on_char_play")
	if net != null:
		_net_enter(slot)
		return
	if slot < 0 or slot >= chars.size() or chars[slot] == null:
		return
	cur = slot
	var state: Dictionary = chars[slot].duplicate(true)
	Account.inject(acct, state)
	_start(Sim.new(state))


	if slot == _last_cur and _away > 0:
		if _away >= 60 and sim.offline_cap_ticks() > 0:
			_grant_offline(_away)
	_away = 0
	_last_cur = slot
	_save()


func _on_char_delete(slot: int) -> void :
	if net != null:
		if _entering or slot == cur:
			return
		_entering = true
		var err: String = await net.delete(slot)
		_entering = false
		if err == "":
			Sfx.play("sell_all")
			if _last_cur == slot:
				_last_cur = -1
		else:
			Sfx.play("error")
			title._flash(L.t("err_" + err) if L.has("err_" + err) else L.t("net_err_network"))
		title.set_chars(_summaries(), _last_cur)
		return
	if slot < 0 or slot >= chars.size() or slot == cur:
		return
	chars[slot] = null
	if _last_cur == slot:
		_last_cur = -1
	Sfx.play("sell_all")
	_save()
	title.set_chars(_summaries(), _last_cur)



func _to_main_menu() -> void :
	Trail.note("_to_main_menu")
	if sim == null:
		return
	if net != null:
		if _entering:
			return
		_entering = true
		_last_cur = cur
		_start(null)
		title.show_status(L.t("net_saving"))
		var err: String = await net.leave()
		_entering = false
		if err != "":
			_net_login()
			return
		title.set_chars(_summaries(), _last_cur)
		title.show_list()
		return
	_save()
	_last_cur = cur
	_start(null)



func _on_intent(d: Dictionary, in_strip: bool = false) -> void :
	if sim == null:
		return
	Trail.note("aktion " + str(d.get("a", d)))
	if OS.is_debug_build():
		Sim.note_ui_intent(d)
	var ev0: int = sim.events.size()
	var err: = ""
	if net == null:
		err = sim.apply_intent(d)
	elif str(d.get("a", "")) in Sim.ACT_INTENTS:

		if menu.act_busy:
			return
		menu.act_busy = true
		err = await net.act(d)
		menu.act_busy = false
		if sim == null:
			return
		ev0 = mini(ev0, sim.events.size())
		menu.invalidate()
	else:
		err = net.intent(d)

	for pe: Dictionary in sim.events.slice(mini(ev0, sim.events.size())):
		if str(pe["e"]) == "pet_pull":
			menu.show_pet_pulls(pe.get("ids", []))
	var fresh: Array = sim.events.slice(mini(ev0, sim.events.size())).filter( func(e: Dictionary) -> bool: return str(e["e"]) in ["mail", "minion_unlock", "elixir", "sigil_bought", "sigil_bound", "tool_bought", "tool_used"])
	if not fresh.is_empty():
		hud.apply_events(fresh)
	if err != "":
		Sfx.play("upgrade_fail" if err == "upgrade_failed" else "error")
		if in_strip:
			hud.toast(L.t("err_" + err), UITheme.BAD)
		else:
			menu.show_error(err)
		hud.refresh()
		_save_in = minf(_save_in, 2.0)
		return
	if str(d.get("a", "")) in ["goto", "next", "rerun", "uber"]:
		world.travel(str(d.get("a", "")) in ["goto", "uber"])
	elif str(d.get("a", "")) == "skin":
		world.apply_events([{"e": "skin"}])
		menu.invalidate()
	elif str(d.get("a", "")) == "dev":
		world.refresh_layout()
	Sfx.play(INTENT_SOUND.get(str(d.get("a", "")), "click"))
	hud.refresh()
	_save_in = minf(_save_in, 2.0)



const INTENT_SOUND: = {"equip": "equip", "unequip": "unequip", "sell": "sell", "loot_sell": "sell", "sell_all": "sell_all", 
	"loot_sell_all": "sell_all", "loot_salvage_all": "sell_all", "take": "take", "take_all": "take", "stash": "take", "unstash": "take", "stash_all": "take", "stash_move": "take", 
	"life": "learn", "skill": "learn", "respec": "learn", "upgrade": "upgrade_ok", "paragon": "learn", "paragon_reset": "learn", 
	"potion_up": "upgrade_ok", "salvage_all": "sell_all", "salvage": "sell", "potion_use": "potion", 
	"minion_use": "learn", "bless_unequip": "unequip", "gem_set": "equip", "skin": "equip", "pouch_open": "take"}



func _on_standing() -> void :
	if net == null:
		return
	var st: Dictionary = net.standing
	hud.set_standing(st)
	if not st.has("rank") and not st.has("trade"):
		return
	var r: int = int(st.get("rank", 0))
	var tr: int = int(st.get("trade", 0))
	var sig: = "%d:%d:%d" % [r / 86400 if r > 0 else r, (tr / 86400 if tr > 0 else tr) if r == 0 else 0, int(st.get("strikes", 0))]
	if str(settings.get("stand_seen", "")) == sig or sim == null:
		return
	settings["stand_seen"] = sig
	_save_in = minf(_save_in, 2.0)
	hud.show_standing()


func _on_setting(key: String, value: Variant) -> void :
	settings[key] = value

	if key in WINDOW_KEYS:
		_apply_window()
	_apply_settings()
	Sfx.play("click")
	_save()


func _save() -> void :
	_save_in = AUTOSAVE_SEC
	if net != null:

		var f: = FileAccess.open(SETTINGS_PATH, FileAccess.WRITE)
		if f != null:
			f.store_string(JSON.stringify({"settings": settings}))
			f.close()
		return
	if sim != null and cur >= 0:
		var full: Dictionary = sim.save_state()
		Account.extract(acct, full)
		chars[cur] = Account.strip(full)
	SaveGame.save_file(chars, cur if sim != null else _last_cur, settings, acct, _save_path)





func _tour_key() -> String:
	return "%s:%s" % [str(sim.st["hero"]["name"]), str(sim.st["hero"]["cls"])] if sim != null else ""


func _tut_tick(delta: float) -> void :
	if tut == null:
		return
	if sim != null and sim != _tut_sim and not tut.active and not title.visible and (net == null or not net.hold):
		_tut_sim = sim
		if (_dev.has("tut") or _dev.has("tutdemo")) and not _tut_checked:
			_tut_checked = true
			tut.finished.connect( func(sk: bool) -> void :
				print("TUT finished skipped=", sk, " slot=", sim.star_slots()[0], " spent=", sim.skill_points_spent())
				if _dev.has("tutdemo"):
					get_tree().quit())
			tut.start()
			if str(_dev.get("tut", "1")) != "1":
				if _dev.has("open"):
					menu.open(str(_dev["open"]))
				tut._go(tut._index(str(_dev.get("tut", ""))))
		elif not _test_run():
			var seen: Array = settings.get("tour_heroes", []) if typeof(settings.get("tour_heroes")) == TYPE_ARRAY else []
			if int(sim.st["hero"]["lvl"]) <= 3 and str(sim.star_slots()[0]) == "" and not seen.has(_tour_key()):
				Trail.note("einfuehrung: frischer Held")
				tut.start()
				settings["pn_seen"] = PatchNotes.latest()
			elif str(settings.get("pn_seen", "")) != PatchNotes.latest():

				settings["pn_seen"] = PatchNotes.latest()
				_save_in = minf(_save_in, 2.0)
				Trail.note("patch notes " + PatchNotes.latest())
				menu.open("news")
	tut.tick(delta)
	if _dev.has("tutdemo") and tut.active:
		_tutdemo_t += delta
		if _tutdemo_t > 0.7:
			_tutdemo_t = 0.0
			print("TUT ", tut.cur_id())
			tut.demo_act()


var _tutdemo_t: = 0.0



func _test_run() -> bool:
	if _dev.has("tourtest"):
		return false
	for k: String in ["shot", "autoplay", "class", "cmd", "open", "hover", "fresh", "netlog"]:
		if _dev.has(k):
			return true
	return false



func _first_lang() -> void :
	set_process(false)
	set_process_unhandled_key_input(false)
	var win: = get_window()
	var sc: float = float(settings["scale"])
	win.content_scale_factor = sc
	var ps: = LangPicker.needed_size()
	var sz: = Vector2i(roundi(ps.x * sc), roundi(ps.y * sc))
	var usable: = _usable_rect()
	win.size = sz
	win.position = Vector2i(usable.position.x + (usable.size.x - sz.x) / 2, usable.end.y - sz.y)
	var pick: = LangPicker.new()
	add_child(pick)
	var code: String = await pick.chosen
	pick.queue_free()
	settings["lang"] = code
	L.set_lang(code)
	theme = UITheme.init()
	var f: = FileAccess.open(SETTINGS_PATH, FileAccess.WRITE)
	if f != null:
		f.store_string(JSON.stringify({"settings": settings}))
		f.close()
	set_process(true)
	set_process_unhandled_key_input(true)


var _steam_bye: = false

func _quit() -> void :
	Trail.note("beenden angefordert")
	_save()
	if net != null:

		if net.sim != null and not net.hold:
			var left: = [false]
			var bye: = func() -> void :
				await net.leave()
				left[0] = true
			bye.call()
			var t0: int = Time.get_ticks_msec()
			while not left[0] and Time.get_ticks_msec() - t0 < 2500:
				await get_tree().process_frame
		if _srv != null:
			_srv.call("shutdown")
	if steam != null:
		steam.shutdown()
	Trail.clean_exit("normal")
	get_tree().quit()


var _reel_i: = -1
var _reel_k: = 0
var _reel_t: = 0.0
const REEL_AT: Array[float] = [0.07, 0.17, 0.32, 0.55]



func _fxreel(delta: float) -> bool:
	var ids: PackedStringArray = str(_dev["fxreel"]).split(",", false)
	if _reel_i < 0 or _reel_k >= REEL_AT.size():
		_reel_i += 1
		_reel_k = 0
		_reel_t = 0.0
		if _reel_i >= ids.size():
			Engine.time_scale = 1.0
			return true

		sim.st["zones"] = []
		sim.st["buffs"] = {}
		sim.st["sh"] = {}
		sim.st["sum"] = {}
		sim.st["chan"] = {}
		sim._buffs_changed()
		var alive: = 0
		for e: Dictionary in sim.st["enemies"]:
			if int(e["hp"]) > 0 and not e.get("dead", false):
				alive += 1
		if alive < 2:

			sim._spawn_wave()
			sim.st["phase"] = "fight"
			world._rebuild_enemies()
		for e: Dictionary in sim.st["enemies"]:
			e["hp"] = e["mhp"]
			e["fx"] = {}
		world._sync_auras()
		Engine.time_scale = 0.25
		if Defs.ABILITIES.has(ids[_reel_i]):
			world.demo_skill(ids[_reel_i])
		else:
			world.demo_proc(ids[_reel_i])
		return false
	_reel_t += delta
	if _reel_t >= REEL_AT[_reel_k]:
		get_viewport().get_texture().get_image().save_png(_shot_path.replace(".png", "_%s_b%d.png" % [ids[_reel_i], _reel_k]))
		_reel_k += 1
	return false


func _notification(what: int) -> void :
	if what == NOTIFICATION_CRASH:
		Trail.note("ABSTURZ - Godot meldet einen Crash")
	elif what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_FOCUS_IN:
		Trail.note("fokus " + ("weg" if what == NOTIFICATION_APPLICATION_FOCUS_OUT else "da"))
	if what == NOTIFICATION_WM_CLOSE_REQUEST and is_inside_tree():
		Trail.note("Fenster soll schliessen (Alt+F4 / System)")
		_save()
		if _srv != null:
			_srv.call("shutdown")


		if get_tree().auto_accept_quit:
			Trail.clean_exit("fenster")


var _trail_t: = 0.0



var perf: = {}
func perf_add(k: String, us: int) -> void :
	perf[k] = int(perf.get(k, 0)) + us


var _fit_t: = 0.0


func _process(delta: float) -> void :

	_fit_t -= delta
	if _fit_t <= 0.0:
		_fit_t = 0.25
		UITheme.fit_buttons(self)
	_min_t -= delta
	if _min_t <= 0.0:
		_min_t = 1.0
		_min_check()
	if _dev.has("listall") and sim != null and market is NetMarket and not _listall_on and net != null and not net.hold:
		_listall_on = true
		_dev_listall.call_deferred()
	if not _dragging and menu != null and _layout_sig() != _lay_sig:
		_relayout()
	if sfx != null and title != null:
		sfx.set_music_mode("menu" if title.visible else "game")


	for wid: String in _win_lp:
		var gw: GameWindow = menu.wins[wid]
		if gw.visible and gw.position != _win_lp[wid]:
			gw.position = _win_lp[wid]
	_fit_popups()
	_tut_tick(delta)
	_trail_t += delta
	if _trail_t >= 60.0:
		_trail_t = 0.0

		Art.release_unused(get_tree().root)
		_min_check()
		Trail.note("lebt: %d fps, %d MB, %d Objekte, Fenster %s" % [Engine.get_frames_per_second(), OS.get_static_memory_usage() / 1048576, 
			Performance.get_monitor(Performance.OBJECT_COUNT), str(menu.open_ids()) if menu != null else "-"])
	if _shot_in >= 0.0:
		_shot_in -= delta

		if _dev.has("hdemo") and _shot_in < 0.0 and _burst_n == 0 and sim != null and not _demo_done:

			_demo_done = true
			_hold = true
			Engine.time_scale = 0.25
			world.demo_skill(str(_dev["hdemo"]))
		if _dev.has("fxreel") and _shot_in < 0.0 and sim != null:


			if _fxreel(delta):
				get_tree().quit()
			_shot_in = 0.0
			return
		if _dev.has("demo") and _shot_in < 0.0 and _burst_n == 0 and sim != null and not _demo_done:

			_demo_done = true
			for i in sim.st["enemies"].size():
				if int(sim.st["enemies"][i]["hp"]) > 0:
					var did: String = str(_dev["demo"])
					var dfx: Array = DeskData.EABIL[did]["fx"]
					var devs: Array = [{"e": "ecast", "i": i, "id": did}]
					for f: Array in dfx:
						if str(f[0]) == "dmg":
							devs.append({"e": "eatk", "i": i, "d": 137, "c": false, "t": str(f[2]), "p": bool(DeskData.EABIL[did].get("proj", false)), "a": did})
						elif str(f[0]) == "zone":
							devs.append({"e": "eatk", "i": i, "d": 88, "c": false, "t": str(f[5]), "z": true})
						elif str(f[0]) == "st" and str(DeskData.ESTATUS[str(f[1])]["on"]) == "hero":
							sim.st["hfx"][str(f[1])] = [3000, 1, 5, 500, 10]
							devs.append({"e": "hfx", "s": str(f[1])})
						elif str(f[0]) == "heal":
							devs.append({"e": "eheal", "i": i, "n": 420})
					world.apply_events(devs)
					break
		if _dev.has("burst") and _shot_in < 0.0 and _burst_n < int(_dev["burst"]):
			get_viewport().get_texture().get_image().save_png(_shot_path.replace(".png", "_b%d.png" % _burst_n))
			_burst_n += 1
			_shot_in = 0.1
		if _shot_in < 0.0:
			get_viewport().get_texture().get_image().save_png(_shot_path)
			if _dev.has("sfxstat"):
				print("SFXSTAT ", JSON.stringify(sfx.played))

			for id: String in menu.open_ids():
				menu.wins[id].get_texture().get_image().save_png(_shot_path.replace(".png", "_%s.png" % id))
			if _tip_win != null:
				_tip_win.get_texture().get_image().save_png(_shot_path.replace(".png", "_tip.png"))

			if _dev.has("hover"):
				for c in get_tree().root.find_children("*", "PopupPanel", true, false):
					if c.visible:
						c.get_texture().get_image().save_png(_shot_path.replace(".png", "_hover.png"))
						print("hover tooltip at ", c.position, " size ", c.size, " parent ", c.get_parent())
			get_tree().quit()
			return
	if _dragging:
		_update_drag()
	elif _win_pos.x > -1000000 and get_window().position != _win_pos and DisplayServer.get_name() != "headless":

		var moved_to: = get_window().position
		_anchor = Vector2i(moved_to.x + _strip_off.x + _strip_rect.size.x / 2, moved_to.y + _strip_off.y + _strip_rect.size.y)
		settings["pos"] = [_anchor.x, _anchor.y]
		_apply_window()
	if steam != null:
		steam.poll()

		if not _steam_bye and steam.steam_gone():
			_steam_bye = true
			Trail.note("Steam wurde beendet, Spiel schliesst sich")
			_quit()
	_keep_deaths()
	if net != null:
		_net_process(delta)
		return
	if sim == null:
		_save_in -= delta
		if _save_in <= 0.0:
			_save()
		return
	if _hold or (tut != null and tut.active):

		world.sync()
		return
	_acc += delta
	if _acc > 3.0:


		var gap: int = int(_acc)
		var ticks: = mini(int(_acc * Defs.TICKS_PER_SEC), Defs.CATCHUP_TICKS)
		_acc = 0.0
		sim.run(ticks)
		world.refresh_layout()
		if gap >= 300 and sim.offline_cap_ticks() > 0:
			_grant_offline(gap - Defs.CATCHUP_TICKS / Defs.TICKS_PER_SEC)
	var n: = 0
	while _acc >= 0.1 and n < 5:
		_acc -= 0.1
		n += 1
		if menu.dev_speed > 1:

			for extra in menu.dev_speed:
				hud.apply_events(sim.step())
			world.resync()
			continue
		var p0: = Time.get_ticks_usec()
		var events: = sim.step()
		var p1: = Time.get_ticks_usec()
		world.apply_events(events)
		var p2: = Time.get_ticks_usec()
		hud.apply_events(events)
		var p3: = Time.get_ticks_usec()
		perf_add("sim_step", p1 - p0)
		perf_add("world_events", p2 - p1)
		perf_add("hud_events", p3 - p2)
	if n > 0:
		var q0: = Time.get_ticks_usec()
		world.sync()
		var q1: = Time.get_ticks_usec()
		hud.refresh()
		var q2: = Time.get_ticks_usec()
		menu.refresh()
		var q3: = Time.get_ticks_usec()
		perf_add("world_sync", q1 - q0)
		perf_add("hud_refresh", q2 - q1)
		perf_add("menu_refresh", q3 - q2)

	sim.now = Market.clock()
	_sync_in -= delta
	if _sync_in <= 0.0:
		_sync_in = 5.0 if menu.is_open("auction") else 15.0
		market.sync()
		var sync_ev: Array = market.take_events()
		if not sync_ev.is_empty():
			hud.apply_events(sync_ev)
			_save_in = minf(_save_in, 1.0)
	_save_in -= delta
	if _save_in <= 0.0:
		_save()





func _net_begin(data: Dictionary) -> void :
	var url: String = str(_args.get("server", playtest_url() if itch else Defs.SERVER_URL))
	var transport: Callable
	if url != "":
		_line = NetHttp.new(get_tree(), url, Defs.SERVER_URL_FALLBACK if url == Defs.SERVER_URL else "")
		transport = _line.send
		_net_user = str(_args.get("user", ""))
		if _net_user == "" and not itch:
			steam = SteamSession.new(get_tree(), _steam_api())
	elif FileAccess.file_exists("res://server/dk_server.gd") or FileAccess.file_exists("res://server/dk_server.gdc"):

		UberData.TEST_ON = OS.is_debug_build() or OS.has_feature("dk_test")
		transport = _local_server(data)
		_net_user = str(_args.get("user", "local"))
	net = NetClient.new(transport)
	if itch and url != "" and _net_user == "":
		net.guest = guest_key()
	net.wait = func(secs: float) -> void : await get_tree().create_timer(secs).timeout
	net.resynced.connect(_on_net_resync)
	net.verified.connect(_on_verified)

	net.removed.connect( func(items: Array) -> void :
		if sim != null:
			menu.show_removed(items), CONNECT_DEFERRED)
	net.dropped.connect(_on_net_dropped)
	net.adopted.connect(_on_net_adopted)
	net.standing_changed.connect(_on_standing, CONNECT_DEFERRED)
	market = NetMarket.new(net, SteamLink.new(acct))
	menu.market = market
	menu.shop_client = ShopClient.new(net, steam)
	menu.shop_client.changed.connect(_on_shop_changed)
	menu.dev_apply = func(d: Dictionary) -> String: return await net.dev(d)
	menu.rank_of = func(board: String, cls: String, page: int = 0) -> Dictionary: return await net.rank(board, cls, page)
	menu.uber_first_of = func(id: String) -> Dictionary: return await net.uber_first(id)
	chars = Defs.empty_slots()
	_start(null)
	if _args.has("steam-check"):
		_steam_check()
		return
	if not transport.is_valid():
		title.show_status(L.t("net_failed"), L.t("net_err_no_server"), false)
		return
	_net_login()




func playtest_url() -> String:
	var path: String = OS.get_executable_path().get_base_dir().path_join("server.txt")
	if not OS.has_feature("editor") and FileAccess.file_exists(path):
		var line: String = FileAccess.get_file_as_string(path).strip_edges().get_slice("\n", 0).strip_edges()
		if line.begins_with("http://") or line.begins_with("https://"):
			return line
	return Defs.PLAYTEST_URL




func guest_key() -> String:
	var path: String = str(_dev.get("guest_file", GUEST_KEY_PATH))
	if FileAccess.file_exists(path):
		var have: String = FileAccess.get_file_as_string(path).strip_edges().to_lower()
		if have.length() == 64 and have.is_valid_hex_number():
			return have
	var key: String = Crypto.new().generate_random_bytes(32).hex_encode()
	var f: = FileAccess.open(path, FileAccess.WRITE)
	if f != null:
		f.store_string(key)
		f.close()
	return key




func _local_server(data: Dictionary) -> Callable:
	var dir: String = str(_args.get("data", ProjectSettings.globalize_path("user://server")))
	var store: RefCounted = load("res://server/dk_store.gd").new(dir)
	_srv_steam = load("res://server/dk_steam.gd").Fake.new(dir + "/fake_steam.json")
	_srv = load("res://server/dk_server.gd").new(store, _srv_steam, true)
	_srv.set("sync_min_ms", 0)
	_srv.set("terms_ver", Defs.TERMS_VER)


	_srv.set("audit_bp", 10000)
	var had: bool = false
	for c: Variant in data.get("chars", []):
		if c != null:
			had = true
	if had and _srv.call("import_account", "dev-local", data["chars"], data["account"]):
		print("Test-Server: Helden aus dem alten Spielstand uebernommen.")
	if _args.has("admin"):
		_open_admin()
	var srv: RefCounted = _srv
	return func(method: String, path: String, token: String, body: Dictionary) -> Dictionary:

		var res: Dictionary = await srv.call("handle", method, path, token, JSON.parse_string(JSON.stringify(body)))
		return JSON.parse_string(JSON.stringify(res))



func _steam_api() -> Object:
	return _dev_override["steam_api"] if _dev_override.has("steam_api") else SteamSession.find_api()



func _steam_ticket() -> String:
	if steam == null:
		return ""
	if steam.start(SteamSession.wanted_app(_args)) != "":
		return ""
	return await steam.ticket()






func _net_sign_in() -> String:
	var err: = ""
	for attempt in 9:
		err = await _net_sign_in_once()
		if not (err in ["busy", "steam_down"]) or net == null:
			return err
		var wait: float = minf(2.0 + attempt * 2.5, 15.0) + randf() * 2.0

		title.show_status(L.t("net_steam_down_wait", [int(ceilf(wait))]) if err == "steam_down" else L.t("net_busy_wait", [int(ceilf(wait))]))
		await get_tree().create_timer(wait).timeout
	return err


func _net_sign_in_once() -> String:
	var ticket: String = await _steam_ticket()
	if steam != null and ticket == "":
		if steam.detail != "":
			print("Steam: %s (%s)" % [steam.error, steam.detail])
		return steam.error
	var err: String = await net.login(ticket, _net_user)
	if steam != null:
		steam.cancel()
	if err == "":
		if menu.shop_client != null:
			menu.shop_client.steam = steam
		_on_shop_changed()
	return err




func _steam_check() -> void :
	if _entering:
		return
	_entering = true
	title.show_status(L.t("steam_check"), L.t("steam_check_sub"))
	if steam == null:
		steam = SteamSession.new(get_tree(), _steam_api())
	var probe: SteamSession = steam
	var app: int = int(_args["steam-check"]) if str(_args["steam-check"]).is_valid_int() else 480
	var err: String = probe.start(app)
	var ticket: String = ""
	if err == "":
		ticket = await probe.ticket()
		err = probe.error
	_entering = false
	if err != "":
		print("Steam check: %s (%s)" % [err, probe.detail])
		title.show_status(L.t("steam_check_bad"), _net_error(err) + ("\n(" + probe.detail + ")" if probe.detail != "" else ""), true)
		return
	print("Steam check: ok, app %d, ticket %d bytes" % [app, ticket.length() / 2])
	title.show_status(L.t("steam_check_ok"), L.t("steam_check_ok_sub") % [probe.persona(), app, ticket.length() / 2])
	probe.cancel()


func _net_login() -> void :
	Trail.note("_net_login")
	if _args.has("steam-check"):
		_steam_check()
		return
	if _entering:
		return
	_entering = true
	if sim != null:
		_last_cur = cur
		_start(null)
	title.show_status(L.t("net_connecting"), L.t("net_local") if _srv != null else L.t("net_connecting_sub"))
	var err: String = await _net_sign_in()
	_entering = false
	if _dev.has("netlog"):
		print("NETLOG login err=", err, " user=", _net_user, " itch=", itch)
	if err != "":
		title.show_status(_fail_head(err), _net_error(err), not (err in NO_RETRY))
		_ban_title(err)
		return
	if _srv_steam != null:

		market.steam = SteamLink.new({"steam": _srv_steam.call("_inv", net.steam_id)})
	(title._head.get_node("Ver") as Label).text = "v%s%s" % [str(ProjectSettings.get_setting("application/config/version", "")), "  ·  local test server" if _srv != null else ("  ·  " + steam.persona() if steam != null and steam.ready else ("  ·  " + L.t("playtest_badge") if itch else ""))]
	menu.account_note = net.steam_id if itch else ""
	if net.terms_needed():

		title.show_terms()
		if _dev.has("autoplay"):
			_on_terms_accepted()
		return
	_net_ready()



func _on_terms_accepted() -> void :
	if _entering or net == null or net.token == "":
		return
	_entering = true
	title.show_status(L.t("terms_saving"))
	var err: String = await net.accept_terms(TermsView.version())
	_entering = false
	if err != "":
		Sfx.play("error")
		title.show_status(_fail_head(err), _net_error(err), not (err in NO_RETRY))
		_ban_title(err)
		return
	_net_ready()



func _net_ready() -> void :
	if _dev.has("netlog"):
		print("NETLOG ready chars=", net.chars.size())
	title.set_chars(_summaries(), _last_cur)
	title.show_list()
	if _dev.has("autoplay"):
		title.start_home()
		_net_enter(0, "" if net.chars[0] != null else str(_dev["autoplay"]), "Auto")





func _open_admin() -> void :
	var port: int = int(str(_args["admin"])) if str(_args["admin"]).is_valid_int() else 8787
	_srv.set("admin", load("res://server/dk_admin.gd").new(_srv, "dev"))
	_srv_http = load("res://server/dk_http.gd").new(_srv)
	var err: int = _srv_http.call("listen", port, "127.0.0.1")
	if err != OK:
		_srv_http = null
		printerr("Admin page: port %d on 127.0.0.1 cannot be opened (error %d)." % [port, err])
		return
	print("Admin page of the local test server: http://127.0.0.1:%d/admin  (key: dev)" % port)
	if not _dev.has("no-browser"):
		OS.shell_open("http://127.0.0.1:%d/admin" % port)




func _fail_head(code: String) -> String:
	if code == "banned":
		return L.t("net_banned_head")
	if code in ["client_outdated", "terms_version"]:
		return L.t("net_update")
	if code in ["network", "timeout", "busy", "unreachable", ""] or not L.has("net_err_" + code):
		return L.t("net_offline")
	return L.t("net_failed")




func _ban_title(code: String) -> void :
	if code != "banned":
		title.set_ban({})
		return
	var perm: bool = net != null and bool(net.ban.get("permanent", false))
	title.set_ban({"permanent": perm, "text": _net_error("banned")})
	if _dev.has("banopen"):
		title.start_home()


func _net_error(code: String) -> String:
	if code == "banned" and net != null and not net.ban.is_empty():

		var cno: String = str(net.ban.get("case", ""))
		var case_txt: String = ("\n" + L.t("net_ban_case") % cno) if cno != "" else ""
		if bool(net.ban["permanent"]):
			return L.t("net_err_banned_perm") + case_txt
		var left: int = maxi(60, int(net.ban["remaining"]))
		var span: String = ("%d d %d h" % [left / 86400, left % 86400 / 3600]) if left >= 86400 else (("%d h %d min" % [left / 3600, left % 3600 / 60]) if left >= 3600 else "%d min" % (left / 60))
		return L.t("net_err_banned_for") % span + case_txt
	var key: String = "net_err_" + code
	if code == "client_outdated" and itch:
		key = "net_err_client_outdated_itch"
	return L.t(key) if L.has(key) else L.t("net_err_network")




var _queue_slot: = -1


func _queue_wait(slot: int, cls: String, hero_name: String) -> void :
	_queue_slot = slot
	var q: Dictionary = net.queue
	var eta: int = int(q.get("eta_s", 0))
	var eta_txt: String = L.t("net_queue_soon") if eta < 60 else L.t("net_queue_min") % int(ceil(eta / 60.0))
	title.show_status(L.t("net_queue_head"), L.t("net_queue_sub") % [int(q.get("pos", 1)), eta_txt], true, L.t("net_queue_leave"))
	await get_tree().create_timer(float(q.get("retry_s", 5))).timeout
	if _queue_slot != slot or net == null or net.token == "":
		return
	_net_enter(slot, cls, hero_name, true)


func _on_title_retry() -> void :
	_auto_gen += 1
	_auto_back = -1
	if _queue_slot >= 0:
		_queue_slot = -1
		title.show_list()
		return
	_net_login()


func _net_enter(slot: int, cls: String = "", hero_name: String = "", from_queue: bool = false) -> void :
	if _entering or net == null or net.token == "":
		return
	if not from_queue:
		_queue_slot = -1
	_entering = true
	if not from_queue:
		title.show_status(L.t("net_loading"))
	var use_vet: bool = cls != "" and title.vet_pick
	var err: String = await net.create(slot, cls, hero_name.strip_edges().left(Defs.NAME_MAX), use_vet) if cls != "" else await net.select(slot)
	_entering = false
	if use_vet and err == "":

		title.vet_pick = false
		title.shop_info["vet"] = maxi(0, int(title.shop_info.get("vet", 0)) - 1)
		if typeof(net.shop.get("shop")) == TYPE_DICTIONARY:
			net.shop["shop"]["vet"] = maxi(0, int(net.shop["shop"].get("vet", 0)) - 1)
	if err == "queue":
		_queue_wait(slot, cls, hero_name)
		return
	if from_queue and _queue_slot != slot:
		if err == "":
			net.leave()
		return
	_queue_slot = -1
	if err != "":
		Sfx.play("error")
		if err == "terms":

			net.terms = 0
			title.show_terms()
			return
		if err in ["network", "session", "busy"]:
			title.show_status(_fail_head(err), _net_error(err), true)

			if _auto_back >= 0 and slot == _auto_back:
				_auto_reconnect(slot, err)
		else:
			title.show_list()
			if cls != "":
				title.show_create(slot)
			title._flash(L.t("err_" + err) if L.has("err_" + err) else L.t("net_err_network"))
		return
	cur = slot
	_last_cur = slot
	_auto_back = -1
	_acc = 0.0
	_start(net.sim)
	_show_offline()




func _net_reenter() -> void :
	var back: int = cur
	_entering = true
	_last_cur = cur
	_start(null)
	title.show_status(L.t("net_reconnect"))
	var err: String = await net.leave()
	_entering = false
	if err != "":
		_on_net_dropped("session")
		return
	_net_enter(back)



func _death_key() -> String:
	return "%s|%s" % [str(sim.st["hero"].get("name", "")), str(sim.st["hero"]["cls"])] if sim != null else ""



func _keep_deaths() -> void :
	if sim == null or clog.death_n == _deaths_saved:
		return
	_deaths_saved = clog.death_n
	var all: Dictionary = settings["deaths"] if typeof(settings.get("deaths")) == TYPE_DICTIONARY else {}
	all[_death_key()] = clog.deaths.slice(0, 10)

	while all.size() > 8:
		all.erase(all.keys()[0])
	settings["deaths"] = all
	_save_in = minf(_save_in, 3.0)




func _show_offline() -> void :
	if sim == null or not sim.st.has("last_off"):
		return
	var r: Dictionary = sim.st["last_off"]
	sim.st.erase("last_off")
	if int(r.get("minutes", 0)) <= 0 and not r.get("locked", false):
		return
	menu.show_offline(r)



func _on_net_adopted(_same: bool) -> void :
	if sim == null or net.sim == null:
		return
	sim = net.sim
	market.sim = sim
	sim.now = Market.clock()
	sim.st.erase("last_off")
	world.resync()
	menu.invalidate()
	hud.refresh()




func _on_verified(ids: Array) -> void :
	if sim == null:
		return
	var names: Array = []
	for id: Variant in ids:
		var it: Variant = sim.find_item(int(id))
		if it != null:
			names.append(L.item_name(it))
	if names.size() == 1:
		hud.toast(L.t("verify_ok_1", [names[0]]), UITheme.GREEN)
	elif names.size() > 1:
		hud.toast(L.t("verify_ok_n", [names.size()]), UITheme.GREEN)
	menu._detail_sig = ""
	menu.refresh()


func _on_net_resync(reason: String) -> void :
	if sim != null and reason in ["mismatch", "speed", "act"] and not menu.removed_shown():
		hud.toast(L.t("net_resync"), UITheme.GOLD)



func _on_net_dropped(reason: String) -> void :
	if _entering:
		return
	var back: int = cur if sim != null else _last_cur
	if reason == "replaced":


		_last_cur = cur if sim != null else _last_cur
		_start(null)
		title.show_status(L.t("net_replaced"), L.t("net_err_session_replaced"), true, L.t("net_play_here"))
		return
	if reason == "banned":
		_last_cur = cur
		_start(null)
		title.show_status(L.t("net_banned_head"), _net_error("banned"), false)
		_ban_title("banned")
		return
	_entering = true
	if sim != null:
		_last_cur = cur
		_start(null)
	title.show_status(L.t("net_reconnect"))
	_auto_back = back


	await get_tree().create_timer(randf_range(0.5, 6.0)).timeout
	var err: String = await _net_sign_in()
	_entering = false
	if err != "":
		title.show_status(_fail_head(err), _net_error(err), not (err in NO_RETRY))
		_ban_title(err)


		if not (err in NO_RETRY):
			_auto_reconnect(back, err)
		return
	_reconnect_done(back)


func _reconnect_done(back: int) -> void :
	if net.terms_needed():
		title.show_terms()
		return
	if back >= 0 and back < net.chars.size() and net.chars[back] != null:
		_net_enter(back)
	else:
		title.set_chars(_summaries(), _last_cur)
		title.show_list()


const AUTO_RETRY_S: = 30
var _auto_gen: = 0
var _auto_back: = -1


func _auto_reconnect(back: int, err: String) -> void :
	_auto_gen += 1
	var gen: int = _auto_gen
	var first: = true
	while true:


		var left: int = (10 if first else AUTO_RETRY_S) + randi_range(0, 6)
		first = false
		while left > 0:
			if gen != _auto_gen or _entering or sim != null or title.view != "status":
				return
			title.status_sub.text = _net_error(err) + "\n" + L.t("net_auto_retry", [left])
			await get_tree().create_timer(1.0).timeout
			left -= 1
		if gen != _auto_gen or _entering or sim != null:
			return
		_entering = true
		title.show_status(L.t("net_reconnect"))
		err = await _net_sign_in()
		_entering = false
		if gen != _auto_gen:
			return
		if err == "":
			_reconnect_done(back)
			return
		title.show_status(_fail_head(err), _net_error(err), not (err in NO_RETRY))
		_ban_title(err)
		if err in NO_RETRY:
			return



func _net_process(delta: float) -> void :
	if _srv != null:
		_srv_tick += delta
		if _srv_tick >= 5.0:
			_srv_tick = 0.0
			_srv.call("housekeeping")
	if _srv_http != null:
		_srv_http.call("poll")
	_save_in -= delta
	if _save_in <= 0.0:
		_save()
	if sim == null:
		return
	if delta > 90.0 and not _entering and not net.hold:

		_net_reenter()
		return
	net.pump()


	_acc = minf(_acc + delta, 0.5)
	if tut != null and tut.active:
		_acc = 0.0
	var n: = 0
	while _acc >= 0.1 and n < 5 and sim != null:
		_acc -= 0.1
		n += 1
		var events: Array = net.step()
		for e: Dictionary in events:

			if str(e.get("e", "")) == "loot" and int(e.get("i", -1)) >= 0 and not bool(e.get("sold", false)) and not bool(e.get("salv", false)) and typeof(e.get("item")) == TYPE_DICTIONARY:
				net.note_loot(e["item"])
		world.apply_events(events)
		hud.apply_events(events)
	if sim == null:
		return
	if n > 0:
		world.sync()
		hud.refresh()
		menu.refresh()

	_stall_t = _stall_t + delta if (net.is_stalled or net.lost) else 0.0
	_net_note.visible = _stall_t > 1.5
	sim.now = Market.clock()

	_sync_in -= delta
	if _sync_in <= 0.0 and net.market_on and not net.hold and (menu.is_open("auction") or menu.is_open("mail")):
		_sync_in = 15.0
		_net_sync()


func _net_sync() -> void :
	await market.sync()
	if sim == null:
		return
	var ev: Array = market.take_events()
	if not ev.is_empty():
		hud.apply_events(ev)
	menu.invalidate()





func _grant_offline(secs: int) -> void :
	sim.apply_intent({"a": "offline", "secs": secs})

	var r: Dictionary = sim.st.get("last_off", {})
	sim.st.erase("last_off")
	if r.is_empty():
		return
	world.refresh_layout()
	hud.refresh()
	menu.show_offline(r)
	_save()




var _listall_on: = false
func _dev_listall() -> void :
	var kon: bool = str(_dev["listall"]) == "kon"
	await get_tree().create_timer(1.0).timeout
	for d: Dictionary in [{"c": "level", "n": 70}, {"c": "gold", "n": 1000000000}, {"c": "clearinv"}]:
		d["a"] = "dev"
		await net.dev(d)
	menu.open("trade")
	await get_tree().create_timer(1.0).timeout
	var tv: TradeView = menu.trade_view
	var ids: Array = KonData.ORDER if kon else BlessData.ORDER
	var ok: = 0
	var bad: Array = []
	for bid: String in ids:
		await get_tree().create_timer(4.0).timeout
		var e0: String = await net.dev({"a": "dev", "c": "kon" if kon else "bless", "id": bid})
		while e0 == "rate":
			await get_tree().create_timer(3.0).timeout
			e0 = await net.dev({"a": "dev", "c": "kon" if kon else "bless", "id": bid})
		var it: Variant = null
		for x: Dictionary in sim.st["inv"]:
			if str(x.get("kon" if kon else "bl", "")) == bid and (it == null or int(x["id"]) > int(it["id"])):
				it = x
		if it == null:
			bad.append("%s: nicht bekommen (%s)" % [bid, e0])
			continue
		tv.open_lister()
		tv.lister._pick(it)
		tv.lister.price.text = "100000"
		tv.lister.dur = 0
		tv.lister.refresh()
		await get_tree().process_frame
		var pre: String = tv.lister.error()
		var listed: = false
		for attempt in 4:
			tv.lister.b_list.pressed.emit()
			var t0: int = Time.get_ticks_msec()
			await get_tree().process_frame
			await get_tree().process_frame
			while tv.busy and Time.get_ticks_msec() - t0 < 8000:
				await get_tree().process_frame
			await get_tree().create_timer(0.3).timeout
			listed = sim.find_item(int(it["id"])) == null
			if listed or tv.msg != L.t("err_rate"):
				break
			await get_tree().create_timer(6.0).timeout
			tv.open_lister()
			tv.lister._pick(it)
			tv.lister.price.text = "100000"
			tv.lister.dur = 0
			tv.lister.refresh()
		var row: Dictionary = {}
		for r: Dictionary in tv.view.get("mine", []):
			row = r
		print("LISTALL %s %s: %s (vorher '%s', msg '%s')" % [bid, L.item_name(it), "OK" if listed else "NICHT eingestellt", pre, tv.msg])
		if listed:
			ok += 1
		else:
			bad.append("%s: %s / %s" % [bid, pre, tv.msg])

		for r2: Dictionary in tv.view.get("mine", []):
			await menu._trade_act("cancel", {"lid": int(r2["lid"])})
		await menu._trade_act("collect", {})
		while await net.dev({"a": "dev", "c": "clearinv"}) == "rate":
			await get_tree().create_timer(3.0).timeout
	print("LISTALL FERTIG: %d von %d eingestellt, Probleme: %s" % [ok, ids.size(), str(bad)])
	get_tree().quit()
