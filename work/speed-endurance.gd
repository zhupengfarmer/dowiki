extends SceneTree
const ROOT="E:/codex/workspace/地下城"
var plans: Dictionary
var errors: Array=[]
var cfg: Dictionary={}
func act(sim: Sim,it: Dictionary,required: bool=true) -> String:
	var e=sim.apply_intent(it)
	if required and e!="":
		errors.append({"intent":it,"error":e,"level":sim.st.hero.lvl})
	return e
func allocate(sim: Sim,main: String,asc: String) -> void:
	var p: Dictionary = plans.plans[main]
	if str(sim.star_slots()[0]) != str(p.boards[0]):
		act(sim,{"a":"star_slot","idx":0,"to":p.boards[0]})
	while sim.skill_points_free() > 0:
		var id = str(p.order[sim.skill_points_spent()])
		var board = Defs.talent_board(id)
		if not board in sim.star_slots():
			act(sim,{"a":"star_slot","idx":p.boards.find(board),"to":board})
		if act(sim,{"a":"skill","id":id}) != "":
			break
	for id in p.specials:
		if sim.skill_rank(id) == 0 and sim.skill_error(id) == "":
			act(sim,{"a":"skill","id":id})
	if int(sim.st.hero.lvl) >= 10:
		if sim.asc_id() != asc:
			act(sim,{"a":"asc","to":asc})
		var seq: Array = plans.asc[str(cfg.get("asc_order",asc))]
		while sim.asc_points_free() > 0:
			var id = "as_" + asc + "_" + str(int(seq[sim.asc_nodes().size()]))
			if act(sim,{"a":"asc_node","id":id}) != "":
				break

func skills(sim: Sim,basic: String,strong: String,specials: Array) -> void:
	var desired = [basic,strong]
	desired.append_array(specials)
	for i in 4:
		if not sim.slot_open(i):
			continue
		var id = str(desired[i]) if i < desired.size() else ""
		var from=sim.stone_slot_of(id)
		if from>=0 and from!=i:
			act(sim,{"a":"stone_move","slot":from,"idx":i})
		var old = sim.stone_at(i)
		if old != null and str(old.sg) == id:
			continue
		if id == "":
			if old != null:
				act(sim,{"a":"stone_take","slot":i,"pick":-1})
		elif sim.ability_slots()[i] != id:
			act(sim,{"a":"stone_get","id":id,"slot":i})


func _init() -> void:
	var args=OS.get_cmdline_user_args()
	var cls=str(args[0])
	var file=str(args[1])
	var saved: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(file))
	var source=Sim.new(Sim._ints(saved.state))
	plans=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/knight-plans.json"))
	var monk_plans: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/monk-plans.json"))
	plans.asc.merge(monk_plans.asc)
	var rows: Array=[]
	var ascs=["pyreknight","ironclad"] if cls=="knight" else ["stonefist"]
	for plan_id in ["titan_ward"]:
		for asc in ascs:
			for map_id in [[10,7]]:
				for seed_value in [1103,2707,4289]:
					var sim=Sim.new(Sim._ints(JSON.parse_string(JSON.stringify(source.save_state()))))
					sim.rng=DRng.new(seed_value)
					cfg={"asc":asc}
					for idx in range(3,-1,-1):
						act(sim,{"a":"star_slot","idx":idx,"to":""})
					allocate(sim,plan_id,asc)
					sim.st.zone=map_id[0]
					sim.st.depth=map_id[1]
					sim.st.diff=2
					sim.st.auto=false
					sim.st.hero.xp=-1000000000
					sim.st.keys=[10,10,10]
					sim._restart_depth()
					sim.st.hero.hp=sim.hs.max_hp
					sim.st.mana=sim.hs.max_mana
					var start=int(sim.st.tick)
					var row={"plan":plan_id,"asc":asc,"seed":seed_value,"zone":map_id[0],"depth":map_id[1],"status":"timeout","seconds":0,"min_hp_pct":100.0,"max_hit":0,"potions":0,"boss_seconds":-1,"stats":sim.hs.duplicate(true),"skills":sim.ability_slots().duplicate(),"damage":{}}
					var boss_tick=-1
					for i in 72000:
						var evs=sim.step()
						row.min_hp_pct=minf(row.min_hp_pct,float(sim.st.hero.hp)*100/maxf(1,sim.hs.max_hp))
						for ev in evs:
							if ev.e=="spawn" and sim.st.enc=="boss":
								boss_tick=sim.st.tick
							if ev.e in ["eatk","hdot"]:
								row.max_hit=maxi(row.max_hit,int(ev.get("d",0)))
							if ev.e=="potion":
								row.potions+=1
							if ev.e=="skill":
								var id=str(ev.get("id","unknown"))
								for hit in ev.get("hits",[]):
									row.damage[id]=int(row.damage.get(id,0))+int(hit[1])
						if sim.st.phase in ["done","dead"]:
							row.status="cleared" if sim.st.phase=="done" else "dead"
							if boss_tick>=0:
								row.boss_seconds=float(int(sim.st.tick)-boss_tick)/10
							break
					row.seconds=float(int(sim.st.tick)-start)/10
					row.enemies=sim.st.enemies.duplicate(true)
					print("ENDURANCE ROW ",plan_id," ",asc," ",seed_value," ",row.status," ",row.seconds)
					rows.append(row)
			print("BOUNDARY ",cls," ",plan_id," ",asc," rows=",rows.size())
	var f=FileAccess.open(ROOT+"/outputs/"+cls+"-血月终图长战复核.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"source":file,"rows":rows,"errors":errors,"policy":"Laboratory only. Actual naturally earned equipment, cultivated skill levels and consumable state preserved. Legal main/sub star and ascension reallocation; three combat seeds; bloodmoon4-7 and10-7. No minimum-health ranking criterion. Map, combat RNG, initial health/mana initialized; XP frozen. This is not a natural campaign."},"\t"))
	f.close()
	print("FINISH BOUNDARY ",cls," rows=",rows.size()," errors=",errors.size())
	quit(0 if errors.is_empty() else 2)
