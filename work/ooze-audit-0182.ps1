param([string]$Mode='screen',[string]$Config='screen.json')
$ErrorActionPreference='Stop'
$taskDir=Join-Path $PSScriptRoot 'tests/ooze-audit-0182'
$fixture=Join-Path $PSScriptRoot 'tests/monster-0182'
$env:TEMP=$env:TMP=$env:TMPDIR=Join-Path $taskDir 'tmp'
$env:APPDATA=$env:LOCALAPPDATA=Join-Path $taskDir 'user'
$env:XDG_CACHE_HOME=Join-Path $taskDir 'cache'
$env:GODOT_SILENCE_ROOT_WARNING='1'
$godot='E:/codex/workspace/地下城/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'
& $godot --headless --path $fixture --log-file "$taskDir/logs/$Mode.log" --script "$taskDir/audit.gd" -- $Mode "$taskDir/$Config" | Out-Null
if($LASTEXITCODE -ne 0){throw "Godot exited $LASTEXITCODE"}
if(Select-String -LiteralPath "$taskDir/logs/$Mode.log" -Pattern 'SCRIPT ERROR|ERROR:' -Quiet){throw "Check $Mode.log"}
Get-Content -LiteralPath "$taskDir/logs/$Mode.log" | Select-Object -Last 1
