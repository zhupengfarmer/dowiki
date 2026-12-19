'use strict';
const fs=require('fs'),path=require('path');
let release=fs.readFileSync(path.join(__dirname,'release-status.ps1'),'utf8').replaceAll('1.9.0','1.9.1').replaceAll('2026-12-11','2026-12-12');
const start=release.indexOf('foreach($record in @('),end=release.indexOf('$cacheChecks=');
if(start<0||end<start)throw Error('Release validation anchor missing');
const validation=String.raw`foreach($record in @('portal-encyclopedia-validation-v1.9.1.json','status-content-checks.json','encyclopedia-content-checks.json','status-audit-20261212/runtime-validation.json','status-audit-20261212/search-validation.json','status-audit-20261212/baseline-validation.json')){
 $checks=Get-Content -LiteralPath (Join-Path $portalRoot ('work/logs/'+$record)) -Raw -Encoding utf8 | ConvertFrom-Json
 if($checks.passed -ne $checks.total -or $checks.total -lt 1 -or $checks.siteVersion -ne '1.9.1' -or $checks.gameVersion -ne '0.53.171'){throw "Validation incomplete: $record"}
}
$audit=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/status-audit-20261212/source-audit.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($audit.verifiedCoreScripts -ne 26 -or $audit.siteVersion -ne '1.9.1' -or $audit.gameVersion -ne '0.53.171' -or $audit.expectedApplyPairs -ne $audit.indexedApplyPairs -or $audit.missing.Count -ne 0 -or $audit.extra.Count -ne 0){throw 'Source provenance incomplete'}
$browserChecks=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/portal-encyclopedia-validation-v1.9.1.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($browserChecks.errors.Count -ne 0 -or -not ($browserChecks.checks | Where-Object {$_.name -eq 'No browser exceptions' -and $_.pass}) -or -not ($browserChecks.checks | Where-Object {$_.name -eq 'Offline exact slow query' -and $_.pass})){throw 'Browser run did not complete'}
# These original regression records remain version 1.9.0; baseline-validation verifies all affected gameplay fields unchanged.
foreach($record in @('encyclopedia-upgrade-checks.json','assassin-content-checks.json','elementalist-content-checks.json','mage-content-checks.json','ranger-content-checks.json')){
 $checks=Get-Content -LiteralPath (Join-Path $portalRoot ('work/logs/'+$record)) -Raw -Encoding utf8 | ConvertFrom-Json
 if($checks.passed -ne $checks.total -or $checks.total -lt 1 -or $checks.siteVersion -ne '1.9.0' -or $checks.gameVersion -ne '0.53.171'){throw "Baseline validation incomplete: $record"}
}
`;
release=release.slice(0,start)+validation+release.slice(end);
release=release.replace(/新增“状态效果图鉴”：[\s\S]*?查看：打开/, '修正状态图鉴搜索：搜索减速时仅显示实际减速或定身类状态，并单独标明怪物施加给玩家的异常。对减速词条对应冰冷、恍惚、束缚、锁链；对眩晕词条对应眩晕、踉跄、冻结。补全来源的触发次数、概率、范围和间隔说明，区分条件增伤类别与首领韧性计数。\n\n巨像天赋词条新增增伤说明：周期脉冲不受广度／高级广度等范围伤害节点与条件增伤影响；最大生命、物理伤害、通用增伤和暴击可提升伤害。六职业七阶段攻略与其余游戏数值沿用上一版。\n\n查看：打开');
fs.writeFileSync(path.join(__dirname,'release-status-audit.ps1'),release);console.log('Prepared 1.9.1 release');
