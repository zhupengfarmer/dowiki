$ErrorActionPreference = 'Stop'
$taskRoot = 'E:\codex\workspace\地下城'
$env:TEMP = Join-Path $taskRoot 'work\tmp'
$env:TMP = $env:TEMP
$env:TMPDIR = $env:TEMP
$targets = @(
 'work\tests\game-update-20261218',
 'work\tests\game-update-0180-parity',
 'work\tests\game-update-0180-web',
 'work\tests\crafting-0180',
 'work\tests\legacy-pet-0180',
 'work\tests\coffee-0180-20261218-v1.23.0',
 'work\cache\game-update-20261218',
 'work\cache\crafting-0180',
 'work\cache\coffee-0180-20261218-v1.23.0',
 'work\build\wiki-v1.23.0',
 'work\build\wiki-v1.23.0-r2',
 'work\logs\bootstrap-1191\[object Object]-original.json'
)
$processes = @(Get-CimInstance Win32_Process | Where-Object { $_.CommandLine })
$rows = @()
foreach ($relative in $targets) {
 $candidate = Join-Path $taskRoot $relative
 if (-not (Test-Path -LiteralPath $candidate)) { continue }
 $item = Get-Item -LiteralPath $candidate -Force
 $resolved = (Resolve-Path -LiteralPath $candidate).ProviderPath
 if (-not $resolved.StartsWith($taskRoot + '\',[StringComparison]::OrdinalIgnoreCase)) { throw "Outside workspace: $resolved" }
 $parent = $item
 while ($parent -and $parent.FullName -ne $taskRoot) {
  if ($parent.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Linked cleanup path: $resolved" }
  $parent = if ($parent.PSIsContainer) { $parent.Parent } else { $parent.Directory }
 }
 if ($processes | Where-Object { $_.CommandLine.IndexOf($resolved,[StringComparison]::OrdinalIgnoreCase) -ge 0 }) {
  $rows += [pscustomobject]@{ path=$relative; skipped='In use' }
  continue
 }
 $children = if ($item.PSIsContainer) { @(Get-ChildItem -LiteralPath $resolved -Recurse -Force) } else { @($item) }
 if ($children | Where-Object { $_.Attributes -band [IO.FileAttributes]::ReparsePoint }) {
  $rows += [pscustomobject]@{ path=$relative; skipped='Contains links' }
  continue
 }
 $files = @($children | Where-Object { -not $_.PSIsContainer })
 $bytes = ($files | Measure-Object Length -Sum).Sum
 Remove-Item -LiteralPath $resolved -Recurse -Force
 $rows += [pscustomobject]@{ path=$relative; files=$files.Count; bytes=$bytes; removed=$true }
}
$superseded = Join-Path $taskRoot 'outputs\攻略站-v1.23.0-game0.53.180-patch.tar.gz'
if (Test-Path -LiteralPath $superseded) {
 if ((Get-FileHash -LiteralPath $superseded -Algorithm SHA256).Hash.ToLowerInvariant() -ne 'a2bf083bc11d53a31ded3665e776c0fa7495101fd5f6dc0bf4bca8fc0806a3d8') { throw 'Unexpected superseded archive' }
 $bytes = (Get-Item -LiteralPath $superseded).Length
 Remove-Item -LiteralPath $superseded -Force
 $rows += [pscustomobject]@{ path='outputs/obsolete-first-upload'; files=1; bytes=$bytes; removed=$true }
}
$report = [pscustomobject]@{ paths=$rows; files=($rows | Measure-Object files -Sum).Sum; bytes=($rows | Measure-Object bytes -Sum).Sum }
$report | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'work\logs\game-update-20261218\cleanup.json') -Encoding utf8
$report | Select-Object files,bytes | ConvertTo-Json
