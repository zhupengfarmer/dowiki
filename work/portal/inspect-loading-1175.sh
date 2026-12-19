set -eu
systemctl show dungekon-wiki -p WorkingDirectory -p ExecStart -p ActiveState
nginx -T 2>&1 | grep -E 'configuration file|server_name|listen |proxy_pass|gzip|brotli|limit_rate|limit_conn|limit_req|sendfile|client_body_timeout|proxy_read_timeout' | head -100
curl --max-time 10 -sS -I -H 'Accept-Encoding: gzip' http://127.0.0.1:3000/data-statuses.js
df -h /opt/dungekon-wiki
