extends SceneTree
func _initialize() -> void:
	var out: Dictionary = {"version":"0.53.179","layers":[],"checks":[]}
	for n: int in range(1,EndlessData.MAX+1):
		var zd: Array = EndlessData.zd(n)
		var top: int = Defs.stage_item_level(int(zd[0]),int(zd[1]),2)+EndlessData.il_bonus(n)
		var sigils: Dictionary = {}
		for kind: String in ["normal","elite","mini","boss"]:
			sigils[kind]={"legendary":Defs.sigil_ppm(kind,3,2,int(zd[0]),int(zd[1]),n),"mythic":Defs.sigil_ppm(kind,4,2,int(zd[0]),int(zd[1]),n),"primal":Defs.sigil_ppm(kind,5,2,int(zd[0]),int(zd[1]),n)}
		out.layers.append({"layer":n,"zone":zd[0],"depth":zd[1],"hpPct":EndlessData.hp_pct(n),"dmgPct":EndlessData.dmg_pct(n),"ilMin":top-Defs.DIFF_ITEM_LEVEL_SPREAD,"ilMax":top,"mods":EndlessData.mods(n),"sigilPpm":sigils,"dqBp":EndlessData.dq_bonus_bp(n),"ultOdds":EndlessData.ult_pet_odds(n)})
	for row: Array in [[1999,0],[2000,50],[2049,50],[2050,100],[4000,2050]]:
		out.checks.append({"name":"dq threshold "+str(row[0]),"pass":EndlessData.dq_bonus_bp(row[0])==row[1]})
	out.checks.append({"name":"4000 rows","pass":out.layers.size()==4000})
	out.checks.append({"name":"six mods at 2000","pass":EndlessData.mods(2000).size()==6})
	out.checks.append({"name":"six mods at 4000","pass":EndlessData.mods(4000).size()==6})
	out.curses={}
	for c: String in EndlessData.CURSE_ORDER:
		out.curses[c]={"at2000":EndlessData.curse_mods(c,2000),"at4000":EndlessData.curse_mods(c,4000)}
	out.cubePouches=[]
	for kind: String in CubeData.POUCH_BOSS_PPM:
		for mini: bool in [false,true]:
			var counts: Dictionary = {}
			for roll: int in range(1,1000001):
				var id: String = CubeData.roll_pouch(roll,kind,mini)
				if id!="":counts[id]=int(counts.get(id,0))+1
			out.cubePouches.append({"kind":kind,"mini":mini,"ppm":counts})
	var file: FileAccess = FileAccess.open(OS.get_cmdline_user_args()[0],FileAccess.WRITE)
	file.store_string(JSON.stringify(out))
	quit()
