extends SceneTree
const ROOT="E:/codex/workspace/地下城"
var plans: Dictionary
var result: Dictionary={"rows":[],"errors":[],"policy":"Controlled fixed equipment; full-map simulation. Not natural progression."}
var errors: Array=[]
func _init() -> void:
	plans=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/knight-plans.json"))
	var args=OS.get_cmdline_user_args()
	var mode=str(args[0]) if args.size() else "screen"
	if mode=="validate":
		validate()
	elif mode in ["variants","elements"]:
		variants()
	else:
		matrix(mode)
	result.errors=errors
	var f=FileAccess.open(ROOT+"/outputs/骑士矩阵-"+mode+".json",FileAccess.WRITE)
	f.store_string(JSON.stringify(result,"\t"))
	print("FINISH MATRIX ",mode," rows=",result.rows.size()," errors=",errors.size())
	quit(0 if errors.is_empty() else 2)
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
func skills(sim: Sim,basic: String,strong: String,specials: Array,gl: int=1) -> void:
	var ids=[basic,strong]
	ids.append_array(specials)
	for i in 4:
		if not sim.slot_open(i):
			continue
		var id=str(ids[i])
		if id=="" or int(Defs.ABILITIES[id].lvl)>int(sim.st.hero.lvl):
			continue
		if sim.ability_slots()[i]==id or act(sim,{"a":"stone_get","id":id,"slot":i})=="":
			sim.stone_at(i).gl=gl
	sim.recompute()
func fixed_gear(lv: int,seed_value: int) -> Dictionary:
	var sim=Sim.new(Sim.new_state(seed_value,"knight"))
	sim.st.hero.lvl=lv
	sim.recompute()
	var r=DRng.new(seed_value+lv*101)
	for slot in Defs.EQUIP_SLOTS:
		var s="ring" if slot=="ring2" else str(slot)
		var best=null
		var value=0.0
		for n in 5:
			var it=Items.generate(r,lv,2,"knight",s,"knight",0,10000)
			var eq=sim.st.hero.equip.duplicate()
			eq[slot]=it
			var o=sim.stats_with(eq)
			var v=pow(maxf(1,float(o.dps10)),.8)*pow(maxf(1,float(o.max_hp)),.6)
			if v>value:
				value=v
				best=it
		best.id=100+Defs.EQUIP_SLOTS.find(slot)
		sim.st.hero.equip[slot]=best
		sim.recompute()
	return sim.st.hero.equip.duplicate(true)
func run_one(lv: int,seed_value: int,gear: Dictionary,b: String,s: String,a: String,p: String,spec: Array,diff: int=0,limit: int=6000) -> Dictionary:
	var sim=Sim.new(Sim.new_state(seed_value,"knight"))
	sim.st.hero.lvl=lv
	sim.st.hero.xp=-1000000000
	sim.st.hero.equip=gear.duplicate(true)
	var wt="mace" if b=="k_knell" else ("greatsword" if s=="k_windup" else ("spear" if s=="k_skewer" else "sword"))
	sim.st.hero.equip.weapon.wtype=wt
	sim.recompute()
	allocate(sim,p,a)
	skills(sim,b,s,spec,maxi(1,lv/10))
	sim.st.zone=[1,2,3,5,7,8,10][clampi(lv/10-1,0,6)]
	sim.st.depth=7
	sim.st.diff=diff
	sim.st.auto=false
	sim.st.keys=[10,10,10]
	sim.st.pot_tier=mini(7,maxi(0,1+(lv-5)/10))
	sim.st.pot_at=65
	sim.recompute()
	sim.st.hero.hp=sim.hs.max_hp
	sim._restart_depth()
	var row={"level":lv,"seed":seed_value,"basic":b,"strong":s,"asc":a,"plan":p,"specials":spec,"weapon":wt,"diff":diff,"zone":sim.st.zone,"depth":7,"status":"timeout","min_hp_pct":100.0,"max_hit":0,"boss_seconds":-1,"potions":0,"damage":{}}
	var boss_tick=-1
	for tick_index in limit:
		var evs=sim.step()
		row.min_hp_pct=minf(row.min_hp_pct,float(sim.st.hero.hp)*100/maxf(1,sim.hs.max_hp))
		for ev in evs:
			if ev.e=="spawn" and sim.st.enc in ["boss","mini"]:
				boss_tick=sim.st.tick
			if ev.e in ["eatk","hdot"]:
				row.max_hit=maxi(row.max_hit,int(ev.get("d",0)))
			if ev.e=="potion":
				row.potions+=1
			if ev.e in ["skill","proc","tick"]:
				var id=str(ev.get("id",ev.get("s","unknown")))
				var amount=int(ev.get("d",0))
				for hit in ev.get("hits",[]):
					amount+=int(hit[1])
				row.damage[id]=int(row.damage.get(id,0))+amount
		if sim.st.phase in ["done","dead"]:
			row.status="cleared" if sim.st.phase=="done" else "dead"
			if boss_tick>=0:
				row.boss_seconds=float(int(sim.st.tick)-boss_tick)/10
			break
	row.seconds=float(sim.st.tick)/10
	row.enemy_hp_left=0
	row.enemy_hp_max=0
	for e in sim.st.enemies:
		row.enemy_hp_left+=maxi(0,e.hp)
		row.enemy_hp_max+=e.mhp
	row.stats={"hp":sim.hs.max_hp,"dps10":sim.hs.dps10,"armor":sim.hs.armor,"mres":sim.hs.mres,"thorns":sim.hs.get("thorns",0),"dr":sim.hs.dr_bp}
	return row
