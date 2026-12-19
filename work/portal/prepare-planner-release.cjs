const fs=require('fs'),path=require('path'),vm=require('vm');const site=path.resolve(__dirname,'../../outputs/攻略站'),file=path.join(site,'data.js'),updatesFile=path.join(__dirname,'updates.json'),manualFile=path.join(__dirname,'i18n/manual.json');
const update={id:'wiki-1.14.0',date:'2026-12-13',siteVersion:'1.14.0',gameVersion:'0.53.172',title:'配装模拟器',summary:'新增独立配装入口，规划六职业的完整构筑，保存、导入和分享配装方案。',tags:['配装','构筑规划'],changes:[{type:'新增',text:'新增独立一级菜单“配装”，位于攻略与更新之间，中英文同步提供配装模拟器。',route:'planner'},{type:'新增',text:'规划四个技能栏、元素变体、辅助、主副星盘与升华，按等级、武器和节点前置检查配置。',route:'planner'},{type:'新增',text:'规划 11 个装备位、词缀等级、强化、纹章、宝石、护符与宠物，汇总装备词缀范围和已选效果。',route:'planner'},{type:'新增',text:'方案在浏览器自动保存，支持多个方案及 DK1 代码导入、导出和链接分享。',route:'planner'}]};
const updates=JSON.parse(fs.readFileSync(updatesFile));if(!updates.some(x=>x.id===update.id))updates.unshift(update);fs.writeFileSync(updatesFile,JSON.stringify(updates,null,2)+'\n');
let src=fs.readFileSync(file,'utf8');const box={window:{}};vm.runInNewContext(src,box);box.window.WIKI_DATA.updates=updates;box.window.WIKI_DATA.updated=update.date;if(box.window.WIKI_DATA.expansion)box.window.WIKI_DATA.expansion.siteVersion=update.siteVersion;src=src.replace(/window\.WIKI_DATA=\{[\s\S]*?\};\r?\nwindow\.WIKI_CHUNKS/,()=> 'window.WIKI_DATA='+JSON.stringify(box.window.WIKI_DATA)+';\nwindow.WIKI_CHUNKS');src=src.replace(/const loaded=new Map\(\),version="[^"]+"/,'const loaded=new Map(),version="1.14.0"');fs.writeFileSync(file,src);
const manual=JSON.parse(fs.readFileSync(manualFile));Object.assign(manual,{
 '配装':'Builds','配装模拟器':'Build planner','构筑与装备规划':'Build and gear planning','正在载入配装资料…':'Loading planner data…','配装器载入失败，请刷新重试。':'Could not load the build planner. Please refresh to retry.',
 '规划六职业的技能、主副星盘、升华、装备、纹章、宝石、护符与宠物，保存和分享完整配装。':'Plan skills, main and side boards, ascendancy, gear, sigils, gems, charms and pets for all six classes. Save and share complete builds.',
 [update.summary]:'A dedicated build planner for all six classes. Save, import and share your complete setup.',
 '构筑规划':'Build planning',
 [update.changes[0].text]:'Added a top-level Builds menu between Guides and Updates, with a build planner in Chinese and English.',
 [update.changes[1].text]:'Plan four skill slots, elemental variants, supports, main and side boards, and ascendancy with level, weapon and prerequisite checks.',
 [update.changes[2].text]:'Plan 11 gear slots, affix tiers, enhancements, sigils, gems, charms and pets. Review gear affix ranges and selected effects.',
 [update.changes[3].text]:'Drafts are saved automatically in your browser. Keep multiple builds and import, export or share them using DK1 codes and links.'
});fs.writeFileSync(manualFile,JSON.stringify(manual,null,2)+'\n');
console.log('Prepared Wiki v1.14.0 metadata and English translations');
