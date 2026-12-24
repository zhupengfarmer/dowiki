func parts(s, sid):
	var out={}
	for key in ["max_hp","primary","atk","hit","crit_bp","critdmg_bp","strong_bp","minion_bp","minion_more_bp","dmg_bp","dmg_lightning_bp","vs_healthy_bp","boss_bp","regen","heal_bp","armor","mres","dr_bp","cdr_bp","mcr_bp","moc","mana_regen","res_poison_bp","critres_bp"]:out[key]=s.hs.get(key,0)
	out["ability_lv"]=s.ability_level(sid)
	out["am"]=s.am.get(sid,{})
	out["type_bonus"]=s.type_bonus("lightning")
	out["more"]=s.more_bp()
	out["typed_1m"]=s._typed(1000000,"lightning")
	out["cost"]=s.ability_cost(sid)
	out["effects"]=s.tl.keys()
	return out

func isolated_hit(v, shield, stacks):
	var base=cfg.duplicate(true)
	cfg=base.merged(v,true)
	var s=fresh(12000,541,"el_wisps")
	s._spawn_wave()
	var e=s.st.enemies[0].duplicate(true)
	e.hp=10000000000000000;e.mhp=e.hp;e.sl=0;e.ssh=0;e.dodge=0;e.bf={};e.boss=true;e.mini=false
	e.fx={"sunder":[100000,stacks]} if stacks>0 else {}
	s.st.enemies=[e]
	s.st.shield=1 if shield else 0
	s.det_hits=true
	var ctx=s._ctx("el_wisps")
	ctx.sure=true
	var cond=s._cond_bp(e,"el_wisps")
	var hit=s._hero_hit(0,Defs.ABILITIES.el_wisps.hits[0],ctx)
	var out={"id":v.id,"shield":shield,"stacks":stacks,"damage":hit[1],"cond":cond,"more":s.more_bp(),"hp":s.hs.max_hp,"critdmg":s.hs.critdmg_bp}
	cfg=base
	return out

func probe():
	var base=cfg.duplicate(true)
	for v in [{"id":"eternity_on"},{"id":"eternity_off","bl":["u_summons","phoenix","winter"]},{"id":"legion_off","bl":["u_eternity","phoenix","winter"]}]:
		cfg=base.merged(v,true)
		var s=fresh(12000,541,"el_wisps")
		print("PROBE ",JSON.stringify({"id":v.id,"parts":parts(s,"el_wisps")}))
		cfg=base
		print("HIT ",JSON.stringify(isolated_hit(v,true,0)))
	cfg=base
	for v in base.cases:
		cfg=base.merged(v,true)
		var s=fresh(12000,541,"el_wisps")
		print("PARTS ",JSON.stringify({"id":v.id,"parts":parts(s,"el_wisps")}))
		cfg=base
		for shield in [false,true]:
			print("HIT ",JSON.stringify(isolated_hit(v,shield,8 if "pk_stonebreaker" in v.get("sig",cfg.sig) else 0)))
	cfg=base

func _initialize():
	var args=OS.get_cmdline_user_args()
	assert(args.size()==2)
	cfg=JSON.parse_string(FileAccess.get_file_as_string(args[1]))
	if args[0].begins_with("probe"):
		probe()
		quit()
		return
	var base=cfg.duplicate(true)
	for variant in base.cases:
		cfg=base.merged(variant,true)
		for n in cfg.floors:
			for i in int(cfg.reps):
				print(JSON.stringify(run(int(n),int(cfg.seed)+i,"el_wisps",false)))
	quit()
