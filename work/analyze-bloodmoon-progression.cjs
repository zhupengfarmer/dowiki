// Static progression model. Reads recovered data; never executes the game.
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert');
const root=path.resolve(__dirname,'..');
assert(/^E:\\codex\\/i.test(fs.realpathSync(root)));
const t=JSON.parse(fs.readFileSync(path.join(root,'work/attributes/parsed-tables.json'),'utf8'));
const data=JSON.parse(fs.readFileSync(path.join(root,'outputs/副本与BD数据.json'),'utf8'));
const D=t.defs;
function rate(kind,tier,diff,z,d){const g=diff*70+(z-1)*7+d-1,start=D.SIGIL_START[tier];if(g<start)return 0;return Math.trunc(Math.min(D.SIGIL_CAP_PPM[kind],D.SIGIL_BASE_PPM[kind]+100*(g-start))*D.SIGIL_TIER_PCT[tier]/100)/1e6;}
function actualRates(kind,s){const p5=rate(kind,5,s.diff,s.zone,s.depth),p4=rate(kind,4,s.diff,s.zone,s.depth),p3=rate(kind,3,s.diff,s.zone,s.depth);return {legendary:(1-p5)*(1-p4)*p3,mythic:(1-p5)*p4,primal:p5};}
function summarize(stages){
 const totals={maps:stages.length,waves:0,expectedKills:0,expectedSigils:{legendary:0,mythic:0,primal:0},championHPIncluded:true,expectedSumHP:0,expectedFullAOEHP:0};
 const rows=[];
 for(const s of stages){
  const normalWaves=s.waves-(s.boss.length?1:0),elite=s.elite_bp/1e4;
  const row={zone:s.zone,depth:s.depth,waves:s.waves,expectedKills:0,sumHP:0,fullAOEHP:0,sigils:{legendary:0,mythic:0,primal:0}};
  const add=(mobs,factor,kind,champ=false)=>{
   const hp=mobs.flatMap(m=>Array(m.count).fill(m.values[1].hp)),sum=hp.reduce((a,b)=>a+b,0),max=Math.max(...hp);
   let expectedSum=sum,expectedMax=max;
   if(champ){const variants=Object.values(D.TRAITS).map(tr=>2.2*(tr.hp||100)/100);const p=s.diff===2?.23:s.diff===1?.2:0;let sx=0,mx=0;for(let i=0;i<hp.length;i++)for(const mult of variants){sx+=sum+hp[i]*(mult-1);mx+=Math.max(...hp.map((v,j)=>j===i?Math.trunc(v*mult):v));}expectedSum=(1-p)*sum+p*sx/(hp.length*variants.length);expectedMax=(1-p)*max+p*mx/(hp.length*variants.length);}
   if(kind==='elite'){expectedSum=sum*3;expectedMax=max*3;}
   row.sumHP+=factor*expectedSum;row.fullAOEHP+=factor*expectedMax;
   for(const m of mobs){const k=kind==='final'?(m.lead===2?'boss':m.lead===1?'mini':'normal'):kind;const rr=actualRates(k,s);row.expectedKills+=factor*m.count;for(const key of Object.keys(rr))row.sigils[key]+=factor*m.count*rr[key];}
  };
  const weights=s.pool.reduce((n,p)=>n+p[0],0);
  for(let i=0;i<s.pool.length;i++){const mobs=s.mobs.filter(m=>m.kind==='pool'&&m.pack===i+1),f=normalWaves*s.pool[i][0]/weights;add(mobs,f*(1-elite),'normal',s.diff>0);if(elite)add(mobs,f*elite,'elite');}
  if(s.boss.length)add(s.mobs.filter(m=>m.kind==='final'),1,'final');
  rows.push(row);totals.waves+=s.waves;totals.expectedKills+=row.expectedKills;totals.expectedSumHP+=row.sumHP;totals.expectedFullAOEHP+=row.fullAOEHP;for(const key of Object.keys(row.sigils))totals.expectedSigils[key]+=row.sigils[key];
 }
 totals.waitSeconds=2*totals.maps+2.5*(totals.waves-totals.maps)+4*(totals.maps-1);
 totals.constantDPSReference=[1e6,3e6,1e7,3e7].map(dps=>({dps,fullAOEHours:(totals.waitSeconds+totals.expectedFullAOEHP/dps)/3600,serialSingleTargetHours:(totals.waitSeconds+totals.expectedSumHP/dps)/3600}));
 return {totals,rows};
}
const bloodmoon=summarize(data.stages.filter(s=>s.diff===2));
const grotto=summarize(data.stages.filter(s=>s.diff===0&&s.zone===3));
const pools={};
for(const cls of ['elementalist','monk','ranger','mage','assassin','knight']){const all=Object.values(t.sigil_data.SIGILS).filter(s=>s.t===3&&s.min<=70),own=all.filter(s=>!s.cls.length||s.cls.includes(cls));const p=.7/own.length+.3/all.length;pools[cls]={all:all.length,own:own.length,pSpecificNative:p,meanLegendaryDraws:1/p,medianDraws:Math.ceil(Math.log(.5)/Math.log(1-p)),p90Draws:Math.ceil(Math.log(.1)/Math.log(1-p)),meanBuyFlame:5/p};}
const rates=[{diff:2,zone:1,depth:1},{diff:2,zone:10,depth:7},{diff:0,zone:3,depth:1},{diff:0,zone:3,depth:7}].map(s=>({...s,kinds:Object.fromEntries(['normal','elite','mini','boss'].map(k=>[k,{raw:Object.fromEntries([3,4,5].map(t=>[t,rate(k,t,s.diff,s.zone,s.depth)])),actual:actualRates(k,s)}]))}));
assert.equal(bloodmoon.totals.maps,70);assert.equal(bloodmoon.totals.waves,703);assert.equal(grotto.totals.maps,7);assert.equal(grotto.totals.waves,72);assert.equal(rate('normal',3,2,1,1),.0143);assert.equal(rate('normal',5,0,3,7),0);assert.equal(pools.monk.all,146);assert.equal(bloodmoon.totals.waitSeconds,1998.5);
const boss=data.stages.find(s=>s.diff===2&&s.zone===10&&s.depth===7).mobs.find(m=>m.kind==='final'&&m.lead===2);
const bosses=[1,3,5,7,10].map(z=>{const s=data.stages.find(s=>s.diff===2&&s.zone===z&&s.depth===7);return {zone:z,mobs:s.mobs.filter(m=>m.kind==='final').map(m=>({name:m.name,count:m.count,hp:m.values[1].hp,dmg:m.values[1].dmg,lead:m.lead}))};});
const result={version:data.version,scope:'Local recovered client 0.53.142, no server or character snapshot. Expectations, not observed drop counts or build DPS. HP references ignore ward/leech/heals, dodge, skill cooldowns, movement, boss immunity and deaths.',bloodmoon,grotto,pools,rates,bosses,finalBossHP:boss.values[1].hp};
fs.writeFileSync(path.join(root,'outputs/血月开荒测算.json'),JSON.stringify(result,null,2)+'\n');
console.log(JSON.stringify({bloodmoon:bloodmoon.totals,grotto:grotto.totals,pools,rates,bosses},null,2));
