extends SceneTree
var checks:Array=[]
var chapter:int=0
var calculator_vectors:Array=[]
func check(label:String,actual:Variant,expected:Variant)->void:
	checks.append({"chapter":chapter,"label":label,"actual":actual,"expected":expected,"pass":actual==expected})
func enemy()->Dictionary:
	return {"hp":1000000000,"mhp":2000000000,"lvl":70,"armor":0,"mres":0,"dist":10,"lane":0,"size":4,"boss":false,"mini":false,"elite":false,"fx":{},"bf":{},"ab":[],"dodge":0,"ranged":false,"dmg":1000,"t":"fixture","cds":{},"lock":0,"ch":0,"mvp":0,"sp":10,"aspd":1000}
func fresh()->Sim:
	var s=Sim.new(Sim.new_state(38476,"knight"))
	s.st.hero.lvl=70
	s.recompute()
	for field in ["rules","am","tcd","tcs","tcc","tpot","tl","bf","bf_use","tmods","tconv"]:s.get(field).clear()
	for k:String in s.hs:
		if k.ends_with("_bp") or k in ["loh","moc","regen","mana_regen"]:s.hs[k]=0
	s.hs.hit=1000000;s.hs.max_hp=1000000000;s.hs.armor=0;s.hs.mres=0;s.hs.critdmg_bp=15000
	s.st.hero.hp=1000000000;s.st.phase="fight";s.st.enemies=[enemy()];s.st.pot_at=0;s.st.tick=1
	s.events.clear()
	return s
func direct(s:Sim,type:String="physical",sure:bool=false)->int:
	var id:String="k_hew"
	var ctx=s._ctx(id);ctx.sure=sure;ctx.lv=1
	return int(s._hero_hit(0,{"pm":1000,"lv":0,"type":type},ctx)[1])
func item(stats:Dictionary,id:int=1)->Dictionary:
	return {"id":id,"base":"fixture","ilvl":70,"rar":0,"up":0,"stats":stats}
func test_base()->void:
	chapter=1
	check("installed version",Defs.BUILD,"0.53.172")
	var expected={"knight":[205,217,230],"monk":[110,124,138],"ranger":[112,120,128],"assassin":[188,208,228],"mage":[98,116,134],"elementalist":[126,135,145]}
	for cls:String in expected:
		for i in 3:
			check(cls+" class coefficient "+str(i),Defs.class_dmg_pct(cls,[50,60,70][i]),expected[cls][i])
		for lvl in [1,50,51,60,70]:
			for primary:int in [0,20,300,1000]:
				var s=fresh();s.st.hero.cls=cls;s.st.hero.lvl=lvl
				var stats={"wdmg":1000,"dmg_flat":200,"primary_bp":2000}
				stats[Defs.CLASSES[cls].primary]=primary
				var equip={"weapon":item(stats)}
				var result=s.compute_stats(equip)
				var p:int=(DeskData.HERO_PRIMARY+primary)*12000/10000
				check(cls+" primary "+str(lvl)+" "+str(primary),result.primary,p)
				check(cls+" weapon base "+str(lvl)+" "+str(primary),result.hit,1200*(100+p)/100*Defs.class_dmg_pct(cls,lvl)/100)
func test_damage()->void:
	chapter=2
	for type:String in Defs.DMG_TYPES:
		var s=fresh();s.hs.dmg_bp=5000;s.hs["dmg_"+type+"_bp"]=5000;s.bf.dmg_all_bp=2000
		check(type+" typed additive then separate pool",s._typed(1000000,type),2400000)
		s.hs.basic_bp=3000;s.am.k_hew={"dmg":2000};s.hs.boss_bp=2000;s.hs.vs_healthy_bp=2000;s.st.enemies[0].boss=true;s.st.enemies[0].hp=s.st.enemies[0].mhp
		check(type+" direct independent pools",direct(s,type),5040000)
		check(type+" critical multiplier",direct(s,type,true),12600000)
	chapter=3
	var s=fresh();s.hs.dmg_bp=5000;s.hs.dmg_fire_bp=5000
	var baseline=direct(s,"fire");s.hs.dmg_fire_bp=7000
	check("20 percent element into +100 pool gives 10 percent",direct(s,"fire"),baseline*110/100)
	s=fresh();var before=direct(s);s.hs.basic_bp=2000
	check("20 percent empty skill pool",direct(s),before*120/100)
	chapter=4
	s=fresh();check("base critical bonus",DeskData.HERO_CRITDMG_BP,15000)
	check("default direct crit",direct(s,"physical",true),2500000)
	for crit:int in [0,1000,2000,3000,7000,10000]:
		s=fresh();s.hs.crit_bp=crit
		check("proc average critical "+str(crit),s._proc(0,1000,"physical"),1000000*(10000+mini(7000,crit)*15000/10000)/10000)
	for rate:int in [7000,10000,50000]:
		var capped=fresh();var overflow=fresh();capped.hs.crit_bp=7000;overflow.hs.crit_bp=rate
		for i in 100:check("ordinary critical cap sequence "+str(rate)+" "+str(i),direct(overflow),direct(capped))
	s=fresh();s.am.k_hew={"crit":10000};check("skill guaranteed critical bypasses normal cap",direct(s),2500000)
