extends SceneTree
var failures:Array=[]
var count:int=0
var source_results:Array=[]
func check(label:String,ok:bool,detail:Variant=null)->void:
	count+=1
	if not ok: failures.append({"label":label,"detail":detail})
func fresh()->Sim:
	var s=Sim.new(Sim.new_state(38476,"knight"))
	s.st.hero.lvl=70
	s.recompute()
	s.rules.clear()
	s.tcd.clear()
	s.tcs.clear()
	s.tcc.clear()
	s.st.phase="fight"
	s.hs.crit_bp=0
	s.hs.hit=1000
	for key in ["vs_healthy_bp","vs_injured_bp","vs_distant_bp","boss_bp","vs_bleed_bp","vs_poison_bp","vs_burn_bp","vs_static_bp","vuln_bp","vs_stunned_bp","vs_slowed_bp"]: s.hs[key]=0
	s.st.enemies=[enemy()]
	return s
func enemy()->Dictionary:
	return {"hp":1000000000,"mhp":2000000000,"lvl":70,"armor":0,"mres":0,"dist":10,"lane":0,"size":4,"boss":false,"elite":false,"fx":{},"bf":{},"ab":[],"dodge":0}
func _initialize()->void:
	Sim.det_hits=true
	var control_ids=["stun","stagger","frozen","chill","dazed","snare","shackle"]
	for mask in 128:
		var s=fresh()
		var e:Dictionary=s.st.enemies[0]
		var cc=false
		var slow=false
		for i in control_ids.size():
			if mask&(1<<i):
				var sid:String=control_ids[i]
				e.fx[sid]=[4000,1,10000,0]
				cc=cc or i<3
				slow=slow or i>=3
		s.hs.vs_stunned_bp=4100
		s.hs.vs_slowed_bp=5200
		var expected:int=(4100 if cc else 0)+(5200 if slow else 0)
		check("control condition combination "+str(mask),s._cond_bp(e,"")==expected)
		check("actual proc damage "+str(mask),s._proc(0,1000,"physical")==1000*(10000+expected)/10000)
	for sid:String in Defs.STATUS:
		var s=fresh()
		var e:Dictionary=s.st.enemies[0]
		s.hs.vs_stunned_bp=4100
		s.hs.vs_slowed_bp=5200
		s._apply_status(e,sid,1,1)
		var kind:String=Defs.STATUS[sid].kind
		var expected:int=4100 if kind=="cc" else 5200 if kind in ["slow","root"] else 0
		check("applied status condition "+sid,s._cond_bp(e,"")==expected)
		if kind in ["slow","root","cc"]:
			e.fx[sid][0]=100
			s._tick_status(e,0)
			check("expired condition "+sid,s._cond_bp(e,"")==0)
	for sid in control_ids:
		var s=fresh()
		var e:Dictionary=s.st.enemies[0]
		e.boss=true
		var durations=[]
		for n in 4:
			e.fx.clear()
			s._apply_status(e,sid,1,1)
			durations.append(int(e.fx[sid][0]) if e.fx.has(sid) else 0)
		var base:int=Defs.STATUS[sid].ms
		var soft:bool=sid in ["chill","dazed","stagger"]
		var expected=[]
		for pct in ([65,45,30,30] if soft else [50,25,0,0]): expected.append(base*int(pct)/100)
		check("boss tenacity "+sid,durations==expected,{"actual":durations,"expected":expected})
	var incoming=fresh()
	incoming.hs.vs_stunned_bp=4100
	incoming.hs.vs_slowed_bp=5200
	incoming.st.hfx={"e_stun":[4000,1,0,0,70],"e_chill":[4000,1,0,0,70],"e_slow":[4000,1,0,0,70]}
	check("incoming ailments do not satisfy enemy bonuses",incoming._cond_bp(incoming.st.enemies[0],"")==0)
	var direct=fresh()
	var id:String=SkillData.SKILLS.keys()[0]
	direct.hs.vs_slowed_bp=5000
	var g={"pm":1000,"lv":0,"type":"physical","st":[["chill",10000,0,1]]}
	var first:Array=direct._hero_hit(0,g,direct._ctx(id))
	var second:Array=direct._hero_hit(0,g,direct._ctx(id))
	check("own first hit has no newly applied slow bonus",int(second[1])==int(first[1])*15000/10000,{"first":first,"second":second})
	var giant_cases={}
	for mode in ["base","area","hp","physical","all","conditional","crit"]:
		var giant=fresh()
		giant.hs.max_hp=10000
		giant.hs.dmg_bp=0
		giant.hs.dmg_physical_bp=0
		giant.hs.critdmg_bp=0
		if mode=="area":
			giant._add_source("t:st_titan_0_1",Defs.TALENTS.st_titan_0_1,2,"knight")
			check("area talent is registered",not giant.am.is_empty())
		if mode=="hp": giant.hs.max_hp=20000
		if mode=="physical": giant.hs.dmg_physical_bp=5000
		if mode=="all": giant.hs.dmg_bp=5000
		if mode=="crit":
			giant.hs.crit_bp=7000
			giant.hs.critdmg_bp=10000
		if mode=="conditional":
			giant.hs.vs_slowed_bp=10000
			giant.hs.boss_bp=10000
			giant.st.enemies[0].boss=true
			giant.st.enemies[0].fx={"chill":[4000,1,10000,0]}
		giant._add_rules("t:sp_titan_0",Defs.TALENTS.sp_titan_0.rules,Defs.TALENTS.sp_titan_0.tok,1)
		var before:int=giant.st.enemies[0].hp
		giant._fire("sec","",{})
		var damage:int=before-int(giant.st.enemies[0].hp)
		giant_cases[mode]=damage
		var expected:int=10000 if mode=="hp" else 7500 if mode in ["physical","all"] else 8500 if mode=="crit" else 5000
		check("colossus damage "+mode,damage==expected,{"actual":damage,"expected":expected})
	for a:Dictionary in JSON.parse_string(FileAccess.get_file_as_string("res://actions.json")):
		var s=fresh()
		var action:Array=[]
		for v:Variant in a.action: action.append(s._rv(v,a.tok,1))
		var r={"lv":1,"src":a.id,"from":"m" if a.cat=="minion" else "t"}
		var e:Dictionary=s.st.enemies[0]
		s._rdo(action,r,id,{"e":e,"hits":[]})
		var ok:bool=e.fx.has(str(action[1]))
		check("source action "+a.source+" "+str(a.ri)+" "+str(a.ai),ok)
		source_results.append({"source":a.source,"action":action,"applied":e.fx.keys(),"passed":ok})
	var result={"total":count,"passed":count-failures.size(),"failures":failures,"sourceActions":source_results.size(),"sources":source_results,"colossus":giant_cases,"scope":"Unmodified recovered game Sim, tables and RNG; isolated fixture states. Explicit rule actions are dispatched after their trigger conditions; this does not assert guaranteed trigger or uptime."}
	var file=FileAccess.open("res://actual.json",FileAccess.WRITE)
	file.store_string(JSON.stringify(result))
	file.close()
	print(JSON.stringify({"total":count,"passed":count-failures.size(),"failures":failures,"sourceActions":source_results.size()}))
	quit(1 if failures.size() else 0)
