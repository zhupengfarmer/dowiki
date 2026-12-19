func ash_damage(s:Sim,stacks:int=6,lv:int=1)->int:
	var e:Dictionary=s.st.enemies[0];var hp:int=e.hp
	s._apply_status(e,"tremor",stacks,lv)
	return hp-int(e.hp)
func count_ash(s:Sim)->int:
	return s.events.filter(func(e):return e.e=="ash").size()
func test_derived_effects()->void:
	chapter=10
	test_elite_targets()
	test_dodge_mechanics()
	var s=fresh()
	check("aftershock definition threshold",Defs.STATUS.tremor.full.at,6)
	check("aftershock definition weapon coefficient",Defs.STATUS.tremor.full.pm,1500)
	check("aftershock definition radius",Defs.STATUS.tremor.full.r,25)
	check("aftershock actual damage type",Defs.STATUS.tremor.full.type,"physical")
	check("five stacks no aftershock",ash_damage(s,5),0)
	check("sixth stack uses six-stack amplification",ash_damage(s,1),1860000)
	check("aftershock retains six stacks",s.st.enemies[0].fx.tremor[1],6)
	check("refresh at full no repeated aftershock",ash_damage(s,1),0)
	s.st.enemies[0].fx.erase("tremor")
	check("new stack cycle can explode again",ash_damage(s,6),1860000)
	for mode in ["base","typed","all","crit","condition","vulnerable","sunder","kind","skill","react_dot","potency"]:
		s=fresh();var e:Dictionary=s.st.enemies[0];var expected:int=1500000
		if mode=="typed":s.hs.dmg_physical_bp=5000;s.hs.dmg_bp=5000;expected*=2
		if mode=="all":s.bf.dmg_all_bp=2000;expected=expected*120/100
		if mode=="crit":s.hs.crit_bp=2000;expected=expected*130/100
		if mode=="condition":s.hs.boss_bp=2000;s.hs.vs_healthy_bp=2000;e.boss=true;e.hp=e.mhp;expected=expected*140/100
		if mode=="sunder":s._apply_status(e,"sunder",5,1);expected=expected*120/100
		if mode=="kind":
			for key in ["aoe_bp","melee_bp","basic_bp","strong_bp","special_bp","minion_bp"]:s.hs[key]=90000
		if mode=="skill":s.am.mk_fist={"dmg":90000,"more":90000,"crit":90000,"splash":90000};s.am.mk_shatter={"dmg":90000,"more":90000,"critdmg":90000}
		if mode=="react_dot":s.hs.react_bp=90000;s.hs.dot_bp=90000
		if mode=="potency":s.tpot.tremor=[90000,0,0]
		expected=expected*124/100
		if mode=="vulnerable":s._apply_status(e,"vulnerable",1,1);expected=expected*130/100
		check("aftershock modifier "+mode,ash_damage(s),expected)
	for lv in [1,5,10,20]:
		s=fresh();check("aftershock coefficient independent of apply level "+str(lv),ash_damage(s,6,lv),1860000)
	for key in ["crit_bp","critdmg_bp"]:
		var a=fresh();var b=fresh()
		a.hs.crit_bp=7000;b.hs.crit_bp=90000
		if key=="critdmg_bp":a.hs.critdmg_bp=20000;b.hs.critdmg_bp=20000
		check("aftershock average crit cap "+key,ash_damage(a),ash_damage(b))
	s=fresh();s.st.enemies[0].armor=3500
	check("aftershock physical defense",ash_damage(s),930000)
	s=fresh();s.st.enemies[0].mres=10000000
	check("aftershock not magic damage",ash_damage(s),1860000)
	s=fresh();s.st.enemies[0].bf.immune=[1000,1]
	check("immune blocks aftershock damage",ash_damage(s),0)
	s=fresh();s.st.enemies.append(enemy());var b:Dictionary=s.st.enemies[1];s._apply_status(b,"tremor",5,1)
	var a_hp:int=s.st.enemies[0].hp;var b_hp:int=b.hp
	s._apply_status(s.st.enemies[0],"tremor",6,1)
	check("two adjacent thresholds trigger two aftershocks",count_ash(s),2)
	check("first target gets both full-stack pulses",a_hp-int(s.st.enemies[0].hp),3720000)
	check("neighbor damaged before propagated stack",b_hp-int(b.hp),3660000)
	check("neighbor remains six stacks",b.fx.tremor[1],6)
	for distance in [39,40]:
		s=fresh();s.st.enemies.append(enemy());b=s.st.enemies[1];b.dist=distance;b_hp=b.hp
		s._apply_status(s.st.enemies[0],"tremor",6,1)
		check("aftershock radius plus target size "+str(distance),b_hp-int(b.hp),1500000 if distance==39 else 0)
		check("only in-range survivor gains one stack "+str(distance),b.fx.has("tremor"),distance==39)
	s=fresh();s.st.enemies.append(enemy());b=s.st.enemies[1];b.hp=1;s._apply_status(s.st.enemies[0],"tremor",6,1)
	check("dead neighbor cannot receive propagated stack",b.fx.has("tremor"),false)
	s=fresh();s._ash_depth=9
	check("aftershock recursive depth guard stops damage",ash_damage(s),0)
	check("aftershock recursive depth guard stops events",count_ash(s),0)
	s=fresh();s._apply_status(s.st.enemies[0],"knell",2,1)
	var hp:int=s.st.enemies[0].hp;s._apply_status(s.st.enemies[0],"knell",1,1)
	check("knell three stack explosion",hp-int(s.st.enemies[0].hp),650000)
	check("knell explosion removes own stacks",s.st.enemies[0].fx.has("knell"),false)
	for sid in ["aegis","decoy","granite","prism_ward"]:
		for ended in [false,true]:
			s=fresh();s._buff(sid,1);hp=s.st.enemies[0].hp;s._unbuff(sid,ended)
			var pm:int=Defs.BUFFS[sid].burst.pm
			check("shield removal or end "+sid+str(ended),hp-int(s.st.enemies[0].hp),pm*1000 if ended else 0)
			check("shield burst output state "+sid+str(ended),s.st.enemies[0].fx.has(Defs.BUFFS[sid].burst.st),ended)
	s=fresh();s._apply_status(s.st.enemies[0],"tremor",5,1);s._buff("granite",1);hp=s.st.enemies[0].hp;s._unbuff("granite",true)
	check("granite burst then sixth stack aftershock",hp-int(s.st.enemies[0].hp),4020000)
	check("granite tertiary aftershock actually fired",count_ash(s),1)
	s=fresh();s.tpot.granite=[5000,0,0];s._buff("granite",1);hp=s.st.enemies[0].hp;s._unbuff("granite",true)
	check("granite buff potency increases burst coefficient",hp-int(s.st.enemies[0].hp),2700000)
