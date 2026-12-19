set -eu
archive=/opt/dungekon-wiki/wiki-v1.17.4-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.17.4
backup=/opt/dungekon-wiki/backups/20261213-v1.17.4
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.17.4.conf
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
expected=6b658bf1fecc4f6e9e3fff2b3337990ec07076080dceb1187d4eccbde5e1e1ca
printf '%s  %s\n' "$expected" "$archive" | sha256sum -c -
test ! -e "$release"
test ! -e "$backup"
test ! -e "$override"
mkdir -p "$release" "$backup"
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-before.json"
systemctl cat dungekon-wiki > "$backup/previous-unit.txt"
"$nodebin" - "$backup" <<'DATABASE_BACKUP'
const fs=require('fs'),path=require('path'),{DatabaseSync}=require('node:sqlite'),backup=process.argv[2];for(const name of ['visits.sqlite','builds.sqlite']){const source=path.join('/var/lib/dungekon-wiki',name);if(!fs.existsSync(source))continue;const db=new DatabaseSync(source,{readOnly:true});try{db.exec("VACUUM INTO '"+path.join(backup,name).replaceAll("'","''")+"'");}finally{db.close();}}console.log('Persistent databases backed up');
DATABASE_BACKUP
sha256sum /var/lib/dungekon-wiki/ip-hash.key > "$backup/stats-key.sha256"
tar -xzf "$archive" -C "$release" --no-same-owner
find "$release" -type d -exec chmod 755 {} +
find "$release" -type f -exec chmod 644 {} +
"$nodebin" --check "$release/server.cjs"
"$nodebin" --check "$release/public/site.js"
"$nodebin" --check "$release/public/en/site.js"
grep -q 'siteVersion":"1.17.4' "$release/public/data.js"
grep -q 'siteVersion":"1.17.4' "$release/public/en/data.js"
grep -q 'WIKI_FEATURE_STYLES_END' "$release/public/site.css"

chmod 755 "$release/planner-engine/godot"
mkdir -p /var/lib/dungekon-wiki/planner-runtime/tmp /var/lib/dungekon-wiki/planner-runtime/cache /var/lib/dungekon-wiki/planner-runtime/data /var/lib/dungekon-wiki/planner-runtime/logs
chown -R dungekon:dungekon /var/lib/dungekon-wiki/planner-runtime
timeout 40s runuser -u dungekon -- env PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime "$nodebin" - "$release" <<'PREFLIGHT'
const path=require('path'),fs=require('fs'),assert=require('assert/strict'),release=process.argv[2],{createPlannerService}=require(path.join(release,'planner-service.cjs')),service=createPlannerService({root:path.join(release,'public'),engine:path.join(release,'planner-engine')});
(async()=>{try{const reports=[];for(const name of ['check.json','check-large.json','check-fan-pet.json']){const vector=JSON.parse(fs.readFileSync(path.join(release,'planner-engine',name))),r=await service.calculate(vector.input),actual={stats:r.stats,skills:r.skills.map(k=>k&&({id:k.id,total:k.total,primary:k.primary,cdMs:k.cdMs,elements:k.elements})),pet:r.pet.map(k=>({damage:k.damage,elements:k.elements,icdMs:k.icdMs}))};assert.deepEqual(name==='check-fan-pet.json'?r:actual,vector.expected);reports.push({pass:true,name,bytes:Buffer.byteLength(JSON.stringify(vector.input)),gameVersion:r.gameVersion,version:r.version,skills:actual.skills});}fs.writeFileSync('/var/lib/dungekon-wiki/planner-runtime/preflight.json',JSON.stringify(reports));console.log('Linux engine matches all three Windows game calculation vectors');}finally{service.close();}})().catch(e=>{console.error(e);process.exitCode=1;});
PREFLIGHT

rollback() {
  code=$?
  if [ "${DEPLOY_OK:-0}" != 1 ]; then
    rm -f "$override"
    systemctl daemon-reload || true
    systemctl restart dungekon-wiki || true
  fi
  exit "$code"
}
trap rollback EXIT
cat > "$override" <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.17.4
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.17.4/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.17.4/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.17.4/public
Environment=PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime
UNIT
systemctl daemon-reload
systemctl restart dungekon-wiki
ready=0
for attempt in $(seq 1 30); do
  if curl -fsS -o /dev/null http://127.0.0.1:3000/api/site-stats; then ready=1; break; fi
  sleep 0.5
