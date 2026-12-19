set -eu
test -x /usr/bin/env
cat > /etc/systemd/system/dungekon-wiki.service.d/60-wiki-v1.12.0.conf <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.12.0
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.12.0/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.12.0/server.cjs
UNIT
systemctl daemon-reload
systemctl restart dungekon-wiki
if ! /opt/nodejs/node-v22.24.0-linux-x64/bin/node <<'NODE'
const fs=require('fs'),vm=require('vm');(async()=>{let after;for(let i=0;i<30;i++){try{const r=await fetch('http://127.0.0.1:3000/api/site-stats');if(r.ok){after=await r.json();break;}}catch{}await new Promise(r=>setTimeout(r,200));}if(!after)throw Error('Website not ready');const b={window:{}};vm.runInNewContext(await(await fetch('http://127.0.0.1:3000/data.js')).text(),b);if(b.window.WIKI_DATA.updates[0].siteVersion!=='1.12.0')throw Error('Old website root');const before=JSON.parse(fs.readFileSync('/opt/dungekon-wiki/backups/20261212-v1.12.0/stats-before.json'));if(after.uniqueIps<before.uniqueIps||after.pageViews<before.pageViews)throw Error('Statistics regression');console.log(JSON.stringify({version:'1.12.0',statsBefore:before,statsAfter:after}));for(const route of ['/','/updates/','/queue-monitor/','/guide/systems/zenith/','/world/uber/','/world/endless/']){const r=await fetch('http://127.0.0.1:3000'+route);if(!r.ok)throw Error('Missing route '+route);}console.log('All six routes passed');})().catch(e=>{console.error(e.message);process.exitCode=1;});
NODE
then
 mv /etc/systemd/system/dungekon-wiki.service.d/60-wiki-v1.12.0.conf /opt/dungekon-wiki/backups/20261212-v1.12.0/failed-override.conf
 systemctl daemon-reload
 systemctl restart dungekon-wiki
 exit 1
fi
systemctl is-active dungekon-wiki dungekon-queue
date -u '+%Y-%m-%dT%H:%M:%SZ'
