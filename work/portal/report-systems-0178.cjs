const fs=require('fs'),path=require('path'),assert=require('assert');
const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/game-update-20261215b');
const native=JSON.parse(fs.readFileSync(path.join(log,'systems-native-validation.json')));
const shop=require('./shop.cjs').createShop(x=>'asset:'+x);
const prod=id=>shop.products.find(p=>p.key===id);
assert.equal(prod('class-doomcaller').price,300);assert.equal(prod('doomcaller-pack').price,750);assert.equal(prod('veterans-tome').price,600);
assert(shop.categories.find(c=>c.key==='special'));assert(prod('skin-doomcaller-gilded'));assert.equal(shop.version,'0.53.178');
const translations={
 '原有付费职业、商城外观与账号扩容权益':'Existing paid classes, shop outfits and account storage benefits',
 '职业礼包与直升':'Class packs and level boosts',
 'Doomcaller 礼包与老兵典籍':"Doomcaller Pack and Veteran’s Tome",
 '解锁刺客、武僧、元素使，以及全部商城服装、全部伙伴、9 个额外仓库页、10 个护符袋、10 个纹章袋与 Steam 交易许可。0.53.178 的 Doomcaller 职业、职业礼包和老兵典籍不包含在内。':'Unlocks Assassin, Monk, Elementalist, all shop outfits, all Companions, 9 extra stash pages, 10 Charm pockets, 10 Sigil pockets and the Steam trading license. The Doomcaller class, Doomcaller Pack and Veteran’s Tome introduced in 0.53.178 are excluded.',
 '已购可抵扣单品按配置售价抵扣礼包价格，最低支付 400 星星；Doomcaller 职业不计入抵扣。':'Eligible owned products reduce the pack price at their configured prices, down to a minimum of 400 Stars. The Doomcaller class gives no credit.',
 '当前商城服装权益包括 Gilded Doomcaller 外观，但不会同时解锁 Doomcaller 职业。':'Current shop outfit benefits include Gilded Doomcaller, but do not unlock the Doomcaller class.',
 'Doomcaller职业解锁':'Doomcaller class unlock',
 '只能使用钉锤。职业单买 300 星星；若还需要外观和直升，先查看 750 星星职业礼包。':'Wields maces only. The class alone costs 300 Stars. If you also want its outfit and level boost, check the 750-Star class pack first.',
 '账号已有 70 级英雄时可购买职业礼包；先单买职业后无法再购买该礼包。':'The class pack requires a level 70 hero on your account. Buying the class separately first makes you ineligible for the pack.',
 'Doomcaller 礼包':'Doomcaller Pack',
 '包含 Doomcaller 职业解锁、Gilded Doomcaller 终极外观和 1 本老兵典籍，单独购买合计 1,350 星星。':'Includes the Doomcaller class, the Gilded Doomcaller Ultimate outfit and one Veteran’s Tome, worth 1,350 Stars separately.',
 '每账号一次，且尚未拥有 Doomcaller':'Once per account; must not already own Doomcaller',
 '购买前账号须已有一个 70 级英雄。':'Your account must already have a level 70 hero before purchase.',
 '已有 Doomcaller 职业后无法购买礼包；老兵典籍可在「特别」中单独购买。':'Once you own Doomcaller, the pack is unavailable. Veteran’s Tomes remain available separately under Special.',
 '典籍留在账号内，创建新英雄时选择使用；不会自动提升已有英雄。':'The tome stays on your account until selected when creating a new hero. It does not automatically boost an existing hero.',
 '老兵典籍':"Veteran’s Tome",
 '创建新英雄时消耗 1 本，让该英雄直接从 70 级开始。装备、区域、难度进度和天顶仍从头开始。':'Consume one when creating a new hero to start at level 70. Gear, zones, difficulty progression and Zenith still start fresh.',
 '可重复购买，账号最多持有 9999 本':'Repeat purchases allowed; up to 9,999 tomes per account',
 '购买与使用均要求账号已有一个 70 级英雄。':'Both purchase and use require a level 70 hero already on your account.',
 '只对新建英雄生效，不会把现有英雄升到 70 级。':'Applies only to newly created heroes; it does not raise an existing hero to level 70.',
 '使用后即消耗，之后删除英雄也不返还。':'Consumed on use. Deleting the hero later does not refund it.',
 '不包含装备、金币或通关进度；仍需推进区域和难度。':'Does not include gear, gold or cleared stages. Zones and difficulties must still be progressed.',
 '需先拥有Doomcaller职业。':'Requires the Doomcaller class first.'
};
fs.writeFileSync(path.join(log,'systems-translations.json'),JSON.stringify(translations,null,2));
const report={gameVersion:'0.53.178',baseline:'0.53.177',authority:'Shipped recovered scripts; targeted native Godot execution. No production server behavior was directly observed.',
 sources:{pets:['core/minion_data.gd:92-132','core/endless_data.gd:35-38','core/sim.gd:2358-2390','core/sim.gd:9995-10020'],shop:['core/shop_data.gd','game/shop_view.gd:470-565','game/main_menu.gd:1295-1300','core/sim.gd:11789-11799'],trade:['core/items.gd:620-664','core/trade_house.gd:678-700','game/patch_notes.gd'],gear:['core/items.gd:81-193','core/divine_data.gd:11-13']},
 ultimatePets:{fromEndless:500,lateFrom:1000,divisorEarly:5,divisorLate:4,formula:'Each pet probability = floor(67 * monsterMaterialMultiplier * ForgeData.pouch_factor(zone, depth, 2) / 100) / (100000000 * divisor). Normal=1, elite=3, rare/miniboss=12, boss=12. Either-pet probability is twice this. No roll for repeated kills (again).',findDoesNotApply:true,eachHasOneStar:true,ordinaryPetPullExcluded:true,printsTradableUntilClaimed:true,accountUnlock:true,examples:native.petOdds,
 dragon:{moveBp:2000,killPpm:5000,bonusDropChance:0.005,pouches:['small_5000','flame_3','flame_6','flame_9','flame_15','gold_25k','gold_100k','gold_500k','gold_1m','pet_5','pet_10','cube_2','cube_5'],distribution:'Near equal bucket distribution: 1,000,000 roll domain, 13 pouches, each bucket76923 or76924 outcomes. Bag bonus works on kills outside Endless too after pet is equipped.',meanGoldPerKill:625,meanSmallTazPerKill:25/13,meanFlameTazPerKill:0.165/13,meanPetStonesPerKill:0.075/13,meanCubeTazPerKill:0.035/13},
 boneLord:{trigger:'cast event selected kind:basic, not every hit or projectile',type:'physical',coefficient:0.5,everyNth:5,extraNthHits:1,longTermMeanCoefficient:0.6,scaling:'Weapon hit, physical+generic additive group, all-damage amplification group, minion damage, expected crit, global target conditions, status amplification, enemy defenses. The trigger is basic but proc does not inherit basic/strong/special or support/aoe/dot skill multipliers.'}},
 shop:{doomcallerClass:300,ultimateOutfit:450,tome:600,pack:750,packWorth:1350,requiresExisting70:['Doomcaller Pack','Veteran’s Tome purchase and use'],packExcludesAlreadyOwnedClass:true,tomeStockLimit:9999,tomeRepeatable:true,tomeNewHeroOnly:true,tomeConsumedEvenAfterHeroDeletion:true,boost:'Sets new hero level70, xp0, Zenithlevel0/XP0, fullHP; no gear/gold/zone/difficulty progression granted.',supporter:'Does not unlock Doomcaller class, pack or tomes. Existing shop outfit fill still grants Gilded Doomcaller. Doomcaller class excluded from supporter price credit; outfit credit remains eligible.',starRecharge:'Unchanged130/350/750/1600/4200; USD/EUR/GBP cents unchanged.'},
 trade:{supportsExport:'Items.game_id now exports Support Stones only when unbound, level1, quality0 and XP0. Claiming binds to account. Active skill stones are not exportable.',tradeHouse:'Any suspect reason is recorded then cleared, so new settlements no longer take the suspect-funds hold branch. Normal TH_SETTLE_S=60s remains. Patch notes explicitly remove72h item locks and held gold.',steamInventory:'Patch notes retain 1h wait after drop for Steam inventory export.',limitations:'Backend lock removal and purchase eligibility were not observed on an authenticated live server; public statements should follow shipped patch notes and avoid claiming zero normal settlement delay.'},
 gear:{newPrimalMace:true,newPrimalEffects:6,legendaryFallback:'Doomcaller lacks direct unique pools: legendary nonweapons fall back to Knight slots; weapon pool gathers maces across class pools at equal1000weights.',mythicFallback:'Shared mythics are the intersection of all existing class pools. New class uses shared pool; divine unique pool defaults empty. Dedicated primal mace/effects are provided.',oldDropRates:'Ordinary rarity, Shiny, existing pouch and material thresholds did not change in the inspected update. Adding a seventh class changes conditional off-class selection: on an off-class roll each of6other classes replaces previous5others.'},
 validation:{pass:native.pass,nativeChecks:native.checks,shopGeneratorChecks:6,script:'work/portal/run-systems-0178.cjs',report:'work/logs/game-update-20261215b/systems-native-validation.json'},
 siteChanges:{file:'work/portal/shop.cjs',productsAdded:['class-doomcaller','skin-doomcaller-gilded','doomcaller-pack','veterans-tome'],categoryAdded:'special',translationFile:'work/logs/game-update-20261215b/systems-translations.json',assetsRequired:['icons/ui/vet_tome','avatars/doomcaller','skins/gilded/doomcaller/avatar']}};
