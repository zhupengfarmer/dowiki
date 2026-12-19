extends SceneTree
var checks: Array = []
var pairs: Array = []
func check(label: String, ok: bool) -> void:
	checks.append({"label":label,"pass":ok})
	if not ok: push_error(label)
func fresh(id: String) -> Sim:
	var a: Dictionary = Defs.ABILITIES[id]
	var sim = Sim.new(Sim.new_state(3971,str(a.cls)))
	sim.st.hero.lvl = 70
	sim.st.hero.equip.weapon = {"id":1,"slot":"weapon","ilvl":70,"rar":2,"up":0,"wtype":str(a.wt[0]),"stats":{"wdmg":1000,"wspd":100},"affixes":[],"sec":[],"base":"test","nm":0}
	sim.st.hero.gems = Sim.empty_gems()
	sim.recompute()
	return sim
func _initialize() -> void:
	var ids: Array = []
	for id: String in Defs.ABILITIES:
		if str(Defs.ABILITIES[id].kind) == "special": ids.append(id)
	ids.sort()
	check("83 installed Art variants",ids.size() == 83)
	for first: String in ids:
		var sim = fresh(first)
		var stone: Dictionary = Items.make_stone(first,20,0)
		stone.id = 900001
		sim.st.sbag = [stone]
		check("Equip first " + first,sim.apply_intent({"a":"stone_put","id":900001,"slot":2,"pick":-1}) == "")
		check("Duplicate forbidden " + first,sim.stone_put_error(Items.make_stone(first,20,0),3,-1) == "stone_dupe")
		for second: String in ids:
			var compatible: bool = false
			for wt: String in Defs.ABILITIES[first].wt:
				if wt in Defs.ABILITIES[second].wt: compatible = true
			if not compatible: continue
			var result: String = sim.stone_put_error(Items.make_stone(second,20,0),3,-1)
			check("Pair " + first + "/" + second,result == ("stone_dupe" if first == second else ""))
			pairs.append({"first":first,"second":second,"allowed":result == ""})
			if first != second and str(Defs.ABILITIES[first].get("src",first)) == str(Defs.ABILITIES[second].get("src",second)):
				var copy = fresh(first)
				copy.st.hero.gems[2].g = Items.make_stone(first,20,0)
				var next: Dictionary = Items.make_stone(second,20,0)
				next.id = 900002
				copy.st.sbag = [next]
				check("Same-source intent " + first + "/" + second,copy.apply_intent({"a":"stone_put","id":900002,"slot":3,"pick":-1}) == "" and copy.ability_slots()[2] == first and copy.ability_slots()[3] == second)
	var failed: Array = checks.filter(func(x: Dictionary) -> bool: return not x["pass"])
	var out = {"gameVersion":Defs.BUILD,"arts":ids.size(),"total":checks.size(),"pass":failed.is_empty(),"failed":failed,"pairs":pairs}
	FileAccess.open("res://validation.json",FileAccess.WRITE).store_string(JSON.stringify(out,"\t"))
	print("ART_VARIANTS ",checks.size()," checks ",failed.size()," failures")
	quit(0 if failed.is_empty() else 1)
