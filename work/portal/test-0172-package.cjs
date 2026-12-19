'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');const root=path.resolve(__dirname,'../..'),fixture=path.join(root,'work/tests/packaged-0172');
const checks=[];function check(name,pass){checks.push({name,pass:!!pass});if(!pass)throw Error(name);}
const {createWikiServer}=require(path.join(fixture,'server.cjs'));let server;
async function main(){try{
 check('Release starts with no visitor database',!fs.existsSync(path.join(fixture,'data')));
 server=createWikiServer();await new Promise(r=>server.listen(0,'127.0.0.1',r));const base='http://127.0.0.1:'+server.address().port;
 for(const p of ['/','/updates/','/guide/systems/version-0172/','/guide/knight/7/','/guide/monk/7/','/guide/elementalist/7/','/guide/assassin/7/','/guide/mage/7/','/guide/ranger/7/']){const r=await fetch(base+p);check('Packaged page '+p,r.status===200&&(await r.text()).includes('stats.js'));}
 let v=await(await fetch(base+'/api/site-stats')).json();check('Production statistics initialize at zero',v.uniqueIps===0&&v.pageViews===0);
 const r=await fetch(base+'/api/site-stats',{method:'POST',headers:{'content-type':'application/json'},body:JSON.stringify({id:crypto.randomUUID()})});v=await r.json();check('Packaged statistics backend works',r.status===200&&v.uniqueIps===1&&v.pageViews===1);
 check('Packaged private database is not served',(await fetch(base+'/data/visits.sqlite')).status===404);
 }finally{if(server?.listening)await new Promise(r=>server.close(r));const result={siteVersion:'1.11.0',gameVersion:'0.53.172',passed:checks.filter(c=>c.pass).length,total:13,checks};fs.writeFileSync(path.join(root,'work/logs/game-update-20261212/package-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({passed:result.passed,total:result.total}));}}
main().catch(e=>{console.error(e);process.exitCode=1;});
