const fs = require('fs');
const path = require('path');
const {parseFile} = require('./gd-literals.cjs');
const root = path.resolve(__dirname, '..');
const out = path.join(root, 'outputs');
if (!/^E:\\codex\\/i.test(fs.realpathSync(out))) throw Error('Output outside workspace');
const lang = JSON.parse(fs.readFileSync(path.join(root,'work/extracted/lang/zh-CN.json'),'utf8')).src;
const files = ['kit_data','skill_data','wiki_data','divine_data','minion_data','bless_data','kon_data','sigil_data','star_data','comp_data','gem_data'];
const matches=[];
for (const file of files) {
 const p=parseFile(path.join(out,'recovered/core',file+'.gd'));
 if (p.errors.length) throw Error(JSON.stringify({file,errors:p.errors}));
 for (const [group,table] of Object.entries(p.constants)) {
  if (!table || Array.isArray(table)) continue;
  for (const [id,data] of Object.entries(table)) {
   if (!data || typeof data!=='object' || Array.isArray(data)) continue;
   if (!JSON.stringify(data).includes('vulnerable') && !JSON.stringify(data).includes('vuln_bp')) continue;
   matches.push({file,group,id,line:p.positions.get(data),name:lang[data.name]||data.name,desc:lang[data.desc]||data.desc,data});
  }
 }
}
const crypto=require('crypto');
const recovery=JSON.parse(fs.readFileSync(path.join(out,'recovery-validation.json'),'utf8'));
const sources=[...new Set([...files,'sim','defs'])].map(file=>{
 const relative='core/'+file+'.gd';
 const bytes=fs.readFileSync(path.join(out,'recovered',relative));
 const hash=crypto.createHash('sha256').update(bytes).digest('hex');
 const previous=recovery.scripts.find(s=>s.recovered_path===relative);
 return {path:'recovered/'+relative,sha256:hash,matchesRecoveryRecord:previous?.recovered_sha256===hash};
});
const isApplication = m => m.group==='REACTIONS' || m.group==='SKILLS' || (m.group!=='ABILITIES' && /"st(?:_all)?","vulnerable"/.test(JSON.stringify(m.data.rules)));
const applications=matches.filter(isApplication);
const baseline=path.join(root,'work/reproduction/status-audit-0171');
const baselineChecks=[];
for(const file of new Set(matches.map(m=>m.file))){
 const b=parseFile(path.join(baseline,'core',file+'.gd'));
 if(b.errors.length) throw Error('Baseline parse failed: '+file);
 for(const m of matches.filter(m=>m.file===file)){
  const equal=JSON.stringify(b.constants[m.group]?.[m.id])===JSON.stringify(m.data);
  baselineChecks.push({file,id:m.id,equal});
  if(!equal) throw Error('Vulnerable source differs from clean recovery: '+m.id);
 }
}
const baselineSim=fs.readFileSync(path.join(baseline,'core/sim.gd'),'utf8');
const sim=fs.readFileSync(path.join(out,'recovered/core/sim.gd'),'utf8');
function body(s,n){const start=s.indexOf('func '+n+'(');if(start<0)throw Error('Missing function '+n);const end=s.indexOf('\nfunc ',start+1);return s.slice(start,end<0?undefined:end).replace(/\s+/g,'');}
const mechanismChecks=['_react','_apply_status','_enemy_take','_hit_effects','stone_usable_error'].map(name=>({name,equal:body(sim,name)===body(baselineSim,name)}));
const index=JSON.parse(fs.readFileSync(path.join(out,'pck-index.json'),'utf8'));
const baselineBytecodeChecks=[...new Set(matches.map(m=>m.file)), 'sim','defs'].map(file=>{
 const entry=index.entries.find(e=>e.path==='core/'+file+'.gdc');
 const bytes=fs.readFileSync(path.join(baseline,'.autoconverted/core',file+'.gdc'));
 const equal=bytes.length===entry.size && crypto.createHash('md5').update(bytes).digest('hex')===entry.md5;
 if(!equal)throw Error('Baseline bytecode integrity failed '+file);
 return {file,equal};
});
const result={version:'0.53.142',date:'2026-12-12',mode:'static recovered client data; game not executed',reaInventoryEvidence:'ev_cbc17dfb84fb485d07344e463addb35ee0d97f8734c93dcff4a4ac374888b944',sources,baselineChecks,mechanismChecks,baselineBytecodeChecks,applications:applications.length,matches};
fs.writeFileSync(path.join(out,'易伤来源证据.json'),JSON.stringify(result,null,2)+'\n');
const text=['# 易伤来源：本地 0.53.142 脚本核对','',
 '核对日期：2026-12-12。复用 REA 包清单证据 `'+result.reaInventoryEvidence+'`，并静态追踪已恢复的数据与模拟代码；未启动游戏或验证线上服务器。','',
 '易伤基础持续 4 秒，承受伤害提高 30%，最多 1 层；重复施加刷新剩余时间。状态持续时间加成可延长它。','',
 '| 来源 | 触发条件（游戏原文） | 脚本依据 |','|---|---|---|',
 ...applications.map(m=>'| '+m.name+' (`'+m.id+'`) | '+m.desc.replaceAll('|',' / ')+' | [来源](./recovered/core/'+m.file+'.gd#L'+m.line+') |'),'',
 '原文占位符：连锁反应 chance=25%；浩劫远古护符 damage=600%。拽链及两个变体命中的目标必定施加易伤；仍需满足技能等级和武器条件。','',
 '热冲击：先施加燃烧，再用冰霜伤害命中；消耗一层燃烧并施加易伤。单纯火焰伤害不等于已施加燃烧。','',
 '虚空使者：开场全体获得标记，易伤只施加给最强目标；此后每 5 秒再对最强目标施加标记和易伤。','',
 '只提供收益、不能独立施加易伤：破绽护符（对易伤敌人伤害 +10%）、装备 vuln_bp 词条、冰封时光项链及同名星座天赋（延长负面效果 60%）。','',
 '机制依据：[易伤状态](./recovered/core/kit_data.gd#L5171)、[伤害倍率](./recovered/core/sim.gd#L8785)、[状态刷新](./recovered/core/sim.gd#L8858)、[热冲击执行](./recovered/core/sim.gd#L8697)、[技能要求](./recovered/core/sim.gd#L2579)。','',
 '以上共 '+applications.length+' 项可施加来源；拽链的基础版与两个元素变体分别计数，旧 ABILITIES 表中的重复定义不重复计数。完整数据与当前文件哈希见 [易伤来源证据.json](./易伤来源证据.json)。',''];
fs.writeFileSync(path.join(out,'易伤来源.md'),text.join('\n'));
console.log(JSON.stringify({applications:applications.length,matchingDefinitions:matches.length,baselineDefinitionsVerified:baselineChecks.length,baselineBytecodeChecks,mechanismChecks,report:'outputs/易伤来源.md',generatedTestCaches:0}));
