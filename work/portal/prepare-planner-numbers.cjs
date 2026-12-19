'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert/strict');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),version='1.17.3';
const calcFile=path.join(__dirname,'planner-calculation.js');let calc=fs.readFileSync(calcFile,'utf8');
for(const expr of ['row.base','row.damage','r.total','r.primary','r.elements[t]','g.total','r.damage','v']){
 const old='n('+expr+')',next='damage('+expr+')';
 if(calc.includes(old))calc=calc.replaceAll(old,next);else assert(calc.includes(next),expr);
}
fs.writeFileSync(calcFile,calc);new vm.Script(calc);
const cssFile=path.join(__dirname,'planner.css');let css=fs.readFileSync(cssFile,'utf8');
if(!css.includes('.build-planner .pl-number{'))css+='\n/* Keep abbreviated damage on one line; full values remain in the tooltip. */\n.build-planner .pl-number{display:inline-block;white-space:nowrap;overflow-wrap:normal;word-break:normal;font-variant-numeric:tabular-nums}\n';
fs.writeFileSync(cssFile,css);
const update={id:'wiki-'+version,date:'2026-12-13',siteVersion:version,gameVersion:'0.53.174',title:'配装伤害数字缩写',summary:'配装计算的大数使用 K、M、B、T 缩写，鼠标悬停查看完整数值。',tags:['配装','体验'],changes:[{type:'优化',text:'技能总伤害、主目标伤害、元素伤害、宠物伤害和乘区中的伤害数值统一缩写：K = 千、M = 百万、B = 十亿、T = 万亿，最多保留两位小数。',route:'planner'},{type:'修复',text:'避免大额伤害数字折行挤出卡片。冷却、百分比、乘区系数与输入值保留原有精度；伤害计算结果保持不变。',route:'planner'}]};
const uf=path.join(__dirname,'updates.json'),updates=JSON.parse(fs.readFileSync(uf));const idx=updates.findIndex(x=>x.id===update.id);if(idx>=0)updates.splice(idx,1);updates.unshift(update);fs.writeFileSync(uf,JSON.stringify(updates,null,2)+'\n');
const df=path.join(site,'data.js'),src=fs.readFileSync(df,'utf8'),box={window:{}};vm.runInNewContext(src,box);box.window.WIKI_DATA.updates=updates;box.window.WIKI_DATA.updated=update.date;box.window.WIKI_DATA.expansion.siteVersion=version;
const data=src.replace(/window\.WIKI_DATA=\{[\s\S]*?\};\r?\nwindow\.WIKI_CHUNKS/,()=> 'window.WIKI_DATA='+JSON.stringify(box.window.WIKI_DATA)+';\nwindow.WIKI_CHUNKS').replace(/const loaded=new Map\(\),version="[^"]+"/,'const loaded=new Map(),version="'+version+'"');assert.notEqual(data,src);fs.writeFileSync(df,data);
const mf=path.join(__dirname,'i18n/manual.json'),manual=JSON.parse(fs.readFileSync(mf));Object.assign(manual,{[update.title]:'Abbreviated build damage numbers',[update.summary]:'Large build damage numbers use K, M, B and T. Hover to see the full value.',[update.changes[0].text]:'Abbreviate total skill damage, primary target damage, elemental damage, pet damage and damage values in factor chains: K = thousand, M = million, B = billion, T = trillion, with up to two decimal places.',[update.changes[1].text]:'Prevent large damage values from wrapping inside cards. Cooldowns, percentages, multipliers and input values retain their existing precision; damage calculation results are unchanged.'});fs.writeFileSync(mf,JSON.stringify(manual,null,2)+'\n');
for(const file of ['planner-calculation.js','planner.css'])fs.copyFileSync(path.join(__dirname,file),path.join(site,file));
const pkg=path.join(root,'outputs/攻略站统计服务/package.json'),p=JSON.parse(fs.readFileSync(pkg));p.version=version;fs.writeFileSync(pkg,JSON.stringify(p,null,2)+'\n');
let ssh=fs.readFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),'utf8');if(!ssh.includes('/opt/dungekon-wiki/wiki-v'+version+'-upload.tar.gz'))ssh=ssh.replace("'/opt/dungekon-wiki/wiki-v1.17.2-upload.tar.gz'","'/opt/dungekon-wiki/wiki-v1.17.2-upload.tar.gz','/opt/dungekon-wiki/wiki-v"+version+"-upload.tar.gz'");fs.writeFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),ssh);
console.log('Prepared '+version+'; calculation engine remains 1.17.0');
