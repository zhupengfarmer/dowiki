'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'..');process.chdir(root);
const dir='outputs/武僧开荒攻略';
const tables=JSON.parse(fs.readFileSync('work/attributes/parsed-tables.json','utf8'));
const zh=JSON.parse(fs.readFileSync('work/extracted/lang/zh-CN.json','utf8'));
const tr=x=>zh.src[x]||x;
const named=(type,id)=>{if(!id)return '无';let d;if(type==='sigil'){const s=tables.sigil_data.SIGILS[id];const [kind,key]=(s?.fx||'').split(':');d=kind==='u'?tables.wiki_data.UNIQUES[key]:tables.kon_data.ITEMS[key];}else d=({pet:tables.minion_data.MINIONS,bless:tables.bless_data.BLESSINGS,support:tables.skill_data.SUPPORTS})[type]?.[id];return d?.name?tr(d.name)+'（'+id+'）':id;};
const matName=k=>zh.ui['mat_'+k]||({ash:'灰烬',duskcap:'暮帽',moonpetal:'月瓣'})[k]||k;
const statText=(k,v)=>{let format=zh.ui['a_'+k];if(format)return format.replace('%s',n(k.endsWith('_bp')?v/100:v)).replace(/%%/g,'%');return (({wdmg:'武器基伤',wspd:'武器基础速度'})[k]||k)+' '+v;};
const stageSystems=require('./monk-stage-systems.cjs');
const n=x=>Number(x||0).toLocaleString('en-US',{maximumFractionDigits:2});
const names={fist:'石拳',rising:'16级转升龙',hurl:'26级转投石'};
const data=fs.readdirSync('outputs').filter(f=>/^武僧全系统-(?:fist|rising|hurl)-\d+(?:-verified)?\.json$/.test(f)).map(file=>({file,...JSON.parse(fs.readFileSync('outputs/'+file,'utf8'))}));
const table=(head,rows)=>'| '+head.join(' | ')+' |\n| '+head.map(()=> '---').join(' | ')+' |\n'+rows.map(r=>'| '+r.join(' | ')+' |').join('\n');
const skillName={mk_fist:'石拳',mk_rising:'升龙拳',mk_hurl:'掷巨石',mk_spirits:'石灵',mk_skin:'花岗岩肤',mk_golem:'石哨兵'};
const snapAt=(r,level)=>r.snapshots.find(s=>s.level===level)||(level===70&&r.final.level===69&&r.status==='normal_cleared'?r.final:null);
const ledgers=new Map();
function actionsFor(r){if(ledgers.has(r.file))return ledgers.get(r.file);const file='outputs/'+r.file.replace(/\.json$/,'-ledger.jsonl');let actions=[];if(fs.existsSync(file)){const raw=fs.readFileSync(file,'utf8'),lines=raw.split(/\r?\n/);if(r.status==='running'&&!raw.endsWith('\n'))lines.pop();actions=lines.filter(Boolean).map(x=>JSON.parse(x)).filter(x=>x.tick<=r.final.seconds*10);}ledgers.set(r.file,actions);return actions;}
const details=s=>[['普通','黄昏','血月'][s.difficulty||0],'武器穿戴等级'+s.equipment.weapon.ilvl+'／+'+(s.equipment.weapon.up||0),'伤害区间'+s.stats.dmg_min+'—'+s.stats.dmg_max,'生命'+s.stats.max_hp,'护甲'+s.stats.armor+'／魔抗'+s.stats.mres,'快照面板减伤'+n(s.stats.dr_bp/100)+'%'].join('；');
const sys=s=>'纹章'+Object.values(s.equipment).map(x=>x.bsg).filter(Boolean).length+'件；宠物'+(s.minion?named('pet',s.minion):'未获得／未出战')+'；护符'+(s.bless.map(x=>x?.bl).filter(Boolean).map(x=>named('bless',x)).join('、')||'无')+'；辅助'+(s.skill_configuration.map(x=>x.s?.[0]?.sg).filter(Boolean).map(x=>named('support',x)).join('、')||'无');
let out='# 全系统自然开荒记录\n\n本地版本0.53.142；本轮记录日期2026-12-10—2026-12-11。实际执行恢复的26份战斗与经济核心；角色从1级、0金币、正常初始装备开始。金币、草药、打造材料、纹章、辅助、宠物石与装备都由这条路线取得。没有dev、离线赠送、拍卖赠装、直接改等级／资源或挑选未来随机结果。\n\n本记录随实际运行生成，状态表是当前完成状态；“模拟小时”包含核心战斗、等波、移动、重刷、死亡复活，不包含人阅读界面与操作所花的时间。自动整备动作没有另外虚构人类操作耗时。\n\n';
out+='## 实际完成状态\n\n'+table(['路线／种子','状态','结束级','模拟小时','死亡','击杀','首次清图数'],data.map(r=>[names[r.route]+'／'+r.seed+(r.file.includes('verified')?'／独立复核':''),r.status,r.final.level,n(r.final.seconds/3600),r.final.deaths,n(r.final.kills),r.first_clears.length]))+'\n\n';
out+='三条1103路线共享开局种子，但技能、掉落、选装和随机调用随后分叉；不是严格相同装备的配对试验。每个路线只有一个自然种子，不能据此宣称全局最快BD。2707是额外独立复核，后续版本允许富余金币购买宠物，并正确保存完整随机状态；1103批次保存的state仅供检查，不作为续跑随机状态证明。2707在77.5、91.08、95.92、111.42小时保存点更新卡关控制器后继续，未保存尾段不进入最终账本；没有通过重抽挑选幸运结果。91.08小时起改进安全回刷、按受伤类型选药和卡关抽宠，95.92小时起允许强化仍在使用的旧底材，111.42小时起在血月允许武器至+9／防具至+6的有限强化，并将满级选装权重侧重当前战斗。开发期因等级判断／背包容量修正而中止的v1单独留档，没有混进正式通关数。\n\n';
out+='## 控制策略与边界\n\n普通阶段保持泰坦，10—29级石拳升华，30级起石卫；石拳主线与16升龙、26投石对比。强技保留自然练级的石灵，10级花岗岩肤、20级第二特技槽用冲锋、30级换石哨兵。没有反复换技能刷新冷却。按敌人最高等级不超过角色＋1推进，卡关退到已清且经验效率好的地图。每次升级重查装备，保留未来1—7级候选；限制重复章和固定装备，给背包留空间。\n\n药水合法升级，自动喝药阈值65%。先营火，再按实际生活节点与金币预算购买。自然纹章绑定、辅助兑换并装槽、护符分级装槽、宠物石抽取并解锁出战、补词、有限重铸、适量强化、宝石和药剂均有控制逻辑。没有掉到／资源不足时不虚构已使用；系统被纳入策略与实际得到强力随机物品是两件不同的事。详细选择见[完整成长系统](11-完整成长系统与卡关整备.md)。\n\n';
out+='## 每十级自然成长\n\n';
out+=table(['路线／种子','实际等级','累计小时','此时死亡','金币余额','累计强化尝试','累计绑定','战斗面板'],data.flatMap(r=>[10,20,30,40,50,60,70].map(l=>({l,s:snapAt(r,l)})).filter(x=>x.s).map(({l,s})=>[names[r.route]+'／'+r.seed,s.level,n(s.seconds/3600),s.deaths,n(s.gold),s.ops.upgrade||0,s.ops.sigil_bind||0,details(s)])))+'\n\n普通终图可以在69级挑战70级怪；69级通关就记录69，不直接赋等级补成70。后续难度路线会继续自然升级。\n\n';
out+='## 实际资源投入\n\n';
for(const r of data){
 const actions=actionsFor(r);
 const spent=actions.reduce((a,x)=>a+Math.max(0,x.gold_before-x.gold_after),0),mats={};for(const x of actions)for(const[k,v]of Object.entries(x.mats_after)){let d=(x.mats_before[k]||0)-v;if(d>0)mats[k]=(mats[k]||0)+d;}
 out+='### '+names[r.route]+'／'+r.seed+(r.file.includes('verified')?'独立复核':'')+'\n\n';
 const pouchGold=actions.filter(x=>x.intent.a==='pouch_open').reduce((v,x)=>v+Math.max(0,x.gold_after-x.gold_before),0);
 out+='总收入'+n(r.final.income+pouchGold)+'金＝核心累计收入'+n(r.final.income)+'＋金币袋'+n(pouchGold)+'，其中售装'+n(r.final.sold_income)+'金；实际花费'+n(spent)+'金，余额'+n(r.final.gold)+'金。金币袋不会进入核心stats.gold统计，必须另加；收入不能全部称作直接杀怪金币。\n\n';
 out+='累计消耗材料：'+(Object.entries(mats).map(([k,v])=>matName(k)+' '+n(v)).join('；')||'暂无')+'。这是动作扣除总额，已包含强化失败消耗；最终材料库存另列在原始JSON。\n\n';
 out+='实际操作：'+Object.entries(r.final.ops).filter(([k])=>['forge','upgrade','sigil_bind','stone_put','stone_redeem','minion_use','minion','pet_pull','bless_equip','gem_set','gem_buy','socket_add','potion_up','brew','life','taz_up','research'].includes(k)).map(([k,v])=>k+' '+v+'次').join('；')+'。\n\n';
 out+='最终配置：'+details(r.final)+'。'+sys(r.final)+'。\n\n';
 const w=r.final.equipment.weapon;
 out+='最终拳套：ilvl '+w.ilvl+'，基础wdmg '+(w.stats.wdmg||0)+'，强化+'+(w.up||0)+'，纹章'+(w.bsg||'无')+'。词条：'+JSON.stringify(w.stats)+'。这套是自然掉落结果，不能要求读者在同等级一定拿到。\n\n';
 const deaths=r.deaths||[];
 out+='卡关死亡'+deaths.length+'次；'+(deaths.length?deaths.slice(0,8).map(d=>d.zone+'-'+d.depth+'，'+d.level+'级，'+n(d.at/3600)+'小时').join('；'):'这轮未触发死亡整备分支，因此它不能证明“每一种卡关投入都已验证有效”')+'。\n\n';
 const bosses=r.first_clears.filter(x=>x.depth===7);
 out+=table(['难度／Boss图','角色级','累计小时','整图秒','Boss波秒','最低血%','最大记录受击','喝药','场内Boss血／基础伤'],bosses.map(x=>{const t=x.telemetry||{},boss=Object.values(t.enemies||{}).filter(e=>e.boss);return[(x.diff||0)+'／'+x.zone+'-7',x.level,n(x.at/3600),n(x.seconds),t.boss_seconds<0?'—':n(t.boss_seconds),n(t.min_hp_pct),t.max_hit??'—',t.potions??'—',boss.map(e=>e.id+':'+n(e.hp)+'／'+e.base_damage).join('；')||'未记录'];}))+'\n\n';
 out+='[原始路线记录](../'+r.file+') · [逐次资源账本](../'+r.file.replace(/\.json$/,'-ledger.jsonl')+')\n\n';
}
out+='## 如何解释这些结果\n\n固定装备对照用于比较技能组合；自然路线用于验证从零获得资源、换装和推进的可执行性。自然路线更快不只来自基本技，纹章、护符、辅助、装备差异与资源花费都参与。末血受到营火恢复影响，承伤应看每图tick末最低血与死亡；最大记录受击取eatk／hdot事件值，不等于所有伤害来源的绝对最大单次损血。技能命中伤害含过量伤害，也不覆盖全部装备触发，不能当严格有效DPS。\n\n完整血月通关只在状态明确为bloodmoon_cleared且保留难度2的10-7首通记录时成立；普通通关不能代替。没有读取线上排行榜，也没有修改线上账号、用户角色或真实存档。\n\n[资源与动作验证](../武僧全系统验证结果.json)\n';
fs.writeFileSync(dir+'/10-全系统自然开荒记录.md',out);
for(let k=1;k<=7;k++){
 const filename=dir+'/0'+k+'-'+((k-1)*10)+'-'+k*10+'级.md';let txt=fs.readFileSync(filename,'utf8');
 txt=txt.split('\n<!-- FULL-SYSTEM-APPENDIX -->')[0];
 txt=txt.replace(/\n<!-- STAGE-SYSTEMS -->[\s\S]*?<!-- \/STAGE-SYSTEMS -->\n/g,'');
 const systems='\n<!-- STAGE-SYSTEMS -->\n\n## 本段全部系统与资源操作\n\n'+table(['系统','本段执行方式'],stageSystems[k-1])+'\n\n<!-- /STAGE-SYSTEMS -->\n';
 txt=txt.replace('\n## 本段技能与操作顺序',systems+'\n## 本段技能与操作顺序');
 let append='\n<!-- FULL-SYSTEM-APPENDIX -->\n\n## 全系统自然开荒补测\n\n此处为自然掉落与真实资源的新记录，与上文固定装备对照分开计算。完整的纹章、辅助、宠物、护符、强化、打造、宝石与药剂操作见[成长系统手册](11-完整成长系统与卡关整备.md)，各路线总账见[自然开荒记录](10-全系统自然开荒记录.md)。\n\n';
 const rows=[];for(const r of data){const s=snapAt(r,k*10);if(!s)continue;const prev=k===1?null:snapAt(r,(k-1)*10);rows.push([names[r.route]+'／'+r.seed,n(s.seconds/3600),n((s.seconds-(prev?.seconds||0))/3600),s.deaths-(prev?.deaths||0),n(s.gold),details(s)]);}
 append+=rows.length?table(['路线／种子','累计小时','本十级小时','本段死亡','金币余额','装备与生存'],rows)+'\n\n':'当前没有到达本段终点的自然记录，不把固定装备结果冒充完整自刷。\n\n';
 for(const r of data){const s=snapAt(r,k*10);if(!s)continue;append+='**'+names[r.route]+'／'+r.seed+'，实际'+s.level+'级'+(s.level===69&&k===7?'普通终图通关':'')+'：** '+sys(s)+'。主石GL '+s.stones.map(x=>x?(skillName[x.sg]||x.sg)+' '+x.gl:'空').join('／')+'。材料库存：'+JSON.stringify(s.mats)+'。\n\n';
  const prev=k===1?null:snapAt(r,(k-1)*10),lower=(prev?.seconds||0)*10,upper=s.seconds*10,a=actionsFor(r).filter(x=>x.tick>lower&&x.tick<=upper),m={},by={};let spend=0,pouch=0,upSuccess=0,upFail=0;
  for(const x of a){spend+=Math.max(0,x.gold_before-x.gold_after);if(x.intent.a==='pouch_open')pouch+=Math.max(0,x.gold_after-x.gold_before);by[x.intent.a]=(by[x.intent.a]||0)+1;if(x.intent.a==='upgrade'){if(x.outcome.ok)upSuccess++;else upFail++;}for(const[key,v]of Object.entries(x.mats_after)){const diff=(x.mats_before[key]||0)-v;if(diff>0)m[key]=(m[key]||0)+diff;}}
  append+='本段实际花费'+n(spend)+'金币，金币袋收入'+n(pouch)+'；消耗'+Object.entries(m).map(([key,v])=>key+' '+n(v)).join('、')+'。强化成功'+upSuccess+'／失败'+upFail+'次，纹章绑定'+(by.sigil_bind||0)+'次，辅助装槽'+(by.stone_put||0)+'次，宝石镶嵌'+(by.gem_set||0)+'次，药剂酿造'+(by.brew||0)+'次。没有这些动作不代表界面系统未纳入，而是本段可能未获得相应物品或未达到投入条件。\n\n';
  const slots={weapon:'武器',helm:'头',shoulders:'肩',chest:'胸',gloves:'手',belt:'腰',pants:'裤',boots:'鞋',necklace:'项链',ring:'戒1',ring2:'戒2'};
  append+=table(['部位','穿戴级／强化','自然纹章／固定特效','装备词条'],Object.entries(s.equipment).map(([slot,item])=>[slots[slot]||slot,item.ilvl+'／+'+(item.up||0),item.bsg?named('sigil',item.bsg):(item.kon||item.uq||'无'),Object.entries(item.stats).map(([key,v])=>statText(key,v)).join('；')]))+'\n\n词条已按百分比转换显示；装备实际总效益另经品质、强化、技能与条件效果结算。上述表用于复查实际获得的配置，不是指定掉落清单。\n\n';
 }
 fs.writeFileSync(filename,txt+append);
}
console.log('Generated full-system report and seven stage appendices: '+data.length+' routes');
