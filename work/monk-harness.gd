extends SceneTree

func _init() -> void:
	print("ENGINE ", Engine.get_version_info())
	var sim = Sim.new(Sim.new_state(12345, "monk", "Offline test"))
	print("SMOKE ", JSON.stringify({"stats":sim.hs,"class":sim.st.hero.cls,"user_dir":OS.get_user_data_dir()}))
	quit(0)
