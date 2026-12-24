'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),assert=require('node:assert/strict');
const root=require('./env.cjs').setup(),dir=path.join(root,'docs/validation/elementalist-strikes-0182');
const a=require('../docs/validation/elementalist-strikes-0182/data.json'),m=require('../docs/validation/elementalist-strikes-0182/manifest.json');
const sha=f=>crypto.createHash('sha256').update(fs.readFileSync(f,'utf8').replaceAll(String.fromCharCode(13,10),String.fromCharCode(10))).digest('hex');
assert.equal(sha(path.join(dir,'data.json')),m.dataSha256);
for(const[f,h]of Object.entries(m.sources))assert.equal(sha(path.join(root,f)),h,f);
for(const[name,r]of Object.entries(a.results)){
 const c=a.experiments[name],planned=c.cases.reduce((s,v)=>s+v.skills.length*c.floors.length*c.reps,0);
 assert.equal(r.length,planned,name);
 const expected=new Set();
 for(const v of c.cases)for(const skill of v.skills)for(const n of c.floors)for(let i=0;i<c.reps;i++)expected.add([v.id,skill,n,c.seed+i].join('|'));
 if(!name.startsWith('dummy'))for(const x of r){assert(expected.delete([x.id,x.skill,x.n,x.seed].join('|')),name);assert(x.speed_min>=100000,name);}
 if(!name.startsWith('dummy'))assert.equal(expected.size,0);
}
const screen=['dummy0','dummy1','dummy2'].flatMap(n=>a.results[n]);
assert.equal(screen.length,768);assert.equal(new Set(screen.map(x=>x.id)).size,768);
assert.equal(new Set(screen.map(x=>x.skill)).size,19);assert.equal(new Set(screen.map(x=>x.skill+':'+x.weapon)).size,36);
assert(screen.every(x=>x.casts===120&&x.gap===1&&x.speed_min>=100000));
const sling=[...a.results.sling,...a.results['sling-extra']],arc=[...a.results.arc,...a.results['arc-extra']];
assert.equal(sling.length,24);assert.equal(arc.length,12);assert([...sling,...arc,...a.results.routes].every(x=>x.phase==='done'));
for(const x of a.results.cdrzero)assert.deepEqual({...x,cdr:1200},sling.find(y=>y.seed===x.seed));
assert.equal(a.build.cube.lv,0);assert.deepEqual(a.build.cube.s,[]);assert.deepEqual(a.build.paragon,{});
const cfg=a.experiments.sling;
assert.equal(Object.entries(a.build.talents).filter(([k])=>k.startsWith('st_')).reduce((s,[,v])=>s+v,0),70);
assert.equal(Object.keys(a.build.equip).length,11);
for(const item of Object.values(a.build.equip)){
 assert.equal(item.up,12);assert.equal(item.ga.length,4);assert.equal(item.affixes.length,7);
 assert.equal(item.ilvl*10+item.ix,13100);assert.equal(item.ups,11500);assert(item.ur&&item.uf&&item.bsg);
}
assert.equal(cfg.spd,100);assert.deepEqual(cfg.pg,{});assert(!('cube'in cfg));
console.log(JSON.stringify({passed:true,...a.summary}));
