extends SceneTree
func _initialize() -> void:
	var input: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://crafting-cases.json"))
	var cases: Array = input.cases
	var results: Array = []
	for row: Dictionary in cases:
		var actual: Array = Items.craft_dmg_types({"cls":row.origin},row.hero)
		var a: Array = actual.duplicate()
		var b: Array = row.expected.duplicate()
		a.sort()
		b.sort()
		results.append({"hero":row.hero,"origin":row.origin,"actual":actual,"expected":row.expected,"pass":a==b})
	var f = FileAccess.open("res://crafting-results.json",FileAccess.WRITE)
	var allowed: Dictionary = {}
	for key: String in input.stats:
		allowed[key] = []
		for cls: String in input.classes:
			if Defs.stat_allowed(key,cls): allowed[key].append(cls)
	f.store_string(JSON.stringify({"cases":results,"allowed":allowed,"types":Defs.CLASS_DMG_TYPES}))
	quit()
