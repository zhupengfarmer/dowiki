set -eu
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory -p MemoryCurrent
systemctl show dungekon-queue -p ActiveState -p UnitFileState
if [ -f /opt/dungekon-wiki/backups/20261215-v1.21.0/production-validation.json ]; then
  cat /opt/dungekon-wiki/backups/20261215-v1.21.0/production-validation.json
else
  printf 'Production verification in progress\n'
  tail -5 /var/lib/dungekon-wiki/planner-runtime/logs/engine-lifecycle.jsonl
fi
free -m
