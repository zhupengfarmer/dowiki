"use strict";
const fs=require("fs"),assert=require("assert");
const A=require("../outputs/武僧开荒-机制核对.json"),S=require("../outputs/武僧测试汇总.json");
const read=m=>JSON.parse(fs.readFileSync("outputs/武僧测试-"+m+".json","utf8"));
const modes=["checkpoint","extended","early_mace","refined70"],D=Object.fromEntries(modes.map(m=>[m,read(m)]));
const n=x=>x==null?"—":Number(x).toLocaleString("en-US",{maximumFractionDigits:2});
const med=a=>{a=a.slice().sort((a,b)=>a-b);return a.length?(a[Math.floor((a.length-1)/2)]+a[Math.floor(a.length/2)])/2:null;};
const table=(head,rows)=>"| "+head.join(" | ")+" |\n| "+head.map(()=>"---").join(" | ")+" |\n"+rows.map(r=>"| "+r.map(x=>String(x??"—").replaceAll("|","／")).join(" | ")+" |").join("\n");
const names={checkpoint:"初版基础对照",extended:"附加主盘／特技／空强技",early_mace:"早期与合成钉锤",refined70:"70级修订重测"};
const route=r=>({fist:"石拳路线",rising:"16级升龙路线",hurl:"26级投石路线"})[r];
const sk=id=>id?(A.skills[id]?.name||id):"空强技";
const asc=id=>({stonefist:"石拳",earthshaker:"撼地者",stoneguard:"石卫"})[id];
const main=id=>id==="huntress"?"女猎手":"泰坦";
const key=r=>JSON.stringify([r.basic,r.strong,r.asc,r.main||"titan",r.specials||["mk_skin",r.level>=20?"mk_charge":""]]);
const blocks=[];
blocks.push("# 测试结果、失败记录与验证\n\n日期：2026-12-10；本地版本：0.53.142。\n\n结论适用于本次恢复客户端核心的离线测试：先石拳／石灵，26级后培养投石，55级后重测强技占用，后段比较女猎手石拳和泰坦石卫。**没有完成自刷1—70或血月全通，也没有使用线上排行榜数据。**");
blocks.push("## 实际完成了什么\n\n"+table(["批次","场数","通过","死亡","超时","测试错误"],modes.map(m=>{const a=D[m].checkpoints;return[names[m],a.length,a.filter(r=>r.status==="cleared").length,a.filter(r=>r.status==="dead").length,a.filter(r=>r.status==="timeout").length,D[m].errors.length];}))+"\n\n共1,554场固定条件战斗，包含同条件重复与267场加点修订重测；不是1,554个独立装备种子。另有9次盲推进与3次控等级自刷。零测试错误表示指令／核验通过，死亡仍是BD实验结果。");
blocks.push("## 固定装备实验怎么做\n\n1. 用恢复出的26份核心GDScript，在官方Godot 4.6.2中执行；核心文件与恢复目录逐一SHA256比对。只给未调用的交易界面文字依赖添加编译桩。\n2. 10／20／30／40／50／60／70级检查点，对应普通1-7／2-7／3-7／5-7／7-4／8-7／10-7。每等级每种子生成100件真实规则的当级稀有装备，固定评分选装，各BD共享该装备快照。\n3. 三个独立种子1103、2707、4109。初始生命补满；药水设当级可用档，自动药阈值65%；提供地图钥匙；用负XP阻止检查点升级。\n4. 主要技能石统一GL1—7，随十级检查点递增；不抹掉战斗中的正常技能石经验。无传奇纹章、神话、Primal、宠物、护符、辅助、药剂和强化。没有为每套BD单独挑最优词条。\n5. 核心按100ms一tick执行，整图时间含移动、等待、资源不足和Boss机制；死亡即停，单局30模拟分钟超时。墙钟加速不等于真人游戏时长。\n6. 基础矩阵比较可用基本技×可用强技×三升华，泰坦、肤／冲锋为基准；附加实验加入女猎手、哨兵／形态、回响和空强技。17个基础技能并未每种组合穷举，元素变体也未做全强度矩阵。\n\n原始选装分数同时使用面板DPS、生命、常驻减伤、护甲和魔抗；选装阶段仍用初始石拳槽，未按投石／升龙／地裂逐套重新评分。它会错过某些技能特化与恢复价值。早期100件稀有候选优于许多自拾开局，因此不能把对照秒数当你的保证。");
blocks.push("## 表格口径与可复现边界\n\n- 成功耗时只对成功场求中位；两个成功值取中间两值平均。必须同时看3次里过几次，不能用1／3的一次快图压过3／3。\n- 最低血是tick末采样，自动药可在本次受击处理内先回血，所以不代表受击瞬间最低血。\n- 最大记录伤害是减伤／盾后的事件值：基础矩阵只收eatk，附加矩阵及早期实验也收hdot；不保证涵盖所有环境伤害，不称绝对最大瞬时损血。多段技能可在短时间打多次。\n- 药水次数可超过基础瓶数，装备次数与怪物掉药参与；重进图才补满，长图内不是无限药。\n- Boss波时间从Boss／小Boss波生成算到整图结束，含随从；不是纯Boss木桩DPS。原始damage字段合计skill事件命中，含过量伤害，不能当精确有效DPS或所有伤害的完整账本。\n- 同等级同种子装备相同，但换BD会改变命中、控制、暴击等随机调用顺序，不是每个随机事件逐项配对。三种子只能支持试配方向，不能证明统计显著名次。\n- 不同等级候选池分别生成，70级装备并非60级角色继承；比如本轮女猎手70级HP中位低于60级，不能推成升级扣血。\n- 哈希比对证明测试副本与恢复文件一致，不证明反编译、服务器动态配置与线上实际完全一致。未加载原UI、联网服务或原角色存档。");
blocks.push("## 各阶段的统一检查点\n\n下表特意采用一条可衔接的投石主线，60级另列空强技。早期泰坦，30起女猎手；这包含主盘与特技变化，不能把所有差异都归给基本技。详细同等级控制见七部与[完整配置表](09-完整对照表.md)。\n\n"+table(["级／普通地图","主盘／升华","基本＋强技","特技一／二","成功","整图中位秒","成功范围秒","Boss波秒","HP中位／B"],[10,20,30,40,50,60,70].flatMap(l=>{const a=S.rows.filter(r=>r.level===l&&r.asc==="stonefist"&&r.main===(l<=20?"titan":"huntress")&&r.basic===(l<=20?"mk_fist":"mk_hurl")&&r.strong==="mk_spirits").slice(0,1);if(l===60)a.push(S.rows.find(r=>r.level===60&&r.main==="huntress"&&r.asc==="stonefist"&&r.basic==="mk_hurl"&&r.strong===""));return a.map(r=>{const loc=[[1,7],[2,7],[3,7],[5,7],[7,4],[8,7],[10,7]][l/10-1];return[l+"／"+loc.join("-"),main(r.main)+"／"+asc(r.asc),sk(r.basic)+"＋"+sk(r.strong),r.specials.filter(Boolean).map(sk).join("／"),r.cleared+"／"+r.n,n(r.seconds),n(r.minSeconds)+"—"+n(r.maxSeconds),n(r.bossSeconds),n(r.hp)+"／"+n(r.hit)];});}))+"\n\n这些是单张检查图的时间，不是这一整个十级阶段的时长。每部另外给普通怪、Boss及随从场内血量、基础伤害，并解释机制和防御方向。");
blocks.push("## 12次自刷的失败也保留\n\n盲推进从真实初始人物开始，使用自然掉落、真实技能石经验；18级切地裂，追求开图，不限制下一图怪级。只有简单选装、药水升级与营火，未主动打造。三种子×三路线全部触发120死停止。26级前石拳与投石路线部分完全相同，不能视作全程独立试验。\n\n控级修订：下一图最高怪级≤角色＋1，保留石灵，30哨兵，每十级每件最多6次补缺词，累计5死后下一次升级改石卫。不会完整利用纹章、护符、宠物、辅助、药剂、强化和精细重铸；还会拆掉部分当时穿不上的好候选，是较差的背包策略。\n\n"+table(["策略","种子","路线","停止级","模拟小时","死亡","最远首次清图"],S.campaigns.map(c=>[c.mode==="guided"?"控级修订":"盲推进",c.seed,route(c.route),c.level,n(c.seconds/3600),c.deaths,c.furthest?c.furthest.zone+"-"+c.furthest.depth:"—"]))+"\n\n因此，本攻略不能宣称“完整开荒几遍并全通”。得到的可靠教训是：无脑自动越级、放弃旧高GL石灵、武器长期落后和背包误拆，会压倒技能纸面优势；控制装备实验用于拆开这些变量。");
blocks.push("## 自刷1—30级的真实计时与石头成长\n\n以下仅控级seed1103，每路线一次；计时是核心模拟时间，包含该策略的重复刷图与死亡。\n\n"+table(["路线","10级小时／死","20级小时／死","30级小时／死","30级B","30级基本GL／石灵GL"],S.campaigns.filter(c=>c.mode==="guided").map(c=>{const at=l=>c.checkpoints.find(x=>x.level===l);const p=at(30);return[route(c.route),... [10,20,30].map(l=>n(at(l).seconds/3600)+"／"+at(l).deaths),p.hit,p.stoneLevels[0]+"／"+p.stoneLevels[1]];}))+"\n\n30级投石固定同装46秒领先，控级自刷却18.40小时到30、10死；升龙16.87小时到30、0死。不能据这一次说升龙全程最优，原因还包含新投石GL低、不同掉落和战斗路径。20级真实石灵GL13，固定测试只有GL2；有效技能等级约6与1，显然不能混用。");
const old70=new Map(),new70=new Map();
for(const mode of ["checkpoint","extended"])for(const r of D[mode].checkpoints.filter(r=>r.level===70)){const k=key(r);if(!old70.has(k))old70.set(k,[]);if(!old70.get(k).some(x=>x.seed===r.seed))old70.get(k).push(r);}
for(const r of D.refined70.checkpoints){const k=key(r);if(!new70.has(k))new70.set(k,[]);new70.get(k).push(r);}
const compareKeys=[
 ["mk_hurl","mk_spirits","stonefist","huntress",["mk_skin","mk_titan"]],
 ["mk_hurl","mk_shatter","stonefist","titan",["mk_skin","mk_charge"]],
 ["mk_hurl","mk_fissure","stonefist","titan",["mk_skin","mk_charge"]],
 ["mk_hurl","mk_pillar","stoneguard","titan",["mk_skin","mk_charge"]],
 ["mk_hurl","mk_spirits","stoneguard","titan",["mk_skin","mk_charge"]],
 ["mk_rising","mk_spirits","stonefist","titan",["mk_skin","mk_charge"]],
 ["mk_rising","mk_spirits","stoneguard","titan",["mk_skin","mk_charge"]],
 ["mk_rising","mk_spirits","stonefist","huntress",["mk_skin","mk_titan"]]
];
const score=a=>{const ok=a.filter(r=>r.status==="cleared");return ok.length+"／"+a.length+"；"+n(med(ok.map(r=>r.seconds)))+"秒";};
blocks.push("## 70级第二轮：纠正不能服务投石的近战节点\n\n初版61—70主宰末四点包含近战增伤。投石是投射物，因此把67—69改石肤、70改壁垒；61—66仍先高级石肤／耐受／断层破坏者。两主盘都重新做逐级合法性验证，并重跑全部受影响89配置×3种子=267场。旧文件保留，攻略70级正文和总表只用重测；旧结果不与重测合成6样本。\n\n"+table(["主盘／升华／基本＋强技／特技","初版成功；成功中位","修订后成功；成功中位"],compareKeys.map(c=>{const k=JSON.stringify(c);assert(old70.has(k)&&new70.has(k));return[main(c[3])+"／"+asc(c[2])+"／"+sk(c[0])+"＋"+sk(c[1])+"／"+c[4].map(sk).join("／"),score(old70.get(k)),score(new70.get(k))];}))+"\n\n改防御不保证每种子时间或结果单调改善：战斗时间线与随机数调用也会改变。选择是让节点确实服务主线，并据最终配置重新判断，不是宣称这十点已全局最优。升龙配石卫本轮3／3，说明不能把石拳升华升龙的失败泛化成升龙本身不可玩。");
blocks.push("## 钉锤与早期测试的特殊条件\n\n1级用初始武器；5级用100件当级稀有候选。20／40／70级钟摆测试将原拳套的weapon type改成mace，保留全部数值，只隔离兼容性，是**合成反事实武器**，不是实际掉落、可保证获得的同数值钉锤。钟摆20与40均3／3，70为1／3；本轮不支持开荒专门找钉锤转钟摆。70该反事实使用旧加点，未与新70排名混合。\n\n早期实测过图范围见[21场原始记录](../武僧测试-early_mace.json)。该批没有收集damage事件账本；不要按空字典解释为造成零伤害。");
const v=read("validate");
blocks.push("## 机制核验与交付检查\n\n"+table(["项目","核验范围","结果"],[
 ["普通点／副盘／特殊／升华",v.validation.length+"项：2主盘×3升华×70级","无指令错误，每级普通点用满"],
 ["技能等级／槽型／武器",v.skill_validation.length+"项：50基础及元素变体×70级×拳套／钉锤","全部ok；可插槽与武器生效分别检查"],
 ["怪物生命与基础伤害",v.mob_validation.length+"个条目，覆盖210张普通／第二难度／血月图","与旧提取表上限等级值全一致"],
 ["技能石经验","135次非复活击杀经验调用","初始基本技GL1升GL2"],
 ["药水金币／草药","5级，0金币，6血根","升级成功；金币仍0，血根扣完"],
 ["战斗实现完整性","26份恢复核心与测试副本SHA256","逐文件核对，详见交付验证JSON"],
 ["文档与数据","7阶段／140逐点记录／本地链接／汇总值","详见最终交付验证JSON"]
])+"\n\n怪物复算与门槛检查并不证明所有技能组合的强度，也不证明所有Boss技能阶段都实际触发。打得快时Boss可能来不及施放部分技能；血月仅核对静态生成数值，没有战斗全通验证。\n\n[最终交付验证记录](../武僧攻略验证结果.json)");
blocks.push("## 复现与证据\n\n脚本保留在工作区，临时工程与运行缓存完成后清理；便携引擎作为可复用依赖保留。PowerShell从工作区运行：\n\n~~~powershell\nSet-Location 'E:\\codex\\workspace\\地下城'\n& './work/run-monk-tests.ps1' -Mode validate\n# 以下会重新生成或覆盖对应原始结果：\n& './work/run-monk-tests.ps1' -Mode refined70\n& 'D:\\nodejs\\node.exe' './work/summarize-monk-tests.cjs'\n& 'D:\\nodejs\\node.exe' './work/generate-monk-guide.cjs'\n& 'D:\\nodejs\\node.exe' './work/generate-monk-report.cjs'\n& 'D:\\nodejs\\node.exe' './work/validate-monk-guide.cjs'\n~~~\n\n运行器会在缺少缓存时导入隔离工程，临时目录与用户数据均定向当前E盘工作区。重建后记得再次清理测试工程与缓存。\n\n- [测试控制脚本](../../work/monk-tests.gd) · [运行器](../../work/run-monk-tests.ps1) · [工程重建脚本](../../work/setup-monk-runtime.ps1)\n- [当前加点计划](../../work/monk-plans.json) · [初版计划留档](../../work/logs/monk-plans-iteration1.json)\n- [当前核心、技能、节点与锻造核对](../武僧开荒-机制核对.json) · [恢复战斗源码](../recovered/core/sim.gd)\n- [基础1026场](../武僧测试-checkpoint.json) · [附加240场](../武僧测试-extended.json) · [重测267场](../武僧测试-refined70.json)\n- [盲推9次](../武僧测试-campaign.json) · [控级3次](../武僧测试-guided.json) · [门槛及怪物复算](../武僧测试-validate.json)\n- [汇总JSON](../武僧测试汇总.json) · [全文目录](README.md)\n\n排除记录：旧控图控制器曾在缺钥匙时空等，其结果只留在工作日志，不计本报告12条路线，不引用它的120小时。该问题已在控制器修复，未修改游戏核心。");
fs.writeFileSync("outputs/武僧开荒攻略/08-测试结果与验证.md",blocks.join("\n\n").replaceAll("\\\\","\\")+"\n");
console.log(JSON.stringify({reportSections:blocks.length,groups:S.rows.length,battles:modes.reduce((a,m)=>a+D[m].checkpoints.length,0)}));

