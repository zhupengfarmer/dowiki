set -eu
archive=/opt/dungekon-wiki/wiki-v1.12.4-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.12.4
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
expected=6a877f83180edc8f75f5b3501626961e5b7b300e8e0c82674bcd150f698bc238
printf '%s  %s\n' "$expected" "$archive" | sha256sum -c -
backup=/opt/dungekon-wiki/backups/20261212-v1.12.4-retry1
test ! -e "$backup"
mkdir -p "$backup" "$release"
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-before.json"
systemctl show dungekon-wiki -p ExecStart --value > "$backup/previous-execstart.txt"
cp /etc/systemd/system/dungekon-wiki.service.d/90-wiki-v1.12.3.conf "$backup/90-wiki-v1.12.3.conf"
tar -xzf "$archive" -C "$release" --no-same-owner
"$nodebin" --check "$release/server.cjs"
"$nodebin" --check "$release/public/site.js"
grep -q 'siteVersion":"1.12.4' "$release/public/data.js"
mkdir -p /etc/systemd/system/dungekon-wiki.service.d
test ! -e /etc/systemd/system/dungekon-wiki.service.d/95-wiki-v1.12.4.conf
cat > /etc/systemd/system/dungekon-wiki.service.d/95-wiki-v1.12.4.conf <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.12.4
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.12.4/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.12.4/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.12.4/public
UNIT
rollback() {
  code=$?
  if [ "${DEPLOY_OK:-0}" != 1 ]; then
    rm -f /etc/systemd/system/dungekon-wiki.service.d/95-wiki-v1.12.4.conf
    systemctl daemon-reload || true
    systemctl restart dungekon-wiki || true
  fi
  exit "$code"
}
trap rollback EXIT
systemctl daemon-reload
systemctl restart dungekon-wiki
systemctl is-active --quiet dungekon-wiki
ready=0
for attempt in $(seq 1 30); do
  if curl -fsS -o /dev/null http://127.0.0.1:3000/api/site-stats; then ready=1; break; fi
  sleep 0.5
done
test "$ready" = 1
for route in / /updates/ /guide/systems/combat/ /guide/systems/zenith/ /statuses/ /world/uber/ /world/endless/; do curl -fsS -o /dev/null "http://127.0.0.1:3000$route"; done
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-after.json"
"$nodebin" - "$backup/stats-before.json" "$backup/stats-after.json" <<'NODE'
const fs=require('fs');const a=JSON.parse(fs.readFileSync(process.argv[2])),b=JSON.parse(fs.readFileSync(process.argv[3]));if(b.uniqueIps<a.uniqueIps||b.pageViews<a.pageViews)throw Error('Statistics regressed');console.log(JSON.stringify({statsBefore:a,statsAfter:b}));
NODE
test "$(systemctl is-active dungekon-wiki)" = active
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
systemctl show dungekon-wiki -p ExecStart --value
DEPLOY_OK=1
trap - EXIT
printf '%s\n' 'v1.12.4 deployment completed'
