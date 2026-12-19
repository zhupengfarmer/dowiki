class_name NameFilter
extends RefCounted








const CONTAINS: Array[String] = [

	"nigger", "nigga", "niger", "nigr", "neger", "negerin", "kanake", "kanacke", "chink", "gook", "wetback", 
	"beaner", "raghead", "towelhead", "sandnigger", "zigeuner", "untermensch", "judensau", "kike", "kyke", "hitler", "nazi", 
	"siegheil", "heilhitler", "holocaust", "auschwitz", "kukluxklan", "whitepower", "whitepride", 

	"faggot", "fagot", "fagg", "tranny", "schwuchtel", 

	"fuck", "phuck", "cunt", "whore", "hure", "hurensohn", "fotze", "wichser", "wixxer", "pussy", "penis", "vagina", 
	"dildo", "porn", "blowjob", "cumshot", "rapist", "paedo", "pedophil", "kinderschaender", "molest", 
	"schlampe", "motherfucker", "bitch", "bastard", "arschloch", "asshole", 

	"nutte", "missgeburt", "fickdich", "ficken", "pendejo", "maricon", "chingatu", "chingada", "culero", "caralho", "buceta", 
	"fodase", "putain", "salope", "connard", "encule", "kurwa", "pierdol", "jebac", "jebany", "orospu", "siktir", "yarrak", 
	"kontol", "memek", "ngentot", "bangsat", "jancok", "dcmm", "ditme", "dumay", 

	"administrator", "moderator", "gamemaster", "dungekon", "developer", 
]
const WORDS: Array[String] = ["rape", "rapes", "raped", "cum", "sex", "slut", "spic", "jap", "kkk", "fag", "fags", "dick", "cock", "tits", 
	"anal", "anus", "nig", "nog", "coon", "dyke", "retard", "spast", "mongo", "ss", "nsdap", "negro", "niga", "fuk", "pedo", "pedos", "milf", "hoe", "piss", "shit", 
	"puta", "puto", "putas", "verga", "mierda", "pute", "merde", "chuj", "cipa", "amk", "vcl", "dcm", "dmm", "spasti", "fick", 
	"admin", "admins", "mod", "mods", "gm", "staff", "valve", "official", "support"]


