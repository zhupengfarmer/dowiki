set -eu
systemctl show dungekon-wiki -p WorkingDirectory --value
for f in /var/lib/dungekon-wiki/preflight-v1.21.0/logs/engine-stderr.log /var/lib/dungekon-wiki/preflight-v1.21.0/logs/engine.log /var/lib/dungekon-wiki/preflight-v1.21.0/logs/engine-lifecycle.jsonl;do if [ -f "$f" ];then printf '\n%s\n' "$f";tail -60 "$f";fi;done
free -m
journalctl -k -n 8 --no-pager
