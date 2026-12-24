extends SceneTree
const cls="elementalist"
var cfg={}

# Each row encodes left, middle and right ranks. Last value is the special index.
const BOARDS={
	"conqueror":["323 010 223 000 320 010 021",2],
	"titan_ironhide":["120 013 020 300 120",2],
	"conqueror_warcaller":["320 300 003 011 020",1],
	"huntress_deadeye":["320 300 002 003 020",1],
	"sage_runebinder":["003 003 120 310 002",0],
	"artificer_tinker":["023 300 300 010 003",0]
}

func allocate(s,boards):
	for slot in boards.size():
		var board=boards[slot]
		var err=s.set_star_slot(slot,board)
		assert(err=="",str([board,err]))
		var rows=BOARDS[board][0].split(" ")
		for row in rows.size():
			for col in 3:
				var id="st_%s_%d_%d"%[board,row,col]
				for rank in int(rows[row][col]):
					assert(s.skill_error(id)=="",str([id,s.skill_error(id)]))
					s.st.hero.sk[id]=rank+1
		var special="sp_%s_%d"%[board,BOARDS[board][1]]
		assert(s.skill_error(special)=="",special)
		s.st.hero.sk[special]=1
	assert(s.skill_points_free()==0)

func fresh(n:int,seednum:int,sid:String):
	var s=Sim.new(Sim.new_state(seednum,cls))
	var h=s.st.hero
	h.lvl=70
	h.equip={}
	h.sk={}
	h.stars=["","","",""]
	if cfg.has("boards"):allocate(s,cfg.boards)
	h.asc=cfg.asc
	h.an=[]
	for num in cfg.nodes:
		var id="as_"+h.asc+"_"+str(int(num))
		assert(s.asc_node_error(id)=="")
		h.an.append(id)
	h.pg=cfg.pg
	h.plvl=s.paragon_points_spent()
	var elem=Defs.ABILITIES[sid].type
	var rows=cfg.rows
	var sec=cfg.sec
	var keys={"h":"hp","p":"hp_bp","m":"main","e":"edmg" if elem!="physical" else "dmg_bp","c":"critdmg_bp","v":"vs_healthy_bp","d":"cdr_bp","s":"minion_bp","r":"dr_bp","t":"heal_bp","b":"bigdr_bp","a":"strong_bp","x":"dmg_flat","l":"loh","y":"mres_bp","z":"move_bp","g":"boss_bp","q":"shield_bp","u":"dmg_bp","w":"potcd_bp","o":"moc","k":"mcr_bp","j":"manaregen","f":"mf_bp"}
	var irng=DRng.new(154)
	for i in 11:
		var slot=Defs.EQUIP_SLOTS[i]
		var it=Items.make_uber_rare(irng,slot.trim_suffix("2"),int(cfg.get("step",11500)),cls)
		it.id=i+1
		it.up=12
		it.affixes=[];it.sec=[];it.tr={};it.stats={};it.soc=[]
		it.uf=cfg.uf[i]
		if it.uf.begins_with("s:"):
			var fx=SigilData.SIGILS[it.uf.substr(2)]
			assert(fx.slot==it.slot and (fx.get("cls",[]).is_empty() or cls in fx.cls))
		elif it.uf.begins_with("b:"):
			var fx=BlessData.BLESSINGS[it.uf.substr(2)]
			assert(fx.rar>=3 and fx.get("cls","") in ["",cls])
		var sg=cfg.sig[i]
		assert(Items.sigil_error(it,sg,cls)=="")
		Items.bind_sigil(it,sg)
		if i==0:
			assert(it.wtype in ["staff","wand"])
			it.stats.wspd=int(cfg.get("spd",80))
			it.stats.wdmg=Items.weapon_damage_at(70,2,int(cfg.get("spread",1100)),it.stats.wspd,0,it.ix)
		elif "armor" in Defs.ITEM_POOLS[it.slot].get("fixed",[]):it.stats.armor=Items.value_at("armor",70,2,1100,0,it.ix)
		for j in Items.max_sockets(it):
			it.soc.append({"lightning":"topaz6","physical":"diamond6","poison":"emerald6","fire":"ruby6"}[elem] if i==0 else ("diamond6" if i>=8 or i==1 else "sapphire6"))
		for x in (rows[i]+" "+sec[i]).split(" "):
			var pk=keys[x.to_lower()]
			if i==0 and elem=="physical" and x.to_lower()=="e":pk="strong_bp"
			var k=Items._stat_key(pk,cls) if pk!="edmg" else "dmg_"+elem+"_bp"
			assert(pk in Defs.ITEM_POOLS[it.slot]["primary" if it.affixes.size()<4 else "secondary"] and Defs.stat_allowed(k,cls) and not k in it.affixes)
			if it.affixes.size()>=4:it.sec.append(k)
			it.affixes.append(k)
			it.stats[k]=Items.value_at(pk,70,2,1100,0,it.ix)
			it.tr[k]=1
			if (it.affixes.size()<=int(cfg.get("ga",4)) and x==x.to_lower()) or x==x.to_upper():Items.make_greater(it,k);it.tr[k]=0
		assert(it.affixes.size()==7 and Items.greater_count(it)<=4)
		h.equip[slot]=it
	h.bless=[]
	for bid in cfg.bl:h.bless.append({"bl":bid})
	h.gems=Sim.empty_gems()
	assert(s.stone_put_error(Items.make_stone(sid,20,0),1,-1)=="")
	h.gems[1].g=Items.make_stone(sid,20,0)
	var sup="sp_el_wisps_"+cfg.get("sup","ultruin")
	assert(s.stone_put_error(Items.make_stone(sup,1,0),1,0)=="")
	h.gems[1].s[0]=Items.make_stone(sup,1,0)
	h.ab.slots=["",sid,"",""]
	if cfg.get("ward",false):
		h.gems[2].g=Items.make_stone("el_ward",20,0)
		h.gems[2].s[0]=Items.make_stone("sp_el_ward_"+cfg.get("wsup","fortify"),1,0)
		h.ab.slots[2]="el_ward"
	h.ab.sync=h.ab.slots.duplicate()
	s.st.pot_at=int(cfg.get("pot",85))
	if cfg.has("cube"):
		var slots=[];var seq=cfg.cube.replace(" ","")
		for r in range(1,61):
			if r%10==0:
				var b=cfg.charms[r/10-1]
				var bd=BlessData.BLESSINGS[b];var rar=bd.rar
				assert(rar==CubeData.CHARM_STAGES[r] or (r==30 and rar in [4,5]) or (r==60 and rar==5))
				slots.append({"b":b,"r":rar,"u":int(bd.get("ult",false))})
			else:
				var key=seq[slots.size()-slots.size()/10];var pk=keys[key.to_lower()]
				if elem=="physical" and key.to_lower()=="e":pk="dmg_bp"
				assert(pk in CubeData.stat_pool(cls))
				var k=Items._stat_key(pk,cls) if pk!="edmg" else "dmg_"+elem+"_bp"
				var tier=maxi(CubeData.best_tier(r),int(cfg.get("tier",2)))
				assert(CubeData.tier_weights(r)[tier]>0)
				var v=CubeData.value_of(pk,r,tier,ForgeData.TIER_BANDS[maxi(1,tier)][0])
				slots.append({"k":k,"p":pk,"v":v,"t":tier})
		h.cube={"lv":60,"s":slots,"u":true,"c":0}
	s.st.minion=cfg.get("pet","fungal_colossus")
	s.st.minions[s.st.minion]=1
	s._endless_set(n)
	s.st.eb=n-1
	if cfg.get("vary",false):
		var cc=EndlessData.CURSE_ORDER[(seednum-int(cfg.get("seed",101))+int(cfg.get("offset",0)))%6]
		while EndlessData.curse_pick(Sim.mix32(int(s.st.tick)*2654435761 ^ n*7919))!=cc:s.st.tick+=10
	s.recompute();s._restart_depth();s.st.hero.hp=s.hs.max_hp;s.st.mana=s.hs.max_mana
	return s

