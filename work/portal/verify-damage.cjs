'use strict';
const fs=require('fs'),path=require('path');
const source=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8'),prefix=source.slice(0,source.indexOf('async function main(){')).replaceAll('portal-browser','damage-scaling-20261212-browser').replaceAll('portal-screenshots','damage-scaling-20261212/screenshots');
let main=fs.readFileSync(path.join(__dirname,'verify-status-main.js'),'utf8').replaceAll('1.9.0','1.10.0').replaceAll('2026-12-11','2026-12-12').replace('length===11&&document.querySelector(".update-entry")','length==='+require('./updates.json').length+'&&document.querySelector(".update-entry")');
const extra=String.raw`
 await navigate('http://127.0.0.1:4178/statuses/','statuses');
 await ev('document.querySelector("#statusSearch").value="热冲击";document.querySelector("#statusRole").value="apply";document.querySelector("#statusRole").dispatchEvent(new Event("change",{bubbles:true}))');
 check('Thermal search finds vulnerable',await ev('[...document.querySelectorAll(".status-atlas-card")].map(e=>e.id).join()==="vulnerable"'));
 check('Thermal named reaction is visible as source',await ev('[...document.querySelectorAll(".status-source-pill")].some(e=>e.textContent==="热冲击")'));
 await ev('document.querySelector(".status-sources").open=true');await layout('Thermal source search');await shot('thermal-vulnerable-source');
 for(const width of [1280,1600,1920]){
  await cdp('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});
  for(const route of ['enemies/reaction','enemies/reaction/thermal','enemies/reaction/overload','classes/skill/mk_rising','classes/skill/m_rime','classes/node/sp_titan_0','items/unique/el_belt','items/sigil/l_el_belt','minions/minion/crystal_scorpion']){
   if(!fs.existsSync(path.join(out,route,'index.html')))continue;
   await go(route);await layout('Damage route '+route+' '+width);
   if(route!=='enemies/reaction')check('Scaling section '+route+' '+width,await ev('[...document.querySelectorAll("#page h2")].some(e=>e.textContent==="伤害组成与实际加成")'));
  }
  await go('enemies/reaction/thermal');check('Thermal order and state visible '+width,await ev('document.querySelector("#page").textContent.includes("反应伤害后施加易伤")&&document.querySelector("#page").textContent.includes("不享受本次新施加的易伤")'));
  await ev('document.querySelector(".damage-component").scrollIntoView({block:"start",behavior:"instant"})');await layout('Expanded scaling '+width);if(width===1600)await shot('thermal-damage-scaling');
 }
 await cdp('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
 for(const cls of Object.keys(require('../attributes/parsed-tables.json').kit_data.CLASS_KIT)){await go('classes/'+cls);check('Class passive scaling '+cls,await ev('[...document.querySelectorAll("#page h2")].some(e=>e.textContent==="伤害组成与实际加成")'));}
 await go('items/unique/el_belt');check('Late reaction bonus correction',await ev('document.querySelector("#page").textContent.includes("不增加本次命中、反应或下一次施放的伤害")'));
 await go('items/sigil');
 const select=async(id,v)=>ev('document.querySelector("#'+id+'").value='+JSON.stringify(v)+';document.querySelector("#'+id+'").dispatchEvent(new Event("change",{bubbles:true}))');
 for(const cls of ['knight','ranger','mage','assassin','monk','elementalist']){
  await ev('document.querySelector("#resetFilters").click()');await select('classFilter',cls);await select('slotFilter','chest');
  const expected=await ev('Object.values(wiki.data.entries).filter(e=>e.cat==="sigil"&&e.slot==="chest"&&(!(e.classes?.length||e.class&&e.class!=="*")||(e.classes?.length?e.classes:[e.class]).includes('+JSON.stringify(cls)+'))).length');
  check('All profession and universal chests '+cls,await ev('+document.querySelector(".results-line b").textContent')===expected,expected);
  await select('rarFilter','3');check('Combined rarity '+cls,await ev('[...document.querySelectorAll(".entry-card")].every(a=>wiki.data.entries[Object.keys(wiki.data.entries).find(k=>wiki.data.entries[k].route===a.dataset.route)]?.rar===3)'));
 }
 await ev('document.querySelector("#resetFilters").click()');await select('slotFilter','chest');
 await ev('document.querySelector("#catalogSearch").value="武僧";document.querySelector("#catalogSearch").dispatchEvent(new Event("input",{bubbles:true}))');
 check('Monk text query includes universal sigils',await ev('+document.querySelector(".results-line b").textContent>2&&[...document.querySelectorAll(".entry-card")].some(a=>a.dataset.route==="items/sigil/l_mirrorplate")'));
 await layout('Monk all usable chest effects');await shot('monk-universal-chest-filter');
 await ev('document.querySelector("#resetFilters").click()');await select('classFilter','monk');await ev('document.querySelector(".pagination button:last-child").click()');check('Profession pagination works',await ev('document.querySelector(".pagination>span").textContent.startsWith("2 /")'));
 await ev('document.querySelector("#resetFilters").click()');check('Filter reset restores all sigils',await ev('+document.querySelector(".results-line b").textContent===Object.values(wiki.data.entries).filter(e=>e.cat==="sigil").length'));
 await navigate(require('url').pathToFileURL(path.join(out,'enemies/reaction/thermal/index.html')).href,'enemies/reaction/thermal');await layout('Offline reaction page');check('Offline scaling complete',await ev('!!document.querySelector(".damage-component")&&document.querySelector("#page").textContent.includes("易伤")'));
 await navigate(require('url').pathToFileURL(path.join(out,'statuses/index.html')).href,'statuses');
 await ev('document.querySelector("#statusSearch").value="减速";document.querySelector("#statusSearch").dispatchEvent(new Event("input",{bubbles:true}))');check('Offline exact slow search',await ev('[...document.querySelectorAll(".status-atlas-card")].map(e=>e.id).sort().join() === ["chill","dazed","e_chill","e_slow","shackle","snare"].sort().join()'));
`.replaceAll('`',String.fromCharCode(96));
main=main.replace(" check('No browser exceptions'",extra+"\n check('No browser exceptions'");
new Function('require','__dirname',prefix+main)(require,__dirname);
