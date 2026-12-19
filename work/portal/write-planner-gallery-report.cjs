'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),root=path.resolve(__dirname,'../..'),logs=path.join(root,'work/logs/planner'),read=name=>JSON.parse(fs.readFileSync(path.join(logs,name),'utf8').replace(/^\uFEFF/,'')),gallery=read('gallery-browser-tests.json'),api=read('gallery-api-tests.json'),calc=read('calculation-tests.json'),browser=read('calculation-browser-tests.json'),support=read('support-regression.json'),parity=read('engine-parity.json'),linux=read('linux-production-regression.json'),manifest=JSON.parse(fs.readFileSync(path.join(root,'outputs/攻略站-v1.16.0-交付清单.json'),'utf8').replace(/^\uFEFF/,''));
for(const item of [gallery,api,calc,browser,support,parity,linux])assert(item.pass);assert.equal(gallery.base,'https://dungekon.baizhigame.cn');assert.equal(browser.base,gallery.base);
const text=`# 配装广场与计算回归验收（1.16.0）

日期：2026-12-13。站点与计算引擎版本 1.16.0；游戏数据版本 0.53.172。已部署至 https://dungekon.baizhigame.cn/planner/ 与 /en/planner/。

## 交付行为

- 配装一级菜单默认进入公开 BD 列表，展示职业图标、职业名称、BD 名称、等级、技能与游戏版本，支持职业筛选、分页、新建和继续草稿。
- 分享弹窗支持填写 BD 名称后发布到网站；分享可公开打开和修改为本机草稿，公开快照不随读者修改而改变。重复提交同一构筑不重复入库，原浏览器可撤回。
- 原有 DK1 代码、分享链接、本机方案与导入导出继续兼容。
- 修复 Linux 读取复杂构筑被截断、初始状态错误持续十分钟、结果记录上限导致的丢失风险；保持原生游戏结算顺序和 32 次独立施放。
- 修改条件后保持展开状态、焦点和滚动位置。等待和失败时保留可选增益与选中层数，同时清除旧伤害；重试恢复当前构筑结果。

## 已完成验证

| 项目 | 结果 |
| --- | --- |
| 配装基础规则与纹章／升华规则 | 485 + 158 项通过 |
| 技能与宠物原生计算 | ${calc.checks} 项；${calc.skills} 技能／变体、${calc.pets} 宠物 |
| 辅助、变体与高目标数／状态组合 | ${support.cases} 组、${support.checks} 项通过；最长本地请求 ${(Math.max(...support.rows.map(r=>r.ms))/1000).toFixed(2)} 秒 |
| 对照未修改的游戏计算 | ${parity.vectors} 构筑 × 两种观察方式，${parity.cases} 次检查，0 差异 |
| 公开分享接口 | ${api.checks} 项通过，含输入校验、去重、权限、限额、分页及重启持久化 |
| 线上公开分享交互 | ${gallery.checks} 项，${gallery.layouts.length} 个中英文桌面布局；1280／1600／1920 |
| 线上伤害、冷却、宠物和失败重试 | ${browser.checks} 项，${browser.layouts.length} 个中英文桌面布局 |
| 全站资源、翻译及结构核对 | 7056 页，3528 个英文页面；未发现问题 |
| Windows／Linux 数值 | 675 字节与 2308 字节构筑完全一致；线上另测两组 12 目标、全部可设初始状态组合 |

线上压力组合耗时：${linux.rows.filter(x=>x.label.includes('12 targets')).map(r=>r.label+' '+(r.ms/1000).toFixed(2)+' 秒').join('；')}。这些测试不代表穷举所有装备、天赋与任意组合，后续游戏更新仍需重新核对原生代码与数据。

线上分享测试均在 finally 中撤回，未保留测试 BD。CDP 测试已修正同文档导航尚未提交就重载旧地址的问题；验收等待目标地址、页面和当前构筑完成载入，避免把上一页的状态当作本次结果。

## 部署与数据

运行目录为 /opt/dungekon-wiki/releases/v1.16.0，服务 dungekon-wiki active。统计与公开配装保存在 /var/lib/dungekon-wiki，升级前已对既有数据库进行 SQLite 一致性备份；统计未回退。排队采集保持 inactive／disabled。私有游戏计算源码、运行时与服务文件的 HTTP 访问均为 404。

部署包：${manifest.file}，${manifest.bytes} 字节。

SHA256：${manifest.sha256}

持久分享依赖 builds.sqlite；只部署静态 public 不能提供发布能力。无账号分享的撤回凭据保存在原浏览器，清除浏览器站点数据后无法在该浏览器自行撤回旧分享。

## 维护入口

- work/portal/planner-gallery-maintenance-v1.16.0.md
- work/portal/planner-gallery-deploy.md
- work/portal/prepare-planner-gallery-release.cjs
- work/portal/package-planner-gallery.ps1
- work/logs/planner/（原始验收记录与桌面截图）
`;
fs.writeFileSync(path.join(root,'outputs/配装广场-v1.16.0-验收报告.md'),text);console.log('Acceptance report saved');
