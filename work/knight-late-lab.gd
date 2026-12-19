extends SceneTree
const ROOT="E:/codex/workspace/地下城"
var plans: Dictionary
var errors: Array=[]
func act(sim: Sim,it: Dictionary,required: bool=true) -> String:
	var e=sim.apply_intent(it)
	if required and e!="":
		errors.append({"intent":it,"error":e,"level":sim.st.hero.lvl})
	return e
func skills(sim: Sim,basic: String,strong: String,specials: Array,gl: int=1) -> void:
	var ids=[basic,strong]
	ids.append_array(specials)
	for i in 4:
		if not sim.slot_open(i):
			continue
		var id=str(ids[i])
		if id=="" or int(Defs.ABILITIES[id].lvl)>int(sim.st.hero.lvl):
			continue
		var from=sim.stone_slot_of(id)
		if from>=0 and from!=i:
			act(sim,{"a":"stone_move","slot":from,"idx":i})
		if sim.ability_slots()[i]==id or act(sim,{"a":"stone_get","id":id,"slot":i})=="":
			sim.stone_at(i).gl=gl
	sim.recompute()
func _init() -> void:
	plans=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/knight-plans.json"))
	var file=str(OS.get_cmdline_user_args()[0])
	var saved: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(file))
	var source=Sim.new(Sim._ints(saved.state))
	var rows: Array=[]
	var cases=[
		["k_hew","k_squire",["k_guard","k_banner"]],
		["k_hew","k_squire",["k_banner","k_aegis"]],
		["k_hew","k_squire",["k_banner","k_leash"]],
		["k_hew","k_squire",["k_aegis","k_leash"]],
		["k_hew","k_windup",["k_banner","k_leash"]],
		["k_kindle_phy","k_windup",["k_banner","k_aegis"]],
		["k_hew","k_tempest",["k_banner","k_leash"]],
		["k_rivet","k_tempest",["k_banner","k_leash"]],
		["k_hew","k_skewer",["k_banner","k_leash"]],
		["k_hew","k_tremor",["k_banner","k_leash"]]
	]
	for c in cases:
		for seed_value in [1103,2707,4289]:
			var sim=Sim.new(Sim._ints(JSON.parse_string(JSON.stringify(source.save_state()))))
			sim.rng=DRng.new(seed_value)
			# Laboratory only: equal cultivated GL20 and equal weapon numbers.
			# Weapon type is changed solely to compare legal skill possibilities.
			sim.st.hero.equip.weapon.wtype="greatsword" if c[1]=="k_windup" else ("spear" if c[1]=="k_skewer" else "sword")
			sim.recompute()
			skills(sim,str(c[0]),str(c[1]),c[2],20)
			sim.st.zone=4
			sim.st.depth=7
			sim.st.diff=2
			sim.st.auto=false
			sim.st.hero.xp=-1000000000
			sim.st.keys=[10,10,10]
			sim._restart_depth()
			sim.st.hero.hp=sim.hs.max_hp
			sim.st.mana=sim.hs.max_mana
			var start=int(sim.st.tick)
			var row={"basic":c[0],"strong":c[1],"specials":c[2],"seed":seed_value,"zone":4,"depth":7,"diff":2,"status":"timeout","seconds":0,"min_hp_pct":100.0,"max_hit":0,"potions":0,"boss_seconds":-1,"damage":{}}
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
			rows.append(row)
		print("LATE LAB ",c," rows=",rows.size())
	var f=FileAccess.open(ROOT+"/outputs/骑士血月技能复核.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"source":file,"rows":rows,"errors":errors,"policy":"Laboratory bloodmoon4-7, actual mature natural equipment, equal GL20 and controlled weapon type, existing stars/ascension/pets/blessings; no new campaign or natural loot claims."},"\t"))
	f.close()
	print("FINISH LATE LAB rows=",rows.size()," errors=",errors.size())
	quit(0 if errors.is_empty() else 2)
