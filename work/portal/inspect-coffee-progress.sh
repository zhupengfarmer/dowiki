set -eu
systemctl show dungekon-wiki -p WorkingDirectory -p ActiveState -p MemoryCurrent
ps -eo pid,comm,etime,pcpu,pmem --sort=-pcpu | head -n 10
journalctl -u dungekon-wiki -n 8 --no-pager
test ! -f /opt/dungekon-wiki/backups/20261218-v1.22.1/production-validation.json || cat /opt/dungekon-wiki/backups/20261218-v1.22.1/production-validation.json
