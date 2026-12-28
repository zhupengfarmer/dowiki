set -eu
systemctl show dungekon-wiki -p WorkingDirectory -p ActiveState
grep -E '^(PUBLIC_ORIGIN|TRUST_PROXY_CIDRS|HOST|PORT)=' /etc/dungekon-wiki/wiki.env || true
ls -dt /opt/dungekon-wiki/backups/v1.25.0-* | head -2
for host in dungekon.baizhigame.cn do.baizhigame.cn;do
 printf '%s same-origin: ' "$host"
 curl --resolve "$host:443:127.0.0.1" -sS -X POST -H "Origin: https://$host" -H 'Content-Type: application/json' --data '{}' -w ' HTTP %{http_code}\n' "https://$host/api/planner/builds"
done
test ! -e /etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.25.0.conf
