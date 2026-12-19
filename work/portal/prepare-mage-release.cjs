const fs=require('fs');
let s=fs.readFileSync(__dirname+'/release-update.ps1','utf8').replaceAll('1.5.0','1.6.0').replaceAll('portal-update-validation','portal-mage-validation');
s=s.replace("'assassin-content-checks.json','elementalist-content-checks.json'","'assassin-content-checks.json','elementalist-content-checks.json','mage-content-checks.json'");
s=s.replace("'guide/assassin/7/index.html',","'guide/mage/7/index.html','guide/assassin/7/index.html',");
s=s.replace('本次同步新版技能、天赋图标与百科，更新骑士、武僧、元素使、刺客八阶段攻略的资源安排和血月攻关条件；新增纹章融合、自动入库、满包掉落丢失、邮件保留及拍卖说明。补充属性最终生效上限，修正元素化身实际施放距离。','本次新增法师七阶段升级和 70 后黄昏、血月准备，补齐技能、升华、主副星盘、配装、纹章、辅助、宠物、护符、强化、宝石、药水和资源操作。法师血月后段仍需继续成长，页面列出转型条件与回血首领门槛。');
s=s.replace('新版重点在“攻略 → 0.53.170 开荒调整”、四职业攻略、纹章手册、掉落手册、伤害与战斗机制和更新记录。','进入“攻略 → 法师开荒”，或直接打开“攻略站/guide/mage/index.html”。八个阶段均可独立访问。原四职业攻略和百科保留。');
s=s.replace('旧版 1.4.0 发布包保留，可供回退。','旧版发布包保留，可供回退。');
fs.writeFileSync(__dirname+'/release-mage.ps1',s);
