$ErrorActionPreference='Stop'
$taskRoot='E:\codex\workspace\地下城'
$env:TEMP=Join-Path $taskRoot 'work\tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$env:APPDATA=Join-Path $taskRoot 'work\cache\knight-godot\roaming'
$env:LOCALAPPDATA=Join-Path $taskRoot 'work\cache\knight-godot\local'
$runtime=Join-Path $taskRoot 'work\tests\knight-visual'
'config_version=5' | Set-Content -LiteralPath (Join-Path $runtime 'project.godot') -Encoding utf8
Copy-Item -LiteralPath (Join-Path $taskRoot 'work\export-monk-images.gd') -Destination (Join-Path $runtime 'export.gd')
& (Join-Path $taskRoot 'work\deps\godot-4.6.2\Godot_v4.6.2-stable_win64_console.exe') --headless --path $runtime --script res://export.gd --log-file (Join-Path $taskRoot 'work\logs\knight-image-export.log') -- (Join-Path $runtime 'requests.json')
exit $LASTEXITCODE
