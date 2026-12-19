const fs=require('fs'),path=require('path'),assert=require('assert');
const [source,dest]=process.argv.slice(2);assert(source&&dest&&!fs.existsSync(dest+'-state.json'));
assert(fs.realpathSync(path.dirname(dest)).replaceAll('\\','/').toLowerCase().startsWith('e:/codex/'));
const saved=JSON.parse(fs.readFileSync(source+'-state.json'));
const lines=fs.readFileSync(source+'-ledger.jsonl','utf8').trim().split(/\r?\n/).map(x=>JSON.parse(x)).filter(x=>x.tick<=saved.state.tick);
saved.record.lineage={source:source+'-state.json',sourceTick:saved.state.tick,reason:'Natural earned checkpoint continuation; exact state/resources retained.'};
fs.writeFileSync(dest+'-state.json',JSON.stringify(saved));fs.writeFileSync(dest+'.json',JSON.stringify(saved.record,null,2));fs.writeFileSync(dest+'-ledger.jsonl',lines.map(x=>JSON.stringify(x)).join('\n')+'\n');
console.log({source,dest,tick:saved.state.tick,gold:saved.state.hero.gold});
