$ErrorActionPreference = 'Stop'
$portalRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if (-not $portalRoot.StartsWith('E:\codex\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Unexpected workspace' }
$env:TEMP = Join-Path $portalRoot 'work/tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$env:npm_config_cache = Join-Path $portalRoot 'work/cache/npm'
$env:PYTHONPYCACHEPREFIX = Join-Path $portalRoot 'work/cache/python'
$siteDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs/攻略站')).Path
$outputDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs')).Path
$releaseName = '攻略站-v1.2.1-game0.53.142'
$releaseZip = Join-Path $outputDir ($releaseName + '-发布包.zip')
if (Test-Path -LiteralPath $releaseZip) { throw "Release already exists: $releaseZip" }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($siteDir, $releaseZip, [System.IO.Compression.CompressionLevel]::Optimal, $false)
Copy-Item -LiteralPath $releaseZip -Destination (Join-Path $outputDir '攻略站-发布包.zip') -Force
$shotDir = Join-Path $portalRoot 'work/logs/portal-combat-screenshots'
$images = @{
 '01-伤害机制-入口.png'='伤害机制预览.png'
 '02-伤害机制-计算器.png'='伤害计算器预览.png'
 '03-伤害机制-元素反应.png'='元素反应预览.png'
 '04-伤害机制-药水.png'='药水机制预览.png'
 '05-伤害机制-更新记录.png'='更新记录预览.png'
}
foreach ($imageName in $images.Keys) {
 Copy-Item -LiteralPath (Join-Path $shotDir $imageName) -Destination (Join-Path $outputDir ($releaseName + '-' + $images[$imageName]))
}
$guidePath = Join-Path $outputDir '攻略站-使用与部署.md'
$guide = Get-Content -LiteralPath $guidePath -Raw -Encoding utf8
if (-not $guide.Contains('15 章伤害与战斗机制')) {
 $guide = $guide.Replace('发布目录中没有计算记录', '新增 15 章伤害与战斗机制：武器与主属性、职业系数、增伤分组、暴击、元素反应、异常、召唤、承伤与药水；附直接命中词条计算器。入口：guide/systems/combat/，兼容入口：guide/combat/。' + "`n`n" + '发布目录中没有计算记录')
 $guide += "`n战斗手册正文维护入口：work/portal/combat-content.cjs；界面与样式：combat-ui.fragment.js、combat.css。完整 build.cjs 会自动应用 update-combat.cjs；单独更新正文也可运行 update-combat.cjs，再重新打包。`n"
}
Set-Content -LiteralPath $guidePath -Value $guide -Encoding utf8
$versionedGuide = $guide.Replace('# DUNGEKON Wiki 与攻略站', '# DUNGEKON Wiki 与攻略站 · v1.2.1 / 游戏 0.53.142').Replace('攻略站-发布包.zip', $releaseName + '-发布包.zip').Replace('攻略站-启动预览.cmd', $releaseName + '-启动预览.cmd')
Set-Content -LiteralPath (Join-Path $outputDir ($releaseName + '-使用与部署.md')) -Value $versionedGuide -Encoding utf8
Copy-Item -LiteralPath (Join-Path $outputDir '攻略站-启动预览.cmd') -Destination (Join-Path $outputDir ($releaseName + '-启动预览.cmd'))
$archive = [System.IO.Compression.ZipFile]::OpenRead($releaseZip)
try {
 $names = @($archive.Entries | ForEach-Object { $_.FullName.Replace('\','/') })
 foreach ($required in @('index.html','data.js','site.js','site.css','guide/combat/index.html','guide/systems/combat/index.html')) { if ($required -notin $names) { throw "Missing $required" } }
 if ($names | Where-Object { $_ -match '(^|/)(work|recovered|node_modules|\.godot)/|\.log$|\.gdc$|\.gd$' }) { throw 'Private file included' }
 $zipEntries = $names.Count
} finally { $archive.Dispose() }
$files = @(Get-ChildItem -LiteralPath $outputDir -File | Where-Object { $_.Name.StartsWith($releaseName + '-') } | ForEach-Object {
 @{ file=$_.Name; bytes=$_.Length; sha256=(Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant() }
})
$manifest = @{ siteVersion='1.2.1'; gameVersion='0.53.142'; date='2026-12-11'; article='guide/systems/combat/'; chapters=15; zipEntries=$zipEntries; files=$files }
$manifest | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $outputDir ($releaseName + '-交付清单.json')) -Encoding utf8
Write-Output ($releaseName + ' · ' + $zipEntries + ' files · ' + (Get-Item -LiteralPath $releaseZip).Length + ' bytes')
