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
	var ascs=["ironclad","warlord","pyreknight"] if cls=="knight" else ["stoneguard","stonefist","earthshaker"]
	for plan_id in ["titan_speed","titan_ward","titan_siege_ward"]:
		for asc in ascs:
			for map_id in [[4,7],[10,7]]:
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
					rows.append(row)
			print("BOUNDARY ",cls," ",plan_id," ",asc," rows=",rows.size())
	var f=FileAccess.open(ROOT+"/outputs/"+cls+"-速度生存边界复核.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"source":file,"rows":rows,"errors":errors,"policy":"Laboratory only. Actual naturally earned equipment, cultivated skill levels and consumable state preserved. Legal main/sub star and ascension reallocation; three combat seeds; bloodmoon4-7 and10-7. No minimum-health ranking criterion. Map, combat RNG, initial health/mana initialized; XP frozen. This is not a natural campaign."},"\t"))
	f.close()
	print("FINISH BOUNDARY ",cls," rows=",rows.size()," errors=",errors.size())
	quit(0 if errors.is_empty() else 2)
