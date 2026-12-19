'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),{connect}=require('./cdp-audit-client.cjs');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),logs=path.join(root,'work/logs/style-audit-20261213'),base='https://dungekon.baizhigame.cn';
const hash=b=>crypto.createHash('sha256').update(b).digest('hex');
(async()=>{const assets=[],names=fs.readdirSync(site).filter(f=>/\.(?:css|js)$/.test(f));let next=0;
 await Promise.all(Array.from({length:4},async()=>{while(next<names.length){const file=names[next++],response=await fetch(base+'/'+file+'?v=1.12.5',{signal:AbortSignal.timeout(30000)}),body=Buffer.from(await response.arrayBuffer()),expected=hash(fs.readFileSync(path.join(site,file))),actual=hash(body);if(!response.ok||expected!==actual)throw Error('Public file mismatch '+file);assets.push({file,status:response.status,bytes:body.length,sha256:actual,match:true});}}));
 const c=await connect(),pages=[];try{
  await c.call('Emulation.setDeviceMetricsOverride',{width:1600,height:1000,deviceScaleFactor:1,mobile:false});
  for(const route of ['','statuses','guide','guide/monk/3','guide/knight/3','guide/elementalist/3','guide/assassin/3','guide/mage/3','guide/ranger/3','enemies/enemy/lava_colossus','enemies/ability/AirWarlordDamageUp','enemies/effect/knell-toll','classes/paragon','world/sanctum/2-7','world/endless','tools/defense','tools/affixes','guide/systems/combat','updates']){
   c.events.exceptions.length=0;c.events.network.length=0;await c.call('Page.navigate',{url:base+'/'+(route?route+'/':'')});let state;
   for(let i=0;i<160;i++){await new Promise(r=>setTimeout(r,100));state=await c.evaluate(`(()=>({ready:!!window.wiki&&!!document.querySelector('#page'),route:window.wiki?.route,version:window.wiki?.data?.updates?.[0]?.siteVersion,heading:document.querySelector('#page h1')?.textContent,width:innerWidth,bodyWidth:document.documentElement.scrollWidth,statusGrid:document.querySelector('.status-atlas-grid')?getComputedStyle(document.querySelector('.status-atlas-grid')).display:null}))()`);if(state.ready&&state.route===route)break;}
   const row={route,...state,exceptions:[...c.events.exceptions],networkErrors:[...c.events.network]};pages.push(row);if(!row.ready||row.route!==route||row.version!=='1.12.5'||!row.heading||row.bodyWidth>1602||row.exceptions.length||row.networkErrors.length||(route==='statuses'&&row.statusGrid!=='grid'))throw Error('Public page failed '+route+' '+JSON.stringify(row));
   if(['statuses','updates','guide'].includes(route)){await new Promise(r=>setTimeout(r,200));const shot=await c.call('Page.captureScreenshot',{format:'png',captureBeyondViewport:false});fs.writeFileSync(path.join(logs,'public-'+route+'.png'),Buffer.from(shot.data,'base64'));}
  }
 }finally{await c.close()}
 const response=await fetch(base+'/api/site-stats'),stats=await response.json();if(!response.ok||!stats.enabled||stats.uniqueIps<1148||stats.pageViews<21818)throw Error('Statistics unavailable/regressed');
 const report={siteVersion:'1.12.5',checkedAt:new Date().toISOString(),assets,pages,stats,failed:0};fs.writeFileSync(path.join(logs,'public-verification.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify({assets:assets.length,pages:pages.length,stats,failed:0}));
})().catch(e=>{console.error(e.stack);process.exitCode=1});
