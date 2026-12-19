'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),task='derived-effects-20261212',logs=path.join(root,'work/logs',task),site=path.join(root,'outputs/攻略站'),base=path.join(root,'work/reproduction',task),checks=[];
const load=p=>{const b={window:{}};vm.runInNewContext(fs.readFileSync(p,'utf8'),b);return b.window.WIKI_DATA;},D=load(path.join(site,'data.js')),B=load(path.join(base,'data.js')),P=require('../attributes/parsed-tables.json'),same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
function check(name,pass){checks.push({name,pass:!!pass});if(!pass)throw Error(name);}
check('Current versions',D.version==='0.53.172'&&D.updates[0].siteVersion==='1.11.3');
for(const k of Object.keys(B).filter(k=>!['entries','cats','damageScaling','articles','updates','updated','expansion'].includes(k)))check('Original data preserved '+k,same(B[k],D[k]));
const cats=structuredClone(D.cats);delete cats.effect;check('Other categories preserved',same(cats,B.cats));
const normalized=structuredClone(D.entries);for(const [id,e]of Object.entries(normalized)){
 if(e.cat==='effect'){delete normalized[id];continue;}delete e.secondaryEffects;
 for(const c of e.damageScaling?.components||[])delete c.effectRef;
 if(['stat:boss_bp','stat:dodge_bp'].includes(id)){e.desc=B.entries[id].desc;delete e.mechanicsNotes;}
 if(e.cat==='enemy'){check('Actual monster dodge '+id,e.dodge_bp===P.desk_data.MOBS[e.key].dodge_bp);delete e.dodge_bp;check('Monster fallback dodge '+id,fs.readFileSync(path.join(site,e.route,'index.html'),'utf8').includes('怪物基础闪避率 '+P.desk_data.MOBS[e.key].dodge_bp/100+'%'));}
}
check('All original entries and scaling preserved',same(normalized,B.entries));
const articles=structuredClone(D.articles),combat=articles.find(a=>a.id==='combat'),bCombat=B.articles.find(a=>a.id==='combat');
combat.chapters.find(c=>c.title.startsWith('条件增伤：')).blocks.find(b=>b.type==='table').rows=bCombat.chapters.find(c=>c.title.startsWith('条件增伤：')).blocks.find(b=>b.type==='table').rows;
const defense=combat.chapters.find(c=>c.title.startsWith('防御：'));defense.blocks=defense.blocks.filter(b=>b.title!=='闪避与命中的实际判定'&&b.label!=='怪物基础闪避');
const conditions=articles.find(a=>a.id==='conditions');conditions.sections=conditions.sections.filter(s=>s[0]!=='精英伤的目标范围');
check('Other article content preserved',same(articles,B.articles));check('All six class guides unchanged',same(D.guides,B.guides));check('Earlier releases preserved',same(D.updates.slice(1),B.updates));
const expansion=structuredClone(D.expansion);expansion.siteVersion=B.expansion.siteVersion;check('Other expansion preserved',same(expansion,B.expansion));
const scaling=structuredClone(D.damageScaling);for(const key of ['sourceCount','componentCount','entryCount'])scaling[key]=B.damageScaling[key];check('All scaling routes unchanged',same(scaling,B.damageScaling));
check('CSS preserved',fs.readFileSync(path.join(site,'site.css'),'utf8').startsWith(fs.readFileSync(path.join(base,'site.css'),'utf8')));
check('Stats server preserved',fs.readFileSync(path.join(root,'work/portal/stats-server.cjs'),'utf8')===fs.readFileSync(path.join(root,'outputs/攻略站统计服务/server.cjs'),'utf8'));check('Stats client preserved',fs.readFileSync(path.join(root,'work/portal/stats-client.js'),'utf8')===fs.readFileSync(path.join(site,'stats.js'),'utf8'));
const effects=Object.values(D.entries).filter(e=>e.cat==='effect');check('212 standalone effects',effects.length===212);check('Exactly two full stack effects',effects.filter(e=>e.effectKind==='full').length===2);check('Exactly four buff bursts',effects.filter(e=>e.effectKind==='burst').length===4);
for(const e of effects){
 check('Effect owner '+e.id,!!D.entries[e.effectOwner]);check('Effect sources '+e.id,e.effectSources.length>0);check('Readable effect '+e.id,!/undefined|NaN|res:\/\/|rules\.\d/.test(e.name+e.desc));
 check('Effect static details '+e.id,fs.readFileSync(path.join(site,e.route,'index.html'),'utf8').includes('触发来源与前提'));
 for(const s of e.effectSources)check('Effect valid source '+e.id+s.id,!!D.entries[s.id]&&!!s.note);
 for(const id of [...e.effectOutputs||[],...e.effectTargets||[]])check('Effect output or target '+e.id+id,!!D.entries[id]);
 for(const c of e.damageScaling.components)check('Effect real scaling route '+e.id,!!D.damageScaling.routes[c.route]);
}
for(const e of Object.values(D.entries).filter(e=>e.cat!=='effect')){
 for(const id of e.secondaryEffects||[])check('Valid secondary link '+e.id+id,D.entries[id]?.cat==='effect');
 for(const c of e.damageScaling?.components||[])if(!['hit','dot','reaction'].includes(c.route))check('All derived damage has standalone link '+e.id+c.part,D.entries[c.effectRef]?.cat==='effect');
 if(e.secondaryEffects?.length)check('Source static links '+e.id,fs.readFileSync(path.join(site,e.route,'index.html'),'utf8').includes('data-secondary-static'));
}
for(const r of D.effectGraph.edges)check('Complete graph edge '+r.from+'→'+r.to,!!D.entries[r.from]&&!!D.entries[r.to]&&!!r.note);
const edge=(a,b)=>D.effectGraph.edges.some(e=>e.from===a&&e.to===b);
for(const [a,b]of [['status:granite','effect:granite-burst'],['effect:granite-burst','status:tremor'],['status:tremor','effect:aftershock'],['effect:aftershock','status:tremor']])check('Granite tertiary chain '+a,edge(a,b));
check('Aftershock different from recast',D.entries['effect:aftershock'].effectKind==='full'&&D.entries['effect:ascnode-as_earthshaker_3-followup-0'].effectKind==='recast');
check('Aftershock exact coefficient and notes',JSON.stringify(D.entries['effect:aftershock']).includes('150%')&&D.entries['effect:aftershock'].mechanicsNotes.length===6);
for(const id of ['stat:boss_bp','stat:dodge_bp'])check('New stat fallback notes '+id,fs.readFileSync(path.join(site,D.entries[id].route,'index.html'),'utf8').includes('data-elite-notes'));
check('Seven nonzero monster dodge values',Object.values(D.entries).filter(e=>e.cat==='enemy'&&e.dodge_bp>0).length===7);
const runtime=JSON.parse(fs.readFileSync(path.join(logs,'runtime-validation.json'))),proof=JSON.parse(fs.readFileSync(path.join(logs,'source-provenance.json')));
check('Runtime clean',runtime.passed===runtime.total&&runtime.total===2012&&runtime.failures.length===0);check('Verified unchanged core scripts',proof.verified.length===26);
const sha=b=>crypto.createHash('sha256').update(b).digest('hex');check('Installed game unchanged',sha(fs.readFileSync('F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck'))===proof.installedPackageSha256);
for(const p of proof.verified)check('Recovered source unchanged '+p.path,sha(fs.readFileSync(path.join(root,'outputs/recovered',p.path.replace(/\.gdc$/,'.gd'))))===p.recovered);
for(const u of D.updates)for(const c of u.changes)if(c.route)check('Update destination '+c.route,fs.existsSync(path.join(site,c.route,'index.html')));
fs.writeFileSync(path.join(logs,'baseline-validation.json'),JSON.stringify({siteVersion:'1.11.3',gameVersion:D.version,total:checks.length,passed:checks.filter(c=>c.pass).length,checks},null,2));
const source=fs.readFileSync(path.join(__dirname,'check-damage-content.cjs'),'utf8').replaceAll('damage-scaling-20261212',task);new Function('require','__dirname',source)(require,__dirname);console.log(JSON.stringify({baselinePassed:checks.length}));
