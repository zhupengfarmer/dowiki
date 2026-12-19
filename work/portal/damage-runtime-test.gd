extends SceneTree
var failures:Array=[]
var count:int=0
var skill_groups:int=0
func check(label:String,ok:bool,detail:Variant=null)->void:
	count+=1
	if not ok: failures.append({"label":label,"detail":detail})
func enemy()->Dictionary:
	return {"hp":1000000000,"mhp":2000000000,"lvl":70,"armor":0,"mres":0,"dist":10,"lane":0,"size":4,"boss":false,"elite":true,"fx":{},"bf":{},"ab":[],"dodge":0}
func fresh()->Sim:
	var s=Sim.new(Sim.new_state(38476,"knight"))
	s.st.hero.lvl=70
	s.recompute()
	for field in ["rules","am","tcd","tcs","tcc","tpot","tl","bf","bf_use"]: s.get(field).clear()
	s.st.phase="fight"
	for key:String in s.hs:
		if key.ends_with("_bp") or key in ["loh","moc"]: s.hs[key]=0
	s.hs.hit=1000000
	s.hs.max_hp=1000000
	s.hs.armor=1000000
	s.hs.thorns=1000000
	s.st.enemies=[enemy()]
	return s
func hit_case(id:String,g:Dictionary,mode:String)->int:
	var s=fresh()
	var ab:Dictionary=SkillData.SKILLS[id]
	s.st.hero.ab.slots=[id,"","",""]
	var type:String=g.get("type",ab.type)
	var ctx=s._ctx(id)
	ctx.lv=1
	ctx.sure=true
	match mode:
		"weapon": s.hs.hit*=2
		"type": s.hs["dmg_"+type+"_bp"]=5000
		"wrong": s.hs["dmg_"+("cold" if type!="cold" else "fire")+"_bp"]=5000
		"generic": s.hs.dmg_bp=5000
		"slot": s.hs[ab.kind+"_bp"]=5000
		"skill": s.am[id]={"dmg":5000}
		"more": s.am[id]={"more":5000}
		"dot": s.hs.dot_bp=5000
		"react": s.hs.react_bp=5000
		"minion": s.hs.minion_bp=5000
		"hp": s.hs.max_hp*=2
		"crit": s.hs.critdmg_bp=5000
		"area": s._add_source("area",{"fx":[["amod","tag:aoe","dmg",5000]],"tok":{}},1,"")
	return int(s._hero_hit(0,g,ctx)[1])
func reaction_case(sid:String,type:String,mode:String)->Dictionary:
	var s=fresh()
	var e:Dictionary=s.st.enemies[0]
	s._apply_status(e,sid,2 if mode=="two" else 1,1)
	if mode=="react": s.hs.react_bp=5000
	if mode=="type": s.hs["dmg_"+type+"_bp"]=5000
	if mode=="conditional":
		s.hs.vs_burn_bp=5000
		s.hs.vs_slowed_bp=5000
		s.hs.vs_static_bp=5000
	if mode=="retain": s.tl.react_keep=[{"tok":{"chance":[10000,0]}},1]
	var ctx=s._ctx(SkillData.SKILLS.keys()[0])
	s._react(e,0,type,ctx)
	return {"damage":1000000000-int(e.hp),"fx":e.fx,"hits":ctx.hits}
