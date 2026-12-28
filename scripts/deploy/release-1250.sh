set -eu
umask 077
archive=/opt/dungekon-wiki/wiki-v1.25.0-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.25.0
base=/opt/dungekon-wiki/releases/v1.23.0
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
backup=/opt/dungekon-wiki/backups/v1.25.0-$(date -u +%Y%m%dT%H%M%SZ)
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.25.0.conf
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = "$base"
test ! -e "$release"
test ! -e "$override"
printf '%s  %s\n' '4286ff864930bb436ed016bfd57673c807ea414c8677870cf3c43dd7b8843e02' "$archive" | sha256sum -c -
mkdir -m 755 "$release"
python3 - "$archive" "$release" <<'EXTRACT'
import sys,pathlib,tarfile,shutil,os
root=pathlib.Path(sys.argv[2]).resolve()
assert str(root)=='/opt/dungekon-wiki/releases/v1.25.0'
with tarfile.open(sys.argv[1],'r:gz') as archive:
    for member in archive.getmembers():
        target=root/member.name
        assert target.resolve()==root or root in target.resolve().parents
        assert member.isdir() or member.isfile()
        assert not target.is_symlink()
        if member.isdir():
            target.mkdir(parents=True,exist_ok=True);target.chmod(0o755);continue
        target.parent.mkdir(parents=True,exist_ok=True)
        with archive.extractfile(member) as source,open(target,'xb') as out:shutil.copyfileobj(source,out)
        target.chmod(0o644)
