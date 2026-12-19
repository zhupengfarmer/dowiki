'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),C=require('./planner-core.js'),d=require('../../outputs/攻略站/planner-data.zh-CN.json'),{createPlannerService}=require('./planner-service.cjs');
const root=path.resolve(__dirname,'../..'),runtime=path.join(root,'work/tests/planner-support-runtime');
const service=createPlannerService({engine:path.join(root,'work/deps/planner-engine'),bin:path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'),root:path.join(root,'outputs/攻略站'),runtime});
let checks=0;const rows=[],failures=[],start=Date.now();
async function run(skill,support,extra={}){
 let b=C.blank(skill.cls);b.w=skill.wt[0];b.sk[C.kinds.indexOf(skill.kind)]={id:skill.src,v:skill.id,s:support.id,gl:20,sl:20};b.g.weapon={t:'r',p:[['main',1],['critdmg_bp',1]],s:[],gm:[],u:12};Object.assign(b,extra);b=C.normalize(d,b);
 const began=Date.now();try{const r=await service.calculate(b),s=r.skills[C.kinds.indexOf(skill.kind)];assert.equal(s.id,skill.id);checks++;if(!s.blocked){assert(Number.isFinite(s.total)&&s.total>=0);checks++;assert(Math.abs(s.total-Object.values(s.elements).reduce((a,x)=>a+x,0))<.01);checks++;assert(Math.abs(s.total-s.groups.reduce((a,g)=>a+g.total,0))<.01);checks++;}rows.push({id:skill.id,support:support.id,blocked:!!s.blocked,total:s.total,ms:Date.now()-began});}
 catch(e){const stderr=path.join(runtime,'logs/engine-stderr.log');failures.push({id:skill.id,support:support.id,error:e.message,stderr:fs.existsSync(stderr)?fs.readFileSync(stderr,'utf8'):''});console.log('FAIL',skill.id,support.id,e.message);}
}
(async()=>{try{for(const support of Object.values(d.supports)){for(const skill of Object.values(d.skills).filter(s=>s.src===support.for))await run(skill,support);if(rows.length%50<4)console.log('Progress',rows.length,'failures',failures.length);}
const status=Object.fromEntries(Object.entries(d.statuses).filter(([,s])=>s.group==='enemy'&&s.max>0).map(([id,s])=>[id,s.max]));
for(const support of Object.values(d.supports).filter(s=>/全额伤害再命中/.test(s.desc))){const skill=d.skills[support.for];await run(skill,support,{calc:{status,targets:12,heroHp:30,enemyHp:30}});}
const report={pass:!failures.length,checks,cases:rows.length,elapsedMs:Date.now()-start,failures,rows};fs.writeFileSync(path.join(root,'work/logs/planner/support-regression.json'),JSON.stringify(report,null,2));console.log({pass:report.pass,checks,cases:rows.length,failures:failures.length});if(failures.length)process.exitCode=1;
}finally{service.close();}})().catch(e=>{console.error(e);process.exitCode=1;});
