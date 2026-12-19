'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),task='derived-effects-20261212';
const server=require('./stats-server.cjs').createWikiServer({root:path.join(root,'outputs/攻略站'),dataDir:path.join(root,'work/tests',task,'combat-browser-stats'),trustedProxyCidrs:''});
server.listen(4181,'127.0.0.1',()=>{
 let source=fs.readFileSync(path.join(__dirname,'verify-combat.cjs'),'utf8').replace('const main=String.raw','let main=String.raw').replace('document.querySelectorAll(".action-list li").length===4','document.querySelectorAll(".action-list li").length===wiki.data.guides.knight.phases[0].steps.length');
 const anchor="new Function('require','__dirname',prefix+main)(require,__dirname);";
 const extra=String.raw`
 await navigate('http://127.0.0.1:4181/guide/systems/combat/','guide/systems/combat');
 check('Article current version only',await ev('document.querySelector(".combat-article").textContent.includes("适用版本：0.53.172")&&!document.querySelector(".combat-article").textContent.includes("0.53.142")'));
 for(const text of ['柔性控制曲线','共用重置计时','反应先消耗前置状态','下一个 0.1 秒','会被覆盖','出战宠物星级'])check('Mechanic clarification '+text,await ev('document.querySelector(".combat-article").textContent.includes('+JSON.stringify(text)+')'));
 check('Overload canonical name',await ev('document.querySelector(".combat-article").textContent.includes("过载")&&!document.querySelector(".combat-article").textContent.includes("超载")'));
 const vectors=JSON.parse(fs.readFileSync(path.join(logs,'derived-effects-20261212/runtime-validation.json'))).calculatorVectors;
 for(const [i,v]of vectors.entries()){
  await ev('(()=>{const v='+JSON.stringify(v)+';for(const key of ["base","coeff","ordinary","element","all","kind","crit","critbonus","defense","level"]){document.querySelector(\'[data-combat="\'+key+\'"]\').value=v[key];}document.querySelector(\'[data-combat="cond-healthy"]\').value=0;document.querySelector(\'[data-combat="cond-boss"]\').value=v.condition;document.querySelector(\'[data-combat="elite"]\').checked=true;document.querySelector(\'[data-combat="vulnerable"]\').checked=v.vulnerable;document.querySelector(\'[data-combat="base"]\').dispatchEvent(new Event("input",{bubbles:true}));})()');
  const value=await ev('Number(document.querySelector("#combatExpected").textContent.replaceAll(",",""))');
  check('Calculator vector '+i,Math.abs(value-v.approximate)<.02,{value,formula:v.approximate});
  check('Calculator vs original function '+i,Math.abs(value-v.expected)<=Math.max(12,v.expected*.001),{value,game:v.expected});
 }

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

 await input('base',1000);await input('defense',3500);await input('level',70);await input('element',50);
 await ev('document.querySelector(\'[data-combat="vulnerable"]\').checked=false;document.querySelector(\'[data-combat="base"]\').dispatchEvent(new Event("input",{bubbles:true}));');
 await shot('06-combat-verified-calculator');
 await go('updates');for(let i=0;i<60;i++){if(await ev('document.querySelector("[data-stat-ips]").textContent!=="—"'))break;await delay(100);}
 check('Statistics still connected',await ev('document.querySelector("[data-stat-ips]").textContent==="1"'));
 `;
 const replacement="main=main.replaceAll('4173','4181').replaceAll('1.3.0','1.11.3').replaceAll('0.53.142','0.53.172').replaceAll('2026-12-11','2026-12-12');\nmain=main.replace(\" check('No browser script errors'\", "+JSON.stringify(extra)+"+\" check('No browser script errors'\");\nmain=main.replace('main().catch(e=>{console.error(e);process.exitCode=1;});','main().catch(e=>{console.error(e);process.exitCode=1;}).finally(()=>globalThis.__combatAuditServer.close());');\nconst adjustedPrefix=prefix.replaceAll('portal-combat-browser','derived-effects-20261212-combat-browser').replaceAll('portal-combat-screenshots','derived-effects-20261212/screenshots-combat');\nnew Function('require','__dirname',adjustedPrefix+main)(require,__dirname);";
 if(!source.includes(anchor))throw Error('Missing browser suite anchor');
 globalThis.__combatAuditServer=server;new Function('require','__dirname',source.replace(anchor,replacement))(require,__dirname);
});
