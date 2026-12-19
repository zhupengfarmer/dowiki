param([string]$Route='hurl',[int]$Seed=2707,[int]$Hours=60,[string]$RunTag='speedlate')
$ErrorActionPreference='Stop'
$taskRoot='E:/codex/workspace/地下城'
$env:TEMP="$taskRoot/work/tmp"; $env:TMP=$env:TEMP; $env:TMPDIR=$env:TEMP
$env:APPDATA="$taskRoot/work/cache/monk-godot/roaming"; $env:LOCALAPPDATA="$taskRoot/work/cache/monk-godot/local"
& "$taskRoot/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe" --headless --path "$taskRoot/work/tests/knight-runtime" --script res://full-bossstar-monk.gd --log-file "$taskRoot/work/logs/monk-full-bossstar-$Route-$Seed-$RunTag.log" -- $Route $Seed $Hours resume 2 $RunTag
exit $LASTEXITCODE
