# 配装器维护

v1.14.1：纹章的 `cls` 为流派推荐标签，`Items.sigil_error` 未限制职业。默认武器纹章按当前武器所属职业筛选，防具饰品保留当前职业、武器所属职业与通用纹章；“全部同部位”仍保留合法跨流派搭配。不得按推荐条件删除合法存档。升华 `Defs.asc_points` 跳过 10 级根节点，共 5 点；`Sim.asc_node_error` 仅第 4 层互斥，前 3 层可左右兼选。UI 加点须先检查剩余点，不能靠 normalize 的排序挤掉已有分配。同一升华重复选择不能清空点数。

配装器的浏览器源码为 `planner.js`、`planner-core.js`、`planner.css`。站点输出目录中的同名文件由 `build-planner.cjs` 同步。中英文共用逻辑与样式，分别加载 `planner-data.zh-CN.json` 和 `planner-data.en.json`，不依赖外站运行。

`build-planner.cjs` 使用 `work/downloads/planner/` 中的中英文游戏数据快照，核对 `build` 与 Wiki 游戏版本，再关联 Wiki 已有原版图片和详情页。数值、技能、物品和天赋来自这两份同版本事实数据；词缀、T0 和强化公式与 `outputs/recovered/core/items.gd`、`defs.gd` 对照。快照为可重复构建所需，保留；不放进公共网站的过程记录也不随发布包复制。

更新游戏版本时先更新事实快照和 Wiki 游戏数据，再核对技能武器条件、辅助归属与解锁等级、主副星盘阈值、升华规则、装备词缀池、纹章等级、强化与 T0 公式。不要仅修改版本文字。

本次发布的版本维护脚本为 `prepare-planner-release.cjs`；以后新版本应创建新的版本记录，保留旧更新。构建顺序：版本记录与翻译、`build-planner.cjs`、`i18n/build.cjs`、`sync-shared-assets.cjs`。独立菜单 `planner` 位于 `guide` 和 `updates` 之间。

DK1 为 `deflate-raw` 压缩 JSON 的 Base64URL，前缀 `DK1-`。分享地址使用 `#build=DK1-…`，不需要服务器存储方案；浏览器本地保存键为 `dungekon-planner.draft` 和 `dungekon-planner.builds`，中英文共用。导入必须通过 `normalize`，限制解压体积并验证等级、武器、技能类别、辅助归属、重复配置、节点前置及上限。不得执行代码或向游戏发送请求。

“装备词缀合计”只合计稀有／闪耀模板前后缀与强化。宝石、职业被动、固定特效、天赋、升华、护符、宠物逐项展示，不能把合计表标为最终角色面板或实战 DPS。

验证入口：`test-planner-core.cjs`、`test-planner-runtime.cjs`、`test-planner-browser.cjs`、`test-planner-navigation.cjs`、`test-planner-service.cjs`，以及中英文全站页面回归。记录位于 `work/logs/planner/`。桌面宽度为 1280、1600、1920。游戏运行验证使用隔离项目，不读取玩家存档。

静态服务必须允许 `.json` 并返回 `application/json`；复用统计服务时保持 `stats-server.cjs` 与交付目录 `server.cjs` 一致。现有统计目录放在公共文件以外并在升级时保留。排队服务已取消，不重新启用。

## 1.15.x 伤害、元素与冷却计算

增加 `planner-calculation.js`，与 `planner.js`、`planner-core.js` 共用构筑状态。技能石等级、辅助等级、品质和计算条件已纳入 DK1 配装代码；旧代码默认石头 1 级、品质 0。装备词缀合计仍只表示词缀范围；每技能伤害使用完整构筑重新计算。

`build-planner-engine.cjs` 核对当前提取来源哈希，构建私有离线计算项目，提取元素与状态层数资料；随后才能运行 `build-planner.cjs`。不要从技能说明文本猜测公式。私有计算项目存放在 `work/deps/planner-engine`，发布到服务根目录的 `planner-engine/`，绝不能放进 `public/`。`planner-service.cjs` 接收同站 `POST /api/planner/calculate`，先正规化构筑，再交给隔离的 Godot 子进程；无需游戏认证，不读存档，不连接游戏服务器。

采用相同快照独立施放每个技能，固定武器伤害浮动的中值，模拟 32 次暴击和触发，跟踪后续伤害至最多 60 秒。技能卡按实际命中元素分组，触发反应、余震、DOT 和宠物走各自的原生路径。乘区示例是一笔实际命中，卡片总数是 32 次均值，不应把两者混为一次命中的结果。触发式减冷却与宠物绝招单列。召唤、区域或引导需要跟踪完整生效过程；没有直接伤害的增益技能必须显示为功能技能。

`test-planner-calculation.cjs` 检查全部 274 个技能／变体、57 只宠物及元素反应、CDR、增益与星级。`test-planner-engine-parity.cjs` 与未修改的游戏计算逻辑对照状态、事件、RNG、属性和实际扣血，当前 40,051 项一致。浏览器测试覆盖中英文 1280／1600／1920 桌面窗口，须截图检查卡片内部的高度、空白和数值位置，不能仅检查页面横向溢出。

Linux 官方运行时通过官方 SHA256 校验后放在 `work/deps/godot-linux-4.6.2`。部署前用 `planner-engine/check.json` 对照 Windows 与 Linux 的同一套构筑数值，成功后再切换服务。当前站点版本为 1.15.1，离线计算引擎接口版本为 1.15.0，游戏版本均为 0.53.172。维护入口为 `prepare-planner-calculation-release.cjs`、`prepare-planner-calculation-patch.cjs`、对应打包脚本和 `prepare-planner-calculation-deploy.cjs`。更新时生成新记录，避免重用旧版本脚本覆盖历史。


当前 1.16.0 配装广场、公开分享及计算修复的维护规则见 [配装广场维护](planner-gallery-maintenance-v1.16.0.md)。
