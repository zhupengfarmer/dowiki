'use strict';
const heading='对眩晕伤害（硬控制判定）';
const text='游戏面板的“对眩晕”按敌人身上的硬控制类别判定：眩晕、踉跄、冻结都能触发。眩晕是一种具体状态，硬控制是这一类状态的统称。踉跄使用软控韧性计数，但仍触发“对眩晕”；束缚、锁链使用硬控韧性计数，却触发“对减速”。增伤类别与韧性计数应分别看，不能互相代替。控制须实际施加成功，覆盖时间还受首领韧性递减影响。';
function apply(articles){const a=articles.find(a=>a.id==='conditions');if(!a)throw Error('Missing condition article');const s=a.sections.find(s=>s[0]==='硬控制伤害认什么'||s[0]===heading);if(!s)throw Error('Missing control explanation');s[0]=heading;s[1]=text;}
module.exports={apply,heading,text};
