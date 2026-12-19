'use strict';
const fs=require('fs'),path=require('path');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),file=path.join(root,'outputs/攻略站/site.js');let s=fs.readFileSync(file,'utf8');
function replace(a,b){if(!s.includes(a))throw Error('Missing patch anchor '+a.slice(0,80));s=s.replace(a,()=>b);}
if(!s.includes("shop:['商城'")){
  replace("tools:['工具'","shop:['商城','star','星星与账号权益'],tools:['工具'");
  replace("function subNav(g){","function subNav(g){if(g==='shop')return [['商城总览','shop'],...D.shop.categories.map(c=>[c.name,c.route])];");
  replace("const searchRecords=all.concat(", "const searchRecords=all.concat(D.shop.products.map(p=>({id:'shop:'+p.key,key:p.key,cat:'shop',name:p.name,desc:p.desc+(p.englishName||''),route:p.route,image:p.image,class:p.class})),");
  replace("{article:'系统手册'", "{shop:'商城商品',article:'系统手册'");
  replace("if(route==='saved')", "if(seg[0]==='shop')return shopPage(seg);if(route==='saved')");
  replace("'guide','updates','saved','tools'", "'guide','updates','saved','tools','shop'");
  replace("function updates(){",fs.readFileSync(path.join(__dirname,'shop-ui.fragment.js'),'utf8')+"\nfunction updates(){");
}
const updateFn="function updates(){const latest=D.updates[0];return crumbs([['更新']])+title('WHAT’S NEW','更新记录','按日期记录网站新增、攻略调整与资料变化。')+'<section class=\"update-intro\">'+icon('star')+'<div><h2>网站 '+esc(latest.siteVersion)+' · 游戏资料 '+esc(D.version)+'</h2><p>最近更新 '+esc(latest.date)+'。网站更新与游戏版本分别记录，方便追踪每次改动。</p></div></section><div class=\"update-timeline\">'+D.updates.map(u=>'<section class=\"update-entry\" id=\"'+esc(u.id)+'\"><div><b>'+esc(u.date.slice(8))+'</b><time datetime=\"'+esc(u.date)+'\">'+esc(u.date.slice(0,7))+'</time><span class=\"update-version\">v'+esc(u.siteVersion)+'</span></div><article><span class=\"eyebrow\">WIKI UPDATE</span><h2>'+esc(u.title)+'</h2><div class=\"tag-row\">'+tag('网站 '+u.siteVersion)+tag('游戏 '+u.gameVersion)+(u.tags||[]).map(t=>tag(t)).join('')+'</div><ul>'+u.changes.map(c=>'<li><span class=\"update-kind\">'+esc(c.type)+'</span>'+(c.route?link(c.route,esc(c.text)):'<span>'+esc(c.text)+'</span>')+'</li>').join('')+'</ul></article></section>').join('')+'</div>';}";
if(!/function updates\(\)\{[\s\S]*?\nfunction body/.test(s))throw Error('Missing updates');
s=s.replace(/function updates\(\)\{[\s\S]*?\nfunction body/,()=>updateFn+'\nfunction body');
s=s.replace('<span class="update-tag">12.11 已更新</span>','<span class="update-tag">\'+esc(D.updated.slice(5).replace("-","."))+\' 已更新</span>');
s=s.replace('<div class="rail-update"><span>最近收录</span><b>骑士与武僧完整开荒指南</b><small>七阶段升级 · 70 后血月转型</small>','<div class="rail-update"><span>最近更新 · \'+esc(D.updates[0].date)+\'</span><b>\'+esc(D.updates[0].title)+\'</b><small>\'+esc(D.updates[0].summary)+\'</small>');
s=s.replace('0.53.142 <i></i>','\'+esc(D.version)+\' <i></i>');
s=s.replace('<strong>0.53.142</strong>','<strong>\'+esc(D.version)+\'</strong>');
s=s.replace('简体中文 · 0.53.142</span>','简体中文 · \'+esc(D.version)+\'</span>');
fs.writeFileSync(file,s);console.log('Shop UI and update timeline integrated');
require('./install-stats.cjs');
