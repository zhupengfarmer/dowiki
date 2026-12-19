set -eu
archive=/opt/dungekon-wiki/wiki-v1.15.0-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.15.0
backup=/opt/dungekon-wiki/backups/20261213-v1.15.0
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.15.0.conf
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
expected=047a23510509507843f1a41168d96e93a40f7b49ecdd2ea3557e8e1b321d0592
printf '%s  %s\n' "$expected" "$archive" | sha256sum -c -
test ! -e "$release"
test ! -e "$backup"
test ! -e "$override"
mkdir -p "$release" "$backup"
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-before.json"
systemctl cat dungekon-wiki > "$backup/previous-unit.txt"
tar -xzf "$archive" -C "$release" --no-same-owner
find "$release" -type d -exec chmod 755 {} +
find "$release" -type f -exec chmod 644 {} +
"$nodebin" --check "$release/server.cjs"
"$nodebin" --check "$release/public/site.js"
"$nodebin" --check "$release/public/en/site.js"
grep -q 'siteVersion":"1.15.0' "$release/public/data.js"
grep -q 'siteVersion":"1.15.0' "$release/public/en/data.js"
grep -q 'WIKI_FEATURE_STYLES_END' "$release/public/site.css"

chmod 755 "$release/planner-engine/godot"
mkdir -p /var/lib/dungekon-wiki/planner-runtime/tmp /var/lib/dungekon-wiki/planner-runtime/cache /var/lib/dungekon-wiki/planner-runtime/data /var/lib/dungekon-wiki/planner-runtime/logs
chown -R dungekon:dungekon /var/lib/dungekon-wiki/planner-runtime
timeout 40s runuser -u dungekon -- env PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime "$nodebin" - "$release" <<'PREFLIGHT'
const path=require('path'),fs=require('fs'),assert=require('assert/strict'),release=process.argv[2],{createPlannerService}=require(path.join(release,'planner-service.cjs')),vector=JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check.json'))),service=createPlannerService({root:path.join(release,'public'),engine:path.join(release,'planner-engine')});
(async()=>{try{const r=await service.calculate(vector.input),actual={stats:r.stats,skills:r.skills.map(k=>k&&({id:k.id,total:k.total,primary:k.primary,cdMs:k.cdMs,elements:k.elements})),pet:r.pet.map(k=>({damage:k.damage,elements:k.elements,icdMs:k.icdMs}))};assert.deepEqual(actual,vector.expected);fs.writeFileSync('/var/lib/dungekon-wiki/planner-runtime/preflight.json',JSON.stringify({pass:true,gameVersion:r.gameVersion,version:r.version,skills:actual.skills}));console.log('Linux engine matches Windows game calculations');}finally{service.close();}})().catch(e=>{console.error(e);process.exitCode=1;});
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
WorkingDirectory=/opt/dungekon-wiki/releases/v1.15.0
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.15.0/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.15.0/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.15.0/public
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
  for route in / /planner/ /updates/ /statuses/ /classes/paragon/ /enemies/ability/AirWarlordDamageUp/ /guide/ /guide/monk/3/ /guide/systems/combat/ /world/endless/ /shop/ /tools/defense/; do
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
const fs=require('fs');for(const f of process.argv.slice(2)){const d=JSON.parse(fs.readFileSync(f));if(d.build!=='0.53.172'||Object.keys(d.skills).length!==274)throw Error('Planner data mismatch');}
NODE
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
systemctl show dungekon-wiki -p WorkingDirectory -p ExecStart

"$nodebin" - "$release" <<'API'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),release=process.argv[2],vector=JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check.json')));
(async()=>{const response=await fetch('http://127.0.0.1:3000/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(vector.input)});assert.equal(response.status,200);const r=await response.json();assert.equal(r.version,'1.15.0');assert.equal(r.skills[0].total,vector.expected.skills[0].total);console.log('Production API verified');})().catch(e=>{console.error(e);process.exitCode=1;});
API
for private_route in /planner-engine/check.json /planner-engine/core/sim.gd /planner-engine/godot /planner-service.cjs; do
  test "$(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:3000$private_route)" = 404
done
DEPLOY_OK=1
trap - EXIT
rm -f "$archive"
printf '%s\n' 'v1.15.0 bilingual deployment completed'
