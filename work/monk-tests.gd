extends SceneTree

const ROOT = "E:/codex/workspace/地下城"
var plans: Dictionary
var errors: Array = []
var result: Dictionary = {"engine":{},"errors":[],"campaigns":[],"checkpoints":[],"validation":[]}
var out_path = ROOT + "/outputs/武僧离线测试.json"

func _init() -> void:
	plans = JSON.parse_string(FileAccess.get_file_as_string(ROOT + "/work/monk-plans.json"))
	result.engine = Engine.get_version_info()
	var args = OS.get_cmdline_user_args()
	var mode = args[0] if args.size() else "smoke"
	if args.size() > 1:
		out_path = args[1]
	print("START ",mode," user_dir=",OS.get_user_data_dir())
	if mode == "validate":
		validate_plans()
	elif mode == "campaign":
		for seed_value in [1103,2707,4109]:
			for route in ["fist","rising","hurl"]:
				campaign(seed_value,route)
	elif mode == "checkpoint":
		checkpoints()
	elif mode == "guided":
		for route in ["fist","rising","hurl"]:
			campaign(1103,route,true)
	elif mode == "extended":
		extended()
	elif mode == "early_mace":
		early_mace()
	elif mode == "refined70":
		checkpoints(true)
		extended(true)
	else:
		var sim = Sim.new(Sim.new_state(12345,"monk","Offline test"))
		print("SMOKE ",JSON.stringify(sim.hs))
	result.errors = errors
	save_result()
	print("COMPLETE errors=",errors.size())
	quit(0 if errors.is_empty() else 2)

func save_result() -> void:
	var f = FileAccess.open(out_path,FileAccess.WRITE)
	f.store_string(JSON.stringify(result,"\t"))

func act(sim: Sim,it: Dictionary,required: bool = true) -> String:
	var err = sim.apply_intent(it)
	if required and err != "":
		errors.append({"level":sim.st.hero.lvl,"intent":it,"error":err})
	return err

func allocate(sim: Sim,main: String,asc: String) -> void:
	var p: Dictionary = plans.plans[main]
	if str(sim.star_slots()[0]) != main:
		act(sim,{"a":"star_slot","idx":0,"to":main})
	while sim.skill_points_free() > 0:
		var id = str(p.order[sim.skill_points_spent()])
		var board = Defs.talent_board(id)
		if not board in sim.star_slots():
			act(sim,{"a":"star_slot","idx":p.boards.find(board),"to":board})
		if act(sim,{"a":"skill","id":id}) != "":
			break
	for id in p.specials:
		if sim.skill_rank(id) == 0 and sim.skill_error(id) == "":
			act(sim,{"a":"skill","id":id})
	if int(sim.st.hero.lvl) >= 10:
		if sim.asc_id() != asc:
			act(sim,{"a":"asc","to":asc})
		var seq: Array = plans.asc[asc]
		while sim.asc_points_free() > 0:
			var id = "as_" + asc + "_" + str(int(seq[sim.asc_nodes().size()]))
			if act(sim,{"a":"asc_node","id":id}) != "":
				break

func skills(sim: Sim,basic: String,strong: String,specials: Array) -> void:
	var desired = [basic,strong]
	desired.append_array(specials)
	for i in 4:
		if not sim.slot_open(i):
			continue
		var id = str(desired[i]) if i < desired.size() else ""
		var old = sim.stone_at(i)
		if old != null and str(old.sg) == id:
			continue
		if id == "":
			if old != null:
				act(sim,{"a":"stone_take","slot":i,"pick":-1})
		elif sim.ability_slots()[i] != id:
			act(sim,{"a":"stone_get","id":id,"slot":i})

func route_skills(sim: Sim,route: String,guided: bool = false) -> void:
	var lvl = int(sim.st.hero.lvl)
	var basic = "mk_fist"
	if route == "rising" and lvl >= 16:
		basic = "mk_rising"
	elif route == "hurl" and lvl >= 26:
		basic = "mk_hurl"
	var strong = "mk_spirits" if lvl >= 5 else ""
	if lvl >= 18 and not guided:
		strong = "mk_fissure"
	var specials = ["mk_skin" if lvl >= 8 else "", "mk_charge" if lvl >= 20 else ""]
	if guided and lvl >= 30:
		specials[1] = "mk_golem"
	elif guided and route == "hurl" and lvl >= 26:
		specials[1] = ""
	skills(sim,basic,strong,specials)

