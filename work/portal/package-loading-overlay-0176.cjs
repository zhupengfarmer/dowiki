'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),{spawnSync}=require('child_process'),root=path.resolve(__dirname,'../..'),old=path.join(root,'work/build/wiki-v1.19.0'),stage=path.join(root,'work/build/wiki-v1.19.0-loading-fix'),site=path.join(root,'outputs/攻略站'),archive=path.join(root,'outputs/攻略站-v1.19.0-loading-fix.tar.gz');if(fs.existsSync(stage)||fs.existsSync(archive))throw Error('Overlay exists');fs.mkdirSync(stage,{recursive:true});const files=[];const sha=b=>crypto.createHash('sha256').update(b).digest('hex');function compare(src,rel){const target=path.join(old,rel),bytes=fs.readFileSync(src);if(fs.existsSync(target)&&sha(fs.readFileSync(target))===sha(bytes))return;const dest=path.join(stage,rel);fs.mkdirSync(path.dirname(dest),{recursive:true});fs.writeFileSync(dest,bytes);fs.utimesSync(dest,new Date(),fs.statSync(src).mtime);files.push({path:rel.split(path.sep).join('/'),sha256:sha(bytes),bytes:bytes.length});}
for(const rel of fs.readdirSync(site,{recursive:true})){const src=path.join(site,rel);if(fs.statSync(src).isFile()&&/\.(html|js|css|json|xml)(\.(gz|br))?$/.test(rel))compare(src,path.join('public',rel));}for(const name of ['server.cjs','package.json','planner-service.cjs','planner-gallery-service.cjs'])compare(path.join(root,'outputs/攻略站统计服务',name),name);for(const name of ['check-update-0176.json','check.json','check-large.json','check-fan-pet.json','check-art-variants.json'])compare(path.join(root,'work/deps/planner-engine',name),path.join('planner-engine',name));
fs.writeFileSync(path.join(stage,'loading-overlay-manifest.json'),JSON.stringify({files},null,2));const r=spawnSync('tar',['-czf',archive,'-C',stage,'.'],{encoding:'utf8',windowsHide:true,timeout:120000});if(r.error||r.status)throw Error(r.stderr||r.error);const digest=sha(fs.readFileSync(archive));fs.writeFileSync(path.join(root,'work/logs/game-update-20261214b/loading-overlay.json'),JSON.stringify({files,sha256:digest,bytes:fs.statSync(archive).size},null,2));
const base=fs.readFileSync(path.join(__dirname,'deploy-update-0176.sh'),'utf8'),begin=base.indexOf('"$nodebin" --check'),script=String.raw`set -eu
archive=/opt/dungekon-wiki/wiki-v1.19.0-loading-upload.tar.gz
base=/opt/dungekon-wiki/releases/v1.18.2
release=/opt/dungekon-wiki/releases/v1.19.0
backup=/opt/dungekon-wiki/backups/20261214-v1.19.0
override=/etc/systemd/system/dungekon-wiki.service.d/99-wiki-v1.19.0.conf
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
preflight=/var/lib/dungekon-wiki/preflight-v1.19.0
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = "$base"
test ! -f "$override"
printf '%s  %s\n' '__SHA__' "$archive" | sha256sum -c -
python3 - "$archive" "$release" <<'EXTRACT'
import sys,pathlib,tarfile,shutil,os
root=pathlib.Path(sys.argv[2]).resolve();assert str(root)=='/opt/dungekon-wiki/releases/v1.19.0'
with tarfile.open(sys.argv[1],'r:gz') as a:
    members=a.getmembers()
    for m in members:
        p=root/m.name;assert p.resolve()==root or root in p.resolve().parents
        assert m.isfile() or m.isdir();assert not p.is_symlink()
    for m in members:
        p=root/m.name
        if m.isdir(): p.mkdir(parents=True,exist_ok=True);continue
        p.parent.mkdir(parents=True,exist_ok=True)
        if p.exists(): assert p.is_file();p.unlink()
        with a.extractfile(m) as f,open(p,'xb') as out: shutil.copyfileobj(f,out)
        os.chmod(p,0o644);os.utime(p,(m.mtime,m.mtime))
EXTRACT
"$nodebin" - "$release" <<'HASHES'
const fs=require('fs'),path=require('path'),crypto=require('crypto'),assert=require('assert/strict'),r=process.argv[2];for(const f of JSON.parse(fs.readFileSync(path.join(r,'loading-overlay-manifest.json'))).files)assert.equal(crypto.createHash('sha256').update(fs.readFileSync(path.join(r,f.path))).digest('hex'),f.sha256,f.path);console.log('Loading fix file hashes verified');
HASHES
`.replace('__SHA__',digest)+base.slice(begin).replaceAll('timeout 60s runuser','timeout 90s runuser');fs.writeFileSync(path.join(__dirname,'deploy-loading-overlay-0176.sh'),script);let ssh=fs.readFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),'utf8');ssh=ssh.replace("'/opt/dungekon-wiki/wiki-v1.19.0-upload.tar.gz'","'/opt/dungekon-wiki/wiki-v1.19.0-upload.tar.gz','/opt/dungekon-wiki/wiki-v1.19.0-loading-upload.tar.gz'");fs.writeFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),ssh);console.log({files:files.length,bytes:fs.statSync(archive).size,sha256:digest});
