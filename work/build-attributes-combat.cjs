const fs = require('fs');
const path = require('path');
const root=path.resolve(__dirname,'..'), out=[];
const sim=fs.readFileSync(path.join(root,'outputs/recovered/core/sim.gd'),'utf8');
const defs=fs.readFileSync(path.join(root,'outputs/recovered/core/defs.gd'),'utf8');
function add(key,name,meaning,formula,cap='未见通用硬上限',base=0,notes='',evidence=[]){out.push({key,name,meaning,formula,cap,base,notes,evidence,consumer_status:'confirmed'});}
const E=(...n)=>n.map(x=>'core/sim.gd:'+x);
add('main','主属性词缀（生成别名）','装备生成时改写为该装备职业的str/dex/int，最终提高伤害；不是compute_stats直接读取的字面键。','_stat_key(main,cls)=Defs.CLASSES[cls].primary；之后按对应属性汇总','由生成值与角色主属性公式决定',0,'若人为构造stats.main而不经过生成映射，compute_stats装备统计循环不会自动改写这个键。',['core/items.gd:814','core/sim.gd:1571']);
add('dmg_flat','附加基础伤害','与武器伤害相加，之后享受主属性和职业倍率。','atk=tot.wdmg(default1)+tot.dmg_flat；hit=max(1,atk*(100+primary)/100*class_dmg_pct/100)',undefined,0,'不是最终伤害直接增加。',E(1583,1584));
add('crit_bp','暴击率','直接技能命中和DOT逐次随机暴击；部分触发伤害用暴击期望而非roll。','面板clamp(500+tot,0,7000)；命中再加buff、条件、技能修饰；随机概率clamp到7000','通常0~7000BP=0~70%；sure或额外crit>=10000BP可强制必暴',500,'不是所有路径都把条件暴击加成带入；_proc与DOT仅取其各自消费项。',E(1594,8304,8315,8318,8454,8638));
add('critdmg_bp','额外暴击伤害','暴击在普通伤害之上增加的比例。','暴击总倍率=(10000+面板额外暴伤+buff+技能/条件暴伤)/10000',undefined,15000,'基础值15000BP表示额外150%，基础暴击总倍率2.5；敌方额外暴伤可被critres削减。',E(1615,8305,8321,9841));
add('aspd_bp','攻击速度加成','加快basic攻击条，不等于直接缩短所有技能CD或召唤攻击间隔。','aspd=max(1000,(10000+tot.aspd_bp)*wspd/100)；临时攻速以加法加入后重算','未见实际读取CAP_ASPD_BP进行封顶；每tick至多选择一个普通施放',0,'CAP_ASPD_BP仅声明；引导、GCD、锁定和tick仍约束实际行动。',E(1591,4599,7686,7707));
add('hp','装备固定生命','增加最大生命的固定部分，不是独立的当前血量上限。','max_hp=max(1,(class.hp+class.hp_lvl*(lvl-1)+tot.hp)*(10000+max(-9000,tot.hp_bp))/10000)+生命转化',undefined,0,'角色状态hero.hp表示当前生命；装备词缀hp表示固定生命。',E(1576,1577));
add('armor','护甲评级','减少物理伤害；力量也提供护甲。','armor=(tot.armor+a_str)*(10000+tot.armor_bp)/10000+转化；减伤BP=armor*10000/(armor+50*max(1,攻击者等级))','非正评级减伤0；没有有限数值达到100%减伤的通用截断',0,'与类型抗性res_physical_bp及通用DR分层乘算。',E(1605,1607,9915,9916).concat(['core/defs.gd:1670']));
add('mres','魔法抗性评级','减少所有非physical类型伤害；智力也提供魔抗。','mres=(tot.mres+a_int)*(10000+tot.mres_bp)/10000+转化；评级减伤公式同armor',undefined,0,'与火/冰/雷/毒/奥术百分比抗性是不同层；不是只降低arcane。',E(1606,1608,9913,9916));
add('loh','命中回复生命','技能直接命中的每个目标调用固定治疗；并非按造成伤害百分比吸血。','loh=tot.loh+max_hp*tot.loh_mhp_bp/10000；命中后_heal(loh)','治疗后当前生命不超过max_hp',0,'目标闪避的直接命中路径仍会调用_heal(loh)；immune提前返回则不会。DOT和_proc不自动走这两处命中回血。',E(1611,8297,8298,8367,7147));
add('lok','击杀回复生命','每个敌人击杀事件回复固定生命。','_on_kill→_heal(hs.lok)','生命不超过max_hp',0,'受统一heal_bp与特殊Boss治疗抑制。',E(1638,7957,7958,7147));
add('cdr_bp','冷却缩减','加速技能CD流逝，并缩短非basic施放触发的公共冷却。','clamp(tot.cdr_bp,0,8500)；cd_rate_bp=100000000/(10000-CDR)；GCD=750*(1-CDR/10000)','0~8500BP=85%',0,'技能特定amod.cd还会与全局CDR合并封顶85%；100ms tick量化。',E(1629,1630,2748,7563,7701));
add('mana','固定最大资源','增加最大mana；不同职业的资源名称可由UI表现，但结算使用同一mana字段。','max_mana=100+tot.mana；_add_mana把当前mana夹到[0,max_mana]','未见max_mana独立硬上限',0,'当前状态mana不是此词缀；资源获得、击杀回能、暴击回能和每秒恢复分别结算。',E(1567,7514));
add('gf_bp','金币获取加成','只对with_bonus=true的金币获得乘算，不直接增加掉金币概率。','带加成金币=n*(10000+_find(gf_bp)+CompData.gold)/10000',undefined,0,'开波记录wf；fight/dead时_find取min(当前加成,开波值)。',E(7220,9426,9492));
add('mf_bp','魔法物品发现率','修改常规装备掉落权重，作用于weights[2,3,4]；不是独立每次装备必掉率，也不等于全部特殊物品概率。','weights[i]*=(10000+_find(mf_bp))/10000，i∈{2,3,4}；随后还有难度/稀有度映射',undefined,0,'_find受开波快照限制；某些独立传奇/神话/纹章等roll不读取MF。',E(7220,9426,9453,9467));
add('potion_bp','药水掉落加成','提高战斗奖励药水补给概率，不提高药水治疗效果。','pot_bp=min(10000,基础掉药BP*(10000+hs.potion_bp)/10000)','最终掉药概率最多10000BP',0,'也累加生命树potion_bp；只有药水未满时才增加存量。',E(1652,8926,8928,10854));
add('dodge_bp','闪避率','对敌方direct=true的伤害命中做闪避判定。','面板clamp(500+职业额外闪避+tot,0,4500)；实战再加buff/条件后clamp','0~4500BP=45%','默认500BP；assassin另加1500BP','默认刺客裸装总20%；不同balance可能覆盖职业加成。持续伤害不因该属性自动闪避。',E(1613,4612,9818).concat(['core/defs.gd:765']));
add('edmg','伤害类型增伤词缀（生成别名）','生成装备时从职业允许伤害类型中选择一个，改写为dmg_<type>_bp。','edmg→dmg_physical/fire/cold/lightning/poison/arcane_bp',undefined,0,'不是把所有元素伤害统一增加，也不是额外伤害包；compute_stats不读取字面tot.edmg。',['core/items.gd:252','core/items.gd:355','core/defs.gd:1161']);
const conditions={vs_healthy_bp:['对健康目标增伤','目标HP严格大于最大HP的80%',8238],vs_injured_bp:['对受伤目标增伤','目标HP严格小于最大HP的30%',8240],vs_slowed_bp:['对减速/定身目标增伤','目标有kind=slow或root状态',8260],vs_stunned_bp:['对硬控目标增伤','目标有kind=cc状态',8258],vs_bleed_bp:['对流血目标增伤','目标fx有bleed',8250],vs_poison_bp:['对中毒目标增伤','目标fx有poison',8252],vs_burn_bp:['对燃烧目标增伤','目标fx有burn',8254],vs_static_bp:['对静电目标增伤','目标fx有static',8256],vs_distant_bp:['对远距离目标增伤','目标dist严格大于DISTANT_DM=60',8242]};
for(const [key,[name,condition,line]] of Object.entries(conditions))add(key,name,condition+'时增加伤害。','满足条件的同类条件BP相加为cond；cond>0时伤害*(10000+cond)/10000',undefined,0,'同一层与boss_bp、vuln_bp及cdmg条件加成相加；不是每项独立乘区。',E(8234,line,8327));
add('boss_bp','对大型敌人增伤','big(e)目标的条件增伤，不限最终Boss。','boss_bp=tot.boss_bp+职业额外；big(e)时加进cond',undefined,'默认ranger2500、mage2000、elementalist3500BP，其余0','需依据big(e)的boss/mini/elite定义；运行时balance可覆盖。',E(1635,8244).concat(['core/defs.gd:768']));
for(const [key,name]of[['basic_bp','基础技能增伤'],['strong_bp','强力技能增伤'],['special_bp','特殊技能增伤']])add(key,name,'只作用于匹配技能kind的直接命中。','bonus=hs[kind+_bp]+bfv(kind+_bp)+amv(id,dmg)+适用召唤增伤；伤害*(10000+bonus)/10000',undefined,0,'_proc与DOT不自动复制这层；与该技能amod.dmg同层相加。',E(1647,8331));
add('mok','击杀资源回复','击杀敌人时回复固定mana。','_on_kill→_add_mana(mok)','当前mana不超过max_mana',0,'不是每击中或击杀百分比回能。',E(1639,7959,7514));
add('regen','每秒生命回复','存活角色在travel、fight、done、nokey阶段每整秒统一治疗。','regen=tot.regen+max_hp*regen_mhp_bp/10000；每秒_heal(regen+bfv(regen))','当前生命不超过max_hp',0,'受heal_bp；不是每tick全额回复，死亡阶段不走这些回血分支。',E(1610,7073,7086,7108,7121,7147));
add('mcr_bp','资源消耗减免','缩减正消耗技能的实际mana成本。','cost=基础cost*(10000+amod.cost)/10000；再乘(10000-min(8500,hs.mcr_bp+buff))/10000并max(0)','上限8500BP=85%；面板只取min，没有统一下界clamp',0,'不自动作用于技能dump/drain/生命消耗等额外资源机制。',E(1649,2733,7740,7758));
add('thorns','荆棘固定伤害','敌方直接命中英雄后反击；还可被某些脉冲/技能引用。','若THORNS_MAIN，平荆棘先受主属性及职业倍率；再加armor*armor_thorns_bp与转化；乘(1+thorns_bp+physical增伤+通用增伤)',undefined,0,'实际直接反伤先cur_thorns追加buff荆棘增伤，再走敌方物理减伤；反伤暴击需thorn_crit特殊效果。',E(1623,1626,4620,9876));
add('vuln_bp','对易伤目标额外增伤','目标有vulnerable时增加条件增伤层。','hs.vuln_bp计入_cond_bp；另有易伤状态固定1.3倍最终敌方承伤',undefined,0,'词缀增伤与固定易伤不是同一乘区。',E(1647,8248,8481));
add('xp_bp','经验获取加成','增加怪物奖励经验中的经验加成因子。','XP∝(10000+_find(xp_bp)+CompData.xp)；再乘等级差sixths、难度、早期等级倍率并取整',undefined,0,'_find受开波快照限制；复活怪可设经验为0；满级后的巅峰等由成长逻辑另处理。',E(1634,7220,8691,9426));
add('hp_bp','最大生命加成','放大基础成长HP与固定HP之和；转化生命是在此乘区之后加。','max_hp=max(1,(基础HP+成长HP+tot.hp)*(10000+max(-9000,hp_bp))/10000)+conv','负向幅度在此层不低于-90%；正向未见通用硬上限',0,'不能把生命转化也一并再次乘hp_bp。',E(1576,1577));
add('armor_bp','护甲加成','放大装备护甲与力量的和；受击可再叠加临时buff护甲倍率。','armor=(tot.armor+a_str)*(10000+tot.armor_bp)/10000+conv；受击def=hs.armor*(10000+bfv(armor_bp))/10000',undefined,0,'装备百分比与临时buff百分比在这里为两层乘算。',E(1605,1607,9915));
for(const [type,name]of[['physical','物理'],['fire','火焰'],['cold','冰冷'],['lightning','闪电'],['poison','毒素'],['arcane','奥术']])add('res_'+type+'_bp',name+'抗性','降低对应伤害类型在评级减伤之后的伤害。','clamp(tot.res_'+type+'_bp,0,10000)；受击d*=1-res/10000','0~10000BP=100%',0,'最终通用受击管线仍有max(1,d)，不能单凭100%抗性断言免伤；物理也有独立类型抗性。',E(1618,9917,9928));
add('move_bp','移动速度词缀','提高移动百分比；以BP存储再转整数百分比参与移动公式。','move_pct=lfv(travel_pct)+hs.move_bp/100+bfv(move_pct)+职业move_pct；hero_speed=HERO_MOVE_DM*10*(100+max(-75,move_pct))/100','负向总加成在基础速度计算层不低于-75%；正向未见通用封顶',0,'后续减速/寒冷倍率另外乘；monk默认职业move_pct=20。',E(1654,4657,4664));
add('critres_bp','暴击额外伤害抗性','削减敌人暴击额外伤害比例，不降低敌人暴击概率，也不削掉普通伤害本体。','min(10000,tot.critres_bp+(dex>0?dex*10000/(dex+1500):0))；敌暴击倍率=1+敌额外暴伤*(1-critres)','上限10000BP=100%；未统一clamp负值',0,'这里dex是主属性若本职业主dex，否则是所加副属性dex。',E(1604,1650,9841).concat(['core/defs.gd:1466']));
add('dot_bp','持续伤害增伤','在施加kind=dot状态时放大每层每跳基础伤害。','per=_typed(hit*(status.pm+pm_lv*(lv-1))/1000,type,hs.dot_bp)*potency/10000',undefined,0,'与通用及类型增伤在_typed的第一层相加；施加时快照per，跳伤另算条件、暴击和减伤。',E(1640,8588,8624));
add('dmg_bp','通用增伤','增加_typed所处理各伤害类型的伤害。','type_bonus=对应类型增伤+对应buff+hs.dmg_bp+条件类型增伤；d*=1+type_bonus/10000',undefined,0,'与伤害类型增伤同层相加；不等于dmg_all_bp独立more乘区。也进荆棘基础放大。',E(1585,4566,4591,1626));
add('manaregen','每秒资源恢复（来源键）','装备/天赋固定每秒回mana；compute_stats输出名改为mana_regen。','mana_regen=tot.manaregen；每秒regen=hs.mana_regen+bfv(manaregen)+cond_stat(manaregen)/10000','当前mana夹在0~max_mana',0,'条件cstat的manaregen在此消费时除10000，普通装备manaregen不再除；单位差异必须保留。',E(1637,7523,7525,7514));
add('heal_bp','通用治疗效果','放大进入_heal的所有正治疗量。','amount*=1+hs.heal_bp/10000；Boss战再乘(1-hunger_pct/100)；当前HP=min(max_hp,HP+amount)','当前HP最多max_hp；属性未见通用正向上限',0,'角色已死亡时_heal不复活；适用于命中、击杀、每秒、药水、技能等调用该函数的治疗。',E(1641,7147));
add('shield_bp','护盾获取效果','放大Buff护盾生成量。','amount=max_hp*(shield基础BP+每级BP*(lv-1))/10000*(10000+hs.shield_bp)/10000；再乘对应状态potency','shield_add状态累加至max_hp；部分技能buffpot可另限制到2*max_hp',0,'不是固定永久护盾百分比或格挡率；盾吸收在评级/抗性/DR之后。',E(1595,4475,4480,7844,9945));
add('potheal_bp','药水治疗效果','同时放大药水即时固定治疗和后续基于最大生命的分段治疗。','即时=p[2]*(1+potheal)；每跳=max(1,max_hp*p[3]/10000*(1+potheal)/ticks)','最终HP受max_hp限制',0,'随后_heal还乘heal_bp；potion_bp是掉落率，完全不同。',E(1653,2786,7617,7622));
add('thorns_bp','荆棘伤害加成','增加荆棘伤害；装备加成与物理/通用增伤同层，buff再额外一层。','面板thorns*=1+(tot.thorns_bp+physical_bp+dmg_bp)/10000；cur_thorns=hs.thorns*(1+bfv(thorns_bp))',undefined,0,'不是反射所受伤害的百分比。',E(1626,4620));
add('mres_bp','魔抗评级加成','放大装备mres与智力之和；受击还有临时buff乘区。','mres=(tot.mres+a_int)*(10000+tot.mres_bp)/10000+conv；实战def=hs.mres*(1+bfv(mres_bp))',undefined,0,'不同于各伤害类型res_<type>_bp百分比抗性。',E(1606,1608,9913));
add('dr_bp','通用伤害减免','在护甲/魔抗与对应类型抗性之后乘算的减伤。','hs.dr_bp=tot.dr_bp+class_guard；实战dr=hs+buff+条件；d*=1-clamp(dr,-10000,8500)/10000','实战[-10000,8500]BP，即最多85%减伤/最多100%额外承伤','职业默认guard按等级与balance决定','面板compute_stats本身未把DR封顶；实际受击才封顶85%。韧性评分用min(9000,dr)与实际上限不同。',E(1645,9921,9926,1813).concat(['core/defs.gd:807']));
add('revive_bp','复活等待缩短','缩短死亡延迟+复活基础tick减去生命树固定减少之后的等待。','t=(DEAD_TICKS-lfv(revive_ticks))*(10000-hs.revive_bp)/10000；max(DEAD_MIN_TICKS,t)','属性最多6000BP=60%；最终等待最少25ticks=2.5秒',0,'基础(1500+8000)/100=95ticks=9.5秒；不是复活概率。',E(1656,4968).concat(['core/defs.gd:71','core/desk_data.gd:259']));
add('potcd_bp','药水冷却缩减','缩短药水使用后冷却。','pot_cd=p[5]*(10000-min(5000,tot.potcd_bp))/10000/TICK_MS','最多5000BP=50%',0,'独立于技能CDR，pot_cd以tick计，非毫秒。',E(1657,7618));
add('minion_bp','仆从/召唤伤害','放大宠物触发伤害，也加入带summon属性的技能直接命中的kind增伤层。','宠物minion_dmg_bp=专属天赋之和+hs.minion_bp；召唤技能bonus+=hs.minion_bp',undefined,0,'不是所有召唤机制一概多独立乘区；依实际技能props与_pet触发路径。',E(1658,3798,8333));
add('lodge','闪避回复生命','成功闪避direct伤害后固定治疗。','rng闪避成功→_heal(hs.lodge)','当前HP最多max_hp',0,'无闪避则不触发；不是闪避率或格挡。',E(1659,9822));
add('bigdr_bp','对大型敌人减伤','敌方被big(e)判定为大型时，在通用受击前额外乘算。','d=max(1,d*(10000-hs.bigdr_bp)/10000)','最多4000BP=40%',0,'与通用DR及armor/mres分层；不是减小敌人伤害评级。',E(1660,9843));
add('moc','暴击资源回复','普通技能直接命中成功暴击后固定回mana。','直接命中crit=true→_add_mana(hs.moc)','当前mana最多max_mana',0,'DOT暴击、_proc期望暴击等并不自动触发此处。',E(1661,8322));

