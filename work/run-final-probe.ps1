param([string]$Class='knight',[string]$Mode='source')
$taskRoot='E:/codex/workspace/地下城'
$env:TEMP="$taskRoot/work/tmp"; $env:TMP=$env:TEMP; $env:TMPDIR=$env:TEMP
$env:APPDATA="$taskRoot/work/cache/$Class-godot/roaming"; $env:LOCALAPPDATA="$taskRoot/work/cache/$Class-godot/local"
$project=if($Mode -eq 'source'){'knight-runtime'}else{'knight-shipped'}
$record=if($Class -eq 'knight'){'骑士全系统-ironwall-2707-speedlate-state.json'}else{'武僧全系统-hurl-2707-speedlate-state.json'}
& "$taskRoot/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe" --headless --path "$taskRoot/work/tests/$project" --script res://speed-final-probe.gd --log-file "$taskRoot/work/logs/speed-final-probe-$Class-$Mode.log" -- "$taskRoot/outputs/$record" "$Class-$Mode"
exit $LASTEXITCODE
