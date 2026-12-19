set -eu
printf 'Current release: '
systemctl show dungekon-wiki -p WorkingDirectory --value
printf 'Service: '
systemctl is-active dungekon-wiki
printf 'Queue active: '
systemctl show dungekon-queue -p ActiveState --value
printf 'Queue enabled: '
systemctl show dungekon-queue -p UnitFileState --value
free -m
