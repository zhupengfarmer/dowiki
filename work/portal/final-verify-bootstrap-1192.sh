set -eu
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = /opt/dungekon-wiki/releases/v1.19.2
test "$(systemctl is-active dungekon-wiki)" = active
grep -q 'http2 on;' /www/server/panel/vhost/nginx/html_dungekon.baizhigame.cn.conf
curl -fsS http://127.0.0.1:3000/api/site-stats
printf '\n'
curl -sSI http://127.0.0.1:3000/assets/1465345d79b99cec.webp | head -n 9
cat /opt/dungekon-wiki/backups/20261214-v1.19.2/production-validation.json
printf '\nQueue: '
systemctl show dungekon-queue -p ActiveState -p UnitFileState
