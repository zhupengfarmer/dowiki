set -eu
systemctl show dungekon-wiki -p WorkingDirectory -p ExecStart -p User -p EnvironmentFiles
systemctl cat dungekon-wiki | sed -n '/^\[Service\]/,/^\[/p' | grep -E '^\[|^WorkingDirectory=|^ExecStart=|^User=|^EnvironmentFile=|^Environment="?(WIKI_ROOT|PLANNER_ENGINE|PLANNER_GODOT|PLANNER_RUNTIME|STATS_DATA_DIR|HOST|PORT|TRUST_PROXY_CIDRS|PUBLIC_ORIGIN)=' || true
readlink -f /opt/dungekon-wiki/releases/v1.23.0/planner-engine/godot
/opt/dungekon-wiki/releases/v1.23.0/planner-engine/godot --version
ls -lh /var/lib/dungekon-wiki/visits.sqlite /var/lib/dungekon-wiki/builds.sqlite
curl -fsS http://127.0.0.1:3000/api/site-stats
printf '\n'
/opt/nodejs/node-v22.24.0-linux-x64/bin/node - <<'NODE'
(async()=>{const r=await fetch('http://127.0.0.1:3000/api/planner/builds');const v=await r.json();console.log(JSON.stringify({galleryStatus:r.status,total:v.total,items:v.items?.length}));})();
NODE
systemctl show dungekon-queue -p ActiveState -p UnitFileState
