set -eu
printf 'Site Nginx config\n'
sed -n '1,190p' /www/server/panel/vhost/nginx/html_dungekon.baizhigame.cn.conf
printf '\nRecent Nginx errors\n'
tail -n 35 /www/wwwlogs/dungekon.baizhigame.cn.error.log 2>/dev/null || true
printf '\nRecent completed requests\n'
tail -n 24 /www/wwwlogs/dungekon.baizhigame.cn.log 2>/dev/null || true
