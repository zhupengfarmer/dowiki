$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$stage=Join-Path $taskRoot 'work/build/wiki-v1.15.1'
$archive=Join-Path $taskRoot 'outputs/攻略站-v1.15.1-game0.53.172-service.tar.gz'
$readme=[IO.File]::ReadAllText((Join-Path $taskRoot 'work/portal/planner-calculation-deploy.md')).Replace('1.15.0','1.15.1')+"`nCalculation engine version remains 1.15.0; this patch corrects the overview card layout.`n"
[IO.File]::WriteAllText((Join-Path $stage 'README.md'),$readme)
[IO.File]::WriteAllText((Join-Path $taskRoot 'outputs/攻略站统计服务/README.md'),$readme)
& tar -czf $archive -C $stage .
if($LASTEXITCODE -ne 0){throw 'Archive'}
$manifest=Join-Path $taskRoot 'outputs/攻略站-v1.15.1-交付清单.json'
$result=Get-Content -LiteralPath $manifest -Raw | ConvertFrom-Json
$result.sha256=(Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash.ToLowerInvariant()
$result.bytes=(Get-Item -LiteralPath $archive).Length
$result | ConvertTo-Json | Set-Content -LiteralPath $manifest -Encoding utf8
$result | ConvertTo-Json -Compress
