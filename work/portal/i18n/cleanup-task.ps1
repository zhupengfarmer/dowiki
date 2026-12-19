$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$ownedProcesses=@(Get-CimInstance Win32_Process | Where-Object {($_.Name -eq 'node.exe' -and $_.CommandLine -match 'work/portal/serve.cjs 4173(?:\s|$)') -or ($_.Name -eq 'msedge.exe' -and $_.CommandLine -match '--user-data-dir=.*work[\\/]cache[\\/]i18n-edge' -and $_.CommandLine -notmatch '--type=')})
foreach($owned in $ownedProcesses){Stop-Process -Id $owned.ProcessId -ErrorAction SilentlyContinue}
Start-Sleep -Milliseconds 900
$relativeTargets=@('work/cache/i18n-edge','work/cache/npm-i18n','work/tests/i18n-statistics','work/build/wiki-v1.13.0','work/downloads/i18n/llama-b13171-win-cpu.zip')
$deletedFiles=0;$deletedBytes=0;$removed=@();$skipped=@()
foreach($relative in $relativeTargets){
 $target=Join-Path $taskRoot $relative
 if(-not(Test-Path -LiteralPath $target)){continue}
 $resolved=(Resolve-Path -LiteralPath $target).Path
 if(-not $resolved.StartsWith($taskRoot+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Cleanup path escaped workspace'}
 $item=Get-Item -LiteralPath $resolved -Force
 if($item.Attributes -band [IO.FileAttributes]::ReparsePoint){$skipped+=$relative;continue}
 $children=if($item.PSIsContainer){@(Get-ChildItem -LiteralPath $resolved -Recurse -Force)}else{@($item)}
 if(@($children | Where-Object {$_.Attributes -band [IO.FileAttributes]::ReparsePoint}).Count){$skipped+=$relative;continue}
 $files=@($children | Where-Object {-not $_.PSIsContainer});$bytes=($files | Measure-Object Length -Sum).Sum
 try{Remove-Item -LiteralPath $resolved -Recurse -Force -ErrorAction Stop;$deletedFiles+=$files.Count;$deletedBytes+=$bytes;$removed+=$relative}catch{$skipped+=$relative}
}
$report=@{stoppedOwnedProcesses=@($ownedProcesses.ProcessId);deletedFiles=$deletedFiles;deletedBytes=$deletedBytes;removed=$removed;skipped=$skipped;retained='Source, scripts, deliverables, validation records, reusable dependencies and translation models'}
$report | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $taskRoot 'work/logs/i18n-20261213/cleanup.json') -Encoding utf8
$report | ConvertTo-Json -Depth 4 -Compress
