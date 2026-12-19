param([ValidateSet("import", "smoke", "validate", "campaign", "checkpoint", "guided", "extended", "early_mace", "refined70")][string]$Mode = "validate")
$ErrorActionPreference = "Stop"
$taskRoot = "E:\codex\workspace\地下城"
$env:TEMP = Join-Path $taskRoot "work\tmp"
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$cacheRoot = Join-Path $taskRoot "work\cache\monk-godot"
$env:APPDATA = Join-Path $cacheRoot "roaming"
$env:LOCALAPPDATA = Join-Path $cacheRoot "local"
$runtimeRoot = Join-Path $taskRoot "work\tests\monk-runtime"
if (-not (Test-Path -LiteralPath (Join-Path $runtimeRoot "core\sim.gd"))) { & (Join-Path $taskRoot "work\setup-monk-runtime.ps1") }
Copy-Item -LiteralPath (Join-Path $taskRoot "work\monk-tests.gd") -Destination (Join-Path $runtimeRoot "harness.gd")
Copy-Item -LiteralPath (Join-Path $taskRoot "work\monk-localization-stub.gd") -Destination (Join-Path $runtimeRoot "localization.gd")
$engine = Join-Path $taskRoot "work\deps\godot-4.6.2\Godot_v4.6.2-stable_win64_console.exe"
$log = Join-Path $taskRoot "work\logs\monk-$Mode.log"
if ($Mode -eq "import") {
    & $engine --headless --editor --path $runtimeRoot --quit --log-file $log
} else {
    if (-not (Test-Path -LiteralPath (Join-Path $runtimeRoot ".godot\global_script_class_cache.cfg"))) {
        & $engine --headless --editor --path $runtimeRoot --quit --log-file (Join-Path $taskRoot "work\logs\monk-bootstrap.log")
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
    $out = Join-Path $taskRoot "outputs\武僧测试-$Mode.json"
    & $engine --headless --path $runtimeRoot --script res://harness.gd --log-file $log -- $Mode $out
}
exit $LASTEXITCODE
