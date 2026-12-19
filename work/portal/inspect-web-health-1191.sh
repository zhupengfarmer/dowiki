set -eu
uptime
free -m
ss -s
stat -c '%F %s' /www/wwwlogs/dungekon.baizhigame.cn.error.log /www/wwwlogs/dungekon.baizhigame.cn.log
python3 - <<'NET'
import pathlib,time
p=pathlib.Path('/sys/class/net/eth0/statistics/tx_bytes')
a=int(p.read_text());time.sleep(3);b=int(p.read_text());print('Outgoing bytes/sec:',round((b-a)/3))
NET
curl --compressed -sS -o /dev/null -w 'Loopback compressed core: %{http_code}, %{size_download} bytes, %{time_total}s\n' --max-time 5 --resolve dungekon.baizhigame.cn:443:127.0.0.1 'https://dungekon.baizhigame.cn/data.js?v=1.19.1'
python3 - <<'LOGS'
import pathlib,stat
for name in ['dungekon.baizhigame.cn.error.log','dungekon.baizhigame.cn.log']:
 p=pathlib.Path('/www/wwwlogs')/name
 if not stat.S_ISREG(p.stat().st_mode):continue
 with p.open('rb') as f:f.seek(max(0,p.stat().st_size-4096));data=f.read(4096)
 print(name, data.decode('utf-8','replace')[-2500:])
LOGS
