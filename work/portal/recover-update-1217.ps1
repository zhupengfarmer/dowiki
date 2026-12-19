$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\')){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$env:APPDATA=Join-Path $taskRoot 'work/cache/game-update-20261217/gdre';$env:LOCALAPPDATA=$env:APPDATA
$logDir=Join-Path $taskRoot 'work/logs/game-update-20261217'
$destination=Join-Path $taskRoot 'work/reproduction/game-update-20261217'
if(Test-Path -LiteralPath $destination){throw 'Recovery destination must be new'}
$diff=Get-Content -Raw -LiteralPath (Join-Path $logDir 'package-diff.json') | ConvertFrom-Json
$arguments=@('--headless',('--recover='+$diff.input),('--output='+$destination))
foreach($entry in $diff.changes){if($entry.path.EndsWith('.gdc')){$arguments+=('--include=res://'+$entry.path)}}
$quotedArguments=$arguments | ForEach-Object {'"'+$_+'"'}
$process=Start-Process -FilePath 'E:/codex/workspace/mini/work/gdre-tool/gdre_tools.exe' -ArgumentList $quotedArguments -WorkingDirectory $taskRoot -WindowStyle Hidden -PassThru -RedirectStandardOutput (Join-Path $logDir 'recovery.log') -RedirectStandardError (Join-Path $logDir 'recovery-error.log')
$process.WaitForExit()
if($process.ExitCode -ne 0){throw 'Recovery failed; inspect logs'}
Get-Content -LiteralPath (Join-Path $logDir 'recovery.log') -Tail 8
