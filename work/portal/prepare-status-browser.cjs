'use strict';
const fs=require('fs'),path=require('path');const dir=__dirname;
let main=fs.readFileSync(path.join(dir,'verify-encyclopedia-main.js'),'utf8').replaceAll('1.8.0','1.9.0').replaceAll('0.53.170','0.53.171').replace('length===10&&document.querySelector(".update-entry")','length===11&&document.querySelector(".update-entry")');
main=main.replace("const newRoutes=['',","const newRoutes=['statuses','enemies/status/chill','enemies/status/e_slow','enemies/stat/vs_slowed_bp','enemies/stat/vs_healthy_bp','guide/systems/conditions','guide/systems/version-0171','',");
const assertions=[
"await go('statuses');",
"check('144 status cards '+width,await ev('document.querySelectorAll(\".status-atlas-card\").length===144'));",
"await ev('document.querySelector(\"#statusGroup\").value=\"incoming\";document.querySelector(\"#statusGroup\").dispatchEvent(new Event(\"change\",{bubbles:true}))');",
"check('Seven incoming statuses '+width,await ev('document.querySelectorAll(\".status-atlas-card\").length===7'));",
"await ev('document.querySelector(\"#statusGroup\").value=\"enemy\";document.querySelector(\"#statusGroup\").dispatchEvent(new Event(\"change\",{bubbles:true}));document.querySelector(\"#statusSearch\").value=\"减速\";document.querySelector(\"#statusSearch\").dispatchEvent(new Event(\"input\",{bubbles:true}))');",
"check('Slow conditions searchable '+width,await ev('[...document.querySelectorAll(\".status-atlas-card\")].some(e=>e.id===\"chill\")'));",
"await ev('document.querySelector(\"#statusSearch\").value=\"\";document.querySelector(\"#statusClass\").value=\"mage\";document.querySelector(\"#statusType\").value=\"skill\";document.querySelector(\"#statusRole\").value=\"apply\";document.querySelector(\"#statusRole\").dispatchEvent(new Event(\"change\",{bubbles:true}))');",
"check('Mage filters exact sources '+width,await ev('[...document.querySelectorAll(\".status-source-row small\")].every(e=>e.textContent.includes(\"法师\"))'));",
"await ev('document.querySelector(\"#chill .status-sources\").open=true;document.querySelector(\"#chill\").scrollIntoView({block:\"start\",behavior:\"instant\"})');await layout('Expanded status sources '+width);if(width===1600)await shot('status-sources');",
"await go('enemies/stat/vs_slowed_bp');check('Four slow conditions '+width,await ev('document.querySelector(\".condition-formula\").parentElement.querySelectorAll(\".tag-row .item-pill\").length===4'));check('Condition names and no raw IDs '+width,await ev('JSON.stringify([...document.querySelector(\".condition-formula\").parentElement.querySelectorAll(\".tag-row .item-pill>span:last-child\")].map(e=>e.textContent))===JSON.stringify([\"束缚\",\"锁链\",\"冰冷\",\"恍惚\"])&&!document.querySelector(\"#page\").textContent.includes(\"status:snare\")'));await ev('document.querySelector(\".condition-formula\").scrollIntoView({block:\"start\",behavior:\"instant\"})');if(width===1600)await shot('slow-condition');",
"await go('enemies/status/e_slow');check('Enemy slow source shown '+width,await ev('document.querySelectorAll(\".status-source-row\").length>0'));if(width===1600)await shot('incoming-slow');"
].join('\n');
const anchor="await go('tools/affixes');\n  check";if(!main.includes(anchor))throw Error('Browser insertion anchor');main=main.replace(anchor,assertions+"\nawait go('tools/affixes');\n  check");
main=main.replace("const fileURL=require('url')","await navigate('http://127.0.0.1:4178/statuses/#EnemySlow','statuses');check('Reference-style status anchor exists',await ev('!!document.getElementById(\"EnemySlow\")'));await layout('Status deep anchor');\n const fileURL=require('url')");
main=main.replace("check('No browser exceptions'","await navigate(require('url').pathToFileURL(path.join(out,'statuses/index.html')).href,'statuses');check('Offline status atlas',await ev('document.querySelectorAll(\".status-atlas-card\").length===144'));await layout('Offline status atlas');\n check('No browser exceptions'");
fs.writeFileSync(path.join(dir,'verify-status-main.js'),main);
fs.writeFileSync(path.join(dir,'verify-status-v1.9.cjs'),"'use strict';\nconst fs=require('fs'),path=require('path');const original=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8');const prefix=original.slice(0,original.indexOf('async function main(){')).replaceAll('portal-browser','portal-update-0171-browser').replaceAll('portal-screenshots','portal-update-0171-screenshots');new Function('require','__dirname',prefix+fs.readFileSync(path.join(__dirname,'verify-status-main.js'),'utf8'))(require,__dirname);\n");
console.log('Prepared 1.9 desktop browser regression');
