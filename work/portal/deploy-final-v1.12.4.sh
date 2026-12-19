set -eu
test "$(systemctl is-active dungekon-wiki)" = active
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
systemctl show dungekon-wiki -p WorkingDirectory -p ExecStart
curl -fsS http://127.0.0.1:3000/api/site-stats
printf '\n'
sha256sum /opt/dungekon-wiki/releases/v1.12.4/public/data.js /opt/dungekon-wiki/releases/v1.12.4/public/site.js
rm -f /opt/dungekon-wiki/wiki-v1.12.4-upload.tar.gz
test ! -e /opt/dungekon-wiki/wiki-v1.12.4-upload.tar.gz
printf '%s\n' 'Temporary uploaded archive removed'