'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),assert=require('assert/strict');
const {createWikiServer,normalizedIP,clientIP,trustedNetworks}=require('./stats-server.cjs');
const root=path.resolve(__dirname,'../..'),fixture=path.join(root,'work/tests/derived-effects-20261212/statistics-unit',crypto.randomUUID()),logs=path.join(root,'work/logs/derived-effects-20261212');
fs.mkdirSync(fixture,{recursive:true});const checks=[];function check(name,test){assert.ok(test,name);checks.push({name,pass:true});}
const id=()=>crypto.randomUUID();let server;
async function open(name,trustedProxyCidrs=''){server=createWikiServer({root:path.join(root,'outputs/攻略站'),dataDir:path.join(fixture,name),trustedProxyCidrs});await new Promise(r=>server.listen(0,'127.0.0.1',r));return 'http://127.0.0.1:'+server.address().port;}
async function close(){if(server?.listening)await new Promise(r=>server.close(r));server=null;}
async function main(){try{
 check('IPv4-mapped address canonicalized',normalizedIP('::ffff:127.0.0.1')==='127.0.0.1'&&normalizedIP('::ffff:7f00:1')==='127.0.0.1');check('IPv6 text canonicalized',normalizedIP('2001:0db8:0:0:0:0:0:1')==='2001:db8::1');
 const proxy=trustedNetworks('127.0.0.0/8,::1/128');check('Trusted proxy chain stops at first untrusted hop',clientIP({socket:{remoteAddress:'127.0.0.1'},headers:{'x-forwarded-for':'192.0.2.123,198.51.100.2'}},proxy)==='198.51.100.2');
 let base=await open('direct'),send=(event,headers={})=>fetch(base+'/api/site-stats',{method:'POST',headers:{'content-type':'application/json',...headers},body:JSON.stringify({id:event})});
 let r=await fetch(base+'/api/site-stats'),value=await r.json();check('Statistics start at zero and GET never counts',value.uniqueIps===0&&value.pageViews===0);check('Live totals are never cached',r.headers.get('cache-control')==='no-store');
 const first=id();value=await(await send(first)).json();check('First visit increments both',value.uniqueIps===1&&value.pageViews===1);
 value=await(await send(first)).json();check('Retry ID is idempotent',value.pageViews===1);
 value=await(await send(id(),{'x-forwarded-for':'203.0.113.1'})).json();check('Untrusted forwarded IP ignored',value.uniqueIps===1&&value.pageViews===2);
 await Promise.all(Array.from({length:50},()=>send(id())));value=await(await fetch(base+'/api/site-stats')).json();check('Concurrent visits persist without lost updates',value.pageViews===52&&value.uniqueIps===1);
 r=await send(id(),{origin:'https://other.invalid'});check('Cross-site post rejected',r.status===403);r=await send('bad');check('Malformed event rejected',r.status===400);
 r=await fetch(base+'/api/site-stats',{method:'POST',headers:{'content-type':'application/json'},body:'x'.repeat(1025)});check('Oversized post rejected',r.status===413);
 r=await fetch(base+'/api/site-stats',{method:'POST',headers:{'content-type':'text/plain'},body:'{}'});check('Simple cross-origin form payload rejected',r.status===415);
 r=await fetch(base+'/api/site-stats',{method:'DELETE'});check('Destructive API methods unavailable',r.status===405);
 value=await(await fetch(base+'/api/site-stats')).json();check('Rejected traffic does not increment',value.pageViews===52);
 r=await fetch(base+'/updates/');check('Nested Wiki pages served',r.status===200&&(await r.text()).includes('stats.js'));r=await fetch(base+'/stats.js');check('Client served with JS MIME',r.status===200&&r.headers.get('content-type').includes('javascript'));
 r=await fetch(base+'/server.cjs');check('Server source not exposed',r.status===404);r=await fetch(base+'/api/../%2e%2e%2fdata/visits.sqlite');check('Private data unreachable',r.status===404);
 await close();base=await open('direct');value=await(await fetch(base+'/api/site-stats')).json();check('Restart preserves counts',value.uniqueIps===1&&value.pageViews===52);await close();
 base=await open('proxy','127.0.0.0/8');r=await send(id(),{'x-forwarded-for':'invalid-address'});check('Invalid trusted forwarded address rejected',r.status===400);const repeat=id();value=await(await send(repeat,{'x-forwarded-for':'203.0.113.11'})).json();check('Trusted reverse proxy visitor one',value.uniqueIps===1&&value.pageViews===1);
 value=await(await send(repeat,{'x-forwarded-for':'203.0.113.12'})).json();check('Different IP counts independently even with reused event ID',value.uniqueIps===2&&value.pageViews===2);
 value=await(await send(id(),{'x-forwarded-for':'203.0.113.11'})).json();check('Same IP refresh increments only page views',value.uniqueIps===2&&value.pageViews===3);
 value=await(await send(id(),{'x-forwarded-for':'2001:db8:0:0:0:0:0:1'})).json();value=await(await send(id(),{'x-forwarded-for':'2001:db8::1'})).json();check('Equivalent IPv6 deduplicates',value.uniqueIps===3&&value.pageViews===5);
 check('No raw IPs stored',!fs.readFileSync(path.join(fixture,'proxy/visits.sqlite')).includes(Buffer.from('203.0.113.11'))&&!fs.readFileSync(path.join(fixture,'proxy/visits.sqlite-wal')).includes(Buffer.from('203.0.113.11')));
 }finally{await close();const result={siteVersion:'1.11.3',gameVersion:'0.53.172',passed:checks.length,total:26,checks};fs.writeFileSync(path.join(logs,'statistics-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({passed:result.passed,total:result.total}));}}
main().catch(e=>{console.error(e);process.exitCode=1;});
