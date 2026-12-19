'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=path.resolve(__dirname,'../..'),b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,'outputs/攻略站/data.js'),'utf8'),b);const D=b.window.WIKI_DATA;
const parsed=JSON.parse(fs.readFileSync(path.join(root,'work/attributes/parsed-tables.json'))),P=require('./ranger-plans.json'),fail=[],checks=[];
function check(name,pass){checks.push({name,pass:!!pass});if(!pass)fail.push(name);}
const g=D.guides.ranger;
check('eight stages',g.phases.length===8);
for(const [i,p]of g.phases.entries()){
 const count=p.nodes.reduce((n,x)=>n+x.rank,0);check('point budget '+i,count===p.level);
 const counts={},ranks={};for(const id of P[p.plan].order.slice(0,p.level)){const t=parsed.kit_data.TALENTS[id],board=D.entries['node:'+id].board;check('legal ordinary point '+i+' '+id+' '+(ranks[id]||0),(counts[board]||0)>=t.req&&(ranks[id]||0)<t.max);counts[board]=(counts[board]||0)+1;ranks[id]=(ranks[id]||0)+1;}
 const special={};for(const id of p.specialOrder){const board=D.entries[id].board;special[board]=(special[board]||0)+1;check('legal special '+i+' '+id,special[board]<=(board===p.boards[0]?Math.floor(counts[board]/15):counts[board]>=15?1:0));}
 const ap=[20,30,40,55,70].filter(l=>l<=p.level).length;check('ascendancy budget '+i,p.ascNodes.length===ap+1);
 check('four skill slots '+i,p.skills.length===4);for(const [slot,s]of p.skills.entries())if(s){const d=D.entries[s.id],raw=parsed.skill_data.SKILLS[s.id.slice(6)];check('skill unlocked '+i+' '+slot,d.level<=p.level);check('skill class and slot '+i+' '+slot,raw.cls==='ranger'&&raw.kind===(slot===0?'basic':slot===1?'strong':'special'));check('weapon available '+i+' '+slot,raw.wt.some(w=>D.classes.ranger.weapon.includes(w)));for(const sid of p.supports[slot]){check('support unlocked '+i+' '+sid,D.entries[sid].level<=p.level);check('support family fits '+i+' '+sid,raw.sups.includes(sid.slice(8)));}}
 const ascRows=p.ascNodes.map(id=>parsed.kit_data.TALENTS[id.slice(8)]).filter(Boolean);check('terminal ascendancy exclusive '+i,ascRows.filter(n=>n.row===4).length<=1);for(const n of ascRows.filter(n=>n.row>1))check('ascendancy prerequisite '+i+' '+n.row,ascRows.some(x=>x.row===n.row-1));
 if(p.defensiveStars){const a=p.defensiveStars,ac={},ar={};check('defensive point budget '+i,a.nodes.reduce((n,x)=>n+x.rank,0)===p.level&&a.pointOrder.length===p.level);for(const x of a.pointOrder){const id=x.id.slice(5),t=parsed.kit_data.TALENTS[id],bd=D.entries[x.id].board;check('defensive ordinary point '+i+' '+x.level,(ac[bd]||0)>=t.req&&(ar[id]||0)<t.max&&x.rank===(ar[id]||0)+1);ac[bd]=(ac[bd]||0)+1;ar[id]=(ar[id]||0)+1;}const sc={};for(const id of a.specials){const bd=D.entries[id].board;sc[bd]=(sc[bd]||0)+1;check('defensive special '+i+' '+id,sc[bd]<=(bd===a.boards[0]?Math.floor(ac[bd]/15):(ac[bd]||0)>=15?1:0));}}
 check('six progression systems '+i,p.systems.length===6);
 check('standalone page '+i,fs.existsSync(path.join(root,'outputs/攻略站/guide/ranger/'+i+'/index.html')));
}
check('public guide excludes internals',!/screen2-|natural-prism|refit-targets|res:\/\/|recovered|模拟日志|验证过程/.test(JSON.stringify(g)));
const result={siteVersion:D.updates[0].siteVersion,gameVersion:D.version,passed:checks.filter(x=>x.pass).length,total:checks.length,fail,checks};fs.writeFileSync(path.join(root,'work/logs/ranger-content-checks.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({passed:result.passed,total:result.total,fail}));if(fail.length)process.exitCode=1;
