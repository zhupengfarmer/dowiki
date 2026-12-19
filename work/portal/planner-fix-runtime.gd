extends SceneTree
func _initialize()->void:
	var vectors=JSON.parse_string(FileAccess.get_file_as_string("res://vectors.json"))
	var mismatches:Array=[]
	var count:int=0
	for v:Dictionary in vectors.asc:
		var sim=Sim.new()
		sim.st={"hero":{"cls":v.cls,"lvl":int(v.level),"asc":v.asc,"an":v.nodes.duplicate()}}
		count+=1
		if Defs.asc_points(int(v.level))!=int(v.points):
			mismatches.append({"case":v,"error":"points"})
		for nid:String in v.allowed:
			count+=1
			if (sim.asc_node_error(nid)=="")!=bool(v.allowed[nid]):
				mismatches.append({"case":v,"node":nid,"error":sim.asc_node_error(nid)})
		for nid:String in v.drop:
			sim.st.hero.an=v.nodes.duplicate()
			sim._asc_drop(nid)
			var actual:Array=sim.asc_nodes().duplicate()
			var expected:Array=v.drop[nid].duplicate()
			actual.sort()
			expected.sort()
			count+=1
			if actual!=expected:
				mismatches.append({"case":v,"node":nid,"error":"drop","actual":actual})
	for v:Dictionary in vectors.sigils:
		var item:Dictionary={"slot":v.slot,"rar":Defs.Rarity.RARE,"cls":v.cls,"ilvl":70}
		for sid:String in v.allowed:
			count+=1
			if (Items.sigil_error(item,sid,v.cls)=="")!=bool(v.allowed[sid]):
				mismatches.append({"case":v,"sigil":sid,"error":Items.sigil_error(item,sid,v.cls)})
	var report={"gameVersion":Defs.BUILD,"cases":count,"ascStates":vectors.asc.size(),"bindingStates":vectors.sigils.size(),"mismatches":mismatches,"pass":mismatches.is_empty()}
	var file=FileAccess.open("res://result.json",FileAccess.WRITE)
	file.store_string(JSON.stringify(report))
	print(JSON.stringify({"cases":count,"mismatches":mismatches.size()}))
	quit(0 if mismatches.is_empty() else 1)
