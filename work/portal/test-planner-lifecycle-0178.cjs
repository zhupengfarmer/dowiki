'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),{createPlannerService}=require('./planner-service.cjs'),root=path.resolve(__dirname,'../..'),runtime=path.join(root,'work/tests/game-update-0178-lifecycle'),vectors=require('../deps/planner-engine/check-update-0178.json'),delay=ms=>new Promise(r=>setTimeout(r,ms));
const options={engine:path.join(root,'work/deps/planner-engine'),bin:path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'),root:path.join(root,'outputs/攻略站'),core:path.join(__dirname,'planner-core.js')};
function lifecycle(dir){const p=path.join(dir,'logs/engine-lifecycle.jsonl');return fs.existsSync(p)?fs.readFileSync(p,'utf8').trim().split('\n').filter(Boolean).map(x=>JSON.parse(x)):[];}
(async()=>{let s;let checks=0;try{
 const dir=path.join(runtime,'queued');s=createPlannerService({...options,runtime:dir,workerMaxRequests:2});
 const jobs=vectors.slice(0,6).map(v=>s.calculate(v.input));const duplicate=s.calculate(vectors[0].input);
 const values=await Promise.all(jobs);for(let i=0;i<values.length;i++){assert.deepEqual(values[i],vectors[i].expected);checks++;}assert.deepEqual(await duplicate,values[0]);checks++;
 await delay(150);assert(lifecycle(dir).filter(x=>x.recycled).length>=3);checks++;
 assert.equal(fs.readdirSync(path.join(dir,'tmp')).filter(x=>x.startsWith('request-')).length,0);checks++;
 s.close();s=null;
 const idle=path.join(runtime,'idle');s=createPlannerService({...options,runtime:idle,workerMaxRequests:8,workerIdleMs:50});assert.deepEqual(await s.calculate(vectors[0].input),vectors[0].expected);checks++;
 await delay(250);assert(lifecycle(idle).some(x=>x.recycled&&x.completed===1));checks++;
 assert.deepEqual(await s.calculate(vectors[1].input),vectors[1].expected);checks++;s.close();s=null;
 await delay(150);const report={pass:true,checks,queuedRecycles:lifecycle(dir).filter(x=>x.recycled).length,idleRecycles:lifecycle(idle).filter(x=>x.recycled).length};fs.writeFileSync(path.join(root,'work/logs/game-update-20261215b/lifecycle-validation.json'),JSON.stringify(report,null,2));console.log(report);
}finally{s?.close();}})().catch(e=>{console.error(e);process.exitCode=1;});