func score(o: Dictionary) -> float:
	return pow(maxf(1,float(o.dps10)),0.65) * pow(maxf(1,float(o.max_hp)),0.65) / pow(maxf(0.15,1.0-float(o.dr_bp)/10000),0.45) * pow(1.0+(float(o.armor)+float(o.mres))/2000.0,0.2)

func consider(sim: Sim,item: Dictionary,weapon_only_knuckle: bool = true) -> bool:
	if Items.is_fixed(item) or Items.is_sigil(item) or not str(item.get("slot","")) in Defs.SLOTS:
		return false
	if Items.equip_error(item,"monk",int(sim.st.hero.lvl)) != "":
		return false
	if str(item.slot) == "weapon" and weapon_only_knuckle and str(item.get("wtype","")) != "knuckle":
		return false
	var target = sim.equip_target(item)
	var eq: Dictionary = sim.st.hero.equip.duplicate()
	eq[target] = item
	return score(sim.stats_with(eq)) > score(sim.hs)*1.001

func manage(sim: Sim) -> void:
	for item in sim.st.loot.duplicate():
		if Items.is_stone(item):
			act(sim,{"a":"stone_redeem","id":item.id},false)
		elif consider(sim,item):
			if act(sim,{"a":"take","id":item.id},false) == "":
				act(sim,{"a":"equip","id":item.id})
	for item in sim.st.inv.duplicate():
		if consider(sim,item):
			act(sim,{"a":"equip","id":item.id},false)
	for item in sim.st.loot.duplicate():
		if Items.bulk_ok(item) and not Items.is_fixed(item):
			act(sim,{"a":"salvage","id":item.id},false)
	act(sim,{"a":"salvage_all","max_rar":2},false)
	while sim.potion_up_error() == "":
		act(sim,{"a":"potion_up"})
	if sim.life_level("ls0") == 0 and sim.life_error("ls0") == "":
		act(sim,{"a":"life","id":"ls0"})

func snap(sim: Sim) -> Dictionary:
	var stones: Array = []
	for i in 4:
		var it = sim.stone_at(i)
		stones.append(null if it == null else {"sg":it.sg,"gl":it.gl,"gx":it.get("gx",0),"effective":sim.ability_level(it.sg)})
	return {"level":sim.st.hero.lvl,"seconds":float(sim.st.tick)/10,"zone":sim.st.zone,"depth":sim.st.depth,"hp":sim.st.hero.hp,"stats":sim.hs.duplicate(true),"stones":stones,"gold":sim.st.hero.gold,"mats":sim.st.mats.duplicate(true),"kills":sim.st.stats.kills,"deaths":sim.st.stats.deaths,"pot_tier":sim.st.pot_tier,"equipment":sim.st.hero.equip.duplicate(true),"sk":sim.st.hero.sk.duplicate(),"asc":sim.asc_id(),"an":sim.asc_nodes().duplicate()}