func test_conditions()->void:
	chapter=5
	for pct:int in [29,30,31,79,80,81,100]:
		var s=fresh();var e:Dictionary=s.st.enemies[0];e.hp=pct*100;e.mhp=10000;s.hs.vs_healthy_bp=2000;s.hs.vs_injured_bp=3000
		check("bloodline "+str(pct),s._cond_bp(e,""),2000 if pct>80 else 3000 if pct<30 else 0)
	for dist in [59,60,61]:
		var s=fresh();s.hs.vs_distant_bp=2000;s.st.enemies[0].dist=dist
		check("distance "+str(dist),s._cond_bp(s.st.enemies[0],""),2000 if dist>60 else 0)
	for sid in ["stun","frozen","stagger","chill","dazed","snare","shackle"]:
		var s=fresh();s.hs.vs_stunned_bp=3000;s.hs.vs_slowed_bp=2000;s._apply_status(s.st.enemies[0],sid,1,1)
		check("control condition "+sid,s._cond_bp(s.st.enemies[0],""),3000 if sid in ["stun","frozen","stagger"] else 2000)
	var s=fresh();s.hs.boss_bp=2000;s.hs.vs_burn_bp=2000;s.st.enemies[0].boss=true;s._apply_status(s.st.enemies[0],"burn",1,1)
	check("condition stats add",s._cond_bp(s.st.enemies[0],""),4000)
func test_timing()->void:
	chapter=6
	var s=fresh()
	for global_cdr:int in [0,2000,7000,8500]:
		for own_cdr:int in [0,1000,3000,8500]:
			s.hs.cdr_bp=global_cdr;s.hs.cd_rate_bp=100000000/(10000-global_cdr);s.am.k_banner={"cd":own_cdr}
			var base:int=Defs.ABILITIES.k_banner.cd
			var actual:float=float(s.ability_cd_total("k_banner"))*(10000.0-global_cdr)/10000.0
			var expected:float=float(base)*(10000-mini(8500,global_cdr+own_cdr))/10000.0
			check("combined cooldown within integer rounding "+str(global_cdr)+" "+str(own_cdr),absf(actual-expected)<10,true)
			var ticks:int=0
			s.st.cd={"k_banner":s.ability_cd_total("k_banner")*100}
			while s.st.cd.has("k_banner") and ticks<1000:
				s._tick_hero();ticks+=1
			check("actual cooldown ticks "+str(global_cdr)+" "+str(own_cdr),absf(ticks*100.0-expected)<=100,true)
	for mcr:int in [0,2000,7000,8500,10000]:
		s.hs.mcr_bp=mcr;s.am.k_split={"cost":2000}
		var base:int=Defs.ABILITIES.k_split.cost
		check("resource cost shared cap "+str(mcr),s.ability_cost("k_split"),base*12000/10000*(10000-mini(8500,mcr))/10000)
	check("cast order",Sim._cast_order(["k_hew","k_split","k_banner","k_aegis"]),[3,2,1,0])
	for gl in range(1,21):
		s=fresh();s.gems()[0].g={"sg":"k_hew","gl":gl,"gx":0};s.st.hero.ab.slots[0]="k_hew"
		check("GL to effective rank "+str(gl),s.ability_level("k_hew"),1+(gl-1)*9/19)
func test_reactions()->void:
	chapter=7
	for rid:String in KitData.REACTIONS:
		var precursor:String={"thermal":"burn","shatter":"chill","overload":"static"}[rid]
		var type:String={"thermal":"cold","shatter":"lightning","overload":"fire"}[rid]
		var expected_pm:int={"thermal":1300,"shatter":900,"overload":1100}[rid]
		check("reaction coefficient "+rid,KitData.REACTIONS[rid].pm,expected_pm)
		for mode in ["base","react","kind","retain","condition","retained_condition","vulnerable"]:
			var s=fresh();var e:Dictionary=s.st.enemies[0];s._apply_status(e,precursor,1,1)
			if mode=="react":s.hs.react_bp=5000
			if mode=="kind":s.hs.basic_bp=5000;s.hs.strong_bp=5000;s.hs.special_bp=5000;s.am.k_hew={"dmg":5000,"more":5000}
			if mode in ["retain","retained_condition"]:s.tl.react_keep=[{"tok":{"chance":[10000,0]}},1]
			if mode in ["condition","retained_condition"]:s.hs.vs_burn_bp=5000;s.hs.vs_slowed_bp=5000;s.hs.vs_static_bp=5000
			if mode=="vulnerable":s._apply_status(e,"vulnerable",1,1)
			var hp:int=e.hp;var ctx=s._ctx("k_hew");s._react(e,0,type,ctx)
			check(rid+" independent reaction damage "+mode,hp-int(e.hp),1000000*expected_pm/1000*(150 if mode in ["react","retained_condition"] else 130 if mode=="vulnerable" else 100)/100)
			check(rid+" consumption "+mode,e.fx.has(precursor),mode in ["retain","retained_condition"])
		var s=fresh();var e:Dictionary=s.st.enemies[0];s._apply_status(e,precursor,1,1)
		var ctx=s._ctx("k_hew");s._hero_hit(0,{"pm":0,"lv":0,"type":type},ctx)
		check(rid+" zero coefficient no reaction",ctx.hits.size(),0)
	var s=fresh();var e:Dictionary=s.st.enemies[0];var ctx=s._ctx("k_hew")
	s._hero_hit(0,{"pm":1000,"lv":0,"type":"cold","st":[["burn",10000,0,1]]},ctx)
	check("new burn cannot react same hit",ctx.hits.size(),0)
	ctx=s._ctx("k_hew");check("cold triggering thermal hit no new vulnerability",int(s._hero_hit(0,{"pm":1000,"lv":0,"type":"cold"},ctx)[1]),1000000)
	check("thermal own damage no new vulnerability",ctx.hits[0][1],1300000)
	check("next hit benefits vulnerability",direct(s),1300000)
