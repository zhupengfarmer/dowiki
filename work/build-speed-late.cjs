const fs=require('fs');
for(const cls of ['knight','monk']){
 let s=fs.readFileSync('work/'+cls+'-full-speed.gd','utf8');
 s=s.replace('>=18000:\n\t\t\tvar key=stage_key','>=72000:\n\t\t\tvar key=stage_key');
 const a=s.indexOf('\t\t\t\tvar dtype=str(ev.get("t","unknown"))');
 const b=s.indexOf('\n\t\t\tif ev.e=="potion":',a);
 if(a<0||b<a)throw Error('telemetry');
 s=s.slice(0,a)+'\t\t\t\tvar dtype=str(ev.get("t","unknown"))\n\t\t\t\tif ev.e=="hdot":\n\t\t\t\t\tvar es: Dictionary=DeskData.ESTATUS.get(str(ev.get("s","")),{})\n\t\t\t\t\tif es.has("dot"):\n\t\t\t\t\t\tdtype=str(es.dot[2])\n\t\t\t\tvar extra=int(ev.get("x",0))\n\t\t\t\ttelemetry.incoming[dtype]=int(telemetry.incoming.get(dtype,0))+int(ev.get("d",0))-extra\n\t\t\t\tif extra>0:\n\t\t\t\t\tvar extra_type=str(ev.xt)\n\t\t\t\t\ttelemetry.incoming[extra_type]=int(telemetry.incoming.get(extra_type,0))+extra'+s.slice(b);
 s=s.replace('\tvar taken=0.0\n\tfor kind','\tvar inf: Array=Defs.infusion(int(sim.st.zone),int(sim.st.depth),sim.difficulty())\n\tvar taken=0.0\n\tfor kind');
 s=s.replace('taken+=factor*(.5 if kind=="physical" else .1)','taken+=factor*((.5 if kind=="physical" else .1)+(.5*float(inf[1])/100 if kind==str(inf[0]) else 0))');
 if(cls==='knight'){
  s=s.replace('\tcfg = configs[route].duplicate(true)','\tcfg = configs[route].duplicate(true)\n\tcfg.asc="pyreknight"\n\tcfg.plan="titan_ward"\n\tcfg.strong="k_tempest"\n\tcfg.specials=["k_banner","k_leash"]\n\tcfg.weapon=""');
 }else{
  s=s.replace('\tvar args = OS.get_cmdline_user_args()','\tvar kp: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/knight-plans.json"))\n\tplans.plans.merge(kp.plans)\n\tvar args = OS.get_cmdline_user_args()');
  s=s.replace('allocate(sim,"titan","stoneguard" if int(sim.st.hero.lvl)>=30 else "stonefist")','allocate(sim,"titan_siege_ward","stonefist")');
  s=s.replace('if str(sim.star_slots()[0]) != main:','if str(sim.star_slots()[0]) != str(p.boards[0]):').replace('"idx":0,"to":main','"idx":0,"to":p.boards[0]');
 }
 const init=['\tif not rec.policy_changes.any(func(c):return str(c.id)=="speed_late_v7"):', '\t\trec.policy_changes.append({"id":"speed_late_v7","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"Legal ascension and main/sub star respec from actual mature checkpoint; preserve cultivated skills, gear, gold and materials. Correct elemental infusion and DOT damage attribution. Raise full-map watchdog to120min;30min is insufficient to distinguish slow progress from a heal stall."})','\t\tfor idx in range(3,-1,-1):','\t\t\tact(sim,{"a":"star_slot","idx":idx,"to":""})','\t\tblocked={}','\t\tfarm_left=0'].join('\n')+'\n';
 s=s.replace('\tact(sim,{"a":"adv","on":false})',init+'\tact(sim,{"a":"adv","on":false})');
 fs.writeFileSync('work/'+cls+'-full-late.gd',s);fs.writeFileSync('work/tests/knight-runtime/full-late-'+cls+'.gd',s);
}
