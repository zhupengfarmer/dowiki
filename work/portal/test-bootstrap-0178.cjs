'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert/strict'),{spawn}=require('child_process');
const {createWikiServer}=require('./stats-server.cjs'),{connect}=require('./cdp-audit-client.cjs');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),logs=path.join(root,'work/logs/game-update-20261215b'),tmp=path.join(root,'work/tests/game-update-20261215b');fs.mkdirSync(tmp,{recursive:true});
const delay=ms=>new Promise(r=>setTimeout(r,ms));let checks=0;function check(ok,label){assert(ok,label);checks++;}
function normalizeOriginal(value){return value;}
function harness(dir,fail=()=>false){const requests=[],b={window:{WIKI_LOAD_TIMEOUT_MS:500,WIKI_LOAD_RETRY_MS:0},URL,setTimeout,clearTimeout,localStorage:{getItem(){return '[]';}}};b.document={baseURI:'http://test/',createElement(){return {remove(){}};},head:{appendChild(s){const name=new URL(s.src).pathname.slice(1);requests.push(name);if(fail(name))return;setTimeout(()=>{try{vm.runInContext(fs.readFileSync(path.join(dir,name),'utf8'),b);s.onload?.();}catch(e){console.error(name,e.message);s.onerror?.();}},0);}}};vm.createContext(b);vm.runInContext(fs.readFileSync(path.join(dir,'data.js'),'utf8'),b);return {b,requests,ensure:r=>b.window.ensureWikiData(r)};}
const expectedEntryCount=Object.keys(JSON.parse(fs.readFileSync(path.join(logs,'zh-CN-original.json'))).data.entries).length;
let server,browser,c;
(async()=>{try{
 const routes=new Set(['','items','enemies','minions','classes','shop','tools','saved','updates','statuses','planner','tools/affixes','tools/acquisition','tools/enhance','tools/defense','tools/level','guide','guide/faq','world','world/uber','world/endless','classes/paragon','classes/doomcaller','guide/systems/version-0178','guide/systems/doomcaller']);
 for(const locale of ['','en']){
  const dir=path.join(site,locale),original=normalizeOriginal(JSON.parse(fs.readFileSync(path.join(logs,(locale||'zh-CN')+'-original.json')))),h=harness(dir),D=h.b.window.WIKI_DATA;
  check(fs.statSync(path.join(dir,'data.js')).size<80000,'Bootstrap below 80KB '+locale);await h.b.window.ensureWikiIndex();check(Object.keys(D.entries).length===expectedEntryCount,'Complete index '+locale);
  check(JSON.stringify(Object.keys(D.entries))===JSON.stringify(Object.keys(original.data.entries)),'Stable ordering '+locale);
  for(const[id,e]of Object.entries(original.data.entries)){await h.ensure(e.route);const current=D.entries[id];for(const[key,v]of Object.entries(e))check(JSON.stringify(current[key])===JSON.stringify(v),'Full entry preserved '+locale+' '+id+'.'+key);
   const old=original.chunks['detail-'+h.b.window.wikiDataShard(id)]||{};for(const[key,v]of Object.entries(old.details?.[id]||{}))check(JSON.stringify(current[key])===JSON.stringify(v),'Original detail preserved '+id+'.'+key);
   check(JSON.stringify(D.relations)===JSON.stringify(old.relationsByEntry?.[id]||[]),'Relations '+id);
  }
  await h.b.window.ensureWikiSearch();for(const[id,e]of Object.entries(original.data.entries))check(D.entries[id].desc===e.desc,'Full search description '+locale+' '+id);
  for(const a of original.data.articles){await h.ensure(a.route);const current=D.articles.find(x=>x.id===a.id);assert.deepEqual(JSON.parse(JSON.stringify(current)),a);checks++;routes.add(a.route);}
  for(const[cls,g]of Object.entries(original.data.guides)){await h.ensure('guide/'+cls+'/7');check(JSON.stringify(D.guides[cls])===JSON.stringify(g),'Guide '+locale+' '+cls);for(let i=0;i<g.phases.length;i++)routes.add('guide/'+cls+'/'+i);}
  for(const[cat,v]of Object.entries(D.cats))routes.add(v.group+'/'+cat);for(const cls of Object.keys(D.classes))routes.add('classes/'+cls);
  for(const z of D.zones){routes.add(z.route);routes.add(z.route+'/2-7');}
  for(const id of ['stat:mcr_bp','stat:vs_slowed_bp','status:e_slow','skill:mk_rising','skill:el_orbs','skill:m_blink','skill:k_stand','mythic:first_step','material:cube_taz','ascnode:as_stonefist_0','effect:colossus'])if(D.entries[id])routes.add(D.entries[id].route);
  const fresh=harness(dir);await fresh.ensure('planner');check(!fresh.requests.some(f=>/text-|article-|guide-|detail-|world|acquisition/.test(f)),'Planner only downloads index '+locale);
 }
 let fail=true;const h=harness(site,()=>fail);await assert.rejects(h.ensure(''));check(true,'Bounded index timeout');fail=false;await h.ensure('');check(Object.keys(h.b.window.WIKI_DATA.entries).length===expectedEntryCount,'Retry restores index');
 server=createWikiServer({root:site,dataDir:path.join(tmp,'data')});await new Promise(r=>server.listen(0,'127.0.0.1',r));const base='http://127.0.0.1:'+server.address().port;
 browser=spawn('C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',['--headless=new','--disable-gpu','--no-first-run','--no-default-browser-check','--remote-debugging-port=9267','--user-data-dir='+path.join(root,'work/cache/game-update-20261215b/browser'),'--disk-cache-dir='+path.join(root,'work/cache/game-update-20261215b/browser/cache'),'--log-file='+path.join(logs,'browser.log'),'about:blank'],{windowsHide:true,stdio:'ignore'});
 for(let i=0;i<60;i++){try{await fetch('http://127.0.0.1:9267/json/version');break;}catch{await delay(100);}}c=await connect(9267);await c.call('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
 const rows=[];for(const locale of ['','en/'])for(const route of routes){
  c.events.exceptions.length=0;c.events.network.length=0;c.events.console.length=0;await c.call('Page.navigate',{url:base+'/'+locale+(route?route+'/':'')});let ready=false;for(let i=0;i<250;i++){await delay(20);if(await c.evaluate('!!window.wiki&&!!document.querySelector("#page h1")')){ready=true;break;}}
  const info=await c.evaluate('({heading:document.querySelector("#page h1")?.textContent,overflow:document.documentElement.scrollWidth>innerWidth+2,bootError:!!document.getElementById("wikiBootRetry"),text:document.getElementById("page")?.textContent.slice(0,120)})');
  check(ready&&!info.overflow&&!info.bootError&&!c.events.exceptions.length&&!c.events.network.length,'Browser '+locale+route+' '+JSON.stringify({info,exceptions:c.events.exceptions,network:c.events.network,console:c.events.console}));rows.push({locale,route,...info});
 }
 for(const locale of ['','en/']){
  await c.call('Page.navigate',{url:base+'/'+locale});for(let i=0;i<250;i++){await delay(20);if(await c.evaluate('!!window.wiki'))break;}
  const q=locale?'slow':'减速';await c.evaluate('document.getElementById("globalSearch").value='+JSON.stringify(q)+';document.getElementById("globalSearch").dispatchEvent(new Event("input",{bubbles:true}));');for(let i=0;i<300;i++){await delay(20);if(await c.evaluate('document.querySelectorAll(".search-result").length>0'))break;}check(await c.evaluate('document.querySelectorAll(".search-result").length>0'),'Async full text search '+locale);
  // Navigate within one document after full search, then verify details and lazy article data.
  await c.evaluate('document.querySelector(".search-result").click()');await delay(300);check(await c.evaluate('!!document.querySelector("#page h1")&&!document.getElementById("wikiBootRetry")'),'Search navigation '+locale);
  for(const width of [1280,1920]){await c.call('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});check(await c.evaluate('document.documentElement.scrollWidth<=innerWidth+2'),'Desktop width '+width+' '+locale);}
 }
 await c.call('Page.addScriptToEvaluateOnNewDocument',{source:'window.WIKI_LOAD_TIMEOUT_MS=70;window.WIKI_LOAD_RETRY_MS=0;'});await c.call('Network.setBlockedURLs',{urls:['*data-index-*']});for(const locale of ['','en/']){await c.call('Page.navigate',{url:base+'/'+locale});for(let i=0;i<100;i++){await delay(20);if(await c.evaluate('!!document.getElementById("wikiBootRetry")'))break;}check(await c.evaluate('!!document.getElementById("wikiBootRetry")'),'Localized index failure '+locale);}
 await c.call('Network.setBlockedURLs',{urls:[]});await c.call('Page.reload');for(let i=0;i<200;i++){await delay(20);if(await c.evaluate('!!window.wiki'))break;}check(await c.evaluate('!!window.wiki'),'Browser retry recovery');
 fs.writeFileSync(path.join(logs,'browser.json'),JSON.stringify(rows,null,2));fs.writeFileSync(path.join(logs,'validation.json'),JSON.stringify({pass:true,checks,browserPages:rows.length,entryRoutes:expectedEntryCount*2,siteVersion:'1.21.0'},null,2));console.log({pass:true,checks,browserPages:rows.length});
}finally{if(c)await c.close().catch(()=>{});browser?.kill();if(server)await new Promise(r=>server.close(r));}})().catch(e=>{console.error(e.stack);process.exitCode=1;});

