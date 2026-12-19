'use strict';
const fs=require('fs'),path=require('path');
let script=fs.readFileSync(path.join(__dirname,'verify-assassin.cjs'),'utf8');
script=script.replaceAll('1.4.0','1.5.0').replaceAll('0.53.142','0.53.170').replaceAll('portal-assassin-browser','portal-update-browser').replaceAll('portal-assassin-screenshots','portal-update-screenshots').replaceAll('portal-assassin-validation','portal-update-validation');
script=script.replace('document.querySelectorAll(".update-entry").length===6','document.querySelectorAll(".update-entry").length===7');
async function extraChecks(){
 await cdp('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
 for(const cls of ['monk','knight','elementalist','assassin'])for(let i=0;i<8;i++){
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
}
const extra=extraChecks.toString().split('\n').slice(1,-1).join('\n');
script=script.replace(" const {pathToFileURL}=require('url');",extra+"\n const {pathToFileURL}=require('url');");
fs.writeFileSync(path.join(__dirname,'verify-update-v1.5.cjs'),script);
console.log('Prepared desktop verification for 0.53.170 / website 1.5.0');
