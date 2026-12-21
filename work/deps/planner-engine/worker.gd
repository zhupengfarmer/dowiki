extends SceneTree
const REPS = 32
const MAX_TICKS = 600

func _initialize() -> void:
	Sim.det_hits = true
	Sim.det_target = true
	var args = OS.get_cmdline_user_args()
	if args.size() > 1 and str(args[0]) == "metadata":
		var meta = {"statuses":{},"skills":{}}
		for sid: String in Defs.STATUS:
			var status: Dictionary = Defs.STATUS[sid]
			var maximum: int = int(status.get("max",1))
			if status.has("full") and status.full.get("reset",false): maximum = maxi(0,int(status.full.at)-1)
			meta.statuses[sid] = maximum
		for id: String in Defs.ABILITIES:
			var types: Array = []
			var ab: Dictionary = Defs.ABILITIES[id]
			for field in ["hits","zend","end"]:
				for group in ab.get(field,[]):
					if typeof(group) == TYPE_DICTIONARY and int(group.get("pm",0)) > 0:
						var type: String = str(group.get("type",ab.type))
						if type in Defs.DMG_TYPES and not type in types: types.append(type)
			if ab.has("cycle"): types = ab.cycle.duplicate()
			meta.skills[id] = types
		var f = FileAccess.open(str(args[1]),FileAccess.WRITE)
		f.store_string(JSON.stringify(meta))
		quit()
		return
	if args.size() > 0:
		var request = JSON.parse_string(FileAccess.get_file_as_string(str(args[0])))
		var result = calculate(request)
		if args.size() > 1:
			var f = FileAccess.open(str(args[1]), FileAccess.WRITE)
			f.store_string(JSON.stringify(result))
		else:
			print("PLANNER_RESULT " + JSON.stringify(result))
		quit()
		return
	print("PLANNER_READY")
	while true:
		var line = OS.read_string_from_stdin()
		if line.is_empty():
			quit()
			return
		if not line.begins_with("PLANNER_FILE "):
			print("PLANNER_RESULT " + JSON.stringify({"error":"protocol"}))
			continue
		var request = JSON.parse_string(FileAccess.get_file_as_string(line.trim_prefix("PLANNER_FILE ")))
		if typeof(request) != TYPE_DICTIONARY:
			print("PLANNER_RESULT " + JSON.stringify({"error":"request"}))
			continue
		print("PLANNER_RESULT " + JSON.stringify(calculate(request)))

