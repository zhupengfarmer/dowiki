'use strict';
const fs=require('fs'),path=require('path');
let release=fs.readFileSync(path.join(__dirname,'release-status-audit.ps1'),'utf8').replaceAll('1.9.1','1.10.0');
const start=release.indexOf('foreach($record in @('),end=release.indexOf('$cacheChecks=');
const validation=String.raw`foreach($record in @('portal-encyclopedia-validation-v1.10.0.json','status-content-checks.json','encyclopedia-content-checks.json','damage-scaling-20261212/runtime-validation.json','damage-scaling-20261212/content-validation.json','status-audit-20261212/search-validation.json','damage-scaling-20261212/baseline-validation.json')){
 $checks=Get-Content -LiteralPath (Join-Path $portalRoot ('work/logs/'+$record)) -Raw -Encoding utf8 | ConvertFrom-Json
 if($checks.passed -ne $checks.total -or $checks.total -lt 1 -or $checks.siteVersion -ne '1.10.0' -or $checks.gameVersion -ne '0.53.171'){throw "Validation incomplete: $record"}
}
$audit=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/damage-scaling-20261212/source-provenance.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($audit.verifiedCoreScripts -ne 26 -or $audit.gameVersion -ne '0.53.171' -or $audit.installedPackageSha256 -ne (Get-FileHash -LiteralPath 'F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck' -Algorithm SHA256).Hash.ToLowerInvariant()){throw 'Source provenance mismatch'}
$coverage=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/damage-scaling-20261212/scaling-coverage.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($coverage.unknown.Count -ne 0 -or $coverage.entryCount -ne 2702 -or $coverage.componentCount -ne 1157){throw 'Effect coverage incomplete'}
$browserChecks=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/portal-encyclopedia-validation-v1.10.0.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($browserChecks.errors.Count -ne 0 -or -not ($browserChecks.checks | Where-Object {$_.name -eq 'No browser exceptions' -and $_.pass}) -or -not ($browserChecks.checks | Where-Object {$_.name -eq 'Offline exact slow search' -and $_.pass})){throw 'Browser checks incomplete'}
`;
if(start<0||end<start)throw Error('Missing release validation anchor');release=release.slice(0,start)+validation+release.slice(end);
release=release.replace(/修正状态图鉴搜索：[\s\S]*?查看：打开/,'本版补全热冲击→易伤、过载→踉跄的条件链；热冲击、碎裂、过载新增独立词条。各技能、天赋、装备纹章、宠物与状态按伤害组成说明实际加成。标明当前版本元素装备的反应后额外伤害不提供实际伤害收益。职业筛选包含通用内容，完整职业名搜索可叠加部位与品质筛选。\n\n查看：打开');
release=release.replace("'statuses/index.html','tools/affixes/index.html'","'statuses/index.html','enemies/reaction/index.html','enemies/reaction/thermal/index.html','enemies/reaction/shatter/index.html','enemies/reaction/overload/index.html','tools/affixes/index.html'");
fs.writeFileSync(path.join(__dirname,'release-damage.ps1'),release);console.log('Prepared v1.10.0 release');