// 确认消费的补充来源键及派生输出。
add('str','力量','本职业若主str则走主属性成长；无论是否主属性都可提供护甲。','a_str=primary(主str)或tot.str；增加armor；主属性时还进入hit',undefined,0,'main会按职业映射；非主属性str不自动进入主属性伤害倍率。',E(1571,1602,1605));
add('dex','敏捷','主dex职业的伤害主属性；还提供暴击额外伤害抗性。','a_dex=primary(主dex)或tot.dex；critres增加dex/(dex+1500)',undefined,0,'不直接增加闪避率；没有发现敏捷自动转crit_bp的通用计算。',E(1571,1604,1650));
add('int','智力','主int职业的伤害主属性；同时提供魔抗评级。','a_int=primary(主int)或tot.int；mres增加a_int',undefined,0,'不直接增加mana上限或mana_regen。',E(1571,1603,1606));
add('primary_bp','主属性加成','在固定主属性及primary转化后放大主属性。','primary=(10+tot[职业主属性]+conv(primary))*(10000+primary_bp)/10000',undefined,0,'转化源必须已在输出o中存在；计算顺序影响能否取到源。',E(1571,1572,1668));
add('regen_mhp_bp','最大生命转每秒回复','按最大生命计算附加每秒生命回复。','regen+=max_hp*regen_mhp_bp/10000',undefined,0,'并非每秒扣血；此处加的是治疗基值，后续受heal_bp。',E(1610));
add('loh_mhp_bp','最大生命转命中回复','按最大生命给每次直接命中附加回血。','loh+=max_hp*loh_mhp_bp/10000',undefined,0,'后续遵循loh同样触发边界。',E(1611));
add('armor_thorns_bp','护甲转荆棘伤害','按最终armor评级给荆棘基值增加固定伤害。','thorns_flat+=o.armor*armor_thorns_bp/10000',undefined,0,'转入后再受荆棘、物理、通用增伤；不是把护甲消耗掉。',E(1625,1626));
add('dodge_pdr_bp','闪避率转物理抗性','根据面板dodge_bp增加物理类型百分比抗性。','res_physical_bp=min(10000,res_physical_bp+o.dodge_bp*dodge_pdr_bp/10000)','转换后的物理抗性上限10000BP',0,'转换读取面板闪避，未把战斗cur_dodge的临时buff再用于此处。',E(1643,1644));
for(const [type,name]of[['physical','物理'],['fire','火焰'],['cold','冰冷'],['lightning','闪电'],['poison','毒素'],['arcane','奥术']])add('dmg_'+type+'_bp',name+'伤害加成','放大该类型的技能/状态/触发伤害，按对应_typed调用生效。','type_bonus=tot该类型+bfv该类型+hs.dmg_bp+cond_stat该类型；进入_typed的第一乘区',undefined,0,'compute_stats六类型各输出一项；动态字符串消费，不可因没有字面完整键引用便判未使用。',E(1617,4566,4591));
add('ablvl','额外技能等级','在技能石等级映射后的有效技能等级上直接相加。','ability_level=1+(ability_base_level-1)*9/19+hs.ablvl','此函数未见有效等级最终封顶',0,'技能石gl1~20先映射约1~10；不能把stone gl与技能有效等级混同。',E(1596,2693,2699));
add('react_bp','元素反应增伤','提高KitData.REACTIONS产生的反应伤害系数。','反应pm=REACTIONS[rid].pm*(10000+hs.react_bp)/10000，再走_proc',undefined,0,'不是元素状态触发概率，也不直接给所有元素伤害增加同一倍率。',E(1597,8406));
add('potions','额外药水携带量','提高当前可携带药水上限。','max_potions=max(0,3+hs.potions)','最终携带量下界0；未见通用正向封顶',0,'来源可以有固定词缀/特殊效果，Items.stat_of明确不按强化放大此键。',E(1651,2774).concat(['core/items.gd:919']));
add('drop_bp','常规战利品掉落加成','生命树提供，改变常规掉落权重w[1..4]；不是compute_stats从tot装备属性读取。','o.drop_bp=lfv(drop_bp)；more=10000+drop_bp+难度loot_bp*怪等级',undefined,0,'若某来源仅向tot.drop_bp写值，当前compute_stats会忽略；来源存在不等于消费有效。',E(1636,9465));
add('wdmg','武器伤害','武器固有固定攻击基值，进入atk。','atk=tot.wdmg(default1)+dmg_flat','生成值按装备等级/稀有度/随机品质/速度计算；未见角色总量硬上限',1,'Items.stat_of强化会放大wdmg；不等于最终每次攻击伤害。',E(1583).concat(['core/items.gd:159','core/items.gd:915']));
add('wspd','武器速度','生成时随机速度标量；100代表标准速度。','aspd=(10000+aspd_bp)*wspd/100；普通生成speed∈[80,120]','普通随机生成80~120；消费函数未统一封顶',100,'强化不会增加wspd；与aspd_bp不同单位。',E(1589,1591).concat(['core/defs.gd:141','core/items.gd:919']));
add('primary','有效主属性（派生）','职业主属性累计与转化后再乘primary_bp，影响hit与相应护甲/魔抗/暴抗。','(10+tot[职业primary]+conv(primary))*(10000+primary_bp)/10000',undefined,10,'与装备main别名区分。',E(1571,1572));
add('max_mana','最大资源（派生）','当前mana的上限。','100+tot.mana',undefined,100,'mana可被技能生成、每秒恢复、击杀、暴击、规则等改变；最大值不等于初始当前值。',E(1567,7514));
add('max_hp','最大生命（派生）','基础HP、等级成长、固定与百分比HP、转化后的生命上限。','max(1,(100+16*(lvl-1)+tot.hp)*(10000+max(-9000,hp_bp))/10000)+conv(max_hp)',undefined,'1级基础100，之后每级+16','先百分比后转化；_heal不会复活已死亡角色。',E(1576,1577,7147));
add('atk','攻击基值（派生）','武器固定伤害加附加平伤，尚未乘主属性。','tot.wdmg(default1)+tot.dmg_flat',undefined,1,'不是攻击速度。',E(1583));
add('hit','基础命中伤害（派生）','攻击基值乘主属性与职业伤害倍率。','max(1,atk*(100+primary)/100*class_dmg_pct(cls,lvl)/100)','下限1，未见通用正向上限',null,'多数技能PM乘这个基值再进入typed、暴击等层。',E(1584,8302));
add('dmg_min','面板最低伤害（派生）','hit乘通用增伤后的90%值。','shown=hit*(10000+dmg_bp)/10000；max(1,shown*900/1000)','至少1',null,'不包含全部类型、条件、技能、敌方防御等；不是完整最小最终结算伤害。',E(1586,1587));
add('dmg_max','面板最高伤害（派生）','hit乘通用增伤后的110%值。','max(dmg_min,shown*1100/1000)','至少dmg_min',null,'普通随机spread为90%~110%；DOT/proc各走不同路径。',E(1588,8499));
add('aspd','当前基础攻速条增量（派生）','basic每100ms向攻击条累积的整数增量。','max(1000,(10000+aspd_bp)*wspd/100)','下限1000；未见CAP_ASPD_BP实际应用',10000,'战斗cur_aspd会再考虑buff、条件与寒冷。',E(1591,4599,7686));
add('atk_need','basic攻击条阈值（派生）','basic可施放前必须累积到的攻击条需求。','职业atk_ms*100',undefined,'多数100000；monk115000','以固定100ms tick积累；不是直接毫秒。',E(1593,7655,7686).concat(['core/defs.gd:550']));
add('cd_rate_bp','冷却流逝速度（派生）','每tick从存储为cd毫秒×100的冷却中减去的量。','100000000/(10000-cdr_bp)','CDR85%时约66666',10000,'10000为标准流速；单位是存储CD单位/tick。',E(1630,7563,7770));
add('skill_rate','面板技能冷却速度（派生）','cd_rate_bp除100后的百分数样式数值。','cd_rate_bp/100','约100~666',100,'此字段用于呈现/统计；实际倒计时使用cd_rate_bp。',E(1631,7563));
add('mana_regen','每秒资源回复（派生输出）','compute_stats把来源manaregen总量输出到此键。','mana_regen=tot.manaregen；每秒_add_mana(mana_regen+buff+cond/10000)','当前mana不超过max_mana',0,'来源键manaregen与输出键mana_regen不能当成两个叠加词缀。',E(1637,7523));
add('dps10','面板伤害评分（派生）','按技能槽、平均暴击、攻速、资源收支与约定条件覆盖率估算的DPS×10。','_estimate_dps10按special频率、basic/strong资源分配累计，再乘静态条件权重','不是实测伤害，无精确战斗上限',null,'忽略实际走位、多个目标、敌方护甲、全部触发效果等；vs健康/受伤各假设30%等固定覆盖。',E(1662,1726,1776));
add('power','综合战力评分（派生）','面板输出与韧性的乘积式评分。','dps10*(toughness/10)','评分非战斗伤害',null,'不是独立参与实际伤害的属性。',E(1789));
add('toughness','韧性/有效生命估算（派生）','按当前地图怪物伤害类型平均减伤、闪避与DR估算有效生命。','max_hp/(1-平均防御减伤)/(1-dodge)/(1-min(90%,面板DR))','平均防御减伤按99%截断；评分DR按90%，与实际85%不同',null,'未把实际技能、buff与所有Boss机制纳入；仅评分。',E(1796,1812,1813));
add('dmg_all_bp','独立全伤害倍率（buff/条件键）','默认more_sep=true时是_typed中的独立more乘区。','more_bp=max(-9000,bfv(dmg_all_bp)+cond_stat(dmg_all_bp))；d*=1+more_bp/10000','负向幅度最少-90%；正向未见通用硬上限',0,'compute_stats不会从tot.dmg_all_bp读取，只有对应buff/条件消费；more_sep=false时改为加入type_bonus。',E(4577,4583,4591));
add('move_pct','移动百分比（buff/职业键）','临时buff或职业以整数百分比加入move_pct，不同于BP来源move_bp。','总move_pct=生命树travel_pct+hs.move_bp/100+bfv(move_pct)+职业move_pct','合计速度加成下界-75%',0,'输入10表示10%，不是10BP。',E(4657,4664));
add('invuln','无敌（buff标志）','Buff定义invuln=true聚合为1，阻止敌方命中和部分敌方区域伤害。','bf.invuln=1；对应伤害路径提前return并发miss/block','布尔标志',false,'日志的block是无敌阻挡标记；未发现普通可堆叠格挡率或格挡值属性。',E(4422,9815,10070));
add('nodeath','不死（buff标志）','致死伤害在护盾之后截到剩余1HP。','若d>=HP且bfv(nodeath)>0，d=HP-1','最低保留1HP',false,'不是复活概率或无敌；仍可触发受伤相关处理。',E(4424,9962));
add('leech','按造成伤害吸血（技能命中字段）','特定技能命中组存在g.leech时按该次最终伤害治疗。','_heal(最终d*g.leech/10000)','治疗后的HP不超过max_hp',0,'未发现同名全局装备属性消费；与loh固定命中回血不同；敌人leeching则按敌人最大HP回复。',E(8368,9870));
add('block','格挡日志标识（非通用属性）','miss事件中的k=block在无敌阻挡路径使用。','invuln时发送miss/block并提前退出','不适用',null,'本轮全部还原脚本未找到玩家通用block_bp/格挡率结算；不能把日志名称解释为存在格挡词缀。',E(9815,10070));

