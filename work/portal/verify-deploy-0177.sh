set -eu
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = /opt/dungekon-wiki/releases/v1.20.0
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
/opt/nodejs/node-v22.24.0-linux-x64/bin/node - <<'CHECK'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),p='/opt/dungekon-wiki/backups/20261215-v1.20.0';
const report=JSON.parse(fs.readFileSync(path.join(p,'production-validation.json'))),preflight=JSON.parse(fs.readFileSync(path.join(p,'engine-preflight.json')));
assert(report.pass&&preflight.length===20&&preflight.every(x=>x.pass));
const log='/var/lib/dungekon-wiki/planner-runtime/logs/engine-lifecycle.jsonl',rows=fs.existsSync(log)?fs.readFileSync(log,'utf8').trim().split('\n').filter(Boolean).map(x=>JSON.parse(x)):[];
console.log('PRODUCTION_JSON '+JSON.stringify({...report,gameVersion:'0.53.177',engineVersion:'1.20.0',linuxPreflight:preflight,workerRecycles:rows.filter(x=>x.recycled).length,queueDisabled:true}));
CHECK
test ! -e /var/lib/dungekon-wiki/preflight-v1.20.0
test ! -e /opt/dungekon-wiki/wiki-v1.20.0-upload.tar.gz
