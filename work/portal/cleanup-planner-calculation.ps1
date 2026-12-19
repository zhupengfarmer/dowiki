$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$owned=Get-CimInstance Win32_Process | Where-Object {
 ($_.Name -eq 'node.exe' -and $_.CommandLine -like '*work/portal/preview-planner-calculation.cjs*') -or
 ($_.Name -like 'Godot*' -and $_.CommandLine -like '*planner-engine*' -and $_.CommandLine -like '*E:*codex*') -or
 ($_.Name -eq 'msedge.exe' -and $_.CommandLine -like '*planner-calculation-edge*' -and $_.CommandLine -notlike '*--type=*')
}
foreach($process in $owned){Stop-Process -Id $process.ProcessId -Force -ErrorAction SilentlyContinue}
Start-Sleep -Milliseconds 700
$relative=@('work/tests/planner-calc-runtime','work/tests/planner-web-data','work/tests/planner-web-runtime','work/tests/planner-engine-parity','work/tests/planner-vector-runtime','work/cache/planner-calculation-edge','work/build/wiki-v1.15.0','work/build/wiki-v1.15.1','work/downloads/godot-planner','work/deps/planner-engine/user','work/deps/planner-engine/.godot/editor','work/deps/planner-engine/.godot/imported','work/tmp/planner-request.json','work/tmp/planner-result.json')
$removed=@();$totalBytes=0L;$totalFiles=0L
foreach($rel in $relative){
 $candidate=Join-Path $taskRoot $rel
 if(-not (Test-Path -LiteralPath $candidate)){continue}
 $item=Get-Item -LiteralPath $candidate -Force
 if(($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0){continue}
 $resolved=(Resolve-Path -LiteralPath $candidate).Path
 if(-not $resolved.StartsWith($taskRoot+'\',[StringComparison]::OrdinalIgnoreCase)){throw ('Unsafe cleanup '+$resolved)}
 $links=@(Get-ChildItem -LiteralPath $resolved -Recurse -Force -ErrorAction SilentlyContinue | Where-Object {($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0})
 if($links.Count){continue}
 $files=@(if($item.PSIsContainer){Get-ChildItem -LiteralPath $resolved -Recurse -Force -File}else{$item})
 $bytes=($files | Measure-Object Length -Sum).Sum
 try{Remove-Item -LiteralPath $resolved -Recurse -Force}catch{Write-Warning ('Kept in-use path '+$rel);continue}
 $totalBytes+=$bytes;$totalFiles+=$files.Count;$removed+=$rel
}
$report=@{version='1.15.1';removedPaths=$removed;removedFiles=$totalFiles;removedBytes=$totalBytes;stoppedOwnedProcesses=@($owned.ProcessId);retained='source, test scripts, reports, screenshots, release archives, shared class registration cache and reusable runtimes'}
$report | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'work/logs/planner/calculation-cleanup.json') -Encoding utf8
$report | ConvertTo-Json -Depth 5 -Compress