func fresh(b: Dictionary, seed_value: int, compact: bool = false, pet_start: bool = true) -> Sim:
	var sim = Sim.new(Sim.new_state(seed_value, str(b.c)))
	sim.qa_compact = compact
	var h: Dictionary = sim.st.hero
	h.lvl = int(b.l)
	h.equip = {}
	h.sk = b.tp.duplicate(true)
	for id in b.sp:
		h.sk[str(id)] = 1
	h.stars = b.st.duplicate()
	h.asc = b.a
	h.an = b.an.duplicate()
	if str(b.c) == "doomcaller": h.auras = b.get("au",["ember","",""]).duplicate()
	var weapon: String = str(b.w)
	for slot: String in b.g:
		var g: Dictionary = b.g[slot]
		var it: Dictionary
		if g.t == "k":
			it = Items.make_kon(str(g.k))
		else:
			it = {"id":1,"slot":slot.trim_suffix("2"),"ilvl":int(b.l),"ix":int(g.get("il", int(b.l) * Defs.ITEM_LEVELS_PER_LEVEL)) - int(b.l) * Defs.ITEM_LEVELS_PER_LEVEL,"rar":Defs.Rarity.RARE,"up":int(g.u),"stats":{},"affixes":[],"sec":[],"wtype":weapon if slot == "weapon" else "","cls":str(g.get("oc",b.c)),"q":0,"base":"planner","nm":0}
			var spread: int = [850,1000,1150][int(b.calc.roll)]
			if slot == "weapon":
				it.stats.wspd = int(b.calc.speed)
				it.stats.wdmg = Items.weapon_damage_at(int(b.l), Defs.Rarity.RARE, spread, int(b.calc.speed), 0, int(it.ix))
			elif "armor" in Defs.ITEM_POOLS[str(it.slot)].get("fixed", []):
				it.stats.armor = Items.value_at("armor", int(b.l), Defs.Rarity.RARE, spread, 0, int(it.ix))
			for arr in [g.p,g.s]:
				for aff in arr:
					var key: String = str(aff[0])
					var target: String = str(Defs.CLASSES[str(b.c)].primary) if key == "main" else ("dmg_" + str(aff[2]) + "_bp" if key == "edmg" else key)
					var band: Array = ForgeData.TIER_BANDS[int(aff[1])]
					var roll: int = int(band[int(b.calc.roll) / 2]) if int(b.calc.roll) != 1 else (int(band[0]) + int(band[1])) / 2
					it.stats[target] = Items.value_at(key, int(b.l), Defs.Rarity.RARE, roll, 0, int(it.ix))
					if arr == g.s: it.sec.append(target)
					it.affixes.append(target)
					if int(aff[1]) == 0:
						Items.make_greater(it, target)
			it.sh = bool(g.sh)
			it.ue = bool(g.get("ue",false))
			it.ur = bool(g.get("ur",false))
			if it.ur: it.uf = str(g.get("uf",""))
			it.soc = g.gm.duplicate()
			if str(g.sg) != "":
				Items.bind_sigil(it, str(g.sg))
		h.equip[slot] = it
	# An empty weapon slot is genuinely unarmed; never invent a level-70 weapon.
	if not h.equip.has("weapon"):
		h.equip.weapon = {"id":1,"slot":"weapon","ilvl":1,"rar":0,"up":0,"wtype":weapon,"stats":{"wdmg":1,"wspd":100},"affixes":[],"sec":[],"base":"planner","nm":0}
	h.cube = {"lv": b.get("cube", []).size(), "s": b.get("cube", []).duplicate(true), "c": 0, "u": b.get("cube", []).size() > CubeData.STAGES}
	h.bless = []
	for id in b.ch:
		h.bless.append({"bl":str(id)} if str(id) != "" else null)
	sim.st.endless = int(b.calc.get("endless",0))
	sim.st.minion = b.pet
	if str(b.pet) != "":
		sim.st.minions[str(b.pet)] = int(b.ps)
	var slots: Array = []
	h.gems = Sim.empty_gems()
	for i in 4:
		var sk = b.sk[i]
		var id: String = str(sk.v) if sk != null else ""
		slots.append(id)
		if id != "":
			h.gems[i].g = Items.make_stone(id, int(sk.gl), int(sk.q))
			if str(sk.s) != "":
				h.gems[i].s[0] = Items.make_stone(str(sk.s), int(sk.sl), 0)
	h.ab.slots = slots
	h.ab.sync = slots.duplicate()
	sim.recompute()
	if sim.is_wyrm(): sim._aura_sync()
	sim.st.phase = "fight"
	sim._ult_perma()
	sim.st.tick = 1
	sim.st.pot_at = 0
	sim.st.hero.hp = maxi(1, int(sim.hs.max_hp) * int(b.calc.heroHp) / 100)
	sim.st.mana = int(sim.hs.max_mana) * int(b.calc.mana) / 100
	sim.st.enemies = []
	for i in int(b.calc.targets):
		var e = {"hp":1000000000000 * int(b.calc.enemyHp) / 100,"mhp":1000000000000,"lvl":int(b.l),"armor":int(b.calc.armor),"mres":int(b.calc.resist),"dist":int(b.calc.distance)*10,"lane":0,"size":4,"boss":b.calc.target=="boss","mini":b.calc.target=="mini","elite":b.calc.target=="elite","fx":{},"bf":{},"ab":[],"dodge":0,"ranged":false,"dmg":0,"t":"dummy","cds":{},"lock":0,"ch":0,"mvp":0,"sp":0,"aspd":1000}
		if b.calc.target == "rare":
			e.tr = []
		sim.st.enemies.append(e)
	# Native encounter-start pet rules belong to the initial combat snapshot.
	# Keep other encounter rules outside this independent per-skill calculation.
	if pet_start and sim.rules.has("wave"):
		var wave_rules: Array = sim.rules.wave
		var pet_rules: Array = []
		for rule: Dictionary in wave_rules:
			if str(rule.from) == "m": pet_rules.append(rule)
		sim.rules.wave = pet_rules
		sim._fire("wave", "", {})
		sim.rules.wave = wave_rules
	for i in sim.st.enemies.size():
		var e: Dictionary = sim.st.enemies[i]
		for sid: String in b.calc.status:
			if int(b.calc.status[sid]) > 0:
				# A snapshot is an existing status, not a ten-minute forced aura.
				# Its initial duration uses the native base duration and build duration
				# modifiers; subsequent applications follow the normal game code.
				var duration: int = int(Defs.STATUS[sid].ms)
				if sim.tpot.has(sid): duration = duration * (10000 + int(sim.tpot[sid][1])) / 10000 + int(sim.tpot[sid][2])
				e.fx[sid] = [maxi(100,duration),int(b.calc.status[sid]),0,100]
				sim.qa_dot[str(i)+":"+sid] = "baseline"
	# Only user-selected buffs that exist in this build's sources are accepted by the service.
	var buff_levels: Dictionary = options(sim).levels
	for sid: String in b.calc.buffs:
		if int(b.calc.buffs[sid]) > 0 and Defs.BUFFS.has(sid):
			sim._buff(sid, int(buff_levels.get(sid,1)), int(b.calc.buffs[sid]))
	sim.events.clear()
	sim.qa_rows.clear()
	sim.qa_aggregates.clear()
	return sim

