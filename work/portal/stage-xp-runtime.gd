extends SceneTree
var checks:Array=[]
func check(label:String,pass_value:bool)->void:
	checks.append({"label":label,"pass":pass_value})
func reward(xp:int,diff:int)->int:
	return maxi(1,Defs.round_even(xp*int(Defs.DIFFICULTIES[diff].xp_pct),100))
func _initialize()->void:
	var rows:Array=[]
	check("game version",Defs.BUILD=="0.53.172")
	for diff in 3:
		for si in 70:
			var zone:int=si/7+1;var depth:int=si%7+1;var stage:Dictionary=Defs.STAGES[si];var levels:Array=Defs.enemy_levels(zone,depth,diff);var top:int=int(levels[1])
			var s:Sim=Sim.new(Sim.new_state(93271+si,"knight"));s.st.diff=diff;s.st.zone=zone;s.st.depth=depth
			var sw:float=0;var normal:float=0;var elite:float=0;var rare:float=0;var fixed:int=0;var samples:Array=[]
			for pool:Array in stage.pool:
				var n:int=0;var px:float=0;var ex:int=0;var extra:float=0
				for m:Array in pool[1]:
					n+=int(m[1]);var avg:float=0;var gain:float=0
					for lvl in range(int(levels[0]),top+1):
						var e:Dictionary=s._make_enemy(str(m[0]),lvl,0,int(m[2]),false,0);var xp:int=int(e.xp);var base:int=reward(xp,diff);s._make_champion(e,"swift",top);var champ:int=reward(int(e.xp),diff)
						avg+=base;gain+=champ-base;samples.append({"mob":str(m[0]),"level":lvl,"panel":xp,"base":base,"rarePanel":e.xp,"rare":champ})
						check("rare retains original XP and triples "+str(diff)+"/"+str(si)+"/"+str(m[0])+"/"+str(lvl),int(e.xp)==xp*3)
					avg/=top-int(levels[0])+1;gain/=top-int(levels[0])+1;px+=avg*int(m[1]);extra+=gain*int(m[1])
					var el:Dictionary=s._make_enemy(str(m[0]),top,0,int(m[2]),true,0);ex+=reward(int(el.xp),diff)*int(m[1])
				sw+=int(pool[0]);normal+=px*int(pool[0]);elite+=ex*int(pool[0]);rare+=extra/maxi(1,n)*int(pool[0])
			for m:Array in stage.boss:
				var lead:int=int(Defs.MOBS[str(m[0])].lead);var e:Dictionary=s._make_enemy(str(m[0]),top,0,int(m[2]),false,lead);fixed+=reward(int(e.xp),diff)*int(m[1])
			var pe:float=float(stage.elite_bp)/10000.0;var pr:float=float(Defs.champ_bp(top,diff))/10000.0;var waves:int=int(stage.enc)-(0 if stage.boss.is_empty() else 1)
			var expected:float=waves*((1-pe)*(normal+pr*rare)/sw+pe*elite/sw)+fixed
			rows.append({"diff":diff,"zone":zone,"depth":depth,"mean":expected,"fixed":fixed,"samples":samples})
			check("map expected XP positive "+str(diff)+"/"+str(si),expected>0)
	check("all 210 maps",rows.size()==210)
	var failures:Array=checks.filter(func(c:Dictionary)->bool:return not c.pass)
	var out:Dictionary={"gameVersion":Defs.BUILD,"total":checks.size(),"passed":checks.size()-failures.size(),"failures":failures,"checks":checks,"maps":rows}
	var file=FileAccess.open("res://stage-xp-runtime.json",FileAccess.WRITE);file.store_string(JSON.stringify(out));file.close();print(JSON.stringify({"total":out.total,"passed":out.passed,"failures":failures}));quit(0 if failures.is_empty() else 1)
