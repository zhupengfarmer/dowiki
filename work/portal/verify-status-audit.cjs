'use strict';
const fs=require('fs'),path=require('path');
const original=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8');
const prefix=original.slice(0,original.indexOf('async function main(){'))
 .replaceAll('portal-browser','status-audit-20261212-browser')
 .replaceAll('portal-screenshots','status-audit-20261212/screenshots');
let main=fs.readFileSync(path.join(__dirname,'verify-status-main.js'),'utf8')
 .replaceAll('1.9.0','1.9.1').replaceAll('2026-12-11','2026-12-12')
 .replace('length===11&&document.querySelector(".update-entry")','length===12&&document.querySelector(".update-entry")');
const extra=String.raw`
 await navigate('http://127.0.0.1:4178/statuses/','statuses');
 await ev('document.querySelector("#globalSearch").value="状态效果图鉴";document.querySelector("#globalSearch").dispatchEvent(new Event("input",{bubbles:true}))');
 check('Atlas global search has one destination',await ev('[...document.querySelectorAll(".search-result")].filter(a=>a.dataset.route==="statuses").length===1'));
 await ev('document.querySelector("[data-close-search]").click()');
 async function searchStatus(text,group=''){
  await ev('document.querySelector("#statusGroup").value='+JSON.stringify(group)+';document.querySelector("#statusSearch").value='+JSON.stringify(text)+';document.querySelector("#statusSearch").dispatchEvent(new Event("input",{bubbles:true}))');
 }
 const displayed=()=>ev('[...document.querySelectorAll(".status-atlas-card")].map(e=>e.id).sort()');
 await searchStatus('减速');
 check('Slow query returns six exact positive matches',JSON.stringify(await displayed())===JSON.stringify(['chill','dazed','e_chill','e_slow','shackle','snare']));
 check('Slow query explanatory hint visible',await ev('document.querySelector(".status-search-hint").textContent.includes("可触发")'));
 check('Slow query outgoing states first',await ev('document.querySelector(".status-atlas-card").id==="chill"'));
 check('Incoming states explicitly distinguished',await ev('document.querySelectorAll(".status-target-note").length===2'));
 check('Outgoing condition badges visible',await ev('document.querySelectorAll(".status-condition-tags").length===4'));
 await layout('Exact slow search');await shot('slow-search-fixed');
 await searchStatus('减速','enemy');
 check('Enemy slow query exact four states',JSON.stringify(await displayed())===JSON.stringify(['chill','dazed','shackle','snare']));
 await searchStatus('对减速');
 check('Affix query excludes incoming states',JSON.stringify(await displayed())===JSON.stringify(['chill','dazed','shackle','snare']));
 await searchStatus('对眩晕');
 check('Stunned affix query exact three controls',JSON.stringify(await displayed())===JSON.stringify(['frozen','stagger','stun']));
 await searchStatus('对减速','incoming');check('Incoming filter respects conditional query',(await displayed()).length===0);
 await searchStatus('');check('Clearing query restores all 144 states',(await displayed()).length===144);
 await go('guide/systems/conditions');
 check('Unified game affix and control terminology',await ev('document.querySelector("#page").textContent.includes("对眩晕伤害（硬控制判定）")&&document.querySelector("#page").textContent.includes("韧性计数")'));
 await ev('[...document.querySelectorAll("#page h2")].find(e=>e.textContent.includes("硬控制判定")).scrollIntoView({block:"start",behavior:"instant"})');
 await layout('Condition terminology');await shot('control-affix-meaning');
 const colossusRoute=await ev('wiki.data.entries["node:sp_titan_0"].route');await go(colossusRoute);
 check('Colossus entry documents actual scaling',await ev('document.querySelector("#page").textContent.includes("不受“广度／高级广度”等范围伤害节点加成")&&document.querySelector("#page").textContent.includes("最大生命、物理伤害、通用伤害和暴击")'));
 await ev('[...document.querySelectorAll("#page h2")].find(e=>e.textContent.includes("增伤判定与配装")).scrollIntoView({block:"start",behavior:"instant"})');
 await layout('Colossus mechanics notes');await shot('colossus-scaling');
 const giantRoute=await ev('wiki.data.entries["mythic:giant_stompers"].route');await go(giantRoute);
 check('Source trigger interval and range visible',await ev('document.querySelector("#page").textContent.includes("每第 5 次")&&document.querySelector("#page").textContent.includes("3 米")'));
 await navigate(require('url').pathToFileURL(path.join(out,'statuses/index.html')).href,'statuses');
 await searchStatus('减速');check('Offline exact slow query',(await displayed()).length===6);await layout('Offline semantic search');
`;
main=main.replace(" check('No browser exceptions'",extra+"\n check('No browser exceptions'");
new Function('require','__dirname',prefix+main)(require,__dirname);
