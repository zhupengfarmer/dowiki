'use strict';
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),crypto=require('node:crypto');
const root=require('../scripts/env.cjs').setup();
const dir=path.join(root,'work/logs/strike-0182'),out=path.join(root,'docs/validation/elementalist-strikes-0182');
fs.mkdirSync(out,{recursive:true});
assert(fs.realpathSync(out).toLowerCase().startsWith(path.resolve('E:/codex').toLowerCase()+path.sep));
const names=['dummy0','dummy1','dummy2','heal','sling','sling-extra','arc','arc-extra','rime','rest','cdrzero','routes','ablate0','ablate1','sling80'];
const parse=n=>fs.readFileSync(path.join(dir,n+'.log'),'utf8').split(String.fromCharCode(10)).filter(s=>s.startsWith('{')).map(JSON.parse);
const experiments={},results={};
for(const n of names){
 const c=JSON.parse(fs.readFileSync(path.join(dir,n+'.json'),'utf8')),r=parse(n);
 assert.equal(r.length,c.cases.reduce((sum,v)=>sum+v.skills.length*c.floors.length*c.reps,0),n);
 assert.equal(new Set(r.map(x=>x.id+'|'+(x.n||0)+'|'+(x.seed||0))).size,r.length,n+' duplicates');
 assert(!fs.readFileSync(path.join(dir,n+'-stderr.log'),'utf8').includes('ERROR'),n);
 experiments[n]=c;results[n]=r;
}
const screening=['dummy0','dummy1','dummy2'].flatMap(n=>results[n]);
assert.equal(screening.length,768);assert.equal(new Set(screening.map(x=>x.skill)).size,19);
assert.equal(new Set(screening.map(x=>x.skill+':'+x.weapon)).size,36);
assert(screening.every(x=>x.casts===120&&x.gap===1&&x.speed_min>=100000&&x.phase==='fight'));
let equivalentWeapons=0;
for(const x of screening.filter(x=>x.weapon==='staff')){
 const y=screening.find(y=>y.id===x.id.replace(':staff:',':wand:'));
 assert(y);assert.equal(x.damageQa,y.damageQa);equivalentWeapons++;
}
const sling=[...results.sling,...results['sling-extra']],arc=[...results.arc,...results['arc-extra']];
assert.equal(sling.length,24);assert.equal(arc.length,12);
assert([...sling,...arc,...results.routes].every(x=>x.phase==='done'&&x.speed_min>=100000));
for(const x of results.cdrzero){const y=sling.find(y=>y.seed===x.seed);assert.equal(x.cdr,0);assert.deepEqual({...x,cdr:1200},y);}
experiments.export=experiments.sling;
const build=parse('export')[0];assert.equal(build.cube.lv,0);assert.equal(build.cube.s.length,0);assert.deepEqual(build.paragon,{});
assert.equal(Object.values(build.talents).slice(0).reduce((n,r)=>n+r,0),74);
const stats=g=>({runs:g.length,passed:g.filter(x=>x.phase==='done').length,meanSeconds:g.reduce((s,x)=>s+x.time,0)/g.length,minSeconds:Math.min(...g.map(x=>x.time)),maxSeconds:Math.max(...g.map(x=>x.time)),lowestHpFraction:Math.min(...g.map(x=>x.min)),lowestSpeed:Math.min(...g.map(x=>x.speed_min))});
const native=JSON.parse(fs.readFileSync(path.join(dir,'native-data.json'),'utf8'));
const z=JSON.parse(fs.readFileSync(path.join(root,'work/extracted/lang/zh-CN.json'),'utf8')).src;
const namesZh={};
for(const table of [native.kon,native.uniques,native.divine,native.boards,native.skills,native.supports,native.talents,native.blessings])for(const[k,v]of Object.entries(table))if(v.name)namesZh[k]=z[v.name]||v.name;
const sum={screenCases:768,skillVariants:19,weaponPairs:36,equivalentWeaponComparisons:equivalentWeapons,fullNativeRuns:names.filter(n=>!n.startsWith('dummy')).reduce((s,n)=>s+results[n].length,0),sling:stats(sling),arc:stats(arc),routes:stats(results.routes),zeroCdrIdentical:6};
const archive={game:'0.53.182',date:'2026-12-25',provenance:JSON.parse(fs.readFileSync(path.join(dir,'provenance.json'),'utf8')),scope:'Unmodified original Sim rules; generated theoretical equipment and isolated independent floors. No player save, cube, paragon or online play. Dummy diagnostics are not clears.',summary:sum,experiments,results,build,namesZh};
fs.writeFileSync(path.join(out,'data.json'),JSON.stringify(archive,null,2));
const sha=f=>crypto.createHash('sha256').update(fs.readFileSync(f,'utf8').replaceAll(String.fromCharCode(13,10),String.fromCharCode(10))).digest('hex');
fs.writeFileSync(path.join(out,'manifest.json'),JSON.stringify({hashEncoding:'UTF-8 with CRLF normalized to LF',dataSha256:sha(path.join(out,'data.json')),sources:Object.fromEntries(['work/strike-0182.gd','work/strike-dump-0182.gd','work/prepare-strike-0182.cjs','work/run-strike-0182.ps1'].map(f=>[f,sha(path.join(root,f))])),summary:sum},null,2));
console.log(JSON.stringify(sum));
