'use strict';
const fs=require('fs'),path=require('path'),{spawnSync}=require('child_process'),C=require('./planner-core.js'),d=require('../../outputs/攻略站/planner-data.zh-CN.json');
const root=path.resolve(__dirname,'../..'),dir=path.join(root,'work/tests/game-update-0178-parity'),engine=path.join(root,'work/deps/planner-engine');
fs.mkdirSync(dir,{recursive:true});if(!fs.realpathSync(dir).toLowerCase().startsWith('e:\\codex\\'))throw Error('Storage');
for(const p of ['core','game'])fs.cpSync(path.join(engine,p),path.join(dir,p),{recursive:true});fs.copyFileSync(path.join(engine,'project.godot'),path.join(dir,'project.godot'));
const original=fs.readFileSync(path.join(root,'outputs/recovered/core/sim.gd'),'utf8').replace(/\bSim\b/g,'OriginalSim');fs.writeFileSync(path.join(dir,'core/sim_original.gd'),original);
let driver=fs.readFileSync(path.join(__dirname,'planner-engine.gd'),'utf8').replace(/^extends SceneTree/,'class_name PlannerDriver\nextends SceneTree').replace('func _initialize() -> void:','func unused_start() -> void:');fs.writeFileSync(path.join(dir,'driver.gd'),driver);
const vectors=[];
for(const a of Object.values(d.skills)){
 let s=C.blank(a.cls);s.w=a.wt[0];s.sk[C.kinds.indexOf(a.kind)]={id:a.src,v:a.id,gl:20,sl:20};s.g.weapon={t:'r',p:[['main',0],['critdmg_bp',1]],s:[],sh:1,u:12,gm:['ruby6','diamond6'],sg:''};s=C.normalize(d,s);s.calc.status={burn:1,chill:1};vectors.push(s);
}
// Exercise finishers with real Combo stacks as well as their empty initial state.
for(const a of Object.values(d.skills).filter(a=>a.tags?.includes('finisher'))){for(const stacks of [1,5]){let s=C.blank(a.cls);s.w=a.wt[0];s.sk[C.kinds.indexOf(a.kind)]={id:a.src,v:a.id,gl:20,sl:20};s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};s.calc={buffs:{combo:stacks}};vectors.push(C.normalize(d,s));}}
for(const pet of d.pets){let s=C.blank('knight');s.w='sword';s.sk[0]={id:'k_hew',v:'k_hew',gl:20};s.pet=pet.id;s.ps=pet.maxStars||5;s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:0};vectors.push(C.normalize(d,s));}
for(const support of Object.values(d.supports)){const a=d.skills[support.for],s=C.blank(a.cls);s.w=a.wt[0];s.sk[C.kinds.indexOf(a.kind)]={id:a.id,v:a.id,s:support.id,gl:20,sl:20};s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};s.calc={status:{burn:1,chill:1}};vectors.push(C.normalize(d,s));}

for(const cls of d.classes){let s=C.blank(cls.id);for(const a of Object.values(d.skills).filter(x=>x.cls===cls.id&&x.wt.includes(cls.weapons[0]))){const i=C.kinds.indexOf(a.kind);if(!s.sk[i])s.sk[i]={id:a.src,v:a.id,gl:20,sl:20};}s.w=cls.weapons[0];s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};for(let n=1;n<=30;n++)s.cube.push(C.cubeDefault(d,s,n));s.ch[0]=s.cube[9].b;vectors.push(C.normalize(d,s));}
for(const id of ['windrunner','venomstalker','beastmaster','earthshaker','stonefist','prismatist','emberlord','scaleguard','bloodwyrm']){const asc=d.asc[id];if(!asc)throw Error(id);let s=C.blank(asc.cls);s.a=id;s.w=d.classes.find(c=>c.id===s.c).weapons[0];for(const a of Object.values(d.skills).filter(x=>x.cls===s.c&&x.wt.includes(s.w))){const i=C.kinds.indexOf(a.kind);if(!s.sk[i])s.sk[i]={id:a.src,v:a.id,gl:20,sl:20};}s.pet=d.pets[0].id;s.ps=5;s.calc={status:{poison:1,tremor:1},buffs:id==='prismatist'?{prismatic:1}:{}};s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};vectors.push(C.normalize(d,s));}


if(d.classes.length!==7||!d.classes.some(c=>c.id==='doomcaller'))throw Error('Expected seven-class planner data');
for(const aura of Object.keys(d.auras))for(const zeal of [0,1,5]){let s=C.blank('doomcaller');s.w='mace';s.au=[aura,'',''];s.calc={buffs:{glow:zeal}};const a=Object.values(d.skills).find(x=>x.cls==='doomcaller'&&x.kind==='basic');s.sk[0]={id:a.src,v:a.id,gl:20,sl:20};s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};vectors.push(C.normalize(d,s));}
for(const lvl of [4,5,9,10,19,20,70]){let s=C.blank('doomcaller');s.l=lvl;s.w='mace';s.au=['ember','torment','dread'];s.calc={buffs:{glow:5}};vectors.push(C.normalize(d,s));}
for(const asc of ['emberlord','scaleguard','bloodwyrm']){let s=C.blank('doomcaller');s.w='mace';s.a=asc;s.au=['ember','torment','dread'];s.calc={buffs:{glow:5,dragonform:1}};s.sk[2]={id:'wb_form',v:'wb_form',gl:20,sl:20};s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};vectors.push(C.normalize(d,s));}

fs.writeFileSync(path.join(dir,'vectors.json'),JSON.stringify(vectors));fs.copyFileSync(path.join(__dirname,'planner-engine-parity.gd'),path.join(dir,'test.gd'));
const env={...process.env,TEMP:path.join(root,'work/tmp'),TMP:path.join(root,'work/tmp'),TMPDIR:path.join(root,'work/tmp'),APPDATA:path.join(dir,'user'),LOCALAPPDATA:path.join(dir,'user')};
for(const [name,args]of [['import',['--editor','--import','--quit']],['run',['--script','test.gd']]]){const r=spawnSync(path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'),['--headless','--path',dir,...args,'--log-file',path.join(root,'work/logs/game-update-20261215b/engine-parity-'+name+'.log')],{env,windowsHide:true,encoding:'utf8',timeout:120000,maxBuffer:8e6});fs.writeFileSync(path.join(root,'work/logs/game-update-20261215b/engine-parity-'+name+'-output.log'),r.stdout+'\n'+r.stderr);if(r.error||r.status||/SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(r.stdout+r.stderr))throw Error((r.stdout+r.stderr).slice(-5000));}
const report=JSON.parse(fs.readFileSync(path.join(dir,'result.json')));fs.writeFileSync(path.join(root,'work/logs/game-update-20261215b/engine-parity.json'),JSON.stringify(report,null,2));console.log({cases:report.cases,mismatches:report.mismatches.length,pass:report.pass});if(!report.pass)process.exitCode=1;

