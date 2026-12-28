set -eu
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = /opt/dungekon-wiki/releases/v1.25.0
systemctl is-active --quiet dungekon-wiki
if systemctl is-active --quiet dungekon-wiki-preflight-1250.scope;then echo 'Preflight still running; skip cleanup';exit 1;fi
python3 - <<'CLEANUP'
import pathlib,shutil,json
root=pathlib.Path('/var/lib/dungekon-wiki/preflight-v1.25.0')
assert root.resolve()==root and not root.is_symlink()
paths=list(root.rglob('*'))
assert all(not p.is_symlink() for p in paths)
result={'path':str(root),'files':sum(p.is_file() for p in paths),'bytes':sum(p.stat().st_size for p in paths if p.is_file())}
shutil.rmtree(root)
archive=pathlib.Path('/opt/dungekon-wiki/wiki-v1.25.0-upload.tar.gz')
assert archive.resolve()==archive and not archive.is_symlink() and archive.is_file()
result['uploadBytesRemoved']=archive.stat().st_size
archive.unlink()
print(json.dumps({'cleanup':result}))
CLEANUP
backup=/opt/dungekon-wiki/backups/v1.25.0-20261228T095556Z
sha256sum -c "$backup/stats-key.sha256"
/opt/nodejs/node-v22.24.0-linux-x64/bin/node - "$backup" <<'REPORT'
const fs=require('fs'),path=require('path');const r=JSON.parse(fs.readFileSync(path.join(process.argv[2],'production-validation.json')));console.log(JSON.stringify({pass:r.pass,siteVersion:r.siteVersion,gameVersion:r.gameVersion,sourceCommit:r.sourceCommit,httpsRoutes:r.routes.length,engineVectors:r.engine.length,privateRowsPreserved:r.privateRowsPreserved,backup:process.argv[2]}));
REPORT
systemctl show dungekon-queue -p ActiveState -p UnitFileState
