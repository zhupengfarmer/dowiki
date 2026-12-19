'use strict';
const fs=require('fs'),path=require('path');
let original=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8');
let prefix=original.slice(0,original.indexOf('async function main(){')).replaceAll('portal-browser','portal-elementalist-browser').replaceAll('portal-screenshots','portal-elementalist-screenshots');
const main=String.raw`
async function ready(wanted){for(let i=0;i<120;i++){try{if(await ev('!!window.wiki && wiki.route==='+JSON.stringify(wanted)))return;}catch{}await delay(50);}throw Error('Page not ready '+wanted);}
async function navigate(href,wanted){await cdp('Page.navigate',{url:href});await ready(wanted);await settle();}
async function main(){try{
 let port;for(let i=0;i<150;i++){try{port=+fs.readFileSync(portFile,'utf8').split('\n')[0];if(port)break;}catch{}await delay(100);}if(!port)throw Error('No browser port');
 const target=(await(await fetch('http://127.0.0.1:'+port+'/json')).json()).find(x=>x.type==='page');ws=new WebSocket(target.webSocketDebuggerUrl);await new Promise((r,j)=>{ws.addEventListener('open',r,{once:true});ws.addEventListener('error',j,{once:true});});
 ws.addEventListener('message',e=>{const m=JSON.parse(e.data);if(m.id&&pending.has(m.id)){const p=pending.get(m.id);pending.delete(m.id);m.error?p.reject(Error(JSON.stringify(m.error))):p.resolve(m.result);}if(m.method==='Runtime.exceptionThrown')errors.push(m.params.exceptionDetails);});
 await cdp('Runtime.enable');await cdp('Page.enable');await cdp('Storage.clearDataForOrigin',{origin:'http://127.0.0.1:4173',storageTypes:'local_storage'});
 for(const width of [1280,1600,1920]){
  await cdp('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});
  await navigate('http://127.0.0.1:4173/guide/elementalist/','guide/elementalist');
  for(let i=0;i<8;i++){
   await go('guide/elementalist/'+i);await layout('elementalist '+i+' '+width);
   check('All systems '+i+' '+width,await ev('document.querySelectorAll("#systems .system-grid>div").length===6&&document.querySelectorAll(".board-loadout-card").length===4'));
   check('Readability '+i+' '+width,await ev('parseFloat(getComputedStyle(document.querySelector(".action-list p")).fontSize)>=16'));
   check('Stage navigation '+i+' '+width,await ev('document.querySelectorAll(".guide-toc a.active").length===1'));
   check('Content fits '+i+' '+width,await ev('[...document.querySelectorAll(".skill-slot,.system-grid>div,.point-order")].every(e=>e.scrollWidth<=e.clientWidth+1)'));
   if(width===1600&&[0,2,6,7].includes(i)){await shot('stage-'+i);if(i===6){await ev('document.querySelector("#build").scrollIntoView({block:"start",behavior:"instant"})');await shot('skills-and-ascendancy');await ev('scrollTo(0,0)');}}
  }
  await go('guide/elementalist/4');await ev('document.querySelector(".tree-details").open=true');await layout('Expanded boards '+width);
  check('Board tree '+width,await ev('document.querySelectorAll(".board-tree").length>0'));
  await ev('document.querySelector("[data-reading-mode]").click()');await layout('Reading mode '+width);await ev('document.querySelector("[data-reading-mode]").click()');
  await go('');await layout('Home '+width);check('Three guide cards '+width,await ev('document.querySelectorAll(".guide-card").length===3'));
  check('Cards fit '+width,await ev('[...document.querySelectorAll(".guide-card-content")].every(e=>e.scrollHeight<=e.clientHeight+1)'));
  if(width===1600)await shot('home');
  await go('guide');await layout('Guide index '+width);check('Guide index links '+width,await ev('document.querySelectorAll(".guide-card").length===3'));
 }
 await go('guide/elementalist/2');await ev('document.querySelector(".save-btn[data-save]").click()');await go('saved');check('Guide saved',await ev('document.querySelector("#page").textContent.includes("元素使")'));
 for(const term of ['元素师','元素使']){await ev('document.querySelector("#globalSearch").value='+JSON.stringify(term)+';document.querySelector("#globalSearch").dispatchEvent(new Event("input",{bubbles:true}));');check('Search '+term,await ev('[...document.querySelectorAll(".search-result")].some(e=>e.textContent.includes("元素使开荒攻略"))'));}
 await navigate('http://127.0.0.1:4173/guide/elementalist/5/','guide/elementalist/5');await cdp('Page.reload');await ready('guide/elementalist/5');check('Direct refresh',await ev('document.querySelector(".phase-title").textContent.includes("50–60")'));
 const d=await ev('wiki.data');check('Version',d.updates[0].siteVersion==='1.3.0'&&d.version==='0.53.142');check('Seven stages plus endgame',d.guides.elementalist.phases.length===8);
 check('No public research records',!/screen2-|natural-prism|refit-targets|recovered|模拟日志|验证过程/.test(JSON.stringify(d.guides.elementalist)));
 const routes=['guide/monk/3','guide/knight/7','shop','shop/stars','guide/systems/combat','guide/combat','guide/systems/blood-moon','updates'];
 for(const r of routes){await go(r);await layout('Regression '+r);}
 await go('guide/systems/blood-moon');check('Blood moon HP corrected',await ev('document.querySelector("#page").textContent.includes("19.88 亿")'));
 await go('guide/systems/combat');check('Combat chapters',await ev('document.querySelectorAll(".combat-chapter").length===15'));check('Calculator unchanged',await ev('document.querySelector("#combatExpected").textContent==="5,678.4"'));
 await go('updates');check('History maintained',await ev('document.querySelectorAll(".update-entry").length===5&&document.querySelector(".update-entry").textContent.includes("1.3.0")'));await shot('updates');
 const {pathToFileURL}=require('url');await navigate(pathToFileURL(path.join(out,'guide/elementalist/7/index.html')).href,'guide/elementalist/7');await layout('Offline guide');check('Offline content',await ev('document.querySelector("#page").textContent.includes("尚未取得吸血伙伴时先在黄昏积累")'));await ev('document.querySelector(".guide-toc a").click()');await ready('guide/elementalist/0');check('Offline stage navigation',await ev('wiki.route==="guide/elementalist/0"'));
 check('No script errors',errors.length===0,errors);
 }finally{if(ws?.readyState===1){try{await cdp('Browser.close');}catch{}ws.close();}for(let i=0;i<60&&browser.exitCode===null;i++)await delay(100);browser.unref();fs.closeSync(log);const result={siteVersion:'1.3.0',gameVersion:'0.53.142',date:'2026-12-11',passed:checks.filter(c=>c.pass).length,total:checks.length,errors,checks};fs.writeFileSync(path.join(logs,'portal-elementalist-validation-v1.3.0.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({passed:result.passed,total:result.total,errors:errors.length}));}}
main().catch(e=>{console.error(e);process.exitCode=1;});
`;
new Function('require','__dirname',prefix+main)(require,__dirname);
