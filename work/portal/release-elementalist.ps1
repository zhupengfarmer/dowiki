$ErrorActionPreference = 'Stop'
$portalRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if (-not $portalRoot.StartsWith('E:\codex\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Unexpected workspace' }
$env:TEMP = Join-Path $portalRoot 'work/tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$env:npm_config_cache = Join-Path $portalRoot 'work/cache/npm'
$siteDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs/攻略站')).Path
$outputDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs')).Path
$releaseName = '攻略站-v1.3.0-game0.53.142'
$releaseZip = Join-Path $outputDir ($releaseName + '-发布包.zip')
if (Test-Path -LiteralPath $releaseZip) { throw "Release already exists: $releaseZip" }
foreach ($record in @('portal-elementalist-validation-v1.3.0.json','elementalist-content-checks.json','portal-combat-validation-v1.3.0.json')) {
 $checks = Get-Content -LiteralPath (Join-Path $portalRoot ('work/logs/' + $record)) -Raw -Encoding utf8 | ConvertFrom-Json
 if ($checks.passed -ne $checks.total -or $checks.total -lt 1) { throw "Validation incomplete: $record" }
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($siteDir, $releaseZip, [System.IO.Compression.CompressionLevel]::Optimal, $false)
$archive = [System.IO.Compression.ZipFile]::OpenRead($releaseZip)
try {
 $names = @($archive.Entries | ForEach-Object { $_.FullName.Replace('\','/') })
 foreach ($required in @('index.html','data.js','site.js','site.css','guide/elementalist/index.html','guide/elementalist/7/index.html','guide/systems/combat/index.html')) { if ($required -notin $names) { throw "Missing $required" } }
 if ($names | Where-Object { $_ -match '(^|/)(work|recovered|node_modules|\.godot)/|\.log$|\.gdc$|\.gd$' }) { throw 'Private file included' }
 $zipEntries = $names.Count
} finally { $archive.Dispose() }
Copy-Item -LiteralPath $releaseZip -Destination (Join-Path $outputDir '攻略站-发布包.zip') -Force
$doc = @'
# DUNGEKON Wiki 与攻略站 · v1.3.0

游戏资料版本：0.53.142。更新日期：2026-12-11。

本次新增元素使七阶段升级攻略、棱彩吸血血月配装，以及技能、升华、主副星盘、纹章、辅助、宠物、护符、强化、宝石与资源操作。保留骑士、武僧攻略、游戏百科、商城和战斗手册。

直接查看：打开“攻略站/index.html”，点击元素使攻略。也可打开“攻略站/guide/elementalist/index.html”。

部署：将发布包解压后的全部文件上传到支持静态网站的托管平台，发布根目录就是含有 index.html、data.js、site.js、site.css 的目录。无需数据库或构建服务器。保留所有子目录与原版图标文件；网站目前未绑定域名，也未公开部署。

独立页面可以直接访问和刷新。站点适配桌面窗口，支持搜索、收藏与离线打开。

攻略入口：guide/elementalist/；八个阶段入口为 guide/elementalist/0/ 至 guide/elementalist/7/。更新记录：updates/。

元素使血月配置有装备、技能等级和吸血伙伴条件，不保证刚到 70 即可使用，也不承诺从零开始的固定成型时间。请按各阶段操作和实际掉落推进。

公开站点仅包含 Wiki、攻略结论和操作，不含研究脚本、模拟记录、游戏源码或验证报告。
'@
Set-Content -LiteralPath (Join-Path $outputDir ($releaseName + '-使用与部署.md')) -Value $doc -Encoding utf8
Set-Content -LiteralPath (Join-Path $outputDir '攻略站-使用与部署.md') -Value $doc -Encoding utf8
$shots = Join-Path $portalRoot 'work/logs/portal-elementalist-screenshots'
foreach ($entry in @(@('stage-6.png','元素使攻略预览.png'),@('skills-and-ascendancy.png','元素使技能配装预览.png'),@('home.png','首页预览.png'),@('updates.png','更新记录预览.png'))) {
 Copy-Item -LiteralPath (Join-Path $shots $entry[0]) -Destination (Join-Path $outputDir ($releaseName + '-' + $entry[1]))
}
$files = @(Get-ChildItem -LiteralPath $outputDir -File | Where-Object { $_.Name.StartsWith($releaseName + '-') } | ForEach-Object {
 @{file=$_.Name; bytes=$_.Length; sha256=(Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()}
})
@{siteVersion='1.3.0';gameVersion='0.53.142';date='2026-12-11';guide='guide/elementalist/';zipEntries=$zipEntries;files=$files} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $outputDir ($releaseName + '-交付清单.json')) -Encoding utf8
Write-Output ($releaseName + ' / ' + $zipEntries + ' files / ' + (Get-Item -LiteralPath $releaseZip).Length + ' bytes')
