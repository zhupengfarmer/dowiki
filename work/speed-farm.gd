func safe_farm(sim: Sim) -> Array:
	var best=[1,1]
	var value=-1.0
	var tried: Dictionary={}
	for index in range(rec.runs.size()-1,maxi(-1,rec.runs.size()-600),-1):
		var r=rec.runs[index]
		if int(r.get("diff",0))!=sim.difficulty():
			continue
		var key=stage_key(int(r.zone),int(r.depth))
		if tried.has(key) or int(r.depth)==7:
			continue
		tried[key]=true
		var n=blocked.get(key,{})
		if not n.is_empty() and int(sim.st.tick)-int(n.tick)<6000:
			continue
		var v=float(r.xp)/maxf(1,float(r.seconds))
		if int(sim.st.hero.lvl)>=70:
			# Required level 70 still has higher numeric gear indices in higher areas.
			v=float(r.gold)/maxf(1,float(r.seconds))*pow(1+float(r.zone)*.2,3)
		if v>value:
			value=v
			best=[int(r.zone),int(r.depth)]
	return best
