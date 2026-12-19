'use strict';
const fs=require('fs'),path=require('path');
let source=fs.readFileSync(path.join(__dirname,'release-0172.ps1'),'utf8').replaceAll('1.11.0','1.11.1').replaceAll('game-update-20261212','combat-audit-20261212');
source=source.replace("$records=@('runtime-validation.json','content-validation.json','baseline-validation.json','statistics-validation.json','trade-validation.json')","$records=@('content-validation.json','baseline-validation.json','statistics-validation.json')");
source=source.replace("$v=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/portal-encyclopedia-validation-v1.11.1.json')",`$runtime=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/combat-audit-20261212/runtime-validation.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($runtime.passed -ne $runtime.total -or $runtime.total -ne 1352 -or $runtime.failures.Count -or $runtime.gameVersion -ne '0.53.172'){throw 'Original function runtime verification incomplete'}
$focused=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/portal-combat-validation-v1.11.1.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($focused.passed -ne $focused.total -or $focused.total -ne 259 -or $focused.errors.Count){throw 'Combat browser verification incomplete'}
$v=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/portal-encyclopedia-validation-v1.11.1.json')`);
source=source.replace("runtime=79325;damageContent=32554;baseline=6014;statistics=26;trading=15;browser=442","runtime=1352;damageContent=32554;baseline=222;statistics=26;combatBrowser=259;regressionBrowser=442;calculatorVectors=96");
source=source.replace("'guide/systems/version-0172/index.html'","'guide/systems/combat/index.html','guide/combat/index.html','guide/systems/version-0172/index.html'");
fs.writeFileSync(path.join(__dirname,'release-combat-audit.ps1'),source);
let cleanup=fs.readFileSync(path.join(__dirname,'cleanup-0172.ps1'),'utf8').replaceAll('game-update-20261212','combat-audit-20261212');
const start=cleanup.indexOf('$relativeTargets=@('),end=cleanup.indexOf('\n$plan=@()',start),targets=[
 'work/cache/combat-audit-20261212-browser','work/cache/combat-audit-20261212-combat-browser','work/build/combat-audit-20261212',
 'work/tests/combat-audit-20261212/.godot','work/tests/combat-audit-20261212/user','work/tests/combat-audit-20261212/core','work/tests/combat-audit-20261212/game',
 'work/tests/combat-audit-20261212/test.gd.uid','work/tests/combat-audit-20261212/combat-actual.json','work/tests/combat-audit-20261212/runtime-tables.json',
 'work/tests/combat-audit-20261212/combat-browser-stats','work/tests/combat-audit-20261212/regression-stats','work/tests/combat-audit-20261212/statistics-unit','work/tests/combat-audit-20261212/packaged'
];
if(start<0||end<0)throw Error('Cleanup bounds');cleanup=cleanup.slice(0,start)+'$relativeTargets=@(\n'+targets.map(t=>" '"+t+"'").join(',\n')+'\n)'+cleanup.slice(end);
fs.writeFileSync(path.join(__dirname,'cleanup-combat-audit.ps1'),cleanup);
