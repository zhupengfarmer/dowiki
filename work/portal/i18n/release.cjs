const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../../..'),site=path.join(root,'outputs/攻略站'),version='1.13.0';
const update={id:'wiki-'+version,date:'2026-12-13',siteVersion:version,gameVersion:'0.53.172',title:'中英文 Wiki',summary:'新增完整英文页面，涵盖资料库、六职业攻略、战斗机制、状态来源及各项工具。',tags:['多语言','英文'],changes:[
 {type:'新增',text:'新增 /en/ 英文页面；中英文切换保留当前条目、攻略阶段和页面锚点。',route:''},
 {type:'新增',text:'为资料库名称、技能与装备模板说明使用官方英文，资料与图片继续按页加载。',route:'items'},
 {type:'新增',text:'翻译六个职业的分阶段开荒攻略与 70 级后路线，保留技能、辅助、装备和主副星盘图示。',route:'guide'},
 {type:'优化',text:'增加英文搜索、筛选、计算器、商城和统计文案，调整桌面长文本布局。',route:'tools'},
 {type:'优化',text:'中英文资料保持相同数值，补充英文状态搜索、同页语言切换与英文错误页面。',route:'statuses'}
]};
const updatesPath=path.join(__dirname,'../updates.json'),updates=JSON.parse(fs.readFileSync(updatesPath));const next=[update,...updates.filter(x=>x.id!==update.id&&!x.siteVersion?.startsWith('1.13.0-beta'))];fs.writeFileSync(updatesPath,JSON.stringify(next,null,2)+'\n');
const file=path.join(site,'data.js');let src=fs.readFileSync(file,'utf8'),m=src.match(/^window\.WIKI_DATA=(\{[\s\S]*?\});\nwindow\.WIKI_CHUNKS/m);const data=JSON.parse(m[1]);data.updates=next;data.updated=update.date;if(data.expansion)data.expansion.siteVersion=version;src=src.replace(m[1],JSON.stringify(data)).replace(/const loaded=new Map\(\),version="[^"]+"/,'const loaded=new Map(),version="'+version+'"');fs.writeFileSync(file,src);
const p=path.join(root,'outputs/攻略站统计服务/package.json'),pkg=JSON.parse(fs.readFileSync(p));pkg.version=version;fs.writeFileSync(p,JSON.stringify(pkg,null,2)+'\n');
console.log(JSON.stringify({siteVersion:version,gameVersion:data.version}));
