class_name Trail






const LOCK: = "user://running.lock"
static var _last: = ""
static var _repeat: = 0


static func note(msg: String) -> void :
	if msg == _last:
		_repeat += 1
		return
	if _repeat > 0:
		print("[trail]   ... x%d" % (_repeat + 1))
	_repeat = 0
	_last = msg
	print("[trail %s %.1fs] %s" % [Time.get_time_string_from_system(), Time.get_ticks_msec() / 1000.0, msg])


static func start(build: String) -> void :
	if FileAccess.file_exists(LOCK):
		var prev: = FileAccess.get_file_as_string(LOCK)
		print("[trail] !!! letzte Sitzung endete NICHT sauber (Absturz?) - gestartet: %s" % prev.strip_edges())
	var f: = FileAccess.open(LOCK, FileAccess.WRITE)
	if f != null:
		f.store_string("%s  build %s" % [Time.get_datetime_string_from_system(), build])
		f.close()
	note("start build %s, %s, %s, Bildschirme %d" % [build, OS.get_name(), RenderingServer.get_video_adapter_name(), DisplayServer.get_screen_count()])


static func clean_exit(why: String) -> void :
	note("ende: " + why)
	if FileAccess.file_exists(LOCK):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(LOCK))
