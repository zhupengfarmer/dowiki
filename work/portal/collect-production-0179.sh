set -eu
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = /opt/dungekon-wiki/releases/v1.22.0
test "$(systemctl is-active dungekon-wiki)" = active
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
/opt/nodejs/node-v22.24.0-linux-x64/bin/node - <<'VERIFY'
const fs=require('fs'),p='/opt/dungekon-wiki/backups/20261217-v1.22.0/';const production=JSON.parse(fs.readFileSync(p+'production-validation.json')),native=JSON.parse(fs.readFileSync(p+'engine-preflight.json'));if(!production.pass||native.length!==19||native.some(r=>!r.pass))process.exit(1);console.log(JSON.stringify({release:'1.22.0',gameVersion:'0.53.179',service:'active',queue:'disabled',production,native},null,2));
VERIFY
