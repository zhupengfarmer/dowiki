set -eu
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory -p ExecStart
systemctl show dungekon-queue -p ActiveState -p UnitFileState
test ! -e /opt/dungekon-wiki/releases/v1.12.5
curl -fsS http://127.0.0.1:3000/api/site-stats
printf '\n'
df -h /opt/dungekon-wiki
