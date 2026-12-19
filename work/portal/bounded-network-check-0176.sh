set -eu
python3 - <<'LOG'
import pathlib,collections
p=pathlib.Path('/www/wwwlogs/dungekon.baizhigame.cn.log');size=p.stat().st_size
with p.open('rb') as f:
    f.seek(max(0,size-524288));lines=f.read(524288).decode('utf8','replace').splitlines()[-1000:]
paths=collections.Counter();status=collections.Counter();total=0
for l in lines:
    try:
        req=l.split('"')[1].split();rest=l.split('"')[2].split();paths[req[1].split('?')[0]]+=1;status[rest[0]]+=1;total+=int(rest[1])
    except (IndexError,ValueError):pass
print('sampled_requests=',len(lines),'status=',dict(status),'bytes=',total,'top_paths=',paths.most_common(8))
LOG
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory -p MemoryCurrent
curl --max-time 8 -fsS http://127.0.0.1:3000/api/site-stats
printf '\n'
test "$(systemctl is-active dungekon-wiki-1190-test)" = inactive