func campaign(seed_value: int,route: String,guided: bool = false) -> void:
	var sim = Sim.new(Sim.new_state(seed_value,"monk","Isolated"))
	var record = {"seed":seed_value,"route":route,"snapshots":[],"clears":[],"status":"time_limit","policy":"real loot; knuckles; no sigils/charms/pets/elixirs/crafting/strengthening; salvage unused; campfire; potion upgrades; titan stars; Stonefist; real skill-stone kill XP"}
	if guided:
		record.policy = "real loot; next stage at most hero+1; Stone Spirit kept; Sentinel at 30; no sigils/charms/pets/elixirs/strengthening; every 10 levels fill missing affixes, up to 6 tries per item; campfire and potion upgrades"
	act(sim,{"a":"adv","on":true})
	act(sim,{"a":"potion_at","pct":65})
	var old_lvl = 0
	var next_snap = 10
	for tick_index in (4320000 if guided else 864000):
		var lvl = int(sim.st.hero.lvl)
		if lvl != old_lvl:
			allocate(sim,"titan","stoneguard" if guided and int(sim.st.stats.deaths) >= 5 else "stonefist")
			route_skills(sim,route,guided)
			manage(sim)
			old_lvl = lvl
			if guided and lvl % 10 == 0:
				for item in sim.st.hero.equip.values():
					for attempt in 6:
						var op = "add_p" if Items.prefix_count(item) < 4 else "add_s"
						if act(sim,{"a":"forge","id":item.id,"gem":op},false) != "":
							break
			if lvl >= next_snap:
				record.snapshots.append(snap(sim))
				next_snap += 10
		if guided and sim.st.phase in ["done","nokey"]:
			if sim.st.phase == "nokey":
				act(sim,{"a":"goto","zone":sim.st.zone,"depth":4})
				continue
			var nx = sim._stage_after()
			var advance = sim.key_blocked() or (not nx.is_empty() and int(Defs.enemy_levels(int(nx[0]),int(nx[1]),0)[1]) <= lvl+1)
			if bool(sim.st.get("adv",false)) != advance:
				act(sim,{"a":"adv","on":advance})
			if not advance and sim.cur_needs_key() and sim.keys() < 1:
				act(sim,{"a":"goto","zone":sim.st.zone,"depth":4})
		var evs = sim.step()
		for ev in evs:
			if ev.e == "wave" or ev.e == "depth" or ev.e == "hdie":
				manage(sim)
			if ev.e == "depth":
				if ev.first:
					record.clears.append({"zone":ev.zone,"depth":ev.depth,"hero_level":sim.st.hero.lvl,"seconds":float(sim.st.tick)/10,"run_seconds":float(sim.st.last.t)/10,"deaths":sim.st.stats.deaths})
				if int(ev.zone) == 10 and int(ev.depth) == 7:
					record.status = "normal_cleared"
					break
		if record.status == "normal_cleared":
			break
		if int(sim.st.stats.deaths) >= 120:
			record.status = "death_limit"
			break
		if tick_index % 72000 == 0:
			print("PROGRESS ",seed_value," ",route," ",JSON.stringify({"seconds":float(sim.st.tick)/10,"lvl":sim.st.hero.lvl,"z":sim.st.zone,"d":sim.st.depth,"deaths":sim.st.stats.deaths}))
	record.final = snap(sim)
	result.campaigns.append(record)
	save_result()
	print("CAMPAIGN ",seed_value," ",route," ",record.status," seconds=",record.final.seconds," lvl=",record.final.level," deaths=",record.final.deaths)

func validate_plans() -> void:
	result.skill_validation = []
	for id in Defs.ABILITIES:
		var ab: Dictionary = Defs.ABILITIES[id]
		if str(ab.get("cls","")) != "monk":
			continue
		var slot = 0 if ab.kind == "basic" else (1 if ab.kind == "strong" else 2)
		for lvl in range(1,71):
			for wt in ["knuckle","mace"]:
				var sim = Sim.new(Sim.new_state(12,"monk"))
				sim.st.hero.lvl = lvl
				sim.st.hero.equip.weapon.wtype = wt
				sim.recompute()
				var got = sim.stone_put_error(Items.make_stone(id),slot,-1)
				var allowed = lvl >= maxi(int(ab.lvl),int(Defs.STONE_SLOT_LVL[slot]))
				var weapon_ok = sim.weapon_fits(id)
				var expected_weapon = wt in ab.wt
				var ok = (got == "") == allowed and weapon_ok == expected_weapon
				result.skill_validation.append({"id":id,"lvl":lvl,"weapon":wt,"equip_ok":got=="","weapon_ok":weapon_ok,"ok":ok})
				if not ok:
					errors.append({"reason":"skill_gate","id":id,"lvl":lvl,"weapon":wt,"result":got})
	var xp_sim = Sim.new(Sim.new_state(12,"monk"))
	for i in 135:
		xp_sim._ability_xp()
	if int(xp_sim.stone_at(0).gl) != 2:
		errors.append({"reason":"stone_xp"})
	var pot_sim = Sim.new(Sim.new_state(12,"monk"))
	pot_sim.st.hero.lvl = 5
	pot_sim.st.hero.gold = 0
	pot_sim.st.mats.bloodroot = 6
	if act(pot_sim,{"a":"potion_up"}) != "" or int(pot_sim.st.hero.gold) != 0 or pot_sim.mat("bloodroot") != 0:
		errors.append({"reason":"potion_cost"})
	for main in ["titan","huntress"]:
		for asc in ["stonefist","earthshaker","stoneguard"]:
			var sim = Sim.new(Sim.new_state(12,"monk"))
			for lvl in range(1,71):
				sim.st.hero.lvl = lvl
				allocate(sim,main,asc)
				result.validation.append({"main":main,"asc":asc,"lvl":lvl,"points":sim.skill_points_spent(),"asc_points":sim.asc_nodes().size(),"specials":sim.special_count(main)})
				if sim.skill_points_spent() != lvl:
					errors.append({"plan":main,"level":lvl,"reason":"unspent"})
	result.mob_validation = []
	var reference: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(ROOT + "/outputs/副本与BD数据.json"))
	for stage in reference.stages:
		var sim = Sim.new(Sim.new_state(12,"monk"))
		sim.st.zone = int(stage.zone)
		sim.st.depth = int(stage.depth)
		sim.st.diff = int(stage.diff)
		for mob in stage.mobs:
			var e = sim._make_enemy(mob.id,int(stage.levels[1]),0,int(mob.row),false,int(mob.lead))
			var ok = int(e.mhp) == int(mob.values[1].hp) and int(e.dmg) == int(mob.values[1].dmg)
			result.mob_validation.append({"diff":stage.diff,"zone":stage.zone,"depth":stage.depth,"mob":mob.id,"hp":e.mhp,"dmg":e.dmg,"ok":ok})
			if not ok:
				errors.append({"reason":"mob_mismatch","stage":[stage.diff,stage.zone,stage.depth],"mob":mob.id,"actual":[e.mhp,e.dmg],"reference":mob.values[1]})

