$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$ownedProcesses=@(Get-CimInstance Win32_Process | Where-Object {$_.Name -match '^(msedge|Godot.*)\.exe$' -and $_.CommandLine -like '*thorns-bd-20261212*'})
if($ownedProcesses.Count){throw 'Test processes remain active; preserve temporary directories'}
$relativeTargets=@(
 'work/cache/thorns-bd-20261212-entry-browser',
 'work/tests/thorns-bd-20261212/entry-browser-stats',
 'work/tmp/game-windows-read.cs',
 'work/cache/thorns-bd-20261212-browser',
 'work/cache/thorns-bd-20261212-combat-browser',
 'work/build/thorns-bd-20261212',
 'work/tests/thorns-bd-20261212/.godot',
 'work/tests/thorns-bd-20261212/user',
 'work/tests/thorns-bd-20261212/core',
 'work/tests/thorns-bd-20261212/game',
 'work/tests/thorns-bd-20261212/test.gd.uid',
 'work/tests/thorns-bd-20261212/combat-actual.json',
 'work/tests/thorns-bd-20261212/runtime-tables.json',
 'work/tests/thorns-bd-20261212/combat-browser-stats',
 'work/tests/thorns-bd-20261212/regression-stats',
 'work/tests/thorns-bd-20261212/statistics-unit',
 'work/tests/thorns-bd-20261212/packaged'
)
$plan=@()
foreach($relative in $relativeTargets){
 $targetPath=[IO.Path]::GetFullPath((Join-Path $taskRoot $relative))
 if(-not $targetPath.StartsWith($taskRoot+[IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)){throw 'Target escapes task workspace'}
 if(-not (Test-Path -LiteralPath $targetPath)){continue}
 $item=Get-Item -LiteralPath $targetPath -Force
 $ancestor=$item
 while($ancestor -and $ancestor.FullName.Length -ge $taskRoot.Length){
  if(($ancestor.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0){throw ('Preserve linked target: '+$targetPath)}
  $ancestor=if($ancestor.PSIsContainer){$ancestor.Parent}else{$ancestor.Directory}
 }
 $children=if($item.PSIsContainer){@(Get-ChildItem -LiteralPath $targetPath -Force -Recurse)}else{@($item)}
 if(@($children | Where-Object {($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0}).Count){throw ('Preserve directory containing links: '+$targetPath)}
 $files=@($children | Where-Object {-not $_.PSIsContainer})
 $plan+=@{path=$targetPath;files=$files.Count;bytes=($files | Measure-Object -Property Length -Sum).Sum}
}
$record=Join-Path $taskRoot 'work/logs/thorns-bd-20261212/cleanup.json'
@{status='identified';targets=$plan} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $record -Encoding utf8
foreach($target in $plan){Remove-Item -LiteralPath $target.path -Recurse -Force}
$result=@{status='complete';targets=$plan;files=($plan | Measure-Object -Property files -Sum).Sum;bytes=($plan | Measure-Object -Property bytes -Sum).Sum;preserved='Source, test scripts, package recovery evidence, validation logs, screenshots, deliverables and reusable dependencies'}
$result | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $record -Encoding utf8
Write-Output ($result | ConvertTo-Json -Depth 2 -Compress)
