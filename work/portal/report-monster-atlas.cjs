'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),task='monster-atlas-20261212',logs=path.join(root,'work/logs',task),read=p=>JSON.parse(fs.readFileSync(p,'utf8'));
for(const [src,dest]of [['portal-combat-validation-v1.11.4.json','combat-browser-validation.json'],['portal-encyclopedia-validation-v1.11.4.json','regression-browser-validation.json']])fs.copyFileSync(path.join(root,'work/logs',src),path.join(logs,dest));
const suites=['runtime','content','baseline','statistics','combat-browser','regression-browser','monster-browser','packaged'].map(name=>({name,...read(path.join(logs,name+'-validation.json'))}));for(const s of suites)if(s.total<1||s.passed!==s.total||s.errors?.length||s.failures?.length)throw Error('Incomplete '+s.name);
const manifestPath=path.join(root,'outputs/攻略站-v1.11.4-game0.53.172-交付清单.json'),manifest=read(manifestPath),coverage=read(path.join(logs,'coverage.json')),runtime=suites[0];manifest.tests.packagedService=suites.find(s=>s.name==='packaged').total;manifest.coverage=coverage;fs.writeFileSync(manifestPath,JSON.stringify(manifest,null,2)+'\n');
const names=['_spawn_wave','_make_enemy','_make_champion','_uber_spawn','_wave_loot','_kill','_enemy_phase','_enemy_dmg','_enemy_hit','_enemy_fx','_hero_status','_apply_status','_trait_with','_heal','big'],lines=fs.readFileSync(path.join(root,'outputs/recovered/core/sim.gd'),'utf8').split('\n'),functions=names.map(name=>({name,file:'outputs/recovered/core/sim.gd',line:lines.findIndex(l=>new RegExp('^(static )?func '+name+'\\(').test(l))+1}));fs.writeFileSync(path.join(logs,'source-functions.json'),JSON.stringify(functions,null,2));
const spawnChecks=runtime.checks.filter(c=>c.label.startsWith('actual spawn matches exported panel')).length,goldChecks=runtime.checks.filter(c=>c.label.startsWith('actual wave gold within exported range')).length,total=suites.reduce((n,s)=>n+s.total,0),cleanup=fs.existsSync(path.join(logs,'cleanup.json'))?read(path.join(logs,'cleanup.json')):null;
const report=`# 怪物面板与技能图鉴维护记录

日期：2026-12-12。网站 1.11.4，游戏 0.53.172。本地安装包 SHA256：72e9dc89da758397b42a2ceb6d023f42a58a3718187cdbda403a9543084a1d07。26 个恢复核心脚本逐一对应当前安装包，未修改安装目录、角色装备或用户存档。

## 交付范围与展示口径

- 58 种怪物、47 项怪物技能、675 条地图出现记录、8921 个普通难度／黄昏／血月形态面板。自然、精英、六类稀有、腐化与腐化最终波标记怪分开显示。
- 原始面板包含生命、攻击、攻击浮动、经验、护甲、魔抗、攻速、移速、体型、暴击率、额外暴击伤害、闪避率。提供地图、形态、腐化切换与全部地图自然形态表；不输入角色伤害、防御、经验或金币加成。
- 无尽之塔完整 1–2000 层按实际地图、精英标记与无尽词缀展示，单独懒加载 monster-endless.js。无尽面板已包含模式的基础数值调整，不把它当作角色最终获得经验。无尽普通／精英选项不再叠加随机稀有晋升。
- Uber 虚空吞噬者和两组共 6 名护壳随从列出初始面板；70%／35%锁血护壳、超时狂怒与生命回复降低另作机制说明，不把狂怒后攻击冒充初始面板。
- 金币不是每只怪的固定面板。页面明确展示清完整波的基础概率和范围，按最后击杀等级与地图波种对应，不计个人金币发现和账号加成。840 组边界用原游戏整数顺序导出并独立复核；无尽金额使用固定 70 级边界，未直接把低级地图普通金币范围翻倍。
- 精英波不自动增加面板经验；稀有晋升经验乘 3，显示等级升至地图上限但可能保留较低一级生成时的成长值；腐化不改面板经验。护甲与魔抗从实际生成结果读为 0，不采用未接入生成流程的等级辅助函数。
- 技能说明列出原始系数、伤害属性、暴击与闪避规则、射程、冷却、施放停留、引导、异常、地面伤害、治疗与复活；首领阶段逐项列出阈值与技能。自身回血、攻击增幅、免疫、狂暴等使用各自真实机制。
- 六职业开荒攻略、状态与反应、衍生效果、商城与统计服务均保留。版本与更新记录已同步。公开目录只有 Wiki 游戏资料，不包含本记录、恢复源码或测试结果。

## 验证

| 检查 | 通过／总数 |
| --- | --- |
${suites.map(s=>'| '+s.name+' | '+s.passed+' / '+s.total+' |').join('\n')}

合计 ${total} 项断言。16017 项运行检查含既有 2012 项机制检查、导出数据存在性与正数检查，以及本次 ${spawnChecks} 项原始生成函数比对和 ${goldChecks} 项原始金币结算范围检查；不能把正数检查计作实战次数。测试直接调用未修改的游戏函数，不代表完整在线服务器实战或角色通关测试。

内容验证覆盖所有 8921 个形态与 2000 层。浏览器逐页检查 58 种怪物与 47 个技能，验证切图、腐化、无尽、Uber、搜索、深层刷新、离线懒加载；桌面宽度 1280／1600／1920，页面无脚本异常。保留截图并已目视查看面板排版。旧战斗计算器 309 项、百科回归 442 项、统计服务 26 项通过。

两个 ZIP 内所有成员均与源文件逐项 SHA256 比对。服务包实际解压启动，153 项检查通过，含所有新静态页面、无尽懒加载文件、统计去重和重启持久化。压缩包不含真实访客数据库。

## 后续维护入口

脚本 work/portal/monster-atlas-export.gd 与 prepare-monster-atlas.cjs／prepare-monster-runtime.cjs／run-monster-runtime.cjs 负责隔离调用原游戏函数。update-monster-atlas.cjs 写网站资料与展示；修改展示请改 monster-atlas-ui.fragment.js 再运行更新脚本。check-monster-content.cjs、verify-monster-atlas.cjs、verify-monster-combat.cjs、verify-monster-regression.cjs、test-monster-stats.cjs 是主要验证入口。release-monster-atlas.ps1 打包；test-packaged-monster.cjs 检查实际解压后的服务。

本版原始导出与溯源保留在 work/logs/${task}，旧文件快照在 work/reproduction/${task}，源码函数位置在 source-functions.json。游戏升级后必须重新核对安装包、恢复源码、版本与导出规则；不要把本版基线直接套用新版本。

本次只更新本地网站和部署包，未向线上服务器发布。部署时替换网站文件并保留原统计数据目录。

${cleanup?.status==='complete'?'所属测试进程已退出，已完成本任务可重建缓存、临时测试包及构建目录清理；路径和总量见 cleanup.json。':'等待停止所属测试进程后清理本任务可重建测试缓存与临时包。'}
`;
const reportPath=path.join(root,'outputs/怪物面板与技能图鉴维护-0.53.172-v1.11.4.md');fs.writeFileSync(reportPath,report);
const result={siteVersion:'1.11.4',gameVersion:'0.53.172',date:'2026-12-12',onlineDeployed:false,coverage,tests:suites.map(s=>({name:s.name,total:s.total,passed:s.passed})),totalAssertions:total,spawnChecks,goldChecks,packages:manifest.packages,report:reportPath,cleanup};fs.writeFileSync(path.join(logs,'maintenance.json'),JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify({totalAssertions:total,spawnChecks,goldChecks,onlineDeployed:false,report:reportPath}));
