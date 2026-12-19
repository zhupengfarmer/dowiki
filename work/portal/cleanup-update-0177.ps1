$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\')){throw 'Unexpected workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$relativeTargets=@('work/tests/game-update-0177','work/tests/game-update-0177-parity','work/tests/game-update-0177-web','work/tests/game-update-0177-fan','work/tests/game-update-0177-lifecycle','work/tests/game-update-20261215','work/cache/game-update-20261215','work/build/wiki-v1.20.0','work/logs/game-update-20261215/zh-expected.json','work/logs/game-update-20261215/zh-CN-original.json','work/logs/game-update-20261215/en-original.json','work/logs/game-update-20261215/rea-evidence.json')
$processes=@(Get-CimInstance Win32_Process | Where-Object {$_.Name -match '^(node|godot.*|msedge|gdre.*)\.exe$'})
$plan=@()
foreach($relative in $relativeTargets){
 $literal=Join-Path $taskRoot $relative
 if(-not (Test-Path -LiteralPath $literal)){continue}
 $item=Get-Item -LiteralPath $literal -Force
 if($item.Attributes -band [IO.FileAttributes]::ReparsePoint){throw "Preserve link: $relative"}
 $resolved=(Resolve-Path -LiteralPath $literal).Path
 if(-not $resolved.StartsWith($taskRoot+'\') -or $resolved -ne $item.FullName){throw "Unexpected deletion target: $relative"}
 if(@($processes | Where-Object {$_.CommandLine -and $_.CommandLine.Contains($resolved)}).Count){throw "Task process still uses $relative"}
 if($item.PSIsContainer){$children=@(Get-ChildItem -LiteralPath $resolved -Recurse -Force)}else{$children=@($item)}
 if(@($children | Where-Object {$_.Attributes -band [IO.FileAttributes]::ReparsePoint}).Count){throw "Preserve nested links: $relative"}
 $files=@($children | Where-Object {-not $_.PSIsContainer})
 $plan+=@{path=$relative;files=$files.Count;bytes=($files | Measure-Object -Property Length -Sum).Sum}
 Remove-Item -LiteralPath $resolved -Recurse -Force
}
$result=@{status='complete';targets=$plan;files=($plan | Measure-Object -Property files -Sum).Sum;bytes=($plan | Measure-Object -Property bytes -Sum).Sum;preserved='Sources, comparison baseline, validation records, screenshots, release package, credentials/settings and reusable dependencies'}
$result | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'work/logs/game-update-20261215/cleanup.json') -Encoding utf8
$result | ConvertTo-Json -Depth 5