func test_dots()->void:
	chapter=8
	var definitions={"burn":[220,0,500,4000,3],"poison":[300,11,1000,6000,8],"bleed":[400,0,1000,5000,1],"rupture":[320,12,1000,6000,5]}
	for sid:String in definitions:
		var def:Dictionary=KitData.STATUS[sid];var d:Array=definitions[sid]
		check(sid+" dot interval",def.iv,d[2]);check(sid+" dot duration",def.ms,d[3]);check(sid+" max stacks",def.max,d[4])
		for lv in [1,10,20]:
			var s=fresh();var e:Dictionary=s.st.enemies[0];s._apply_status(e,sid,1,lv)
			check(sid+" per stack level "+str(lv),e.fx[sid][2],1000000*(int(d[0])+int(d[1])*(lv-1))/1000)
			check(sid+" first tick timer",e.fx[sid][3],100)
			var hp:int=e.hp;s._tick_status(e,0)
			check(sid+" first tick on next 0.1s",hp-int(e.hp),e.fx[sid][2])
		var s=fresh();var e:Dictionary=s.st.enemies[0];s.hs.dmg_bp=2000;s.hs["dmg_"+def.type+"_bp"]=3000;s.hs.dot_bp=5000;s.bf.dmg_all_bp=2000;s._apply_status(e,sid,1,1)
		check(sid+" dot uses additive stat group",e.fx[sid][2],1000000*int(d[0])/1000*2*12000/10000)
		var saved:int=e.fx[sid][2];s.hs.hit*=2;s.hs.dot_bp=0;s.hs["dmg_"+def.type+"_bp"]=0;s.hs.boss_bp=5000;e.boss=true
		var hp:int=e.hp;s._tick_status(e,0)
		check(sid+" snapshot base live condition",hp-int(e.hp),saved*15000/10000)
		if sid!="bleed":
			s=fresh();e=s.st.enemies[0];s.hs.hit*=2;s._apply_status(e,sid,1,1);saved=e.fx[sid][2];s.hs.hit/=4;s._apply_status(e,sid,1,1)
			check(sid+" lower damage refresh keeps stronger snapshot",e.fx[sid][2],saved)
			s._apply_status(e,sid,100,1);check(sid+" stack limit enforced",e.fx[sid][1],d[4])
	var s=fresh();var e:Dictionary=s.st.enemies[0];s._apply_status(e,"bleed",1,1);e.fx.bleed[0]=3000;s._apply_status(e,"bleed",1,1)
	check("bleed carry remaining damage",e.fx.bleed[2],640000)
func test_control()->void:
	chapter=9
	for type:String in ["physical","fire","cold","lightning","poison","arcane"]:
		var s=fresh();var e:Dictionary=s.st.enemies[0]
		s._apply_status(e,"sunder",5,1);s._apply_status(e,"static",3,1);s._apply_status(e,"tremor",5,1);s._apply_status(e,"vulnerable",1,1)
		var expected:int=1000000*120/100
		if type=="lightning":expected=expected*118/100
		if type=="physical":expected=expected*120/100
		expected=expected*130/100
		check(type+" independent damage-taken states",direct(s,type),expected)
	var hard:Array=[[100,70,45,25,0],[75,45,20,0],[50,25,0]]
	var soft:Array=[[100,85,70,55,40],[85,65,45,35],[65,45,30]]
	for tier in 3:
		for sid in ["stun","frozen","snare","shackle","chill","dazed","stagger"]:
			var s=fresh();var e:Dictionary=s.st.enemies[0];e.boss=tier==2;e.elite=tier==1
			var curve:Array=soft[tier] if sid in ["chill","dazed","stagger"] else hard[tier]
			for i in range(curve.size()+2):
				e.fx.erase(sid);s._apply_status(e,sid,1,1)
				var expected:int=int(KitData.STATUS[sid].ms)*int(curve[mini(i,curve.size()-1)])/100
				check(sid+" tier "+str(tier)+" sequence "+str(i),int(e.fx[sid][0]) if e.fx.has(sid) else 0,expected)
			check(sid+" reset timer",e.ten_t,120)
	var s=fresh();var e:Dictionary=s._make_enemy(str(Defs.MOBS.keys()[0]),70,0);s.st.enemies=[e];e.boss=true
	s._apply_status(e,"stun",1,1);s._apply_status(e,"chill",1,1)
	check("separate hard control counter",e.ten,1);check("separate soft control counter",e.ts,1)
	s._apply_status(e,"stagger",1,1);check("stagger uses soft counter",e.ts,2);check("stagger leaves hard counter",e.ten,1)
	e.ch=1000000;e.lock=1000000
	for i in 119:s._enemy_turn()
	check("tenacity retained before 12 seconds",e.has("ten")&&e.has("ts"),true)
	s._enemy_turn();check("both tenacity counters reset at 12 seconds",e.has("ten")||e.has("ts")||e.has("ten_t"),false)
	s._apply_status(e,"stun",1,1);check("boss first stun restored",e.fx.stun[0],int(KitData.STATUS.stun.ms)/2)
func test_thorns()->void:
	chapter=10
	var s=fresh();s.st.hero.equip={"weapon":item({"str":300,"thorns":1000,"armor":1000,"armor_thorns_bp":1000,"thorns_bp":2000,"dmg_bp":2000,"dmg_physical_bp":3000})}
	var result=s.compute_stats();var base:int=1000*(100+int(result.primary))/100*Defs.class_dmg_pct("knight",70)/100+int(result.armor)*1000/10000
	check("thorns primary only on flat portion then additive pool",result.thorns,base*17000/10000)
	s=fresh();s.hs.thorns=1000;s.bf.thorns_bp=2000
	check("temporary thorns buff separately multiplies",s.cur_thorns(),1200)
