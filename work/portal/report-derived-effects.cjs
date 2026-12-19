'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),task='derived-effects-20261212',logs=path.join(root,'work/logs',task),read=p=>JSON.parse(fs.readFileSync(p,'utf8'));
for(const [src,dest]of [['portal-combat-validation-v1.11.3.json','combat-browser-validation.json'],['portal-encyclopedia-validation-v1.11.3.json','regression-browser-validation.json']])fs.copyFileSync(path.join(root,'work/logs',src),path.join(logs,dest));
const suites=['runtime','content','baseline','statistics','combat-browser','regression-browser','effect-browser','packaged'].map(name=>({name,...read(path.join(logs,name+'-validation.json'))}));
for(const s of suites)if(s.total<1||s.passed!==s.total||s.errors?.length||s.failures?.length)throw Error('Incomplete '+s.name);
const manifestPath=path.join(root,'outputs/攻略站-v1.11.3-game0.53.172-交付清单.json'),manifest=read(manifestPath),coverage=read(path.join(logs,'coverage.json'));
manifest.tests.packagedService=suites.find(s=>s.name==='packaged').total;manifest.coverage=coverage;fs.writeFileSync(manifestPath,JSON.stringify(manifest,null,2)+'\n');
const names=['big','_spawn_wave','_make_champion','_make_enemy','_uber_spawn','_cond_bp','cur_dodge','_hero_hit','_enemy_hit','_tick_status','_tick_ezones','_proc','_proc_flat','_aftershock','_apply_status','_unbuff'];
const lines=fs.readFileSync(path.join(root,'outputs/recovered/core/sim.gd'),'utf8').split('\n'),functions=names.map(name=>({name,file:'outputs/recovered/core/sim.gd',line:lines.findIndex(l=>new RegExp('^(static )?func '+name+'\\(').test(l))+1}));fs.writeFileSync(path.join(logs,'source-functions.json'),JSON.stringify(functions,null,2));
const total=suites.reduce((n,s)=>n+s.total,0),reportPath=path.join(root,'outputs/衍生效果与怪物判定维护-0.53.172-v1.11.3.md');
const report=`# 衍生效果、精英伤与闪避维护记录

日期：2026-12-12。网站 1.11.3，游戏 0.53.172。使用已核对当前安装包哈希的 26 个恢复核心脚本，未修改游戏脚本、安装包、角色装备或存档。

## 已交付

- 新增 212 个独立衍生效果页及分类，1399 条关系边，332 个原词条页增加后续入口；保留原有六职业攻略、统计、商城与其他词条。搜索优先精确匹配“余震”，追加打击“余震连连”独立收录。
- 余震：震颤由不足 6 层到 6 层时触发 150% 武器物理独立追伤。命中原目标和附近存活目标，向其他存活目标施加 1 层震颤；自己保留 6 层，满层刷新不再触发。伤害先于传播，原目标爆发已获得 6 层的 24% 物理承伤增幅。适用通用／物理、全伤害、平均暴击、有效条件、承伤与防御；范围行为不使其获得范围增伤，也不继承原技能类别、专属伤害、辅助或宝石倍率。
- 丧钟 3 层爆鸣、四类护盾结束爆炸、独立追伤、荆棘脉冲、异常引爆、追加打击与触发施放分别说明加成。连锁图标明每步前提、传播存活与距离要求，回到同状态须重新满足条件。
- 精英伤的 big 判定为 big 或 boss 或 elite 或 mini。稀有生成设置 big；精英／小首领／首领波的每个成员均设置 big；Uber 首领及小怪均设置 big。普通怪仅受腐化或无尽词缀强化不自动满足。条件增伤同组相加；普通荆棘和巨像独立触发不读取该条件。
- 玩家闪避基础 5%，刺客职业额外 15%；常驻先截断，再叠临时与条件闪避，实际仍截断在 0～45%。直接伤害按防守方概率抽取，无命中数值对抗或等级差修正；先闪避后暴击。直接物理与法术都检查，持续伤害／地面伤害不检查。成功闪避保留护盾并阻止普通受击荆棘，触发闪避事件。
- 怪物基础闪避：要塞女妖 30%，虚空蝙蝠 20%，洞穴蝙蝠／风暴蜥蜴／风暴哥布林各 15%，雷霆猎犬 10%，雷霆泰坦 5%，其余为 0。所有怪物详情页增加基础值，精英／稀有／等级／难度不额外提升此基础。玩家技能正系数命中逐段检查，必暴仍可被闪避；余震、普通荆棘、已挂上的持续伤害绕过此项。

## 验证结果

| 检查 | 通过 / 总数 |
| --- | --- |
${suites.map(s=>'| '+s.name+' | '+s.passed+' / '+s.total+' |').join('\n')}

共 ${total} 项断言，其中 2012 项直接调用原游戏函数，其余包括数据、关联、桌面页面和部署服务检查，不将静态断言数量视为实战样本数。保留 96 个计算器向量。桌面宽度 1280 / 1600 / 1920；逐页浏览全部 212 个效果页，检查展开、链路、搜索、刷新、离线及图片。服务部署包实际解压、启动、检验统计去重与重启持久化；两包每个压缩成员逐项比对源文件 SHA256。

脚本与记录位于 work/portal 和 work/logs/${task}；原文件快照位于 work/reproduction/${task}。函数位置见 source-functions.json，安装包与恢复脚本哈希见 source-provenance.json。没有将假想装备模拟表述为实战 DPS 或通关证明。

## 发布与清理

本地网站与两个部署包已完成，本次未向线上服务器发布。公开包不含研究、计算、验证记录或真实访客数据库；正式部署保留原统计数据目录。

${fs.existsSync(path.join(logs,'cleanup.json'))?'清理已完成，具体路径、文件数和字节数见同目录 cleanup.json。':'待停止所属测试进程后清理本任务可重建缓存、隔离测试文件和构建目录。'}
`;
fs.writeFileSync(reportPath,report);
const summary={siteVersion:'1.11.3',gameVersion:'0.53.172',date:'2026-12-12',onlineDeployed:false,coverage,tests:suites.map(s=>({name:s.name,total:s.total,passed:s.passed})),totalAssertions:total,packages:manifest.packages,report:reportPath};if(fs.existsSync(path.join(logs,'cleanup.json')))summary.cleanup=read(path.join(logs,'cleanup.json'));fs.writeFileSync(path.join(logs,'maintenance.json'),JSON.stringify(summary,null,2)+'\n');console.log(JSON.stringify({totalAssertions:total,report:reportPath,onlineDeployed:false}));
