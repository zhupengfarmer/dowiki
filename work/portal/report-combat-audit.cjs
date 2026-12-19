'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),logs=path.join(root,'work/logs/combat-audit-20261212'),name='攻略站-v1.11.1-game0.53.172',manifestPath=path.join(root,'outputs',name+'-交付清单.json');
const read=p=>JSON.parse(fs.readFileSync(p,'utf8'));
for(const [source,target]of [['portal-combat-validation-v1.11.1.json','combat-browser-validation.json'],['portal-encyclopedia-validation-v1.11.1.json','regression-browser-validation.json']])fs.copyFileSync(path.join(root,'work/logs',source),path.join(logs,target));
const suites=['runtime','content','baseline','statistics','combat-browser','regression-browser','packaged'].map(n=>({name:n,...read(path.join(logs,n+'-validation.json'))}));
for(const s of suites)if(s.passed!==s.total||!s.total||s.errors?.length||s.failures?.length)throw Error('Incomplete '+s.name);
const runtime=suites[0],manifest=read(manifestPath),capture=read(path.join(logs,'capture.json')),ledger=read(path.join(logs,'chapter-audit.json')).ledger;
manifest.tests.packagedService=suites.find(s=>s.name==='packaged').total;
fs.writeFileSync(manifestPath,JSON.stringify(manifest,null,2)+'\n');
const sim=fs.readFileSync(path.join(root,'outputs/recovered/core/sim.gd'),'utf8').split('\n');
const refs=['compute_stats','ability_level','ability_cost','ability_cd_total','_heal','_tick_hero','_use_potion','_cast_order','_cond_bp','_hero_hit','_react','_proc','_apply_status','_tick_status','_enemy_turn','_hero_take'].map(f=>({function:f,path:'outputs/recovered/core/sim.gd',line:sim.findIndex(l=>l.startsWith('func '+f+'(')||l.startsWith('static func '+f+'('))+1}));
fs.writeFileSync(path.join(logs,'source-functions.json'),JSON.stringify(refs,null,2));
const testsTable=suites.map(s=>'| '+s.name+' | '+s.passed+' / '+s.total+' |').join('\n');
const chapterTable=ledger.map(s=>'| '+String(s.chapter+1).padStart(2,'0')+' | '+s.title+' | '+s.verdict+' | '+(s.runtimeAssertions||'—')+' |').join('\n');
const report=`# 战斗攻略复核结论

日期：2026-12-12。游戏 0.53.172；修订后网站 1.11.1。

结论：原文的主要伤害公式、职业系数、暴击上限、元素反应倍率、异常系数、防御分层和属性上限与当前安装包相符。发现过期版本标注、术语不一致，以及控制分类、反应消耗和回复时点等说明遗漏，已修正本地网站。线上原文捕获版本为网站 ${capture.onlineSite}，与修改前本地正文一致；本次没有向线上服务器发布文件。

## 修正与补全

| 项目 | 修改后的结论 |
| --- | --- |
| 适用版本 | 正文不再残留 0.53.142，随当前游戏资料版本显示 0.53.172。 |
| 控制增伤分类 | 眩晕、冻结、踉跄计入对眩晕增伤；束缚、锁链、冰冷、恍惚计入对减速增伤。 |
| 控制时长衰减 | 眩晕、冻结、束缚、锁链走硬控制曲线；冰冷、恍惚、踉跄走柔性曲线。两套次数分开，共用 12 秒重置计时，不能按名字把两种分类混为一谈。 |
| 首领曲线 | 硬控制依次 50%、25%、免疫；柔性控制依次 65%、45%、30%，之后保持 30%。 |
| 反应消耗 | 先消耗前置状态，再算反应伤害。最后一层燃烧消失时，该次热冲击不再吃对燃烧增伤；存在保留效果时，按保留结果重新判断。热冲击本身仍先伤害、后挂易伤。 |
| 异常首次跳伤 | 新异常在下一 0.1 秒结算步首次跳伤，之后才使用各自 0.5 / 1 秒间隔。刷新不会无条件新增一跳。 |
| 药水到账 | 固定部分立即回复，持续部分第 1、2、3 秒分次回复。2.5 秒时再次喝药会覆盖上一瓶尚未到账的第三次回复。总量不能当作瞬回或高频喝药的实际到账量。 |
| 名称与上限 | 使用过载这一名称；5 星上限明确指向出战宠物，与商城伙伴分开。 |
| 计算器取整 | 防御减伤先按游戏万分比取整；其余主要分组仍用于近似收益演算，实际命中还有分步整数取整、最低伤害和技能特例。 |

## 验证结果

从当前安装包核对 26 个核心脚本及其字节码哈希；使用对应恢复脚本，在隔离的 Godot 场景中调用原函数。没有修改游戏安装目录或玩家存档。测试的是可复现机制场景，不是人工完整通关或职业最优解证明。

| 检查 | 通过 / 总数 |
| --- | --- |
${testsTable}

96 组计算器参数分别与游戏普通命中、保证暴击和平均伤害比较，覆盖不同伤害基数、攻击等级、防御、属性增伤与易伤状态；对近似公式保留合理整数取整误差。浏览器检查包括 1280、1600、1920 桌面宽度、目录与搜索、别名路由、离线阅读、六职业八阶段回归及统计服务。服务部署包实际解压启动后，检查了静态页面、当前资料、统计去重和重启持久化。

## 逐章结论

| 章 | 内容 | 结论 | 原函数断言 |
| --- | --- | --- | --- |
${chapterTable}

首尾两章属于配装方法与构筑建议，不能由单一数值测试证明任意 BD 为全局最优。召唤、宠物、装备特效等按具体伤害路径核对，未用一套通用倍率代替所有独立效果。

## 证据与复现

- 原文和线上资源捕获、逐章核对、原函数结果、浏览器记录、发布校验：work/logs/combat-audit-20261212/。
- 原文修改前快照：work/reproduction/combat-audit-20261212/。
- 原函数测试脚本：work/portal/combat-audit-test.gd；准备与运行：prepare-combat-audit.cjs、run-combat-audit.cjs。
- 源码函数行号索引：work/logs/combat-audit-20261212/source-functions.json。
- 安装包 SHA-256：${capture.installedPackageSha256}。
- REA 检查引用：${capture.reaEvidence}。目录识别本身不作为运行验证，数值结论由原函数测试支持。

本报告与计算、测试记录均位于公开网站目录之外，不随网站包发布。网站包只包含玩家可读资料与攻略结论；服务包另含统计服务。部署时替换网站文件，保留正式环境已有的统计数据库与配置。
`;
const reportPath=path.join(root,'outputs/战斗攻略复核-0.53.172-v1.11.1.md');fs.writeFileSync(reportPath,report);
const summary={siteVersion:'1.11.1',gameVersion:'0.53.172',date:'2026-12-12',onlineDeployed:false,originalOnlineVersion:capture.onlineSite,packageSourceVerified:true,chapters:ledger.length,calculatorVectors:runtime.calculatorVectors.length,tests:suites.map(s=>({name:s.name,passed:s.passed,total:s.total})),totalAssertions:suites.reduce((n,s)=>n+s.total,0),report:reportPath,packages:manifest.packages};
if(fs.existsSync(path.join(logs,'cleanup.json')))summary.cleanup=read(path.join(logs,'cleanup.json'));
fs.writeFileSync(path.join(logs,'maintenance.json'),JSON.stringify(summary,null,2)+'\n');console.log(JSON.stringify(summary));
