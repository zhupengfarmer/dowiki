$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$stage=Join-Path $taskRoot 'work/build/wiki-v1.17.0'
$archive=Join-Path $taskRoot 'outputs/攻略站-v1.17.0-game0.53.174-service.tar.gz'
& tar -czf $archive -C $stage .
if($LASTEXITCODE -ne 0){throw 'Archive failed'}
$names=@(& tar -tzf $archive)
foreach($name in @('./server.cjs','./planner-service.cjs','./planner-gallery-service.cjs','./public/planner-gallery.js','./planner-engine/check-large.json','./planner-engine/godot','./planner-engine/worker.gd','./planner-engine/core/sim.gd','./planner-engine/core/loot_filter.gd','./public/planner-calculation.js','./public/en/planner/index.html')){if($name -notin $names){throw ('Missing '+$name)}}
if(@($names | Where-Object {$_ -like './public/*/index.html' -or $_ -eq './public/index.html'}).Count -ne 7062){throw 'Pages'}
if(@($names | Where-Object {$_ -like './public/planner-engine/*' -or $_ -like '*ssh-once*' -or $_ -like '*.maFile' -or $_ -like '*visits.sqlite*'}).Count){throw 'Private data in public package'}
$result=@{siteVersion='1.17.0';gameVersion='0.53.174';date='2026-12-13';file=[IO.Path]::GetFileName($archive);bytes=(Get-Item -LiteralPath $archive).Length;sha256=(Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash.ToLowerInvariant();entries=$names.Count;chinesePages=3531;englishPages=3531;calculationEngine='private offline Godot 4.6.2 x86_64'}
$result | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $taskRoot 'outputs/攻略站-v1.17.0-交付清单.json') -Encoding utf8
$result | ConvertTo-Json -Compress
