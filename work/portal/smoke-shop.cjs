'use strict';
const fs=require('fs'),path=require('path');
let source=fs.readFileSync(path.join(__dirname,'smoke.cjs'),'utf8');
const anchor="await cdp('Page.navigate',{url:'http://127.0.0.1:4173/'});";
if(!source.includes(anchor))throw Error('Missing offline smoke anchor');
source=source.replace(anchor,()=>
  'await ev(\'wiki.go("shop/stars")\');check("离线充值表",await ev(\'document.querySelectorAll(".charge-table tbody tr").length===5\'));'+
  'await ev(\'wiki.go("shop/product/comp-owl")\');check("离线伙伴详情",await ev(\'wiki.route==="shop/product/comp-owl"&&document.querySelector(".shop-bonus").textContent.includes("+5%")\'));'+
  'await ev(\'wiki.go("updates")\');check("离线更新历史",await ev(\'document.querySelectorAll(".update-entry").length===3\'));'+anchor);
source=source.replace("'portal-offline-validation.json'","'portal-shop-offline-validation.json'");
new Function('require','__dirname',source)(require,__dirname);
