'use strict';
const A=require('../logs/game-update-20261217/monster-atlas.json'),P=require('../attributes/parsed-tables.json');
module.exports=function(D,C,T){
 const atlas=C.world.monsterAtlas;
 if(A.gameVersion!=='0.53.179'||A.endless.length!==4000)throw Error('Monster export coverage');
 Object.assign(atlas,{gameVersion:A.gameVersion,abilities:A.abilities,enemyStatuses:A.enemyStatuses,traits:A.traits,rules:A.rules,waveRewards:A.waveRewards,stageKinds:P.desk_data.STAGES.map(s=>s.boss.length?(s.mini?'mini':'boss'):'normal'),counts:{monsters:58,abilities:47,appearances:A.encounters.length,variants:A.encounters.reduce((n,r)=>n+r.variants.length,0),endlessLayers:4000}});
 atlas.rules.ultimateAffix={from:2000,chances:{normal:2000,elite:5000,big:10000},ids:P.defs.ULT_TRAIT_IDS};
 atlas.rules.endlessBaselineNote=T('无尽词缀已计入面板；汲取、狂怒、护佑还会在战斗中按条件生效。未叠加随机稀有晋升和终极特性。2000 层起，未带稀有特性的普通／精英／首领与小首领分别有 20%／50%／100% 几率获得一种终极特性；随机诅咒影响角色，不直接计入怪物基础面板。','Endless map modifiers are included. Leeching, Enraged and Warded also apply conditionally during combat. Random rare promotions and Ultimate traits are excluded. From stage 2000, enemies without an existing rare trait have a 20% / 50% / 100% chance for an Ultimate trait when normal / elite / boss or miniboss. Random curses affect the hero and are excluded from the monster base panel.');
 atlas.rules.ultimateTraitNotes={u_pierce:T('攻击穿透角色护盾。','Attacks bypass the hero’s barrier.'),u_unstop:T('免疫硬控、减速与定身。','Immune to hard control, slows and roots.'),u_rush:T('移动速度变为 3 倍。','Movement Speed is tripled.'),u_aegis:T('最大生命变为 1.6 倍；当前赋予逻辑未额外创建护盾。','Maximum Life is multiplied by 1.6; the current assignment does not create a separate barrier.'),u_resist:T('非物理伤害在原减伤后再减少 50%。','Non-Physical damage is reduced by a further 50% after ordinary mitigation.'),u_prism:T('造成实际伤害后，向存活角色施加燃烧、冰冷与中毒。','After dealing damage, applies Burn, Chill and Poison to the surviving hero.')};
 // Existing campaign and Uber data are rebuilt from the same hash-verified native179 scripts.
 const omit=(o,keys)=>Object.fromEntries(Object.entries(o).filter(([k])=>!keys.includes(k))),slim=v=>omit(v,['hp','sp']);
 for(const e of Object.values(D.entries))if(e.cat==='enemy')e.monsterData={blueprint:omit(A.mobs[e.key],['src','sprite','tint','name']),encounters:A.encounters.filter(r=>r.mob===e.key).map(r=>({...omit(r,['mob']),variants:r.variants.map(slim)})),uber:A.uber.filter(u=>u.enemies.some(v=>v.mob===e.key)).map(u=>({...u,enemies:u.enemies.filter(v=>v.mob===e.key).map(slim)}))};
 for(const e of Object.values(D.entries))if(e.cat==='ability')e.monsterSkill=A.abilities[e.key];
};
