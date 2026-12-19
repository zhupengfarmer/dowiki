set -eu
printf '%s\n' 'Current Wiki service'
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory
printf '%s\n' 'Queue service remains cancelled'
systemctl show dungekon-queue -p ActiveState -p UnitFileState
printf '%s\n' 'Available release storage'
df -h /opt/dungekon-wiki
test ! -e /opt/dungekon-wiki/releases/v1.14.0
test ! -e /opt/dungekon-wiki/backups/20261213-v1.14.0
test -d /var/lib/dungekon-wiki
curl -fsS http://127.0.0.1:3000/api/site-stats
printf '\n%s\n' 'Preflight completed; no service changes made'