func test_reactions()->void:
	for sid:String in KitData.STATUS:
		var d:Dictionary=KitData.STATUS[sid]
		for type:String in d.get("react",{}):
			var rid:String=d.react[type]
			var r:Dictionary=KitData.REACTIONS[rid]
			var base=reaction_case(sid,type,"base")
			check(rid+" original coefficient and no new-state bonus",base.damage==1000000*int(r.pm)/1000,base)
			check(rid+" consumes precursor",not base.fx.has(sid))
			check(rid+" output state",base.fx.has(str(r.st)) if r.has("st") else base.fx.is_empty())
			check(rid+" reaction bonus",reaction_case(sid,type,"react").damage==base.damage*15000/10000)
			check(rid+" damage type bonus",reaction_case(sid,type,"type").damage==base.damage*15000/10000)
			check(rid+" last consumed condition absent",reaction_case(sid,type,"conditional").damage==base.damage)
			check(rid+" retained precursor",reaction_case(sid,type,"retain").fx.has(sid))
			for wrong:String in Defs.DMG_TYPES:
				if wrong!=type: check(rid+" wrong type "+wrong,reaction_case(sid,wrong,"base").damage==0)
			if sid=="burn": check("thermal removes one of two burn stacks",int(reaction_case(sid,type,"two").fx.burn[1])==1)
	var s=fresh()
	var id:String=SkillData.SKILLS.keys()[0]
	var g={"pm":1000,"lv":0,"type":"cold","st":[["burn",10000,0,1]]}
	var ctx=s._ctx(id)
	var e:Dictionary=s.st.enemies[0]
	s._hero_hit(0,g,ctx)
	check("newly applied burn cannot react in the same hit",e.fx.has("burn") and not e.fx.has("vulnerable") and ctx.hits.is_empty())
	ctx=s._ctx(id)
	var second=s._hero_hit(0,g,ctx)
	check("second cold hit causes thermal and vulnerable",int(second[1])==1000000 and e.fx.has("vulnerable") and ctx.hits.size()==1)
	var third=s._hero_hit(0,{"pm":1000,"lv":0,"type":"physical"},s._ctx(id))
	check("next hit receives vulnerable 30 percent",int(third[1])==1300000)
	var z=fresh()
	z._apply_status(z.st.enemies[0],"burn",1,1)
	var zeroctx=z._ctx(id)
	z._hero_hit(0,{"pm":0,"lv":0,"type":"cold"},zeroctx)
	check("zero-damage cold group cannot react",zeroctx.hits.is_empty() and not z.st.enemies[0].fx.has("vulnerable"))
	for sid in ["burn","static"]:
		var late=fresh()
		late._add_rules("el_belt",WikiData.UNIQUES.el_belt.rules,WikiData.UNIQUES.el_belt.tok,1)
		late._apply_status(late.st.enemies[0],sid,1,1)
		var rid:String="thermal" if sid=="burn" else "overload"
		var type:String="cold" if sid=="burn" else "fire"
		var lc=late._ctx(id)
		late._hero_hit(0,{"pm":1000,"lv":0,"type":type},lc)
		check("reaction-event extra has no current damage effect "+rid,1000000000-int(late.st.enemies[0].hp)==1000000+int(KitData.REACTIONS[rid].pm)*1000 and int(lc.extra)==0)
		var next=late._hero_hit(0,{"pm":1000,"lv":0,"type":"physical"},late._ctx(id))
		check("reaction-event extra does not carry to next cast "+rid,int(next[1])==(1300000 if sid=="burn" else 1000000))
func test_skills()->void:
	for id:String in SkillData.SKILLS:
		var d:Dictionary=SkillData.SKILLS[id]
		for field in ["hits","end","zend"]:
			for i in d.get(field,[]).size():
				var g:Dictionary=d[field][i]
				var base:int=hit_case(id,g,"base")
				skill_groups+=1
				check(id+" "+field+str(i)+" base",base>0 if int(g.pm)>0 else base==0)
				if int(g.pm)<=0: continue
				for mode:String in ["weapon","type","wrong","generic","slot","skill","more","dot","react","minion","hp","crit","area"]:
					var multiplier:float=2.0 if mode=="weapon" else 1.5 if mode in ["type","generic","slot","skill","more","crit"] or (mode=="minion" and "summon" in d.get("props",[])) or (mode=="area" and "aoe" in d.tags) else 1.0
					var actual:int=hit_case(id,g,mode)
					check(id+" "+field+str(i)+" "+mode,absi(actual-int(base*multiplier))<=2,{"base":base,"actual":actual,"expected":int(base*multiplier)})
func test_selectors()->void:
	for row:Dictionary in JSON.parse_string(FileAccess.get_file_as_string("res://selectors.json")):
		var sel:String=row.sel
		for id:String in SkillData.SKILLS:
			var d:Dictionary=SkillData.SKILLS[id]
			var expected:bool=sel=="all" or sel=="ab:"+id or sel=="ab:"+str(d.get("src","")) or sel=="kind:"+d.kind or (sel.begins_with("tag:") and sel.substr(4) in d.tags)
			check("selector "+row.source+" "+id,Sim._sel(sel,id)==expected)
func test_status_actions()->void:
	var id:String=SkillData.SKILLS.keys()[0]
	for row:Dictionary in JSON.parse_string(FileAccess.get_file_as_string("res://state-actions.json")):
		var s=fresh()
		var a:Array=[]
		for v:Variant in row.action: a.append(Sim._rv(v,row.tok,1))
		var e:Dictionary=s.st.enemies[0]
		s._rdo(a,{"lv":1,"src":row.source,"from":"m" if row.cat=="minion" else "t"},id,{"e":e,"hits":[]})
		check("original state action "+row.source+" "+str(row.at),e.fx.has(str(a[1])) if str(a[0]).begins_with("st") else s.st.buffs.has(str(a[1])))
