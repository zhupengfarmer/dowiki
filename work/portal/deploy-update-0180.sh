set -eu
archive=/opt/dungekon-wiki/wiki-v1.23.0-upload.tar.gz
base=/opt/dungekon-wiki/releases/v1.22.1
release=/opt/dungekon-wiki/releases/v1.23.0
backup=/opt/dungekon-wiki/backups/20261218-v1.23.0
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.23.0.conf
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
printf '%s  %s\n' '0e042a5abf396c1a8a08ab83263cffc10f75f14e43c64ec345029409b3198c17' "$archive" | sha256sum -c -
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = "$base"
test ! -e "$override"
if [ -e "$release" ]; then test -f "$release/bootstrap-manifest.json";grep -q '"version": "1.23.0"' "$release/bootstrap-manifest.json";fi
mkdir -p "$backup"
if [ ! -f "$backup/stats-before.json" ]; then
systemctl cat dungekon-wiki > "$backup/previous-unit.txt"
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-before.json"
sha256sum /var/lib/dungekon-wiki/ip-hash.key > "$backup/stats-key.sha256"
"$nodebin" - "$backup" <<'DB'
const fs=require('fs'),path=require('path'),{DatabaseSync}=require('node:sqlite');for(const name of ['visits.sqlite','builds.sqlite']){const db=new DatabaseSync(path.join('/var/lib/dungekon-wiki',name),{readOnly:true});try{db.exec("VACUUM INTO '"+path.join(process.argv[2],name)+"'");}finally{db.close();}}
DB
fi
if [ ! -d "$release" ]; then cp -al "$base" "$release";fi
python3 - "$archive" "$release" <<'PATCH'
import sys,pathlib,tarfile,os,shutil
root=pathlib.Path(sys.argv[2]).resolve();assert str(root)=='/opt/dungekon-wiki/releases/v1.23.0'
with tarfile.open(sys.argv[1],'r:gz') as a:
    for m in a.getmembers():
        p=root/m.name;assert p.resolve()==root or root in p.resolve().parents
        assert m.isdir() or m.isfile();assert not p.is_symlink()
        if m.isdir():p.mkdir(parents=True,exist_ok=True);continue
        p.parent.mkdir(parents=True,exist_ok=True)
        if p.exists():assert p.is_file();p.unlink()
        with a.extractfile(m) as f,open(p,'xb') as out:shutil.copyfileobj(f,out)
        os.chmod(p,0o644);os.utime(p,(m.mtime,m.mtime))
