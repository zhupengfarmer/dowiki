extends SceneTree
var checks:Array=[]
func check(label:String,ok:bool)->void:
	checks.append({"name":label,"pass":ok})
func _initialize()->void:
	check("new game version",Defs.BUILD=="0.53.172")
	check("license price",ShopData.MARKET_PRICE==30)
	check("repeat threshold",Defs.TH_PAIR_N==6)
	check("normal settlement",TradeHouse.settle_s==60)
	var now:int=1000000
	var t=TradeHouse.new()
	var key=TradeHouse.pair_key("a","b")
	t.pairs[key]=[now,now,now,now]
	check("fifth transaction not pair flagged",t.suspect("a","b","item","gold",20000,now)=="")
	t.pairs[key].append(now)
	check("sixth transaction pair flagged",t.suspect("a","b","item","gold",20000,now)=="pair")
	t._settle({"lid":1,"sid":"a","item":{"id":1,"ilvl":70},"cur":"gold","price":20000},"b",20000,now)
	check("pair uses short settlement",t.box("a").held.size()==1&&t.box("a").held[0].why=="settle"&&t.box("a").held[0].until==now+60)
	check("pair stays in audit record",t.suspects.size()==1&&t.suspects[0].why=="pair")
	t.release(now+59)
	check("normal settlement not early",t.box("a").gold==0)
	t.release(now+60)
	check("normal settlement released",t.box("a").gold==20000&&t.box("a").held.is_empty())
	t=TradeHouse.new()
	t.box("a").held=[{"cur":"gold","n":100,"until":now+1000,"why":"pair"},{"cur":"gold","n":200,"until":now+1000,"why":"big"},{"cur":"stars","n":300,"until":now+1000,"why":"odd"}]
	t.release(now)
	check("old pair hold released immediately",t.box("a").gold==100)
	check("other holds preserved",t.box("a").held.size()==2&&t.box("a").stars==0)
	t=TradeHouse.new()
	t._settle({"lid":1,"sid":"a","item":{"id":1,"ilvl":70},"cur":"gold","price":Defs.TH_BIG_GOLD},"b",Defs.TH_BIG_GOLD,now)
	check("large transaction still held 72h",t.box("a").held.size()==1&&t.box("a").held[0].why=="big"&&t.box("a").held[0].until==now+72*3600)
	t.release(now+60)
	check("large transaction not released after 1 minute",t.box("a").gold==0)
	t.release(now+72*3600)
	check("large transaction eventually released",t.box("a").gold==Defs.TH_BIG_GOLD)
	var passed=0
	for c in checks:
		if c.pass:passed+=1
	var f=FileAccess.open("res://trade-actual.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"total":checks.size(),"passed":passed,"checks":checks}));f.close()
	print(JSON.stringify({"total":checks.size(),"passed":passed}))
	quit(0 if passed==checks.size() else 1)
