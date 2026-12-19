$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath 'E:\codex\workspace\地下城').Path
$validation=Get-Content -LiteralPath (Join-Path $taskRoot 'work\logs\bootstrap-1191\sweep-validation.json') -Raw | ConvertFrom-Json
if(-not $validation.pass -or $validation.pages -ne 7074){throw 'Local full-page validation has not completed'}
$active=Get-CimInstance Win32_Process -Filter "Name='msedge.exe' OR Name='node.exe'" | Where-Object {$_.CommandLine -and ($_.CommandLine.Contains((Join-Path $taskRoot 'work\cache\bootstrap-1191')) -or $_.CommandLine.Contains((Join-Path $taskRoot 'work\tests\bootstrap-1191')))}
if($active){throw 'Task browser or test processes are still active'}
$targets=@('work\tests\bootstrap-1191','work\cache\bootstrap-1191','work\build\wiki-v1.19.1','work\build\wiki-v1.19.2','work\tests\stats-0172\cee3466d-f8a4-4ed2-a683-8ad0747182c6')
$records=@()
foreach($relative in $targets){
 $target=Join-Path $taskRoot $relative
 if(-not (Test-Path -LiteralPath $target)){continue}
 $resolved=(Resolve-Path -LiteralPath $target).Path
 if($resolved -ne $target -or -not $resolved.StartsWith($taskRoot+'\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected cleanup target'}
 $items=@(Get-Item -LiteralPath $resolved)+@(Get-ChildItem -LiteralPath $resolved -Force -Recurse)
 if($items | Where-Object {$_.Attributes -band [IO.FileAttributes]::ReparsePoint}){throw 'Cleanup contains a link; preserve it'}
 $files=@($items | Where-Object {-not $_.PSIsContainer})
 $bytes=($files | Measure-Object -Property Length -Sum).Sum
 Remove-Item -LiteralPath $resolved -Force -Recurse
 $records+=@{path=$resolved;files=$files.Count;bytes=$bytes}
}
$records | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $taskRoot 'work\logs\bootstrap-1191\cleanup.json') -Encoding utf8
$records | Select-Object path,files,bytes
