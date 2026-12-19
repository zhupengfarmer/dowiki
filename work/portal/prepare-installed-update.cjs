'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/game-update-20261211'),baseline=path.join(root,'work/reproduction/baseline-0.53.170');
fs.mkdirSync(baseline,{recursive:true});
const read=f=>fs.readFileSync(path.join(root,f));
const prev=JSON.parse(read('outputs/pck-index.json')),next=JSON.parse(fs.readFileSync(path.join(log,'new-pck-index.json'))),changes=JSON.parse(fs.readFileSync(path.join(log,'package-diff.json')));
const pck=fs.readFileSync(next.input),md5=b=>crypto.createHash('md5').update(b).digest('hex');
const migrated=[];
for(const c of changes.changes){if(!/\.gdc$/.test(c.path)&&!/^lang\/.*\.json$/.test(c.path))continue;const e=next.entries.find(e=>e.path===c.path),bytes=pck.subarray(e.offset,e.offset+e.size);if(md5(bytes)!==e.md5)throw Error('Checksum '+c.path);
 const destinations=c.path.endsWith('.gdc')?['outputs/recovered/'+c.path.replace(/\.gdc$/,'.gd'),'outputs/recovered/.autoconverted/'+c.path,'work/extracted/'+c.path]:['work/extracted/'+c.path];
 for(const dest of destinations){const full=path.join(root,dest),backup=path.join(baseline,dest);if(fs.existsSync(full)&&!fs.existsSync(backup)){fs.mkdirSync(path.dirname(backup),{recursive:true});fs.copyFileSync(full,backup);}fs.mkdirSync(path.dirname(full),{recursive:true});if(dest.endsWith('.gd'))fs.copyFileSync(path.join(root,'work/reproduction/game-update-0171',c.path.replace(/\.gdc$/,'.gd')),full);else fs.writeFileSync(full,bytes);migrated.push(dest);}
}
for(const f of ['outputs/pck-index.json','work/attributes/parsed-tables.json']){const backup=path.join(baseline,f);if(!fs.existsSync(backup)){fs.mkdirSync(path.dirname(backup),{recursive:true});fs.copyFileSync(path.join(root,f),backup);}}
fs.copyFileSync(path.join(log,'new-pck-index.json'),path.join(root,'outputs/pck-index.json'));
const updatesPath=path.join(__dirname,'updates.json'),updates=JSON.parse(fs.readFileSync(updatesPath));
if(updates[0].siteVersion!=='1.9.0')updates.unshift({id:'wiki-1.9.0',date:'2026-12-11',siteVersion:'1.9.0',gameVersion:'0.53.171',title:'0.53.171 维护与状态效果图鉴',summary:'同步新版本，补齐条件增伤、状态施加来源与收益查询。',tags:['游戏更新','状态图鉴','六职业维护'],changes:[{type:'同步',text:'游戏资料更新至 0.53.171；六职业技能、天赋、主副星盘、装备、怪物和掉落数值沿用现有开荒路线。',route:'guide/systems/version-0171'},{type:'新增',text:'独立状态效果图鉴，区分敌方异常、自身增益和怪物施加效果，按职业与来源查询施加、强化、消耗与利用。',route:'statuses'},{type:'新增',text:'解释健康、受伤、远处与控制类增伤的精确条件，串联可触发的技能和装备纹章。',route:'guide/systems/conditions'},{type:'更新',text:'仓库纹章点击取回背包；补充 Steam 客户端过旧的处理步骤。',route:'guide/systems/version-0171'}]});
fs.writeFileSync(updatesPath,JSON.stringify(updates,null,2)+'\n');
const before=JSON.parse(fs.readFileSync(path.join(baseline,'work/extracted/lang/zh-CN.json'))),after=JSON.parse(read('work/extracted/lang/zh-CN.json'));const locChanges=[];for(const group of new Set([...Object.keys(before),...Object.keys(after)]))for(const key of new Set([...Object.keys(before[group]||{}),...Object.keys(after[group]||{})]))if(before[group]?.[key]!==after[group]?.[key])locChanges.push({group,key,before:before[group]?.[key],after:after[group]?.[key]});
fs.writeFileSync(path.join(log,'localization-diff.json'),JSON.stringify(locChanges,null,2));
fs.writeFileSync(path.join(log,'migration.json'),JSON.stringify({from:'0.53.170',to:'0.53.171',migrated,localizationChanges:locChanges.length,unchangedDataFiles:prev.entries.filter(e=>/^core\/.*(?:data|items)\.gdc$/.test(e.path)&&next.entries.find(n=>n.path===e.path)?.md5===e.md5).map(e=>e.path)},null,2));
console.log(JSON.stringify({migrated:migrated.length,localizationChanges:locChanges}));