func checkpoints(only70: bool = false) -> void:
	var locations = [[1,7],[2,7],[3,7],[5,7],[7,4],[8,7],[10,7]]
	for k in 7:
		if only70 and k != 6:
			continue
		var lvl = (k+1)*10
		for seed_value in [1103,2707,4109]:
			var base = Sim.new(Sim.new_state(seed_value,"monk"))
			base.st.hero.lvl = lvl
			base.recompute()
			var gear_rng = DRng.new(seed_value+lvl*101)
			for j in 100:
				var item = Items.generate(gear_rng,lvl,2,"monk","","monk",0,10000)
				item.id = 100+j
				if consider(base,item):
					base.st.hero.equip[base.equip_target(item)] = item
					base.recompute()
			var basic_ids = ["mk_fist"]
			if lvl >= 12:
				basic_ids.append("mk_stomp")
			if lvl >= 16:
				basic_ids.append("mk_rising")
			if lvl >= 26:
				basic_ids.append("mk_hurl")
			if lvl >= 42:
				basic_ids.append("mk_break")
			var strong_ids = ["mk_spirits","mk_shatter"]
			if lvl >= 18:
				strong_ids.append("mk_fissure")
			if lvl >= 32:
				strong_ids.append("mk_pillar")
			if lvl >= 48:
				strong_ids.append("mk_mountain")
			for basic in basic_ids:
				for strong in strong_ids:
					for asc in ["stonefist","earthshaker","stoneguard"]:
						var sim = Sim.new(base.st.duplicate(true))
						allocate(sim,"titan",asc)
						skills(sim,basic,strong,["mk_skin","mk_charge" if lvl >= 20 else ""])
						for i in 4:
							if sim.stone_at(i) != null:
								sim.stone_at(i).gl = 1 + k
						sim.st.zone = locations[k][0]
						sim.st.depth = locations[k][1]
						sim.st.auto = false
						sim.st.hero.xp = -1000000000
						sim.st.pot_tier = mini(7,1+(lvl-5)/10)
						sim.st.pot_at = 65
						sim.st.keys = [10,0,0]
						sim.recompute()
						sim.st.hero.hp = sim.hs.max_hp
						sim._restart_depth()
						var row = {"level":lvl,"seed":seed_value,"basic":basic,"strong":strong,"asc":asc,"zone":sim.st.zone,"depth":sim.st.depth,"stone_gl":1+k,"start_stats":sim.hs.duplicate(),"min_hp":sim.hs.max_hp,"max_hit":0,"potions":0,"damage":{},"boss_seconds":-1,"status":"timeout"}
						var boss_start = -1
						for tick_index in 18000:
							var evs = sim.step()
							row.min_hp = mini(row.min_hp,sim.st.hero.hp)
							for ev in evs:
								if ev.e == "spawn" and sim.st.enc in ["boss","mini"]:
									boss_start = int(sim.st.tick)
								if ev.e == "eatk":
									row.max_hit = maxi(row.max_hit,int(ev.get("d",0)))
								if ev.e == "potion":
									row.potions += 1
								if ev.e == "skill":
									var id = str(ev.get("id","unknown"))
									for hit in ev.get("hits",[]):
										row.damage[id] = int(row.damage.get(id,0))+int(hit[1])
							if sim.st.phase == "dead":
								row.status = "dead"
								break
							if sim.st.phase == "done":
								row.status = "cleared"
								row.boss_seconds = float(int(sim.st.tick)-boss_start)/10 if boss_start >= 0 else -1
								break
						row.seconds = float(sim.st.tick)/10
						row.end_hp = sim.st.hero.hp
						result.checkpoints.append(row)
			save_result()
			print("CHECKPOINT level=",lvl," seed=",seed_value," rows=",result.checkpoints.size())

