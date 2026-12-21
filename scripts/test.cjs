'use strict';
const fs=require('node:fs'),path=require('node:path'),http=require('node:http'),assert=require('node:assert/strict');
const {setup}=require('./env.cjs'),root=setup();
const verify=require('./verify.cjs'),{createWikiServer}=require('../outputs/攻略站统计服务/server.cjs');
(async()=>{
 const verification=verify(),parent=fs.realpathSync(path.join(root,'work'));
 fs.mkdirSync(path.join(parent,'tests'),{recursive:true});const temp=fs.mkdtempSync(path.join(parent,'tests/git-migration-'));
 const previous=process.env.PUBLIC_ORIGIN;process.env.PUBLIC_ORIGIN='';
 const server=createWikiServer({root:path.join(root,'outputs/攻略站'),dataDir:path.join(temp,'data')});let checks=0;
 try{
  await new Promise((resolve,reject)=>{server.once('error',reject);server.listen(0,'127.0.0.1',resolve);});
  const origin='http://127.0.0.1:'+server.address().port;
  for(const locale of ['','en/'])for(const route of ['','planner/','statuses/','guide/systems/combat/','guide/monk/0/','updates/']){const r=await fetch(origin+'/'+locale+route);assert.equal(r.status,200);assert((await r.text()).includes('?v='+verification.siteVersion));checks++;}
  for(const endpoint of ['site-stats','planner/builds']){const r=await fetch(origin+'/api/'+endpoint);assert.equal(r.status,200);await r.json();checks++;}
  const post=(endpoint,headers)=>new Promise((resolve,reject)=>{const req=http.request(origin+'/api/'+endpoint,{method:'POST',headers:{...headers,'Content-Type':'application/json'}},res=>{let data='';res.on('data',b=>data+=b);res.on('end',()=>resolve({status:res.statusCode,json:()=>JSON.parse(data)}));});req.on('error',reject);req.end('{}');});
  for(const host of ['do.baizhigame.cn','dungekon.baizhigame.cn'])for(const endpoint of ['site-stats','planner/builds']){
   const r=await post(endpoint,{Host:host,Origin:'https://'+host});assert.equal(r.status,400,host+'/'+endpoint);const data=r.json();assert.equal(data.error,endpoint==='site-stats'?'visit_id':'owner_required');checks++;
   const bad=await post(endpoint,{Host:host,Origin:'https://example.org'});assert.equal(bad.status,403);checks++;
  }
  for(const route of ['planner-engine/worker.gd','server.cjs','.env','../work/private/secret']){const r=await fetch(origin+'/'+route);assert.equal(r.status,404);checks++;}
  fs.writeFileSync(path.join(root,'work/logs/repository-smoke-test.json'),JSON.stringify({passed:true,checks,siteVersion:verification.siteVersion,gameVersion:verification.gameVersion},null,2));
  console.log('Service smoke tests passed: '+checks+' checks');
 }finally{
  await new Promise(resolve=>server.close(resolve));server.closeAllConnections?.();
  if(previous===undefined)delete process.env.PUBLIC_ORIGIN;else process.env.PUBLIC_ORIGIN=previous;
  const physical=fs.realpathSync(temp);if(!physical.startsWith(parent+path.sep+'tests'+path.sep))throw Error('Unsafe cleanup target');fs.rmSync(physical,{recursive:true});
 }
})().catch(e=>{console.error(e.message);process.exitCode=1;});
