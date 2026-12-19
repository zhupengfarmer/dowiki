$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\')){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$env:APPDATA=Join-Path $taskRoot 'work/cache/game-update-20261215/gdre';$env:LOCALAPPDATA=$env:APPDATA
$logDir=Join-Path $taskRoot 'work/logs/game-update-20261215'
$destination=Join-Path $taskRoot 'work/reproduction/game-update-20261215'
if(Test-Path -LiteralPath $destination){throw 'Recovery destination must be new'}
$arguments=@('--headless','--recover=F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck',('--output='+$destination))
foreach($relative in @('core/bless_data.gdc','core/cube_data.gdc','core/defs.gdc','core/forge_data.gdc','core/items.gdc','core/kit_data.gdc','core/sim.gdc','core/trade_house.gdc','game/cube_view.gdc','game/guide_data.gdc','game/hud.gdc','game/i18n.gdc','game/market.gdc','game/menu.gdc','game/net_market.gdc','game/net_client.gdc','game/ui_fx.gdc')){$arguments+=('--include=res://'+$relative)}
$quotedArguments=$arguments | ForEach-Object {'"'+$_+'"'}
$process=Start-Process -FilePath 'E:/codex/workspace/mini/work/gdre-tool/gdre_tools.exe' -ArgumentList $quotedArguments -WorkingDirectory $taskRoot -WindowStyle Hidden -PassThru -RedirectStandardOutput (Join-Path $logDir 'auth-recovery.log') -RedirectStandardError (Join-Path $logDir 'auth-recovery-error.log')
$process.WaitForExit()
if($process.ExitCode -ne 0){throw 'Recovery failed; inspect logs'}
Get-Content -LiteralPath (Join-Path $logDir 'auth-recovery.log') -Tail 6

