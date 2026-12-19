$ErrorActionPreference = 'Stop'
$portalRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if (-not $portalRoot.StartsWith('E:\codex\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Unexpected workspace' }
$env:TEMP = Join-Path $portalRoot 'work/tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$env:npm_config_cache = Join-Path $portalRoot 'work/cache/npm'
$siteDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs/攻略站')).Path
$outputDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs')).Path
$releaseName = '攻略站-v1.4.0-game0.53.142'
$releaseZip = Join-Path $outputDir ($releaseName + '-发布包.zip')
if (Test-Path -LiteralPath $releaseZip) { throw "Release already exists: $releaseZip" }
foreach ($record in @('portal-assassin-validation-v1.4.0.json','assassin-content-checks.json','portal-combat-validation-v1.4.0.json')) {
 $checks = Get-Content -LiteralPath (Join-Path $portalRoot ('work/logs/' + $record)) -Raw -Encoding utf8 | ConvertFrom-Json
 if ($checks.passed -ne $checks.total -or $checks.total -lt 1 -or $checks.siteVersion -ne '1.4.0') { throw "Validation incomplete: $record" }
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($siteDir, $releaseZip, [System.IO.Compression.CompressionLevel]::Optimal, $false)
$archive = [System.IO.Compression.ZipFile]::OpenRead($releaseZip)
try {
 $names = @($archive.Entries | ForEach-Object { $_.FullName.Replace('\','/') })
 foreach ($required in @('index.html','data.js','site.js','site.css','classes/assassin/index.html','guide/assassin/index.html','guide/assassin/7/index.html','guide/elementalist/7/index.html','guide/knight/7/index.html','guide/monk/7/index.html','updates/index.html')) { if ($required -notin $names) { throw "Missing $required" } }
 if ($names | Where-Object { $_ -match '(^|/)(work|recovered|node_modules|\.godot)/|\.log$|\.gdc$|\.gd$|research|evidence' }) { throw 'Private file included' }
 $zipEntries = $names.Count
} finally { $archive.Dispose() }
Copy-Item -LiteralPath $releaseZip -Destination (Join-Path $outputDir '攻略站-发布包.zip') -Force
$doc = @'
# DUNGEKON Wiki 与攻略站 · v1.4.0

游戏资料版本：0.53.142。更新日期：2026-12-11。

本次新增刺客七阶段升级攻略、普通后期速刷星盘及黄昏／血月备战，覆盖技能、武器、升华、主副星盘、纹章、辅助、伙伴、护符、强化、宝石、药水和资源。修正刺客职业被动的回血描述。保留骑士、武僧、元素使攻略、游戏百科、商城和战斗手册。

直接查看：打开“攻略站/index.html”，在首页进入刺客攻略。也可直接打开“攻略站/guide/assassin/index.html”。七个升级阶段与 70 后页面分别位于 guide/assassin/0/ 至 guide/assassin/7/。更新记录位于 updates/。

部署：解压发布包，将其中全部文件上传到静态网站托管平台。发布根目录就是包含 index.html、data.js、site.js、site.css 的目录。无需数据库、服务器端程序或在线构建。保留全部子目录及图标，独立页面可直接访问与刷新。

网站支持桌面窗口、全站搜索、收藏、大图大字阅读和离线打开。目前未绑定域名，未公开部署。

升级路线与高难度配装分阶段选择，血月备战页面不承诺刚到 70 即可全通，也不把实验条件下的技能对比换算为从零开荒的固定用时。

公开站点只包含游戏 Wiki、攻略结论与操作；不包含计算过程、研究脚本、参考资料、游戏源码或验证记录。
'@
Set-Content -LiteralPath (Join-Path $outputDir ($releaseName + '-使用与部署.md')) -Value $doc -Encoding utf8
Set-Content -LiteralPath (Join-Path $outputDir '攻略站-使用与部署.md') -Value $doc -Encoding utf8
$shots = Join-Path $portalRoot 'work/logs/portal-assassin-screenshots'
foreach ($entry in @(@('stage-6.png','刺客攻略预览.png'),@('skills-and-ascendancy.png','刺客技能配装预览.png'),@('updates.png','更新记录预览.png'))) {
 Copy-Item -LiteralPath (Join-Path $shots $entry[0]) -Destination (Join-Path $outputDir ($releaseName + '-' + $entry[1]))
}
$files = @(Get-ChildItem -LiteralPath $outputDir -File | Where-Object { $_.Name.StartsWith($releaseName + '-') } | ForEach-Object {
 @{file=$_.Name; bytes=$_.Length; sha256=(Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()}
})
@{siteVersion='1.4.0';gameVersion='0.53.142';date='2026-12-11';guide='guide/assassin/';zipEntries=$zipEntries;files=$files} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $outputDir ($releaseName + '-交付清单.json')) -Encoding utf8
Write-Output ($releaseName + ' / ' + $zipEntries + ' files / ' + (Get-Item -LiteralPath $releaseZip).Length + ' bytes')
