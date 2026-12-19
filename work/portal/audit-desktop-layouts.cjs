'use strict';
const fs=require('node:fs'),path=require('node:path'),{connect}=require('./cdp-audit-client.cjs');
const root=path.resolve(__dirname,'../..'),logs=path.join(root,'work/logs/style-audit-20261213'),shots=path.join(logs,'screenshots');fs.mkdirSync(shots,{recursive:true});
const routes=['','statuses','guide','guide/monk','guide/knight','guide/elementalist','guide/assassin','guide/mage','guide/ranger','guide/systems/combat','guide/systems/conditions','guide/systems/zenith','classes','classes/paragon','classes/board/titan','classes/skill/mk_rising','enemies/stat/boss_bp','enemies/enemy/lava_colossus','enemies/ability/AirWarlordDamageUp','enemies/effect/knell-toll','items/unique/emberwake','tools/affixes','tools/acquisition','world','world/uber','world/endless','shop','updates'];
const bootstrap=fs.readFileSync(path.join(root,'outputs/攻略站/data.js'),'utf8'),data=JSON.parse(bootstrap.match(/^window\.WIKI_DATA=(\{[\s\S]*?\});\nwindow\.WIKI_CHUNKS/m)[1]);
for(const r of ['items','minions','enemies','tools','tools/enhance','tools/defense','tools/level','saved','world/sanctum/2-7',...Object.entries(data.cats).flatMap(([id,c])=>[c.group+'/'+id,Object.values(data.entries).find(e=>e.cat===id)?.route])])if(r&&!routes.includes(r)&&fs.existsSync(path.join(root,'outputs/攻略站',r,'index.html')))routes.push(r);
const sleep=ms=>new Promise(r=>setTimeout(r,ms));
(async()=>{const c=await connect(),results=[];try{
 for(const width of [1280,1600,1920]){await c.call('Emulation.setDeviceMetricsOverride',{width,height:1000,deviceScaleFactor:1,mobile:false});for(const route of routes){
  await c.call('Page.navigate',{url:'http://127.0.0.1:4173/'+(route?route+'/':'')});let ready=false;for(let i=0;i<80;i++){await sleep(40);ready=await c.evaluate(`!!window.wiki&&!!document.querySelector('#page')`);if(ready)break;}
  if(!ready){results.push({width,route,ready:false});continue;}
  await c.evaluate(`Promise.race([Promise.all([...document.querySelectorAll('#page img')].filter(e=>{const r=e.getBoundingClientRect();return r.top<innerHeight&&r.bottom>0}).map(e=>e.decode().catch(()=>{}))),new Promise(resolve=>setTimeout(resolve,1200))])`);
  const layout=await c.evaluate(`(()=>{const p=document.querySelector('#page'),intro=p.querySelector('.status-intro'),grid=p.querySelector('.status-atlas-grid');return {width:innerWidth,heading:p.querySelector('h1')?.textContent,bodyWidth:document.documentElement.scrollWidth,page:p.getBoundingClientRect().toJSON(),intro:intro?getComputedStyle(intro).gridTemplateColumns:null,statusGrid:grid?getComputedStyle(grid).gridTemplateColumns:null,statusIcons:[...p.querySelectorAll('.status-spotlight img')].map(e=>({width:e.width,height:e.height})),cssRules:[...document.styleSheets].map(s=>{try{return s.cssRules.length}catch{return 0}})}})()`);
  results.push({width,route,ready,...layout});
  if(width===1600){const shot=await c.call('Page.captureScreenshot',{format:'png',captureBeyondViewport:false});fs.writeFileSync(path.join(shots,(route||'home').replaceAll('/','--')+'.png'),Buffer.from(shot.data,'base64'));
   if(['statuses','guide/systems/combat','world/endless'].includes(route)){await c.evaluate('scrollTo(0,820)');await sleep(80);const lower=await c.call('Page.captureScreenshot',{format:'png',captureBeyondViewport:false});fs.writeFileSync(path.join(shots,route.replaceAll('/','--')+'--content.png'),Buffer.from(lower.data,'base64'));}
  }
 }}
}finally{await c.close();}const report={desktopWidths:[1280,1600,1920],checks:results.length,results};fs.writeFileSync(path.join(logs,'desktop-layouts.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify({checks:results.length,failures:results.filter(r=>!r.ready||r.bodyWidth>r.width+2),screenshots:shots}));})().catch(e=>{console.error(e.stack);process.exitCode=1;});
