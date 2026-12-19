set -eu
free -m
ps -eo pid,comm,rss,args | grep -E '[g]odot|[p]lanner|[d]ungekon-wiki/releases' | cut -c 1-300
journalctl -k --since '15 minutes ago' --no-pager | grep -Ei 'oom|out of memory|killed process|godot' | tail -15 || true
find /var/lib/dungekon-wiki/preflight-v1.20.0/logs -maxdepth 1 -type f -printf '%f %s bytes\n'
python3 - <<'PY'
import pathlib,json
p=pathlib.Path('/var/lib/dungekon-wiki/preflight-v1.20.0/logs/engine.log')
rows=[json.loads(l[len('PLANNER_RESULT '):]) for l in p.read_text().splitlines() if l.startswith('PLANNER_RESULT ')]
print('Completed engine outputs:',len(rows))
print('Versions:',sorted({r.get('version','') for r in rows}))
PY
