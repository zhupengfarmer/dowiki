'use strict';
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),{spawnSync}=require('node:child_process');
const {setup}=require('./env.cjs');
async function run(){
 const root=setup(),C=require('../work/portal/planner-core.js'),d=JSON.parse(fs.readFileSync(path.join(root,'outputs/攻略站/planner-data.zh-CN.json'))),engine=path.join(root,'work/deps/planner-engine');
 const bin=process.env.PLANNER_GODOT||'E:/codex/workspace/地下城/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe';
 assert.equal(d.build,'0.53.182');assert(d.pets.some(p=>p.id==='ult_thunderhound'));
 const base=C.blank();base.w='sword';base.sk[0]={id:'k_arc',v:'k_arc',s:'',gl:20,sl:1,q:0};base.g.weapon={t:'r',u:0,p:[['main',1],['dmg_flat',1],['critdmg_bp',1],['aspd_bp',1]],s:[['loh',1],['manaregen',1],['minion_bp',1]],sg:'',gm:[],sh:0};
 const blank=()=>({t:'r',u:0,p:[],s:[],sg:'',gm:[],sh:0}),cases=[],add=(name,change=()=>{})=>{const b=structuredClone(base);change(b);cases.push({name,input:C.normalize(d,b)});return cases.at(-1).input;};
 const legacy=add('legacy-level-default',b=>{b.gv='0.53.180';delete b.calc;});assert.equal(legacy.calc.endless,0);assert(!('il' in legacy.g.weapon));
 add('explicit-il-700',b=>b.g.weapon.il=700);
 add('uberforged-no-stat-multiplier',b=>b.g.weapon.ue=1);
 add('il-7600',b=>b.g.weapon.il=7600);
 const newBuild=add('uber-rare-seven-affixes',b=>Object.assign(b.g.weapon,{ur:1,il:7600,uf:'s:l_emberwake',sg:'l_emberwake'}));
 assert.equal(newBuild.g.weapon.sh,1);assert.equal(newBuild.g.weapon.ue,1);assert.equal(newBuild.g.weapon.p.length+newBuild.g.weapon.s.length,7);assert.equal(newBuild.g.weapon.uf,'s:l_emberwake');assert.equal(newBuild.g.weapon.sg,'l_emberwake');
 assert.deepEqual(await C.decode(d,await C.encode(newBuild)),newBuild);
 const invalid=C.normalize(d,{...newBuild,calc:{endless:99999},g:{weapon:{...newBuild.g.weapon,uf:'s:l_duelists_signet'}}});assert.equal(invalid.calc.endless,12000);assert(!invalid.g.weapon.uf);
 assert(C.uberEffects(d,newBuild,'weapon').every(x=>x.id.startsWith('s:')?x.slot==='weapon':x.ult||x.rar>=3));
 add('bound-rule',b=>b.g.ring={...blank(),sg:'l_duelists_signet'});
 add('fixed-rule',b=>b.g.ring={...blank(),ur:1,uf:'s:l_duelists_signet'});
 add('duplicate-fixed-and-bound-rule',b=>b.g.ring={...blank(),ur:1,uf:'s:l_duelists_signet',sg:'l_duelists_signet'});
 add('independent-fixed-and-bound-rules',b=>b.g.ring={...blank(),ur:1,uf:'s:l_duelists_signet',sg:'l_ring_of_first_blood'});
 add('worn-charm',b=>b.ch[0]='frostbrand');
 add('fixed-charm',b=>b.g.ring={...blank(),ur:1,uf:'b:frostbrand'});
 add('duplicate-fixed-and-worn-charm',b=>{b.ch[0]='frostbrand';b.g.ring={...blank(),ur:1,uf:'b:frostbrand'};b.g.ring2={...blank(),ur:1,uf:'b:frostbrand'};});
 add('sigil-mods-bound',b=>b.g.weapon.sg='m_dawnbreaker');
 add('sigil-mods-fixed',b=>Object.assign(b.g.weapon,{ur:1,uf:'s:m_dawnbreaker'}));
 add('sigil-mods-stacked',b=>Object.assign(b.g.weapon,{ur:1,uf:'s:m_dawnbreaker',sg:'m_dawnbreaker'}));
 const cubeCharm=b=>{b.cube=[];while(b.cube.length<20)b.cube.push(C.cubeDefault(d,b,b.cube.length+1));b.cube[19]=C.cubeCharmRow(d.charms.find(x=>x.id==='frostbrand'));};
 add('cube-charm',cubeCharm);
 add('duplicate-cube-fixed-worn-charm',b=>{cubeCharm(b);b.ch[0]='frostbrand';b.g.ring={...blank(),ur:1,uf:'b:frostbrand'};});
 for(const floor of [0,1,4000,4001,6000,6001,12000])add('hound-'+floor,b=>{b.pet='ult_thunderhound';b.ps=1;b.calc={endless:floor};});
 for(const floor of [0,1,4000,4001,6000,6001,12000])add('control-'+floor,b=>b.calc={endless:floor});
 for(const roll of [0,2])add('range-'+roll,b=>{b.calc={roll};Object.assign(b.g.weapon,{il:7600,sh:1,u:12,p:[['main',0],['critdmg_bp',0],['dmg_flat',1],['aspd_bp',1]],s:[['loh',1],['manaregen',0],['minion_bp',1]]});b.g.helm={...blank(),il:7600,p:[['crit_bp',0]],sh:1};});
 const tests=path.join(root,'work/tests');fs.mkdirSync(tests,{recursive:true});const temp=fs.mkdtempSync(path.join(tests,'planner-0182-')),probe=path.join(engine,'verify-planner-0182.gd');
 const script=`extends "res://worker.gd"
func _initialize() -> void:
\tSim.det_hits = true
\tSim.det_target = true
\tvar args = OS.get_cmdline_user_args()
\tvar inputs: Array = JSON.parse_string(FileAccess.get_file_as_string(str(args[0])))
\tvar rows: Array = []
\tfor c: Dictionary in inputs:
\t\tvar b: Dictionary = c.input
\t\tvar sim = fresh(b, 73487, true)
\t\tvar result: Dictionary = calculate(b)
\t\tvar ranges: Dictionary = {}
\t\tfor slot: String in b.g:
\t\t\tvar item: Dictionary = sim.st.hero.equip[slot]
\t\t\tranges[slot] = {}
\t\t\tfor aff: Array in b.g[slot].p + b.g[slot].s:
\t\t\t\tvar key: String = str(aff[0])
\t\t\t\tvar target: String = str(Defs.CLASSES[b.c].primary) if key == "main" else ("dmg_" + str(aff[2]) + "_bp" if key == "edmg" else key)
\t\t\t\tranges[slot][key] = Items.stat_of(item,target)
\t\trows.append({"name":c.name,"stats":sim.hs,"items":sim.st.hero.equip,"ranges":ranges,"hound":sim.hound_x2(),"skills":result.skills,"expected":result,"sources":sim.tl.keys(),"uberCharms":sim.uber_charms(),"uberSigils":sim.uber_sigils()})
\tvar f = FileAccess.open(str(args[1]),FileAccess.WRITE)
\tf.store_string(JSON.stringify(rows))
\tquit()
`;
 try{
  fs.writeFileSync(probe,script);const input=path.join(temp,'cases.json'),output=path.join(temp,'results.json');fs.writeFileSync(input,JSON.stringify(cases));
  const r=spawnSync(bin,['--headless','--path',engine,'--script',probe,'--log-file',path.join(temp,'godot.log'),'--',input,output],{env:{...process.env,APPDATA:path.join(temp,'data'),LOCALAPPDATA:path.join(temp,'data'),XDG_DATA_HOME:path.join(temp,'data'),XDG_CACHE_HOME:path.join(temp,'cache')},windowsHide:true,encoding:'utf8',timeout:120000,maxBuffer:2e6});
  assert.ifError(r.error);assert.equal(r.status,0,r.stdout+r.stderr);assert(!/SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(r.stdout+r.stderr),r.stdout+r.stderr);
  const rows=JSON.parse(fs.readFileSync(output)),get=name=>rows.find(x=>x.name===name),skill=name=>get(name).skills[0];
  assert.deepEqual(get('explicit-il-700').stats,get('legacy-level-default').stats);assert.deepEqual(get('uberforged-no-stat-multiplier').stats,get('legacy-level-default').stats);
  assert(get('il-7600').stats.hit>get('legacy-level-default').stats.hit);
  const item=get('uber-rare-seven-affixes').items.weapon;assert.equal(item.affixes.length,7);assert.equal(item.sec.length,3);assert.equal(item.uf,'s:l_emberwake');assert.equal(item.bsg,'l_emberwake');assert(!item.sec.some(x=>x.startsWith('s:')));
  assert.equal(skill('bound-rule').total,skill('fixed-rule').total);assert.equal(skill('bound-rule').total,skill('duplicate-fixed-and-bound-rule').total);assert(skill('independent-fixed-and-bound-rules').total>skill('bound-rule').total);
  assert.deepEqual(get('worn-charm').stats,get('fixed-charm').stats);assert.deepEqual(get('worn-charm').stats,get('duplicate-fixed-and-worn-charm').stats);assert.equal(skill('worn-charm').total,skill('fixed-charm').total);assert.equal(skill('worn-charm').total,skill('duplicate-fixed-and-worn-charm').total);
  const baseline=get('legacy-level-default').stats;for(const [stat,bonus]of [['basic_bp',2000],['dmg_bp',1500]]){assert.equal(get('sigil-mods-fixed').stats[stat]-baseline[stat],bonus);assert.equal(get('sigil-mods-stacked').stats[stat]-get('sigil-mods-bound').stats[stat],bonus);}
  assert.deepEqual(get('cube-charm').stats,get('duplicate-cube-fixed-worn-charm').stats);assert.equal(get('duplicate-cube-fixed-worn-charm').sources.filter(x=>x==='b:frostbrand').length,1);
  for(const floor of [0,1,4000,4001,6000,6001,12000]){const r=get('hound-'+floor),active=floor>=1&&floor<=4000,control=skill('control-'+floor),tolerance=control.groups.reduce((n,g)=>n+g.count,0);assert.equal(r.hound,active);assert(Math.abs(r.skills[0].total-control.total*(active?2:1))<=tolerance,'Hound floor '+floor);assert(r.skills[0].groups.every(g=>g.example.factors.hound===(active?2:1)));}
  for(const roll of [0,2]){const b=cases.find(x=>x.name==='range-'+roll).input,r=get('range-'+roll);for(const [slot,g]of Object.entries(b.g))for(const a of [...g.p,...g.s])assert.equal(r.ranges[slot][a[0]],C.affixRange(d,b,a,g)[roll/2],slot+'/'+a[0]);}
  const report={passed:true,gameVersion:d.build,cases:rows.map(r=>({name:r.name,total:r.skills[0].total,hit:r.stats.hit,hound:r.hound})),checks:['Old DK1 and omitted IL retain character-level values','Explicit IL7600 and capped stats use native Items formulas','Uberforged has no invented stat multiplier','Seven affixes plus independent fixed effect and bound sigil','Fixed and bound rule deduplication','Fixed, worn and Cube charm deduplication','Sigil fixed mods stack while rule effects deduplicate','Ultimate Hound at floors 0,1,4000,4001,6000','T0, T1 and enhancement ranges match native Items.stat_of']};
  fs.writeFileSync(path.join(engine,'check-update-0182.json'),JSON.stringify(rows.map(r=>({name:r.name,input:cases.find(c=>c.name===r.name).input,expected:r.expected})),null,2));
  fs.mkdirSync(path.join(root,'work/logs/game-update-20261223'),{recursive:true});fs.writeFileSync(path.join(root,'work/logs/game-update-20261223/planner-0182-validation.json'),JSON.stringify(report,null,2));
  console.log('Planner 0.53.182: '+rows.length+' native runtime cases passed');return report;
 }finally{
  if(fs.existsSync(probe))fs.unlinkSync(probe);
  const physical=fs.realpathSync(temp),parent=fs.realpathSync(tests);assert(physical.startsWith(parent+path.sep));fs.rmSync(physical,{recursive:true});
 }
}
module.exports=run;if(require.main===module)run().catch(e=>{console.error(e);process.exitCode=1;});
