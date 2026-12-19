'use strict';
module.exports={
u_power:['仅允许正常施放强技，强技不消耗资源；打击和绝技被禁止施放。','Only Powers can be cast normally, at no resource cost. Strikes and Arts are blocked.'],
u_strike:['仅允许正常施放打击，提供 300% 更多打击伤害并设置一次 100% 强度重施；同一施放上下文的重施取最大比例，不累加次数。','Only Strikes can be cast normally, with 300% more Strike damage and one 100%-strength recast. Recast rules in the same cast context keep the largest percentage rather than adding repeats.'],
u_veil:['战斗中自动维持隐匿增益；由增益自身提供伤害、暴击与其他效果。','Automatically maintains Veil during combat. Damage, critical and other effects come from the buff itself.'],
u_titanform:['战斗中自动维持泰坦形态，按当前技能有效等级创建增益；增益属性分别进入对应属性组。','Automatically maintains Titan Form in combat, creating the buff at its effective skill level. Buff stats enter their respective groups.'],
u_avatarform:['战斗中自动维持元素化身，按当前技能有效等级创建增益；增益属性分别进入对应属性组。','Automatically maintains Avatar of the Elements in combat at its effective skill level. Buff stats enter their respective groups.'],
u_maxpoison:['成功施加中毒时直接达到当前中毒层数上限；不会跳过施加概率或免疫检查。','A successful Poison application reaches the current Poison stack cap immediately. Application chances and immunity checks still apply.'],
u_bleed3:['施加流血时将保存的单层流血伤害乘 3；与普通持续伤害加成分开处理。','Multiplies stored per-stack Bleed damage by 3 when applied, separately from ordinary increased Damage over Time.'],
u_resolve_dmg:['当前决心每层增加 4% 全伤增幅 dmg_all_bp；10 层为 +40%，与同组全伤增幅相加。','Each current Resolve stack adds 4% to dmg_all_bp, or +40% at ten stacks, added to the same all-damage amplification group.'],
u_thorns3:['自然荆棘有 30% 几率造成三倍伤害；这项概率不等于面板荆棘常驻提高 200%。','Natural Thorns have a 30% chance to deal triple damage. This does not grant a permanent 200% increase to the displayed Thorns value.'],
u_react2:['元素反应完成后追加一段 60% 强度的同类反应伤害，独立于普通直接命中。','After an elemental reaction, adds another damage event of the same reaction at 60% strength, separate from ordinary direct hits.'],
u_combo15:['终结技每消耗一个连击点，本次额外伤害组增加 15%，与本次资源消耗等额外伤害同组相加。','Each Combo spent by a Finisher adds 15% to the cast extra-damage group, added to other extra damage such as resource-spend bonuses.'],
u_six:['非审判状态下，六种有脉冲的光环以 40% 系数补充脉冲；选择的光环照常轮换。未激活光环不会因此提供其常驻属性。','Outside Judgment, supplies pulses from all six pulse-capable Dark Auras at 40% strength while selected auras keep rotating. Inactive auras do not grant their passive stats from these pulses.']
};
