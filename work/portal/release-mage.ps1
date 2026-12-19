$ErrorActionPreference = 'Stop'
$portalRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if (-not $portalRoot.StartsWith('E:\codex\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Unexpected workspace' }
$env:TEMP = Join-Path $portalRoot 'work/tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$siteDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs/攻略站')).Path
$outputDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs')).Path
$releaseName = '攻略站-v1.6.0-game0.53.170'
$releaseZip = Join-Path $outputDir ($releaseName + '-发布包.zip')
if (Test-Path -LiteralPath $releaseZip) { throw 'Release already exists' }
foreach ($record in @('portal-mage-validation-v1.6.0.json','assassin-content-checks.json','elementalist-content-checks.json','mage-content-checks.json')) {
 $checks = Get-Content -LiteralPath (Join-Path $portalRoot ('work/logs/' + $record)) -Raw -Encoding utf8 | ConvertFrom-Json
 if ($checks.passed -ne $checks.total -or $checks.total -lt 1 -or $checks.siteVersion -ne '1.6.0' -or $checks.gameVersion -ne '0.53.170') { throw "Validation incomplete: $record" }
}
$buildReport = Get-Content -LiteralPath (Join-Path $portalRoot 'work/portal/build-report.json') -Raw | ConvertFrom-Json
if ($buildReport.missing.Count -ne 0) { throw 'Missing game images' }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($siteDir, $releaseZip, [System.IO.Compression.CompressionLevel]::Optimal, $false)
$archive = [System.IO.Compression.ZipFile]::OpenRead($releaseZip)
try {
 $names = @($archive.Entries | ForEach-Object { $_.FullName.Replace('\','/') })
 foreach ($required in @('index.html','data.js','site.js','site.css','classes/skill/r_ballista_poi/index.html','guide/systems/version-0170/index.html','guide/mage/7/index.html','guide/assassin/7/index.html','guide/elementalist/7/index.html','guide/knight/7/index.html','guide/monk/7/index.html','updates/index.html')) { if ($required -notin $names) { throw "Missing $required" } }
 if ($names | Where-Object { $_ -match '(^|/)(work|recovered|node_modules|\.godot)/|\.log$|\.gdc$|\.gd$|research|evidence' }) { throw 'Private file included' }
 $zipEntries = $names.Count
} finally { $archive.Dispose() }
Copy-Item -LiteralPath $releaseZip -Destination (Join-Path $outputDir '攻略站-发布包.zip') -Force
$doc = @'
# DUNGEKON Wiki 与攻略站 · v1.6.0

游戏资料版本：0.53.170。更新日期：2026-12-11。

本次新增法师七阶段升级和 70 后黄昏、血月准备，补齐技能、升华、主副星盘、配装、纹章、辅助、宠物、护符、强化、宝石、药水和资源操作。法师血月后段仍需继续成长，页面列出转型条件与回血首领门槛。

查看：打开“攻略站/index.html”。进入“攻略 → 法师开荒”，或直接打开“攻略站/guide/mage/index.html”。八个阶段均可独立访问。原四职业攻略和百科保留。

部署：解压发布包，将全部文件上传到静态托管平台。根目录应包含 index.html、data.js、site.js、site.css 与 assets。无需数据库或在线构建。保留全部子目录，确保各级 index.html 可直接访问。

网站面向桌面窗口，支持搜索、收藏、大图大字阅读和离线打开。尚未公开部署、绑定域名。若以前部署过旧版本，更新后刷新 HTML、data.js、site.js 与 site.css 缓存；游戏图片使用新版文件名。

公开包只含 Wiki、攻略结论与操作，不含计算记录、测试过程、参考资料或恢复源码。旧版发布包保留，可供回退。
'@
foreach ($name in @(($releaseName + '-使用与部署.md'),'攻略站-使用与部署.md')) { Set-Content -LiteralPath (Join-Path $outputDir $name) -Value $doc -Encoding utf8 }
$hash = (Get-FileHash -LiteralPath $releaseZip -Algorithm SHA256).Hash.ToLowerInvariant()
@{siteVersion='1.6.0';gameVersion='0.53.170';date='2026-12-11';zipEntries=$zipEntries;zip=(Split-Path -Leaf $releaseZip);bytes=(Get-Item -LiteralPath $releaseZip).Length;sha256=$hash;publicOnly=$true} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $outputDir ($releaseName + '-交付清单.json')) -Encoding utf8
Write-Output ($releaseName + ' / ' + $zipEntries + ' files / ' + (Get-Item -LiteralPath $releaseZip).Length + ' bytes')
