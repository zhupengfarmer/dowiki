'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),version='1.15.0';
const update={id:'wiki-'+version,date:'2026-12-13',siteVersion:version,gameVersion:'0.53.172',title:'配装伤害、元素与冷却计算',summary:'技能卡加入构筑伤害模拟、实际元素伤害拆分和最终冷却，并单列宠物触发伤害。',tags:['配装','优化'],changes:[{type:'新增',text:'依据装备、主副星盘、升华、辅助、护符、宠物和技能石计算技能伤害；显示各段元素类型、元素反应与各乘区数值。',route:'planner'},{type:'新增',text:'按装备及技能修正计算最终冷却，说明基础冷却、减冷却与游戏步进；触发式减冷却单独展示。',route:'planner'},{type:'新增',text:'伤害宠物使用游戏图标，显示单次绝招伤害、元素、触发条件、几率、星级及内置冷却。',route:'planner'},{type:'新增',text:'可设置目标类型、数量、护甲、魔抗、距离、生命、初始状态与构筑增益；保留旧配装代码兼容和中英文显示。',route:'planner'}]};
const file=path.join(__dirname,'updates.json'),updates=JSON.parse(fs.readFileSync(file));if(!updates.some(x=>x.id===update.id))updates.unshift(update);fs.writeFileSync(file,JSON.stringify(updates,null,2)+'\n');
const df=path.join(site,'data.js'),src=fs.readFileSync(df,'utf8'),box={window:{}};vm.runInNewContext(src,box);box.window.WIKI_DATA.updates=updates;box.window.WIKI_DATA.updated=update.date;box.window.WIKI_DATA.expansion.siteVersion=version;fs.writeFileSync(df,src.replace(/window\.WIKI_DATA=\{[\s\S]*?\};\r?\nwindow\.WIKI_CHUNKS/,()=> 'window.WIKI_DATA='+JSON.stringify(box.window.WIKI_DATA)+';\nwindow.WIKI_CHUNKS').replace(/const loaded=new Map\(\),version="[^"]+"/,'const loaded=new Map(),version="'+version+'"'));
const mf=path.join(__dirname,'i18n/manual.json'),manual=JSON.parse(fs.readFileSync(mf));Object.assign(manual,{
 [update.title]:'Build damage, elements and cooldown calculation',
 [update.summary]:'Skill cards now simulate build damage, break down actual elemental damage, calculate final cooldowns and show pet proc damage separately.',
 [update.changes[0].text]:'Calculate skill damage from gear, main and side boards, ascendancy, supports, charms, pets and skill stones. Show actual damage elements, reactions and numerical damage factors.',
 [update.changes[1].text]:'Calculate final cooldowns from gear and skill modifiers. Explain base cooldown, reduction and game ticks; show event-based cooldown reductions separately.',
 [update.changes[2].text]:'Show damage pets with game icons, damage per trick activation, elements, trigger conditions, chance, star level and internal cooldown.',
 [update.changes[3].text]:'Configure target type, count, armor, magic resistance, distance, health, initial statuses and build buffs. Keep compatibility with existing share codes and both Chinese and English.'
});fs.writeFileSync(mf,JSON.stringify(manual,null,2)+'\n');
fs.copyFileSync(path.join(__dirname,'stats-server.cjs'),path.join(root,'outputs/攻略站统计服务/server.cjs'));fs.copyFileSync(path.join(__dirname,'planner-service.cjs'),path.join(root,'outputs/攻略站统计服务/planner-service.cjs'));
const pkg=path.join(root,'outputs/攻略站统计服务/package.json'),p=JSON.parse(fs.readFileSync(pkg));p.version=version;fs.writeFileSync(pkg,JSON.stringify(p,null,2)+'\n');
let ssh=fs.readFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),'utf8');if(!ssh.includes('/opt/dungekon-wiki/wiki-v1.15.0-upload.tar.gz'))ssh=ssh.replace("'/opt/dungekon-wiki/wiki-v1.14.1-upload.tar.gz'","'/opt/dungekon-wiki/wiki-v1.14.1-upload.tar.gz','/opt/dungekon-wiki/wiki-v1.15.0-upload.tar.gz'");fs.writeFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),ssh);
console.log('Prepared '+version);
