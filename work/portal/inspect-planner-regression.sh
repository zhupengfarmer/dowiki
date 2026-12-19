set -eu
systemctl show dungekon-wiki -p ActiveState -p MainPID -p MemoryCurrent
free -m
ps -eo pid,ppid,rss,etimes,args | grep -E '[g]odot|[n]ode.*/server.cjs'
journalctl -u dungekon-wiki --since '2 hours ago' --no-pager -n 55
for file in /var/lib/dungekon-wiki/planner-runtime/logs/engine-stderr.log; do
  if test -f "$file"; then tail -c 12000 "$file"; fi
done
systemctl show dungekon-queue -p ActiveState -p UnitFileState
