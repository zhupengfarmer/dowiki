$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\')){throw 'Unexpected workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$env:APPDATA=Join-Path $taskRoot 'work/cache/endgame-wiki-20261212-gdre'
$env:LOCALAPPDATA=$env:APPDATA
$logDir=Join-Path $taskRoot 'work/logs/endgame-wiki-20261212'
[void][IO.Directory]::CreateDirectory($logDir)
$destination=Join-Path $taskRoot 'work/tests/endgame-wiki-20261212/recovered-selected'
if(Test-Path -LiteralPath $destination){throw 'Recovery destination must be new'}
$arguments=@('--headless','--recover=F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck',('--output='+$destination))
foreach($relative in @('core/defs.gdc','core/sim.gdc','core/endless_data.gdc','core/uber_data.gdc','core/desk_data.gdc','core/account.gdc','game/i18n.gdc','game/stage_map.gdc','game/menu.gdc','game/guide_data.gdc')){$arguments+=('--include=res://'+$relative)}
$quotedArguments=$arguments | ForEach-Object {'"'+$_+'"'}
$process=Start-Process -FilePath 'E:/codex/workspace/mini/work/gdre-tool/gdre_tools.exe' -ArgumentList $quotedArguments -WorkingDirectory $taskRoot -WindowStyle Hidden -PassThru -RedirectStandardOutput (Join-Path $logDir 'recovery.log') -RedirectStandardError (Join-Path $logDir 'recovery-error.log')
$process.WaitForExit()
if($process.ExitCode -ne 0){throw 'Recovery failed; inspect logs'}
Get-Content -LiteralPath (Join-Path $logDir 'recovery.log') -Tail 8
