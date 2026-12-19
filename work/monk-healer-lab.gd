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
	plans=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/knight-plans.json"))
	var mp: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/monk-plans.json"))
	plans.asc.merge(mp.asc)
	var file=str(OS.get_cmdline_user_args()[0])
	var saved: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(file))
	var source=Sim.new(Sim._ints(saved.state))
	var rows: Array=[]
	var cases=[
		["mk_hurl","mk_spirits",["mk_skin","mk_golem"]],
		["mk_hurl","mk_fissure",["mk_skin","mk_titan"]],
		["mk_hurl","mk_shatter",["mk_skin","mk_echo"]],
		["mk_rising","",["mk_skin","mk_titan"]],
		["mk_rising","mk_fissure",["mk_skin","mk_titan"]],
		["mk_fist","mk_fissure",["mk_skin","mk_titan"]]
	]
	for c in cases:
		for seed_value in [1103,2707,4289]:
			var sim=Sim.new(Sim._ints(JSON.parse_string(JSON.stringify(source.save_state()))))
			sim.rng=DRng.new(seed_value)
			cfg={"asc":"stonefist"}
			for idx in range(3,-1,-1):
				act(sim,{"a":"star_slot","idx":idx,"to":""})
			allocate(sim,"titan_siege_ward","stonefist")
			skills(sim,c[0],c[1],c[2])
			for slot in 4:
				if sim.stone_at(slot)!=null:
					sim.stone_at(slot).gl=20
			sim.st.zone=3
			sim.st.depth=7
			sim.st.diff=2
			sim.st.auto=false
			sim.st.hero.xp=-1000000000
			sim.st.keys=[10,10,10]
			sim.recompute()
			sim._restart_depth()
			sim.st.hero.hp=sim.hs.max_hp
			sim.st.mana=sim.hs.max_mana
			var start=int(sim.st.tick)
			var row={"basic":c[0],"strong":c[1],"specials":c[2],"seed":seed_value,"status":"timeout","seconds":0,"min_hp_pct":100.0,"boss_seconds":-1,"enemy_healing":0,"stats":sim.hs.duplicate(true)}
			var boss_tick=-1
			for i in 36000:
				for ev in sim.step():
					if ev.e=="spawn" and sim.st.enc=="boss":
						boss_tick=sim.st.tick
					if ev.e=="eheal":
						row.enemy_healing+=int(ev.n)
				row.min_hp_pct=minf(row.min_hp_pct,float(sim.st.hero.hp)*100/maxf(1,sim.hs.max_hp))
				if sim.st.phase in ["done","dead"]:
					row.status="cleared" if sim.st.phase=="done" else "dead"
					if boss_tick>=0:
						row.boss_seconds=float(int(sim.st.tick)-boss_tick)/10
					break
			row.seconds=float(int(sim.st.tick)-start)/10
			row.enemies=sim.st.enemies.duplicate(true)
			rows.append(row)
			print("HEALER ROW ",c," seed=",seed_value," ",row.status," ",row.seconds)
	var f=FileAccess.open(ROOT+"/outputs/武僧治疗Boss技能复核.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"source":file,"rows":rows,"errors":errors,"policy":"Laboratory only: earned natural gear, controlled GL20 on all equipped stones, legal main/sub stars and stonefist ascension, bloodmoon3-7 healer boss. New skill cultivation time is excluded here and must be tested in natural continuation."},"\t"))
	f.close()
	quit(0 if errors.is_empty() else 2)
