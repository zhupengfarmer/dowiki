set -eu
archive=/opt/dungekon-wiki/wiki-v1.12.1-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.12.1
printf '%s  %s\n' 'b202dac5b90c337920f3052f0bc2240f78014596fa35226d7d137122b4717e4b' "$archive" | sha256sum -c -
test ! -e "$release"
mkdir -p "$release"
tar -xzf "$archive" -C "$release" --no-same-owner
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
"$nodebin" --check "$release/server.cjs"
"$nodebin" --check "$release/public/site.js"
"$nodebin" <<'NODE'
const fs=require('fs'),vm=require('vm');const dir='/opt/dungekon-wiki/releases/v1.12.1';const b={window:{}};vm.runInNewContext(fs.readFileSync(dir+'/public/data.js','utf8'),b);if(b.window.WIKI_DATA.updates[0].siteVersion!=='1.12.1'||b.window.WIKI_DATA.endgame.endless.layers.length!==2000)throw Error('Version mismatch');
NODE
mkdir -p /opt/dungekon-wiki/backups/20261212-v1.12.1
cp -a /etc/systemd/system/dungekon-wiki.service /opt/dungekon-wiki/backups/20261212-v1.12.1/dungekon-wiki.service
cp -a /etc/systemd/system/dungekon-wiki.service.d /opt/dungekon-wiki/backups/20261212-v1.12.1/service-overrides
curl -fsS http://127.0.0.1:3000/api/site-stats > /opt/dungekon-wiki/backups/20261212-v1.12.1/stats-before.json
mkdir -p /etc/systemd/system/dungekon-wiki.service.d
test ! -e /etc/systemd/system/dungekon-wiki.service.d/70-wiki-v1.12.1.conf
cat > /etc/systemd/system/dungekon-wiki.service.d/70-wiki-v1.12.1.conf <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.12.1
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.12.1/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.12.1/server.cjs
UNIT
systemctl daemon-reload
if ! systemctl restart dungekon-wiki; then
 mv /etc/systemd/system/dungekon-wiki.service.d/70-wiki-v1.12.1.conf /opt/dungekon-wiki/backups/20261212-v1.12.1/failed-override.conf
 systemctl daemon-reload
 systemctl restart dungekon-wiki
 exit 1
fi
if ! "$nodebin" <<'NODE'
const fs=require('fs');(async()=>{let after;for(let i=0;i<30;i++){try{const r=await fetch('http://127.0.0.1:3000/api/site-stats');if(r.ok){after=await r.json();break;}}catch{}await new Promise(r=>setTimeout(r,200));}if(!after)throw Error('Website did not become ready');const vm=require('vm'),b={window:{}};vm.runInNewContext(await(await fetch('http://127.0.0.1:3000/data.js')).text(),b);if(b.window.WIKI_DATA.updates[0].siteVersion!=='1.12.1')throw Error('Wrong active website');const before=JSON.parse(fs.readFileSync('/opt/dungekon-wiki/backups/20261212-v1.12.1/stats-before.json'));if(after.uniqueIps<before.uniqueIps||after.pageViews<before.pageViews)throw Error('Statistics regression');console.log(JSON.stringify({statsBefore:before,statsAfter:after}));for(const route of ['/','/updates/','/queue-monitor/','/guide/systems/zenith/','/world/uber/','/world/endless/','/tools/defense/','/guide/systems/combat/']){const r=await fetch('http://127.0.0.1:3000'+route);if(!r.ok)throw Error('Missing route '+route);}console.log('Website routes and preserved statistics verified');})().catch(e=>{console.error(e.message);process.exitCode=1;});
NODE
then
 mv /etc/systemd/system/dungekon-wiki.service.d/70-wiki-v1.12.1.conf /opt/dungekon-wiki/backups/20261212-v1.12.1/failed-override.conf
 systemctl daemon-reload
 systemctl restart dungekon-wiki
 exit 1
fi
systemctl is-active dungekon-wiki dungekon-queue
systemctl show dungekon-wiki -p ExecStart
date -u '+%Y-%m-%dT%H:%M:%SZ'