const RAW: = {

	"操你": "vulgär: „f*** dich“ (Chinesisch)", "肏": "vulgär: f***en (Chinesisch)", "傻逼": "Beleidigung: „Arschloch/Idiot“, derb (Chinesisch)", 
	"傻屄": "Beleidigung: „Arschloch/Idiot“, derb (Chinesisch)", "煞笔": "Beleidigung: „Idiot“, derb (Chinesisch)", "屌": "vulgär: Penis (Chinesisch)", 
	"鸡巴": "vulgär: Penis (Chinesisch)", "雞巴": "vulgär: Penis (Chinesisch)", "他妈的": "Fluch: „verdammt“, derb (Chinesisch)", "他媽的": "Fluch: „verdammt“, derb (Chinesisch)", 
	"你妈": "Beleidigung der Mutter (Chinesisch)", "你媽": "Beleidigung der Mutter (Chinesisch)", "草泥马": "vulgär: „f*** deine Mutter“ (Chinesisch)", 
	"干你娘": "vulgär: „f*** deine Mutter“ (Chinesisch)", "幹你娘": "vulgär: „f*** deine Mutter“ (Chinesisch)", "操你妈": "vulgär: „f*** deine Mutter“ (Chinesisch)", 
	"婊子": "Beleidigung: Hure (Chinesisch)", "屁眼": "vulgär: Arschloch (Chinesisch)", "捅你": "vulgär: sexuelle Drohung (Chinesisch)", 
	"爆菊": "vulgär: sexuell (Chinesisch)", "菊花残": "vulgär: sexuell (Chinesisch)", "强奸": "Vergewaltigung (Chinesisch)", "強姦": "Vergewaltigung (Chinesisch/Japanisch)", 
	"鸡奸": "vulgär: sexuell (Chinesisch)", "雞姦": "vulgär: sexuell (Chinesisch)", "狗日": "Beleidigung, derb (Chinesisch)", "阴茎": "Genitalien (Chinesisch)", "陰莖": "Genitalien (Chinesisch)", "阴道": "Genitalien (Chinesisch)", "陰道": "Genitalien (Chinesisch)", 
	"色情": "Pornografie (Chinesisch)", "毛片": "Pornofilm (Chinesisch)", "希特勒": "Hitler (Chinesisch)", "纳粹": "Nazi (Chinesisch)", "納粹": "Nazi (Chinesisch)", 
	"黑鬼": "rassistisch: N-Wort (Chinesisch)", "支那": "rassistisch: Schimpfwort für Chinesen", "小日本": "rassistisch: Schimpfwort für Japaner (Chinesisch)", 
	"管理员": "gibt sich als Team aus: „Administrator“ (Chinesisch)", "管理員": "gibt sich als Team aus: „Administrator“ (Chinesisch)", "客服": "gibt sich als Team aus: „Kundendienst“ (Chinesisch)", 

	"ちんこ": "vulgär: Penis (Japanisch)", "ちんぽ": "vulgär: Penis (Japanisch)", "チンコ": "vulgär: Penis (Japanisch)", "チンポ": "vulgär: Penis (Japanisch)", 
	"まんこ": "vulgär: Vagina (Japanisch)", "マンコ": "vulgär: Vagina (Japanisch)", "セックス": "Sex (Japanisch)", "レイプ": "Vergewaltigung (Japanisch)", 
	"死ね": "„Stirb!“ (Japanisch)", "ガイジ": "Beleidigung gegen Behinderte (Japanisch)", "キチガイ": "Beleidigung: „Irrer“ (Japanisch)", "気違い": "Beleidigung: „Irrer“ (Japanisch)", 
	"支那人": "rassistisch: Schimpfwort für Chinesen", "ヒトラー": "Hitler (Japanisch)", "ナチス": "Nazis (Japanisch)", 
	"中出し": "sexuell, derb (Japanisch)", "淫乱": "sexuell: „lüstern/Schlampe“ (Japanisch)", "運営": "gibt sich als Team aus: „Betreiber“ (Japanisch)", "管理者": "gibt sich als Team aus: „Administrator“ (Japanisch)", 

	"씨발": "vulgär: „f***“ (Koreanisch)", "씨바": "vulgär: „f***“ (Koreanisch)", "병신": "Beleidigung: „Krüppel/Idiot“ (Koreanisch)", 
	"좆": "vulgär: Penis (Koreanisch)", "개새끼": "Beleidigung: „Hurensohn“ (Koreanisch)", "니미": "Beleidigung der Mutter (Koreanisch)", "느금마": "Beleidigung der Mutter (Koreanisch)", 
	"섹스": "Sex (Koreanisch)", "강간": "Vergewaltigung (Koreanisch)", "히틀러": "Hitler (Koreanisch)", 
	"나치": "Nazi (Koreanisch)", "운영자": "gibt sich als Team aus: „Betreiber“ (Koreanisch)", 

	"хуй": "vulgär: Penis/„f***“ (Russisch)", "хуе": "vulgär (Russisch)", "пизд": "vulgär: Vagina/„f***“ (Russisch)", "ебат": "vulgär: „f***en“ (Russisch)", 
	"ебан": "vulgär: „gef***t“ (Russisch)", "ёбан": "vulgär: „gef***t“ (Russisch)", "блять": "vulgär: „Hure/verdammt“ (Russisch)", "бляд": "vulgär: „Hure/verdammt“ (Russisch)", 
	"сука": "Beleidigung: „Schlampe“ (Russisch)", "мудак": "Beleidigung: „Arschloch“ (Russisch)", "пидор": "homofeindlich (Russisch)", "пидар": "homofeindlich (Russisch)", 
	"шлюха": "Beleidigung: Hure (Russisch)", "залуп": "vulgär (Russisch)", "гитлер": "Hitler (Russisch)", "нацист": "Nazi (Russisch)", "админ": "gibt sich als Team aus: „Admin“ (Russisch)", 
	"модератор": "gibt sich als Team aus: „Moderator“ (Russisch)", 

	"ควย": "vulgär: Penis (Thai)", "เย็ด": "vulgär: „f***en“ (Thai)", "ฮิตเลอร์": "Hitler (Thai)", 

	"địt": "vulgär: „f***en“ (Vietnamesisch)", "đụ": "vulgär: „f***en“ (Vietnamesisch)", "lồn": "vulgär: Vagina (Vietnamesisch)", "cặc": "vulgär: Penis (Vietnamesisch)", 
	"đéo": "vulgär: Fluch (Vietnamesisch)", "đĩ": "Beleidigung: Hure (Vietnamesisch)", 

	"maricón": "homofeindlich (Spanisch)", "coño": "vulgär: Vagina (Spanisch)", "pierdol": "vulgär: „f***en“ (Polnisch)", "jebać": "vulgär: „f***en“ (Polnisch)", 
	"orospu": "Beleidigung: Hure (Türkisch)", "enculé": "vulgär: Beleidigung (Französisch)", 
}


