'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs/攻略站');
if(!fs.realpathSync(out).replaceAll('\\','/').toLowerCase().startsWith('e:/codex/'))throw Error('Unsafe output');
const box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),box);const D=box.window.WIKI_DATA;
D.guides.assassin=require('./assassin-guide.cjs')(D);D.updates=require('./updates.json');D.updated=D.updates[0].date;
const guide=D.guides.assassin,refs=[];function walk(x){if(Array.isArray(x))x.forEach(walk);else if(x&&typeof x==='object')Object.values(x).forEach(walk);else if(typeof x==='string'&&/^(skill|support|asc|ascnode|node|board|stat|sigil|material|minion|bless|life|gem|enemy):[^ ]+$/.test(x))refs.push(x);}walk(guide);
const missing=[...new Set(refs.filter(x=>!D.entries[x]))];if(missing.length)throw Error('Unresolved assassin references '+missing.join(', '));
fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(D)+';\n');
let js=fs.readFileSync(path.join(out,'site.js'),'utf8').replace(/\/\* Assassin field guide \*\/[\s\S]*?\/\* End assassin field guide \*\/\s*/,'');
if(!js.includes("if(cls==='assassin')return assassinGuidePage(pkey);"))js=js.replace('function guidePage(cls,pkey){',"function guidePage(cls,pkey){if(cls==='assassin')return assassinGuidePage(pkey);");
const renderer=fs.readFileSync(path.join(__dirname,'elementalist-ui.fragment.js'),'utf8').replaceAll('元素师 · 元素使','连击 · 终结 · 隐匿').replaceAll('elementalist','assassin').replaceAll('Elementalist','Assassin').replaceAll('ELEMENTALIST','ASSASSIN').replaceAll('元素使','刺客');
js=js.replace('function guidePage(cls,pkey){',renderer+'\nfunction guidePage(cls,pkey){');
js=js.replaceAll("+guideCard('assassin')",'').replaceAll("guideCard('elementalist')","guideCard('elementalist')+guideCard('assassin')");
js=js.replace("elementalist:'ELEMENTALIST'}","elementalist:'ELEMENTALIST',assassin:'ASSASSIN'}");
js=js.replace("cls==='elementalist'?'0 → 70 · 血月备战'","(cls==='elementalist'||cls==='assassin')?'0 → 70 · 血月备战'");
js=js.replaceAll("['刺客开荒','guide/assassin'],",'').replace("['元素使开荒','guide/elementalist'],","['元素使开荒','guide/elementalist'],['刺客开荒','guide/assassin'],");
fs.writeFileSync(path.join(out,'site.js'),js);
// Feature styles are assembled together at the end; never truncate unrelated CSS.
const esc=x=>String(x).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const routesPath=path.join(__dirname,'routes.json'),routes=JSON.parse(fs.readFileSync(routesPath));
for(const [route,i]of [['guide/assassin',0],...guide.phases.map((_,i)=>['guide/assassin/'+i,i])]){const p=guide.phases[i],dir=path.join(out,route);fs.mkdirSync(dir,{recursive:true});const base='../'.repeat(route.split('/').length);fs.writeFileSync(path.join(dir,'index.html'),'<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><base href="'+base+'"><title>刺客 '+esc(p.range)+' · DUNGEKON WIKI</title><meta name="description" content="'+esc(p.verdict)+'"><link rel="stylesheet" href="site.css"><link rel="icon" href="'+D.ui.key+'"><script defer src="data.js"></script><script defer src="site.js"></script></head><body data-route="'+route+'"><div id="site"><main class="boot"><h1>刺客开荒指南</h1><h2>'+esc(p.range+' '+p.title)+'</h2><p>'+esc(p.verdict)+'</p><ol>'+p.actions.map(a=>'<li>'+esc(a.text)+'</li>').join('')+'</ol></main></div><div id="overlay"></div><div id="toast" role="status"></div></body></html>');routes[route]={title:'刺客 '+p.range,desc:p.verdict};}
fs.writeFileSync(routesPath,JSON.stringify(routes,null,2));console.log('Assassin guide: 8 stages, '+refs.length+' references, website '+D.updates[0].siteVersion);

// Preserve every active feature style when this update runs independently.
require('./assemble-styles.cjs')();
