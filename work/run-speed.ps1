param([string]$Class='knight',[string]$Route='gyre',[int]$Seed=1103,[int]$Hours=200,[switch]$Resume,[string]$RunTag='speed')
$ErrorActionPreference='Stop'
$taskRoot='E:/codex/workspace/地下城'
$env:TEMP="$taskRoot/work/tmp"
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$env:APPDATA="$taskRoot/work/cache/$Class-godot/roaming"
$env:LOCALAPPDATA="$taskRoot/work/cache/$Class-godot/local"
$engine="$taskRoot/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe"
$resumeArg=if ($Resume) {'resume'} else {'new'}
& $engine --headless --path "$taskRoot/work/tests/knight-runtime" --script "res://full-speed-$Class.gd" --log-file "$taskRoot/work/logs/$Class-full-speed-$Route-$Seed-$RunTag.log" -- $Route $Seed $Hours $resumeArg 2 $RunTag
exit $LASTEXITCODE
