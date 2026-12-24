'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const root=path.resolve(__dirname,'..'),dir=path.join(root,'work/tests/ooze-audit-0182');
if(!fs.realpathSync(root).toLowerCase().startsWith('e:\\codex\\'))throw Error('Storage root');
const logs=path.join(root,'work/logs/ooze-audit-20261224');
fs.mkdirSync(logs,{recursive:true});
const sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const manifests=[];
const read=name=>{
  const filename=path.join(dir,'logs',name+'.log'),buf=fs.readFileSync(filename),text=buf.toString('utf8');
  if(/SCRIPT ERROR|ERROR:/.test(text))throw Error('Native error: '+name);
  fs.copyFileSync(filename,path.join(logs,name+'.log'));
  manifests.push({name:name+'.log',sha256:sha(buf)});
  return text.split(/\r?\n/);
};
const runs={};
for(const [name,expected] of [['screen',168],['weapons',36],['combined',216],['final-weapon',72]]){
  runs[name]=read(name).filter(x=>x.startsWith('{"attacks"')).map(JSON.parse);
  if(runs[name].length!==expected)throw Error(`${name}: expected ${expected} rows, found ${runs[name].length}`);
}
const summarize=arr=>{
  const out=[];
  for(const key of [...new Set(arr.map(x=>x.id+':'+x.n))]){
    const r=arr.filter(x=>x.id+':'+x.n===key),pass=r.filter(x=>x.phase==='done');
    const mean=k=>r.reduce((a,x)=>a+x[k],0)/r.length;
    out.push({id:r[0].id,floor:r[0].n,runs:r.length,pass:pass.length,meanSeconds:pass.reduce((a,x)=>a+x.time,0)/pass.length,
      meanHp:mean('avg_hp'),above95Share:mean('hp95'),below50Share:mean('hp50'),
      meanBelow50Seconds:r.reduce((a,x)=>a+x.hp50*x.time,0)/r.length,
      sampledMinHp:Math.min(...r.map(x=>x.min)),fatalSaves:r.reduce((a,x)=>a+x.saved,0),
      hp:r[0].hp,curses:[...new Set(r.map(x=>x.curse))]});
  }
  return out;
};
const summary=Object.fromEntries(Object.entries(runs).map(([k,v])=>[k,summarize(v)]));
const probes={};
for(const name of ['probe-screen','probe-combined','probe-weapon']){
  probes[name]=read(name).filter(x=>/^(PROBE|PARTS|HIT) /.test(x)).map(x=>{
    const pos=x.indexOf(' ');
    return {kind:x.slice(0,pos),...JSON.parse(x.slice(pos+1).replace(/"damage":(\d+)/g,'"damage":"$1"'))};
  });
}
const records=[...summary.combined,...summary['final-weapon']];
for(const r of records){
  const b=records.find(x=>x.id==='BASE'&&x.floor===r.floor);
  r.timeReductionPct=(1-r.meanSeconds/b.meanSeconds)*100;
  r.below50ShareReductionPct=(1-r.below50Share/b.below50Share)*100;
}
const baseHits=probes['probe-combined'].filter(x=>x.kind==='HIT'&&x.id==='BASE');
const damage=[];
for(const name of ['probe-screen','probe-combined','probe-weapon'])for(const r of probes[name].filter(x=>x.kind==='HIT')){
  const b=baseHits.find(x=>x.shield===r.shield);
  damage.push({...r,gainPct:(Number(r.damage)/Number(b.damage)-1)*100});
}
const prov=JSON.parse(fs.readFileSync(path.join(root,'work/logs/game-update-20261223/source-provenance.json')));
const verified=prov.verified.map(v=>{
  const p=path.join(root,'work/tests/monster-0182',v.path.replace(/\.gdc$/,'.gd'));
  const hash=sha(fs.readFileSync(p));
  if(hash!==v.recovered)throw Error('Native fixture changed: '+v.path);
  return {path:v.path,recoveredSha256:hash};
});
for(const name of ['screen.json','combined.json','weapons.json','final-weapon.json','provenance.json'])fs.copyFileSync(path.join(dir,name),path.join(logs,name));
fs.writeFileSync(path.join(logs,'runs.json'),JSON.stringify(runs,null,2)+'\n');
const result={date:'2026-12-24',game:'0.53.182',steamBuild:prov.steamBuild,runCount:Object.values(runs).reduce((n,r)=>n+r.length,0),
  input:JSON.parse(fs.readFileSync(path.join(dir,'provenance.json'))),nativeFixture:verified,logManifests:manifests,summary,damage,probes,
  limits:['High gear model from the previous report, not a player save.',
    'Isolated hits fix spread and force critical strike; Stonebreaker variants start at eight Sunder stacks.',
    'Deep Abyss charm conditional is active in the tested Bloodmoon/endless mode.',
    'Health sampled after each 0.1 second simulation step; heals within a step may hide an earlier dip.',
    'Pass fractions are finite samples of separate floor attempts, not guaranteed continuous climb completion.']};
fs.writeFileSync(path.join(root,'outputs/雷软泥BD乘区复核数据-0.53.182.json'),JSON.stringify(result,null,2)+'\n');
console.log(JSON.stringify({runs:result.runCount,verifiedCoreScripts:verified.length,validation:records,damage:damage.filter(x=>['G','E','GE','GER','GERW'].includes(x.id)&&x.shield)},null,2));
