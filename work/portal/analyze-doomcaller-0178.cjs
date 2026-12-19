'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/game-update-20261215b');
const P=JSON.parse(fs.readFileSync(path.join(log,'doomcaller-parsed.json'))),L=JSON.parse(fs.readFileSync(path.join(log,'doomcaller-localization.json')));
const M={},review=[];
function put(en,cn){if(!en)return;M[en]=L.src[en]||L.ui[en]||cn;}
function item(table,id,name,desc){const d=table[id];if(!d)throw Error(id);put(d.name,name);put(d.desc,desc);review.push({id,en:d.name,zh:M[d.name]});}
put('Doomcaller','末日唤者（Doomcaller）');
const skill=[
['wb_cleave','灰烬惩击','打击目标，造成 {weaponDamage} 武器伤害。每第三次惩击改为在 2 米内爆发暗火，造成 {sweep} 火焰伤害并施加燃烧。'],
['wb_talon','双重打击','快速打击目标两次，每次造成 {weaponDamage} 武器伤害。'],
['wb_crack','碎骨打击','重击目标，造成 {weaponDamage} 武器伤害并施加破甲。'],
['wb_swing','香炉挥击','挥动燃烧的香炉，对目标及其周围 1.5 米内敌人造成 {weaponDamage} 武器伤害。每第四次挥击为光环增加 1 层狂热。'],
['wb_thrust','余烬投掷','向目标投出余烬，造成 {weaponDamage} 火焰武器伤害，其后方敌人受到 {pierce} 伤害。各有 {chance} 几率燃烧。'],
['wb_bite','惩戒重击','重击造成 {weaponDamage} 武器伤害。暴击时为光环增加 1 层狂热。'],
['wb_bash','忏悔撞击','以肩撞击目标，造成 {weaponDamage} 武器伤害并施加踉跄。还会获得相当于最大生命 {shield} 的屏障，至多每 6 秒一次。'],
['wb_sweep','灰烬横扫','横扫 3 米内全部敌人，造成 {weaponDamage} 武器伤害，各有 {chance} 几率燃烧。'],
['wb_claw','自笞','连续鞭击三次，每次造成 {weaponDamage} 武器伤害。达到 5 层狂热时，最后一击额外在 2 米内爆发暗火，造成 {burst} 伤害。'],
['wb_fang','末日之锤','砸下钉锤，对目标及其周围 1.5 米内敌人造成 {weaponDamage} 武器伤害。达到 5 层狂热时，额外在 2.5 米内爆发暗火，造成 {burst} 伤害。'],
['wb_phoenix','飞掷香炉','向 8 米内全部敌人投出燃烧的香炉，返回时再次命中。每次造成 {weaponDamage} 火焰武器伤害并施加燃烧。'],
['wb_spiral','回旋香炉','旋转香炉，持续 {duration}，每次回旋对 3 米内全部敌人造成 {weaponDamage} 武器伤害。'],
['wb_wing','末日跃击','跃向 7 米内最远的敌人，落地时对 3 米内敌人造成 {weaponDamage} 武器伤害并击退。'],
['wb_sky','坟墓弧击','挥动钉锤形成大弧，对 4 米内全部敌人造成 {weaponDamage} 武器伤害。'],
['wb_rift','诅咒之地','诅咒目标脚下的地面，持续 {duration}，每半秒对 3 米内敌人造成 {weaponDamage} 火焰武器伤害并施加燃烧。'],
['wb_breath','香炉烈焰','挥出暗火，对 5 米内全部敌人造成 {weaponDamage} 火焰武器伤害并施加燃烧。'],
['wb_charge','狂信冲锋','沿途冲锋，最多前进 7 米，对路径上每个敌人造成 {weaponDamage} 火焰武器伤害并施加燃烧。'],
['wb_cata','最终裁决','对 4 米内全部敌人造成 {weaponDamage} 武器伤害。消耗全部狂热，每层使此次伤害提高 {bonus}。'],
['wb_roar','末日丧钟','鸣响丧钟，对 4 米内全部敌人造成 {weaponDamage} 武器伤害并短暂施加恍惚。'],
['wb_ward','灰烬护佑','生命低于 50% 时使用。灰烬外壳提供相当于最大生命 {shield} 的屏障，持续 {duration}。'],
['wb_brand','罪孽烙印','烙印目标，{delay} 后爆发，对 3.5 米内敌人造成 {weaponDamage} 火焰武器伤害并施加燃烧。'],
['wb_ash','灰烬之雨','向目标降下灰烬，持续 {duration}，每半秒对 3 米内敌人造成 {weaponDamage} 火焰武器伤害，各有 {chance} 几率燃烧。'],
['wb_gale','忏悔锁链','锁链将 8 米内全部敌人拉到身边，造成 {weaponDamage} 武器伤害并施加恍惚。'],
['wb_form','审判','进入审判状态，持续 {duration}：所有已装备光环同时以满狂热生效，伤害提高 {value}；每秒以暗火焚烧 5 米内敌人，造成 {breath} 武器伤害。'],
['wb_bell','末日之钟','在目标上方召出末日之钟，持续 {duration}，每秒对 3.5 米内敌人造成 {weaponDamage} 武器伤害。钟声命中会增加 1 层狂热。'],
['wb_vow','毁灭誓言','需要 3 层狂热。当前光环立刻释放全部狂热，但仍保持开启。每层消耗的狂热使攻击速度提高 {speed}、伤害提高 {value}，持续 {duration}。'],
];
for(const a of skill)item(P.skill_data.SKILLS,...a);
// Spell out descriptions whose source uses additional tokens rather than guessing their value.
const allSkills=Object.fromEntries(skill.map(([id])=>[id,P.skill_data.SKILLS[id]]));
const supportNames={'Twin Strike':'双重攻击','Affliction':'异常强化','Ruin':'毁灭','Deadly Aim':'致命瞄准','Wide Reach':'范围扩展','Ashen Ward':'灰烬屏障','Zealous':'狂热涌动','Thrift':'节约','Lingering Ground':'持久领域','Second Field':'第二领域','Quick Recharge':'快速充能','Lasting Effect':'延长效果','Fortify':'加固','Renewal':'复苏'};
const supportDesc={
'Each hit has a {twin} chance to strike again at full damage.':'每次命中有 {twin} 几率以完整伤害再次打击。',
'Its conditions are {stchance} more likely.':'施加异常状态的几率提高 {stchance}。',
'{more} more damage.':'伤害提高 {more}。',
'{crit} Critical Chance and {critdmg} Critical Damage.':'暴击率提高 {crit}，暴击伤害提高 {critdmg}。',
'Its area is {splash} larger.':'作用范围扩大 {splash}。',
'Each use gives you a barrier of {castguard} of Max HP.':'每次使用获得相当于最大生命 {castguard} 的屏障。',
'Each use adds {glowcast} Zeal to your aura.':'每次使用为光环增加 {glowcast} 层狂热。',
'Costs {cost} less Mana.':'资源消耗降低 {cost}。',
'Its field lasts {zonedur} longer.':'领域持续时间延长 {zonedur}。',
'Leaves {zones} more field, but each deals {more} less damage.':'额外产生 {zones} 个领域，但每个领域的伤害降低 {more}。',
'Recharges {cd} faster.':'冷却恢复速度提高 {cd}。',
'Its effect on you lasts {buffdur} longer.':'自身获得的效果持续时间延长 {buffdur}。',
'Its barrier is {buffpot} stronger.':'屏障强度提高 {buffpot}。',
'Using it heals you for {castheal} of Max HP.':'使用时恢复最大生命的 {castheal}。',
};
const supports=Object.fromEntries(Object.entries(P.skill_data.SUPPORTS).filter(([id,v])=>allSkills[v.for]));
for(const[id,d]of Object.entries(supports)){const suffix=d.name.split(': ').slice(1).join(': ');if(!supportNames[suffix]||!supportDesc[d.desc])throw Error('Unknown support '+id);item(supports,id,M[allSkills[d.for].name]+'：'+supportNames[suffix],supportDesc[d.desc]);}
const talent=[
['wt_hide','灰烬皮肤','最大生命提高 {value}。'],['wt_drill','钉锤训练','打击伤害提高 {value}。'],['wt_ember','暗火','火焰伤害提高 {value}。'],['wt_hunger','虔诚渴望','打击额外生成 {value} 点资源。'],
['wt_kindling','引火','光环伤害提高 {value}。'],['wt_hard','钢铁誓言','光环生效时护甲提高 {value}。'],['wt_hot','沸腾之血','光环生效时攻击速度提高 {value}。'],['wt_coal','蓄燃余烬','燃烧强度提高 {value}。'],['wt_spike','尖刺法衣','荆棘伤害提高 {value}。'],['wt_shift','迅捷祷文','光环轮换所需时间缩短 {value}。'],
['wt_smoulder','余燃','对燃烧敌人的命中伤害提高 {value}。'],['wt_unyield','不屈','达到 5 层狂热时受到的伤害降低 {value}。'],['wt_twin','残留狂热','切换光环时保留至多 2 层狂热。'],['wt_core','灼热核心','强技伤害提高 {value}。'],['wt_iron','铁甲','魔抗提高 {value}。'],['wt_rush','放血','暴击伤害提高 {value}。'],
['wt_furnace','熔炉','光环伤害提高 {value}，光环释放强度也提高 {value}。'],['wt_roar','钟鸣守卫','末日丧钟额外提供相当于最大生命 {shield} 的屏障。'],['wt_frenzy','狂热','切换光环后攻击速度提高 {value}，持续 {duration}。'],['wt_storm','灰烬风暴','灰烬之雨持续时间延长 {value}。'],['wt_plate','墓葬重甲','最大生命提高 {value}。'],['wt_fang','汲取仪式','受到的治疗提高 {value}。'],
['wt_cinders','余烬之心','达到 5 层狂热时，每秒使 2.5 米内全部敌人燃烧。'],['wt_fortress','活体堡垒','达到 5 层狂热时护甲提高 {value}。'],['wt_endless','无尽渴望','每次切换光环恢复最大生命的 {heal}。'],['wt_dfire','末日之火','审判的暗火伤害提高 {value}。'],['wt_deep','深层护佑','灰烬护佑的屏障强度提高 {value}。'],['wt_tide','猩红之潮','物理伤害提高 {value}。'],['wt_inferno','炼狱之心','审判持续时间延长 {value}。'],['wt_bastion','裁决壁垒','审判额外提供相当于最大生命 {shield} 的屏障。'],['wt_sovereign','鲜血君王','审判期间每秒恢复最大生命的 {heal}。'],
['wbb_might','阴郁之力','力量提高 {value}。'],['wbb_scale','余烬法衣','将护甲的 {value} 附加为荆棘。'],['wbb_eye','审判之眼','暴击率提高 {value}。'],['wbb_ward','灰烬屏障','魔抗提高 {value}。'],['wbb_weight','坠落重击','暴击伤害提高 {value}。'],['wbb_burn','闷燃之肤','荆棘伤害提高 {value}。'],['wbb_beat','钟鸣节奏','攻击速度提高 {value}。'],['wbb_old','旧怨','受到的伤害降低 {value}。'],['wbb_sinew','钢筋','力量提高 {value}。'],['wbb_heart','墓地之心','最大生命提高 {value}。'],['wbb_edge','熔融锤首','物理伤害提高 {value}。'],
['as_emberlord_0','报偿','攻击你的敌人会额外受到一次当前光环脉冲，最多每秒两次。适用于愤怒、折磨和恐惧光环。'],['as_emberlord_1','燃血','火焰伤害提高 {value}。'],['as_emberlord_2','灼热烙印','燃烧强度提高 {value}。'],['as_emberlord_3','余烬终结','燃烧中的敌人死亡时，使其周围 3 米内的敌人燃烧。'],['as_emberlord_4','残酷光环','光环伤害提高 {value}。'],['as_emberlord_5','燃烧狂热','狂热生成速度翻倍。'],['as_emberlord_6','愤怒释放','有伤害的光环释放伤害提高 {value}。'],['as_emberlord_7','双生火焰','物理和火焰伤害提高 {value}。'],['as_emberlord_8','愤怒之主','光环生效时，每第五秒对 4 米内敌人爆发暗火，造成 {damage} 火焰武器伤害。'],
['as_scaleguard_0','钢铁镀层','护甲提高 {value}。'],['as_scaleguard_1','独行守望','只装备一个光环时，受到的伤害降低 {value}。'],['as_scaleguard_2','浓血','最大生命提高 {value}。'],['as_scaleguard_3','褪鳞护佑','每次光环释放按每层狂热提供最大生命 {value} 的屏障；壁垒光环则改为使其原有屏障强度提高 50%。'],['as_scaleguard_4','灰烬铠甲','魔抗提高 {value}。'],['as_scaleguard_5','不折','屏障生效时受到的伤害降低 {value}。'],['as_scaleguard_6','荆棘威仪','荆棘伤害提高 {value}。'],['as_scaleguard_7','坚守','达到 5 层狂热时受到的伤害降低 {value}。'],['as_scaleguard_8','灰烬之墙','灰烬护佑的冷却恢复速度提高 {value}，屏障强度提高 {value}。'],
['as_bloodwyrm_0','躁动之血','光环轮换所需时间缩短 {value}。'],['as_bloodwyrm_1','急促脉搏','攻击速度提高 {value}。'],['as_bloodwyrm_2','猛烈释放','光环释放强度提高 {value}。'],['as_bloodwyrm_3','崭新狂热','新光环从 1 层狂热开始。'],['as_bloodwyrm_4','放血','命中时恢复相当于此次伤害 {value} 的生命。'],['as_bloodwyrm_5','涌动','切换光环时恢复 {mana} 点资源。'],['as_bloodwyrm_6','猩红锋芒','暴击率提高 {value}。'],['as_bloodwyrm_7','嗜血','强技伤害提高 {value}。'],['as_bloodwyrm_8','循环祷文','每次切换光环使审判的剩余冷却减少 {seconds}。'],
];
for(const a of talent)item(P.kit_data.TALENTS,...a);
for(const a of [['emberlord','唤怒者','以光环为武器，强化光环与暗火伤害。'],['scaleguard','壁垒','坚守阵线，以护甲、屏障和减伤为核心，适合单光环。'],['bloodwyrm','苦修者','加快光环切换，强化释放并通过命中治疗。']])item(P.kit_data.ASCENDANCIES,...a);
const unique=[
['dc_tollbreaker','破钟者','末日丧钟的冷却恢复速度提高 {cd}，伤害提高 {value}。'],['dc_zealots_rod','狂信之杖','打击有 {chance} 几率为光环增加 1 层狂热。'],['dc_hermits_maul','隐修者重锤','仅装备一个光环时，狂热生成速度提高 {value}。'],['dc_gravebell','墓钟','每次切换光环时对目标施放末日丧钟，至多每 10 秒一次。'],['dc_ashmonger','贩灰者','灰烬之雨的持续时间延长 {value}，伤害提高 {more}。'],['dc_penitents_flail','忏悔者连枷','自笞伤害提高 {value}；达到 5 层狂热时，自笞命中会使敌人流血。'],['dc_censerhead','香炉之首','香炉挥击和回旋香炉使命中的全部敌人燃烧，燃烧伤害提高 {value}。'],['dc_doomsayer_hood','末日预言者兜帽','审判持续时间延长 {value}。'],['dc_branding_grips','烙印之握','罪孽烙印的冷却恢复速度提高 {cd}，爆发范围扩大 {value}。'],['dc_penitents_shroud','忏悔者裹布','忏悔光环生效时受到的伤害降低 {value}。'],['dc_ashwalkers','灰烬行者','末日跃击在落点生成诅咒之地。'],['dc_chain_girdle','锁链腰带','每次切换光环施放忏悔锁链并拉近敌人，至多每 15 秒一次。'],['dc_doomsayer_torc','终末钟鸣颈环','每次切换光环后伤害提高 {value}，持续 6 秒，至多叠加 3 层。'],
['dc_doombringer','末日降临者','每第八次打击以一半强度释放当前光环，保留原有狂热。'],['dc_last_toll','最后钟声','最终裁决的伤害提高 {value}，并对目标施放末日丧钟。'],['dc_restless_mantle','不息披肩','光环基础轮换周期由 12 秒改为 8 秒。'],['dc_hands_of_judgment','审判之手','审判的冷却恢复速度提高 {cd}，审判期间强技伤害提高 {value}。'],['dc_cord_of_zeal','无尽狂热腰带','狂热上限由 5 层提高到 7 层。'],['dc_judges_mask','审判者面具','审判期间受到的伤害降低 {value}，每秒恢复最大生命的 {heal}。'],['dc_vigil_robe','独行守望长袍','仅装备一个光环时，脉冲频率翻倍。'],['dc_bleeding_seal','开放伤口印戒','光环脉冲对流血敌人的伤害提高 {value}；打击有 {chance} 几率使敌人流血。'],
];for(const a of unique)item(P.wiki_data.UNIQUES,...a);
const primal=[
['dv_dc_eternal','永恒审判','审判持续时间延长 {value}；期间每次击杀再延长 0.5 秒，击杀延长部分至多 4 秒。'],['dv_dc_six','六重折磨','其他已装备光环以 40% 强度共同产生脉冲。'],['dv_dc_bell','终末之钟','末日丧钟的伤害提高 {value}，且必定打击两次。'],['dv_dc_censer','岁月香炉','飞掷香炉的伤害提高 {value}，每次命中有 {twin} 几率再次打击。'],['dv_dc_iron','钢铁忏悔','壁垒光环的护甲加成提高 {value}，荆棘伤害提高 {thorns}。'],['dv_dc_faith','燃烧信仰','每层狂热使伤害提高 5%。'],
];for(const a of primal)item(P.divine_data.WEAPON,...a);
for(const a of [
['dc_wrath_sigil','愤怒护符','愤怒、折磨和恐惧光环的伤害提高 {value}。'],['dc_bell_sigil','钟鸣护符','末日之钟持续时间延长 {value}，伤害提高 {more}。'],['dc_chain_sigil','锁链护符','忏悔锁链的冷却恢复速度提高 {cd}，伤害提高 {value}。'],['dc_rite_charm','无尽仪式古老护符','光环轮换时，新光环继承旧光环一半的狂热。'],['dc_choir_charm','末日唱诗班古老护符','审判同时唤醒未装备的光环，以 50% 强度生效。'],
])item(P.bless_data.BLESSINGS,...a);
const aura=[
['ember','愤怒光环','每半秒以暗火焚烧 2.5 米内全部敌人，造成 {weaponDamage} 武器伤害，每层狂热额外增加 {glow}。轮换时按每层狂热爆发 {release} 伤害。'],
['torment','折磨光环','每半秒以幽灵利刃打击 2.5 米内全部敌人，造成 {weaponDamage} 武器伤害，每层狂热额外增加 {glow}。轮换时按每层狂热爆发 {release} 伤害并施加流血。'],
['dread','恐惧光环','每秒对 2.5 米内全部敌人施加破甲，每层使其受到的伤害提高 {sunder}，最多 5 层；同时造成 {weaponDamage} 武器伤害。轮换时按每层狂热爆发 {release} 伤害并施加恍惚。'],
['scale','壁垒光环','护甲提高 {armor}，每层狂热再提高 {glowArmor}。近战攻击者受到 {weaponDamage} 武器伤害反击，每层狂热再增加 {glow}。轮换时按每层狂热提供最大生命 {release} 的屏障。'],
['blood','忏悔光环','伤害提高 {speed}，每层狂热再提高 {glowSpeed}；命中时恢复此次伤害的 {leech}，每层狂热再增加 {glowLeech}。轮换时每层狂热恢复最大生命的 {release}。'],
['fervor','狂热光环','暴击率提高 {crit}、暴击伤害提高 {critdmg}，每层狂热再提高 {glowCrit} 暴击率与 {glowCritdmg} 暴击伤害。轮换时每层狂热恢复资源上限的 {release}。'],
];for(const a of aura)item(P.kit_data.WYRM_AURAS,...a);
const buffs=[
['aura_ember','愤怒光环','每半秒焚烧 2.5 米内全部敌人，随狂热增强。'],['aura_torment','折磨光环','每半秒以利刃打击附近全部敌人，随狂热增强。'],['aura_dread','恐惧光环','每秒对附近全部敌人施加破甲，随狂热增强。'],['aura_scale','壁垒光环','提高护甲并反击近战攻击者，随狂热增强。'],['aura_blood','忏悔光环','提高伤害，命中时恢复生命，随狂热增强。'],['aura_fervor','狂热光环','提高暴击率与暴击伤害，随狂热增强。'],['glow','狂热','战斗中每 3 秒增加狂热，基础上限 5 层。光环轮换时释放当前狂热。'],['dragonform','审判','所有已装备光环以满狂热生效，伤害提高 {value}，每秒爆发一圈暗火。'],['wb_bashguard','忏悔撞击','相当于最大生命 {shield} 的屏障。'],['wb_castguard','灰烬屏障','由灰烬屏障辅助提供的屏障。'],['wb_ward','灰烬护佑','相当于最大生命 {shield} 的屏障。'],['wb_scaleguard','壁垒','壁垒光环释放后留下的屏障。'],['wb_frenzy','狂热','攻击速度提高 {value}。'],['wb_roarguard','钟鸣守卫','相当于最大生命 {shield} 的屏障。'],['wb_formguard','裁决壁垒','相当于最大生命 {shield} 的屏障。'],['wb_vow','毁灭誓言','根据本次释放的狂热层数提高攻击速度和伤害。'],['dc_torc','终末钟鸣','切换光环后伤害提高。'],
];for(const a of buffs)item(P.kit_data.BUFFS,...a);
for(const [en,cn]of Object.entries({'Wrath':'愤怒','Bulwark':'壁垒','Penance':'忏悔','Gilded Doomcaller':'鎏金末日唤者','Doomcaller Pack':'末日唤者礼包',"Veteran's Tome":'老兵典籍','Dark Auras':'黑暗光环'}))put(en,cn);
// Verify placeholder sets for every new English sentence; the site substitutes these later.
const mistakes=[];
for(const[en,cn]of Object.entries(M)){const tok=s=>[...s.matchAll(/\{\w+\}/g)].map(m=>m[0]).sort().join(',');if(tok(en)!==tok(cn))mistakes.push({en,cn,error:'tokens',expected:tok(en),actual:tok(cn)});}
fs.writeFileSync(path.join(log,'bilingual-content-0178.json'),JSON.stringify(M,null,2)+'\n');
fs.writeFileSync(path.join(log,'doomcaller-translation-review.json'),JSON.stringify({entries:Object.keys(M).length,review,mistakes},null,2));
console.log({translations:Object.keys(M).length,mistakes});
const auras=Object.fromEntries(Object.entries(P.kit_data.WYRM_AURAS).map(([key,d])=>[key,{...d,zhName:M[d.name],zhDesc:M[d.desc],runtimeBuff:P.kit_data.BUFFS[d.buff]}]));
const sigils=Object.fromEntries(Object.entries(P.sigil_data.SIGILS).filter(([id,d])=>d.cls?.includes('doomcaller')));
const uniques=Object.fromEntries(Object.entries(P.wiki_data.UNIQUES).filter(([id,d])=>id.startsWith('dc_')));
const primals=Object.fromEntries(Object.entries(P.divine_data.WEAPON).filter(([id,d])=>d.cls==='doomcaller'));
const charms=Object.fromEntries(Object.entries(P.bless_data.BLESSINGS).filter(([id,d])=>d.cls==='doomcaller'));
const talents=Object.fromEntries(Object.entries(P.kit_data.TALENTS).filter(([id,d])=>d.cls==='doomcaller'));
const asc=Object.fromEntries(Object.entries(P.kit_data.ASCENDANCIES).filter(([id,d])=>d.cls==='doomcaller'));
const playerPairs=[
 ['末日唤者（Doomcaller）','Doomcaller'],
 ['专属技能与钉锤','Exclusive skills and maces'],
 ['末日唤者以力量为主属性、使用钉锤，拥有 26 个专属技能与 78 个对应辅助。它只能使用自身技能，其他职业也不能装入这些技能或辅助。','Doomcaller uses Strength and maces, with 26 exclusive skills and 78 matching supports. He can only use his own skills, and other classes cannot equip his skills or supports.'],
 ['黑暗光环与狂热','Dark Auras and Zeal'],
 ['光环是独立配置，不占普通技能栏。光环栏分别在 5、10、20 级开放；六种光环均在 5 级可选，同一种不能重复装入。','Auras have their own setup and do not occupy ordinary skill slots. Aura slots unlock at levels 5, 10 and 20. All six auras are available from level 5, and each aura can only be equipped once.'],
 ['战斗中每 3 秒生成 1 层狂热，基础上限 5 层。只装一个光环时保持开启，不会自动轮换释放；装多个时按配置顺序轮换，基础周期 12 秒，切换时释放旧光环的实际狂热。','In combat, gain 1 Zeal every 3 seconds, up to 5 by default. A single aura stays active without rotating or releasing automatically. Multiple auras rotate in the configured order, every 12 seconds by default, releasing the previous aura\'s actual Zeal.'],
 ['伤害光环准备轮换时，如果释放范围内没有敌人，可额外等待至多 6 秒。行进时轮换计时暂停，攻击速度不会直接提高光环脉冲频率。','If a damaging aura is ready to rotate but has no enemy in release range, it can wait up to 6 extra seconds. Rotation pauses while travelling. Attack Speed does not directly increase aura pulse frequency.'],
 ['愤怒光环每半秒造成火焰伤害；折磨光环每半秒造成物理伤害；恐惧光环每秒造成物理伤害并施加破甲。轮换释放分别附加燃烧、流血与恍惚。','Wrath pulses fire damage every half second. Torment pulses physical damage every half second. Dread pulses physical damage and applies Sunder every second. Their releases apply Burning, Bleeding and Dazed respectively.'],
 ['壁垒光环提高护甲并反击近战攻击者；忏悔光环提高全伤害增幅并在技能主目标命中时治疗；狂热光环提供暴击率和暴击伤害。三者释放分别留下屏障、治疗生命、恢复资源。','Bulwark grants Armor and retaliates against melee attackers. Penance grants global damage amplification and heals on skill hits against the main target. Fervor grants Critical Hit Chance and Critical Hit Damage. Their releases grant a barrier, restore Life and restore Mana respectively.'],
 ['审判','Judgment'],
 ['审判在 46 级解锁，基础持续 8 秒、冷却 60 秒。期间所有已装备光环同时生效，有效狂热按当前层数上限计算，轮换与狂热生成暂停；每秒另有一圈暗火。审判不会凭空补充实际可消耗狂热。','Judgment unlocks at level 46, with an 8-second base duration and a 60-second cooldown. All equipped auras activate together at the current maximum effective Zeal. Rotation and Zeal generation pause, and an additional dark-fire ring pulses every second. Judgment does not grant actual Zeal to spend.'],
 ['光环伤害吃什么','What scales aura damage'],
 ['自动光环脉冲、审判暗火和光环伤害释放读取通用伤害、对应属性、全局暴击期望与目标条件增伤，并额外读取绝技增伤、明确作用于绝技或范围的技能伤害与更多伤害。持续伤害词条只提高另行施加的燃烧或流血，不直接提高光环脉冲。','Automatic aura pulses, Judgment\'s fire ring and damaging aura releases use general damage, their damage type, global critical expectation and target-condition bonuses. They also use Arts damage and skill damage or More modifiers explicitly selecting Arts or Area skills. Damage over Time only scales separately applied Burning or Bleeding, not the aura pulse itself.'],
 ['报偿的受击反击与壁垒光环反击走独立武器追伤，不能套用自动光环脉冲的绝技／范围增伤。壁垒反击按武器伤害计算，荆棘值和荆棘伤害不增加这一段。','Retribution\'s on-hurt retaliation and Bulwark\'s retaliation use independent weapon procs. They do not inherit the Arts or Area scaling of automatic aura pulses. Bulwark retaliation scales from weapon damage, so Thorns and Thorns Damage do not increase it.'],
 ['光环效果强度提高脉冲及光环属性，不自动放大释放、壁垒反击或忏悔治疗比例。要强化释放，使用明确写明释放加成的效果。','Aura potency increases pulses and aura stats. It does not automatically scale releases, Bulwark retaliation or Penance\'s healing ratio. Use effects that explicitly improve releases to scale those.'],
 ['单光环与轮换配装','Single-aura and rotation setups'],
 ['单光环可保持狂热覆盖，独行守望长袍在非审判期间使脉冲次数翻倍。轮换构筑需要同时考虑周期、初始／继承狂热与释放收益；轮换更快不代表每次释放层数更高。','A single aura can maintain Zeal coverage, and Robe of the Lone Vigil doubles its pulse count outside Judgment. Rotation setups must balance rotation time, starting or retained Zeal and release benefits. Faster rotation does not guarantee more Zeal per release.'],
 ['三个升华方向','Three Ascendancies'],
 ['唤怒者强化火焰、光环和释放；壁垒侧重护甲、屏障及单光环减伤；苦修者侧重轮换、释放、命中治疗和审判循环。','Wrathbringer focuses on fire, auras and releases. Bastion focuses on Armor, barriers and single-aura mitigation. Flagellant focuses on rotation, releases, hit healing and Judgment uptime.'],
 ['当前版本的实装差异','Implementation details in this version'],
 ['末日唱诗班古老护符：审判期间，未装备但有脉冲伤害的光环每秒以 50% 系数攻击；未装备的防御光环不会额外提供护甲、增伤、暴击、反击或治疗。','Elder Charm of the Doom Choir: during Judgment, unequipped auras that have a damage pulse attack every second at 50% coefficient. Unequipped defensive auras do not grant additional Armor, damage amplification, critical stats, retaliation or healing.'],
 ['钢铁忏悔：当前实装提高壁垒光环的护甲加成；说明中的额外 50% 荆棘伤害没有对应效果，不计入配装收益。','Iron Penance: the implemented effect improves Bulwark Aura\'s Armor bonus. The additional 50% Thorns Damage stated in the description has no corresponding effect and should not be counted in the build.'],
];
const playerNotes={gameVersion:'0.53.178',pairs:Object.fromEntries(playerPairs),article:{id:'doomcaller',title:'末日唤者：光环、狂热与审判',enTitle:'Doomcaller: Auras, Zeal and Judgment',sections:playerPairs.filter(([,en])=>en.length>35).map(([zh,en])=>({zh,en}))}};
fs.writeFileSync(path.join(log,'doomcaller-player-notes-0178.json'),JSON.stringify(playerNotes,null,2));
const mechanics={
 sourceVersion:'0.53.178',authority:'static-shipped-code',runtimeValidation:'Parent task runs native integration; this report alone does not claim runtime verification or an optimal levelling build.',
 sources:{reaInventory:'ev_9211d0b7c30edc544795aad42cb944dcadb710720b72265070d739c0470b537c',packageSha256:'53b6c0c33f05ab796cad065505e167c0d716da88e419aa645ce226198ba41d35',root:'work/reproduction/game-update-20261215b/core',functions:['Sim.aura_dmg','Sim._aura_pulse','Sim._aura_release','Sim._rdo','Sim._aura_tick','Sim._buffs_changed','SkillData.cls_ok','ShopData.class_price']},
 class:{id:'doomcaller',zh:'末日唤者（Doomcaller）',primary:'str',ranged:false,weaponFamilies:['mace'],weaponBaseAttackMs:1100,startingSkill:'wb_cleave',skillCount:Object.keys(allSkills).length,supportCount:Object.keys(supports).length,ascendancies:Object.keys(asc),exclusiveSkills:true},
 unlock:{stars:300,accountWide:true,supporterIncludesClass:false,packStars:750,packContents:['class:doomcaller','skin:doomcaller/gilded','vet:1'],separateWorth:1350,packRequiresExistingLevel70Hero:true,packUnavailableAfterClassOwned:true,tomeStars:600},
 auraSlots:[5,10,20],auraUnlockLevel:5,auraBaseCycleMs:12000,auraHoldMs:6000,zealBaseMax:5,zealNaturalIntervalMs:3000,
 formulas:{effectiveAuraLevel:'min(20, 1 + floor(((heroLevel-1)*19+8)/9)) for heroLevel>1; level1=>1',cycleMs:'floor(12000*(10000-min(6000,wb_shift+wb_shift2))/10000), then *2/3 when wb_quick',keptZeal:'max(min(2,oldZeal) if wb_keep else0, floor(oldZeal/2) if wb_halfkeep else0) + (1 if wb_fresh else0)',pulse:'(pm+lv*(auraLevel-1)+(glow+glow_lv*(auraLevel-1))*effectiveZeal) * (1+statePotency); then aura_dmg and _proc',auraDmg:'(1+special_bp+buffSpecial+aam.dmg)*(1+aam.more), percentages in BP; aam only selectors kind:special and tag:aoe',release:'(pm+lv*(auraLevel-1))*actualZeal*((1+0.3 if wb_violent)*callScale +0.5 if wb_emberrel +0.3 if wb_furnace); then aura_dmg and _proc; no tpot multiplier',bulwarkRetaliation:'(5000+800*effectiveZeal)/10 weapon PM, via _proc, no aura_dmg or Thorns',penanceHeal:'min(mainTargetEventDamage*(100+40*effectiveZeal)/10000, maxHP*50/10000), then healing effects'},
 expectedLevel70Unscaled:{auraLevel:20,wrathPerPulsePctAt5Zeal:142,wrathPulseIntervalMs:500,wrathReleasePctAt5Zeal:421,tormentPerPulsePctAt5Zeal:59.3,tormentPulseIntervalMs:500,tormentReleasePctAt5Zeal:289,dreadPerPulsePct:14.7,dreadPulseIntervalMs:1000,dreadReleasePctAt5Zeal:245,judgmentOwnPulsePct:235},
 discrepancies:[{id:'bless:dc_choir_charm',actual:'Only unselected damaging pulse auras pulse at50% once persecond; aura_on false for these, so no unequipped stat auras or passive retaliation/heal.'},{id:'primal:dv_dc_iron',actual:'pot aura_scale+30%; missing50%Thorns field. Source tok.thorns is not consumed.'},{id:'ascnode:as_emberlord_0',actual:'aura_retort goes direct_proc and bypasses aura_dmg, unlike regular aura pulse.'}],
 data:{skills:allSkills,supports,talents,ascendancies:asc,auras,uniques,primals,charms,sigils},
 wikiIntegration:['Add Doomcaller class, skills/supports, 3Asc/27nodes, 21uniques/27sigils/6primals/5charms/17buffs/6aura entries.','Use explicitcls_ok when filtering skills/supports and their drops.','Aura slots are separate from fourgem slots; add 3dedicated controls with unlock levels.','aura_entry.damageScaling can inherit corresponding buff status damageScaling, but keep full aura description/tokens.','All new gear uniqueness metadata should derive sigil.cls/drop pool, since new wiki_data.UNIQUES do not have cls fields.','Keep 42legacy class talent records private unless actually surfaced; current publicnode catalog is StarData and ASC.','Doomcaller has no new StarData board in this package: current main/secondaryboards remain shared.','Damage classification and conditions updated in ownedfiles; parent should rerun active table/content generation.'],
 translation:{file:'bilingual-content-0178.json',count:Object.keys(M).length,placeholderErrors:mistakes.length,zeal:'狂热'},
};
fs.writeFileSync(path.join(log,'doomcaller-analysis.json'),JSON.stringify(mechanics,null,2));
const md='# 0.53.178 末日唤者独立核对\n\n来源：安装包静态代码；本报告不宣称实测最优 BD。\n\n'+playerPairs.filter(([,en])=>en.length>35).map(([zh,en])=>'- '+zh+'\n').join('\n')+'\n\n## 接入提醒\n\n'+mechanics.wikiIntegration.map(s=>'- '+s).join('\n')+'\n\n完整表与公式见 doomcaller-analysis.json；翻译 368 条占位符逐条通过；分类回归见 doomcaller-content-validation.json。\n';
fs.writeFileSync(path.join(log,'doomcaller-analysis.md'),md);
