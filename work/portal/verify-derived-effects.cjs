'use strict';
const fs=require('fs'),path=require('path'),root=path.resolve(__dirname,'../..'),task='derived-effects-20261212';
const server=require('./stats-server.cjs').createWikiServer({root:path.join(root,'outputs/攻略站'),dataDir:path.join(root,'work/tests',task,'effect-browser-stats'),trustedProxyCidrs:''});
server.listen(4182,'127.0.0.1',()=>{
 const source=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8'),prefix=source.slice(0,source.indexOf('async function main(){')).replaceAll('portal-browser',task+'-effect-browser').replaceAll('portal-screenshots',task+'/screenshots-effects');
 const main=String.raw`
 async function ready(route){for(let i=0;i<120;i++){try{if(await ev('!!window.wiki&&wiki.route==='+JSON.stringify(route)))return;}catch{}await delay(50);}throw Error('Page not ready '+route);}
 async function main(){try{
 let port;for(let i=0;i<150;i++){try{port=+fs.readFileSync(portFile,'utf8').split('\n')[0];if(port)break;}catch{}await delay(100);}if(!port)throw Error('No browser port');
 const target=(await(await fetch('http://127.0.0.1:'+port+'/json')).json()).find(x=>x.type==='page');ws=new WebSocket(target.webSocketDebuggerUrl);await new Promise((r,j)=>{ws.addEventListener('open',r,{once:true});ws.addEventListener('error',j,{once:true});});
 ws.addEventListener('message',e=>{const m=JSON.parse(e.data);if(m.id&&pending.has(m.id)){const p=pending.get(m.id);pending.delete(m.id);m.error?p.reject(Error(JSON.stringify(m.error))):p.resolve(m.result);}if(m.method==='Runtime.exceptionThrown')errors.push(m.params.exceptionDetails);});await cdp('Runtime.enable');await cdp('Page.enable');
 await cdp('Page.navigate',{url:'http://127.0.0.1:4182/enemies/effect/aftershock/'});await ready('enemies/effect/aftershock');
 for(const width of [1280,1600,1920]){
  await cdp('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});
  for(const route of ['enemies/effect','enemies/effect/aftershock','enemies/effect/granite-burst','classes/ascnode/as_earthshaker_3','enemies/stat/boss_bp','enemies/stat/dodge_bp','enemies/enemy/keep_banshee']){
   await go(route);await layout(route+' '+width);await ev('[...document.querySelectorAll(".effect-more")].forEach(e=>e.open=true)');await layout('Expanded '+route+' '+width);
   check('Cards no internal overflow '+route+' '+width,await ev('[...document.querySelectorAll(".secondary-card,.effect-source-list>div,.effect-chain,.effect-steps")].every(e=>e.scrollWidth<=e.clientWidth+2)'));
  }
 }
 await cdp('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
 const effects=await ev('Object.values(wiki.data.entries).filter(e=>e.cat==="effect").map(e=>({id:e.id,name:e.name,route:e.route,hasDamage:e.damageScaling.components.length>0}))');
 for(const e of effects){await go(e.route);await layout('Every effect '+e.id);check('Effect identity and sources '+e.id,await ev('document.querySelector("h1").textContent==='+JSON.stringify(e.name)+'&&document.querySelector("#page").textContent.includes("触发来源与前提")'));check('Rendered known effect links '+e.id,await ev('[...document.querySelectorAll("#page [data-route]")].every(e=>!!wiki.data.entries[Object.keys(wiki.data.entries).find(id=>wiki.data.entries[id].route===e.dataset.route)]||!e.dataset.route.startsWith("enemies/effect/"))'));}
 await go('enemies/effect/aftershock');let text=await ev('document.querySelector("#page").textContent');for(const phrase of ['150%','6 层','不适用','范围','平均暴击'])check('Aftershock explanation '+phrase,text.includes(phrase));
 await ev('[...document.querySelectorAll(".effect-more")].forEach(e=>e.open=true)');check('Source expansion works',await ev('document.querySelectorAll(".effect-source-list>div").length>8'));await shot('01-余震独立词条');
 await go('enemies/status/granite');await ev('[...document.querySelectorAll(".effect-more")].forEach(e=>e.open=true)');check('Granite links tertiary aftershock',await ev('!!document.querySelector(\'#page a[data-route="enemies/effect/aftershock"]\')'));await shot('02-护盾爆炸与三级效果');
 await ev('document.querySelector(\'#page a[data-route="enemies/effect/aftershock"]\').click()');check('Tertiary link opens effect',await ev('wiki.route==="enemies/effect/aftershock"'));
 await ev('document.querySelector("#globalSearch").value="余震";document.querySelector("#globalSearch").dispatchEvent(new Event("input",{bubbles:true}));');check('Exact search prioritizes aftershock',await ev('document.querySelector(".search-result").dataset.route==="enemies/effect/aftershock"'));check('Recast remains separate search result',await ev('[...document.querySelectorAll(".search-result")].some(e=>e.dataset.route==="classes/ascnode/as_earthshaker_3")'));await ev('document.querySelector(".search-result").click()');check('Exact search opens effect',await ev('wiki.route==="enemies/effect/aftershock"'));
 await cdp('Page.reload');await ready('enemies/effect/aftershock');check('Deep refresh works',await ev('document.querySelector("h1").textContent==="余震"'));
 await go('enemies/effect');check('Effect catalog pagination',await ev('!!document.querySelector(".pagination")'));await ev('document.querySelector("#catalogSearch").value="余震";document.querySelector("#catalogSearch").dispatchEvent(new Event("input",{bubbles:true}));');check('Catalog search includes full and recast',await ev('document.querySelectorAll(".entry-card").length>=2'));await shot('03-衍生效果搜索');
 await go('enemies/stat/boss_bp');check('Elite true scope visible',await ev('document.querySelector("#page").textContent.includes("Uber")&&document.querySelector("#page").textContent.includes("同波随从")'));await shot('04-精英伤范围');
 await go('enemies/stat/dodge_bp');check('Dodge cap and monsters visible',await ev('document.querySelector("#page").textContent.includes("45%")&&document.querySelector("#page").textContent.includes("要塞女妖 30%")'));await shot('05-闪避命中机制');
 const enemies=await ev('Object.values(wiki.data.entries).filter(e=>e.cat==="enemy"&&e.dodge_bp>0).map(e=>({route:e.route,dodge:e.dodge_bp/100}))');for(const e of enemies){await go(e.route);check('Monster actual dodge visible '+e.route,await ev('document.querySelector("#page").textContent.includes("怪物基础闪避率 '+e.dodge+'%")'));}
 await cdp('Page.navigate',{url:require('url').pathToFileURL(path.join(out,'enemies/effect/aftershock/index.html')).href});await ready('enemies/effect/aftershock');check('Offline aftershock detail',await ev('document.querySelector("h1").textContent==="余震"&&document.querySelector("#page").textContent.includes("触发来源与前提")'));
 check('No browser errors',errors.length===0,errors);
 }finally{if(ws?.readyState===1){try{await cdp('Browser.close');}catch{}ws.close();}for(let i=0;i<60&&browser.exitCode===null;i++)await delay(100);browser.unref();fs.closeSync(log);const result={siteVersion:'1.11.3',gameVersion:'0.53.172',total:checks.length,passed:checks.filter(c=>c.pass).length,errors,checks};fs.writeFileSync(path.join(logs,'derived-effects-20261212/effect-browser-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({total:result.total,passed:result.passed,errors:errors.length}));globalThis.__effectServer.close();}}
 main().catch(e=>{console.error(e);process.exitCode=1;});
 `;
 globalThis.__effectServer=server;new Function('require','__dirname',prefix+main)(require,__dirname);
});
