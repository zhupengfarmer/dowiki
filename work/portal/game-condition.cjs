'use strict';
module.exports=function renderCondition(value,D,p){
 const a=String(value).split(':'),E=D.entries,state=k=>E['status:'+k]?.name||k,skill=k=>E['skill:'+k]?.name||k;
 const types={physical:'物理',fire:'火焰',cold:'冰霜',lightning:'闪电',poison:'毒素',arcane:'奥术'},kinds={basic:'打击',strong:'强技',special:'绝技'},states={cc:'眩晕、踉跄或冻结',slow:'冰冷或恍惚等减速',root:'束缚或锁链等定身',dot:'持续伤害异常',amp:'承伤加深状态'};
 if(a[0]==='e'){
  const n=state(a[2]),map={st:'目标已有'+n,nost:'目标没有'+n,stacks:'目标'+n+'至少 '+a[3]+' 层',kind:'目标具有'+(states[a[2]]||a[2]),ctl:'目标具有减速、定身或硬控制',boss:'目标是首领或小首领',big:'目标是精英及以上强敌',far:'目标中心距离严格超过 6 米',near:'目标中心距离不超过 6 米','hp<':'目标生命严格低于 '+a[2]+'%','hp>':'目标生命严格高于 '+a[2]+'%'};
  if(map[a[1]])return map[a[1]];
 }else if(a[0]==='h'){
  const aura=k=>state(p.kit_data.WYRM_AURAS?.[k]?.buff||k),n=state(a[2]),map={buff:'自身已有'+n,nobuff:'自身没有'+n,stacks:'自身'+n+'至少 '+a[3]+' 层',shield:'自身当前有护盾',sum:'自身存在'+skill(a[2])+'召唤物','hp<':'自身生命严格低于 '+a[2]+'%','hp>':'自身生命严格高于 '+a[2]+'%','mana<':'自身资源严格低于 '+a[2]+'%','mana>':'自身资源严格高于 '+a[2]+'%',pot0:'当前药水数量为零',ail:'自身当前有怪物施加的异常',aura:a[2]==='any'?'自身有当前光环或处于审判状态':'自身的'+aura(a[2])+'生效（包括审判同时激活的已装备光环）',glow:'当前有效狂热至少 '+a[2]+' 层（审判按狂热上限）',auras:'已装备且已解锁的不同光环恰好 '+a[2]+' 个'};
  if(map[a[1]])return map[a[1]];
 }else{
  const map={crit:'该次事件暴击',main:'命中本次技能主目标',fight:'战斗阶段',travel:'行进阶段',one:'场上仅剩一名存活敌人',melee:'受到近战攻击',ranged:'受到远程攻击',type:'该次事件伤害属性为'+types[a[1]],kind:'使用'+kinds[a[1]]+'栏位技能',spent:'该次事件消耗量至少 '+a[1],react:'触发'+(D.reactions?.[a[1]]?.name||({thermal:'热冲击',shatter:'碎裂',overload:'过载'}[a[1]])),crowd:'自身 4 米内至少 '+a[1]+' 名敌人',alone:'自身 '+Number(a[1])/10+' 米内没有敌人',cor:'当前处于黄昏或更高难度',shbreak:'结束的增益属于护盾增益'};
  if(map[a[0]])return map[a[0]];
 }
 throw Error('Unknown condition '+value);
};
