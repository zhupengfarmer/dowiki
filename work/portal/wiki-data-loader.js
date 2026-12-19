(function(){const loaded=new Map(),version=__WIKI_VERSION__;
let generation=0;
function once(name){return new Promise((resolve,reject)=>{const s=document.createElement('script');let settled=false;const finish=error=>{if(settled)return;settled=true;clearTimeout(timer);s.onload=s.onerror=null;if(error){s.remove();reject(error);}else resolve();};const timer=setTimeout(()=>finish(Error('Timed out loading '+name)),window.WIKI_LOAD_TIMEOUT_MS||20000);s.src=new URL('data-'+name+'.js?v='+version,document.baseURI).href;s.onload=()=>finish(window.WIKI_CHUNKS[name]?null:Error('Missing data chunk '+name));s.onerror=()=>finish(Error('Could not load data chunk '+name));document.head.appendChild(s);});}
function load(name){if(window.WIKI_CHUNKS[name])return Promise.resolve();if(loaded.has(name))return loaded.get(name);const p=(async()=>{try{await once(name);}catch(first){await new Promise(r=>setTimeout(r,window.WIKI_LOAD_RETRY_MS??700));await once(name);}})().catch(error=>{loaded.delete(name);throw error;});loaded.set(name,p);return p;}
window.ensureWikiData=async function(route){const token=++generation,d=window.WIKI_DATA,e=Object.values(d.entries).find(x=>x.route===route),need=[];
if(route==='world'||route.startsWith('world/'))need.push('world');
if(['world/uber','world/endless','guide/systems/zenith','classes/paragon'].includes(route))need.push('endgame');
if(route==='guide'||['monk','knight','elementalist','assassin','mage','ranger'].some(c=>route==='guide/'+c||route.startsWith('guide/'+c+'/')))need.push('guides');
if(['statuses','enemies/status','guide/systems/conditions'].includes(route))need.push('statuses');
if(route==='tools/acquisition')need.push('acquisition','world');
if(e){
 if(e.cat==='effect'||e.secondaryEffects?.length)need.push('mechanics');
 if(['material','unique','mythic','primal','sigil','gem'].includes(e.cat))need.push('acquisition');
 if(['enemy','material','ability'].includes(e.cat))need.push('world');
 const shard='detail-'+window.wikiDataShard(e.id);if(window.WIKI_CHUNK_NAMES.includes(shard))need.push(shard);
}
await Promise.all([...new Set(need)].map(load));if(token!==generation)return;
for(const name of need)if(!name.startsWith('detail-'))Object.assign(d,window.WIKI_CHUNKS[name]||{});
if(e){const c=window.WIKI_CHUNKS['detail-'+window.wikiDataShard(e.id)]||{};Object.assign(e,c.details?.[e.id]||{});d.relations=c.relationsByEntry?.[e.id]||[];const ctx=c.statusContexts?.[e.id]||{};d.statusLinks=ctx.links||[];d.statusSources=ctx.sources||{};}
};
})();
