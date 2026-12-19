'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs/攻略站');
if(!fs.realpathSync(out).toLowerCase().startsWith('e:'))throw Error('Unexpected destination');
const b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),b);const D=b.window.WIKI_DATA;
D.guides.ranger=require('./ranger-guide.cjs')(D);D.updates=require('./updates.json');D.updated=D.updates[0].date;
D.classes.ranger.passive='使用弓积累资源，强技消耗资源。标记、毒素与召唤分别通过实际技能和升华构筑；弩车是单次召唤强技，不触发投射物专属效果。';
const refs=[];function walk(x){if(Array.isArray(x))x.forEach(walk);else if(x&&typeof x==='object')Object.values(x).forEach(walk);else if(typeof x==='string'&&/^(skill|support|asc|ascnode|node|board|stat|sigil|material|minion|bless|life|gem|enemy):[^ ]+$/.test(x))refs.push(x);}walk(D.guides.ranger);
const missing=[...new Set(refs.filter(x=>!D.entries[x]))];if(missing.length)throw Error('Missing Ranger references '+missing.join(', '));
fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(D)+';'+String.fromCharCode(10));
let js=fs.readFileSync(path.join(out,'site.js'),'utf8').replace(/\/\* Ranger field guide \*\/[\s\S]*?\/\* End ranger field guide \*\/\s*/,'');
if(!js.includes("if(cls==='ranger')return rangerGuidePage(pkey);"))js=js.replace('function guidePage(cls,pkey){',"function guidePage(cls,pkey){if(cls==='ranger')return rangerGuidePage(pkey);");
let renderer=fs.readFileSync(path.join(__dirname,'elementalist-ui.fragment.js'),'utf8').replaceAll('元素师 · 元素使','弓箭 · 标记 · 猎场').replaceAll('elementalist','ranger').replaceAll('Elementalist','Ranger').replaceAll('ELEMENTALIST','RANGER').replaceAll('元素使','游侠');
renderer=renderer.replaceAll("'<b>尚未开放</b>'","'<b>'+(s.level>=[0,15,30,50][i]?'本阶段未投入':'尚未开放')+'</b>'");
renderer=renderer.replace('function rangerGuidePage(',fs.readFileSync(path.join(__dirname,'ranger-stars.fragment.js'),'utf8')+'\nfunction rangerGuidePage(').replace(' return crumbs(',' const defensive=rangerDefensiveStars(s);\n return crumbs(');
const starBoundary="+'</details>')+'</section><section id=\"gear\">'";
if(!renderer.includes(starBoundary))throw Error('Ranger star renderer boundary changed');
renderer=renderer.replace(starBoundary,"+'</details>')+defensive+'</section><section id=\"gear\">'");
js=js.replace('function guidePage(cls,pkey){',renderer+String.fromCharCode(10)+'function guidePage(cls,pkey){');
js=js.replaceAll("+guideCard('ranger')",'').replaceAll("guideCard('mage')","guideCard('mage')+guideCard('ranger')");
if(!js.includes("ranger:'RANGER'"))js=js.replace("mage:'MAGE'","mage:'MAGE',ranger:'RANGER'");
js=js.replace("(cls==='elementalist'||cls==='assassin'||cls==='mage')?","(cls==='elementalist'||cls==='assassin'||cls==='mage'||cls==='ranger')?");
js=js.replaceAll("['游侠开荒','guide/ranger'],",'').replace("['法师开荒','guide/mage'],","['法师开荒','guide/mage'],['游侠开荒','guide/ranger'],");
fs.writeFileSync(path.join(out,'site.js'),js);
// Feature styles are assembled together at the end; never truncate unrelated CSS.
const esc=x=>String(x).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const routesFile=path.join(__dirname,'routes.json'),routes=JSON.parse(fs.readFileSync(routesFile));
for(const [route,i]of [['guide/ranger',0],...D.guides.ranger.phases.map((_,i)=>['guide/ranger/'+i,i])]){const p=D.guides.ranger.phases[i],dir=path.join(out,route);fs.mkdirSync(dir,{recursive:true});const base='../'.repeat(route.split('/').length);fs.writeFileSync(path.join(dir,'index.html'),'<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><base href="'+base+'"><title>游侠 '+esc(p.range)+' · DUNGEKON WIKI</title><meta name="description" content="'+esc(p.verdict)+'"><link rel="stylesheet" href="site.css"><link rel="icon" href="'+D.ui.key+'"><script defer src="data.js"></script><script defer src="site.js"></script></head><body data-route="'+route+'"><div id="site"><main class="boot"><h1>游侠开荒指南</h1><h2>'+esc(p.range+' '+p.title)+'</h2><p>'+esc(p.verdict)+'</p><ol>'+p.actions.map(a=>'<li>'+esc(a.text)+'</li>').join('')+'</ol></main></div><div id="overlay"></div><div id="toast" role="status"></div></body></html>');routes[route]={title:'游侠 '+p.range,desc:p.verdict};}
fs.writeFileSync(routesFile,JSON.stringify(routes,null,2));
console.log('Ranger guide: 8 stages, '+refs.length+' references, website '+D.updates[0].siteVersion);

// Preserve every active feature style when this update runs independently.
require('./assemble-styles.cjs')();