func options(sim: Sim) -> Dictionary:
	var buffs: Dictionary = {}
	var levels: Dictionary = {}
	for id: String in sim.ability_slots():
		if id == "": continue
		for raw in Defs.ABILITIES[id].get("buffs", []):
			var sid: String = str(raw[0]) if typeof(raw) == TYPE_ARRAY else str(raw)
			buffs[sid] = sim.buff_max(sid)
			levels[sid] = sim.ability_level(id)
		for group in Defs.ABILITIES[id].get("hits", []):
			if group.has("gen"):
				buffs[str(group.gen[0])] = sim.buff_max(str(group.gen[0]))
				levels[str(group.gen[0])] = sim.ability_level(id)
	for event: String in sim.rules:
		for rule in sim.rules[event]:
			for act in rule["do"]:
				if str(act[0]) == "buff":
					buffs[str(act[1])] = sim.buff_max(str(act[1]))
					levels[str(act[1])] = maxi(int(levels.get(str(act[1]),1)),int(rule.lv))
	if sim.is_wyrm():
		buffs.glow = sim.buff_max("glow")
		levels.glow = sim.aura_level()
	var cuts: Array = []
	for event: String in sim.rules:
		for rule in sim.rules[event]:
			for act in rule["do"]:
				if str(act[0]) in ["cd", "cd_all", "reset", "cd_reset"]:
					cuts.append({"event":event,"source":rule.src,"from":rule.from,"conditions":rule["if"],"icd":rule.icd,"chance":rule.ch,"nth":rule.nth,"action":act})
	return {"buffs":buffs,"levels":levels,"cuts":cuts}

func summarize(rows: Array) -> Dictionary:
	var out = {"total":0,"primary":0,"elements":{},"groups":[]}
	var groups: Dictionary = {}
	for row: Dictionary in rows:
		if str(row.source).begins_with("m:") or str(row.source) == "baseline": continue
		var amount: int = int(row.damage)
		out.total += amount
		if int(row.target) == 0: out.primary += amount
		out.elements[row.type] = int(out.elements.get(row.type,0)) + amount
		var key = str([row.source,row.path,row.type,row.get("status",""),row.get("skill","")])
		if not groups.has(key): groups[key] = {"source":row.source,"path":row.path,"type":row.type,"status":row.get("status",""),"skill":row.get("skill",""),"total":0,"count":0,"example":row}
		groups[key].total += amount
		groups[key].count += 1
	out.groups = groups.values()
	return out