func test_defense()->void:
	chapter=11
	for lvl in [1,10,35,70,100]:
		for defense:int in [0,100,3500,7000,100000000]:
			check("defense formula "+str(lvl)+" "+str(defense),Defs.armor_reduction_bp(defense,lvl),defense*10000/(defense+50*lvl))
	for type:String in Defs.DMG_TYPES:
		var s=fresh();s.hs.armor=3500;s.hs.mres=3500;s.hs["res_"+type+"_bp"]=2000;s.hs.dr_bp=2500
		check(type+" defense layers",s._hero_take(1000000,type,70),300000)
		s=fresh();s.hs["res_"+type+"_bp"]=10000
		check(type+" resistance leaves minimum damage",s._hero_take(1000000,type,70),1)
	for dr in [8500,9000,20000]:
		var s=fresh();s.hs.dr_bp=dr;check("general reduction cap "+str(dr),s._hero_take(1000000,"physical",70),150000)
	var s=fresh();s.hs.armor=3500;s.st.sh={"fixture":1000};s.st.shield=1000
	check("shield after reduction no life damage",s._hero_take(1000,"physical",70),0);check("shield absorbs reduced damage",s.st.shield,500)
	for diff in 3:
		for zone in range(1,11):check("physical infusion zone "+str(zone)+" diff "+str(diff),Defs.infusion(zone,1,diff)[1],0 if diff==0&&zone<6 else [10,20,30][diff])
	check("blood moon zone 9 poison",Defs.infusion(9,7,2),["poison",30]);check("blood moon zone 10 arcane",Defs.infusion(10,7,2),["arcane",30])
	s=fresh();s.st.hero.hp=1000;s.st.potions=3;s.st.pot_at=95
	check("fatal hit before potion",s._hero_take(1000,"physical",70),1000);check("potion cannot revive",s.st.potions,3)
func test_healing()->void:
	chapter=12
	var potion_rows=[[1,25,3000],[5,75,3000],[15,150,3500],[25,300,3500],[35,600,4000],[45,1000,4000],[55,1500,4500],[65,2000,4500]]
	for tier in 8:
		check("potion unlock "+str(tier),Defs.POTIONS[tier][0],potion_rows[tier][0]);check("potion instant "+str(tier),Defs.POTIONS[tier][2],potion_rows[tier][1]);check("potion hot percent "+str(tier),Defs.POTIONS[tier][3],potion_rows[tier][2])
		for k in [0,2000]:
			var s=fresh();s.hs.max_hp=1000000;s.st.hero.hp=1;s.st.pot_tier=tier;s.hs.potheal_bp=k;s.hs.heal_bp=3000;s.hs.potcd_bp=5000
			s._use_potion();var instant:int=int(potion_rows[tier][1])*(10000+k)/10000*13000/10000
			check("potion instant healing "+str(tier)+" "+str(k),s.st.hero.hp,1+instant)
			check("potion cooldown cap gives 2.5 seconds "+str(tier),s.st.pot_cd,25)
			check("potion hot ticks three "+str(tier),s.st.pot_hot,3)
			var per:int=1000000*int(potion_rows[tier][2])/10000*(10000+k)/10000/3
			for i in 9:s._tick_hero()
			check("no continuous potion before one second "+str(tier),s.st.hero.hp,1+instant)
			s._tick_hero();check("first potion hot at one second "+str(tier),s.st.hero.hp,1+instant+per*13000/10000)
			for i in 20:s._tick_hero()
			check("all potion hot arrived after three seconds "+str(tier),s.st.hero.hp,1+instant+3*(per*13000/10000))
	for hp in [49,50,51]:
		var s=fresh();s.hs.max_hp=100;s.st.hero.hp=hp;s.st.pot_at=50;s._potion_auto()
		check("strict potion threshold "+str(hp),s.st.potions,2 if hp<50 else 3)
	var overwrite=fresh();overwrite.hs.max_hp=1000000;overwrite.st.hero.hp=1;overwrite.hs.potcd_bp=5000
	overwrite._use_potion()
	for i in 25:overwrite._tick_hero()
	check("two hot payments before 2.5 second reuse",overwrite.st.hero.hp,200026)
	overwrite._use_potion()
	for i in 5:overwrite._tick_hero()
	check("reused potion replaces pending third heal",overwrite.st.hero.hp,200051)
	for i in 25:overwrite._tick_hero()
	check("replacement potion delivers own three payments",overwrite.st.hero.hp,500051)
	var s=fresh();s.st.hero.hp=0;s._heal(10000);check("healing does not revive",s.st.hero.hp,0)
	s=fresh();s.st.hero.hp=s.hs.max_hp-1;s._heal(10000);check("healing capped to missing life",s.st.hero.hp,s.hs.max_hp)
	s=fresh();s.st.hero.lvl=70;s.st.gold=0;s.st.mats.bloodroot=10000
	check("potion upgrade no gold gate",s.potion_up_error(),"");check("potion upgrade executed",s._intent_do({"a":"potion_up"}),"")
	check("potion upgrade consumes herbs",s.st.mats.bloodroot,9994);check("potion upgrade preserves gold",s.st.gold,0)
func test_caps()->void:
	chapter=13
	var caps={"crit_bp":7000,"dodge_bp":4500,"cdr_bp":8500,"mcr_bp":8500,"bigdr_bp":4000,"potcd_bp":5000,"revive_bp":6000,"critres_bp":10000,"res_fire_bp":10000}
	for key:String in caps:
		var s=fresh();var stats={};stats[key]=100000;s.st.hero.equip={"weapon":item(stats)}
		check("stat cap "+key,s.compute_stats()[key],caps[key])
	check("item enhancement cap",Defs.MAX_UPGRADE,12);check("pet stars cap",Defs.PET_MAX_STARS,5)
