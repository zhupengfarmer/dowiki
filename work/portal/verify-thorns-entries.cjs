'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),task='thorns-bd-20261212';
const server=require('./stats-server.cjs').createWikiServer({root:path.join(root,'outputs/攻略站'),dataDir:path.join(root,'work/tests',task,'entry-browser-stats'),trustedProxyCidrs:''});
server.listen(4182,'127.0.0.1',()=>{
 const source=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8');
 const prefix=source.slice(0,source.indexOf('async function main(){')).replaceAll('portal-browser',task+'-entry-browser').replaceAll('portal-screenshots',task+'/screenshots-entry');
 const main=String.raw`
 async function ready(route){for(let i=0;i<120;i++){try{if(await ev('!!window.wiki&&wiki.route==='+JSON.stringify(route)))return;}catch{}await delay(50);}throw Error('Page not ready '+route);}
 async function main(){try{
 let port;for(let i=0;i<150;i++){try{port=+fs.readFileSync(portFile,'utf8').split('\n')[0];if(port)break;}catch{}await delay(100);}if(!port)throw Error('No browser port');
 const target=(await(await fetch('http://127.0.0.1:'+port+'/json')).json()).find(x=>x.type==='page');ws=new WebSocket(target.webSocketDebuggerUrl);await new Promise((r,j)=>{ws.addEventListener('open',r,{once:true});ws.addEventListener('error',j,{once:true});});
 ws.addEventListener('message',e=>{const m=JSON.parse(e.data);if(m.id&&pending.has(m.id)){const p=pending.get(m.id);pending.delete(m.id);m.error?p.reject(Error(JSON.stringify(m.error))):p.resolve(m.result);}if(m.method==='Runtime.exceptionThrown')errors.push(m.params.exceptionDetails);});await cdp('Runtime.enable');await cdp('Page.enable');
 for(const [route,phrase]of [['enemies/stat/thorns','护盾全额吸收也可以'],['classes/node/sp_titan_ironhide_0','暴击率上限 70%'],['classes/node/sp_artificer_siegewright_0','以攻击者为中心'],['classes/node/sp_artificer_siegewright_1','不必等待敌人攻击']]){
 await cdp('Emulation.setDeviceMetricsOverride',{width:1280,height:1100,deviceScaleFactor:1,mobile:false});await cdp('Page.navigate',{url:'http://127.0.0.1:4182/'+route+'/'});await ready(route);await layout('Thorns detail '+route);check('Detail mechanics visible '+route,await ev('document.querySelector("#page").textContent.includes('+JSON.stringify(phrase)+')'));
 const html=await(await fetch('http://127.0.0.1:4182/'+route+'/')).text();check('Static fallback notes '+route,html.includes(phrase)&&html.includes('data-thorns-notes'));
 }
 await cdp('Page.navigate',{url:require('url').pathToFileURL(path.join(out,'enemies/stat/thorns/index.html')).href});await ready('enemies/stat/thorns');check('Offline thorns notes',await ev('document.querySelector("#page").textContent.includes("平直荆棘先乘适用主属性")'));
 await cdp('Page.navigate',{url:'http://127.0.0.1:4182/updates/'});await ready('updates');await ev('document.querySelector("#globalSearch").value="荆棘";document.querySelector("#globalSearch").dispatchEvent(new Event("input",{bubbles:true}));');check('Search thorns links to detail',await ev('[...document.querySelectorAll(".search-result")].some(e=>e.getAttribute("data-route")==="enemies/stat/thorns")'));
 await ev('document.querySelector(\'.search-result[data-route="enemies/stat/thorns"]\').click()');check('Search thorns actual navigation',await ev('wiki.route==="enemies/stat/thorns"&&document.querySelector("#page").textContent.includes("护盾全额吸收也可以")'));await shot('01-荆棘详情');
 check('No browser errors',errors.length===0,errors);
 }finally{if(ws?.readyState===1){try{await cdp('Browser.close');}catch{}ws.close();}for(let i=0;i<60&&browser.exitCode===null;i++)await delay(100);browser.unref();fs.closeSync(log);const result={siteVersion:'1.11.2',gameVersion:'0.53.172',total:checks.length,passed:checks.filter(c=>c.pass).length,errors,checks};fs.writeFileSync(path.join(logs,'thorns-bd-20261212/entry-browser-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({total:result.total,passed:result.passed,errors:errors.length}));globalThis.__thornsEntryServer.close();}}
 main().catch(e=>{console.error(e);process.exitCode=1;});
 `;
 globalThis.__thornsEntryServer=server;new Function('require','__dirname',prefix+main)(require,__dirname);
});
