'use strict';
const fs=require('fs'),path=require('path'),p=path.join(__dirname,'i18n/manual.json'),m=JSON.parse(fs.readFileSync(p));
Object.assign(m,{
'每次切换光环时对目标施放末日丧钟，至多每 10 秒一次。':'Each aura handover casts Doom Toll at the target, at most once every 10 seconds.',
'末日跃击在落点生成诅咒之地。':'Doom Leap creates Cursed Ground at its landing point.',
'每次切换光环施放忏悔锁链并拉近敌人，至多每 15 秒一次。':'Each aura handover casts Chains of Penance and pulls enemies closer, at most once every 15 seconds.',
'每第八次打击以一半强度释放当前光环，保留原有狂热。':'Every eighth Strike releases the current aura at half strength while preserving Zeal.',
'光环基础轮换周期由 12 秒改为 8 秒。':'Changes the base aura rotation period from 12 seconds to 8 seconds.',
'狂热上限由 5 层提高到 7 层。':'Raises the Zeal cap from 5 stacks to 7 stacks.',
'仅装备一个光环时，脉冲频率翻倍。':'Doubles pulse frequency when only one aura is equipped.',
'其他已装备光环以 40% 强度共同产生脉冲。':'Other equipped auras also pulse at 40% strength.',
'每层狂热使伤害提高 5%。':'Each Zeal stack grants 5% increased damage.'
});fs.writeFileSync(p,JSON.stringify(m,null,2));
