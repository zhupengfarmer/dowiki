set -eu
uname -m
systemctl cat dungekon-wiki
df -h /opt/dungekon-wiki
free -m
curl -fsS http://127.0.0.1:3000/api/site-stats
systemctl show dungekon-queue -p ActiveState -p UnitFileState
