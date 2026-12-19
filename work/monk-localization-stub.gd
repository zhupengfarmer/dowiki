# Compile-only adapter for unused TradeHouse display helpers.
# No trade, item-search or localization helpers are called by combat tests.
class_name L
extends RefCounted
const ITEM_LINE_ORDER: Array = []
static func t(key: String) -> String:
	return key
static func has(_key: String) -> bool:
	return false
static func item_name(_item: Dictionary) -> String:
	return "Unused offline display helper"
