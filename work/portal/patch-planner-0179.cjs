'use strict';
const fs=require('fs'),path=require('path'),root=path.resolve(__dirname,'../..');
function edit(file,fn){const p=path.join(__dirname,file),s=fs.readFileSync(p,'utf8'),v=fn(s);fs.writeFileSync(p,v);}
function rep(s,a,b){if(!s.includes(a))throw Error('Missing anchor '+a.slice(0,120));return s.replace(a,b);}
edit('planner.js',s=>{
 s=rep(s,"function cubeCharms(stage){const rar=d.cube?.charms?.[stage],allowed=Array.isArray(rar)?rar:[rar];return d.charms.filter(x=>allowed.includes(x.rar)&&(!x.cls||x.cls===s.c));}","function cubeCharms(stage){return d.charms.filter(x=>C.cubeCharmFits(d,s,stage,x));}\nfunction charmRarity(ch){return ch?.ult?L('终极','Ultimate'):(d.ui.rarity[ch?.rar]||'');}\nfunction cubeCost(stage){const cost=d.cube.costs?.[stage]||{cube_taz:stage,gold:stage*25000};return (cost.ult_cube||cost.cube_taz)+' '+(cost.ult_cube?L('终极魔盒','Ultimate Cubes'):L('立方塔兹','Cube Taz'))+' · '+fmt(cost.gold)+' '+L('金币','gold');}\nfunction cubeTotal(count){let taz=0,ultimate=0,gold=0;for(let stage=1;stage<=count;stage++){if(stage===(d.cube.upgrade?.grantedStage||31)){ultimate+=d.cube.upgrade.ult_cube;gold+=d.cube.upgrade.gold;continue;}const c=d.cube.costs?.[stage]||{cube_taz:stage,gold:stage*25000};taz+=c.cube_taz||0;ultimate+=c.ult_cube||0;gold+=c.gold||0;}return (taz?fmt(taz)+' '+L('立方塔兹','Cube Taz')+' · ':'')+(ultimate?fmt(ultimate)+' '+L('终极魔盒','Ultimate Cubes')+' · ':'')+fmt(gold)+' '+L('金币','gold');}");
 s=rep(s,'Array.from({length:31}', 'Array.from({length:(d.cube.stages||30)+1}');
 s=rep(s,"L('第 '+n+' / 30 级','Stage '+n+' / 30')","L('第 '+n+' / '+d.cube.stages+' 级','Stage '+n+' / '+d.cube.stages)");
 s=rep(s,"'<b>'+fmt(total)+'</b> '+L('立方塔兹','Cube Taz')+' · <b>'+fmt(total*25000)+'</b> '+L('金币','gold')","'<b>'+cubeTotal(count)+'</b>'");
 const old="游戏中只有最新一级可以重掷；解锁下一级会锁定此前等级；第 2 级起可花 3 个立方塔兹整体重置，清空所有级数与效果，不返还旧投入。每次重掷都会换属性种类和数值。配装工具可以修改各级方案，修改不会影响游戏。第 10 / 20 / 30 级分别提供稀有、传奇、神话或原初护符效果；同名效果与佩戴护符合计只生效一次。";
 const oldEn="In game, only the newest stage can be rerolled; unlocking the next stage locks earlier ones. From stage 2, spend 3 Cube Taz to reset all stages and effects, with no refund. Rerolls change both the stat type and value. You can edit all planned stages here without changing the game. Stages 10 / 20 / 30 grant Rare, Legendary, and Mythic or Primal charm effects. An effect shared with a worn charm counts only once.";
 s=rep(s,old,'只有最新一级可以重掷。原魔盒第 2 级起可花 3 个立方塔兹整体重置。完成 30 级后，花 10 个终极魔盒和 10 亿金币升级，立即获得第 31 级；原 30 级永久保留。终极魔盒花 3 个终极魔盒重置红色级数，保留原 30 级。第 40 / 50 / 60 级分别为神话、原初、80% 原初或 20% 终极护符效果。这里可修改所有规划等级；同名效果合计一次。');
 s=rep(s,oldEn,'Only the latest stage can be rerolled. The original Cube can be reset from stage 2 for 3 Cube Taz. After stage 30, upgrade for 10 Ultimate Cubes and 1 billion gold to receive stage 31 immediately; the original 30 stages are permanent. Reset red stages for 3 Ultimate Cubes, preserving the first 30. Stages 40 / 50 / 60 grant Mythic, Primal, and 80% Primal or 20% Ultimate charm effects. All planned stages can be edited here; duplicate effects count once.');
 s=rep(s,"+stage+' '+L('立方塔兹','Cube Taz')+' · '+fmt(stage*25000)+' '+L('金币','gold')","+cubeCost(stage)");
 s=s.replaceAll("(d.ui.rarity[x.rar]||'')",'charmRarity(x)').replaceAll("(d.ui.rarity[ch.rar]||'')",'charmRarity(ch)');
 s=rep(s,"rows.length+' / 30</h2>'","rows.length+' / '+d.cube.stages+'</h2>'");
 s=rep(s,"(s.cube||[]).length+'/30'","(s.cube||[]).length+'/'+(d.cube?.stages||30)");
 s=rep(s,'Math.min(30,Number(value)||0)','Math.min(d.cube?.stages||30,Number(value)||0)');
 s=rep(s,'s.cube[arg]={b:ch.id,r:ch.rar}','s.cube[arg]=C.cubeCharmRow(ch)');
 return s;
});
edit('planner-calculation.js',s=>rep(s,"v.kind==='range'?L('目标不在施放范围内','Target is outside cast range'):''","v.kind==='range'?L('目标不在施放范围内','Target is outside cast range'):v.kind==='ultimateKind'?(v.allowed==='strong'?L('终极护符限定：只能使用强技','Ultimate charm restriction: Powers only'):L('终极护符限定：只能使用打击','Ultimate charm restriction: Strikes only')):''"));
for(const file of ['planner-core.js','planner.js','planner-calculation.js'])for(const prefix of ['','en/'])fs.copyFileSync(path.join(__dirname,file),path.join(root,'outputs/攻略站',prefix,file));
console.log('Planner 179 desktop controls patched');
