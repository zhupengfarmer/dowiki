func effective_health(sim: Sim,o: Dictionary) -> float:
	var lv=int(sim.st.hero.lvl)
	var taken=0.0
	for kind in ["physical","fire","cold","lightning","poison","arcane"]:
		var defense=int(o.get("armor" if kind=="physical" else "mres",0))
		var factor=(1.0-float(Defs.armor_reduction_bp(defense,lv))/10000)*(1.0-float(clampi(int(o.get("res_"+kind+"_bp",0)),0,10000))/10000)
		taken+=factor*(.5 if kind=="physical" else .1)
	taken*=1.0-float(clampi(int(o.dr_bp),-10000,Defs.CAP_DR_BP))/10000
	return float(o.max_hp)/maxf(.001,taken)/maxf(.2,1.0-float(o.get("dodge_bp",0))/10000)

func gear_score(sim: Sim,o: Dictionary) -> float:
	var effective=effective_health(sim,o)
	var floor_value=maxf(1,float(rec.get("survival_floor",effective_health(sim,sim.hs)*.6)))
	var enough=effective/floor_value
	var damage=float(o.dps10)
	if sim.skill_rank("sp_artificer_siegewright_1")>0:
		damage+=float(o.get("thorns",0))*5
	if sim.skill_rank("sp_titan_0")>0:
		damage+=float(o.max_hp)*5/3
	var heal=float(o.get("regen",0))+float(o.get("loh",0))*1.5+float(o.get("lok",0))*.1
	return maxf(1,damage)*pow(minf(1,enough),2.0)*pow(maxf(.01,enough),.04)*pow(1+heal/maxf(10,float(o.max_hp)*.03),.08)*pow(maxf(.1,1+float(o.get("xp_bp",0))/10000),.7 if int(sim.st.hero.lvl)<70 else 0.0)*pow(maxf(.1,1+float(o.get("move_bp",0))/10000),.5)