func test_calculator()->void:
	chapter=3
	for base in [1000,1000000]:
		for lvl in [1,70]:
			for defense in [0,100,3500,7000]:
				for bonus in [0,2000,7000]:
					for vulnerable in [false,true]:
						var s=fresh();s.st.hero.lvl=lvl;s.hs.hit=base;s.hs.dmg_bp=5000;s.hs.dmg_physical_bp=bonus;s.bf.dmg_all_bp=2000;s.hs.boss_bp=4000;s.hs.basic_bp=3000
						var e:Dictionary=s.st.enemies[0];e.boss=true;e.armor=defense
						if vulnerable:s._apply_status(e,"vulnerable",1,1)
						var ctx=s._ctx("k_hew");var normal:int=s._hero_hit(0,{"pm":2000,"lv":0},ctx)[1]
						ctx=s._ctx("k_hew");ctx.sure=true;var critical:int=s._hero_hit(0,{"pm":2000,"lv":0},ctx)[1]
						var defense_bp:int=defense*10000/(defense+50*lvl)
						var approx:float=float(base)*2*(1.5+float(bonus)/10000)*1.2*1.4*1.3*(1.3 if vulnerable else 1.0)*(10000-defense_bp)/10000.0
						check("calculator normal agrees within rounding "+str(calculator_vectors.size()),absf(normal-approx)<=maxf(5,approx*0.001),true)
						check("calculator critical agrees within rounding "+str(calculator_vectors.size()),absf(critical-approx*2.5)<=maxf(12,approx*2.5*0.001),true)
						calculator_vectors.append({"base":base,"coeff":200,"ordinary":50,"element":float(bonus)/100,"all":20,"condition":40,"kind":30,"crit":20,"critbonus":150,"defense":defense,"level":lvl,"vulnerable":vulnerable,"normal":normal,"critical":critical,"expected":normal*0.8+critical*0.2,"approximate":approx*1.3})
func _initialize()->void:
	Sim.det_hits=true
	var tables={"skills":SkillData.SKILLS,"supports":SkillData.SUPPORTS,"talents":KitData.TALENTS,"statuses":KitData.STATUS,"buffs":KitData.BUFFS,"reactions":KitData.REACTIONS,"classKit":KitData.CLASS_KIT,"uniques":WikiData.UNIQUES,"mythics":KonData.ITEMS,"primals":DivineData.WEAPON,"minions":MinionData.MINIONS,"blessings":BlessData.BLESSINGS}
	var tf=FileAccess.open("res://runtime-tables.json",FileAccess.WRITE);tf.store_string(JSON.stringify(tables));tf.close()
	test_derived_effects();test_thorns_paths();test_base();test_damage();test_conditions();test_timing();test_reactions();test_dots();test_control();test_thorns();test_defense();test_healing();test_caps();test_calculator()
	export_monster_atlas()
	var passed:int=0;var failed:Array=[]
	for c:Dictionary in checks:
		if c.pass:passed+=1
		else:failed.append(c)
	var result={"gameVersion":Defs.BUILD,"total":checks.size(),"passed":passed,"failures":failed,"checks":checks,"calculatorVectors":calculator_vectors,"scope":"Original game functions in isolated fixtures; no natural gameplay clear claimed."}
	var f=FileAccess.open("res://combat-actual.json",FileAccess.WRITE);f.store_string(JSON.stringify(result));f.close()
	print(JSON.stringify({"total":checks.size(),"passed":passed,"failures":failed.slice(0,15)}));quit(0 if failed.is_empty() else 1)

func reflected(s:Sim,direct_hit:bool=true)->int:
	var e:Dictionary=s.st.enemies[0];var hp:int=e.hp
	s._enemy_hit(0,e,1000,"physical",false,0,direct_hit,false)
	return hp-int(e.hp)
func stat_proc(s:Sim,key:String="thorns",share:int=10000)->int:
	var e:Dictionary=s.st.enemies[0];var hp:int=e.hp
	s._rdo(["dmg_stat",key,share,"physical","near",40],{"lv":1,"src":"fixture","from":"fixture"},"",{"e":e})
	return hp-int(e.hp)
