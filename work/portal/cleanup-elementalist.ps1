$ErrorActionPreference = 'Stop'
$portalRoot = 'E:\codex\workspace\地下城'
$researchRoot = 'E:\codex\Projects\dungekon-elementalist-guide'
$env:TEMP = Join-Path $portalRoot 'work/tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$server = Get-CimInstance Win32_Process -Filter 'ProcessId = 22908'
if ($server -and $server.Name -eq 'node.exe' -and $server.CommandLine -eq '"D:\nodejs\node.exe" work/portal/serve.cjs') { Stop-Process -Id 22908 }
$targets = @(
 (Join-Path $portalRoot 'work/cache/portal-elementalist-browser'),
 (Join-Path $portalRoot 'work/cache/portal-combat-browser'),
 (Join-Path $researchRoot 'work/cache/godot'),
 (Join-Path $researchRoot 'work/tests/runtime/.godot'),
 (Join-Path $researchRoot 'work/tmp')
)
$records = @()
foreach ($target in $targets) {
 if (-not (Test-Path -LiteralPath $target)) { continue }
 $resolved = (Resolve-Path -LiteralPath $target).Path
 $expected = [IO.Path]::GetFullPath($target)
 if ($resolved -ne $expected -or -not ($resolved.StartsWith($portalRoot + '\work\') -or $resolved.StartsWith($researchRoot + '\work\'))) { throw "Unexpected target: $resolved" }
 $rootItem = Get-Item -LiteralPath $resolved -Force
 $children = @(Get-ChildItem -LiteralPath $resolved -Force -Recurse)
 if (($rootItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -or @($children | Where-Object { $_.Attributes -band [IO.FileAttributes]::ReparsePoint }).Count) { throw "Preserve link: $resolved" }
 $files = @($children | Where-Object { -not $_.PSIsContainer })
 $records += @{path=$resolved;files=$files.Count;bytes=($files | Measure-Object Length -Sum).Sum}
 Remove-Item -LiteralPath $resolved -Recurse -Force
}
New-Item -ItemType Directory -Path (Join-Path $researchRoot 'work/tmp') -Force | Out-Null
$records | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $portalRoot 'work/logs/elementalist-task-cleanup.json') -Encoding utf8
$records | ForEach-Object { [PSCustomObject]$_ } | Format-Table -AutoSize
