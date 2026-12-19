extends SceneTree
const ROOT="E:/codex/workspace/地下城"
func _init() -> void:
	var args=OS.get_cmdline_user_args()
	var out=args[0] if args.size() else ROOT+"/work/logs/knight-core-probe-source.json"
	var result={"initial":[],"timed":[],"mechanisms":[]}
	for seed_value in [1103,2707]:
		var sim=Sim.new(Sim.new_state(seed_value,"knight"))
		result.initial.append({"seed":seed_value,"hs":sim.hs.duplicate(true),"state":sim.save_state()})
		for t in 5000:
			sim.step()
		result.timed.append({"seed":seed_value,"hs":sim.hs.duplicate(true),"state":sim.save_state()})
	# Same initial encounter, different direct raw damage. Resolve and mitigation are observed.
	var sim=Sim.new(Sim.new_state(1103,"knight"))
	sim.st.hero.lvl=70
	sim.recompute()
	result.mechanisms.append({"resolve":Defs.BUFFS.resolve,"knell":Defs.STATUS.knell,"cast_order":Sim._cast_order(["k_hew","k_squire","k_banner","k_aegis"]),"star_slot_req":Defs.STAR_SLOT_REQ,"asc_levels":Defs.ASC_LVL})
	for armor in [0,7000,14000,70000]:
		result.mechanisms.append({"armor":armor,"level":70,"reduction_bp":Defs.armor_reduction_bp(armor,70)})
	var f=FileAccess.open(out,FileAccess.WRITE)
	f.store_string(JSON.stringify(result,"\t"))
	print("PROBE COMPLETE ",out)
	quit()
