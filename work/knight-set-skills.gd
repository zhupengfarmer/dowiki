func set_skills(sim: Sim) -> void:
	var lv=int(sim.st.hero.lvl)
	var basic=str(cfg.basic)
	if lv<int(Defs.ABILITIES[basic].lvl) or not sim.weapon_fits(basic):
		basic="k_hew"
	var strong=str(cfg.strong)
	if lv<int(Defs.ABILITIES[strong].lvl) or not sim.weapon_fits(strong):
		strong="k_squire" if lv>=5 else "k_split"
	var special_ids: Array=cfg.specials
	var first=str(special_ids[0])
	var second=str(special_ids[1])
	if lv<int(Defs.ABILITIES[first].lvl) or not sim.weapon_fits(first):
		first="k_banner" if lv>=8 else ""
	if lv<int(Defs.ABILITIES[second].lvl) or not sim.weapon_fits(second) or first==second:
		second="k_aegis" if lv>=20 and first!="k_aegis" else ""
	skills(sim,basic,strong if lv>=5 else "",[first,second])
