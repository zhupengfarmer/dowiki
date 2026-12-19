'use strict';
const fs=require('fs'),path=require('path');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),dir=path.join(root,'work/logs/endgame-wiki-20261212');
fs.mkdirSync(dir,{recursive:true});if(!fs.realpathSync(dir).toLowerCase().startsWith('e:\\codex\\'))throw Error('Physical output root');
const P=require('../attributes/parsed-tables.json'),L=require('../extracted/lang/zh-CN.json');
const source=(file,line,detail)=>({file:'outputs/recovered/'+file,line,detail});
const sim=(line,detail)=>source('core/sim.gd',line,detail),end=(line,detail)=>source('core/endless_data.gd',line,detail),uber=(line,detail)=>source('core/uber_data.gd',line,detail);
const F=(text,sources)=>({text,sources});
const zh=k=>L.src[k]||L.ui[k]||k;
function mix32(v){let x=v>>>0;x^=x>>>16;x=Math.imul(x,2246822507)>>>0;x^=x>>>13;x=Math.imul(x,3266489909)>>>0;x^=x>>>16;return x>>>0;}
function mods(n){let state=mix32(n*7919+104729)||2654435769,pool=['swift','brutal','ironhide','leeching','enraged','warded'],out=[];const count=n>=1400?5:n>=700?4:n>=150?3:n>=50?2:1;for(let k=0;k<count;k++){let x=state;x^=(x<<13);x^=x>>>17;x^=x<<5;state=x>>>0;out.push(pool.splice(state%pool.length,1)[0]);}return out;}
const table=[1,50,70,71,150,300,301,700,1400,2000].map(n=>{let i=(n-1)%70,z=Math.floor(i/7)+1,d=i%7+1,b=3*Math.min(n,300)+Math.max(0,n-300),base=900+Math.floor((100*(P.desk_data.STAGES[i].lvl[0]-1)+34)/69),hp=Math.round(120*Math.pow(1.025,Math.min(n,300)-1)*Math.pow(1.0022,Math.max(0,n-300))),dmg=Math.round(115*Math.pow(1.012,Math.min(n,300)-1)*Math.pow(1.002,Math.max(0,n-300)));return{layer:n,zone:z,depth:d,stageIndex:i,stageName:zh(P.desk_data.ZONES[z-1].name)+' '+d,baseHpPct:hp,baseDamagePct:dmg,itemLevelBonus:b,itemLevel:[base+b-10,base+b],modIds:mods(n),modNames:mods(n).map(k=>zh('trait_'+k))};});
const findings={gameVersion:'0.53.172',date:'2026-12-12',scope:'已安装客户端恢复代码的静态事实；在线服务端动态配置、账号状态与实战未在本子任务中访问。层数示例为源码公式的JavaScript镜像，应由主任务Godot运行验证。',packageSha256:'72e9dc89da758397b42a2ceb6d023f42a58a3718187cdbda403a9543084a1d07',
uber:{name:'至尊地图',bossId:'void_devourer',bossName:zh('Uber Void Devourer'),facts:[
F('通关血月10-7且世界开放至第10区后解锁；当前基础配置只有至尊虚空吞噬者一名至尊首领。',[uber(25,'BOSSES'),sim(10824,'uber_open')]),
F('单波首领战，入场不消耗首领钥匙。失败不写每日击杀锁，可继续挑战。',[sim(10815,'cur_needs_key'),sim(10820,'cur_waves'),sim(11014,'daily lock written only on victory')]),
F('每个账号、每名至尊首领每天可成功击败一次；每日UTC06:00（中国时间14:00）统一重置。换角色不刷新每日额度。',[uber(20,'RESET_UTC_S'),sim(10843,'uber_day'),sim(10853,'uber_killed_today'),source('core/account.gd',17,'ukill in shared KEYS')]),
F('每日成功挑战必定获得一个随机原初纹章；不是仅首通奖励。另有血月10-7首领的常规奖励。',[sim(11000,'_uber_done'),source('game/i18n.gd',293,'uber_drop_note and reward text')]),
F('基础配置首领生命为同条件血月虚空吞噬者的275%，面板伤害127%；仆从生命300%、伤害130%。',[uber(32,'hp/dmg percentages'),sim(10895,'_uber_spawn')]),
F('首领生命降至70%和35%时分别开启一次虚空外壳并唤醒3只虚空潜伏者。首领免伤，击败本轮全部3只仆从后解除。',[uber(34,'shells and adds'),sim(10944,'_uber_tick')]),
F('阶段阈值有生命地板：打到70%或35%会截停，无法用一击跨过外壳阶段。',[sim(8796,'ufl hp floor')]),
F('外壳持续30秒首次增加一层怒气，之后每10秒一层；整场满240秒首次增加一层，之后每10秒一层。两种来源可叠加。每层提高25%伤害，同池相加：100%+25%×层数。',[sim(10968,'held>0 and held%iv==0 => first shell rage at30s'),sim(10993,'general enrage'),sim(10037,'_enemy_dmg')]),
F('战斗中经通用治疗函数结算的正向治疗降低30%，最低仍为1点。药水、命中回复、再生等应检查实际入口；不要误写为生命上限或护盾降低30%。',[sim(7454,'_heal')]),
F('输出不足时优先提升清仆从速度；单体爆发不能越过阶段锁血，长时间外壳与4分钟后的怒气会持续抬升承伤。',[sim(8796,'phase floor'),sim(10944,'adds gate and rage')])],
phaseSkills:[{hp:'≥70%',skills:['EnemyBasicAttack','VolcanoDemonLordWingSlam']},{hp:'35%≤HP<70%',skills:['EnemyBasicAttack','VolcanoDemonLordFireLaser']},{hp:'<35%',skills:['EnemyBasicAttack','VolcanoDemonLordWingSlam','VolcanoDemonLordFlyingLaser']}],
abilities:['EnemyBasicAttack','VolcanoDemonLordWingSlam','VolcanoDemonLordFireLaser','VolcanoDemonLordFlyingLaser','EnemyBasicAttackLongerRangeFIre'].map(id=>({id,name:zh(P.desk_data.EABIL[id].name),data:P.desk_data.EABIL[id],source:source('core/desk_data.gd',id==='VolcanoDemonLordWingSlam'?219:id==='VolcanoDemonLordFireLaser'?217:id==='VolcanoDemonLordFlyingLaser'?218:195,'EABIL')})),
abilityNotes:[F('翼击：160%物理伤害，冷却6秒。灼热射线：每段34%火焰伤害，3秒引导、330毫秒间隔，冷却9秒。天火射线：每段24%火焰伤害，同样引导，冷却16秒，施放时获得自身免伤。冷却之外还受距离、行动锁定和技能优先级影响。',[source('core/desk_data.gd',217,'EABIL'),sim(9917,'channel ticking'),sim(10053,'cast')]),F('两种射线命中附加3秒燃烧：每500毫秒30%火焰持续伤害，最多1层。',[source('core/desk_data.gd',233,'e_burn'),sim(10093,'landed status gate')])],
pitfalls:['外壳首层怒气是30秒，配置中的20秒是宽限基点，因held>0且按10秒整除检查而延后。','当前仅一名至尊首领，不虚构额外至尊地图。','ukill账号共享，urec（胜利次数和最佳用时）属角色。','Sim.uber_tune支持覆盖基础配置，当前恢复树未发现其赋值；不要把静态基础配置说成实时在线服务端实测值。','至尊不添加普通血月首领的Dk远程投射/突进附加技，_extra_abil对至尊直接返回基础技能。']},
endless:{name:'无尽地图',max:2000,facts:[
F('通关血月10-7且世界开放至第10区后解锁。最多2000层；每个角色独立保存最高通关层数。可选任意已通关层与下一层，不能直接跳过未通关层。',[end(4,'MAX'),sim(10742,'open'),sim(10746,'best'),sim(10751,'pick max')]),
F('原有70个关卡依次循环：第1层对应1-1，第70层10-7，第71层回1-1，第2000层6-5。保留对应地图的怪组、波数及小首领/首领构成；敌人等级固定70级。',[end(45,'zd'),sim(7532,'_spawn_wave')]),
F('入场不消耗首领钥匙，不生成腐化地图。切换到无尽会退出至尊；离开回到进入前的位置。',[sim(10815,'cur_needs_key'),sim(10677,'restart and corruption'),sim(6107,'endless action')]),
F('基础生命倍率：第1层120%，至第300层每层乘1.025；第301层起每层乘1.0022。基础伤害：第1层115%，至300层每层乘1.012；之后每层乘1.002。倍率以血月末关敌人难度成长为基准，还需叠加循环地图普通怪归一化、精英/首领倍率及本层词缀。',[end(13,'late growth'),end(62,'hp_pct and dmg_pct'),sim(7684,'_make_enemy')]),
F('敌人最终生命上限为600万亿，包含本层生命词缀后再封顶；伤害没有在该无尽逻辑中套用此生命上限。',[end(13,'HP_CAP'),sim(7721,'hp cap')]),
F('物品等级加成为前300层每层+3，第301层起每层+1。最终底材等级仍以本层所循环地图的血月基础物等为底，因此70→71等循环边界可能回落，不能写成“恒定1000+层数加成”或“每层必然上涨”。实际生成区间为上限-10至上限。',[end(81,'il_bonus'),source('core/defs.gd',1523,'stage_item_level'),sim(9411,'top_il')]),
F('装备只掉稀有品质，纹章仅神话与原初；普通、魔法装备与传奇纹章被排除。稀有装备权重改善不是所有掉落概率直接乘3。',[sim(9792,'loot weights'),sim(9415,'gear conversion'),source('core/defs.gd',1445,'Legendary sigil exclusion')]),
F('无尽怪物基础经验×150%，常规波次金币×200%，之后仍按对应经验/金币修正结算。金币基准保留循环地图与难度因素，不能等同所有层每趟相同金币。',[sim(7712,'XP'),sim(9244,'gold multiplier')]),
F('虽存在宝石200%倍率常量，宝石掉落分支被if false禁用，不应写“无尽宝石掉率翻倍”。',[end(34,'GEM_MULT_PCT'),sim(9252,'disabled gem branch')]),
F('层级词缀固定且不重复，从迅捷、凶残、铁皮、吸血、狂暴、守护中抽取。1/50/150/700/1400层起分别1/2/3/4/5条，按层号固定，重进不会重抽。词缀作用于本层所有敌人。',[end(40,'MODS and MODS_AT'),end(100,'deterministic mods'),sim(7715,'mods applied')]),
F('开启自动战斗与自动推进时，连续死亡3次会退1层（第1层不再退）。退层后先成功刷5次再推进；再次失败的等待提升至10次、20次。通关会清空连续死亡计数。',[sim(10514,'ADV constants'),sim(10586,'_retreat'),sim(10779,'_endless_done')]),
F('不继承主线首通推进与首通奖励。无尽最高层是独立进度。',[sim(10779,'_endless_done')])],
traits:[{id:'swift',name:zh('trait_swift'),effect:'攻击速度和移动速度均提高35%。'},{id:'brutal',name:zh('trait_brutal'),effect:'面板伤害提高30%。'},{id:'ironhide',name:zh('trait_ironhide'),effect:'最大生命提高50%。'},{id:'leeching',name:zh('trait_leeching'),effect:'敌人攻击实际造成伤害且自身残血时回复自身最大生命5%，最多触发12次；不是按伤害数值吸血。'},{id:'enraged',name:zh('trait_enraged'),effect:'生命严格低于40%时伤害提高50%，恰好40%不触发。'},{id:'warded',name:zh('trait_warded'),effect:'生命严格高于50%时受到伤害降低40%，恰好50%不生效。'}],
traitSources:[source('core/defs.gd',1086,'TRAITS'),sim(10769,'_trait_with'),sim(10189,'leech on damage dealt'),sim(10044,'rage_at strict'),sim(8792,'ward_at strict')],
table,tableMethod:'静态公式镜像；baseHpPct、baseDamagePct不含本层词缀、普通怪地图归一化以及精英/首领倍数。层数词缀由DRng/mix32镜像生成；主任务应对照Godot验证。',
pitfalls:['展示助手endless_drops过滤key，但实际_wave_loot的小首领分支仍发1把当前难度钥匙。只写不消耗钥匙，不写完全不掉钥匙。','RARE_MULT_PCT200作用于部分稀有掉落门，并非神话原初纹章最终概率统一2倍；纹章有自己的sigil_ppm公式。','每层固定词缀，不是每天轮换、每次进入随机。','所有层级倍率不能直接解释为同一种怪从第1层指数增长而忽略不同循环地图。','普通怪自身的稀有词缀与全层词缀在_trait_with同属性效果上优先选自身词缀，不重复套用同一吸血/狂暴/守护效果。']},
unknowns:['未查询在线账号、未登录游戏，本文件不含凭证。','服务端独立奖励审核、动态配置和线上实时数值未由客户端静态逻辑证明。','没有声称测试不同BD的实战通关时间。']};
fs.writeFileSync(path.join(dir,'maps-findings.json'),JSON.stringify(findings,null,2)+'\n');console.log(JSON.stringify({file:path.join(dir,'maps-findings.json'),uberFacts:findings.uber.facts.length,endlessFacts:findings.endless.facts.length,table},null,2));
