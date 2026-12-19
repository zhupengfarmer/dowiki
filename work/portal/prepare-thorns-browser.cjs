'use strict';
const fs=require('fs'),path=require('path');
let src=fs.readFileSync(path.join(__dirname,'verify-combat-audit.cjs'),'utf8').replaceAll('combat-audit-20261212','thorns-bd-20261212').replaceAll('1.11.1','1.11.2');
src=src.replace('"all","condition","kind"','"all","kind"');
src=src.replace('document.querySelector(\\\'[data-combat="vulnerable"]\\\').checked=v.vulnerable;', 'document.querySelector(\\\'[data-combat="cond-healthy"]\\\').value=0;document.querySelector(\\\'[data-combat="cond-boss"]\\\').value=v.condition;document.querySelector(\\\'[data-combat="elite"]\\\').checked=true;document.querySelector(\\\'[data-combat="vulnerable"]\\\').checked=v.vulnerable;');
const extra=String.raw`
 check('Aggregate editable input removed',await ev('!document.querySelector(\'[data-combat="condition"]\')'));
 check('Twelve individual condition entries',await ev('document.querySelectorAll("[data-condition-row]").length===12'));
 const config=async v=>ev('(()=>{const v='+JSON.stringify(v)+';for(const [k,n]of Object.entries(v)){const e=document.querySelector(\'[data-combat="\'+k+\'"]\');if(e.type==="checkbox")e.checked=n;else e.value=n;}document.querySelector(\'[data-combat="base"]\').dispatchEvent(new Event("input",{bubbles:true}));})()');
 const total=async()=>Number((await ev('document.querySelector("#combatConditionTotal").textContent')).replace(/[+%,]/g,''));
 await config({'cond-boss':0,'cond-healthy':20,'cond-injured':30,'cond-distant':40,elite:false,distance:6});
 for(const [health,wanted]of [[0,30],[29.99,30],[30,0],[30.01,0],[79.99,0],[80,0],[80.01,20],[100,20]]){await config({targetHealth:health});check('Strict health condition '+health,await total()===wanted);check('Healthy and injured mutually exclusive '+health,await ev('!(document.querySelector(\'[data-condition-row="healthy"]\').classList.contains("is-active")&&document.querySelector(\'[data-condition-row="injured"]\').classList.contains("is-active"))'));}
 await config({targetHealth:50});for(const [distance,wanted]of [[5.99,0],[6,0],[6.01,40]]){await config({distance});check('Strict distant condition '+distance,await total()===wanted);}
 await config({distance:3,'cond-healthy':0,'cond-injured':0,'cond-distant':0,'cond-boss':19});
 await config({elite:false});check('Nonelite excludes boss bonus',await total()===0);await config({elite:true});check('Elite includes boss bonus',await total()===19);await config({elite:false});
 for(const key of ['bleed','poison','burn','static','stunned','slowed','vuln']){const state=key==='vuln'?'vulnerable':'state-'+key;await config({['cond-'+key]:23,[state]:false});check('Inactive state '+key,await total()===0);await config({[state]:true});check('Active state '+key,await total()===23);await config({['cond-'+key]:0,[state]:false});}
 await config({'cond-vuln':50,vulnerable:false});const damage=async()=>Number((await ev('document.querySelector("#combatExpected").textContent')).replaceAll(',',''));const normal=await damage();await config({vulnerable:true});check('Vulnerability state separate from conditional stat',Math.abs(await damage()/normal-1.95)<.001);
 await config({'cond-vuln':0,vulnerable:false,'cond-other':17});check('Explicit other satisfied conditional',await total()===17);await config({'cond-other':0});
 for(const width of [1280,1600,1920]){await cdp('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});await layout('Split conditions desktop '+width);check('Condition cards no overflow '+width,await ev('[...document.querySelectorAll(".combat-condition,.combat-condition-grid,.combat-target,.combat-conditions")].every(e=>e.scrollWidth<=e.clientWidth+1)'));check('Condition font readable '+width,await ev('[...document.querySelectorAll(".combat-condition>span")].every(e=>parseFloat(getComputedStyle(e).fontSize)>=17)'));}
 await config({'cond-healthy':198,'cond-boss':121,'cond-injured':43,targetHealth:100,elite:true});
 await cdp('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});await ev('document.querySelector(".combat-conditions").scrollIntoView({block:"start",behavior:"instant"})');await shot('07-条件词条分开输入');
 check('Thorns exclusions visible',await ev('document.querySelector(".combat-article").textContent.includes("不适用这些条件词条")'));
 check('Colossus exclusions visible',await ev('document.querySelector(".combat-article").textContent.includes("不吃范围、主打击、强技、绝技增伤")'));
`;
const anchor=" await input('base',1000);await input('defense',3500);";
if(!src.includes(anchor)||src.includes('"all","condition","kind"'))throw Error('Vector adaptation missing');
src=src.replace(anchor,extra+'\n'+anchor);
fs.writeFileSync(path.join(__dirname,'verify-thorns-browser.cjs'),src);
let stats=fs.readFileSync(path.join(__dirname,'test-stats.cjs'),'utf8').replaceAll('stats-0172','thorns-bd-20261212/statistics-unit').replaceAll('game-update-20261212','thorns-bd-20261212').replaceAll('1.11.0','1.11.2');
fs.writeFileSync(path.join(__dirname,'test-thorns-stats.cjs'),stats);
console.log('Prepared individual condition browser cases and 96 game vectors');