for p,dirs,files in os.walk(root):os.chmod(p,0o755)
EXTRACT
"$nodebin" - "$release" <<'HASHES'
const fs=require('fs'),path=require('path'),crypto=require('crypto'),assert=require('assert/strict'),vm=require('vm'),r=process.argv[2];
const manifest=JSON.parse(fs.readFileSync(path.join(r,'source-manifest.json')));
assert.equal(manifest.siteVersion,'1.25.0');assert.equal(manifest.gameVersion,'0.53.182');assert.equal(manifest.sourceCommit,'2d2df9a765c553562047b1a9d1fdd6ac8a14575d');
for(const f of manifest.files){const file=path.resolve(r,f.path);assert(file.startsWith(r+path.sep));assert.equal(crypto.createHash('sha256').update(fs.readFileSync(file)).digest('hex'),f.sha256,f.path);}
for(const locale of ['','en']){const dir=path.join(r,'public',locale),b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(dir,'data.js'),'utf8'),b);assert.equal(b.window.WIKI_DATA.version,'0.53.182');assert.equal(b.window.WIKI_DATA.updates[0].siteVersion,'1.25.0');for(const n of b.window.WIKI_CHUNK_NAMES)assert(fs.existsSync(path.join(dir,'data-'+n+'.js')));}
console.log('Verified '+manifest.files.length+' release files and both language catalogs');
HASHES
ln -s "$base/planner-engine/godot" "$release/planner-engine/godot"
test "$("$release/planner-engine/godot" --version)" = 4.6.2.stable.official.71f334935
preflight=/var/lib/dungekon-wiki/preflight-v1.25.0
test ! -e "$preflight"
install -d -m 755 -o dungekon -g dungekon "$preflight"
systemd-run --scope --unit=dungekon-wiki-preflight-1250 -p MemoryLimit=400M timeout 900s runuser -u dungekon -- env PLANNER_RUNTIME="$preflight" "$nodebin" - "$release" <<'PREFLIGHT'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),r=process.argv[2],{createPlannerService}=require(path.join(r,'planner-service.cjs'));
const service=createPlannerService({root:path.join(r,'public'),engine:path.join(r,'planner-engine')});
(async()=>{try{const results=[];for(const v of JSON.parse(fs.readFileSync(path.join(r,'planner-engine/check-update-0182.json')))){const result=await service.calculate(v.input);assert.deepEqual(result,v.expected,v.name);results.push({name:v.name,pass:true});console.log('Linux matched '+v.name);}fs.writeFileSync(path.join(process.env.PLANNER_RUNTIME,'preflight.json'),JSON.stringify({pass:true,results},null,2));}finally{service.close();}})().catch(e=>{console.error(e.message);process.exitCode=1;});
PREFLIGHT
mkdir -m 700 "$backup"
systemctl cat dungekon-wiki > "$backup/previous-unit.txt"
cp -a /etc/systemd/system/dungekon-wiki.service.d "$backup/service-overrides"
cp -a /etc/dungekon-wiki/wiki.env "$backup/wiki.env"
cp -a /var/lib/dungekon-wiki/ip-hash.key "$backup/ip-hash.key"
sha256sum /var/lib/dungekon-wiki/ip-hash.key > "$backup/stats-key.sha256"
cp "$preflight/preflight.json" "$backup/engine-preflight.json"
curl -fsS http://127.0.0.1:3000/api/site-stats > "$backup/stats-before.json"
"$nodebin" - "$backup" <<'BACKUP'
const fs=require('fs'),path=require('path'),{DatabaseSync}=require('node:sqlite');
for(const name of ['visits.sqlite','builds.sqlite']){const db=new DatabaseSync(path.join('/var/lib/dungekon-wiki',name),{readOnly:true});try{db.exec("VACUUM INTO '"+path.join(process.argv[2],name)+"'");}finally{db.close();}fs.chmodSync(path.join(process.argv[2],name),0o600);}
console.log('Private consistent database backups completed');
BACKUP
rollback(){ code=$?; if [ "${DEPLOY_OK:-0}" != 1 ]; then printf 'Validation failed; restoring previous service configuration\n';test ! -f "$override" || mv "$override" "$backup/failed-override.conf";systemctl daemon-reload || true;systemctl restart dungekon-wiki || true;fi;exit "$code"; }
trap rollback EXIT
cat > "$override" <<'UNIT'
[Service]
WorkingDirectory=/opt/dungekon-wiki/releases/v1.25.0
ExecStart=
ExecStart=/usr/bin/env WIKI_ROOT=/opt/dungekon-wiki/releases/v1.25.0/public /opt/nodejs/node-v22.24.0-linux-x64/bin/node /opt/dungekon-wiki/releases/v1.25.0/server.cjs
Environment=WIKI_ROOT=/opt/dungekon-wiki/releases/v1.25.0/public
Environment=PLANNER_ENGINE=/opt/dungekon-wiki/releases/v1.25.0/planner-engine
Environment=PLANNER_GODOT=/opt/dungekon-wiki/releases/v1.25.0/planner-engine/godot
Environment=PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime
UNIT
systemctl daemon-reload
systemctl restart dungekon-wiki
for i in $(seq 1 30);do if curl -fsS http://127.0.0.1:3000/api/site-stats > /dev/null;then break;fi;sleep 1;done
systemctl is-active --quiet dungekon-wiki
"$nodebin" - "$release" "$backup" <<'VERIFY'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),https=require('https'),{DatabaseSync}=require('node:sqlite'),r=process.argv[2],backup=process.argv[3];
const get=(host,route,extra={},method='GET',body)=>new Promise((resolve,reject)=>{const req=https.request({hostname:'127.0.0.1',port:443,servername:host,path:route,method,headers:{Host:host,...extra},timeout:30000},res=>{let text='';res.on('data',b=>text+=b);res.on('end',()=>resolve({status:res.statusCode,headers:res.headers,text}));});req.on('timeout',()=>req.destroy(Error('HTTPS timeout')));req.on('error',reject);req.end(body);});
(async()=>{const routes=[],engine=[];
for(const host of ['dungekon.baizhigame.cn','do.baizhigame.cn'])for(const locale of ['','en/']){
 for(const route of ['','world/endless/','world/uber/','guide/systems/version-0182/','guide/systems/combat/','planner/','updates/']){const res=await get(host,'/'+locale+route);assert.equal(res.status,200,host+'/'+locale+route);assert(res.text.includes('?v=1.25.0'));routes.push({host,route:locale+route,pass:true});}
 const data=await get(host,'/'+locale+'data.js?v=1.25.0');assert.equal(data.status,200);assert(data.text.includes('"version":"0.53.182"'));assert(data.text.includes('"siteVersion":"1.25.0"'));assert.equal(data.headers['cache-control'],'public, max-age=86400, immutable');
 assert.equal((await get(host,'/'+locale+'data.js?v=1.25.0',{'If-None-Match':data.headers.etag})).status,304);
}
for(const v of JSON.parse(fs.readFileSync(path.join(r,'planner-engine/check-update-0182.json'))).filter(v=>['legacy-level-default','uber-rare-seven-affixes','hound-12000'].includes(v.name))){const res=await fetch('http://127.0.0.1:3000/api/planner/calculate',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(v.input)});const result=await res.json();assert.equal(res.status,200,JSON.stringify(result));assert.deepEqual(result,v.expected,v.name);engine.push({name:v.name,pass:true});}
for(const host of ['dungekon.baizhigame.cn','do.baizhigame.cn']){
 for(const privatePath of ['planner-engine/worker.gd','server.cjs','source-manifest.json','.env'])assert.equal((await get(host,'/'+privatePath)).status,404,privatePath);
 const stats=await get(host,'/api/site-stats');assert.equal(stats.status,200);const gallery=await get(host,'/api/planner/builds');assert.equal(gallery.status,200);assert(JSON.parse(gallery.text).total>=46);
 const originCheck=await get(host,'/api/planner/builds',{'Content-Type':'application/json',Origin:'https://'+host},'POST','{}');assert.equal(originCheck.status,400);assert.equal(JSON.parse(originCheck.text).error,'owner_required');
 const invalidOrigin=await get(host,'/api/planner/builds',{'Content-Type':'application/json',Origin:'https://example.org'},'POST','{}');assert.equal(invalidOrigin.status,403);
}
const before=JSON.parse(fs.readFileSync(path.join(backup,'stats-before.json'))),after=await(await fetch('http://127.0.0.1:3000/api/site-stats')).json();assert(after.uniqueIps>=before.uniqueIps&&after.pageViews>=before.pageViews);
const old=new DatabaseSync(path.join(backup,'builds.sqlite'),{readOnly:true}),current=new DatabaseSync('/var/lib/dungekon-wiki/builds.sqlite',{readOnly:true});let preserved=0;
try{for(const {name}of old.prepare("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'").all()){const table='"'+name.replaceAll('"','""')+'"',existing=new Set(current.prepare('SELECT * FROM '+table).all().map(row=>JSON.stringify(row)));for(const row of old.prepare('SELECT * FROM '+table).all()){assert(existing.has(JSON.stringify(row)),'Preserved private row missing in '+name);preserved++;}}}finally{old.close();current.close();}
fs.writeFileSync(path.join(backup,'production-validation.json'),JSON.stringify({pass:true,siteVersion:'1.25.0',gameVersion:'0.53.182',sourceCommit:'2d2df9a765c553562047b1a9d1fdd6ac8a14575d',routes,engine,before,after,privateRowsPreserved:preserved},null,2));console.log(JSON.stringify({pass:true,httpsRoutes:routes.length,engineVectors:engine.length,privateRowsPreserved:preserved,stats:after}));
})().catch(e=>{console.error(e.message);process.exitCode=1;});
VERIFY
sha256sum -c "$backup/stats-key.sha256"
test "$(systemctl show dungekon-queue -p ActiveState --value)" = inactive
test "$(systemctl show dungekon-queue -p UnitFileState --value)" = disabled
DEPLOY_OK=1
printf 'DEPLOYED v1.25.0 / game 0.53.182\nPRIVATE_BACKUP=%s\n' "$backup"
