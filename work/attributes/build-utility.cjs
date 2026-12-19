const fs=require('fs');
const path=require('path');
const root=path.resolve(__dirname,'../..');
const tables=JSON.parse(fs.readFileSync(path.join(__dirname,'parsed-tables.json'),'utf8'));
const index=JSON.parse(fs.readFileSync(path.join(root,'outputs/attribute-source-index.json'),'utf8'));
const life=tables.life_data.NODES;
const all=[];
const mixed='生活树默认life_mix=true：lseed非0时在small/notable同类节点内置换名称、效果、数值与live字段；下述节点ID为未置换源效果。lseed=0仍将溢出入包f_fill交换到Pack首节点。实际来源看lnode(id)，不是固定原始节点位置。';
function add(key,name,meaning,formula,cap,base,evidence,notes='',sources=[]){
 const nodes=Object.entries(life).filter(([id,n])=>n.stat===key);
 const indexed=(index.sources||[]).filter(s=>s.key===key&&!s.path?.includes('SUPPORTS'));
 const src=[...sources,...nodes.map(([id,n])=>`生活树源效果${id} ${n.name}: 每级${n.per}，节点最高${n.max}级，live=${n.live}`),...indexed.map(s=>`${s.file}:${s.line} ${s.entity||s.path?.join('/')||''} ${JSON.stringify(s.value)}`)];
 if(nodes.length){notes=[notes,mixed,'_life_recalc仅将node.live=true的效果累计入lf；本版本这组源效果均为true。'].filter(Boolean).join(' ');evidence=[...evidence,'core/sim.gd:2419-2493'];}
 all.push({key,name,meaning,formula,cap,base,sources:[...new Set(src)],notes,evidence:[...new Set(evidence)]});
}
add('gf_bp','金币获取加成','增加具有with_bonus=true的金币入账数量，不增加金币掉落触发率。100bp=1%。','_add_gold(n,true): n*(10000+_find(gf_bp,1)+商城金币同伴加成)/10000；_find在fight/dead阶段取min(当前值,本波起始wf[1])。','未见属性总值硬上限；生活树全部源效果合计15000bp。',0,['core/sim.gd:1552-1559','core/sim.gd:1632','core/sim.gd:4171-4175','core/sim.gd:7220','core/sim.gd:9426-9431','core/sim.gd:9493-9498'],'生活树已在tot注入一次，非再次叠加。离线奖励、卖物和直接金币发放不自动享受该加成。',['图鉴每完成一个普通怪种类+200bp；商城finch拥有后额外+500bp，后者直接在消费端加入。']);
add('mf_bp','魔法/物品发现','增加掉落表稀有及以上候选权重，不能直接解释成所有稀有装备最终概率等比例增加。','初始w[2..4] *= (10000+drop_bp+难度loot_bp*敌等级)/10000 * (10000+_find(mf_bp,0))/10000；再扣w[0]、处理难度、无尽和稀有度分支。','未见属性总值硬上限；生活树源效果合计10000bp。',0,['core/sim.gd:1557-1559','core/sim.gd:1633','core/sim.gd:9426-9431','core/sim.gd:9455-9490'],'生活树加成只注入一次；_find受本波起始快照限制。该属性未用于离线奖励，也不直接放大独立secret宠物/纹章概率。',['图鉴每完成一个精英类怪种类+300bp。']);
add('xp_bp','在线击杀经验加成','增加在线击杀经验；100bp=1%。','XP=max(1,round_even(敌基础xp*等级差比例*(10000+_find(xp_bp,2)+商城xp同伴加成)*难度xp_pct*early_xp_pct / 对应单位分母))。','未见总值硬上限；生活树源效果合计15000bp。',0,['core/sim.gd:1557-1559','core/sim.gd:1634','core/sim.gd:8691-8695','core/sim.gd:9426-9431'],'生活树只注入一次；复活怪经验强制0。离线函数没有读取xp_bp；该属性也不会加快每击杀+1的技能石经验。',['图鉴每完成一个普通怪种类+100bp；商城owl拥有后额外+500bp，消费端加入。']);
add('potion_bp','生命药水补充发现','提高击杀后补充1瓶生命药水的概率。','P=min(10000,基础potion_bp*(10000+hs.potion_bp)/10000)/10000；容量未满时补1瓶。','最终概率最高100%；无属性本身硬上限；生活树源效果合计4700bp。',0,['core/sim.gd:1652','core/sim.gd:8926-8930','core/defs.gd:514-521','core/defs.gd:1381'],'生活树potion_bp不在LIFE_GEAR_KEYS中，1652单独加一次；没有重复加成。普通怪基础30%，精英/小Boss/Boss基础100%，因此后几类不需额外发现就已达概率上限。',['巅峰potion每点+500bp，无节点点数上限。']);
add('revive_ticks','固定复活缩短','在百分比复活缩短之前，按模拟tick扣除死亡等待时间。每tick=0.1秒。','T=max(DEAD_MIN_TICKS,(DEAD_TICKS-lfv(revive_ticks))*(10000-revive_bp)/10000)。','生活树源效果合计60tick=6秒；最终等待不低于25tick=2.5秒。',0,['core/sim.gd:4968-4972','core/defs.gd:7-8','core/defs.gd:71-72','core/desk_data.gd:259-260']);
add('revive_bp','百分比复活缩短','对已扣固定缩短后的死亡等待再乘百分比。','hs.revive_bp=min(6000,tot.revive_bp)；T=max(25,(95-revive_ticks)*(10000-hs.revive_bp)/10000)tick。','6000bp=60%；最终最短2.5秒。',0,['core/sim.gd:1656','core/sim.gd:4968-4972','core/defs.gd:400','core/desk_data.gd:259-260']);
add('offline_h','额外离线时长','增加离线收益可结算的小时数。','cap=(8+lfv(offline_h))*3600秒；实际按min(floor(离线秒数/60),cap/60)分钟计算。','当前源效果合计+10小时，合计上限18小时。',0,['core/defs.gd:36','core/sim.gd:4976-4977','core/sim.gd:4989-4992'],'这里只增加可结算时长，不提高单位时间收益。');
add('cap','地面战利品容量加成','提高独立loot战利品堆容量，不是背包或仓库。','loot_cap=min(26,14+lfv(cap))。','最终26格；生活树源效果共17格，超过12格的部分受硬上限截断。',0,['core/sim.gd:4838-4839','core/defs.gd:77-79']);
add('matfind_pct','拆解材料加成','提高salvage_yield拆解返回材料，不是所有野外材料掉率。','每项拆解材料yield=floor(基础及装备等级/强化/绑定纹章增量后的数量*(100+lfv(matfind_pct))/100)。','未见硬上限；当前生活树源效果合计200%。',0,['core/sim.gd:4812-4834'],'各材料分别取整，小额产出可能看不到逐点收益；包含绑定纹章返还的dawnflame数量。');
add('f_recover','通关后恢复满血','清完普通关卡、无尽关卡和终局Boss后恢复最大生命。','若lfv(f_recover)>0则hero.hp=hs.max_hp。','布尔开关；数值>1不增加效果。',0,['core/sim.gd:10149-10150','core/sim.gd:10457-10458','core/sim.gd:10678-10679']);
add('f_fill','战利品溢出入背包','当战利品堆已满时，背包有空位的新掉落可直接放入背包。','loot已满且lfv(f_fill)>0且inv.size<inv_cap()时转入inv；否则沿当前掉落保留/出售逻辑。','布尔开关。',0,['core/sim.gd:2295','core/sim.gd:9154-9165'],'不是自动清空地面已有战利品。');
add('f_autosell','自动出售过滤功能','允许设置并执行掉落过滤及自动出售。','_life_recalc无条件初始化f_autosell=1；过滤相关操作与入账读取lfv(f_autosell)>0。','布尔。',1,['core/sim.gd:2484-2493','core/sim.gd:5961','core/sim.gd:9145'],'本版本为默认已开功能，不需要取得当前生活树节点。',['_life_recalc默认值']);
add('f_salvage','自动拆解过滤功能','允许启用自动拆解，被过滤的掉落可改发拆解材料。','_life_recalc无条件初始化f_salvage=1；sold && st.salv && lfv(f_salvage)>0走拆解分支。','布尔。',1,['core/sim.gd:2486','core/sim.gd:5955','core/sim.gd:9154'],'本版本为默认已开功能。',['_life_recalc默认值']);
const dormant=[
 ['inv_slots','额外背包格','inv_cap=min(60,40+lfv(inv_slots))','最终60格','core/sim.gd:4857-4858'],
 ['drop_bp','非空掉落加成','more=10000+lfv(drop_bp)+难度loot_bp*敌等级；w1乘more，w2..4再同时乘MF','未见属性硬上限','core/sim.gd:1636,9464-9469'],
 ['travel_pct','固定移动速度百分比','与move_bp/100、bfv(move_pct)、职业move_pct相加进move_pct()','无正上限；总移动负惩罚下限-75%','core/sim.gd:4657-4672'],
 ['elite_bp','精英波次机会','每区首波预排精英波：chance_bp(关卡elite_bp+lfv(elite_bp))','机会受chance_bp语义最高100%','core/sim.gd:7235-7242'],
 ['sell_pct','出售价格加成','sell_price=Defs.sell_price(item)*(100+lfv(sell_pct))/100','未见硬上限','core/sim.gd:4950-4951'],
 ['bossdrop_bp','非普通怪额外物品抽取次数','非normal掉落rolls加floor(lfv/10000)，余数以bp概率再加1roll','未见硬上限','core/sim.gd:8965-8967,8982-8984'],
 ['anc_pct','远古判定增幅','符合70级条件时ancient_bp=min(10000,1000*(100+lfv(anc_pct))/100)','远古判定最高100%','core/sim.gd:9097'],
 ['own_bp','本职业智能掉落额外概率','own_bp=min(9500,7000+lfv(own_bp))，传给Items.generate','最终最高9500bp=95%','core/sim.gd:9098,9121'],
 ['upcost_pct','旧强化/旧重铸金币折扣','旧路径金币消耗=基础金币消耗*max(25,100-lfv(upcost_pct))/100','折扣最多75%；仅旧接口','core/sim.gd:4954-4960,6434-6477'],
 ['upchance','旧强化额外成功率','旧路径chance=min(1000,旧表成功率%*10+lfv(upchance))；分母1000','最高100%；单位1/1000，不是bp','core/sim.gd:4964-4965,6469'],
 ['f_refund','旧强化失败返金币','upgrade_old失败且开关>0时返还本次金币成本的一半；材料不返','布尔；仅旧路径','core/sim.gd:6434,6469-6472']
];
for(const [key,name,formula,cap,ev]of dormant)add(key,name,'存在消费代码，但当前生活树节点没有提供该stat；不能当成可获取属性。',formula,cap,0,[ev,'core/life_data.gd:23-95'],'已检查当前life节点stat定义；旧强化相关钩子不作用于当前upgrade。',['当前未发现生活树有效来源']);
add('stash_cap','普通仓库容量','不含已开放独立祝福/纹章仓库的装备仓库存储数。','ShopData.stash_pages(shop)*40；商城启用时(1+clamp(extraPages,0,9))*40，未启用时10*40。','400格。','商城启用40格，否则400格。',['core/sim.gd:4861-4863','core/sim.gd:4892-4947','core/defs.gd:1394-1400','core/shop_data.gd:35-36,176-191'],'是容量派生量，不是装备词条。');
add('charm_cap','祝福专用仓库容量','专门存放祝福护符，不占普通仓库格。','ShopData.charm_pages(shop)*50；页数商城关闭=10，否则clamp(shop.charm,0,10)。','500格。','商城启用0格，否则500格。',['core/sim.gd:4909-4918','core/shop_data.gd:164','core/defs.gd:1399']);
add('sigil_cap','纹章专用仓库容量','专门存放独立纹章；仓库未开放时相关物品分类仍可能落普通仓库。','ShopData.sigil_pages(shop)*50；页数商城关闭=10，否则clamp(shop.sigil,0,10)。','500格。','商城启用0格，否则500格。',['core/sim.gd:4892-4897','core/sim.gd:4913-4922','core/shop_data.gd:168','core/defs.gd:1400']);
add('potions','额外药水携带量','增加生命药水充能数上限。','max_potions=max(0,3+hs.potions)。','未见额外硬上限。',0,['core/sim.gd:1651','core/sim.gd:2774-2775','core/defs.gd:694'],'不增加每瓶疗效；药水触发规则potion可返还充能，返还后仍截断至max_potions。');
add('potheal_bp','药水治疗量加成','提高喝药的即时固定治疗和随后按最大生命的持续治疗。','即时=药水固定值*(10000+potheal_bp)/10000；持续每秒=max(1,maxHP*药水百分比/10000*(10000+potheal_bp)/10000/持续秒数)。','未见属性硬上限；最终_heal再受最大生命、heal_bp等控制。',0,['core/sim.gd:1653','core/sim.gd:7147-7154','core/sim.gd:7588-7602','core/sim.gd:7615-7626','core/desk_data.gd:263-271'],'potion_heal()是合计展示估计；实际_use_potion将百分比部分分3秒、每秒一次治疗，存在整数取整。_heal再乘(10000+heal_bp)/10000；终局Boss战另乘(100-hunger_pct)/100，且不能超过最大生命。');
add('potcd_bp','药水冷却缩短','减少喝药后再次可喝的冷却。','冷却ticks=基础药水冷却ms*(10000-hs.potcd_bp)/10000/100；基础5000ms。','5000bp=50%，最低2.5秒。',0,['core/sim.gd:1657','core/sim.gd:7618','core/defs.gd:401','core/desk_data.gd:264-271']);
add('pot_at','自动喝药血量阈值','当生命低于设定百分比自动喝药。','pot_at>0 && 药水>0 && cd<=0 && hp>0 && hp*100<maxHP*pot_at。','设置范围0至95%；严格小于阈值。',50,['core/sim.gd:6523-6525','core/sim.gd:7607-7611','core/defs.gd:696'],'0代表关闭；不是药水发现/治疗属性。');
add('ablvl','全部技能有效等级加成','在技能石等级折算到1至10后额外提高技能有效等级。','ability_level=1+floor((主技能石gl-1)*9/19)+hs.ablvl。','未在ability_level本身再次封顶；主技能石gl本体最高20级。',0,['core/sim.gd:1596','core/sim.gd:2693-2705','core/defs.gd:637'],'当前祝福insight +2、ascension +4。该属性不会直接更改技能石gl/gx。');
add('gx','技能石经验','已装备技能对应主石及合格非support附石每次非复活击杀获得1经验。','每次_ability_xp给gx+1，达ability_xp_need(gl)则gx=0、gl+1；所需经验从v=135000开始，循环gl-1次v=floor(v*13/10)，最终round_even(v,1000)。','技能石gl>=20停止获得。',0,['core/sim.gd:8705-8711','core/sim.gd:10085-10109','core/defs.gd:1741-1745'],'角色xp_bp不会放大gx；需要槽位已有技能；support跳过。');
add('pet_pity','宠物传奇失败累计','每次未出传奇+1，出传奇清零。','legend_bp=min(10000,100+200*floor(pet_pity/10))；先传奇，再在非传奇中判20%稀有。','传奇概率上限100%；持续未出第501抽必出。',0,['core/sim.gd:2136-2142','core/sim.gd:2168-2180','core/defs.gd:336-340'],'只累计抽宠物失败次数，不是所有掉落共用保底。');
add('pet_stars','宠物星级','消耗同种宠物道具使已解锁宠物星级+1。','stars=min(5,已拥有星级+1)；当前出战宠物mods按(1+0.1*(stars-1))线性放大。','5星；mods放大至1.4倍。',0,['core/sim.gd:2131-2132','core/sim.gd:2197-2227','core/sim.gd:2258-2262','core/sim.gd:5387-5391'],'不是每星复利；仅当前装备/出战宠物mods加入总属性。规则数值、范围、间隔另有token成长，不能一概乘1.4。');
add('pet_tok_power','宠物技能数值成长','宠物非时间token通常随星级每星+10%。','k=stars-1；v=base*(10000+1000*k)/10000；key=chance时min(v,10000)。','5星通常140%；chance最高100%。','各宠物tok基础值',['core/sim.gd:2230-2240'],'单位n的token通常10000=1；单位%为bp；单位s的时间token是10000=1秒，经规则转换。');
add('pet_tok_haste','宠物时间token成长','非seconds键的秒单位token以及hollow_warlock.amount随星级降低。','base*(10000-500*(stars-1))/10000。','5星通常80%基础间隔。','各宠物tok基础值',['core/sim.gd:2230-2239'],'不是所有持续时间都降低；key=seconds例外。');
add('pet_tok_area','宠物动作范围成长','宠物st_around/st_near及指定范围dmg动作的半径数值随星级放大。','半径=原半径*(10000+1000*(stars-1))/10000。','5星140%半径。','宠物规则基础半径',['core/sim.gd:2216-2223'],'描述为范围成长，但代码直接放大半径参数，几何面积增长不只是40%。');
add('pet_nth','宠物每N次触发成长','基础nth至少50000的宠物规则，每两颗额外星减少一次所需事件数。','规则原始nth=max(40000,基础nth-floor((stars-1)/2)*10000)；规则编译再除以10000，得到实际N。','最低每4次触发；仅原始nth>=50000的规则。','各宠物规则基础nth',['core/sim.gd:2214-2215','core/sim.gd:3767','core/sim.gd:3850-3855'],'nth是事件计数；与技能自身每N次施法计数同名但消费链不同。');
add('offline_bonus_bp','离线同伴收益加成','拥有Dream Moth对金币和经验离线结算统一增加10%。','gold,totalXp均*(10000+CompData.bonus_bp(shop,"offline"))/10000。','当前LIST唯一来源1000bp。',0,['core/comp_data.gd:13-17','core/comp_data.gd:56-64','core/sim.gd:5044-5047'],'按拥有判断，不需要当前视觉同伴被选中；不延长离线时长。');
add('paragon_points','巅峰点数','每巅峰等级获得1点，可分配到13个节点。','free=plvl*1-sum(hero.pg各节点点数)；node.max>0时限制节点投入点数，max=0表示无节点点数封顶。','点数受当前巅峰等级约束，无总等级硬上限。',0,['core/defs.gd:1367-1384','core/sim.gd:1561-1565','core/sim.gd:4626-4654'],'每点数值：main+1无限；move_bp+50最多50；mana+2最多50；crit_bp+10无限；critdmg_bp+200无限；aspd_bp+40最多50；cdr_bp+20最多50；armor_bp/mres_bp各+100无限；hp_bp+50无限；regen_mhp_bp+5最多50；loh_mhp_bp+1最多25；potion_bp+500无限。消费端战斗属性仍各自封顶。');
add('bestiary_bonus','图鉴完成奖励','每完成一个怪种类，永久按该怪lead类型加一组属性；不是每一轮计数重复奖励。','lead0需1000杀:+200gf_bp,+100xp_bp；lead1需500杀:+300mf_bp；lead2需200杀:+200dmg_bp,+200hp_bp；每个已完成type只累计一组。','受本包怪种类数量约束；超出完成击杀数不再加奖励。',0,['core/defs.gd:984-985','core/sim.gd:1552-1553','core/sim.gd:9381-9423'],'best_lead=clamp(MOBS[type].lead,0,2)；不按怪名自行猜普通/精英/Boss类别。');
add('elixir_duration','药剂持续时长与覆盖','一次仅持有一个elixir状态，新酿造替换旧状态。','时长1/3/8小时；材料分别为基础的100/250/600%，每项向上取整；10级开放；到期清空并重算属性。','一次1种药剂。','无药剂',['core/defs.gd:1021-1057','core/sim.gd:1549-1550','core/sim.gd:2813-2849','core/sim.gd:6575-6587'],'groups是数据分组，消费状态只有一个字典，不能按fortune/battle/ward各叠一瓶。');
add('potion_rule_charge','规则补充药水充能','祝福、宠物规则的potion动作额外补充携带药水。','新充能=min(max_potions,当前充能+floor(action值/10000))。','仍受药水容量上限。',0,['core/sim.gd:4249-4250','core/minion_data.gd:21,51'],'如goblin喝药后15%概率返1瓶，sanctum_warden击杀big目标补1瓶；实际触发率走各自rule与tok。');
add('gold_rule_pile','规则额外金币堆','特定祝福等触发gold动作，额外按目标敌人等级发金币并应用GF。','pile=_add_gold(max(1,actionValue*enemy.level/10000),true)。','未见独立总量上限。',0,['core/sim.gd:4171-4175','core/bless_data.gd:82,128'],'动作单位10000对应每敌等级1金币；如bounty15000、midas30000。与普通金币掉落另行触发。');
add('taz_conversion','曙火兑换率','制造货币换算，消耗小taz或金币换dawnflame。','每1 dawnflame需500 small_taz或300000 gold；批量n乘相应成本。','单次1至100000个，另受余额限制。',0,['core/defs.gd:359-360','core/sim.gd:2146-2154','core/sim.gd:6557-6573'],'这是固定兑换机制，未发现额外兑换折扣属性。');
fs.writeFileSync(path.join(root,'outputs/attributes-utility.json'),JSON.stringify(all,null,2));
console.log(JSON.stringify({rows:all.length,lifeStats:Object.keys(Object.fromEntries(Object.values(life).map(n=>[n.stat,true]))),lifeMissing:[...new Set(Object.values(life).map(n=>n.stat))].filter(k=>!all.some(x=>x.key===k)),keys:all.map(x=>x.key)},null,2));
