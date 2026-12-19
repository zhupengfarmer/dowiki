param([switch]$IncludeDownload)
$ErrorActionPreference = 'Stop'
$taskRoot = 'E:\codex\workspace\地下城'
$env:TEMP = Join-Path $taskRoot 'work\tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$resolvedRoot = (Resolve-Path -LiteralPath $taskRoot).ProviderPath.TrimEnd('\')
if ($resolvedRoot -ne $taskRoot -or -not $resolvedRoot.StartsWith('E:\codex\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Unexpected physical task workspace' }
$runtimeRoot = Join-Path $taskRoot 'work\tests\monk-runtime'
$running = @(Get-CimInstance Win32_Process -Filter "Name LIKE 'Godot%'" | Where-Object { $_.CommandLine -and $_.CommandLine.Contains($runtimeRoot) })
if ($running.Count -gt 0) { throw 'Task runtime still in use; cleanup skipped' }
$targets = @($runtimeRoot, (Join-Path $taskRoot 'work\cache\monk-godot'))
if ($IncludeDownload) { $targets += Join-Path $taskRoot 'work\downloads\godot-4.6.2-win64.zip' }
$entries = @()
foreach ($candidate in $targets) {
    if (-not (Test-Path -LiteralPath $candidate)) { continue }
    $item = Get-Item -LiteralPath $candidate -Force
    $resolved = (Resolve-Path -LiteralPath $candidate).ProviderPath
    if (-not $resolved.StartsWith($resolvedRoot + '\work\', [StringComparison]::OrdinalIgnoreCase)) { throw "Unsafe cleanup target: $resolved" }
    $parent = $item
    while ($parent -and $parent.FullName.Length -ge $resolvedRoot.Length) {
        if (($parent.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Preserved link: $($parent.FullName)" }
        $parent = if ($parent.PSIsContainer) { $parent.Parent } else { $parent.Directory }
    }
    $descendants = if ($item.PSIsContainer) { @(Get-ChildItem -LiteralPath $resolved -Force -Recurse) } else { @($item) }
    if (@($descendants | Where-Object { ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0 }).Count -gt 0) { throw "Target contains links; preserved: $resolved" }
    $files = @($descendants | Where-Object { -not $_.PSIsContainer })
    $bytes = ($files | Measure-Object -Property Length -Sum).Sum
    $entries += [pscustomobject]@{ path = $resolved; files = $files.Count; bytes = [long]$bytes }
}
# Resolve and inspect every target before performing native PowerShell deletions.
foreach ($entry in $entries) { Remove-Item -LiteralPath $entry.path -Recurse -Force }
$record = [pscustomobject]@{ checkedAtUTC = [DateTime]::UtcNow.ToString('o'); removed = $entries; files = ($entries | Measure-Object -Property files -Sum).Sum; bytes = ($entries | Measure-Object -Property bytes -Sum).Sum; kept = @('work/deps/godot-4.6.2', 'work/monk-tests.gd', 'outputs', 'work/logs'); taskRuntimeProcesses = 0 }
$record | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'work\logs\monk-cleanup-latest.json') -Encoding utf8
$record | ConvertTo-Json -Depth 5 -Compress | Add-Content -LiteralPath (Join-Path $taskRoot 'work\logs\monk-cleanup-history.jsonl') -Encoding utf8
$record | ConvertTo-Json -Depth 5 -Compress

