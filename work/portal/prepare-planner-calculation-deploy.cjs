'use strict';
const fs=require('fs'),path=require('path'),root=path.resolve(__dirname,'../..'),version=process.argv[2]||'1.15.0',manifest=JSON.parse(fs.readFileSync(path.join(root,'outputs/攻略站-v'+version+'-交付清单.json'),'utf8').replace(/^\uFEFF/,''));
let s=fs.readFileSync(path.join(__dirname,'deploy-v1.14.1.sh'),'utf8').replaceAll('1.14.1',version).replace('expected=2ba27a8ea500a63c2430f9a1b55b0a575196aa6ff7e67bd1b6b453ea8f389833','expected='+manifest.sha256);
const preflight=`
chmod 755 "$release/planner-engine/godot"
mkdir -p /var/lib/dungekon-wiki/planner-runtime/tmp /var/lib/dungekon-wiki/planner-runtime/cache /var/lib/dungekon-wiki/planner-runtime/data /var/lib/dungekon-wiki/planner-runtime/logs
chown -R dungekon:dungekon /var/lib/dungekon-wiki/planner-runtime
timeout 40s runuser -u dungekon -- env PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime "$nodebin" - "$release" <<'PREFLIGHT'
const path=require('path'),fs=require('fs'),assert=require('assert/strict'),release=process.argv[2],{createPlannerService}=require(path.join(release,'planner-service.cjs')),service=createPlannerService({root:path.join(release,'public'),engine:path.join(release,'planner-engine')});
(async()=>{try{const reports=[];for(const name of ['check.json','check-large.json']){const vector=JSON.parse(fs.readFileSync(path.join(release,'planner-engine',name))),r=await service.calculate(vector.input),actual={stats:r.stats,skills:r.skills.map(k=>k&&({id:k.id,total:k.total,primary:k.primary,cdMs:k.cdMs,elements:k.elements})),pet:r.pet.map(k=>({damage:k.damage,elements:k.elements,icdMs:k.icdMs}))};assert.deepEqual(actual,vector.expected);reports.push({pass:true,name,bytes:Buffer.byteLength(JSON.stringify(vector.input)),gameVersion:r.gameVersion,version:r.version,skills:actual.skills});}fs.writeFileSync('/var/lib/dungekon-wiki/planner-runtime/preflight.json',JSON.stringify(reports));console.log('Linux engine matches both Windows game calculation vectors');}finally{service.close();}})().catch(e=>{console.error(e);process.exitCode=1;});
PREFLIGHT
`;
s=s.replace('rollback() {',preflight+'\nrollback() {');
s=s.replace('Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v'+version+'/public','Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v'+version+'/public\nEnvironment=PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime');
s=s.replace('DEPLOY_OK=1',`
"$nodebin" - "$release" <<'API'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),release=process.argv[2],vector=JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check.json')));
(async()=>{const response=await fetch('http://127.0.0.1:3000/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(vector.input)});assert.equal(response.status,200);const r=await response.json();assert.equal(r.version,'${version}');assert.equal(r.skills[0].total,vector.expected.skills[0].total);const gallery=await fetch('http://127.0.0.1:3000/api/planner/builds');assert.equal(gallery.status,200);assert(Array.isArray((await gallery.json()).items));console.log('Production calculation and gallery APIs verified');})().catch(e=>{console.error(e);process.exitCode=1;});
API
for private_route in /planner-engine/check.json /planner-engine/core/sim.gd /planner-engine/godot /planner-service.cjs /planner-gallery-service.cjs; do
  test "$(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:3000$private_route)" = 404
done
DEPLOY_OK=1`);
fs.writeFileSync(path.join(__dirname,'deploy-v'+version+'.sh'),s);console.log({version,sha256:manifest.sha256});
