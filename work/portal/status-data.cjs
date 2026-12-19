'use strict';
const fs=require('fs'),path=require('path');
module.exports=function statusData(D,p,root){
 const E=D.entries,links=[],seen=new Set(),locale=JSON.parse(fs.readFileSync(path.join(root,'work/extracted/lang/zh-CN.json'))),zh=s=>locale.src[s]||locale.ui[s]||s;
 const S={...p.kit_data.STATUS,...p.kit_data.BUFFS,...p.desk_data.ESTATUS};
 require('./reaction-data.cjs')(D,p);
 const label=id=>E['status:'+id]?.name||zh(S[id]?.name||id),tag=s=>({basic:'打击',strong:'强技',special:'绝技',fire:'火焰',cold:'冰霜',lightning:'闪电',poison:'毒素',physical:'物理',prism:'棱彩',quake:'震地',finisher:'终结',spell:'法术',attack:'攻击',summon:'召唤',melee:'近战',projectile:'投射物',aoe:'范围'}[s]||zh(s));
 const srcInfo=id=>id.startsWith('class:')?{id,name:D.classes[id.slice(6)]?.name+'职业机制',route:'classes/'+id.slice(6),image:D.classes[id.slice(6)]?.image,class:id.slice(6),cat:'class'}:E[id];
 const add=(source,sid,role,note,extra={})=>{if(!S[sid]||!srcInfo(source))return;const key=[source,sid,role,note].join('|');if(seen.has(key))return;seen.add(key);links.push({source,status:'status:'+sid,role,note,...extra});};
 const cond=s=>require('./game-condition.cjs')(s,D,p);
 const selector=s=>!s||s==='all'?'':s.startsWith('st:')?'限定'+label(s.slice(3))+'状态事件':s.startsWith('ab:')?'限定'+(E['skill:'+s.slice(3)]?.name||'指定技能'):s.startsWith('kind:')?'限定'+tag(s.slice(5)):s.startsWith('tag:')?'限定'+tag(s.slice(4))+'标签':'限定来源说明的技能';
 const eventNames={hit:'命中时',cast:'施放时',pre:'技能命中前',hurt:'受击时',kill:'击杀时',sec:'每秒检查',start:'战斗开始',crit:'暴击时',status:'施加状态时',eat:'消耗状态时',react:'元素反应时',wave:'每波开始',potion:'使用药水时',block:'格挡时',dodge:'闪避时',fatal:'受到致命伤害时',spend:'消耗技能资源时',bufend:'增益结束时',dot:'持续伤害结算时',death:'死亡时',buff:'增益变化时',expire:'状态到期时',trick:'宠物戏法触发时',aswitch:'光环自动交接时'};
 // 0.53.178 runtime-only aura actions use different paths: echo preserves Zeal,
 // unleash consumes it, Judgment supplies effective full Zeal without adding stacks.
 const auras=Object.entries(p.kit_data.WYRM_AURAS||{}),auraBuffs=auras.map(([,a])=>a.buff),pendingCasts=[];
 const auraRelease=(source,note)=>{for(const [,a]of auras){const rel=S[a.buff]?.release;if(!rel)continue;if(rel.st)add(source,rel.st,'apply',note+'；仅对应光环的释放伤害命中后施加，且需有实际狂热层数和存活的范围内目标');if(rel.shield)add(source,'wb_scaleguard','apply',note+'；选择壁垒光环且有实际狂热时，释放获得自身屏障');}};
 const auraPulse=(source,note,retort=false)=>{for(const [,a]of auras){const pulse=S[a.buff]?.pulse;if(!pulse||retort&&!(pulse.pm>0))continue;if(pulse.st)add(source,pulse.st,'apply',note+'；仅选择带该异常的对应光环且脉冲命中存活目标时施加');if(pulse.st5&&!retort)add(source,pulse.st5,'apply',note+'；还需有效狂热至少 5 层，且脉冲命中存活目标');}};
 const auraBenefit=(source,note)=>{for(const sid of auraBuffs)add(source,sid,'benefit',note);};
 const token=(v,d)=>{if(typeof v!=='string'||!v.startsWith('$'))return Number(v)||0;return d.tok?.[v.slice(1)]?.[0]||0;};
 const ruleNotes=(r,d)=>{const chance=r.ch===undefined?'':Math.min(100,token(r.ch,d)/100)+'% 基础概率',icd=token(r.icd,d),nth=Math.trunc(token(r.nth,d)/10000),per=Math.trunc(token(r.per,d)/10000);return [eventNames[r.on]||'按来源触发事件',selector(r.sel),...(r.if||[]).map(cond),per?'每累计 '+per+' 点事件量触发':nth>1?'每第 '+nth+' 次满足条件的事件触发':'',chance,icd?'内置冷却 '+icd/10000+' 秒':''].filter(Boolean).join('；');};
 const conditionRefs=(source,value,note)=>{
  if(typeof value==='string'){
   const c=value.split(':');
   if(['h','e'].includes(c[0])&&['buff','nobuff','st','nost','stacks'].includes(c[1]))add(source,c[2],'benefit',note+'；'+cond(value));
   else if(c[0]==='h'&&c[1]==='aura'){if(c[2]==='any')auraBenefit(source,note+'；当前有光环，或处于审判期间');else if(p.kit_data.WYRM_AURAS?.[c[2]])add(source,p.kit_data.WYRM_AURAS[c[2]].buff,'benefit',note+'；对应光环当前激活，审判期间已装备的该光环也满足');add(source,'dragonform','benefit',note+'；审判期间按已装备光环判定，任意光环条件也满足');}
   else if(c[0]==='h'&&c[1]==='glow'){add(source,'glow','benefit',note+'；检查有效狂热层数，审判期间按当前层数上限判定');add(source,'dragonform','benefit',note+'；审判期间提供满层有效狂热，不实际生成可消耗层数');}
   else if(c[0]==='h'&&c[1]==='auras')auraBenefit(source,note+'；检查已装备且已解锁的不同光环数量，不检查同时激活的数量');
   else if(c[0]==='e'&&c[1]==='kind'){for(const [sid,s]of Object.entries(p.kit_data.STATUS))if(s.kind===c[2])add(source,sid,'benefit',note+'；'+cond(value));}
   else if(c[0]==='e'&&c[1]==='ctl'){for(const [sid,s]of Object.entries(p.kit_data.STATUS))if(['cc','slow','root'].includes(s.kind))add(source,sid,'benefit',note+'；'+cond(value));}
  }else if(value&&typeof value==='object')for(const v of Object.values(value))conditionRefs(source,v,note);
 };
 function rules(source,d){for(const r of d.rules||[]){const notes=ruleNotes(r,d);for(const a of r.do||[]){if(!Array.isArray(a))continue;if(['st','st_near','st_all','st_around','st_rand'].includes(a[0]))add(source,a[1],'apply',notes+({st_near:'；施加给自身 '+token(a[2],d)/10+' 米内目标',st_all:'；施加给所有存活目标',st_around:'；施加给目标周围 '+token(a[2],d)/10+' 米内敌人',st_rand:'；随机目标'}[a[0]]||''));if(a[0]==='buff')add(source,a[1],'apply',notes+'；获得自身增益');if(a[0]==='unbuff')add(source,a[1],'consume',notes+'；移除自身增益');}conditionRefs(source,r.if,'触发前提');}
  for(const r of d.rules||[])for(const a of r.do||[]){
   const note=ruleNotes(r,d);
   if(a[0]==='buff_rand')for(const sid of a.slice(1))add(source,sid,'apply',note+'；从来源列出的增益中随机获得一种');
   if(a[0]==='cleanse')for(const [sid,s]of Object.entries(p.desk_data.ESTATUS))if(s.on==='hero')add(source,sid,'consume',note+'；清除角色当前异常状态');
   if(a[0]==='dot_burst')for(const [sid,s]of Object.entries(p.kit_data.STATUS))if(s.kind==='dot'&&(!a[2]||a[2]===sid))add(source,sid,a[3]==='eat'?'consume':'benefit',note+'；引爆剩余持续伤害'+(a[3]==='eat'?'并移除该异常':'，保留该异常'));
   if(a[0]==='glow')add(source,'glow','apply',note+'；需要当前存在光环且不在审判期间，产生实际狂热层数');
   if(a[0]==='aura_echo'){add(source,'glow','benefit',note+'；有实际狂热且不在审判期间时，复制当前光环的释放效果，不消耗狂热');auraBenefit(source,note+'；复制当前光环的释放效果，不切换光环');auraRelease(source,note);}
   if(a[0]==='aura_unleash'){add(source,'glow','consume',note+'；需要当前有光环且不在审判期间，释放后清除全部实际狂热');add(source,'wb_vow','apply',note+'；释放成功后获得与消耗狂热等量的自身增益层数');auraRelease(source,note);}
   if(a[0]==='aura_retort'){auraBenefit(source,note+'；使用当前光环脉冲反击攻击者');auraPulse(source,note,true);}
   if(a[0]==='jext')add(source,'dragonform','enhance',note+'；只延长已经存在且尚未到期的审判，累计延长有上限');
   if(['dmg_glow','heal_glow'].includes(a[0])){add(source,'glow','benefit',note+'；按有效狂热层数增强追伤或治疗');add(source,'dragonform','benefit',note+'；审判期间按狂热层数上限增强追伤或治疗');}
   if(a[0]==='cast'&&p.skill_data.SKILLS[a[1]])pendingCasts.push({source,skill:a[1],note});
  }
  for(const f of d.fx||[]){if(['pot','stmax','bmax'].includes(f[0]))add(source,f[1],'enhance',f[0]==='pot'?'改变效力、持续时间或固定时长；具体值见来源效果':'改变最大层数；具体值见来源效果');if(f[0]==='cstat'||f[0]==='cdmg'||f[0]==='ccrit')conditionRefs(source,f[1],'满足状态条件后获得属性或伤害');
   if(f[0]==='key'){
    if(['wb_keep','wb_halfkeep','wb_fresh'].includes(f[1]))add(source,'glow','apply','光环交接清空旧狂热后，为新光环保留或添加起始层数，数量见来源效果');
    if(f[1]==='wb_fastglow')add(source,'glow','enhance','实际狂热生成动作获得双倍层数，不改变审判的满层判定');
    if(['wb_shift','wb_shift2','wb_quick'].includes(f[1])){auraBenefit(source,'缩短多个已装备光环的自动交接间隔，不让单光环自行交接');add(source,'glow','consume','光环自动交接时释放并清空旧狂热，再按保留效果设置新光环层数');auraRelease(source,'多个光环自动交接时');}
    if(['wb_violent','wb_emberrel','wb_furnace'].includes(f[1])){for(const sid of auraBuffs)if(S[sid]?.release)add(source,sid,'enhance','增强光环交接释放的对应效果，具体范围见来源效果');}
    if(f[1]==='wb_shed'){add(source,'wb_scaleguard','apply','任意光环以实际狂热释放时获得屏障；壁垒光环强化原屏障，其余光环额外生成屏障');add(source,'glow','benefit','光环释放屏障按实际释放的狂热层数计算');}
    if(f[1]==='wb_jext')add(source,'dragonform','enhance','审判持续时间增加，击杀还能延长本次审判，累计延长有上限');
    if(f[1]==='wb_six'){auraBenefit(source,'未当前激活的其他已装备光环每秒以 40% 强度额外脉冲，审判期间不使用此分支');auraPulse(source,'其他已装备光环以 40% 强度额外脉冲时');}
    if(f[1]==='wb_choir'){add(source,'dragonform','enhance','审判期间未装备的其他光环以 50% 强度额外脉冲');auraPulse(source,'审判期间未装备光环的额外脉冲');}
    if(f[1]==='wb_twicepulse'){auraBenefit(source,'仅装备一个光环且不在审判期间时，光环脉冲频率翻倍');auraPulse(source,'单光环脉冲频率翻倍时');}
    if(['wb_barbed','wb_splashback','wb_vein','wb_faith'].includes(f[1]))add(source,'glow','benefit','按有效狂热增强对应追伤、范围、治疗或伤害，审判期间使用当前层数上限');
    if(f[1]==='wb_bleedaura'){add(source,'bleed','benefit','目标已经流血时，光环脉冲伤害提高；本词条的流血来源见自身触发规则');}
   }
   if(f[0]==='amod'&&f[2]==='glowcast')add(source,'glow','apply','对应技能施放时生成实际狂热，需要当前有光环且不在审判期间');
   if(f[0]==='amod'&&f[2]==='castguard')add(source,'wb_castguard','apply','对应技能施放时生成或叠加自身屏障，受最大生命上限约束');
  }
 }
 const groups=[['skill',p.skill_data.SKILLS],['node',p.kit_data.TALENTS],['ascnode',p.kit_data.TALENTS],['asc',p.kit_data.ASCENDANCIES],['unique',p.wiki_data.UNIQUES],['mythic',p.kon_data.ITEMS],['primal',p.divine_data.WEAPON],['bless',p.bless_data.BLESSINGS],['minion',p.minion_data.MINIONS],['status',p.kit_data.BUFFS]];
 for(const [cat,tab]of groups)for(const [id,d]of Object.entries(tab)){const source=cat+':'+id;if(!E[source])continue;rules(source,d);
  if(cat==='skill'){
   for(const hit of [...d.hits||[],...d.end||[],...d.zend||[]]){for(const st of hit.st||[]){const base=Number(st[1])/100,last=(Number(st[1])+Number(st[2])*9)/100;add(source,st[0],'apply','命中后施加；基础概率 '+Math.min(100,base)+'%'+(last!==base?' → '+Math.min(100,last)+'%（有效等级 1 → 10）':'')+'；'+(Number(st[3])>0?'每次 '+st[3]+' 层':'层数取决于本次消耗')+(st[4]?'；'+cond(st[4]):'')+(hit.when?'；仅在来源说明的对应段命中时生效':''));}
    for(const [type,sid]of Object.entries(hit.st_type||{}))add(source,sid,'apply',tag(type)+'伤害段命中后施加；按该技能元素轮换生效');if(hit.gen)add(source,hit.gen[0],'apply','此段命中获得自身增益'+(hit.gen.length>=3?'；需要暴击':''));
   }
   for(const buff of d.buffs||[])add(source,Array.isArray(buff)?buff[0]:buff,'apply','施放获得自身增益；具体层数、范围及条件见技能效果');if(d.spend)add(source,d.spend[0],'consume','施放消耗层数；消耗量和追加收益见技能效果');if(d.need)add(source,d.need[0],'benefit','施放前需要至少 '+d.need[1]+' 层实际资源；审判提供的有效满层不能替代此门槛');
   conditionRefs(source,{hits:d.hits,when:d.when},'技能效果条件');
  }
  if(cat==='status'){if(d.pulse?.st)add(source,d.pulse.st,'apply','该增益的战斗脉冲命中附近敌人时施加');if(d.pulse?.st5)add(source,d.pulse.st5,'apply','该增益战斗脉冲命中存活目标且有效狂热至少 5 层时施加');if(d.st)add(source,d.st,'apply','该增益的反击效果命中时施加');if(d.burst?.st)add(source,d.burst.st,'apply','屏障破裂或到期爆发时，对范围内仍存活的敌人施加');if(d.release?.st)add(source,d.release.st,'apply','光环以实际狂热交接释放后，对范围内仍存活的敌人施加');if(d.release?.shield)add(source,'wb_scaleguard','apply','光环以实际狂热释放时获得自身屏障');}
 }
 for(const [cls,d]of Object.entries(p.kit_data.CLASS_KIT))rules('class:'+cls,d);
 if(auras.length){
  for(const [ak,a]of auras){const source=E['aura:'+ak]?'aura:'+ak:'class:doomcaller';add(source,a.buff,'apply','达到解锁等级并装备光环后激活；多个光环按已装备顺序自动交接');add('class:doomcaller',a.buff,'apply','达到解锁等级并装备光环后激活；多个光环按已装备顺序自动交接');add('status:dragonform',a.buff,'benefit','审判期间所有已装备光环同时生效，不需要逐个交接');if(S[a.buff]?.release?.shield)add(source,'wb_scaleguard','apply','光环以实际狂热释放时获得自身屏障');if(S[a.buff]?.pulse?.st5)add(source,S[a.buff].pulse.st5,'apply','该增益战斗脉冲命中存活目标且有效狂热至少 5 层时施加');}
  add('class:doomcaller','glow','consume','光环自动交接时释放并清空旧狂热，再按保留效果设置新光环层数');auraRelease('class:doomcaller','多个光环自动交接时');
  add('status:dragonform','glow','benefit','审判期间提供满层有效狂热，不实际生成可消耗层数');auraPulse('status:dragonform','审判期间已装备光环的战斗脉冲');
 }
 // Skills invoked by item rules retain their actual application and consumption paths.
 for(const {source,skill,note}of pendingCasts)for(const r of links.slice().filter(r=>r.source==='skill:'+skill&&['apply','consume'].includes(r.role)))add(source,r.status.slice(7),r.role,note+'；通过额外触发的对应技能施加或消耗状态，具体条件和范围见该技能');
 for(const [id,d]of Object.entries(p.desk_data.EABIL)){for(const f of d.fx||[])if(f[0]==='st')add('ability:'+id,f[1],'apply','敌人技能施加；作用对象与概率见技能说明');if(d.self)add('ability:'+id,d.self,'apply','怪物施放此技能时获得自身增益');}
 // Source modifiers in an equipped support change its own skill; they are not independent applications.
 const baseLinks=links.slice();for(const [id,d]of Object.entries(p.skill_data.SUPPORTS)){const useful=(d.mods||[]).some(m=>['stchance','stacks','stdur','buffdur','spend'].includes(m[0]));if(useful)for(const r of baseLinks.filter(r=>r.source==='skill:'+d.for&&['apply','consume'].includes(r.role)))add('support:'+id,r.status.slice(7),'enhance','装在'+(E['skill:'+d.for]?.name||'对应技能')+'上时改变状态相关效果；本身不额外施加状态');for(const m of d.mods||[]){if(m[0]==='glowcast')add('support:'+id,'glow','apply','对应技能施放时生成实际狂热，需要当前有光环且不在审判期间');if(m[0]==='castguard')add('support:'+id,'wb_castguard','apply','对应技能施放时生成或叠加自身屏障，受最大生命上限约束');}rules('support:'+id,d);}
 for(const [cat,tab]of groups)for(const [id,d]of Object.entries(tab)){const source=cat+':'+id;if(!E[source])continue;for(const f of d.fx||[])if(f[0]==='amod'&&['stchance','eat','spend','buffdur','buffpot'].includes(f[2]))for(const [skill,sk]of Object.entries(p.skill_data.SKILLS)){const sel=f[1],ok=sel==='all'||sel==='ab:'+skill||sel==='ab:'+sk.src||sel==='kind:'+sk.kind||sel.startsWith('tag:')&&(sk.tags||[]).includes(sel.slice(4));if(ok&&(!d.cls||d.cls==='*'||d.cls===sk.cls))for(const r of baseLinks.filter(r=>r.source==='skill:'+skill&&['apply','consume'].includes(r.role)))add(source,r.status.slice(7),'enhance','改变'+(E['skill:'+skill]?.name||'对应技能')+'的状态相关参数；具体值见来源效果');}}
 for(const [sid,d]of Object.entries(p.kit_data.BUFFS))for(const mechanism of ['pulse','burst','release'])if(d[mechanism]?.st){const target=d[mechanism].st;for(const r of baseLinks.filter(r=>r.status==='status:'+sid&&r.role==='apply'))add(r.source,target,'apply','通过'+label(sid)+'，在'+(mechanism==='burst'?'屏障破裂或到期爆发':mechanism==='release'?'实际狂热释放':'战斗脉冲命中')+'时施加；需满足该增益的触发与范围条件');}
 for(const [sid,d]of Object.entries(p.kit_data.BUFFS))if(d.pulse?.st5)for(const r of baseLinks.filter(r=>r.status==='status:'+sid&&r.role==='apply'))add(r.source,d.pulse.st5,'apply','该增益战斗脉冲命中存活目标且有效狂热至少 5 层时施加');
 for(const [id,d]of Object.entries(p.sigil_data.SIGILS)){const [cat,key]=d.fx.split(':'),target=({u:'unique',k:'mythic',w:'primal',d:'primal'}[cat]||'primal')+':'+key;for(const r of links.slice().filter(r=>r.source===target))add('sigil:'+id,r.status.slice(7),r.role,r.note);}
 // Runtime-only skill consumption fields are explicit rather than guessed from names.
 for(const [id,d]of Object.entries(p.skill_data.SKILLS)){for(const h of d.hits||[]){if(h.eat&&typeof h.eat[0]==='string')add('skill:'+id,h.eat[0],'consume','命中消耗目标状态；具体倍率及条件见技能效果');if(h.burst)for(const [sid,s]of Object.entries(p.kit_data.STATUS))if(s.kind==='dot'&&(h.burst[0]==='all'||h.burst[0]===sid||h.burst[0]===s.type))add('skill:'+id,sid,'consume','引爆目标持续伤害；范围、比例与是否移除见技能效果');}}
 const specs={vs_slowed_bp:{statuses:Object.keys(p.kit_data.STATUS).filter(k=>['slow','root'].includes(p.kit_data.STATUS[k].kind)),note:'目标具有减速或定身状态时生效；硬控制单独存在时不满足'},vs_stunned_bp:{statuses:Object.keys(p.kit_data.STATUS).filter(k=>p.kit_data.STATUS[k].kind==='cc'),note:'目标具有硬控制时生效；包括眩晕、踉跄与冻结'},vs_bleed_bp:{statuses:['bleed'],note:'目标已有流血时生效；撕裂是独立状态，不自动代替流血'},vs_poison_bp:{statuses:['poison'],note:'目标已有中毒时生效'},vs_burn_bp:{statuses:['burn'],note:'目标已有燃烧时生效'},vs_static_bp:{statuses:['static'],note:'目标已有充能时生效'},vuln_bp:{statuses:['vulnerable'],note:'目标已有易伤时，增加对应易伤条件增伤'}};
 specs.vs_stunned_bp.note='游戏词条“对眩晕”按硬控制类别判定：眩晕、踉跄、冻结都能触发。定身和减速单独存在时不满足；韧性计数属于另一套判定。';
 specs.vs_slowed_bp.note='游戏词条“对减速”检查减速或定身：冰冷、恍惚、束缚、锁链都能触发。眩晕、踉跄、冻结单独存在时不满足。';
 for(const [key,d]of Object.entries(specs))for(const sid of d.statuses)add('stat:'+key,sid,'benefit',d.note);
 const defs=fs.readFileSync(path.join(root,'outputs/recovered/core/defs.gd'),'utf8'),num=key=>Number(defs.match(new RegExp('const '+key+'[^=]*=\\s*(\\d+)'))?.[1]);
 D.conditions=[{key:'vs_healthy_bp',title:'健康目标伤害',formula:'目标生命 > '+num('HEALTHY_ABOVE_PCT')+'%',text:'检查敌人的当前生命，不检查自己。恰好 80% 不生效。适合开场，后半场覆盖下降。',example:'敌人最大生命 1,000：801～1,000 生效；800 不生效。'}, {key:'vs_injured_bp',title:'受伤目标伤害',formula:'目标生命 < '+num('INJURED_BELOW_PCT')+'%',text:'检查敌人的当前生命。恰好 30% 不生效；目标回血离开区间后失去条件。',example:'敌人最大生命 1,000：1～299 生效；300 不生效。'}, {key:'vs_distant_bp',title:'远处目标伤害',formula:'目标中心距离 > '+num('DISTANT_DM')/10+' 米',text:'严格超过 6 米。远程职业仍需看怪物是否贴近；恰好 6 米不生效。'},...Object.entries(specs).map(([key,d])=>({key,title:E['stat:'+key]?.name||key,formula:'目标已有对应状态',text:d.note,statuses:d.statuses.map(k=>'status:'+k)}))];
 for(const c of D.conditions)if(E['stat:'+c.key]){E['stat:'+c.key].condition=c;E['stat:'+c.key].desc=c.text;}
 const kindNames={dot:'持续伤害',cc:'硬控制',slow:'减速',root:'定身',amp:'伤害加深',weak:'伤害削弱',vuln:'易伤'};
 for(const [sid,d]of Object.entries(S)){const e=E['status:'+sid];if(!e)continue;const group=p.kit_data.STATUS[sid]?'enemy':p.kit_data.BUFFS[sid]?'hero':d.on==='hero'?'incoming':'enemy-buff';e.statusGroup=group;e.statusAlias=p.desk_data.ESTATUS[sid]?.src||sid;e.statusKind=d.kind||'';e.statusKindName=kindNames[d.kind]||(group==='hero'?'自身增益':group==='incoming'?'角色异常':'怪物增益');e.duration=d.ms||0;e.stackCap=d.max||1;e.statusFacts=[];
  e.conditionKeys=D.conditions.filter(c=>c.statuses?.includes(e.id)).map(c=>c.key);
  e.statusSearchKinds=group==='enemy'?[d.kind]:group==='incoming'?(d.stun?['cc']:[d.move_mult_bp,d.aspd_mult_bp,d.move_bp,d.aspd_bp].some(v=>v<0)?['slow']:[]):[];
  if(group==='enemy'&&['slow','root','cc'].includes(d.kind))e.statusFacts.push(d.kind==='cc'?'满足游戏词条“对眩晕”的条件（硬控制判定）。':'满足游戏词条“对减速”的条件（减速或定身判定）。');
  if(d.kind==='slow')e.statusFacts.push('基础攻击速度降低 '+d.aspd+'%，移动速度降低 '+d.move+'%。多个减速分别取当前最大攻速削减和移速削减，不把百分比直接相加。');
  if(d.kind==='root')e.statusFacts.push('禁止移动，仍可攻击射程内目标。定身也满足减速增伤。');
  if(d.kind==='cc')e.statusFacts.push('不能移动或行动；单独的硬控制不满足“对减速”。'+(sid==='stagger'?'踉跄使用软控韧性计数，但增伤判定仍属于“对眩晕”。':''));
  if(d.kind==='dot')e.statusFacts.push('基础每 '+d.iv/1000+' 秒结算一次；状态伤害独立于原技能的命中倍率。'+(d.carry?'重复施加会把剩余伤害带入新一轮，不能简单按层数翻倍。':''));
  if(group==='hero')e.statusFacts.push(d.ms?'同名增益的基础持续 '+d.ms/1000+' 秒；成长、刷新和消耗按施加来源。':d.res?'资源型增益，由职业技能产生并消耗，不按普通倒计时到期。':'基础没有普通持续倒计时；保留与移除按来源机制。');
  if(sid==='glow')e.statusFacts.push('基础上限 5 层；战斗中有光环时每累计 3 次每秒检查获得 1 层。交接时清空旧层数，再按保留效果设置新层数。审判期间只有满层有效值，不会凭空补满可消耗的实际层数。');
  if(sid==='dragonform')e.statusFacts.push('审判期间已装备的全部光环同时生效，暂停自动交接与普通狂热生成；狂热加成按当前层数上限计算。需要实际狂热的技能门槛仍检查实际层数。');
  if(['cc','slow','root'].includes(d.kind))e.statusFacts.push('连续控制受韧性递减。首领和小首领：'+(d.kind==='slow'||sid==='stagger'?'软控时长依次为基础的 65% → 45% → 30%，后续保持 30%。':'硬控时长依次为基础的 50% → 25% → 0%，后续暂时无法施加。')+'最后一次成功施加控制后 12 秒重置计数。');
  for(const [type,rid]of Object.entries(d.react||{})){const r=p.kit_data.REACTIONS[rid];e.statusFacts.push('已有'+e.name+'时，被'+tag(type)+'命中触发'+zh(r.name)+'：'+zh(r.desc).replace(/\{damage\}/g,String(r.pm/10)+'%')+' 触发通常消耗本状态一层；保留反应状态的效果另算。');if(r.st)add('status:'+sid,r.st,'apply','已有'+e.name+'后再受'+tag(type)+'命中，通过'+zh(r.name)+'施加');}
  if(d.full?.st)add('status:'+sid,d.full.st,'apply','叠满触发后的范围传播；触发层数 '+d.full.at);
  if(group==='incoming')e.statusFacts.push('这是怪物施加给角色的异常，与角色施加给敌人的同名状态分开结算。');
 }
 for(const e of Object.values(E).filter(e=>e.cat==='status'))if(!links.some(r=>r.status===e.id&&r.role==='apply'))e.statusFacts.push('当前可查询的来源尚未列出独立施加方式，不把它作为开荒配装的前提。');
 // Reactions are named sources; an elemental hit needs an existing precursor.
 for(const r of Object.values(D.reactions)){
  add(r.id,r.precursor,'consume',r.trigger+'；通常消耗一层前置状态，反应保留效果另算');
  if(r.result)add(r.id,r.result,'apply',r.trigger+'；先结算反应伤害，再施加'+label(r.result)+'；本次反应不享受本次新施加的状态');
 }
 const reactHit=(source,type,note)=>{for(const r of Object.values(D.reactions))if(r.hitTypes.includes(type)&&r.result)add(source,r.result,'apply',note+'；需目标命中前已有'+label(r.precursor)+'，触发'+r.name+'；反应伤害后施加'+label(r.result),{via:r.id,requires:'status:'+r.precursor});};
 for(const [id,d]of Object.entries(p.skill_data.SKILLS))for(const [phase,hs]of [['直接／持续命中',d.hits],['引导结束',d.end],['区域结束',d.zend]])for(const h of hs||[])if(h.pm>0)for(const type of d.cycle||[h.type||d.type])reactHit('skill:'+id,type,phase+'的'+tag(type)+'伤害段'+(h.when?'；还需满足该段周期条件':''));
 for(const [cat,tab]of groups)for(const [id,d]of Object.entries(tab))for(const r of d.rules||[])for(const a of r.do||[])if(a[0]==='edmg')for(const type of a[2]==='same'?['fire','cold','lightning']: [a[2]])reactHit(cat+':'+id,type,ruleNotes(r,d)+'；独立元素追伤属性为'+tag(type));
 // Copy indirect reaction chains after adding them, including equipped sigils.
 for(const [id,d]of Object.entries(p.sigil_data.SIGILS)){const [cat,key]=d.fx.split(':'),target=({u:'unique',k:'mythic',w:'primal',d:'primal'}[cat]||'primal')+':'+key;for(const r of links.slice().filter(r=>r.source===target&&r.via))add('sigil:'+id,r.status.slice(7),r.role,r.note,{via:r.via,requires:r.requires});}
 D.statusLinks=links;D.statusSources=Object.fromEntries([...new Set(links.map(r=>r.source))].map(id=>{const info=srcInfo(id);if(info.cat==='status'&&!info.class){const classes=[...new Set(links.filter(r=>r.status===id&&r.role==='apply').map(r=>srcInfo(r.source)?.class).filter(c=>c&&c!=='*'))];if(classes.length===1)info.class=classes[0];}return [id,info];}));
 D.statusGroups={enemy:'施加给敌人的异常',hero:'自身增益与资源',incoming:'怪物施加给你的异常','enemy-buff':'怪物自身增益'};
 D.statusGuide={tenacity:p.defs.TENACITY_PCT,soft:p.defs.TENACITY_SOFT_PCT,resetSeconds:num('TENACITY_TICKS')/num('TICKS_PER_SEC')};
 return D;
};
