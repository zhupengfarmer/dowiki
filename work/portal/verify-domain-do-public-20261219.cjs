'use strict';
const fs=require('fs'),assert=require('assert/strict');
(async()=>{
 const results=[];
 for(const host of ['do.baizhigame.cn','dungekon.baizhigame.cn']){
  const origin='https://'+host;
  for(const route of ['/','/en/','/planner/','/guide/systems/combat/','/api/site-stats','/api/planner/builds','/assets/creator-coffee-qr.png']){
   const r=await fetch(origin+route,{signal:AbortSignal.timeout(20000)});assert.equal(r.status,200,origin+route);await r.arrayBuffer();
   results.push({url:origin+route,status:r.status});
  }
  const r=await fetch('http://'+host+'/',{redirect:'manual'});assert.equal(r.status,301);assert.equal(r.headers.get('location'),origin+'/');
 }
 fs.writeFileSync('work/logs/domain-do-20261219/public-acceptance.json',JSON.stringify({passed:true,results},null,2));
 console.log('Public client: both domains, HTTPS certificates, 14 pages/APIs/assets, HTTP redirects passed');
})().catch(e=>{console.error(e);process.exitCode=1;});