func cast_reasons(sim: Sim, id: String) -> Array:
	var reasons: Array = []
	var ab: Dictionary = Defs.ABILITIES[id]
	if sim._tlh("u_power") and str(ab.kind) != "strong":
		reasons.append({"kind":"ultimateKind","allowed":"strong"})
	if sim._tlh("u_strike") and str(ab.kind) != "basic":
		reasons.append({"kind":"ultimateKind","allowed":"basic"})
	if int(sim.st.mana) < sim.ability_cost(id):
		reasons.append({"kind":"mana","have":sim.st.mana,"need":sim.ability_cost(id)})
	if ab.has("need") and sim.buff_stacks(str(ab.need[0])) < int(ab.need[1]):
		reasons.append({"kind":"buff","id":str(ab.need[0]),"have":sim.buff_stacks(str(ab.need[0])),"need":int(ab.need[1]),"max":sim.buff_max(str(ab.need[0]))})
	if ab.has("spend"):
		var sid: String = str(ab.spend[0])
		if sim.buff_stacks(sid) < int(ab.spend[2]):
			reasons.append({"kind":"buff","id":sid,"have":sim.buff_stacks(sid),"need":int(ab.spend[2]),"max":sim.buff_max(sid)})
	if ab.has("hp_below") and int(sim.st.hero.hp) * 100 >= int(sim.hs.max_hp) * int(ab.hp_below):
		reasons.append({"kind":"health","need":ab.hp_below})
	var in_reach: bool = false
	for e: Dictionary in sim.st.enemies:
		if int(e.hp) > 0 and sim.in_range(e,sim.ability_cast_range(id)): in_reach = true
	if not in_reach and not (Sim.THREAT_CAST.has(id) and sim._threatened()):
		reasons.append({"kind":"range","reach":sim.ability_cast_range(id)})
	return reasons

