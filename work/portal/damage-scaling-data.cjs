'use strict';
const routes={...require('./damage-routes.cjs'),aura:{name:'光环与增益脉冲',base:'武器伤害基础乘该次增益有效等级对应的脉冲／释放系数；有狂热系数的脉冲另加有效狂热，释放则按实际释放层数计算。',yes:'通用伤害、实际属性伤害、全局及增益暴击期望、满足条件的全局目标增伤与敌人承伤状态；额外读取绝技增伤，以及明确作用于绝技种类或范围标签的技能伤害／更多伤害修正。',no:'不自动继承打击／强技增伤、某个技能专名的伤害或辅助更多伤害、技能石伤害、专属暴击、持续伤害增伤和反应增伤。脉冲的状态强度与光环释放强度分别读取。',crit:'使用全局与当前增益的暴击期望，不产生直接命中暴击事件；不读取技能专属暴击与条件暴击。',condition:'不经过普通技能命中／敌方闪避判定，不触发普通技能命中规则或元素反应；本段自带的状态另外施加。',keys:['wdmg','dmg_flat','main','dmg_bp','special_bp','crit_bp','critdmg_bp','boss_bp']}};
const typeNames={physical:'物理',fire:'火焰',cold:'冰霜',lightning:'闪电',poison:'毒素',arcane:'奥术',same:'跟随触发事件属性'},kindNames={basic:'打击',strong:'强技',special:'绝技'};
const tagNames={aoe:'范围',projectile:'投射物',attack:'攻击',spell:'法术',melee:'近战',summon:'召唤',earth:'大地',quake:'震地',trap:'陷阱',finisher:'终结',prism:'棱镜',duration:'持续',channel:'引导',shout:'战吼',guard:'防护',shadow:'暗影',bleed:'流血',...typeNames,...kindNames};
const modNames={dmg:'技能伤害',more:'更多技能伤害',crit:'技能暴击率',critdmg:'技能暴击伤害',cd:'技能充能／冷却',cost:'资源消耗',gain:'资源获得数量',gainpct:'资源获得比例',gen:'施放获得增益层数',buffdur:'施放增益持续时间',buffpot:'施放护盾强度',castheal:'施放时回复生命',glowcast:'施放时获得狂热',castguard:'施放时生成灰烬屏障',splash:'命中范围',stchance:'命中施加异常概率',chandur:'引导持续时间',chanspd:'引导伤害频率',sumdur:'召唤持续时间',sumspd:'召唤攻击频率',summons:'每轮召唤攻击次数',summax:'召唤数量上限',jumps:'弹跳次数',eat:'消耗敌方状态的伤害收益',spend:'消耗自身资源的伤害收益',strikes:'首组额外打击次数',twin:'额外打击概率',zones:'区域数量',zonedur:'区域持续时间',speed:'区域伤害频率',range:'技能射程',knock:'击退距离',vs:'本段条件额外伤害',burst:'持续异常引爆比例',heal:'技能治疗量'};
const eventNames={sec:'战斗计时',hit:'技能命中',cast:'施放技能后',pre:'技能命中前',hurt:'受到伤害后',kill:'击杀后',status:'施加状态后',eat:'消耗敌方状态时',react:'元素反应后',spend:'消耗资源时',fatal:'濒死时',potion:'使用药水后',wave:'新怪群出现时',dot:'持续伤害跳伤时',bufend:'增益结束时',trick:'宠物施展本领后',dodge:'闪避时',aswitch:'光环轮换后'};
const statAlias={max_hp:'hp',max_mana:'mana',primary:'main',dmg_all_bp:'dmg_bp',mana_regen:'manaregen'};
module.exports=function applyDamageScaling(D,p){
 const E=D.entries,skills=p.skill_data.SKILLS,coverage=[],unknown=[],sources=new Map(),unique=a=>[...new Set(a)],name=id=>E[id]?.name||D.classes[id]?.name||id;
 const statName=k=>E['stat:'+(statAlias[k]||k)]?.name||({hp_bp:'最大生命百分比',primary_bp:'主属性百分比',armor_bp:'护甲百分比',mres_bp:'魔抗百分比',main:'职业主属性',max_hp:'最大生命',max_mana:'最大资源',thorns_bp:'荆棘增伤',dmg_all_bp:'额外造成伤害',manaregen:'资源回复',cd_rate_bp:'技能充能速度',react_bp:'元素反应增伤',potions:'药水数量上限',ablvl:'有效技能等级',elite_bp:'对精英伤害',armor_thorns_bp:'护甲转荆棘',move_pct:'移动速度百分比'}[k])||k;
 const matches=(sel,id)=>{const d=skills[id];return sel==='all'||sel==='ab:'+id||d.src&&sel==='ab:'+d.src||sel==='kind:'+d.kind||sel.startsWith('tag:')&&d.tags.includes(sel.slice(4));};
 const selector=s=>s==='all'?'全部已装备技能':s.startsWith('ab:')?name('skill:'+s.slice(3))+'及保留其基础关联的变体':s.startsWith('kind:')?(kindNames[s.slice(5)]||s.slice(5)):s.startsWith('tag:')?(tagNames[s.slice(4)]||s.slice(4))+'标签技能':s.startsWith('st:')?name('status:'+s.slice(3))+'状态事件':s;
 const targets=s=>Object.keys(skills).filter(id=>matches(s,id)).map(id=>'skill:'+id);
 const rv=(v,d,rank=1)=>typeof v==='string'&&v.startsWith('$')?d.tok[v.slice(1)][0]+(d.tok[v.slice(1)][1]||0)*(rank-1):v;
 const pct=v=>Number((v/100).toFixed(3))+'%',sec=v=>Number((v/10000).toFixed(3))+' 秒';
 const condition=c=>require('./game-condition.cjs')(c,D,p);
 function trigger(r,d){const out=[eventNames[r.on]||r.on];if(r.sel)out.push('限定'+selector(r.sel));if(r.nth)out.push('每第 '+rv(r.nth,d)/10000+' 次');if(r.per)out.push('每累计 '+rv(r.per,d)/10000+' 单位事件量');if(r.ch&&rv(r.ch,d)<10000)out.push(pct(rv(r.ch,d))+' 几率');if(r.icd)out.push('最短间隔 '+sec(rv(r.icd,d)));if(r.if?.length)out.push(...r.if.map(condition));return out.join('；').replaceAll('Thermal Shock','热冲击').replaceAll('Overload','过载').replaceAll('Shatter','碎裂');}
 const comp=(route,title,type,base,more={})=>({route,title,type:type||'',base:base||routes[route].base,...more});
 function addTable(cat,tab){for(const [key,d]of Object.entries(tab||{})){let id=cat+':'+key;if(cat==='node'&&!E[id]&&E['ascnode:'+key])id='ascnode:'+key;if(E[id]||cat==='class')sources.set(id,{id,key,cat:id.split(':')[0],d});}}
 addTable('skill',skills);addTable('support',p.skill_data.SUPPORTS);addTable('class',p.kit_data.CLASS_KIT);addTable('node',p.kit_data.TALENTS);addTable('status',p.kit_data.STATUS);addTable('status',p.kit_data.BUFFS);addTable('unique',p.wiki_data.UNIQUES);addTable('mythic',p.kon_data.ITEMS);addTable('primal',p.divine_data.WEAPON);addTable('bless',p.bless_data.BLESSINGS);addTable('minion',p.minion_data.MINIONS);
 const effectOf=d=>{const [t,k]=d.fx.split(':');return ({u:'unique',k:'mythic',w:'primal',d:'primal'}[t]||'primal')+':'+k;};
 function statusComponents(sid,title,via=true){const s=p.kit_data.STATUS[sid]||p.kit_data.BUFFS[sid];if(!s)throw Error('Unknown state '+sid);const list=[],label=title||name('status:'+sid),ref=['status:'+sid];
  if(s.kind==='dot')list.push(comp('dot',label+' · 持续伤害',s.type,'每层每 '+s.iv/1000+' 秒造成 '+s.pm/10+'% 武器伤害'+(s.pm_lv?'，每个有效施加等级再增加 '+s.pm_lv/10+' 个百分点':'')+'；基础持续 '+s.ms/1000+' 秒，基础上限 '+s.max+' 层。',{refs:ref,notes:[s.carry?'刷新时把旧流血剩余的单层基础伤害摊入新持续时间。':'同类状态保留较高的单层伤害，增加层数并刷新持续时间。',via?'这段伤害属于异常本身，不能沿用施加技能的直接命中加成。':'']}));
  if(s.full)list.push(comp('proc',label+' · 满层爆发',s.full.type,'达到 '+s.full.at+' 层时，独立造成 '+s.full.pm/10+'% 武器伤害，基础范围 '+s.full.r/10+' 米。',{refs:ref,notes:[s.full.reset?'触发后移除该状态。':'触发后保留状态；只有层数从阈值以下跨到阈值时再次触发。','提高状态效果强度不会直接放大满层爆发的独立系数。']}));
  for(const phase of ['burst','pulse'])if(s[phase]){const a=s[phase],isPulse=phase==='pulse',auraRoute=!!p.kit_data.WYRM_AURAS;list.push(comp(isPulse&&auraRoute?'aura':'proc',label+(phase==='burst'?' · 结束爆炸':' · 周期伤害'),a.type,(phase==='burst'?'增益自然结束或护盾破裂时':'战斗中每 '+(a.iv||1000)/1000+' 秒')+'造成 '+a.pm/10+'% 武器伤害'+(a.lv?'，每个有效增益等级增加 '+a.lv/10+' 个百分点':'')+(a.glow?'；每层有效狂热再增加 '+a.glow/10+' 个百分点'+(a.glow_lv?'，此狂热系数每级再增加 '+a.glow_lv/10+' 个百分点':''):'')+'，基础范围 '+a.r/10+' 米。',{refs:ref,notes:[phase==='burst'?'该增益的效果强度可放大爆炸系数；施放技能的护盾强度辅助只增强护盾，不增强爆炸。':auraRoute?'该增益效果强度放大脉冲系数；0.53.178 的增益脉冲额外读取绝技增伤，以及明确选择绝技／范围的技能伤害与更多伤害。技能专名与技能石增伤不自动传入。':'技能的范围增伤不会因视觉范围直接作用于这次周期伤害。',a.st?'伤害结算后施加'+name('status:'+a.st)+'；不由这次新状态倒推增加本段伤害。':'',a.st5?'有效狂热至少 5 层时另施加'+name('status:'+a.st5)+'。':'']}));if(a.thorns)list.push(comp('thornsPulse',label+' · 附加荆棘','physical','额外造成当前荆棘值对应的物理伤害。',{refs:ref}));}
  if(s.release?.pm){const a=s.release;list.push(comp('aura',label+' · 狂热释放',a.type,'每层实际释放狂热造成 '+a.pm/10+'% 武器伤害，每个有效光环等级增加 '+(a.lv||0)/10+' 个百分点；基础范围 '+a.r/10+' 米。',{refs:ref,notes:['释放按当前狂热层数结算，审判的有效满狂热不等于实际可消耗层数。','普通光环效果强度不放大释放；猛烈释放、愤怒释放与熔炉等明确的释放加成按对应规则计算。',a.st?'本段伤害后施加'+name('status:'+a.st)+'。':'']}));}
  for(const [hitType,rid]of Object.entries(s.react||{})){const r=p.kit_data.REACTIONS[rid];list.push(comp('reaction',label+' · '+({thermal:'热冲击',shatter:'碎裂',overload:'过载'}[rid]),r.type,'目标已有'+name('status:'+sid)+'，被'+typeNames[hitType]+'命中后，造成 '+r.pm/10+'% 武器伤害'+(r.r?'，基础范围 '+r.r/10+' 米':'')+(r.st?'；反应伤害后施加'+name('status:'+r.st):'')+'。',{refs:[...ref,'reaction:'+rid,...(r.st?['status:'+r.st]:[])],reaction:rid,notes:['先消耗一层前置异常，再结算反应；最后一层消失时，对该异常的条件增伤可能失效。',r.st?'本次反应不享受本次新施加的'+name('status:'+r.st)+'。':'没有后续附加状态。','一段命中最多触发一次可匹配反应；反应按结果属性选择元素增伤。']}));}
  return list;
 }
 const compiled={};
 for(const src of sources.values()){
  const {id,key,cat,d}=src,components=[],modifiers=[],links=[],appliedStates=new Set(),e=E[id];
  const record=(path,route)=>coverage.push({source:id,path,route});
  if(cat==='skill'){
   for(const field of ['hits','end','zend'])for(const [i,h]of (d[field]||[]).entries()){
    record(field+'.'+i,intRoute(h));
    for(const st of h.st||[])appliedStates.add(st[0]);for(const sid of Object.values(h.st_type||{}))appliedStates.add(sid);if(h.gen)appliedStates.add(h.gen[0]);
    if(h.pm>0){const actualType=h.type||d.type,types=d.cycle||[actualType],notes=[];
     if(h.when)notes.push(h.when==='nth'?'只在本技能的周期强化次数触发。':'本技能未到周期强化次数时使用。');
     if(h.vs)notes.push('本段自带条件收益：'+h.vs.map(v=>condition(v[0])+'时额外 '+pct(v[1])).join('；')+'。');
     if(h.eat)notes.push('消耗目标的'+name('status:'+h.eat[0])+'，每层提供 '+pct(h.eat[1])+' 本段额外伤害；被消耗的状态不再提供其原承伤叠层。');
     if(h.per_t)notes.push('每多命中一个目标增加 '+pct(h.per_t[0])+' 本段额外伤害，最多计算 '+h.per_t[1]+' 个额外目标。');
     if(d.spend)notes.push('消耗自身'+name('status:'+d.spend[0])+'，每层增加 '+pct(d.spend[1])+' 施放额外伤害。');
     if(d.dump||d.drain)notes.push('本技能额外消耗的资源按技能自身规则增加本次伤害，资源量与最低消耗要求见技能说明。');
     if(h.n>1)notes.push('本组基础 '+h.n+' 次命中；不同目标分配、弹跳与衰减仍按技能说明。');
     if(h.sure)notes.push('满足“'+condition(h.sure)+'”时本段必定暴击。');
     if(h.crit)notes.push('本段自带 '+pct(h.crit)+' 暴击率。');
     const isSummon=(d.props||[]).includes('summon');
     for(const [sid,s]of Object.entries(p.kit_data.STATUS))if(Object.keys(s.react||{}).some(t=>types.includes(t)))components.push(...statusComponents(sid).filter(c=>c.route==='reaction'&&types.includes(D.reactions[c.reaction].hitTypes[0])).map(c=>({...c,title:'本段可触发 · '+D.reactions[c.reaction].name,trigger:'目标命中前已有'+name('status:'+sid)+'；本段造成匹配属性的正伤害'+(h.when?'，且满足本段周期条件':'')})));
     if(isSummon)notes.push('本段被判定为技能召唤伤害，额外读取召唤伤害；与当前打击／强技／绝技及技能增伤同组相加。宠物本领是另一条结算。');
     const pace=d.chan?'引导频率由专属引导速度决定，普通攻击速度不会直接缩短每跳间隔。':d.zone?'区域每跳频率由区域速度修正决定；区域持续时间与数量影响总伤害，普通攻击速度不直接提高区域每跳频率。':d.summon?'召唤攻击频率、持续时间及每轮攻击次数由召唤专属修正决定；普通攻击速度不直接加快其攻击。':d.kind==='basic'?'普通攻击速度与武器速度影响打击出手频率；额外打击可改变命中次数。':'冷却缩减与专属充能影响循环；普通攻击速度不会直接缩短本技能冷却。';
     components.push(comp('hit',(field==='end'?'引导结束':field==='zend'?'区域结束':d.summon?'召唤攻击':d.zone?'区域伤害':d.chan?'引导跳伤':'直接命中')+' · 第 '+(i+1)+' 段',actualType,'有效等级 1：'+h.pm/10+'% 武器伤害；每有效等级 '+(h.lv>=0?'+':'')+h.lv/10+' 个百分点。',{types,notes,pace,slot:d.kind,tags:d.tags,summon:isSummon,part:field+'.'+i}));
    }
    if(h.burst)components.push(comp('dotBurst','命中后引爆'+name('status:'+h.burst[0]),p.kit_data.STATUS[h.burst[0]]?.type,'按该状态剩余基础伤害的 '+pct(h.burst[1])+' 引爆并移除。',{refs:['status:'+h.burst[0]]}));
    if(h.exec)components.push(comp('execute','命中后的处决','', '目标生命低于 '+h.exec[0]+'%'+(h.exec[1]?'，每消耗一层资源阈值再增加 '+h.exec[1]+' 个百分点':'')+' 时，对非首领／非小首领执行处决。'));
   }
   for(const b of d.buffs||[])appliedStates.add(Array.isArray(b)?b[0]:b);
  }
  if(cat==='status')components.push(...statusComponents(key,'',false));
  for(const [ri,r]of (d.rules||[]).entries())for(const [ai,a]of r.do.entries()){
   const op=a[0],at='rules.'+ri+'.do.'+ai,when=trigger(r,d),v=n=>rv(a[n],d),common={trigger:when};
   if(['dmg','edmg','counter','skewer'].includes(op)){
    const type=op==='skewer'?a[2]:a[2],area=a[3];components.push(comp('proc',op==='counter'?'格挡后的独立反击':op==='skewer'?'拔矛追伤':op==='edmg'?'可触发反应的独立追伤':'触发追伤',type,pct(v(1))+' 武器伤害'+(a[4]?'；基础范围 '+v(4)/10+' 米':'')+'。',{...common,pet:cat==='minion'&&['dmg','edmg'].includes(op),notes:[cat==='minion'&&['dmg','edmg'].includes(op)?'宠物本领的武器追伤额外读取宠物／召唤伤害加成；该加成不会自动传给宠物施加的流血或中毒。':'',op==='edmg'?'此段会继续检查元素反应。':'普通追伤本身不继续触发元素反应。'],part:at}));record(at,'proc');
   }else if(op==='dmg_stat'){const base=a[1];components.push(comp(base==='thorns'?'thornsPulse':'stat','触发'+statName(base)+'伤害',a[3],statName(base)+' × '+pct(v(2))+'，基础范围 '+(a[5]?v(5)/10+' 米':'以当前目标为准')+'。',{...common,stat:base,part:at}));record(at,base==='thorns'?'thornsPulse':'stat');
   }else if(op==='reflect'||op==='reflect_all'){components.push(comp('reflect',op==='reflect_all'?'范围反射':'受伤反射',a[2]||'arcane','受伤事件记录的伤害值 × '+pct(v(1))+'。',{...common,part:at}));record(at,'reflect');
   }else if(op==='dot_burst'){components.push(comp('dotBurst','触发持续异常引爆',a[2]?p.kit_data.STATUS[a[2]]?.type:'mixed','指定异常剩余基础伤害合计 × '+pct(v(1))+'。',{...common,notes:[a[3]==='eat'?'引爆后移除所选异常。':'引爆后保留所选异常。'],refs:a[2]?['status:'+a[2]]:[],part:at}));record(at,'dotBurst');
   }else if(op==='wither'){components.push(comp('wither','范围削减当前生命','arcane','普通目标每次失去当前生命的 '+pct(v(1))+'；首领／小首领为 '+pct(v(2))+'；范围 '+v(3)/10+' 米。',{...common,part:at}));record(at,'wither');
   }else if(['kill','cull'].includes(op)){components.push(comp('execute',op==='cull'?'低血量处决':'普通目标处决','',op==='cull'?'目标生命低于 '+v(1)+'% 时，直接处决非首领／非小首领目标。':'触发成功时处决非首领／非小首领目标。',{...common,part:at}));record(at,'execute');
   }else if(op==='cast'){links.push('skill:'+a[1]);modifiers.push({label:'触发技能',text:when+'；额外调用'+name('skill:'+a[1])+'的命中或区域。伤害按被调用技能自己的词条加成；这次免费调用不经过完整的付费施放、资源消耗与施放后增益流程。',targets:['skill:'+a[1]]});record(at,'freeCast');
   }else if(['st','st_near','st_all','st_around','st_rand','buff','buff_rand'].includes(op)){for(const sid of op==='buff_rand'?a.slice(1):[a[1]])appliedStates.add(sid);record(at,'state');
   }else if(op==='dmg_glow'){components.push(comp('proc','壁垒光环 · 近战反击',a[3],pct(v(1)+v(2)*5)+' 武器伤害为基础 5 层狂热时的反击系数；实际按基础 '+pct(v(1))+' 加每层 '+pct(v(2))+' 计算。',{...common,notes:['这段伤害以武器为底伤，不读取荆棘面板或荆棘增伤。','不经过普通技能命中，不读取绝技／范围技能伤害组；也不受壁垒光环效果强度放大。'],part:at}));record(at,'proc');
   }else if(['aura_echo','aura_unleash'].includes(op)){const damageAuraIds=['aura_ember','aura_torment','aura_dread'];for(const sid of damageAuraIds){links.push('status:'+sid);components.push(...statusComponents(sid,name('status:'+sid)).filter(c=>c.title.endsWith(' · 狂热释放')).map(c=>({...c,title:(op==='aura_echo'?'保留狂热的回响释放':'毁灭誓言主动释放')+' · '+name('status:'+sid),trigger:when+'；当前光环为'+name('status:'+sid)+'，有实际狂热且未处于审判',notes:[...c.notes,op==='aura_echo'?'按当前实际狂热释放，使用 '+pct(a.length>1?v(1):5000)+' 的释放基础比例并保留狂热。':'释放当前实际狂热后清空狂热；以本次层数叠加毁灭誓言的攻击速度与全伤害增幅。']})));}modifiers.push({label:'其他光环释放',text:when+'；当前为壁垒／忏悔／狂热光环时，分别产生屏障、生命回复或资源回复，按实际释放层数与对应释放强度计算。',targets:['status:aura_scale','status:aura_blood','status:aura_fervor']});record(at,'auraRelease');
   }else if(op==='aura_retort'){for(const sid of ['aura_ember','aura_torment','aura_dread']){const a=p.kit_data.BUFFS[sid].pulse;components.push(comp('proc','报偿反击 · '+name('status:'+sid),a.type,'按当前光环有效等级、有效狂热与光环效果强度计算一次脉冲，对攻击者结算。',{...common,refs:['status:'+sid],notes:['只有当前光环属于愤怒、折磨或恐惧且攻击者存活时造成这段追伤。','此反击直接走独立武器追伤；不同于自动光环脉冲，它不读取绝技增伤或绝技／范围技能伤害组，也不受光环对流血目标的额外脉冲系数影响。'],part:at}));}record(at,'proc');
   }else if(op==='glow'){modifiers.push({label:'生成狂热',text:when+'；当前有光环且未处于审判时，增加 '+v(1)+' 层狂热；燃烧狂热使本次增加层数翻倍，仍受当前上限限制。',targets:['status:glow']});record(at,'auraResource');
   }else if(op==='heal_glow'){modifiers.push({label:'忏悔光环命中治疗',text:when+'；按本次实际伤害的 '+pct(v(1))+' 加每层有效狂热 '+pct(v(2))+' 回复生命，每次基础治疗至多最大生命的 '+pct(v(3))+'，然后读取治疗效果。该治疗不受伤害增伤再次放大，光环强度也不直接放大其比例。',targets:['status:aura_blood','status:glow']});record(at,'utility');
   }else if(op==='jext'){modifiers.push({label:'延长审判',text:when+'；审判仍有剩余时间时每次延长 '+v(1)/1000+' 秒，本轮击杀延长总量至多 '+v(2)/1000+' 秒。技能伤害不改变延长时间。',targets:['status:dragonform','skill:wb_form']});record(at,'utility');
   }else if(op==='extra'&&r.on==='react'){modifiers.push({label:'当前版本的实际收益',text:when+'；这项名义上的额外伤害在当前版本不增加本次命中、反应或下一次施放的伤害，配装时不把它计入有效增伤。',targets:[]});record(at,'inactiveLateModifier');
   }else if(['extra','crit','recast'].includes(op)){modifiers.push({label:{extra:'本次施放额外伤害',crit:'本次施放必暴',recast:'额外施放'}[op],text:when+'；'+({extra:'本次施放直接命中的额外伤害组增加 '+pct(v(1))+'，与资源消耗等本次额外伤害同组相加。',crit:'本次施放上下文中的直接命中必定暴击；不让独立追伤、异常和反应一起必暴。',recast:'直接技能额外命中一轮，使用 '+pct(v(1))+' 的伤害比例；引导／区域技能走该次额外伤害处理。'}[op]),targets:r.sel?targets(r.sel):[]});record(at,'castModifier');
   }else if(['heal','heal_spent','heal_dmg','mana','mana_pct','mana_spent','revive','drain','unbuff','cd','potion','gold','pick','cleanse','knock','onkill'].includes(op)){record(at,'utility');if(['heal','heal_spent','heal_dmg','revive','mana_pct'].includes(op))modifiers.push({label:'回复与生存',text:when+'；'+({heal:'按最大生命比例回复，并读取治疗效果加成。',heal_spent:'按最大生命与本次消耗层数回复，并读取治疗效果加成。',heal_dmg:'按事件记录的实际伤害比例回复，并读取治疗效果加成。',revive:'直接设置为最大生命的一定比例，不经过普通治疗加成。',mana_pct:'按最大资源比例恢复；伤害加成不放大资源回复。'}[op]),targets:[]});
   }else unknown.push({id,path:at,op});
  }
  for(const [i,f]of (Array.isArray(d.fx)?d.fx:[]).entries()){
   const op=f[0],at='fx.'+i;
   if(op==='amod'){if(!modNames[f[2]])unknown.push({id,path:at,op:f[2]});const ids=targets(f[1]),auraAdd=p.kit_data.WYRM_AURAS&&['kind:special','tag:aoe'].includes(f[1])&&['dmg','more'].includes(f[2]);modifiers.push({label:modNames[f[2]]||f[2],text:'作用于'+selector(f[1])+'。'+modExplanation(f[2])+(auraAdd?' 0.53.178 还将这条明确选择绝技／范围的修正传给光环与增益脉冲、光环伤害释放；两种选择命中的修正合计进入同一对应组。':''),targets:ids});record(at,'skillModifier');
   }else if(op==='cdmg'){modifiers.push({label:'条件伤害',text:condition(f[1])+'时增加条件伤害'+(f[3]?'；只作用于'+name('skill:'+f[3])+'的直接命中':'；直接命中、独立武器追伤、异常跳伤可读取，属性脉冲与反射不读取')+(f[4]?'，按目标的'+name('status:'+f[4])+'层数计算':'')+'。',targets:f[3]?['skill:'+f[3]]:[]});record(at,'conditionalDamage');
   }else if(op==='ccrit'){modifiers.push({label:'条件暴击',text:condition(f[1])+'时增加直接技能命中的暴击率；独立武器追伤、异常跳伤、反应和属性脉冲不读取这条条件暴击。',targets:[]});record(at,'conditionalCrit');
   }else if(op==='pot'){modifiers.push({label:'状态效果与持续',text:'调整'+name('status:'+f[1])+'的效果强度／持续时间。'+potExplanation(f[1]),targets:['status:'+f[1]]});record(at,'stateModifier');
   }else if(op==='conv'){modifiers.push({label:'属性转换',text:'将'+statName(f[1])+'的一定比例计入'+statName(f[2])+'；按角色属性计算顺序生效，不把原伤害再次复制一份。',targets:['stat:'+(statAlias[f[1]]||f[1]),'stat:'+(statAlias[f[2]]||f[2])].filter(id=>E[id])});record(at,'conversion');
   }else if(op==='cstat'){modifiers.push({label:'满足条件后的属性',text:condition(f[1])+'时提供'+f[2].map(m=>statName(m[0])).join('、')+'。'+f[2].map(m=>statExplanation(m[0],true)).filter(Boolean).join(' '),targets:f[2].map(m=>'stat:'+(statAlias[m[0]]||m[0])).filter(id=>E[id])});record(at,'conditionalStat');
   }else if(op==='stmax'||op==='bmax'){modifiers.push({label:'状态层数上限',text:'提高'+name('status:'+f[1])+'的层数上限，只有实际叠到额外层数才产生对应收益。',targets:['status:'+f[1]]});record(at,'stackCap');
   }else if(op==='key'){if(['thorn_crit','thorn_splash'].includes(f[1])){components.push(comp('naturalThorns',f[1]==='thorn_crit'?'允许自然荆棘暴击':'自然荆棘范围溅射','physical','以当前荆棘面板为基础；具体暴击或溅射条件见本效果说明。'));}else modifiers.push({label:'特殊被动',text:({react_keep:'提高元素反应保留原异常的机会，不直接放大单次反应伤害。',react_keep2:'提高元素反应保留原异常的机会，不直接放大单次反应伤害。',bm_pack:'提高宠物武器追伤的系数；技能召唤攻击只读取自身的召唤伤害属性。',bm_alpha:'提高宠物武器追伤的系数；宠物施加的异常另按异常结算。',pack_l:'提高宠物本领的武器追伤，缩短宠物本领自身间隔；不直接缩短技能召唤的攻击间隔。',pack_d:'提高宠物本领的武器追伤，缩短宠物本领自身间隔；不直接缩短技能召唤的攻击间隔。',kon_pack:'提高宠物本领的武器追伤并缩短其触发间隔。',kon_pack2:'提高宠物本领的武器追伤并缩短其触发间隔。',kon_hitcap:'限制受击失血，属于生存效果；伤害增幅不会放大此保护。'}[f[1]])||unknownKey(f[1]),targets:[]});record(at,'special');
   }else unknown.push({id,path:at,op});
  }
  if(cat==='support')for(const m of d.mods||[])modifiers.push({label:modNames[m[0]],text:'装在'+name('skill:'+d.for)+'或符合其基础关联的变体上。'+modExplanation(m[0]),targets:['skill:'+d.for,...Object.entries(skills).filter(([,s])=>s.src===d.for).map(([id])=>'skill:'+id)]});
  else if(d.mods?.length)modifiers.push({label:'提供的属性',text:unique(d.mods.map(m=>statName(m[0]))).join('、')+'。'+unique(d.mods.map(m=>statExplanation(m[0]))).filter(Boolean).join(' '),targets:unique(d.mods.map(m=>'stat:'+(statAlias[m[0]]||m[0])).filter(id=>E[id]))});
  if(cat==='status'){
   const statusText=[];if(d.kind==='amp')statusText.push('这是目标承伤效果：'+(d.type?typeNames[d.type]+'伤害':'各种属性伤害')+'的直接命中、独立武器追伤和异常跳伤会读取；属性数值脉冲、荆棘、反射与剩余异常引爆不读取此普通承伤叠层。');
   if(d.kind==='vuln')statusText.push('易伤在最终承伤阶段生效，直接命中、追伤、异常、属性脉冲、荆棘、反射及异常引爆均可受益；削减当前生命类效果例外。');
   if(d.shield)statusText.push('护盾量由最大生命、增益有效等级、护盾量加成、该增益效果强度决定；对应技能的护盾辅助另算。护盾量增大不直接提高其结束爆炸伤害。');
   if(d.hot||d.end_heal)statusText.push('回复按最大生命比例计算，并受治疗效果影响；持续治疗读取该增益强度，结束治疗按自身比例与等级计算。');
   if(d.uses)statusText.push('此增益按'+(kindNames[d.uses]||d.uses)+'栏位消耗；其伤害／暴击收益须按该栏位规则结算。');
   if(statusText.length)modifiers.push({label:'状态实际用途',text:statusText.join(' '),targets:[]});
  }
  for(const sid of appliedStates){links.push('status:'+sid);const notes=(D.statusLinks||[]).filter(r=>r.source===id&&r.status==='status:'+sid&&r.role==='apply').map(r=>r.note);components.push(...statusComponents(sid,'施加'+name('status:'+sid)+'后').map(c=>({...c,trigger:unique(notes).join('；')})));}
  const seen=new Set(),parts=components.filter(c=>{const s=JSON.stringify(c);if(seen.has(s))return false;seen.add(s);return true;});
  compiled[id]={components:parts,modifiers,links:unique(links.filter(id=>E[id])),summary:parts.length?'各段伤害分别选择有效加成，触发前提见本条效果说明。':'此条不单独造成一段伤害；收益来自提供的属性、状态、技能修正或回复与控制。',...(cat==='minion'?{note:'宠物升星会调整本领数值、部分触发间隔、范围与常驻属性。宠物本领间隔与技能召唤攻击速度分别计算。'}:{})};
  if(id==='unique:el_belt')compiled[id].note='当前版本：这项“热冲击／过载后额外伤害”没有实际伤害收益，选择装备时不将其计入增伤。';
  if(id==='primal:dv_dc_iron')compiled[id].note='0.53.178：实装效果提高壁垒光环的护甲加成；说明中的额外 50% 荆棘伤害尚无对应实装，不把它计入有效增伤。';
 }
 function unknownKey(key){const text={
  wb_shift:'按天赋数值缩短光环轮换周期，与躁动之血相加，合计最多缩短 60%；不直接缩短光环脉冲间隔。',
  wb_shift2:'光环轮换周期缩短 25%，与迅捷祷文相加，合计最多缩短 60%；另有不息披肩时再乘 2/3。',
  wb_keep:'光环轮换后保留 min(2, 旧狂热层数)；与继承一半狂热取较大值，再加新光环初始狂热。',
  wb_halfkeep:'光环轮换后继承旧狂热层数的一半，向下取整；与保留至多两层取较大值。',
  wb_fresh:'完成光环轮换后，新光环额外获得 1 层狂热；在保留层数之后相加。',
  wb_furnace:'有伤害的光环释放额外增加 30% 释放加成；另外的光环强度修正增强脉冲，不重复乘到释放。',
  wb_fastglow:'非审判状态下，每次生成狂热的层数翻倍；不直接加快周期计时或脉冲间隔。',
  wb_emberrel:'有伤害的光环释放额外增加 50% 释放加成，与熔炉及猛烈释放按释放组规则计算。',
  wb_violent:'光环释放的基础强度提高 30%，可影响伤害、屏障、生命与资源回复；回响释放先乘自身比例，再叠加明确的额外释放伤害。',
  wb_shed:'每层实际释放狂热提供最大生命 2% 的屏障；壁垒则在已有释放比例上额外加 50% 释放强度。屏障上限为最大生命。',
  wb_quick:'光环轮换最终周期再乘 2/3；基础 12 秒因此变为 8 秒，与轮换周期缩短共同生效，不加快脉冲。',
  wb_twicepulse:'仅装备一个有效光环且未处于审判时，当前光环脉冲次数翻倍；不同时增加伤害系数，也不增加壁垒反击次数。',
  wb_bleedaura:'光环与增益脉冲对流血目标的武器系数乘 1.2；不放大光环释放、壁垒反击或报偿反击。',
  wb_jext:'审判每轮允许通过击杀延长至多 4 秒；每次成功击杀增加 0.5 秒，审判持续时间修正另算。',
  wb_six:'非审判时，其他已装备且未直接激活、有脉冲数据的光环每秒以 40% 系数脉冲；不赋予这些光环的防御／回复属性。',
  wb_choir:'审判期间，未装备但有脉冲数据的光环每秒以 50% 系数产生脉冲；不赋予未装备光环的护甲、增伤、暴击或反击／治疗被动。',
  wb_faith:'有光环或处于审判时，每层有效狂热提供 5% 全伤害增幅；审判使用当前狂热上限。',
 };if(text[key])return text[key];const ultimate=require('./ultimate-mechanics-0179.cjs')[key];if(ultimate)return ultimate[0];unknown.push({op:'key',key});return '待核对';}
 function intRoute(h){return h.pm>0?'hit':'zeroDamageHit';}
 function potExplanation(sid){const s=p.kit_data.STATUS[sid]||p.kit_data.BUFFS[sid];if(!s)return '状态来源与具体作用见状态词条。';if(s.aura)return '光环效果强度放大自动脉冲与报偿反击的系数，以及光环内提供的属性；不自动提高光环释放、壁垒反击或忏悔治疗比例。';if(sid==='dragonform'&&p.kit_data.WYRM_AURAS)return '审判效果强度放大其每秒暗火脉冲与自身全伤害增幅；已装备光环的脉冲与属性分别按光环自己的强度计算。';if(s.kind==='dot')return '效果强度放大保存的单层持续伤害；持续时间可增加总跳数。';if(s.kind==='amp')return '该状态的普通承伤百分比与满层爆发不会因效果强度直接放大；延长持续时间有利于覆盖。';if(s.shield||s.burst)return '效果强度可提高护盾与该增益结束爆炸的系数；普通命中增伤仍与这段爆炸分开。';if(s.mods)return '效果强度放大状态内提供的属性；属性随后由各自结算路径读取。';return '持续时间与层数上限分别处理，不能把强度当成技能伤害倍率。';}
 function modExplanation(k){return {dmg:'进入对应技能直接命中的技能伤害组，与栏位增伤同组相加；不自动传给异常、反应或独立追伤。',more:'作为对应技能直接命中的更多伤害组；不自动传给异常、护盾爆炸或独立追伤。',crit:'只加到对应技能直接命中的暴击率。',critdmg:'只提高对应技能直接命中的暴击伤害。',splash:'只扩大技能命中组的范围，不增加单个目标受到的伤害，也不放大满层爆发或独立追伤的范围。',buffpot:'只提高该技能施放时生成的护盾量，最多按两倍最大生命限制；不放大护盾结束爆炸。',stchance:'提高技能命中自带的异常施加概率；不提高所有装备／天赋独立触发的概率。',castheal:'按最大生命比例治疗并受治疗效果影响，不造成独立伤害。',glowcast:'正常施放时为当前光环增加狂热；审判期间不增加，受燃烧狂热翻倍与当前层数上限影响。',castguard:'正常施放时按最大生命比例叠加灰烬屏障，持续 4 秒，屏障最多等于最大生命；不产生独立伤害。',chanspd:'缩短引导伤害间隔，不直接放大单跳伤害。',sumspd:'缩短技能召唤的攻击间隔；不等于宠物本领充能。',speed:'缩短区域跳伤间隔，不直接放大单跳伤害。',twin:'增加命中组额外打击的机会，额外命中仍使用本技能伤害路径。',cd:'改变技能自身充能／冷却循环；不缩短装备、天赋或宠物本领的内置间隔。',cost:'改变本技能资源消耗；资源足够时不直接提高单次伤害。'}[k]||'按该技能实际使用的'+(modNames[k]||k)+'字段生效，影响次数、覆盖或循环；不因此成为全部附带伤害的通用倍率。';}
 function statExplanation(k,conditional=false){if(k==='special_bp'&&p.kit_data.WYRM_AURAS)return '提高绝技直接命中，并提高光环与增益脉冲及光环伤害释放；报偿反击、壁垒反击等直接追伤不自动继承。';if(conditional)return {dmg_all_bp:'属于额外造成伤害组，可进入技能、武器追伤、异常与非荆棘属性脉冲。',crit_bp:'条件提供的暴击率只由技能直接命中读取；异常、追伤与属性脉冲的全局暴击路径不读取此条件属性。',critdmg_bp:'条件提供的暴击伤害只由技能直接命中读取。',aspd_bp:'条件攻速影响普通打击出手，不直接加快区域、召唤或被动计时。',dmg_bp:'当前条件通用伤害字段未被通用属性伤害路径直接读取。'}[k]||(/^dmg_.+_bp$/.test(k)?'条件属性伤害由匹配属性的技能、武器追伤、异常施加与非荆棘属性脉冲读取。':'按该属性具体读取时机生效。');return {dmg_bp:'通用伤害由各条正常属性伤害路径读取，反射、主动荆棘与异常引爆不会重复乘入。',dot_bp:'只进入异常施加时的单层伤害，不放大普通命中、反应或独立武器追伤。',react_bp:'只放大元素反应的独立系数。',basic_bp:'只进入打击栏位技能的直接命中。',strong_bp:'只进入强技栏位技能的直接命中。',special_bp:'只进入绝技栏位技能的直接命中。',minion_bp:'技能召唤直接命中与宠物本领武器追伤分别读取；不自动增强它们施加的异常。',crit_bp:'直接命中与异常可暴击；武器追伤／反应／非荆棘属性脉冲按全局暴击期望计算。',hp_bp:'提高最大生命；只有明确按生命计算的脉冲、护盾、回复与转换会把它变成额外收益。',hp:'提高最大生命；不会直接放大普通武器技能。',armor:'护甲提供防护；只有明确的护甲伤害／荆棘转换会把它变成底伤。',thorns:'提高荆棘基础；其反伤与主动荆棘分别结算。'}[k]||'';}
 for(const [key,d]of Object.entries(p.sigil_data.SIGILS)){const id='sigil:'+key,target=effectOf(d);if(!E[id])continue;if(!compiled[target])throw Error('Missing sigil inherited effect '+target);compiled[id]={...compiled[target],inherited:target,note:(compiled[target].note||'')+' 继承'+name(target)+'的特效结算；绑定部位、品质与等级要求另看纹章说明。同名特效不会因重复装备而重复生效。'};coverage.push({source:id,path:'fx',route:'inherit',target});}
 for(const e of Object.values(E))if(['asc','board'].includes(e.cat)){const ids=e.cat==='asc'?p.kit_data.ASCENDANCIES[e.key]?.nodes||[]:Object.values(E).filter(n=>n.board===e.key).map(n=>n.key);const refs=ids.map(k=>E['ascnode:'+k]?'ascnode:'+k:'node:'+k).filter(id=>compiled[id]);compiled[e.id]={components:[],modifiers:[],links:refs,summary:'按实际已激活的节点生效。节点各自的属性、独立追伤与触发条件分别结算，进入下方节点查看具体加成。'};}
 for(const e of Object.values(E))if(!compiled[e.id]&&['life','paragon','gem','material','gear','primal'].includes(e.cat)){
  if(e.cat==='material'&&!e.key.startsWith('elixir-'))continue;
  compiled[e.id]={components:[],modifiers:[],links:(e.related||[]).filter(id=>E[id]),summary:e.cat==='gear'||e.cat==='primal'?'底材没有独立的触发伤害。武器底伤与词条按所用技能及已绑定特效分别结算；同一武器可以影响直接命中、异常和武器追伤，但不会直接放大生命脉冲。':'本条提供成长、镶嵌或药剂属性，不独立造成一段伤害。按效果说明中的属性，进入具体技能与被动的对应伤害路径。'};
 }
 for(const [cls,c]of Object.entries(D.classes)){c.damageScaling=compiled['class:'+cls];c.damageScaling.note='职业主属性为'+statName(p.defs.CLASSES[cls].primary)+'；武器基础与基础荆棘按职业伤害倍率成长。职业固有首领增伤 '+pct(p.defs.BALANCE.boss[cls]||0)+'，仍只作用于读取目标条件增伤的伤害路径。';}
 for(const [id,profile]of Object.entries(compiled))if(E[id])E[id].damageScaling=profile;
 for(const r of Object.values(D.reactions)){const c=statusComponents(r.precursor).find(c=>c.reaction===r.id.slice(9));E[r.id].damageScaling={components:[c],modifiers:[],links:E[r.id].related,summary:'前置异常与命中属性同时满足时触发；反应伤害和后续施加状态分开结算。'};compiled[r.id]=E[r.id].damageScaling;}
 D.damageScaling={version:1,routes,typeNames,sourceCount:Object.keys(compiled).length,entryCount:Object.values(E).filter(e=>e.damageScaling).length,componentCount:Object.values(compiled).reduce((n,v)=>n+v.components.length,0)};
 if(unknown.length)throw Error('Unclassified damage operations '+JSON.stringify(unknown));
 return {coverage,sourceCount:sources.size,compiled,unknown};
};
