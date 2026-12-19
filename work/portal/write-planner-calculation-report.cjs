'use strict';
const fs=require('fs'),path=require('path'),root=path.resolve(__dirname,'../..'),logs=path.join(root,'work/logs/planner');
const read=f=>JSON.parse(fs.readFileSync(f,'utf8').replace(/^\uFEFF/,'')),manifest=read(path.join(root,'outputs/攻略站-v1.15.1-交付清单.json')),game=read(path.join(logs,'calculation-tests.json')),parity=read(path.join(logs,'engine-parity.json')),browser=read(path.join(logs,'calculation-browser-tests.json')),api=read(path.join(logs,'calculation-api-tests.json'));
if(!game.pass||!parity.pass||!browser.pass||!api.pass||browser.base!=='https://dungekon.baizhigame.cn')throw Error('Acceptance incomplete');
const report=`# 配装技能伤害、元素与冷却计算验收

日期：2026-12-13（用户当地日期）。网站 1.15.1，计算接口 1.15.0，游戏 0.53.172。

已部署到 https://dungekon.baizhigame.cn/planner/ 与英文 /en/planner/。线上服务使用 /opt/dungekon-wiki/releases/v1.15.1，独立离线子进程计算，无游戏账号、存档读取或游戏网络请求。排队监控保持停用。

## 交付内容

- 274 个技能及变体采用实际伤害元素；命中、DOT、触发、反应、余震和召唤等按各自原生计算路径处理。
- 装备、强化、宝石、纹章、主副星盘、特殊节点、升华、辅助、护符、宠物及技能石参与计算。
- 技能卡显示最终冷却、主目标与聚集目标伤害、各元素伤害和可展开的数值乘区。触发式减冷却单列。
- 57 只宠物使用游戏图标，列出每条绝招的触发条件、几率、星级、内置冷却和单次成功触发伤害。
- 目标类型、数量、距离、护甲、魔抗、生命、资源、初始状态和当前构筑可用增益可调整。设置保存在配装代码中，旧 DK1 代码兼容。
- 中英文共用计算逻辑，更新记录包含 1.15.0 功能发布与 1.15.1 总览空白修正。

## 验证结果

- 配装原有规则：643 项通过；原有交互与布局回归亦通过。
- 新计算检查：${game.checks} 项通过，覆盖全部 ${game.skills} 个技能／变体和 ${game.pets} 只宠物。
- 与未修改游戏逻辑对照：${parity.cases} 项通过，比较状态、事件、RNG、属性，并核对记录伤害之和与实际扣血；差异 ${parity.mismatches.length}。
- Linux 上线前对照：同一套含冰霜变体、初始燃烧、泰坦增益、强化、宝石与 5 星宠物的构筑，技能伤害、元素、冷却、宠物及属性与 Windows 完全一致。
- 线上 API：${api.checks} 项通过，包括请求校验、体积限制、统计响应与私有文件隔离。
- 线上浏览器：${browser.checks} 项通过，${browser.layouts.length} 个布局；中文／英文 × 1280／1600／1920 × 技能／总览／宠物。验证元素变体、热冲击、自身增益、资源图标、无横向溢出、卡片内部高度、失败时清除过期结果及重试恢复。
- 全站静态与翻译检查：7,056 页、3,528 个英文页面，64,262 条资源链接，297,355 个中英文数值／布尔值对照；无发现的问题。此项为全站数据／链接检查，不冒充本轮逐页截图验收。
- 部署前后访问统计保持：独立 IP 2046 → 2046；访问次数 42190 → 42191。正常访问继续累计，数据库与密钥保留。

## 计算口径

每个技能从相同快照独立施放，固定武器伤害浮动的中值，按 32 次模拟取均值；后续效果最多追踪 60 秒。乘区示例是一笔实际命中的结算，不与施放均值混同。宠物按成功触发一次列出条件与数值。此结果不表示整套技能轮转的实战 DPS；击杀、受击触发和长期增益覆盖需要实战上下文。空武器按徒手，配置装备按角色等级生成基础值，档内取值可调整。

## 部署包

- 文件：${manifest.file}
- 大小：${manifest.bytes} 字节
- SHA256：${manifest.sha256}
- 游戏离线逻辑与 Godot 运行时在 public 之外；公共静态站不包含计算源代码、分析资料或验证报告。
- 原始验证记录与截图：work/logs/planner/。维护说明：work/portal/planner-maintenance.md。
`;
fs.writeFileSync(path.join(root,'outputs/配装计算-v1.15.1-验收报告.md'),report);
console.log({report:'outputs/配装计算-v1.15.1-验收报告.md',site:manifest.siteVersion,browserChecks:browser.checks});
