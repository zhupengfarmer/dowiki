class_name NetHttp
extends RefCounted





const TIMEOUT_MS: = 10000
const TIMEOUT_OP_MS: = 30000

var host: = "127.0.0.1"
var port: = 8787
var tls: = false

var _alts: Array = []
var _alt_i: = 0
var _tree: SceneTree
var _http: = HTTPClient.new()
var _busy: = false



func _init(scene_tree: SceneTree, url: String, fallback: String = "") -> void :
	_tree = scene_tree
	_alts = [_parse(url)]
	if fallback != "" and fallback != url:
		_alts.append(_parse(fallback))
	_use(0)


static func _parse(url: String) -> Array:
	var t: bool = url.begins_with("https://")
	var rest: String = url.trim_prefix("https://").trim_prefix("http://").trim_suffix("/")
	var at: int = rest.rfind(":")
	if at > 0 and rest.substr(at + 1).is_valid_int():
		return [rest.left(at), int(rest.substr(at + 1)), t]
	return [rest, 443 if t else 80, t]


func _use(i: int) -> void :
	_alt_i = i
	host = str(_alts[i][0])
	port = int(_alts[i][1])
	tls = bool(_alts[i][2])


func _connect() -> bool:
	if await _connect_one():
		return true

	if _alts.size() > 1:
		_use((_alt_i + 1) % _alts.size())
		return await _connect_one()
	return false


func _connect_one() -> bool:
	if _http.get_status() in [HTTPClient.STATUS_CONNECTED]:
		return true
	_http.close()
	if _http.connect_to_host(host, port, TLSOptions.client() if tls else null) != OK:
		return false
	var t0: int = Time.get_ticks_msec()
	while _http.get_status() in [HTTPClient.STATUS_RESOLVING, HTTPClient.STATUS_CONNECTING]:
		_http.poll()
		if Time.get_ticks_msec() - t0 > TIMEOUT_MS:
			_http.close()
			return false
		await _tree.process_frame
	return _http.get_status() == HTTPClient.STATUS_CONNECTED


func send(method: String, path: String, token: String, body: Dictionary) -> Dictionary:
	while _busy:
		await _tree.process_frame
	_busy = true
	var res: Dictionary = await _send_once(method, path, token, body)
	if int(res["status"]) == 0 and not res.get("sent", false):



		_http.close()
		res = await _send_once(method, path, token, body)
	_http.poll()
	if int(res["status"]) == 0:
		_http.close()
	_busy = false
	return res


func _send_once(method: String, path: String, token: String, body: Dictionary) -> Dictionary:
	var none: = {"status": 0, "body": {"error": "network"}}
	_http.poll()
	if not await _connect():
		return none
	var headers: PackedStringArray = ["Content-Type: application/json", "Accept: application/json"]
	if token != "":
		headers.append("Authorization: Bearer " + token)
	var text: String = JSON.stringify(body) if method != "GET" else ""
	if _http.request(HTTPClient.METHOD_GET if method == "GET" else HTTPClient.METHOD_POST, path, headers, text) != OK:
		return none
	none = {"status": 0, "body": {"error": "network"}, "sent": true}
	var t0: int = Time.get_ticks_msec()
	var limit: int = TIMEOUT_OP_MS if path == "/op" else TIMEOUT_MS
	while _http.get_status() == HTTPClient.STATUS_REQUESTING:
		_http.poll()
		if Time.get_ticks_msec() - t0 > limit:
			_http.close()
			return none
		await _tree.process_frame
	if not _http.get_status() in [HTTPClient.STATUS_BODY, HTTPClient.STATUS_CONNECTED]:
		return none
	var code: int = _http.get_response_code()
	var data: = PackedByteArray()
	while _http.get_status() == HTTPClient.STATUS_BODY:
		_http.poll()
		var chunk: PackedByteArray = _http.read_response_body_chunk()
		if chunk.is_empty():
			if Time.get_ticks_msec() - t0 > limit:
				_http.close()
				return none
			await _tree.process_frame
		else:
			data.append_array(chunk)
	var parser: = JSON.new()
	var parsed: Variant = parser.data if parser.parse(data.get_string_from_utf8()) == OK else null
	return {"status": code, "body": parsed if typeof(parsed) == TYPE_DICTIONARY else {}}
