extends SceneTree
func _initialize() -> void:
	var input: Array = JSON.parse_string(FileAccess.get_file_as_string("res://legacy-pet-values.json"))
	var rows: Array = []
	for v: int in input:
		var hero: Dictionary = {"cube":{"s":[{"k":"minion_bp","v":v}]}}
		Items.minion_nerf_walk(hero)
		rows.append({"old":v,"current":hero.cube.s[0].v})
	FileAccess.open("res://legacy-pet-results.json",FileAccess.WRITE).store_string(JSON.stringify(rows))
	quit()
