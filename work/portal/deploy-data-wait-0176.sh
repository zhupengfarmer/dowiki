set -eu
archive=/opt/dungekon-wiki/wiki-v1.19.0-data-wait-upload.tar.gz
release=/opt/dungekon-wiki/releases/v1.19.0
printf '%s  %s\n' '6e32f9922b368956d909645f413e579230177e133dae91c70b59c37ed9932c90' "$archive" | sha256sum -c -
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
