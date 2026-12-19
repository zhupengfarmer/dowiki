'use strict';
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs/攻略站');
if(!root.toLowerCase().startsWith('e:\\codex\\'))throw Error('Unsafe output path');
const read=f=>fs.readFileSync(path.join(out,f),'utf8'),box={window:{}};vm.runInNewContext(read('data.js'),box);const D=box.window.WIKI_DATA;
if(!D||!D.entries||!D.updates?.[0]?.siteVersion)throw Error('Full website data.js is required before splitting');
const hash=id=>[...id].reduce((n,c)=>(n+c.charCodeAt(0))%16,0).toString(16);
const buckets=Object.fromEntries(Array.from({length:16},(_,i)=>[i.toString(16),{details:{},relationsByEntry:{},statusLinksByEntry:{}}]));
const addIndex=(index,id,row)=>{(index[id]||(index[id]=[])).push(row)};
for(const [id,e]of Object.entries(D.entries)){
 const shard=hash(id),detail={};for(const k of ['damageScaling','monsterData','growth'])if(e[k]!==undefined){detail[k]=e[k];delete e[k];}
 if(Object.keys(detail).length)buckets[shard].details[id]=detail;
}
for(const r of D.relations||[]){const a=hash(r.from),b=hash(r.to);addIndex(buckets[a].relationsByEntry,r.from,r);if(r.to!==r.from&&a!==b)addIndex(buckets[b].relationsByEntry,r.to,r);else if(r.to!==r.from)addIndex(buckets[a].relationsByEntry,r.to,r);}
for(const r of D.statusLinks||[]){for(const id of new Set([r.status,r.source]))addIndex(buckets[hash(id)].statusLinksByEntry,id,r);}
const chunks={};
for(const [key,value]of Object.entries(buckets))if(Object.keys(value.details).length||Object.keys(value.relationsByEntry).length||Object.keys(value.statusLinksByEntry).length)chunks['entry-'+key]=value;
const definitions={
 mechanics:{effectGraph:D.effectGraph},
 statuses:{statusSources:D.statusSources,statusLinks:D.statusLinks,statusGroups:D.statusGroups,statusGuide:D.statusGuide,conditions:D.conditions},
 world:{stages:D.stages,monsterAtlas:D.monsterAtlas},
 endgame:{endgame:D.endgame},
 guides:{guides:D.guides,plans:D.plans},
 acquisition:{acquisition:D.acquisition}
};
for(const k of ['relations','effectGraph','statusSources','statusLinks','statusGroups','statusGuide','conditions','stages','monsterAtlas','endgame','guides','plans','acquisition'])delete D[k];
D.guides=Object.fromEntries(Object.entries(definitions.guides.guides||{}).map(([id,g])=>[id,{name:g.name,title:g.title,summary:g.summary,phases:[null,null,{skills:g.phases?.[2]?.skills||[]}]}]));
for(const [name,data]of Object.entries(definitions))if(data&&Object.values(data).some(v=>v!==undefined))chunks[name]=data;
for(const [name,data]of Object.entries(chunks))fs.writeFileSync(path.join(out,'data-'+name+'.js'),'window.WIKI_CHUNKS=window.WIKI_CHUNKS||{};window.WIKI_CHUNKS['+JSON.stringify(name)+']='+JSON.stringify(data)+';\n');
const loader=`window.WIKI_DATA=${JSON.stringify(D)};
window.WIKI_CHUNKS=window.WIKI_CHUNKS||{};
(function(){const loaded=new Map(),version=${JSON.stringify(D.updates[0].siteVersion)};
function load(name){if(loaded.has(name))return loaded.get(name);const p=new Promise((resolve,reject)=>{const s=document.createElement('script');s.src=new URL('data-'+name+'.js?v='+version,document.baseURI).href;s.onload=()=>window.WIKI_CHUNKS[name]?resolve():reject(Error('Missing data chunk '+name));s.onerror=()=>reject(Error('Could not load data chunk '+name));document.head.appendChild(s)});loaded.set(name,p);return p}
window.ensureWikiData=async function(route){const d=window.WIKI_DATA,e=Object.values(d.entries).find(x=>x.route===route),need=[];if(route==='world'||route.startsWith('world/'))need.push('world');if(['world/uber','world/endless','guide/systems/zenith','classes/paragon'].includes(route))need.push('endgame');if(route==='guide'||['monk','knight','elementalist','assassin','mage','ranger'].some(c=>route==='guide/'+c||route.startsWith('guide/'+c+'/')))need.push('guides');if(route==='statuses'||route==='enemies/status'||route==='guide/systems/conditions'||e&&(e.cat==='status'||e.cat==='stat'))need.push('statuses');if(route==='tools/acquisition')need.push('acquisition','world');if(e){need.push('mechanics','acquisition');if(e.cat==='enemy'||e.cat==='material'||e.cat==='ability')need.push('world');const shard='entry-'+window.wikiDataShard(e.id);if(window.WIKI_CHUNK_NAMES.includes(shard))need.push(shard)}await Promise.all([...new Set(need)].map(load));for(const name of need)if(!name.startsWith('entry-'))Object.assign(d,window.WIKI_CHUNKS[name]||{});if(e){const c=window.WIKI_CHUNKS['entry-'+window.wikiDataShard(e.id)]||{};Object.assign(e,c.details?.[e.id]||{});d.relations=c.relationsByEntry?.[e.id]||[];if(!d.statusSources)d.statusLinks=c.statusLinksByEntry?.[e.id]||[]} };
})();`;
// Share the same deterministic bucket assignment with the route loader.
const prefix=`window.WIKI_CHUNK_NAMES=${JSON.stringify(Object.keys(chunks))};window.wikiDataShard=function(id){let n=0;for(const c of id)n=(n+c.charCodeAt(0))%16;return n.toString(16)};\n`;
fs.writeFileSync(path.join(out,'data.js'),prefix+loader);
const expansionCss=`\n/* Homepage expansion references: align each destination as a compact desktop card. */\n.expansion-links{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:12px;margin:22px 0 30px}\n.expansion-link{display:flex;align-items:center;gap:15px;min-width:0;min-height:94px;padding:15px 17px;border:1px solid #586b50;border-radius:4px;background:radial-gradient(ellipse at top left,#9a985122,transparent 66%),linear-gradient(125deg,#26362c,#1a2727);box-shadow:inset 0 1px 0 #d8cf9d0a;transition:transform .18s,border-color .18s,background .18s}\n.expansion-link:hover{transform:translateY(-2px);border-color:#b89d63;background:radial-gradient(ellipse at top left,#b3a4522b,transparent 66%),linear-gradient(125deg,#303e30,#1d2d2a)}\n.expansion-link>img{flex:0 0 50px;width:50px;height:50px;object-fit:contain;filter:drop-shadow(0 3px 6px #0008)}\n.expansion-link>span{display:flex;flex:1;flex-direction:column;gap:4px;min-width:0}\n.expansion-link b{font-size:16px;line-height:1.45;font-weight:600;color:#e2d7b8}\n.expansion-link small{font-size:13px;line-height:1.5;color:#aebba7;overflow-wrap:anywhere}\n.expansion-link>em{flex:0 0 auto;color:#c5aa6b;font-size:17px}\n@media(min-width:1100px) and (max-width:1350px){.expansion-links{gap:9px}.expansion-link{gap:11px;padding:13px;min-height:88px}.expansion-link>img{flex-basis:44px;width:44px;height:44px}.expansion-link b{font-size:15px}.expansion-link small{font-size:12px}}\n`;
let css=read('site.css');if(!css.includes('.expansion-links{')){fs.appendFileSync(path.join(out,'site.css'),expansionCss);}
let js=read('site.js');
if(js.startsWith("(()=>{'use strict';"))js=js.replace("(()=>{'use strict';","(async()=>{'use strict';\nawait window.ensureWikiData(document.body.dataset.route||'');");
else if(!js.startsWith("(async()=>{'use strict';\nawait window.ensureWikiData("))throw Error('Unexpected site.js bootstrap');
js=js.replace('function render(scroll=true){','function render(scroll=true){');
js=js.replace('updateMonsterPanel();updateEndgameLayer();updateEndgameLayer();updateEndgameLayer();','updateMonsterPanel();updateEndgameLayer();');
const oldGo="function go(r,push=true){route=r.replace(/^\\/+|\\/+$/g,'');filter={q:'',cls:'',slot:'',rar:'',kind:'',page:1};closeOverlay();if(push&&base.protocol==='file:'){location.href=url(route);return;}if(push)history.pushState({route},'',url(route));render();}";
const newGo="async function go(r,push=true){const target=r.replace(/^\\/+|\\/+$/g,'');route=target;filter={q:'',cls:'',slot:'',rar:'',kind:'',page:1};closeOverlay();if(push&&base.protocol==='file:'){location.href=url(target);return;}if(push)history.pushState({route:target},'',url(target));try{await window.ensureWikiData(target);if(route===target)render();}catch(e){if(route===target){$('#site').innerHTML='<main class=\\\"boot\\\"><h1>资料载入失败</h1><p>请检查网络后刷新页面重试。</p></main>';console.error(e);}}}";
if(!js.includes(newGo))js=js.replace(oldGo,newGo);
js=js.replace(/\}\)\(\);\s*$/,'})();\n');
fs.writeFileSync(path.join(out,'site.js'),js);
const version=D.updates[0].siteVersion,files=[path.join(out,'index.html'),...fs.readdirSync(out,{recursive:true}).filter(f=>f.endsWith('index.html')).map(f=>path.join(out,f))];
for(const f of new Set(files)){if(!fs.existsSync(f))continue;let html=fs.readFileSync(f,'utf8');html=html.replace(/src="data\.js(?:\?v=[^"]*)?"/g,'src="data.js?v='+version+'"').replace(/src="site\.js(?:\?v=[^"]*)?"/g,'src="site.js?v='+version+'"').replace(/href="site\.css(?:\?v=[^"]*)?"/g,'href="site.css?v='+version+'"').replace(/(?:src|href)="(stats\.(?:js|css))(?:\?v=[^"]*)?"/g,'$&');html=html.replace(/((?:src|href)="stats\.(?:js|css))\?v=[^"]*"/g,'$1?v='+version+'"');fs.writeFileSync(f,html)}
console.log(JSON.stringify({siteVersion:version,coreBytes:fs.statSync(path.join(out,'data.js')).size,chunkCount:Object.keys(chunks).length,detailShardCount:Object.keys(chunks).filter(k=>k.startsWith('entry-')).length,originalBytes:Buffer.byteLength(JSON.stringify(box.window.WIKI_DATA))}));
require('./optimize-page-data.cjs').optimize(out);
