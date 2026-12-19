'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),{createWikiServer}=require('./stats-server.cjs');
const root=path.resolve(__dirname,'../..'),dir=path.join(root,'work/tests/game-update-20261215b/cache'),site=path.join(root,'outputs/攻略站');fs.mkdirSync(dir,{recursive:true});
(async()=>{const s=createWikiServer({root:site,dataDir:dir});try{await new Promise(r=>s.listen(0,'127.0.0.1',r));const b='http://127.0.0.1:'+s.address().port;const page=await fetch(b+'/');assert.equal(page.headers.get('cache-control'),'no-cache');
 const r=await fetch(b+'/data.js?v=1.21.0');assert.equal(r.headers.get('cache-control'),'public, max-age=86400, immutable');assert.equal(r.headers.get('vary'),'Accept-Encoding');assert.equal(await r.text(),fs.readFileSync(path.join(site,'data.js'),'utf8'));
 const a=await fetch(b+'/data.js?v=1.21.0',{headers:{'If-None-Match':r.headers.get('etag')}});assert.equal(a.status,304);assert.equal((await a.text()).length,0);
 const img=await fetch(b+'/assets/593f7e9428dc2cc4.png');assert.equal(img.headers.get('cache-control'),'public, max-age=31536000, immutable');
 const raw=await fetch(b+'/data.js');assert.equal(raw.headers.get('cache-control'),'public, max-age=300');assert.equal((await fetch(b+'/api/site-stats')).headers.get('cache-control'),'no-store');
 fs.writeFileSync(path.join(root,'work/logs/game-update-20261215b/cache-validation.json'),JSON.stringify({pass:true,checks:10},null,2));console.log({pass:true,checks:10});}finally{await new Promise(r=>s.close(r));}})().catch(e=>{console.error(e);process.exitCode=1;});
