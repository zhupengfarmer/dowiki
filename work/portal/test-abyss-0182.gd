extends SceneTree
var results:Array=[]
func eq(name:String,a:Variant,b:Variant)->void:
	results.append({"name":name,"pass":a==b,"actual":a,"expected":b})
func fresh(n:int=12000)->Sim:
	var s:Sim=Sim.new(Sim.new_state(8317,"knight"))
	s._endless_set(n)
	return s
func enemy(s:Sim,layers:int=3)->Dictionary:
	var e:Dictionary=s._make_enemy("ash_scorpion",70,0,0,false,0)
	e.hp=600000000000000;e.mhp=e.hp;e.sl=layers;e.sm=layers;e.sv=EndlessData.SH_LAYER;e.bf={};e.fx={};e.armor=0;e.mres=0
	s.st.enemies=[e]
	return e
func _initialize()->void:
	eq("version",Defs.BUILD,"0.53.182")
	for n:int in [6001,6500,7000,8500,10000,11000,12000]:
		eq("Life frozen "+str(n),EndlessData.hp_pct(n),EndlessData.hp_pct(6000))
		eq("quantity frozen "+str(n),EndlessData.dq_bonus_bp(n),4050)
		eq("bonus frozen "+str(n),EndlessData.bonus_mult_pct(n),400)
	eq("no early shield",EndlessData.shield_layers(6000,"normal"),0)
	for kind:String in ["normal","elite","mini","boss"]:
		var mult:int=EndlessData.SH_KIND[kind]
		eq("first shield "+kind,EndlessData.shield_layers(6001,kind),5*mult)
		eq("last shield "+kind,EndlessData.shield_layers(12000,kind),3658*mult)
	for p:Array in [[6000,0],[6001,1],[6999,1],[7000,2],[8499,2],[8500,3],[9999,3],[10000,4],[10999,4],[11000,5],[12000,5]]:
		eq("mod threshold "+str(p[0]),EndlessData.abyss_mods(p[0]).size(),p[1])
	var s:Sim=fresh();var e:Dictionary=enemy(s)
	s._abyss_shield_take(e,2400000000000000)
	eq("multi layer break",e.sl,1);eq("partial layer",e.sv,600000000000000);eq("Life untouched",e.hp,600000000000000)
	s._abyss_shield_take(e,800000000000000)
	eq("last layer removed",e.sl,0);eq("overflow reaches Life",e.hp,400000000000000)
	e=enemy(s,1);s._abyss_shield_take(e,1000000000000000)
	eq("exact layer no Life damage",e.hp,600000000000000);eq("exact layer zero",e.sv,0)
	e=enemy(s,43896);s._abyss_shield_take(e,8000000000000000000)
	eq("large boss shields no total int overflow",e.sl,35896)
	e=enemy(s,2);s._enemy_take(e,1000000000000000,"physical")
	eq("Warded mitigates before shield",e.sl,2);eq("Warded remaining shield",e.sv,400000000000000)
	e.dmg=10000;e.sl=1;eq("shielded damage +30%",s._enemy_dmg(e),13000)
	e.sl=0;eq("damage after break",s._enemy_dmg(e),10000)
	# Use an unchanged template and map: only the Endless growth factor differs.
	var q:Sim=fresh(6000);q.st.zone=s.st.zone;q.st.depth=s.st.depth
	var old:Dictionary=q._make_enemy("ash_scorpion",70,0,0,false,0)
	var later:Dictionary=s._make_enemy("ash_scorpion",70,0,0,false,0)
	eq("controlled Life comparison",later.mhp,old.mhp)
	results.append({"name":"controlled damage ratio","pass":absf(float(later.dmg)/float(old.dmg)-1.82206414129)<0.00002,"actual":float(later.dmg)/float(old.dmg),"expected":1.82206414129})
	var out:Dictionary={"pass":results.all(func(r):return r.pass),"checks":results.size(),"results":results,"scope":"Recovered native offline rules, not online gameplay"}
	var args:PackedStringArray=OS.get_cmdline_user_args();var f:FileAccess=FileAccess.open(args[0],FileAccess.WRITE);f.store_string(JSON.stringify(out));f.close()
	quit(0 if out.pass else 1)
