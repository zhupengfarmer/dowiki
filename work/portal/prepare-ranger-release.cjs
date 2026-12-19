const fs=require('fs');let s=fs.readFileSync(__dirname+'/release-mage.ps1','utf8').replaceAll('1.6.0','1.7.0').replaceAll('portal-mage-validation','portal-ranger-validation');
s=s.replace("'mage-content-checks.json'","'mage-content-checks.json','ranger-content-checks.json'").replace("'guide/mage/7/index.html',","'guide/ranger/7/index.html','guide/mage/7/index.html',");
s=s.replace('本次新增法师七阶段升级和 70 后黄昏、血月准备，补齐技能、升华、主副星盘、配装、纹章、辅助、宠物、护符、强化、宝石、药水和资源操作。法师血月后段仍需继续成长，页面列出转型条件与回血首领门槛。','本次新增弓箭游侠七阶段升级和 70 后黄昏、血月攻关指南，配齐技能、升华、主副星盘、配装、纹章、辅助、宠物、护符、强化、宝石、药水和资源预算。血月需要继续养成，页面区分区域承伤与回血首领输出门槛；不承诺刚到 70 即全通。');
s=s.replace('进入“攻略 → 法师开荒”，或直接打开“攻略站/guide/mage/index.html”。八个阶段均可独立访问。原四职业攻略和百科保留。','进入“攻略 → 游侠开荒”，或直接打开“攻略站/guide/ranger/index.html”。八个阶段均可独立访问，六职业攻略入口齐备，原百科与系统手册保留。');
fs.writeFileSync(__dirname+'/release-ranger.ps1',s);
