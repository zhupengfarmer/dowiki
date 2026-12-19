set -eu
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = /opt/dungekon-wiki/releases/v1.22.1
printf '%s  %s\n' 'c03097ad524a06554ccf0cd944add27f530b2aa2649507b55b87ce73b1cfd0b3' /opt/dungekon-wiki/coffee-qr-next.png | sha256sum -c -
python3 - <<'PATCH'
import pathlib,hashlib,shutil,os,json
root=pathlib.Path('/opt/dungekon-wiki/releases/v1.22.1')
target=root/'public/assets/creator-coffee-qr.png'
incoming=pathlib.Path('/opt/dungekon-wiki/coffee-qr-next.png')
backup=pathlib.Path('/opt/dungekon-wiki/backups/20261218-coffee-qr')
assert target.resolve()==target and not target.is_symlink()
assert hashlib.sha256(incoming.read_bytes()).hexdigest()=='c03097ad524a06554ccf0cd944add27f530b2aa2649507b55b87ce73b1cfd0b3'
backup.mkdir(exist_ok=True,parents=True)
if not (backup/'creator-coffee-qr.before.png').exists():shutil.copy2(target,backup/'creator-coffee-qr.before.png')
manifest=root/'bootstrap-manifest.json'
if not (backup/'bootstrap-manifest.before.json').exists():shutil.copy2(manifest,backup/'bootstrap-manifest.before.json')
os.chmod(incoming,0o644)
os.replace(incoming,target)
data=json.loads(manifest.read_text())
assert data['version']=='1.22.1'
for f in data['files']:
 if f['path']=='public/assets/creator-coffee-qr.png':f.update(sha256='c03097ad524a06554ccf0cd944add27f530b2aa2649507b55b87ce73b1cfd0b3',bytes=67926)
temp=root/'bootstrap-manifest.qr-next.json'
temp.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n')
os.chmod(temp,0o644)
os.replace(temp,manifest)
PATCH
curl -fsS http://127.0.0.1:3000/assets/creator-coffee-qr.png | sha256sum
test "$(systemctl is-active dungekon-wiki)" = active
printf 'Image replaced; site version unchanged; no service restart\n'
