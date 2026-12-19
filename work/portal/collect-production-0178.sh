set -eu
/opt/nodejs/node-v22.24.0-linux-x64/bin/node <<'REPORT'
const fs=require('fs'),{execFileSync}=require('child_process'),backup='/opt/dungekon-wiki/backups/20261215-v1.21.0';
const show=(service,key)=>execFileSync('systemctl',['show',service,'-p',key,'--value'],{encoding:'utf8'}).trim();
console.log(JSON.stringify({production:JSON.parse(fs.readFileSync(backup+'/production-validation.json','utf8')),enginePreflight:JSON.parse(fs.readFileSync(backup+'/engine-preflight.json','utf8')),service:{active:show('dungekon-wiki','ActiveState'),release:show('dungekon-wiki','WorkingDirectory')},queue:{active:show('dungekon-queue','ActiveState'),enabled:show('dungekon-queue','UnitFileState')}},null,2));
REPORT
