'use strict';
const fs=require('fs'),f=__dirname+'/updates.json',updates=JSON.parse(fs.readFileSync(f));
if(updates[0].siteVersion!=='1.10.0')updates.unshift({id:'wiki-1.10.0',date:'2026-12-12',siteVersion:'1.10.0',gameVersion:'0.53.171',title:'元素反应来源与逐项伤害加成补全',summary:'热冲击与过载补齐后续状态来源，各技能与被动分段说明实际加成，职业筛选包含通用装备。',tags:['机制补全','状态来源','搜索修正'],changes:[{type:'补充',text:'热冲击独立列入易伤来源；注明燃烧目标再受冰霜命中的前提，以及先伤害、后易伤的结算顺序。',route:'enemies/reaction/thermal'},{type:'新增',text:'热冲击、碎裂、过载拥有独立反应词条；冰霜与火焰技能列明有前置异常时可间接施加的易伤或踉跄。',route:'enemies/reaction'},{type:'补充',text:'技能、天赋、升华、主副星盘节点、装备纹章、宠物与状态分别说明直接命中、异常、追伤和反应的有效加成与触发限制。',route:'classes/skill'},{type:'修正',text:'职业筛选和输入完整职业名时，显示职业相关与通用内容，部位、品质和分页筛选可继续叠加。',route:'items/sigil'}]});
if(!updates[0].changes.some(c=>c.route==='items/unique/el_belt'))updates[0].changes.push({type:'修正',text:'标明当前版本元素装备的“热冲击／过载后额外伤害”不提供实际伤害收益；对应纹章同步说明。',route:'items/unique/el_belt'});
fs.writeFileSync(f,JSON.stringify(updates,null,2)+'\n');
