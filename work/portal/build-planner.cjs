'use strict';
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),crypto=require('node:crypto');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站');if(!fs.realpathSync(site).toLowerCase().startsWith('e:\\codex\\'))throw Error('Unsafe planner destination');
const box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(site,'data.js'),'utf8'),box);const wiki=box.window.WIKI_DATA;
const proofs=[];
for(const locale of ['zh-CN','en']){
 const bytes=fs.readFileSync(path.join(root,'work/downloads/planner/'+locale+'.json')),d=JSON.parse(bytes);if(d.build!==wiki.version)throw Error('Planner/game version mismatch');
 const entries=wiki.entries;const entry=(cat,id)=>entries[cat+':'+id];
 const decorate=(e,cat)=>{const row=entry(cat,e.id);e.image=row?.image||wiki.ui.dock_inv;e.route=row?.route||'';};
 const translation=locale==='en'?JSON.parse(fs.readFileSync(path.join(__dirname,'i18n/translations.json'),'utf8')):{};
 const manual=locale==='en'?JSON.parse(fs.readFileSync(path.join(__dirname,'i18n/manual.json'),'utf8')):{};
 const tr=text=>locale==='en'?(manual[text]||require('./i18n/prepare.cjs').dictionary[text]||require('./i18n/reviewed-translations.json')[text]||translation[text]||text):text;
 d.statuses=Object.fromEntries(Object.values(entries).filter(e=>e.cat==='status').map(e=>[e.key,{name:tr(e.name),desc:tr(e.desc),image:e.image,route:e.route,max:e.stackCap||1,group:e.statusGroup}]));
 const mechanics=JSON.parse(fs.readFileSync(path.join(root,'work/logs/planner/engine-metadata.json')));
 for(const [id,cap]of Object.entries(mechanics.statuses))if(d.statuses[id])d.statuses[id].max=cap;
 for(const [id,types]of Object.entries(mechanics.skills))if(d.skills[id])d.skills[id].damageTypes=types;
 d.classes.forEach(c=>{c.image=wiki.classes[c.id].image;c.splash=wiki.classes[c.id].splash;});
 Object.values(d.skills).forEach(e=>decorate(e,'skill'));Object.values(d.supports).forEach(e=>decorate(e,'support'));Object.values(d.talents).forEach(e=>decorate(e,'node'));
 Object.values(d.asc).forEach(e=>{decorate(e,'asc');e.nodes.forEach(n=>decorate(n,'ascnode'));});Object.values(d.boards).forEach(e=>decorate(e,'board'));
 for(const [key,cat]of [['kon','mythic'],['sigils','sigil'],['charms','bless'],['pets','minion'],['gems','gem']])d[key].forEach(e=>decorate(e,cat));
 d.weaponImages=Object.fromEntries(d.ui.wtypes.map(w=>[w,entry('gear',w)?.image||wiki.ui.dock_inv]));
 d.slotImages=Object.fromEntries(Object.keys(d.gear).map(s=>[s,Object.values(entries).find(e=>e.cat==='gear'&&e.slot===s)?.image||wiki.ui.dock_inv]));
 delete d.gear_icons;delete d.weapon_icons;delete d.gt;
 fs.writeFileSync(path.join(site,'planner-data.'+locale+'.json'),JSON.stringify(d));
 proofs.push({baseVersion:'0.53.172',sourceType:'official baseline plus locally verified 0.53.176 native overlay',sourcePckSha256:'af9bd1b735b2895a59c454e155057e3f9e8ae4dbebb57b358e03c1b9d628a758',patchRecord:'work/logs/game-update-20261214b/planner-data-patches.json',locale,url:'https://dungekon.com/data/'+locale+'.json',sha256:crypto.createHash('sha256').update(bytes).digest('hex'),gameVersion:d.build,skills:Object.keys(d.skills).length,talents:Object.keys(d.talents).length,assets:'existing game resource images in local Wiki'});
}
for(const name of ['planner.js','planner-core.js','planner-calculation.js','planner-gallery.js','planner.css'])fs.copyFileSync(path.join(__dirname,name),path.join(site,name));
const page=fs.readFileSync(path.join(site,'tools/enhance/index.html'),'utf8').replace(/data-route="[^"]*"/,'data-route="planner"').replace(/<base href="[^"]*"/,'<base href="../"').replace(/<title>[^<]*<\/title>/,'<title>配装模拟器 · DUNGEKON WIKI</title>').replace(/<meta name="description" content="[^"]*"/,'<meta name="description" content="规划六职业的技能、主副星盘、升华、装备、纹章、宝石、护符与宠物，保存和分享完整配装。"');
fs.mkdirSync(path.join(site,'planner'),{recursive:true});fs.writeFileSync(path.join(site,'planner/index.html'),page);
let js=fs.readFileSync(path.join(site,'site.js'),'utf8');
js=js.replace("['planner-core.js','planner-calculation.js','planner.js']","['planner-core.js','planner-calculation.js','planner-gallery.js','planner.js']").replace("[['配装模拟器','planner']]","[['配装广场','planner']]");
if(!js.includes("planner:['配装'"))js=js.replace("updates:['更新'","planner:['配装','anvil','构筑与装备规划'],updates:['更新'");
if(!js.includes("if(g==='planner')"))js=js.replace('function subNav(g){',"function subNav(g){if(g==='planner')return [['配装模拟器','planner']];");
if(!js.includes("if(route==='planner')return"))js=js.replace('function body(){',"function body(){if(route==='planner')return '<div id=\"buildPlanner\"><div class=\"boot\"><h1>配装模拟器</h1><p>正在载入配装资料…</p></div></div>';");
js=js.replace("['guide','updates','saved','tools','shop','statuses']","['guide','planner','updates','saved','tools','shop','statuses']");
if(!js.includes('function mountBuildPlanner()')){
 js=js.replace('function render(scroll=true){',`let plannerLoad;function mountBuildPlanner(){const host=document.getElementById('buildPlanner');if(!host)return;plannerLoad||=(async()=>{const root=new URL(document.documentElement.lang==='en'?'../':'./',base),v=D.updates[0].siteVersion;const css=document.createElement('link');css.rel='stylesheet';css.href=new URL('planner.css?v='+v,root);document.head.append(css);for(const file of ['planner-core.js','planner-calculation.js','planner-gallery.js','planner.js'])await new Promise((resolve,reject)=>{const s=document.createElement('script');s.src=new URL(file+'?v='+v,root);s.onload=resolve;s.onerror=reject;document.head.append(s);});})();plannerLoad.then(()=>{if(host.isConnected)window.BuildPlanner.mount(host);}).catch(()=>{plannerLoad=null;if(host.isConnected)host.textContent='配装器载入失败，请刷新重试。';});}
function render(scroll=true){`);
 js=js.replace('updateCatalog();updateTool();','mountBuildPlanner();updateCatalog();updateTool();');
}
fs.writeFileSync(path.join(site,'site.js'),js);
if(fs.existsSync(path.join(site,'sitemap.xml'))){let html=fs.readFileSync(path.join(site,'sitemap.xml'),'utf8');if(!html.includes('/planner/'))fs.writeFileSync(path.join(site,'sitemap.xml'),html.replace('</urlset>','<url><loc>https://dungekon.baizhigame.cn/planner/</loc></url><url><loc>https://dungekon.baizhigame.cn/en/planner/</loc></url></urlset>'));}
fs.writeFileSync(path.join(root,'work/logs/planner/data-provenance.json'),JSON.stringify({date:'2026-12-14',sources:proofs,formulaFiles:['outputs/recovered/core/items.gd','outputs/recovered/core/defs.gd'],formulaScope:'Tier affix value ranges and 5% per enhancement level; not total hero damage'},null,2));
console.log('Planner built: '+JSON.stringify(proofs.map(({locale,skills,talents})=>({locale,skills,talents}))));