func extended(only70: bool = false) -> void:
	var locations = [[1,7],[2,7],[3,7],[5,7],[7,4],[8,7],[10,7]]
	for k in 7:
		if only70 and k != 6:
			continue
		var lvl = (k+1)*10
		for seed_value in [1103,2707,4109]:
			var base = Sim.new(Sim.new_state(seed_value,"monk"))
			base.st.hero.lvl = lvl
			base.recompute()
			var gear_rng = DRng.new(seed_value+lvl*101)
			for j in 100:
				var item = Items.generate(gear_rng,lvl,2,"monk","","monk",0,10000)
				item.id = 100+j
				if consider(base,item):
					base.st.hero.equip[base.equip_target(item)] = item
					base.recompute()
			var configs: Array = []
			for basic in ["mk_fist","mk_rising","mk_hurl"]:
				if lvl < int(Defs.ABILITIES[basic].lvl):
					continue
				for main in ["titan","huntress"]:
					configs.append({"basic":basic,"strong":"","asc":"stonefist","main":main,"specials":["mk_skin","mk_titan" if lvl >= 46 else ("mk_golem" if lvl >= 30 else "")]})
				configs.append({"basic":basic,"strong":"mk_spirits","asc":"stonefist","main":"huntress","specials":["mk_skin","mk_titan" if lvl >= 46 else ("mk_golem" if lvl >= 30 else "")]})
				configs.append({"basic":basic,"strong":"mk_spirits","asc":"stoneguard","main":"titan","specials":["mk_skin","mk_golem" if lvl >= 30 else ""]})
			if lvl >= 40:
				configs.append({"basic":"mk_hurl","strong":"mk_fissure","asc":"earthshaker","main":"huntress","specials":["mk_skin","mk_echo"]})
				configs.append({"basic":"mk_hurl","strong":"mk_pillar","asc":"earthshaker","main":"titan","specials":["mk_skin","mk_echo"]})
			for cfg in configs:
				var sim = Sim.new(base.st.duplicate(true))
				allocate(sim,cfg.main,cfg.asc)
				skills(sim,cfg.basic,cfg.strong,cfg.specials)
				for i in 4:
					if sim.stone_at(i) != null:
						sim.stone_at(i).gl = 1+k
				sim.st.zone = locations[k][0]
				sim.st.depth = locations[k][1]
				sim.st.auto = false
				sim.st.hero.xp = -1000000000
				sim.st.pot_tier = mini(7,1+(lvl-5)/10)
				sim.st.pot_at = 65
				sim.st.keys = [10,0,0]
				sim.recompute()
				sim.st.hero.hp = sim.hs.max_hp
				sim._restart_depth()
				var row = {"level":lvl,"seed":seed_value,"basic":cfg.basic,"strong":cfg.strong,"asc":cfg.asc,"main":cfg.main,"specials":cfg.specials,"zone":sim.st.zone,"depth":sim.st.depth,"stone_gl":1+k,"start_stats":sim.hs.duplicate(),"min_hp":sim.hs.max_hp,"max_hit":0,"potions":0,"damage":{},"boss_seconds":-1,"status":"timeout"}
				var boss_start = -1
				for tick_index in 18000:
					var evs = sim.step()
					row.min_hp = mini(row.min_hp,sim.st.hero.hp)
					for ev in evs:
						if ev.e == "spawn" and sim.st.enc in ["boss","mini"]:
							boss_start = int(sim.st.tick)
						if ev.e == "eatk" or ev.e == "hdot":
							row.max_hit = maxi(row.max_hit,int(ev.get("d",0)))
						if ev.e == "potion":
							row.potions += 1
						if ev.e == "skill":
							var id = str(ev.get("id","unknown"))
							for hit in ev.get("hits",[]):
								row.damage[id] = int(row.damage.get(id,0))+int(hit[1])
					if sim.st.phase == "dead":
						row.status = "dead"
						break
					if sim.st.phase == "done":
						row.status = "cleared"
						row.boss_seconds = float(int(sim.st.tick)-boss_start)/10 if boss_start >= 0 else -1
						break
				row.seconds = float(sim.st.tick)/10
				row.end_hp = sim.st.hero.hp
				result.checkpoints.append(row)
			save_result()
			print("EXTENDED level=",lvl," seed=",seed_value," rows=",result.checkpoints.size())

