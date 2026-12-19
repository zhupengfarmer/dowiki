set -eu
archive=/opt/dungekon-wiki/wiki-v1.12.0-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.12.0
printf '%s  %s\n' '8ffb071844fca97af911abd8cdb5d819a6b20154f27442500ef8e8eb7c27f7b3' "$archive" | sha256sum -c -
test ! -e "$release"
mkdir -p "$release"
tar -xzf "$archive" -C "$release" --no-same-owner
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
"$nodebin" --check "$release/server.cjs"
"$nodebin" --check "$release/public/site.js"
"$nodebin" <<'NODE'
const fs=require('fs'),vm=require('vm');const dir='/opt/dungekon-wiki/releases/v1.12.0';const b={window:{}};vm.runInNewContext(fs.readFileSync(dir+'/public/data.js','utf8'),b);if(b.window.WIKI_DATA.updates[0].siteVersion!=='1.12.0'||b.window.WIKI_DATA.endgame.endless.layers.length!==2000)throw Error('Version mismatch');
NODE
mkdir -p /opt/dungekon-wiki/backups/20261212-v1.12.0
cp -a /etc/systemd/system/dungekon-wiki.service /opt/dungekon-wiki/backups/20261212-v1.12.0/dungekon-wiki.service
curl -fsS http://127.0.0.1:3000/api/site-stats > /opt/dungekon-wiki/backups/20261212-v1.12.0/stats-before.json
mkdir -p /etc/systemd/system/dungekon-wiki.service.d
test ! -e /etc/systemd/system/dungekon-wiki.service.d/60-wiki-v1.12.0.conf
cat > /etc/systemd/system/dungekon-wiki.service.d/60-wiki-v1.12.0.conf <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.12.0
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.12.0/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.12.0/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.12.0/public
UNIT
systemctl daemon-reload
if ! systemctl restart dungekon-wiki; then
 mv /etc/systemd/system/dungekon-wiki.service.d/60-wiki-v1.12.0.conf /opt/dungekon-wiki/backups/20261212-v1.12.0/failed-override.conf
 systemctl daemon-reload
 systemctl restart dungekon-wiki
 exit 1
fi
"$nodebin" <<'NODE'
const fs=require('fs');(async()=>{let after;for(let i=0;i<30;i++){try{const r=await fetch('http://127.0.0.1:3000/api/site-stats');if(r.ok){after=await r.json();break;}}catch{}await new Promise(r=>setTimeout(r,200));}if(!after)throw Error('Website did not become ready');const before=JSON.parse(fs.readFileSync('/opt/dungekon-wiki/backups/20261212-v1.12.0/stats-before.json'));if(after.uniqueIps<before.uniqueIps||after.pageViews<before.pageViews)throw Error('Statistics regression');console.log(JSON.stringify({statsBefore:before,statsAfter:after}));for(const route of ['/','/updates/','/queue-monitor/','/guide/systems/zenith/','/world/uber/','/world/endless/']){const r=await fetch('http://127.0.0.1:3000'+route);if(!r.ok)throw Error('Missing route '+route);}console.log('Website routes and preserved statistics verified');})().catch(e=>{console.error(e.message);process.exitCode=1;});
NODE
systemctl is-active dungekon-wiki dungekon-queue
systemctl show dungekon-wiki -p ExecStart
date -u '+%Y-%m-%dT%H:%M:%SZ'