func test_elite_targets()->void:
	for flag in ["normal","big","elite","boss","mini","cor","tr","endless_mod"]:
		var s=fresh();var e:Dictionary=s.st.enemies[0];s.hs.boss_bp=2000
		if flag!="normal":e[flag]="fixture" if flag in ["tr","endless_mod"] else true
		var eligible:bool=flag in ["big","elite","boss","mini"]
		check("elite target classification "+flag,Sim.big(e),eligible)
		check("elite conditional damage "+flag,s._cond_bp(e,""),2000 if eligible else 0)
		check("aftershock elite applicability "+flag,ash_damage(s),2232000 if eligible else 1860000)
	var s=fresh();var e:Dictionary=s.st.enemies[0]
	e.xp=1;s._make_champion(e,str(Defs.TRAITS.keys()[0]),70)
	check("rare champion carries big marker",Sim.big(e),true)
	s.hs.boss_bp=2000;check("rare champion elite damage",s._cond_bp(e,""),2000)
	var prev:bool=Sim.champions;Sim.champions=false
	for kind in ["normal","elite","mini","boss"]:
		var found:bool=false
		for index in Defs.STAGES.size():
			var stage:Dictionary=Defs.STAGES[index]
			if kind in ["normal","elite"] and int(stage.enc)<3:continue
			if kind=="mini" and (stage.boss.is_empty() or not stage.mini):continue
			if kind=="boss" and (stage.boss.is_empty() or stage.mini):continue
			s=fresh();s.st.zone=index/Defs.DEPTHS_PER_ZONE+1;s.st.depth=index%Defs.DEPTHS_PER_ZONE+1
			s.st.wave=1 if kind in ["normal","elite"] else int(stage.enc)-1;s.st.elw=[2] if kind=="elite" else []
			s._spawn_wave();check("actual spawn wave kind "+kind,s.st.enc,kind)
			for mob:Dictionary in s.st.enemies:check("actual wave all occupants elite applicability "+kind+str(mob.t),Sim.big(mob),kind!="normal")
			found=true;break
		check("found real stage "+kind,found,true)
	Sim.champions=prev
	s=fresh();s.st.uber=str(UberData.ORDER[0]);s._uber_spawn(70)
	check("uber real encounter contains adds",s.st.enemies.size()>1,true)
	for mob:Dictionary in s.st.enemies:check("actual uber boss or add eligible "+str(mob.t),Sim.big(mob),true)
