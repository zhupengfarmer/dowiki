class_name RichTip
extends RefCounted







const MAX_W: = 360.0
const GOLD_SOFT: = Color("f0d79a")


static func install(tree: SceneTree) -> void :
	if not tree.node_added.is_connected(_on_node_added):
		tree.node_added.connect(_on_node_added)


static func _on_node_added(n: Node) -> void :
	if n is Label and (n as Label).theme_type_variation == &"TooltipLabel":
		_restyle.call_deferred(n as Label)


static func _restyle(l: Label) -> void :
	if not is_instance_valid(l) or l.get_meta("rich", false):
		return
	var panel: = l.get_parent() as Window
	if panel == null:
		return
	var text: String = l.text
	if text.strip_edges() == "":
		return
	l.set_meta("rich", true)
	var box: = VBoxContainer.new()
	box.add_theme_constant_override("separation", 3)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var lines: PackedStringArray = text.split("\n")
	var head: String = lines[0]
	var key: = ""
	for sep: String in ["  ·  ", " · "]:
		var k: int = head.find(sep)
		if k >= 0:
			key = head.substr(k + sep.length()).strip_edges()
			head = head.substr(0, k).strip_edges()
			break

	var top: = HBoxContainer.new()
	top.add_theme_constant_override("separation", 10)
	top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var title: = Label.new()
	title.text = head
	title.add_theme_font_override("font", UITheme.font_bold)
	title.add_theme_font_size_override("font_size", 15)
	title.add_theme_color_override("font_color", GOLD_SOFT if lines.size() > 1 or key != "" else UITheme.TEXT)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if UITheme.font_bold.get_string_size(head, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x > MAX_W:
		title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		title.custom_minimum_size.x = MAX_W - 60.0
	top.add_child(title)
	if key != "":
		top.add_child(_keycap(key))
	box.add_child(top)
	if lines.size() > 1:
		var rule: = ColorRect.new()
		rule.custom_minimum_size = Vector2(0, 1)
		rule.color = Color(UITheme.BORDER_HI, 0.45)
		rule.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(rule)
		var body: = RichTextLabel.new()
		body.bbcode_enabled = true
		body.fit_content = true
		body.scroll_active = false
		body.mouse_filter = Control.MOUSE_FILTER_IGNORE
		body.add_theme_font_size_override("normal_font_size", 14)
		body.add_theme_font_size_override("bold_font_size", 14)
		body.add_theme_color_override("default_color", Color(UITheme.TEXT, 0.92))
		body.add_theme_constant_override("line_separation", 2)
		var parts: Array = []
		for i in range(1, lines.size()):
			parts.append(_fmt_line(lines[i]))
		body.text = "\n".join(parts)
		var widest: = 0.0
		for i in range(1, lines.size()):
			widest = maxf(widest, UITheme.font_body.get_string_size(lines[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x)
		body.custom_minimum_size.x = clampf(widest + 6.0, 140.0, MAX_W)
		body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		box.add_child(body)
	l.visible = false
	l.text = ""
	panel.add_child(box)
	panel.child_controls_changed()
	panel.reset_size()

	var area: Rect2i = DisplayServer.screen_get_usable_rect(DisplayServer.window_get_current_screen())
	var p: Vector2i = panel.position
	p.x = mini(p.x, area.end.x - panel.size.x - 4)
	p.y = mini(p.y, area.end.y - panel.size.y - 4)
	panel.position = Vector2i(maxi(p.x, area.position.x), maxi(p.y, area.position.y))



static func _fmt_line(line: String) -> String:
	var s: String = line.replace("[", "[lb]")
	var re: = RegEx.new()
	var head: = ""
	re.compile("^([A-Z][A-Za-z' ]{0,22}):\\s")
	var m: = re.search(s)
	if m != null:
		head = "[b][color=#%s]%s:[/color][/b] " % [GOLD_SOFT.to_html(false), m.get_string(1)]
		s = s.substr(m.get_end())
	var num: = RegEx.new()
	num.compile("([+\\-]?\\d[\\d.,]*\\s?%?)")
	s = num.sub(s, "[color=#ffffff]$1[/color]", true)
	return head + s


static func _keycap(key: String) -> Control:
	var k: = key
	if k.to_lower().begins_with("key "):
		k = k.substr(4)
	var p: = PanelContainer.new()
	var sb: = UITheme.box(Color("171c2c"), Color(UITheme.BORDER_HI, 0.7), 1, 3, 6, 1)
	sb.border_width_bottom = 2
	p.add_theme_stylebox_override("panel", sb)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var l: = Label.new()
	l.text = k
	l.add_theme_font_override("font", UITheme.font_bold)
	l.add_theme_font_size_override("font_size", 12)
	l.add_theme_color_override("font_color", UITheme.TEXT)
	p.add_child(l)
	return p