func run_cast(b: Dictionary, index: int, allow_preview: bool = true) -> Dictionary:
	var totals: Array = []
	var sum: float = 0.0
	var primary: float = 0.0
	var elements: Dictionary = {}
	var groups: Dictionary = {}
	var result: Dictionary = {}
	var duration: int = 0
	for trial in REPS:
		var sim = fresh(b, 73487 + trial * 7919, true)
		var id: String = str(b.sk[index].v)
		var ab: Dictionary = Defs.ABILITIES[id]
		var skill_level: int = sim.ability_level(id)
		var cd_timer: int = sim.ability_cd_total(id)
		var base_cd: int = int(ab.cd) + int(ab.get("cd_lv", 0)) * (skill_level-1)
		sim.st.h_ch = sim.hs.atk_need
		if trial == 0:
			var protective: bool = Defs.safe_ability(id)
			var recast_floor: int = base_cd * (10000 - Defs.CAP_SAFE_CDR_BP) / 10000 if protective else 0
			var cooldown: int = int(ceil(float(cd_timer)*100.0/float(sim.hs.cd_rate_bp)))*100
			result = {"id":id,"level":skill_level,"stoneLevel":int(b.sk[index].gl),"baseMs":base_cd,"globalCdr":sim.hs.cdr_bp,"skillCdr":sim.amv(id,"cd"),"cdrCap":Defs.CAP_SAFE_CDR_BP if protective else Defs.CAP_CDR_BP,"recastFloorMs":recast_floor,"timer":cd_timer,"cdMs":maxi(cooldown,int(ceil(float(recast_floor)/100.0))*100),"cost":sim.ability_cost(id),"mana":sim.st.mana,"castable":sim._can_cast(id),"buffs":ab.get("buffs",[]),"types":[],"intervalMs":int(ceil(float(sim.hs.atk_need)/maxi(1,sim.cur_aspd())))*100}
		# Respect resource/stack/range requirements. Strike charge is ready in a per-cast snapshot.
		sim.st.h_ch = sim.hs.atk_need
		if not sim._can_cast(id):
			result.blocked = true
			result.reasons = cast_reasons(sim,id)
			# A conditional preview never grants resources to the saved snapshot.
			# Only an otherwise-castable stack consumer gets min/full-stack previews.
			if allow_preview and result.reasons.size() == 1 and result.reasons[0].kind == "buff":
				var reason: Dictionary = result.reasons[0]
				if options(sim).buffs.has(str(reason.id)):
					var prepared: Dictionary = b.duplicate(true)
					prepared.calc.buffs[str(reason.id)] = int(reason.need)
					result.minimumPreview = run_cast(prepared,index,false)
					prepared.calc.buffs[str(reason.id)] = int(reason.max)
					result.preview = run_cast(prepared,index,false)
					result.previewCondition = reason
			return result
		sim._cast(id)
		var ticks: int = 0
		while ticks < MAX_TICKS:
			var pending: bool = not sim.st.chan.is_empty() or not sim.st.zones.is_empty() or not sim.st.sum.is_empty()
			for buffid: String in sim.st.buffs:
				if Defs.BUFFS[buffid].has("pulse") and not Defs.BUFFS[buffid].has("aura") and not str(sim.qa_buffs.get(buffid, "")).begins_with("m:"):
					pending = true
			for e: Dictionary in sim.st.enemies:
				for sid: String in e.get("fx",{}):
					var origin: String = str(sim.qa_dot.get(str(sim.st.enemies.find(e))+":"+sid,"baseline"))
					if Defs.STATUS[sid].kind == "dot" and origin != "baseline" and not origin.begins_with("m:") and not origin.begins_with("aura:"): pending = true
			if not pending: break
			sim.st.tick += 1
			sim._tick_hero()
			if not sim.st.chan.is_empty(): sim._tick_channel()
			sim._tick_effects()
			for i in sim.st.enemies.size():
				if sim.st.enemies[i].has("fx"): sim._tick_status(sim.st.enemies[i],i)
			ticks += 1
		if ticks == MAX_TICKS: result.truncated = true
		duration = maxi(duration,ticks*100)
		if sim.is_wyrm() and id != "wb_form":
			for ak in sim.qa_aggregates.keys():
				if str(sim.qa_aggregates[ak].source).begins_with("aura:"): sim.qa_aggregates.erase(ak)
		var summary = summarize_compact(sim)
		totals.append(summary.total)
		sum += float(summary.total)
		primary += float(summary.primary)
		for type: String in summary.elements: elements[type] = float(elements.get(type,0)) + float(summary.elements[type]) / REPS
		for group: Dictionary in summary.groups:
			var key = str([group.source,group.path,group.type,group.status,group.skill])
			if not groups.has(key):
				groups[key] = group.duplicate(true)
				groups[key].total = 0.0
				groups[key].count = 0.0
			groups[key].total += float(group.total) / REPS
			groups[key].count += float(group.count) / REPS
	result.total = sum / REPS
	result.primary = primary / REPS
	result.elements = elements
	result.types = elements.keys()
	result.groups = groups.values()
	result.durationMs = duration
	result.repetitions = REPS
	result.min = totals.min()
	result.max = totals.max()
	return result

func summarize_compact(sim: Sim) -> Dictionary:
	var out = {"total":0,"primary":0,"elements":{},"groups":[]}
	for group: Dictionary in sim.qa_aggregates.values():
		if str(group.source).begins_with("m:") or str(group.source) == "baseline": continue
		out.total += int(group.total)
		out.primary += int(group.primary)
		out.elements[group.type] = int(out.elements.get(group.type,0)) + int(group.total)
		out.groups.append(group)
	return out

