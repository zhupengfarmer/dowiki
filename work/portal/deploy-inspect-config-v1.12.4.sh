set -eu
systemctl cat dungekon-wiki
printf '\n%s\n' '--- wiki env relevant keys ---'
sed -n '/^STATS_DATA_DIR=/p;/^PUBLIC_ORIGIN=/p;/^TRUST_PROXY_CIDRS=/p' /etc/dungekon-wiki/wiki.env
printf '\n%s\n' '--- release override files ---'
find /etc/systemd/system/dungekon-wiki.service.d -maxdepth 1 -type f -printf '%f\n' | sort
printf '\n%s\n' '--- service package manifest ---'
cat /opt/dungekon-wiki/releases/v1.12.3/package.json
