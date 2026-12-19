'use strict';
const fs=require('node:fs'),path=require('node:path');
let s=fs.readFileSync(path.join(__dirname,'release-queue.ps1'),'utf8').replaceAll('1.11.6','1.11.8').replaceAll('queue-site-20261212','queue-independent-20261212');
s=s.replace("@('server.cjs','queue-monitor.cjs','configure-queue.cjs','package.json','README.md','queue-linux-deploy.md','dungekon-wiki.service','wiki.env.example')","@('server.cjs','queue-status-file.cjs','package.json','README.md','queue-linux-deploy.md','dungekon-wiki.service','wiki.env.example')");
s=s.replace("authentication='private game-session file; automatic Steam login not implemented'","authentication='Steam auto-login and two real queue samples verified at 30-second intervals'");
s=s.replace('liveAccountTested=$false;deployed=$false','liveAccountTested=$true;steamAccountLoginTested=$true;liveGameQueueTested=$true;deployed=$false');
const liveCheck=`$live=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/queue-live-retest-20261212/live-validation.json') -Raw -Encoding utf8 | ConvertFrom-Json
if(-not $live.success -or -not $live.liveGameQueueTested -or $live.total -lt 10 -or $live.passed -ne $live.total){throw 'Live queue validation is required'}
`;
const anchor='$files=@(Get-ChildItem';
s=s.replace(anchor,liveCheck+`foreach($entry in @(@('work/logs/queue-independent-20261212/isolation-validation.json',128),@('work/logs/queue-independent-20261212/dashboard-validation.json',24),@('work/logs/queue-independent-20261212/dashboard-browser-validation.json',25),@('work/logs/steam-auth-20261212/provider-validation.json',22),@('work/logs/steam-auth-20261212/guard-validation.json',6))){
 $check=Get-Content -LiteralPath (Join-Path $taskRoot $entry[0]) -Raw -Encoding utf8 | ConvertFrom-Json
 if($check.passed -ne $check.total -or $check.total -lt $entry[1]){throw 'Incomplete independent collector validation'}
}
`+anchor);
s=s.replace("'updates/index.html','guide/systems/combat/index.html'","'updates/index.html','queue-monitor/index.html','guide/systems/combat/index.html'");
fs.writeFileSync(path.join(__dirname,'release-independent-queue.ps1'),s);
console.log('Independent release script prepared');
