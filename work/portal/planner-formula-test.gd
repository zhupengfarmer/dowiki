extends SceneTree
func _initialize()->void:
	var cases=JSON.parse_string(FileAccess.get_file_as_string("res://vectors.json"))
	var mismatches:Array=[]
	var count:int=0
	for c:Dictionary in cases:
		var values:Array=[]
		for spread in c.spreads:
			var key:String=c.actualKey
			var value:int=Items.value_at(c.key,int(c.level),Defs.Rarity.RARE,int(spread))
			var item:Dictionary={"ilvl":int(c.level),"rar":Defs.Rarity.RARE,"up":int(c.up),"stats":{key:value},"affixes":[key]}
			if int(c.tier)==0:
				Items.make_greater(item,key)
			values.append(Items.stat_of(item,key))
		count+=1
		if values[0]!=int(c.expected[0]) or values[1]!=int(c.expected[1]):
			mismatches.append({"case":c,"actual":values})
	var report={"gameVersion":Defs.BUILD,"cases":count,"mismatches":mismatches,"pass":mismatches.is_empty()}
	var file=FileAccess.open("res://result.json",FileAccess.WRITE)
	file.store_string(JSON.stringify(report))
	print(JSON.stringify({"cases":count,"mismatches":mismatches.size()}))
	quit(0 if mismatches.is_empty() else 1)