// 技能修饰名字以ability_mod:区分普通属性同名词缀。
const amods=[
['strikes','额外初始命中次数','第一命中组n+=修饰/10000','增加整数命中次数，不改所有命中组',8099],
['twin','额外重复命中概率','每个原n以chance_bp修饰判定一次额外命中','未统一封顶；chance_bp实际概率受随机数范围影响',8102],
['dmg','指定技能增伤','与kind增伤和适用minion_bp相加进入同一层','区别于独立more',8332],
['more','指定技能独立伤害倍率','d*=max(0,10000+修饰)/10000','负向最低0；正向未见上限',8354],
['cost','指定技能消耗调整','基础cost*=1+修饰/10000，再乘MCR','正值增加成本；负值降低成本',2737],
['spend','消耗叠层每层伤害加成','ctx.extra+=所消耗层数*(技能spend系数+修饰)','仅有spend机制的技能消费',7756],
['gain','固定资源获得增加','gain=max(0,(基础gain+修饰/10000)*(10000+gainpct)/10000)','来源修饰以10000对应1点资源',2744],
['gainpct','资源获得百分比','(基础gain+gain修饰/10000)*(10000+gainpct)/10000','非每秒资源回复',2744],
['cd','指定技能额外CD缩减','cd_total=cd*(10000-min(8500,全局CDR+修饰))/(10000-全局CDR)','与全局CDR相加封顶85%',2754],
['range','指定技能射程','reach或cast_range基础值*(10000+修饰)/10000','命中射程与施放射程分别查询各自基础值',2759],
['summax','召唤数量上限增加','max(1,技能smax+修饰/10000)','此处未见通用正向上限',7638],
['chandur','引导持续时间','(基础chan持续+每级持续)*(10000+修饰)/10000','只在有chan时消费',7788],
['chanspd','引导跳伤速度','引导iv=基础iv*10000/(10000+修饰)','间隔倒数倍率；每tick循环guard<8',7789],
['zonedur','区域持续时间','zone基础持续*(10000+修饰)/10000','仅zone机制',7792],
['speed','区域跳伤速度','zone间隔=基础iv*10000/(10000+修饰)','仅zone机制，不是玩家攻速',7793],
['zones','额外区域数量','生成区域数=1+修饰/10000','来源10000代表增加1个',7795],
['sumdur','召唤持续时间','(基础summon持续+每级持续)*(10000+修饰)/10000','仅召唤持续机制',7798],
['knock','击退距离增加','(基础knock+每级knock+修饰/100)*UNITS_PER_METER_X10/1000','最终_knock不击退Boss或mini',7823],
['gen','Buff生成层数增加','数组格式buff生成层数=基础层数+修饰/10000','非数组格式buff不使用此修饰',7838],
['buffdur','Buff持续时间增加','正持续buff剩余ms*=1+修饰/10000','只消费正修饰',7842],
['buffpot','技能产生护盾增加','该技能buff护盾*=1+修饰/10000，min(2*max_hp,结果)','只消费正修饰；不是把全部buff数值放大',7844],
['castheal','施放时最大生命治疗','_heal(max_hp*修饰/10000)','只消费正修饰，后续受heal_bp',7846],
['heal','技能最大生命治疗加成','max_hp*(基础治疗BP+每级BP+修饰)/10000','加入heal/heal_nth基础BP，不是独立乘区',7851],
['sumspd','召唤攻击速度','召唤iv=基础间隔*10000/(10000+修饰)','不直接加玩家basic攻速',8061],
['summons','召唤每轮命中倍率','每轮执行_do_hits次数=(1+修饰/10000)*存活召唤数','区别于summax召唤数量上限',8066],
['splash','溅射范围','a=splash/others/near时组半径r*=1+修饰/10000','只调整适用命中组半径',8112],
['jumps','链式额外弹跳','chain命中额外循环n-1+修饰/10000','需有可达未命中活目标',8189],
['crit','指定技能暴击率','crit_bp+=修饰；通常随机封顶70%','额外crit相对面板达到10000BP会触发直接必暴路径',8304],
['critdmg','指定技能额外暴伤','critdmg_bp+=修饰，暴击总乘1+critdmg/10000','没有独立通用硬上限',8305],
['vs','技能自有条件增伤','命中组g.vs条件满足时，own+=基础值+修饰','区别于通用_cond_bp层，进入own层',8341],
['eat','消耗状态每层伤害','own+=(基础eat系数+修饰)*被吃状态层数','消耗目标状态后增加own层',8346],
['burst','DOT引爆比例增加','dot_burst(基础引爆比例+修饰)','引爆剩余DOT总量；是否消耗由调用指定',8375],
['stchance','状态附加概率增加','chance=组状态基础BP+每级BP+修饰；>=10000直接成功','概率最多实际必定，未统一面板clamp',8432]
];
for(const [key,name,formula,notes,line]of amods)add('ability_mod:'+key,name,'amv(id,'+key+')按匹配技能聚合的专属修饰。',formula,'依该消费路径；见说明',0,notes,E(2717,3702,line));

