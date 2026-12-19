$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if($taskRoot -ne 'E:\codex\workspace\地下城'){throw 'Unexpected task workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$processes=@(Get-CimInstance Win32_Process)
$owned=@($processes | Where-Object {($_.Name -eq 'node.exe' -and $_.CommandLine -match 'preview-planner-fan-pet\.cjs') -or ($_.Name -eq 'msedge.exe' -and $_.CommandLine -match 'planner-fan-pet-browser')})
$ids=[Collections.Generic.HashSet[int]]::new()
foreach($process in $owned){[void]$ids.Add([int]$process.ProcessId)}
do{$added=0;foreach($process in $processes){if($ids.Contains([int]$process.ParentProcessId) -and $ids.Add([int]$process.ProcessId)){$added++}}}while($added -gt 0)
$stopped=@()
foreach($processId in $ids){if(Get-Process -Id $processId -ErrorAction SilentlyContinue){Stop-Process -Id $processId -Force -ErrorAction SilentlyContinue;$stopped+=$processId}}
Start-Sleep -Milliseconds 600
$removed=@();$skipped=@()
foreach($relative in @('work/cache/planner-fan-pet-browser','work/build/wiki-v1.17.4','work/tests/planner-fan-pet-data','work/tests/planner-fan-pet-runtime','work/tests/planner-calc-runtime','work/tests/planner-engine-parity','work/tests/planner-vector-runtime')){
 $target=[IO.Path]::GetFullPath((Join-Path $taskRoot $relative))
 if(-not $target.StartsWith($taskRoot+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Cleanup escaped workspace'}
 if(-not (Test-Path -LiteralPath $target)){continue}
 $item=Get-Item -LiteralPath $target -Force
 if($item.Attributes -band [IO.FileAttributes]::ReparsePoint){$skipped+=$relative;continue}
 $links=@(Get-ChildItem -LiteralPath $target -Force -Recurse -Attributes ReparsePoint)
 if($links.Count){$skipped+=$relative;continue}
 $files=@(Get-ChildItem -LiteralPath $target -Force -Recurse -File)
 $bytes=($files | Measure-Object -Property Length -Sum).Sum
 Remove-Item -LiteralPath $target -Force -Recurse
 $removed+=@{path=$relative;files=$files.Count;bytes=$bytes}
}
$report=@{date='2026-12-13';siteVersion='1.17.4';stoppedProcesses=$stopped;removed=$removed;skipped=$skipped;unrelatedProcessesPreserved=$true}
$report | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'work/logs/planner-fan-pet/cleanup.json') -Encoding utf8
$report | ConvertTo-Json -Depth 5 -Compress

