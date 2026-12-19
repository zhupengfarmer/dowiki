extends SceneTree
var checks:Array=[]
func check(label:String,actual:Variant,expected:Variant)->void:
	checks.append({"label":label,"actual":actual,"expected":expected,"pass":actual==expected})
func _initialize()->void:
	check("build",Defs.BUILD,"0.53.180")
	check("hit cap 30s",Defs.HITCAP_ICD_MS,30000)
	check("Small Taz stack",ForgeData.SMALL_TAZ_MAX,9999999)
	check("equipment pet stat baseline",Defs.ITEM_STATS.minion_bp[0],240)
	check("Wrath 200ms",Defs.BUFFS.aura_ember.pulse.iv,200)
	check("Torment 200ms",Defs.BUFFS.aura_torment.pulse.iv,200)
	check("Winter Veil 10s",KitData.TALENTS.as_blightfrost_6.rules[0].icd,100000)
	check("Deepwinter 10s",KitData.TALENTS.as_blightfrost_7.rules[0].icd,100000)
	var pet_stars:Array=[]
	for star:int in range(1,6):
		pet_stars.append(Sim.pet_def("stone_golem",star))
	check("golem five-star barrier",pet_stars[4].tok.shield[0],1400)
	check("golem five-star interval",pet_stars[4].tok.cooldown[0],249960)
	var sim=Sim.new(Sim.new_state(1729,"knight"))
	sim.hs.max_hp=100000
	sim.st.hero.hp=1000
	sim.hs.heal_bp=0
	sim._rdo(["heal_dmg",1000,500],{"lv":1},"",{"dmg":1000000})
	check("leech raw heal capped",sim.st.hero.hp,1500)
	sim.hs.heal_bp=10000
	sim._rdo(["heal_dmg",1000,500],{"lv":1},"",{"dmg":1000000})
	check("healing modifier after cap",sim.st.hero.hp,2500)
	check("foreign weapon elemental pool",Items.craft_dmg_types({"cls":"mage"},"knight").has("cold"),true)
	var item={"slot":"weapon","stats":{"minion_bp":10000}}
	var cube={"cube":{"s":[{"k":"minion_bp","v":10000}]}}
	Items.minion_nerf_walk([item,cube])
	check("existing gear scaled",item.stats.minion_bp,8000)
	check("existing cube scaled",cube.cube.s[0].v,8000)
	var s=Sim.new(Sim.new_state(1730,"doomcaller"))
	s.st.hero.lvl=70
	s.recompute()
	s.st.buffs.aura_blood=[0,1,20]
	check("Penance 1% without Zeal",s._penance_leech_bp(),100)
	s.st.buffs.glow=[0,5,1]
	check("Penance 3% with 5 Zeal",s._penance_leech_bp(),300)
	var damage:Array=[]
	for n:int in range(1,4001):
		var v:float=115.0*pow(1.012,float(mini(n,300)-1))
		if n>300:v*=pow(1.002,float(n-300))
		damage.append({"layer":n,"old":int(round(v)),"current":EndlessData.dmg_pct(n),"cap":EndlessData.dmg_cap_pct(n)})
	check("Endless first",damage[0].current,104)
	check("Endless 2000",damage[1999].current,3380)
	var failed=checks.filter(func(r):return not r.pass)
	FileAccess.open(OS.get_cmdline_user_args()[0],FileAccess.WRITE).store_string(JSON.stringify({"pass":failed.is_empty(),"checks":checks,"golem":pet_stars,"endlessDamage":damage}))
	quit(0 if failed.is_empty() else 1)
