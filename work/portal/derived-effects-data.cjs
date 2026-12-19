'use strict';
const crypto=require('crypto');
module.exports=function derivedEffects(D,P){
 const E=D.entries,original=Object.values(E).filter(e=>e.cat!=='effect'),effects=[],edges=[],mapped=new Map();
 const unique=a=>[...new Set(a)],digest=s=>crypto.createHash('sha256').update(s).digest('hex').slice(0,12);
 const signature=c=>JSON.stringify([c.route,c.type,c.base,c.part||'']);
 const edge=(from,to,note,kind='trigger')=>{if(from!==to&&E[from]&&E[to])edges.push({from,to,note,kind});};
 const source=(effect,id,note)=>{if(id!==effect.id&&E[id]&&!effect.effectSources.some(s=>s.id===id&&s.note===note))effect.effectSources.push({id,note});};
 const create=(key,name,owner,component,kind,notes=[])=>{
  const id='effect:'+key;if(E[id])return E[id];
  const e={id,key,cat:'effect',name,route:'enemies/effect/'+key,image:owner.image,desc:(component?.base||owner.desc)+' '+(component?.trigger||''),related:[owner.id],effectKind:kind,effectOwner:owner.id,effectSources:[],effectOutputs:[],damageScaling:{components:component?[{...component,title:name,notes:[...(component.notes||[]),...notes]}]:[],modifiers:[],links:[owner.id],summary:'本效果单独说明触发、实际伤害加成与后续效果；不把上一段伤害的加成直接复制过来。'}};
  E[id]=e;effects.push(e);source(e,owner.id,'直接承载本效果');return e;
 };
 for(const e of original.filter(e=>e.cat==='status')){
  const def=P.kit_data.STATUS[e.key]||P.kit_data.BUFFS[e.key];if(!def)continue;
  for(const c of e.damageScaling?.components||[]){
   if(['dot','reaction','hit'].includes(c.route))continue;
   const kind=def.full?'full':c.route==='thornsPulse'?'thorns':def.burst?'burst':'pulse';
   const key=e.key==='tremor'&&kind==='full'?'aftershock':e.key==='knell'&&kind==='full'?'knell-toll':e.key+'-'+kind;
   const name=key==='aftershock'?'余震':key==='knell-toll'?'丧钟爆鸣':e.name+' · '+({burst:'结束爆炸',pulse:'周期伤害',thorns:'附加荆棘',full:'满层爆发'}[kind]);
   const fx=create(key,name,e,c,kind);mapped.set(e.id+'|'+signature(c),fx.id);
   if(def.full?.st)fx.effectOutputs.push('status:'+def.full.st);
   if(kind==='burst'&&def.burst.st)fx.effectOutputs.push('status:'+def.burst.st);
   if(kind==='pulse'&&def.pulse.st)fx.effectOutputs.push('status:'+def.pulse.st);
   edge(e.id,fx.id,kind==='full'?'层数从阈值以下达到满层':kind==='burst'?'增益结束；护盾破裂也可能使其结束':'增益存在且进入对应周期');
  }
 }
 for(const e of original.filter(e=>!e.damageScaling?.inherited)){
  for(const [i,c]of (e.damageScaling?.components||[]).entries()){
   if(['hit','dot','reaction'].includes(c.route))continue;
   let fx;
   for(const ref of c.refs||[]){const found=mapped.get(ref+'|'+signature(c));if(found){fx=E[found];break;}}
   if(!fx){
    if(c.route==='naturalThorns')fx=create('natural-thorns','荆棘反伤',E['stat:thorns'],c,'reflect');
    else{const key=e.cat+'-'+e.key+'-'+(c.part?c.part.replaceAll('.','-'):digest(signature(c)+'|'+i));fx=create(key,e.name+' · '+c.title,e,c,c.route);}
   }
   mapped.set(e.id+'|'+signature(c),fx.id);
   source(fx,e.id,c.trigger||'本条提供或施加对应效果');
   if(!(c.refs||[]).some(ref=>ref===fx.effectOwner&&ref!==e.id))edge(e.id,fx.id,c.trigger||'先施加对应状态，再按状态自身条件结算');
  }
  for(const [i,m]of (e.damageScaling?.modifiers||[]).entries())if(['额外施放','触发技能'].includes(m.label)){
   const fx=create(e.cat+'-'+e.key+'-followup-'+i,e.name+' · '+(m.label==='额外施放'?'追加打击':'触发施放'),e,null,m.label==='额外施放'?'recast':'cast');
   fx.damageScaling.summary='这是一次追加命中或触发施放；以被调用技能的实际命中、区域或引导规则结算。';
   fx.damageScaling.modifiers=[m];fx.desc=m.text;fx.effectTargets=(m.targets||[]).filter(id=>E[id]);
   edge(e.id,fx.id,m.text);
   if(m.label==='触发技能')for(const id of fx.effectTargets){fx.effectOutputs.push(id);edge(fx.id,id,'免费触发该技能，按被调用技能自身伤害结算');}
  }
 }
 for(const e of original.filter(e=>e.damageScaling?.inherited)){
  const owner=e.damageScaling.inherited;
  for(const c of e.damageScaling.components||[]){const id=mapped.get(owner+'|'+signature(c));if(id){mapped.set(e.id+'|'+signature(c),id);source(E[id],e.id,'继承'+E[owner].name+'的同名特效；重复装备不重复生效');edge(e.id,id,'继承同名装备特效');}}
  for(const fx of effects.filter(f=>f.effectOwner===owner&&['cast','recast'].includes(f.effectKind))){source(fx,e.id,'继承'+E[owner].name+'的同名触发规则');edge(e.id,fx.id,'继承同名触发规则，仍需满足触发条件');}
 }
 // Application records retain their own prerequisites, including reaction and control conditions.
 for(const r of D.statusLinks||[])if(r.role==='apply'){
  const from=r.source.startsWith('class:')?'':r.source;if(!E[from]||!E[r.status])continue;
  if(r.via&&E[r.via]){edge(from,r.via,r.note);edge(r.via,r.status,r.note);}else edge(from,r.status,r.note);
  for(const fx of effects.filter(f=>f.effectOwner===r.status))source(fx,from,r.note||'施加此状态后，再满足本效果触发条件');
 }
 for(const fx of effects)for(const id of fx.effectOutputs)edge(fx.id,id,fx.effectKind==='full'?'对附近其他存活敌人追加 1 层；原目标不因自身爆发追加':'伤害后施加；仍受目标存活与施加条件限制','output');
 const tables={skill:P.skill_data.SKILLS,unique:P.wiki_data.UNIQUES,mythic:P.kon_data.ITEMS,primal:P.divine_data.WEAPON,node:P.kit_data.TALENTS,ascnode:P.kit_data.TALENTS,minion:P.minion_data.MINIONS,bless:P.bless_data.BLESSINGS};
 for(const fx of effects){
  const c=fx.damageScaling.components[0],owner=E[fx.effectOwner],def=tables[owner.cat]?.[owner.key],match=c?.part?.match(/^rules\.(\d+)\.do\.(\d+)$/);
  const action=match?def?.rules?.[Number(match[1])]?.do?.[Number(match[2])]:null;
  if(action?.[0]==='edmg')for(const r of Object.values(D.reactions||{}))if(action[2]==='same'||r.hitTypes.includes(action[2]))edge(fx.id,r.id,'追伤属性匹配且目标已有'+E['status:'+r.precursor].name+'时才触发反应；不是无条件附带','reaction');
 }
 // Reactions already have dedicated entries; reuse those entries in the same graph.
 for(const r of Object.values(D.reactions||{})){edge('status:'+r.precursor,r.id,'还需被'+r.hitTypes.map(t=>D.damageScaling.typeNames[t]||t).join('／')+'属性命中','reaction');if(r.result)edge(r.id,'status:'+r.result,'先结算反应伤害，再施加新状态','output');}
 const after=E['effect:aftershock'];
 if(after){
  after.desc='震颤从不足 6 层达到 6 层，触发 150% 武器伤害的独立物理余震，命中原目标及其周围 2.5 米的存活敌人。';
  after.mechanicsNotes=[['有效加成','武器伤害基础、主属性与职业系数；通用＋物理增伤；全伤害增幅；全局与增益提供的平均暴击倍率；满足条件的健康、受伤、首领、远距及状态目标增伤。'],['不继承的加成','范围、近战、大地等技能标签增伤，主打击／强技／绝技栏位增伤，技能专属伤害、技能石直接伤害奖励、辅助更多伤害、技能专属暴击、持续伤害与元素反应增伤，不会传给这次独立余震。'],['震颤仍保留','余震不消耗原目标震颤。原目标以 6 层震颤的物理承伤 +24% 结算本次余震；已有满层时继续补层不会每次再爆，需要先消耗、失效等降到阈值以下，再叠满。'],['目标承伤','结算余震时读取目标已有的震颤、破甲等匹配承伤与易伤，再按物理防御及目标减免结算。周围敌人先承受余震伤害，存活后才得到本次传播的 1 层震颤。'],['连锁条件','传播的 1 层能使附近原本 5 层的敌人达到 6 层，再触发它自己的余震。只有满足满层条件的存活敌人继续爆发，不能按无限循环计算；本版本还有连锁深度保护。'],['与余震连连的区别','余震连连是范围技能有 25% 几率按 50% 强度追加一轮的升华天赋，使用对应技能自身的命中规则；它不是震颤满层余震，也不会把范围增伤传给独立余震。']];
  after.related.push('ascnode:as_earthshaker_3');
 }
 const knell=E['effect:knell-toll'];if(knell)knell.mechanicsNotes=[['满层与重置','丧钟从不足 3 层达到 3 层，产生 65% 武器伤害的独立物理爆鸣，范围 2.8 米。对附近其他存活敌人追加 1 层丧钟；本次爆发结束后移除原目标丧钟。'],['独立追伤','与余震同属独立武器追伤路径，读取全局、属性、平均暴击和目标条件；不继承原技能的范围、栏位、技能石或辅助更多伤害。']];
 for(const fx of effects){
  fx.effectSources.sort((a,b)=>(a.id===fx.effectOwner?-1:b.id===fx.effectOwner?1:0)||E[a.id].name.localeCompare(E[b.id].name,'zh-CN'));
  fx.related=unique([...fx.related,...fx.effectOutputs]).filter(id=>E[id]);fx.damageScaling.links=unique([...fx.damageScaling.links,...fx.effectOutputs]).filter(id=>E[id]);
  if(fx.id==='effect:aftershock')fx.damageScaling.components[0].notes.push('这段物理追伤不读取原技能的范围标签增伤；余震连连是另一个机制。');
  fx.damageScaling.note='这里说明基础效果与结算路径；等级、宠物星级或其他明确修正可改变参数，成长与装备条件见来源词条。';
 }
 for(const e of original)for(const c of e.damageScaling?.components||[]){const id=mapped.get(e.id+'|'+signature(c));if(id)c.effectRef=id;}
 const dedup=new Map();for(const e of edges){const key=JSON.stringify(e);dedup.set(key,e);}D.effectGraph={version:1,edges:[...dedup.values()],count:effects.length};
 const out=new Map();for(const e of D.effectGraph.edges){if(!out.has(e.from))out.set(e.from,[]);out.get(e.from).push(e);}
 for(const e of [...original,...effects]){
  const refs=new Set(),seen=new Set([e.id]),queue=[[e.id,0]];
  while(queue.length){const [id,depth]=queue.shift();if(depth>=5)continue;for(const next of out.get(id)||[]){if(next.to.startsWith('effect:')&&next.to!==e.id)refs.add(next.to);if(!seen.has(next.to)){seen.add(next.to);queue.push([next.to,depth+1]);}}}
  if(refs.size)e.secondaryEffects=[...refs];
 }
 D.cats.effect={name:'衍生与连锁效果',group:'enemies',icon:'dock_bestiary',intro:'余震、满层爆发、护盾爆炸、装备追伤与触发施放。逐段查看有效加成、触发前提和后续连锁。'};
 D.damageScaling.entryCount=Object.values(E).filter(e=>e.damageScaling).length;
 D.damageScaling.sourceCount+=effects.length;D.damageScaling.componentCount+=effects.reduce((n,e)=>n+e.damageScaling.components.length,0);
 return {effects:effects.length,edges:D.effectGraph.edges.length,sourcePages:original.filter(e=>e.secondaryEffects?.length).length,byKind:Object.fromEntries(unique(effects.map(e=>e.effectKind)).map(k=>[k,effects.filter(e=>e.effectKind===k).length]))};
};
