"use strict";
const fs=require("fs"),assert=require("assert");
const median=x=>{x=x.slice().sort((a,b)=>a-b);return x.length?(x[Math.floor((x.length-1)/2)]+x[Math.floor(x.length/2)])/2:null;};
const read=m=>{const f=`outputs/武僧测试-${m}.json`;return fs.existsSync(f)?JSON.parse(fs.readFileSync(f,"utf8")):null;};
const data={checkpoint:read("checkpoint"),extended:read("extended"),early_mace:read("early_mace"),refined70:read("refined70"),campaign:read("campaign"),guided:read("guided"),validate:read("validate")};
const refinedDone=data.refined70?.checkpoints.length===267;
const g=new Map();
for(const [mode,dat]of Object.entries(data))if(["checkpoint","extended","refined70"].includes(mode)&&dat)for(const r of dat.checkpoints){if(mode!=="refined70"&&r.level===70&&refinedDone)continue;if(mode==="refined70"&&!refinedDone)continue;const key=JSON.stringify([r.level,r.basic,r.strong,r.asc,r.main||"titan",r.specials||["mk_skin",r.level>=20?"mk_charge":""]]);if(!g.has(key))g.set(key,[]);if(!g.get(key).some(x=>x.seed===r.seed))g.get(key).push(r);}
const rows=Array.from(g.values()).map(a=>{const r=a[0],ok=a.filter(x=>x.status==="cleared");return {level:r.level,basic:r.basic,strong:r.strong,asc:r.asc,main:r.main||"titan",specials:r.specials||["mk_skin",r.level>=20?"mk_charge":""],n:a.length,cleared:ok.length,seconds:median(ok.map(x=>x.seconds)),bossSeconds:median(ok.map(x=>x.boss_seconds)),minHPPct:median(a.map(x=>100*Math.max(0,x.min_hp)/x.start_stats.max_hp)),maxHitPct:median(a.map(x=>100*x.max_hit/x.start_stats.max_hp)),potions:median(a.map(x=>x.potions)),hp:median(a.map(x=>x.start_stats.max_hp)),hit:median(a.map(x=>x.start_stats.hit)),minSeconds:ok.length?Math.min(...ok.map(x=>x.seconds)):null,maxSeconds:ok.length?Math.max(...ok.map(x=>x.seconds)):null};});
rows.sort((a,b)=>a.level-b.level||(b.cleared/b.n)-(a.cleared/a.n)||(a.seconds??1e12)-(b.seconds??1e12));
const campaigns=[];for(const mode of ["campaign","guided"])if(data[mode])for(const r of data[mode].campaigns)campaigns.push({mode,seed:r.seed,route:r.route,status:r.status,seconds:r.final.seconds,level:r.final.level,deaths:r.final.deaths,furthest:r.clears.at(-1),checkpoints:r.snapshots.map(s=>({level:s.level,seconds:s.seconds,zone:s.zone,depth:s.depth,deaths:s.deaths,hp:s.stats.max_hp,hit:s.stats.hit,stoneLevels:s.stones.map(x=>x?.gl||null)}))});
const summary={date:"2026-12-10",refinedDone,rows,campaigns,counts:Object.fromEntries(Object.entries(data).map(([k,v])=>[k,v?(v.checkpoints?.length||v.campaigns?.length||v.validation?.length||0):0])),errors:Object.fromEntries(Object.entries(data).map(([k,v])=>[k,v?.errors||[]]))};
fs.writeFileSync("outputs/武僧测试汇总.json",JSON.stringify(summary,null,2));
for(const lvl of [10,20,30,40,50,60,70])console.log(lvl,JSON.stringify(rows.filter(r=>r.level===lvl).slice(0,5)));
console.log("CAMPAIGNS",JSON.stringify(campaigns));console.log("COUNTS",summary.counts);console.log("ERRORS",Object.fromEntries(Object.entries(summary.errors).map(([k,v])=>[k,v.length])));
