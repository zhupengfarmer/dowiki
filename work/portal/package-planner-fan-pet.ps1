$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$stage=Join-Path $taskRoot 'work/build/wiki-v1.17.4'
$archive=Join-Path $taskRoot 'outputs/攻略站-v1.17.4-game0.53.174-service.tar.gz'
if((Test-Path -LiteralPath $stage) -or (Test-Path -LiteralPath $archive)){throw 'Release exists'}
[void][IO.Directory]::CreateDirectory($stage)
if((Resolve-Path -LiteralPath $stage).Path -ne $stage){throw 'Physical destination'}
Copy-Item -LiteralPath (Join-Path $taskRoot 'outputs/攻略站') -Destination (Join-Path $stage 'public') -Recurse
foreach($name in @('server.cjs','planner-service.cjs','planner-gallery-service.cjs','package.json','dungekon-wiki.service','wiki.env.example')){Copy-Item -LiteralPath (Join-Path $taskRoot ('outputs/攻略站统计服务/'+$name)) -Destination $stage}
$engine=Join-Path $stage 'planner-engine';[void][IO.Directory]::CreateDirectory($engine)
foreach($name in @('core','game','worker.gd','project.godot','provenance.json','check.json','check-large.json','check-fan-pet.json')){Copy-Item -LiteralPath (Join-Path $taskRoot ('work/deps/planner-engine/'+$name)) -Destination $engine -Recurse}
[void][IO.Directory]::CreateDirectory((Join-Path $engine '.godot'))
Copy-Item -LiteralPath (Join-Path $taskRoot 'work/deps/planner-engine/.godot/global_script_class_cache.cfg') -Destination (Join-Path $engine '.godot/global_script_class_cache.cfg')
Copy-Item -LiteralPath (Join-Path $taskRoot 'work/deps/godot-linux-4.6.2/Godot_v4.6.2-stable_linux.x86_64') -Destination (Join-Path $engine 'godot')
Copy-Item -LiteralPath (Join-Path $taskRoot 'work/portal/planner-gallery-deploy.md') -Destination (Join-Path $stage 'README.md')
& tar -czf $archive -C $stage .
if($LASTEXITCODE -ne 0){throw 'Archive failed'}
$names=@(& tar -tzf $archive)
foreach($name in @('./server.cjs','./planner-service.cjs','./planner-gallery-service.cjs','./public/planner-gallery.js','./planner-engine/check-large.json','./planner-engine/check-fan-pet.json','./planner-engine/godot','./planner-engine/worker.gd','./planner-engine/core/sim.gd','./planner-engine/core/loot_filter.gd','./public/planner-calculation.js','./public/en/planner/index.html')){if($name -notin $names){throw ('Missing '+$name)}}
if(@($names | Where-Object {$_ -like './public/*/index.html' -or $_ -eq './public/index.html'}).Count -ne 7062){throw 'Pages'}
if(@($names | Where-Object {$_ -like './public/planner-engine/*' -or $_ -like '*ssh-once*' -or $_ -like '*.maFile' -or $_ -like '*visits.sqlite*'}).Count){throw 'Private data in public package'}
$result=@{siteVersion='1.17.4';gameVersion='0.53.174';date='2026-12-13';file=[IO.Path]::GetFileName($archive);bytes=(Get-Item -LiteralPath $archive).Length;sha256=(Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash.ToLowerInvariant();entries=$names.Count;chinesePages=3531;englishPages=3531;calculationEngine='private offline Godot 4.6.2 x86_64'}
$result | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $taskRoot 'outputs/攻略站-v1.17.4-交付清单.json') -Encoding utf8
$result | ConvertTo-Json -Compress


