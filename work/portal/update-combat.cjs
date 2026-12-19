'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs/攻略站');
if(!fs.realpathSync(out).toLowerCase().startsWith('e:\\codex\\'))throw Error('Unsafe output');
const box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),box);const d=box.window.WIKI_DATA;
const article={...require('./combat-content.cjs'),image:d.ui.dock_bestiary,route:'guide/systems/combat'};
d.articles=d.articles.map(a=>a.id==='combat'?article:a);d.updates=require('./updates.json');d.updated=d.updates[0].date;
const statDescriptions={wdmg:'武器提供的基础伤害，与附加平伤、主属性和职业系数共同决定伤害基数。',str:'骑士与武僧的主属性，进入“1＋主属性÷100”的伤害基数倍率；也提供护甲。',dex:'游侠与刺客的主属性，进入“1＋主属性÷100”的伤害基数倍率；也降低敌人暴击的额外伤害。',int:'法师与元素使的主属性，进入“1＋主属性÷100”的伤害基数倍率；也提供魔抗。',crit_bp:'普通暴击率上限 70%；明确的必定暴击机制另算。',critdmg_bp:'额外暴击伤害。基础额外暴伤 150%，暴击命中为普通命中的 2.5 倍。',potion_bp:'提高清完遭遇后的药水补给概率，最高 100%；不提高治疗量。',potheal_bp:'放大药水固定瞬回和持续回复；与受到的治疗加成分开相乘。',potcd_bp:'药水基础冷却 5 秒；缩减上限 50%，最低约 2.5 秒。',heal_bp:'放大适用的生命回复，不能超过缺失生命，也不能救回已被击杀的角色。',vs_healthy_bp:'目标生命严格高于 80% 时生效；与其他满足条件的目标增伤通常相加。',vs_injured_bp:'目标生命严格低于 30% 时生效；回血首领未进入该血线时不能提供收益。',vs_distant_bp:'目标中心距离严格超过 6 米时生效，远程职业也不保证全程覆盖。',dot_bp:'燃烧、中毒等异常计算单层伤害时，与通用及对应属性增伤相加；不自动继承原技能全部倍率。',minion_bp:'提高适用宠物与召唤效果。带召唤标签的技能命中将该加成计入技能类别组，具体触发仍需看效果规则。',armor:'降低物理承伤，减伤比例为护甲÷（护甲＋50×攻击者等级）。',mres:'降低非物理承伤，减伤比例为魔抗÷（魔抗＋50×攻击者等级）。'};
for(const [key,desc]of Object.entries(statDescriptions))if(d.entries['stat:'+key])d.entries['stat:'+key].desc=desc;
for(const e of Object.values(d.entries).filter(e=>e.cat==='gear'&&e.weapon)){const classes=Object.entries(d.classes).filter(([id,c])=>c.weapon?.includes(e.weapon)).map(([id,c])=>c.name);e.desc='武器类型。常见掉落职业：'+(classes.join('、')||'按职业掉落池')+'。装备检查不按职业锁定武器；技能仍需满足各自的武器与等级要求。换武器后先确认四个技能栏可用，再比较底伤和有效词条。';}
fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(d)+';\n');
let js=fs.readFileSync(path.join(out,'site.js'),'utf8');
if(js.includes('function combatPage('))js=js.replace(/function combatTable\(block\)\{[\s\S]*?\nfunction articlePage\(id\)\{/,()=>fs.readFileSync(path.join(__dirname,'combat-ui.fragment.js'),'utf8')+'\nfunction articlePage(id){');
if(!js.includes('function combatPage(')){
 js=js.replace('function articlePage(id){',fs.readFileSync(path.join(__dirname,'combat-ui.fragment.js'),'utf8')+'\nfunction articlePage(id){');
 js=js.replace("let a=D.articles.find(a=>a.id===id);return crumbs", "let a=D.articles.find(a=>a.id===id);if(a?.rich==='combat')return combatPage(a);return crumbs");
 js=js.replace("if(seg[1]==='systems')", "if(seg[1]==='combat')return articlePage('combat');if(seg[1]==='systems')");
 js=js.replace("['骑士开荒','guide/knight'],...D.articles", "['骑士开荒','guide/knight'],['伤害与战斗机制','guide/systems/combat'],...D.articles");
 js=js.replace('updateCatalog();updateTool();','updateCatalog();updateTool();updateCombatCalculator();');
 js=js.replace("let id=e.target.id;if(id==='globalSearch')", "if(e.target.matches('[data-combat]')){updateCombatCalculator();return;}let id=e.target.id;if(id==='globalSearch')");
 js=js.replace("let key={classFilter", "if(e.target.matches('[data-combat]'))updateCombatCalculator();let key={classFilter");
 js=js.replace("简体中文 · '+esc(D.version)", "简体中文 · 网站 '+esc(D.updates[0].siteVersion)+' · 游戏 '+esc(D.version)");
}
fs.writeFileSync(path.join(out,'site.js'),js);
// Feature styles are assembled together at the end; never truncate unrelated CSS.
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
function block(b){if(b.type==='table')return '<table><thead><tr>'+b.heads.map(h=>'<th>'+esc(h)+'</th>').join('')+'</tr></thead><tbody>'+b.rows.map(r=>'<tr>'+r.map(v=>'<td>'+esc(v)+'</td>').join('')+'</tr>').join('')+'</tbody></table>';if(b.type==='formula')return '<p>'+esc(b.label)+'</p><pre>'+esc(b.text)+'</pre>';if(b.type==='p')return '<p>'+esc(b.text)+'</p>';if(b.type==='small')return '<p class="combat-small-note">'+esc(b.text)+'</p>';if(b.type==='callout')return '<h3>'+esc(b.title)+'</h3><p>'+esc(b.text)+'</p>';if(b.items)return '<ul>'+b.items.map(([t,p])=>'<li><b>'+esc(t)+'</b> '+esc(p)+'</li>').join('')+'</ul>';return '';}
for(const route of [article.route,'guide/combat']){const dir=path.join(out,route);fs.mkdirSync(dir,{recursive:true});const base='../'.repeat(route.split('/').length);fs.writeFileSync(path.join(dir,'index.html'),'<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><base href="'+base+'"><title>'+article.title+' · DUNGEKON WIKI</title><meta name="description" content="'+article.lead+'"><meta name="theme-color" content="#121619"><link rel="icon" href="'+d.ui.key+'"><link rel="stylesheet" href="site.css"><script defer src="data.js"></script><script defer src="site.js"></script></head><body data-route="'+route+'"><div id="site"><main class="boot"><h1>'+article.title+'</h1><p>'+article.lead+'</p><p>网站 '+d.updates[0].siteVersion+' · 游戏 '+d.version+'</p>'+article.chapters.map(c=>'<section><h2>'+esc(c.title)+'</h2><p>'+esc(c.summary)+'</p>'+c.blocks.map(block).join('')+'</section>').join('')+'</main></div><div id="overlay"></div><div id="toast" role="status"></div></body></html>');}
const routesFile=path.join(__dirname,'routes.json');const routes=JSON.parse(fs.readFileSync(routesFile,'utf8'));for(const r of [article.route,'guide/combat'])routes[r]={title:article.title,desc:article.lead};fs.writeFileSync(routesFile,JSON.stringify(routes,null,2));
fs.writeFileSync(path.join(__dirname,'combat-stat-descriptions.json'),JSON.stringify(statDescriptions,null,2));
console.log(JSON.stringify({siteVersion:d.updates[0].siteVersion,gameVersion:d.version,chapters:article.chapters.length,routes:[article.route,'guide/combat']}));

// Preserve every active feature style when this update runs independently.
require('./assemble-styles.cjs')();
