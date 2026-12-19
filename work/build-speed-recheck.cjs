const fs=require('fs'),path=require('path'),assert=require('assert');
const root=fs.realpathSync(path.resolve(__dirname,'..')).replaceAll('\\','/');
assert(root.toLowerCase().startsWith('e:/codex/'));
const replaceFunc=(s,name,body)=>{const a=s.indexOf('func '+name+'(');assert(a>=0,name);const b=s.indexOf('\nfunc ',a+5);return s.slice(0,a)+body+'\n'+(b<0?'':s.slice(b));};
for(const cls of ['knight','monk']){
 let s=fs.readFileSync('work/'+(cls==='knight'?'knight-full-spin.gd':'monk-full.gd'),'utf8');
 if(cls==='knight'){
  const a=s.indexOf('\tif not rec.has("policy_changes"):'),b=s.indexOf('\tledger = FileAccess.open',a);assert(a>0&&b>a);s=s.slice(0,a)+s.slice(b);
  s=s.replace('\tcfg = configs[route].duplicate(true)','\tcfg = configs[route].duplicate(true)\n\tif route=="gyre":\n\t\tcfg.specials=["k_banner","k_leash"]');
 }
 const a=s.indexOf('\tledger = FileAccess.open');
 s=s.slice(0,a)+fs.readFileSync('work/speed-init.gd','utf8')+'\n'+s.slice(a);
 s=replaceFunc(s,'gear_score',fs.readFileSync('work/speed-score.gd','utf8'));
 s=replaceFunc(s,'safe_farm',fs.readFileSync('work/speed-farm.gd','utf8'));
 s=s.replaceAll('"/work/tmp/stop-"+route+"-"+str(seed_value)','"/work/tmp/stop-"+route+"-"+str(seed_value)+tag');
 s=s.replaceAll('farm_left=8','farm_left=2').replaceAll('int(sim.st.tick)-int(fail.tick)<36000','int(sim.st.tick)-int(fail.tick)<6000');
 s=s.replace(/\t\t\tif int\(Defs\.enemy_levels\(z,d,sim\.difficulty\(\)\)\[1\]\)>int\(sim\.st\.hero\.lvl\)\+1:\r?\n\t\t\t\tcontinue\r?\n/,'');
 s=s.replace('\t\t\t\trec.runs.append(rr)','\t\t\t\trr.stats=sim.hs.duplicate(true)\n\t\t\t\trec.survival_floor=effective_health(sim,sim.hs)*clampf((100-float(telemetry.min_hp_pct))/90.0,.25,1.1)\n\t\t\t\trec.runs.append(rr)');
 s=s.replace('\t\t\t\tprepare(sim,"death")','\t\t\t\trec.survival_floor=effective_health(sim,sim.hs)*1.2\n\t\t\t\tprepare(sim,"death")');
 s=s.replace('if int(sim.st.tick)-last_save>=18000:','if int(sim.st.tick)-last_save>=72000:');
 s=s.replace('rec.has("pending_diff") and sim.diff_open(int(rec.pending_diff))','rec.has("pending_diff") and sim.diff_open(int(rec.pending_diff)) and int(sim.st.hero.lvl)>=70');
 s=s.replace('if sim.diff_open(next):','if sim.diff_open(next) and int(sim.st.hero.lvl)>=70:');
 const gate='\tif not rec.policy_changes.any(func(c):return str(c.id)=="speed_to70_gate"):\n\t\trec.policy_changes.append({"id":"speed_to70_gate","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"When early normal campaign clear occurs below70, continue high-XP normal maps until70 before entering fixed-level70 dusk. Preserve previous actual time, deaths and resource costs."})\n\t\tif int(sim.st.hero.lvl)<70 and sim.difficulty()>0:\n\t\t\tact(sim,{"a":"goto","zone":1,"depth":1,"diff":0})\n\t\t\tblocked={}\n\t\t\tfarm_left=0\n\t\t\trec.pending_diff=1\n';
 s=s.replace('\tact(sim,{"a":"adv","on":false})',gate+'\tact(sim,{"a":"adv","on":false})');
 if(cls==='monk'){
  s=s.replace('allocate(sim,"titan","stoneguard" if int(sim.st.hero.lvl)>=30 else "stonefist")','allocate(sim,"titan","stonefist" if tag=="-speedoff" else ("stoneguard" if int(sim.st.hero.lvl)>=30 else "stonefist"))');
  s=s.replace('\t\tvar old = sim.stone_at(i)','\t\tvar from=sim.stone_slot_of(id)\n\t\tif from>=0 and from!=i:\n\t\t\tact(sim,{"a":"stone_move","slot":from,"idx":i})\n\t\tvar old = sim.stone_at(i)');
 }
 fs.writeFileSync('work/'+cls+'-full-speed.gd',s);
 fs.writeFileSync('work/tests/knight-runtime/full-speed-'+cls+'.gd',s);
}
console.log('Built speed comparison controllers; original core unchanged.');
