'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),sharp=require('sharp'),jsQR=require('jsqr');
const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/coffee-qr-replace-20261218'),source='C:/Users/000/AppData/Local/Temp/codex-clipboard-91143e00-02cf-468b-b3b4-834e5bab4c2e.png',target=path.join(root,'outputs/攻略站/assets/creator-coffee-qr.png');
(async()=>{fs.mkdirSync(log,{recursive:true});if(!fs.realpathSync(log).toLowerCase().startsWith('e:\\codex\\'))throw Error('Wrong physical destination');const b=fs.readFileSync(source),raw=await sharp(b).ensureAlpha().raw().toBuffer({resolveWithObject:true}),qr=jsQR(new Uint8ClampedArray(raw.data),raw.info.width,raw.info.height);if(!qr)throw Error('New QR cannot be decoded');if(!fs.existsSync(path.join(log,'creator-coffee-qr.before.png')))fs.copyFileSync(target,path.join(log,'creator-coffee-qr.before.png'));fs.writeFileSync(target,b);const hash=crypto.createHash('sha256').update(b).digest('hex'),report={siteVersion:'1.22.1',versionChanged:false,updatesChanged:false,bytes:b.length,sha256:hash,width:raw.info.width,height:raw.info.height,qrReadable:true};fs.writeFileSync(path.join(log,'local-validation.json'),JSON.stringify(report,null,2));
const remote=`set -eu
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = /opt/dungekon-wiki/releases/v1.22.1
printf '%s  %s\\n' '${hash}' /opt/dungekon-wiki/coffee-qr-next.png | sha256sum -c -
python3 - <<'PATCH'
import pathlib,hashlib,shutil,os,json
root=pathlib.Path('/opt/dungekon-wiki/releases/v1.22.1')
target=root/'public/assets/creator-coffee-qr.png'
incoming=pathlib.Path('/opt/dungekon-wiki/coffee-qr-next.png')
backup=pathlib.Path('/opt/dungekon-wiki/backups/20261218-coffee-qr')
assert target.resolve()==target and not target.is_symlink()
assert hashlib.sha256(incoming.read_bytes()).hexdigest()=='${hash}'
backup.mkdir(exist_ok=True,parents=True)
if not (backup/'creator-coffee-qr.before.png').exists():shutil.copy2(target,backup/'creator-coffee-qr.before.png')
manifest=root/'bootstrap-manifest.json'
if not (backup/'bootstrap-manifest.before.json').exists():shutil.copy2(manifest,backup/'bootstrap-manifest.before.json')
os.chmod(incoming,0o644)
os.replace(incoming,target)
data=json.loads(manifest.read_text())
assert data['version']=='1.22.1'
for f in data['files']:
 if f['path']=='public/assets/creator-coffee-qr.png':f.update(sha256='${hash}',bytes=${b.length})
temp=root/'bootstrap-manifest.qr-next.json'
temp.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\\n')
os.chmod(temp,0o644)
os.replace(temp,manifest)
PATCH
curl -fsS http://127.0.0.1:3000/assets/creator-coffee-qr.png | sha256sum
test "$(systemctl is-active dungekon-wiki)" = active
printf 'Image replaced; site version unchanged; no service restart\\n'
`;fs.writeFileSync(path.join(__dirname,'replace-coffee-qr.sh'),remote);console.log(report);})().catch(e=>{console.error(e);process.exitCode=1;});
