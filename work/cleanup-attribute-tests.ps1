$ErrorActionPreference = 'Stop'
$taskRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$env:TEMP = Join-Path $taskRoot 'work\tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$browserCache = Join-Path $taskRoot 'work\cache\attribute-browser'
$live = @(Get-CimInstance Win32_Process -Filter "name = 'msedge.exe'" | Where-Object { $_.CommandLine -and $_.CommandLine.Contains($browserCache) })
if ($live.Count -gt 0) { throw 'Owned browser still running; preserve cache.' }
$targets = @($browserCache, (Join-Path $taskRoot 'work\tmp\cv_debug.log'))
$cleaned = @()
foreach ($target in $targets) {
    $full = [IO.Path]::GetFullPath($target)
    if (-not $full.StartsWith($taskRoot + '\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Cleanup target escaped workspace.' }
    if (-not (Test-Path -LiteralPath $full)) { continue }
    $rootItem = Get-Item -LiteralPath $full -Force
    $children = if ($rootItem.PSIsContainer) { @(Get-ChildItem -LiteralPath $full -Recurse -Force) } else { @() }
    foreach ($item in @($rootItem) + $children) {
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Preserving link; cleanup stopped.' }
        if (-not $item.FullName.StartsWith($taskRoot + '\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Child escaped workspace.' }
    }
    $files = @(@($rootItem) + $children | Where-Object { -not $_.PSIsContainer })
    $bytes = [long](($files | Measure-Object Length -Sum).Sum)
    foreach ($file in $files) { Remove-Item -LiteralPath $file.FullName -Force }
    foreach ($dir in @($children | Where-Object PSIsContainer | Sort-Object { $_.FullName.Length } -Descending)) { Remove-Item -LiteralPath $dir.FullName -Force }
    if ($rootItem.PSIsContainer) { Remove-Item -LiteralPath $full -Force }
    $cleaned += [pscustomobject]@{path=$full; files=$files.Count; bytes=$bytes}
}
$record = [pscustomobject]@{date='2026-12-10'; ownedBrowsersStopped=$true; deleted=$cleaned; totalFiles=($cleaned | Measure-Object files -Sum).Sum; totalBytes=($cleaned | Measure-Object bytes -Sum).Sum; preserved=@('Recovered sources and bytecode','Reports and data','Data parser and build scripts','Validation scripts and records','Desktop screenshots','Original game installation')}
$record | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $taskRoot 'work\logs\attribute-cleanup.json') -Encoding utf8
$record | ConvertTo-Json -Depth 6
