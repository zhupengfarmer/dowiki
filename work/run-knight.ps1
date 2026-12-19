param([string]$Script='full',[string]$Route='knell',[int]$Seed=1103,[int]$Hours=120,[switch]$Resume,[int]$TargetDifficulty=0,[string]$RunTag='')
$ErrorActionPreference='Stop'
$taskRoot='E:\codex\workspace\地下城'
$env:TEMP=Join-Path $taskRoot 'work\tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$env:APPDATA=Join-Path $taskRoot 'work\cache\knight-godot\roaming'
$env:LOCALAPPDATA=Join-Path $taskRoot 'work\cache\knight-godot\local'
$runtimeRoot=Join-Path $taskRoot 'work\tests\knight-runtime'
if (-not (Test-Path -LiteralPath (Join-Path $runtimeRoot 'core\sim.gd'))) {
 & 'D:\nodejs\node.exe' (Join-Path $taskRoot 'work\build-knight-runtime.cjs')
 if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
$engine=Join-Path $taskRoot 'work\deps\godot-4.6.2\Godot_v4.6.2-stable_win64_console.exe'
if (-not (Test-Path -LiteralPath (Join-Path $runtimeRoot '.godot\global_script_class_cache.cfg'))) {
 & $engine --headless --editor --path $runtimeRoot --quit --log-file (Join-Path $taskRoot 'work\logs\knight-bootstrap.log')
 if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
$resumeArg=if ($Resume) {'resume'} else {'new'}
& $engine --headless --path $runtimeRoot --script "res://$Script.gd" --log-file (Join-Path $taskRoot "work\logs\knight-$Script-$Route-$Seed-$RunTag.log") -- $Route $Seed $Hours $resumeArg $TargetDifficulty $RunTag
exit $LASTEXITCODE
