'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'..'),out=path.join(root,'outputs');
const report={date:'2026-12-11',campaigns:[]};
for(const file of fs.readdirSync(out).filter(f=>/^骑士全系统-[a-z]+-\d+(?:-[a-z]+)?\.json$/.test(f)&&!f.includes('smoke')&&!f.endsWith('-state.json'))){
 const d=JSON.parse(fs.readFileSync(path.join(out,file),'utf8')),stem=path.join(out,file.slice(0,-5)),raw=fs.readFileSync(stem+'-ledger.jsonl','utf8'),lines=raw.split(/\r?\n/);
 if(!raw.endsWith('\n'))lines.pop();
 const actions=lines.filter(Boolean).map(x=>JSON.parse(x)).filter(x=>x.tick<=d.final.seconds*10);
 const phases=Array.from({length:7},(_,i)=>{
  const lo=i*10,hi=lo+10,a=actions.filter(a=>a.level>lo&&a.level<=hi),r=d.runs.filter(r=>r.level>lo&&r.level<=hi),spent={},gained={},ops={},byAction={};
  let goldSpent=0,goldCredited=0;
  for(const x of a){const op=x.intent.a;ops[op]=(ops[op]||0)+1;const delta=x.gold_before-x.gold_after;goldSpent+=Math.max(0,delta);goldCredited+=Math.max(0,-delta);byAction[op]=(byAction[op]||0)+Math.max(0,delta);for(const k of new Set([...Object.keys(x.mats_before),...Object.keys(x.mats_after)])){const n=(x.mats_before[k]||0)-(x.mats_after[k]||0);if(n>0)spent[k]=(spent[k]||0)+n;if(n<0)gained[k]=(gained[k]||0)-n;}}
  const upgrades=a.filter(a=>a.intent.a==='upgrade');
  return{range:[lo,hi],goldSpent,goldCredited,byAction,materialsSpent:spent,materialsFromActions:gained,operations:ops,upgradeAttempts:upgrades.length,upgradeSuccess:upgrades.filter(x=>x.outcome.ok).length,upgradeFailure:upgrades.filter(x=>!x.outcome.ok).length,maps:r.length,mapGold:r.reduce((n,r)=>n+r.gold,0),mapXp:r.reduce((n,r)=>n+r.xp,0),mapSeconds:r.reduce((n,r)=>n+r.seconds,0),note:'按动作发生时角色等级归段；70级段包含后续黄昏、血月。地图收益仅已完成图，不含当前未完成图。材料来源仅此列记录动作增量，击杀自然材料不在此列。'};
 });
 report.campaigns.push({file,route:d.route,seed:d.seed,status:d.status,phases});
}
fs.writeFileSync(path.join(out,'骑士分阶段资源账本.json'),JSON.stringify(report,null,2));
console.log(JSON.stringify({campaigns:report.campaigns.length,stages:report.campaigns.length*7}));
