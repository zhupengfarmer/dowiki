$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\')){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$env:APPDATA=Join-Path $taskRoot 'work/cache/game-update-20261215b/gdre';$env:LOCALAPPDATA=$env:APPDATA
$logDir=Join-Path $taskRoot 'work/logs/game-update-20261215b'
$destination=Join-Path $taskRoot 'work/reproduction/game-update-20261215b'
if(Test-Path -LiteralPath $destination){throw 'Recovery destination must be new'}
$arguments=@('--headless','--recover=F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck',('--output='+$destination))
foreach($relative in @('core/bless_data.gdc','core/defs.gdc','core/divine_data.gdc','core/endless_data.gdc','core/items.gdc','core/kit_data.gdc','core/minion_data.gdc','core/profile.gdc','core/shop_data.gdc','core/sigil_data.gdc','core/sim.gdc','core/skill_data.gdc','core/trade_house.gdc','core/wiki_data.gdc','game/ability_list.gdc','game/anim_db.gdc','game/art.gdc','game/guide_data.gdc','game/hud.gdc','game/i18n.gdc','game/main.gdc','game/main_menu.gdc','game/menu.gdc','game/net_client.gdc','game/patch_notes.gdc','game/patch_notes_view.gdc','game/rank_fx.gdc','game/sfx.gdc','game/shop_view.gdc','game/skin_aura.gdc','game/skin_extras.gdc','game/talent_tree.gdc','game/ui_fx.gdc','game/ui_theme.gdc','game/world.gdc','game/wyrm_aura.gdc')){$arguments+=('--include=res://'+$relative)}
$quotedArguments=$arguments | ForEach-Object {'"'+$_+'"'}
$process=Start-Process -FilePath 'E:/codex/workspace/mini/work/gdre-tool/gdre_tools.exe' -ArgumentList $quotedArguments -WorkingDirectory $taskRoot -WindowStyle Hidden -PassThru -RedirectStandardOutput (Join-Path $logDir 'auth-recovery.log') -RedirectStandardError (Join-Path $logDir 'auth-recovery-error.log')
$process.WaitForExit()
if($process.ExitCode -ne 0){throw 'Recovery failed; inspect logs'}
Get-Content -LiteralPath (Join-Path $logDir 'auth-recovery.log') -Tail 6


