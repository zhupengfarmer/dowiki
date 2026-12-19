'use strict';
// Maintainer-only: transforms the current recovered tables into player-facing facts.
const fs=require('fs'),path=require('path');
module.exports=function expand(D,p,root){
 const E=D.entries,edges=[],seen=new Set(),sources=[];
 const add=(from,to,kind,note='')=>{if(from===to||!E[from]||!E[to])return;const key=[from,to,kind,note].join('|');if(!seen.has(key)){seen.add(key);edges.push({from,to,kind,note});}};
 for(const [cat,tab]of [['unique',p.wiki_data.UNIQUES],['mythic',p.kon_data.ITEMS],['primal',p.divine_data.WEAPON],['node',p.kit_data.TALENTS],['ascnode',p.kit_data.TALENTS],['support',p.skill_data.SUPPORTS],['life',p.life_data.NODES],['bless',p.bless_data.BLESSINGS],['minion',p.minion_data.MINIONS]])for(const [key,d]of Object.entries(tab))if(E[cat+':'+key])sources.push({id:cat+':'+key,d});
 const skills=Object.entries(p.skill_data.SKILLS);
 const sel=(s,key,d)=>s==='all'||s==='ab:'+key||(d.src&&s==='ab:'+d.src)||s==='kind:'+d.kind||(s.startsWith('tag:')&&(d.tags||[]).includes(s.slice(4)));
 const selNote=s=>s==='all'?'适用全部技能':s.startsWith('kind:')?({basic:'打击',strong:'强技',special:'绝技'}[s.slice(5)]||'技能栏位')+'条件':s.startsWith('tag:')?'需匹配技能标签':'当前技能专属';
 const leaves=(o,f)=>{if(Array.isArray(o)){f(o);o.forEach(x=>leaves(x,f));}else if(o&&typeof o==='object')Object.values(o).forEach(x=>leaves(x,f));};
 const statusRef=(id,d)=>{leaves(d,a=>{if(['st','buff','stmax','pot','spend','st_pop','st_add'].includes(a[0])&&typeof a[1]==='string')add(id,'status:'+a[1],'status',a[0]==='stmax'?'改变最大层数':a[0]==='pot'?'改变状态效果':'状态关联');});const strings=[];const walk=x=>{if(typeof x==='string')strings.push(x);else if(x&&typeof x==='object')Object.values(x).forEach(walk);};walk(d);for(const s of strings){for(const m of s.matchAll(/(?:^|:)(?:st|stacks):([a-z_0-9]+)/g))add(id,'status:'+m[1],'status','满足状态条件时生效');if(s.startsWith('st:'))add(id,'status:'+s.slice(3),'status','状态触发条件');}};
 for(const [key,d]of skills){const id='skill:'+key,e=E[id];e.tags=d.tags||[];e.parent=d.src?'skill:'+d.src:'';e.props=d.props||[];e.stoneDamagePerGL=1;e.growth=Array.from({length:10},(_,i)=>({level:i+1,text:e.template.replace(/\{(\w+)\}/g,(m,k)=>{const a=e.tokens?.[k];return Array.isArray(a)?Number(((a[0]+(a[1]||0)*i)/(a[2]==='%'?100:10000)).toFixed(3))+(a[2]==='%'?'%':a[2]==='s'?' 秒':''):m;})}));
  if(d.src)add(id,'skill:'+d.src,'variant','基础技能');for(const sup of d.sups||[])add('support:'+sup,id,'dedicated','此技能可装辅助');statusRef(id,{hits:d.hits,buffs:d.buffs,rules:d.rules,spend:d.spend});
  for(const hit of d.hits||[])for(const st of hit.st||[])add(id,'status:'+st[0],'status','命中施加状态');for(const buff of d.buffs||[])add(id,'status:'+(Array.isArray(buff)?buff[0]:buff),'status','施放获得增益');if(d.spend)add(id,'status:'+d.spend[0],'status','消耗状态');
 }
 for(const {id,d}of sources){
  if(!id.startsWith('support:'))for(const [key,sk]of skills){
   const compatible=!d.cls||d.cls===sk.cls;
   for(const fx of d.fx||[])if(fx[0]==='amod'&&compatible&&sel(fx[1],key,sk))add(id,'skill:'+key,fx[1].startsWith('ab:')?'dedicated':'conditional',selNote(fx[1]));
   for(const m of d.mods||[]){const k=m[0];if(compatible&&(k===sk.kind+'_bp'||k==='dmg_'+sk.type+'_bp'||(k==='minion_bp'&&(sk.tags||[]).includes('summon'))))add(id,'skill:'+key,'conditional','技能类型或伤害属性匹配；注意效果中的增减取舍');}
   for(const r of d.rules||[]){if(r.sel&&sel(r.sel,key,sk)&&compatible)add(id,'skill:'+key,r.sel.startsWith('ab:')?'dedicated':'conditional',selNote(r.sel)+'；仍需满足效果中的触发条件');leaves(r.do,a=>{if(a[0]==='cast'&&(a[1]===key||a[1]===sk.src))add(id,'skill:'+key,'trigger','触发施放此技能');});}
   // Explicit skill names in effect text cover bespoke key handlers without class-wide guesses.
   const name=sk.src?p.skill_data.SKILLS[sk.src]?.name:sk.name;if(name&&name.length>=6&&new RegExp('(^|[^A-Za-z])'+name.replace(/[.*+?^${}()|[\]\\]/g,'\\$&')+'([^A-Za-z]|$)','i').test(d.desc||''))add(id,'skill:'+key,'dedicated','效果直接提及此技能');
  }
  statusRef(id,{fx:d.fx,rules:d.rules});
  const statPairs=[];for(const m of d.mods||[])if(Array.isArray(m))statPairs.push([m[0],'常驻属性']);for(const f of d.fx||[])if(f[0]==='cstat')for(const m of f[2]||[])statPairs.push([m[0],'满足效果条件后提供']);if(d.stat)statPairs.push([d.stat,'节点成长属性']);
  for(const [stat,note]of statPairs){const mapped={max_hp:'hp',dmg_all_bp:'dmg_bp',mana_regen:'manaregen'}[stat]||stat;add(id,'stat:'+mapped,'stat',note);}
 }
 for(const e of Object.values(E)){if(e.cat==='gem')for(const to of e.related||[])add(e.id,to,'stat','按镶嵌部位生效');if(e.cat==='paragon')for(const to of e.related||[])add(e.id,to,'stat','巅峰每点成长');if(e.cat==='material'&&e.kind==='elixir')for(const [k]of p.defs.ELIXIRS[e.key.slice(7)]?.mods||[])add(e.id,'stat:'+k,'stat','药剂生效期间');}
 // Sigils inherit the actual target effect, not the first few entries of a class.
 const effectEdges=edges.slice();for(const [key,d]of Object.entries(p.sigil_data.SIGILS)){const [t,k]=d.fx.split(':'),effect=({u:'unique',k:'mythic',d:'primal'}[t]||'primal')+':'+k;for(const r of effectEdges.filter(r=>r.from===effect))add('sigil:'+key,r.to,r.kind,r.note);}
 D.relations=edges;
 const defsText=fs.readFileSync(path.join(root,'outputs/recovered/core/defs.gd'),'utf8');const num=k=>{const n=parseInt(defsText.split('const '+k)[1]?.split('=')[1]?.trim(),10);if(!Number.isFinite(n))throw Error('Missing constant '+k);return n;};
 D.affixes={stats:p.defs.ITEM_STATS,pools:p.defs.ITEM_POOLS,rarity:p.defs.RARITY_BONUS_PCT,primary:p.defs.RARITY_PRIMARY,secondary:p.defs.RARITY_SECONDARY,bands:p.forge_data.TIER_BANDS,minIL:p.forge_data.TIER_MIN_IL,capped:Object.keys(p.defs.CAPPED_STAT_KEYS),capIL:num('CAPPED_STAT_IL'),classes:Object.fromEntries(Object.entries(p.defs.CLASSES).map(([k,v])=>[k,{primary:v.primary,ranged:v.ranged}])),classDamage:p.defs.CLASS_DMG_TYPES,classStatus:p.kit_data.CLASS_STATUS,needs:p.defs.STAT_NEEDS,statusKinds:Object.fromEntries(Object.entries(p.kit_data.STATUS).map(([k,d])=>[k,d.kind])),fallback:p.defs.SECONDARY_FALLBACK,greater:p.defs.GREATER_MAX,greaterPct:num('GREATER_PCT')};
 D.acquisition={materials:p.defs.MAT_DROPS.map(([key,level,ppm])=>({id:'material:'+key,level,ppm})),multipliers:p.defs.MAT_DROP_MULT,salvage:p.forge_data.SALVAGE,recipes:[],pools:{}};
 for(const e of Object.values(E))if(e.recipe)D.acquisition.recipes.push({id:e.id,materials:e.recipe});
 p.defs.POTION_HERBS.forEach((r,i)=>{if(Object.keys(r).length)D.acquisition.recipes.push({name:'药水升级 · 第 '+(i+1)+' 档',route:'guide/systems/potions',materials:Object.entries(r).map(([k,count])=>({id:'material:'+k,count}))});});
 for(const pool of p.wiki_data.LEGEND_POOLS)for(const [cls,rows]of Object.entries(pool.cls))for(const [slot,,items]of rows)for(const [key]of items){const dest=D.acquisition.pools['unique:'+key]??=[];dest.push({class:cls,level:pool.min,slot});}
 for(const [group,table]of [['神话装备池',p.wiki_data.MYTHIC_POOL],['原初装备池',p.wiki_data.DIVINE_POOL]])for(const [cls,items]of Object.entries(table))for(const [key]of items){const dest=D.acquisition.pools['unique:'+key]??=[];dest.push({class:cls,level:70,group});}
 // Remove the disabled boss-specific drop branch from ordinary acquisition links.
 for(const e of Object.values(E))if(e.cat==='enemy'&&e.drop){e.loreItem='unique:'+e.drop;e.related=(e.related||[]).filter(id=>id!==e.loreItem);delete e.drop;}
 const avgs=p.desk_data.STAGES.map(st=>{const ids=[...new Set(st.pool.flatMap(g=>g[1].map(a=>a[0])))].filter(k=>p.desk_data.MOBS[k].lead===0);return Math.trunc(ids.reduce((a,k)=>a+(p.desk_data.MOBS[k].hd_hp||p.desk_data.MOBS[k].hp),0)*100/Math.max(1,ids.length));});const ref=avgs.slice(-7).reduce((a,b)=>a+b,0);
 const roundEven=(n,d)=>{const q=Math.trunc(n/d),r=n%d;return q+(r*2>d||(r*2===d&&q%2)?1:0);};
 for(const s of D.stages){const index=(s.zone-1)*7+s.depth-1,st=p.desk_data.STAGES[index],diff=p.defs.DIFFICULTIES[s.diff],baseLvl=st.lvl[0],normalWaves=st.enc-(st.boss.length?1:0),elite=st.elite_bp/10000;
  const norm=s.diff&&p.defs.BALANCE.norm?Math.trunc(Math.trunc(ref*100/7)/Math.max(1,avgs[index])):100;
  const mobXP=(key,lv)=>{const d=p.desk_data.MOBS[key];let n=Math.max(1,roundEven((s.diff&&d.hd_hp>0?d.hd_hp:d.xp_hp||d.hp)*(9+lv),10));if(s.diff&&d.lead===0)n=Math.max(1,Math.trunc(n*norm/100));return n;};
  const weight=st.pool.reduce((a,g)=>a+g[0],0),avgKills=st.pool.reduce((a,g)=>a+g[0]*g[1].reduce((n,m)=>n+m[1],0),0)/weight;
  let xp=0;for(const g of st.pool)for(const [key,count]of g[1]){const low=s.levels[0],high=s.levels[1];let normal=0;for(let lv=low;lv<=high;lv++)normal+=mobXP(key,lv)/(high-low+1);xp+=normalWaves*g[0]/weight*count*((1-elite)*normal+elite*mobXP(key,high));}for(const [key,count]of st.boss)xp+=mobXP(key,s.levels[1])*count;
  const gold=(kind,lv)=>{const d=p.defs.DROPS[kind];return d.gold_bp/10000*d.gold_mult*lv*(1+diff.gold_bp*baseLvl/10000)*diff.gold_pct/100;};
  const goldExpected=normalWaves*((1-elite)*gold('normal',(s.levels[0]+s.levels[1])/2)+elite*gold('elite',s.levels[1]))+(st.boss.length?gold(st.mini?'mini':'boss',s.levels[1]):0);
  s.rewards={keyCost:st.key?1:0,keyGain:st.mini?1:0,normalWaves,averageKills:normalWaves*avgKills+st.boss.reduce((a,m)=>a+m[1],0),baseXP:Math.round(xp*diff.xp_pct/100),baseGold:Math.round(goldExpected),materials:D.acquisition.materials.filter(m=>s.levels[1]>=m.level).map(m=>m.id),itemLevel:s.diff?[p.defs.DIFF_ITEM_LEVEL[s.diff][0]+Math.round((p.defs.DIFF_ITEM_LEVEL[s.diff][1]-p.defs.DIFF_ITEM_LEVEL[s.diff][0])*(baseLvl-1)/69)-10,p.defs.DIFF_ITEM_LEVEL[s.diff][0]+Math.round((p.defs.DIFF_ITEM_LEVEL[s.diff][1]-p.defs.DIFF_ITEM_LEVEL[s.diff][0])*(baseLvl-1)/69)]:[s.levels[0]*10,s.levels[1]*10]};
 }
 D.progressionRules={balance:p.defs.BALANCE};
 const names={AirWarlordDamageUp:'膨胀怒火',EnemyBasicAttackLongerRangeFIre:'远程火焰攻击',EnemyBasicAttackFrost:'冰霜普通攻击',RaptorBleedAttack:'猛禽撕裂攻击',SeparmatBleedAttack:'流血攻击',SnowhillFrostDragonMelee:'冰龙近战攻击',HarpyWindSpell:'鹰身女妖法术弹'};for(const [key,name]of Object.entries(names))if(E['ability:'+key])E['ability:'+key].name=name;
 D.classes.ranger.intro='以弓箭和标记建立远程输出，逐风者强化射击，驯兽师发展召唤，毒猎者围绕毒素构筑。';
 if(!D.classes.ranger.passive.includes('升华方向：'))D.classes.ranger.passive+=' 升华方向：逐风者、驯兽师、毒猎者。';
 for(const e of Object.values(E).filter(e=>e.cat==='status')){const d=p.kit_data.STATUS[e.key]||p.kit_data.BUFFS[e.key]||p.desk_data.ESTATUS[e.key];if(d){e.duration=d.ms||d.duration||0;e.statusKind=d.kind||'';e.stackCap=d.max||d.cap||0;}}
 require('./status-data.cjs')(D,p,root);
 require('./mechanics-notes.cjs')(D);
 require('./damage-scaling-data.cjs')(D,p);
 D.expansion={siteVersion:D.updates[0].siteVersion,relations:edges.length,skillCount:skills.length,stageCount:D.stages.length,statusLinks:D.statusLinks.length};
 return D;
};
