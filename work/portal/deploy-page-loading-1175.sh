set -eu
archive=/opt/dungekon-wiki/wiki-v1.17.5-upload.tar.gz
base=/opt/dungekon-wiki/releases/v1.17.4
release=/opt/dungekon-wiki/releases/v1.17.5
backup=/opt/dungekon-wiki/backups/20261213-v1.17.5
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.17.5.conf
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
printf '%s  %s\n' '223c5b79259021bb820351a738079a0162c517c7f33ca24a8bd2080f8d5245c2' "$archive" | sha256sum -c -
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
# Unlink only exact patch files; existing directories and base-release hard links stay intact.
python3 - "$archive" "$release" <<'EXTRACT'
import os,sys,tarfile,pathlib,shutil
root=pathlib.Path(sys.argv[2]).resolve()
assert str(root)=='/opt/dungekon-wiki/releases/v1.17.5'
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
print('Patch files extracted; base release preserved')
EXTRACT
"$nodebin" --check "$release/server.cjs"
"$nodebin" --check "$release/public/site.js"
"$nodebin" --check "$release/public/en/site.js"
grep -q 'siteVersion":"1.17.4' "$base/public/data.js"
grep -q 'siteVersion":"1.17.5' "$release/public/data.js"
grep -q 'siteVersion":"1.17.5' "$release/public/en/data.js"
rollback(){ code=$?; if [ "${DEPLOY_OK:-0}" != 1 ]; then rm -f "$override"; systemctl daemon-reload || true; systemctl restart dungekon-wiki || true; fi; exit "$code"; }
trap rollback EXIT
cat > "$override" <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.17.5
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.17.5/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.17.5/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.17.5/public
Environment=PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime
UNIT
systemctl daemon-reload
systemctl restart dungekon-wiki
ready=0
for attempt in $(seq 1 30); do if curl -fsS -o /dev/null http://127.0.0.1:3000/api/site-stats; then ready=1; break; fi; sleep 0.5; done
test "$ready" = 1
test "$(systemctl is-active dungekon-wiki)" = active
"$nodebin" - "$release" <<'VERIFY'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),vm=require('vm'),zlib=require('zlib'),http=require('http'),release=process.argv[2],origin='http://127.0.0.1:3000';
(async()=>{
 for(const locale of ['','en/']){const dir=path.join(release,'public',locale),b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(dir,'data.js'),'utf8'),b);assert.equal(b.window.WIKI_DATA.updates[0].siteVersion,'1.17.5');const chunk='/'+locale+'data-detail-'+b.window.wikiDataShard('stat:mcr_bp')+'.js';
 for(const route of ['enemies/stat/mcr_bp/','enemies/stat/vs_slowed_bp/','enemies/status/e_slow/','statuses/','guide/systems/combat/','planner/','updates/']){const r=await fetch(origin+'/'+locale+route);assert.equal(r.status,200);assert((await r.text()).includes('?v=1.17.5'));}
 await new Promise((resolve,reject)=>{http.get(origin+chunk,{headers:{'Accept-Encoding':'gzip'}},r=>{try{assert.equal(r.headers['content-encoding'],'gzip');assert(Number(r.headers['content-length'])<10000);const chunks=[];r.on('data',x=>chunks.push(x));r.on('end',()=>{try{assert(zlib.gunzipSync(Buffer.concat(chunks)).equals(fs.readFileSync(path.join(release,'public',chunk))));resolve();}catch(e){reject(e);}});}catch(e){r.resume();reject(e);}}).on('error',reject);});
 }
 const calcVector=JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-fan-pet.json')));const response=await fetch(origin+'/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(calcVector.input)});assert.equal(response.status,200);assert.deepEqual(await response.json(),calcVector.expected);
 const gallery=await fetch(origin+'/api/planner/builds');assert.equal(gallery.status,200);assert(Array.isArray((await gallery.json()).items));
 for(const route of ['/planner-service.cjs','/planner-engine/check.json','/server.cjs','/data.js.br'])assert.equal((await fetch(origin+route)).status,404);
 console.log('Bilingual pages, gzip entry data, gallery and unchanged planner calculation verified');
})().catch(e=>{console.error(e);process.exitCode=1;});
VERIFY
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-after.json"
sha256sum -c "$backup/stats-key.sha256"
"$nodebin" - "$backup" <<'STATS'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),d=process.argv[2],a=JSON.parse(fs.readFileSync(path.join(d,'stats-before.json'))),b=JSON.parse(fs.readFileSync(path.join(d,'stats-after.json')));assert(b.uniqueIps>=a.uniqueIps&&b.pageViews>=a.pageViews);console.log('Visitor totals preserved');
STATS
DEPLOY_OK=1
printf 'Deployed website 1.17.5; game 0.53.174; planner engine unchanged at 1.17.4\n'
