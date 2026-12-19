$ErrorActionPreference = 'Stop'
$portalRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if (-not $portalRoot.StartsWith('E:\codex\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Unexpected workspace' }
$env:TEMP = Join-Path $portalRoot 'work/tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$siteDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs/攻略站')).Path
$outputDir = (Resolve-Path -LiteralPath (Join-Path $portalRoot 'outputs')).Path
$releaseName = '攻略站-v1.8.0-game0.53.170'
$releaseZip = Join-Path $outputDir ($releaseName + '-发布包.zip')
if (Test-Path -LiteralPath $releaseZip) { throw 'Release already exists' }
foreach ($record in @('portal-encyclopedia-validation-v1.8.0.json','encyclopedia-content-checks.json','encyclopedia-upgrade-checks.json','assassin-content-checks.json','elementalist-content-checks.json','mage-content-checks.json','ranger-content-checks.json')) {
 $checks = Get-Content -LiteralPath (Join-Path $portalRoot ('work/logs/' + $record)) -Raw -Encoding utf8 | ConvertFrom-Json
 if ($checks.passed -ne $checks.total -or $checks.total -lt 1 -or $checks.siteVersion -ne '1.8.0' -or $checks.gameVersion -ne '0.53.170') { throw "Validation incomplete: $record" }
}
$buildReport = Get-Content -LiteralPath (Join-Path $portalRoot 'work/portal/build-report.json') -Raw | ConvertFrom-Json
if ($buildReport.missing.Count -ne 0) { throw 'Missing game images' }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($siteDir, $releaseZip, [System.IO.Compression.CompressionLevel]::Optimal, $false)
$archive = [System.IO.Compression.ZipFile]::OpenRead($releaseZip)
try {
 $names = @($archive.Entries | ForEach-Object { $_.FullName.Replace('\','/') })
 foreach ($required in @('index.html','data.js','site.js','site.css','tools/affixes/index.html','tools/acquisition/index.html','guide/faq/index.html','guide/systems/combat/index.html','guide/ranger/7/index.html','guide/mage/7/index.html','guide/assassin/7/index.html','guide/elementalist/7/index.html','guide/knight/7/index.html','guide/monk/7/index.html','updates/index.html')) { if ($required -notin $names) { throw "Missing $required" } }
 if ($names | Where-Object { $_ -match '(^|/)(work|recovered|node_modules|\.godot)/|\.log$|\.gdc$|\.gd$|research|evidence' }) { throw 'Private file included' }
 $zipEntries = $names.Count
} finally { $archive.Dispose() }
Copy-Item -LiteralPath $releaseZip -Destination (Join-Path $outputDir '攻略站-发布包.zip') -Force
$doc = @'
# DUNGEKON Wiki 与攻略站 · v1.8.0

游戏资料版本：0.53.170。更新日期：2026-12-11。

本次补齐技能与辅助、装备、纹章、升华、星盘和状态的分组关联，增加技能逐级效果表、装等词缀查询、基础材料来源与用途反查、210 个关卡奖励说明、属性词典入口和常见问题。修正已停用的首领定向掉落引导及部分敌人技能名称。六职业开荒攻略、商城和战斗工具继续保留。

查看：打开“攻略站/index.html”。首页新增四个资料入口；“工具 → 装等与词缀／材料获取”可以直接查询。“攻略 → 常见问题”提供操作解答。支持离线打开与桌面阅读。

部署：解压发布包，将全部文件上传到静态托管平台。根目录应包含 index.html、data.js、site.js、site.css 与 assets。无需数据库或在线构建。保留所有子目录和各级 index.html。此次为可部署包，尚未绑定域名或公开上线。

更新已有部署时，刷新 HTML、data.js、site.js 和 site.css 的缓存。游戏图片使用版本化文件名。旧版发布包保留，可回退。

公开包只包含百科、攻略结论、操作与查询工具。计算记录、验证过程、参考审计和恢复源码保存在维护目录中，不随网站分发。

本次为差距清单第一批。完整 BD 编辑器、自由星盘规划、装备 A/B 比较和玩家投稿未列入本版。
'@
foreach ($name in @(($releaseName + '-使用与部署.md'),'攻略站-使用与部署.md')) { Set-Content -LiteralPath (Join-Path $outputDir $name) -Value $doc -Encoding utf8 }
$hash = (Get-FileHash -LiteralPath $releaseZip -Algorithm SHA256).Hash.ToLowerInvariant()
@{siteVersion='1.8.0';gameVersion='0.53.170';date='2026-12-11';zipEntries=$zipEntries;zip=(Split-Path -Leaf $releaseZip);bytes=(Get-Item -LiteralPath $releaseZip).Length;sha256=$hash;publicOnly=$true} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $outputDir ($releaseName + '-交付清单.json')) -Encoding utf8
Write-Output ($releaseName + ' / ' + $zipEntries + ' files / ' + (Get-Item -LiteralPath $releaseZip).Length + ' bytes / ' + $hash)
