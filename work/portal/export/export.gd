extends SceneTree

func _initialize() -> void:
	call_deferred("_export")

func _export() -> void:
	var args: PackedStringArray = OS.get_cmdline_user_args()
	var request_path: String = args[0]
	var config: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(request_path))
	var ok: bool = ProjectSettings.load_resource_pack(str(config["pck"]), false)
	if not ok:
		push_error("Cannot mount requested game pack")
		quit(1)
		return
	var records: Array = []
	var failed: int = 0
	for request: Dictionary in config["requests"]:
		var source: String = str(request["source"])
		var texture: Texture2D = load(source) as Texture2D
		var record: Dictionary = {"source": source, "file": request["file"]}
		if texture == null:
			record["error"] = "Texture load failed"
			failed += 1
		else:
			var img: Image = texture.get_image()
			if img == null:
				record["error"] = "Image unavailable"
				failed += 1
			else:
				if request.has("frame"):
					var frame: Dictionary = request["frame"]
					var scale_factor: int = maxi(1, img.get_width() / (int(frame["count"]) * int(frame["width"])))
					img = img.get_region(Rect2i(0, 0, int(frame["width"]) * scale_factor, int(frame["height"]) * scale_factor))
					var used: Rect2i = img.get_used_rect()
					if used.size.x > 0 and used.size.y > 0:
						img = img.get_region(used)
					record["transform"] = "First idle animation frame, transparent border cropped"
				record["width"] = img.get_width()
				record["height"] = img.get_height()
				var err: int = img.save_png(str(request["destination"]))
				record["save_error"] = err
				if err != OK:
					failed += 1
		records.append(record)
	var result: Dictionary = {"mounted": ok, "total": records.size(), "failed": failed, "records": records}
	var log_file: FileAccess = FileAccess.open(str(config["log"]), FileAccess.WRITE)
	log_file.store_string(JSON.stringify(result, "  "))
	log_file.close()
	print("MONK_IMAGE_EXPORT ", records.size(), " failed=", failed)
	quit(1 if failed > 0 else 0)
