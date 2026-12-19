set -eu
curl --compressed --max-time 12 --resolve dungekon.baizhigame.cn:443:127.0.0.1 -sS -o /dev/null -w 'local_https_manifest=%{http_code} bytes=%{size_download} first=%{time_starttransfer} total=%{time_total}\n' 'https://dungekon.baizhigame.cn/data.js?v=1.19.0'
python3 - <<'RATE'
import time,pathlib
def read():
    for l in pathlib.Path('/proc/net/dev').read_text().splitlines():
        if 'eth0:' in l:
            a=l.split(':')[1].split();return int(a[0]),int(a[8])
a=read();time.sleep(2);b=read();print('rx_bytes_per_s=',(b[0]-a[0])//2,'tx_bytes_per_s=',(b[1]-a[1])//2)
RATE
python3 - <<'LOG'
import pathlib,collections
p=pathlib.Path('/www/wwwlogs/dungekon.baizhigame.cn.log')
lines=p.read_text(errors='replace').splitlines()[-1000:]
paths=collections.Counter();status=collections.Counter();total=0
for l in lines:
    try:
        req=l.split('"')[1].split();rest=l.split('"')[2].split();paths[req[1].split('?')[0]]+=1;status[rest[0]]+=1;total+=int(rest[1])
    except (IndexError,ValueError):pass
print('last_1000_requests_status=',dict(status),'bytes=',total,'top_paths=',paths.most_common(10))
LOG
systemctl show dungekon-wiki -p ActiveState -p WorkingDirectory
