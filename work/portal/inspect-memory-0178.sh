set -eu
ps -eo pid,ppid,user,rss,comm --sort=-rss | head -18
for pid in $(pgrep -x godot);do printf 'Godot %s: ' "$pid";tr '\0' ' ' < /proc/"$pid"/cmdline;printf '\n';done
systemctl show dungekon-wiki -p MemoryCurrent -p MemoryMax -p ControlGroup
free -m