done
test "$ready" = 1
test "$(systemctl is-active dungekon-wiki)" = active
for prefix in '' /en; do
  for route in / /planner/ /updates/ /statuses/ /classes/paragon/ /enemies/ability/AirWarlordDamageUp/ /guide/ /guide/monk/3/ /guide/systems/combat/ /guide/systems/loot-filter/ /guide/systems/trading/ /guide/systems/version-0174/ /world/endless/ /shop/ /tools/defense/; do
    curl -fsS -o /dev/null "http://127.0.0.1:3000$prefix$route"
  done
done
status=$(curl -s -o "$backup/english-404.html" -w '%{http_code}' http://127.0.0.1:3000/en/not-a-real-page/)
test "$status" = 404
grep -q 'lang="en"' "$backup/english-404.html"
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-after.json"
"$nodebin" - "$backup/stats-before.json" "$backup/stats-after.json" <<'NODE'
const fs=require('fs');const a=JSON.parse(fs.readFileSync(process.argv[2])),b=JSON.parse(fs.readFileSync(process.argv[3]));if(b.uniqueIps<a.uniqueIps||b.pageViews<a.pageViews)throw Error('Statistics regressed');console.log(JSON.stringify({statsBefore:a,statsAfter:b}));
NODE
for lang in zh-CN en; do
  curl -fsS -D "$backup/planner-$lang.headers" -o "$backup/planner-$lang.json" "http://127.0.0.1:3000/planner-data.$lang.json"
  grep -qi 'content-type: application/json' "$backup/planner-$lang.headers"
done
"$nodebin" - "$backup/planner-zh-CN.json" "$backup/planner-en.json" <<'NODE'
const fs=require('fs');for(const f of process.argv.slice(2)){const d=JSON.parse(fs.readFileSync(f));if(d.build!=='0.53.174'||Object.keys(d.skills).length!==274)throw Error('Planner data mismatch');}
NODE
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
systemctl show dungekon-wiki -p WorkingDirectory -p ExecStart

"$nodebin" - "$release" <<'API'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),release=process.argv[2],vector=JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check.json')));
(async()=>{const response=await fetch('http://127.0.0.1:3000/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(vector.input)});assert.equal(response.status,200);const r=await response.json();assert.equal(r.version,'1.17.4');assert.equal(r.skills[0].total,vector.expected.skills[0].total);const gallery=await fetch('http://127.0.0.1:3000/api/planner/builds');assert.equal(gallery.status,200);assert(Array.isArray((await gallery.json()).items));console.log('Production calculation and gallery APIs verified');})().catch(e=>{console.error(e);process.exitCode=1;});
API
for private_route in /planner-engine/check.json /planner-engine/core/sim.gd /planner-engine/godot /planner-service.cjs /planner-gallery-service.cjs; do
  test "$(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:3000$private_route)" = 404
done
sha256sum -c "$backup/stats-key.sha256"
"$nodebin" - "$backup" <<'PERSISTENCE'
const path=require('path'),assert=require('assert/strict'),{DatabaseSync}=require('node:sqlite'),backup=process.argv[2];
const old=new DatabaseSync(path.join(backup,'builds.sqlite'),{readOnly:true}),cur=new DatabaseSync('/var/lib/dungekon-wiki/builds.sqlite',{readOnly:true});try{const tables=old.prepare("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'").all();for(const {name}of tables){const quote='"'+name.replaceAll('"','""')+'"',a=old.prepare('SELECT COUNT(*) AS n FROM '+quote).get().n,b=cur.prepare('SELECT COUNT(*) AS n FROM '+quote).get().n;assert(b>=a,'Published database row count regressed: '+name);}console.log('Gallery database rows and statistics key preserved');}finally{old.close();cur.close();}
PERSISTENCE
DEPLOY_OK=1
trap - EXIT
rm -f "$archive"
printf '%s\n' 'v1.17.4 bilingual deployment completed'
