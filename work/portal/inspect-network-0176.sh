set -eu
for f in /www/server/panel/vhost/nginx/*.conf /etc/nginx/conf.d/*.conf; do test -f "$f" || continue; if grep -q 'dungekon.baizhigame.cn' "$f"; then printf 'site=%s\n' "$f"; grep -nE 'limit_rate|limit_conn|proxy_|gzip|listen|server_name|include|access_log' "$f"; fi; done
ss -s
cat /proc/net/dev | grep -E 'eth0|ens'
curl --compressed --max-time 15 -sS -o /dev/null -w 'compressed_public=%{http_code} first=%{time_starttransfer} total=%{time_total} bytes=%{size_download}\n' https://dungekon.baizhigame.cn/planner.js || true
