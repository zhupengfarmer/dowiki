$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\')){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$env:APPDATA=Join-Path $taskRoot 'work/cache/game-update-20261214/gdre';$env:LOCALAPPDATA=$env:APPDATA
$logDir=Join-Path $taskRoot 'work/logs/game-update-20261214'
$destination=Join-Path $taskRoot 'work/reproduction/game-update-20261214'
if(Test-Path -LiteralPath $destination){throw 'Recovery destination must be new'}
$arguments=@('--headless','--recover=F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck',('--output='+$destination))
foreach($relative in @('core/defs.gdc','core/kit_data.gdc','core/kon_data.gdc','core/sim.gdc','core/skill_data.gdc','game/guide_data.gdc','game/i18n.gdc','game/menu.gdc')){$arguments+=('--include=res://'+$relative)}
$quotedArguments=$arguments | ForEach-Object {'"'+$_+'"'}
$process=Start-Process -FilePath 'E:/codex/workspace/mini/work/gdre-tool/gdre_tools.exe' -ArgumentList $quotedArguments -WorkingDirectory $taskRoot -WindowStyle Hidden -PassThru -RedirectStandardOutput (Join-Path $logDir 'auth-recovery.log') -RedirectStandardError (Join-Path $logDir 'auth-recovery-error.log')
$process.WaitForExit()
if($process.ExitCode -ne 0){throw 'Recovery failed; inspect logs'}
Get-Content -LiteralPath (Join-Path $logDir 'auth-recovery.log') -Tail 6

