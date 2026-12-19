'use strict';
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),site=path.join(root,'outputs/攻略站'),backup=path.join(root,'work/tests/defense-order-20261212/previous-site');
if(!root.toLowerCase().startsWith('e:\\codex\\'))throw Error('Unexpected artifact destination');
fs.mkdirSync(backup,{recursive:true});
for(const name of ['site.js','data.js','tools/defense/index.html','updates/index.html','guide/systems/combat/index.html']){const target=path.join(backup,name);fs.mkdirSync(path.dirname(target),{recursive:true});if(!fs.existsSync(target))fs.copyFileSync(path.join(site,name),target);}
let js=fs.readFileSync(path.join(site,'site.js'),'utf8');
if(!js.includes('function calculateDefenseDamage('))js=js.replace('function toolPage(',fs.readFileSync(path.join(__dirname,'defense-ui.fragment.js'),'utf8')+'\nfunction toolPage(');
const start=js.indexOf("if(el.dataset.tool==='defense'){");const end=js.indexOf("}else if(el.dataset.tool==='level')",start);
if(start<0||end<0)throw Error('Missing bounded defense calculator anchor');
js=js.slice(0,start)+"if(el.dataset.tool==='defense'){const result=calculateDefenseDamage({rawDamage:val('rawDamage'),defense:val('defense'),attackerLevel:val('enemyLevel',1,10000),resistanceBp:Math.round(val('resist',0,100)*100),generalDrBp:Math.round(val('generalDR',0,85)*100)});el.innerHTML=defenseResultHtml(result);"+js.slice(end);
js=js.replace('填写防御与攻击者等级，查看每次承伤结果。','按魔抗／护甲 → 对应抗性 → 一般减伤结算。非物理伤害填魔抗与本段元素抗性；物理伤害填护甲与物理抗性。').replace('原始伤害<input type="number" id="rawDamage"','进入防御结算前的本段伤害<input type="number" id="rawDamage"').replace('护甲／魔抗<input type="number" id="defense"','护甲／魔抗（含当前增益后的数值）<input type="number" id="defense"');
const oldFields='<label>一般减伤（%）<input type="number" id="generalDR" min="0" max="85" value="20"></label><label>对应抗性（%）<input type="number" id="resist" min="0" max="100" value="0"></label>';
const newFields='<label>② 对应抗性（%）<input type="number" id="resist" min="0" max="100" value="0" step="0.01"></label><label>③ 一般减伤（%）<input type="number" id="generalDR" min="0" max="85" value="20" step="0.01"></label>';
if(js.includes(oldFields))js=js.replace(oldFields,newFields);else if(!js.includes(newFields))throw Error('Missing defense fields');
new vm.Script(js);fs.writeFileSync(path.join(site,'site.js'),js);
const b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(site,'data.js'),'utf8'),b);const d=b.window.WIKI_DATA;
const paragraph='非物理伤害先按魔抗数值换算减伤，再结算本次伤害对应的元素抗性，最后结算一般减伤；三层保留比例相乘，不能直接相加。防御减伤先按万分比向下取整，每层伤害再分别向下取整，最终非免疫伤害至少为 1 点，之后才处理护盾与适用专属效果。';
const c=d.articles.find(a=>a.id==='combat').chapters.find(c=>c.title.startsWith('防御：'));
if(!c.blocks.some(x=>x.text===paragraph))c.blocks.splice(4,0,{type:'p',text:paragraph});
const update={id:'wiki-1.12.1',date:'2026-12-12',siteVersion:'1.12.1',gameVersion:d.version,title:'承伤速查精度修正',summary:'承伤速查与游戏逐层结算一致，明确魔抗、抗性和一般减伤顺序。',tags:['承伤计算','防御机制'],changes:[{type:'修正',text:'承伤速查改为先护甲／魔抗、再对应抗性、最后一般减伤，按万分比与逐层伤害向下取整，并应用最低 1 点规则。',route:'tools/defense'},{type:'补充',text:'承伤速查展示三层结算结果，战斗手册补充魔抗与元素抗性的乘算和取整说明。',route:'guide/systems/combat'}]};
d.updates=[update,...d.updates.filter(u=>u.siteVersion!=='1.12.1')];d.updated=update.date;d.expansion.siteVersion='1.12.1';
fs.writeFileSync(path.join(site,'data.js'),'window.WIKI_DATA='+JSON.stringify(d)+';\n');fs.writeFileSync(path.join(__dirname,'updates.json'),JSON.stringify(d.updates,null,2)+'\n');
for(const route of ['tools/defense','updates','guide/systems/combat','guide/combat']){
 const file=path.join(site,route,'index.html');let html=fs.readFileSync(file,'utf8');
 if(route==='tools/defense')html=html.replace(/<main class="boot">[\s\S]*?<\/main>/,'<main class="boot"><h1>承伤速查</h1><p>网站 1.12.1 · 游戏 '+d.version+'</p><p>'+paragraph+'</p><p>正在载入承伤计算器…</p></main>');
 else if(route==='updates'&&!html.includes('data-defense-update'))html=html.replace('</main>','<section data-defense-update><h2>网站 1.12.1 · 承伤速查精度修正</h2><p>2026-12-12 · 游戏 '+d.version+'</p><p>'+update.summary+'</p></section></main>');
 else if(route.includes('combat')&&!html.includes(paragraph))html=html.replace('</main>','<section><h2>魔抗、抗性与一般减伤</h2><p>'+paragraph+'</p></section></main>');
 fs.writeFileSync(file,html);
}
const pkg=path.join(root,'outputs/攻略站统计服务/package.json'),p=JSON.parse(fs.readFileSync(pkg,'utf8'));p.version='1.12.1';fs.writeFileSync(pkg,JSON.stringify(p,null,2)+'\n');
console.log('Wiki 1.12.1 defense calculator updated incrementally.');
