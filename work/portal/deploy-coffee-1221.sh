set -eu
archive=/opt/dungekon-wiki/wiki-v1.22.1-upload.tar.gz
base=/opt/dungekon-wiki/releases/v1.22.0
release=/opt/dungekon-wiki/releases/v1.22.1
backup=/opt/dungekon-wiki/backups/20261218-v1.22.1
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.22.1.conf
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
printf '%s  %s\n' 'bda0524ec026e9c50c7d69a672754d97000b04f58b43041b2a2eb633458f6c7a' "$archive" | sha256sum -c -
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = "$base"
test ! -e "$override"
if [ -e "$release" ]; then test -f "$release/bootstrap-manifest.json";grep -q '"version": "1.22.1"' "$release/bootstrap-manifest.json";fi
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
root=pathlib.Path(sys.argv[2]).resolve();assert str(root)=='/opt/dungekon-wiki/releases/v1.22.1'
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
for(const locale of ['','en']){const dir=path.join(r,'public',locale),b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(dir,'data.js'),'utf8'),b);assert.equal(b.window.WIKI_DATA.updates[0].siteVersion,'1.22.1');assert(fs.statSync(path.join(dir,'data.js')).size<80000);for(const n of b.window.WIKI_INDEX_NAMES)vm.runInNewContext(fs.readFileSync(path.join(dir,'data-'+n+'.js'),'utf8'),b);assert.equal(Object.values(b.window.WIKI_CHUNKS).reduce((s,c)=>s+Object.keys(c.entries||{}).length,0),3466);for(const n of b.window.WIKI_CHUNK_NAMES)assert(fs.existsSync(path.join(dir,'data-'+n+'.js')));new vm.Script(fs.readFileSync(path.join(dir,'site.js'),'utf8'));}
console.log('All file hashes and bilingual bootstrap indexes verified');
STATIC
test -x "$release/planner-engine/godot"
rollback(){ code=$?; if [ "${DEPLOY_OK:-0}" != 1 ]; then rm -f "$override";systemctl daemon-reload || true;systemctl restart dungekon-wiki || true;fi;exit "$code"; }
trap rollback EXIT
cat > "$override" <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.22.1
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.22.1/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.22.1/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.22.1/public
Environment=PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime
UNIT
systemctl daemon-reload
systemctl restart dungekon-wiki
for attempt in $(seq 1 30);do if curl -fsS -o /dev/null http://127.0.0.1:3000/api/site-stats;then break;fi;sleep 0.5;done
test "$(systemctl is-active dungekon-wiki)" = active
"$nodebin" - "$release" "$backup" <<'VERIFY'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),{DatabaseSync}=require('node:sqlite'),release=process.argv[2],backup=process.argv[3],origin='http://127.0.0.1:3000';
(async()=>{
for(const locale of ['','en/'])for(const route of ['','statuses/','planner/','guide/monk/0/','guide/knight/7/','guide/elementalist/7/','guide/systems/combat/','guide/systems/cube/','guide/systems/version-0177/','items/material/cube_taz/','guide/assassin/7/','guide/mage/7/','guide/ranger/7/','classes/doomcaller/','classes/aura/ember/','guide/systems/version-0178/','guide/systems/doomcaller/','shop/product/doomcaller-pack/','minions/minion/ult_skeleton_lord/','guide/systems/version-0179/','items/bless/u_void_king/','items/material/ult_cube/','enemies/stat/dq_bp/','minions/minion/ult_colossus/','updates/']){const r=await fetch(origin+'/'+locale+route);assert.equal(r.status,200);assert((await r.text()).includes('?v=1.22.1'));}
for(const locale of ['','en/']){const r=await fetch(origin+'/'+locale+'data.js?v=1.22.1');assert.equal(r.headers.get('cache-control'),'public, max-age=86400, immutable');const text=await r.text();assert(text.includes('WIKI_INDEX_NAMES'));assert(Buffer.byteLength(text)<80000);const retry=await fetch(origin+'/'+locale+'data.js?v=1.22.1',{headers:{'If-None-Match':r.headers.get('etag')}});assert.equal(retry.status,304);}
const results=[];for(const v of JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-update-0179.json'))).slice(0,8)){const r=await fetch(origin+'/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(v.input)});assert.equal(r.status,200);assert.deepEqual(await r.json(),v.expected,v.name);results.push({name:v.name,pass:true});}
for(const privatePath of ['planner-engine/worker.gd','planner-engine/core/sim.gd','core/sim.gd','worker.gd'])assert.equal((await fetch(origin+'/'+privatePath)).status,404,privatePath);
const liveResponse=await fetch(origin+'/api/creator-live');assert.equal(liveResponse.status,200);assert.equal(liveResponse.headers.get('cache-control'),'no-store');const live=await liveResponse.json();assert(['live','offline','unknown'].includes(live.status));assert.equal(live.roomId,'545791874204');if(live.status==='live')assert(live.isLive===true&&live.available===true);else assert(live.isLive!==true);assert.equal((await fetch(origin+'/api/creator-live',{method:'POST'})).status,405);fs.writeFileSync(path.join(backup,'live-status.json'),JSON.stringify(live,null,2));console.log('Live status: '+live.status);for(const asset of ['support-widget.js','support-widget.css','assets/creator-coffee-qr.png'])assert.equal((await fetch(origin+'/'+asset+'?v=1.22.1')).status,200);const gallery=await fetch(origin+'/api/planner/builds');assert.equal(gallery.status,200);assert(Array.isArray((await gallery.json()).items));
const a=JSON.parse(fs.readFileSync(path.join(backup,'stats-before.json'))),b=await(await fetch(origin+'/api/site-stats')).json();assert(b.uniqueIps>=a.uniqueIps&&b.pageViews>=a.pageViews);const old=new DatabaseSync(path.join(backup,'builds.sqlite'),{readOnly:true}),cur=new DatabaseSync('/var/lib/dungekon-wiki/builds.sqlite',{readOnly:true});try{for(const {name}of old.prepare("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'").all()){const q='"'+name.replaceAll('"','""')+'"';assert(cur.prepare('SELECT COUNT(*) AS n FROM '+q).get().n>=old.prepare('SELECT COUNT(*) AS n FROM '+q).get().n);}}finally{old.close();cur.close();}
fs.writeFileSync(path.join(backup,'production-validation.json'),JSON.stringify({pass:true,siteVersion:'1.22.1',engineVectors:results,statsBefore:a,statsAfter:b},null,2));console.log('Bilingual pages, cache, unchanged engine vectors, statistics and shared builds verified');
})().catch(e=>{console.error(e);process.exitCode=1;});
VERIFY
sha256sum -c "$backup/stats-key.sha256"
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
curl --compressed --max-time 15 --resolve dungekon.baizhigame.cn:443:127.0.0.1 -fsS 'https://dungekon.baizhigame.cn/data.js?v=1.22.1' | sha256sum
DEPLOY_OK=1
printf 'Website v1.22.1 deployed; engine 1.22.0; game 0.53.179\n'
rm -f "$archive"
