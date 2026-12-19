'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),site=path.join(root,'outputs/攻略站');
if(!fs.realpathSync(site).toLowerCase().startsWith('e:\\codex\\'))throw Error('Physical output outside workspace');
const load=f=>{const b={window:{}};vm.runInNewContext(fs.readFileSync(f,'utf8'),b);return b.window.WIKI_DATA;};
const d=load(path.join(site,'data.js')),version='1.11.1',game=require('./game-version.cjs');
const update={id:'wiki-'+version,date:'2026-12-12',siteVersion:version,gameVersion:game,title:'战斗机制说明完善',summary:'补全控制衰减、反应状态消耗、异常首次跳伤与药水分次回复，完善伤害计算器。',tags:['战斗机制','状态与控制','药水回复'],changes:[
 {type:'修正',text:'战斗手册适用版本与当前游戏版本一致，出战宠物星级与商城伙伴分开说明，统一过载名称。',route:'guide/systems/combat'},
 {type:'补充',text:'分别列出控制增伤分类与两套时长衰减曲线，说明踉跄、定身及 12 秒重置规则。',route:'guide/systems/combat'},
 {type:'补充',text:'反应先消耗前置状态再结算伤害；有保留效果时，对应条件增伤仍可能生效。',route:'guide/systems/combat'},
 {type:'补充',text:'新异常首次在下一结算步跳伤；药水持续部分在第 1、2、3 秒到账，再次使用会覆盖剩余持续回复。',route:'guide/systems/combat'},
 {type:'优化',text:'直接伤害计算器的防御减伤改用游戏的万分比取整，补充分步取整与最低伤害提示。',route:'guide/systems/combat'}
]};
const updates=require('./updates.json').filter(u=>u.siteVersion!==version);updates.unshift(update);
fs.writeFileSync(path.join(__dirname,'updates.json'),JSON.stringify(updates,null,2)+'\n');
const article={...require('./combat-content.cjs'),image:d.ui.dock_bestiary,route:'guide/systems/combat'};
d.articles=d.articles.map(a=>a.id==='combat'?article:a);d.updates=updates;d.updated=update.date;d.expansion.siteVersion=version;
fs.writeFileSync(path.join(site,'data.js'),'window.WIKI_DATA='+JSON.stringify(d)+';\n');
let js=fs.readFileSync(path.join(site,'site.js'),'utf8');
const re=/function combatTable\(block\)\{[\s\S]*?\nfunction articlePage\(id\)\{/;
if(!re.test(js))throw Error('Missing bounded combat UI replacement anchor');
js=js.replace(re,()=>fs.readFileSync(path.join(__dirname,'combat-ui.fragment.js'),'utf8')+'\nfunction articlePage(id){');
fs.writeFileSync(path.join(site,'site.js'),js);
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
function block(b){if(b.type==='table')return '<table><thead><tr>'+b.heads.map(h=>'<th>'+esc(h)+'</th>').join('')+'</tr></thead><tbody>'+b.rows.map(r=>'<tr>'+r.map(v=>'<td>'+esc(v)+'</td>').join('')+'</tr>').join('')+'</tbody></table>';if(b.type==='formula')return '<p>'+esc(b.label)+'</p><pre>'+esc(b.text)+'</pre>';if(b.type==='p')return '<p>'+esc(b.text)+'</p>';if(b.type==='callout')return '<h3>'+esc(b.title)+'</h3><p>'+esc(b.text)+'</p>';if(b.items)return '<ul>'+b.items.map(([t,p])=>'<li><b>'+esc(t)+'</b> '+esc(p)+'</li>').join('')+'</ul>';return '';}
for(const route of [article.route,'guide/combat']){
 const dir=path.join(site,route),base='../'.repeat(route.split('/').length);fs.mkdirSync(dir,{recursive:true});
 fs.writeFileSync(path.join(dir,'index.html'),'<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><base href="'+base+'"><title>'+article.title+' · DUNGEKON WIKI</title><meta name="description" content="'+article.lead+'"><meta name="theme-color" content="#121619"><link rel="icon" href="'+d.ui.key+'"><link rel="stylesheet" href="site.css"><link rel="stylesheet" href="stats.css"><script defer src="data.js"></script><script defer src="site.js"></script><script defer src="stats.js"></script></head><body data-route="'+route+'"><div id="site"><main class="boot"><h1>'+article.title+'</h1><p>'+article.lead+'</p><p>网站 '+version+' · 游戏 '+game+'</p>'+article.chapters.map(c=>'<section><h2>'+esc(c.title)+'</h2><p>'+esc(c.summary)+'</p>'+c.blocks.map(block).join('')+'</section>').join('')+'</main></div><div id="overlay"></div><div id="toast" role="status"></div></body></html>');
}
// Only the deployment version changes; server logic and existing persistent data stay intact.
const pkgPath=path.join(root,'outputs/攻略站统计服务/package.json'),pkg=JSON.parse(fs.readFileSync(pkgPath,'utf8'));pkg.version=version;fs.writeFileSync(pkgPath,JSON.stringify(pkg,null,2)+'\n');
const doc=path.join(__dirname,'statistics-deploy.md');let md=fs.readFileSync(doc,'utf8').replace('Wiki · 1.11.0','Wiki · '+version);
if(!md.includes('本次战斗手册更新'))md=md.replace('## 选择部署包','本次战斗手册更新：补全控制衰减、反应状态消耗、异常首次跳伤与药水分次回复，完善伤害计算器。替换网站文件后保留原统计数据目录。\n\n## 选择部署包');
fs.writeFileSync(doc,md);
console.log(JSON.stringify({siteVersion:version,gameVersion:game,chapters:article.chapters.length,updates:updates.length}));
