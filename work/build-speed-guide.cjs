const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const root=fs.realpathSync(path.resolve(__dirname,'..'));assert(root.toLowerCase().startsWith('e:\\codex\\'));
const out=path.join(root,'outputs/快速70与血月复核');fs.mkdirSync(out,{recursive:true});
function read(f){for(let i=0;i<60;i++){try{return JSON.parse(fs.readFileSync(path.join(root,f),'utf8'));}catch(e){if(i===59)throw e;Atomics.wait(new Int32Array(new SharedArrayBuffer(4)),0,0,50);}}}
const objects={},catalog={};
for(const cls of ['武僧','骑士']){let w={};new Function('window',fs.readFileSync(path.join(root,'outputs/'+cls+'图片攻略/data.js'),'utf8'))(w);let d=Object.values(w)[0];catalog[cls]=d;for(let [k,o]of Object.entries(d.objects)){if(!objects[k]||cls==='骑士'&&['talent','stat'].includes(o.kind))objects[k]={...o,image:'../'+cls+'图片攻略/'+o.image};}}
const plans={...read('work/knight-plans.json').plans,...read('work/monk-plans.json').plans};
function compact(s){if(!s)return null;const {inventory,stone_bag,...v}=s;if(!v.star_slots){v.star_slots=["titan","conqueror_duelmaster","huntress_windrunner","titan_juggernaut"].map(b=>Object.keys(v.sk||{}).some(id=>objects[id]?.board===b)?b:"");v.star_slots_source="历史快照未保存槽位，按原控制器固定泰坦方案和已点节点恢复显示";}return v;}
const runs=[];
for(const f of fs.readdirSync(path.join(root,'outputs')).filter(f=>/^(骑士|武僧)全系统-.*\.json$/.test(f)&&!f.endsWith('-state.json')&&!f.includes('smoke'))){let r=read('outputs/'+f);if(!r.final)continue;const cls=f.startsWith('骑士')?'骑士':'武僧';const t70=r.snapshots.find(s=>s.level===70);runs.push({id:f.slice(0,-5),file:'../'+f,cls,route:r.route,seed:r.seed,status:r.status,lineage:r.lineage,policy:r.policy_changes||[],first70:t70?.seconds??null,deaths:r.deaths.length,errors:r.errors?.length??0,firstClears:r.first_clears.map(x=>({diff:x.diff||0,zone:x.zone,depth:x.depth,at:x.at,seconds:x.seconds,level:x.level,minHP:x.telemetry?.min_hp_pct,boss:x.telemetry?.boss_seconds,enemies:x.telemetry?.enemies})),snapshots:r.snapshots.map(compact),final:compact(r.final)});}
const sources=new Set(read('outputs/pck-index.json').entries.map(x=>x.path)),requests=[];
fs.mkdirSync(path.join(out,'assets'),{recursive:true});
for(const r of runs)for(const s of [...r.snapshots,r.final])for(const e of Object.values(s.equipment||{})){
 let id='gear:'+e.base;if(objects[id])continue;
 let base=e.base;if(e.slot==='necklace'&&base.endsWith('Ac_Medal01'))base=base.replace('Ac_Medal01','Ac_Pendant01');
 let key='icons/'+base,src=['assets/hd/'+key+'.png','assets/'+key+'.png'].find(x=>sources.has(x+'.import'));assert(src,'Missing actual gear icon '+base);
 let file='assets/'+crypto.createHash('sha256').update(key).digest('hex').slice(0,16)+'.png';
 objects[id]={id,name:e.base,image:file,key,kind:'gear',slot:e.slot,desc:'本路线实际掉落的装备底材。'};
 if(!fs.existsSync(path.join(out,file)))requests.push({key,source:'res://'+src,file,destination:path.join(out,file).replaceAll('\\','/')});
}
const rt=path.join(root,'work/tests/knight-visual');fs.mkdirSync(rt,{recursive:true});
fs.writeFileSync(path.join(rt,'speed-requests.json'),JSON.stringify({pck:'C:/Users/000/Downloads/Dungekon-Playtest-0.53.142/Dungekon Online Playtest/DungekonOnline.pck',requests,log:path.join(root,'work/logs/speed-image-export.json').replaceAll('\\','/')}));
const labs={};for(const [k,f]of Object.entries({knightBoundary:'knight-速度生存边界复核.json',monkBoundary:'monk-速度生存边界复核.json',knightEndurance:'knight-血月终图长战复核.json',monkHealer:'武僧治疗Boss技能复核.json',knightBoss:'knight-有效伤害与星盘复核.json',monkBoss:'monk-有效伤害与星盘复核.json',knightRegen:'knight-回血Boss即时换技复核.json',monkRegen:'monk-回血Boss即时换技复核.json',monkArea10:'monk-最后区域生存门槛复核.json'})){if(fs.existsSync(path.join(root,'outputs',f))){let j=read('outputs/'+f);labs[k]={file:'../'+f,policy:j.policy,errors:j.errors,rows:j.rows.map(({enemies,...r})=>r)};}}
const classes={};for(const cls of ['武僧','骑士']){
 const rs=runs.filter(r=>r.cls===cls),speed=rs.filter(r=>/speed/.test(r.id)&&r.first70!==null&&!r.lineage).sort((a,b)=>a.first70-b.first70),all=rs.filter(r=>r.first70!==null&&!r.lineage).sort((a,b)=>a.first70-b.first70);
 const ranked=rs.map(r=>{let end=r.firstClears.find(x=>x.diff===2&&x.zone===10&&x.depth===7);let deep=r.firstClears.reduce((a,b)=>(b.diff*1000+b.zone*10+b.depth)>(a.diff*1000+a.zone*10+a.depth)?b:a,{diff:0,zone:0,depth:0});return {r,end,deep};}).sort((a,b)=>Number(!!b.end)-Number(!!a.end)||(a.end&&b.end?a.end.at-b.end.at:0)||(b.deep.diff*1000+b.deep.zone*10+b.deep.depth)-(a.deep.diff*1000+a.deep.zone*10+a.deep.depth)||a.r.final.seconds-b.r.final.seconds);
 const fast=speed[0]||all[0]||rs.find(r=>r.id.includes('rising-1103-speed'))||rs[0];
 classes[cls]={fast:fast?.id,late:ranked[0]?.r.id,fullyCleared:!!ranked[0]?.end,lateClear:ranked[0]?.end?.at??null,boards:catalog[cls].boards,legacy:'../'+cls+'图片攻略/index.html'};
}
for(const [id,o]of Object.entries(objects))if(o.kind==="stat")o.name=o.name.replace(/[+-]?%s%%?/g,"").replace(/%s/g,"").replace(/^[+：:\s]+|[：:\s]+$/g,"");
const data={date:'2026-12-11',version:'0.53.142',pck:'5a6928abe18fa4a66ca18baa17b6b4baea3eb8b352b8c04a8b1b22194c2cfaf1',classes,objects,plans,runs,labs};
fs.writeFileSync(path.join(out,'data.js'),'window.SPEED_DATA='+JSON.stringify(data)+';\n');
for(const cls of ['武僧','骑士']){let html=fs.readFileSync('work/speed-guide-template.html','utf8').replaceAll('{{CLASS}}',cls);fs.writeFileSync(path.join(out,cls+'.html'),html);}
fs.copyFileSync('work/speed-guide.js',path.join(out,'guide.js'));fs.copyFileSync('work/speed-guide.css',path.join(out,'guide.css'));
fs.writeFileSync(path.join(out,'README.md'),'# 快速70与血月：速度目标复核\n\n[武僧图片攻略](武僧.html) · [骑士图片攻略](骑士.html)\n\n生存只作为完成关卡的约束；按实际模拟总时间排名，死亡本身没有额外扣分。独立从零路线、共享存档续跑与固定条件实验分别标注。模拟时间包含战斗、死亡等待、重试与回刷；界面整备动作由核心即时执行，未虚构人类点击时间。\n\n仅比较本轮已测候选，不能称全游戏数学最优。原包与恢复核心的确定性对照见原验证记录。\n');
let summary={date:data.date,classes:Object.fromEntries(Object.entries(classes).map(([c,d])=>[c,{fast:d.fast,late:d.late,bloodmoonCleared:d.fullyCleared,lateClearSeconds:d.lateClear}])),runs:runs.map(r=>({id:r.id,first70:r.first70,status:r.status,seconds:r.final.seconds,deaths:r.deaths,errors:r.errors,lineage:r.lineage,policy:r.policy,ends:r.firstClears.filter(x=>x.zone===10&&x.depth===7)})),labs:Object.fromEntries(Object.entries(labs).map(([k,v])=>[k,{file:v.file,rows:v.rows.length,errors:v.errors.length}]))};
fs.writeFileSync(path.join(root,'outputs/快速70与血月复核结果.json'),JSON.stringify(summary,null,2));
console.log(JSON.stringify(summary.classes));
