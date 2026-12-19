'use strict';
const plans=require('./mage-plans.json'),phases=require('./mage-phases.json');
const ids=(cat,a)=>a.map(x=>cat+':'+x);
module.exports=function createGuide(D){
 const E=D.entries,existing=a=>a.filter(id=>E[id]);
 const supports={m_cinder:['sp_m_cinder_twin','sp_m_cinder_ruin'],m_rime:['sp_m_rime_twin','sp_m_rime_deadly'],m_sling:['sp_m_sling_ruin','sp_m_sling_twin'],m_arc:['sp_m_arc_arc','sp_m_arc_ruin'],m_prism:['sp_m_prism_twin','sp_m_prism_surge'],m_imps:['sp_m_imps_pack','sp_m_imps_horde'],m_pyre:['sp_m_pyre_deadly','sp_m_pyre_wide'],m_lance:['sp_m_lance_twin','sp_m_lance_haste'],m_clap:['sp_m_clap_thrift','sp_m_clap_wide'],m_surge:['sp_m_surge_ruin','sp_m_surge_deadly'],m_conv:['sp_m_conv_long_chan','sp_m_conv_wide'],m_colossus:['sp_m_colossus_pack','sp_m_colossus_haste'],m_ring:['sp_m_ring_second_field','sp_m_ring_linger'],m_storm:['sp_m_storm_pack','sp_m_storm_feral'],m_meteor:['sp_m_meteor_deadly'],m_cata:['sp_m_cata_wide','sp_m_cata_deadly'],m_ward:['sp_m_ward_renewal','sp_m_ward_fortify'],m_blink:['sp_m_blink_twin']};
 const ascOrder={sunforged:[1,3,6,8,4],rimeheart:[2,3,5,8,4],tempest:[2,4,5,7,3]};
 return {name:'法师',title:'小鬼稳循环，巨像接清场',summary:'七阶段练级与 70 后攻关：先用低消耗范围强技推进，主副星盘、技能石和资源同步成长；黄昏积累后再准备血月。',
 alternatives:[
  {title:'日铸者：默认成长路线',ids:['asc:sunforged','skill:m_imps','skill:m_colossus'],text:'基本法术挂燃烧并触发升华效果，低消耗小鬼承担范围强技，余烬巨像补持续清怪。小鬼没有法术标签，不会直接触发“法术每命中四次”的日斑；保留基本法术参与循环。'},
  {title:'霜心：连续承伤时的替代',ids:['asc:rimeheart','skill:m_lance','skill:m_ring'],text:'冰冷、冻结与冰之屏障降低推进压力。冰枪能贯穿，面对已经冰冷的目标可以冻结；冻结必暴击需要对应升华节点和实际冻结覆盖，不能当作常驻满暴击。'},
  {title:'暴风：雷系装备成型再转',ids:['asc:tempest','skill:m_arc','skill:m_clap'],text:'攻速、暴击回蓝、法力之泉支撑雷系循环。雷霆领主和风暴之怒位于最后一排，只能二选一，不能同时投入；不要为两个终点重做整套装备。'},
  {title:'法杖与魔杖：专属技能分别选择',ids:['skill:m_sling','skill:m_surge'],text:'魔杖可用法弹，法杖可用法力涌动。后者会烧掉高于最大法力 30% 的法力，可能挤压其他强技循环；拿到高底伤法杖可以先继续通用技能，不必强行转涌动。'},
  {title:'烈焰柱与汇聚：有配套再换',ids:['skill:m_pyre','skill:m_conv','sigil:l_emberglass','sigil:l_band_of_convergence'],text:'烈焰柱现耗 70 法力，烬玻璃支持其追加爆发；汇聚需要完整引导和回蓝支持。保留高等级旧石，按实际词条和石头培养选择，不能只比较技能首段倍率。'}
 ],
 phases:phases.map((p,i)=>{
  const plan=plans[p.plan],ranks={},counts={},pointOrder=[];
  plan.order.slice(0,p.level).forEach((id,j)=>{const e=E['node:'+id];if(!e)throw Error('Missing Mage talent '+id);counts[e.board]=(counts[e.board]||0)+1;ranks[id]=(ranks[id]||0)+1;if(i===0||i===7||phases[i-1].plan!==p.plan||j>=i*10)pointOrder.push({id:'node:'+id,rank:ranks[id],level:j+1});});
  const used={},specialOrder=plan.specials.filter(id=>{const board=E['node:'+id].board,cap=board===plan.boards[0]?Math.floor((counts[board]||0)/15):(counts[board]||0)>=15?1:0;if((used[board]||0)>=cap)return false;used[board]=(used[board]||0)+1;return true;}).map(id=>'node:'+id);
  const ap=[20,30,40,55,70].filter(l=>l<=p.level).length,seq=p.ascOrder||ascOrder[p.asc];
  const stageSigils=existing(ids('sigil',p.sigils||['l_emberglass','l_trinity_seal','l_stormcoat','l_sash_of_the_stormcell'])).filter(id=>(E[id].level||0)<=p.level);
  const systems=[
   {title:'辅助与技能石',ids:existing(ids('support',p.level<40?[]:['sp_m_imps_pack','sp_m_colossus_pack','sp_m_ward_renewal'])),notes:[p.level<40?'40 级前先培养已装备主石，不为未来辅助预留空技能栏。':'每个技能只有一个辅助槽。先提升主输出，图中“或”是替代方案，不能同时装入。','相同技能的新石等级低时先保留旧石；准备转流派时在低压力图培养备用石。辅助也要核对可用等级、技能家族与实际效果。']},
   {title:'宠物、伙伴与升星',ids:existing(ids('minion',i===7?['void_bat','stone_golem']:['stone_golem','slime','cave_bat'])),notes:[i===7?'需要持续回复时留意虚空蝙蝠的暴击吸血；没有它就先保留已有回复伙伴与防护配置，在黄昏继续积累。':'先让现有可用宠物出战，按当前缺口选防护、回复或输出伙伴；不把稀有高星宠当开荒起点。','先用已获得的宠物资源；重复获取按系统升星，上限 5 星。金币优先关键成长与补给，有稳定余量才抽取，不能用随机抽取替代当前武器升级。']},
   {title:'护符与成长槽位',ids:existing(ids('bless',p.level<40?['pyre','glacier']:['pyre','glacier','stormcell','leech'])),notes:['护符栏在 10／40／55／70 级逐步开放，先填已开放栏；按所用技能和缺口选，不提前算未开放槽位。','冰川纹章配冰枪与霜域，雷云纹章配雷云与电弧，火葬纹章提高燃烧持续伤害。只有主力确实利用对应效果时才换；命中回复和吸血短缺时优先保住续航。']},
   {title:'强化、开孔与宝石',ids:existing(ids('gem',p.level<30?[]:['sapphire1','amethyst1','diamond1','ruby1'])),notes:[p.level<30?'30 级前不规划成套宝石，先换高底伤武器和合用装备。':'现成孔先利用：防具蓝宝石补生命、紫水晶补智力；饰品钻石补物抗，其余按火／冰／雷／毒／奥术伤害选择。',p.forge,'武器强化优先。先确认底材能继续使用，再付开孔和绑定费用；拆宝石要 10,000 金币且旧宝石销毁，不反复拆低级过渡装。']},
   {title:'药水、草药与药剂',ids:existing(ids('material',i<6?['bloodroot','elixir-insight','elixir-vigor']:['bloodroot','elixir-ward_physical','elixir-wrath'])),notes:['5／15／25／35／45／55／65 级检查药水升级。自动喝药先设约 65%，再按最大单次掉血和剩余瓶数调整；致死的一击无法靠事后喝药挽回。','草药先留下一档药水升级和必要补给，再酿药剂；同一时间只能生效一种。',i<6?'能稳定刷图才用经验药剂；特定伤害导致死亡时，换对应抗性或生命药剂。':'70 后换掉经验药剂。按当前地图选抗性药剂；已经能稳定打完，再考虑伤害药剂。']},
   {title:'生活树、战利品与巅峰',ids:existing(ids('life',['ls0','ls4','ls14','ls35'])),notes:['先沿前置点营火、经验和资源处理节点；金币不足时优先能立即解决推进问题的节点。70 后经验向投入让位于有效伤害与生存缺口。','每轮收取战利品，保留成熟主石、关键纹章、备用底材；淘汰装备按金币或灰烬缺口出售／分解。连续死亡或半图耗完药，回最近稳定图积累。','开启已解锁的纹章／护符自动入库，保持仓库容量。满包时部分掉落会丢失；先锁住核心纹章，再考虑 100 枚同阶闲置纹章随机升阶。']}
  ];
  return {...p,steps:p.actions.map(x=>x[0]),actions:p.actions.map(([text,refs])=>({text,ids:existing(refs)})),verdictIcons:['asc:'+p.asc],asc:'asc:'+p.asc,
   ascNodes:ids('ascnode',['as_'+p.asc+'_0',...seq.slice(0,ap).map(n=>'as_'+p.asc+'_'+n)]),ascNotes:[p.ascNotes||'10 级取得免费核心；20／30／40／55／70 级按图示顺序追加升华点。最后一排的两个节点互斥。','职业效果按技能实际标签触发。小鬼和巨像带召唤标签，不能把“法术命中”限定效果算进它们每一段伤害。'],
   skills:p.skills.map(x=>x?{id:'skill:'+x}:null),supports:p.skills.map(x=>!x||p.level<40?[]:existing(ids('support',supports[x]||[])).filter(id=>E[id].level<=p.level)),
   boards:plan.boards.map((b,j)=>j===0||counts[b]?b:null),nodes:Object.entries(ranks).map(([id,rank])=>({id:'node:'+id,rank})),specialOrder,pointOrder,
   starNote:'主盘先按顺序投入；主盘 15 点、总投入 30／50 点后依次开放副盘栏位。普通点与特殊节点分别照图选择。换盘阶段列出完整重排点序，70 级合计只有 70 个普通点，不额外假设所有副盘都投满。',
   stats:['wdmg','int','strong_bp','aspd_bp','dmg_bp','loh','hp','cdr_bp'],
   gear:[{title:'主武器：先底伤，再看循环',ids:['stat:wdmg','stat:int','stat:strong_bp','stat:manaregen'],notes:p.gear},
    {title:'头盔、胸甲、裤子、肩甲',ids:['stat:hp','stat:dr_bp','stat:armor','stat:mres','stat:loh'],notes:['生命保证药水冷却期间不被击杀，护甲与魔抗分别处理物理与元素承伤；一般减伤结算上限 65%。能稳定打完整图后，新增资源优先投入输出。']},
    {title:'手套与鞋子',ids:['stat:aspd_bp','stat:crit_bp','stat:move_bp','stat:loh'],notes:['手套选有效输出与命回，鞋子兼顾移动和防护。攻速上升后同时检查法力；基本技变多、强技变少时先补回蓝／减耗。']},
    {title:'腰带、项链与双戒指',ids:['stat:int','stat:hp','stat:res_physical_bp','stat:boss_bp'],notes:['饰品按区域伤害补抗性，保留智力、首领与覆盖率高的条件增伤。普通 6 区起物理攻击也可附带区域元素；不要只靠物抗应付后期。']},
    {title:'按伤害来源选词条',ids:['stat:strong_bp','stat:special_bp','stat:dmg_fire_bp','stat:boss_bp'],notes:['小鬼主要看强技、火伤、召唤与通用增伤；巨像是召唤绝技，强技增伤不会同步提高巨像。混合技能保留通用、暴击和状态目标词条，不能用一个元素属性代表全部输出。']}],
   sigils:[{ids:stageSigils,text:p.sigilNote||'图中是应保留的配套效果，按已拥有与技能适配选择；不要求凑齐。换技能前检查绑定是否仍然服务主力，同名效果不叠加。'},
    {ids:existing(ids('sigil',p.level>=40?['l_crown_of_the_vigil','l_battlescarred_harness','l_coil_of_the_leviathan']:[])),text:'通用防护与循环效果用于修复当前缺口；确认部位、职业与底材适配后再绑定，保留可用旧装备。'}],
   budget:[{title:'金币先解决卡点',ids:existing(['material:gold']),notes:[p.forge,'药水与补给 → 关键成长与主武器 → 必要孔位和绑定 → 有余量再重洗或抽宠物。每次只处理一个低效部位，不把钱一次花空。']},{title:'打造材料分开安排',ids:['material:small_taz','material:ash','material:dawnflame'],notes:['小塔兹留给有效底材加词条与重洗，灰烬用于打造与开孔，强化材料先给主武器。购买传奇纹章每次 2 火焰塔兹且随机，不能挤占必要强化和药水预算。']},{title:'草药与长期积累',ids:['material:bloodroot'],notes:['先保下一档药水与对应抗性药剂；掉落变少时不按首领必掉多件装备预支资源。稳定图的实际金币、材料和经验收益优先。']}],systems,
   adjust:[{title:'本阶段卡点',ids:existing(ids('skill',p.level>=38?['m_ward','m_blink']:['m_ring'])),text:p.adjust},{title:'输出与承伤分开处理',ids:['stat:hp','stat:manaregen','stat:boss_bp'],text:'单次致死先补生命和对应防御；持续掉血补命回、秒回与药水；法力断档补循环；能站住但首领回血则补有效输出。远程职业同样要承受怪群与投射物。'}]
  };
 })};
};
