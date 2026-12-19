set -eu
archive=/opt/dungekon-wiki/wiki-v1.18.1-upload.tar.gz
base=/opt/dungekon-wiki/releases/v1.18.0
release=/opt/dungekon-wiki/releases/v1.18.1
backup=/opt/dungekon-wiki/backups/20261214-v1.18.1
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.18.1.conf
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
preflight=/var/lib/dungekon-wiki/preflight-v1.18.1
printf '%s  %s\n' '38b73bb9168f428b30d95b7985e4e266a8edb6f1ff7bc6f33e2a66ff976e7e2d' "$archive" | sha256sum -c -
test -d "$base"
test ! -e "$override"
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = "$base"
mkdir -p "$backup"
if [ ! -f "$backup/stats-before.json" ]; then
systemctl cat dungekon-wiki > "$backup/previous-unit.txt"
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-before.json"
sha256sum /var/lib/dungekon-wiki/ip-hash.key > "$backup/stats-key.sha256"
"$nodebin" - "$backup" <<'DATABASE_BACKUP'
const fs=require('fs'),path=require('path'),{DatabaseSync}=require('node:sqlite');for(const name of ['visits.sqlite','builds.sqlite']){const source=path.join('/var/lib/dungekon-wiki',name);if(!fs.existsSync(source))continue;const db=new DatabaseSync(source,{readOnly:true});try{db.exec("VACUUM INTO '"+path.join(process.argv[2],name).replaceAll("'","''")+"'");}finally{db.close();}}
DATABASE_BACKUP
fi
if [ ! -d "$release" ]; then cp -al "$base" "$release"; fi
python3 - "$archive" "$release" <<'EXTRACT'
import os,sys,tarfile,pathlib,shutil
root=pathlib.Path(sys.argv[2]).resolve()
assert str(root)=='/opt/dungekon-wiki/releases/v1.18.1'
with tarfile.open(sys.argv[1],'r:gz') as archive:
    members=archive.getmembers()
    for m in members:
        target=root/m.name
        assert target.resolve()==root or root in target.resolve().parents
        assert m.isdir() or m.isfile(), 'Unexpected archive member'
        assert not target.is_symlink(), 'Unexpected link'
    for m in members:
        target=root/m.name
        if m.isdir():
            target.mkdir(parents=True,exist_ok=True)
            continue
        target.parent.mkdir(parents=True,exist_ok=True)
        if target.exists():
            assert target.is_file()
            target.unlink()
        with archive.extractfile(m) as source, open(target,'xb') as dest:
            shutil.copyfileobj(source,dest)
        os.chmod(target,0o644)
        os.utime(target,(m.mtime,m.mtime))
