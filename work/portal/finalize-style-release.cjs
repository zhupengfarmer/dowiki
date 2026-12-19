'use strict';
const fs=require('node:fs'),path=require('node:path');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),version='1.12.5';
const file=path.join(__dirname,'updates.json'),updates=JSON.parse(fs.readFileSync(file,'utf8'));
const entry={id:'wiki-'+version,date:'2026-12-13',siteVersion:version,gameVersion:'0.53.172',title:'全站样式修复',summary:'恢复状态图鉴、怪物资料与衍生效果等页面布局，统一桌面阅读与详情交互样式。',tags:['界面修复','全站维护'],changes:[
 {type:'修复',text:'恢复状态图鉴的图标尺寸、筛选栏、双列卡片和触发来源展开布局。',route:'statuses'},
 {type:'修复',text:'补齐怪物属性面板、关卡经验、二三级衍生效果和伤害条件说明的样式。',route:'enemies'},
 {type:'优化',text:'统一首页入口与六职业攻略卡片排列，调整桌面窄窗口下的间距与换行。',route:'guide'},
 {type:'修复',text:'修复天顶与部分怪物技能直接打开时的资料加载，并恢复更新页站点统计展示。',route:'updates'},
 {type:'维护',text:'统一功能样式构建和资源版本，避免后续资料更新时丢失页面样式。',route:''}
]};
const next=[entry,...updates.filter(u=>u.id!==entry.id)];fs.writeFileSync(file,JSON.stringify(next,null,2)+'\n');
const bootstrap=path.join(site,'data.js');let source=fs.readFileSync(bootstrap,'utf8');
const match=source.match(/^window\.WIKI_DATA=(\{[\s\S]*?\});\nwindow\.WIKI_CHUNKS/m);if(!match)throw Error('Missing split data bootstrap');
const data=JSON.parse(match[1]);data.updates=next;data.updated=entry.date;
source=source.replace(match[0],'window.WIKI_DATA='+JSON.stringify(data)+';\nwindow.WIKI_CHUNKS').replace(/const loaded=new Map\(\),version="[^"]+"/,'const loaded=new Map(),version="'+version+'"');
fs.writeFileSync(bootstrap,source);
const routes={};
for(const file of fs.readdirSync(site,{recursive:true}).filter(f=>f==='index.html'||f.endsWith(path.sep+'index.html'))){
 const target=path.join(site,file);let html=fs.readFileSync(target,'utf8');
 html=html.replace(/((?:site\.css|site\.js|data\.js|stats\.js|stats\.css)\?v=)[^"&]+/g,'$1'+version);
 fs.writeFileSync(target,html);
 const route=html.match(/data-route="([^"]*)"/)?.[1];if(route===undefined)throw Error('Missing route '+file);
 routes[route]={title:(html.match(/<title>(.*?)<\/title>/)?.[1]||'').replace(/ · DUNGEKON WIKI$/,''),desc:html.match(/<meta name="description" content="([^"]*)"/)?.[1]||''};
}
fs.writeFileSync(path.join(__dirname,'routes.json'),JSON.stringify(routes,null,2)+'\n');
const service=path.join(root,'outputs/攻略站统计服务/package.json'),pkg=JSON.parse(fs.readFileSync(service,'utf8'));pkg.version=version;fs.writeFileSync(service,JSON.stringify(pkg,null,2)+'\n');
require('./assemble-styles.cjs')();
console.log(JSON.stringify({version,routes:Object.keys(routes).length,gameVersion:data.version}));
