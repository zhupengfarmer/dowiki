'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const version=require('./game-version.cjs');
function articles(content){
 const get=id=>content.articles.find(a=>a.id===id);
 content.articles.push({id:'version-0171',title:'0.53.171 版本与开荒操作',icon:'dock_loot',group:'入门',lead:'六职业沿用现有路线；整理仓库和登录时留意这两项操作。',sections:[['开荒与配装','本次更新没有调整六职业技能、天赋、升华、主副星盘、装备词条、怪物生命伤害与掉落数值。继续按对应职业的七个升级阶段及 70 后血月步骤推进；不用为版本号变动重新洗点或更换成熟主技能。'],['战斗增益','增益识别加入缓存，并在装备效果内容变化后重新识别。保持技能、升华、主副盘与装备效果相互适配；此次没有增加一个可据此更换流派的伤害倍率。'],['仓库取出','点击背包内的护符或纹章可放入对应口袋；点击仓库中的护符或纹章可取回背包。取出前先留背包位置，再进行绑定、交易或整理。'],['Steam 登录','看到“Steam 版本太旧”时，在 Steam 菜单选择“检查 Steam 客户端更新”，更新并重启 Steam 后从库启动游戏。Steam 未启动、离线或无登录票据时，按屏幕对应提示处理。']]});
 content.articles.push({id:'conditions',title:'健康、受伤与状态增伤',icon:'dock_bestiary',group:'战斗',lead:'先确认目标满足条件，再比较词条收益。',sections:[['健康伤害看敌人血量','目标当前生命严格高于最大生命的 80% 时，“对健康目标伤害”生效。80% 整不生效；与你自己是否满血无关。适合开场压血，不能覆盖整场首领战。'],['受伤伤害看敌人血量','目标当前生命严格低于最大生命的 30% 时，“对受伤目标伤害”生效。30% 整不生效；30%～80% 区间两条都不生效。回血把目标抬回阈值外时，此项加成立刻失去条件。'],['减速伤害认什么','敌人处于冰冷或恍惚时，以及被束缚或锁链定身时，“对减速目标伤害”可生效。眩晕、踉跄、冻结属于另一类硬控制，不单独满足减速条件；目标同时有减速时另算。详情在状态效果图鉴中按“减速”筛选来源。'],['硬控制伤害认什么','对眩晕目标伤害检查硬控制类别，因此眩晕、踉跄、冻结都可满足。控制效果仍须真正施加成功；首领的韧性递减会缩短覆盖时间，不能把纸面控制时长当作全程。'],['元素伤害不自动附状态','冰霜伤害不等于必定冰冷，火焰伤害不等于必定燃烧。技能命中条目、触发天赋、升华、纹章、宠物或反应需要明确施加该状态；施加概率和条件分别核对。'],['多条条件同时满足','健康、远处、首领、流血、中毒、燃烧、充能、硬控制和减速等通用条件增伤在同一组相加。它们不是每条独立相乘；状态自身的易伤效果还要按其规则结算。'],['先施加，再利用','通常一次直接命中先按当时已有状态结算伤害，再施加自己的命中状态。第一击刚施加冰冷时，不应预先给这一击计入减速条件；后续命中、其他技能和持续伤害再看当时状态。'],['远处与控制覆盖','远处检查目标中心距离严格超过 6 米；6 米整不算。控制类词条适合有稳定来源的配置；缺少可用来源时，先选常驻有效伤害和主武器。']]});
 get('sigils').sections.push(
  ['合成升阶','100 枚同阶且未锁定的纹章，随机合成 1 枚高一阶纹章：传奇 → 神话 → 原初。可从背包与仓库选择材料，全部消耗；结果不能指定，原初不能继续融合。先锁住当前主力、备用和其他职业要用的纹章。'],
  ['购买与取舍','每次购买传奇纹章消耗 2 火焰塔兹，结果随机。先保留药水、关键换装和主武器预算，再花余量补缺；不要把 100 合 1 当作新号必做步骤。'],
  ['掉率上限','同一地图与同一阶纹章的基础掉率、每关增量和上限均降低为旧版的 40%。传奇的理论封顶为普通怪 0.8%、精英／小首领 2%、首领 3%；神话再乘 20%，原初再乘 5%，且仍须满足难度与关卡门槛。普通血月各关未必达到封顶，无尽不掉传奇纹章。']
 );
 get('loot').sections.push(
  ['新版装备收益','小首领与首领现在各结算 1 次常规装备抽取，仍可能空掉落，不再按首领必有多次装备机会安排收入。低阶装备权重保留 75%、稀有装备权重保留 65%，减少部分转为空掉落；金币、药水和独立稀有掉落各按自己的规则结算。'],
  ['先保住掉落','开启已解锁的纹章／护符自动入库，并保持对应仓库空间；没有相应袋子或袋子已满时，开关不能代替容量。每轮整理背包和战利品栏，部分满包野外掉落会直接丢失，不能等邮件补发。'],
  ['刷什么','缺经验就刷能快速稳定清完的普通图；缺钥匙可刷小首领，缺高等级底材再去能稳定通过的高区。更高首领不再依靠多次常规装备抽取自然胜出，比较整轮时间和实际有效掉落。'],
  ['邮件与交易','已读或已领取完的邮件在 24 小时后过期；有未领取物品或金币的邮件应及时领取。拍卖上架上限为 40，交易权限与手续费仍需满足原有条件。']
 );
 require('./experience-content.cjs').apply(content.articles);
 require('./control-terminology.cjs').apply(content.articles);
 get('crafting').sections.push(['材料更紧时','先确认当前卡点，再为能继续使用的底材打造。少掉装备也意味着出售收入和分解材料更少；低等级件只小修，保留下一档药水及替换武器的钱。']);
 get('blood-moon').lead='先练到 70、完成黄昏，再按整图承伤和首领输出准备攻关装备。';
 get('blood-moon').sections.push(['进图条件','这些是攻关路线，不是刚到 70 即可全通的保证。高等级技能石、对应辅助、有效装备词条、回复来源与必要巅峰积累需要一并到位；满足药水冷却期间的生存后，再把新增资源投入输出。']);
 content.articles.push({id:'version-0170',title:'0.53.170 开荒调整',icon:'dock_loot',group:'入门',lead:'保留有效技能循环，减少追装消耗，先把每一轮收益带回营地。',sections:[
  ['骑士','升级继续军阀、侍从与幻影军团；普通后半程先查魔抗和区域元素，再判断是否继续加护甲。70 后炎骑旋风分阶段培养，战旗、锁链和技能石等级一起到位。'],
  ['武僧','升级继续石拳升龙；投石是后续血月方向，先培养主石，再按 9-7 回血首领与 10 区远程怪切盘。不要卖掉成熟的升龙石。'],
  ['元素使','疫霜升级、50 级后熔岩爆发仍可继续。熔岩爆发的直接命中倍率略降，不为这次削弱丢弃成熟主石；若已有高等级汇流，普通后期可按承伤与整图速度试换。元素化身施放距离从 3 米扩大至 8.5 米，更容易在远处启动增益；仍需比较绝技组合与成熟石等级。'],
  ['刺客','继续放血者，双牙配剔骨／刀扇、回响与影袭。60 后速刷盘需要整图稳定，70 后再按毒、奥术、火焰伤害分别补抗性；单靠终结回血或物抗不够。'],
  ['所有职业','每轮清理背包与战利品，锁住核心纹章；生活树优先经验、金币、材料和背包效率，不在过渡装上反复重洗。药水与主武器优先，指定辅助、宠物和纹章以实际拥有为准。']
 ]});
}
function guides(out){
 const box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),box);const d=box.window.WIKI_DATA;
 for(const [cls,g]of Object.entries(d.guides)){
  g.gameVersion=version;
  if(cls==='monk'||cls==='knight'){
   g.tag=cls==='monk'?'快速 70 · 血月攻关':'顺畅升级 · 血月攻关';
   g.phases[7].title=cls==='monk'?'投石血月攻关':'炎骑旋风攻关';
   g.phases[7].steps.push('先积累黄昏装备、成熟技能石与有效回复；血月路线需要继续养成，不按刚到 70 直接全通安排。');
   if(cls==='monk')g.phases[7].steps.push('泰坦配置若打不动回血首领，继续提高主武器、打击与首领伤害；切工匠后扛不住则先回泰坦刷装。每次转盘都同时检查整图生存，不为单个首领强行去掉必要防护。');
  }
  for(const [i,p]of g.phases.entries()){
   const note=i<2?'优先药水、营火与经验、适配主武器；掉落变少时不花光金币追纹章。':i<6?'淘汰装备按金币或材料缺口处理；先修主武器和实际承伤，不按首领必有多次装备机会预支材料。':'保留成熟技能石和可用备用件；先完成当前难度，再为长期底材集中绑定、开孔与强化。';
   if(p.steps){p.steps.push(note);p.steps.push('每轮收取并整理战利品；纹章与护符可自动入已解锁仓库，仓库满时及时清理，部分满包掉落不会补发邮件。');}
   if(p.actions)p.actions.push({text:note,ids:['material:bloodroot','stat:wdmg']});
   if(p.systems)p.systems[5].notes.push('开启已解锁纹章／护符自动入库，保持仓库容量；满包时部分野外掉落会丢失。锁住核心纹章后，再考虑用 100 枚同阶闲置纹章随机升一阶。');
   if(p.budget)p.budget[0].notes.push('购买传奇纹章现为每次 2 火焰塔兹，结果随机；先留主武器强化及关键补给预算，不为 100 合 1 专门耗尽资源。');
  }
 }
 d.guides.knight.phases[3].steps.push('普通 6 区起物理攻击可附带区域元素；8 区雷伤高时先补魔抗、雷抗与生命，必要时退回稳定图。40 级不必强刷 8-7，先回已稳定通过的小首领层；一瓶抗性药不能代替整套防护。');
 d.guides.assassin.phases[7].adjust.push({title:'10 区先补整套防护',ids:['stat:res_fire_bp','stat:res_arcane_bp','stat:hp','stat:mres'],text:'从 9 区进入 10 区时，毒抗配置不能直接沿用。先补魔抗、奥抗、火抗与生命，确认怪群阶段能存活，再处理首领输出；仅替换一瓶药剂或三件饰品宝石，不一定能解决连续承伤。'});
 d.guides.elementalist.phases[4].actions.push({text:'熔岩爆发倍率小幅降低，已有培养等级时继续使用；换强技先比较成熟石等级与整图表现，别只比较同级单次伤害。',ids:['skill:el_erupt','skill:el_conflux']});
 d.guides.elementalist.phases[6].adjust.push({title:'普通后期强技备选',ids:['skill:el_conflux','skill:el_erupt'],text:'熔岩爆发保留成熟石优势；已有同等培养的汇流且高区承伤不稳时可试换。整轮更稳、更快才保留，未培养的新石先放低压图练级。'});
 for(const [key,cap]of Object.entries({crit_bp:70,dodge_bp:45,cdr_bp:85,mcr_bp:85,dr_bp:85,bigdr_bp:40,potcd_bp:50,revive_bp:60,critres_bp:100}))if(d.entries['stat:'+key])d.entries['stat:'+key].cap=cap;
 if(d.entries['stat:dr_bp'])d.entries['stat:dr_bp'].desc+=' 面板合计可能超过 85%；承伤结算时才将一般减伤限制到 85%，超出部分不会继续降低常规承伤。';
 fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(d)+';\n');
 // Keep direct entry HTML descriptions aligned with the visible guide conclusions.
 for(const cls of ['monk','knight'])for(const [i,p]of d.guides[cls].phases.entries()){
  const file=path.join(out,'guide',cls,String(i),'index.html');let html=fs.readFileSync(file,'utf8');html=html.replace(/<title>[^<]*<\/title>/,'<title>'+d.guides[cls].name+' '+p.range+' · '+p.title+' · DUNGEKON WIKI</title>');fs.writeFileSync(file,html);
 }
 console.log('Updated '+Object.keys(d.guides).length+' guides and resource priorities for '+version);
}
module.exports={articles,guides};
