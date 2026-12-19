'use strict';
const fs=require('fs'),path=require('path');
const base='https://dungekon.baizhigame.cn';
const routes=['/','/updates/','/guide/systems/combat/','/guide/systems/zenith/','/guide/systems/conditions/','/statuses/','/world/uber/','/world/endless/','/world/void/','/guide/monk/','/guide/knight/'];
(async()=>{
 const checks=[];
 for(const route of routes){const r=await fetch(base+route,{redirect:'follow'});const text=await r.text();checks.push({route,status:r.status,contentType:r.headers.get('content-type'),versionTag:text.includes('v=1.12.5')||text.includes('1.12.5'),bytes:Buffer.byteLength(text)});if(!r.ok)throw Error('Route failed '+route+' '+r.status);if(!checks.at(-1).versionTag)throw Error('Version tag missing '+route);}
 for(const file of ['/data.js','/data-world.js','/data-endgame.js','/site.js','/site.css','/stats.js']){const r=await fetch(base+file);const body=await r.text();checks.push({asset:file,status:r.status,bytes:Buffer.byteLength(body)});if(!r.ok)throw Error('Asset failed '+file);if(file==='/data.js'&&!body.includes('"siteVersion":"1.12.5"'))throw Error('Wrong public version');}
 const statsResponse=await fetch(base+'/api/site-stats');const stats=await statsResponse.json();if(!statsResponse.ok||!stats.enabled||stats.uniqueIps<1132||stats.pageViews<20832)throw Error('Statistics unavailable/regressed');checks.push({api:'/api/site-stats',status:statsResponse.status,stats});
 const removed=await fetch(base+'/queue-monitor/');if(removed.status!==404)throw Error('Removed monitor route unexpected status '+removed.status);checks.push({route:'/queue-monitor/',status:removed.status,removed:true});
 const report={siteVersion:'1.12.5',gameVersion:'0.53.172',checkedAt:new Date().toISOString(),checks};const dest=path.resolve('work/logs/deploy-v1.12.5-public.json');fs.writeFileSync(dest,JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report,null,2));
})().catch(e=>{console.error(e.message);process.exitCode=1;});