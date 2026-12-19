# 0.53.142 中装 BD、怪物与推进分析

分析日期：2026-12-10。基于用户提供客户端恢复脚本；PCK SHA256：5a6928abe18fa4a66ca18baa17b6b4baea3eb8b352b8c04a8b1b22194c2cfaf1。未运行游戏、未读取服务器排行。

## 推荐优先级

统一按70级、主要词条对路、普通传奇纹章成型，不依赖神话／Primal／大量T0；技能石等级、巅峰、宠物和强化预算应对齐。这里给的是机制推导的优先试配顺序，不是实测秒数榜或最高层榜。相邻组没有证据支持固定名次。

| 场景 | 优先试配 | 后续候选 | 判断依据 |
|---|---|---|---|
| 低压小怪速刷 | 逐风游侠、棱彩师元素使 | 暴风法师、撼地武僧 | 先手距离、覆盖与移动；不需满叠层就能击杀 |
| 密集厚怪／高血波次 | 棱彩师元素使、撼地武僧 | 暴风法师、逐风游侠 | 逐目标全范围强技；地裂吃多目标震颤还能补气 |
| 中装高压／冲层 | 暗刃刺客、铁甲卫骑士 | 石卫武僧；补足防御的元素使／法师／游侠 | 防御预算、回复／护盾、救命窗口与实际循环 |
| 纯单Boss | 12箭逐风、剔骨暗刃值得优先比较 | 棱彩汇流、雷暴、叠层地裂 | 随机箭集中、连击与震颤供应；不能把单发系数当DPS |

只练一个刷资源，先看棱彩师；地图压力小、追跑图先手则先看逐风者。追中装稳定高层，先比较暗刃和铁甲卫。其他职业可通过装备补满85%DR，刺客并非无条件最高层；骑士长引导时无法重施保命，也不能默认不死。

技能、武器和星盘允许跨职业组合，职业原生减伤和伤害系数会保留。下列是六套围绕本职业机制、便于成型的模板，并未穷尽全部混搭。刺客持弓／远程法术等组合值得另测，不能未经循环验证就宣布冠军。

## 怪物出生数值

噩梦与炼狱的怪物全部70级；普通按关卡等级区间。怪物原始hp/dmg字段不是出生血量和伤害。

~~~text
基础值 = 高难且hd字段>0 ? hd字段 : 原字段
等级值 = trunc(trunc(基础值 × 对应GROWTH[等级] / 1000) × ease / 100)
高难ramp = points[区域-1] + trunc((points[区域]-points[区域-1]) × (深度-1) / 7)
高难HP进度 = round(a × (b/a)^(((区域-1)×7+深度-1)/69))
HP倍率% = trunc(rampHP × HP进度 / 100)；攻击倍率% = rampDmg
出生值 = trunc(等级值 × 难度倍率% / 100)
高难普通怪：再乘地图归一化norm%；精英：HP×3，攻击×1.5
末波Boss/小Boss：普通HP×0.60、攻击×0.80；高难HP×0.40、攻击×0.50
~~~

各步整数截断。70级HP_GROWTH=399867、DMG_GROWTH=62777，均除1000。归一化按当前地图普通怪种类去重，排除原定义lead>0者，以最后7关平均HP和攻速加权攻击为参照，不按波次权重平均。同一普通怪在不同地图可有不同出生值。出生护甲和魔抗均为0，未套用未使用的enemy_armor函数。腐化、无尽词缀、临时增益另算。

