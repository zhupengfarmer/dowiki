$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$profilePath=Join-Path $taskRoot 'work/cache/planner-gallery-edge'
$owned=@(Get-CimInstance Win32_Process | Where-Object {($_.Name -eq 'node.exe' -and $_.CommandLine -match 'node(?:\.exe)?"?\s+work/portal/preview-planner-calculation\.cjs') -or ($_.Name -eq 'msedge.exe' -and $_.CommandLine -and $_.CommandLine.Contains($profilePath))})
foreach($process in $owned){Stop-Process -Id $process.ProcessId -ErrorAction SilentlyContinue}
Start-Sleep -Milliseconds 600
$relative=@('work/tests/planner-calc-runtime','work/tests/planner-engine-parity','work/tests/planner-gallery-api','work/tests/planner-regression-runtime','work/tests/planner-support-runtime','work/tests/planner-vector-runtime','work/tests/planner-web-data','work/tests/planner-web-runtime','work/cache/planner-gallery-edge','work/build/wiki-v1.16.0','work/deps/planner-engine/user','work/deps/planner-engine/.godot/editor','work/deps/planner-engine/.godot/imported','work/tmp/planner-gallery-edge.pid')
$relative+=@(Get-ChildItem -LiteralPath (Join-Path $taskRoot 'work/tests') -Directory | Where-Object {$_.Name -match '^planner-gallery-api-\d+$'} | ForEach-Object {'work/tests/'+$_.Name})
$removed=@();$skipped=@();[long]$bytes=0;[long]$files=0
foreach($rel in $relative){
 $target=Join-Path $taskRoot $rel
 if(-not(Test-Path -LiteralPath $target)){continue}
 $resolved=(Resolve-Path -LiteralPath $target).Path
 if(-not $resolved.StartsWith($taskRoot+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Deletion outside workspace'}
 $item=Get-Item -LiteralPath $resolved -Force
 $entries=@($item);if($item.PSIsContainer){$entries+=@(Get-ChildItem -LiteralPath $resolved -Force -Recurse)}
 if(@($entries | Where-Object {$_.Attributes -band [IO.FileAttributes]::ReparsePoint}).Count){$skipped+=$rel;continue}
 $ownedFiles=@($entries | Where-Object {-not $_.PSIsContainer});$files+=$ownedFiles.Count
 foreach($file in $ownedFiles){$bytes+=$file.Length}
 Remove-Item -LiteralPath $resolved -Recurse -Force
 $removed+=$rel
}
$record=@{removed=$removed;skipped=$skipped;files=$files;bytes=$bytes;processesStopped=@($owned | ForEach-Object {$_.ProcessId})}
$record | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'work/logs/planner/gallery-cleanup.json') -Encoding utf8
$record | ConvertTo-Json -Compress -Depth 5
