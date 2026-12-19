$ErrorActionPreference = 'Stop'
$taskRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$env:TEMP = Join-Path $taskRoot 'work\tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$ownedId = [int](Get-Content -LiteralPath (Join-Path $taskRoot 'work\logs\gdre.pid'))
$ownedProcess = Get-Process -Id $ownedId -ErrorAction SilentlyContinue
if ($null -ne $ownedProcess -and $ownedProcess.Path -eq 'E:\codex\workspace\mini\work\gdre-tool\gdre_tools.exe') {
    throw 'Decompiler is still running.'
}
$targets = @(
    'E:\codex\workspace\地下城\outputs\recovered\.godot',
    'E:\codex\workspace\地下城\work\cache\gdre-appdata'
)
$cleaned = @()
foreach ($target in $targets) {
    $full = [IO.Path]::GetFullPath($target)
    if (-not $full.StartsWith($taskRoot + '\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Target escaped workspace.' }
    if (-not (Test-Path -LiteralPath $full)) { continue }
    $rootItem = Get-Item -LiteralPath $full -Force
    $children = @(Get-ChildItem -LiteralPath $full -Recurse -Force)
    foreach ($item in @($rootItem) + $children) {
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Preserving a link; cleanup stopped.' }
        if (-not $item.FullName.StartsWith($full, [StringComparison]::OrdinalIgnoreCase)) { throw 'Child escaped target.' }
    }
    $files = @($children | Where-Object { -not $_.PSIsContainer })
    $bytes = [long](($files | Measure-Object -Property Length -Sum).Sum)
    foreach ($file in $files) { Remove-Item -LiteralPath $file.FullName -Force }
    foreach ($dir in @($children | Where-Object { $_.PSIsContainer } | Sort-Object { $_.FullName.Length } -Descending)) {
        Remove-Item -LiteralPath $dir.FullName -Force
    }
    Remove-Item -LiteralPath $full -Force
    $cleaned += [pscustomobject]@{path=$full;files=$files.Count;bytes=$bytes}
}
$record = [pscustomobject]@{
    date='2026-12-10'
    ownedDecompilerStopped=$true
    deleted=$cleaned
    totalFiles=($cleaned | Measure-Object -Property files -Sum).Sum
    totalBytes=($cleaned | Measure-Object -Property bytes -Sum).Sum
    preserved=@('Recovered scripts','Original GDC bytecode','REA evidence','Validation records','Analysis scripts','Installed GDRE tool','Original game installation')
}
$record | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'work\logs\cleanup.json') -Encoding utf8
$record | ConvertTo-Json -Depth 5
