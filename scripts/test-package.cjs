'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),assert=require('node:assert/strict'),{execFileSync}=require('node:child_process');
const {setup}=require('./env.cjs'),root=setup(),children=require('./track-children.cjs')();
(async()=>{
 const version=require('../package.json').version,archive=path.join(root,'outputs/dowiki-v'+version+'-full.tar.gz'),tests=path.join(root,'work/tests');
 fs.mkdirSync(tests,{recursive:true});const temp=fs.mkdtempSync(path.join(tests,'full-package-'));let server;
 try{
  execFileSync('tar',['-xzf',archive,'-C',temp],{windowsHide:true,timeout:120000});
  const manifest=JSON.parse(fs.readFileSync(path.join(temp,'source-manifest.json')));
  for(const f of manifest.files){const file=path.resolve(temp,f.path);assert(file.startsWith(temp+path.sep));assert.equal(crypto.createHash('sha256').update(fs.readFileSync(file)).digest('hex'),f.sha256,f.path);assert(!f.path.startsWith('public/')||!/[.](gd|env|sqlite|key)$/.test(f.path));}
  const {createWikiServer}=require(path.join(temp,'server.cjs'));
  server=createWikiServer({root:path.join(temp,'public'),dataDir:path.join(temp,'test-data'),planner:{engine:path.join(temp,'planner-engine'),bin:process.env.PLANNER_GODOT,runtime:path.join(temp,'test-runtime')}});
  await new Promise((resolve,reject)=>{server.once('error',reject);server.listen(0,'127.0.0.1',resolve);});
  const origin='http://127.0.0.1:'+server.address().port;
  for(const route of ['/','/en/','/planner/','/en/planner/','/api/site-stats','/api/planner/builds']){const r=await fetch(origin+route);assert.equal(r.status,200,route);await r.arrayBuffer();}
  for(const route of ['/planner-engine/worker.gd','/source-manifest.json','/server.cjs']){const r=await fetch(origin+route);assert.equal(r.status,404,route);await r.arrayBuffer();}
  if(!process.env.PLANNER_GODOT)throw Error('Set PLANNER_GODOT to verify packaged calculation');
  const proof=JSON.parse(fs.readFileSync(path.join(temp,'planner-engine/provenance.json'))),vector='check-update-'+proof.gameVersion.split('.').at(-1).padStart(4,'0')+'.json';
  assert.equal(proof.gameVersion,manifest.gameVersion);const vectors=JSON.parse(fs.readFileSync(path.join(temp,'planner-engine',vector)));
  for(const v of vectors){const calc=await fetch(origin+'/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(v.input)});assert.equal(calc.status,200,v.name);assert.deepEqual(await calc.json(),v.expected,v.name);}
  const result={passed:true,sourceCommit:manifest.sourceCommit,siteVersion:manifest.siteVersion,gameVersion:manifest.gameVersion,filesVerified:manifest.files.length,engineVectors:vectors.map(v=>v.name),archiveBytes:fs.statSync(archive).size,sha256:crypto.createHash('sha256').update(fs.readFileSync(archive)).digest('hex')};
  fs.writeFileSync(path.join(root,'work/logs/repository-package-test.json'),JSON.stringify(result,null,2));console.log(JSON.stringify(result));
 }finally{
  if(server){await new Promise(resolve=>server.close(resolve));server.closeAllConnections?.();}
  await children.wait();
  for(let attempt=0;attempt<30;attempt++){try{const physical=fs.realpathSync(temp);assert(physical.startsWith(fs.realpathSync(tests)+path.sep));fs.rmSync(physical,{recursive:true});break;}catch(e){if(attempt===29)throw e;await new Promise(resolve=>setTimeout(resolve,200));}}
 }
})().catch(e=>{console.error(e.message);process.exitCode=1;});
