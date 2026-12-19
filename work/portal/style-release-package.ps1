$ErrorActionPreference='Stop'
$root=if($PSScriptRoot){(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path}else{(Get-Location).Path}
if(-not $root.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected workspace'}
$env:TEMP=Join-Path $root 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$stage=Join-Path $root 'work/build/style-v1.12.5'
$archive=Join-Path $root 'outputs/攻略站-v1.12.5-game0.53.172-service.tar.gz'
if((Test-Path -LiteralPath $stage) -or (Test-Path -LiteralPath $archive)){throw 'Release already exists'}
[void][IO.Directory]::CreateDirectory($stage)
$resolved=(Resolve-Path -LiteralPath $stage).Path
if($resolved -ne $stage){throw 'Staging physical path mismatch'}
Copy-Item -LiteralPath (Join-Path $root 'outputs/攻略站') -Destination (Join-Path $stage 'public') -Recurse
foreach($name in @('server.cjs','package.json','dungekon-wiki.service','wiki.env.example')){Copy-Item -LiteralPath (Join-Path $root ('outputs/攻略站统计服务/'+$name)) -Destination $stage}
Copy-Item -LiteralPath (Join-Path $root 'work/portal/statistics-deploy.md') -Destination (Join-Path $stage 'README.md')
& tar -czf $archive -C $stage .
if($LASTEXITCODE -ne 0){throw 'Archive creation failed'}
$names=@(& tar -tzf $archive)
foreach($name in @('./server.cjs','./package.json','./README.md','./public/site.css','./public/data.js','./public/statuses/index.html')){if($name -notin $names){throw ('Archive missing '+$name)}}
$result=@{siteVersion='1.12.5';gameVersion='0.53.172';date='2026-12-13';file=[IO.Path]::GetFileName($archive);bytes=(Get-Item -LiteralPath $archive).Length;sha256=(Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash.ToLowerInvariant();entries=$names.Count}
$result | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $root 'outputs/攻略站-v1.12.5-交付清单.json') -Encoding utf8
$result | ConvertTo-Json -Compress
