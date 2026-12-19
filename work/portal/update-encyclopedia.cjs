'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs/攻略站');
if(!root.replaceAll(String.fromCharCode(92),'/').toLowerCase().startsWith('e:/codex/'))throw Error('Unsafe destination');
const box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),box);
const D=require('./encyclopedia-data.cjs')(box.window.WIKI_DATA,require('../attributes/parsed-tables.json'),root);
D.updates=require('./updates.json');D.updated=D.updates[0].date;
fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(D)+';\n');
let js=fs.readFileSync(path.join(out,'site.js'),'utf8');
js=js.replace(/\/\* Encyclopedia expansion · player-facing UI \*\/[\s\S]*?\/\* End encyclopedia expansion \*\/\s*/,'');
function once(from,to){if(js.includes(to))return;if(!js.includes(from))throw Error('Patch anchor missing: '+from.slice(0,80));js=js.replace(from,to);}
// Keep existing layouts and routing; replace the unqualified class-wide recommendations.
if(js.includes('function related(e){'))js=js.replace(/function related\(e\)\{[\s\S]*?(?=function (?:legacyDetail|detail)\(e\)\{)/,'function related(e){return preciseRelated(e);}\n');
once('function detail(e){','function legacyDetail(e){');
once('let c=D.cats[e.cat],rel=related(e);','let c=D.cats[e.cat],rel=(D.relations||[]).some(r=>r.from===e.id||r.to===e.id)?[]:related(e);');
once('function zonePage(key,stageKey){','function legacyZone(key,stageKey){');
js=js.replace("&&!(g==='enemies'&&k==='stat')",'');
once("if(g==='tools')return [[", "if(g==='tools')return [['装等与词缀','tools/affixes'],['材料获取','tools/acquisition'],['属性词典','enemies/stat'],[");
if(!js.includes("['常见问题','guide/faq']"))once("if(g==='guide')return [[", "if(g==='guide')return [['常见问题','guide/faq'],[");
if(!js.includes("if(route==='tools/affixes')return affixPage();"))once("function body(){let seg=route.split('/');", "function body(){if(route==='tools/affixes')return affixPage();if(route==='tools/acquisition')return acquisitionPage();if(route==='guide/faq')return faqPage();if(route==='tools')return expansionTools()+toolPage('enhance');let seg=route.split('/');");
once('updateCatalog();updateTool();updateCombatCalculator();','updateCatalog();updateTool();updateCombatCalculator();updateAffixes();updateAcquisition();');
once('<div class="home-columns">',"'+expansionTools()+'<div class=\"home-columns\">");
const search="searchRecords.push(...[['tools/affixes','装等与词缀查询','词缀 装备 数值装等 强化 范围'],['tools/acquisition','材料获取与用途','掉落 概率 地图 材料 来源'],['guide/faq','常见问题','武器 钥匙 药水 血月 问题']].map(([route,name,desc])=>({id:'tool:'+route,key:route,cat:'article',name,desc,route,image:D.ui.anvil})));";
js=js.replaceAll(search,'').replace('const byCat=c=>',search+'const byCat=c=>');
const fragment=fs.readFileSync(path.join(__dirname,'encyclopedia-ui.fragment.js'),'utf8').replace('/* End encyclopedia expansion */',"function detail(e){return advancedDetail(e);}\nfunction zonePage(key,stageKey){return advancedZone(key,stageKey);}\n/* End encyclopedia expansion */");
js=js.replace('window.wiki={go,route,data:D,filter,render};',fragment+'\nwindow.wiki={go,route,data:D,filter,render};');
js=require('./catalog-availability.cjs')(js);
js=js.replace(/\/\* Damage scaling · player-facing UI \*\/[\s\S]*?\/\* End damage scaling \*\/\s*/,'');
js=js.replace('window.wiki={go,route,data:D,filter,render};',fs.readFileSync(path.join(__dirname,'damage-ui.fragment.js'),'utf8')+'\nwindow.wiki={go,route,data:D,filter,render};');
if(!js.includes("damagePanel(c)+panel('升华路线'"))js=js.replace("+panel('升华路线'","+damagePanel(c)+panel('升华路线'");
new vm.Script(js);fs.writeFileSync(path.join(out,'site.js'),js);
// Feature styles are assembled together at the end; never truncate unrelated CSS.
const routesPath=path.join(__dirname,'routes.json'),routes=JSON.parse(fs.readFileSync(routesPath));
for(const [route,title,desc]of [['tools/affixes','装等与词缀查询','按数值装等、职业、部位、品质、档位和强化查看单条属性范围。'],['tools/acquisition','材料获取与用途','每只敌人的材料掉落概率、消耗配方与符合等级的地图。'],['guide/faq','常见问题','换武器、钥匙、药水与血月准备的直接解答。']]){
 const dir=path.join(out,route);fs.mkdirSync(dir,{recursive:true});const base='../'.repeat(route.split('/').length);
 fs.writeFileSync(path.join(dir,'index.html'),'<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><base href="'+base+'"><title>'+title+' · DUNGEKON WIKI</title><meta name="description" content="'+desc+'"><link rel="stylesheet" href="site.css"><link rel="icon" href="'+D.ui.key+'"><script defer src="data.js"></script><script defer src="site.js"></script></head><body data-route="'+route+'"><div id="site"><main class="boot"><h1>'+title+'</h1><p>'+desc+'</p></main></div><div id="overlay"></div><div id="toast" role="status"></div></body></html>');routes[route]={title,desc};
}
// Correct direct-entry HTML titles and descriptions alongside the rendered detail names.
for(const e of Object.values(D.entries).filter(e=>e.cat==='ability')){const file=path.join(out,e.route,'index.html');let html=fs.readFileSync(file,'utf8');html=html.replace(/<title>[\s\S]*?<\/title>/,'<title>'+e.name+' · DUNGEKON WIKI</title>').replace(/<h1>[\s\S]*?<\/h1>/,'<h1>'+e.name+'</h1>');fs.writeFileSync(file,html);}
fs.writeFileSync(routesPath,JSON.stringify(routes,null,2));
fs.writeFileSync(path.join(root,'work/logs/encyclopedia-build.json'),JSON.stringify({date:'2026-12-11',siteVersion:D.updates[0].siteVersion,gameVersion:D.version,...D.expansion},null,2));
console.log('Encyclopedia expansion: '+D.relations.length+' typed relationships, '+D.stages.length+' stage reward profiles');

// Preserve every active feature style when this update runs independently.
require('./assemble-styles.cjs')();
