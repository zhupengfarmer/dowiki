'use strict';
const fs=require('fs'),path=require('path');
const original=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8');
let prefix=original.slice(0,original.indexOf('async function main(){'));
prefix=prefix.replaceAll('portal-browser','portal-combat-browser').replaceAll('portal-screenshots','portal-combat-screenshots');
const main=String.raw`
async function ready(wanted){for(let i=0;i<120;i++){try{if(await ev('!!window.wiki && wiki.route==='+JSON.stringify(wanted)))return;}catch{}await delay(50);}throw Error('Page not ready '+wanted);}
async function navigate(href,wanted){await cdp('Page.navigate',{url:href});await ready(wanted);await settle();}
async function input(key,value){await ev('(()=>{const e=document.querySelector(\'[data-combat="'+key+'"]\');e.value='+JSON.stringify(String(value))+';e.dispatchEvent(new Event("input",{bubbles:true}));})()');}
async function main(){try{
 let port;for(let i=0;i<150;i++){try{port=+fs.readFileSync(portFile,'utf8').split('\n')[0];if(port)break;}catch{}await delay(100);}if(!port)throw Error('No browser port');
 const target=(await(await fetch('http://127.0.0.1:'+port+'/json')).json()).find(x=>x.type==='page');ws=new WebSocket(target.webSocketDebuggerUrl);await new Promise((r,j)=>{ws.addEventListener('open',r,{once:true});ws.addEventListener('error',j,{once:true});});
 ws.addEventListener('message',e=>{const m=JSON.parse(e.data);if(m.id&&pending.has(m.id)){const p=pending.get(m.id);pending.delete(m.id);m.error?p.reject(Error(JSON.stringify(m.error))):p.resolve(m.result);}if(m.method==='Runtime.exceptionThrown')errors.push(m.params.exceptionDetails);});
 await cdp('Runtime.enable');await cdp('Page.enable');
 for(const width of [1280,1600,1920]){
  await cdp('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});
  await navigate('http://127.0.0.1:4173/guide/systems/combat/','guide/systems/combat');
  await layout('combat '+width);
  check('15 chapters '+width,await ev('document.querySelectorAll(".combat-chapter").length===15'));
  check('Readable body '+width,await ev('[...document.querySelectorAll(".combat-chapter-body>p")].every(e=>parseFloat(getComputedStyle(e).fontSize)>=18)'));
  check('No table overflow '+width,await ev('[...document.querySelectorAll(".combat-table-wrap,.combat-calculator,.combat-inputs,.combat-chapter")].every(e=>e.scrollWidth<=e.clientWidth+1)'));
  check('Version footer '+width,await ev('document.querySelector(".site-footer").textContent.includes("网站 "+wiki.data.updates[0].siteVersion+" · 游戏 "+wiki.data.version)'));
  check('Default calculator '+width,await ev('document.querySelector("#combatExpected").textContent==="5,678.4"'),await ev('document.querySelector("#combatExpected").textContent'));
  if(width===1600){await shot('01-伤害机制-入口');await ev('document.querySelector(".combat-calculator").scrollIntoView({block:"start",behavior:"instant"})');await shot('02-伤害机制-计算器');await ev('document.querySelector("#combat-7").scrollIntoView({block:"start",behavior:"instant"})');await shot('03-伤害机制-元素反应');await ev('document.querySelector("#combat-12").scrollIntoView({block:"start",behavior:"instant"})');await shot('04-伤害机制-药水');}
  await ev('document.querySelector(\'.combat-toc [data-scroll="combat-7"]\').click()');
  for(let i=0;i<70;i++){if(await ev('Math.abs(document.querySelector("#combat-7").getBoundingClientRect().top-178)<3'))break;await delay(50);}
  check('TOC jump '+width,await ev('Math.abs(document.querySelector("#combat-7").getBoundingClientRect().top-178)<3'),await ev('document.querySelector("#combat-7").getBoundingClientRect().top'));
  await input('element',70);
  check('Element additive pool '+width,await ev('Math.abs(Number(document.querySelector("#combatExpected").textContent.replaceAll(",",""))-6246.24)<.01'));
  await input('element',50);await input('kind',50);
  check('Kind independent pool '+width,await ev('Math.abs(Number(document.querySelector("#combatExpected").textContent.replaceAll(",",""))-6552)<.01'));
  await input('kind',30);await input('crit',999);
  check('70 percent crit cap '+width,await ev('Math.abs(Number(document.querySelector("#combatExpected").textContent.replaceAll(",",""))-8954.4)<.01'));
  await input('crit',20);await ev('document.querySelector(\'[data-combat="vulnerable"]\').click()');
  check('Vulnerable multiplier '+width,await ev('Math.abs(Number(document.querySelector("#combatExpected").textContent.replaceAll(",",""))-7381.92)<.01'));
  await input('level',0);await input('defense',-20);
  check('Input bounds finite '+width,await ev('Number.isFinite(Number(document.querySelector("#combatExpected").textContent.replaceAll(",","")))'));
 }
 await navigate('http://127.0.0.1:4173/guide/combat/','guide/combat');check('Alias direct page',await ev('document.querySelectorAll(".combat-chapter").length===15'));await cdp('Page.reload');await ready('guide/combat');check('Alias refresh',await ev('document.querySelector("h1").textContent==="伤害与战斗机制"'));
 await ev('document.querySelector("#globalSearch").value="伤害与战斗机制";document.querySelector("#globalSearch").dispatchEvent(new Event("input",{bubbles:true}));');check('Search article',await ev('[...document.querySelectorAll(".search-result")].some(e=>e.textContent.includes("伤害与战斗机制"))'));await ev('document.querySelector(".search-result").click()');check('Search opens article',await ev('wiki.route==="guide/systems/combat"'));
 for(const route of ['','guide','guide/monk/3','guide/knight/7','shop','updates','items/gear','enemies/stat/potion_bp']){await go(route);await layout('regression '+route);}
 await go('updates');check('History preserved',await ev('document.querySelectorAll(".update-entry").length===wiki.data.updates.length&&document.querySelector(".update-entry").textContent.includes(wiki.data.updates[0].siteVersion)'));await shot('05-伤害机制-更新记录');
 const data=await ev('wiki.data');const article=data.articles.find(a=>a.id==='combat');
 const ids=article.chapters.flatMap(c=>c.blocks.filter(b=>b.type==='icons').flatMap(b=>b.ids));check('All icon identifiers resolve',ids.every(id=>data.entries[id]||data.ui[id]),ids.filter(id=>!data.entries[id]&&!data.ui[id]));
 check('Weapon descriptions corrected',Object.values(data.entries).filter(e=>e.cat==='gear'&&e.weapon).every(e=>e.desc.includes('装备检查不按职业锁定武器')));
 check('Armour base descriptions preserved',Object.values(data.entries).filter(e=>e.cat==='gear'&&!e.weapon).every(e=>!e.desc.includes('武器类型')));
 check('Public article omits research records',!JSON.stringify(article).match(/screen-lv|recovered|bytecode|模拟日志|验证过程|x1x\.tw|res:\/\//));
 const {pathToFileURL}=require('url');await navigate(pathToFileURL(path.join(out,'guide/combat/index.html')).href,'guide/combat');check('Offline combat',await ev('document.querySelectorAll(".combat-chapter").length===15'));await layout('offline combat');await input('base',2000);check('Offline calculator',await ev('document.querySelector("#combatExpected").textContent==="11,356.8"'));
 const knightHref=await ev('document.querySelector(\'.combat-toc a[data-route="guide/knight"]\').href');await navigate(knightHref,'guide/knight');check('Offline related guide',await ev('document.querySelectorAll(".action-list li").length===4'));
 check('No browser script errors',errors.length===0,errors);
 }finally{if(ws?.readyState===1){try{await cdp('Browser.close');}catch{}ws.close();}for(let i=0;i<60&&browser.exitCode===null;i++)await delay(100);browser.unref();fs.closeSync(log);const result={siteVersion:'1.4.0',gameVersion:'0.53.142',date:'2026-12-11',passed:checks.filter(c=>c.pass).length,total:checks.length,errors,checks};fs.writeFileSync(path.join(logs,'portal-combat-validation-v1.4.0.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({passed:result.passed,total:result.total,errors:errors.length}));}}
main().catch(e=>{console.error(e);process.exitCode=1;});
`;
new Function('require','__dirname',prefix+main)(require,__dirname);
