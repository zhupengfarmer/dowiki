'use strict';
const fs=require('node:fs'),path=require('node:path');
const root=path.resolve(__dirname,'../..'),out=path.join(root,'outputs/攻略站');
const htmlFiles=[path.join(out,'index.html'),...fs.readdirSync(out,{recursive:true}).filter(x=>x.endsWith('index.html')).map(x=>path.join(out,x))];
const unique=[...new Set(htmlFiles)],fail=[];
const dataSrc=fs.readFileSync(path.join(out,'data.js'),'utf8');
const match=dataSrc.match(/^window\.WIKI_DATA=(\{[\s\S]*?\});\nwindow\.WIKI_CHUNKS/m);
if(!match)throw Error('Cannot parse compact WIKI_DATA bootstrap');
const D=JSON.parse(match[1]), chunkNames=[...dataSrc.matchAll(/window\.WIKI_CHUNK_NAMES=(\[[^;]+\])/g)][0];
if(!chunkNames)throw Error('Missing chunk manifest');
const chunks=new Set(JSON.parse(chunkNames[1]));
const imagePaths=new Set(),walk=v=>{if(typeof v==='string'){if(v.startsWith('assets/'))imagePaths.add(v);return}if(Array.isArray(v)){for(const x of v)walk(x);return}if(v&&typeof v==='object')for(const x of Object.values(v))walk(x)};walk(D);
for(const file of fs.readdirSync(out).filter(x=>/^data-(?:entry-|mechanics|statuses|world|endgame|guides|acquisition).*\.js$/.test(x))){const s=fs.readFileSync(path.join(out,file),'utf8'),m=s.match(/window\.WIKI_CHUNKS\["[^"]+"\]=([\s\S]*);\s*$/);if(m)try{walk(JSON.parse(m[1]))}catch{fail.push(`${file}: invalid data chunk`)}else fail.push(`${file}: invalid data chunk wrapper`)}
function shard(id){let n=0;for(const c of id)n=(n+c.charCodeAt(0))%16;return n.toString(16)}
function routeFile(route){return path.join(out,...route.split('/'),'index.html')}
for(const file of unique){
 const rel=path.relative(out,file).replaceAll(path.sep,'/'),html=fs.readFileSync(file,'utf8');
 const route=html.match(/<body[^>]*data-route="([^"]*)"/)?.[1];
 if(route===undefined)fail.push(`${rel}: missing data-route`);
 const depth=route?route.split('/').length:0,base=html.match(/<base href="([^"]+)"/)?.[1];
 const expected=route?'../'.repeat(depth):'./';if(base!==expected)fail.push(`${rel}: base ${base} expected ${expected}`);
 for(const [,asset]of html.matchAll(/(?:src|href)="([^"]+)"/g)){
  if(asset===base)continue;
  const cache=asset.match(/^(?:data\.js|site\.js|site\.css|stats\.js|stats\.css)\?v=([^&]+)/);if(cache&&cache[1]!==D.updates[0].siteVersion)fail.push(`${rel}: stale cache version ${asset}`);
  if(/^(?:https?:|data:|#|\/)/.test(asset)||asset.startsWith('mailto:'))continue;
  const clean=asset.split('?')[0],resolved=path.resolve(path.dirname(file),base,clean);
  if(!resolved.toLowerCase().startsWith(out.toLowerCase()+path.sep)&&resolved.toLowerCase()!==out.toLowerCase())fail.push(`${rel}: asset escapes site ${asset}`);
  else if(!fs.existsSync(resolved))fail.push(`${rel}: missing asset ${asset}`);
 }
}
let missingEntries=0;
for(const e of Object.values(D.entries||{})){
 const f=routeFile(e.route);if(!fs.existsSync(f)){missingEntries++;fail.push(`${e.route}: missing direct page`);continue;}
 const html=fs.readFileSync(f,'utf8');if(!html.includes(`data-route="${e.route}"`))fail.push(`${e.route}: direct page points at another route`);
 const c=`entry-${shard(e.id)}`;if(!chunks.has(c))fail.push(`${e.route}: absent detail shard ${c}`);
}
for(const [name,route]of [['home',''],['guide index','guide'],['status index','statuses'],['conditions','guide/systems/conditions'],['combat','guide/systems/combat'],['affixes','tools/affixes'],['acquisition','tools/acquisition'],['map index','world'],['uber map','world/uber'],['endless map','world/endless'],['zenith','guide/systems/zenith'],['updates','updates']])if(!fs.existsSync(routeFile(route)))fail.push(`${name}: missing ${route||'/'}`);
for(const image of imagePaths)if(!fs.existsSync(path.join(out,image)))fail.push(`missing image ${image}`);
for(const [route,chunk]of [['world/uber','endgame'],['world/endless','endgame'],['guide/systems/zenith','endgame'],['statuses','statuses'],['guide/systems/conditions','statuses'],['tools/acquisition','acquisition'],['guide/monk','guides'],['guide/knight','guides']])if(!chunks.has(chunk))fail.push(`${route}: loader dependency ${chunk} missing`);
const style=fs.readFileSync(path.join(out,'site.css'),'utf8');if(!style.includes('.expansion-links{display:grid;grid-template-columns:repeat(3,minmax(0,1fr))'))fail.push('homepage expansion links are not using the three-column desktop grid');
if(!D.updates?.length||D.updates[0].siteVersion!=='1.12.5')fail.push('compact data has stale site update version');
const report={htmlPages:unique.length,entryRoutes:Object.keys(D.entries||{}).length,entryDetailShards:[...chunks].filter(x=>x.startsWith('entry-')).length,referencedImages:imagePaths.size,coreBytes:Buffer.byteLength(dataSrc),failed:fail.length,issues:fail};fs.mkdirSync(path.join(root,'work/logs'),{recursive:true});fs.writeFileSync(path.join(root,'work/logs/route-audit-v1.12.5.json'),JSON.stringify(report,null,2));console.log(JSON.stringify({...report,issues:fail.slice(0,50)},null,2));
if(fail.length)process.exitCode=1;

