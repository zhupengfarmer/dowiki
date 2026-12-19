'use strict';
const fs=require('fs'),path=require('path');
let s=fs.readFileSync(path.join(__dirname,'release-combat-audit.ps1'),'utf8').replaceAll('combat-audit-20261212','thorns-bd-20261212').replaceAll('1.11.1','1.11.2').replaceAll('1352','1652').replaceAll('259','309').replaceAll('baseline=222','baseline=236');
s=s.replace("$files=@(Get-ChildItem",`$entries=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/thorns-bd-20261212/entry-browser-validation.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($entries.passed -ne $entries.total -or $entries.total -lt 16 -or $entries.errors.Count){throw 'Thorns detail page verification incomplete'}
$files=@(Get-ChildItem`);
s=s.replace('calculatorVectors=96','calculatorVectors=96;thornsDetailBrowser=16');
fs.writeFileSync(path.join(__dirname,'release-thorns-bd.ps1'),s);
let md=fs.readFileSync(path.join(__dirname,'statistics-deploy.md'),'utf8').replace(/本次战斗手册更新：[^\n]*/, '本次网站更新：条件增伤改为逐项输入并按目标状态计算；补充荆棘、万针、荆棘领、刃片腿甲与巨像说明。替换网站文件后保留原统计数据目录。');
fs.writeFileSync(path.join(__dirname,'statistics-deploy.md'),md);
let test=fs.readFileSync(path.join(__dirname,'test-packaged-thorns.cjs'),'utf8');
const marker=" const product=d.shop.products.find(p=>p.key==='market');";
test=test.replace(marker,` check('Split conditions packaged',js.includes('function combatConditionDefs()')&&!js.includes('read(\\'condition\\')'));
 check('Thorns detail notes packaged',d.entries['stat:thorns'].mechanicsNotes.length===5&&d.entries['node:sp_artificer_siegewright_1'].mechanicsNotes.length===3);
 const product=d.shop.products.find(p=>p.key==='market');`);
fs.writeFileSync(path.join(__dirname,'test-packaged-thorns.cjs'),test);
console.log('Prepared release checks and both deployment bundles');
