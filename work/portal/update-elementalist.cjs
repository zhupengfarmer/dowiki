'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs/攻略站');
if(!fs.realpathSync(out).split(path.sep).join('/').toLowerCase().startsWith('e:/codex/'))throw Error('Unsafe output');
const box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),box);const D=box.window.WIKI_DATA;
D.guides.elementalist=require('./elementalist-guide.cjs')(D);D.updates=require('./updates.json');D.updated=D.updates[0].date;
const guide=D.guides.elementalist,entryIds=new Set(Object.keys(D.entries)),refs=[];
function walk(x){if(Array.isArray(x))x.forEach(walk);else if(x&&typeof x==='object')Object.values(x).forEach(walk);else if(typeof x==='string'&&/^(skill|support|asc|ascnode|node|board|stat|sigil|material|minion|bless|life|gem|enemy):[^ ]+$/.test(x))refs.push(x);}
walk(guide);const missing=[...new Set(refs.filter(x=>!entryIds.has(x)))];if(missing.length)throw Error('Unresolved guide icons '+missing.join(', '));
fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(D)+';\n');
let js=fs.readFileSync(path.join(out,'site.js'),'utf8');
js=js.replace(/\/\* Elementalist field guide \*\/[\s\S]*?\/\* End elementalist field guide \*\/\s*/,'');
if(!js.includes("if(cls==='elementalist')return elementalistGuidePage(pkey);"))js=js.replace('function guidePage(cls,pkey){',"function guidePage(cls,pkey){if(cls==='elementalist')return elementalistGuidePage(pkey);");
js=js.replace('function guidePage(cls,pkey){',fs.readFileSync(path.join(__dirname,'elementalist-ui.fragment.js'),'utf8')+'\nfunction guidePage(cls,pkey){');
js=js.replaceAll("guideCard('monk')+guideCard('knight')+guideCard('elementalist')","guideCard('monk')+guideCard('knight')").replaceAll("guideCard('monk')+guideCard('knight')","guideCard('monk')+guideCard('knight')+guideCard('elementalist')");
js=js.replace("(cls==='monk'?'MONK':'KNIGHT')","({monk:'MONK',knight:'KNIGHT',elementalist:'ELEMENTALIST'}[cls])");
js=js.replace("['元素使开荒','guide/elementalist'],",'').replace("['骑士开荒','guide/knight'],","['骑士开荒','guide/knight'],['元素使开荒','guide/elementalist'],");
js=js.replace("desc:g.title+' '+g.summary,route:","desc:g.title+' '+g.summary+(id==='elementalist'?' 元素师 元素使':''),route:");
js=js.replace('<span class="guide-card-foot">0 → 70 → 血月 <b>',"<span class=\"guide-card-foot\">'+(cls==='elementalist'?'0 → 70 · 血月备战':'0 → 70 → 血月')+' <b>");
fs.writeFileSync(path.join(out,'site.js'),js);
// Feature styles are assembled together at the end; never truncate unrelated CSS.
const esc=x=>String(x).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
for(const [route,i] of [['guide/elementalist',0],...guide.phases.map((_,i)=>['guide/elementalist/'+i,i])]){const p=guide.phases[i],dir=path.join(out,route);fs.mkdirSync(dir,{recursive:true});const base='../'.repeat(route.split('/').length);fs.writeFileSync(path.join(dir,'index.html'),'<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><base href="'+base+'"><title>元素使 '+esc(p.range)+' · DUNGEKON WIKI</title><meta name="description" content="'+esc(p.verdict)+'"><link rel="stylesheet" href="site.css"><link rel="icon" href="'+D.ui.key+'"><script defer src="data.js"></script><script defer src="site.js"></script></head><body data-route="'+route+'"><div id="site"><main class="boot"><h1>元素使开荒指南</h1><h2>'+esc(p.range+' '+p.title)+'</h2><p>'+esc(p.verdict)+'</p><ol>'+p.actions.map(a=>'<li>'+esc(a.text)+'</li>').join('')+'</ol></main></div><div id="overlay"></div><div id="toast" role="status"></div></body></html>');}
const routesPath=path.join(__dirname,'routes.json');if(fs.existsSync(routesPath)){const routes=JSON.parse(fs.readFileSync(routesPath));for(const [route,i]of [['guide/elementalist',0],...guide.phases.map((_,i)=>['guide/elementalist/'+i,i])])routes[route]={title:'元素使 '+guide.phases[i].range,desc:guide.phases[i].verdict};fs.writeFileSync(routesPath,JSON.stringify(routes,null,2));}
console.log('Elementalist guide: 8 stages, '+refs.length+' icon references, website '+D.updates[0].siteVersion);

// Preserve every active feature style when this update runs independently.
require('./assemble-styles.cjs')();
