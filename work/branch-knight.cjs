'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert');
const root=fs.realpathSync(path.resolve(__dirname,'..'));assert(root.replaceAll(String.fromCharCode(92),'/').toLowerCase().startsWith('e:/codex/'));
const seed=process.argv[2]||'1103',tag=process.argv[3]||'ward',basePrefix=path.join(root,'outputs/骑士全系统-ironwall-'+seed),prefix=basePrefix+(process.argv[4]?'-'+process.argv[4]:''),dest=basePrefix+'-'+tag;
assert(!fs.existsSync(dest+'-state.json'),'Existing branch');
let saved,lines;
for(let i=0;i<50;i++){try{saved=JSON.parse(fs.readFileSync(prefix+'-state.json','utf8'));const raw=fs.readFileSync(prefix+'-ledger.jsonl','utf8');lines=raw.split(/\r?\n/).filter(Boolean).map(x=>JSON.parse(x)).filter(a=>a.tick<=saved.state.tick);const spent=lines.reduce((n,a)=>n+Math.max(0,a.gold_before-a.gold_after),0),pouch=lines.filter(a=>a.intent.a==='pouch_open').reduce((n,a)=>n+Math.max(0,a.gold_after-a.gold_before),0);assert.equal(saved.record.final.income+pouch-spent,saved.state.hero.gold);break;}catch(e){if(i===49)throw e;Atomics.wait(new Int32Array(new SharedArrayBuffer(4)),0,0,100);}}
saved.record.lineage={source:prefix+'-state.json',sourceTick:saved.state.tick,tag,reason:'Counterfactual continuation of an earned natural checkpoint; no resource/gear modification.'};
fs.writeFileSync(dest+'-state.json',JSON.stringify(saved));fs.writeFileSync(dest+'.json',JSON.stringify(saved.record,null,2));fs.writeFileSync(dest+'-ledger.jsonl',lines.map(a=>JSON.stringify(a)).join('\n')+'\n');
const log=path.join(root,'work/logs/knight-branch-'+seed+'-'+tag+'.json');fs.writeFileSync(log,JSON.stringify(saved.record.lineage,null,2));
console.log(JSON.stringify({dest,level:saved.state.hero.lvl,tick:saved.state.tick,ledger:lines.length,gold:saved.state.hero.gold}));
