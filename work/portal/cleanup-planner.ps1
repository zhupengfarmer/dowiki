$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$processes=@(Get-CimInstance Win32_Process)
$roots=@($processes | Where-Object {($_.Name -eq 'node.exe' -and $_.CommandLine -match 'work/portal/serve.cjs 4173(?:\s|$)') -or ($_.Name -eq 'msedge.exe' -and $_.CommandLine -match '--user-data-dir=.*work[\\/]cache[\\/]planner-edge' -and $_.CommandLine -notmatch '--type=')})
$owned=[Collections.Generic.HashSet[uint32]]::new()
foreach($process in $roots){[void]$owned.Add([uint32]$process.ProcessId)}
do{$added=$false;foreach($process in $processes){if($owned.Contains([uint32]$process.ParentProcessId) -and $owned.Add([uint32]$process.ProcessId)){$added=$true}}}while($added)
foreach($processId in @($owned)){Stop-Process -Id $processId -ErrorAction SilentlyContinue}
Start-Sleep -Milliseconds 900
$relativeTargets=@('work/cache/planner-edge','work/tests/planner-formulas','work/tests/planner-service','work/tests/i18n-statistics','work/build/wiki-v1.14.0')
$removed=@();$skipped=@();$filesDeleted=0;$bytesDeleted=0
foreach($relative in $relativeTargets){
 $target=Join-Path $taskRoot $relative
 if(-not(Test-Path -LiteralPath $target)){continue}
 $resolved=(Resolve-Path -LiteralPath $target).Path
 if(-not $resolved.StartsWith($taskRoot+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Cleanup escaped workspace'}
 $item=Get-Item -LiteralPath $resolved -Force
 if($item.Attributes -band [IO.FileAttributes]::ReparsePoint){$skipped+=$relative;continue}
 $children=@(Get-ChildItem -LiteralPath $resolved -Recurse -Force)
 if(@($children | Where-Object {$_.Attributes -band [IO.FileAttributes]::ReparsePoint}).Count){$skipped+=$relative;continue}
 $files=@($children | Where-Object {-not $_.PSIsContainer});$bytes=($files | Measure-Object Length -Sum).Sum
 try{Remove-Item -LiteralPath $resolved -Recurse -Force -ErrorAction Stop;$filesDeleted+=$files.Count;$bytesDeleted+=$bytes;$removed+=$relative}catch{$skipped+=$relative}
}
$result=@{stoppedOwnedProcesses=@($owned);deletedFiles=$filesDeleted;deletedBytes=$bytesDeleted;removed=$removed;skipped=$skipped;retained='Source, data snapshots needed to rebuild, scripts, deployment package, validation records and reusable dependencies'}
$result | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'work/logs/planner/cleanup.json') -Encoding utf8
$result | ConvertTo-Json -Depth 5 -Compress
