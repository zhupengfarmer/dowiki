class_name RankFx
extends RefCounted







const SHADOW_COL: = {"knight": Color(1.0, 0.28, 0.22), "ranger": Color(0.35, 1.0, 0.55), "mage": Color(0.3, 0.85, 1.0), 
	"assassin": Color(0.72, 0.42, 1.0), "monk": Color(1.0, 0.68, 0.22), "elementalist": Color(0.55, 0.8, 1.0), "doomcaller": Color(1.0, 0.36, 0.16)}
const FLAME_COL: = {"wrath": Color(0.42, 1.0, 0.28), "amber": Color(1.0, 0.55, 0.12), "azure": Color(0.25, 0.6, 1.0), 
	"crimson": Color(1.0, 0.18, 0.15), "gold": Color(1.0, 0.78, 0.25), "violet": Color(0.68, 0.32, 1.0)}
const SHADER_STYLE: = {"shadow_b": 1, "astral_b": 2, "flame": 3, "blood": 4, "dragon": 5, "frost": 6, "thorn": 7, "fox": 8, "tiger": 9, "prism": 10, "gilded": 11}
const LAVA: = Color(1.0, 0.42, 0.08)

static var _soft: Texture2D


static func h1(k: float) -> float:
	return fposmod(sin(k * 127.1 + 311.7) * 43758.5453, 1.0)



static func soft() -> Texture2D:
	if _soft == null:
		var g: = Gradient.new()
		g.offsets = PackedFloat32Array([0.0, 0.25, 0.6, 1.0])
		g.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0.55), Color(1, 1, 1, 0.12), Color(1, 1, 1, 0)])
		var tex: = GradientTexture2D.new()
		tex.gradient = g
		tex.fill = GradientTexture2D.FILL_RADIAL
		tex.fill_from = Vector2(0.5, 0.5)
		tex.fill_to = Vector2(1.0, 0.5)
		tex.width = 64
		tex.height = 64
		_soft = tex
	return _soft


static func style_of(e: Dictionary) -> String:
	if e.has("fx"):
		return str(e["fx"])
	match str(e.get("skin", "")):
		"shadow":
			return "shadow_b"
		"astral":
			return "astral_b"
		"aura":
			return "flame"
		"evil":
			return "blood"
		"dragon":
			return "dragon"
		"frost":
			return "frost"
		"thorn":
			return "thorn"
		"fox":
			return "fox"
		"tiger":
			return "tiger"
		"prism":
			return "prism"
		"gilded":
			return "gilded"
	return ""


static func color_of(e: Dictionary, style: String) -> Color:
	var cls: String = str(e.get("cls", ""))
	if style.begins_with("shadow"):
		return SHADOW_COL.get(cls, Color(0.55, 0.8, 1.0))
	if style == "flame":
		return FLAME_COL.get(Profile.skin_aura(cls, "aura"), Color(1.0, 0.6, 0.2))
	if style == "blood":
		return Color(1.0, 0.12, 0.14)
	if style == "dragon":
		return LAVA
	if style == "frost":
		return Color(0.45, 0.8, 1.0)
	if style == "thorn":
		return Color(0.22, 0.62, 0.26)
	if style == "fox":
		return Color(0.42, 0.22, 0.8)
	if style == "tiger":
		return Color(0.9, 0.4, 0.05)
	if style == "prism":
		return SkinExtras.prism_col(SkinExtras.prism_clock())
	if style == "gilded":
		return Color(1.0, 0.78, 0.3)
	return Color(0.7, 0.62, 1.0)


static func shader_style(style: String) -> int:
	return int(SHADER_STYLE.get(style, 0))


static func _blob(ci: CanvasItem, p: Vector2, r: float, c: Color) -> void :
	if r <= 0.05:
		return
	ci.draw_texture_rect(soft(), Rect2(p - Vector2(r, r), Vector2(r, r) * 2.0), false, c)



