set -eu
umask 077
backup=/opt/dungekon-wiki/backups/20261219-domain-do
original=/www/server/panel/vhost/nginx/html_dungekon.baizhigame.cn.conf
alias=/www/server/panel/vhost/nginx/html_do.baizhigame.cn.conf
envfile=/etc/dungekon-wiki/wiki.env
test ! -e "$alias"
test ! -e "$backup"
mkdir -p "$backup"
cp -p "$original" "$backup/original-nginx.conf"
cp -p "$envfile" "$backup/wiki.env"
rollback() {
  status=$?
  if [ "$status" != 0 ]; then
    printf 'Domain setup failed; restoring prior service configuration\n' >&2
    rm -f "$alias"
    cp -p "$backup/wiki.env" "$envfile"
    /www/server/nginx/sbin/nginx -t && /www/server/nginx/sbin/nginx -s reload
    systemctl restart dungekon-wiki
  fi
}
trap rollback EXIT
cat > "$alias" <<'NGINX'
server {
    listen 80;
    server_name do.baizhigame.cn;
    location ^~ /.well-known/acme-challenge/ {
        root /www/wwwroot/DungekonWiki;
        allow all;
    }
    location / { return 301 https://$host$request_uri; }
}
NGINX
/www/server/nginx/sbin/nginx -t
/www/server/nginx/sbin/nginx -s reload
certbot certonly --webroot -w /www/wwwroot/DungekonWiki -d do.baizhigame.cn --cert-name do.baizhigame.cn --non-interactive --deploy-hook '/www/server/nginx/sbin/nginx -t && /www/server/nginx/sbin/nginx -s reload'
python3 - "$original" "$alias" "$envfile" <<'CONFIG'
import pathlib,sys
original,alias,envfile=map(pathlib.Path,sys.argv[1:])
source=original.read_text()
start=source.index('server {', source.index('server {')+1)
tls=source[start:].replace('dungekon.baizhigame.cn','do.baizhigame.cn')
# Reuse the original extension and ACME include files; these are established
# directories. Certificate paths, server_name and logs belong to the alias.
tls=tls.replace('/extension/do.baizhigame.cn/', '/extension/dungekon.baizhigame.cn/')
tls=tls.replace('/well-known/do.baizhigame.cn.conf', '/well-known/dungekon.baizhigame.cn.conf')
alias.write_text(alias.read_text()+'\n'+tls)
text=envfile.read_text()
assert text.count('PUBLIC_ORIGIN=https://dungekon.baizhigame.cn')==1
envfile.write_text(text.replace('PUBLIC_ORIGIN=https://dungekon.baizhigame.cn', '# Empty: validate Origin against the incoming Host for both Wiki domains.\nPUBLIC_ORIGIN='))
CONFIG
/www/server/nginx/sbin/nginx -t
/www/server/nginx/sbin/nginx -s reload
systemctl restart dungekon-wiki
for attempt in $(seq 1 20); do
  if curl -fsS --max-time 5 -o /dev/null http://127.0.0.1:3000/api/site-stats; then break; fi
  sleep 0.5
done
for domain in do.baizhigame.cn dungekon.baizhigame.cn; do
  curl -fsS --max-time 20 --resolve "$domain:443:127.0.0.1" -o /dev/null "https://$domain/"
  printf 'HTTPS verified: %s\n' "$domain"
done
openssl x509 -in /etc/letsencrypt/live/do.baizhigame.cn/fullchain.pem -noout -dates -ext subjectAltName
grep -E 'authenticator|webroot_path|deploy_hook|do.baizhigame.cn =' /etc/letsencrypt/renewal/do.baizhigame.cn.conf
systemctl is-active certbot-renew.timer
printf 'Both domains enabled; backup: %s\n' "$backup"
