$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$stage=Join-Path $taskRoot 'work/build/wiki-v1.13.0'
$archive=Join-Path $taskRoot 'outputs/攻略站-v1.13.0-game0.53.172-service.tar.gz'
if((Test-Path -LiteralPath $stage) -or (Test-Path -LiteralPath $archive)){throw 'Release already exists'}
[void][IO.Directory]::CreateDirectory($stage)
if((Resolve-Path -LiteralPath $stage).Path -ne $stage){throw 'Staging physical path mismatch'}
Copy-Item -LiteralPath (Join-Path $taskRoot 'outputs/攻略站') -Destination (Join-Path $stage 'public') -Recurse
foreach($name in @('server.cjs','package.json','dungekon-wiki.service','wiki.env.example')){Copy-Item -LiteralPath (Join-Path $taskRoot ('outputs/攻略站统计服务/'+$name)) -Destination $stage}
Copy-Item -LiteralPath (Join-Path $taskRoot 'work/portal/statistics-deploy.md') -Destination (Join-Path $stage 'README.md')
& tar -czf $archive -C $stage .
if($LASTEXITCODE -ne 0){throw 'Archive creation failed'}
$names=@(& tar -tzf $archive)
foreach($name in @('./server.cjs','./package.json','./README.md','./public/site.css','./public/data.js','./public/en/site.js','./public/en/data.js','./public/en/404.html','./public/en/guide/monk/3/index.html','./public/en/statuses/index.html')){if($name -notin $names){throw ('Archive missing '+$name)}}
if(@($names | Where-Object {$_ -like './public/*/index.html' -or $_ -eq './public/index.html'}).Count -ne 7054){throw 'Unexpected page count'}
$result=@{siteVersion='1.13.0';gameVersion='0.53.172';date='2026-12-13';file=[IO.Path]::GetFileName($archive);bytes=(Get-Item -LiteralPath $archive).Length;sha256=(Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash.ToLowerInvariant();entries=$names.Count;chinesePages=3527;englishPages=3527}
$result | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $taskRoot 'outputs/攻略站-v1.13.0-交付清单.json') -Encoding utf8
$result | ConvertTo-Json -Compress
