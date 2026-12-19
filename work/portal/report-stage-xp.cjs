'use strict';
const fs=require('fs'),path=require('path'),root=path.resolve(__dirname,'../..'),task='stage-xp-20261212',logs=path.join(root,'work/logs',task),read=p=>JSON.parse(fs.readFileSync(p,'utf8'));
const suites=['runtime','content','browser','packaged'].map(name=>({name,...read(path.join(logs,name+'-validation.json'))}));for(const s of suites)if(s.total<1||s.total!==s.passed||s.errors?.length||s.failures?.length)throw Error('Incomplete validation '+s.name);
const audit=read(path.join(logs,'expected-xp-audit.json')),manifestPath=path.join(root,'outputs/攻略站-v1.11.5-game0.53.172-交付清单.json'),manifest=read(manifestPath),cleanup=fs.existsSync(path.join(logs,'cleanup.json'))?read(path.join(logs,'cleanup.json')):null;
manifest.tests.packagedService=suites.find(s=>s.name==='packaged').total;manifest.coverage={difficulties:3,maps:210,zoneAliases:10,changedXPValues:suites.find(s=>s.name==='content').changedMaps};fs.writeFileSync(manifestPath,JSON.stringify(manifest,null,2)+'\n');
const report=`# 关卡概率平均经验维护

日期：2026-12-12；网站 1.11.5；游戏 0.53.172。本次只更新本地网站与部署包，没有线上发布。

## 统计口径

用户已选择“关卡基础收益：计入难度倍率”。覆盖三种难度的全部 210 个关卡，以及 10 个默认区域入口。在截图所示关卡概览的第二行新增“每趟预期平均经验”，同步替换下方原有基础经验参考。均显示同一结果，四舍至整数显示“约”；保留精确期望用于维护。

以常规非腐化地图完整清完一趟为范围。计入怪组权重、每组怪物数量、等级区间、精英波概率、普通波中至多一只怪晋升稀有的概率、首领波固定首领和随从、难度经验倍率。随机等级各整数等概率；精英和固定首领波使用地图最高等级；稀有保留其初始随机生成时的面板经验再乘 3。精英身份本身不额外乘经验。首领和小首领波不参与稀有晋升抽取。

使用游戏生成的面板经验，并按单只敌人乘难度倍率后用原游戏 round_even 取整，再计算期望；未使用“先汇总全图再乘倍率”的近似。每波随机怪组按权重平均，稀有额外经验对本组所有个体等概率选一只，按普通波概率加入；精英分支不再抽稀有。普通波期望乘非固定波数，再加固定波。

未计角色经验词条、账号经验加成、等级差惩罚、低级阶段加速、额外精英概率天赋和腐化最终波。复活后的重复击杀不增加经验。没有输入角色信息，数值不代表实际角色到账或满级后的经验存储行为。页面仅显示结果和简短统计口径，不包含本维护记录或计算过程。

## 结果

墓园 1-7：普通 ${audit.maps.find(a=>a.diff===0&&a.zone===1&&a.depth===7).mean}；黄昏 ${audit.maps.find(a=>a.diff===1&&a.zone===1&&a.depth===7).mean}，显示约 238,202；血月 ${audit.maps.find(a=>a.diff===2&&a.zone===1&&a.depth===7).mean}，显示约 320,371。188 个关卡的旧经验参考因补齐稀有概率及逐怪取整等发生调整。

既有怪物页仍保留原始面板经验，没有改成难度结算后的数值。原职业攻略、商城、状态、衍生效果、金币、其他奖励和访问统计均保持。

## 验证

| 检查 | 通过／总数 |
| --- | --- |
${suites.map(s=>'| '+s.name+' | '+s.passed+' / '+s.total+' |').join('\n')}

运行测试使用当前安装包对应的 26 个未修改恢复核心脚本；逐怪调用 _make_enemy、_make_champion 和 Defs.round_even，独立计算全部 210 图的期望并和 JavaScript 有理数计算交叉比较。另有手算 49.0625 的固定小样本，覆盖怪组权重、单次稀有、精英最高等级、固定波与逐只取整；不是重复实现逐项自证。验证不声称实际在线刷图或 Monte Carlo 实战。

浏览器检查全部 210 图及 10 个区域入口，确认上下数值一致、难度与地图点击切换、三级页面刷新、离线、1280／1600／1920 桌面排版。截图已目视查看；零脚本异常。两个 ZIP 逐成员核对 SHA256；服务包解压后实际启动，检查全部 210 个静态经验页面与既有怪物、技能、统计服务的基本功能。包内不含真实访客数据库。

## 重现与维护

- stage-xp-data.cjs：有理数概率期望计算；stage-xp-runtime.gd：原游戏函数导出及独立浮点期望。
- prepare-stage-xp-runtime.cjs → run-stage-xp-runtime.cjs：准备隔离原函数环境并核对安装包哈希。
- update-stage-xp.cjs：从本版前快照更新站点、版本、静态回退、部署说明与更新记录。
- check-stage-xp.cjs、verify-stage-xp.cjs：数据和页面检查；release-stage-xp.ps1 打包；test-packaged-stage-xp.cjs 验证实际解压包。
- 原始日志、精确分数及旧值对照在 work/logs/${task}，旧文件快照在 work/reproduction/${task}。以上均不随公开站点发布。

${cleanup?.status==='complete'?'所属测试进程已退出，已完成本任务测试目录、浏览器缓存和构建中间文件清理；保留源代码、验证记录、截图及部署包。':'等待所属测试进程退出后清理临时目录。'}
`;
const reportPath=path.join(root,'outputs/关卡概率平均经验维护-0.53.172-v1.11.5.md');fs.writeFileSync(reportPath,report);const total=suites.reduce((n,s)=>n+s.total,0);fs.writeFileSync(path.join(logs,'maintenance.json'),JSON.stringify({siteVersion:'1.11.5',gameVersion:'0.53.172',onlineDeployed:false,totalAssertions:total,tests:suites.map(s=>({name:s.name,total:s.total,passed:s.passed})),coverage:manifest.coverage,packages:manifest.packages,report:reportPath,cleanup},null,2));console.log(JSON.stringify({totalAssertions:total,report:reportPath,onlineDeployed:false}));
