set -eu
release=/opt/dungekon-wiki/releases/v1.19.0
runtime=/var/lib/dungekon-wiki/systemd-test-v1.19.0
install -d -m 755 -o dungekon -g dungekon "$runtime"
systemd-run --unit=dungekon-wiki-1190-test --property=User=dungekon --property=Group=dungekon --property=ProtectSystem=strict --property=ProtectHome=true --property=PrivateTmp=true --property=NoNewPrivileges=true --property=ReadWritePaths="$runtime" /usr/bin/env WIKI_ROOT="$release/public" STATS_DATA_DIR="$runtime" PLANNER_RUNTIME="$runtime/engine" PORT=3001 HOST=127.0.0.1 /opt/nodejs/node-v22.24.0-linux-x64/bin/node "$release/server.cjs"
trap 'systemctl stop dungekon-wiki-1190-test || true' EXIT
sleep 1
/opt/nodejs/node-v22.24.0-linux-x64/bin/node - "$release" <<'TEST'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),release=process.argv[2];(async()=>{for(const v of JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-update-0176.json')))){const t=Date.now(),r=await fetch('http://127.0.0.1:3001/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(v.input)}),out=await r.json();console.log(JSON.stringify({name:v.name,status:r.status,ms:Date.now()-t,error:out.error,version:out.version}));if(r.ok)assert.deepEqual(out,v.expected,v.name);else process.exitCode=1;} })().catch(e=>{console.error(e);process.exitCode=1;});
TEST
