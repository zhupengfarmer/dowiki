'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),task='combat-audit-20261212';
const server=require('./stats-server.cjs').createWikiServer({root:path.join(root,'outputs/攻略站'),dataDir:path.join(root,'work/tests',task,'combat-browser-stats'),trustedProxyCidrs:''});
server.listen(4181,'127.0.0.1',()=>{
 let source=fs.readFileSync(path.join(__dirname,'verify-combat.cjs'),'utf8').replace('const main=String.raw','let main=String.raw').replace('document.querySelectorAll(".action-list li").length===4','document.querySelectorAll(".action-list li").length===wiki.data.guides.knight.phases[0].steps.length');
 const anchor="new Function('require','__dirname',prefix+main)(require,__dirname);";
 const extra=String.raw`
 await navigate('http://127.0.0.1:4181/guide/systems/combat/','guide/systems/combat');
 check('Article current version only',await ev('document.querySelector(".combat-article").textContent.includes("适用版本：0.53.172")&&!document.querySelector(".combat-article").textContent.includes("0.53.142")'));
 for(const text of ['柔性控制曲线','共用重置计时','反应先消耗前置状态','下一个 0.1 秒','会被覆盖','出战宠物星级'])check('Mechanic clarification '+text,await ev('document.querySelector(".combat-article").textContent.includes('+JSON.stringify(text)+')'));
 check('Overload canonical name',await ev('document.querySelector(".combat-article").textContent.includes("过载")&&!document.querySelector(".combat-article").textContent.includes("超载")'));
 const vectors=JSON.parse(fs.readFileSync(path.join(logs,'combat-audit-20261212/runtime-validation.json'))).calculatorVectors;
 for(const [i,v]of vectors.entries()){
  await ev('(()=>{const v='+JSON.stringify(v)+';for(const key of ["base","coeff","ordinary","element","all","condition","kind","crit","critbonus","defense","level"]){document.querySelector(\'[data-combat="\'+key+\'"]\').value=v[key];}document.querySelector(\'[data-combat="vulnerable"]\').checked=v.vulnerable;document.querySelector(\'[data-combat="base"]\').dispatchEvent(new Event("input",{bubbles:true}));})()');
  const value=await ev('Number(document.querySelector("#combatExpected").textContent.replaceAll(",",""))');
  check('Calculator vector '+i,Math.abs(value-v.approximate)<.02,{value,formula:v.approximate});
  check('Calculator vs original function '+i,Math.abs(value-v.expected)<=Math.max(12,v.expected*.001),{value,game:v.expected});
 }
 await input('base',1000);await input('defense',3500);await input('level',70);await input('element',50);
 await ev('document.querySelector(\'[data-combat="vulnerable"]\').checked=false;document.querySelector(\'[data-combat="base"]\').dispatchEvent(new Event("input",{bubbles:true}));');
 await shot('06-combat-verified-calculator');
 await go('updates');for(let i=0;i<60;i++){if(await ev('document.querySelector("[data-stat-ips]").textContent!=="—"'))break;await delay(100);}
 check('Statistics still connected',await ev('document.querySelector("[data-stat-ips]").textContent==="1"'));
 `;
 const replacement="main=main.replaceAll('4173','4181').replaceAll('1.3.0','1.11.1').replaceAll('0.53.142','0.53.172').replaceAll('2026-12-11','2026-12-12');\nmain=main.replace(\" check('No browser script errors'\", "+JSON.stringify(extra)+"+\" check('No browser script errors'\");\nmain=main.replace('main().catch(e=>{console.error(e);process.exitCode=1;});','main().catch(e=>{console.error(e);process.exitCode=1;}).finally(()=>globalThis.__combatAuditServer.close());');\nconst adjustedPrefix=prefix.replaceAll('portal-combat-browser','combat-audit-20261212-combat-browser').replaceAll('portal-combat-screenshots','combat-audit-20261212/screenshots-combat');\nnew Function('require','__dirname',adjustedPrefix+main)(require,__dirname);";
 if(!source.includes(anchor))throw Error('Missing browser suite anchor');
 globalThis.__combatAuditServer=server;new Function('require','__dirname',source.replace(anchor,replacement))(require,__dirname);
});
