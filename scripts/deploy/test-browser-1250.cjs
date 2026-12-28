'use strict';
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),{spawn}=require('node:child_process');
const root=require('../env.cjs').setup(),{connect}=require('../../work/portal/cdp-audit-client.cjs');
const log=path.join(root,'work/logs/deploy-1250'),profile=path.join(root,'work/tests/deploy-1250-browser'),cache=path.join(root,'work/cache/deploy-1250-browser');
for(const p of [log,profile,cache]){fs.mkdirSync(p,{recursive:true});assert(fs.realpathSync(p).toLowerCase().startsWith('e:\\codex\\'));}
const pause=ms=>new Promise(r=>setTimeout(r,ms)),results=[];let browser,client;
async function until(expression){for(let i=0;i<500;i++){try{if(await client.evaluate(expression))return;}catch(e){if(!/context|navigat|target/i.test(e.message))throw e;}await pause(100);}throw Error('Timed out: '+expression);}
(async()=>{try{
 browser=spawn('C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',['--headless=new','--disable-gpu','--no-first-run','--no-default-browser-check','--remote-debugging-port=9285','--user-data-dir='+profile,'--disk-cache-dir='+cache,'--log-file='+path.join(log,'browser.log'),'about:blank'],{windowsHide:true,stdio:'ignore'});
 for(let i=0;i<100;i++){try{await fetch('http://127.0.0.1:9285/json/version');break;}catch{await pause(100);}}
 client=await connect(9285);await client.call('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
 for(const host of (process.env.DOWIKI_CHECK_HOST?[process.env.DOWIKI_CHECK_HOST]:['dungekon.baizhigame.cn','do.baizhigame.cn']))for(const locale of (process.env.DOWIKI_CHECK_LOCALE?[process.env.DOWIKI_CHECK_LOCALE]:['','en/'])){
  const origin='https://'+host;
  await client.call('Page.navigate',{url:origin+'/'+locale+'world/endless/'});
  await until('location.hostname==='+JSON.stringify(host)+'&&location.pathname==='+JSON.stringify('/'+locale+'world/endless/')+'&&!!document.querySelector("#endgameLayer")&&!!window.wiki');
  for(const floor of [6000,6001,12000]){
   await client.evaluate('(()=>{const e=document.querySelector("#endgameLayer");e.value='+floor+';e.dispatchEvent(new Event("change",{bubbles:true}));})()');
   await until('!!document.querySelector("#endgameLayerEnemies tbody tr") && document.querySelector("#endgameLayer").value==='+JSON.stringify(String(floor)));
   await pause(150);
   const state=await client.evaluate('({text:document.querySelector("#page").innerText,max:+document.querySelector("#endgameLayer").max,overflow:document.documentElement.scrollWidth>innerWidth+2})');
   fs.writeFileSync(path.join(log,'latest-stage-state.json'),JSON.stringify({host,locale,floor,...state},null,2));
   // The English guide correctly calls a percentage increase from zero shields "undefined".
   assert.equal(state.max,12000);assert(!state.overflow);assert(!/NaN|(?:^|\n)undefined(?:$|\n)|面板载入失败|Could not load stats/.test(state.text));if(floor>=6001)assert(state.text.includes('Qa'));if(floor===12000){assert(/3[,，]?658/.test(state.text));assert(state.text.includes('82.206'));}
   results.push({host,locale,floor,pass:true});
  }
  for(const width of [1366,1600,1920]){await client.call('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});assert(!await client.evaluate('document.documentElement.scrollWidth>innerWidth+2'));}
  await client.call('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
  if(host==='dungekon.baizhigame.cn'){await client.evaluate('document.querySelector("#page").scrollIntoView()');const shot=await client.call('Page.captureScreenshot',{format:'png'});fs.writeFileSync(path.join(log,locale?'online-en.png':'online-zh.png'),Buffer.from(shot.data,'base64'));}
  for(const route of ['guide/systems/version-0182','guide/systems/combat','world/uber','planner/','updates/']){
   await client.evaluate('window.__deployReady=false;window.wiki.go('+JSON.stringify(route)+',false).then(()=>window.__deployReady=true);true');
   await until('window.__deployReady && !!document.querySelector("#page h1")');
   const page=await client.evaluate('({title:document.querySelector("#page h1").textContent,text:document.querySelector("#page").innerText,overflow:document.documentElement.scrollWidth>innerWidth+2})');
   assert(page.title&&!page.overflow,host+'/'+locale+route);assert(!/NaN|(?:^|\n)undefined(?:$|\n)/.test(page.text));if(route==='guide/systems/version-0182')assert(page.text.includes('0.53.182'));results.push({host,locale,route,title:page.title,pass:true});
  }
  const Core=require('../../work/portal/planner-core.js'),pd=JSON.parse(fs.readFileSync(path.join(root,'outputs/攻略站/planner-data.zh-CN.json'))),build=Core.blank();build.w='sword';build.sk[0]={id:'k_arc',v:'k_arc',s:'',gl:20,sl:1,q:0};
  await client.call('Page.navigate',{url:origin+'/'+locale+'planner/#build='+await Core.encode(Core.normalize(pd,build))});
  await until('!!window.BuildPlanner && !!document.querySelector(".pl-toolbar")');
  await client.evaluate('document.querySelector("[data-p-action=tab][data-tab=skills]").click()');await until('!!document.querySelector("[data-c-key=endless]")');
  assert.equal(await client.evaluate('document.querySelector("[data-c-key=endless]").max'),'12000');
  await client.evaluate('(()=>{const e=document.querySelector("[data-c-key=endless]");e.value="12000";e.dispatchEvent(new Event("change",{bubbles:true}));})()');
  assert.equal(await client.evaluate('window.BuildPlanner.getState().calc.endless'),12000);results.push({host,locale,plannerLayer:12000,pass:true});
 }
 assert.deepEqual(client.events.exceptions,[]);assert.deepEqual(client.events.console,[]);assert.deepEqual(client.events.network,[]);
 fs.writeFileSync(path.join(log,'browser-validation.json'),JSON.stringify({pass:true,siteVersion:'1.25.0',gameVersion:'0.53.182',checks:results.length,results,events:client.events},null,2));
 console.log(JSON.stringify({pass:true,checks:results.length,domains:2,locales:2,widths:[1366,1600,1920]}));
}finally{if(client){try{await client.call('Browser.close');}catch{}}if(browser)await Promise.race([new Promise(r=>browser.once('exit',r)),pause(5000)]);}})().catch(e=>{console.error(e.message);process.exitCode=1;});
