'use strict';
const fs=require('node:fs'),path=require('node:path'),{spawn}=require('node:child_process'),crypto=require('node:crypto');
function createPlannerService(options={}){
 const engine=options.engine||process.env.PLANNER_ENGINE||path.join(__dirname,'planner-engine'),bin=options.bin||process.env.PLANNER_GODOT||path.join(engine,process.platform==='win32'?'godot.exe':'godot'),root=options.root||path.join(__dirname,'public');
 const C=require(options.core||path.join(root,'planner-core.js')),d=JSON.parse(fs.readFileSync(path.join(root,'planner-data.zh-CN.json')));
 const runtime=options.runtime||process.env.PLANNER_RUNTIME||path.join(options.dataDir||path.dirname(engine),'planner-runtime');
 fs.mkdirSync(runtime,{recursive:true});for(const dir of ['tmp','cache','data','logs'])fs.mkdirSync(path.join(runtime,dir),{recursive:true});
 const maxRequests=Math.max(1,Math.min(64,Number(options.workerMaxRequests)||4)),idleMs=Math.max(20,Number(options.workerIdleMs)||60000);
 let child,ready=false,active=null,queue=[],cache=new Map(),inflight=new Map(),closed=false,bootTimer,idleTimer,retiring=false,completed=0;
 function removeRequest(job){if(job?.file){try{fs.unlinkSync(job.file);}catch{}job.file=null;}}
 function stop(error){const c=child;child=null;ready=false;retiring=false;completed=0;clearTimeout(bootTimer);clearTimeout(idleTimer);if(active){clearTimeout(active.timer);removeRequest(active);active.reject(error);active=null;}if(c)c.kill();for(const job of queue)job.reject(error);queue=[];}
 // Recycle only between complete requests. Keep pending requests and the result cache.
 // Waiting for exit before starting another worker avoids overlapping native heaps.
 function retire(){if(!child||active||retiring)return;retiring=true;ready=false;clearTimeout(idleTimer);child.kill();}
 function pump(){if(closed||!ready||active||!queue.length)return;clearTimeout(idleTimer);active=queue.shift();active.timer=setTimeout(()=>stop(Object.assign(Error('calculation_timeout'),{status:503})),20000);try{
  // Godot's Linux stdin reader splits long lines. Transfer the full payload through
  // a private request file; only its short, server-generated path uses stdin.
  active.file=path.join(runtime,'tmp','request-'+crypto.randomUUID()+'.json');fs.writeFileSync(active.file,JSON.stringify(active.build),{flag:'wx',mode:0o600});child.stdin.write('PLANNER_FILE '+active.file+'\n');
 }catch{stop(Object.assign(Error('engine_input'),{status:503}));}}
 function start(){if(child||closed)return;if(!fs.existsSync(bin)){stop(Object.assign(Error('engine_unavailable'),{status:503}));return;}
  child=spawn(bin,['--headless','--path',engine,'--script','worker.gd','--log-file',path.join(runtime,'logs/engine.log')],{windowsHide:true,stdio:['pipe','pipe','pipe'],env:{...process.env,TEMP:path.join(runtime,'tmp'),TMP:path.join(runtime,'tmp'),TMPDIR:path.join(runtime,'tmp'),XDG_DATA_HOME:path.join(runtime,'data'),XDG_CACHE_HOME:path.join(runtime,'cache'),APPDATA:path.join(runtime,'data'),LOCALAPPDATA:path.join(runtime,'data')}});
  const current=child;completed=0;retiring=false;let output='',stderr='';bootTimer=setTimeout(()=>stop(Object.assign(Error('engine_start_timeout'),{status:503})),45000);
  child.stdout.on('data',buf=>{if(child!==current)return;output+=buf.toString();if(output.length>8e6){stop(Object.assign(Error('engine_output'),{status:503}));return;}let pos;while((pos=output.indexOf('\n'))>=0){const line=output.slice(0,pos).trim();output=output.slice(pos+1);if(line==='PLANNER_READY'){ready=true;clearTimeout(bootTimer);pump();}else if(line.startsWith('PLANNER_RESULT ')&&active){const job=active;active=null;clearTimeout(job.timer);removeRequest(job);try{const r=JSON.parse(line.slice(15));if(r.error)throw Error(r.error);cache.set(job.key,{at:Date.now(),result:r});while(cache.size>128)cache.delete(cache.keys().next().value);job.resolve(r);}catch{job.reject(Object.assign(Error('calculation_failed'),{status:503}));}completed++;if(completed>=maxRequests)retire();else{pump();if(!active&&!queue.length)idleTimer=setTimeout(retire,idleMs);}}}});
  child.stderr.on('data',b=>{if(child!==current)return;stderr=(stderr+b.toString()).slice(-16000);fs.writeFileSync(path.join(runtime,'logs/engine-stderr.log'),stderr);if(/SCRIPT ERROR|Parse Error|Compile Error|Parse JSON failed/.test(stderr))stop(Object.assign(Error('engine_error'),{status:503}));});
  child.on('error',()=>{if(child===current)stop(Object.assign(Error('engine_unavailable'),{status:503}));});child.on('exit',(code,signal)=>{fs.appendFileSync(path.join(runtime,'logs/engine-lifecycle.jsonl'),JSON.stringify({at:new Date().toISOString(),pid:current.pid,code,signal,recycled:retiring&&child===current,completed})+'\n');if(child!==current)return;if(retiring){child=null;retiring=false;ready=false;completed=0;clearTimeout(bootTimer);if(!closed&&queue.length)start();}else stop(Object.assign(Error('engine_exit'),{status:503}));});child.stdin.on('error',()=>{});
 }
 async function calculate(input){if(closed)throw Object.assign(Error('service_closed'),{status:503});if(!input||typeof input!=='object'||Array.isArray(input)||input.v!==1||!d.classes.some(c=>c.id===input.c))throw Object.assign(Error('invalid_build'),{status:400});const build=C.normalize(d,input);build.w=C.context(d,build).weapon;build.n='';delete build.desc;const key=crypto.createHash('sha256').update(JSON.stringify(build)).digest('hex'),hit=cache.get(key);if(hit&&Date.now()-hit.at<3600000)return hit.result;
  if(inflight.has(key))return inflight.get(key);if(queue.length>=6)throw Object.assign(Error('busy'),{status:429});const result=new Promise((resolve,reject)=>queue.push({key,build,resolve,reject})),shared=result.finally(()=>inflight.delete(key));inflight.set(key,shared);start();pump();return shared;
 }
 return {calculate,close(){closed=true;stop(Object.assign(Error('service_closed'),{status:503}));cache.clear();}};
}
module.exports={createPlannerService};
