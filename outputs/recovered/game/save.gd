class_name SaveGame
extends RefCounted



const PATH: = "user://save.json"


const VERSION: = 3
const SLOTS: = Defs.CHAR_SLOTS






static func load_file(path: String = PATH) -> Dictionary:
	var out: = {"chars": [], "cur": -1, "saved_at": 0, "account": Account.empty()}
	for i in SLOTS:
		out["chars"].append(null)
	if not FileAccess.file_exists(path):
		return out
	var f: = FileAccess.open(path, FileAccess.READ)
	if f == null:
		return out
	var data: Variant = JSON.parse_string(f.get_as_text())
	if typeof(data) != TYPE_DICTIONARY:
		return out
	if data.has("settings") and typeof(data["settings"]) == TYPE_DICTIONARY:
		out["settings"] = data["settings"]
	out["saved_at"] = int(data.get("saved_at", 0))
	if data.has("chars") and typeof(data["chars"]) == TYPE_ARRAY:
		for i in mini(SLOTS, data["chars"].size()):
			if typeof(data["chars"][i]) == TYPE_DICTIONARY:
				out["chars"][i] = data["chars"][i]
		out["cur"] = int(data.get("cur", -1))
	elif data.has("state") and typeof(data["state"]) == TYPE_DICTIONARY:
		out["chars"][0] = data["state"]
		out["cur"] = 0
	if int(out["cur"]) < 0 or int(out["cur"]) >= SLOTS or out["chars"][int(out["cur"])] == null:
		out["cur"] = -1
	if typeof(data.get("account")) == TYPE_DICTIONARY:
		out["account"] = Account.normalize(data["account"])
	else:

		out["account"] = Account.from_chars(out["chars"])
		out["merged"] = true
	Account.adopt_minions(out["account"], out["chars"])
	return out


static func save_file(chars: Array, cur: int, settings: Dictionary, account: Dictionary, path: String = PATH) -> void :
	var data: = {"v": VERSION, "saved_at": int(Time.get_unix_time_from_system()), "settings": settings, "chars": chars, "cur": cur, "account": account}
	var tmp: = path + ".tmp"
	var f: = FileAccess.open(tmp, FileAccess.WRITE)
	if f == null:
		return
	f.store_string(JSON.stringify(data))
	f.close()

	DirAccess.rename_absolute(ProjectSettings.globalize_path(tmp), ProjectSettings.globalize_path(path))
