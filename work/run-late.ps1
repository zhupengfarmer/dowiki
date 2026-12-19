param([string]$Class='knight',[string]$Route='ironwall',[int]$Seed=2707,[int]$Hours=100,[string]$RunTag='speedlate')
$ErrorActionPreference='Stop'
$taskRoot='E:/codex/workspace/地下城'
$env:TEMP="$taskRoot/work/tmp"
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$env:APPDATA="$taskRoot/work/cache/$Class-godot/roaming"
$env:LOCALAPPDATA="$taskRoot/work/cache/$Class-godot/local"
$engine="$taskRoot/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe"
& $engine --headless --path "$taskRoot/work/tests/knight-runtime" --script "res://full-late-$Class.gd" --log-file "$taskRoot/work/logs/$Class-full-late-$Route-$Seed-$RunTag.log" -- $Route $Seed $Hours resume 2 $RunTag
exit $LASTEXITCODE
