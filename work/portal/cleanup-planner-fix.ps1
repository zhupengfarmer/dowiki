$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$profilePath=Join-Path $taskRoot 'work/cache/planner-fix-edge'
$ownedBrowsers=@(Get-CimInstance Win32_Process -Filter "Name = 'msedge.exe'" | Where-Object {$_.CommandLine -and $_.CommandLine.Contains($profilePath) -and $_.CommandLine.Contains('--remote-debugging-port=9227') -and $_.CommandLine -notmatch '--type='})
foreach($proc in $ownedBrowsers){if(-not(Get-Process -Id $proc.ProcessId -ErrorAction SilentlyContinue)){continue};& taskkill /PID $proc.ProcessId /T /F | Out-Null;if($LASTEXITCODE -ne 0 -and (Get-Process -Id $proc.ProcessId -ErrorAction SilentlyContinue)){throw 'Browser did not stop'}}
$listeners=@(Get-NetTCPConnection -LocalPort 4173 -State Listen -ErrorAction SilentlyContinue)
foreach($listener in $listeners){$proc=Get-CimInstance Win32_Process -Filter ('ProcessId = '+$listener.OwningProcess);if($proc.Name -ne 'node.exe' -or $proc.CommandLine -notmatch 'work[\\/]portal[\\/]serve\.cjs 4173'){throw 'Unexpected process on preview port'};Stop-Process -Id $proc.ProcessId -Force}
Start-Sleep -Milliseconds 700
$removed=@();$fileCount=0;$byteCount=0
foreach($rel in @('work/cache/planner-fix-edge','work/tests/planner-fix-runtime','work/build/wiki-v1.14.1')){
 $target=Join-Path $taskRoot $rel
 if(-not(Test-Path -LiteralPath $target)){continue}
 $resolved=(Resolve-Path -LiteralPath $target).Path
 if($resolved -ne $target -or -not $resolved.StartsWith($taskRoot+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unsafe cleanup destination'}
 if((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint){throw 'Preserve directory links'}
 $items=@(Get-ChildItem -LiteralPath $target -Force -Recurse)
 if(@($items | Where-Object {$_.Attributes -band [IO.FileAttributes]::ReparsePoint}).Count){throw 'Preserve nested links'}
 $files=@($items | Where-Object {-not $_.PSIsContainer});$fileCount+=$files.Count;$byteCount+=($files | Measure-Object -Property Length -Sum).Sum
 Remove-Item -LiteralPath $target -Recurse -Force
 $removed+=$rel
}
$report=@{removed=$removed;files=$fileCount;bytes=$byteCount;ownedBrowserStopped=$true;previewStopped=$true}
$report | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $taskRoot 'work/logs/planner/fix-cleanup.json') -Encoding utf8
$report | ConvertTo-Json -Compress