func test_rule_gates()->void:
	var s=fresh()
	var id:String=SkillData.SKILLS.keys()[0]
	s._add_rules("gate",[{"on":"hit","nth":30000,"icd":20000,"sel":"ab:"+id,"if":["e:st:burn"],"do":[["st","vulnerable",1]]}],{},1)
	var e:Dictionary=s.st.enemies[0]
	s._fire("hit",id,{"e":e})
	check("missing precursor blocks rule",not e.fx.has("vulnerable") and s.st.nth.is_empty())
	s._apply_status(e,"burn",1,1)
	for i in 3:
		s._fire("hit",id,{"e":e})
		check("nth gate "+str(i),e.fx.has("vulnerable")== (i==2))
	e.fx.erase("vulnerable")
	for i in 6: s._fire("hit",id,{"e":e})
	check("ICD blocks repeated hits",not e.fx.has("vulnerable"))
	s.st.tc.clear()
	for i in 3: s._fire("hit",id,{"e":e})
	check("ICD reset allows trigger",e.fx.has("vulnerable"))
func test_dots()->void:
	for sid:String in KitData.STATUS:
		var d:Dictionary=KitData.STATUS[sid]
		if d.kind!="dot": continue
		var values={}
		for mode in ["base","weapon","type","generic","dot","pot","slot","area","react"]:
			var s=fresh()
			if mode=="weapon": s.hs.hit*=2
			if mode=="type": s.hs["dmg_"+d.type+"_bp"]=5000
			if mode=="generic": s.hs.dmg_bp=5000
			if mode=="dot": s.hs.dot_bp=5000
			if mode=="pot": s.tpot[sid]=[5000,0,0]
			if mode=="slot": s.hs.basic_bp=5000;s.hs.strong_bp=5000;s.hs.special_bp=5000
			if mode=="react": s.hs.react_bp=5000
			if mode=="area": s._add_source("area",Defs.TALENTS.st_titan_0_1,2,"knight")
			s._apply_status(s.st.enemies[0],sid,1,1)
			values[mode]=s.st.enemies[0].fx[sid][2]
		for mode:String in values: check(sid+" saved damage "+mode,int(values[mode])==int(values.base)*(2 if mode=="weapon" else 1.5 if mode in ["type","generic","dot","pot"] else 1))
func action_case(row:Dictionary,mode:String)->int:
	var s=fresh()
	s.st.enemies.append(enemy())
	var e:Dictionary=s.st.enemies[0]
	var a:Array=[]
	for v:Variant in row.action: a.append(Sim._rv(v,row.tok,1))
	if a[0]=="skewer": s._apply_status(e,"impale",1,1)
	if a[0]=="dot_burst":
		for sid:String in KitData.STATUS:
			if KitData.STATUS[sid].kind=="dot": e.fx[sid]=[5000,1,100000,100]
	if mode=="weapon": s.hs.hit*=2
	if mode=="generic": s.hs.dmg_bp=5000
	if mode=="slot": s.hs.basic_bp=5000;s.hs.strong_bp=5000;s.hs.special_bp=5000
	if mode=="vulnerable":
		for o:Dictionary in s.st.enemies: s._apply_status(o,"vulnerable",1,1)
	if mode=="crit": s.hs.crit_bp=5000;s.hs.critdmg_bp=10000
	if mode=="immune":
		for o:Dictionary in s.st.enemies: o.bf.immune=true
	s._rdo(a,{"lv":1,"src":row.source,"from":"m" if row.cat=="minion" else "t"},"k_hew",{"e":e,"hits":[],"dmg":1000000,"type":"cold"})
	var loss:int=0
	for o:Dictionary in s.st.enemies: loss+=1000000000-int(o.hp)
	return loss
func test_damage_actions()->void:
	for row:Dictionary in JSON.parse_string(FileAccess.get_file_as_string("res://damage-actions.json")):
		var op:String=row.action[0]
		var base:int=action_case(row,"base")
		check("action damage "+row.source+str(row.at),base>0)
		for mode in ["weapon","generic","slot","vulnerable","crit","immune"]:
			var mult:float=1.0
			var weapon:bool=op in ["dmg","edmg","counter","skewer"]
			var typed:bool=weapon or (op=="dmg_stat" and row.action[1]!="thorns")
			if mode=="weapon" and weapon: mult=2.0
			if mode in ["generic","crit"] and typed: mult=1.5
			if mode=="vulnerable" and op!="wither": mult=1.3
			if mode=="immune": mult=0.0
			var actual:int=action_case(row,mode)
			check("action "+row.source+str(row.at)+" "+mode,absi(actual-int(base*mult))<=3,{"base":base,"actual":actual,"expected":int(base*mult)})
