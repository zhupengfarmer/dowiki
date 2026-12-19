'use strict';
const fs=require('fs'),path=require('path');
let original=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8');
let prefix=original.slice(0,original.indexOf('async function main(){')).replaceAll('portal-browser','portal-ranger-browser').replaceAll('portal-screenshots','portal-ranger-screenshots');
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
  await navigate('http://127.0.0.1:4173/guide/ranger/','guide/ranger');
  for(let i=0;i<8;i++){
   await go('guide/ranger/'+i);await layout('ranger '+i+' '+width);
   check('All systems '+i+' '+width,await ev('document.querySelectorAll("#systems .system-grid>div").length===6&&document.querySelectorAll(".board-loadout-card").length===4'));
   check('Readability '+i+' '+width,await ev('parseFloat(getComputedStyle(document.querySelector(".action-list p")).fontSize)>=16'));
   check('Stage navigation '+i+' '+width,await ev('document.querySelectorAll(".guide-toc a.active").length===1'));
   check('Content fits '+i+' '+width,await ev('[...document.querySelectorAll(".skill-slot,.system-grid>div,.point-order")].every(e=>e.scrollWidth<=e.clientWidth+1)'));
   if(width===1600&&[0,2,6,7].includes(i)){await shot('stage-'+i);if(i===6){await ev('document.querySelector("#build").scrollIntoView({block:"start",behavior:"instant"})');await shot('skills-and-ascendancy');await ev('scrollTo(0,0)');}}
  }
  await go('guide/ranger/5');
  await ev('document.querySelector(".defensive-stars").open=true');
  await layout('Ranger defense alternative '+width);
  check('Alternative point order '+width,await ev('document.querySelectorAll(".defensive-stars .point-order>div").length===60'));
  await go('guide/ranger/4');await ev('document.querySelector(".tree-details").open=true');await layout('Expanded boards '+width);
  check('Board tree '+width,await ev('document.querySelectorAll(".board-tree").length>0'));
  await ev('document.querySelector("[data-reading-mode]").click()');await layout('Reading mode '+width);await ev('document.querySelector("[data-reading-mode]").click()');
  await go('');await layout('Home '+width);check('Four guide cards '+width,await ev('document.querySelectorAll(".guide-card").length===6'));
  check('Cards fit '+width,await ev('[...document.querySelectorAll(".guide-card-content")].every(e=>e.scrollHeight<=e.clientHeight+1)'));
  if(width===1600)await shot('home');
  await go('guide');await layout('Guide index '+width);check('Guide index links '+width,await ev('document.querySelectorAll(".guide-card").length===6'));
 }
 await go('guide/ranger/2');await ev('document.querySelector(".save-btn[data-save]").click()');await go('saved');check('Guide saved',await ev('document.querySelector("#page").textContent.includes("游侠")'));
 for(const term of ['游侠','RANGER','弓箭']){await ev('document.querySelector("#globalSearch").value='+JSON.stringify(term)+';document.querySelector("#globalSearch").dispatchEvent(new Event("input",{bubbles:true}));');check('Search '+term,await ev('[...document.querySelectorAll(".search-result")].some(e=>e.textContent.includes("游侠开荒攻略"))'));}
 await navigate('http://127.0.0.1:4173/guide/ranger/5/','guide/ranger/5');await cdp('Page.reload');await ready('guide/ranger/5');check('Direct refresh',await ev('document.querySelector(".phase-title").textContent.includes("50–60")'));
 const d=await ev('wiki.data');check('Version',d.updates[0].siteVersion==='1.7.0'&&d.version==='0.53.170');check('Seven stages plus endgame',d.guides.ranger.phases.length===8);
 check('No public research records',!/screen2-|natural-prism|refit-targets|recovered|模拟日志|验证过程/.test(JSON.stringify(d.guides.ranger)));
 const routes=['guide/monk/3','guide/knight/7','guide/mage/6','guide/assassin/6',...Array.from({length:8},(_,i)=>'guide/elementalist/'+i),'shop','shop/stars','guide/systems/combat','guide/combat','guide/systems/blood-moon','updates'];
 for(const r of routes){await go(r);await layout('Regression '+r);}
 await go('guide/systems/blood-moon');check('Blood moon HP corrected',await ev('document.querySelector("#page").textContent.includes("19.88 亿")'));
 await go('guide/systems/combat');check('Combat chapters',await ev('document.querySelectorAll(".combat-chapter").length===15'));check('Calculator unchanged',await ev('document.querySelector("#combatExpected").textContent==="5,678.4"'));
 await go('updates');check('History maintained',await ev('document.querySelectorAll(".update-entry").length===9&&document.querySelector(".update-entry").textContent.includes("1.7.0")'));await shot('updates');
 await cdp('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
 for(const cls of ['monk','knight','elementalist','assassin','mage','ranger'])for(let i=0;i<8;i++){
  await go('guide/'+cls+'/'+i);await layout('Updated '+cls+' '+i);
  check('Updated resources '+cls+' '+i,await ev('document.querySelector("#page").textContent.includes("'+(cls==='monk'||cls==='knight'?'战利品':'自动入库')+'")'));
 }
 for(const r of ['guide/systems/version-0170','guide/systems/sigils','guide/systems/loot','classes/skill/r_ballista_poi','classes/skill/el_avatar','classes/skill/el_erupt','classes/skill/m_pyre','enemies/stat/dr_bp']){await go(r);await layout('New data '+r);}
 await go('classes/skill/el_avatar');check('Avatar range corrected',await ev('document.querySelector("#page").textContent.includes("8.5 米")'));await shot('avatar-range');
 await go('guide/systems/sigils');check('Fusion and drop caps present',await ev('document.querySelector("#page").textContent.includes("100 枚")&&document.querySelector("#page").textContent.includes("0.8%")'));
 await go('guide/systems/loot');check('Overflow and mail rules present',await ev('document.querySelector("#page").textContent.includes("丢失")&&document.querySelector("#page").textContent.includes("24 小时")'));
 await go('guide/systems/combat');check('Runtime caps clarified',await ev('document.querySelector("#page").textContent.includes("面板可超出")&&document.querySelector("#page").textContent.includes("60%")'));await shot('caps');
 await go('guide/systems/version-0170');await shot('version-summary');
 await go('');await shot('home-updated');
 const current=await ev('wiki.data');check('New source tables',current.entries['skill:r_ballista_poi'].damage==='poison'&&current.entries['skill:m_pyre'].cost===70&&current.entries['skill:el_avatar'].reach===85);
 const imageFiles=[...new Set([...Object.values(current.entries).map(e=>e.image),...Object.values(current.ui),...Object.values(current.classes).flatMap(c=>[c.image,c.splash]),...Object.values(current.art),...current.shop.products.map(p=>p.image)].filter(Boolean))];
 check('Every new game image exists',imageFiles.every(f=>fs.existsSync(path.join(out,f))));
 check('Every entry has direct page',Object.values(current.entries).every(e=>fs.existsSync(path.join(out,e.route,'index.html'))));
 const {pathToFileURL}=require('url');await navigate(pathToFileURL(path.join(out,'guide/ranger/7/index.html')).href,'guide/ranger/7');await layout('Offline guide');check('Offline content',await ev('document.querySelector("#page").textContent.includes("升级完成后，先积累黄昏装备与技能石")'));await ev('document.querySelector(".guide-toc a").click()');await ready('guide/ranger/0');check('Offline stage navigation',await ev('wiki.route==="guide/ranger/0"'));
 check('No script errors',errors.length===0,errors);
 }finally{if(ws?.readyState===1){try{await cdp('Browser.close');}catch{}ws.close();}for(let i=0;i<60&&browser.exitCode===null;i++)await delay(100);browser.unref();fs.closeSync(log);const result={siteVersion:'1.7.0',gameVersion:'0.53.170',date:'2026-12-11',passed:checks.filter(c=>c.pass).length,total:checks.length,errors,checks};fs.writeFileSync(path.join(logs,'portal-ranger-validation-v1.7.0.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({passed:result.passed,total:result.total,errors:errors.length}));}}
main().catch(e=>{console.error(e);process.exitCode=1;});
`;
new Function('require','__dirname',prefix+main)(require,__dirname);
