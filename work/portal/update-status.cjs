'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');const root=path.resolve(__dirname,'../..'),out=path.join(root,'outputs/攻略站'),box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),box);const D=box.window.WIKI_DATA;
let js=fs.readFileSync(path.join(out,'site.js'),'utf8').replace(/\/\* Status atlas · player-facing UI \*\/[\s\S]*?\/\* End status atlas \*\/\s*/,'');
function once(from,to){if(js.includes(to))return;if(!js.includes(from))throw Error('Missing status anchor '+from);js=js.replace(from,to);}
once("function body(){","function body(){if(route==='statuses')return statusAtlas();");
once("function subNav(g){","function subNav(g){if(g==='enemies')return [['状态效果图鉴','statuses'],['条件增伤说明','guide/systems/conditions'],...Object.entries(D.cats).filter(([k,c])=>c.group===g).map(([k,c])=>[c.name,g+'/'+k])];");
once("if(g==='guide')return [[","if(g==='guide')return [['状态效果图鉴','statuses'],['条件增伤说明','guide/systems/conditions'],[");
once("'guide','updates','saved','tools','shop'","'guide','updates','saved','tools','shop','statuses'");
once('updateAffixes();updateAcquisition();','updateAffixes();updateAcquisition();updateStatusAtlas();');
const statusSearchRecord="searchRecords.push({id:'page:statuses',key:'statuses',cat:'article',name:'状态效果图鉴',desc:'减速 冰冷 触发 来源 符文 纹章 增益 健康 受伤',route:'statuses',image:D.ui.dock_bestiary});";
js=js.replaceAll(statusSearchRecord,'').replace('const byCat=c=>',statusSearchRecord+'const byCat=c=>');
once("[['tools/affixes','anvil','装备词缀'","[['statuses','dock_bestiary','状态与触发','异常、增益、条件与施加来源'],['tools/affixes','anvil','装备词缀'");
js=js.replace('window.wiki={go,route,data:D,filter,render};',fs.readFileSync(path.join(__dirname,'status-ui.fragment.js'),'utf8')+'\nwindow.wiki={go,route,data:D,filter,render};');new vm.Script(js);fs.writeFileSync(path.join(out,'site.js'),js);
// Feature styles are assembled together at the end; never truncate unrelated CSS.
const f=path.join(out,'statuses/index.html');fs.mkdirSync(path.dirname(f),{recursive:true});const template=fs.readFileSync(path.join(out,'tools/affixes/index.html'),'utf8').replace('<base href="../../">','<base href="../">').replaceAll('装等与词缀查询','状态效果图鉴').replaceAll('按数值装等、职业、部位、品质、档位和强化查看单条属性范围。','查询异常、增益、持续、层数、触发来源、消耗与条件收益。').replace('data-route="tools/affixes"','data-route="statuses"');fs.writeFileSync(f,template);
const routeFile=path.join(__dirname,'routes.json'),routes=JSON.parse(fs.readFileSync(routeFile));routes.statuses={title:'状态效果图鉴',desc:'状态效果、触发来源、条件、持续、层数及搭配收益。'};fs.writeFileSync(routeFile,JSON.stringify(routes,null,2));
console.log(JSON.stringify({statusEntries:Object.values(D.entries).filter(e=>e.cat==='status').length,statusLinks:D.statusLinks.length,siteVersion:D.updates[0].siteVersion,gameVersion:D.version}));

// Preserve every active feature style when this update runs independently.
require('./assemble-styles.cjs')();
