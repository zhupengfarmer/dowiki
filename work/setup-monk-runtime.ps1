$ErrorActionPreference = "Stop"
$taskRoot = "E:\codex\workspace\地下城"
$runtimeRoot = Join-Path $taskRoot "work\tests\monk-runtime"
$cacheRoot = Join-Path $taskRoot "work\cache\monk-godot"
$env:TEMP = Join-Path $taskRoot "work\tmp"
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$env:APPDATA = Join-Path $cacheRoot "roaming"
$env:LOCALAPPDATA = Join-Path $cacheRoot "local"
foreach ($dir in @($runtimeRoot, (Join-Path $runtimeRoot "core"), $env:TEMP, $env:APPDATA, $env:LOCALAPPDATA)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
if (-not ((Resolve-Path -LiteralPath $runtimeRoot).Path.StartsWith("E:\codex\workspace\地下城\work\tests\", [StringComparison]::OrdinalIgnoreCase))) { throw "Invalid test directory" }
Get-ChildItem -LiteralPath (Join-Path $taskRoot "outputs\recovered\core") -Filter "*.gd" -File | Copy-Item -Destination (Join-Path $runtimeRoot "core")
@'
config_version=5
[application]
config/name="Monk Isolated Mechanics Tests"
config/use_custom_user_dir=true
config/custom_user_dir_name="MonkIsolatedMechanicsTests"
[debug]
gdscript/warnings/treat_warnings_as_errors=false
[rendering]
renderer/rendering_method="gl_compatibility"
'@ | Set-Content -LiteralPath (Join-Path $runtimeRoot "project.godot") -Encoding utf8
Copy-Item -LiteralPath (Join-Path $taskRoot "work\monk-tests.gd") -Destination (Join-Path $runtimeRoot "harness.gd")
Copy-Item -LiteralPath (Join-Path $taskRoot "work\monk-localization-stub.gd") -Destination (Join-Path $runtimeRoot "localization.gd")
Write-Output $runtimeRoot
