const fs=require('fs'),path=require('path'),zlib=require('zlib'),crypto=require('crypto'),{spawnSync}=require('child_process'),root=path.resolve(__dirname,'../..');for(const file of ['work/portal/planner.js','outputs/攻略站/planner.js']){const p=path.join(root,file),before=fs.readFileSync(p,'utf8');if(!before.includes('WIKI_PLANNER_LOAD_TIMEOUT_MS||20000'))throw Error('Missing data wait anchor');fs.writeFileSync(p,before.replace('WIKI_PLANNER_LOAD_TIMEOUT_MS||20000','WIKI_PLANNER_LOAD_TIMEOUT_MS||90000'));}const site=path.join(root,'outputs/攻略站'),bytes=fs.readFileSync(path.join(site,'planner.js'));fs.writeFileSync(path.join(site,'planner.js.gz'),zlib.gzipSync(bytes,{level:9}));fs.writeFileSync(path.join(site,'planner.js.br'),zlib.brotliCompressSync(bytes,{params:{[zlib.constants.BROTLI_PARAM_QUALITY]:6}}));const stage=path.join(root,'work/build/wiki-v1.19.0-data-wait');fs.mkdirSync(path.join(stage,'public'),{recursive:true});for(const f of ['planner.js','planner.js.gz','planner.js.br']){fs.copyFileSync(path.join(site,f),path.join(stage,'public',f));fs.utimesSync(path.join(stage,'public',f),new Date(),fs.statSync(path.join(site,f)).mtime);}const archive=path.join(root,'outputs/攻略站-v1.19.0-data-wait.tar.gz'),r=spawnSync('tar',['-czf',archive,'-C',stage,'.'],{encoding:'utf8',windowsHide:true});if(r.status)throw Error(r.stderr);const sha=crypto.createHash('sha256').update(fs.readFileSync(archive)).digest('hex');fs.writeFileSync(path.join(root,'work/logs/game-update-20261214b/data-wait-patch.json'),JSON.stringify({sha256:sha,bytes:fs.statSync(archive).size,plannerSha256:crypto.createHash('sha256').update(bytes).digest('hex')},null,2));let ssh=fs.readFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),'utf8');ssh=ssh.replace("'/opt/dungekon-wiki/wiki-v1.19.0-upload.tar.gz'","'/opt/dungekon-wiki/wiki-v1.19.0-upload.tar.gz','/opt/dungekon-wiki/wiki-v1.19.0-data-wait-upload.tar.gz'");fs.writeFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),ssh);let deploy=String.raw`set -eu
archive=/opt/dungekon-wiki/wiki-v1.19.0-data-wait-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.19.0
printf '%s  %s\n' '__SHA__' "$archive" | sha256sum -c -
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = "$release"
python3 - "$archive" "$release" <<'PATCH'
import sys,pathlib,tarfile,os,shutil
root=pathlib.Path(sys.argv[2]).resolve();assert str(root)=='/opt/dungekon-wiki/releases/v1.19.0'
allowed={'public/planner.js','public/planner.js.gz','public/planner.js.br'}
with tarfile.open(sys.argv[1],'r:gz') as a:
    for m in a.getmembers():
        if m.isdir():continue
        name=m.name[2:] if m.name.startswith('./') else m.name;assert m.isfile() and name in allowed
        p=root/name;assert p.resolve().parent==root/'public' and not p.is_symlink()
        temp=p.with_suffix(p.suffix+'.next')
        with a.extractfile(m) as f,open(temp,'xb') as out:shutil.copyfileobj(f,out)
        os.chmod(temp,0o644);os.utime(temp,(m.mtime,m.mtime));os.replace(temp,p)
PATCH
/opt/nodejs/node-v22.24.0-linux-x64/bin/node --check "$release/public/planner.js"
grep -q 'WIKI_PLANNER_LOAD_TIMEOUT_MS||90000' "$release/public/planner.js"
curl --compressed --max-time 10 --resolve dungekon.baizhigame.cn:443:127.0.0.1 -fsS 'https://dungekon.baizhigame.cn/planner.js?v=1.19.0' | sha256sum
printf 'Planner data wait updated without restarting the service\n'
`.replace('__SHA__',sha);fs.writeFileSync(path.join(__dirname,'deploy-data-wait-0176.sh'),deploy);console.log({bytes:fs.statSync(archive).size,sha256:sha});
