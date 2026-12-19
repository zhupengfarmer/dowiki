set -eu
printf 'RENEWAL CONFIG\n'
sed -n '1,180p' /etc/letsencrypt/renewal/dungekon.baizhigame.cn.conf
printf '\nCERTBOT\n'
certbot --version
printf '\nRENEWAL SERVICE\n'
systemctl cat certbot-renew.service
printf '\nSERVICE CONFIG FILES AND ORIGIN\n'
systemctl show dungekon-wiki -p FragmentPath -p DropInPaths
grep -R -n 'PUBLIC_ORIGIN\|EnvironmentFile\|ExecStart' /etc/systemd/system/dungekon-wiki.service /etc/systemd/system/dungekon-wiki.service.d || true
printf '\nRENEWAL HOOK FILES\n'
find /etc/letsencrypt/renewal-hooks -maxdepth 2 -type f -print
printf '\nLIGHTWEIGHT CHECK VECTOR\n'
ls -l /opt/dungekon-wiki/releases/v1.23.0/planner-engine/check-update-0180.json
