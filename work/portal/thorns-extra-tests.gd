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
