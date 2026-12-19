set -eu
test "$(systemctl is-active dungekon-wiki)" = active
systemctl show dungekon-wiki -p WorkingDirectory -p MemoryCurrent -p MemoryLimit
systemctl show dungekon-queue -p ActiveState -p UnitFileState
df -h /opt/dungekon-wiki /var/lib/dungekon-wiki
free -m
sha256sum /opt/dungekon-wiki/releases/v1.22.1/public/assets/creator-coffee-qr.png
curl -fsS http://127.0.0.1:3000/api/site-stats
printf '\n'