add('elite_bp','对精英增伤（天赋来源遗留键）','天赋描述声称提高对精英伤害，但普通角色属性消费端未实现这个键。','TALENTS.mods→tmods→tot.elite_bp；compute_stats不输出elite_bp，_cond_bp与_hero_hit不读取','没有有效战斗结算上限',0,'同名stage.elite_bp及lfv(elite_bp)用于生成精英怪概率，属于另一命名空间，不应当替此天赋证明有效。',['core/kit_data.gd:31467','core/kit_data.gd:31626','core/sim.gd:3598','core/sim.gd:1505','core/sim.gd:7237','core/sim.gd:8234']);
out.at(-1).consumer_status='source-present-unconsumed-player-stat';
for(const [key,name,formula,where]of [
 ['class_dmg_pct','职业基础伤害倍率','base+(end-base)*clamp(lvl-50,0,20)/20；进入hit','core/defs.gd:816'],
 ['class_guard_bp','职业基础通用减伤','base+(end-base)*clamp(lvl-50,0,20)/20；加入hs.dr_bp','core/defs.gd:807'],
 ['conv','属性转化（fx机制）','conv(dst)=Σ[o[src]*ratioBP/10000]，仅在目标compute_stats指定位置加上','core/sim.gd:1668'],
 ['conditional_damage','条件伤害（fx.cdmg）','满足敌方条件时加进_cond_bp，可按指定状态叠层数倍增','core/sim.gd:8262'],
 ['conditional_crit','条件暴击（fx.ccrit）','满足敌方条件时给普通直接命中的crit_bp相加','core/sim.gd:8306'],
 ['status_potency','状态强度与持续（fx.pot）','累计tpot[状态]=[强度BP,持续比例BP,额外毫秒]；由buff/status消费','core/sim.gd:3720'],
 ['status_max_stacks','状态叠层上限（fx.stmax）','status_max=STATUS[sid].max+tsm[sid]','core/sim.gd:4464'],
 ['buff_max_stacks','Buff叠层上限（fx.bmax）','buff_max=BUFFS[sid].max(default1)+tbm[sid]','core/sim.gd:4455']
])add(key,name,'具有独立命名空间和调用位置的战斗机制。',formula,'按具体效果与消费路径',0,'转化为追加数值而非扣除来源；职业默认表见defs.BALANCE。set_balance只证明可覆盖能力，未在此任务证明登录时会调用。',[where]);
const noteExtras={
 armor_bp:'来源命名空间警告：kt_wall以fx.cstat提供armor_bp，但cond_stat(armor_bp)在还原战斗代码中没有消费；常驻tot.armor_bp与临时bfv(armor_bp)有效，不能据此推断cstat版本也有效。',
 basic_bp:'来源命名空间警告：mantle_of_the_mountain的fx.cstat/basic_bp未被cond_stat消费；_hero_hit仅取hs[kind_key]+bfv(kind_key)+amv(dmg)，故该条件来源不生效于此路径。',
 move_bp:'来源命名空间警告：as_warlord_3以fx.cstat提供move_bp，但hero_speed/move_pct不读cond_stat(move_bp)，该条件来源在此未接通。',
 dmg_all_bp:'普通tot.dmg_all_bp不进入compute_stats；目前索引中的普通mods来源实际都在BUFFS根表，必须通过buff聚合进入bfv才有效。',
 boss_bp:'big(e)=e.big或boss或elite或mini；因此也包含精英。默认职业对大型增伤来自本地BALANCE，set_balance定义可替换表，但此报告不宣称登录会覆盖。',
 dodge_bp:'职业额外闪避来自本地BALANCE；Defs.set_balance定义可替换，但此报告未证明登录调用。',
 dr_bp:'默认职业guard：knight34%→40%、ranger22%→36%、mage10%→19%、assassin38%→70%、monk34%→44%、elementalist18%→33%；50级前base，50~70级线性。set_balance只有定义能力，未证明实际登录覆盖。',
 hit:'默认职业class_dmg_pct：knight205%→230%、ranger112%→128%、mage98%→134%、assassin188%→228%、monk110%→138%、elementalist126%→145%；50级前base，50~70线性；不是暴伤。'
};
for(const [key,extra]of Object.entries(noteExtras)){const x=out.find(x=>x.key===key);x.notes+=' '+extra;}
const conditionalConsumed=new Set(['dmg_all_bp','aspd_bp','dodge_bp','manaregen','crit_bp','critdmg_bp','dr_bp',...['physical','fire','cold','lightning','poison','arcane'].map(t=>'dmg_'+t+'_bp')]);
for(const x of out){x.conditional_stat_consumed=conditionalConsumed.has(x.key);if(x.key.startsWith('ability_mod:'))x.namespace='ability-mod';else x.namespace=x.key==='elite_bp'?'player-stat-unconsumed':'player-stat-or-derived';}

