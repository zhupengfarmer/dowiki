# 0.53.181 装备、打造、掉落、过滤器、魔盒静态核查

对照：新恢复源 `work/reproduction/game-update-current/{core,game}`；旧源 `outputs/recovered/{core,game}`。下列行号均指新恢复源，除非另注。只读比较恢复代码；没有运行游戏、访问账号或修改源码。结论是静态观察或注明的计算推导，不声称实测。

## 1. Uberforged / 至尊锻造

- `core/forge_data.gd:72–81` 新增 `UBER_BAND="Uberforged"`、展示索引12、`UBER_CRAFT_MULT=3`。
- `core/sim.gd:10938–10977`：生成普通掉落后，只要有效掉落IL>0、来源无尽层数>=4001、rar=RARE且无uq，就标记 `ue=true`。包括附带来源bonus的无尽掉落。`game/i18n.gd:1654` 以ue覆盖显示档位；`sim.gd:6868–6873` 禁止Uber Rare和ue装备上游戏交易行。
- **没有发现新增“ue使属性乘X”的数值乘区**。`items.gd:27–39` 的词条数值公式仍只含基础系数、IL、稀有度、spread；`items.gd:91–93` 武器伤害公式同样无ue。本次`items.gd` diff也未更改它们。`ue`引用集中在标记、显示、交易限制、过滤条件、打造费。
- 实际数值上升来自无尽IL上限继续延伸：`endless_data.gd:8,30–31,200–202`，`defs.gd:1497,1598–1606`。E300后每层+1 IL；普通掉落按实际循环zone/depth基础IL（900–1000）+n+600，再减0–10浮动，非每层都固定1000基础。Print用固定10-7基础1000，不随循环地图，其i7600是精确值。Print E4000到E6000的非封顶词条同tier约提升7600/5600−1=35.71%（取整前）；封顶词条没有这一增幅。
- 上述高IL只增加非封顶属性。`defs.gd:396–398`、`items.gd:33–34`：封顶词条仍按最高i1000算，不可宣传所有词条都随7600等比增长。

## 2. Uber Rare Print 与固定第4后缀

- 10部位×5档：`forge_data.gd:76–89,146–198`。部位helm/shoulders/chest/gloves/belt/pants/boots/necklace/ring/weapon，档位4000、4500、5000、5500、6000；`uprint_step` 向下取500再夹到4000–6000。
- `items.gd:835–879`：Print IL=10-7的Bloodmoon基础IL+对应无尽奖励，精确为5600/6100/6600/7100/7600。`generate(...il_exact=true)`取消普通0–10 IL浮动；`items.gd:211,245–251` 为新增参数及实现。
- 生成装备 `rar=RARE`、当前英雄职业、指定部位，随后写入 `sh=true,ur=true,ue=true,bd=true,ups=step,uf=...` 并掷孔。装备激活后不再有Print交易外壳；`sim.gd:6658–6692` 从背包/掉落/仓库找Print、检查锁定/容量，以当前职业生成后放入背包。`items.gd:891–900` 将Uber Rare视为ultimate。
- “固定第4后缀”在实现中是独立的 `uf` 字符串（`s:<sigilId>` 或 `b:<blessingId>`），**没有把它写入 `stats/affixes/sec`**；`items.gd:882–887`解析。普通Rare仍是4前缀+3普通后缀（`defs.gd:122–123`），打造工具仍只处理普通词条，uf不进入可洗列表。`game/guide_data.gd:124`、`game/i18n.gd:1158`明确称fixed fourth suffix / never rerolled。
- 生成后才置sh（`items.gd:870–873`），所以初始普通词条按非Shiny best tier生成；“始终Shiny”准确含义是标记与后续打造能到T1/T0，不能据此保证出厂词条已经T1（`items.gd:361–370`, `forge_data.gd:298–304`）。
- 仍能绑定纹章：`items.gd:1827–1852` 无Uber Rare排除；`bsg`与`uf`独立，绑定不抹uf。`items.gd:1770–1777`让Uber Rare不参加批量普通装备处理；`loot_filter.gd:265–267`让它不进入gear过滤器；Print本身是pouch，也不属于gear。

### 随机效果概率与叠加边界

