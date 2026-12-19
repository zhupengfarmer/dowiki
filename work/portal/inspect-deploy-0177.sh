set -eu
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory
ls -l /opt/dungekon-wiki/releases/v1.20.0/planner-engine/godot /opt/dungekon-wiki/releases/v1.20.0/planner-engine/worker.gd /opt/dungekon-wiki/releases/v1.20.0/planner-engine/core/sim.gd
find /var/lib/dungekon-wiki/preflight-v1.20.0 -maxdepth 3 -type f -name '*.log' -print -exec tail -60 '{}' \;
ls -ld /var/lib/dungekon-wiki/preflight-v1.20.0 /var/lib/dungekon-wiki/preflight-v1.20.0/logs
