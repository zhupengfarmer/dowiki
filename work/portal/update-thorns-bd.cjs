'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),site=path.join(root,'outputs/攻略站');
if(!fs.realpathSync(site).toLowerCase().startsWith('e:\\codex\\'))throw Error('Physical output outside workspace');
const load=f=>{const b={window:{}};vm.runInNewContext(fs.readFileSync(f,'utf8'),b);return b.window.WIKI_DATA;};
const d=load(path.join(site,'data.js')),version='1.11.2',game=require('./game-version.cjs');
const update={"id":"wiki-1.11.2","date":"2026-12-12","siteVersion":"1.11.2","gameVersion":"0.53.172","title":"荆棘说明与条件增伤计算器","summary":"拆分条件增伤输入，按目标血量、距离与状态计算生效词条；补全荆棘与巨像的加成规则。","tags":["荆棘","伤害计算器","巨像"],"changes":[{"type":"优化","text":"健康、受伤、远距、首领与各状态增伤可逐项输入；自动显示生效条件与同组总值。","route":"guide/systems/combat"},{"type":"补充","text":"明确普通荆棘属于物理反伤，列出适用加成、万针暴击、护盾受击与主动周期荆棘的区别。","route":"guide/systems/combat"},{"type":"补充","text":"巨像以最大生命为伤害基数，补充独立触发的加成与不适用词条。","route":"guide/systems/combat"}]};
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
const doc=path.join(__dirname,'statistics-deploy.md');let md=fs.readFileSync(doc,'utf8').replace(/Wiki · 1\.11\.[01]/g,'Wiki · '+version);
if(!md.includes('本次战斗手册更新'))md=md.replace('## 选择部署包','本次战斗手册更新：补全控制衰减、反应状态消耗、异常首次跳伤与药水分次回复，完善伤害计算器。替换网站文件后保留原统计数据目录。\n\n## 选择部署包');
fs.writeFileSync(doc,md);
console.log(JSON.stringify({siteVersion:version,gameVersion:game,chapters:article.chapters.length,updates:updates.length}));
