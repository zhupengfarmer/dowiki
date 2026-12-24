# 2026-12-25 · 元素师无魔方、无巅峰打击流

[完整配装与结论](../../outputs/元素师打击流12000层-0.53.182.md) · [配置和记录](../validation/elementalist-strikes-0182/data.json) · [摘要与哈希](../validation/elementalist-strikes-0182/manifest.json)

只新增离线研究报告和可复核记录。网站仍为 1.25.0；没有部署、改玩家角色或使用在线会话。工作位于 E:/codex/Projects/dowiki，原迁移目录只读取已安装 Godot。

## 版本与方法

安装包 F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck 的 SHA-256 为 ccc67bd4e3d68bdf3f0772755a8055db68a15011a12e083b8bc7d86d5022f21d。准备脚本重新核对安装包和版本调查中的 28 份核心恢复脚本摘要，复制到独立 fixture。原生 core 未修改；测试脚本仅构造离线角色、装备、实验起始状态及测量数据。

装备：Items.make_uber_rare，step=11500、Items.item_level=13100，+12，四个 GA 主词缀、三个副词缀、1100 数值档位。武器基速 100；普通星盘 70 点，五个升华选择。图纸 uf 护符和符文效果分别校验职业、稀有度和部位，绑定符文由 Items.sigil_error 校验，护符槽用 bless_error 校验，技能石、辅助、武器兼容、节点前置与点数也均通过原生校验。每个新角色确认巅峰点为 0、魔方等级 0。

768 组木桩覆盖所有 19 个可用打击／变体、36 种武器搭配、三条元素师升华的固定合法节点、全部可用辅助、1／4 目标，12 秒各 120 次主动施放。使用原生敌人模板，将盾层放大、距离固定、行动锁定，不清除技能原生状态和触发；木桩不记录通关。盾量差包含宠物和触发，不能与只统计 skill 事件的 dmgQa 混为同一指标。

归档 98 场独立楼层实验，均最多 6000 步（600 秒）。根据初始 tick 控制六种诅咒；不同配置会消耗不同随机数，因此同种子不能保证后续怪物完全相同。只有 phase=done 算通过；fight 表示时间上限内未结束，dead 表示死亡。最低血量是每步结束时取样，不能解释成受到的最大瞬时伤害。

| 实验键 | 场数 | 内容 |
|---|---:|---|
| dummy0、dummy1、dummy2 | 256 各组 | 总计 768 组木桩 |
| heal | 6 | 霜火箭补治疗，5 次通过、1 次 600 秒仍战斗 |
| sling、sling-extra | 6＋18 | 法弹种子 241–264，24 次通过 |
| arc、arc-extra | 6＋6 | 电弧种子 241–252，12 次通过 |
| rime | 6 | 霜片，5 次通过、1 次死亡 |
| rest | 15 | 其余技能各一个完整实战，8 次通过、5 次死亡、2 次未结束 |
| cdrzero | 6 | 同法弹种子 241–246，冷却及两个派生速度字段归零对照，结果除 cdr 外完全相同 |
| routes | 12 | 法弹 11975、11998 层各六种诅咒，全部通过 |
| ablate0、ablate1 | 6＋5 | 每次单独移除一个装备 uf，种子 246；不能当作组合移除实验 |
| sling80 | 6 | 武器速度 80，5 次通过、1 次死亡 |

先前未完成的长批次 screen、fullfx，以及只改 cdr_bp、未同步 cd_rate_bp 的初次 cdr0，不计入上述 98 场或结论。初次 fullfx 只有霜火箭的六条记录完整，早期失败不能概括所有打击。最终结论使用已完整结束并核对配置覆盖的批次。

## 机制依据

- core/skill_data.gd 的 cls_ok 与 core/defs.gd 的职业 weapons、ABILITIES.wt，决定可用范围；跨职业法师打击可用，不代表跨职业武器符文也可用。
- core/items.gd：uprint_il、roll_uber_fx、make_uber_rare、item_level、value_at。至尊装备 uf 与绑定符文并存，护符 uf 不受四个实际护符槽数量限制。
- core/sim.gd：_hero_turn 每步最多一次，basic 消耗攻击蓄力、不设置 gcd；cur_aspd 应用条件攻速及冰缓；_can_cast 检查攻击蓄力和控制状态。
- core/sim.gd 的 recast 使用 maxi；u_strike 和 u_strikes 的 amod more 同池累加。双重打击使用不同的 twin。
- core/sim.gd 的条件 cor 实际为 difficulty()>=1，与状态 corrupted() 不是同一检查；所以深渊、腐朽护符在本测试生效。
- ability_level 把 20 级技能石转为内部等级 10，再加 ablvl 的 4，法弹实际计算等级 14。

## 复跑

先安装／复用 Godot 4.6.2，并用 PLANNER_GODOT 指向它。脚本不捆绑运行时、玩家存档或安装包。项目内 TEMP、缓存、日志和 Godot 用户目录由脚本限定；准备前确保目录物理位于 E:/codex。

```powershell
$env:TEMP=$env:TMP=$env:TMPDIR="$PWD/work/tmp"
$env:npm_config_cache="$PWD/work/cache/npm"
$env:PLANNER_GODOT='已有 Godot 控制台程序的绝对路径'
node work/prepare-strike-0182.cjs
./work/run-strike-0182.ps1 -Mode import
./work/run-strike-0182.ps1 -Mode sling
./work/run-strike-0182.ps1 -Mode cdrzero
./work/run-strike-0182.ps1 -Mode arc
node scripts/verify-strike-0182.cjs
```

运行器默认从归档 data.json 的 experiments 读取指定实验，也可通过 -Config 给独立 JSON。export 模式导出推荐法弹的实际装备；dump 导出原生可用技能和资料。工作日志位于 work/logs/strike-0182；原始日志的 JSON 行已整理进公开归档，未提交任何游戏会话。

## 验证与清理

本次最终 npm test 通过：8150 个 HTML、74101 个引用、1386 个 JS、26 项服务检查、私密文件检查零发现；npm run test:engine 通过现有全部引擎向量。专题校验核对记录唯一性、768 组覆盖、98 场配置覆盖、360 对武器等效、冷却归零六组逐字段相同、70 点星盘与装备结构。

交付前再次从归档入口复跑冷却归零对照，与已归档六场逐字段相同。所有本任务 Godot 和测试服务已停止，十个废弃研究脚本／配置已清理。清理前核对 work/tests/strike-0182 有 66 个文件、5752715 字节、无链接、无相关运行进程；删除这一确切目录的两次调用均被自动审批以 blocked by policy 拒绝，因此目录及其 Godot 缓存和测试设置仍保留。没有改用其他删除程序绕过拒绝。旧 ooze、monster-0182 测试目录及用户应用不属于本任务，未清理。
