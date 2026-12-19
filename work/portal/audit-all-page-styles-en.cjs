'use strict';
const fs=require('node:fs'),path=require('node:path'),{connect}=require('./cdp-audit-client.cjs');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),logs=path.join(root,'work/logs/i18n-20261213'),widths=[1280,1600,1920];fs.mkdirSync(logs,{recursive:true});
const htmls=fs.readdirSync(site,{recursive:true}).filter(f=>f.startsWith('en'+path.sep)&&(f==='index.html'||f.endsWith(path.sep+'index.html')));
const inventory=htmls.map(file=>{const html=fs.readFileSync(path.join(site,file),'utf8');return {route:html.match(/data-route="([^"]*)"/)?.[1],file:file.replaceAll(path.sep,'/')};}).sort((a,b)=>a.route.localeCompare(b.route));
fs.writeFileSync(path.join(logs,'page-inventory.json'),JSON.stringify(inventory,null,2)+'\n');
const inspect=`(()=>{
 const page=document.querySelector('#page');if(!page)return {ready:false};
 const visible=e=>{const r=e.getBoundingClientRect(),s=getComputedStyle(e);return r.width>0&&r.height>0&&s.visibility!=='hidden'&&s.display!=='none';};
 const insideScroll=e=>{for(let p=e.parentElement;p&&p!==page;p=p.parentElement){const s=getComputedStyle(p);if(['auto','scroll','hidden','clip'].includes(s.overflowX))return true;}return false;};
 const overflow=[...page.querySelectorAll('*')].filter(e=>visible(e)&&!insideScroll(e)).map(e=>({e,r:e.getBoundingClientRect()})).filter(x=>x.r.right>innerWidth+2||x.r.left< -2).slice(0,8).map(({e,r})=>({tag:e.tagName,cls:e.className,x:Math.round(r.x),width:Math.round(r.width),text:e.textContent?.trim().slice(0,90)}));
 const images=[...page.querySelectorAll('img')];
 const oversized=images.filter(e=>visible(e)&&e.getBoundingClientRect().width>210&&!e.closest('.guide-hero,.class-hero,.home-hero,.endgame-boss-art,.class-card,.hero,.zone-hero')).slice(0,10).map(e=>({src:e.getAttribute('src'),cls:e.className,width:Math.round(e.getBoundingClientRect().width),height:Math.round(e.getBoundingClientRect().height)}));
 const cssClasses=new Set();function scan(rules){for(const r of rules){if(r.selectorText)for(const m of r.selectorText.matchAll(/\\.([a-zA-Z_][\\w-]*)/g))cssClasses.add(m[1]);if(r.cssRules)scan(r.cssRules);}}for(const sheet of document.styleSheets)try{scan(sheet.cssRules);}catch{}
 const unmatched=[...new Set([...page.querySelectorAll('[class]')].flatMap(e=>[...e.classList]))].filter(c=>!cssClasses.has(c));
 const missingStyles=['secondary-grid','secondary-card','effect-chain','monster-controls','monster-metrics','monster-skill-grid','stage-xp-fact','combat-target','damage-component','endgame-layer-controls','status-intro','status-atlas-grid','status-source-row','site-stats','defense-stages'].filter(c=>!cssClasses.has(c));
 return {ready:true,route:window.wiki?.route,heading:page.querySelector('h1')?.textContent,bodyWidth:document.documentElement.scrollWidth,viewport:innerWidth,overflow,oversized,unmatched,missingStyles,brokenImages:images.filter(e=>e.complete&&!e.naturalWidth).map(e=>e.getAttribute('src')),links:[...page.querySelectorAll('a[data-route]')].map(a=>a.dataset.route),status:page.querySelector('.status-intro')?{intro:getComputedStyle(page.querySelector('.status-intro')).display,grid:getComputedStyle(page.querySelector('.status-atlas-grid')).display,spotlight:[...page.querySelectorAll('.status-spotlight img')].map(e=>Math.round(e.getBoundingClientRect().width))}:null};
})()`;
const delay=ms=>new Promise(r=>setTimeout(r,ms)),rows=[],failures=[],links=new Map(),unknown=new Map();let next=0,done=0;
async function worker(index){const c=await connect();await c.call('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
 try{while(next<inventory.length){const item=inventory[next++];c.events.exceptions.length=0;c.events.network.length=0;await c.call('Page.navigate',{url:'http://127.0.0.1:4173/en/'+(item.route?item.route+'/':'')});let state;
 for(let i=0;i<80;i++){await delay(25);state=await c.evaluate(`(()=>({ready:!!document.querySelector('#page')&&!!window.wiki,route:window.wiki?.route}))()`);if(state.ready&&state.route===item.route)break;}
 let info,layouts=[];if(state.ready&&state.route===item.route){
  for(const width of widths){await c.call('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});const layout=await c.evaluate(inspect);layouts.push({width,bodyWidth:layout.bodyWidth,overflow:layout.overflow});if(width===1600)info=layout;}
 }else info={ready:false,state};
 const row={route:item.route,file:item.file,...info,layouts,exceptions:[...c.events.exceptions],networkErrors:[...c.events.network]};
 for(const link of info.links||[])if(!links.has(link))links.set(link,item.route);
 for(const cl of info.unmatched||[]){const old=unknown.get(cl)||{class:cl,count:0,routes:[]};old.count++;if(old.routes.length<5)old.routes.push(item.route);unknown.set(cl,old);}
 delete row.links;rows.push(row);fs.appendFileSync(path.join(logs,'page-results.jsonl'),JSON.stringify(row)+'\n');
 if(!row.ready||!row.heading||row.missingStyles?.length||row.exceptions.length||row.networkErrors.length||row.brokenImages?.length||layouts.some(l=>l.overflow.length||l.bodyWidth>l.width+2))failures.push(row);
 if(++done%200===0)console.log(JSON.stringify({completed:done,total:inventory.length,issues:failures.length,last:item.route}));
 }}finally{await c.close();}}
(async()=>{fs.writeFileSync(path.join(logs,'page-results.jsonl'),'');await Promise.all(Array.from({length:4},(_,i)=>worker(i)));const missingLinks=[...links].filter(([route])=>!fs.existsSync(path.join(site,route,'index.html')));const report={pages:inventory.length,desktopWidths:widths,layoutChecks:rows.reduce((n,r)=>n+r.layouts.length,0),rendered:rows.filter(x=>x.ready).length,issuePages:failures.length,missingLinks,uniqueLinks:links.size,unknownClasses:[...unknown.values()].sort((a,b)=>b.count-a.count),failures};fs.writeFileSync(path.join(logs,'all-pages.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify({pages:report.pages,rendered:report.rendered,layoutChecks:report.layoutChecks,issuePages:report.issuePages,missingLinks,unknownClasses:report.unknownClasses.slice(0,25)}));if(failures.length||missingLinks.length)process.exitCode=1;})().catch(e=>{console.error(e.stack);process.exitCode=1;});