func calculate(raw: Dictionary) -> Dictionary:
	var b: Dictionary = Sim._ints(raw)
	var requested: Dictionary = b.calc.buffs.duplicate()
	b.calc.buffs = {}
	var sim = fresh(b, 73487)
	var available = options(sim)
	for sid: String in requested:
		if available.buffs.has(sid): b.calc.buffs[sid] = mini(int(requested[sid]), int(available.buffs[sid]))
	for sid: String in b.calc.status.keys():
		if not Defs.STATUS.has(sid): b.calc.status.erase(sid)
		else: b.calc.status[sid] = mini(int(b.calc.status[sid]), sim.status_max(sid))
	sim = fresh(b, 73487)
	var out = {"version":"1.24.0","gameVersion":Defs.BUILD,"stats":sim.hs,"skills":[],"pet":[],"options":available,"unarmed":not b.g.has("weapon")}
	for i in 4:
		out.skills.append(run_cast(b,i) if b.sk[i] != null else null)
	out.auras = []
	if sim.is_wyrm():
		# Use the native half-second and second schedulers, including single-aura
		# double pulses, Six Sorrows and Doom Choir. Show pulse packets separately
		# from ailments, reactions and handover damage.
		var probe = fresh(b,73487,true,false)
		for tick in Defs.TICKS_PER_SEC:
			probe.st.tick = tick + 1
			probe._tick_hero()
		for ak: String in KitData.WYRM_AURA_ORDER:
			var sid: String = Sim.AURA_BUFFS[ak]
			var summary = {"total":0,"primary":0,"elements":{},"groups":[]}
			for group: Dictionary in probe.qa_aggregates.values():
				if str(group.source) != "aura:" + sid or str(group.path) == "dot": continue
				summary.total += int(group.total)
				summary.primary += int(group.primary)
				summary.elements[group.type] = int(summary.elements.get(group.type,0)) + int(group.total)
				summary.groups.append(group)
			if not summary.groups.is_empty(): out.auras.append({"id":ak,"status":sid,"periodMs":1000,"zeal":probe.glow_eff(),"summary":summary})
	# A pet is evaluated per rule activation. Chance, stacks, trigger and ICD remain explicit.
	for event: String in sim.rules:
		for rule: Dictionary in sim.rules[event]:
			if str(rule.from) != "m": continue
			var probe = fresh(b,73487,true,false)
			var ctx = {"e":probe.st.enemies[0],"hits":[],"type":str(Defs.CLASS_DMG_TYPES[str(b.c)][0]),"crit":true,"extra":0,"spent":0,"n":1}
			for act: Array in rule["do"]: probe._rdo(act,rule,"",ctx)
			probe.rules.erase("sec")
			for tick in MAX_TICKS:
				var pending: bool = not probe.st.chan.is_empty() or not probe.st.zones.is_empty() or not probe.st.sum.is_empty()
				for buffid: String in probe.st.buffs:
					if Defs.BUFFS[buffid].has("pulse") and str(probe.qa_buffs.get(buffid,"")) == "m:" + str(b.pet): pending = true
				for i in probe.st.enemies.size():
					for sid: String in probe.st.enemies[i].get("fx",{}):
						if Defs.STATUS[sid].kind == "dot" and probe.qa_dot.get(str(i)+":"+sid,"") == "m:" + str(b.pet): pending = true
				if not pending: break
				probe.st.tick += 1
				probe._tick_hero()
				if not probe.st.chan.is_empty(): probe._tick_channel()
				probe._tick_effects()
				for i in probe.st.enemies.size():
					if probe.st.enemies[i].has("fx"): probe._tick_status(probe.st.enemies[i],i)
			var rows: Array = []
			var total: int = 0
			var elements: Dictionary = {}
			for group: Dictionary in probe.qa_aggregates.values():
				if str(group.source).begins_with("aura:") or str(group.source).begins_with("release:"): continue
				rows.append(group.example)
				total += int(group.total)
				elements[group.type] = int(elements.get(group.type,0)) + int(group.total)
			out.pet.append({"event":event,"conditions":rule["if"],"selector":rule.sel,"icdMs":rule.icd,"chance":rule.ch,"nth":rule.nth,"per":rule.per,"damage":total,"elements":elements,"rows":rows,"actions":rule["do"],"petBonus":probe.minion_dmg_bp(),"active":probe._rcond(rule["if"],ctx,"")})
	return out