print('Patch extracted; previous release preserved')
EXTRACT
"$nodebin" --check "$release/server.cjs"
"$nodebin" --check "$release/public/site.js"
"$nodebin" --check "$release/public/en/site.js"
grep -q 'siteVersion":"1.18.0' "$base/public/data.js"
grep -q 'siteVersion":"1.18.1' "$release/public/data.js"
grep -q 'siteVersion":"1.18.1' "$release/public/en/data.js"
test -x "$release/planner-engine/godot"
install -d -m 755 -o dungekon -g dungekon "$preflight"
timeout 60s runuser -u dungekon -- env PLANNER_RUNTIME="$preflight" "$nodebin" - "$release" <<'PREFLIGHT'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),release=process.argv[2],{createPlannerService}=require(path.join(release,'planner-service.cjs')),service=createPlannerService({root:path.join(release,'public'),engine:path.join(release,'planner-engine')});
(async()=>{try{const reports=[];for(const v of [...JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-update-0175.json'))),...JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-art-variants.json')))]){const r=await service.calculate(v.input);assert.deepEqual(r,v.expected,v.name);reports.push({name:v.name,pass:true,version:r.version,gameVersion:r.gameVersion});}fs.writeFileSync(path.join(process.env.PLANNER_RUNTIME,'preflight.json'),JSON.stringify(reports,null,2));console.log('Linux engine: all 34 complete Windows result vectors matched');}finally{service.close();}})().catch(e=>{console.error(e);process.exitCode=1;});
PREFLIGHT
cp "$preflight/preflight.json" "$backup/engine-preflight.json"
rollback(){ code=$?; if [ "${DEPLOY_OK:-0}" != 1 ]; then rm -f "$override"; systemctl daemon-reload || true; systemctl restart dungekon-wiki || true; fi; exit "$code"; }
trap rollback EXIT
cat > "$override" <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.18.1
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.18.1/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.18.1/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.18.1/public
Environment=PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime
UNIT
systemctl daemon-reload
systemctl restart dungekon-wiki
ready=0
for attempt in $(seq 1 30); do if curl -fsS -o /dev/null http://127.0.0.1:3000/api/site-stats; then ready=1; break; fi; sleep 0.5; done
test "$ready" = 1
test "$(systemctl is-active dungekon-wiki)" = active
"$nodebin" - "$release" "$backup" <<'VERIFY'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),vm=require('vm'),zlib=require('zlib'),http=require('http'),release=process.argv[2],backup=process.argv[3],origin='http://127.0.0.1:3000';
(async()=>{
 for(const locale of ['','en/']){const dir=path.join(release,'public',locale),b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(dir,'data.js'),'utf8'),b);assert.equal(b.window.WIKI_DATA.version,'0.53.175');assert.equal(b.window.WIKI_DATA.updates[0].siteVersion,'1.18.1');const chunk='/'+locale+'data-detail-'+b.window.wikiDataShard('stat:mcr_bp')+'.js';
 for(const route of ['','enemies/stat/mcr_bp/','enemies/stat/vs_slowed_bp/','enemies/status/e_slow/','statuses/','guide/systems/combat/','guide/systems/version-0175/','guide/monk/7/','guide/knight/7/','guide/elementalist/7/','tools/defense/','planner/','updates/']){const r=await fetch(origin+'/'+locale+route);assert.equal(r.status,200,locale+route);assert((await r.text()).includes('?v=1.18.1'));}
 await new Promise((resolve,reject)=>{http.get(origin+chunk,{headers:{'Accept-Encoding':'gzip'}},r=>{try{assert.equal(r.headers['content-encoding'],'gzip');assert(Number(r.headers['content-length'])<10000);const chunks=[];r.on('data',x=>chunks.push(x));r.on('end',()=>{try{assert(zlib.gunzipSync(Buffer.concat(chunks)).equals(fs.readFileSync(path.join(release,'public',chunk))));resolve();}catch(e){reject(e);}});}catch(e){r.resume();reject(e);}}).on('error',reject);});
 }
 const results=[];for(const v of [...JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-update-0175.json'))),...JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-art-variants.json')))]){const r=await fetch(origin+'/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(v.input)});assert.equal(r.status,200);assert.deepEqual(await r.json(),v.expected,v.name);results.push({name:v.name,pass:true});}
 const gallery=await fetch(origin+'/api/planner/builds');assert.equal(gallery.status,200);assert(Array.isArray((await gallery.json()).items));
 for(const route of ['/planner-service.cjs','/planner-engine/check.json','/planner-engine/core/sim.gd','/server.cjs','/data.js.br'])assert.equal((await fetch(origin+route)).status,404);
 for(const lang of ['zh-CN','en']){const r=await fetch(origin+'/planner-data.'+lang+'.json');assert.equal(r.status,200);assert.equal((await r.json()).build,'0.53.175');}
 fs.writeFileSync(path.join(backup,'production-validation.json'),JSON.stringify({pass:true,siteVersion:'1.18.1',gameVersion:'0.53.175',engineVectors:results},null,2));
 console.log('Bilingual pages, compressed shards, gallery and all 34 production engine vectors verified');
})().catch(e=>{console.error(e);process.exitCode=1;});
VERIFY
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-after.json"
sha256sum -c "$backup/stats-key.sha256"
"$nodebin" - "$backup" <<'PERSISTENCE'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),{DatabaseSync}=require('node:sqlite'),d=process.argv[2],a=JSON.parse(fs.readFileSync(path.join(d,'stats-before.json'))),b=JSON.parse(fs.readFileSync(path.join(d,'stats-after.json')));assert(b.uniqueIps>=a.uniqueIps&&b.pageViews>=a.pageViews);const old=new DatabaseSync(path.join(d,'builds.sqlite'),{readOnly:true}),cur=new DatabaseSync('/var/lib/dungekon-wiki/builds.sqlite',{readOnly:true});try{for(const {name} of old.prepare("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'").all()){const q='"'+name.replaceAll('"','""')+'"';assert(cur.prepare('SELECT COUNT(*) AS n FROM '+q).get().n>=old.prepare('SELECT COUNT(*) AS n FROM '+q).get().n);}}finally{old.close();cur.close();}console.log('Statistics, hash key and shared build database preserved');
PERSISTENCE
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
DEPLOY_OK=1
python3 - "$preflight" <<'CLEANUP'
import pathlib,sys,shutil
p=pathlib.Path(sys.argv[1]);assert str(p)=='/var/lib/dungekon-wiki/preflight-v1.18.1' and p.resolve()==p and not p.is_symlink()
shutil.rmtree(p)
CLEANUP
rm -f "$archive"
printf 'Deployed website 1.18.1, engine 1.18.0; game 0.53.175\n'
