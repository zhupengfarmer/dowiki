func gear_score(sim: Sim,o: Dictionary) -> float:
	var lv=int(sim.st.hero.lvl)
	var weights: Dictionary={"physical":5.0,"fire":1.0,"cold":1.0,"lightning":1.0,"poison":1.0,"arcane":1.0}
	if not rec.deaths.is_empty():
		var death: Dictionary=rec.deaths.back()
		if int(death.get("diff",0))==sim.difficulty() and not death.get("incoming",{}).is_empty():
			weights={}
			var old: Dictionary=death.stats
			for kind in death.incoming:
				var defense=int(old.get("armor" if str(kind)=="physical" else "mres",0))
				var factor=(1.0-float(Defs.armor_reduction_bp(defense,lv))/10000)*(1.0-float(clampi(int(old.get("res_"+str(kind)+"_bp",0)),0,10000))/10000)
				weights[kind]=float(death.incoming[kind])/maxf(.01,factor)
	var weight_sum=0.0
	var taken=0.0
	for kind in weights:
		var defense=int(o.get("armor" if str(kind)=="physical" else "mres",0))
		var factor=(1.0-float(Defs.armor_reduction_bp(defense,lv))/10000)*(1.0-float(clampi(int(o.get("res_"+str(kind)+"_bp",0)),0,10000))/10000)
		weight_sum+=float(weights[kind])
		taken+=factor*float(weights[kind])
	taken=taken/maxf(.01,weight_sum)*(1.0-float(clampi(int(o.dr_bp),-10000,Defs.CAP_DR_BP))/10000)
	var effective=float(o.max_hp)/maxf(.001,taken)/maxf(.2,1.0-float(o.get("dodge_bp",0))/10000)
	var heal=float(o.get("regen",0))+float(o.get("loh",0))*1.5+float(o.get("lok",0))*(.05 if sim.difficulty()>0 else .3)
	var damage=float(o.dps10)
	if sim.skill_rank("sp_artificer_siegewright_1")>0:
		damage+=float(o.get("thorns",0))*5
	if sim.skill_rank("sp_titan_0")>0:
		damage+=float(o.max_hp)*5/3
	var hard=sim.difficulty()>0 and not rec.deaths.is_empty()
	return pow(maxf(1,damage),.65 if hard else .8)*pow(maxf(1,effective),.9 if hard else .65)*pow(1+heal/maxf(10,float(o.max_hp)*.03),.4)*pow(maxf(.1,1+float(o.get("xp_bp",0))/10000),.5 if lv<70 else 0.0)*pow(maxf(.1,1+float(o.get("gf_bp",0))/10000),.05)
