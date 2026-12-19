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
	var rows: Array=[]
	var cases=[
		["k_hew","k_tempest",["k_banner","k_leash"]],
		["k_hew","k_tempest",["k_banner","k_exec"]],
		["k_hew","k_squire",["k_banner","k_exec"]],
		["k_hew","k_tremor",["k_banner","k_exec"]],
		["k_hew","k_windup",["k_banner","k_exec"]],
		["k_hew","k_oath_phy",["k_banner","k_exec"]]
	] if cls=="knight" else [
		["mk_hurl","mk_spirits",["mk_skin","mk_golem"]],
		["mk_hurl","mk_shatter",["mk_skin","mk_echo"]],
		["mk_rising","mk_fissure",["mk_skin","mk_titan"]],
		["mk_hurl","",["mk_skin","mk_titan"]],
		["mk_rising","",["mk_skin","mk_titan"]]
	]
	for c in cases:
		for seed_value in [1103,2707,4289]:
			var sim=Sim.new(Sim._ints(JSON.parse_string(JSON.stringify(source.save_state()))))
			sim.rng=DRng.new(seed_value)
			cfg={"asc":"pyreknight" if cls=="knight" else "stonefist"}
			for idx in range(3,-1,-1):
				act(sim,{"a":"star_slot","idx":idx,"to":""})
			allocate(sim,"titan_ward" if cls=="knight" else "titan_siege_ward",cfg.asc)
			if c[1]=="k_windup":
				sim.st.hero.equip.weapon.wtype="greatsword"
				sim.recompute()
			skills(sim,c[0],c[1],c[2])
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
			var row={"basic":c[0],"strong":c[1],"specials":c[2],"seed":seed_value,"status":"timeout","seconds":0,"min_hp_pct":100.0,"boss_min_hp_pct":100.0,"boss_hp":boss.mhp,"stats":sim.hs.duplicate(true),"stones":[]}
			for slot in 4:
				var st=sim.stone_at(slot)
				row.stones.append(null if st==null else {"sg":st.sg,"gl":st.gl,"effective":sim.ability_level(st.sg)})
			for i in 12000:
				sim.step()
				row.min_hp_pct=minf(row.min_hp_pct,float(sim.st.hero.hp)*100/maxf(1,sim.hs.max_hp))
				row.boss_min_hp_pct=minf(row.boss_min_hp_pct,float(boss.hp)*100/maxf(1,boss.mhp))
				if sim.st.phase in ["done","dead"]:
					row.status="cleared" if sim.st.phase=="done" else "dead"
					break
			row.seconds=float(int(sim.st.tick)-start)/10
			row.boss_final=boss.duplicate(true)
			rows.append(row)
			print("REGEN BOSS ",cls," ",c," ",seed_value," ",row.status," sec=",row.seconds," bossMin=",row.boss_min_hp_pct)
	var f=FileAccess.open(ROOT+"/outputs/"+cls+"-回血Boss即时换技复核.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"source":file,"rows":rows,"errors":errors,"policy":"Isolated bloodmoon9-7 boss-only benchmark spawned through original _spawn_wave. Actual earned gear and existing stone GL; newly acquired skills remain GL1 and train naturally during benchmark. Three combat seeds. Windup controls weapon type to greatsword only in laboratory. Initial map/wave/XP/health/mana/RNG controlled; not a campaign time or a legal natural weapon acquisition claim."},"\t"))
	f.close()
	quit(0 if errors.is_empty() else 2)
