set -eu
tail -n 45 /var/lib/dungekon-wiki/planner-runtime/logs/engine-stderr.log 2>/dev/null || true
tail -n 30 /var/lib/dungekon-wiki/planner-runtime/logs/engine.log 2>/dev/null || true
journalctl -u dungekon-wiki --since '10 minutes ago' --no-pager -n 60
ps -eo pid,ppid,rss,args --sort=-rss | head -n 15
stat -c '%a %U %G %n' /opt/dungekon-wiki/releases/v1.19.0/planner-engine/core/cube_data.gd /var/lib/dungekon-wiki/planner-runtime/tmp
curl --max-time 8 -sS -o /dev/null -w 'nginx_local=%{http_code} first=%{time_starttransfer} total=%{time_total}\n' -H 'Host: dungekon.baizhigame.cn' http://127.0.0.1/planner.js || true
