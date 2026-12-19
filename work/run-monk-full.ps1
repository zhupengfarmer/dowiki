param([string]$Route='fist',[int]$Seed=1103,[int]$Hours=200,[switch]$Resume,[int]$TargetDifficulty=0,[string]$RunTag='')
$ErrorActionPreference='Stop'
$taskRoot='E:\codex\workspace\地下城'
$env:TEMP=Join-Path $taskRoot 'work\tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$cacheRoot=Join-Path $taskRoot 'work\cache\monk-godot'
$env:APPDATA=Join-Path $cacheRoot 'roaming'
$env:LOCALAPPDATA=Join-Path $cacheRoot 'local'
$runtimeRoot=Join-Path $taskRoot 'work\tests\monk-runtime'
if (-not (Test-Path -LiteralPath (Join-Path $runtimeRoot 'core\sim.gd'))) { & (Join-Path $taskRoot 'work\setup-monk-runtime.ps1') }
& 'D:\nodejs\node.exe' (Join-Path $taskRoot 'work\build-full-harness.cjs')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$sourceHarness=Join-Path $taskRoot 'work\monk-full.gd'
$targetHarness=Join-Path $runtimeRoot 'full.gd'
if (-not (Test-Path -LiteralPath $targetHarness) -or (Get-FileHash -LiteralPath $sourceHarness).Hash -ne (Get-FileHash -LiteralPath $targetHarness).Hash) {
  Copy-Item -LiteralPath $sourceHarness -Destination $targetHarness
}
$engine=Join-Path $taskRoot 'work\deps\godot-4.6.2\Godot_v4.6.2-stable_win64_console.exe'
if (-not (Test-Path -LiteralPath (Join-Path $runtimeRoot '.godot\global_script_class_cache.cfg'))) {
  & $engine --headless --editor --path $runtimeRoot --quit --log-file (Join-Path $taskRoot 'work\logs\monk-full-bootstrap.log')
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
$resumeArg=if ($Resume) {'resume'} else {'new'}
$logSuffix=if ($RunTag) {"-$RunTag"} else {''}
& $engine --headless --path $runtimeRoot --script res://full.gd --log-file (Join-Path $taskRoot "work\logs\monk-full-$Route-$Seed$logSuffix.log") -- $Route $Seed $Hours $resumeArg $TargetDifficulty $RunTag
exit $LASTEXITCODE
