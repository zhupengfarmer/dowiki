set -eu
printf '%s\n' '--- services ---'
systemctl is-active dungekon-wiki dungekon-queue
systemctl is-enabled dungekon-wiki dungekon-queue
printf '%s\n' '--- wiki process config ---'
systemctl show dungekon-wiki -p WorkingDirectory -p ExecStart -p EnvironmentFiles -p ReadWritePaths
printf '%s\n' '--- deployed release dirs ---'
find /opt/dungekon-wiki -maxdepth 2 -type d -name 'v1.*' -printf '%p\n' | sort -V | tail -5
printf '%s\n' '--- current stats ---'
curl -fsS http://127.0.0.1:3000/api/site-stats
printf '\n%s\n' '--- collector status ---'
systemctl show dungekon-queue -p ActiveState -p SubState -p MainPID