func test_thorns_paths()->void:
	chapter=10
	var s=fresh();s.hs.thorns=1000
	check("ordinary thorns fixed physical value",reflected(s),1000)
	s=fresh();s.hs.thorns=1000
	for key in ["vs_healthy_bp","vs_injured_bp","vs_distant_bp","boss_bp","vuln_bp","vs_bleed_bp","vs_poison_bp","vs_burn_bp","vs_static_bp","vs_stunned_bp","vs_slowed_bp","basic_bp","strong_bp","special_bp","melee_bp","aoe_bp","minion_bp","dmg_bp","dmg_physical_bp"]:s.hs[key]=90000
	s.bf.dmg_all_bp=90000;s.bf.dmg_bp=90000;s.bf.dmg_physical_bp=90000;s.hs.crit_bp=7000
	s.st.enemies[0].boss=true;s.st.enemies[0].hp=s.st.enemies[0].mhp
	for sid in ["bleed","poison","burn","static","stun","chill","sunder","tremor"]:s._apply_status(s.st.enemies[0],sid,3,1)
	check("ordinary thorns ignores conditional categories typed buffs and amps",reflected(s),1000)
	s._apply_status(s.st.enemies[0],"vulnerable",1,1)
	check("actual vulnerable amplifies ordinary thorns",reflected(s),1300)
	for pct:int in [29,30,80,81,100]:
		s=fresh();s.hs.thorns=1000;s.hs.vs_healthy_bp=90000;s.hs.vs_injured_bp=90000;s.st.enemies[0].hp=pct*100;s.st.enemies[0].mhp=10000
		check("thorns health condition ignored "+str(pct),reflected(s),1000)
	s=fresh();s.hs.thorns=1000;s.bf.thorns_bp=2000
	check("temporary thorns multiplier on actual reflect",reflected(s),1200)
	s=fresh();s.hs.thorns=1000;s.st.enemies[0].armor=3500
	check("thorns uses physical armor",reflected(s),500)
	s=fresh();s.hs.thorns=1000;s.st.enemies[0].mres=10000000
	check("thorns ignores magic resistance",reflected(s),1000)
	s=fresh();s.hs.thorns=1000;s.st.enemies[0].bf.immune=[1000,1]
	check("immune target takes no thorns",reflected(s),0)
	s=fresh();s.hs.thorns=1000
	check("nondirect hit does not reflect",reflected(s,false),0)
	s=fresh();s.hs.thorns=1000;s.bf.invuln=1
	check("invulnerability suppresses reflect",reflected(s),0)
	s=fresh();s.hs.thorns=1000;s.hs.dodge_bp=10000
	check("successful dodge suppresses reflect",reflected(s),0)
	s=fresh();s.hs.thorns=1000;s.st.sh={"fixture":100000};s.st.shield=100000
	var hp:int=s.st.hero.hp
	check("fully shielded direct hit still reflects",reflected(s),1000)
	check("shield test lost no life",s.st.hero.hp,hp)
	var a=fresh();var b=fresh();a.hs.thorns=1000;b.hs.thorns=1000
	a.hs.crit_bp=7000;b.hs.crit_bp=90000;a.tl.thorn_crit=[{},1];b.tl.thorn_crit=[{},1]
	var crits:int=0
	for i in 120:
		var damage:int=reflected(a);check("thorns 70 percent cap sequence "+str(i),reflected(b),damage)
		check("thorns only normal or crit "+str(i),damage in [1000,2500],true)
		if damage==2500:crits+=1
	check("explicit thorns critical support actually crits",crits>0 and crits<120,true)
	for enabled in [false,true]:
		s=fresh();s.hs.thorns=1000;s.hs.crit_bp=7000;s.hs.critdmg_bp=90000;s.hs.dmg_bp=90000;s.hs.dmg_physical_bp=90000;s.hs.boss_bp=90000;s.bf.dmg_all_bp=90000;s.st.enemies[0].boss=true
		if enabled:s.tl.thorn_crit=[{},1]
		for i in 10:check("periodic thorns no repeated typed or crit "+str(enabled)+str(i),stat_proc(s),1000)
		s._apply_status(s.st.enemies[0],"vulnerable",1,1)
		check("periodic thorns actual vulnerability "+str(enabled),stat_proc(s),1300)
	s=fresh();s.hs.thorns=1000;s.tl.thorn_splash=[{},1];s.st.enemies.append(enemy());s.hs.aoe_bp=90000
	var other_hp:int=s.st.enemies[1].hp
	check("splash original target",reflected(s),1000)
	check("splash does not gain area bonus",other_hp-int(s.st.enemies[1].hp),1000)
	for mode in ["baseline","conditions","kind","typed","all","vulnerable"]:
		s=fresh();s.hs.max_hp=1000000;s.hs.crit_bp=2000;s.hs.critdmg_bp=15000
		if mode=="conditions":s.hs.boss_bp=90000;s.hs.vs_healthy_bp=90000;s.st.enemies[0].boss=true;s.st.enemies[0].hp=s.st.enemies[0].mhp
		if mode=="kind":s.hs.aoe_bp=90000;s.hs.basic_bp=90000;s.hs.strong_bp=90000;s.hs.special_bp=90000
		if mode=="typed":s.hs.dmg_physical_bp=5000;s.hs.dmg_bp=5000
		if mode=="all":s.bf.dmg_all_bp=2000
		if mode=="vulnerable":s._apply_status(s.st.enemies[0],"vulnerable",1,1)
		check("colossus damage path "+mode,stat_proc(s,"max_hp",5000),1300000 if mode=="typed" else 780000 if mode=="all" else 845000 if mode=="vulnerable" else 650000)
	for sid in ["bleed","poison","burn","static","vulnerable","stun","frozen","stagger","chill","dazed","snare","shackle"]:
		s=fresh()
		for key in ["vs_bleed_bp","vs_poison_bp","vs_burn_bp","vs_static_bp","vuln_bp","vs_stunned_bp","vs_slowed_bp"]:s.hs[key]=2000
		s._apply_status(s.st.enemies[0],sid,1,1)
		check("individual condition classification "+sid,s._cond_bp(s.st.enemies[0],""),2000)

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

func monster_panel(s:Sim,e:Dictionary)->Dictionary:
	var o:Dictionary={}
	for k:String in ["lvl","hp","mhp","dmg","dmin","dmax","xp","armor","mres","aspd","mvp","crit","critdmg","dodge","size","sp","boss","mini","elite","big","cor","ab"]:o[k]=e.get(k,false if k in ["boss","mini","elite","big","cor"] else 0)
	o["eliteDamage"]=Sim.big(e)
	o["infusion"]=Defs.infusion(int(s.st.zone),int(s.st.depth),s.difficulty())
	return o
func monster_pack_positions(entries:Array)->Array:
	var rows:Dictionary={};var out:Array=[]
	for entry:Array in entries:
		var row:int=int(entry[2])
		if not rows.has(row):rows[row]=[]
		for i in int(entry[1]):rows[row].append(str(entry[0]))
	var keys:Array=rows.keys();keys.sort();var idx:int=0
	for row:int in keys:
		for mob:String in rows[row]:out.append({"mob":mob,"row":row,"index":idx});idx+=1
	return out
