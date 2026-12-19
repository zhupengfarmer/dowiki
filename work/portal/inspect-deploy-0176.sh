set -eu
date -Is
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory -p MainPID
stat -c 'upload bytes=%s updated=%y' /opt/dungekon-wiki/wiki-v1.19.0-upload.tar.gz 2>/dev/null || true
free -m
df -h /opt /var/lib/dungekon-wiki
for url in http://127.0.0.1:3000/api/site-stats http://127.0.0.1:3000/planner.js https://dungekon.baizhigame.cn/planner.js; do curl -L --max-time 12 -sS -o /dev/null -w '%{http_code} connect=%{time_connect} first=%{time_starttransfer} total=%{time_total} bytes=%{size_download}\n' "$url" || true; done
journalctl -u dungekon-wiki --since '15 minutes ago' --no-pager -n 14
