class_name SteamLink
extends RefCounted











var acct: Dictionary


func _init(account: Dictionary) -> void :
	acct = account



func is_live() -> bool:
	return false



func add(gid: String) -> String:
	if Items.from_game_id(gid).is_empty():
		return ""
	var box: Dictionary = acct["steam"]
	var iid: = "L%d" % int(box["n"])
	box["n"] = int(box["n"]) + 1
	box["items"].append({"iid": iid, "gid": gid})
	return iid



func consume(iid: String) -> bool:
	var items: Array = acct["steam"]["items"]
	for i in items.size():
		if str(items[i]["iid"]) == iid:
			items.remove_at(i)
			return true
	return false



func inventory() -> Array:
	return acct["steam"]["items"].duplicate(true)



static func inventory_url() -> String:
	return "https://steamcommunity.com/my/inventory/#%d_2" % Defs.STEAM_APPID if Defs.STEAM_APPID > 0 else ""


static func market_url() -> String:
	return "https://steamcommunity.com/market/search?appid=%d" % Defs.STEAM_APPID if Defs.STEAM_APPID > 0 else ""
