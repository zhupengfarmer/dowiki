'use strict';
// Exact weighted expectation, using the previously verified game-generated XP panels.
const gcd=(a,b)=>b?gcd(b,a%b):a;
function q(n,d=1n){n=BigInt(n);d=BigInt(d);const g=gcd(n<0n?-n:n,d);return {n:n/g,d:d/g};}
const add=(a,b)=>q(a.n*b.d+b.n*a.d,a.d*b.d),mul=(a,b)=>q(a.n*b.n,a.d*b.d),sub=(a,b)=>add(a,q(-b.n,b.d)),mean=xs=>mul(xs.reduce(add,q(0)),q(1,xs.length)),num=a=>Number(a.n)/Number(a.d);
function rounded(n,d){n=BigInt(n);d=BigInt(d);const whole=n/d,rem=n%d;return Number(whole+(rem*2n>d||rem*2n===d&&whole%2n===1n?1n:0n));}
module.exports=function stageXP(D,P){
 const audits=[];
 for(const s of D.stages){
  const st=P.desk_data.STAGES[(s.zone-1)*7+s.depth-1],pct=D.monsterAtlas.rules.difficulty[s.diff].xp_pct,top=s.levels[1],elite=q(st.elite_bp,10000),regular=q(10000-st.elite_bp,10000),weight=st.pool.reduce((n,g)=>n+g[0],0),waves=st.enc-(st.boss.length?1:0);
  const record=(id,last)=>{const r=D.entries['enemy:'+id].monsterData.encounters.find(r=>r.diff===s.diff&&r.zone===s.zone&&r.depth===s.depth&&r.last===last);if(!r)throw Error('Missing monster appearance '+[id,s.diff,s.zone,s.depth,last]);return r;};
  const raw=(id,last,grade,level)=>{const v=record(id,last).variants.find(v=>!v.cor&&v.grade===grade&&v.originLevel===level);if(!v)throw Error('Missing panel '+[id,grade,level]);return v.xp;};
  let normal=q(0),eliteWave=q(0),rareExtra=q(0),panelNormal=q(0),panelElite=q(0),panelRare=q(0);const packs=[];
  const chance=record(st.pool[0][1][0][0],false).rareChance,rare=q(chance,10000);
  for(const [w,pack]of st.pool){
   const count=pack.reduce((n,row)=>n+row[1],0),pw=q(w,weight);let ordinary=q(0),elitePack=q(0),delta=q(0),rawOrdinary=q(0),rawElite=q(0),rawDelta=q(0);
   for(const [id,count]of pack){
    const levels=Array.from({length:top-s.levels[0]+1},(_,i)=>s.levels[0]+i),xs=levels.map(lv=>raw(id,false,'normal',lv)),base=mean(xs.map(x=>q(rounded(x*pct,100)))),champ=mean(xs.map(x=>q(rounded(x*3*pct,100))));
    const eliteXP=raw(id,false,'elite',top);ordinary=add(ordinary,mul(q(count),base));elitePack=add(elitePack,q(count*rounded(eliteXP*pct,100)));delta=add(delta,mul(q(count),sub(champ,base)));
    const xm=mean(xs.map(x=>q(x)));rawOrdinary=add(rawOrdinary,mul(q(count),xm));rawElite=add(rawElite,q(count*eliteXP));rawDelta=add(rawDelta,mul(q(count*2),xm));
   }
   delta=mul(delta,q(1,count));rawDelta=mul(rawDelta,q(1,count));normal=add(normal,mul(pw,ordinary));eliteWave=add(eliteWave,mul(pw,elitePack));rareExtra=add(rareExtra,mul(pw,delta));panelNormal=add(panelNormal,mul(pw,rawOrdinary));panelElite=add(panelElite,mul(pw,rawElite));panelRare=add(panelRare,mul(pw,rawDelta));packs.push({weight:w,count,ordinary:num(ordinary),elite:num(elitePack),rareExtra:num(delta)});
  }
  let fixed=q(0),rawFixed=q(0);for(const [id,count]of st.boss){const xp=raw(id,true,'normal',top);fixed=add(fixed,q(count*rounded(xp*pct,100)));rawFixed=add(rawFixed,q(count*xp));}
  const poolBase=mul(q(waves),add(mul(regular,normal),mul(elite,eliteWave))),rareBonus=mul(q(waves),mul(regular,mul(rare,rareExtra))),total=add(add(poolBase,rareBonus),fixed);
  const rawSum=add(mul(q(waves),add(add(mul(regular,panelNormal),mul(elite,panelElite)),mul(regular,mul(rare,panelRare)))),rawFixed);
  s.rewards.baseXP=rounded(total.n,total.d);
  s.rewards.expectedXP={mean:num(total),rounded:s.rewards.baseXP,panelMean:num(rawSum),difficultyPct:pct,normalWaves:waves,eliteChance:st.elite_bp,rareChance:chance,scope:'standard',includes:['random-packs','random-levels','elite-waves','rare-promotion','fixed-wave','difficulty-rate'],excludes:['player-xp','level-gap','early-level-boost','corruption','repeat-revival']};
  audits.push({diff:s.diff,zone:s.zone,depth:s.depth,oldBaseXP:null,numerator:String(total.n),denominator:String(total.d),mean:num(total),rounded:s.rewards.baseXP,panelMean:num(rawSum),poolBase:num(poolBase),rareBonus:num(rareBonus),fixed:num(fixed),packs});
 }
 return audits;
};
