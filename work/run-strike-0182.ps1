param([string]$Mode='dump',[string]$Config='')
$ErrorActionPreference='Stop'
$fixture=Join-Path $PSScriptRoot 'tests/strike-0182'
$env:TEMP=$env:TMP=$env:TMPDIR=Join-Path $PSScriptRoot 'tmp'
$env:APPDATA=$env:LOCALAPPDATA=Join-Path $fixture 'user'
$env:XDG_CACHE_HOME=Join-Path $fixture 'cache'
$godot=$env:PLANNER_GODOT
if(-not $godot){$godot='E:/codex/workspace/地下城/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'}
$logDir=Join-Path $PSScriptRoot 'logs/strike-0182'
New-Item -ItemType Directory -Path $logDir -Force | Out-Null
if(-not $Config){$Config=Join-Path $PSScriptRoot '../docs/validation/elementalist-strikes-0182/data.json'}
$log=Join-Path $PSScriptRoot "logs/strike-0182/$Mode.log"
if($Mode -eq 'import') {
 & $godot --headless --path $fixture --log-file $log --editor --import --quit | Out-Null
} elseif($Mode -eq 'dump') {
 & $godot --headless --path $fixture --log-file $log --script "$PSScriptRoot/strike-dump-0182.gd" -- "$PSScriptRoot/logs/strike-0182/native-data.json" | Out-Null
} else {
 & $godot --headless --path $fixture --log-file $log --script "$PSScriptRoot/strike-0182.gd" -- $Mode $Config | Out-Null
}
if($LASTEXITCODE -ne 0){throw "Godot exited $LASTEXITCODE"}
if(Select-String -LiteralPath $log -Pattern 'SCRIPT ERROR|ERROR:' -Quiet){throw "Check $log"}
Get-Content -LiteralPath $log | Select-Object -Last 2
