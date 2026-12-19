set -eu
archive=/opt/dungekon-wiki/wiki-v1.17.0-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.17.0
backup=/opt/dungekon-wiki/backups/20261213-v1.17.0
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.17.0.conf
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
expected=239d1ff2e57917cf7aed1a9d5a96ac79ec00d070962001db188e75fe8b58e806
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
(async()=>{const response=await fetch('http://127.0.0.1:3000/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(vector.input)});assert.equal(response.status,200);const r=await response.json();assert.equal(r.version,'1.17.0');assert.equal(r.skills[0].total,vector.expected.skills[0].total);const gallery=await fetch('http://127.0.0.1:3000/api/planner/builds');assert.equal(gallery.status,200);assert(Array.isArray((await gallery.json()).items));console.log('Production calculation and gallery APIs verified');})().catch(e=>{console.error(e);process.exitCode=1;});
API
for private_route in /planner-engine/check.json /planner-engine/core/sim.gd /planner-engine/godot /planner-service.cjs /planner-gallery-service.cjs; do
  test "$(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:3000$private_route)" = 404
done
sha256sum -c "$backup/stats-key.sha256"
"$nodebin" - "$backup" <<'PERSISTENCE'
const path=require('path'),assert=require('assert/strict'),{DatabaseSync}=require('node:sqlite'),backup=process.argv[2];
const old=new DatabaseSync(path.join(backup,'builds.sqlite'),{readOnly:true}),cur=new DatabaseSync('/var/lib/dungekon-wiki/builds.sqlite',{readOnly:true});try{const tables=old.prepare("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'").all();for(const {name}of tables){const quote='"'+name.replaceAll('"','""')+'"',a=old.prepare('SELECT COUNT(*) AS n FROM '+quote).get().n,b=cur.prepare('SELECT COUNT(*) AS n FROM '+quote).get().n;assert(b>=a,'Published database row count regressed: '+name);}console.log('Gallery database rows and statistics key preserved');}finally{old.close();cur.close();}
PERSISTENCE
printf '%s\n' 'v1.17.0 production verification completed'