// Gold pouches sum to1,625,000; one of13 selected with0.5% chance on each valid kill.
report.ultimatePets.dragon.meanGoldPerKill=1625000/13*0.005;
fs.writeFileSync(path.join(log,'systems-analysis.json'),JSON.stringify(report,null,2));
const odds=native.petOdds.filter(r=>r.layer===500||r.layer===1000).map(r=>`|${r.layer}|${r.kind}|${r.eachPercent.toFixed(8)}%|${(r.eachPercent*2).toFixed(8)}%|`).join('\n');
const md=`# 0.53.178 系统检查\n\n依据新包恢复代码，与177基线对比；原生Godot定向测试${native.checks}项通过。未读取线上服务端行为。\n\n## 终极宠物\n\n无尽500层起掉落，1000层起同关卡/怪物类型概率增加25%。每种各独立占据同一随机域一段，二者互斥；不是单次可以两种同掉。寻宝/金币加成不参与此概率。一般怪物1倍、精英3倍、稀有/首领12倍。\n\n|层数|怪物类型|指定一种|任一种|\n|---|---|---|---|\n${odds}\n\n终极巨龙+20%移速，每次有效击杀0.5%额外袋子，13个现存袋等权，包含5000小塔兹、3/6/9/15火焰塔兹、25k/100k/500k/1M金币、5/10宠物石、2/5立方塔兹。解锁后在非无尽战斗也能触发。只在最初刷取终极宠物本体时要求无尽500层。\n\n终极白骨领主：每次打击施放事件跟随一次50%物理武器伤害，每第5次多一次；十次打击12次宠物伤害，长期每次打击平均60%武器系数。多段命中不按段数计打击次数。宠物伤害增幅、物理/通用增伤、全伤害增幅、期望暴击、目标条件、目标易伤和防御参与；不因为由打击触发就吃打击/绝技/强击技能增伤。\n\n两种只1星，不能用宠物石抽；掉宠物印记，未认领可在交易所/Steam出售，认领账号共用。\n\n## 商城\n\n职业300星、终极外观450星、老兵典籍600星；礼包750星，价值1350星。礼包及典籍购买/使用需要账号已有70英雄，礼包要求尚未拥有新职业。先买职业会失去礼包购买资格。典籍重复买，持有上限9999，新建英雄使用，70级但装备/地图/难度/天顶从头推进，删英雄不退。\n\n支持者礼包不包括Doomcaller职业/职业礼包/典籍，新职业也不抵扣支持者价格。但当前所有shop服装填充包含Gilded Doomcaller，服装不会附赠职业。不要再写支持者含全部未来职业。\n\n## 交易与装备\n\n未绑定、等级1、品质0、经验0的辅助石新增Steam导出ID；认领后仍绑定。交易suspect只记记录不冻结，但默认60秒正常结算延时仍保留。补丁公告移除72h物品锁；Steam出库仍等掉落后1h。\n\nDoomcaller有专用Primal钉锤基底、6词条。传奇装备通过Knight非武器槽和跨职业钉锤兜底，神话池为原有职业共享神话的交集。原有掉率常量未改；新增第七职业使未命中本职业掉落时的其他职业候选从5变6。\n\n## 修改与验证\n\n已仅修改shop.cjs，新增special分类和职业/礼包/典籍，准确更新支持者权益。未运行站点生成；新翻译单独systems-translations.json。原生脚本/结果均在本任务工作目录。\n`;
fs.writeFileSync(path.join(log,'systems-analysis.md'),md);
console.log({pass:native.pass,nativeChecks:native.checks,shopProducts:shop.products.length,translations:Object.keys(translations).length});