const MEAN: = {
	"admin": "gibt sich als Team aus", "admins": "gibt sich als Team aus", "administrator": "gibt sich als Team aus", "moderator": "gibt sich als Team aus", "gamemaster": "gibt sich als Team aus", "dungekon": "gibt sich als Team aus", 
	"developer": "gibt sich als Team aus", "mod": "gibt sich als Team aus", "mods": "gibt sich als Team aus", "gm": "gibt sich als Team aus", "staff": "gibt sich als Team aus", "valve": "gibt sich als Team aus", "official": "gibt sich als Team aus", "support": "gibt sich als Team aus", 
	"hitler": "Hitler", "nazi": "Nazi", "siegheil": "Nazi-Parole", "heilhitler": "Nazi-Parole", "holocaust": "Holocaust", "auschwitz": "Auschwitz", "kkk": "Ku-Klux-Klan", 
	"ss": "Nazi (SS)", "nsdap": "Nazi-Partei", "kurwa": "vulgär: „Hure“ (Polnisch)", "chuj": "vulgär: Penis (Polnisch)", "jebac": "vulgär (Polnisch)", "jebany": "vulgär (Polnisch)", 
	"cipa": "vulgär: Vagina (Polnisch)", "puta": "Beleidigung: Hure (Spanisch/Portugiesisch)", "puto": "Beleidigung (Spanisch)", "putas": "Beleidigung: Huren (Spanisch)", 
	"pendejo": "Beleidigung: „Idiot“ (Spanisch)", "maricon": "homofeindlich (Spanisch)", "verga": "vulgär: Penis (Spanisch)", "mierda": "„Scheiße“ (Spanisch)", 
	"chingatu": "vulgär (Spanisch)", "chingada": "vulgär (Spanisch)", "culero": "Beleidigung (Spanisch)", "caralho": "vulgär: Penis/„verdammt“ (Portugiesisch)", 
	"buceta": "vulgär: Vagina (Portugiesisch)", "fodase": "vulgär: „f*** dich“ (Portugiesisch)", "putain": "vulgär: „Hure/verdammt“ (Französisch)", 
	"pute": "Beleidigung: Hure (Französisch)", "salope": "Beleidigung: „Schlampe“ (Französisch)", "connard": "Beleidigung: „Arschloch“ (Französisch)", 
	"encule": "vulgär (Französisch)", "merde": "„Scheiße“ (Französisch)", "orospu": "Beleidigung: Hure (Türkisch)", "siktir": "vulgär: „verpiss dich“ (Türkisch)", 
	"yarrak": "vulgär: Penis (Türkisch)", "amk": "vulgär (Türkisch)", "kontol": "vulgär: Penis (Indonesisch)", "memek": "vulgär: Vagina (Indonesisch)", 
	"ngentot": "vulgär: „f***en“ (Indonesisch)", "bangsat": "Beleidigung: „Bastard“ (Indonesisch)", "jancok": "vulgär (Indonesisch)", "vcl": "vulgär (Vietnamesisch)", 
	"dcm": "vulgär (Vietnamesisch)", "dcmm": "vulgär (Vietnamesisch)", "dmm": "vulgär (Vietnamesisch)", "ditme": "vulgär (Vietnamesisch)", "dumay": "vulgär (Vietnamesisch)", 
	"nutte": "Beleidigung: Hure", "missgeburt": "Beleidigung", "fick": "vulgär", "ficken": "vulgär", "fickdich": "vulgär", "spasti": "Beleidigung gegen Behinderte", 
}


