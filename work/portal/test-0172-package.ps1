$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$env:TEMP=Join-Path $taskRoot 'work/tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$destination=Join-Path $taskRoot 'work/tests/packaged-0172'
if(Test-Path -LiteralPath $destination){throw 'Use a fresh package test directory'}
Add-Type -AssemblyName System.IO.Compression.FileSystem
[IO.Compression.ZipFile]::ExtractToDirectory((Join-Path $taskRoot 'outputs/攻略站-v1.11.0-game0.53.172-服务部署包.zip'),$destination)
& node (Join-Path $PSScriptRoot 'test-0172-package.cjs')
if($LASTEXITCODE -ne 0){throw 'Packaged server test failed'}