func run(n,seednum,sid,verbose):
	var s=fresh(n,seednum,sid)
	var start=s.st.tick
	if cfg.get("panel",false):print("PANEL ",JSON.stringify([cfg.get("id",""),s.hs,Items.uprint_il(int(cfg.get("step",11500))),s.st.hero.equip.values().map(func(i):return i.soc.size()),s.st.hero.cube.s.map(func(i):return i.get("v",0))]))
	if verbose:print(s.hs,s.am,s.st.ecurse,s.ability_level(sid),s.st.hero.equip.weapon)
	var poison=0;var poisd=0;var peaksh=0;var main=0;var mc=0;var mini=1.0;var biggest=0;var casts=0;var hits=0;var crits=0;var prism=0;var top=0;var dmg=0.0;var boss=0;var boss_left=0;var attackers=0
	for t in int(cfg.get("ticks",6000)):
		var prev=s.st.hero.hp
		var es=s.step()
		if cfg.get("trace",false) and (prev!=s.st.hero.hp or t==50):
			print(t+1," hp ",prev," -> ",s.st.hero.hp," ",s.st.hfx," ",es.filter(func(a):return a.e in ["hdie","eatk","hdot","skill"]).map(func(a):return a if a.e!="skill" else a.hits.slice(0,3)),s.st.buffs.keys())
		poison=maxi(poison,s.st.hfx.get("e_poison",[0,0])[1]);peaksh=maxi(peaksh,s.st.shield)
		for ev in es:
			if ev.e=="hdot":poisd=maxi(poisd,ev.d)
			if ev.e=="skill" and ev.id==sid:
				casts+=1
				if s.st.buffs.has("prismatic"):prism+=1
				for hit in ev.hits:
					if hit.size()==3 and hit[1]>0:main+=1;mc+=int(hit[2])
					if hit[1]>0:
						hits+=1;dmg+=float(hit[1]);top=maxi(top,hit[1]);crits+=int(hit[2])
			if ev.e=="eatk":biggest=maxi(biggest,ev.d);attackers+=1
		if verbose and casts<4 and es.size()>0: print(t,es.slice(0,3),s.st.buffs.keys())
		mini=minf(mini,float(s.st.hero.hp)/s.hs.max_hp)
		for e in s.st.enemies:
			if e.get("boss",false):boss=maxi(boss,e.get("sm",0));boss_left=e.get("sl",0)
		if s.st.phase in ["done","dead","nokey"]:break
	return {"main":main,"mc":mc,"poison":poison,"poisd":poisd,"peaksh":peaksh,"by":s.st.get("slain",""),"id":cfg.get("id",""),"cdr":s.hs.cdr_bp,"n":n,"seed":seednum,"skill":sid,"phase":s.st.phase,"time":(s.st.tick-start)/10.0,"start":start,"hp":s.hs.max_hp,"min":snappedf(mini,0.001),"inc":biggest,"attacks":attackers,"casts":casts,"hits":hits,"crit":crits,"prism":prism,"topQa":top/1e15,"dmgQa":dmg/1e15,"wave":s.st.wave,"boss":boss,"left":boss_left,"kills":s.st.stats.kills,"curse":s.st.ecurse}

