const fs=require('fs'),path=require('path'),crypto=require('crypto');
const {parseFile}=require('./gd-literals.cjs');
const root=path.resolve(__dirname,'..'),out=path.join(root,'outputs');
const read=n=>JSON.parse(fs.readFileSync(path.join(out,n),'utf8'));
const combat=read('attributes-combat.json'),utility=read('attributes-utility.json'),items=read('attributes-items.json'),index=read('attribute-source-index.json');
const lang=JSON.parse(fs.readFileSync(path.join(root,'work/extracted/lang/zh-CN.json'),'utf8'));
const tables=JSON.parse(fs.readFileSync(path.join(root,'work/attributes/parsed-tables.json'),'utf8'));
const translate=s=>typeof s==='string'?(lang.src[s]||s):String(s??'');
const rows=new Map();
for(const r of combat)rows.set(r.key,{...r,sourceNotes:[],evidence:[...r.evidence],sourceIds:[]});
for(const u of utility){const key=u.key==='elite_bp'?'life:elite_bp':u.key,old=rows.get(key);
 const cleanSources=(u.sources||[]).filter(s=>!/^core\//.test(s)&&!s.includes('[object Object]'));
 if(old){old.meaning=u.meaning;old.formula=u.formula;old.cap=u.cap;old.notes=[old.notes,u.notes].filter(Boolean).join(' ');old.sourceNotes=cleanSources;old.evidence=[...new Set([...old.evidence,...u.evidence])];old.utility=true;}
 else rows.set(key,{...u,key,sourceKey:u.key,sourceNotes:cleanSources,sourceIds:[],utility:true,consumer_status:key==='life:elite_bp'?'consumer-present-no-current-life-source':'see-system-rules'});
}
rows.set('skill_bp',{key:'skill_bp',name:'技能增伤（遗留显示键）',meaning:'界面保留词条显示与生命树注入键；当前角色计算与伤害消费端没有读取。',formula:'ITEM_LINE_ORDER与LIFE_GEAR_KEYS保留skill_bp；未见compute_stats输出或伤害读取',cap:'当前无有效结算上限',base:0,notes:'不是strong_bp/special_bp/basic_bp的通用别名；也不是技能专属amod.dmg。当前装备随机池和生活树节点没有提供该词条。',consumer_status:'display-and-legacy-key-unconsumed',evidence:['game/i18n.gd:1589','core/sim.gd:2395'],sourceIds:[],sourceNotes:[]});
for(const row of items.itemStats){if(!rows.has(row.key))throw Error('Missing semantics for item stat '+row.key);rows.get(row.key).item=row;}
const category=r=>r.key.startsWith('ability_mod:')?'技能修饰':r.utility?'生活与收益':r.key.startsWith('class_')?'职业与机制':r.item?'装备与战斗':['primary','max_mana','max_hp','atk','hit','dmg_min','dmg_max','aspd','atk_need','cd_rate_bp','skill_rate','mana_regen','dps10','power','toughness'].includes(r.key)?'派生面板':['invuln','nodeath','leech','block','conv','conditional_damage','conditional_crit','status_potency','status_max_stacks','buff_max_stacks'].includes(r.key)?'条件与规则':'附加属性';
const sources=index.sources.map((s,i)=>({...s,id:i,nameZh:translate(s.entityName),descriptionZh:translate(s.entity?.desc||'')}));
const unattached=[];
for(const s of sources){const key=s.namespace==='ability'?'ability_mod:'+s.key:s.key;if(!rows.has(key)){unattached.push({id:s.id,key,namespace:s.namespace});continue;}rows.get(key).sourceIds.push(s.id);}
for(const k of ['str','dex','int']){const r=rows.get(k);r.sourceIds.push(...rows.get('main').sourceIds);r.sourceNotes.push('下表原键main的来源按角色职业主属性映射：骑士/武僧→str，游侠/刺客→dex，法师/元素师→int；不是所有职业同时获得三项。');}
rows.get('main').meaning='主属性映射键：普通装备生成时改写为物品职业的str/dex/int；巅峰、天赋、纹章及旧Kon等指定路径按当前角色主属性映射。';
rows.get('main').formula='生成器main→item class primary；巅峰/天赋/纹章/Kon主属性来源main→hero class primary；最后进入str/dex/int及primary派生计算';
for(const r of rows.values()){
 r.category=category(r);r.sourceKey=r.sourceKey||r.key.replace(/^ability_mod:/,'');
 const label=lang.ui['a_'+r.sourceKey];r.officialLabel=label?label.replace(/%s|%%|\+/g,'').trim():null;
 r.evidence=[...new Set(r.evidence||[])];delete r.sources;
 if(r.key==='drop_bp'){r.sourceNotes=['当前生活树无此stat来源；不能从消费钩子反推出可获取。'];r.consumer_status='consumer-present-no-current-life-source';}
 if(r.key==='status_potency')r.notes='状态强度、持续比例与固定延长由fx.pot分别累计，按具体状态/增益消费。原始数组见逐条来源；并非普通装备词条。';
 if(r.key==='status_max_stacks'||r.key==='buff_max_stacks')r.notes='分别增加指定状态或增益的最大叠层数；需匹配具体状态ID，不能用一个数字代表所有状态。';
 r.sourceCount=r.sourceIds.length;
}
const ui=parseFile(path.join(out,'recovered/game/i18n.gd')).constants.ITEM_LINE_ORDER;
const itemKeys=Object.keys(tables.defs.ITEM_STATS),abilityKeys=[...new Set(sources.filter(s=>s.namespace==='ability').map(s=>s.key))];
const coverage={itemDictionaryKeys:itemKeys.length,expandedItemRows:items.itemStats.length,semanticsRows:rows.size,sourceRecords:sources.length,fxRecords:index.effects.length,itemUiKeys:ui.length,lifeStatTypes:new Set(Object.values(tables.life_data.NODES).map(n=>n.stat)).size,abilitySourceKeyTypes:abilityKeys.length,abilityModifierRows:[...rows.keys()].filter(k=>k.startsWith('ability_mod:')).length,missingItemSemantics:itemKeys.filter(k=>!rows.has(k)),missingUiSemantics:ui.filter(k=>!rows.has(k)),missingAbilitySemantics:abilityKeys.filter(k=>!rows.has('ability_mod:'+k)),unattachedSources:unattached,parseIssues:index.issues};
if(coverage.missingItemSemantics.length||coverage.missingUiSemantics.length||coverage.missingAbilitySemantics.length||unattached.length||index.issues.length)throw Error('Coverage incomplete '+JSON.stringify(coverage));
const summary={version:'0.53.142',date:'2026-12-10',method:'发行包还原代码的静态分析；未启动目标、未读取账户、未验证线上服务器。',pckSha256:'5a6928abe18fa4a66ca18baa17b6b4baea3eb8b352b8c04a8b1b22194c2cfaf1',units:'10000BP=100%，100BP=1%；_pct通常直接以1=1%；int按具体路径取整；token的n/s常为10000=1个/1秒，不能按字段名统一换算。',limits:'单条装备最大值受装等、部位、职业、T0和强化限制；不含纹章/宝石。无通用硬上限不等于单件无限；巅峰某些节点无投入点数上限，因此不能给所有构筑一个有限总最大值。未执行构筑组合最优化；相斥天赋、装备部位与触发条件不能把各来源最大值直接相加。',sourceRules:['普通mods、Buff.mods、fx.cstat、SUPPORTS.mods/fx.amod分开消费；来源条目不等于该来源在当前路径生效。','宝石/纹章/唯一特效被动不享受底材强化与T0倍率；同effect_key唯一特效被动去重，纹章自身mods逐件叠加。','talent.int先累计原始万分单位，再整体除10000；token $名称按来源tok及等级展开。','生活树效果有种子置换，列表中的节点ID代表源效果，实际位置以lnode为准。','旧Kon sec只属于旧本体，Primal纹章引用特效不继承sec；Star旧数据保留为遗留来源，不据此认定可获取。'],hardCaps:[['通常暴击率','70%（明确必暴路径例外）'],['闪避率','45%'],['冷却缩减 / 资源消耗缩减 / 通用减伤','85%'],['六类百分比抗性 / 额外暴伤抗性','100%'],['大型敌人减伤','40%'],['复活时间百分比缩短','60%，最终等待至少2.5秒'],['药水冷却缩减','50%'],['攻速','未找到CAP_ASPD_BP的实际截断；行动受tick与施放锁定约束']],maxItemLevel:3564};
const catalog={summary,coverage,attributes:[...rows.values()],sources,itemRules:items.globalRules,itemExtras:items.extras};
fs.writeFileSync(path.join(out,'属性完整数据.json'),JSON.stringify(catalog,null,2));
const esc=s=>String(s??'').replace(/\|/g,'\\|').replace(/\r?\n/g,' ');
const mdLink=e=>{const m=/^([^:]+):(\d+)/.exec(e);return m?`[${e}](recovered/${m[1]}#L${m[2]})`:e;};
function sourceLine(s){let val=typeof s.value==='object'?JSON.stringify(s.value):String(s.value);if(s.token)val+=`，$${s.token.name}=${s.token.base}+${s.token.perRank}×(等级−1)，单位${s.token.unit}`;if(s.kind==='talent-stat')val+=`；原始${JSON.stringify(s.raw)}，满级贡献${s.maxAtEntityRank??'按rank计算'}`;return `- ${s.nameZh}（\`${s.entity?.id||s.entityName}\`）／${s.kind}：\`${val}\`${s.selector?'，选择器`'+s.selector+'`':''}${s.condition?'，条件`'+s.condition+'`':''}；${s.reachability.status}${s.consumerStatus?'；**'+s.consumerStatus+'**':''}；${mdLink(s.file+':'+s.line)}`;}
let md=`# Dungekon 0.53.142 属性逐项参考\n\n分析日期：${summary.date}。${summary.method}\n\n推荐用同目录的 **属性百科.html** 搜索名称、英文键、来源或描述；完整原始来源在 **属性完整数据.json**。本表覆盖 ${coverage.semanticsRows} 个属性/派生值/规则参数条目、${coverage.sourceRecords} 条声明来源、${coverage.expandedItemRows} 行展开装备属性、${coverage.abilityModifierRows} 个技能专属修饰。\n\n## 如何读上限与来源\n\n${summary.units}\n\n${summary.limits}\n\n${summary.sourceRules.map(s=>'- '+s).join('\n')}\n\n| 最终属性 | 实际结算限制 |\n|---|---|\n${summary.hardCaps.map(r=>'| '+r.join(' | ')+' |').join('\n')}\n\n最高装备装等 **3564**，逐层枚举无尽1至2000层；不能将不同循环场景的基础1000与第2000层奖励2600简单拼成3600。词条计算所用装等1000封顶只影响CAPPED_STAT_KEYS，角色总值另算。\n\n## 装备计算规则\n\n${items.globalRules.map(r=>'- '+r.statement+' '+(r.evidence||[]).map(e=>mdLink(e.file.replace(/^outputs\/recovered\//,'')+':'+e.line)).join('、')).join('\n')}\n\n## 计算顺序与乘区\n\n详见 [属性消费边界与计算顺序](attributes-combat-mechanics.md)，其中区分直接技能命中、DOT快照、触发伤害期望值、玩家受伤与治疗。\n\n## 全部属性索引\n\n| 属性 | 内部键 | 类别 | 最终上限/边界 | 单件单条最大值 | 声明来源数 |\n|---|---|---|---|---|---|\n`;
const maxText=r=>{const m=r.item?.maxValue;if(!m)return '非普通词条';if(!m.reachableViaCurrentNaturalGearAndCraft)return '当前随机装备不可达';return m.unit==='basis-points'?m.displayPercent+'%':String(m.value);};
for(const r of rows.values())md+=`| ${esc(r.name)} | \`${r.key}\` | ${r.category} | ${esc(r.cap)} | ${maxText(r)} | ${r.sourceCount} |\n`;
for(const cat of [...new Set([...rows.values()].map(r=>r.category))]){
 md+=`\n## ${cat}\n`;
 for(const r of [...rows.values()].filter(r=>r.category===cat)){
  md+=`\n### ${r.name} · \`${r.key}\`\n\n${r.meaning}\n\n- 基础值：${typeof r.base==='object'?JSON.stringify(r.base):r.base??'不适用'}；单位：${r.units||'见公式'}。\n- 计算：\`${r.formula}\`\n- 最终上限/消费边界：${r.cap}\n- 说明：${r.notes||'无额外说明。'}\n- 代码证据：${r.evidence.map(mdLink).join('、')}\n`;
  if(r.item){const i=r.item;md+=`- 普通装备：固定部位 ${i.pools.fixed.join('、')||'无'}；前缀 ${i.pools.primary.join('、')||'无'}；后缀 ${i.pools.secondary.join('、')||'无'}。生成职业池：${i.classes.join('、')||'无'}。\n- 单件单条最大值：**${maxText(r)}**；${i.maxValue.assumptions}。该值不含宝石、纹章或其他系统。\n- 词条生成：\`${typeof i.scaling==='object'?JSON.stringify(i.scaling):i.scaling}\`\n`;}
  if(r.sourceNotes.length)md+='\n'+r.sourceNotes.map(s=>'- '+s).join('\n')+'\n';
  if(r.sourceIds.length)md+=`\n<details>\n<summary>全部 ${r.sourceCount} 条声明来源（含临时、遗留、未消费项，请看标记）</summary>\n\n${r.sourceIds.map(i=>sourceLine(sources[i])).join('\n')}\n\n</details>\n`;
  else md+='\n未在扫描的mods/sec/节点/fx声明表中发现直接来源。派生值、技能内置参数和系统固定规则请按上述代码证据追踪；这不表示属性不存在。\n';
 }
}
md+=`\n## 覆盖校验与限制\n\n\`\`\`json\n${JSON.stringify(coverage,null,2)}\n\`\`\`\n\n“全部”指本发行包的角色装备/战斗、收益/生活、派生面板及技能修饰属性，含发现的遗留键与消费缺口，不含把每种怪物内部状态或每个技能专用配置字段都当作玩家属性。本次没有验证服务器部署、在线获取条件或穷举全构筑全触发条件的联合极值。\n\nPCK SHA256：\`${summary.pckSha256}\`。全部脚本由发行包静态还原，行号对应本目录recovered脚本。\n`;
fs.writeFileSync(path.join(out,'属性逐项分析.md'),md);
const template=fs.readFileSync(path.join(__dirname,'attribute-viewer.html'),'utf8');
const embedded=JSON.stringify(catalog).replace(/</g,'\\u003c').replace(/\u2028/g,'\\u2028').replace(/\u2029/g,'\\u2029');
fs.writeFileSync(path.join(out,'属性百科.html'),template.replace('__CATALOG_JSON__',embedded));
const manifest={date:summary.date,coverage,files:['属性完整数据.json','属性逐项分析.md','属性百科.html'].map(n=>({file:n,bytes:fs.statSync(path.join(out,n)).size,sha256:crypto.createHash('sha256').update(fs.readFileSync(path.join(out,n))).digest('hex')}))};
fs.writeFileSync(path.join(root,'work/logs/attribute-catalog-validation.json'),JSON.stringify(manifest,null,2));
console.log(JSON.stringify(manifest,null,2));
