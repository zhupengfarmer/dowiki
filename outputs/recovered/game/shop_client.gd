class_name ShopClient
extends RefCounted





signal changed

const WAIT_MS: = 15 * 60 * 1000

var net: NetClient
var steam: SteamSession
var busy: = false


func _init(client: NetClient, session: SteamSession) -> void :
	net = client
	steam = session


func active() -> bool:
	return bool(net.shop.get("shop_on", false)) and ShopData.active()


func shop() -> Dictionary:
	return ShopData.norm(net.shop.get("shop", {}))


func skins() -> Dictionary:
	return net.shop.get("skins", {}) if typeof(net.shop.get("skins")) == TYPE_DICTIONARY else {}





func currency() -> String:
	var cur: String = str(net.shop.get("cur", ""))
	if cur in ["EUR", "USD", "GBP"]:
		return cur
	if cur != "":
		return "USD"
	return ShopView.currency_for(steam.country()) if steam != null else "EUR"



func test_mode() -> bool:
	return bool(net.shop.get("test", false))


func refresh() -> String:
	var err: String = await net.shop_call("view")
	changed.emit()
	return err


func check() -> String:
	var err: String = await net.shop_call("check")
	changed.emit()
	return err


func buy(id: String) -> String:
	if busy:
		return "busy"
	busy = true
	var err: String = await net.shop_call("buy", {"id": id})
	busy = false
	changed.emit()
	return err



func purchase(pack_id: String) -> String:
	if busy:
		return "busy"
	busy = true
	changed.emit()
	var err: String = await net.shop_call("txn", {"pack": pack_id, "lang": L.lang})
	var order: int = net.last_order
	if err == "" and order > 0 and steam != null and steam.ready:
		var auth: int = await steam.wait_txn(order, WAIT_MS)
		if auth == 0:
			busy = false
			changed.emit()
			return "txn_cancel"
	if err == "":
		err = await net.shop_call("done", {"order": order})

		var tries: = 0
		while err == "txn_wait" and tries < 4:
			tries += 1
			await Engine.get_main_loop().create_timer(1.5).timeout
			err = await net.shop_call("done", {"order": order})
	busy = false
	changed.emit()
	return err
