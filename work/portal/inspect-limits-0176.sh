set -eu
systemctl show dungekon-wiki -p MemoryMax -p MemoryHigh -p MemoryCurrent -p TasksMax -p TasksCurrent -p LimitAS -p CPUQuotaPerSecUSec -p ControlGroup -p NoNewPrivileges -p ProtectSystem -p ReadWritePaths
journalctl -k --since '15 minutes ago' --no-pager | grep -Ei 'oom|kill|memory|denied' || true
grep -nE 'PLANNER_FILE|read_string_from_stdin' /opt/dungekon-wiki/releases/v1.19.0/planner-engine/worker.gd
ls -ld /opt/dungekon-wiki/releases/v1.19.0/planner-engine /opt/dungekon-wiki/releases/v1.19.0/planner-engine/.godot
systemctl cat dungekon-wiki | head -n 35
