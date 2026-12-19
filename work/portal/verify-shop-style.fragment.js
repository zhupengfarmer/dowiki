for(const width of [1280,1600,1920]){
  await cdp('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});
  await go('');await layout('新版首页 '+width);
  const nav=await ev('(()=>{let last=document.querySelector(".nav-item:last-of-type").getBoundingClientRect(),caption=document.querySelector(".nav-caption").getBoundingClientRect();return {last:last.right,caption:caption.left}})()');
  check('导航不重叠 '+width,nav.last<=nav.caption+1,nav);
  check('攻略卡片内容可容纳 '+width,await ev('[...document.querySelectorAll(".guide-card-content")].every(e=>e.scrollHeight<=e.clientHeight+1)'));
  check('正文与标签放大 '+width,await ev('parseFloat(getComputedStyle(document.body).fontSize)>=16&&parseFloat(getComputedStyle(document.querySelector(".category-tile small")).fontSize)>=12'));
  for(const route of ['shop','shop/stars','shop/supporter','shop/classes','shop/skins','shop/skins/monk','shop/skins/knight','shop/companions','shop/storage','shop/trade','shop/product/supporter','shop/product/comp-owl','shop/product/skin-knight-dragon','shop/product/s1','updates']){
    await go(route);await layout(route+' '+width);
  }
  await go('shop/skins/monk');
  check('武僧服装分类 '+width,await ev('document.querySelectorAll(".shop-card").length===4&&document.querySelector("h1").textContent==="武僧服装"'));
  await go('shop/product/skin-knight-dragon');
  check('终极服装价格 '+width,await ev('document.querySelector(".shop-product .shop-price b").textContent==="450"'));
  await go('shop/stars');
  const cells=await ev('[...document.querySelectorAll(".charge-table tbody tr")].map(e=>[...e.cells].map(t=>t.textContent))');
  check('五档充值与币种金额 '+width,JSON.stringify(cells)===JSON.stringify([['130 星星','$1.99','€1.99','£1.79'],['350 星星','$4.99','€4.99','£4.49'],['750 星星','$9.99','€9.99','£8.99'],['1,600 星星','$19.99','€19.99','£17.99'],['4,200 星星','$49.99','€49.99','£44.99']]),cells);
  check('人民币价格说明 '+width,await ev('document.querySelector("#page").textContent.includes("人民币未配置固定标价")'));
  await go('guide/knight/7');
  check('攻略操作字号 '+width,await ev('parseFloat(getComputedStyle(document.querySelector(".action-list p")).fontSize)>=15'));
  if(width===1600)await shot('10-骑士攻略-新版',true);
  await go('guide/monk/3');
  check('武僧技能图标可容纳 '+width,await ev('[...document.querySelectorAll(".skill-slot")].every(e=>e.scrollWidth<=e.clientWidth+1)'));
  if(width===1600)await shot('11-武僧攻略-新版',true);
  if(width===1600){
    for(const [route,name]of [['shop','12-商城总览'],['shop/skins','13-商城服装'],['shop/supporter','14-礼包权益'],['updates','15-更新记录']]){await go(route);await shot(name,true);}
  }
}
await cdp('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
await go('shop');await ev('document.querySelector("#globalSearch").value="博学猫头鹰";document.querySelector("#globalSearch").dispatchEvent(new Event("input",{bubbles:true}))');
check('商城商品加入全站搜索',await ev('document.querySelector(".search-result")?.textContent.includes("商城商品")'));
await ev('document.querySelector(".search-result").click()');check('商城搜索详情导航',await ev('wiki.route==="shop/product/comp-owl"&&document.querySelector(".shop-bonus").textContent.includes("+5%")'));
await go('shop/skins');await ev('document.querySelector(".shop-class-tabs a[data-route=\\"shop/skins/monk\\"]").click()');check('服装职业筛选交互',await ev('wiki.route==="shop/skins/monk"&&document.querySelectorAll(".shop-card").length===4'));
await ev('document.querySelector(".shop-card").click()');check('商城商品卡片可打开',await ev('wiki.route.startsWith("shop/product/skin-monk-")'));
await cdp('Page.reload');await delay(150);for(let i=0;i<100;i++){if(await ev('!!window.wiki'))break;await delay(50);}
check('商城商品三级路径刷新',await ev('wiki.route.startsWith("shop/product/skin-monk-")&&!!document.querySelector(".shop-product")'));
await go('updates');check('更新历史保留',await ev('document.querySelectorAll(".update-entry").length===3&&document.querySelectorAll(".update-entry .tag-row")[0].textContent.includes("网站 1.2.0")'));
await ev('document.querySelector(".update-entry li a").click()');check('更新记录关联页面',await ev('wiki.route==="shop/stars"'));
const data=await ev('({products:wiki.data.shop.products,updates:wiki.data.updates})');
check('商城全部图片存在',data.products.every(p=>fs.existsSync(path.join(out,p.image))));
check('商城全部独立页面存在',data.products.every(p=>fs.existsSync(path.join(out,p.route,'index.html'))));
check('游戏版本与更新记录一致',data.updates[0].gameVersion===await ev('wiki.data.version'));
check('没有脚本异常',errors.length===0,errors);
