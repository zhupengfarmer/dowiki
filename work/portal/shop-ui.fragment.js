/* Shop encyclopedia: display only, no payment actions. */
const shopPrice=p=>p.price===null?'<span class="shop-money">USD '+(p.prices.USD/100).toFixed(2)+'</span>':'<span class="shop-price">'+img(D.shop.categories[0].image,'星星')+'<b>'+n(p.price)+'</b><small>星星</small></span>';
function shopCard(p){
  const bonus=p.bonus?'+'+p.bonus+'% '+({gold:'金币',xp:'经验',offline:'离线奖励'}[p.kind]):'';
  return link(p.route,'<div class="shop-card-art">'+img(p.image,p.name)+(p.ultimate?'<span class="shop-corner">终极服装</span>':'')+'</div><div class="shop-card-body"><span class="eyebrow">'+esc(p.class?D.classes[p.class].name:p.limit||'STEAM PAYMENT')+'</span><h3>'+esc(p.name)+'</h3>'+(bonus?'<div class="shop-bonus">'+bonus+'</div>':'')+'<p>'+esc(p.desc)+'</p><div class="shop-card-foot">'+shopPrice(p)+'<span>查看权益 ↗</span></div></div>','shop-card '+(p.ultimate?'ultimate':''));
}
function shopNav(key){
  return '<nav class="shop-nav" aria-label="商城资料分类">'+link('shop','商城总览',!key?'active':'')+D.shop.categories.map(c=>link(c.route,esc(c.name),c.key===key?'active':'')).join('')+'</nav>';
}
function chargeTable(){
  return '<div class="table-scroll"><table class="charge-table"><thead><tr><th>充值到账</th><th>美元 · USD</th><th>欧元 · EUR</th><th>英镑 · GBP</th></tr></thead><tbody>'+D.shop.packs.map(p=>'<tr><td>'+link('shop/product/'+p.id,n(p.stars)+' 星星')+'</td><td>$'+(p.USD/100).toFixed(2)+'</td><td>€'+(p.EUR/100).toFixed(2)+'</td><td>£'+(p.GBP/100).toFixed(2)+'</td></tr>').join('')+'</tbody></table></div><div class="note-inline">以上为 0.53.142 版本配置价格，金额单位为对应货币。人民币未配置固定标价；含税最终金额以游戏内 Steam 结算窗口为准。</div>';
}
function supporterContents(){
  return '<div class="shop-benefits">'+[
    ['classes','全部 6 个职业','含 3 个付费职业，账号内所有英雄栏位通用。'],
    ['skins','全部 '+D.shop.products.filter(p=>p.category==='skins').length+' 套商城服装','涵盖普通与终极服装；只改变外观。'],
    ['companions','全部 3 位伙伴','金币 +5%、经验 +5%、离线奖励 +10%。'],
    ['storage','9 页额外仓库','加上初始 1 页，共 10 页共享仓库。'],
    ['storage','10 护符袋 · 10 纹章袋','各 500 格，独立于普通仓库页面。'],
    ['trade','Steam 交易许可','解锁从游戏发送可交易物品到 Steam 库存。']
  ].map(([key,h,p])=>link('shop/'+key,img(D.shop.categories.find(c=>c.key===key).image,h)+'<div><h3>'+h+'</h3><p>'+p+'</p></div>','shop-benefit')).join('')+'</div>';
}
function shopPage(parts){
  const S=D.shop,key=parts[1]||'',product=key==='product'?S.products.find(p=>p.key===parts[2]):null;
  if(key==='product'&&!product)return empty('尚未收录这件商品');
  if(product){
    const p=product,c=S.categories.find(x=>x.key===p.category);
    return crumbs([['商城','shop'],[c.name,c.route],[p.name]])+shopNav(p.category)+'<section class="shop-product"><div class="shop-product-art">'+img(p.image,p.name)+'</div><div><span class="eyebrow">'+esc(c.name)+(p.class?' · '+esc(D.classes[p.class].name):'')+'</span><h1>'+esc(p.name)+'</h1>'+shopPrice(p)+'<p>'+esc(p.desc)+'</p><div class="tag-row">'+tag(p.limit||'Steam 充值')+tag('游戏资料 '+S.version)+(p.ultimate?tag('终极外观','quality5'):'')+'</div>'+(p.bonus?'<div class="shop-bonus">+'+p.bonus+'% '+({gold:'金币',xp:'经验',offline:'离线奖励'}[p.kind])+'</div>':'')+'</div></section>'+
      (p.category==='stars'?panel('各币种售价',chargeTable()):p.key==='supporter'?panel('礼包包含',supporterContents()):'')+
      panel('购买与使用', '<div class="prose">'+(p.notes||['由账号下所有英雄共享；已达购买上限时无法继续扩容。']).map(t=>'<p>'+esc(t)+'</p>').join('')+'</div>')+
      '<div class="note-inline">这是商品资料页。购买与到账通过游戏内商城完成，账号已有权益、商城开放状态及成交信息以游戏内为准。</div>'+
      section('CONTINUE EXPLORING','继续查阅',c.name,c.route)+'<div class="shop-grid">'+S.products.filter(x=>x.category===p.category&&x.key!==p.key).slice(0,3).map(shopCard).join('')+'</div>';
  }
  const category=S.categories.find(c=>c.key===key);
  const names=key?(category?.name||'商城资料'):'星之商店';
  let header=crumbs([['商城',key?'shop':null],...(category?[[category.name]]:[])])+title('STAR SHOP / ENCYCLOPEDIA',names,key?category?.desc||'按职业查看服装与星星售价':'充值、礼包、服装与账号权益，出发前一次看清。')+shopNav(key);
  if(!key){
    const sup=S.products.find(p=>p.key==='supporter');
    return header+'<section class="shop-feature"><div><span class="eyebrow">THE SUPPORTER COLLECTION</span><h2>支持者礼包</h2><p>所有职业 · 全部商城服装 · 所有伙伴<br>仓库扩容与 Steam 交易许可，一次解锁。</p>'+shopPrice(sup)+'<div class="hero-actions">'+link(sup.route,'查看完整权益 →','button primary')+link('shop/stars','查看充值档位 ↗','button ghost')+'</div></div>'+img(S.categories[0].image,'支持者礼包星星','shop-feature-star')+'</section><div class="shop-category-grid">'+S.categories.map(c=>link(c.route,img(c.image,c.name)+'<div><h3>'+c.name+'</h3><p>'+c.desc+'</p></div><em>↗</em>','shop-category')).join('')+'</div>'+
      section('STARS & PRICES','充值档位','详细说明','shop/stars')+panel('星星充值',chargeTable())+
      section('BEFORE YOU BUY','购买前先了解')+'<div class="system-grid">'+[
        ['账号通用','职业、服装、伙伴与仓库扩容由账号下所有英雄共用。'],
        ['伙伴拥有即生效','已拥有伙伴都会提供加成；跟随设置只改变外观。'],
        ['外观不加战力','普通和终极服装均不提供战斗属性。'],
        ['商城开放状态','商品配置不代表每个测试账号当前都能购买，进入游戏商城查看可用权益。']
      ].map(([h,p])=>'<div><h3>'+h+'</h3><p>'+p+'</p></div>').join('')+'</div><div class="note-inline">'+S.notes.map(esc).join('<br>')+'</div>';
  }
  if(!category)return empty('尚未收录这个商城分类');
  if(key==='stars')return header+panel('五档充值 · 三种配置币种',chargeTable())+'<div class="shop-grid">'+S.products.filter(p=>p.category==='stars').map(shopCard).join('')+'<div class="note-inline">星星充值与火焰塔兹、金币不是同一种货币。此页没有将充值价格换算成人民币。</div>';
  if(key==='supporter')return header+'<div class="shop-supporter-summary">'+shopPrice(S.products.find(p=>p.key==='supporter'))+'<p>每个账号一次，所有英雄通用；后续新增的职业、服装和伙伴也包含在权益中。</p>'+link('shop/product/supporter','查看礼包详情 ↗','text-link')+'</div>'+panel('一次解锁这些内容',supporterContents())+'<div class="note-inline">仓库权益是 9 个额外页，加上初始页共 10 页。购买礼包消耗 1,600 星星，不会再返还 1,600 星星。已有单品的抵扣或退款请查看游戏内确认页。</div>';
  let list=S.products.filter(p=>p.category===key),extra='';
  if(key==='classes')extra=panel('初始免费职业','<div class="shop-free-classes">'+S.freeClasses.map(id=>link('classes/'+id,img(D.classes[id].image,D.classes[id].name)+'<div><h3>'+D.classes[id].name+'</h3><span class="tag">免费可选</span></div>')).join('')+'</div>');
  if(key==='skins'){
    const cls=parts[2];list=list.filter(p=>!cls||p.class===cls);
    extra='<nav class="shop-class-tabs" aria-label="按职业查看服装">'+link('shop/skins','全部服装',!cls?'active':'')+Object.values(D.classes).map(c=>link('shop/skins/'+c.id,c.name,cls===c.id?'active':'')).join('')+'</nav><div class="note-inline">普通服装 180 星星，终极服装 450 星星。服装只改变外观，同职业英雄共享；需先拥有对应职业。</div>';
    if(cls&&D.classes[cls])header=header.replace('<h1>职业服装</h1>','<h1>'+D.classes[cls].name+'服装</h1>');
  }
  if(key==='companions')extra='<div class="note-inline">伙伴和战斗宠物是不同系统。每位伙伴 150 星星，拥有后永久为账号提供对应收益加成；跟随外观不限制加成生效。</div>';
  if(key==='trade')extra=panel('游戏交易所与 Steam 的区别','<div class="prose"><p>游戏内交易所由玩家用金币或火焰塔兹报价，不等同于 Steam 社区市场。</p><p>50 星星许可证用于把可交易物品发送到 Steam 库存。把 Steam 库存里的物品取回游戏，无需此许可。</p></div>');
  return header+extra+'<div class="shop-grid">'+list.map(shopCard).join('')+'</div>';
}
