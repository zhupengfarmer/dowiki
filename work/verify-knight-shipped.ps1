$ErrorActionPreference='Stop'
$taskRoot='E:\codex\workspace\地下城'
$env:TEMP=Join-Path $taskRoot 'work\tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$env:APPDATA=Join-Path $taskRoot 'work\cache\knight-godot\roaming'
$env:LOCALAPPDATA=Join-Path $taskRoot 'work\cache\knight-godot\local'
$sourceRuntime=Join-Path $taskRoot 'work\tests\knight-runtime'
$shippedRuntime=Join-Path $taskRoot 'work\tests\knight-shipped'
foreach ($dir in @($shippedRuntime,(Join-Path $shippedRuntime 'core'),(Join-Path $shippedRuntime '.godot'))) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
if (-not ((Resolve-Path -LiteralPath $shippedRuntime).Path.StartsWith('E:\codex\workspace\地下城\work\tests\',[StringComparison]::OrdinalIgnoreCase))) { throw 'Invalid destination' }
Copy-Item -LiteralPath (Join-Path $sourceRuntime 'project.godot') -Destination $shippedRuntime
Copy-Item -LiteralPath (Join-Path $sourceRuntime '.godot\global_script_class_cache.cfg') -Destination (Join-Path $shippedRuntime '.godot')
Copy-Item -LiteralPath (Join-Path $sourceRuntime 'localization.gd') -Destination $shippedRuntime
Copy-Item -LiteralPath (Join-Path $taskRoot 'work\knight-core-probe.gd') -Destination (Join-Path $shippedRuntime 'probe.gd')
Copy-Item -LiteralPath (Join-Path $taskRoot 'work\knight-core-probe.gd') -Destination (Join-Path $sourceRuntime 'probe.gd')
Get-ChildItem -LiteralPath (Join-Path $taskRoot 'outputs\recovered\.autoconverted\core') -Filter '*.gdc' -File | Copy-Item -Destination (Join-Path $shippedRuntime 'core')
Get-ChildItem -LiteralPath (Join-Path $taskRoot 'work\extracted\core') -Filter '*.gd.remap' -File | Copy-Item -Destination (Join-Path $shippedRuntime 'core')
$engine=Join-Path $taskRoot 'work\deps\godot-4.6.2\Godot_v4.6.2-stable_win64_console.exe'
& $engine --headless --path $sourceRuntime --script res://probe.gd --log-file (Join-Path $taskRoot 'work\logs\knight-core-probe-source.log') -- (Join-Path $taskRoot 'work\logs\knight-core-probe-source.json')
& $engine --headless --path $shippedRuntime --script res://probe.gd --log-file (Join-Path $taskRoot 'work\logs\knight-core-probe-shipped.log') -- (Join-Path $taskRoot 'work\logs\knight-core-probe-shipped.json')
