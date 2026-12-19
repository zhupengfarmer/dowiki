extends SceneTree
func _initialize()->void:
	var s=Sim.new(Sim.new_state(38476,"knight"))
	s.st.hero.lvl=70
	s.recompute()
	for field in ["rules","am","tcd","tcs","tcc","tpot","tl","bf","bf_use","tmods","tconv"]:s.get(field).clear()
	for k:String in s.hs:
		if k.ends_with("_bp") or k in ["loh","moc","regen","mana_regen"]:s.hs[k]=0
	s.hs.max_hp=1000000000000000
	s.st.pot_at=0
	var rows:Array=[]
	for type:String in Defs.DMG_TYPES:
		for raw:int in [0,1,7,19,1000,10000,99999999,1000000000000]:
			for defense:int in [0,1,1234,3500,7000,1000000,1000000000000]:
				for level:int in [1,70,100,10000]:
					for res:int in [0,2000,3333,9999,10000]:
						for dr:int in [0,2500,3333,8500,10000]:
							s.st.hero.hp=s.hs.max_hp
							s.hs.armor=defense if type=="physical" else 987654
							s.hs.mres=defense if type!="physical" else 987654
							s.hs["res_"+type+"_bp"]=res
							s.hs.dr_bp=dr
							rows.append([type,raw,defense,level,res,dr,s._hero_take(raw,type,level),Defs.armor_reduction_bp(defense,level)])
	var file=FileAccess.open("res://actual.json",FileAccess.WRITE)
	file.store_string(JSON.stringify({"version":Defs.BUILD,"rows":rows}))
	file.close()
	print("Defense runtime vectors: ",rows.size())
	quit()
