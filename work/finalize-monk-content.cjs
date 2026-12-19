"use strict";
const fs=require("fs"),assert=require("assert");
const gfile="work/generate-monk-guide.cjs";
let g=fs.readFileSync(gfile,"utf8");
for(const [a,b] of [["震地踏","践踏"],["石之哨兵","石哨兵"],["天落山","崩山"],["1,287","1,554"]])g=g.replaceAll(a,b);
const old='70级10-7同装：女猎手石拳投石＋石灵／肤／形态3／3过，中位79.8秒，种子范围58.4—84.3秒；泰坦石拳投石＋碎地95.8秒，泰坦石卫投石＋石灵99.7秒、石柱102.9秒，均3／3。相同泰坦石拳／升龙＋石灵／肤／冲锋仅1／3，女猎手升龙＋石灵／肤／形态0／3。仅针对本次无章、低技能石统一条件，不能推出升龙完整神话装上限低。';
const next='70级10-7最终重测：女猎手石拳投石＋石灵／肤／形态3／3过，中位79.8秒，范围58.4—84.3秒；泰坦石卫投石＋崩山99.9秒、石柱102.5秒、石灵108.3秒，均3／3。泰坦石拳投石＋地裂100秒也是3／3，碎地改为2／3通过。泰坦石拳升龙＋石灵／肤／冲锋仅1／3；换泰坦石卫同样升龙＋石灵则3／3、113.4秒，女猎手石拳升龙＋石灵／肤／形态0／3。说明升华、防御与特技组合会改变结果，不能只凭基本技名称判死刑，也不能推出升龙完整神话装上限低。';
assert(g.includes(old)||g.includes(next));g=g.replace(old,next);
g=g.replace('最大单击占血中位','最大记录伤害占血中位');
g=g.replace('最低血是tick末、最大击伤为盾后与防御后，不能据此假设无药或无盾同样存活。','最低血是tick末，伤害记录为盾后与防御后；基础组记录eatk，附加组也记录hdot，不等于所有来源最大瞬间损血。不能据此假设无药或无盾同样存活。');
g=g.replace('1,554场离线固定条件战斗、12次自刷路线','1,554场离线固定条件战斗（含267场修订重测）、12次自刷路线');
g=g.replace('证据：[当前技能、节点、锻造与20组Boss规则]','证据：[70级修订后原始测试](../武僧测试-refined70.json)、[当前技能、节点、锻造与20组Boss规则]');
if(!g.includes('+p.skills+newSkillsTable(lo,level)')){
 const anchor='+p.skills+"\\n\\n"+p.operation';
 assert(g.includes(anchor));
 g=g.replace(anchor,'+p.skills+newSkillsTable(lo,level)+"\\n"+p.operation');
}
if(!g.includes('+p.verdict+ownStats(level)')){
 const anchor='+p.verdict+"\\n\\n## 地图';
 assert(g.includes(anchor));
 g=g.replace(anchor,'+p.verdict+ownStats(level)+"\\n\\n## 地图');
}
fs.writeFileSync(gfile,g);
const cfile="outputs/武僧开荒攻略/00-通用机制与资源手册.md";
let c=fs.readFileSync(cfile,"utf8");
for(const [a,b]of [["震地踏","践踏"],["石之哨兵","石哨兵"],["天落山","崩山"],["摆锤","钟摆"]])c=c.replaceAll(a,b);
c=c.replace('完成1,026场基础对照、240场附加配置、21场早期／钉锤条件测试，共1,287场；','完成1,026场基础对照、240场附加配置、21场早期／钉锤条件测试，再加267场70级修订重测，共1,554场；');
c=c.replace('全部210张副本的怪物血量／伤害条目也经原引擎复算通过。','全部210张副本的858个怪物条目血量／伤害经原引擎复算通过；50个武僧基础／元素变体×70级×两种武器，共7,000项槽位、等级与武器兼容检查通过。');
c=c.replace('覆盖消耗新章，旧章取回需解绑工具及相应成本。','覆盖消耗新章，旧章取回需解绑工具及相应成本；购买一份解绑工具为5焰。');
fs.writeFileSync(cfile,c);
console.log("Content synchronized");

