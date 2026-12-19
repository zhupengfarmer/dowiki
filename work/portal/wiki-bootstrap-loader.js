(function(){
const version=__WIKI_VERSION__,loaded=new Map();let generation=0,indexPromise;
function once(name){return new Promise((resolve,reject)=>{
 const s=document.createElement('script');let settled=false;
 const finish=error=>{if(settled)return;settled=true;clearTimeout(timer);s.onload=s.onerror=null;if(error){s.remove();reject(error);}else resolve();};
 const timer=setTimeout(()=>finish(Error('Timed out loading '+name)),window.WIKI_LOAD_TIMEOUT_MS||20000);
 s.src=new URL('data-'+name+'.js?v='+version,document.baseURI).href;
 s.onload=()=>finish(window.WIKI_CHUNKS[name]?null:Error('Missing data chunk '+name));s.onerror=()=>finish(Error('Could not load '+name));document.head.appendChild(s);
});}
function load(name){if(window.WIKI_CHUNKS[name])return Promise.resolve();if(loaded.has(name))return loaded.get(name);
 const p=(async()=>{try{await once(name);}catch(first){await new Promise(r=>setTimeout(r,window.WIKI_LOAD_RETRY_MS??700));await once(name);}})().catch(error=>{loaded.delete(name);throw error;});loaded.set(name,p);return p;
}
async function pool(names,apply){let i=0;const results=await Promise.allSettled(Array.from({length:Math.min(4,names.length)},async()=>{while(i<names.length){const name=names[i++];await load(name);if(apply)apply(window.WIKI_CHUNKS[name]);}}));const failed=results.find(r=>r.status==='rejected');if(failed)throw failed.reason;}
function mergeEntries(c){for(const [id,value]of Object.entries(c.entries||{}))Object.assign(window.WIKI_DATA.entries[id]||=( {desc:''}),value);}
window.ensureWikiIndex=function(){return indexPromise||=(pool(window.WIKI_INDEX_NAMES).then(()=>{for(const name of window.WIKI_INDEX_NAMES)mergeEntries(window.WIKI_CHUNKS[name]);}).catch(error=>{indexPromise=null;throw error;}));};
window.ensureWikiSearch=async function(){await window.ensureWikiIndex();await pool(window.WIKI_TEXT_NAMES,mergeEntries);};
window.ensureWikiData=async function(route){
 const token=++generation,d=window.WIKI_DATA;await window.ensureWikiIndex();
 const e=Object.values(d.entries).find(x=>x.route===route),need=[],textCats=new Set();
 if((e||route.startsWith('classes/')&&d.classes[route.split('/')[1]])&&window.WIKI_CHUNK_NAMES.includes('damage-routing'))need.push('damage-routing');
 if(route==='world'||route.startsWith('world/'))need.push('world');
 if(['world/uber','world/endless','guide/systems/zenith','classes/paragon'].includes(route))need.push('endgame');
 const guideClass=['monk','knight','elementalist','assassin','mage','ranger'].find(c=>route==='guide/'+c||route.startsWith('guide/'+c+'/'));
 if(guideClass)need.push('guide-'+guideClass,'boards','plans');
 if(['statuses','enemies/status','guide/systems/conditions'].includes(route))need.push('statuses');
 if(route==='tools/acquisition')need.push('acquisition','world');
 if(route==='tools/affixes')need.push('affixes');
 if(route==='updates')need.push('updates');
 const article=d.articles.find(a=>a.route===route||(route==='guide/combat'&&a.id==='combat'));
 if(article)need.push('article-'+article.id);
 const category=Object.keys(d.cats).find(c=>d.cats[c].group+'/'+c===route);if(category)textCats.add(category);
 if(['items','enemies','minions','shop'].includes(route))textCats.add(route==='items'?'unique':route==='minions'?'minion':'enemy');
 if(route==='classes/paragon')textCats.add('paragon');
 if(route.startsWith('classes/')&&d.classes[route.split('/')[1]]){textCats.add('asc');textCats.add('skill');}
 if(route==='saved'){try{for(const id of JSON.parse(localStorage.getItem('dungekon-saved')||'[]'))if(d.entries[id])textCats.add(d.entries[id].cat);}catch{}}
 if(['statuses','guide/systems/conditions'].includes(route)||category==='status')textCats.add('status');
 if(e){
  if(e.cat==='stat')need.push('affixes');
  if(e.cat==='effect'||e.secondaryEffects?.length)need.push('mechanics');
  if(['material','unique','mythic','primal','sigil','gem'].includes(e.cat))need.push('acquisition');
  if(['enemy','material','ability'].includes(e.cat))need.push('world');
  if(e.cat==='board'||e.cat==='node')need.push('boards');
  const shard='detail-'+window.wikiDataShard(e.id);if(window.WIKI_CHUNK_NAMES.includes(shard))need.push(shard);
 }
 for(const cat of textCats)if(window.WIKI_TEXT_NAMES.includes('text-'+cat))need.push('text-'+cat);
 await pool([...new Set(need)]);if(token!==generation)return;
 for(const name of need){const c=window.WIKI_CHUNKS[name]||{};if(name.startsWith('text-'))mergeEntries(c);else if(name.startsWith('article-')){const a=d.articles.find(a=>a.id===c.article.id);Object.assign(a,c.article);}else if(name.startsWith('guide-'))Object.assign(d.guides,c.guides);else if(!name.startsWith('detail-'))Object.assign(d,c);}
 if(e){const c=window.WIKI_CHUNKS['detail-'+window.wikiDataShard(e.id)]||{};Object.assign(e,c.details?.[e.id]||{});d.relations=c.relationsByEntry?.[e.id]||[];const ctx=c.statusContexts?.[e.id]||{};d.statusLinks=ctx.links||[];d.statusSources=ctx.sources||{};
  // Mechanics dependencies may be present only in the newly hydrated detail.
  if(e.secondaryEffects?.length){await pool(['mechanics','text-effect']);if(token!==generation)return;Object.assign(d,window.WIKI_CHUNKS.mechanics);mergeEntries(window.WIKI_CHUNKS['text-effect']);}
 }
};
})();
