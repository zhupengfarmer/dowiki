set -eu
config=/www/server/panel/vhost/nginx/html_dungekon.baizhigame.cn.conf
sed -n '1,240p' "$config"
printf '\nDOMAIN CONFIGS\n'
grep -l 'do.baizhigame.cn\|dungekon.baizhigame.cn' /www/server/panel/vhost/nginx/*.conf || true
printf '\nPUBLIC ENV\n'
sed -n '/^PUBLIC_ORIGIN=/p;/^TRUST_PROXY_CIDRS=/p' /etc/dungekon-wiki/wiki.env
printf '\nCERTIFICATE\n'
cert=$(awk '/ssl_certificate / {gsub(/;/,"",$2); print $2; exit}' "$config")
openssl x509 -in "$cert" -noout -subject -issuer -dates -ext subjectAltName
printf '\nACME TOOLS\n'
for p in /root/.acme.sh/acme.sh /usr/bin/certbot /www/server/panel/class/acme_v2.py /www/server/panel/vhost/cert/dungekon.baizhigame.cn /www/server/panel/vhost/cert/html_dungekon.baizhigame.cn; do if [ -e "$p" ]; then ls -ld "$p"; fi; done
printf '\nSERVICE\n'
systemctl is-active dungekon-wiki
printf '\nCERT RENEWAL JOB NAMES\n'
systemctl list-timers --all --no-pager | grep -Ei 'cert|acme' || true
printf '\nORIGIN AND HOST CODE\n'
grep -n 'PUBLIC_ORIGIN\|proxy_set_header Host' /opt/dungekon-wiki/releases/v1.23.0/server.cjs "$config" || true
