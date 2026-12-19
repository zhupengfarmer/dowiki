# 属性消费边界与计算顺序

对应机器可读条目：`attributes-combat.json`。目前144项：61个`ITEM_STATS`原始键全部覆盖，另含展开的六伤害类型、派生面板、附加统计、33个技能专属修饰及特殊机制。这里的“确认消费”只指还原客户端的静态结算路径；没有运行游戏，也没有证明线上服务器采用相同逻辑。

## 必须先区分命名空间

同名key不代表同一种可用来源。普通装备/天赋/祝福等`mods`常驻属性先累计至`tot`；`BUFFS.mods`经`_buffs_changed`累计至`bf`；`fx.cstat`累计至`tcs`；`SUPPORTS.mods`和`fx.amod`累计至技能专属`am[id]`。各消费函数只读自己支持的路径，不能把来源一概混为“角色获得该属性”。

- 常驻汇总：`core/sim.gd:1505`、`core/sim.gd:3598`。
- Buff：`core/sim.gd:4417`，`bfv(key)`仅查`bf`，不会自动查条件`tcs`。
- 条件属性：`core/sim.gd:3729`、`core/sim.gd:4528`。
- 技能专属：`core/sim.gd:3680`、`core/sim.gd:3702`、`core/sim.gd:2717`。21种实际SUPPORTS修饰全部有语义条目；`SUPPORTS.mods.cost`和玩家词缀`cost`不能合并。

`cond_stat`实际读取的键为 `dmg_all_bp, aspd_bp, dodge_bp, manaregen, crit_bp, critdmg_bp, dr_bp`，以及动态的六个`dmg_<type>_bp`。它不是把全部条件属性自动加入面板。`conditional_stat_consumed`字段明确列出这个边界。

已确认的来源/消费缺口：

| 来源 | 数据提供 | 消费结果 |
|---|---|---|
| `TALENTS.kt_wall`（Shield Wall），`core/kit_data.gd:13539` | `fx.cstat/armor_bp` | `core/sim.gd:9915`只读面板armor与`bfv(armor_bp)`，没有`cond_stat(armor_bp)`；该条件护甲来源未接通。常驻armor_bp有效。 |
| `UNIQUES.mantle_of_the_mountain`，`core/wiki_data.gd:5981` | `fx.cstat/basic_bp` | `core/sim.gd:8332`读面板kind增伤、Buff和技能amod，未读条件basic_bp；该来源未接通。 |
| `TALENTS.as_warlord_3`，`core/kit_data.gd:17067` | `fx.cstat/move_bp` | `core/sim.gd:4659`未读cond_stat(move_bp)；该条件移速来源未接通。 |
| 多个`st_conqueror_*`天赋，`core/kit_data.gd:31467`等 | 常驻`mods.elite_bp` | 进入tot但`compute_stats`未输出，伤害消费端不读它。`stage.elite_bp`和`lfv(elite_bp)`是精英怪出现率的另外命名空间（`core/sim.gd:7237`），不能据此认定精英增伤已实现。 |

未接通仅描述本客户端消费路径。是否服务器修正、其他构建生效或未来版本补全均未验证。

## 常驻属性整合顺序

`compute_stats`先逐装备累加`Items.stat_of`、Kon、corrupt、唯一效果mods、宝石、纹章，再加宠物、祝福、药剂、怪物图鉴、生命树、巅峰、天赋。唯一效果相同`effect_key`的重复装备不重复累加其唯一mods；装备本身stats仍累加（`core/sim.gd:1514`、`core/sim.gd:1528`）。

`Items.stat_of`先给非wspd、非potions的基础值按每强化级5%放大，然后正的`_bp`值会被`bp_whole`四舍五入到100BP整单位，最少100BP。来源显示的小数与角色实得值因此不一定相同（`core/items.gd:43`、`core/items.gd:915`）。数据中的BP不是总能保留0.01%精度。

派生属性按固定次序计算：max_mana → primary → max_hp → atk/hit → crit等 → armor/mres → regen/loh → dodge/critdmg → 类型增伤/抗性 → thorns → CDR → 经济与其他属性。`conv`只在这些指定位置加入且只读已经存在的`o[src]`，因此不能把转化视为任意循环求固定点（`core/sim.gd:1668`）。转化不扣除原属性。

当前来源中的转化有：max_mana→primary、max_hp→armor/mres/thorns、armor→mres/thorns、crit_bp→critdmg_bp。`primary`转化在primary_bp之前；max_hp转化在hp_bp之后；armor/mres转化在相应百分比之后；荆棘转化在荆棘最终增伤之前。

## 直接技能伤害乘区