func test_dodge_mechanics()->void:
	var s=fresh()
	check("hero default dodge",DeskData.HERO_DODGE_BP,500)
	check("assassin default class dodge",Defs.CLASS_DODGE_BP.assassin,1500)
	check("actual dodge cap",Defs.CAP_DODGE_BP,4500)
	for pair in [[0,0,0,0],[4000,2000,0,4500],[9000,0,0,4500],[1000,500,0,1500]]:
		s=fresh();s.hs.dodge_bp=pair[0];s.bf.dodge_bp=pair[1]
		check("current dodge clamp "+str(pair),s.cur_dodge(),pair[3])
	for type in ["physical","fire","cold","lightning","poison","arcane"]:
		for sure in [false,true]:
			for seed_value in range(10):
				s=fresh();s.st.enemies[0].dodge=3000;s.rng=DRng.new(seed_value+714)
				var dodged:bool=DRng.new(seed_value+714).chance_bp(3000)
				check("enemy dodge before crit "+type+str(sure)+str(seed_value),direct(s,type,sure)==0,dodged)
	for key:String in DeskData.MOBS:
		s=fresh();var e:Dictionary=s._make_enemy(key,70,0)
		check("all actual mob dodge from data "+key,e.dodge,DeskData.MOBS[key].dodge_bp)
	for seed_value in range(20):
		var a=fresh();var b=fresh();a.rng=DRng.new(seed_value+714);b.rng=DRng.new(seed_value+714)
		a.hs.dodge_bp=4500;b.hs.dodge_bp=90000;a.hs.thorns=1000;b.hs.thorns=1000
		a.st.sh={"fixture":100000};a.st.shield=100000;b.st.sh={"fixture":100000};b.st.shield=100000
		var dodged:bool=DRng.new(seed_value+714).chance_bp(4500)
		var ea:Dictionary=a.st.enemies[0];var eb:Dictionary=b.st.enemies[0]
		check("hero dodge exact random threshold "+str(seed_value),a._enemy_hit(0,ea,1000,"fire",false,0,true,true),not dodged)
		check("hero dodge cannot exceed cap "+str(seed_value),b._enemy_hit(0,eb,1000,"fire",false,0,true,true),not dodged)
		if dodged:
			check("dodged hit preserves shield "+str(seed_value),a.st.shield,100000)
			check("dodged hit suppresses thorns "+str(seed_value),ea.hp,1000000000)
	s=fresh();s.st.enemies[0].dodge=10000
	check("aftershock ignores monster dodge",ash_damage(s),1860000)
	s=fresh();s.hs.thorns=1000;s.st.enemies[0].dodge=10000
	check("ordinary thorns ignores monster dodge",reflected(s),1000)
	s=fresh();s.st.enemies[0].dodge=10000;s._apply_status(s.st.enemies[0],"burn",1,1)
	var e:Dictionary=s.st.enemies[0];var hp:int=e.hp;s._tick_status(e,0)
	check("existing burning ignores monster dodge",hp-int(e.hp)>0,true)