- `items.gd:840–864`、`forge_data.gd:80–81`：先50%尝试同部位、职业符合或无职业限制的Sigil，并在符合的Sigil ID集合中等概率选一个（没有按Sigil稀有度再加权）。无合格Sigil会回退Charm。因此“50%纹章/50%护符”需要符合部位有可选Sigil的前提。
- Charm分组权重45/30/18/7，分别Legendary/Mythic/Primal/Ultimate；组内按职业可用ID等概率。正常50/50分支时总概率分别22.5%/15%/9%/3.5%。非Ultimate组排除ult标记；Ultimate组使用ULT_ORDER并筛职业。
- 护符去重：`sim.gd:11443–11455`先对装备uf中的护符ID去重并检查职业；`1606–1637`将佩戴护符、活动魔盒、uf护符放进同一`worn_bl`集合，相同blessing ID只提供一次mods；`4026–4045`规则源也按`b:<ID>`只加一次。不同ID即使文案类似也不被这里自动合并。
- 纹章**规则特效**按归一effect key去重：`items.gd:1801–1812`把sigid映射为u:/d:/k:，`sim.gd:4016–4024,4046–4050`让绑定纹章与uf纹章相同规则只生效一次。不同稀有度Sigil可能共享同一effect key，配装器不可只对Sigil ID去重。
- 纹章**固定数值mods**是另一条路径：`sim.gd:1592–1600`逐件加绑定Sigil mods与uf Sigil mods，没有以上全局去重。因此固定数值mods可叠加，而相同规则特效只触发一份。不要把“相同纹章不叠加”一刀切应用到全部数值。
- `compute_stats(equip_override)`主循环用override（1562–1565），但`uber_charms()`直接读当前hero.equip（11443–11454）。若配装器用原生预览接口，需整套设置候选equip再算，避免uf护符仍读旧装备。

## 3. 打造费

- `forge_data.gd:406–417`：凡ue或ur，常规craft_cost及T0均×3；已有Shiny常规×2继续相乘。普通至尊锻造常规=基础3倍，Shiny至尊锻造/所有Uber Rare常规=基础6倍。不能描述为“Uber Rare只比普通非Shiny贵3倍”。
- T0分支独立、不再乘Shiny×2：`T0_COST=30`、`ASH_T0=2000`（51,63），新物品T0=90 Flame Taz+6000 Ash Dust。常规费最大band本来28 Small Taz+22 Ash，因此最高档普通ue=84+66，Shiny ue/UR=168+132（`forge_data.gd:92–93,410–417`）。
- 这是`craft_cost`提供的材料费；不要自动扩展至开孔、升级或绑定纹章等不调用该费用的操作。

## 4. Print/Key掉落

- `sim.gd:10527–10582`：非again、无尽且达到Ultimate掉落范围后，4001+额外独立掷Print与Key，可同杀同时出；Print部位在10部位等概率，档位按当前层向下取500。
- `sim.gd:2453–2461`：分子 `uc=floor(67×怪物材料倍率×pouch_factor/100)`；分母 `floor(1e9×400000/717000)=557880055`。常数67来自`forge_data.gd:124`；怪物倍率normal1/elite3/mini12/boss12来自`defs.gd:383`；pouch_factor随循环地图z/d，参见`forge_data.gd:237–241`。公式里无MF/DQ额外相乘。**400000是归一常数，不应直接写成每杀1/400000**。
- Bloodmoon难度下factor范围1766–2400，故每个Print/Key单独概率：普通约0.00021205%–0.00028823%（约1/471581–1/346940），精英约0.00063616%–0.00086470%，小Boss/区域Boss约0.00254499%–0.00345881%。准确值应按目标层z/d算。掉落表`sim.gd:13242–13246`把ppm截整且最小1，显示精度比真实掷骰粗。
- 与同层单个Ultimate Pet/Charm/Support相比，常数574000/400000≈1.435倍概率（`endless_data.gd:54–76`），不等于比所有Ultimate类型总和更常见。
- Shapeshifter胜利奖励：`sim.gd:13117–13134`，有key配置的boss胜利才扣1key，固定loot之外按print_in独立1/N出Print；档位取max(4000,endless_best)，不是当前挑战层。boss配置具体N由其他调查分工负责；当前文本`patch_notes.gd:30`确认1/10。
- `defs.gd:365–367`把uber_key列入ALL_MATS及BOUND_MATS；`forge_data.gd:144` Key袋1把。`sim.gd:7096`仓库一键开袋跳过Print和Key；普通Key需要手动开袋进入绑定货币袋。

