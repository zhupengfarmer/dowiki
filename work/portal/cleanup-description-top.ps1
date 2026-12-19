$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if($taskRoot -ne 'E:\codex\workspace\地下城'){throw 'Unexpected workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$targets=@('work/tests/planner-description-top-20261214','work/cache/planner-description-top-20261214','work/build/wiki-v1.18.2')
$processes=@(Get-CimInstance Win32_Process | Where-Object {$_.Name -match 'godot|msedge|node'})
$rows=@()
foreach($relative in $targets){
 $target=Join-Path $taskRoot $relative
 if(-not (Test-Path -LiteralPath $target)){continue}
 $resolved=(Resolve-Path -LiteralPath $target).Path
 if(-not $resolved.StartsWith($taskRoot+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Containment'}
 if((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint){$rows+=@{path=$relative;skipped='link'};continue}
 $children=@(Get-ChildItem -LiteralPath $target -Recurse -Force)
 if(@($children | Where-Object {$_.Attributes -band [IO.FileAttributes]::ReparsePoint}).Count){$rows+=@{path=$relative;skipped='contains link'};continue}
 if(@($processes | Where-Object {$_.CommandLine -and ($_.CommandLine.IndexOf($resolved,[StringComparison]::OrdinalIgnoreCase) -ge 0 -or $_.CommandLine.IndexOf($resolved.Replace('\','/'),[StringComparison]::OrdinalIgnoreCase) -ge 0)}).Count){$rows+=@{path=$relative;skipped='in use'};continue}
 foreach($child in $children){if(-not $child.FullName.StartsWith($resolved+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Child containment'}}
 $files=@($children | Where-Object {-not $_.PSIsContainer});$bytes=($files | Measure-Object Length -Sum).Sum
 Remove-Item -LiteralPath $resolved -Recurse -Force
 $rows+=[pscustomobject]@{path=$relative;files=$files.Count;bytes=[long]$bytes;deleted=$true}
}
$rows | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $taskRoot 'work/logs/planner-description-top-20261214/cleanup.json') -Encoding utf8
$rows | Format-Table
