'use strict';
const plans=require('./elementalist-plans.json');
const skill=x=>'skill:'+x,ids=(cat,a)=>a.map(x=>cat+':'+x);
const phases=[
 {range:'0–10',title:'火花起步，先开范围清怪',level:10,plan:'sage',asc:'blightfrost',skills:['el_spark','el_wisps','el_ring',null],
  verdict:'先用轮转火花积攒以太，5 级装范围强技，10 级选择疫霜。开局按实际掉落换高底伤武器，先把技能栏开放，不等传奇装备。',
  actions:[['1–4 级保留初始火花。拾取装备后先比较武器底伤、智力和攻击速度，淘汰装备及时处理。',['skill:el_spark','stat:wdmg','stat:int']],['5 级开放强技栏，装以太软泥；已有熔岩爆发也可继续用。先用现成技能，不为换流派反复刷石头。',['skill:el_wisps','skill:el_erupt']],['10 级选择疫霜并装四季之环。若已获得钢铁或疫病软泥变体，可替换强技；未拿到就保留原石。',['asc:blightfrost','skill:el_ring','skill:el_wisps_phy','skill:el_wisps_poi']]],
  gear:['不按颜色硬换武器：底伤和有效属性优先。普通、魔法装备同样能推进。','不锁定魔杖；法杖掉落更好就用法杖。此阶段技能均不要求特定杖型。'],forge:'低级装备更新快，不进行成套重洗；金币先留给后续必要成长。',
  adjust:'若范围强技一直不放，先检查技能是否装进强技栏、等级是否足够、以太是否够用。遇到连续死亡，回上一张能稳定清完的图换装备。'},
 {range:'10–20',title:'疫霜挂状态，魔杖可换双子',level:20,plan:'sage',asc:'blightfrost',skills:['el_twin','el_wisps_poi','el_ring','el_ward'],
  verdict:'疫霜是本阶段的默认升华。16 级有合适魔杖再换双子火花；没有魔杖或旧火花石等级明显更高，就继续火花。20 级把护盾放进第二绝技栏。',
  actions:[['用四季之环覆盖怪群，配合火花挂冰冷、中毒和元素印记。疫病软泥没掉落时保留原软泥或熔岩爆发。',['skill:el_ring','skill:el_spark','skill:el_wisps_poi']],['16 级检查武器类型；双子只适配魔杖。不要为了开双子把高底伤法杖换成明显更弱的魔杖。',['skill:el_twin','stat:wdmg']],['20 级开放第二绝技栏，加入棱彩护盾；第一升华点取毒霜。两栏已满后再评估替换，不为新技能腾空输出栏。',['skill:el_ward','ascnode:as_blightfrost_1']]],
  gear:['智力和底伤保持领先，补少量生命与命中回复。能稳定活到清场后，再追加攻速。','有冰、毒增伤可以用；不要把所有火伤和通用增伤洗掉，混合元素仍会造成实际伤害。'],forge:'优先换底材，保留有效主属性；不用金币抽宠物补开荒配置。',
  adjust:'护盾在生命低于 75% 时才满足使用条件。装备了却没有立即出现屏障，不代表技能失效；突发伤害过高时先补生命和防御。'},
 {range:'20–30',title:'补第一处防护，再保持推进',level:30,plan:'sage_guard',asc:'blightfrost',skills:['el_twin','el_wisps_fir','el_ring','el_ward'],
  verdict:'默认保留双子／火花、范围强技、四季之环与护盾；出现中期承伤压力时，把第一副盘换成铁皮者并投满 15 点。能稳定清图才继续堆输出。',
  actions:[['保留四季之环与护盾。22 级活焰可用于压力较小的刷图，代替护盾前先确认药水不会在半图前耗尽。',['skill:el_ring','skill:el_ward','skill:el_flame']],['炽焰软泥拿到且石头等级跟得上时换用；没有则保留现有范围强技。若持法杖，基本技继续火花或霜火箭。',['skill:el_wisps_fir','skill:el_spark','skill:el_frostfire']],['30 级先拿铁皮者的生命转防御特殊节点，再检查宝石和饰品抗性；第二升华点取冻疮。',['node:sp_titan_ironhide_2','ascnode:as_blightfrost_3']]],
  gear:['先修复容易被连续击杀的生命、防御缺口，再提升攻速与主属性。命中回复对多段、范围命中很有用。','开始保留高底伤、智力、通用增伤、范围强技相关词条的替换底材；其他职业底材重洗前先看主属性池。'],forge:'30 级开启宝石后，优先用现成孔。确定能用一段时间的武器再小幅强化；短期过渡装备不追高强化。',
  adjust:'打首领前就掉血过快，先补铁皮副盘、生命和命回；首领能扛住但打得慢，再补武器和智力。不要靠反复死亡赌一次通过。'},
 {range:'30–40',title:'雷雹开放，按血线保留护盾',level:40,plan:'sage',asc:'blightfrost',skills:['el_twin','el_wisps_fir','el_ring','el_hail'],
  verdict:'装备防护达标时，用四季之环＋雷雹加速清怪，贤者配奥术师、逐风者推进；压力较大则保留护盾和铁皮副盘。炽焰软泥仍是可用的强技，不必追新换石。',
  actions:[['35 级前后整理一次装备。先换明显落后的武器，再修补生命与当前地图的主要抗性。',['stat:wdmg','stat:hp','stat:res_physical_bp']],['38 级获得雷雹后，默认与四季之环组合；如果替下护盾后药水明显吃紧，就换回护盾，不硬凑双伤害绝技。',['skill:el_hail','skill:el_ring','skill:el_ward']],['40 级升华取脆化。开始检查可用辅助石；只装与技能匹配的辅助，一个技能只有一个辅助槽。',['ascnode:as_blightfrost_5','support:sp_el_twin_twin','support:sp_el_wisps_pack']]],
  gear:['稳定清图时，优先底伤、智力、攻速、当前主力技能类别增伤；没有承伤余量时先补防护。','炽焰软泥带召唤标签，却没有法术标签。只提高法术的节点不能直接提高它，按实际标签选择特效。'],forge:'建议在 35–40 级更换明显落后的部位；只对长期使用的底材开孔或重洗一两个低效词条。',
  adjust:'双伤害绝技清图快，但不适合所有掉落。若出门数波就用完药，退回护盾配置；若完整清图仍有余药，再恢复输出绝技。'},
 {range:'40–50',title:'轨道挂四元素，汇流接清场',level:50,plan:'sage',asc:'blightfrost',skills:['el_orbs','el_conflux','el_hail','el_ward'],
  verdict:'42 级元素轨道成为默认基本技；48 级有元素汇流且石头等级跟上时，用来覆盖怪群。护盾与雷雹兼顾清场和稳定，不要求同时装备四个辅助。',
  actions:[['42 级装元素轨道，保留原基本技石以便回退。四颗宝珠依次提供火、冰、电、毒，不必只堆一种元素。',['skill:el_orbs','skill:el_twin']],['48 级获得汇流后，与原高等级炽焰软泥／熔岩爆发实际比较；新石等级低时先保留旧强技。',['skill:el_conflux','skill:el_wisps_fir','skill:el_erupt']],['绝技先用雷雹＋护盾。范围清怪压力不大且血线稳定，再换四季之环；遇到近身怪群可回铁皮副盘。',['skill:el_hail','skill:el_ward','skill:el_ring','board:titan_ironhide']]],
  gear:['伤害主要由高底伤、智力、多段命中与有效增伤共同提供；不要只看反应伤害。','饰品按承伤类型补抗性，防具用生命或智力宝石；换孔位时先核对宝石在该部位的效果。'],forge:'45–50 级对一套可继续用的底材做一次整理：换低底伤武器，绑定适配纹章，再补必要孔与强化。不要为过渡件刷满词条。',
  adjust:'汇流换上后强技频率下降，先看以太是否见底。清明护符、贤者特殊节点、回蓝词条可先解决循环，再考虑加攻速。'},
 {range:'50–60',title:'保持练级效率，火系强技可回归',level:60,plan:'sage',asc:'blightfrost',skills:['el_orbs','el_erupt','el_ring','el_ward'],
  verdict:'默认继续疫霜，元素轨道＋熔岩爆发，保留四季之环与护盾。火伤、强技增伤较高时这套更合适；汇流等级与装备更成熟时可继续汇流，不必频繁洗升华。',
  actions:[['比较高等级熔岩爆发与汇流。火伤、燃烧目标增伤和强技词条较多时，优先保留熔岩爆发。',['skill:el_erupt','skill:el_conflux','stat:strong_bp','stat:vs_burn_bp']],['55 级取得第四升华点，按图中顺序取瘟疫新星。继续用已有石头升级，不把低等级新石当作面板升级。',['ascnode:as_blightfrost_8']],['先推进能稳定通过的普通图；卡住就回最近稳定关换装备。等级未到 70 时，不为了进入黄昏放弃当前高效练级图。',['stat:xp_bp','life:ls4','material:elixir-insight']]],
  gear:['先维持生命、命回、药水和对应抗性，再提高主属性、强技增伤与攻速。','技能等级、技能类别、目标条件与元素增伤要搭配；同组词条已经很高时，不要为同组小提升牺牲核心属性。'],forge:'55–60 级仅在卡关或武器明显落后时集中打造。强化先给主武器，其次给能修复生存缺口的部位。',
  adjust:'怪群能过、首领死：保留护盾，检查首领技能的伤害类型。首领能过、怪群死：补范围覆盖、命回和近身防御，不只堆首领减伤。'},
 {range:'60–70',title:'稳定冲 70，成装后再切棱彩',level:70,plan:'sage',asc:'prismatist',skills:['el_orbs','el_erupt','el_ring','el_ward'],
  verdict:'60–69 级先沿用成熟疫霜；70 级装备与循环跟上后，再切棱彩师配轨道、熔岩爆发、四季之环、护盾。目标是持续获得经验，不能靠死亡快来判断刷图快。',
  actions:[['60–69 级保留上一阶段升华与高等级技能。按实际每轮经验、时间与死亡情况选择普通图，不把单次大伤害当效率。',['asc:blightfrost','stat:xp_bp']],['70 级再按本页图示切棱彩师；普通图可用轨道、熔岩爆发、四季之环与护盾。雷雹可在对应装备成熟且存活稳定时替换环。',['asc:prismatist','skill:el_orbs','skill:el_erupt','skill:el_ring','skill:el_ward']],['达到 70 后换掉经验药剂与纯经验向护符，准备黄昏。黄昏并非普通图顺延的同等强度，先完成第一轮抗性与回复整理。',['material:elixir-wrath','material:elixir-ward_physical','bless:rotbound']]],
  gear:['70 前仍以经验效率为目标；70 后不再为经验牺牲伤害与防护。','保住智力、高底伤、足够以太回复与命回。不要把通用减伤堆过上限后继续牺牲输出。'],forge:'65–70 级保留高等级底材和适配传奇纹章，等 70 后集中整理。先保证升级完成，再追成套词条。',
  adjust:'切棱彩后若清图反而变慢，先检查技能石等级、资源循环和四元素覆盖；装备未成熟可继续疫霜，不为“70 级毕业”标签硬换。'},
 {range:'70＋',title:'棱彩吸血成型，再推血月',level:70,plan:'titan_ward',asc:'prismatist',skills:['el_orbs','el_erupt','el_hail','el_ward'],
  verdict:'成型后采用棱彩师＋元素轨道＋熔岩爆发，雷雹与护盾辅助清图，泰坦主盘补承伤，虚空蝙蝠提供暴击吸血。此路线有明确装备和伙伴条件；尚未取得吸血伙伴时先在黄昏积累，不能保证刚到 70 就能通关。',
  actions:[['先完成黄昏和高等级底材积累。进入本页血月配装时，按完整点序换泰坦主盘、铁皮者、主宰和攻城师；不用升级期的贤者盘直接套这套参考。',['board:titan','board:titan_ironhide','board:titan_juggernaut','board:artificer_siegewright']],['先准备虚空蝙蝠，再按参考补生命和物理抗性。它是本套持续回复的关键：没有伙伴时不要只照抄技能和纹章就硬冲；水蛭雕文可作为另一种吸血来源，但应重新检查整图承伤。',['minion:void_bat','bless:leech','stat:crit_bp','stat:hp','stat:res_physical_bp']],['保留高等级主石：参考为轨道 20、熔岩爆发 18、雷雹 20、护盾 17；强技辅助用双重打击。其他辅助有适配再加，本套不要求四个辅助都毕业。',['skill:el_orbs','skill:el_erupt','support:sp_el_erupt_twin','skill:el_hail','skill:el_ward']],['防具 5 个孔用三阶蓝宝石，项链和两枚戒指用三阶钻石；武器保持现有有效伤害宝石。使用物理抗性药剂、当前高档药水和约 65% 自动喝药阈值，进图前检查补给。',['gem:sapphire3','gem:diamond3','material:elixir-ward_physical','material:bloodroot']],['血月 9-7 的空洞之王约 19.88 亿生命，半血后每秒恢复约 1,988 万生命。进入半血后仍持续回血，就回去补有效输出，单纯加肉无法解决。',['enemy:hollow_king','stat:boss_bp','stat:strong_bp']],['血月 10-7 首领约 44.38 亿生命。保留整图续航；在当前装备下，不为加快单独首领战而移除吸血伙伴和护盾。',['minion:void_bat','skill:el_ward','stat:hp']]],
  gear:['血月优先高底伤、智力、资源循环与稳定回复；对应抗性最多计 70%，一般减伤最多计 65%。旧版 85% 一般减伤成型面板不再适用，不能把旧生命与回复数值当作新版通关门槛。按区域元素切换抗性宝石和药剂，单击能活再补命回与再生。','输出参考：智力约 330、暴击率约 36%、额外暴伤约 550%、强技增伤约 545%、火伤约 207%、首领增伤约 327%，保留对燃烧／中毒目标的有效词条。只复制装备名字不能复制这套伤害。'],forge:'70 后集中整理长期装备；参考武器为 62 级魔杖＋6，主要防具＋3。三阶宝石若全从低阶购买合成，完整换装要准备约 200 万金币；这是成型后的投入，不是刚升 70 的必做开支。重洗随机，保留备用件，每次只处理一个低效词条。',
  adjust:'首领半血回血僵持属于输出问题；前面小怪就连续打空药水属于续航问题；单次致死先补生命与对应防御。按这三类分别处理，避免一次把整套装备洗坏。'}
];
function systems(p,i){const lv=p.level;return [
 {title:'辅助技能与技能石',ids:lv<40?[]:ids('support',['sp_el_orbs_twin','sp_el_erupt_twin','sp_el_ward_haste']),notes:[lv<40?'先升级已装备主石。辅助通常从 40 级档开始考虑，本阶段不预设必定掉落。':'每技能仅一个辅助槽。按图示替代项选择，匹配当前技能；技能换变体时重新检查辅助适配。','旧技能石保留在背包，不用低等级新石覆盖成熟主石。技能石等级和角色等级是两回事。']},
 {title:'宠物与伙伴',ids:ids('minion',i<3?['zombie','slime','cave_bat']:['void_bat','fungal_colossus','stone_golem','sanctum_warden']),notes:['有可用宠物就带；未获得的伙伴是候选，不是开荒前提。宠物星级与独门效果一起比较。',i<3?'先用自带屏障、致盲或现成输出伙伴。保留免费召唤资源，不拿关键装备预算赌稀有宠物。':'需要持续回血时考虑暴击吸血与治疗伙伴；已经稳定存活才改为输出伙伴。暴击吸血也不能救回单次致死。']},
 {title:'护符与护符栏',ids:ids('bless',i<6?['clarity','scholar','wayfarer','second_wind']:['leech','rotbound','rotseer','giantsbane']),notes:['按已开放栏位装备，不预设四栏立即全开。缺资源回复先清明，承伤吃紧换回复或防护；能稳定清图才加速。',i<6?'经验与移速护符只在不导致死亡、重打或明显缺蓝时保留。':'70 后移除纯经验收益；高难度特化、吸血和首领增伤按现有掉落替换，不等稀有护符才开打。']},
 {title:'强化、宝石与孔位',ids:lv<30?['material:dawnflame']:ids('gem',['amethyst1','sapphire1','diamond1']),notes:[lv<30?'不为短期过渡装备高投入；有好武器时优先小幅强化。':'现成孔先利用。防具缺血选蓝宝石，缺智力选紫水晶；饰品按敌人的主要伤害选抗性，钻石提供物理抗性。','武器强化优先；防具强化用于修补实际承伤。开孔前确认底材能继续用，宝石在不同部位效果不同。']},
 {title:'药水、草药与药剂',ids:ids('material',i<6?['bloodroot','elixir-insight','elixir-vigor']:['bloodroot','elixir-wrath','elixir-ward_physical']),notes:['自动喝药可先设在约 65% 生命，再按最大单次掉血与药水剩余量调整。药水有冷却，不能处理已经致死的一击。','草药优先升级当前可用药水档位，再维持必要药剂；同一时间只生效一种药剂。',i<6?'能稳定活着再用经验药剂；死于特定伤害就换对应抗性药剂。':'推图用对应抗性或生命药剂，输出缺口明确且承伤稳定时再换伤害药剂。药水发现提高补瓶概率，不提高治疗量。']},
 {title:'生活树、背包与刷图',ids:ids('life',['ls0','ls4','ls14','ls35']),notes:['沿前置购买营火、经验与物品处理相关节点；显示为后续目标的节点，条件不足时不要强行追。','背包保留主技能石、可绑定纹章和有潜力的高等级底材。收取战利品，分解淘汰装备补灰烬，出售不需要的物品补金币。','同关连续死亡或药水提前耗尽时，退回已能稳定通过的图。优先每小时实际经验和资源，不只看地图等级。']}
];}
module.exports=function createGuide(D){
 const E=D.entries;
 return {name:'元素使',title:'疫霜起步，四元素提速',summary:'七个升级阶段，配齐技能、升华、主副星盘与成长资源；70 后按装备与吸血伙伴条件转入棱彩血月配装。',
  alternatives:[{title:'疫霜：默认开荒升华',ids:['asc:blightfrost','skill:el_twin','skill:el_wisps_fir'],text:'冰冷减轻近身压力，中毒与条件增伤帮助推进。法术命中触发职业效果，但软泥本体不能直接吃所有法术加成。它适合起步，技能仍按实际装备与石头等级替换。'},
   {title:'棱彩师：四元素成熟后提速',ids:['asc:prismatist','skill:el_orbs','skill:el_erupt'],text:'轨道帮助覆盖四元素；调谐齐全进入棱彩，下一次强技获得爆发。保住资源回复与生存再切，不把棱彩当永久增伤。'},
   {title:'雷生者：现成装备支持时可用',ids:['asc:thunderborn','skill:el_orbs','skill:el_conflux'],text:'多次施法触发雷系追加攻击。攻速与施法循环适配时可继续使用，但不要求为了开荒特意重做一套纯雷装备。'},
   {title:'法杖与魔杖：先看底伤，再看专属技能',ids:['skill:el_release','skill:el_twin'],text:'法杖可使用元素释放，魔杖可使用双子火花。换武器后先核对技能可用性；通用火花、轨道和其他适配技能可作为替代，不按武器稀有度强行转流派。'},
   {title:'反应与远程承伤',ids:['skill:el_frostfire','skill:el_hail','stat:res_physical_bp'],text:'让元素顺序产生反应，比盲堆单系更适合轮转技能；反应伤害不等于触发那次技能整段伤害。远程仍会受到投射物、冲锋与区域攻击，只有确实稳定存活后才能减少防护。'}],
  phases:phases.map((p,i)=>{
   const plan=plans[p.plan],counts={},ranks={},pointOrder=[];
   plan.order.slice(0,p.level).forEach((id,j)=>{const e=E['node:'+id];if(!e)throw Error('Missing node '+id);counts[e.board]=(counts[e.board]||0)+1;ranks[id]=(ranks[id]||0)+1;if(j>=i*10||i===2||i===3||i===7)pointOrder.push({id:'node:'+id,rank:ranks[id],level:j+1});});
   const specialOrder=[],taken={};for(const raw of plan.specials){const e=E['node:'+raw],b=e.board,cap=b===plan.boards[0]?Math.floor((counts[b]||0)/15):((counts[b]||0)>=15?1:0);if((taken[b]||0)<cap){taken[b]=(taken[b]||0)+1;specialOrder.push('node:'+raw);}}
   const ascSeq=p.asc==='blightfrost'?[1,3,5,8,2]:[1,3,6,8,4],ap=[20,30,40,55,70].filter(l=>l<=p.level).length;
   const supportMap={el_twin:['sp_el_twin_twin','sp_el_twin_deadly'],el_spark:['sp_el_spark_twin'],el_orbs:['sp_el_orbs_twin','sp_el_orbs_deadly'],el_wisps_fir:['sp_el_wisps_pack','sp_el_wisps_ruin'],el_erupt:['sp_el_erupt_twin','sp_el_erupt_haste'],el_conflux:['sp_el_conflux_twin','sp_el_conflux_deadly'],el_ring:['sp_el_ring_second_field','sp_el_ring_linger'],el_hail:['sp_el_hail_second_field','sp_el_hail_deadly'],el_ward:['sp_el_ward_haste','sp_el_ward_fortify']};
   const sigils=[{ids:['sigil:l_el_quadrant'],text:'四象魔杖效果适配四元素轮转；只有底伤与有效词条也合适时才替换现有武器。'}, {ids:['sigil:l_el_amulet','sigil:l_coil_of_the_leviathan'],text:'按已掉落、已解锁和部位适配选择，优先支持当前循环或修补续航。不要为了凑名字换掉明显更好的底材。'}].map(x=>({...x,ids:x.ids.filter(id=>E[id]&&(E[id].level||0)<=p.level)})).filter(x=>x.ids.length);
   if(!sigils.length)sigils.push({ids:[],text:'此阶段不依赖固定传奇纹章。先用底伤、智力与有效词条推进，有适配且已解锁的效果再绑定。'});
   if(i===7){sigils.splice(0,sigils.length,
    {ids:ids('sigil',['l_el_quadrant','l_crown_of_the_vigil','l_battlescarred_harness','l_giantslayers_grips']),text:'成型参考：武器、头盔、胸甲、手套依次如图。武器先保住底伤与智力，防具同时提供必要生命与回复；不是拿到同名纹章就能直接通关。'},
    {ids:ids('sigil',['l_rootwalkers','l_bloodletters_breeches','l_coil_of_the_leviathan','l_shoulders_of_the_sentinel']),text:'鞋子、裤子、腰带、肩甲依次如图。保留强技、暴伤和可覆盖的状态目标增伤，副属性维持减伤、命回、秒回及对应抗性。'},
    {ids:ids('sigil',['l_el_amulet','l_ring_of_first_blood','l_loop_of_echoes']),text:'项链与两枚戒指依次如图。当前参考通过普通传奇效果和词条成型，不以神话或原初力量为前提；仍需要积累底材、打造材料和吸血伙伴。'});}
   return {...p,steps:p.actions.map(x=>x[0]),actions:p.actions.map(([text,ids])=>({text,ids})),verdictIcons:ids('asc',[p.asc]),asc:'asc:'+p.asc,ascNodes:ids('ascnode',['as_'+p.asc+'_0',...ascSeq.slice(0,ap).map(n=>'as_'+p.asc+'_'+n)]),
    ascNotes:[i===0?'10 级获得升华核心；额外升华点在 20、30、40、55、70 级获得，按图序投入。':'图中为本阶段结束时的完整升华；按 20、30、40、55、70 级依次取点，不提前投入未来节点。',p.asc==='blightfrost'?'法术命中补冰冷和中毒；冰冷减少近身怪的威胁。软泥依靠自身元素与标签增益，不能把法术限定效果直接套给它。':'火、冰、电、毒调谐齐全后进入棱彩；下一强技消耗爆发机会。技能频率与以太回复必须同时跟上。'],
    skills:p.skills.map(x=>x?{id:skill(x)}:null),supports:p.skills.map(x=>p.level<40||!x?[]:ids('support',supportMap[x]||[]).filter(id=>E[id]&&(E[id].level||0)<=p.level)),
    boards:plan.boards.map((b,j)=>j===0||counts[b]?b:null),nodes:Object.entries(ranks).map(([id,rank])=>({id:'node:'+id,rank})),specialOrder,pointOrder,
    starNote:'每级普通点照下面顺序投入；特殊节点独立选择。更换副盘的阶段列出完整重排顺序，数字表示累计投入点数；也可展开完整点位照图重配。副盘栏位在主盘投入 15、总投入 30／50 后逐步开放。70 级总普通点为 70，不额外假设第三副盘已满 15 点。',
    stats:['wdmg','int','aspd_bp','strong_bp','dmg_bp','loh','hp','cdr_bp'],gear:[{title:'换装与武器',ids:['stat:wdmg','stat:int'],notes:p.gear},{title:'头盔、胸甲、裤子与肩甲',ids:['stat:hp','stat:dr_bp','stat:armor','stat:mres','stat:loh'],notes:['先保证能承受当前敌人的连续攻击，再比较主属性和增伤。一般减伤已达上限时，继续堆同类词条收益很低；用生命、抗性或输出填补缺口。']},{title:'手套与鞋子',ids:['stat:aspd_bp','stat:crit_bp','stat:move_bp','stat:loh'],notes:['手套优先有效输出和命回，鞋子保留有价值的移动速度。攻速增加后注意以太是否跟得上；跑得快但反复死亡并不能加速通关。']},{title:'腰带、项链与双戒指',ids:['stat:int','stat:hp','stat:res_physical_bp','stat:boss_bp'],notes:['腰带兼顾主属性、生命与资源循环；饰品用现有高效增伤与对应抗性。某种属性伤害高，不代表所有混合元素技能都能同幅提升。']},{title:'防御够用后的投入',ids:['stat:aspd_bp','stat:strong_bp','stat:cdr_bp'],notes:['先消除死亡与资源断档，再提高有效输出。不预设固定生命面板适合所有地图；按敌人的单次伤害、怪群频率与药水余量判断。']}],sigils,
    budget:[{title:'金币先解决推进瓶颈',ids:['material:gold'].filter(id=>E[id]),notes:[p.forge,'不要一次把钱花空。先保留药水、必要换装和材料预算，再考虑随机重洗与抽宠物。']},{title:'材料按用途保留',ids:['material:small_taz','material:ash','material:dawnflame'],notes:['灰烬留给开孔与打造，小塔兹用于有把握继续使用的底材；强化材料优先主武器，不追过渡件满强化。']},{title:'草药优先保证能活着打完',ids:['material:bloodroot'],notes:['先升级可用药水，再酿必要药剂；缺草药就回稳定图补给，不把经验药剂视为强制常驻。']}],
    systems:systems(p,i),adjust:[{title:'本阶段卡点',ids:['skill:el_ward'],text:p.adjust},{title:'每次只处理一个问题',ids:['stat:loh','stat:res_physical_bp','stat:manaregen'],text:'先分辨是单次致死、持续掉血、以太断档还是输出不足。换一项后再清一轮，确认改善后才继续投入；保留原装备，避免把能用的配装整体洗坏。'}]
   };})};
};
