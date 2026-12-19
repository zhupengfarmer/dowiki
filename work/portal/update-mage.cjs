'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs/攻略站');
if(!fs.realpathSync(out).toLowerCase().startsWith('e:'))throw Error('Unexpected destination');
const b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),b);const D=b.window.WIKI_DATA;
D.guides.mage=require('./mage-guide.cjs')(D);D.updates=require('./updates.json');D.updated=D.updates[0].date;
D.classes.mage.passive='基本技积攒法力，强技消耗法力，绝技提供范围输出或防护。升华按法术、投射物及状态等实际条件触发；召唤技能需单独核对标签。';
const refs=[];function walk(x){if(Array.isArray(x))x.forEach(walk);else if(x&&typeof x==='object')Object.values(x).forEach(walk);else if(typeof x==='string'&&/^(skill|support|asc|ascnode|node|board|stat|sigil|material|minion|bless|life|gem|enemy):[^ ]+$/.test(x))refs.push(x);}walk(D.guides.mage);
const missing=[...new Set(refs.filter(x=>!D.entries[x]))];if(missing.length)throw Error('Missing Mage references '+missing.join(', '));
fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(D)+';'+String.fromCharCode(10));
let js=fs.readFileSync(path.join(out,'site.js'),'utf8').replace(/\/\* Mage field guide \*\/[\s\S]*?\/\* End mage field guide \*\/\s*/,'');
if(!js.includes("if(cls==='mage')return mageGuidePage(pkey);"))js=js.replace('function guidePage(cls,pkey){',"function guidePage(cls,pkey){if(cls==='mage')return mageGuidePage(pkey);");
let renderer=fs.readFileSync(path.join(__dirname,'elementalist-ui.fragment.js'),'utf8').replaceAll('元素师 · 元素使','法力 · 燃烧 · 召唤').replaceAll('elementalist','mage').replaceAll('Elementalist','Mage').replaceAll('ELEMENTALIST','MAGE').replaceAll('元素使','法师');
js=js.replace('function guidePage(cls,pkey){',renderer+String.fromCharCode(10)+'function guidePage(cls,pkey){');
js=js.replaceAll("+guideCard('mage')",'').replaceAll("guideCard('assassin')","guideCard('assassin')+guideCard('mage')");
if(!js.includes("mage:'MAGE'"))js=js.replace("assassin:'ASSASSIN'","assassin:'ASSASSIN',mage:'MAGE'");
js=js.replace("(cls==='elementalist'||cls==='assassin')?","(cls==='elementalist'||cls==='assassin'||cls==='mage')?");
js=js.replaceAll("['法师开荒','guide/mage'],",'').replace("['刺客开荒','guide/assassin'],","['刺客开荒','guide/assassin'],['法师开荒','guide/mage'],");
fs.writeFileSync(path.join(out,'site.js'),js);
// Feature styles are assembled together at the end; never truncate unrelated CSS.
const esc=x=>String(x).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const routesFile=path.join(__dirname,'routes.json'),routes=JSON.parse(fs.readFileSync(routesFile));
for(const [route,i]of [['guide/mage',0],...D.guides.mage.phases.map((_,i)=>['guide/mage/'+i,i])]){const p=D.guides.mage.phases[i],dir=path.join(out,route);fs.mkdirSync(dir,{recursive:true});const base='../'.repeat(route.split('/').length);fs.writeFileSync(path.join(dir,'index.html'),'<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><base href="'+base+'"><title>法师 '+esc(p.range)+' · DUNGEKON WIKI</title><meta name="description" content="'+esc(p.verdict)+'"><link rel="stylesheet" href="site.css"><link rel="icon" href="'+D.ui.key+'"><script defer src="data.js"></script><script defer src="site.js"></script></head><body data-route="'+route+'"><div id="site"><main class="boot"><h1>法师开荒指南</h1><h2>'+esc(p.range+' '+p.title)+'</h2><p>'+esc(p.verdict)+'</p><ol>'+p.actions.map(a=>'<li>'+esc(a.text)+'</li>').join('')+'</ol></main></div><div id="overlay"></div><div id="toast" role="status"></div></body></html>');routes[route]={title:'法师 '+p.range,desc:p.verdict};}
fs.writeFileSync(routesFile,JSON.stringify(routes,null,2));
console.log('Mage guide: 8 stages, '+refs.length+' references, website '+D.updates[0].siteVersion);

// Preserve every active feature style when this update runs independently.
require('./assemble-styles.cjs')();
