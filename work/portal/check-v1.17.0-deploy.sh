set -eu
printf '%s\n' 'Deployment status'
systemctl is-active dungekon-wiki
systemctl show dungekon-wiki -p WorkingDirectory -p MemoryCurrent
df -h /opt/dungekon-wiki
free -m
for file in /opt/dungekon-wiki/releases/v1.17.0/server.cjs /opt/dungekon-wiki/releases/v1.17.0/planner-engine/godot /var/lib/dungekon-wiki/planner-runtime/preflight.json /etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.17.0.conf; do
  if [ -e "$file" ]; then stat -c '%n %s bytes %y' "$file"; fi
done
ps -eo pid,comm,args | grep -E 'tar -xzf|v1.17.0|sha256sum|runuser|Godot|planner-engine/godot' | grep -v grep | head -15
curl -fsS http://127.0.0.1:3000/data.js | head -c 150