## 5. 过滤器

- IL上限4000→8000：`defs.gd:89`、`loot_filter.gd:39`。
- 新条件字段`ue=-1/0/1`（任意/否/是）、`tn=0..6`（至少数量）、`tt=0..5`（T0..T5，数值越小越好）；默认-1/0/1，`loot_filter.gd:68,117–119,357–360`。升级范围u0/u1非零会把pl重置任意（121–122）。
- 共享规则格式16字段version4→19字段version5，仍接受旧16字段并填默认新值：`loot_filter.gd:48–50,397–405,433–459`。不能破坏旧分享码。
- **实现细节/待运行验证**：`tier_count`（271–277）遍历`affixes+sec`，而`items.gd:371–373`表明后缀既在affixes也在sec。因此原生实现会把普通后缀计两次，例如1条合格后缀可能满足“2+”。Wiki可介绍界面意图“至少N条T或更好”，不要据此写经过验证的互异词条计数公式。保留此实现差异供维护者核查，不能悄悄把它当Wiki算法规范。

## 6. 三页魔盒

- `cube_data.gd:82–83`：3页、切换60秒CD；`sim.gd:6693–6712`交换当前hero.cube与hero.cpg目标条目，保存零基cpi与cpt=tick+1，recompute。切到当前页直接成功、不重置CD；切页本身不扣费。
- `sim.gd:11289–11330`：cpg长度固定3，当前页所在条目为null，其他页储存整块Cube字典；未初始化页lv0/s[]/c0，加载兼容旧单魔盒。cpt记录上次切换tick，按PAGE_CD_S×TICKS_PER_SEC计算等待并向上取秒；这是模拟tick计时，并非UTC墙钟字段。
- **独立的是构筑进度和内容**：每页自身lv/s/c/u（等级、词条/护符、操作计数、Ultimate标记），独立解锁、重掷、重置、升级Ultimate。仅当前hero.cube供`cube_mods/cube_charms`（11433–11439,11472–11480）计算，非三页叠加。
- **资源共享**：`sim.gd:7827–7895`每页打造照常扣hero.gold及全局st.mats；`5560–5566`材料只读写同一全局余额。切页不复制材料，也不各发免费已解锁层；“3页免费”只指页面槽位。

## Wiki与配装器改动清单

1. 装备基础/档位页加至尊锻造来源、i7600范围、封顶属性不继续增长、自用限制；不得杜撰ue属性额外乘区。
2. 新Print表列10部位×5层档、固定IL5600..7600、当前职业激活、始终Shiny、额外不可洗uf；图区分Print可Steam交易与激活品自用。
3. 词条/纹章/护符说明分别记录规则去重与固定mods叠加；允许uf+bsg双纹章。
4. 费用表写清ue×3与Shiny×2叠算，T0仅×3，具体90 Flame+6000 Ash。
5. 无尽掉落页和挑战页加Print/Key真实公式、独立掉落、Print层档、Shapeshifter奖励层档依据。
6. 过滤器指南更新IL8000、ue/tn/tt、升级范围语义和旧码兼容，保留计数实现偏差在私有维护记录。
7. 魔盒页加3页、60模拟秒、只激活一页、页面内容独立但打造资源共享。

配装支持必须保留的原生字段：item的`ur,ue,sh,uf,ups,bd,ilvl,q,ix,rar,cls,slot,stats,affixes,sec,tr,ga,up,bsg`及既有Sigil派生`uq/dv`；uf不能塞入普通sec导致可洗。计算护符需合并佩戴bless、活动cube.s中的b与装备uf b:，按blessing ID去重并筛职业；规则Sigil按归一u:/d:/k:去重，数值mods单独按原路径累加。页面存档需`hero.cube,cpg,cpi,cpt`及Cube的`lv,s,c,u`，分享构筑至少明确当前活动页和非活动页是否纳入。

验证/清理：完成六个指定核心文件逐个diff及调用路径只读核对；只生成本报告，无测试进程、下载、临时fixture或构建缓存需清理。没有覆盖游戏源文件。