func test_bursts()->void:
	for sid:String in KitData.BUFFS:
		var d:Dictionary=KitData.BUFFS[sid]
		if not d.has("burst"): continue
		var values={}
		for mode in ["base","weapon","generic","slot","pot"]:
			var s=fresh()
			if mode=="weapon": s.hs.hit*=2
			if mode=="generic": s.hs.dmg_bp=5000
			if mode=="slot": s.hs.basic_bp=5000;s.hs.strong_bp=5000;s.hs.special_bp=5000
			if mode=="pot": s.tpot[sid]=[5000,0,0]
			s._buff(sid,1)
			s._unbuff(sid,true)
			values[mode]=1000000000-int(s.st.enemies[0].hp)
		for mode:String in values: check(sid+" buff burst "+mode,absi(int(values[mode])-int(values.base)*(2 if mode=="weapon" else 1.5 if mode in ["generic","pot"] else 1))<=2,values)
func test_full_stacks()->void:
	for sid:String in KitData.STATUS:
		var d:Dictionary=KitData.STATUS[sid]
		if not d.has("full"): continue
		var values={}
		for mode in ["base","weapon","generic","slot","pot","react"]:
			var s=fresh()
			if mode=="weapon": s.hs.hit*=2
			if mode=="generic": s.hs.dmg_bp=5000
			if mode=="slot": s.hs.basic_bp=5000;s.hs.strong_bp=5000;s.hs.special_bp=5000
			if mode=="pot": s.tpot[sid]=[5000,0,0]
			if mode=="react": s.hs.react_bp=5000
			s._apply_status(s.st.enemies[0],sid,int(d.full.at)-1,1)
			check(sid+" below full has no burst "+mode,int(s.st.enemies[0].hp)==1000000000)
			s._apply_status(s.st.enemies[0],sid,1,1)
			values[mode]=1000000000-int(s.st.enemies[0].hp)
		for mode:String in values: check(sid+" full-stack damage "+mode,absi(int(values[mode])-int(values.base)*(2 if mode=="weapon" else 1.5 if mode=="generic" else 1))<=2,values)
func test_dot_live()->void:
	for sid:String in KitData.STATUS:
		var d:Dictionary=KitData.STATUS[sid]
		if d.kind!="dot": continue
		for mode in ["base","changed_weapon","changed_type","changed_dot","live_condition","vulnerable","crit"]:
			var s=fresh()
			var e:Dictionary=s.st.enemies[0]
			s._apply_status(e,sid,1,1)
			var saved:int=e.fx[sid][2]
			if mode=="changed_weapon": s.hs.hit*=2
			if mode=="changed_type": s.hs["dmg_"+d.type+"_bp"]=5000
			if mode=="changed_dot": s.hs.dot_bp=5000
			if mode=="live_condition": s.hs.boss_bp=5000;e.boss=true
			if mode=="vulnerable": s._apply_status(e,"vulnerable",1,1)
			if mode=="crit": s.hs.crit_bp=9000;s.hs.critdmg_bp=10000
			s._tick_status(e,0)
			var loss:int=1000000000-int(e.hp)
			var expected:int=saved*1.5 if mode=="live_condition" else saved*1.3 if mode=="vulnerable" else saved
			if mode=="crit":
				var dot:Dictionary=s.events.filter(func(event):return event.e=="dot")[0]
				expected=saved*(2 if dot.c else 1)
			check(sid+" tick timing "+mode,absi(loss-expected)<=2,{"actual":loss,"expected":expected})
func _initialize()->void:
	Sim.det_hits=true
	var data={"skills":SkillData.SKILLS,"supports":SkillData.SUPPORTS,"talents":KitData.TALENTS,"statuses":KitData.STATUS,"buffs":KitData.BUFFS,"reactions":KitData.REACTIONS,"classKit":KitData.CLASS_KIT,"uniques":WikiData.UNIQUES,"mythics":KonData.ITEMS,"primals":DivineData.WEAPON,"minions":MinionData.MINIONS,"blessings":BlessData.BLESSINGS}
	var f=FileAccess.open("res://tables.json",FileAccess.WRITE)
	f.store_string(JSON.stringify(data))
	f.close()
	test_reactions()
	test_skills()
	test_selectors()
	test_status_actions()
	test_rule_gates()
	test_dots()
	test_damage_actions()
	test_bursts()
	test_full_stacks()
	test_dot_live()
	f=FileAccess.open("res://actual.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"total":count,"passed":count-failures.size(),"failures":failures,"skillGroups":skill_groups,"skillCount":SkillData.SKILLS.size(),"scope":"Unmodified game Sim and tables in isolated fixtures. Each hit group and selector is tested; rule action dispatch does not establish uptime or a full gameplay clear."}))
	f.close()
	print(JSON.stringify({"total":count,"passed":count-failures.size(),"failures":failures.slice(0,12)}))
	quit(1 if failures.size() else 0)
