class_name TermsView
extends Panel




var text: RichTextLabel

static var playtest: = false


static func full_text() -> String:
	return L.xl(TermsData.PT_TEXT if playtest else TermsData.TEXT)


static func version() -> int:
	return Defs.TERMS_PT_VER if playtest else Defs.TERMS_VER


static func updated() -> String:
	return TermsData.PT_UPDATED if playtest else TermsData.UPDATED


func _init() -> void :
	mouse_filter = Control.MOUSE_FILTER_STOP
	add_theme_stylebox_override("panel", UITheme.box(Color(UITheme.BG_SLOT, 0.92), UITheme.BORDER, 1, 4))
	text = RichTextLabel.new()
	text.bbcode_enabled = true
	text.scroll_active = true
	text.selection_enabled = true
	text.focus_mode = Control.FOCUS_NONE
	text.add_theme_font_size_override("normal_font_size", 13)
	text.add_theme_font_size_override("bold_font_size", 13)
	text.add_theme_color_override("default_color", UITheme.TEXT)
	text.add_theme_constant_override("line_separation", 1)
	text.text = bbcode()
	add_child(text)
	resized.connect(_fit)


func _fit() -> void :
	text.position = Vector2(12, 8)
	text.size = Vector2(maxf(10.0, size.x - 16), maxf(10.0, size.y - 14))



func at_end() -> bool:
	var bar: = text.get_v_scroll_bar()
	return bar.value + bar.page >= bar.max_value - 4.0



static func bbcode() -> String:
	var gold: = UITheme.GOLD.to_html(false)
	var dim: = UITheme.TEXT_DIM.to_html(false)
	var out: = PackedStringArray()
	var n: = 0
	for raw: String in full_text().split("\n"):
		var line: = raw.strip_edges().replace("[", "[lb]")
		if line == "":
			out.append("")
			continue
		n += 1
		if n == 1:
			out.append("[font_size=17][color=#%s][b]%s[/b][/color][/font_size]" % [gold, line])
		elif n == 2:
			out.append("[color=#%s]%s[/color]" % [gold, line])
		elif line.begins_with("Version "):
			out.append("[color=#%s]%s[/color]" % [dim, line])
		elif _heading(line):
			out.append("[color=#%s][b]%s[/b][/color]" % [gold, line])
		elif line.begins_with("- "):
			out.append("  •  " + line.substr(2))
		else:
			out.append(line)

	var s: = "\n".join(out)
	while s.contains("\n\n\n"):
		s = s.replace("\n\n\n", "\n\n")
	return s


static func _heading(line: String) -> bool:
	var letters: = 0
	for ch: String in line:
		if ch >= "a" and ch <= "z":
			return false
		if ch >= "A" and ch <= "Z":
			letters += 1
	return letters >= 3
