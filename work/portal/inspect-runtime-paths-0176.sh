set -eu
systemctl cat dungekon-wiki | grep -E '^(WorkingDirectory|ExecStart|Environment=.*(PLANNER|WIKI_ROOT)|# /etc)'
systemctl show dungekon-wiki -p Environment --value | tr ' ' '\n' | grep -E '^(PLANNER|WIKI_ROOT|STATS_DATA_DIR)'
stat -c '%y %s %n' /var/lib/dungekon-wiki/planner-runtime/logs/engine-stderr.log /var/lib/dungekon-wiki/planner-runtime/logs/engine.log
grep -n 'PLANNER_FILE|read_string_from_stdin' /opt/dungekon-wiki/releases/v1.19.0/planner-engine/worker.gd
ls -ld /opt/dungekon-wiki/releases/v1.19.0/planner-engine /opt/dungekon-wiki/releases/v1.19.0/planner-engine/.godot