func export_monster_atlas()->void:
	chapter=14
	var atlas:Dictionary={"gameVersion":Defs.BUILD,"encounters":[],"endless":[],"uber":[],"mobs":DeskData.MOBS,"abilities":DeskData.EABIL,"enemyStatuses":DeskData.ESTATUS,"traits":Defs.TRAITS,"rules":{}}
	var rules:Dictionary=atlas.rules
	rules["difficulty"]=Defs.DIFFICULTIES;rules["waveDrops"]=Defs.DROPS;rules["champChance"]=Defs.CHAMP_BP
	rules["eliteHP"]=Defs.ELITE_HP_MULT;rules["eliteDamage"]=Defs.ELITE_DMG_PCT;rules["rareHP"]=Defs.CHAMP_HP_PCT;rules["rareDamage"]=Defs.CHAMP_DMG_PCT;rules["rareXP"]=Defs.CHAMP_XP_MULT
	rules["corruptStats"]=Defs.CORRUPT_STAT_PCT;rules["corruptMarkedHP"]=Defs.CORRUPT_CHAMP_HP_PCT;rules["tenacity"]=Defs.TENACITY_PCT;rules["softTenacity"]=Defs.TENACITY_SOFT_PCT;rules["tickMs"]=Defs.TICK_MS
	rules["materialDrops"]=Defs.MAT_DROPS;rules["materialMultipliers"]=Defs.MAT_DROP_MULT;rules["uber"]=UberData.BOSSES
	atlas["waveRewards"]=[]
	for diff in 3:
		var s:Sim=Sim.new(Sim.new_state(89371,"knight"));s.st.diff=diff
		for stage_index in Defs.STAGES.size():
			var zone:int=stage_index/7+1;var depth:int=stage_index%7+1;var stage:Dictionary=Defs.STAGES[stage_index]
			s.st.zone=zone;s.st.depth=depth;s.st.endless=0;s.st.cor=0
			var levels:Array=Defs.enemy_levels(zone,depth,diff);var groups:Dictionary={};var pools:Array=stage.pool
			for kind:String in ["normal","elite","mini","boss"]:
				var drop:Dictionary=Defs.DROPS[kind];var df:Dictionary=Defs.DIFFICULTIES[diff];var values:Array=[]
				for edge:int in [0,1]:
					var lvl:int=int(levels[edge]) if kind=="normal" else int(levels[1])
					values.append(Defs.round_div(int(drop.gold_mult)*lvl*(800 if edge==0 else 1200)*(10000+int(df.gold_bp)*int(stage.lvl[0])),10000000)*int(df.gold_pct)/100)
				var endless_values:Array=[]
				for edge:int in [0,1]:endless_values.append(Defs.round_div(int(drop.gold_mult)*70*(800 if edge==0 else 1200)*(10000+int(df.gold_bp)*int(stage.lvl[0])),10000000)*int(df.gold_pct)/100*EndlessData.GOLD_MULT_PCT/100)
				atlas.waveRewards.append({"diff":diff,"zone":zone,"depth":depth,"kind":kind,"chance":drop.gold_bp,"min":maxi(1,int(values[0])),"max":maxi(1,int(values[1])),"endlessMin":maxi(1,int(endless_values[0])),"endlessMax":maxi(1,int(endless_values[1]))})
			var marked_candidates:Array=[]
			if stage.boss.is_empty():
				s.st.cor=1
				for pack:Array in pools:
					var strongest:Dictionary={}
					for pos:Dictionary in monster_pack_positions(pack[1]):
						var candidate:Dictionary=s._make_enemy(pos.mob,int(levels[1]),int(pos.index),int(pos.row),true,0)
						if strongest.is_empty() or int(candidate.mhp)>int(strongest.mhp):strongest=candidate
					if not strongest.is_empty() and strongest.t not in marked_candidates:marked_candidates.append(strongest.t)
				s.st.cor=0
			for pack_index in pools.size()+1:
				var last:bool=pack_index==pools.size()
				var entries:Array=stage.boss if last else pools[pack_index][1]
				var positions:Array=monster_pack_positions(entries)
				for pos:Dictionary in positions:
					var key:String=pos.mob+("|last" if last else "|pool")
					if not groups.has(key):groups[key]={"mob":pos.mob,"last":last,"positions":[],"packs":[]}
					groups[key].positions.append(pos)
				for entry:Array in entries:
					var key:String=str(entry[0])+("|last" if last else "|pool")
					groups[key].packs.append({"pack":pack_index,"weight":0 if last else int(pools[pack_index][0]),"count":int(entry[1]),"row":int(entry[2])})
			for group:Dictionary in groups.values():
				var mob:String=group.mob;var lead:int=int(Defs.MOBS[mob].lead) if group.last else 0
				var record:Dictionary={"mob":mob,"diff":diff,"zone":zone,"depth":depth,"last":group.last,"waveKind":("mini" if stage.mini else "boss") if group.last else "normal","eliteChance":int(stage.elite_bp),"rareChance":Defs.champ_bp(int(levels[1]),diff),"levels":levels,"waves":stage.enc,"packs":group.packs,"variants":[]}
				for cor in [0,1]:
					for grade:String in ["normal","elite","swift","brutal","ironhide","leeching","enraged","warded"]:
						if group.last and grade!="normal":continue
						if grade not in ["normal","elite"] and int(levels[1])<int(Defs.TRAITS[grade].from):continue
						var lvls:Array=[int(levels[1])] if group.last or grade=="elite" else range(int(levels[0]),int(levels[1])+1)
						for origin_level:int in lvls:
							s.st.cor=cor;var first:Dictionary={};var all_ab:Array=[]
							for pos:Dictionary in group.positions:
								var e:Dictionary=s._make_enemy(mob,origin_level,int(pos.index),int(pos.row),grade=="elite",lead)
								e.big=group.last or grade=="elite"
								if grade not in ["normal","elite"]:s._make_champion(e,grade,int(levels[1]))
								if first.is_empty():first=e
								for aid:String in e.ab:
									if aid not in all_ab:all_ab.append(aid)
							first.ab=all_ab
							var panel:Dictionary=monster_panel(s,first);panel["grade"]=grade;panel["originLevel"]=origin_level;panel["cor"]=cor>0
							record.variants.append(panel)
							check("monster actual HP positive "+mob+str(diff)+str(stage_index)+grade+str(cor)+str(origin_level),int(first.mhp)>0,true)
				if mob in marked_candidates:
					for variant:Dictionary in record.variants.duplicate():
						if variant.cor and variant.grade=="elite":
							var marked:Dictionary=variant.duplicate(true);marked["marked"]=true;marked.grade="corrupt_final";marked.hp=int(marked.hp)*Defs.CORRUPT_CHAMP_HP_PCT/100;marked.mhp=marked.hp;marked.size=int(marked.size)*12/10;record.variants.append(marked)
				atlas.encounters.append(record)
	# Every endless layer uses its own actual rotating stage, map-wide traits, and final-zone stat baseline.
	for layer in range(1,EndlessData.MAX+1):
		var s:Sim=Sim.new(Sim.new_state(89371,"knight"));s._endless_set(layer)
		var stage:Dictionary=Defs.stage(int(s.st.zone),int(s.st.depth));var packs:Array=stage.pool.duplicate();packs.append([0,stage.boss]);var groups:Dictionary={}
		for pi in packs.size():
			var last:bool=pi==packs.size()-1
			for pos:Dictionary in monster_pack_positions(packs[pi][1]):
				var key:String=pos.mob+("|last" if last else "|pool")
				if not groups.has(key):groups[key]={"mob":pos.mob,"last":last,"positions":[]}
				groups[key].positions.append(pos)
		var out:Dictionary={"layer":layer,"zone":s.st.zone,"depth":s.st.depth,"mods":s.endless_mods(),"hpPct":EndlessData.hp_pct(layer),"dmgPct":EndlessData.dmg_pct(layer),"enemies":[]}
		for group:Dictionary in groups.values():
			for elite in [false,true]:
				if group.last and elite:continue
				var lead:int=int(Defs.MOBS[group.mob].lead) if group.last else 0;var pos:Dictionary=group.positions[0]
				var e:Dictionary=s._make_enemy(group.mob,70,int(pos.index),int(pos.row),elite,lead);e.big=group.last or elite
				var all_ab:Array=[]
				for p:Dictionary in group.positions:
					var other:Dictionary=s._make_enemy(group.mob,70,int(p.index),int(p.row),elite,lead)
					for aid:String in other.ab:
						if aid not in all_ab:all_ab.append(aid)
				e.ab=all_ab
				var panel:Dictionary=monster_panel(s,e);panel["mob"]=group.mob;panel["last"]=group.last;out.enemies.append(panel)
		atlas.endless.append(out)
		if layer in [1,50,150,300,700,1400,2000]:check("endless layer exported "+str(layer),not out.enemies.is_empty(),true)
	for uid:String in UberData.ORDER:
		var s:Sim=Sim.new(Sim.new_state(89371,"knight"));var u:Dictionary=UberData.BOSSES[uid];s.st.uber=uid;s.st.zone=u.at[0];s.st.depth=u.at[1];s.st.diff=u.at[2];s._uber_spawn(70)
		var enemies:Array=[]
		for e:Dictionary in s.st.enemies:
			var o:Dictionary=monster_panel(s,e);o["mob"]=e.t;o["group"]=e.get("ug",-1);enemies.append(o)
		atlas.uber.append({"id":uid,"enemies":enemies})
	validate_monster_spawn_panels(atlas)
	var file=FileAccess.open("res://monster-atlas.json",FileAccess.WRITE);file.store_string(JSON.stringify(atlas));file.close()
	check("all monster tables present",atlas.mobs.size(),58)
	check("all 2000 endless layers present",atlas.endless.size(),2000)

