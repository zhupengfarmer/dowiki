set -eu
config=/www/server/panel/vhost/nginx/html_dungekon.baizhigame.cn.conf
backup=/opt/dungekon-wiki/backups/20261214-v1.19.2/nginx-before-http2.conf
test ! -e "$backup"
cp -p "$config" "$backup"
python3 - "$config" <<'CONFIG'
import pathlib,sys
p=pathlib.Path(sys.argv[1]);text=p.read_text();assert text.count('http2 off;')==1
p.write_text(text.replace('http2 off;','http2 on;'))
CONFIG
if ! /www/server/nginx/sbin/nginx -t;then cp -p "$backup" "$config";exit 1;fi
/www/server/nginx/sbin/nginx -s reload
if ! curl --compressed --max-time 10 --resolve dungekon.baizhigame.cn:443:127.0.0.1 -fsS -o /dev/null 'https://dungekon.baizhigame.cn/data.js?v=1.19.2';then cp -p "$backup" "$config";/www/server/nginx/sbin/nginx -t;/www/server/nginx/sbin/nginx -s reload;exit 1;fi
printf 'HTTP/2 enabled for Wiki HTTPS; configuration backed up and local request verified\n'
