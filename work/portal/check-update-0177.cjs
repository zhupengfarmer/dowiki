'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),crypto=require('crypto'),{readAll}=require('./split-bootstrap-1191.cjs'),root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),log=path.join(root,'work/logs/game-update-20261215');let checks=0;
function equal(a,b,label){assert.deepEqual(JSON.parse(JSON.stringify(a)),JSON.parse(JSON.stringify(b)),label);checks++;}
const proof=require('../logs/game-update-20261215/source-provenance.json');equal(crypto.createHash('sha256').update(fs.readFileSync('F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck')).digest('hex'),proof.installedPackageSha256,'Installed package');
for(const p of proof.verified)equal(crypto.createHash('sha256').update(fs.readFileSync(path.join(root,'outputs/recovered',p.path.slice(0,-1)))).digest('hex'),p.recovered,p.path);
const simBefore=fs.readFileSync(path.join(root,'work/reproduction/baseline-0.53.176/outputs/recovered/core/sim.gd'),'utf8'),simAfter=fs.readFileSync(path.join(root,'outputs/recovered/core/sim.gd'),'utf8');
const funcs=s=>Object.fromEntries(s.split(/(?=^(?:static )?func )/m).slice(1).map(v=>[v.match(/^(?:static )?func (\w+)/)[1],v.split(/\n(?=\S)/)[0].trimEnd()]));
const a=funcs(simBefore),b=funcs(simAfter),changed=Object.keys(b).filter(k=>a[k]!==b[k]);equal(changed,['_intent_do','cube_error'],'Only Cube functions changed');
for(const locale of ['','en']){
 const w=readAll(path.join(site,locale)),old=readAll(path.join(root,'work/reproduction/baseline-0.53.176/outputs/攻略站',locale)),D=w.WIKI_DATA;
 equal(D.version,'0.53.177','Game version '+locale);equal(D.updates[0].siteVersion,'1.20.0','Site version '+locale);equal(Object.keys(D.entries),Object.keys(old.WIKI_DATA.entries),'All entry identities and order '+locale);
 for(const [id,e]of Object.entries(old.WIKI_DATA.entries)){const current=D.entries[id];for(const [k,v]of Object.entries(e)){if(/^material:cube_(taz|2|5)$/.test(id)&&['desc','mechanicsNotes'].includes(k))continue;equal(current[k],v,id+'.'+k+' '+locale);}}
 for(const n of ['mechanics','statuses','world','endgame','acquisition','plans','boards','affixes'])equal(w.WIKI_CHUNKS[n],old.WIKI_CHUNKS[n],'System data unchanged '+locale+'/'+n);
 for(const [n,c]of Object.entries(old.WIKI_CHUNKS).filter(([n])=>n.startsWith('detail-'))){equal(w.WIKI_CHUNKS[n].relationsByEntry,c.relationsByEntry,'Relations '+locale+n);equal(w.WIKI_CHUNKS[n].statusContexts,c.statusContexts,'Status contexts '+locale+n);}
 for(const [id,g]of Object.entries(D.guides)){equal(g.gameVersion,D.version,'Guide version '+id);const prev=old.WIKI_DATA.guides[id];for(let i=0;i<g.phases.length;i++){for(const [k,v]of Object.entries(prev.phases[i]))if(k!=='steps')equal(g.phases[i][k],v,'Build preserved '+id+'/'+i+'/'+k);equal(g.phases[i].steps.length,prev.phases[i].steps.length,'Step count preserved');}}
 const cube=D.articles.find(x=>x.id==='cube'),text=JSON.stringify(cube);assert(!text.includes('旧级没有重置')&&!text.includes('cannot be reset'));assert(text.includes(locale?'3 Cube Taz':'3 个立方塔兹'));checks++;
 assert(D.articles.find(x=>x.id==='version-0177'));checks++;
 const d=JSON.parse(fs.readFileSync(path.join(site,'planner-data.'+(locale||'zh-CN')+'.json'))),prev=JSON.parse(fs.readFileSync(path.join(root,'work/reproduction/baseline-0.53.176/outputs/攻略站/planner-data.'+(locale||'zh-CN')+'.json')));equal(d.build,D.version,'Planner version');equal(d.cube.reset,{min:2,taz:3,gold:0},'Planner reset metadata');delete d.build;delete prev.build;delete d.cube.reset;equal(d,prev,'Planner game tables unchanged');
}
const report={pass:true,checks,changedSimFunctions:changed,siteVersion:'1.20.0',gameVersion:'0.53.177'};fs.writeFileSync(path.join(log,'content-validation.json'),JSON.stringify(report,null,2));console.log(report);
