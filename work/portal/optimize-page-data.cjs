'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const shard=id=>{let h=2166136261;for(const c of id){h^=c.charCodeAt(0);h=Math.imul(h,16777619);}return (h&255).toString(16).padStart(2,'0');};
function optimize(dir){
 if(fs.readFileSync(path.join(dir,'data.js'),'utf8').includes('window.WIKI_INDEX_NAMES='))return require('./split-bootstrap-1191.cjs').split(dir,path.basename(dir)==='en'?'en':'zh-CN');
 const box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(dir,'data.js'),'utf8'),box);const w=box.window,D=w.WIKI_DATA;
 for(const name of w.WIKI_CHUNK_NAMES||[])vm.runInNewContext(fs.readFileSync(path.join(dir,'data-'+name+'.js'),'utf8'),box);
 const previous=w.WIKI_CHUNKS||{},buckets={},add=(key,id,value)=>{const c=buckets[shard(id)]||=( {details:{},relationsByEntry:{},statusContexts:{}});c[key][id]=value;};
 const status=previous.statuses||{},links=status.statusLinks||D.statusLinks||[],sources=status.statusSources||D.statusSources||{};
 for(const [id,e]of Object.entries(D.entries)){
  const old=Object.values(previous).find(c=>c.details?.[id]||c.relationsByEntry?.[id]||c.statusContexts?.[id]);
  const detail={...(old?.details?.[id]||{})};for(const key of ['damageScaling','monsterData','growth'])if(e[key]!==undefined){detail[key]=e[key];delete e[key];}
  if(Object.keys(detail).length)add('details',id,detail);
  const relations=old?.relationsByEntry?.[id]||(D.relations||[]).filter(r=>r.from===id||r.to===id);if(relations.length)add('relationsByEntry',id,relations);
  const targets=new Set(e.condition?.statuses||[]);
  const rows=links.filter(r=>r.source===id||e.cat==='status'&&r.status===id||targets.has(r.status));
  if(rows.length)add('statusContexts',id,{links:rows,sources:Object.fromEntries([...new Set(rows.map(r=>r.source))].filter(k=>sources[k]).map(k=>[k,sources[k]]))});
 }
 const chunks=Object.fromEntries(Object.entries(previous).filter(([k])=>!k.startsWith('entry-')&&!k.startsWith('detail-')));
 for(const [key,value]of Object.entries(buckets))chunks['detail-'+key]=value;
 D.statusGroups=status.statusGroups||D.statusGroups;D.statusGuide=status.statusGuide||D.statusGuide;D.conditions=status.conditions||D.conditions;
 for(const key of ['statusLinks','statusSources','relations'])delete D[key];
 for(const [name,value]of Object.entries(chunks))fs.writeFileSync(path.join(dir,'data-'+name+'.js'),'window.WIKI_CHUNKS=window.WIKI_CHUNKS||{};window.WIKI_CHUNKS['+JSON.stringify(name)+']='+JSON.stringify(value)+';\n');
 const prefix='window.WIKI_CHUNK_NAMES='+JSON.stringify(Object.keys(chunks))+';window.wikiDataShard='+shard.toString()+';\nwindow.WIKI_DATA='+JSON.stringify(D)+';\nwindow.WIKI_CHUNKS=window.WIKI_CHUNKS||{};\n';
 const loader=fs.readFileSync(path.join(__dirname,'wiki-data-loader.js'),'utf8').replace('__WIKI_VERSION__',JSON.stringify(D.updates[0].siteVersion));
 fs.writeFileSync(path.join(dir,'data.js'),prefix+loader);
 const file=path.join(dir,'site.js');let js=fs.readFileSync(file,'utf8');
 const english=path.basename(dir)==='en',title=english?'Data could not be loaded':'资料载入失败',message=english?'The connection is slow or interrupted. Retry loading this page.':'网络较慢或连接中断，请重试载入本页。',button=english?'Retry':'重新载入';
 if(!js.includes('/* WIKI_BOOT_ERROR */'))js=js.replace(/\}\)\(\);\s*$/,"})().catch(error=>{/* WIKI_BOOT_ERROR */console.error(error);const host=document.getElementById('site');if(host){host.innerHTML="+JSON.stringify('<main class="boot" role="alert"><h1>'+title+'</h1><p>'+message+'</p><button type="button" class="button" id="wikiBootRetry">'+button+'</button></main>')+";document.getElementById('wikiBootRetry').addEventListener('click',()=>location.reload());}});\n");
 fs.writeFileSync(file,js);new vm.Script(js);new vm.Script(prefix+loader);
 return {locale:english?'en':'zh-CN',coreBytes:fs.statSync(path.join(dir,'data.js')).size,detailChunks:Object.keys(buckets).length};
}
module.exports={optimize,shard};
if(require.main===module){const root=path.resolve(__dirname,'../../outputs/攻略站');console.log(JSON.stringify([optimize(root),optimize(path.join(root,'en'))]));}
