extends SceneTree

const ROOT = "E:/codex/workspace/地下城"
var plans: Dictionary
var errors: Array = []
var rec: Dictionary
var ledger: FileAccess
var base: String
var route: String
var blocked: Dictionary = {}
var farm: Array = [1,1]
var farm_left = 0
var last_level = 0
var last_prepare = -99999
var last_save = 0
var total_sold = 0
var ops: Dictionary = {}
var target: Array = [1,1]
var telemetry: Dictionary = {}
var goal_diff = 0
var cfg: Dictionary = {}
var configs: Dictionary = {}

func _init() -> void:
	plans = JSON.parse_string(FileAccess.get_file_as_string(ROOT + "/work/knight-plans.json"))
	var args = OS.get_cmdline_user_args()
	route = args[0] if args.size() else "knell"
	configs = JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/knight-routes.json"))
	cfg = configs[route].duplicate(true)
	cfg.asc="pyreknight"
	cfg.plan="titan_ward"
	cfg.strong="k_tempest"
	cfg.specials=["k_banner","k_leash"]
	cfg.weapon=""
	if route=="gyre":
		cfg.specials=["k_banner","k_leash"]
	if args.size()>5 and str(args[5]) in ["ward","ward2","spin"]:
		cfg.plan="titan_ward"
	if args.size()>5 and str(args[5])=="spin":
		cfg.strong="k_tempest"
		cfg.specials=["k_banner","k_leash"]
	var seed_value = int(args[1]) if args.size()>1 else 1103
	var hours = int(args[2]) if args.size()>2 else 200
	goal_diff = int(args[4]) if args.size()>4 else 0
	var tag = "-"+args[5] if args.size()>5 and args[5]!="" else ""
	base = ROOT + "/outputs/骑士全系统-" + route + "-" + str(seed_value)+tag
	var sim: Sim
	if args.size()>3 and args[3] == "resume" and FileAccess.file_exists(base+"-state.json"):
		var saved: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(base+"-state.json"))
		sim = Sim.new(Sim._ints(saved.state))
		rec = saved.record
		blocked = saved.blocked
		farm = saved.farm
		farm_left = int(saved.farm_left)
		total_sold = int(saved.total_sold)
		ops = saved.ops
	else:
		sim = Sim.new(Sim.new_state(seed_value,"knight","Isolated full-system"))
		rec = {"schema":3,"seed":seed_value,"route":route,"status":"running","snapshots":[],"first_clears":[],"deaths":[],"preparations":[],"runs":[],"engine":Engine.get_version_info(),"policy":"normal natural progression v2; legal intents only; no injection; no offline reward; no trade; future gear preserved by required level; inventory reserve; all growth systems considered"}
	if not rec.has("policy_changes"):
		rec.policy_changes=[]
	if not rec.policy_changes.any(func(c):return str(c.id)=="speed_objective_v6"):
		rec.policy_changes.append({"id":"speed_objective_v6","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"Minimize elapsed natural simulation time to70 and bloodmoon clear; saturating defense benefit after empirical survival floor; no enemy-level or minimum-health gate; prioritize higher-area loot after70; two recovery runs; no injection."})
		rec.survival_floor=effective_health(sim,sim.hs)*.6
		farm_left=0
		blocked={}

	ledger = FileAccess.open(base+"-ledger.jsonl",FileAccess.READ_WRITE if FileAccess.file_exists(base+"-ledger.jsonl") and args.size()>3 and args[3]=="resume" else FileAccess.WRITE)
	ledger.seek_end()
	if not rec.policy_changes.any(func(c):return str(c.id)=="speed_to70_gate"):
		rec.policy_changes.append({"id":"speed_to70_gate","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"When early normal campaign clear occurs below70, continue high-XP normal maps until70 before entering fixed-level70 dusk. Preserve previous actual time, deaths and resource costs."})
		if int(sim.st.hero.lvl)<70 and sim.difficulty()>0:
			act(sim,{"a":"goto","zone":1,"depth":1,"diff":0})
			blocked={}
			farm_left=0
			rec.pending_diff=1
	if not rec.policy_changes.any(func(c):return str(c.id)=="speed_late_v7"):
		rec.policy_changes.append({"id":"speed_late_v7","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"Legal ascension and main/sub star respec from actual mature checkpoint; preserve cultivated skills, gear, gold and materials. Correct elemental infusion and DOT damage attribution. Raise full-map watchdog to120min;30min is insufficient to distinguish slow progress from a heal stall."})
		for idx in range(3,-1,-1):
			act(sim,{"a":"star_slot","idx":idx,"to":""})
		blocked={}
		farm_left=0
	if not rec.policy_changes.any(func(c):return str(c.id)=="pressure_floor_elixir_v8"):
		rec.policy_changes.append({"id":"pressure_floor_elixir_v8","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"Hold the failed-map survival requirement while farming; easy farm clears no longer erase the actual progression defense requirement. Renew expired elixirs with earned herbs, use insight before70 and damage/targeted resistance after70. Preserve all prior failed attempts and costs."})
		if not rec.deaths.is_empty():
			var death: Dictionary=rec.deaths.back()
			if int(death.get("diff",0))==sim.difficulty() and sim.stage_clears(int(death.zone),int(death.depth))==0:
				rec.pressure={"diff":sim.difficulty(),"zone":death.zone,"depth":death.depth,"floor":effective_health(sim,death.stats)*1.15}
	if not rec.policy_changes.any(func(c):return str(c.id)=="boss_gate_damage_v9"):
		rec.policy_changes.append({"id":"boss_gate_damage_v9","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"Score level70 gear for actual boss-phase damage: remove tooltip fixed injured/stun/distant uptime and count permanent boss damage and pyre burn. Legally reroll dead conditional affixes at bottlenecks using earned materials. Preserve previous time and failed attempts."})
		target=[int(sim.st.zone),int(sim.st.depth)]
	act(sim,{"a":"adv","on":false})
	act(sim,{"a":"potion_at","pct":65})
	reset_telemetry(sim)
	if rec.status in ["normal_cleared","dusk_cleared","bloodmoon_cleared","time_limit","checkpoint_stop"]:
		if rec.status in ["normal_cleared","dusk_cleared","bloodmoon_cleared"] and sim.difficulty()<goal_diff:
			request_difficulty(sim)
		rec.status="running"
	var stop_tick = int(sim.st.tick)+hours*36000
	print("START FULL ",route," seed=",seed_value," hours=",hours)
	while int(sim.st.tick)<stop_tick:
		if rec.has("pending_diff") and sim.diff_open(int(rec.pending_diff)) and int(sim.st.hero.lvl)>=70:
			advance_difficulty(sim)
			rec.erase("pending_diff")
		if int(sim.st.tick)%100==0 and FileAccess.file_exists(ROOT+"/work/tmp/stop-"+route+"-"+str(seed_value)+tag):
			rec.status="checkpoint_stop"
			break
		if int(sim.st.hero.lvl) != last_level:
			allocate(sim,str(cfg.plan),str(cfg.asc))
			set_skills(sim)
			manage_full(sim)
			prepare(sim,"level")
			last_level = int(sim.st.hero.lvl)
			rec.snapshots.append(full_snap(sim))
		if str(sim.st.phase) in ["done","nokey"]:
			choose_stage(sim)
		if str(sim.st.phase)=="fight" and int(sim.st.tick)-int(telemetry.get("start_tick",sim.st.tick))>=72000:
			var key=stage_key(int(sim.st.zone),int(sim.st.depth))
			blocked[key]={"level":sim.st.hero.lvl,"tick":sim.st.tick,"n":int(blocked.get(key,{}).get("n",0))+1}
			if not rec.has("stalls"):
				rec.stalls=[]
			rec.stalls.append({"at":float(sim.st.tick)/10,"diff":sim.difficulty(),"zone":sim.st.zone,"depth":sim.st.depth,"snapshot":full_snap(sim),"enemies":sim.st.enemies.duplicate(true)})
			manage_full(sim)
			prepare(sim,"stall")
			farm=safe_farm(sim)
			farm_left=2
			act(sim,{"a":"goto","zone":int(farm[0]),"depth":int(farm[1])},false)
			reset_telemetry(sim)
		if int(sim.st.tick)%100==0 and str(sim.st.phase)!="dead" and sim.elixir_left()==0:
			var eid=pressure_elixir(sim)
			if sim.mat("bloodroot")>=30 and sim.brew_error(eid,0)=="":
				act(sim,{"a":"brew","id":eid,"dur":0})
		var evs = sim.step()
		telemetry.min_hp=mini(int(telemetry.min_hp),int(sim.st.hero.hp))
		telemetry.min_hp_pct=minf(float(telemetry.min_hp_pct),float(sim.st.hero.hp)/maxf(1,float(sim.hs.max_hp))*100)
		var cleanup_needed = false
		for ev in evs:
			if ev.e in ["eatk","hdot"]:
				telemetry.max_hit=maxi(int(telemetry.max_hit),int(ev.get("d",0)))
				var dtype=str(ev.get("t","unknown"))
				if ev.e=="hdot":
					var es: Dictionary=DeskData.ESTATUS.get(str(ev.get("s","")),{})
					if es.has("dot"):
						dtype=str(es.dot[2])
				var extra=int(ev.get("x",0))
				telemetry.incoming[dtype]=int(telemetry.incoming.get(dtype,0))+int(ev.get("d",0))-extra
				if extra>0:
					var extra_type=str(ev.xt)
					telemetry.incoming[extra_type]=int(telemetry.incoming.get(extra_type,0))+extra
			if ev.e=="potion":
				telemetry.potions+=1
			if ev.e=="skill":
				var aid=str(ev.get("id","unknown"))
				for hit in ev.get("hits",[]):
					telemetry.damage[aid]=int(telemetry.damage.get(aid,0))+int(hit[1])
			if ev.e=="spawn":
				for e in sim.st.enemies:
					var key=str(e.t)
					telemetry.enemies[key]={"id":e.t,"level":e.lvl,"hp":e.mhp,"base_damage":e.dmg,"boss":e.boss,"abilities":e.ab.duplicate()}
				if sim.st.enc in ["boss","mini"]:
					telemetry.boss_start=sim.st.tick
			if ev.e in ["wave","depth","hdie"]:
				cleanup_needed=true
			if ev.e == "hdie":
				var key = stage_key(int(sim.st.zone),int(sim.st.depth))
				blocked[key] = {"level":sim.st.hero.lvl,"tick":sim.st.tick,"n":int(blocked.get(key,{}).get("n",0))+1}
				rec.deaths.append({"at":float(sim.st.tick)/10,"diff":sim.difficulty(),"zone":sim.st.zone,"depth":sim.st.depth,"level":sim.st.hero.lvl,"stats":sim.hs.duplicate(true),"enemies":sim.st.enemies.duplicate(true),"incoming":telemetry.incoming.duplicate()})
				rec.survival_floor=effective_health(sim,sim.hs)*1.15
				rec.pressure={"diff":sim.difficulty(),"zone":sim.st.zone,"depth":sim.st.depth,"floor":rec.survival_floor}
				prepare(sim,"death")
				farm = safe_farm(sim)
				farm_left=2
				act(sim,{"a":"goto","zone":int(farm[0]),"depth":int(farm[1])},false)
				reset_telemetry(sim)
			if ev.e == "depth":
				var rr = {"diff":sim.difficulty(),"zone":ev.zone,"depth":ev.depth,"level":sim.st.hero.lvl,"at":float(sim.st.tick)/10,"seconds":float(sim.st.last.t)/10,"gold":sim.st.last.gold,"xp":sim.st.last.xp,"first":ev.first,"hp":sim.st.hero.hp,"kills":sim.st.last.kills}
				rr.telemetry=telemetry.duplicate(true)
				rr.telemetry.boss_seconds=float(int(sim.st.tick)-int(telemetry.boss_start))/10 if int(telemetry.boss_start)>=0 else -1
				rr.stats=sim.hs.duplicate(true)
				if bool(ev.first):
					rec.survival_floor=effective_health(sim,sim.hs)*clampf((100-float(telemetry.min_hp_pct))/90.0,.4,1.0)
				var pressure: Dictionary=rec.get("pressure",{})
				if int(pressure.get("diff",-1))==sim.difficulty() and int(pressure.get("zone",-1))==int(ev.zone) and int(pressure.get("depth",-1))==int(ev.depth):
					rec.erase("pressure")
				rec.runs.append(rr)
				if ev.first:
					rec.first_clears.append(rr)
					print("CLEAR ",route," ",ev.zone,"-",ev.depth," lv",sim.st.hero.lvl," h",snapped(float(sim.st.tick)/36000,0.01)," deaths",sim.st.stats.deaths)
				if farm_left>0:
					farm_left-=1
				if int(ev.zone)==10 and int(ev.depth)==7:
					rec.status=["normal_cleared","dusk_cleared","bloodmoon_cleared"][sim.difficulty()]
					if not rec.has("difficulty_clears"):
						rec.difficulty_clears=[]
					rec.difficulty_clears.append({"diff":sim.difficulty(),"at":float(sim.st.tick)/10,"snapshot":full_snap(sim)})
					if sim.difficulty()<goal_diff:
						request_difficulty(sim)
						rec.status="running"
		if cleanup_needed:
			manage_full(sim)
		if rec.status in ["normal_cleared","dusk_cleared","bloodmoon_cleared"]:
			break
		if int(sim.st.tick)-last_save>=72000:
			save_full(sim)
			last_save=int(sim.st.tick)
			print("PROGRESS ",route," lv",sim.st.hero.lvl," ",sim.st.zone,"-",sim.st.depth," h",snapped(float(sim.st.tick)/36000,.01)," damage",sim.hs.get("dmg_min"),"-",sim.hs.get("dmg_max")," deaths",sim.st.stats.deaths," gold",sim.st.hero.gold)
	if rec.status=="running":
		rec.status="time_limit"
	save_full(sim)
	ledger.close()
	print("FINISH ",route," ",rec.status," ",JSON.stringify({"level":sim.st.hero.lvl,"hours":float(sim.st.tick)/36000,"deaths":sim.st.stats.deaths,"ops":ops}))
	quit(0 if errors.is_empty() else 2)

func act(sim: Sim,it: Dictionary,required: bool = true) -> String:
	assert(not str(it.a) in ["dev","offline","packet","th_take","upgrade_old","reforge_old"])
	var before_g = int(sim.st.hero.gold)
	var before_m: Dictionary = sim.st.mats.duplicate()
	var err = sim.apply_intent(it)
	if err == "":
		ops[it.a]=int(ops.get(it.a,0))+1
		if int(sim.st.hero.gold)!=before_g or before_m!=sim.st.mats or str(it.a) in ["sigil_bind","minion","minion_use","stone_put","bless_equip","equip"]:
			var entry = {"tick":sim.st.tick,"level":sim.st.hero.lvl,"intent":it,"gold_before":before_g,"gold_after":sim.st.hero.gold,"mats_before":before_m,"mats_after":sim.st.mats.duplicate(),"stats":{}}
			if str(it.a) in ["forge","upgrade","sigil_bind","equip"]:
				entry.item=sim.find_item(int(it.get("id",-1)))
			if str(it.a)=="upgrade":
				entry.outcome=sim.last_upgrade.duplicate()
			ledger.store_line(JSON.stringify(entry))
		if str(it.a) in ["sell","loot_sell"]:
			total_sold+=int(sim.st.hero.gold)-before_g
	elif required:
		errors.append({"level":sim.st.hero.lvl,"intent":it,"error":err})
	assert(int(sim.st.hero.gold)>=0)
	for n in sim.st.mats.values():
		assert(int(n)>=0)
	return err

func reset_telemetry(sim: Sim) -> void:
	telemetry={"start_tick":sim.st.tick,"min_hp":sim.st.hero.hp,"min_hp_pct":100.0,"max_hit":0,"potions":0,"damage":{},"incoming":{},"enemies":{},"boss_start":-1}

func advance_difficulty(sim: Sim) -> void:
	var next=sim.difficulty()+1
	assert(sim.diff_open(next))
	act(sim,{"a":"goto","zone":1,"depth":1,"diff":next})
	blocked={}
	farm=[1,1]
	farm_left=0
	reset_telemetry(sim)
	print("DIFFICULTY ",route," -> ",next," hours=",float(sim.st.tick)/36000)

func request_difficulty(sim: Sim) -> void:
	var next=sim.difficulty()+1
	if sim.diff_open(next) and int(sim.st.hero.lvl)>=70:
		advance_difficulty(sim)
	else:
		rec.pending_diff=next
		farm=safe_farm(sim)
		farm_left=2

func full_snap(sim: Sim) -> Dictionary:
	var d = snap(sim)
	d.configuration=cfg.duplicate(true)
	d.bless=sim.st.hero.bless.duplicate(true)
	d.minions=sim.st.minions.duplicate()
	d.minion=sim.st.minion
	d.life=sim.st.life.duplicate()
	d.life_effects=sim.lf.duplicate()
	d.gems=sim.st.gems.duplicate()
	d.skill_configuration=sim.gems().duplicate(true)
	d.elixir=sim.st.elixir.duplicate()
	d.inventory=sim.st.inv.duplicate(true)
	d.income=sim.st.stats.gold
	d.sold_income=total_sold
	d.ops=ops.duplicate()
	d.plvl=sim.paragon_level()
	d.paragon=sim.st.hero.pg.duplicate()
	d.unlocked=sim.unlocked_arr().duplicate()
	d.difficulty=sim.difficulty()
	d.star_slots=sim.star_slots().duplicate()
	d.stone_bag=sim.stone_bag().duplicate(true)
	d.bestiary=sim.st.best.duplicate()
	d.bestiary_mods=sim.best_mods().duplicate(true)
	return d

func save_full(sim: Sim) -> void:
	rec.final=full_snap(sim)
	rec.errors=errors
	var f=FileAccess.open(base+".json",FileAccess.WRITE)
	f.store_string(JSON.stringify(rec,"\t"))
	f.close()
	f=FileAccess.open(base+"-state.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"state":sim.save_state(),"record":rec,"blocked":blocked,"farm":farm,"farm_left":farm_left,"total_sold":total_sold,"ops":ops}))
	f.close()
	ledger.flush()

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

func effective_health(sim: Sim,o: Dictionary) -> float:
	var lv=int(sim.st.hero.lvl)
	var inf: Array=Defs.infusion(int(sim.st.zone),int(sim.st.depth),sim.difficulty())
	var taken=0.0
	for kind in ["physical","fire","cold","lightning","poison","arcane"]:
		var defense=int(o.get("armor" if kind=="physical" else "mres",0))
		var factor=(1.0-float(Defs.armor_reduction_bp(defense,lv))/10000)*(1.0-float(clampi(int(o.get("res_"+kind+"_bp",0)),0,10000))/10000)
		taken+=factor*((.5 if kind=="physical" else .1)+(.5*float(inf[1])/100 if kind==str(inf[0]) else 0))
	taken*=1.0-float(clampi(int(o.dr_bp),-10000,Defs.CAP_DR_BP))/10000
	return float(o.max_hp)/maxf(.001,taken)/maxf(.2,1.0-float(o.get("dodge_bp",0))/10000)

func gear_score(sim: Sim,o: Dictionary) -> float:
	var effective=effective_health(sim,o)
	var pressure: Dictionary=rec.get("pressure",{})
	var floor_value=maxf(1,float(pressure.get("floor",rec.get("survival_floor",effective_health(sim,sim.hs)*.6))))
	var enough=effective/floor_value
	var damage=float(o.dps10)
	if int(sim.st.hero.lvl)>=70:
		# Core tooltip assumes injured/stunned targets have fixed uptime.
		# The regeneration gate must be passed at50% health, with little boss CC.
		var neutral=o.duplicate()
		for key in ["vs_healthy_bp","vs_injured_bp","boss_bp","vs_distant_bp","vs_slowed_bp","vs_stunned_bp","vs_bleed_bp","vs_poison_bp","vs_burn_bp","vs_static_bp","vuln_bp"]:
			neutral[key]=0
		damage=float(sim._estimate_dps10(neutral,Defs.CLASSES[sim.st.hero.cls]))
		var boss_factor=1.0+float(o.get("boss_bp",0))/10000
		if sim.asc_id()=="pyreknight":
			boss_factor+=float(o.get("vs_burn_bp",0))/10000
		damage*=boss_factor
	if sim.skill_rank("sp_artificer_siegewright_1")>0:
		damage+=float(o.get("thorns",0))*5
	if sim.skill_rank("sp_titan_0")>0:
		damage+=float(o.max_hp)*5/3
	var heal=float(o.get("regen",0))+float(o.get("loh",0))*1.5+float(o.get("lok",0))*.1
	return maxf(1,damage)*pow(minf(1,enough),2.0)*pow(maxf(.01,enough),.04)*pow(1+heal/maxf(10,float(o.max_hp)*.03),.08)*pow(maxf(.1,1+float(o.get("xp_bp",0))/10000),.7 if int(sim.st.hero.lvl)<70 else 0.0)*pow(maxf(.1,1+float(o.get("move_bp",0))/10000),.5)


func best_slot(sim: Sim,item: Dictionary) -> String:
	if Items.equip_error(item,"knight",int(sim.st.hero.lvl))!="":
		return ""
	if str(item.get("slot",""))=="weapon" and str(cfg.get("weapon",""))!="" and str(item.get("wtype",""))!=str(cfg.weapon):
		return ""
	var best=gear_score(sim,sim.hs)*1.002
	var found=""
	for slot in sim.slots_for(item):
		var eq: Dictionary=sim.st.hero.equip.duplicate()
		eq[slot]=item
		var value=gear_score(sim,sim.stats_with(eq))
		if value>best:
			best=value
			found=slot
	return found

func all_items(sim: Sim) -> Array:
	var all: Array=[]
	all.append_array(sim.st.loot.duplicate())
	all.append_array(sim.st.inv.duplicate())
	return all

func manage_full(sim: Sim) -> void:
	for item in all_items(sim):
		if Items.is_blank(item) and sim.research_error(item)=="":
			if item in sim.st.loot:
				act(sim,{"a":"take","id":item.id},false)
			act(sim,{"a":"research","id":item.id},false)
		elif Items.is_pouch(item):
			act(sim,{"a":"pouch_open","id":item.id},false)
		elif Items.is_res(item) and str(item.get("res",""))=="mat":
			act(sim,{"a":"mat_unpack","id":item.id},false)
		elif Items.is_stone(item):
			var err=act(sim,{"a":"stone_redeem","id":item.id},false)
			if err=="stone_have_sup":
				act(sim,{"a":"loot_sell" if item in sim.st.loot else "sell","id":item.id},false)
		elif Items.is_minion(item):
			act(sim,{"a":"minion_use","id":item.id},false)
	if sim.st.minions.is_empty() and int(sim.st.hero.lvl)>=40 and int(sim.st.hero.gold)>=1200000 and sim.pet_pull_error(1,"gold")=="":
		act(sim,{"a":"pet_pull","n":1,"pay":"gold"})
	while sim.pet_pull_error(1,"stone")=="":
		act(sim,{"a":"pet_pull","n":1,"pay":"stone"})
	for item in sim.st.inv.duplicate():
		if Items.is_minion(item):
			act(sim,{"a":"minion_use","id":item.id})
	select_pet(sim)
	select_supports(sim)
	for item in all_items(sim):
		if Items.is_bless(item):
			choose_bless(sim,item)
		elif str(item.get("slot","")) in Defs.SLOTS and not Items.is_sigil(item):
			var to=best_slot(sim,item)
			if to!="":
				if item in sim.st.loot:
					act(sim,{"a":"take","id":item.id},false)
				act(sim,{"a":"equip","id":item.id,"to":to},false)
				if str(item.slot)=="weapon":
					set_skills(sim)
	# Preserve the best future candidate in each slot/level, including high-base knuckles.
	var keep: Dictionary={}
	for item in all_items(sim):
		if not str(item.get("slot","")) in Defs.SLOTS or Items.is_sigil(item) or Items.is_fixed(item) or Items.is_kon(item):
			continue
		var need=int(item.ilvl)
		if need<=int(sim.st.hero.lvl) or need>int(sim.st.hero.lvl)+7:
			continue
		if str(item.slot)=="weapon" and str(cfg.get("weapon",""))!="" and str(item.get("wtype",""))!=str(cfg.weapon):
			continue
		var key=str(item.slot)
		var eq: Dictionary=sim.st.hero.equip.duplicate()
		eq[sim.equip_target(item)]=item
		var v=gear_score(sim,sim.stats_with(eq))
		if not keep.has(key) or v>float(keep[key].value):
			keep[key]={"id":item.id,"value":v}
	var ids: Array=[]
	for v in keep.values():
		ids.append(int(v.id))
	var special_kept: Dictionary={}
	for item in all_items(sim):
		if Items.is_kon(item) or Items.is_fixed(item) or Items.is_sigil(item) or Items.is_bless(item):
			var key=str(item.get("kon",item.get("bl",item.get("sig",""))))
			var copy_count=int(special_kept.get(key,0))
			special_kept[key]=copy_count+1
			if copy_count>0 and not bool(item.get("lock",false)):
				act(sim,{"a":"loot_sell" if item in sim.st.loot else "sell","id":item.id},false)
				continue
			if item in sim.st.loot:
				act(sim,{"a":"take","id":item.id},false)
			continue
		if not str(item.get("slot","")) in Defs.SLOTS:
			continue
		if int(item.id) in ids:
			if item in sim.st.loot:
				act(sim,{"a":"take","id":item.id},false)
			continue
		if bool(item.get("lock",false)):
			continue
		var income_need=int(sim.st.hero.gold)<maxi(1000,int(sim.st.hero.lvl)*700)
		if income_need and int(item.rar)<2:
			act(sim,{"a":"loot_sell" if item in sim.st.loot else "sell","id":item.id},false)
		else:
			act(sim,{"a":"salvage","id":item.id},false)
	prune_inventory(sim)
	while sim.potion_up_error()=="":
		act(sim,{"a":"potion_up"})
	buy_life(sim)
	while sim.paragon_points_free()>0:
		var chosen=""
		for key in Defs.PARAGON:
			if sim.paragon_error(str(key))=="":
				chosen=str(key)
				break
		if chosen=="":
			break
		act(sim,{"a":"paragon","id":chosen},false)

func prune_inventory(sim: Sim) -> void:
	var grouped: Dictionary={}
	for item in sim.st.inv.duplicate():
		var group=""
		var value=0.0
		if Items.is_sigil(item):
			group="sig:"+str(Items.sigil_def(str(item.sig)).get("slot",""))
			value=sigil_value(str(item.sig),sim)
		elif Items.is_bless(item):
			group="bless"
			var d: Dictionary=BlessData.BLESSINGS.get(str(item.bl),{})
			value=effect_value(d) if str(d.get("cls","")) in ["","knight"] else -100
		elif Items.is_kon(item):
			group="kon:"+str(item.slot)
			value=effect_value(KonData.ITEMS[str(item.kon)])
		if group=="":
			continue
		if value<=0:
			act(sim,{"a":"sell","id":item.id},false)
			continue
		if not grouped.has(group):
			grouped[group]=[]
		grouped[group].append({"id":item.id,"v":value})
	for group in grouped:
		var arr: Array=grouped[group]
		arr.sort_custom(func(a,b): return float(a.v)>float(b.v))
		var cap=3 if str(group)=="bless" else 1
		for j in range(cap,arr.size()):
			act(sim,{"a":"sell","id":arr[j].id},false)

func select_pet(sim: Sim) -> void:
	var scores={"fungal_colossus":100,"stone_golem":95,"seraph":90,"sanctum_warden":88,"skeleton_lord":86,"hollow_king":82,"hollow_warlock":80,"carrion_ghoul":78,"void_bat":70,"cave_bat":65,"slime":60,"gilded_treant":58,"treant":55,"wraith":50}
	var best=""
	var value=0.0
	for id in sim.st.minions:
		var v=float(scores.get(id,30))+sim.pet_stars(id)*2
		if v>value:
			value=v
			best=str(id)
	if best!="" and str(sim.st.minion)!=best:
		act(sim,{"a":"minion","id":best})

func select_supports(sim: Sim) -> void:
	for i in 4:
		var stone=sim.stone_at(i)
		if stone==null:
			continue
		var candidates: Array=sim.stone_bag().duplicate()
		var current=sim.gems()[i].s
		var best=0.0
		if not current.is_empty() and current[0]!=null:
			best=support_score(str(current[0].sg),str(stone.sg))
		var found=null
		for sup in candidates:
			if not Items.is_support(sup) or not Sim.support_fits(str(sup.sg),str(stone.sg)):
				continue
			var v=support_score(str(sup.sg),str(stone.sg))
			if v>best:
				best=v
				found=sup
		if found!=null:
			act(sim,{"a":"stone_put","id":found.id,"slot":i,"pick":0},false)

func support_score(id: String,sg: String) -> float:
	if sg in ["k_banner","k_aegis","k_guard"]:
		return 100 if id.ends_with("renewal") else (85 if id.ends_with("fortify") else (75 if id.ends_with("lasting") else 30))
	if id.ends_with("ruin"):
		return 100
	if id.ends_with("horde"):
		return 95
	if id.ends_with("twin"):
		return 92
	if id.ends_with("feral") or id.ends_with("deadly"):
		return 85
	return 50

func effect_value(d: Dictionary) -> float:
	var v=1.0
	for p in d.get("mods",[]):
		var k=str(p[0])
		var x=float(p[1])
		if k in ["dmg_bp","dmg_all_bp","basic_bp","skill_bp","boss_bp","critdmg_bp","aspd_bp","hp_bp","dr_bp","cdr_bp"]:
			v+=x/1000
		elif k in ["regen","loh","lok"]:
			v+=x/5
	var description=str(d.get("desc","")).to_lower()
	if "heal" in description or "life" in description or "barrier" in description:
		v+=5
	if "damage" in description:
		v+=3
	if "less damage" in description:
		v+=4
	if "resource" in description:
		v+=2
	v+=minf(3,d.get("rules",[]).size()+d.get("fx",[]).size())
	return v

func choose_bless(sim: Sim,item: Dictionary) -> void:
	var d: Dictionary=BlessData.BLESSINGS.get(str(item.get("bl","")),{})
	if d.is_empty() or not str(d.get("cls","")) in ["","knight"]:
		return
	var to=-1
	var worst=effect_value(d)
	for i in sim.bless_slots():
		var cur=sim.bless_at(i)
		if cur==null:
			to=i
			break
		var value=effect_value(BlessData.BLESSINGS[str(cur.bl)])
		if value<worst:
			worst=value
			to=i
	if to>=0 and sim.bless_error(item,to)=="":
		if item in sim.st.loot:
			act(sim,{"a":"take","id":item.id},false)
		act(sim,{"a":"bless_equip","id":item.id,"to":to},false)

func buy_life(sim: Sim) -> void:
	if sim.life_level("ls0")==0 and sim.life_error("ls0")=="":
		act(sim,{"a":"life","id":"ls0"})
	# Read the actual shuffled effects. Cheap path nodes allow later useful nodes.
	for iteration in 8:
		var chosen=""
		var best=0.0
		for id in Defs.LIFE_KEYS:
			if sim.life_error(id)!="":
				continue
			var cost=Defs.life_cost(id)
			if cost>maxi(150,int(sim.st.hero.gold)/5):
				continue
			var d=sim.lnode(id)
			var w=8.0 if str(d.stat) in ["xp_bp","mf_bp","matfind_pct","gf_bp","f_recover","f_fill"] else (4.0 if str(d.stat) in ["potion_bp","potions","potheal_bp"] else 1.0)
			var v=w/maxf(50,cost)
			if v>best:
				best=v
				chosen=str(id)
		if chosen=="":
			break
		act(sim,{"a":"life","id":chosen})

func sigil_value(sid: String,sim: Sim) -> float:
	var d: Dictionary=Items.sigil_def(sid)
	var classes: Array=d.get("cls",[])
	if not classes.is_empty() and not "knight" in classes:
		return -100
	var e=Items.sigil_effect(sid)
	if e.is_empty():
		return 0
	var v=effect_value(e[1])
	var basic=str(sim.ability_slots()[0])
	var text=JSON.stringify(e[1])
	if basic in text:
		v+=20
	if sid in ["l_gravemaul","l_banner_chain","l_warcallers_crest","l_aegisplate"]:
		v+=8
	if "k_" in text and not basic in text and not str(cfg.strong) in text and not str(cfg.specials[0]) in text and not str(cfg.specials[1]) in text:
		v-=8
	return v

func prepare(sim: Sim,why: String) -> void:
	if int(sim.st.tick)-last_prepare<100 and why!="death":
		return
	last_prepare=int(sim.st.tick)
	var before=full_snap(sim)
	var bottleneck=why in ["death","stall","retry"]
	# Once progression is blocked, spend a bounded part of the actual surplus.
	if bottleneck and str(sim.st.phase)!="dead" and int(sim.st.hero.gold)>5000000:
		for pull in 2:
			if int(sim.st.hero.gold)>=1500000 and sim.pet_pull_error(1,"gold")=="":
				act(sim,{"a":"pet_pull","n":1,"pay":"gold"})
		for pet in sim.st.inv.duplicate():
			if Items.is_minion(pet):
				act(sim,{"a":"minion_use","id":pet.id},false)
		select_pet(sim)
	# Pay for a few useful affixes before rerolls; avoid endlessly rerolling a transition item.
	for slot in ["weapon","chest","helm","pants","gloves","boots","belt","shoulders","necklace","ring","ring2"]:
		var item=sim.st.hero.equip.get(slot)
		if item==null or Items.is_fixed(item) or Items.is_kon(item):
			continue
		var close=int(item.ilvl)>=int(sim.st.hero.lvl)-7
		if not close:
			continue
		var budget=4 if slot=="weapon" else 2
		if bottleneck or int(sim.st.hero.lvl)%10==0:
			budget+=2
		for attempt in budget:
			var op="add_p" if Items.prefix_count(item)<4 else "add_s"
			if Items.craft_error(item,op,"","knight")!="" or not sim.has_mats(ForgeData.craft_cost(item,op)):
				break
			act(sim,{"a":"forge","id":item.id,"gem":op})
		if bottleneck and int(sim.st.hero.lvl)>=70:
			for key in item.get("affixes",[]).duplicate():
				if str(key) in ["vs_injured_bp","vs_stunned_bp","vs_distant_bp","vs_healthy_bp"] and Items.craft_error(item,"reroll",str(key),"knight") == "" and sim.has_mats(ForgeData.craft_cost(item,"reroll")):
					act(sim,{"a":"forge","id":item.id,"gem":"reroll","to":str(key)},false)
		if bottleneck:
			for key in item.get("affixes",[]).duplicate():
				var protected=(str(key)=="thorns" and str(cfg.asc)=="ironclad") or (str(key)=="dmg_fire_bp" and (str(cfg.asc)=="pyreknight" or str(cfg.basic).begins_with("k_kindle")))
				if not protected and str(key) in ["int","dmg_fire_bp","dmg_cold_bp","dmg_poison_bp","dmg_lightning_bp","dmg_arcane_bp","thorns","mana","gf_bp","mf_bp","xp_bp","lok","mok"] and Items.craft_error(item,"reroll",str(key),"knight")=="" and sim.has_mats(ForgeData.craft_cost(item,"reroll")):
					act(sim,{"a":"forge","id":item.id,"gem":"reroll","to":str(key)},false)
	# Bind only naturally obtained sigils; replacing a bound effect destroys the old binding.
	for sig in all_items(sim):
		if not Items.is_sigil(sig):
			continue
		for item in sim.st.hero.equip.values():
			if item==null or Items.sigil_error(item,str(sig.sig),"knight")!="" or int(item.ilvl)<int(sim.st.hero.lvl)-7:
				continue
			var old=Items.bound_sigil(item)
			if sigil_value(str(sig.sig),sim)<=maxf(0,sigil_value(old,sim)):
				continue
			if sim.has_mats(sim.sigil_bind_cost(str(sig.sig))):
				act(sim,{"a":"sigil_bind","id":item.id,"pick":sig.id},false)
				break
	# Convert only surplus taz. Flame never comes from direct state injection.
	if bottleneck and sim.mat("dawnflame")<35 and sim.mat("small_taz")>5000:
		act(sim,{"a":"taz_up","n":mini(10,(sim.mat("small_taz")-5000)/500),"pay":"taz"},false)
	for slot in ["weapon","chest","pants","helm","gloves","boots"]:
		var item=sim.st.hero.equip.get(slot)
		if item==null or (not bottleneck and int(item.ilvl)<int(sim.st.hero.lvl)-5):
			continue
		var cap=(6 if int(sim.st.hero.lvl)>=65 and bottleneck else 3) if slot=="weapon" else (3 if bottleneck else 1)
		if bottleneck and sim.difficulty()==2:
			cap=9 if slot=="weapon" else 6
		for attempt in 4:
			if int(item.get("up",0))>=cap or Items.upgrade_error(item)!="" or sim.mat("dawnflame")<Items.upgrade_cost(item):
				break
			act(sim,{"a":"upgrade","id":item.id})
	# Natural sockets first. Pay for weapon sockets only when a bottleneck needs damage.
	for slot in sim.st.hero.equip:
		var item=sim.st.hero.equip[slot]
		if item==null or (not bottleneck and int(item.ilvl)<int(sim.st.hero.lvl)-5):
			continue
		if bottleneck and str(slot) in ["weapon","helm","chest","pants"] and Items.socket_error(item)=="" and int(sim.st.hero.gold)>Items.socket_gold(item)+400000 and sim.mat("ash")>=80:
			act(sim,{"a":"socket_add","id":item.id})
		for socket in 3:
			if Items.free_socket(item)<0:
				break
			var ty="diamond" if str(slot)=="weapon" else ("sapphire" if str(slot) in ["helm","chest","pants"] else "ruby")
			if str(slot) in ["ring","ring2","necklace"] and not rec.deaths.is_empty():
				var inc: Dictionary=rec.deaths.back().get("incoming",{})
				var dominant="fire"
				for kind in inc:
					if int(inc[kind])>int(inc.get(dominant,0)):
						dominant=str(kind)
				ty={"physical":"diamond","fire":"ruby","cold":"sapphire","lightning":"topaz","poison":"emerald","arcane":"amethyst"}.get(dominant,"ruby")
			var gem=""
			for tier in range(6,0,-1):
				if sim.gem_count(ty+str(tier))>0:
					gem=ty+str(tier)
					break
			if gem=="" and int(sim.st.hero.gold)>7000:
				gem=ty+"1"
				act(sim,{"a":"gem_buy","gem":gem,"n":1})
			if gem!="":
				act(sim,{"a":"gem_set","id":item.id,"gem":gem})
	if int(sim.st.hero.lvl)>=10:
		var eid=pressure_elixir(sim)
		var replace=sim.elixir_left()==0 or (bottleneck and sim.elixir_id()!=eid)
		if replace and sim.mat("bloodroot")>=30 and sim.brew_error(eid,0)=="":
			act(sim,{"a":"brew","id":eid,"dur":0})
	var after=full_snap(sim)
	if before.mats!=after.mats or before.gold!=after.gold or before.stats!=after.stats:
		rec.preparations.append({"why":why,"before":before,"after":after})

func pressure_elixir(sim: Sim) -> String:
	if int(sim.st.hero.lvl)<70 and sim.difficulty()==0:
		return "insight"
	var weights: Dictionary={}
	if not rec.deaths.is_empty():
		var death: Dictionary=rec.deaths.back()
		if int(death.get("zone",-1))==int(target[0]):
			weights=death.get("incoming",{}).duplicate()
	var inf: Array=Defs.infusion(int(target[0]),int(target[1]),sim.difficulty())
	var best=str(inf[0])
	var amount=0
	for kind in Defs.DMG_TYPES:
		var damage=int(weights.get(kind,0))
		if damage>amount and int(sim.hs.get("res_"+kind+"_bp",0))<9000:
			best=kind
			amount=damage
	return "ward_"+best if rec.has("pressure") else "wrath"

func stage_key(z: int,d: int) -> String:
	return str(z)+"-"+str(d)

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


func choose_stage(sim: Sim) -> void:
	if farm_left>0:
		if str(sim.st.phase)=="nokey":
			farm=[int(sim.st.zone),4]
		act(sim,{"a":"goto","zone":int(farm[0]),"depth":int(farm[1])},false)
		reset_telemetry(sim)
		return
	var un: Array=sim.unlocked_arr()
	var found: Array=[]
	for z in range(1,11):
		for d in range(1,int(un[z-1])+1):
			if sim.stage_clears(z,d)>0:
				continue
			var fail: Dictionary=blocked.get(stage_key(z,d),{})
			if not fail.is_empty() and int(sim.st.hero.lvl)<=int(fail.level) and int(sim.st.tick)-int(fail.tick)<6000:
				continue
			if found.is_empty() or z*10+d<int(found[0])*10+int(found[1]):
				found=[z,d]
	if found.is_empty():
		farm=safe_farm(sim)
		farm_left=2
		found=farm
	if int(found[1])==7 and sim.keys()<1:
		found=[int(found[0]),4]
		farm_left=1
		farm=found
	target=found
	if blocked.has(stage_key(int(found[0]),int(found[1]))):
		prepare(sim,"retry")
	act(sim,{"a":"goto","zone":int(found[0]),"depth":int(found[1])},false)
	reset_telemetry(sim)

func allocate(sim: Sim,main: String,asc: String) -> void:
	var p: Dictionary = plans.plans[main]
	if str(sim.star_slots()[0]) != str(p.boards[0]):
		act(sim,{"a":"star_slot","idx":0,"to":p.boards[0]})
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
		var seq: Array = plans.asc[str(cfg.get("asc_order",asc))]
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
		var from=sim.stone_slot_of(id)
		if from>=0 and from!=i:
			act(sim,{"a":"stone_move","slot":from,"idx":i})
		var old = sim.stone_at(i)
		if old != null and str(old.sg) == id:
			continue
		if id == "":
			if old != null:
				act(sim,{"a":"stone_take","slot":i,"pick":-1})
		elif sim.ability_slots()[i] != id:
			act(sim,{"a":"stone_get","id":id,"slot":i})


func snap(sim: Sim) -> Dictionary:
	var stones: Array = []
	for i in 4:
		var it = sim.stone_at(i)
		stones.append(null if it == null else {"sg":it.sg,"gl":it.gl,"gx":it.get("gx",0),"effective":sim.ability_level(it.sg)})
	return {"level":sim.st.hero.lvl,"seconds":float(sim.st.tick)/10,"zone":sim.st.zone,"depth":sim.st.depth,"hp":sim.st.hero.hp,"stats":sim.hs.duplicate(true),"stones":stones,"gold":sim.st.hero.gold,"mats":sim.st.mats.duplicate(true),"kills":sim.st.stats.kills,"deaths":sim.st.stats.deaths,"pot_tier":sim.st.pot_tier,"equipment":sim.st.hero.equip.duplicate(true),"sk":sim.st.hero.sk.duplicate(),"asc":sim.asc_id(),"an":sim.asc_nodes().duplicate()}