证据：[难度与进度](./recovered/core/defs.gd#L873)、[归一化](./recovered/core/defs.gd#L926)、[等级](./recovered/core/defs.gd#L1495)、[成长](./recovered/core/defs.gd#L1538)、[怪物出生](./recovered/core/sim.gd#L7368)。

## 炼狱10-7实例

| 位置 | 怪物 | 单只生命 | 攻击基值 |
|---|---|---:|---:|
| 普通波 | 虚空蛮兽 | 621,271,295 | 20,433 |
| 普通波 | 虚空蝙蝠 | 177,505,767 | 17,030 |
| 普通波 | 虚空潜伏者 | 177,505,767 | 20,433 |
| 末波 | 虚空吞噬者 | 4,437,666,384 | 21,369 |
| 末波 | 虚空潜伏者 | 177,505,767 | 20,433 |

普通波在组合间抽取，表中怪物不是同时全部出现；末波为吞噬者1只＋潜伏者4只。攻击基值要乘技能倍率，判定暴击、±10%波动，再经过玩家防御。该地图物理直接命中另附30%奥术伤害。

吞噬者翼击160%物理：平均约34,190物理，另约10,257奥术附伤；分别走护甲／魔抗、对应抗性、DR。灼热射线每段34%火约7,265，飞天射线每段24%火约5,128。射线不暴击但直接段仍能闪避；附带燃烧和地面区域不能靠闪避解决。

## 改变BD结论的怪物机制

| 怪物／机制 | 实际效果 | 配装含义 |
|---|---|---|
| 要塞女妖 | 12s CD，随机活同伴回15%该同伴最大生命 | 后排覆盖重要，低净DPS会被回复抵消 |
| 熔岩巨像 | 20s CD，满血复活已死普通同伴 | 避免只清前排而长期放着Boss |
| 瘟疫巢母／镀金树人 | 20s CD，自疗10%最大生命 | 纯防御拖时间也会卡关 |
| 骨甲虫 | 死亡2.5m内挂毒，最多100层 | 近战清怪后仍有持续伤；毒抗、魔抗、DR、非击杀回复重要 |
| 真菌巨像 | 毒刺＋6s毒，每2s每层50%来源攻击 | 已挂毒跳不能靠闪避 |
| 雷霆泰坦 | 每8s尝试增伤，单层30s，最多5层，每层+20%伤害 | 拖长战斗不能仍按出生攻击算 |
| 堡垒守卫 | 狂乱每层+15pp暴击，最多5层 | 暴伤抵抗降低尖峰；敌普通暴击仍封顶70% |
| 陨落使者 | 地刺250%物理＋3s易伤，承伤×1.3 | 常驻防御与生命应对爆发 |
| 寒冰猎犬 | 200%闪电＋2s晕；寒冷降攻速25%、移速35% | 控制空档影响生存、资源与输出 |
| 虚空蝙蝠 | 20%闪避 | 未命中损失也影响命中触发，不能只看单发 |
| 虚空使者 | 110%火直伤＋每秒50%火地面共5跳 | 地面不判闪避，也不走普通hurt回调 |
| 虚空吞噬者 | 70%／35%阶段变化，飞天免疫6.6s | 输出窗口比木桩DPS重要 |

控制递减：普通100/70/45/25/0%，精英75/45/20/0%，Boss与小Boss50/25/0%，12s恢复；软控另表。不能假设永久晕冻Boss。[递减表](./recovered/core/defs.gd#L673)。射程30=3m。技能fx第四项布尔值代表是否能暴击，不代表是否能闪避。[技能执行](./recovered/core/sim.gd#L9754)、[命中](./recovered/core/sim.gd#L9813)、[地面区域](./recovered/core/sim.gd#L10063)。

## 无尽和Uber

无尽上限2000层，地形每70层循环。70级、基础难度倍率取炼狱10-7，普通怪归一化仍用循环地形。1层HP×1.20、攻击×1.15；至300层每层HP×1.025、攻击×1.012；300层后分别×1.0022、×1.002。最终HP上限6×10^14。

| 层数 | 额外HP倍率 | 额外攻击倍率 |
|---:|---:|---:|
| 1 | 1.2× | 1.15× |
| 50 | 4.02× | 2.06× |
| 100 | 13.83× | 3.75× |
| 150 | 47.54× | 6.8× |
| 300 | 1930.27× | 40.71× |
| 301 | 1934.51× | 40.79× |
| 500 | 2995.69× | 60.7× |
| 1000 | 8988.68× | 164.85× |
| 2000 | 80927.16× | 1215.62× |

词缀数量在1/50/150/700/1400层为1/2/3/4/5。迅捷攻移速×1.35；凶暴攻击×1.3；铁皮HP×1.5；吸血实际伤害后回5%最大生命最多12次；狂怒低于40%血攻击×1.5；结界高于50%血受伤少40%。精确层数必须跑完整战斗，不能按这些倍率直接猜。[无尽公式](./recovered/core/endless_data.gd#L1)。

Uber吞噬者以炼狱10-7 Boss再乘HP×2.75、攻击×1.27：12,203,582,556生命、27,138攻击基值。70%／35%锁血免疫，各唤3潜伏者；小怪HP×3、攻击×1.3。壳20s不破，之后每10s增怒；240s起另有每10s增怒，每层攻击+25%。玩家治疗−30%。[配置](./recovered/core/uber_data.gd#L25)、[出生与阶段](./recovered/core/sim.gd#L10569)。

决斗者星盘要求只剩1个活敌。普通10-7末波自带4小怪，Uber还有阶段小怪，不能将单敌加伤和DR算整场常驻。

## 自己的伤害与生存

本地应用目录只有设置、锁、试玩密钥，没有save.json；未取得角色装备快照，没有读取或导出密钥。本报告是候选构筑，不是你现有角色的实测DPS／有效血量。查看器可用自己的参数做单项试算。

B=(武器伤害＋平伤)×(100＋主属性)/100×职业伤害系数。70级骑士2.30、游侠1.28、法师1.34、刺客2.28、武僧1.38、元素使1.45；配置cdmg指职业系数，不是暴伤。[基础命中](./recovered/core/sim.gd#L1583)。

后续乘区：类型／通用增伤→暴击→条件池→技能类别与amod伤害池→技能自身消耗层数等池→more／重施强度→目标承伤状态→怪物防御。同池加算，不能把每条“更多”独立连乘。+150%暴伤意味着暴击2.5倍；普通暴击70%上限，必暴可绕过；DOT也能独立暴击。[直接伤害](./recovered/core/sim.gd#L8283)、[DOT](./recovered/core/sim.gd#L8625)。

有效技能等级=1＋trunc((技能石等级−1)×9/19)＋ablvl。20级石头、无额外等级时有效等级10，不是20。下表隔离几个增伤层演示，B已含主属性和职业系数。[技能等级映射](./recovered/core/sim.gd#L2693)。

| 有效等级10的单项 | 系数×B | 成立条件 |
|---|---:|---|
| 地裂＋构造护手＋吞噬辅助 | 18.85125 | 目标确有6震颤：(1.7+.065×9)×1.5×(1+6×.75) |
| 剔骨＋开膛缠手 | 6.584 | 确消费5连击：(1.25+.044×9)×(1+5×.60) |
| 汇流＋棱彩＋60%重施＋核心20% | 15.88224 | 4×(.8+.026×9)×2×1.6×1.2，先有棱彩 |
| 12箭＋逐风三次40%额外箭 | 24.108 | 唯一目标、每箭皆为原锁定目标：12×(.620+.021×9)+12×3×.4 |

表内未统一计入完整升华、装备、辅助双击、反应、毒、条件、暴击和目标承伤，不能横比DPS。地裂吃层会删除震颤，不能再把其24%物理承伤算在这一击。棱彩100%强技与其他强技amod同池，已有加成时相对收益小于独立×2；多个recast取最高，不相加。[重施取最高](./recovered/core/sim.gd#L4261)、[吃层顺序](./recovered/core/sim.gd#L8344)。

自动顺序：特技→强技→基本，两个特技后槽先。资源与最低层数满足即放，不等满5连击／6震颤；非基本技能全局间隔750ms×(1−CDR)，100ms调度；引导中不放其他技能。面板DPS也有默认3连击、范围按1.5目标等估算，不能当通关实测。[面板估计](./recovered/core/sim.gd#L1726)、[自动施法](./recovered/core/sim.gd#L7648)。

70级攻击者的近似承伤=原伤×3500/(评级+3500)×(1−类型抗性)×(1−DR)，物理用护甲，其余用魔抗。DR上限85%、闪避45%、CDR85%、减耗85%。闪避只对可闪避段算期望，不等于每击都少受伤。[评级公式](./recovered/core/defs.gd#L1670)、[承伤](./recovered/core/sim.gd#L9908)。

| 职业 | 70级原生DR | 仅DR承伤比例 |
|---|---:|---:|
| 元素使 | 33% | 67% |
| 游侠 | 36% | 64% |
| 法师 | 19% | 81% |
| 刺客 | 70% | 30% |
| 骑士 | 40% | 60% |
| 武僧 | 44% | 56% |

刺客原生70%容易接近上限；骑士决心、升华也能很高。普通装备secondary池有DR，其他职业能补。85%后转生命、双防、抗性和输出。低血石皮不保护从满血直接致死的首击。

## 六职业配装模板

每套70普通点：30主盘＋15副盘＋15副盘＋10副盘。主30选2特殊，副15选1特殊，副10没有特殊；特殊不占普通点。栏位0/15/30/50点解锁。下面给盘和关键特殊，小点跟随套装方向；不把旧职业天赋字段当自动生效。升华核心免费，另5点，末行只选1。

### 元素使：棱彩师·元素轨道／元素汇流

**定位：** 厚怪成群清图优先候选；中装综合刷图首推之一。

**武器：** 法杖。每技能1辅助，武器相容已校验。

| 槽位 | 技能 | 辅助 | 基础资源／CD |
|---|---|---|---|
| 基本 | [元素轨道](./recovered/core/skill_data.gd#L7444) | 元素轨道：双重打击 | 0 / 0s |
| 强技 | [元素汇流](./recovered/core/skill_data.gd#L7790) | 元素汇流：双重打击 | 75 / 3s |
| 特技1 | [四季之环](./recovered/core/skill_data.gd#L7907) | 四季之环：毁灭 | 0 / 20s |
| 特技2 | [棱彩护盾](./recovered/core/skill_data.gd#L7989) | 棱彩护盾：加固 | 0 / 26s |

**升华：** 棱彩师，免费核心＋[调谐心智（1）](./recovered/core/kit_data.gd#L21715)、[光谱（3）](./recovered/core/kit_data.gd#L21779)、[以太潮汐（4）](./recovered/core/kit_data.gd#L21811)、[折射（6）](./recovered/core/kit_data.gd#L21876)、[纯净以太（8）](./recovered/core/kit_data.gd#L21950)。括号为节点尾号，先满足上一行前置。

**星盘：** 贤者30点［无穷＋耐心心智］；奥术师15点［风暴］；主宰15点［石皮斗篷］；致命瞄准10点［仅小点］。

| 优先传奇特效 | 部位 | 文案效果（实际修正看下文） |
|---|---|---|
| [四风象限仪](./recovered/core/wiki_data.gd#L6439)（el_quadrant） | 武器 | 元素轨道每颗宝珠发射两次，伤害提高 20%。 |
| [四季头环](./recovered/core/wiki_data.gd#L6550)（el_circlet） | 头部 | 四季之环充能快 30%。 |
| [四风长袍](./recovered/core/wiki_data.gd#L6575)（el_robe） | 胸甲 | 棱彩护盾存在时，你造成的伤害提高 25%。 |
| [调谐项链](./recovered/core/wiki_data.gd#L6718)（el_amulet） | 项链 | 进入棱彩为你恢复最大生命的 6%。 |

这些是普通传奇纹章成型目标，空位用词条对路的装备补预算，不要求神话／Primal。

**循环：** 元素轨道一次施法就带四元素标签，可集齐调谐得到棱彩；带棱彩施放汇流，10 m 内逐目标四段＋重施法，随后重新充棱彩。四季之环补区域伤害，棱彩结界承担屏障。

**词条：** 武器伤害／主属性 → 强技与通用增伤 → 减耗、以太回复 → 暴击暴伤；CDR用于结界和区域技循环。四系平均分摊词条通常不如通用增伤。防御补常驻DR、生命、魔抗与所刷地图抗性。

**短板：** 汇流每次75资源，3 s基础CD，单次倍率很高也可能断资源；星盘耐心降低基本技25%，若轨道占比高就改回响。棱彩师投射折射只按主目标命中触发，不能把每个随机球都当主目标。

**换装：** 强技资源稳定前优先减耗／回复，不能先牺牲防御追全伤。冲层可把第三副盘10点换更合适的小点，把已满DR的主宰15点换学识守护骨珠。

**实现注意：** 四风象限仪代码当前只给第一组火球多1颗，总共5颗；四季头环用于环的CD。调谐项链实际在“已有棱彩时强技施法前”回6%生命。霜与灰腰巾的反应后extra未见有效结算，不当核心。

### 游侠：逐风者·疾风箭／八重齐射

**定位：** 低压小怪、远程先手速刷优先候选；需要更多防御预算应对高层。

**武器：** 弓。每技能1辅助，武器相容已校验。

| 槽位 | 技能 | 辅助 | 基础资源／CD |
|---|---|---|---|
| 基本 | [疾风箭](./recovered/core/skill_data.gd#L2590) | 疾风箭：致命瞄准术 | 0 / 0s |
| 强技 | [八重齐射](./recovered/core/skill_data.gd#L2812) | 八重齐射：节俭 | 70 / 1s |
| 特技1 | [陷阱](./recovered/core/skill_data.gd#L2954) | 陷阱：苦痛 | 0 / 20s |
| 特技2 | [后空翻](./recovered/core/skill_data.gd#L3111) | 后空翻：复苏 | 0 / 14s |

**升华：** 逐风者，免费核心＋[疾足（1）](./recovered/core/kit_data.gd#L17673)、[顺风之箭（2）](./recovered/core/kit_data.gd#L17716)、[快速搭箭（4）](./recovered/core/kit_data.gd#L17780)、[第四阵风（5）](./recovered/core/kit_data.gd#L17812)、[疾风之眼（8）](./recovered/core/kit_data.gd#L17932)。括号为节点尾号，先满足上一行前置。

**星盘：** 女猎手30点［疾风＋老千手套］；致命瞄准15点［守望者］；逐风者15点［势头］；主宰10点［仅小点］。

| 优先传奇特效 | 部位 | 文案效果（实际修正看下文） |
|---|---|---|
| [寡妇弓弦](./recovered/core/wiki_data.gd#L134)（widowstring） | 武器 | 对被标记敌人的攻击有 25% 几率再射一箭，造成 70% 武器伤害。 |
| [箭袋背短衣](./recovered/core/wiki_data.gd#L1000)（quiverback_jerkin） | 胸甲 | 八重齐射多射四支箭。 |
| [陷阱师绑腿](./recovered/core/wiki_data.gd#L2983)（trappers_leggings） | 裤子 | 你的陷阱充能快 20%，陷阱留下第三个标记。 |

这些是普通传奇纹章成型目标，空位用词条对路的装备补预算，不要求神话／Primal。

**循环：** 疾风箭覆盖10 m内敌人、回专注并击退，主目标高于80%血时本次投射物技能直接必暴。守望者暴击挂印记，陷阱补印记；12箭齐射集中削Boss，标记目标每箭回3专注。后空翻保命和拉开距离。

**词条：** 武器伤害／主属性 → 攻速、移动 → 暴伤和通用／投射物伤害；暴击要兼顾目标低血后的常态。齐射减耗先解决持续循环。高层增加常驻DR、生命、双防与抗性，不能靠距离和闪避硬扛地面。

**短板：** 12随机箭只有命中原始锁定目标才触发逐风额外箭；多怪时额外箭收益低于单Boss，不能按12箭每箭都分裂算清图。老千手套的-20%在通用增伤池，应看已有暴击及伤害池；开场必暴时它的暴击部分收益降低。

**换装：** 长Boss战将升华末层“风眼”换“箭雨风暴”(节点8→7)。伤害足够可后空翻换荆棘雨；高层保留后空翻。缺资源可把女猎手主盘改贤者，放弃部分跑速换稳定施法。

**实现注意：** 寡妇弓弦需印记，守望者让疾风箭也能挂印记。羽刺风暴只强化快射，不是疾风箭核心；不要照搬快射装备。

### 法师：暴风·电弧／雷暴／破天

**定位：** 连锁清怪、稳定施法的综合候选；比纯单体技能更适合普通通关。

**武器：** 法杖。每技能1辅助，武器相容已校验。

| 槽位 | 技能 | 辅助 | 基础资源／CD |
|---|---|---|---|
| 基本 | [电弧](./recovered/core/skill_data.gd#L3679) | 电弧：弹射 | 0 / 0s |
| 强技 | [雷暴](./recovered/core/skill_data.gd#L3964) | 雷暴：节俭 | 50 / 0s |
| 特技1 | [破天](./recovered/core/skill_data.gd#L4371) | 破天：致命瞄准术 | 0 / 22s |
| 特技2 | [法术结界](./recovered/core/skill_data.gd#L4451) | 法术结界：加固 | 0 / 28s |

**升华：** 暴风，免费核心＋[高压（1）](./recovered/core/kit_data.gd#L19356)、[电弧闪光（3）](./recovered/core/kit_data.gd#L19420)、[法力之泉（4）](./recovered/core/kit_data.gd#L19462)、[风暴外壳（6）](./recovered/core/kit_data.gd#L19525)、[雷霆领主（7）](./recovered/core/kit_data.gd#L19561)。括号为节点尾号，先满足上一行前置。

**星盘：** 贤者30点［无穷＋耐心心智］；奥术师15点［风暴］；主宰15点［石皮斗篷］；致命瞄准10点［仅小点］。

| 优先传奇特效 | 部位 | 文案效果（实际修正看下文） |
|---|---|---|
| [暴风法杖](./recovered/core/wiki_data.gd#L2637)（tempest_rod） | 武器 | 你的闪电攻击有 30% 几率再劈一次，造成 90% 武器伤害的闪电伤害（每秒最多 3 次）。 |
| [三风暴王冠](./recovered/core/wiki_data.gd#L747)（crown_of_three_storms） | 头部 | 电弧多跳向两个敌人。 |
| [破天之距](./recovered/core/wiki_data.gd#L3390)（skybreakers_reach） | 手套 | 破天充能快 25%，命中的一切都会易伤。 |
| [风暴外套](./recovered/core/wiki_data.gd#L925)（stormcoat） | 胸甲 | 法术结界存在时，闪电每秒劈中一个随机敌人，造成 120% 武器伤害。 |

这些是普通传奇纹章成型目标，空位用词条对路的装备补预算，不要求神话／Primal。

**循环：** 电弧连锁挂感电并回蓝，雷暴消耗资源做范围输出；破天延迟落地挂燃烧和易伤，法术结界负责防御。暴风核心暴击回蓝有0.2 s内置CD，每第五次法术额外全体雷击。

**词条：** 武器伤害／主属性 → 雷伤、通用伤害 → 暴击暴伤 → CDR与资源回复。减耗辅助使雷暴基础成本50降至30，再受其他减耗影响。原生DR低，常驻DR与生命优先于单纯多一条雷伤。

**短板：** 不能把雷暴/破天所有范围命中都算额外弧光：该升华规则只适用于投射物命中。法术结界破掉后风暴外套停跳；魔力高于50%的12ppDR也会随耗蓝失效。

**换装：** Boss可将电弧连锁辅助改毁灭；末层雷霆领主可换风暴之怒，需要按实际法术频率和感电覆盖对比。已有足够CDR时耐心可换回响，保留基本技伤害。

**实现注意：** 三风暴王冠＋连锁辅助增加目标数，连锁后段逐跳70%衰减，不是每个目标都吃首跳全额。破天为火伤，不应把全套伤害都按雷属性增伤计算。

### 刺客：暗刃·影袭／刀扇，Boss切剔骨

**定位：** 中装高层优先候选；职业减伤省词条，近战覆盖和自动提前终结是瓶颈。

**武器：** 匕首。每技能1辅助，武器相容已校验。

| 槽位 | 技能 | 辅助 | 基础资源／CD |
|---|---|---|---|
| 基本 | [影袭](./recovered/core/skill_data.gd#L4991) | 影袭：积攒 | 0 / 0s |
| 强技 | [刀扇](./recovered/core/skill_data.gd#L5139) | 刀扇：双重打击 | 40 / 0s |
| 特技1 | [暗影回响](./recovered/core/skill_data.gd#L5625) | 暗影回响：持久效果 | 0 / 28s |
| 特技2 | [暗影步](./recovered/core/skill_data.gd#L5461) | 暗影步：积攒 | 0 / 8s |

**升华：** 暗刃，免费核心＋[锐利毁灭（1）](./recovered/core/kit_data.gd#L19676)、[迅捷暗影（2）](./recovered/core/kit_data.gd#L19708)、[夜之斗篷（4）](./recovered/core/kit_data.gd#L19773)、[死亡印记（5）](./recovered/core/kit_data.gd#L19809)、[暗影分身（7）](./recovered/core/kit_data.gd#L19882)。括号为节点尾号，先满足上一行前置。

**星盘：** 征服者30点［死神＋猎头者头盔］；致命瞄准15点［毁灭］；主宰15点［石皮斗篷］；学识守护者10点［仅小点］。

| 优先传奇特效 | 部位 | 文案效果（实际修正看下文） |
|---|---|---|
| [暮针](./recovered/core/wiki_data.gd#L2727)（duskneedle） | 武器 | 暗影步伤害提高 60%，充能快 25%。 |
| [暗影行者](./recovered/core/wiki_data.gd#L3463)（shadowstriders） | 鞋 | 用暗影步抵达时提供 5 秒 30% 攻击速度。 |
| [第二道影斗篷](./recovered/core/wiki_data.gd#L3530)（mantle_of_the_second_shadow） | 肩膀 | 暗影回响持续时间长 3 秒，充能快 25%。 |

这些是普通传奇纹章成型目标，空位用词条对路的装备补预算，不要求神话／Primal。

**循环：** 暗影步补2连击点并进帷幕，影袭配聚集辅助一次施法多得1点，刀扇范围终结；消耗每点连击回1.2%最大生命。暗影回响增强强技重施法。击杀／闪避各自6 s内置CD给帷幕，但基本技伏击会消耗。

**词条：** 武器伤害／主属性 → 暴伤 → 强技与通用伤害 → 减耗、能量回复、CDR；刀扇为毒伤，纯物伤不覆盖它。防御先补到足够常驻DR和生命，闪避保留但别当持续伤免疫。

**短板：** 70级职业DR70%，加少量常驻副词条容易接近85%上限；满后继续堆DR浪费。帷幕期间25ppDR并非永远存在。暗刃50%重施与回响重施取最高，不能相加。自动施法有资源与1点就可能提前终结，不会等5点。

**换装：** Boss将基本／强技改双牙＋剔骨；扒手手套加强双牙段数，或开膛缠手提高每连击倍率，两件同手套位二选一。最终发言仅在确实稳定花5点后考虑。冲层星盘的猎头适合大怪；纯小怪图可换其他特效。

**实现注意：** 持匕首不能装剑限定的刃舞。升华斩杀排除Boss／小Boss，不能据此声称高层Boss少打15%血。此套选影分身而非斩杀。

### 骑士：铁甲卫·钢铁旋风／庇护／背水一战

**定位：** 高压推进、容错优先候选；主要靠旋风和生命脉冲输出，不是纯反伤。

**武器：** 剑。每技能1辅助，武器相容已校验。

| 槽位 | 技能 | 辅助 | 基础资源／CD |
|---|---|---|---|
| 基本 | [横扫](./recovered/core/skill_data.gd#L1335) | 横扫：广域 | 0 / 0s |
| 强技 | [钢铁旋风](./recovered/core/skill_data.gd#L1666) | 钢铁旋风：毁灭 | 80 / 0s |
| 特技1 | [庇护盾](./recovered/core/skill_data.gd#L1897) | 庇护盾：加固 | 0 / 26s |
| 特技2 | [背水一战](./recovered/core/skill_data.gd#L2117) | 背水一战：持久效果 | 0 / 45s |

**升华：** 铁甲卫，免费核心＋[板甲之肤（1）](./recovered/core/kit_data.gd#L16639)、[方阵（3）](./recovered/core/kit_data.gd#L16703)、[最后堡垒（5）](./recovered/core/kit_data.gd#L16781)、[钢铁恢复（6）](./recovered/core/kit_data.gd#L16822)、[活体要塞（7）](./recovered/core/kit_data.gd#L16860)。括号为节点尾号，先满足上一行前置。

**星盘：** 泰坦30点［巨像＋不破］；学识守护者15点［骨珠］；决斗大师15点［决斗者］；致命瞄准10点［仅小点］。

| 优先传奇特效 | 部位 | 文案效果（实际修正看下文） |
|---|---|---|
| [守誓者](./recovered/core/wiki_data.gd#L65)（oathkeeper） | 武器 | 持有 3 层或更多决心时，你造成的伤害提高 25%。 |
| [旋风护胫](./recovered/core/wiki_data.gd#L2763)（greaves_of_the_gyre） | 裤子 | 钢铁旋风持续时间长 30%，伤害提高 40%。 |
| [庇护板甲](./recovered/core/wiki_data.gd#L844)（aegisplate） | 胸甲 | 庇护盾强 50%，屏障和爆炸都是，爆炸还会眩晕。 |
| [最后誓言指环](./recovered/core/wiki_data.gd#L2911)（ring_of_the_last_oath） | 戒指 | 背水一战存在时，你造成的伤害提高 50%，背水一战充能快 50%。 |

这些是普通传奇纹章成型目标，空位用词条对路的装备补预算，不要求神话／Primal。

**循环：** 受击获得决心，铁甲卫另有独立0.8 s加层；旋风不吃决心，保留最多15ppDR。3层决心触发秒回，守誓者加伤；庇护屏障、低于45%血触发背水一战，再加60 s一次的致死救援。泰坦巨像把生命转为近身范围输出。

**词条：** 生命、常驻DR、护甲与魔抗／地图抗性 → 武器伤害与主属性 → 物伤、强技／通用增伤 → CDR和足够怒气循环。决心5层＋铁甲卫末点后可达70%DR，剩余看常驻副词条；围攻条件15pp可补满但单怪时会掉。

**短板：** 引导中无法施放庇护或背水一战；旋风延长未必提高通关稳定度。单击限伤25%生命每5 s只触发一次，挡不住连续激光／地面伤。背水需低于45%血且可施法，不能默认无限免死。

**换装：** 高层频繁死于引导中时先换掉延时裤，或改短循环强技；盾／背水放在特技优先槽。Boss带小怪时决斗者星盘失效，可换主宰石皮；高CDR也要核对引导空档。

**实现注意：** 旋风护胫占裤位。镜面板甲按实际受伤反射，减伤越高可反射量越低，不当无上限高层主输出。剑还能配反击架势，但它在旋风中也不能重新施放。

### 武僧：撼地者·掷巨石／地裂；高压可转石卫

**定位：** 密集厚怪爆发优先候选；需要震颤供给，石卫适合更保守的推进。

**武器：** 拳套。每技能1辅助，武器相容已校验。

| 槽位 | 技能 | 辅助 | 基础资源／CD |
|---|---|---|---|
| 基本 | [掷巨石](./recovered/core/skill_data.gd#L6160) | 掷巨石：广域 | 0 / 0s |
| 强技 | [地裂](./recovered/core/skill_data.gd#L6417) | 地裂：吞噬 | 45 / 0s |
| 特技1 | [地刺](./recovered/core/skill_data.gd#L6815) | 地刺：残留地带 | 0 / 18s |
| 特技2 | [花岗岩肤](./recovered/core/skill_data.gd#L6675) | 花岗岩肤：加固 | 0 / 22s |

**升华：** 撼地者，免费核心＋[花岗岩之手（1）](./recovered/core/kit_data.gd#L20687)、[宽阔站姿（2）](./recovered/core/kit_data.gd#L20719)、[余震连连（3）](./recovered/core/kit_data.gd#L20751)、[断层线（5）](./recovered/core/kit_data.gd#L20825)、[裂世者（8）](./recovered/core/kit_data.gd#L20938)。括号为节点尾号，先满足上一行前置。

**星盘：** 泰坦30点［巨像＋不破］；学识守护者15点［骨珠］；决斗大师15点［决斗者］；致命瞄准10点［仅小点］。

| 优先传奇特效 | 部位 | 文案效果（实际修正看下文） |
|---|---|---|
| [构造护手](./recovered/core/wiki_data.gd#L5604)（tectonic_gauntlets） | 武器 | 地裂范围扩大 35%，伤害提高 50%。 |
| [采石场头环](./recovered/core/wiki_data.gd#L5772)（topknot_of_stillness） | 头部 | 花岗岩肤充能快 30%。 |
| [活石长袍](./recovered/core/wiki_data.gd#L5797)（saffron_robe） | 胸甲 | 花岗岩肤存在时，你造成的伤害提高 25%。 |
| [卵石串珠](./recovered/core/wiki_data.gd#L5939)（prayer_beads） | 项链 | 每当震击粉碎震颤时，恢复最大生命的 3%（每秒最多一次）。 |

这些是普通传奇纹章成型目标，空位用词条对路的装备补预算，不要求神话／Primal。

**循环：** 掷巨石主目标挂2震颤，地刺持续补层，特技施放可让5 m内怪加3层；地裂范围吃层增伤。每吃掉一个目标的震颤回6气，不按层数回；多目标能改善资源循环。花岗岩肤兼顾屏障、结束爆炸及震颤。

**词条：** 武器伤害／主属性 → 物伤、范围／强技增伤 → 气回复与减耗 → 暴击暴伤；生命兼顾花岗岩盾与泰坦脉冲。常驻DR、双防及抗性要跟上，不能只靠卵石串珠。

**短板：** 地裂有资源和震颤就会自动释放，不能把每次都算6层；地裂吞噬辅助在每层额外+50个百分点，对高层数很强，低层则收益下降。满6层后继续补不会无限引爆；被吃掉才能重建下一轮。

**换装：** 高压改石卫，付费节点1、3、4、5、7。可用碎骨配页岩缚拳提高叠层，强技仍地裂配构造护手，或换碎地配碎峰。页岩缚拳为手套，可与构造护手同时装备；构造护手与碎峰均占武器位，二选一。Boss无小怪时决斗者可用，有小怪改主宰石皮。

**实现注意：** 构造护手名字像手套，实际是拳套武器。卵石串珠回3%生命有1 s内置CD，范围吃十个怪也不是同时回30%。当前掷巨石方案不推荐只增强碎骨的页岩缚拳。

## 共同选装顺序

1. 先拿改机制的普通传奇，如12箭胸甲、地裂拳套、旋风裤；空位看词条，不强凑主题。
2. 保证武器基伤和主属性，再解资源。减一次成本／补回能常比压CD后空蓝有效。
3. 防御要覆盖盾破、帷幕消失、低魔力、单Boss时；分别检查尖峰和持续伤。
4. 期望暴击收益由暴击率×额外暴伤决定，必暴窗口偏暴伤。
5. 清图看移动、范围、连锁、击杀增益；Boss换集中输出与无击杀条件的防御。

主宰不动如山30ppDR但失闪避、移速−25%；骨笼25ppDR但治疗−50%。石皮需低血。老千手套、猎头的负伤害在通用池；死神单Boss会掉。泰坦巨像每3s近4m伤害，远程站位时可能碰不到怪。elite_bp在当前伤害实现未发现消费路径，不优先堆；boss_bp及e:big有路径。普通怪死亡已有3m最近目标DOT传播，不将全部传播归于毒升华。

## 全58怪物原始索引

以下HP／攻击为未过成长的定义，不是副本出生值；实际值查查看器或CSV。普攻受攻速、距离、优先级和动作锁影响，不能一律用技能cd作攻击间隔。

| 怪物 | HP／高难覆盖 | 攻击／高难覆盖 | 暴击／额外暴伤／闪避 | 本体技能与阶段 |
|---|---:|---:|---|---|
| [熔岩巨像](./recovered/core/desk_data.gd#L110)（lava_colossus） | 6000 / 0 | 36 / 0 | 15% / +200% / 0% | EnemyBasicAttack、BeachCrabBossRevive |
| [灰烬蝎](./recovered/core/desk_data.gd#L111)（ash_scorpion） | 160 / 0 | 10 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [灰烬小蝎](./recovered/core/desk_data.gd#L112)（ash_scorpling） | 200 / 0 | 8 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [灰烬食尸鬼](./recovered/core/desk_data.gd#L113)（ash_ghoul） | 280 / 0 | 16 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [余烬石像鬼](./recovered/core/desk_data.gd#L114)（cinder_gargoyle） | 350 / 0 | 18 / 0 | 10% / +150% / 0% | BeachSerpentSpit |
| [烈焰猎犬](./recovered/core/desk_data.gd#L115)（hellhound） | 200 / 0 | 15 / 0 | 10% / +150% / 0% | EnemyBasicAttack、BeachSquidExplode |
| [灰烬蛮兽](./recovered/core/desk_data.gd#L116)（ashen_brute） | 7500 / 0 | 32 / 0 | 15% / +200% / 0% | EnemyBasicAttack、BeachTurtleBossSpit |
| [瘟疫巢母](./recovered/core/desk_data.gd#L117)（plague_broodmother） | 6000 / 0 | 30 / 0 | 15% / +200% / 0% | EnemyBasicAttack、EnemyBigHeal |
| [僵尸](./recovered/core/desk_data.gd#L118)（zombie） | 50 / 0 | 6 / 0 | 5% / +150% / 0% | EnemyBasicAttack |
| [空洞术士](./recovered/core/desk_data.gd#L119)（hollow_warlock） | 900 / 4000 | 20 / 26 | 10% / +150% / 0% | ElfMageFireBall |
| [死亡骑士](./recovered/core/desk_data.gd#L120)（death_knight） | 300 / 0 | 16 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [空洞之王](./recovered/core/desk_data.gd#L121)（hollow_king） | 6000 / 6500 | 36 / 38 | 15% / +200% / 0% | EnemyBasicAttack、DefiledKeepDragonSpew、DefiledKeepDragonUndying；分阶段 |
| [黑色软泥](./recovered/core/desk_data.gd#L122)（black_ooze） | 350 / 0 | 14 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [要塞收割者](./recovered/core/desk_data.gd#L123)（keep_reaper） | 6400 / 7500 | 26 / 38 | 15% / +200% / 0% | DefiledKeepReaperBasicAttack、DefiledKeepReaperStorm |
| [骨甲虫](./recovered/core/desk_data.gd#L124)（bone_scarab） | 250 / 0 | 14 / 0 | 10% / +150% / 0% | EnemyBasicAttack、DefiledKeepScarabBurst |
| [要塞女妖](./recovered/core/desk_data.gd#L125)（keep_banshee） | 250 / 0 | 10 / 0 | 10% / +150% / 30% | DefiledKeepSuccubusSpear、DefiledKeepSuccubusHeal |
| [洞穴蝙蝠](./recovered/core/desk_data.gd#L126)（cave_bat） | 300 / 0 | 18 / 0 | 10% / +150% / 15% | EnemyBasicAttack |
| [石鹰身女妖](./recovered/core/desk_data.gd#L127)（stone_harpy） | 3200 / 0 | 18 / 0 | 10% / +150% / 0% | HarpyWindSpell |
| [蜥蜴战士](./recovered/core/desk_data.gd#L128)（lizard_warrior） | 150 / 0 | 14 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [树人](./recovered/core/desk_data.gd#L129)（treant） | 300 / 0 | 10 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [真菌巨像](./recovered/core/desk_data.gd#L130)（fungal_colossus） | 6000 / 0 | 14 / 0 | 10% / +150% / 0% | ManticoraPoisonSting、EnemyBasicAttack |
| [孢子幼体](./recovered/core/desk_data.gd#L131)（sporeling） | 120 / 0 | 14 / 0 | 10% / +150% / 0% | WaspPoisonSpit |
| [巢母](./recovered/core/desk_data.gd#L132)（brood_matron） | 4000 / 0 | 24 / 0 | 15% / +200% / 0% | SpiderPoisonSpit |
| [哥布林](./recovered/core/desk_data.gd#L133)（goblin） | 70 / 0 | 6 / 0 | 0% / +150% / 0% | EnemyBasicAttack |
| [石魔像](./recovered/core/desk_data.gd#L134)（stone_golem） | 4000 / 0 | 25 / 0 | 20% / +200% / 0% | EnemyBasicAttack |
| [骷髅战士](./recovered/core/desk_data.gd#L135)（skeleton_warrior） | 130 / 0 | 12 / 0 | 0% / +150% / 0% | EnemyBasicAttack |
| [毒蛛](./recovered/core/desk_data.gd#L136)（venom_spider） | 100 / 0 | 11 / 0 | 5% / +150% / 0% | SpiderPoisonSpit |
| [腐尸食尸鬼](./recovered/core/desk_data.gd#L137)（carrion_ghoul） | 600 / 4000 | 18 / 24 | 0% / +150% / 0% | EnemyBasicAttack、RaptorBleedAttack |
| [雷霆泰坦](./recovered/core/desk_data.gd#L138)（thunder_titan） | 6000 / 0 | 30 / 0 | 15% / +200% / 5% | EnemyBasicAttack、AirWarlordDamageUp |
| [风暴蜥蜴](./recovered/core/desk_data.gd#L139)（storm_lizard） | 200 / 0 | 18 / 0 | 10% / +150% / 15% | EnemyBasicAttack |
| [风暴弓箭手](./recovered/core/desk_data.gd#L140)（storm_archer） | 140 / 0 | 10 / 0 | 10% / +150% / 0% | ImpFireball |
| [尖塔石像鬼](./recovered/core/desk_data.gd#L141)（spire_gargoyle） | 280 / 0 | 24 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [风暴哥布林](./recovered/core/desk_data.gd#L142)（storm_goblin） | 160 / 0 | 12 / 0 | 10% / +150% / 15% | EnemyBasicAttack |
| [雷霆猎犬](./recovered/core/desk_data.gd#L143)（thunderhound） | 3000 / 0 | 22 / 0 | 15% / +200% / 10% | SeparmatBleedAttack |
| [堡垒卫兵](./recovered/core/desk_data.gd#L144)（temple_guard） | 280 / 0 | 14 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [陨落使者](./recovered/core/desk_data.gd#L145)（seraph） | 6500 / 0 | 36 / 0 | 15% / +200% / 0% | RedForestDragonBasicAttack、RedForestDragonEarthAbility、RedForestDragonDashAbility |
| [怨灵](./recovered/core/desk_data.gd#L146)（wraith） | 130 / 0 | 10 / 0 | 10% / +150% / 0% | FaeDragonArcaneBall |
| [镀金树人](./recovered/core/desk_data.gd#L147)（gilded_treant） | 260 / 0 | 16 / 0 | 10% / +150% / 0% | RedForestGiantBoulderThrow、EnemyBigHeal |
| [堡垒守卫者](./recovered/core/desk_data.gd#L148)（sanctum_warden） | 6000 / 0 | 30 / 0 | 15% / +200% / 0% | EnemyBasicAttack、HobgoblinBloodFrenzy |
| [堡垒猎犬](./recovered/core/desk_data.gd#L149)（sanctum_hound） | 220 / 0 | 16 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [骷髅弓箭手](./recovered/core/desk_data.gd#L150)（skel_archer） | 90 / 0 | 7 / 0 | 0% / +150% / 0% | EnemyShootArrow |
| [冰霜巨龙](./recovered/core/desk_data.gd#L151)（frost_dragon） | 7000 / 6000 | 26 / 30 | 15% / +200% / 0% | SnowhillFrostDragonMelee、SnowhillFrostDragonIcebolt |
| [寒冰猎犬](./recovered/core/desk_data.gd#L152)（ice_hound） | 5700 / 0 | 20 / 0 | 15% / +200% / 0% | EnemyBasicAttack、SnowhillIceHoundLightningAttk、SnowhillIceHoundCharge |
| [寒冰石像鬼](./recovered/core/desk_data.gd#L153)（ice_gargoyle） | 500 / 0 | 20 / 0 | 10% / +150% / 0% | EnemyBasicAttack、SnowhillRockElementalLightingAttk |
| [冰霜史莱姆](./recovered/core/desk_data.gd#L154)（frost_slime） | 160 / 0 | 12 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [冰霜怨灵](./recovered/core/desk_data.gd#L155)（frost_wraith） | 350 / 0 | 14 / 0 | 10% / +150% / 0% | SnowhillWhelpSpit |
| [冰封僵尸](./recovered/core/desk_data.gd#L156)（frozen_zombie） | 300 / 0 | 15 / 0 | 10% / +150% / 0% | EnemyBasicAttackFrost |
| [墓穴蜘蛛](./recovered/core/desk_data.gd#L157)（grave_spider） | 15 / 0 | 3 / 0 | 5% / +150% / 0% | EnemyBasicAttack |
| [史莱姆](./recovered/core/desk_data.gd#L158)（slime） | 120 / 0 | 13 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [虚空潜伏者](./recovered/core/desk_data.gd#L159)（void_stalker） | 200 / 0 | 18 / 0 | 10% / +150% / 0% | EnemyBasicAttackLongerRangeFIre |
| [虚空吞噬者](./recovered/core/desk_data.gd#L160)（void_devourer） | 10000 / 11000 | 35 / 38 | 15% / +200% / 0% | EnemyBasicAttack、VolcanoDemonLordWingSlam、VolcanoDemonLordFireLaser、VolcanoDemonLordFlyingLaser；分阶段 |
| [虚空使者](./recovered/core/desk_data.gd#L161)（void_herald） | 6000 / 7000 | 30 / 34 | 15% / +200% / 0% | VolcanoDragonFireball、VolcanoDragonMeteor |
| [虚空蝙蝠](./recovered/core/desk_data.gd#L162)（void_bat） | 200 / 0 | 15 / 0 | 10% / +150% / 20% | EnemyBasicAttack |
| [虚空食尸鬼](./recovered/core/desk_data.gd#L163)（void_ghoul） | 350 / 0 | 20 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [虚空蛮兽](./recovered/core/desk_data.gd#L164)（void_brute） | 700 / 0 | 18 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [白骨领主](./recovered/core/desk_data.gd#L165)（skeleton_lord） | 900 / 4400 | 21 / 28 | 15% / +150% / 0% | EnemyBasicAttack、EnemyHowl |
| [巨鼠](./recovered/core/desk_data.gd#L166)（giant_rat） | 30 / 0 | 4 / 0 | 10% / +150% / 0% | EnemyBasicAttack |
| [水晶蝎](./recovered/core/desk_data.gd#L167)（crystal_scorpion） | 160 / 0 | 15 / 0 | 10% / +150% / 0% | EnemyBasicAttack |

## 全47技能索引

| 技能 | 距离／CD／动作锁 | 效果 |
|---|---|---|
| [敌人普通攻击](./recovered/core/desk_data.gd#L176)（AirWarlordDamageUp） | 3m / 8s / 0s | 施加膨胀怒火，概率100% |
| [螃蟹首领复活](./recovered/core/desk_data.gd#L177)（BeachCrabBossRevive） | 6m / 20s / 0.8s | 满血复活所有已死普通同伴，排除Boss/小Boss |
| [海滩巨蛇吐息](./recovered/core/desk_data.gd#L178)（BeachSerpentSpit） | 5m / 1.5s / 0s | 100%攻击基值寒冷直接伤害；可暴击、可闪避 |
| [乌贼死亡时爆炸](./recovered/core/desk_data.gd#L179)（BeachSquidExplode） | 3m / 1.5s / 0s；死亡触发 | 120%攻击基值寒冷直接伤害；可暴击、可闪避 |
| [海龟首领吐息](./recovered/core/desk_data.gd#L180)（BeachTurtleBossSpit） | 6m / 8s / 0.8s | 施加冰冷，概率100%；125%攻击基值寒冷直接伤害；可暴击、可闪避 |
| [腐蚀喷吐](./recovered/core/desk_data.gd#L181)（DefiledKeepDragonSpew） | 2m / 12s / 1s | 延迟0.3 s，5跳地面，每1 s造成35%攻击基值奥术伤害（不闪避） |
| [永生之血](./recovered/core/desk_data.gd#L182)（DefiledKeepDragonUndying） | 1m / 10s / 0s | 施加永生之血，概率100% |
| [收割打击](./recovered/core/desk_data.gd#L183)（DefiledKeepReaperBasicAttack） | 1m / 1.5s / 0s | 100%攻击基值物理直接伤害；可暴击、可闪避；治疗1%自身最大生命 |
| [呼唤风暴](./recovered/core/desk_data.gd#L184)（DefiledKeepReaperStorm） | 2.5m / 12s / 3s；引导3s，每0.7s一段 | 80%攻击基值闪电直接伤害；可暴击、可闪避 |
| [腐尸爆裂](./recovered/core/desk_data.gd#L185)（DefiledKeepScarabBurst） | 2.5m / 1.5s / 0s；死亡触发 | 施加中毒，概率100% |
| [黑暗交融](./recovered/core/desk_data.gd#L186)（DefiledKeepSuccubusHeal） | 12m / 12s / 1s | 治疗15%随机活同伴最大生命 |
| [投掷长矛](./recovered/core/desk_data.gd#L187)（DefiledKeepSuccubusSpear） | 7m / 1.5s / 0s | 100%攻击基值奥术直接伤害；可暴击、可闪避 |
| [暗影箭](./recovered/core/desk_data.gd#L188)（DkBossBolt） | 14m / 6s / 0.4s | 100%攻击基值奥术直接伤害；可暴击、可闪避 |
| [投掷岩石](./recovered/core/desk_data.gd#L189)（DkBossHurl） | 12m / 5s / 0.4s | 90%攻击基值物理直接伤害；可暴击、可闪避 |
| [猛扑](./recovered/core/desk_data.gd#L190)（DkLunge） | 16m / 9s / 0.3s | 突进接近玩家；60%攻击基值物理直接伤害；可暴击、可闪避 |
| [投矛](./recovered/core/desk_data.gd#L191)（DkThrow） | 9m / 7s / 0.3s | 55%攻击基值物理直接伤害；可暴击、可闪避 |
| [火球](./recovered/core/desk_data.gd#L192)（ElfMageFireBall） | 13m / 1.5s / 0s | 100%攻击基值火焰直接伤害；可暴击、可闪避 |
| [敌人普通攻击](./recovered/core/desk_data.gd#L193)（EnemyBasicAttack） | 1m / 1.5s / 0s | 100%攻击基值物理直接伤害；可暴击、可闪避 |
| [敌人普通攻击（冰霜）](./recovered/core/desk_data.gd#L194)（EnemyBasicAttackFrost） | 1m / 1.5s / 0s | 100%攻击基值寒冷直接伤害；可暴击、可闪避 |
| [敌人普通攻击](./recovered/core/desk_data.gd#L195)（EnemyBasicAttackLongerRangeFIre） | 3m / 1.5s / 0s | 100%攻击基值火焰直接伤害；可暴击、可闪避 |
| [敌人治疗](./recovered/core/desk_data.gd#L196)（EnemyBigHeal） | 3m / 20s / 0s | 治疗10%自身最大生命 |
| [血月嚎叫](./recovered/core/desk_data.gd#L197)（EnemyHowl） | 3m / 10s / 0s | 施加血月嚎叫，概率100% |
| [射箭](./recovered/core/desk_data.gd#L198)（EnemyShootArrow） | 10m / 1.2s / 0s | 100%攻击基值物理直接伤害；可暴击、可闪避 |
| [奥术球](./recovered/core/desk_data.gd#L199)（FaeDragonArcaneBall） | 8m / 1.5s / 0s | 100%攻击基值奥术直接伤害；可暴击、可闪避 |
| [火球](./recovered/core/desk_data.gd#L200)（HarpyWindSpell） | 8m / 1.5s / 0s | 施加减速，概率100%；100%攻击基值奥术直接伤害；可暴击、可闪避 |
| [血之狂热](./recovered/core/desk_data.gd#L201)（HobgoblinBloodFrenzy） | 1m / 8s / 0s | 施加血之狂热，概率100% |
| [火球](./recovered/core/desk_data.gd#L202)（ImpFireball） | 8m / 1.5s / 0s | 100%攻击基值火焰直接伤害；可暴击、可闪避 |
| [毒刺](./recovered/core/desk_data.gd#L203)（ManticoraPoisonSting） | 1m / 5s / 0s | 施加中毒，概率100%；25%攻击基值物理直接伤害＋固定1；不暴击、可闪避 |
| [敌人普通攻击](./recovered/core/desk_data.gd#L204)（RaptorBleedAttack） | 1m / 8s / 1s | 100%攻击基值物理直接伤害；可暴击、可闪避；施加流血，概率100% |
| [地刺](./recovered/core/desk_data.gd#L205)（RedForestDragonBasicAttack） | 9m / 1.5s / 0.5s | 100%攻击基值物理直接伤害；不暴击、可闪避 |
| [冲刺](./recovered/core/desk_data.gd#L206)（RedForestDragonDashAbility） | 3m / 13s / 0s | 突进接近玩家 |
| [地刺](./recovered/core/desk_data.gd#L207)（RedForestDragonEarthAbility） | 6m / 6s / 0.5s | 250%攻击基值物理直接伤害；不暴击、可闪避；施加易伤，概率100% |
| [投掷巨石](./recovered/core/desk_data.gd#L208)（RedForestGiantBoulderThrow） | 6m / 1.5s / 0s | 100%攻击基值物理直接伤害；可暴击、可闪避 |
| [敌人普通攻击](./recovered/core/desk_data.gd#L209)（SeparmatBleedAttack） | 1m / 1.5s / 0s | 100%攻击基值物理直接伤害；可暴击、可闪避；施加流血，概率30% |
| [雪丘龙冰箭](./recovered/core/desk_data.gd#L210)（SnowhillFrostDragonIcebolt） | 11m / 7s / 0.5s | 施加冰冷，概率100%；100%攻击基值寒冷直接伤害；可暴击、可闪避 |
| [敌人普通攻击](./recovered/core/desk_data.gd#L211)（SnowhillFrostDragonMelee） | 1m / 1.5s / 0s | 100%攻击基值寒冷直接伤害；可暴击、可闪避 |
| [冲锋](./recovered/core/desk_data.gd#L212)（SnowhillIceHoundCharge） | 6m / 60s / 0s | 100%攻击基值闪电直接伤害；可暴击、可闪避；突进接近玩家 |
| [闪电攻击](./recovered/core/desk_data.gd#L213)（SnowhillIceHoundLightningAttk） | 1m / 12s / 0s | 200%攻击基值闪电直接伤害；可暴击、可闪避；施加眩晕，概率100% |
| [闪电攻击](./recovered/core/desk_data.gd#L214)（SnowhillRockElementalLightingAttk） | 1m / 6s / 0s | 130%攻击基值闪电直接伤害；可暴击、可闪避 |
| [雪幼龙吐息](./recovered/core/desk_data.gd#L215)（SnowhillWhelpSpit） | 4m / 1.5s / 0s | 100%攻击基值寒冷直接伤害；可暴击、可闪避 |
| [毒液吐息](./recovered/core/desk_data.gd#L216)（SpiderPoisonSpit） | 6m / 1.5s / 0s | 100%攻击基值毒素直接伤害；可暴击、可闪避 |
| [灼热射线](./recovered/core/desk_data.gd#L217)（VolcanoDemonLordFireLaser） | 8m / 9s / 3s；引导3s，每0.33s一段 | 34%攻击基值火焰直接伤害；不暴击、可闪避；施加燃烧，概率100% |
| [天火射线](./recovered/core/desk_data.gd#L218)（VolcanoDemonLordFlyingLaser） | 8m / 16s / 6.23s；引导3s，每0.33s一段 | 24%攻击基值火焰直接伤害；不暴击、可闪避；施加燃烧，概率100%；自身无法触碰 |
| [翼击](./recovered/core/desk_data.gd#L219)（VolcanoDemonLordWingSlam） | 2.2m / 6s / 0s | 160%攻击基值物理直接伤害；不暴击、可闪避 |
| [熔岩吐息](./recovered/core/desk_data.gd#L220)（VolcanoDragonFireball） | 9m / 1s / 0s | 100%攻击基值火焰直接伤害；可暴击、可闪避 |
| [熔岩爆发](./recovered/core/desk_data.gd#L221)（VolcanoDragonMeteor） | 10m / 8s / 0s | 110%攻击基值火焰直接伤害；不暴击、可闪避；延迟0.2 s，5跳地面，每1 s造成50%攻击基值火焰伤害（不闪避） |
| [毒液吐息](./recovered/core/desk_data.gd#L222)（WaspPoisonSpit） | 8m / 1.5s / 0s | 施加中毒，概率20%；15%攻击基值毒素直接伤害；可暴击、可闪避 |

## 文件与边界

- [副本与BD查看器](./副本与BD查看器.html)：离线桌面，三难度×70地图、无尽、精英、Uber与伤害／承伤试算。
- [数值CSV](./副本怪物数值.csv)、[完整JSON](./副本与BD数据.json)、[结构校验](./副本与BD校验.json)。
- [职业被动机制](./职业被动机制.md)、[属性分析](./属性逐项分析.md)。

静态分析确定公式和合法性，尚不能确定移动站位、随机目标、每场资源分布及服务器另行调整。没有公开排行实测来源，以上组别不能当官方排名。

## 武僧补充：石拳升龙拳

此前模板偏重撼地者地裂，不能据此判断升龙拳弱。石拳升龙拳应补入持续近战输出候选；满势头每拳范围爆发可联动每3／4／5次基本技强化，但范围proc不完整继承主拳增伤。详见[升龙拳独立分析与配装](./武僧升龙拳补充分析.md)。此补充优先于将六套模板视为穷尽职业BD的理解。

