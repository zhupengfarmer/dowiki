'use strict';
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict');
const {setup}=require('./env.cjs'),root=setup(),children=require('./track-children.cjs')();
const {createPlannerService}=require('../outputs/攻略站统计服务/planner-service.cjs');
(async()=>{
 const proofPath=path.join(root,'work/deps/planner-engine/provenance.json');if(fs.existsSync(proofPath)&&JSON.parse(fs.readFileSync(proofPath)).gameVersion==='0.53.181'){await require('./test-planner-0181.cjs')();}
 if(fs.existsSync(proofPath)&&JSON.parse(fs.readFileSync(proofPath)).gameVersion==='0.53.182')await require('./test-planner-0182.cjs')();
 process.env.PLANNER_GODOT||='E:/codex/workspace/地下城/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe';
 const tests=path.join(root,'work/tests');fs.mkdirSync(tests,{recursive:true});const temp=fs.mkdtempSync(path.join(tests,'git-engine-'));
 const engine=path.join(root,'work/deps/planner-engine'),planner=createPlannerService({engine,bin:process.env.PLANNER_GODOT,root:path.join(root,'outputs/攻略站'),runtime:temp});
 try{
  const vectors=JSON.parse(fs.readFileSync(path.join(engine,'check-update-'+JSON.parse(fs.readFileSync(proofPath)).gameVersion.split('.').at(-1).padStart(4,'0')+'.json'))),results=[];
  for(const v of vectors){const result=await planner.calculate(v.input);assert.deepEqual(result,v.expected,v.name);results.push({name:v.name,passed:true});console.log('Matched: '+v.name);}
  fs.writeFileSync(path.join(root,'work/logs/repository-engine-test.json'),JSON.stringify({passed:true,vectors:results},null,2));
 }finally{
  planner.close();
  await children.wait();
  // The process exit is asynchronous; avoid deleting a directory still held by Godot.
  const deadline=Date.now()+5000;while(Date.now()<deadline){try{const physical=fs.realpathSync(temp);assert(physical.startsWith(fs.realpathSync(tests)+path.sep));fs.rmSync(physical,{recursive:true});break;}catch(e){if(Date.now()+200>=deadline)throw e;await new Promise(r=>setTimeout(r,200));}}
 }
})().catch(e=>{console.error(e.message);process.exitCode=1;});
