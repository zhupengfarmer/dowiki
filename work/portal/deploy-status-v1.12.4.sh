set +e
systemctl show dungekon-wiki -p ActiveState -p SubState -p MainPID -p ExecStart
systemctl show dungekon-queue -p ActiveState -p UnitFileState
curl -sS --max-time 3 http://127.0.0.1:3000/api/site-stats
printf '\n--- recent wiki log ---\n'
journalctl -u dungekon-wiki -n 25 --no-pager
printf '\n--- new files ---\n'
ls -ld /opt/dungekon-wiki/releases/v1.12.4 /etc/systemd/system/dungekon-wiki.service.d/95-wiki-v1.12.4.conf /opt/dungekon-wiki/backups/20261212-v1.12.4 2>&1