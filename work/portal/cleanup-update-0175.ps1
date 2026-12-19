$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if($taskRoot -ne 'E:\codex\workspace\地下城'){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$targets=@('work/tests/game-update-0175','work/tests/game-update-0175-web','work/tests/game-update-20261214','work/tests/planner-engine-parity','work/tests/planner-calc-runtime','work/tests/planner-fan-pet-runtime','work/cache/game-update-20261214','work/build/wiki-v1.18.0','work/reproduction/game-update-20261214/.godot')
$processes=@(Get-CimInstance Win32_Process | Where-Object {$_.Name -match 'godot|msedge|node|gdre'})
$rows=@()
foreach($relative in $targets){
  $target=Join-Path $taskRoot $relative
  if(-not (Test-Path -LiteralPath $target)){continue}
  $resolved=(Resolve-Path -LiteralPath $target).Path
  if(-not $resolved.StartsWith($taskRoot+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Cleanup containment'}
  $item=Get-Item -LiteralPath $target -Force
  if($item.Attributes -band [IO.FileAttributes]::ReparsePoint){$rows+=@{path=$relative;skipped='reparse point'};continue}
  if(@($processes | Where-Object {$_.CommandLine -and ($_.CommandLine.IndexOf($resolved,[StringComparison]::OrdinalIgnoreCase) -ge 0 -or $_.CommandLine.IndexOf($resolved.Replace('\','/'),[StringComparison]::OrdinalIgnoreCase) -ge 0)}).Count){$rows+=@{path=$relative;skipped='in use'};continue}
  $children=@(Get-ChildItem -LiteralPath $target -Recurse -Force)
  if(@($children | Where-Object {$_.Attributes -band [IO.FileAttributes]::ReparsePoint}).Count){$rows+=@{path=$relative;skipped='contains preserved link'};continue}
  foreach($child in $children){if(-not $child.FullName.StartsWith($resolved+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected child path'}}
  $files=@($children | Where-Object {-not $_.PSIsContainer});$bytes=($files | Measure-Object Length -Sum).Sum
  Remove-Item -LiteralPath $resolved -Recurse -Force
  $rows+=@{path=$relative;files=$files.Count;bytes=[long]$bytes;deleted=$true}
}
$rows | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $taskRoot 'work/logs/game-update-20261214/cleanup.json') -Encoding utf8
$rows | Format-Table path,files,bytes,deleted,skipped
