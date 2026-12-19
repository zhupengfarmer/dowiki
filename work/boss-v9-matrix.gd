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
	var mp: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/monk-plans.json"))
	plans.asc.merge(mp.asc)
	plans.asc.pyre_burst=[1,3,6,8,2]
	plans.asc.pyre_burst_magic=[1,4,6,8,2]
	var rows: Array=[]
	var variants=[
		["pyreknight","pyreknight","k_hew","k_tempest",["k_banner","k_leash"]],
		["pyreknight","pyre_burst","k_hew","k_tempest",["k_banner","k_leash"]],
		["pyreknight","pyre_burst_magic","k_hew","k_tempest",["k_banner","k_exec"]],
		["warlord","warlord","k_hew","k_squire",["k_banner","k_exec"]]
	] if cls=="knight" else [
		["stonefist","stonefist","mk_hurl","mk_spirits",["mk_skin","mk_golem"]],
		["stonefist","stonefist","mk_hurl","mk_shatter",["mk_skin","mk_echo"]],
		["stonefist","stonefist","mk_rising","mk_spirits",["mk_skin","mk_golem"]],
		["earthshaker","earthshaker","mk_rising","mk_fissure",["mk_skin","mk_titan"]]
	]
	for plan_id in ["titan_speed","titan_ward","titan_siege_ward","conqueror","artificer"]:
		for c in variants:
			for seed_value in [1103,2707]:
				var sim=Sim.new(Sim._ints(JSON.parse_string(JSON.stringify(source.save_state()))))
				sim.rng=DRng.new(seed_value)
				cfg={"asc":c[0],"asc_order":c[1]}
				for idx in range(3,-1,-1):
					act(sim,{"a":"star_slot","idx":idx,"to":""})
				act(sim,{"a":"asc","to":""})
				allocate(sim,plan_id,c[0])
				skills(sim,c[2],c[3],c[4])
				sim.st.zone=9
				sim.st.depth=7
				sim.st.diff=2
				sim.st.auto=false
				sim.st.hero.xp=-1000000000
				sim.st.keys=[10,10,10]
				sim._restart_depth()
				sim.st.wave=int(Defs.stage(9,7).enc)-1
				sim._spawn_wave()
				sim.st.phase="fight"
				sim.st.phase_t=0
				sim.st.hero.hp=sim.hs.max_hp
				sim.st.mana=sim.hs.max_mana
				var start=int(sim.st.tick)
				var boss: Dictionary=sim.st.enemies[0]
				var row={"plan":plan_id,"asc":c[0],"asc_order":c[1],"basic":c[2],"strong":c[3],"specials":c[4],"seed":seed_value,"status":"timeout","seconds":0,"min_hp_pct":100.0,"boss_min_hp_pct":100.0,"boss_hp":boss.mhp,"stats":sim.hs.duplicate(true),"nodes":sim.asc_nodes().duplicate(),"stones":[]}
				for slot in 4:
					var st=sim.stone_at(slot)
					row.stones.append(null if st==null else {"sg":st.sg,"gl":st.gl,"effective":sim.ability_level(st.sg)})
				for i in 6000:
					sim.step()
					row.min_hp_pct=minf(row.min_hp_pct,float(sim.st.hero.hp)*100/maxf(1,sim.hs.max_hp))
					row.boss_min_hp_pct=minf(row.boss_min_hp_pct,float(boss.hp)*100/maxf(1,boss.mhp))
					if sim.st.phase in ["done","dead"]:
						row.status="cleared" if sim.st.phase=="done" else "dead"
						break
				row.seconds=float(int(sim.st.tick)-start)/10
				row.boss_final=boss.duplicate(true)
				rows.append(row)
				print("V9 MATRIX ",cls," ",plan_id," ",c[1]," ",c[3]," ",seed_value," ",row.status," sec=",row.seconds," bossMin=",row.boss_min_hp_pct)
	var f=FileAccess.open(ROOT+"/outputs/"+cls+"-有效伤害与星盘复核.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"source":file,"rows":rows,"errors":errors,"policy":"Isolated bloodmoon9-7 boss benchmark. Actual earned v9 gear and existing skill GL; new skills remain GL1. Legal main/sub star and ascension changes; controlled initial boss wave, XP, HP, mana and combat RNG. Ten-minute screening timeout is not a declaration that the build cannot clear a full map."},"\t"))
	f.close()
	quit(0 if errors.is_empty() else 2)