// 给每个条目补充静态汇总与单位边界，并验证常规词缀完全覆盖。
const itemBlock=defs.slice(defs.indexOf('const ITEM_STATS:'),defs.indexOf('const CAP_REVIVE_BP'));
const itemKeys=[...itemBlock.matchAll(/"([^"]+)"\s*:\s*\[/g)].map(m=>m[1]);
const keys=new Set(out.map(x=>x.key));
const missing=itemKeys.filter(x=>!keys.has(x));
if(missing.length)throw Error('Missing item attributes: '+missing.join(','));
if(keys.size!==out.length)throw Error('Duplicate keys');
for(const x of out){x.normal_equipment_stat=itemKeys.includes(x.key);x.units=x.key.endsWith('_bp')?'BP:10000=100%':(x.key.startsWith('ability_mod:')?'依具体公式（多数BP，计数通常/10000）':'依具体公式');x.evidence=[...new Set(x.evidence)];}
fs.writeFileSync(path.join(root,'outputs/attributes-combat.json'),JSON.stringify(out,null,2));
fs.writeFileSync(path.join(root,'work/logs/attributes-combat-validation.json'),JSON.stringify({count:out.length,normalEquipmentCount:itemKeys.length,missing,duplicateKeys:out.length-keys.size,scope:'static recovered client 0.53.142; no execution',note:'source generator uses explicit consumer review, not name-only inference'},null,2));
console.log(JSON.stringify({count:out.length,normalEquipmentCount:itemKeys.length,missing}));
