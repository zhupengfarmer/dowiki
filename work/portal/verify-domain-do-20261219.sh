set -eu
printf 'RENEWAL HOOK\n'
grep -E 'hook|authenticator|webroot_path|do.baizhigame.cn =' /etc/letsencrypt/renewal/do.baizhigame.cn.conf
printf '\nPUBLIC HTTPS AND API CHECKS\n'
/opt/nodejs/node-v22.24.0-linux-x64/bin/node - <<'VERIFY'
const fs=require('fs'),assert=require('assert/strict');
const vector=JSON.parse(fs.readFileSync('/opt/dungekon-wiki/releases/v1.23.0/planner-engine/check-update-0180.json'))[0];
(async()=>{
 const results=[];
 for(const host of ['do.baizhigame.cn','dungekon.baizhigame.cn']){
  const origin='https://'+host;
  const redirect=await fetch('http://'+host+'/guide/systems/combat/?domain-test=1',{redirect:'manual'});
  assert.equal(redirect.status,301);assert.equal(redirect.headers.get('location'),origin+'/guide/systems/combat/?domain-test=1');
  let pages=0;
  for(const lang of ['','en/'])for(const route of ['','planner/','statuses/','guide/systems/combat/','guide/monk/0/','updates/']){
   const r=await fetch(origin+'/'+lang+route);assert.equal(r.status,200);assert((await r.text()).includes('?v=1.23.0'));pages++;
  }
  for(const file of ['site.css?v=1.23.0','site.js?v=1.23.0','data.js?v=1.23.0','en/data.js?v=1.23.0','assets/creator-coffee-qr.png'])assert.equal((await fetch(origin+'/'+file)).status,200,file);
  const stats=await(await fetch(origin+'/api/site-stats')).json();assert.equal(stats.enabled,true);
  const gallery=await(await fetch(origin+'/api/planner/builds')).json();assert(Array.isArray(gallery.items));
  for(const [route,expectedError,status] of [['/api/site-stats','visit_id',400],['/api/planner/builds','owner_required',400],['/api/planner/calculate','content_type',415]]){
   const headers={Origin:origin,'Sec-Fetch-Site':'same-origin',...(route.endsWith('calculate')?{}:{'Content-Type':'application/json'})};
   const r=await fetch(origin+route,{method:'POST',headers,body:'{}'});assert.equal(r.status,status);assert.equal((await r.json()).error,expectedError);
   const bad=await fetch(origin+route,{method:'POST',headers:{Origin:'https://example.org','Content-Type':'application/json'},body:'{}'});assert.equal(bad.status,403);assert.equal((await bad.json()).error,'origin');
  }
  let computed=false,retries=0;
  for(let attempt=0;attempt<31;attempt++){
   const r=await fetch(origin+'/api/planner/calculate',{method:'POST',headers:{Origin:origin,'Sec-Fetch-Site':'same-origin','Content-Type':'application/json'},body:JSON.stringify(vector.input)});
   const value=await r.json();if(r.status===429&&value.error==='busy'){retries++;await new Promise(resolve=>setTimeout(resolve,2000));continue;}
   assert.equal(r.status,200,JSON.stringify(value));assert.deepEqual(value,vector.expected);computed=true;break;
  }
  assert(computed,'planner calculation timed out');
  results.push({host,https:true,httpRedirect:true,pages,assets:5,stats:true,gallery:true,originValidation:true,engineVector:vector.name,busyRetries:retries});
  console.log(JSON.stringify(results.at(-1)));
 }
 fs.writeFileSync('/opt/dungekon-wiki/backups/20261219-domain-do/acceptance.json',JSON.stringify({passed:true,results},null,2));
 console.log('All domain acceptance checks passed');
})().catch(e=>{console.error(e);process.exitCode=1});
VERIFY
