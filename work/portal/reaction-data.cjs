'use strict';
module.exports=function(D,p){
 D.cats.reaction={name:'元素反应',group:'enemies',intro:'前置异常、命中属性、反应伤害与后续状态。',icon:'dock_bestiary'};
 D.reactions={};
 const names={thermal:'热冲击',shatter:'碎裂',overload:'过载'},types={cold:'冰霜',fire:'火焰',lightning:'闪电'};
 for(const [sid,s]of Object.entries(p.kit_data.STATUS))for(const [type,rid]of Object.entries(s.react||{})){
  const r=p.kit_data.REACTIONS[rid],state=D.entries['status:'+sid],result=r.st?D.entries['status:'+r.st]:null,id='reaction:'+rid;
  const trigger='目标已有'+state.name+'，再受到'+types[type]+'伤害命中';
  const desc=trigger+'：消耗一层'+state.name+'，造成 '+r.pm/10+'% 武器伤害的'+types[r.type]+'伤害'+(r.r?'，范围 '+r.r/10+' 米':'')+(result?'，随后施加'+result.name:'')+'。';
  D.entries[id]={id,key:rid,cat:'reaction',name:names[rid],route:'enemies/reaction/'+rid,image:result?.image||state.image,desc,related:['status:'+sid,...(result?[result.id]:[])],reaction:{precursor:sid,hitTypes:[type],result:r.st||'',type:r.type,pm:r.pm,r:r.r||0,trigger},mechanicsNotes:[['触发顺序','正伤害技能先结算本次命中，再检查命中前已有的异常，消耗一层前置状态，结算反应伤害，最后施加反应附带状态。本次命中刚施加的异常要等后续命中才能参与反应。'],['状态与条件',result?'本次反应不享受它刚施加的'+result.name+'；后续命中才受益。被消耗的最后一层前置状态会先消失，对该状态的条件增伤可能不再作用于本次反应。':'反应没有额外施加状态；范围命中的其他敌人不需要同样的前置异常。'],['附加规则','一段命中最多触发一次匹配反应。反应保留效果可以避免消耗前置异常。普通独立追伤不会继续触发反应，明确可反应的元素追伤可以。']]};
  D.reactions[rid]={id,name:names[rid],...D.entries[id].reaction};
 }
};
