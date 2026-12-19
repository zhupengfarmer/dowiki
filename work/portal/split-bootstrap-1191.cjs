'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),zlib=require('zlib'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),logs=path.join(root,'work/logs/bootstrap-1191'),version='1.19.1';fs.mkdirSync(logs,{recursive:true});
const shard=id=>{let h=2166136261;for(const c of id){h^=c.charCodeAt(0);h=Math.imul(h,16777619);}return (h&255).toString(16).padStart(2,'0');};
function readAll(dir){const b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(dir,'data.js'),'utf8'),b);const w=b.window;for(const n of w.WIKI_CHUNK_NAMES||[])vm.runInNewContext(fs.readFileSync(path.join(dir,'data-'+n+'.js'),'utf8'),b);const d=w.WIKI_DATA;
 for(const [n,c]of Object.entries(w.WIKI_CHUNKS)){if(n.startsWith('index-')||n.startsWith('text-'))for(const[id,e]of Object.entries(c.entries||{}))Object.assign(d.entries[id]||={},e);if(n.startsWith('article-'))Object.assign(d.articles.find(a=>a.id===c.article.id),c.article);if(n.startsWith('guide-'))Object.assign(d.guides,c.guides);}
 if(w.WIKI_CHUNKS.updates)d.updates=w.WIKI_CHUNKS.updates.updates;for(const n of ['boards','affixes','damage-routing'])if(w.WIKI_CHUNKS[n])Object.assign(d,w.WIKI_CHUNKS[n]);
 for(const c of Object.values(w.WIKI_CHUNKS))for(const[id,e]of Object.entries(c.details||{}))Object.assign(d.entries[id],e);return w;
}
const changes={
 zh:{id:'wiki-'+version,date:'2026-12-14',siteVersion:version,gameVersion:'0.53.176',title:'修复资料加载等待，拆分首屏数据',summary:'基础数据、词条正文与搜索资料分开载入，减少每页首次下载；中英文同步优化。',tags:['体验优化','资料加载'],changes:[{type:'优化',text:'基础索引拆成小文件，词条正文、系统攻略、职业攻略和历史更新按页面载入，避免每次打开页面先下载全站正文。'},{type:'修复',text:'搜索保留完整效果说明匹配；加载失败可重试，慢速连接不再一直停留在打开提示。'}]},
 en:{id:'wiki-'+version,date:'2026-12-14',siteVersion:version,gameVersion:'0.53.176',title:'Smaller initial downloads and reliable data loading',summary:'Load entry details, guides and search text as needed. Both languages receive the same loading improvements.',tags:['Performance','Data loading'],changes:[{type:'Improved',text:'Split the directory into small files. Entry details, system guides, class guides and update history load only when needed.'},{type:'Fixed',text:'Search still matches full effect descriptions. Failed downloads offer a retry instead of leaving the page waiting indefinitely.'}]}
};
function split(dir,locale,replay=false,hydrated=null){const sourceFile=path.join(logs,locale+'-original.json'),old=fs.readFileSync(path.join(dir,'data.js'));let w;
 if(hydrated){w=hydrated;}else if(replay&&fs.existsSync(sourceFile)){const original=JSON.parse(fs.readFileSync(sourceFile));w={WIKI_DATA:original.data,WIKI_CHUNKS:original.chunks};}else{w=readAll(dir);if(!fs.existsSync(sourceFile))fs.writeFileSync(sourceFile,JSON.stringify({data:w.WIKI_DATA,chunks:w.WIKI_CHUNKS}));}
 const D=w.WIKI_DATA,C=w.WIKI_CHUNKS;
 if(replay||D.updates[0].siteVersion==='1.19.0')D.updates.unshift(changes[locale==='en'?'en':'zh']);
 const activeVersion=D.updates[0].siteVersion;
 const chunks=Object.fromEntries(Object.entries(C).filter(([n])=>!/^index-|^text-|^article-|^guide-|^(guides|updates|boards|affixes)$/.test(n)));
 const index={},texts={},keep=new Set('id key cat name image route slot classes class rar level kind asc row col max board damage ult'.split(' '));
 const allEntries=Object.entries(D.entries);let ordinal=0;for(const[id,e]of allEntries){
  const k=shard(id),detail=(chunks['detail-'+k]||=( {details:{},relationsByEntry:{},statusContexts:{}})).details[id]||={};
  for(const key of Object.keys(e))if(!keep.has(key)||e[key]===null){detail[key]=e[key];delete e[key];}
  if(detail.desc!==undefined)(texts[e.cat]||={entries:{}}).entries[id]=e.cat==='status'?detail:e.cat==='effect'?{desc:detail.desc,effectKind:detail.effectKind}:{desc:detail.desc};
  const page=Math.floor(ordinal++/Math.ceil(allEntries.length/16)).toString(16);(index[page]||={entries:{}}).entries[id]=e;
 }
 for(const[k,c]of Object.entries(index))chunks['index-'+k]=c;
 for(const[k,c]of Object.entries(texts))chunks['text-'+k]=c;
 for(const a of D.articles){chunks['article-'+a.id]={article:JSON.parse(JSON.stringify(a))};delete a.chapters;delete a.sections;}
 chunks.updates={updates:D.updates};D.updates=[Object.fromEntries(Object.entries(D.updates[0]).filter(([k])=>k!=='changes'))];
 for(const n of ['boards','affixes']){chunks[n]={[n]:D[n]};delete D[n];}
 if(D.damageScaling){chunks['damage-routing']={damageScaling:D.damageScaling};delete D.damageScaling;}
 chunks.plans={plans:C.guides?.plans||D.plans||C.plans?.plans};delete D.plans;
 const fullGuides=C.guides?.guides||D.guides;for(const [id,g]of Object.entries(fullGuides)){chunks['guide-'+id]={guides:{[id]:g}};D.guides[id]={name:g.name,title:g.title,summary:g.summary,phases:[null,null,{skills:g.phases[2].skills}]};}
 D.entries={};
 const loader=fs.readFileSync(path.join(__dirname,'wiki-bootstrap-loader.js'),'utf8').replace('__WIKI_VERSION__',JSON.stringify(activeVersion));
 for(const[n,c]of Object.entries(chunks)){
  let value=JSON.stringify(c);
  if(n.startsWith('index-')){const columns=['cat','key','name','image','slot','classes','class','rar','level','kind','asc','row','col','max','board','damage','ult'];const rows=Object.values(c.entries).map(e=>{const r=columns.map(k=>e[k]??null);while(r.at(-1)===null)r.pop();return r;});value='(()=>{const entries={},columns='+JSON.stringify(columns)+';for(const row of '+JSON.stringify(rows)+'){const e={desc:""};row.forEach((v,i)=>{if(v!==null)e[columns[i]]=v;});e.id=e.cat+":"+e.key;e.route=window.WIKI_DATA.cats[e.cat].group+"/"+e.cat+"/"+e.key;entries[e.id]=e;}return {entries};})()';}
  fs.writeFileSync(path.join(dir,'data-'+n+'.js'),'window.WIKI_CHUNKS=window.WIKI_CHUNKS||{};window.WIKI_CHUNKS['+JSON.stringify(n)+']='+value+';\n');
 }
 const prefix='window.WIKI_CHUNK_NAMES='+JSON.stringify(Object.keys(chunks))+';window.WIKI_INDEX_NAMES='+JSON.stringify(Object.keys(index).map(k=>'index-'+k))+';window.WIKI_TEXT_NAMES='+JSON.stringify(Object.keys(texts).map(k=>'text-'+k))+';window.wikiDataShard='+shard.toString()+';\nwindow.WIKI_DATA='+JSON.stringify(D)+';\nwindow.WIKI_CHUNKS=window.WIKI_CHUNKS||{};\n';
 fs.writeFileSync(path.join(dir,'data.js'),prefix+loader);
 let js=fs.readFileSync(path.join(dir,'site.js'),'utf8');if(!js.includes('WIKI_ASYNC_SEARCH')){
  js=js.replace('function search(q){','let searchGeneration=0;\nasync function search(q){/* WIKI_ASYNC_SEARCH */const token=++searchGeneration;if(q.trim()){try{await window.ensureWikiSearch();}catch(error){if(token!==searchGeneration)return;const english=document.documentElement.lang===\'en\';document.getElementById(\'overlay\').innerHTML=\'<div class="search-backdrop" data-close-search></div><section class="search-popup"><p>\'+(english?\'Search data could not be loaded.\':\'搜索资料载入失败。\')+\'</p><button class="button" id="wikiSearchRetry">\'+(english?\'Retry\':\'重试\')+\'</button></section>\';document.getElementById(\'wikiSearchRetry\').onclick=()=>search(q);return;}}if(token!==searchGeneration)return;');
  js=js.replace('function closeOverlay(){','function closeOverlay(){searchGeneration++;');
 }
 fs.writeFileSync(path.join(dir,'site.js'),js);new vm.Script(prefix+loader);new vm.Script(js);
 const compressed=b=>zlib.brotliCompressSync(b,{params:{[zlib.constants.BROTLI_PARAM_QUALITY]:6}}).length;
 return {locale,oldBytes:replay?(locale==='en'?1924199:1838742):old.length,oldBrotli:replay?(locale==='en'?214984:210594):compressed(old),bootstrapBytes:Buffer.byteLength(prefix+loader),bootstrapBrotli:compressed(Buffer.from(prefix+loader)),indexBytes:Object.keys(index).reduce((n,k)=>n+fs.statSync(path.join(dir,'data-index-'+k+'.js')).size,0),indexBrotli:Object.keys(index).reduce((n,k)=>n+compressed(fs.readFileSync(path.join(dir,'data-index-'+k+'.js'))),0),entries:Object.values(index).reduce((n,c)=>n+Object.keys(c.entries).length,0),chunks:Object.keys(chunks).length};
}
if(require.main===module){
 const report=[split(site,'zh-CN',true),split(path.join(site,'en'),'en',true)];
 for(const rel of fs.readdirSync(site,{recursive:true}).filter(f=>f.endsWith('.html'))){const p=path.join(site,rel);let html=fs.readFileSync(p,'utf8').replace(/\?v=1\.[\d.]+/g,'?v='+version);
  // A failed bootstrap script must also recover; it cannot rely on site.js having executed.
  if(!html.includes('wiki-boot-guard.js'))html=html.replace('<script defer src="data.js','<script defer src="'+(rel.startsWith('en'+path.sep)?'../':'')+'wiki-boot-guard.js?v='+version+'"></script><script defer src="data.js');
  fs.writeFileSync(p,html);
 }
 const updates=JSON.parse(fs.readFileSync(path.join(__dirname,'updates.json')));if(updates[0].siteVersion!==version){updates.unshift(changes.zh);fs.writeFileSync(path.join(__dirname,'updates.json'),JSON.stringify(updates,null,2));}
 const pkg=path.join(root,'outputs/攻略站统计服务/package.json'),p=JSON.parse(fs.readFileSync(pkg));p.version=version;fs.writeFileSync(pkg,JSON.stringify(p,null,2));
 for(const rel of fs.readdirSync(site,{recursive:true}).filter(f=>/\.(js|css|json)$/.test(f))){const p=path.join(site,rel),b=fs.readFileSync(p);if(b.length<1024)continue;fs.writeFileSync(p+'.gz',zlib.gzipSync(b,{level:9}));fs.writeFileSync(p+'.br',zlib.brotliCompressSync(b,{params:{[zlib.constants.BROTLI_PARAM_QUALITY]:6}}));}
 fs.writeFileSync(path.join(logs,'sizes.json'),JSON.stringify(report,null,2));console.log(report);
}
module.exports={readAll,split};
