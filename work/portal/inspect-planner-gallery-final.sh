set -eu
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory -p MemoryCurrent
systemctl show dungekon-queue -p ActiveState -p UnitFileState
curl -fsS http://127.0.0.1:3000/api/planner/builds
printf '\n'
cat /var/lib/dungekon-wiki/planner-runtime/preflight.json
printf '\n'
stat -c '%n %s bytes %y' /var/lib/dungekon-wiki/visits.sqlite /var/lib/dungekon-wiki/builds.sqlite /var/lib/dungekon-wiki/planner-runtime/logs/engine-stderr.log
find /var/lib/dungekon-wiki/planner-runtime/tmp -maxdepth 1 -name 'request-*.json' -print
journalctl -u dungekon-wiki --since '2026-12-13 17:00:30' --no-pager -n 20
