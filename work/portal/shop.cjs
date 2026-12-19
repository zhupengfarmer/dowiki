'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs/攻略站');
const read=f=>fs.readFileSync(path.join(root,f),'utf8');
function constant(text,name,open,close){
  const pos=text.indexOf('const '+name),start=text.indexOf(open,text.indexOf('=',pos)),end=text.indexOf('\n'+close,start);
  if(pos<0||start<0||end<0)throw Error('Missing '+name);
  return JSON.parse(text.slice(start,end+close.length+1).replace(/,\s*([}\]])/g,'$1'));
}
function createShop(asset){
  const src=read('outputs/recovered/core/shop_data.gd'),profile=read('outputs/recovered/core/profile.gd'),comp=read('outputs/recovered/core/comp_data.gd'),l=JSON.parse(read('work/extracted/lang/zh-CN.json'));
  const c=n=>{const m=src.match(new RegExp('const '+n+'[^=]*=\\s*(\\d+)'));if(!m)throw Error('Missing '+n);return +m[1];};
  const loc=n=>l.src[n]||n,ui=n=>l.ui[n]||n,skins=constant(profile,'SKINS','{','}'),companions=constant(comp,'LIST','[',']');
  const products=[],categories=[
    ['stars','星星充值','五种充值档位与地区币种价格','star_big'],
    ['supporter','支持者礼包','原有付费职业、商城外观与账号扩容权益','star_big'],
    ['special','职业礼包与直升','Doomcaller 礼包与老兵典籍','vet_tome'],
    ['classes','职业解锁','免费职业与付费职业','hud_char'],
    ['skins','职业服装','普通与终极服装图鉴','outfit'],
    ['companions','账号伙伴','经验、金币和离线加成','hud_minion'],
    ['storage','仓库扩容','共享仓库、护符袋与纹章袋','loot_chest'],
    ['trade','交易许可','Steam 物品导出与市场','hud_auction']
  ].map(([key,name,desc,image])=>({key,name,desc,route:'shop/'+key,image:asset('icons/ui/'+image)}));
  const image=key=>categories.find(x=>x.key===key).image,add=(key,category,name,price,desc,extra={})=>products.push({key,category,name,price,desc,route:'shop/product/'+key,image:image(category),...extra});
  const packs=constant(src,'PACKS','[',']');
  for(const p of packs)add(p.id,'stars',p.stars+' 星星充值',null,'通过 Steam 付款；含税最终价格以 Steam 窗口为准。',{stars:p.stars,prices:{USD:p.USD,EUR:p.EUR,GBP:p.GBP}});
  add('supporter','supporter',ui('shop_sup_title'),c('SUPPORTER_PRICE'),'解锁刺客、武僧、元素使，以及全部商城服装、全部伙伴、9 个额外仓库页、10 个护符袋、10 个纹章袋与 Steam 交易许可。0.53.178 的 Doomcaller 职业、职业礼包和老兵典籍不包含在内。',{limit:'每账号一次',notes:['账号下所有英雄通用。','已购可抵扣单品按配置售价抵扣礼包价格，最低支付 400 星星；Doomcaller 职业不计入抵扣。','当前商城服装权益包括 Gilded Doomcaller 外观，但不会同时解锁 Doomcaller 职业。','赠送的是商城解锁权益，不是额外充值到账 1,600 星星。']});
  const classNames={knight:'骑士',ranger:'游侠',mage:'法师',assassin:'刺客',monk:'武僧',elementalist:'元素使',doomcaller:'Doomcaller'};
  const classPrices=JSON.parse(src.match(/const CLASS_PRICES[^=]*=\s*(\{[^\n]+\})/)[1]);
  for(const cls of ['assassin','monk','elementalist','doomcaller'])add('class-'+cls,'classes',classNames[cls]+'职业解锁',classPrices[cls]??c('CLASS_PRICE'),'永久解锁该职业，账号下各英雄栏位均可创建。',{class:cls,image:asset('avatars/'+cls),limit:'每账号一次',notes:['购买该职业服装前，需要先拥有对应职业。',...(cls==='doomcaller'?['只能使用钉锤。职业单买 300 星星；若还需要外观和直升，先查看 750 星星职业礼包。','账号已有 70 级英雄时可购买职业礼包；先单买职业后无法再购买该礼包。']:[])]});
  add('doomcaller-pack','special',ui('shop_doom_title'),c('DOOM_PACK_PRICE'),'包含 Doomcaller 职业解锁、Gilded Doomcaller 终极外观和 1 本老兵典籍，单独购买合计 1,350 星星。',{class:'doomcaller',image:asset('avatars/doomcaller'),limit:'每账号一次，且尚未拥有 Doomcaller',notes:['购买前账号须已有一个 70 级英雄。','已有 Doomcaller 职业后无法购买礼包；老兵典籍可在「特别」中单独购买。','典籍留在账号内，创建新英雄时选择使用；不会自动提升已有英雄。']});
  add('veterans-tome','special',ui('vet_name'),c('VET_PRICE'),'创建新英雄时消耗 1 本，让该英雄直接从 70 级开始。装备、区域、难度进度和天顶仍从头开始。',{image:asset('icons/ui/vet_tome'),limit:'可重复购买，账号最多持有 '+c('VET_MAX')+' 本',notes:['购买与使用均要求账号已有一个 70 级英雄。','只对新建英雄生效，不会把现有英雄升到 70 级。','使用后即消耗，之后删除英雄也不返还。','不包含装备、金币或通关进度；仍需推进区域和难度。']});
  for(const [cls,list]of Object.entries(skins))for(const sk of list.filter(s=>s.shop))add('skin-'+cls+'-'+sk.id,'skins',loc(sk.name),c(sk.ult?'SKIN_ULT_PRICE':'SKIN_PRICE'),'只改变外观，不提供战斗属性。同职业的所有英雄共享。',{class:cls,englishName:sk.name,ultimate:!!sk.ult,image:asset('skins/'+sk.id+'/'+cls+'/avatar'),limit:'每账号每套一次',notes:['需先拥有'+classNames[cls]+'职业。',...(sk.ult?['终极服装带有专属外观特效；此页展示游戏头像。']:['此页展示游戏头像。'])]});
  const compPrice=+comp.match(/const PRICE[^=]*=\s*(\d+)/)[1];
  for(const cp of companions)add('comp-'+cp.id,'companions',ui('comp_name_'+cp.id),compPrice,ui('comp_d_'+cp.kind),{image:asset(cp.tex),bonus:cp.bp/100,kind:cp.kind,limit:'每账号每位一次',notes:['拥有即生效，账号下所有英雄共享。','选择哪一只跟随只改变外观，其他已拥有伙伴的加成仍生效。',cp.kind==='offline'?'提供离线金币与经验奖励加成。':'与已有'+(cp.kind==='xp'?'经验':'金币')+'加成共同计入收益。']});
  add('page','storage','额外仓库页',c('PAGE_PRICE'),'每次增加 1 页共享仓库；初始 1 页，最多购买 9 页，合计 10 页。',{image:asset('icons/ui/loot_chest'),limit:'最多购买 '+c('PAGES_MAX')+' 次'});
  add('charm','storage','护符袋',c('CHARM_PRICE'),'每个袋子 50 格，独立于普通仓库页面；最多 10 个，共 500 格。',{image:asset('icons/ui/charm_art_1'),limit:'最多购买 '+c('CHARM_MAX')+' 次'});
  add('sigil','storage','纹章袋',c('SIGIL_PRICE'),'每个袋子 50 格，独立于普通仓库页面；最多 10 个，共 500 格。',{image:asset('icons/ui/sigil_legendary'),limit:'最多购买 '+c('SIGIL_MAX')+' 次'});
  add('market','trade','Steam 交易许可',c('MARKET_PRICE'),'允许把可交易物品从游戏发送到 Steam 库存。',{limit:'每账号一次',notes:['从 Steam 库存取回游戏不需要此许可。','游戏内交易所与 Steam 社区市场是不同入口。','此许可不代表 Steam 账号一定满足社区市场的其他使用条件。']});
  return {version:require('./game-version.cjs'),checked:'2026-12-15',categories,products,packs,freeClasses:['knight','ranger','mage'],notes:['当前资料对应 '+require('./game-version.cjs')+'；商城实际开放状态及账号权益以游戏内为准。','充值配置只列出 USD、EUR、GBP，没有固定人民币售价。不要按汇率换算结果当作国区标价。','星星用于商城解锁；火焰塔兹与金币是另外的游戏内货币。']};
}
function pages(shop,d){
  const sections=[['shop','星之商店','充值、礼包与账号权益图鉴'],...shop.categories.map(c=>[c.route,c.name,c.desc]),...Object.entries(d.classes).map(([k,c])=>['shop/skins/'+k,c.name+'服装','查看该职业全部商城服装与售价']),...shop.products.map(p=>[p.route,p.name,p.desc])];
  const template=read('outputs/攻略站/index.html');
  for(const [route,title,desc]of sections){
    const dir=path.join(out,route);fs.mkdirSync(dir,{recursive:true});
    let html=template.replace(/<base href="[^"]*">/,'<base href="'+'../'.repeat(route.split('/').length)+'">').replace(/<title>[\s\S]*?<\/title>/,'<title>'+title+' · DUNGEKON WIKI</title>').replace(/<meta name="description" content="[^"]*">/,'<meta name="description" content="'+desc.replaceAll('"','&quot;')+'">').replace(/data-route="[^"]*"/,'data-route="'+route+'"').replace(/<h1>[\s\S]*?<\/h1>/,'<h1>'+title+'</h1>');
    fs.writeFileSync(path.join(dir,'index.html'),html);
  }
  return sections;
}
if(require.main===module){
  const idx=JSON.parse(read('outputs/pck-index.json')),paths=new Set(idx.entries.map(e=>e.path)),requests=[];
  const asset=key=>{
    const source=['assets/hd/'+key+'.png','assets/'+key+'.png'].find(p=>paths.has(p+'.import'));
    if(!source)throw Error('Missing shop art '+key);
    const file='assets/'+crypto.createHash('sha256').update(require('./game-version.cjs')+':'+key).digest('hex').slice(0,16)+'.png',dest=path.join(out,file);
    if(!fs.existsSync(dest))requests.push({source:'res://'+source,file,destination:dest.replaceAll('\\','/')});
    return file;
  };
  const b={window:{}};vm.runInNewContext(read('outputs/攻略站/data.js'),b);const d=b.window.WIKI_DATA;d.shop=createShop(asset);
  fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(d)+';\n');const routes=pages(d.shop,d);
  const routeFile=path.join(__dirname,'routes.json'),routeIndex=JSON.parse(fs.readFileSync(routeFile,'utf8'));
  for(const [route,title,desc]of routes)routeIndex[route]={title,desc};
  fs.writeFileSync(routeFile,JSON.stringify(routeIndex,null,2));
  const reportFile=path.join(__dirname,'build-report.json'),report=JSON.parse(fs.readFileSync(reportFile,'utf8'));
  report.routes=Object.keys(routeIndex).length;report.shopProducts=d.shop.products.length;report.shopRoutes=routes.length;report.assets=fs.readdirSync(path.join(out,'assets')).length;
  fs.writeFileSync(reportFile,JSON.stringify(report,null,2));
  fs.writeFileSync(path.join(__dirname,'export/shop-requests.json'),JSON.stringify({pck:idx.input,requests,log:path.join(root,'work/logs/portal-shop-image-export.json').replaceAll('\\','/')},null,2));
  fs.writeFileSync(path.join(root,'work/logs/portal-shop-data.json'),JSON.stringify({gameVersion:d.shop.version,products:d.shop.products.length,skins:d.shop.products.filter(p=>p.category==='skins').length,routes:routes.length,imagesToExport:requests.length,inputs:['outputs/recovered/core/shop_data.gd','outputs/recovered/core/comp_data.gd','outputs/recovered/core/profile.gd','outputs/recovered/game/shop_view.gd','outputs/recovered/game/shop_client.gd']},null,2));
  console.log(JSON.stringify({products:d.shop.products.length,routes:routes.length,imagesToExport:requests.length}));
}
module.exports={createShop,pages};