static func name(ci: CanvasItem, pos: Vector2, text: String, style: String, col: Color, t: float) -> bool:
	if style == "":
		return false
	var f: Font = UITheme.font_bold
	var fs: = 15
	var w: float = f.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var mid: = pos + Vector2(w * 0.5, -5.0)
	match style:
		"shadow_a", "shadow_b":
			var pulse: float = 0.8 + 0.2 * sin(t * 2.4)
			_blob(ci, mid, w * 0.75, Color(col, 0.16 * pulse))
			for i in 6:
				var o: int = 12 - i * 2
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, o, Color(col, (0.035 + i * 0.03) * pulse))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 2, Color(col.lightened(0.45), 0.95))
			UITheme.draw_fit(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(0.015, 0.012, 0.03))
		"astral_a", "astral_b":
			_blob(ci, mid, w * 0.7, Color(0.55, 0.45, 1.0, 0.16))
			for i in 4:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 9 - i * 2, Color(0.6, 0.5, 1.0, 0.05 + i * 0.04))
			var x: float = pos.x
			var cols: Array[Color] = [Color(1.0, 0.86, 0.52), Color(0.62, 0.86, 1.0), Color(0.84, 0.66, 1.0)]
			for i in text.length():
				var ch: String = text[i]
				var u: float = fposmod(t * 0.3 + float(i) * 0.06, 1.0) * 3.0
				var c: Color = cols[int(u) % 3].lerp(cols[(int(u) + 1) % 3], smoothstep(0.0, 1.0, u - floor(u)))
				UITheme.draw_fit(ci, f, Vector2(x, pos.y), ch, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, c)
				x += f.get_string_size(ch, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		"flame":
			var fl: float = 0.8 + 0.2 * sin(t * 8.0) * sin(t * 4.7 + 1.0)
			_blob(ci, mid + Vector2(0, 2), w * 0.7, Color(col, 0.2 * fl))
			for i in 5:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 10 - i * 2, Color(col, (0.05 + i * 0.05) * fl))
			UITheme.draw_fit(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col.lerp(Color(1.0, 0.97, 0.88), 0.62))
		"blood":
			var p2: float = 0.7 + 0.3 * sin(t * 2.6)
			_blob(ci, mid, w * 0.7, Color(0.6, 0.0, 0.03, 0.25 * p2))
			for i in 4:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 9 - i * 2, Color(col, (0.05 + i * 0.05) * p2))
			UITheme.draw_fit(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(1.0, 0.5, 0.46))
		"dragon":

			var heat: float = 0.85 + 0.15 * sin(t * 2.6) * sin(t * 1.7 + 0.8)
			_blob(ci, mid + Vector2(0, 2), w * 0.75, Color(0.0, 0.0, 0.0, 0.45))
			_blob(ci, mid + Vector2(0, 2), w * 0.7, Color(1.0, 0.3, 0.04, 0.18 * heat))
			for i in 4:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 9 - i * 2, Color(1.0, 0.28 + i * 0.05, 0.04, (0.05 + i * 0.05) * heat))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 3, Color(0.12, 0.02, 0.01, 0.95))
			var x: float = pos.x
			var wave: float = fposmod(t * 0.45, 1.6) - 0.3
			for i in text.length():
				var ch: String = text[i]
				var cw: float = f.get_string_size(ch, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				var u: float = (x - pos.x + cw * 0.5) / maxf(w, 1.0)
				var hot: float = exp( - pow((u - wave) / 0.16, 2.0))
				UITheme.draw_fit(ci, f, Vector2(x, pos.y), ch, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(1.0, 0.62, 0.22).lerp(Color(1.0, 0.97, 0.85), hot))
				x += cw
		"frost":


			var pul: float = 0.85 + 0.15 * sin(t * 1.8)
			var asc: float = f.get_ascent(fs)
			for k in 7:
				var bx2: float = pos.x + (float(k) / 6.0) * w
				_blob(ci, Vector2(bx2, pos.y - asc * 0.35), 15.0, Color(0.0, 0.015, 0.05, 0.42))
			for i in 4:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 12 - i * 2, Color(0.3, 0.68, 1.0, (0.04 + i * 0.045) * pul))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0.01, 0.04, 0.13, 1.0))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 2, Color(0.2, 0.45, 0.85, 1.0))
			var x2: float = pos.x
			var gl: float = fposmod(t * 0.3, 1.7) - 0.35
			for i in text.length():
				var ch2: String = text[i]
				var cw2: float = f.get_string_size(ch2, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				var u2: float = (x2 - pos.x + cw2 * 0.5) / maxf(w, 1.0)
				var hot2: float = exp( - pow((u2 - gl) / 0.12, 2.0))
				UITheme.draw_fit(ci, f, Vector2(x2, pos.y), ch2, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(0.86, 0.95, 1.0).lerp(Color(1, 1, 1), hot2))
				x2 += cw2

			var cb: = Vector2(pos.x + 6.0, pos.y - asc * 0.8)
			_blob(ci, cb + Vector2(0, -4), 11.0, Color(0.35, 0.7, 1.0, 0.35 * pul))
			for k in 5:
				var hk: float = [4.0, 6.0, 8.5, 6.0, 4.0][k] * (0.92 + 0.08 * sin(t * 3.0 + k))
				var bx: float = cb.x - 7.0 + k * 3.5
				var tri: = PackedVector2Array([Vector2(bx - 2.0, cb.y), Vector2(bx, cb.y - hk), Vector2(bx + 2.0, cb.y)])
				UITheme.poly(ci, tri, Color(0.02, 0.07, 0.2, 0.9))
				var tri2: = PackedVector2Array([Vector2(bx - 1.3, cb.y - 0.5), Vector2(bx, cb.y - hk + 1.2), Vector2(bx + 1.3, cb.y - 0.5)])
				UITheme.poly(ci, tri2, Color(0.6, 0.88, 1.0, 1.0))
				ci.draw_line(Vector2(bx, cb.y - 0.5), Vector2(bx, cb.y - hk + 1.5), Color(1, 1, 1, 0.9), 1.0, true)
			ci.draw_line(cb + Vector2(-10, 0.5), cb + Vector2(10, 0.5), Color(0.02, 0.07, 0.2, 0.9), 3.0, true)
			ci.draw_line(cb + Vector2(-10, 0), cb + Vector2(10, 0), Color(0.8, 0.95, 1.0, 1.0), 1.5, true)
		"thorn":



			var pul3: float = 0.85 + 0.15 * sin(t * 1.6)
			var asc3: float = f.get_ascent(fs)
			for k in 7:
				var bx3: float = pos.x + (float(k) / 6.0) * w
				_blob(ci, Vector2(bx3, pos.y - asc3 * 0.35), 15.0, Color(0.0, 0.03, 0.01, 0.45))
			for i in 4:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 12 - i * 2, Color(0.3, 0.9, 0.25, (0.035 + i * 0.04) * pul3))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0.01, 0.06, 0.02, 1.0))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 2, Color(0.18, 0.5, 0.16, 1.0))
			var x3: float = pos.x
			var gl3: float = fposmod(t * 0.28, 1.7) - 0.35
			for i in text.length():
				var ch3: String = text[i]
				var cw3: float = f.get_string_size(ch3, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				var u3: float = (x3 - pos.x + cw3 * 0.5) / maxf(w, 1.0)
				var hot3: float = exp( - pow((u3 - gl3) / 0.12, 2.0))
				UITheme.draw_fit(ci, f, Vector2(x3, pos.y), ch3, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(0.86, 1.0, 0.78).lerp(Color(1, 1, 0.9), hot3))
				x3 += cw3

			var tb: = Vector2(pos.x + 3.0, pos.y - asc3 * 0.82)
			var sway: float = sin(t * 1.8) * 0.12
			_blob(ci, tb + Vector2(5, -3), 10.0, Color(0.35, 0.9, 0.3, 0.3 * pul3))
			ci.draw_line(tb, tb + Vector2(12, -3).rotated(sway), Color(0.05, 0.1, 0.03, 1.0), 2.6, true)
			ci.draw_line(tb, tb + Vector2(12, -3).rotated(sway), Color(0.42, 0.32, 0.2, 1.0), 1.4, true)
			for lk in 2:
				var lp: Vector2 = tb + Vector2(5.0 + lk * 5.0, -1.5 - lk).rotated(sway)
				var la: float = (-1.1 if lk == 0 else -0.4) + sway
				var leaf: = PackedVector2Array()
				for j in 7:
					var u4: float = float(j) / 6.0
					leaf.append(lp + Vector2(u4 * 7.0, - sin(u4 * PI) * 2.4).rotated(la))
				for j in range(5, 0, -1):
					var u5: float = float(j) / 6.0
					leaf.append(lp + Vector2(u5 * 7.0, sin(u5 * PI) * 2.4).rotated(la))
				UITheme.poly(ci, leaf, Color(0.02, 0.08, 0.02, 0.9))
				var inner: = PackedVector2Array()
				for q2: Vector2 in leaf:
					inner.append(lp + (q2 - lp) * 0.78 + Vector2(0.6, 0).rotated(la))
				UITheme.poly(ci, inner, Color(0.42, 0.8, 0.3, 1.0) if lk == 0 else Color(0.58, 0.9, 0.4, 1.0))
		"fox":


			var pul5: float = 0.85 + 0.15 * sin(t * 1.4)
			var asc5: float = f.get_ascent(fs)
			for k in 7:
				_blob(ci, Vector2(pos.x + (float(k) / 6.0) * w, pos.y - asc5 * 0.35), 15.0, Color(0.0, 0.0, 0.02, 0.5))
			for i in 4:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 12 - i * 2, Color(0.5, 0.25, 1.0, (0.035 + i * 0.045) * pul5))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0.02, 0.0, 0.05, 1.0))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 2, Color(0.32, 0.14, 0.62, 1.0))
			var cyc: float = fposmod(t, 3.6)
			var sl: float = clampf(cyc / 0.35, 0.0, 1.0)
			var x5: float = pos.x
			for i in text.length():
				var ch5: String = text[i]
				var cw5: float = f.get_string_size(ch5, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				var u5: float = (x5 - pos.x + cw5 * 0.5) / maxf(w, 1.0)
				var hot5: float = exp( - pow((u5 - sl * 1.2 + 0.1) / 0.1, 2.0)) if cyc < 0.5 else 0.0
				UITheme.draw_fit(ci, f, Vector2(x5, pos.y), ch5, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(0.9, 0.86, 1.0).lerp(Color(1, 1, 1), hot5))
				x5 += cw5
			if cyc < 0.6:
				var fa: float = 1.0 - clampf((cyc - 0.25) / 0.35, 0.0, 1.0)
				var p0: = Vector2(pos.x - 6.0, pos.y + 2.0)
				var p1: = Vector2(pos.x + w + 6.0, pos.y - asc5 - 2.0)
				var pe: Vector2 = p0.lerp(p1, sl)
				ci.draw_line(p0.lerp(p1, maxf(0.0, sl - 0.5)), pe, Color(0.75, 0.55, 1.0, 0.5 * fa), 4.0, true)
				ci.draw_line(p0.lerp(p1, maxf(0.0, sl - 0.5)), pe, Color(1, 0.97, 1.0, 0.95 * fa), 1.4, true)

			var blink: float = 0.15 if fposmod(t + 1.3, 5.2) < 0.15 else 1.0
			for e5 in 2:
				var ep: = Vector2(pos.x + 4.0 + e5 * 8.0, pos.y - asc5 - 3.0)
				_blob(ci, ep, 6.0, Color(0.55, 0.3, 1.0, 0.45 * pul5))
				var tilt: float = 0.35 if e5 == 0 else -0.35
				var dv: = Vector2(3.0, 0).rotated(tilt)
				ci.draw_line(ep - dv, ep + dv, Color(0.93, 0.85, 1.0, 1.0), 1.6 * blink, true)
		"tiger":


			var ph6: float = fposmod(t, 1.6) / 1.6
			var bp6: float = exp( - ph6 * 5.0)
			var asc6: float = f.get_ascent(fs)
			for k in 7:
				_blob(ci, Vector2(pos.x + (float(k) / 6.0) * w, pos.y - asc6 * 0.35), 15.0, Color(0.02, 0.0, 0.0, 0.5))
			for i in 4:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 12 - i * 2, Color(1.0, 0.45, 0.05, (0.04 + i * 0.045) * (0.8 + 0.5 * bp6)))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0.06, 0.01, 0.0, 1.0))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 2, Color(0.7, 0.25, 0.02, 1.0))
			var x6: float = pos.x
			for i in text.length():
				var ch6: String = text[i]
				var cw6: float = f.get_string_size(ch6, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				var u6: float = (x6 - pos.x + cw6 * 0.5) / maxf(w, 1.0)
				var hot6: float = exp( - pow((u6 - ph6 * 1.5 + 0.1) / 0.12, 2.0)) * (1.0 - ph6)
				UITheme.draw_fit(ci, f, Vector2(x6, pos.y), ch6, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(1.0, 0.9, 0.7).lerp(Color(1.0, 1.0, 0.95), hot6))
				x6 += cw6
			var ep6: = Vector2(pos.x + 8.0, pos.y - asc6 - 4.0)
			for j in 6:
				var ag: float = fposmod(t * 0.9 + j / 6.0, 1.0)
				_blob(ci, ep6 + Vector2( - ag * 22.0, - ag * 4.0 + sin(ag * 7.0 - t * 3.0) * 1.5), 2.0 + ag * 4.0, Color(1.0, 0.45, 0.05, 0.4 * (1.0 - ag)))
			_blob(ci, ep6, 7.0, Color(1.0, 0.55, 0.1, 0.5))
			var dv6: = Vector2(4.0, 0).rotated(0.35)
			ci.draw_line(ep6 - dv6, ep6 + dv6, Color(1.0, 0.85, 0.4, 1.0), 2.0, true)
		"prism":



			var ck: float = SkinExtras.prism_clock()
			var e10: Array = SkinExtras.prism_elem(ck)
			var c10: Color = SkinExtras.prism_col(ck)
			var h10: Color = SkinExtras.prism_col(ck, true)
			var wv10: float = float(e10[3]) / 0.9
			var asc10: float = f.get_ascent(fs)
			for i in 4:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 12 - i * 2, Color(c10, (0.05 + i * 0.05) * (0.9 + 0.5 * exp( - float(e10[3]) * 3.0))))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0.01, 0.01, 0.03, 1.0))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 2, Color(c10.darkened(0.25), 1.0))
			var x10: float = pos.x
			for i in text.length():
				var ch10: String = text[i]
				var cw10: float = f.get_string_size(ch10, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				var u10: float = (x10 - pos.x + cw10 * 0.5) / maxf(w, 1.0)
				var hot10: float = exp( - pow((u10 - wv10 * 1.3 + 0.15) / 0.1, 2.0)) * maxf(0.0, 1.0 - wv10)
				UITheme.draw_fit(ci, f, Vector2(x10, pos.y), ch10, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(1, 1, 1).lerp(h10, 0.35 + 0.3 * sin(t * 4.0 - u10 * 9.0)).lerp(Color(1, 1, 1), hot10))
				x10 += cw10
			for e5 in 2:
				var side: float = -1.0 if e5 == 0 else 1.0
				var ep10: = Vector2(pos.x + 5.0 + e5 * 11.0, pos.y - asc10 - 5.0)
				for j in 6:
					var ag: float = fposmod(t * 0.9 + j / 6.0, 1.0)
					_blob(ci, ep10 + Vector2(side * ag * 24.0, - ag * 6.0 + sin(ag * 7.0 - t * 3.0) * 1.6), 1.8 + ag * 4.5, Color(c10, 0.65 * (1.0 - ag)))
				_blob(ci, ep10, 10.0, Color(c10, 0.75))
				_blob(ci, ep10, 4.0, Color(h10, 0.9))
				var dv10: = Vector2(4.0, 0).rotated(0.35 if e5 == 0 else -0.35)
				ci.draw_line(ep10 - dv10, ep10 + dv10, Color(1, 1, 1, 1.0), 2.2, true)
		"gilded":


			var asc11: float = f.get_ascent(fs)
			var sw11: float = fposmod(t / 3.6, 1.0) * 1.6 - 0.3
			for i in 4:
				UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 14 - i * 3, Color(1.0, 0.72, 0.2, 0.1 + i * 0.07))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0.08, 0.05, 0.01, 1.0))
			UITheme.draw_fit_outline(ci, f, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 2, Color(0.55, 0.36, 0.06, 1.0))
			var x11: float = pos.x
			for i in text.length():
				var ch11: String = text[i]
				var cw11: float = f.get_string_size(ch11, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				var u11: float = (x11 - pos.x + cw11 * 0.5) / maxf(w, 1.0)
				var shine: float = exp( - pow((u11 - sw11) / 0.12, 2.0))
				var spark: float = maxf(0.0, sin(t * 1.7 + h1(i + 300) * 40.0)) ** 30.0
				var gc: = Color(1.0, 0.8, 0.32).lerp(Color(1.0, 0.92, 0.6), 0.5 + 0.5 * sin(t * 1.3 + u11 * 5.0))
				UITheme.draw_fit(ci, f, Vector2(x11, pos.y), ch11, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, gc.lerp(Color(1, 1, 0.94), maxf(shine, spark)))
				if spark > 0.3:
					_blob(ci, Vector2(x11 + cw11 * 0.5, pos.y - asc11 * 0.55), 6.0 * spark, Color(1.0, 0.85, 0.4, 0.6 * spark))
				x11 += cw11
		_:
			return false
	return true



static func particles(ci: CanvasItem, name_pos: Vector2, name_w: float, style: String, col: Color, t: float) -> void :
	match style:
		"shadow_a", "shadow_b":

			for k in 10:
				var ph: float = fposmod(t * (0.28 + h1(k) * 0.22) + h1(k + 7), 1.0)
				var gr: float = sin(ph * PI)
				var p: = Vector2(name_pos.x + h1(k + 2) * name_w + sin(t * 1.8 + k) * 3.0 * ph, name_pos.y - 6.0 - ph * 20.0)
				var rr: float = 3.0 + ph * 6.0
				_blob(ci, p, rr * 1.5, Color(col, 0.22 * gr))
				_blob(ci, p, rr, Color(0.0, 0.0, 0.02, 0.85 * gr))
		"astral_a", "astral_b":

			for k in 7:
				var ph: float = fposmod(t * (0.4 + h1(k) * 0.3) + h1(k + 11), 1.0)
				var gr: float = sin(ph * PI)
				var p: = name_pos + Vector2(-8.0 + h1(k + 1) * (name_w + 16.0), -20.0 + h1(k + 3) * 26.0 - ph * 6.0)
				_blob(ci, p, 7.0 * gr, Color(0.7, 0.75, 1.0, 0.35 * gr))
				_blob(ci, p, 2.2 * gr, Color(1.0, 0.97, 0.9, gr))
		"flame":
			for k in 14:
				var ph: float = fposmod(t * (0.55 + h1(k) * 0.45) + h1(k + 4), 1.0)
				var p: = Vector2(name_pos.x + h1(k + 2) * name_w + sin(t * 3.0 + k) * 3.0 * ph, name_pos.y - 2.0 - ph * 24.0)
				var a: float = (1.0 - ph) * smoothstep(0.0, 0.1, ph)
				_blob(ci, p, 5.0 * (1.0 - ph * 0.5), Color(col, 0.35 * a))
				_blob(ci, p, 1.8, Color(col.lerp(Color.WHITE, 0.6), a))
		"dragon":

			for k in 16:
				var ph: float = fposmod(t * (0.5 + h1(k) * 0.5) + h1(k + 31), 1.0)
				var p: = Vector2(name_pos.x - 4.0 + h1(k + 2) * (name_w + 8.0) + sin(t * 2.6 + k) * 4.0 * ph, name_pos.y - 2.0 - ph * 30.0)
				var a: float = (1.0 - ph) * smoothstep(0.0, 0.08, ph)
				if k % 4 == 0:
					_blob(ci, p + Vector2(0, -4), 7.0 + ph * 8.0, Color(0.05, 0.02, 0.02, 0.35 * a))
					continue
				_blob(ci, p, 4.5 * (1.0 - ph * 0.6), Color(1.0, 0.3, 0.04, 0.4 * a))
				_blob(ci, p, 1.7, Color(1.0, 0.8, 0.45, a))
			for k in 5:
				var ph2: float = fposmod(t * 1.6 + h1(k + 50), 1.0)
				var bx: float = name_pos.x + h1(k + 51) * name_w
				var fh: float = 9.0 + h1(k + 52) * 7.0
				var top: = Vector2(bx + sin(t * 7.0 + k) * 1.5, name_pos.y - 11.0 - fh * (0.6 + 0.4 * sin(ph2 * PI)))
				var tri: = PackedVector2Array([Vector2(bx - 3.5, name_pos.y - 9.0), top, Vector2(bx + 3.5, name_pos.y - 9.0)])
				UITheme.poly(ci, tri, Color(1.0, 0.35, 0.05, 0.35 * (0.6 + 0.4 * sin(t * 9.0 + k))))
		"frost":


			for k in 3:
				var ph0: float = fposmod(t * 0.08 + h1(k + 90), 1.0)
				var mp: = Vector2(name_pos.x - 20.0 + ph0 * (name_w + 60.0), name_pos.y + 9.0)
				_blob(ci, mp, 14.0, Color(0.45, 0.75, 1.0, 0.12 * sin(ph0 * PI)))
			for k in 9:
				var ph2: float = fposmod(t * (0.45 + h1(k + 80) * 0.35) + h1(k + 81), 1.0)
				var dp: = Vector2(name_pos.x + h1(k + 82) * name_w + sin(t * 2.0 + k) * 2.0, name_pos.y - 16.0 - ph2 * 10.0)
				var a2: float = (1.0 - ph2) * smoothstep(0.0, 0.15, ph2)
				_blob(ci, dp, 2.6, Color(0.5, 0.8, 1.0, 0.4 * a2))
				_blob(ci, dp, 1.0, Color(1, 1, 1, a2))
			for k in 3:
				var ph3: float = fposmod(t * 0.45 + h1(k + 70), 1.0)
				if ph3 > 0.22:
					continue
				var s3: float = sin(ph3 / 0.22 * PI)
				var up: bool = h1(k + 73) > 0.5
				var p3: = name_pos + Vector2(h1(k + 71) * name_w, -20.0 if up else 9.0)
				var sp: = PackedVector2Array([p3 + Vector2(0, -5.0 * s3), p3 + Vector2(1.5 * s3, 0), p3 + Vector2(0, 5.0 * s3), p3 + Vector2(-1.5 * s3, 0)])
				_blob(ci, p3, 7.0 * s3, Color(0.45, 0.8, 1.0, 0.45 * s3))
				UITheme.poly(ci, sp, Color(0.85, 0.97, 1.0, 0.95 * s3))
		"thorn":


			for k in 8:
				var ph4: float = fposmod(t * (0.4 + h1(k + 120) * 0.3) + h1(k + 121), 1.0)
				var dp4: = Vector2(name_pos.x + h1(k + 122) * name_w + sin(t * 1.8 + k) * 2.5, name_pos.y - 16.0 - ph4 * 11.0)
				var a4: float = (1.0 - ph4) * smoothstep(0.0, 0.15, ph4)
				_blob(ci, dp4, 2.8, Color(0.5, 0.95, 0.35, 0.4 * a4))
				_blob(ci, dp4, 1.0, Color(0.95, 1.0, 0.8, a4))
			for k in 4:
				var bl4: float = pow(maxf(0.0, sin(t * (1.1 + h1(k + 130)) + h1(k + 131) * 30.0)), 3.0)
				var up4: bool = h1(k + 132) > 0.5
				var fp4: = name_pos + Vector2(h1(k + 133) * (name_w + 20.0) - 10.0 + sin(t * 0.7 + k) * 4.0, (-22.0 if up4 else 10.0) + cos(t * 0.9 + k) * 2.0)
				_blob(ci, fp4, 7.0 * bl4, Color(0.55, 1.0, 0.3, 0.45 * bl4))
				_blob(ci, fp4, 1.6, Color(0.95, 1.0, 0.75, bl4))

			var lph: float = fposmod(t * 0.2, 1.0)
			for j in 10:
				var fj: float = float(j) / 9.0
				var xx: float = name_pos.x - 10.0 + (lph * 1.4 - 0.2 - fj * 0.25) * (name_w + 20.0)
				if xx < name_pos.x - 12.0 or xx > name_pos.x + name_w + 12.0:
					continue
				var dpx: = Vector2(xx, name_pos.y + 9.0 + sin(xx * 0.08 - t * 3.0) * 1.8)
				_blob(ci, dpx, 3.6 * (1.0 - fj), Color(0.4, 1.0, 0.4, 0.4 * (1.0 - fj)))
				_blob(ci, dpx, 1.1, Color(0.95, 1.0, 0.85, 0.8 * (1.0 - fj)))
		"fox":

			for k in 9:
				var ph5: float = fposmod(t * (0.45 + h1(k + 140) * 0.3) + h1(k + 141), 1.0)
				var up5: bool = k % 2 == 0
				var dp5: = Vector2(name_pos.x + h1(k + 142) * name_w + sin(t * 1.6 + k) * 3.0, (name_pos.y - 16.0 - ph5 * 12.0) if up5 else (name_pos.y + 8.0 + (1.0 - ph5) * 4.0 - ph5 * 2.0))
				var a5: float = (1.0 - ph5) * smoothstep(0.0, 0.15, ph5)
				var cc5: Color = Color(1.0, 0.2, 0.32) if h1(k + 143) > 0.6 else Color(0.7, 0.45, 1.0)
				_blob(ci, dp5, 3.2, Color(cc5, 0.45 * a5))
				_blob(ci, dp5, 1.1, Color(1, 0.95, 1.0, a5))
		"tiger":
			for k in 9:
				var ph7: float = fposmod(t * (0.6 + h1(k + 150) * 0.4) + h1(k + 151), 1.0)
				var up7: bool = k % 2 == 0
				var dp7: = Vector2(name_pos.x + h1(k + 152) * name_w + sin(t * 1.6 + k) * 3.0, (name_pos.y - 16.0 - ph7 * 12.0) if up7 else (name_pos.y + 8.0 + (1.0 - ph7) * 4.0 - ph7 * 2.0))
				var a7: float = (1.0 - ph7) * smoothstep(0.0, 0.15, ph7)
				_blob(ci, dp7, 3.2, Color(1.0, 0.5, 0.08, 0.5 * a7))
				_blob(ci, dp7, 1.1, Color(1.0, 0.95, 0.8, a7))
		"prism":

			var ei: int = int(SkinExtras.prism_elem(SkinExtras.prism_clock())[0])
			var pc: Color = SkinExtras.PRISM_EC[ei]
			for k in 16:
				var ph10: float = fposmod(t * (0.5 + h1(k + 160) * 0.4) + h1(k + 161), 1.0)
				var x10: float = name_pos.x - 6.0 + h1(k + 162) * (name_w + 12.0) + sin(t * 1.6 + k) * 3.0
				var y10: float = name_pos.y - 4.0 - ph10 * 18.0
				if ei == 1:
					y10 = name_pos.y - 22.0 + ph10 * 26.0
				elif ei == 3:
					y10 = name_pos.y + 4.0 - ph10 * 10.0
				var a10: float = (1.0 - ph10) * smoothstep(0.0, 0.15, ph10)
				_blob(ci, Vector2(x10, y10), 3.4, Color(pc, 0.5 * a10))
				_blob(ci, Vector2(x10, y10), 1.1, Color(1, 1, 1, a10))
		"gilded":

			for k in 14:
				var ph11: float = fposmod(t * (0.35 + h1(k + 400) * 0.3) + h1(k + 401), 1.0)
				var x11: float = name_pos.x - 4.0 + h1(k + 402) * (name_w + 8.0) + sin(t * 1.3 + k) * 2.5
				var y11: float = name_pos.y - 2.0 - ph11 * 20.0
				var a11: float = (1.0 - ph11) * smoothstep(0.0, 0.15, ph11)
				_blob(ci, Vector2(x11, y11), 3.0, Color(1.0, 0.7, 0.2, 0.45 * a11))
				_blob(ci, Vector2(x11, y11), 1.0, Color(1.0, 0.97, 0.8, a11))
			for k in 4:
				var tw11: float = maxf(0.0, sin(t * (1.1 + h1(k + 410)) + h1(k + 411) * 30.0)) ** 14.0
				if tw11 > 0.05:
					var sp11: = Vector2(name_pos.x - 10.0 + h1(k + 412) * (name_w + 20.0), name_pos.y - 22.0 + h1(k + 413) * 26.0)
					_blob(ci, sp11, 7.0 * tw11, Color(1.0, 0.8, 0.35, 0.55 * tw11))
					ci.draw_circle(sp11, 1.6 * tw11, Color(1, 1, 0.92, tw11))

			var cyc11: float = floor(t / 2.7)
			var bp11: float = fposmod(t, 2.7)
			if bp11 < 0.22:
				var fl11: float = (1.0 if fmod(bp11, 0.08) < 0.05 else 0.4) * (1.0 - bp11 / 0.22)
				var bx: float = name_pos.x + h1(cyc11 * 3.0 + 1.0) * name_w
				var bpt: = Vector2(bx, name_pos.y - 12.0)
				var pts: = PackedVector2Array([bpt])
				var ang: float = - PI * 0.5 + (h1(cyc11 * 3.0 + 2.0) - 0.5) * 1.6
				for j in 6:
					var aj: float = ang + (h1(cyc11 * 7.0 + j) - 0.5) * 1.6
					bpt += Vector2(cos(aj), sin(aj)) * (3.0 + h1(cyc11 * 5.0 + j) * 3.0)
					pts.append(bpt)
				ci.draw_polyline(pts, Color(1.0, 0.6, 0.12, 0.45 * fl11), 3.0, true)
				ci.draw_polyline(pts, Color(1.0, 0.94, 0.7, fl11), 1.2, true)
				_blob(ci, pts[0], 6.0, Color(1.0, 0.8, 0.35, 0.5 * fl11))
		"blood":
			for k in 6:
				var ph: float = fposmod(t * (0.3 + h1(k) * 0.15) + h1(k + 21), 1.0)
				var p: = Vector2(name_pos.x + h1(k + 5) * name_w, name_pos.y + 1.0 + ph * ph * 16.0)
				var a: float = (1.0 - ph) * smoothstep(0.0, 0.15, ph)
				_blob(ci, p, 3.0, Color(0.45, 0.0, 0.02, 0.6 * a))
				_blob(ci, p, 1.5, Color(0.9, 0.08, 0.1, a))
