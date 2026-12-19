extends SceneTree
func _initialize() -> void:
	var driver = PlannerDriver.new()
	var vectors = Sim._ints(JSON.parse_string(FileAccess.get_file_as_string("res://vectors.json")))
	var mismatches: Array = []
	var cases: int = 0
	Sim.det_hits = true
	OriginalSim.det_hits = true
	Sim.det_target = true
	OriginalSim.det_target = true
	for compact: bool in [false,true]:
		for b: Dictionary in vectors:
			var a = driver.fresh(b,86597,compact)
			var initial_hp: int = 0
			for e: Dictionary in a.st.enemies: initial_hp += int(e.hp)
			var o = OriginalSim.new()
			o.st = a.st.duplicate(true)
			o.recompute()
			# Native recompute drops skill-less form buffs; encounter tick restores them.
			# Match the planner fight snapshot before comparing casts.
			o._ult_perma()
			o.events.clear()
			a.rng.set_state(86597)
			o.rng.set_state(86597)
			a.st.h_ch = a.hs.atk_need
			o.st.h_ch = o.hs.atk_need
			for id: String in a.ability_slots():
				if id == "": continue
				if a._can_cast(id):
					a._cast(id)
					o._cast(id)
			for tick in 120:
				a.st.tick += 1
				o.st.tick += 1
				a._tick_hero()
				o._tick_hero()
				if not a.st.chan.is_empty(): a._tick_channel()
				if not o.st.chan.is_empty(): o._tick_channel()
				a._tick_effects()
				o._tick_effects()
				for i in a.st.enemies.size():
					if a.st.enemies[i].has("fx"): a._tick_status(a.st.enemies[i],i)
					if o.st.enemies[i].has("fx"): o._tick_status(o.st.enemies[i],i)
				cases += 1
				if a.st != o.st or a.hs != o.hs or a.events != o.events or a.rng.s != o.rng.s:
					if mismatches.is_empty():
						var diff: Dictionary = {"events_a":a.events,"events_o":o.events,"st":{}}
						for key in a.st:
							if a.st[key] != o.st.get(key): diff.st[key] = {"a":a.st[key],"o":o.st.get(key)}
						FileAccess.open("res://diff.json",FileAccess.WRITE).store_string(JSON.stringify(diff,"  "))
					mismatches.append({"skills":b.sk,"pet":b.pet,"tick":tick,"state":a.st==o.st,"stats":a.hs==o.hs,"events":a.events==o.events})
					break
			var final_hp: int = 0
			for e: Dictionary in a.st.enemies: final_hp += int(e.hp)
			var traced_damage: int = 0
			if compact:
				for group: Dictionary in a.qa_aggregates.values(): traced_damage += int(group.total)
			else:
				for row: Dictionary in a.qa_rows: traced_damage += int(row.damage)
			cases += 1
			if initial_hp-final_hp != traced_damage:
				mismatches.append({"skills":b.sk,"pet":b.pet,"untraced":initial_hp-final_hp-traced_damage})
	var f = FileAccess.open("res://result.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"pass":mismatches.is_empty(),"cases":cases,"vectors":vectors.size(),"mismatches":mismatches}))
	driver.free()
	quit()
