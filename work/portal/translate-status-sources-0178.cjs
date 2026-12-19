const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/game-update-20261215b');
const file=path.join(log,'systems-translations.json'),translations=JSON.parse(fs.readFileSync(file));
const dictionary=Object.assign({},JSON.parse(fs.readFileSync(path.join(root,'work/portal/i18n/official.json'))),JSON.parse(fs.readFileSync(path.join(root,'work/portal/i18n/reviewed-translations.json'))),JSON.parse(fs.readFileSync(path.join(root,'work/portal/i18n/manual.json'))),Object.fromEntries(Object.entries(JSON.parse(fs.readFileSync(path.join(log,'bilingual-content-0178.json')))).map(([en,zh])=>[zh,en])),translations);
const pairs={
 '光环自动交接时':'When auras automatically hand over',
 '需要当前存在光环且不在审判期间，产生实际狂热层数':'Requires a current aura and no active Judgment; adds actual Zeal stacks',
 '检查有效狂热层数，审判期间按当前层数上限判定':'Checks effective Zeal; during Judgment this uses the current stack cap',
 '审判期间提供满层有效狂热，不实际生成可消耗层数':'Judgment supplies full effective Zeal without adding consumable stacks',
 '需要当前有光环且不在审判期间，释放后清除全部实际狂热':'Requires a current aura and no active Judgment; clears all actual Zeal after release',
 '释放成功后获得与消耗狂热等量的自身增益层数':'A successful release grants as many stacks of this buff as the Zeal consumed',
 '仅对应光环的释放伤害命中后施加，且需有实际狂热层数和存活的范围内目标':'Applies only when the matching aura release hits; requires actual Zeal and a living target in range',
 '选择壁垒光环且有实际狂热时，释放获得自身屏障':'Releasing Bulwark Aura with actual Zeal grants a barrier',
 '审判提供的有效满层不能替代此门槛':'The effective full stacks provided by Judgment do not satisfy this requirement',
 '当前有光环，或处于审判期间':'Requires a current aura or active Judgment',
 '审判期间按已装备光环判定，任意光环条件也满足':'During Judgment, equipped auras satisfy their corresponding conditions; the any-aura condition also succeeds',
 '缩短多个已装备光环的自动交接间隔，不让单光环自行交接':'Shortens automatic handover intervals with multiple equipped auras; a single aura does not hand over automatically',
 '光环自动交接时释放并清空旧狂热，再按保留效果设置新光环层数':'Automatic aura handover releases and clears old Zeal, then sets the new aura’s starting stacks according to retention effects',
 '多个光环自动交接时':'When multiple auras automatically hand over',
 '光环交接清空旧狂热后，为新光环保留或添加起始层数，数量见来源效果':'After handover clears old Zeal, retains or adds starting stacks for the next aura; see the source for the amount',
 '增强光环交接释放的对应效果，具体范围见来源效果':'Enhances the matching aura release effect; see the source for its scope',
 '自身有当前光环或处于审判状态':'Requires a current aura or active Judgment',
 '使用当前光环脉冲反击攻击者':'Retaliates against the attacker using the current aura’s pulse',
 '仅选择带该异常的对应光环且脉冲命中存活目标时施加':'Applies only when the matching aura that carries this ailment is selected and its pulse hits a living target',
 '实际狂热生成动作获得双倍层数，不改变审判的满层判定':'Doubles actual Zeal generation; does not change Judgment’s full-stack evaluation',
 '检查已装备且已解锁的不同光环数量，不检查同时激活的数量':'Checks the number of distinct equipped and unlocked auras, rather than the number currently active',
 '任意光环以实际狂热释放时获得屏障':'Releasing any aura with actual Zeal grants a barrier',
 '壁垒光环强化原屏障，其余光环额外生成屏障':'Bulwark Aura enhances its existing barrier; other auras generate an additional barrier',
 '光环释放屏障按实际释放的狂热层数计算':'Aura release barriers scale with actual Zeal stacks released',
 '对应光环当前激活，审判期间已装备的该光环也满足':'Requires the matching aura to be active; during Judgment its equipped version also qualifies',
 '有实际狂热且不在审判期间时，复制当前光环的释放效果，不消耗狂热':'With actual Zeal and no active Judgment, copies the current aura’s release effect without consuming Zeal',
 '复制当前光环的释放效果，不切换光环':'Copies the current aura’s release effect without switching auras',
 '仅装备一个光环且不在审判期间时，光环脉冲频率翻倍':'Doubles aura pulse frequency while exactly one aura is equipped and Judgment is inactive',
 '单光环脉冲频率翻倍时':'When single-aura pulse frequency is doubled',
 '目标已经流血时，光环脉冲伤害提高':'Aura pulses deal increased damage to a target already Bleeding',
 '本词条的流血来源见自身触发规则':'See this source’s own trigger rule for its Bleeding application',
 '只延长已经存在且尚未到期的审判，累计延长有上限':'Extends only an existing, unexpired Judgment; the cumulative extension is capped',
 '审判持续时间增加，击杀还能延长本次审判，累计延长有上限':'Increases Judgment duration; kills can extend the current Judgment further, up to a cumulative cap',
 '未当前激活的其他已装备光环每秒以 40% 强度额外脉冲，审判期间不使用此分支':'Other equipped, inactive auras pulse once per second at 40% strength; this branch is inactive during Judgment',
 '其他已装备光环以 40% 强度额外脉冲时':'When other equipped auras pulse additionally at 40% strength',
 '按有效狂热增强对应追伤、范围、治疗或伤害，审判期间使用当前层数上限':'Effective Zeal strengthens the corresponding extra damage, area, healing or damage bonus; Judgment uses the current stack cap',
 '审判期间未装备的其他光环以 50% 强度额外脉冲':'Other, unequipped auras pulse additionally at 50% strength during Judgment',
 '审判期间未装备光环的额外脉冲':'Additional pulses of unequipped auras during Judgment',
 '光环以实际狂热交接释放后，对范围内仍存活的敌人施加':'Applies to surviving enemies in range after an aura hands over and releases actual Zeal',
 '光环以实际狂热释放时获得自身屏障':'Releasing the aura with actual Zeal grants a barrier',
 '按有效狂热层数增强追伤或治疗':'Scales extra damage or healing with effective Zeal stacks',
 '审判期间按狂热层数上限增强追伤或治疗':'During Judgment, scales extra damage or healing with the Zeal stack cap',
 '达到解锁等级并装备光环后激活':'Activates after the aura is unlocked by level and equipped',
 '多个光环按已装备顺序自动交接':'Multiple auras hand over automatically in their equipped order',
 '审判期间所有已装备光环同时生效，不需要逐个交接':'All equipped auras are active simultaneously during Judgment, without handing over one by one',
 '审判期间已装备光环的战斗脉冲':'Combat pulses of equipped auras during Judgment',
 '通过额外触发的对应技能施加或消耗状态，具体条件和范围见该技能':'Applies or consumes statuses through the corresponding triggered skill; see that skill for conditions and range',
 '对应技能施放时生成或叠加自身屏障，受最大生命上限约束':'Casting the matching skill generates or stacks a barrier, subject to its Max HP cap',
 '对应技能施放时生成实际狂热，需要当前有光环且不在审判期间':'Casting the matching skill generates actual Zeal; requires a current aura and no active Judgment',
 '该增益战斗脉冲命中存活目标且有效狂热至少 5 层时施加':'Applies when this buff’s combat pulse hits a living target with at least 5 effective Zeal',
 '还需有效狂热至少 5 层，且脉冲命中存活目标':'Also requires at least 5 effective Zeal and a pulse hitting a living target',
 '基础上限 5 层；战斗中有光环时每累计 3 次每秒检查获得 1 层。交接时清空旧层数，再按保留效果设置新层数。审判期间只有满层有效值，不会凭空补满可消耗的实际层数。':'Base cap: 5 stacks. With an aura in combat, every third once-per-second check adds 1 stack. Handover clears the old stacks and sets new starting stacks according to retention effects. Judgment supplies only a full effective value, without filling actual consumable stacks.',
 '审判期间已装备的全部光环同时生效，暂停自动交接与普通狂热生成；狂热加成按当前层数上限计算。需要实际狂热的技能门槛仍检查实际层数。':'During Judgment, all equipped auras are active together, while automatic handovers and normal Zeal generation pause. Zeal bonuses use the current stack cap. Skills that require actual Zeal still check actual stacks.'
};
Object.assign(dictionary,pairs);
const term=s=>dictionary[s]||(!/[\u3400-\u9fff]/.test(s)?s:null);
function piece(s){
 if(dictionary[s])return dictionary[s];if(dictionary[s+'；'])return dictionary[s+'；'].replace(/;\s*$/,'');if(!/[\u3400-\u9fff]/.test(s))return s;
 const r=require('./i18n/rules.cjs')(s,term);if(r)return r;
 const cases=[
 [/^限定(.+)$/,m=>term(m[1])&&'Requires '+term(m[1])],
 [/^自身已有(.+)$/,m=>term(m[1])&&'You already have '+term(m[1])],
 [/^自身的(.+)生效（包括审判同时激活的已装备光环）$/,m=>term(m[1])&&'Your '+term(m[1])+' is active, including equipped auras activated simultaneously by Judgment'],
 [/^当前有效狂热至少 (\d+) 层（审判按狂热上限）$/,m=>'At least '+m[1]+' effective Zeal; Judgment uses the Zeal stack cap'],
 [/^已装备且已解锁的不同光环恰好 (\d+) 个$/,m=>'Exactly '+m[1]+' distinct equipped and unlocked auras'],
 [/^每第 (\d+) 次满足条件的事件触发$/,m=>'Triggers every '+m[1]+' qualifying events'],
 [/^施加给自身 ([\d.]+) 米内目标$/,m=>'Applies to targets within '+m[1]+' meters of you'],
 [/^施放前需要至少 (\d+) 层实际资源$/,m=>'Casting requires at least '+m[1]+' actual resource stacks'],
 [/^装在(.+)上时改变状态相关效果$/,m=>term(m[1])&&'Modifies status-related effects when socketed in '+term(m[1])],
 [/^改变(.+)的状态相关参数$/,m=>term(m[1])&&'Changes the status-related parameters of '+term(m[1])],
 [/^通过(.+)，在实际狂热释放时施加$/,m=>term(m[1])&&'Applies through '+term(m[1])+' when actual Zeal is released']
 ];
 for(const[rx,fn]of cases){const m=s.match(rx);if(m){const v=fn(m);if(v)return v;}}
 return null;
}
const notes=JSON.parse(fs.readFileSync(path.join(log,'status-sources-new-notes.json'))),missing=[];
for(const s of [...Object.keys(pairs),...notes]){if(dictionary[s]){translations[s]=dictionary[s];continue;}const parts=s.split('；'),en=parts.map(piece);if(en.every(Boolean))translations[s]=en.join('; ');else missing.push({text:s,pieces:parts.filter((_,i)=>!en[i])});}
for(const [zh,en]of Object.entries(pairs)){translations[zh]=en;translations[zh+'；']=en+';';}
fs.writeFileSync(file,JSON.stringify(translations,null,2));
fs.writeFileSync(path.join(log,'status-sources-translation-missing.json'),JSON.stringify(missing,null,2));
console.log({translations:Object.keys(translations).length,missing:missing.length});
if(missing.length)console.log(missing);