func early_mace() -> void:
	for lvl in [1,5,20,40,70]:
		for seed_value in [1103,2707,4109]:
			var base = Sim.new(Sim.new_state(seed_value,"monk"))
			base.st.hero.lvl = lvl
			base.recompute()
			var rr = DRng.new(seed_value+lvl*101)
			if lvl > 1:
				for j in 100:
					var item = Items.generate(rr,lvl,2,"monk","","monk",0,10000)
					item.id = 100+j
					if consider(base,item):
						base.st.hero.equip[base.equip_target(item)] = item
						base.recompute()
			var configs = ["mk_pendulum"] if lvl >= 20 else (["","mk_spirits","mk_shatter"] if lvl >= 5 else [""])
			for strong in configs:
				var sim = Sim.new(base.st.duplicate(true))
				if lvl >= 20:
					# Same numerical weapon, mace compatibility only: synthetic counterfactual.
					sim.st.hero.equip.weapon.wtype = "mace"
				allocate(sim,"titan","stonefist")
				skills(sim,"mk_hurl" if lvl >= 26 else "mk_fist",strong,["mk_skin" if lvl >= 10 else "","mk_charge" if lvl >= 20 else ""])
				for i in 4:
					if sim.stone_at(i) != null:
						sim.stone_at(i).gl = maxi(1,lvl/10)
				var zd = [1,1] if lvl == 1 else ([1,4] if lvl == 5 else ([2,7] if lvl == 20 else ([5,7] if lvl == 40 else [10,7])))
				sim.st.zone = zd[0]
				sim.st.depth = zd[1]
				sim.st.auto = false
				sim.st.hero.xp = -1000000000
				sim.st.pot_tier = mini(7,maxi(0,1+(lvl-5)/10))
				sim.st.pot_at = 65
				sim.st.keys = [10,0,0]
				sim.recompute()
				sim.st.hero.hp = sim.hs.max_hp
				sim._restart_depth()
				var row = {"level":lvl,"seed":seed_value,"basic":"mk_hurl" if lvl >= 26 else "mk_fist","strong":strong,"asc":"stonefist","zone":zd[0],"depth":zd[1],"stone_gl":maxi(1,lvl/10),"start_stats":sim.hs.duplicate(),"min_hp":sim.hs.max_hp,"max_hit":0,"potions":0,"damage":{},"boss_seconds":-1,"status":"timeout","mace_counterfactual":lvl>=20}
				var boss_start = -1
				for tick_index in 18000:
					var evs = sim.step()
					row.min_hp = mini(row.min_hp,sim.st.hero.hp)
					for ev in evs:
						if ev.e == "spawn" and sim.st.enc in ["boss","mini"]:
							boss_start = int(sim.st.tick)
						if ev.e == "eatk" or ev.e == "hdot":
							row.max_hit = maxi(row.max_hit,int(ev.get("d",0)))
						if ev.e == "potion":
							row.potions += 1
					if sim.st.phase == "dead":
						row.status = "dead"
						break
					if sim.st.phase == "done":
						row.status = "cleared"
						row.boss_seconds = float(int(sim.st.tick)-boss_start)/10 if boss_start >= 0 else -1
						break
				row.seconds = float(sim.st.tick)/10
				row.end_hp = sim.st.hero.hp
				result.checkpoints.append(row)
			save_result()
