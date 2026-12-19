extends SceneTree
const ROOT="E:/codex/workspace/地下城"
var plans: Dictionary
var errors: Array=[]
func act(sim: Sim,it: Dictionary,required: bool=true) -> String:
	var e=sim.apply_intent(it)
	if required and e!="":
		errors.append({"intent":it,"error":e,"level":sim.st.hero.lvl})
	return e
func allocate(sim: Sim,main: String,asc: String) -> void:
	var p: Dictionary=plans.plans[main]
	act(sim,{"a":"star_slot","idx":0,"to":p.boards[0]})
	while sim.skill_points_free()>0:
		var id=str(p.order[sim.skill_points_spent()])
		var board=Defs.talent_board(id)
		if not board in sim.star_slots():
			act(sim,{"a":"star_slot","idx":p.boards.find(board),"to":board})
		if act(sim,{"a":"skill","id":id})!="":
			break
	for id in p.specials:
		if sim.skill_rank(id)==0 and sim.skill_error(id)=="":
			act(sim,{"a":"skill","id":id})
	if int(sim.st.hero.lvl)>=10:
		act(sim,{"a":"asc","to":asc})
		while sim.asc_points_free()>0:
			var id="as_"+asc+"_"+str(int(plans.asc[asc][sim.asc_nodes().size()]))
			if act(sim,{"a":"asc_node","id":id})!="":
				break
func _init() -> void:
	plans=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/knight-plans.json"))
	var args=OS.get_cmdline_user_args()
	var file=str(args[0])
	var saved: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(file))
	var source=Sim.new(Sim._ints(saved.state))
	assert(int(source.st.hero.lvl)>=60)
	var rows: Array=[]
	for plan_id in plans.plans:
		for diff in [0,1,2]:
			for seed_value in [1103,2707,4289]:
				var sim=Sim.new(Sim._ints(JSON.parse_string(JSON.stringify(source.save_state()))))
				# Laboratory copies only: preserve the naturally acquired kit and skill GL.
				# A fresh combat RNG and selected terminal map isolate combat variation.
				sim.rng=DRng.new(seed_value)
				for idx in range(3,-1,-1):
					act(sim,{"a":"star_slot","idx":idx,"to":""})
				allocate(sim,str(plan_id),sim.asc_id())
				sim.st.zone=10
				sim.st.depth=7
				sim.st.diff=diff
				sim.st.keys=[10,10,10]
				sim.st.auto=false
				sim.st.hero.xp=-1000000000
				sim.recompute()
				sim.st.hero.hp=sim.hs.max_hp
				sim._restart_depth()
				sim.st.hero.hp=sim.hs.max_hp
				sim.st.mana=sim.hs.max_mana
				var start=int(sim.st.tick)
				var row={"plan":plan_id,"diff":diff,"seed":seed_value,"status":"timeout","seconds":0,"min_hp_pct":100.0,"max_hit":0,"potions":0,"boss_seconds":-1,"stats":sim.hs.duplicate(true)}
				var boss_tick=-1
				for i in 18000:
					var evs=sim.step()
					row.min_hp_pct=minf(row.min_hp_pct,float(sim.st.hero.hp)*100/maxf(1,sim.hs.max_hp))
					for ev in evs:
						if ev.e=="spawn" and sim.st.enc=="boss":
							boss_tick=sim.st.tick
						if ev.e in ["eatk","hdot"]:
							row.max_hit=maxi(row.max_hit,int(ev.get("d",0)))
						if ev.e=="potion":
							row.potions+=1
					if sim.st.phase in ["done","dead"]:
						row.status="cleared" if sim.st.phase=="done" else "dead"
						if boss_tick>=0:
							row.boss_seconds=float(int(sim.st.tick)-boss_tick)/10
						break
				row.seconds=float(int(sim.st.tick)-start)/10
				rows.append(row)
		print("BENCH ",plan_id," rows=",rows.size())
	var report={"source":file,"level":source.st.hero.lvl,"source_route":saved.record.route,"plans":plans.plans.keys(),"rows":rows,"errors":errors,"policy":"Laboratory only, actual natural equipment and cultivated skills, legal main/sub allocations, three combat seeds, each difficulty terminal map; map/RNG/health initialized in isolated copies. Not a new natural campaign."}
	var label=str(args[1]) if args.size()>1 else str(saved.record.route)
	var f=FileAccess.open(ROOT+"/outputs/骑士自然装备星盘复核-"+label+".json",FileAccess.WRITE)
	f.store_string(JSON.stringify(report,"\t"))
	f.close()
	print("FINISH BENCH ",rows.size()," errors=",errors.size())
	quit(0 if errors.is_empty() else 2)
