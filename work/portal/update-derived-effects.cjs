'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),site=path.join(root,'outputs/攻略站'),task='derived-effects-20261212',logs=path.join(root,'work/logs',task),version='1.11.3';
if(!fs.realpathSync(site).toLowerCase().startsWith('e:\\codex\\'))throw Error('Physical output');
const box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(site,'data.js'),'utf8'),box);const D=box.window.WIKI_DATA;
const baselineBox={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,'work/reproduction',task,'data.js'),'utf8'),baselineBox);D.damageScaling.sourceCount=baselineBox.window.WIKI_DATA.damageScaling.sourceCount;D.damageScaling.componentCount=baselineBox.window.WIKI_DATA.damageScaling.componentCount;
// Regenerate this expansion without retaining stale, previously generated nodes.
for(const [id,e]of Object.entries(D.entries)){if(e.cat==='effect')delete D.entries[id];else delete e.secondaryEffects;}
const coverage=require('./derived-effects-data.cjs')(D,require('../attributes/parsed-tables.json'));
const elite=D.entries['stat:boss_bp'];
elite.desc='对精英、稀有、小首领、首领及被标记的同波随从提高伤害；Uber特殊首领战的小怪也适用。普通波的普通怪不适用。';
elite.mechanicsNotes=[['哪些怪物生效','精英、带特殊词缀的稀有怪、小首领、首领均生效。精英波、小首领波、首领波的同波随从也生效；Uber特殊首领战的首领与小怪均生效。'],['哪些情况不自动生效','普通波的普通怪不生效。仅处于腐化地图、无尽模式，或受到无尽词缀强化，不会让普通怪自动获得这个判定。'],['怎样计算','与本段伤害适用的健康、受伤、远距、异常状态等条件增伤相加。余震等武器系数独立追伤可适用；普通荆棘反伤和巨像的独立触发不适用。']];
const conditionChapter=D.articles.find(a=>a.id==='combat').chapters.find(c=>c.title.startsWith('条件增伤：'));
const eliteRow=conditionChapter.blocks.find(b=>b.type==='table').rows.find(r=>r[0]==='精英与首领');
eliteRow[1]='精英、稀有、小首领、首领；精英／首领波同波随从与Uber战小怪';eliteRow[2]='普通波普通怪不生效；不能只看名称、体型或腐化标记';
const conditions=D.articles.find(a=>a.id==='conditions');
conditions.sections=conditions.sections||[];
if(!conditions.sections.some(s=>s[0]==='精英伤的目标范围'))conditions.sections.push(['精英伤的目标范围',elite.desc+' 与该段适用的其他条件增伤相加。']);
const dodge=D.entries['stat:dodge_bp'];dodge.desc='闪避敌人的直接命中，实际总闪避上限45%；不回避持续掉血和地面持续伤害。';
dodge.mechanicsNotes=[['实际概率与上限','所有职业基础5%；刺客额外15%，裸装基础20%。常驻闪避先限制在0%～45%，再加临时增益和条件闪避，最终仍限制在0%～45%。'],['命中与暴击的顺序','可闪避命中直接按防守方闪避率抽取，不做命中属性对抗换算，也不因双方等级差单独修正。先判闪避，再判暴击；必暴不等于必中。多段技能逐段判定。'],['哪些伤害可以回避','敌人直接伤害，包括物理、元素和奥术命中，都检查玩家闪避。持续掉血与地面持续伤害不检查。玩家的普通技能命中检查怪物闪避；余震、普通荆棘反伤等独立伤害不检查怪物闪避。'],['成功闪避的后续','这次直接伤害不扣生命、不消耗护盾，不触发普通受击荆棘或本次受伤规则；可触发闪避回复与闪避时特效。关联命中的异常通常也须先命中；独立施加状态不能据此认为必定躲掉。'],['配装含义','45%闪避只能降低可闪避命中的长期平均次数，不能防止连续被命中。持续伤害仍要靠对应防御、回复和药水处理；受击荆棘构筑也要考虑闪避会减少普通反伤触发。']];
const defenseChapter=D.articles.find(a=>a.id==='combat').chapters.find(c=>c.title.includes('防御：'));
if(!defenseChapter)throw Error('Defense chapter missing');
defenseChapter.blocks=defenseChapter.blocks.filter(b=>b.title!=='闪避与命中的实际判定');
defenseChapter.blocks.push({type:'callout',title:'闪避与命中的实际判定',text:dodge.mechanicsNotes.map(([t,v])=>t+'：'+v).join(' ')});
const monsterDodge=Object.entries(require('../attributes/parsed-tables.json').desk_data.MOBS).filter(([,m])=>m.dodge_bp>0).map(([id,m])=>[D.entries['enemy:'+id].name,m.dodge_bp/100+'%']);
defenseChapter.blocks=defenseChapter.blocks.filter(b=>b.label!=='怪物基础闪避');
defenseChapter.blocks.push({type:'table',label:'怪物基础闪避',heads:['怪物','基础闪避率'],rows:monsterDodge});
for(const e of Object.values(D.entries).filter(e=>e.cat==='enemy'))e.dodge_bp=require('../attributes/parsed-tables.json').desk_data.MOBS[e.key].dodge_bp;
dodge.mechanicsNotes.push(['哪些怪物有闪避',monsterDodge.map(([name,pct])=>name+' '+pct).join('；')+'。其余怪物基础0%。精英、稀有、难度与等级变化不额外提升该基础值。']);
const update={id:'wiki-'+version,date:'2026-12-12',siteVersion:version,gameVersion:D.version,title:'衍生与连锁效果图鉴',summary:'补入余震等独立效果词条，逐段说明触发前提、有效加成与二级三级效果链。',tags:['余震','衍生效果','触发链'],changes:[{type:'新增',text:'衍生与连锁效果图鉴：满层爆发、护盾爆炸、独立追伤、主动荆棘、异常引爆、追加打击与触发施放可单独查阅。',route:'enemies/effect'},{type:'补充',text:'余震独立词条：150%物理追伤的有效加成、6层触发与保留、传播顺序、再触发条件及连锁限制。',route:'enemies/effect/aftershock'},{type:'补充',text:'技能、状态、装备、纹章与天赋页增加衍生效果入口及逐步触发链，保留各来源的触发条件。',route:'enemies/status/tremor'},{type:'优化',text:'全站搜索优先显示完全匹配的词条，区分余震与余震连连。',route:'classes/ascnode/as_earthshaker_3'}]};
update.changes.push({type:'补充',text:'精英伤的实际目标范围：包含稀有、小首领、同波随从与Uber战小怪，并注明不适用的伤害路径。',route:elite.route});
update.changes.push({type:'补充',text:'闪避与命中机制：45%实际上限、基础与刺客加成、先闪避后暴击，以及持续伤害和独立追伤的区别。',route:dodge.route});
const updates=require('./updates.json').filter(u=>u.siteVersion!==version);updates.unshift(update);D.updates=updates;D.updated=update.date;D.expansion.siteVersion=version;
fs.writeFileSync(path.join(__dirname,'updates.json'),JSON.stringify(updates,null,2)+'\n');
let js=fs.readFileSync(path.join(site,'site.js'),'utf8');
js=js.replace("'精英、稀有、首领目标'","'含小首领、同波随从及Uber战小怪'").replace("flag('elite','精英／稀有／首领',true)","flag('elite','精英伤适用目标 <small>含同波随从、Uber战小怪</small>',true)");
if(!js.includes("panel('命中与闪避'"))js=js.replace("return panel('出现地图'","return panel('命中与闪避','<p>怪物基础闪避率 <strong>'+n((e.dodge_bp||0)/100)+'%</strong>。普通技能每段直接伤害分别检查，物理与法术命中均受影响；必暴不能绕过。余震、普通荆棘反伤及已挂上的持续伤害不检查此项。</p><p class=\"note-inline\">精英、稀有、难度与等级变化不额外提升这个基础值。</p>'+pill('stat:dodge_bp','查看完整命中与闪避说明 →'))+panel('出现地图'");
const start='/* Derived effects · player-facing links */',end='/* End derived effects */';if(js.includes(start)){const a=js.indexOf(start),b=js.indexOf(end,a);js=js.slice(0,a)+js.slice(b+end.length);}
if(!js.includes('html+=secondaryEffectPanel(e);')){if(!js.includes(' html+=damagePanel(e);'))throw Error('Extra entry anchor');js=js.replace(' html+=damagePanel(e);',' html+=secondaryEffectPanel(e);\n html+=damagePanel(e);');}
const fragment=fs.readFileSync(path.join(__dirname,'derived-effects-ui.fragment.js'),'utf8');
js=js.replace('function advancedDetail(e){',fragment+'\nfunction advancedDetail(e){');
const damageFile=path.join(__dirname,'damage-ui.fragment.js');let damageUI=fs.readFileSync(damageFile,'utf8');
if(!damageUI.includes('c.effectRef'))damageUI=damageUI.replace("+(c.trigger?'<p class=", "+(c.effectRef?'<p>'+pill(c.effectRef,'查看独立效果 →')+'</p>':'')+(c.trigger?'<p class=");
if(!damageUI.includes('c.effectRef'))throw Error('Damage component link anchor');fs.writeFileSync(damageFile,damageUI);
const damageAnchor=/\/\* Damage scaling · player-facing UI \*\/[\s\S]*?\/\* End damage scaling \*\//;if(!damageAnchor.test(js))throw Error('Bounded damage UI anchor');js=js.replace(damageAnchor,()=>damageUI.trim());
const oldSort='(b.name.toLowerCase().startsWith(q)?1:0)-(a.name.toLowerCase().startsWith(q)?1:0)',newSort='(b.name.toLowerCase()===q?2:b.name.toLowerCase().startsWith(q)?1:0)-(a.name.toLowerCase()===q?2:a.name.toLowerCase().startsWith(q)?1:0)';
if(js.includes(oldSort))js=js.replace(oldSort,newSort);else if(!js.includes(newSort))throw Error('Search rank anchor');
if(!js.includes("['enemies/effect','dock_bestiary','衍生效果'"))js=js.replace("[['statuses','dock_bestiary','状态与触发'","[['enemies/effect','dock_bestiary','衍生效果','余震、爆炸、追伤与多段触发'],['statuses','dock_bestiary','状态与触发'");
fs.writeFileSync(path.join(site,'site.js'),js);
const cssFile=path.join(site,'site.css');let css=fs.readFileSync(cssFile,'utf8');if(!css.includes('/* Derived effect cards */'))css+=`\n/* Derived effect cards */
.secondary-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}.secondary-card{min-width:0;padding:17px;border:1px solid #b89c5d44;border-radius:10px;background:linear-gradient(135deg,#203136,#171e23)}.secondary-card>.item-pill{font-size:18px}.secondary-card>span{display:block;color:#d6b77a;font-size:14px;margin:9px 0}.secondary-card>p{font-size:16px;line-height:1.85;overflow-wrap:anywhere;margin:0;color:#bac8cd}.effect-more{margin:18px 0}.effect-more>summary{cursor:pointer;font-size:17px;color:#e7cc91;line-height:1.8;padding:12px;border:1px solid #87784b55;background:#a18e4610}.effect-more[open]>summary{margin-bottom:16px}.effect-steps,.effect-chain{display:flex;align-items:center;gap:12px;flex-wrap:wrap;margin:20px 0}.effect-steps>div{padding:14px;border:1px solid #638b7b55;background:#1b302b;max-width:100%;box-sizing:border-box}.effect-steps small{display:block;color:#a1c9b6;font-size:14px;margin-bottom:10px}.effect-steps>b,.effect-chain>b{color:#d6b77a;font-size:22px}.effect-source-list{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}.effect-source-list>div{min-width:0;padding:14px;border:1px solid #67756744}.effect-source-list p{font-size:15px;line-height:1.8;overflow-wrap:anywhere;color:#b6c7bc;margin:10px 0 0}.effect-chain-list>div{border-bottom:1px solid #73816a44;padding-bottom:16px}.effect-chain-list ol{font-size:16px;line-height:1.85;color:#bccbbf;overflow-wrap:anywhere}.effect-chain .item-pill{font-size:16px}.effect-steps .item-pill,.effect-source-list .item-pill{max-width:100%;overflow-wrap:anywhere}.effect-steps .item-pill>span:last-child,.effect-source-list .item-pill>span:last-child{min-width:0}
`;
fs.writeFileSync(cssFile,css);
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const href=route=>'href="'+route+'/"',staticLink=id=>'<a '+href(D.entries[id].route)+'>'+esc(D.entries[id].name)+'</a>';
const staticScaling=e=>e.damageScaling.components.map(c=>{const r=D.damageScaling.routes[c.route];return '<h3>'+esc(c.title)+'</h3><p>'+esc(c.base)+'</p><p>有效加成：'+esc(r.yes)+'</p><p>不适用加成：'+esc(r.no)+'</p><p>暴击：'+esc(r.crit)+'</p><p>结算：'+esc(r.condition)+'</p>'+(c.notes||[]).map(n=>'<p>'+esc(n)+'</p>').join('');}).join('')+(e.damageScaling.modifiers||[]).map(m=>'<p>'+esc(m.text)+'</p>').join('');
const shell=(route,name,desc,body)=>'<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><base href="'+'../'.repeat(route.split('/').length)+'"><title>'+esc(name)+' · DUNGEKON WIKI</title><meta name="description" content="'+esc(desc)+'"><link rel="icon" href="'+D.ui.key+'"><link rel="stylesheet" href="site.css"><link rel="stylesheet" href="stats.css"><script defer src="data.js"></script><script defer src="site.js"></script><script defer src="stats.js"></script></head><body data-route="'+route+'"><div id="site"><main class="boot"><h1>'+esc(name)+'</h1><p>'+esc(desc)+'</p><p>网站 '+version+' · 游戏 '+D.version+'</p><article>'+body+'</article></main></div><div id="overlay"></div><div id="toast" role="status"></div></body></html>';
const routesFile=path.join(__dirname,'routes.json'),routes=JSON.parse(fs.readFileSync(routesFile));
for(const e of Object.values(D.entries)){
 if(e.cat==='effect'){
  const dir=path.join(site,e.route);fs.mkdirSync(dir,{recursive:true});const notes=(e.mechanicsNotes||[]).map(([label,text])=>'<h3>'+esc(label)+'</h3><p>'+esc(text)+'</p>').join('');
  fs.writeFileSync(path.join(dir,'index.html'),shell(e.route,e.name,e.desc,'<h2>伤害组成与实际加成</h2>'+staticScaling(e)+notes+'<h2>触发来源与前提</h2>'+e.effectSources.map(s=>'<p>'+staticLink(s.id)+'：'+esc(s.note)+'</p>').join('')+'<h2>满足条件后的后续效果</h2>'+(e.effectOutputs||[]).map(staticLink).join('、')));
  routes[e.route]={title:e.name,desc:e.desc};
 }
 if(e.secondaryEffects?.length){const file=path.join(site,e.route,'index.html');let html=fs.readFileSync(file,'utf8').replace(/<section data-secondary-static>[\s\S]*?<\/section>/g,'');html=html.replace('</article>','<section data-secondary-static><h2>后续衍生效果</h2><p>逐段满足触发条件后，查看对应效果的伤害与加成。</p>'+e.secondaryEffects.map(staticLink).join('、')+'</section></article>');fs.writeFileSync(file,html);}
}
const catalogRoute='enemies/effect';fs.mkdirSync(path.join(site,catalogRoute),{recursive:true});fs.writeFileSync(path.join(site,catalogRoute,'index.html'),shell(catalogRoute,D.cats.effect.name,D.cats.effect.intro,Object.values(D.entries).filter(e=>e.cat==='effect').map(e=>'<p>'+staticLink(e.id)+'：'+esc(e.desc)+'</p>').join('')));routes[catalogRoute]={title:D.cats.effect.name,desc:D.cats.effect.intro};
for(const route of ['guide/combat','guide/systems/combat']){const f=path.join(site,route,'index.html');fs.writeFileSync(f,fs.readFileSync(f,'utf8').replace('网站 1.11.2 · 游戏','网站 '+version+' · 游戏').replace('<td>精英、小首领与首领</td><td>刷普通小怪时不会直接贡献</td>','<td>'+esc(eliteRow[1])+'</td><td>'+esc(eliteRow[2])+'</td>'));}
for(const e of [elite,dodge]){const f=path.join(site,e.route,'index.html');let html=fs.readFileSync(f,'utf8').replace(/<section data-elite-notes>[\s\S]*?<\/section>/g,'');html=html.replace('</article>','<section data-elite-notes><h2>实际适用范围与计算</h2>'+e.mechanicsNotes.map(([title,text])=>'<h3>'+esc(title)+'</h3><p>'+esc(text)+'</p>').join('')+'</section></article>');if(e===elite)html=html.replace('对精英与首领提高伤害，普通小怪不享受此加成。',esc(e.desc));fs.writeFileSync(f,html);}
for(const e of Object.values(D.entries).filter(e=>e.cat==='enemy')){const f=path.join(site,e.route,'index.html');let html=fs.readFileSync(f,'utf8').replace(/<section data-monster-dodge>[\s\S]*?<\/section>/g,'');html=html.replace('</article>','<section data-monster-dodge><h2>命中与闪避</h2><p>怪物基础闪避率 '+e.dodge_bp/100+'%。普通技能每段直接伤害分别检查，必暴不能绕过。余震、普通荆棘反伤及已挂上的持续伤害不检查此项。精英、稀有、难度与等级变化不额外提升这个基础值。</p></section></article>');fs.writeFileSync(f,html);}
for(const route of ['guide/combat','guide/systems/combat']){const f=path.join(site,route,'index.html');let html=fs.readFileSync(f,'utf8').replace(/<section data-dodge-notes>[\s\S]*?<\/section>/g,'');html=html.replace('</main>','<section data-dodge-notes><h2>闪避与命中的实际判定</h2>'+dodge.mechanicsNotes.map(([t,v])=>'<h3>'+esc(t)+'</h3><p>'+esc(v)+'</p>').join('')+'</section></main>');fs.writeFileSync(f,html);}
fs.writeFileSync(routesFile,JSON.stringify(routes,null,2));fs.writeFileSync(path.join(site,'data.js'),'window.WIKI_DATA='+JSON.stringify(D)+';\n');
const pkgPath=path.join(root,'outputs/攻略站统计服务/package.json'),pkg=JSON.parse(fs.readFileSync(pkgPath));pkg.version=version;fs.writeFileSync(pkgPath,JSON.stringify(pkg,null,2)+'\n');
const docPath=path.join(__dirname,'statistics-deploy.md');let doc=fs.readFileSync(docPath,'utf8').replace('Wiki · 1.11.2','Wiki · '+version).replace(/本次网站更新：[^\n]*/,'本次网站更新：增加衍生与连锁效果图鉴，补全余震、丧钟爆鸣、护盾爆炸、独立追伤及追加施放的说明和来源。替换网站文件后保留原统计数据目录。');fs.writeFileSync(docPath,doc);
fs.writeFileSync(path.join(logs,'coverage.json'),JSON.stringify({siteVersion:version,gameVersion:D.version,...coverage},null,2));console.log(JSON.stringify({siteVersion:version,...coverage}));

// Preserve every active feature style when this update runs independently.
require('./assemble-styles.cjs')();
