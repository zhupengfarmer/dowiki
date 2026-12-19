set -eu
archive=/opt/dungekon-wiki/wiki-v1.14.1-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.14.1
backup=/opt/dungekon-wiki/backups/20261213-v1.14.1
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.14.1.conf
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
expected=2ba27a8ea500a63c2430f9a1b55b0a575196aa6ff7e67bd1b6b453ea8f389833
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
grep -q 'siteVersion":"1.14.1' "$release/public/data.js"
grep -q 'siteVersion":"1.14.1' "$release/public/en/data.js"
grep -q 'WIKI_FEATURE_STYLES_END' "$release/public/site.css"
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
WorkingDirectory=/opt/dungekon-wiki/releases/v1.14.1
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.14.1/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.14.1/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.14.1/public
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
DEPLOY_OK=1
trap - EXIT
rm -f "$archive"
printf '%s\n' 'v1.14.1 bilingual deployment completed'