func _initialize():
	print("Abyss: ",EndlessData.abyss_mods(6001),EndlessData.abyss_mods(12000))
	var args=OS.get_cmdline_user_args()
	if args.size()!=2 or not FileAccess.file_exists(args[1]):
		push_error("Expected a run mode and an ooze configuration file")
		quit(1)
		return
	cfg=JSON.parse_string(FileAccess.get_file_as_string(args[1]))
	if args[0]=="variants":
		cfg.cases=cfg.cases.filter(func(v):return v.id=="GCA")
		cfg.floors=[12000]
		cfg.skills=["el_wisps","el_wisps_fir","el_wisps_poi","el_wisps_phy"]
	if args[0]=="check":
		cfg.seed=241
		cfg.reps=24
		cfg.cases=cfg.cases.filter(func(v):return v.id in ["CA","GCA","CW","GW"])
	if args[0]=="stars":
		var cases=[]
		for item in cfg.cases:
			if item.id not in ["CW","CA"]:continue
			var options=["conqueror_warcaller"] if item.id=="CW" else ["sage_runebinder","artificer_tinker"]
			for board in options:
				cases.append(item.merged({"id":item.id+":"+board,"boards":["conqueror","titan_ironhide",board,"huntress_deadeye"]},true))
		cfg.cases=cases
		cfg.seed=241
		cfg.reps=24
	if args[0] in ["life","check","stars"]:
		cfg.floors=[12000]
		cfg.cube="hhpphhpph ddddddddp hhpphhpph phhpphhpp xxmmavceb hhpphhppz"
	var base=cfg.duplicate(true)
	for variant in base.get("cases",[{}]):
		cfg=base.merged(variant,true)
		for sid in cfg.get("skills",["el_wisps"]):
			for n in cfg.get("floors",[12000,11998]):
				for i in int(cfg.get("reps",1)):
					print(JSON.stringify(run(int(n),int(cfg.get("seed",101))+i,sid,cfg.get("verbose",false) and n==12000)))
	quit()
