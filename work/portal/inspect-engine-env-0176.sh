set -eu
grep -E '^(PLANNER_|NODE_|WIKI_ROOT|STATS_DATA_DIR)' /etc/dungekon-wiki/wiki.env || true
pid=$(systemctl show dungekon-wiki -p MainPID --value)
tr '\0' '\n' < /proc/$pid/environ | grep -E '^(PLANNER_|NODE_|WIKI_ROOT|STATS_DATA_DIR)' || true
ps -eo pid,ppid,etime,rss,args | grep '/planner-engine/godot' | grep -v grep || true
