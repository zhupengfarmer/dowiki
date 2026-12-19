$ErrorActionPreference='Stop'
$portalRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $portalRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected workspace'}
$env:TEMP=Join-Path $portalRoot 'work/tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$siteDir=(Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs/攻略站')).Path
$outputDir=Join-Path $portalRoot 'outputs'
$releaseName='攻略站-v1.10.0-game0.53.171'
$releaseZip=Join-Path $outputDir ($releaseName+'-发布包.zip')
$buildDir=Join-Path $portalRoot 'work/build'
[void][IO.Directory]::CreateDirectory($buildDir)
$stagingZip=Join-Path $buildDir ($releaseName+'-'+[Guid]::NewGuid().ToString('N')+'.zip')
foreach($record in @('portal-encyclopedia-validation-v1.10.0.json','status-content-checks.json','encyclopedia-content-checks.json','damage-scaling-20261212/runtime-validation.json','damage-scaling-20261212/content-validation.json','status-audit-20261212/search-validation.json','damage-scaling-20261212/baseline-validation.json')){
 $checks=Get-Content -LiteralPath (Join-Path $portalRoot ('work/logs/'+$record)) -Raw -Encoding utf8 | ConvertFrom-Json
 if($checks.passed -ne $checks.total -or $checks.total -lt 1 -or $checks.siteVersion -ne '1.10.0' -or $checks.gameVersion -ne '0.53.171'){throw "Validation incomplete: $record"}
}
$audit=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/damage-scaling-20261212/source-provenance.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($audit.verifiedCoreScripts -ne 26 -or $audit.gameVersion -ne '0.53.171' -or $audit.installedPackageSha256 -ne (Get-FileHash -LiteralPath 'F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck' -Algorithm SHA256).Hash.ToLowerInvariant()){throw 'Source provenance mismatch'}
$coverage=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/damage-scaling-20261212/scaling-coverage.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($coverage.unknown.Count -ne 0 -or $coverage.entryCount -ne 2702 -or $coverage.componentCount -ne 1157){throw 'Effect coverage incomplete'}
$browserChecks=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/portal-encyclopedia-validation-v1.10.0.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($browserChecks.errors.Count -ne 0 -or -not ($browserChecks.checks | Where-Object {$_.name -eq 'No browser exceptions' -and $_.pass}) -or -not ($browserChecks.checks | Where-Object {$_.name -eq 'Offline exact slow search' -and $_.pass})){throw 'Browser checks incomplete'}
$cacheChecks=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/game-update-20261211/buff-cache-validation.json') -Raw | ConvertFrom-Json
if($cacheChecks.passed -ne $cacheChecks.total){throw 'Buff regression failed'}
$xpChecks=Get-Content -LiteralPath (Join-Path $portalRoot 'work/logs/game-update-20261211/experience-validation.json') -Raw | ConvertFrom-Json
if($xpChecks.passed -ne $xpChecks.total -or $xpChecks.originalFunctionCases -ne 4900){throw 'Experience verification failed'}
$report=Get-Content -LiteralPath (Join-Path $portalRoot 'work/portal/build-report.json') -Raw | ConvertFrom-Json
if($report.missing.Count -ne 0 -or $report.export -ne 0){throw 'Unresolved images'}
$files=@(Get-ChildItem -LiteralPath $siteDir -File -Recurse)
$assetSet=[Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
foreach($f in $files | Where-Object {$_.Extension -in @('.html','.js','.css')}){
 foreach($m in [regex]::Matches([IO.File]::ReadAllText($f.FullName),'assets/[a-f0-9]{16}\.png')){[void]$assetSet.Add($m.Value)}
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip=[IO.Compression.ZipFile]::Open($stagingZip,[IO.Compression.ZipArchiveMode]::Create)
try{
 foreach($f in $files){
  if(($f.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0){throw 'Unexpected link'}
  $rel=[IO.Path]::GetRelativePath($siteDir,$f.FullName).Replace('\','/')
  if($rel.StartsWith('assets/') -and -not $assetSet.Contains($rel)){continue}
  if($rel -match '(^|/)(work|recovered|node_modules|\.godot)/|\.log$|\.gdc$|\.gd$|research|evidence'){throw "Private file: $rel"}
  [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip,$f.FullName,$rel,[IO.Compression.CompressionLevel]::Optimal)
 }
}finally{$zip.Dispose()}
$zip=[IO.Compression.ZipFile]::OpenRead($stagingZip)
try{
 $names=@($zip.Entries | ForEach-Object {$_.FullName})
 foreach($required in @('index.html','data.js','site.js','site.css','statuses/index.html','enemies/reaction/index.html','enemies/reaction/thermal/index.html','enemies/reaction/shatter/index.html','enemies/reaction/overload/index.html','tools/affixes/index.html','tools/acquisition/index.html','guide/systems/conditions/index.html','guide/systems/version-0171/index.html','guide/ranger/7/index.html','guide/mage/7/index.html','guide/assassin/7/index.html','guide/elementalist/7/index.html','guide/knight/7/index.html','guide/monk/7/index.html','updates/index.html')){if($required -notin $names){throw "Missing $required"}}
 foreach($asset in $assetSet){if($asset -notin $names){throw "Missing $asset"}}
 foreach($entry in $zip.Entries){
  $stream=$entry.Open()
  try{$sha=[Security.Cryptography.SHA256]::Create();$entryHash=[Convert]::ToHexString($sha.ComputeHash($stream))}finally{$stream.Dispose();$sha.Dispose()}
  $sourceHash=(Get-FileHash -LiteralPath (Join-Path $siteDir $entry.FullName) -Algorithm SHA256).Hash
  if($entryHash -ne $sourceHash){throw ('Package mismatch: '+$entry.FullName)}
 }
 $zipEntries=$names.Count
}finally{$zip.Dispose()}
Move-Item -LiteralPath $stagingZip -Destination $releaseZip -Force
Copy-Item -LiteralPath $releaseZip -Destination (Join-Path $outputDir '攻略站-发布包.zip') -Force
$doc=@'
# DUNGEKON Wiki 与攻略站 · v1.10.0

游戏资料版本：0.53.171。维护日期：2026-12-12。

本版补全热冲击→易伤、过载→踉跄的条件链；热冲击、碎裂、过载新增独立词条。各技能、天赋、装备纹章、宠物与状态按伤害组成说明实际加成。标明当前版本元素装备的反应后额外伤害不提供实际伤害收益。职业筛选包含通用内容，完整职业名搜索可叠加部位与品质筛选。

查看：打开“攻略站/index.html”。首页“状态与触发”可进入新图鉴；“敌人”和“攻略”导航也有入口。状态图鉴支持 #EnemySlow 等深链接；每个状态仍有独立词条。支持桌面阅读与离线打开。

部署：解压发布包，把全部文件上传静态托管平台，保留子目录和各级 index.html。根目录应包含 index.html、data.js、site.js、site.css 与 assets。无需数据库或在线构建。更新已有部署时刷新 HTML、JS、CSS 缓存。图片使用版本化文件名；旧版发布包保留供回退。

此次提供可部署包，尚未绑定域名或公开上线。公开包仅包含玩家百科、攻略结论和操作工具；计算记录、恢复源码、比对和验证记录保存在站外维护目录。
'@
foreach($name in @(($releaseName+'-使用与部署.md'),'攻略站-使用与部署.md')){Set-Content -LiteralPath (Join-Path $outputDir $name) -Value $doc -Encoding utf8}
$hash=(Get-FileHash -LiteralPath $releaseZip -Algorithm SHA256).Hash.ToLowerInvariant()
@{siteVersion='1.10.0';gameVersion='0.53.171';date='2026-12-12';zipEntries=$zipEntries;currentAssets=$assetSet.Count;zip=(Split-Path -Leaf $releaseZip);bytes=(Get-Item -LiteralPath $releaseZip).Length;sha256=$hash;publicOnly=$true} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $outputDir ($releaseName+'-交付清单.json')) -Encoding utf8
Write-Output ($releaseName+' / '+$zipEntries+' files / '+(Get-Item -LiteralPath $releaseZip).Length+' bytes / '+$hash)