func validate_monster_spawn_panels(atlas:Dictionary)->void:
	chapter=15
	var old_champions:bool=Sim.champions;var old_forced:String=Sim.force_trait
	var index:Dictionary={};var rewards:Dictionary={}
	for r:Dictionary in atlas.encounters:index[str(r.diff)+"/"+str(r.zone)+"/"+str(r.depth)+"/"+r.mob+"/"+str(r.last)]=r
	for r:Dictionary in atlas.waveRewards:rewards[str(r.diff)+"/"+str(r.zone)+"/"+str(r.depth)+"/"+r.kind]=r
	for diff in 3:
		for si in 70:
			var zone:int=si/7+1;var depth:int=si%7+1;var stage:Dictionary=Defs.STAGES[si]
			for mode:String in ["normal","elite","swift","ironhide","corrupt","final"]:
				if mode in ["swift","ironhide"] and int(Defs.enemy_levels(zone,depth,diff)[1])<int(Defs.TRAITS[mode].from):continue
				Sim.champions=false;Sim.force_trait=mode if mode in ["swift","ironhide"] else ""
				var s:Sim=Sim.new(Sim.new_state(73117+si*13+diff*997+mode.length(),"knight"));s.st.diff=diff;s.st.zone=zone;s.st.depth=depth;s.st.phase="fight";s.st.wave=int(stage.enc)-1 if mode=="final" else 1;s.st.elw=[2] if mode=="elite" else [];s.st.cor=1 if mode in ["corrupt","final"] else 0
				s.hs.gf_bp=0;s._spawn_wave()
				var last:bool=mode=="final" and not stage.boss.is_empty()
				for e:Dictionary in s.st.enemies:
					var key:String=str(diff)+"/"+str(zone)+"/"+str(depth)+"/"+str(e.t)+"/"+str(last)
					var r:Dictionary=index[key];var grade:String=str(e.get("tr","elite" if e.elite else "normal"))
					if e.get("cb",false) and stage.boss.is_empty():grade="corrupt_final"
					var match_panel:bool=false
					for v:Dictionary in r.variants:
						if v.grade!=grade or v.cor!=(s.st.cor>0) or v.lvl!=e.lvl:continue
						var same:bool=true
						for field:String in ["mhp","dmg","dmin","dmax","xp","armor","mres","aspd","mvp","crit","critdmg","dodge","size","boss","mini","elite","big"]:
							if v[field]!=e[field]:same=false
						for aid:String in e.ab:
							if aid not in v.ab:same=false
						if same:match_panel=true;break
					check("actual spawn matches exported panel "+key+"/"+mode,match_panel,true)
				# Run the original wave-reward function, with personal gold bonuses at zero.
				s.events.clear();s._wave_loot(0)
				var reward:Dictionary=rewards[str(diff)+"/"+str(zone)+"/"+str(depth)+"/"+str(s.st.enc)]
				for event:Dictionary in s.events:
					if event.e=="gold":check("actual wave gold within exported range "+str(diff)+"/"+str(si)+"/"+mode,int(event.n)>=int(reward.min) and int(event.n)<=int(reward.max),true)
	Sim.champions=old_champions;Sim.force_trait=old_forced
