set -eu
systemctl show dungekon-wiki-preflight-1210.scope -p ActiveState -p MemoryCurrent -p MemoryLimit
tail -4 /var/lib/dungekon-wiki/preflight-v1.21.0/logs/engine-lifecycle.jsonl
free -m