static var extra: = {}

const LEET: = {"0": "o", "1": "i", "3": "e", "4": "a", "5": "s", "7": "t", "8": "b", "@": "a", "$": "s", "!": "i", "|": "i"}



static func ok(name: String) -> bool:
	return why(name).is_empty()



static func why(name: String) -> Array:
	var compact: String = name.to_lower().replace(" ", "").replace("-", "").replace("'", "")
	for k: String in RAW:
		if compact.contains(k):
			return [k, str(RAW[k])]
	for k2: String in extra:
		if k2 != "" and compact.contains(str(k2).to_lower()):
			return [k2, str(extra[k2]) if str(extra[k2]) != "" else "von dir ergänzt"]
	var words: Array = []
	var cur: = ""
	var all: = ""
	for ch: String in name.to_lower():
		var c: String = str(LEET.get(ch, ch))
		if c >= "a" and c <= "z":
			cur += c
			all += c
		elif cur != "":
			words.append(cur)
			cur = ""
	if cur != "":
		words.append(cur)
	for form: String in [all, _squeeze(all)]:
		for bad: String in CONTAINS:
			if form.contains(bad) or form.contains(_squeeze(bad)) and _squeeze(bad).length() >= 5:
				return [bad, str(MEAN.get(bad, "beleidigend, sexuell oder menschenverachtend"))]
		for k3: String in extra:
			if str(k3).length() >= 3 and form.contains(str(k3).to_lower()):
				return [k3, str(extra[k3]) if str(extra[k3]) != "" else "von dir ergänzt"]
	for w: String in words + [all]:
		if WORDS.has(w) or WORDS.has(_squeeze(w)):
			var hit: String = w if WORDS.has(w) else _squeeze(w)
			return [hit, str(MEAN.get(hit, "beleidigend, sexuell oder menschenverachtend"))]
	return []



static func _squeeze(s: String) -> String:
	var out: = ""
	for i in s.length():
		if i == 0 or s[i] != s[i - 1]:
			out += s[i]
	return out





static func letter_ok(c: int) -> bool:
	if (c >= 48 and c <= 57) or (c >= 65 and c <= 90) or (c >= 97 and c <= 122):
		return true
	if c >= 192 and c <= 591:
		return c != 215 and c != 247
	return (c >= 880 and c <= 1023 and c != 894 and c != 903) or (c >= 1024 and c <= 1327) or (c >= 7680 and c <= 7935)\
	or (c >= 3585 and c <= 3662) or (c >= 4352 and c <= 4607) or (c >= 12593 and c <= 12686) or (c >= 44032 and c <= 55203)\
	or (c >= 12353 and c <= 12438) or (c >= 12449 and c <= 12538) or c == 12540 or c == 12445 or c == 12446\
	or (c >= 13312 and c <= 19903) or (c >= 19968 and c <= 40959) or (c >= 65382 and c <= 65439)


static func wide(c: int) -> bool:
	return (c >= 4352 and c <= 4607) or (c >= 12353 and c <= 40959) or (c >= 44032 and c <= 55203)


static func clean(raw: String, max_w: int) -> String:
	var out: = ""
	var w: = 0
	var space: = false
	for i in raw.length():
		var c: int = raw.unicode_at(i)
		var keep: bool = letter_ok(c) or c == 45 or c == 39 or c == 32
		if not keep:
			continue
		if c == 32:
			if out == "" or space:
				continue
			space = true
		else:
			space = false
		var cw: int = 2 if wide(c) else 1
		if w + cw > max_w:
			break
		out += char(c)
		w += cw
	return out.strip_edges()



static func width(name: String) -> int:
	var w: = 0
	for i in name.length():
		w += 2 if wide(name.unicode_at(i)) else 1
	return w
