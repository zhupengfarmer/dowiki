$env:TEMP='E:/codex/workspace/地下城/work/tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$env:APPDATA='E:/codex/workspace/地下城/work/cache/game-update-gdre'
$argsGdre=@('--headless','--recover=F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck','--output=E:/codex/workspace/地下城/work/reproduction/game-update-0171','--scripts-only','--include=res://core/defs.gdc','--include=res://core/sim.gdc','--include=res://game/guide_data.gdc','--include=res://game/i18n.gdc','--include=res://game/menu.gdc','--include=res://game/steam_session.gdc')
$argsGdre=$argsGdre | Where-Object { $_ -ne '--scripts-only' } | ForEach-Object { '"'+$_+'"' }
$p=Start-Process -FilePath 'E:/codex/workspace/mini/work/gdre-tool/gdre_tools.exe' -ArgumentList $argsGdre -WindowStyle Hidden -PassThru -RedirectStandardOutput 'E:/codex/workspace/地下城/work/logs/game-update-20261211/recover.txt' -RedirectStandardError 'E:/codex/workspace/地下城/work/logs/game-update-20261211/recover-error.txt'
$p.Id | Set-Content work/logs/game-update-20261211/recover.pid
$p.WaitForExit()
Get-Content work/logs/game-update-20261211/recover.txt -Tail 35
Get-Content work/logs/game-update-20261211/recover-error.txt -Tail 12
