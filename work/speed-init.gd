	if not rec.has("policy_changes"):
		rec.policy_changes=[]
	if not rec.policy_changes.any(func(c):return str(c.id)=="speed_objective_v6"):
		rec.policy_changes.append({"id":"speed_objective_v6","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"Minimize elapsed natural simulation time to70 and bloodmoon clear; saturating defense benefit after empirical survival floor; no enemy-level or minimum-health gate; prioritize higher-area loot after70; two recovery runs; no injection."})
		rec.survival_floor=effective_health(sim,sim.hs)*.6
		farm_left=0
		blocked={}