PATCH
"$nodebin" - "$release" <<'STATIC'
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert/strict'),crypto=require('crypto'),r=process.argv[2];
for(const f of JSON.parse(fs.readFileSync(path.join(r,'bootstrap-manifest.json'))).files)assert.equal(crypto.createHash('sha256').update(fs.readFileSync(path.join(r,f.path))).digest('hex'),f.sha256);
for(const locale of ['','en']){const dir=path.join(r,'public',locale),b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(dir,'data.js'),'utf8'),b);assert.equal(b.window.WIKI_DATA.updates[0].siteVersion,'1.23.0');assert(fs.statSync(path.join(dir,'data.js')).size<80000);for(const n of b.window.WIKI_INDEX_NAMES)vm.runInNewContext(fs.readFileSync(path.join(dir,'data-'+n+'.js'),'utf8'),b);assert.equal(Object.values(b.window.WIKI_CHUNKS).reduce((s,c)=>s+Object.keys(c.entries||{}).length,0),3466);for(const n of b.window.WIKI_CHUNK_NAMES)assert(fs.existsSync(path.join(dir,'data-'+n+'.js')));new vm.Script(fs.readFileSync(path.join(dir,'site.js'),'utf8'));}
assert(fs.readFileSync(path.join(r,'public/support-widget.js'),'utf8').includes('感谢捐赠，用于提升服务器品质，创建更多攻略站'));assert.equal(crypto.createHash('sha256').update(fs.readFileSync(path.join(r,'public/assets/creator-coffee-qr.png'))).digest('hex'),'c03097ad524a06554ccf0cd944add27f530b2aa2649507b55b87ce73b1cfd0b3');console.log('All file hashes, donation QR and bilingual bootstrap indexes verified');
STATIC
test -x "$release/planner-engine/godot"
preflight=/var/lib/dungekon-wiki/preflight-v1.23.0
install -d -m 755 -o dungekon -g dungekon "$preflight"
systemd-run --scope --unit=dungekon-wiki-preflight-1230 -p MemoryLimit=280M /bin/bash -c 'cg=$(sed -n "s/^[0-9]*:memory://p" /proc/self/cgroup); echo 60 > "/sys/fs/cgroup/memory$cg/memory.swappiness"; exec "$@"' preflight timeout 900s runuser -u dungekon -- env PLANNER_RUNTIME="$preflight" "$nodebin" - "$release" <<'PREFLIGHT'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),release=process.argv[2],serviceModule=new(require('module'))(path.join(release,'planner-service.cjs'));serviceModule.filename=path.join(release,'planner-service.cjs');serviceModule.paths=require('module')._nodeModulePaths(release);serviceModule._compile(fs.readFileSync(serviceModule.filename,'utf8').replace(')),45000);',')),180000);'),serviceModule.filename);const {createPlannerService}=serviceModule.exports,service=createPlannerService({root:path.join(release,'public'),engine:path.join(release,'planner-engine')});
(async()=>{try{const reports=[];for(const v of JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-update-0180.json')))){const r=await service.calculate(v.input);assert.deepEqual(r,v.expected,v.name);reports.push({name:v.name,pass:true,version:r.version,gameVersion:r.gameVersion});console.log('Matched '+v.name);}fs.writeFileSync(path.join(process.env.PLANNER_RUNTIME,'preflight.json'),JSON.stringify(reports,null,2));console.log('Linux engine: all 22 complete Windows result vectors matched');}finally{service.close();}})().catch(e=>{console.error(e);process.exitCode=1;});
PREFLIGHT
cp "$preflight/preflight.json" "$backup/engine-preflight.json"
rollback(){ code=$?; if [ "${DEPLOY_OK:-0}" != 1 ]; then rm -f "$override";systemctl daemon-reload || true;systemctl restart dungekon-wiki || true;fi;exit "$code"; }
trap rollback EXIT
cat > "$override" <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.23.0
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.23.0/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.23.0/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.23.0/public
Environment=PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime
UNIT
systemctl daemon-reload
systemctl restart dungekon-wiki
for attempt in $(seq 1 30);do if curl -fsS -o /dev/null http://127.0.0.1:3000/api/site-stats;then break;fi;sleep 0.5;done
test "$(systemctl is-active dungekon-wiki)" = active
"$nodebin" - "$release" "$backup" <<'VERIFY'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),{DatabaseSync}=require('node:sqlite'),release=process.argv[2],backup=process.argv[3],origin='http://127.0.0.1:3000';
(async()=>{
for(const locale of ['','en/'])for(const route of ['','statuses/','planner/','guide/monk/0/','guide/knight/7/','guide/elementalist/7/','guide/systems/combat/','guide/systems/cube/','guide/systems/version-0177/','items/material/cube_taz/','guide/assassin/7/','guide/mage/7/','guide/ranger/7/','classes/doomcaller/','classes/aura/ember/','guide/systems/version-0178/','guide/systems/doomcaller/','shop/product/doomcaller-pack/','minions/minion/ult_skeleton_lord/','guide/systems/version-0179/','items/bless/u_void_king/','items/material/ult_cube/','enemies/stat/dq_bp/','minions/minion/ult_colossus/','guide/systems/version-0180/','minions/minion/stone_golem/','updates/']){const r=await fetch(origin+'/'+locale+route);assert.equal(r.status,200);assert((await r.text()).includes('?v=1.23.0'));}
for(const locale of ['','en/']){const r=await fetch(origin+'/'+locale+'data.js?v=1.23.0');assert.equal(r.headers.get('cache-control'),'public, max-age=86400, immutable');const text=await r.text();assert(text.includes('WIKI_INDEX_NAMES'));assert(Buffer.byteLength(text)<80000);const retry=await fetch(origin+'/'+locale+'data.js?v=1.23.0',{headers:{'If-None-Match':r.headers.get('etag')}});assert.equal(retry.status,304);}
const results=[],allVectors=JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-update-0180.json')));for(const v of [allVectors[0],...allVectors.slice(-2)]){let busyRetries=0,value;for(let attempt=0;attempt<61;attempt++){const r=await fetch(origin+'/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(v.input)});value=await r.json();if(r.status===429&&value.error==='busy'&&attempt<60){busyRetries++;await new Promise(resolve=>setTimeout(resolve,2000));continue;}assert.equal(r.status,200,JSON.stringify(value));break;}assert.deepEqual(value,v.expected,v.name);results.push({name:v.name,pass:true,busyRetries});}
for(const privatePath of ['planner-engine/worker.gd','planner-engine/core/sim.gd','core/sim.gd','worker.gd'])assert.equal((await fetch(origin+'/'+privatePath)).status,404,privatePath);
const gallery=await fetch(origin+'/api/planner/builds');assert.equal(gallery.status,200);assert(Array.isArray((await gallery.json()).items));
const a=JSON.parse(fs.readFileSync(path.join(backup,'stats-before.json'))),b=await(await fetch(origin+'/api/site-stats')).json();assert(b.uniqueIps>=a.uniqueIps&&b.pageViews>=a.pageViews);const old=new DatabaseSync(path.join(backup,'builds.sqlite'),{readOnly:true}),cur=new DatabaseSync('/var/lib/dungekon-wiki/builds.sqlite',{readOnly:true});try{for(const {name}of old.prepare("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'").all()){const q='"'+name.replaceAll('"','""')+'"';assert(cur.prepare('SELECT COUNT(*) AS n FROM '+q).get().n>=old.prepare('SELECT COUNT(*) AS n FROM '+q).get().n);}}finally{old.close();cur.close();}
fs.writeFileSync(path.join(backup,'production-validation.json'),JSON.stringify({pass:true,siteVersion:'1.23.0',engineVectors:results,statsBefore:a,statsAfter:b},null,2));console.log('Bilingual pages, cache, 3 HTTP engine vectors, statistics and shared builds verified');
})().catch(e=>{console.error(e);process.exitCode=1;});
VERIFY
sha256sum -c "$backup/stats-key.sha256"
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
curl --compressed --max-time 15 --resolve dungekon.baizhigame.cn:443:127.0.0.1 -fsS 'https://dungekon.baizhigame.cn/data.js?v=1.23.0' | sha256sum
DEPLOY_OK=1
printf 'Website and engine v1.23.0 deployed; game 0.53.180\n'
python3 - "$preflight" <<'CLEANUP'
import pathlib,sys,shutil
p=pathlib.Path(sys.argv[1]);assert str(p)=='/var/lib/dungekon-wiki/preflight-v1.23.0' and p.resolve()==p and not p.is_symlink()
shutil.rmtree(p)
CLEANUP
rm -f "$archive"
