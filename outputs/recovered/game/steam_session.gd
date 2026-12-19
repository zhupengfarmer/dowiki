class_name SteamSession
extends RefCounted



















var ticket_wait_ms: = 10000
var settle_ms: = 6000
const RETRY_MS: = 300
const RESULT_OK: = 1

var api: Object
var app_id: = 0
var ready: = false
var error: = ""
var detail: = ""
var _tree: SceneTree
var _handle: = 0
var _got: = {}
var _hooked: = false
var overlay_on: = false


func _init(scene_tree: SceneTree, steam_api: Object) -> void :
	_tree = scene_tree
	api = steam_api



static func find_api() -> Object:
	return Engine.get_singleton("Steam") if Engine.has_singleton("Steam") else null




static func wanted_app(args: Dictionary) -> int:
	if str(args.get("steam-app", "")).is_valid_int():
		return int(args["steam-app"])
	var from_steam: String = OS.get_environment("SteamAppId")
	if from_steam.is_valid_int() and int(from_steam) > 0:
		return int(from_steam)
	return Defs.STEAM_APPID


func _fail(code: String, what: String = "") -> String:
	error = code
	detail = what
	return code



func start(app: int) -> String:
	if ready and app == app_id:
		return ""
	ready = false
	error = ""
	detail = ""
	if api == null:
		return _fail("steam_missing")
	if app <= 0:
		return _fail("steam_no_app")
	if not bool(api.call("isSteamRunning")):
		return _fail("steam_off")
	var res: Variant = api.call("steamInitEx", app, false)
	var status: int = int(res.get("status", 1)) if typeof(res) == TYPE_DICTIONARY else 1
	if status != 0:

		var verbal: String = str(res.get("verbal", "")) if typeof(res) == TYPE_DICTIONARY else ""
		if status == 2:
			return _fail("steam_off", verbal)

		if status == 3 or (verbal.begins_with("No Steam") and verbal.length() < 40):
			return _fail("steam_old", verbal)
		return _fail("steam_init", verbal)
	app_id = app
	if not _hooked:
		api.connect("get_ticket_for_web_api", _on_ticket)

		if api.has_signal("microtransaction_auth_response"):
			api.connect("microtransaction_auth_response", _on_txn)
		if api.has_signal("overlay_toggled"):
			api.connect("overlay_toggled", _on_overlay)
		if api.has_signal("steam_shutdown"):
			api.connect("steam_shutdown", _on_steam_shutdown)
		_hooked = true
	ready = true
	return ""


func _on_overlay(active: bool, _user: bool = false, _app: int = 0) -> void :
	overlay_on = active




const ALIVE_CHECK_MS: = 5000
var _alive_at: = 0
var _gone: = false

func _on_steam_shutdown() -> void :
	_gone = true


func steam_gone() -> bool:
	if not ready:
		return false
	if _gone:
		return true
	var t: int = Time.get_ticks_msec()
	if t - _alive_at < ALIVE_CHECK_MS:
		return false
	_alive_at = t
	if not bool(api.call("isSteamRunning")):
		_gone = true
	return _gone



func poll() -> void :
	if ready:
		api.call("run_callbacks")


var _txn: = {}


func _on_txn(_app: int, order: int, authorized: bool) -> void :
	_txn[order] = authorized



func wait_txn(order: int, wait_ms: int) -> int:
	if not ready:
		return -1
	var t0: int = Time.get_ticks_msec()
	while not _txn.has(order) and Time.get_ticks_msec() - t0 < wait_ms:
		poll()
		await _tree.process_frame
	if not _txn.has(order):
		return -1
	return 1 if bool(_txn[order]) else 0



func country() -> String:
	return str(api.call("getIPCountry")) if ready and api.has_method("getIPCountry") else ""


func _on_ticket(handle: int, result: int, size: int, buffer: PackedByteArray) -> void :
	_got[handle] = {"result": result, "data": buffer.slice(0, size) if size > 0 and size < buffer.size() else buffer}





func ticket() -> String:
	if not ready:
		return ""
	cancel()
	var t0: int = Time.get_ticks_msec()
	while true:
		var out: String = await _ticket_once()
		if out != "" or detail == "timeout" or Time.get_ticks_msec() - t0 >= settle_ms:
			return out
		var p0: int = Time.get_ticks_msec()
		while Time.get_ticks_msec() - p0 < RETRY_MS:
			poll()
			await _tree.process_frame
	return ""


func _ticket_once() -> String:
	error = ""
	detail = ""
	if not bool(api.call("loggedOn")):
		_fail("steam_offline")
		return ""
	_got.clear()
	var handle: int = int(api.call("getAuthTicketForWebApi", Defs.STEAM_IDENTITY))
	if handle == 0:
		_fail("steam_no_ticket", "no handle")
		return ""
	_handle = handle
	var t0: int = Time.get_ticks_msec()
	while not _got.has(handle) and Time.get_ticks_msec() - t0 < ticket_wait_ms:
		poll()
		if _got.has(handle):
			break
		await _tree.process_frame
	if not _got.has(handle):
		cancel()
		_fail("steam_no_ticket", "timeout")
		return ""
	var got: Dictionary = _got[handle]
	var data: PackedByteArray = got["data"]
	if int(got["result"]) != RESULT_OK or data.is_empty():
		cancel()
		_fail("steam_no_ticket", "result %d" % int(got["result"]))
		return ""
	return data.hex_encode()



func cancel() -> void :
	if _handle != 0 and api != null:
		api.call("cancelAuthTicket", _handle)
	_handle = 0



func persona() -> String:
	return str(api.call("getPersonaName")) if ready else ""


func steam_id() -> String:
	return str(api.call("getSteamID")) if ready else ""


func shutdown() -> void :
	cancel()
	if ready:
		api.call("steamShutdown")
	ready = false