func matrix(mode: String) -> void:
	var candidates: Array=[]
	var levels=[10,20,30,40,50,60,70] if mode=="screen" else [30,50,70]
	if mode=="screen":
		for lv in levels:
			var gear=fixed_gear(lv,1103)
			for b in ["k_hew","k_rivet","k_knell","k_arc","k_kindle"]:
				if int(Defs.ABILITIES[b].lvl)>lv:
					continue
				for s in ["k_split","k_squire","k_tremor","k_windup","k_skewer","k_tempest","k_oath"]:
					if int(Defs.ABILITIES[s].lvl)>lv or (b=="k_knell" and s in ["k_windup","k_skewer"]):
						continue
					for a in ["ironclad","warlord","pyreknight"]:
						result.rows.append(run_one(lv,1103,gear,b,s,a,"titan_speed",["k_banner","k_aegis"]))
			print("MATRIX SCREEN level=",lv," rows=",result.rows.size())
	else:
		var prev: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/outputs/骑士矩阵-screen.json"))
		for lv in levels:
			var pool: Array=prev.rows.filter(func(r):return int(r.level)==lv and r.status=="cleared")
			pool.sort_custom(func(a,b):return float(a.seconds)<float(b.seconds))
			var unique: Dictionary={}
			for r in pool:
				var key=str(r.basic)+":"+str(r.strong)+":"+str(r.asc)
				if unique.has(key):
					continue
				unique[key]=true
				candidates.append(r)
				if unique.size()>=6:
					break
		for c in candidates:
			var lv=int(c.level)
			var gear=fixed_gear(lv,1103)
			for plan in plans.plans:
				for specs in [["k_banner","k_aegis"],["k_banner","k_legion"],["k_aegis","k_leash"],["k_leash","k_legion"],["k_banner","k_leap"],["k_leash","k_leap"],["k_banner","k_exec"],["k_guard","k_banner"]]:
					if specs[0]=="k_guard" and (c.basic=="k_knell" or c.strong in ["k_windup","k_skewer"]):
						continue
					if int(Defs.ABILITIES[specs[1]].lvl)>lv or int(Defs.ABILITIES[specs[0]].lvl)>lv:
						continue
					result.rows.append(run_one(lv,1103,gear,c.basic,c.strong,c.asc,plan,specs))
			print("MATRIX REFINE level=",lv," ",c.basic," ",c.strong," ",c.asc," rows=",result.rows.size())
func validate() -> void:
	for p in plans.plans:
		for a in ["ironclad","warlord","pyreknight"]:
			var sim=Sim.new(Sim.new_state(12,"knight"))
			for lv in range(1,71):
				sim.st.hero.lvl=lv
				allocate(sim,p,a)
				if sim.skill_points_spent()!=lv:
					errors.append({"reason":"unspent","level":lv,"plan":p,"asc":a})
	result.rows.append({"kind":"allocation","plans":plans.plans.size(),"levels":70,"asc":3})

func variants() -> void:
	for lv in [70]:
		var gear=fixed_gear(lv,1103)
		for b in Defs.ABILITIES:
			if Defs.ABILITIES[b].cls!="knight" or Defs.ABILITIES[b].kind!="basic" or int(Defs.ABILITIES[b].lvl)>lv:
				continue
			for s in Defs.ABILITIES:
				if Defs.ABILITIES[s].cls!="knight" or Defs.ABILITIES[s].kind!="strong" or int(Defs.ABILITIES[s].lvl)>lv:
					continue
				if b=="k_knell" and s in ["k_windup","k_skewer"]:
					continue
				for a in ["ironclad","warlord","pyreknight"]:
					result.rows.append(run_one(lv,1103,gear,b,s,a,"titan_speed",["k_banner","k_aegis"]))
			print("MATRIX VARIANTS level=",lv," basic=",b," rows=",result.rows.size())
			var f=FileAccess.open(ROOT+"/outputs/骑士矩阵-elements.json",FileAccess.WRITE)
			f.store_string(JSON.stringify(result,"\t"))
			f.close()
