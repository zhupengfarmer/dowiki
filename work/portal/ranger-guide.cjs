'use strict';
const plans=require('./ranger-plans.json'),phases=require('./ranger-phases.json');
module.exports=function(D){
 const E=D.entries,ids=(cat,a)=>a.map(x=>cat+':'+x).filter(id=>E[id]);
 const supports={r_quick:['sp_r_quick_twin','sp_r_quick_ruin'],r_split:['sp_r_split_arc','sp_r_split_twin'],r_thorn:['sp_r_thorn_twin','sp_r_thorn_affliction'],r_gale:['sp_r_gale_twin','sp_r_gale_ruin'],r_ballista:['sp_r_ballista_feral','sp_r_ballista_thrift'],r_ballista_poi:['sp_r_ballista_feral','sp_r_ballista_thrift'],r_dead:['sp_r_dead_twin','sp_r_dead_devour'],r_keg:['sp_r_keg_second_field','sp_r_keg_haste'],r_hail:['sp_r_hail_twin','sp_r_hail_thrift'],r_sting:['sp_r_sting_twin','sp_r_sting_affliction'],r_hawk:['sp_r_hawk_pack','sp_r_hawk_enduring'],r_quarry:['sp_r_quarry_haste','sp_r_quarry_ruin'],r_bear:['sp_r_bear_pack','sp_r_bear_enduring'],r_rain:['sp_r_rain_second_field','sp_r_rain_linger'],r_decoy:['sp_r_decoy_renewal','sp_r_decoy_lasting']};
 const order={windrunner:[2,4,5,7,3],beastmaster:[1,3,6,7,2],venomstalker:[2,3,5,7,1]};
 return {name:'游侠',title:'弩车起步 → 逐风齐射',summary:'弓箭游侠七阶段升级与 70 后攻关。先培养能稳定清完整图的技能组合；生存够用后把金币和材料投向武器与有效输出。',
 alternatives:[
  {title:'逐风者：升级主线',ids:ids('asc',['windrunner']).concat(ids('skill',['r_split','r_hail','r_rain'])),text:'碎裂箭和疾风箭清场，成熟齐射负责多段输出，荆棘雨持续覆盖，树人补范围打击。投射物命中参与升华循环；火药桶和弩车没有投射物标签，不把额外箭矢算进它们的每段伤害。'},
  {title:'驯兽师：弩车与召唤过渡',ids:ids('asc',['beastmaster']).concat(ids('skill',['r_ballista','r_hawk','r_bear'])),text:'弩车 35 点消耗，单次重弩箭后消失，可用于早期低耗循环。驯兽师的召唤增伤有效；增加召唤物攻击频率或持续时间不会让这次性弩车持续驻场。已有成熟弩车石可保留，树人和天空猎手再受益于持续召唤配套。'},
  {title:'毒猎者：有持续毒素再接引爆',ids:ids('asc',['venomstalker']).concat(ids('skill',['r_thorn','r_rain','r_sting','r_ballista_poi'])),text:'26 级刺头箭、30 级荆棘雨建立毒素来源，48 级毒蛇之吻消耗已有毒素的剩余伤害并引爆，再留下三层。毒素弩车的伤害类型是毒素，本身不自带必定中毒；是否叠层另看升华与实际效果。新毒蛇石未成熟时继续旧强技。'},
  {title:'齐射培养与火药桶备用',ids:ids('skill',['r_hail','r_keg','r_quarry']).concat(ids('bless',['fletcher'])),text:'32 级开始培养齐射，成熟且资源接得上再替换旧强技。八箭随机分配，单个首领可承受多箭；命中已标记目标每箭返还 3 点资源。箭匠护符与箭袋背短衣实际获得后再算额外箭数；火系配装或成熟火药桶仍可继续使用。'},
  {title:'致命瞄准：保留单体配套',ids:ids('skill',['r_dead','r_quick','r_quarry']).concat(ids('sigil',['l_hawkeye_loop','m_marksmans_verdict','m_briarsong'])),text:'消耗目标标记，每层提高伤害。主打它时需要持续标记和成熟技能石；神话追射与荆棘之歌属于拿到后再评估的转型条件，普通开荒不预设拥有。精英和首领变快后还要确认怪群清理没有明显拖慢。'}
 ],phases:phases.map((p,i)=>{
  const plan=plans[p.plan],ranks={},counts={},pointOrder=[];
  plan.order.slice(0,p.level).forEach((id,j)=>{const e=E['node:'+id];if(!e)throw Error('Ranger node '+id);ranks[id]=(ranks[id]||0)+1;counts[e.board]=(counts[e.board]||0)+1;if(i===0||i===7||phases[i-1].plan!==p.plan||j>=i*10)pointOrder.push({id:'node:'+id,rank:ranks[id],level:j+1});});
  const used={},specialOrder=plan.specials.filter(id=>{const board=E['node:'+id].board,cap=board===plan.boards[0]?Math.floor((counts[board]||0)/15):(counts[board]||0)>=15?1:0;if((used[board]||0)>=cap)return false;used[board]=(used[board]||0)+1;return true;}).map(id=>'node:'+id);
  const ap=[20,30,40,55,70].filter(l=>l<=p.level).length,seq=p.ascOrder||order[p.asc];
  const systems=[
   {title:'辅助与技能石',ids:ids('support',p.level>=40?['sp_r_hail_twin','sp_r_hail_thrift','sp_r_rain_second_field','sp_r_bear_pack']:[]),notes:[p.level<40?'先培养正在使用的主石，辅助 40 级开放后再安排。新技能刚解锁时，先比已培养技能石的实际表现。':'每技只有 1 个辅助槽。齐射优先双重打击，缺资源时用节用；荆棘雨用第二区域补覆盖，树人按已有辅助选择。火药桶备用时另配对应辅助。','本页技能配置是阶段末目标；操作清单标明中途解锁顺序。切换前保留旧石，在稳定图练备用石，避免整套换成低等级新石。']},
   {title:'宠物、伙伴与升星',ids:ids('minion',i===7?['void_bat','stone_golem','cave_bat']:['stone_golem','slime','cave_bat']),notes:['先让已拥有的宠物出战，回复不足选回复，连续承伤选防护，能够稳定清图后再换输出。重复宠物用于升星，上限 5 星。','天空猎手和树人守卫是技能召唤物，与出战宠物分别配置；驯兽师的宠物效果和召唤效果也要分别核对。','先用宠物石和现有资源。金币不足先换武器、升药水；高星稀有伙伴是后续积累目标，不是开荒前提。']},
   {title:'护符与开放槽位',ids:ids('bless',p.level<30?['huntmark','falconer']:['huntmark','fletcher','toxin','venombrand']),notes:['护符栏在 10／40／55／70 级逐步开放。先填已开放栏，保留当前有效的回复或伤害效果，不提前计算后续槽位。','猎印用于标记与暴击；箭匠只强化碎裂箭和八重齐射。毒素护符、毒印要有实际中毒来源；驯鹰人只在天空猎手仍上场时保留。不同流派不要照搬全部图标。']},
   {title:'强化、开孔与宝石',ids:ids('gem',p.level>=30?['topaz1','sapphire1','diamond1','ruby1']:[]),notes:[p.forge,'主武器强化优先，强化上限 +12；过渡装按下一次换装时间控制投入。防具黄玉补敏捷，蓝宝石补生命；饰品钻石补物抗，其余宝石按地图元素选择。','优先利用已有孔。长期底材才集中开孔和绑定；拆除一颗宝石要 10,000 金币且旧宝石销毁，低级装不反复拆换。']},
   {title:'药水、草药与药剂',ids:ids('material',i<6?['bloodroot','elixir-insight','elixir-vigor']:['bloodroot','elixir-ward_physical','elixir-wrath']),notes:['5／15／25／35／45／55／65 级检查药水升级。自动喝药先设约 65%，再按最大单次掉血与全图剩余瓶数调整；致死的一击不能靠事后喝药补救。','同一时间只用一种药剂。升级时能稳定刷图才喝经验药；被特定伤害卡住，换对应抗性或生命药。70 后换下经验药，站稳后再改伤害药。','草药优先留下一档药水升级与必要补给；半图耗完药或反复死亡就先退回稳定图，处理输出、回复或单次承伤缺口。']},
   {title:'生活树、掉落与巅峰',ids:ids('life',['ls0','ls4','ls14','ls35']),notes:['生活先营火及前置，再按经验、金币、材料与背包缺口分配。70 后把经验方向让给当前攻关需要，巅峰也按有效输出和生存缺口投入。','每轮整理战利品，保留成熟技能石、关键纹章与备用底材；淘汰装备缺金币就卖，缺灰烬就分解。开启已解锁的纹章／护符自动入库并留足容量，满包可能丢失掉落。','先锁住主力和备用纹章，再用 100 枚同阶闲置纹章随机升阶。结果不能指定，不为合成把当前可用效果全部消耗。']}
  ];
  let defensiveStars=null;
  if(p.level>=30&&p.plan!=='hunt_guard'){const a=plans.hunt_guard,ar={},ac={},pointOrder=[];a.order.slice(0,p.level).forEach((id,j)=>{ar[id]=(ar[id]||0)+1;const bd=E['node:'+id].board;ac[bd]=(ac[bd]||0)+1;pointOrder.push({id:'node:'+id,rank:ar[id],level:j+1});});const au={},specials=a.specials.filter(id=>{const bd=E['node:'+id].board,cap=bd===a.boards[0]?Math.floor((ac[bd]||0)/15):(ac[bd]||0)>=15?1:0;if((au[bd]||0)>=cap)return false;au[bd]=(au[bd]||0)+1;return true;}).map(id=>'node:'+id);defensiveStars={plan:'hunt_guard',boards:a.boards.filter(b=>ac[b]),nodes:Object.entries(ar).map(([id,rank])=>({id:'node:'+id,rank})),pointOrder,specials};}
  return {...p,defensiveStars,steps:p.actions.map(x=>x[0]),actions:p.actions.map(([text,refs])=>({text,ids:refs.filter(id=>E[id])})),verdictIcons:['asc:'+p.asc],asc:'asc:'+p.asc,
   ascNodes:ids('ascnode',['as_'+p.asc+'_0',...seq.slice(0,ap).map(n=>'as_'+p.asc+'_'+n)]),ascNotes:[p.ascNotes||'10 级选升华核心；20／30／40／55／70 级按图示顺序追加。最后一排只能二选一。', '升华按实际标签触发：弩车是召唤强技，射击技能才有投射物效果。击杀回血只在有怪可杀时有效，不能当作单首领常驻回复。'],
   skills:p.skills.map(x=>x?{id:'skill:'+x}:null),supports:p.skills.map(x=>!x||p.level<40?[]:ids('support',supports[x]||[]).filter(id=>E[id].level<=p.level)),
   boards:plan.boards.map((b,j)=>j===0||counts[b]?b:null),nodes:Object.entries(ranks).map(([id,rank])=>({id:'node:'+id,rank})),specialOrder,pointOrder,
   starNote:'按图序投入普通点与特殊点。主盘 15 普通点后开放第一副盘，总普通点 30／50 后开放后两栏。70 级合计只有 70 个普通点；未投入的副盘不计效果。切盘阶段显示完整重排顺序。',
   stats:['wdmg','dex','dmg_bp','aspd_bp','loh','hp','boss_bp','cdr_bp'],
   gear:[{title:'弓：底伤与循环先行',ids:ids('stat',['wdmg','dex','dmg_bp','manaregen']),notes:p.gear},
    {title:'防具：只补到能稳定打完整图',ids:ids('stat',['hp','dr_bp','armor','mres','loh']),notes:['生命先防止药水冷却期被击杀，护甲与魔抗分别处理物理和元素伤害；一般减伤结算上限 65%。远程也会受投射物、怪群和区域附伤，不能只堆闪避。']},
    {title:'手套与鞋子：行动和回复',ids:ids('stat',['aspd_bp','crit_bp','move_bp','loh']),notes:['手套兼顾有效输出和命回，鞋子保留移动与必要防护。攻速上升后检查资源恢复，强技释放变少就先修回蓝、减耗或技能组合。']},
    {title:'腰带、项链与双戒指：对应地图',ids:ids('stat',['dex','hp','res_physical_bp','boss_bp']),notes:['普通 6 区起物理攻击也可能附带区域元素；8 区注意雷、9 区注意毒、10 区注意奥术并检查火焰来源。抗性按真实承伤补，不为单个首领拆掉整图防护。']},
    {title:'词条要覆盖实际伤害来源',ids:ids('stat',['strong_bp','special_bp','dmg_physical_bp','dmg_poison_bp']),notes:['疾风箭、齐射与树人主要是物理；齐射看强技与投射物，树人看召唤与绝技，荆棘雨另看毒伤、绝技和范围。火药桶备用时对应火伤与强技。先比较通用、敏捷及覆盖率高的条件增伤，不用一个元素代表全套输出。']}],
   sigils:[{ids:ids('sigil',p.sigils||[]).filter(id=>(E[id].level||0)<=p.level),text:p.sigilNote||'这些是拿到后保留的配套效果，不要求凑齐。先确认部位、职业与当前技能，再绑定到能继续使用的底材。'},
    {ids:ids('sigil',p.level>=40?['l_crown_of_the_vigil','l_battlescarred_harness','l_coil_of_the_leviathan']:[]),text:'承伤或循环缺口先用合适的通用效果修复。原初、神话作为后续转型条件，不加入新号必备清单；同名特效不叠加。'}],
   budget:[{title:'金币：补给与主武器先',ids:ids('material',['gold']),notes:[p.forge,'药水与补给 → 主武器和关键成长 → 必要绑定及孔位 → 有余量再重洗、抽宠物。只处理当前低效部位，不一次花空。']},
    {title:'材料：保留下一次成长',ids:ids('material',['small_taz','ash','dawnflame']),notes:['小塔兹用于有效底材加词条和少量重洗；灰烬留打造与开孔；强化材料先给主武器。买传奇纹章每次 2 火焰塔兹且随机，不挤占武器与药水预算。']},
    {title:'草药与刷图：比较整轮收益',ids:ids('material',['bloodroot']),notes:['先保下一档药水与攻关药剂。缺经验刷能快清的稳定图，缺钥匙刷能稳定通过的小首领；不按首领必掉多件装备预支金币和材料。']}],systems,
   adjust:[{title:'本阶段卡点',ids:ids('skill',p.level>=38?['r_decoy','r_rain']:['r_snare','r_hawk']),text:p.adjust},{title:'把卡点分清再花资源',ids:ids('stat',['hp','loh','manaregen','boss_bp']),text:'单次致死补生命与对应防御；持续掉血补命回、秒回和药水；资源断档修循环；能活但首领回血就补有效输出。生存已经够用时，新增资源回到武器、技能石和伤害。'}]
  };
 })};
};
