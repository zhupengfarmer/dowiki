set -eu
systemctl show dungekon-wiki -p WorkingDirectory -p ActiveState
systemctl show dungekon-queue -p ActiveState -p UnitFileState
curl -fsS http://127.0.0.1:3000/api/site-stats
printf '\n'
ls -l /opt/dungekon-wiki/releases/v1.22.0/server.cjs /var/lib/dungekon-wiki/builds.sqlite
