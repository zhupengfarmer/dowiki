'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=path.resolve(__dirname,'../..'),b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,'outputs/攻略站/data.js'),'utf8'),b);const D=b.window.WIKI_DATA;
const parsed=JSON.parse(fs.readFileSync(path.join(root,'work/attributes/parsed-tables.json'))),P=require('./elementalist-plans.json'),fail=[],checks=[];
function check(name,pass){checks.push({name,pass:!!pass});if(!pass)fail.push(name);}
const g=D.guides.elementalist;
check('eight stages',g.phases.length===8);
for(const [i,p]of g.phases.entries()){
 const count=p.nodes.reduce((n,x)=>n+x.rank,0);check('point budget '+i,count===p.level);
 const counts={},ranks={};for(const id of P[p.plan].order.slice(0,p.level)){const t=parsed.kit_data.TALENTS[id],board=D.entries['node:'+id].board;check('legal ordinary point '+i+' '+id+' '+(ranks[id]||0),(counts[board]||0)>=t.req&&(ranks[id]||0)<t.max);counts[board]=(counts[board]||0)+1;ranks[id]=(ranks[id]||0)+1;}
 const special={};for(const id of p.specialOrder){const board=D.entries[id].board;special[board]=(special[board]||0)+1;check('legal special '+i+' '+id,special[board]<=(board===p.boards[0]?Math.floor(counts[board]/15):counts[board]>=15?1:0));}
 const ap=[20,30,40,55,70].filter(l=>l<=p.level).length;check('ascendancy budget '+i,p.ascNodes.length===ap+1);
 check('four skill slots '+i,p.skills.length===4);for(const [slot,s]of p.skills.entries())if(s){const d=D.entries[s.id];check('skill unlocked '+i+' '+slot,d.level<=p.level);for(const sid of p.supports[slot])check('support unlocked '+i+' '+sid,D.entries[sid].level<=p.level);}
 check('six progression systems '+i,p.systems.length===6);
 check('standalone page '+i,fs.existsSync(path.join(root,'outputs/攻略站/guide/elementalist/'+i+'/index.html')));
}
check('public guide excludes internals',!/screen2-|natural-prism|refit-targets|res:\/\/|recovered|模拟日志|验证过程/.test(JSON.stringify(g)));
const result={siteVersion:D.updates[0].siteVersion,gameVersion:D.version,passed:checks.filter(x=>x.pass).length,total:checks.length,fail,checks};fs.writeFileSync(path.join(root,'work/logs/elementalist-content-checks.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({passed:result.passed,total:result.total,fail}));if(fail.length)process.exitCode=1;