1. `hit=max(1,(wdmg+dmg_flat)*(100+primary)/100*class_dmg_pct/100)`。
2. 乘命中组PM（含技能等级、链条衰减）。
3. `_typed`第一层把通用dmg_bp、对应类型增伤、对应类型Buff/条件加成相加；默认`more_sep=true`，另乘`dmg_all_bp`独立层。
4. 判暴击并乘`1+额外暴伤`，再乘90%~110%spread。
5. 条件伤害层：满足的健康/受伤/减速/硬控/流血/中毒/燃烧/静电/远距/大型/易伤额外词缀与`fx.cdmg`相加。
6. 技能种类层：basic/strong/special+Buff同类增伤+amod.dmg+适用minion_bp相加。
7. 技能自身own层：额外连击/消耗/对特定状态加成等。
8. amod.more独立层与ctx.mult；目标amp状态逐项乘算。
9. 敌人最终承伤：易伤1.3倍 → 护甲/魔抗评级减伤 → 至少1伤害 → ward等敌方特质保护 → 扣HP。

调用链：`core/sim.gd:8283`、`core/sim.gd:4566`、`core/sim.gd:8234`、`core/sim.gd:8478`。每步大量整数除法，不能直接把所有增伤相乘或只做最终一次取整。

DOT在施加时快照`hit+类型/通用/独立增伤+dot_bp+状态强度`，每跳再结算条件、随机暴击、amp和敌方减伤（`core/sim.gd:8588`、`core/sim.gd:8624`）。`_proc`则用暴击期望直接放大，不随机暴击、不调用直接命中回血、不自动获得kind/amod层（`core/sim.gd:8441`）。因此“所有伤害通用同一公式”会算错。

## 玩家受伤、回血与资源

敌人直接命中可闪避；未闪避后计算敌方伤害/弱化/暴击/spread/大型敌人减伤，再依次通过玩家易伤 → armor或mres评级 → 对应res类型抗性 → 通用DR → 至少1伤害 → 特殊单次伤害上限 → 按护盾顺序吸收 → 不死/致死规则 → HP扣除（`core/sim.gd:9813`、`core/sim.gd:9908`）。`block`日志在无敌路径出现，未找到通用玩家格挡率/格挡值系统。

护甲评级减伤=评级/(评级+50×攻击者等级)。百分比抗性和DR是另外乘区；类型抗性100%之后仍会被最低1伤害规则抬到1，护盾等随后才能使落血为0。实际DR封顶85%；韧性评分却按最多90%估算，评分不能代替结算。

所有`_heal`治疗先乘heal_bp，特殊Boss再加hunger抑制，最后不超过max_hp；死亡角色不通过它复活（`core/sim.gd:7147`）。loh是固定命中治疗且目标闪避分支仍会治疗；lok是击杀治疗；lodge是闪避治疗；g.leech才按某次技能最终伤害比例治疗。potion_bp提高掉药率，potheal_bp提高药水治疗量。

资源上限`max_mana=100+mana`。每秒回能键来源叫manaregen，派生输出叫mana_regen；条件manaregen在消费时除10000，Buff与常驻mana_regen直接按整数点数加入。moc仅直接技能命中暴击回能，mok击杀回能。MCR只缩减基本cost路径，不自动缩减技能dump/drain/生命成本。

## 上限与计时

- 通常暴击70%，闪避45%，CDR85%，MCR85%，通用DR85%，类型抗性100%，暴击额外伤害抗性100%，药水CD缩减50%，复活缩短60%，对大型敌人减伤40%。必暴有明确越过普通暴击上限路径。
- CAP_ASPD_BP仅声明，消费端没用它夹攻速；不能拿常量数值当实际硬上限。攻击条与施放锁定另有限制。
- 每秒10tick；非basic基础GCD750ms受CDR缩短，所有施放时刻被100ms tick量化；同kind后槽优先，顺序special→strong→basic。
- `Defs.BALANCE`定义职业默认伤害/DR、额外闪避/大型增伤。`set_balance`存在但全文只发现定义，没有调用证据；不能声称每次登录服务器会覆盖。

## 覆盖说明

61个ITEM_STATS键是源字典实际数量（`core/defs.gd:378`）；edmg生成时展开为六个类型属性，main生成时映射职业主属性。额外加入隐式wdmg/wspd、派生输出、其他消费键后数量会增加，应明确计数口径。

JSON中的`ability_mod:`是命名空间前缀。SUPPORTS实际21种均已覆盖；消费端共33种amv修饰，后者多出的键可能由fx.amod、技能石成长或其他来源提供。来源存在、来源可装备/可解锁、源值成功进入面板、实战消费是四个不同问题。
