set -eu
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory
test "$(systemctl is-active dungekon-queue)" = inactive
test "$(systemctl is-enabled dungekon-queue)" = disabled
/opt/nodejs/node-v22.24.0-linux-x64/bin/node - <<'CHECK'
const fs=require('fs'),vm=require('vm'),path=require('path'),assert=require('assert/strict'),release='/opt/dungekon-wiki/releases/v1.19.0';
(async()=>{for(const locale of ['','en/']){const box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(release,'public',locale,'data.js'),'utf8'),box);assert.equal(box.window.WIKI_DATA.version,'0.53.176');assert.equal(box.window.WIKI_DATA.updates[0].siteVersion,'1.19.0');for(const route of ['planner/','guide/systems/cube/','guide/systems/version-0176/','updates/']){const r=await fetch('http://127.0.0.1:3000/'+locale+route);assert.equal(r.status,200);assert((await r.text()).includes('1.19.0'));}}
const first=JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-update-0176.json')))[0],r=await fetch('http://127.0.0.1:3000/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(first.input)});const actual=await r.json();assert.equal(r.status,200,actual.error);assert.deepEqual(actual,first.expected);console.log(JSON.stringify({pass:true,siteVersion:'1.19.0',gameVersion:'0.53.176',engineVersion:actual.version,representativeCalculation:first.name}));})().catch(e=>{console.error(e);process.exitCode=1;});
CHECK
