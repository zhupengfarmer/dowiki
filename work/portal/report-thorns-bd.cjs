'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),logs=path.join(root,'work/logs/thorns-bd-20261212'),read=p=>JSON.parse(fs.readFileSync(p,'utf8'));
for(const [src,dest]of [['portal-combat-validation-v1.11.2.json','combat-browser-validation.json'],['portal-encyclopedia-validation-v1.11.2.json','regression-browser-validation.json']])fs.copyFileSync(path.join(root,'work/logs',src),path.join(logs,dest));
const suites=['runtime','content','baseline','statistics','combat-browser','regression-browser','entry-browser','packaged'].map(name=>({name,...read(path.join(logs,name+'-validation.json'))}));
for(const s of suites)if(s.passed!==s.total||s.total<1||s.failures?.length||s.errors?.length)throw Error('Incomplete '+s.name);
const manifestPath=path.join(root,'outputs/攻略站-v1.11.2-game0.53.172-交付清单.json'),manifest=read(manifestPath);manifest.tests.packagedService=suites.find(s=>s.name==='packaged').total;
fs.writeFileSync(manifestPath,JSON.stringify(manifest,null,2)+'\n');
const refs=['compute_stats','cur_thorns','_enemy_hit','_enemy_take','_rdo','_tick_hero','_cond_bp','_proc_flat'].map(name=>({name,line:fs.readFileSync(path.join(root,'outputs/recovered/core/sim.gd'),'utf8').split('\n').findIndex(l=>l.startsWith('func '+name+'('))+1}));
fs.writeFileSync(path.join(logs,'source-functions.json'),JSON.stringify(refs,null,2));
const report=`# 荆棘与条件增伤网站维护记录

日期：2026-12-12。网站 1.11.2；游戏 0.53.172。本次先完成网站维护，当前角色 BD 强度评估按用户要求暂停。

## 修改结果

- 直接命中计算器拆为健康、受伤、远距、精英／首领、易伤、流血、中毒、燃烧、静电、硬控、减速和其他已满足条件 12 个独立输入。按目标生命、距离和状态自动合计，保留默认 5,678.4 平均伤害。
- 血量严格大于 80% 才健康、小于 30% 才受伤；严格超过 6 米才远距。易伤条件词条和真正易伤状态的 ×1.30 分开。
- 普通荆棘为固定当前荆棘值的物理反伤；常驻荆棘、通用与物理增伤同组。临时荆棘另乘。目标条件与技能标签增伤不作用于普通反伤；目标实际易伤与防御仍生效。
- 明确万针只让普通受击反伤随机暴击，70% 上限；主动周期荆棘不因此暴击。闪避、免疫不反伤，护盾全额吸收仍可反伤，非直接伤害不触发普通反伤。
- 巨像为生命基数的独立物理脉冲，读取正常属性增伤、全伤害增幅与平均暴击；不读取条件增伤和范围等技能增伤。
- 更新荆棘、万针、荆棘领、刃片腿甲四个详情页及静态兜底内容。维护更新记录、站点版本、部署说明和两个发布包。

## 验证

| 检查 | 通过 / 总数 |
| --- | --- |
${suites.map(s=>'| '+s.name+' | '+s.passed+' / '+s.total+' |').join('\n')}

机制检查直接调用当前安装包对应的 26 个未改动恢复核心脚本，使用隔离 Godot 数据目录。新增 300 项检查覆盖反伤、条件增伤、真实易伤、护甲、临时增幅、护盾、闪避、暴击上限序列、周期荆棘、溅射和巨像。保留 96 组游戏原函数与页面计算器参数对比。桌面检查覆盖 1280、1600、1920 宽度；包含离线、搜索、更新记录、四个详情页和统计服务。部署包已实际解压、启动并验证统计去重及持久化。

未将角色面板估计值当作实战 DPS，没有宣称完成角色整套 BD 模拟、实战通关或全局最优证明。未修改用户装备、技能、星盘、存档及游戏安装文件。用户游戏当前处于重新连接状态，未据此测量击杀时间。

## 交付状态

本地站点与静态／服务部署包完成；本次没有向线上服务器发布。公开站点包没有研究、计算或测试记录，不包含真实统计数据库。部署应保留正式环境统计数据目录。

证据、截图、校验和清理记录位于 work/logs/thorns-bd-20261212；修改前快照位于 work/reproduction/thorns-bd-20261212。复现脚本位于 work/portal，入口为 build-thorns-tests.cjs、prepare-thorns-runtime.cjs、run-thorns-runtime.cjs、update-thorns-bd.cjs、update-thorns-entries.cjs、check-thorns-content.cjs 与 verify-thorns-*.cjs。
`;
const reportPath=path.join(root,'outputs/荆棘与条件增伤维护-0.53.172-v1.11.2.md');fs.writeFileSync(reportPath,report);
const summary={siteVersion:'1.11.2',gameVersion:'0.53.172',date:'2026-12-12',onlineDeployed:false,currentBuildAnalysis:'deferred per user request',report:reportPath,tests:suites.map(s=>({name:s.name,total:s.total,passed:s.passed})),totalAssertions:suites.reduce((n,s)=>n+s.total,0),packages:manifest.packages};
if(fs.existsSync(path.join(logs,'cleanup.json')))summary.cleanup=read(path.join(logs,'cleanup.json'));
fs.writeFileSync(path.join(logs,'maintenance.json'),JSON.stringify(summary,null,2)+'\n');console.log(JSON.stringify({totalAssertions:summary.totalAssertions,report:summary.report,onlineDeployed:false}));
