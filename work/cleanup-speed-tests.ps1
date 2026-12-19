$ErrorActionPreference='Stop'
$taskRoot=[IO.Path]::GetFullPath('E:/codex/workspace/地下城')
$env:TEMP="$taskRoot/work/tmp"; $env:TMP=$env:TEMP; $env:TMPDIR=$env:TEMP
$owned=Get-CimInstance Win32_Process | Where-Object { ($_.Name -like '*Godot*' -and $_.CommandLine -like '*地下城/work/tests/*') -or ($_.Name -eq 'msedge.exe' -and ($_.CommandLine -like '*speed-guide-browser*' -or $_.CommandLine -like '*knight-visual-browser*')) }
if($owned){throw 'Owned test process still running; skip cleanup.'}
$plan=Get-Content -Raw -LiteralPath "$taskRoot/work/logs/speed-cleanup-plan.json" | ConvertFrom-Json
$removed=@()
foreach($target in $plan.targets){
 $resolved=[IO.Path]::GetFullPath($target.path)
 if(-not $resolved.StartsWith("$taskRoot\work\",[StringComparison]::OrdinalIgnoreCase)){throw "Outside task workspace: $resolved"}
 if(-not (Test-Path -LiteralPath $resolved)){continue}
 $entry=Get-Item -LiteralPath $resolved -Force
 if(($entry.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0){throw "Preserve link: $resolved"}
 if($entry.PSIsContainer){
  $linked=Get-ChildItem -LiteralPath $resolved -Force -Recurse | Where-Object {($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0}
  if($linked){throw "Preserve contained link: $resolved"}
  Remove-Item -LiteralPath $resolved -Recurse -Force
 }else{Remove-Item -LiteralPath $resolved -Force}
 $removed+=$target
}
$record=[pscustomobject]@{date='2026-12-11';ownedTestsStopped=$true;removed=$removed;files=($removed | Measure-Object -Property files -Sum).Sum;bytes=($removed | Measure-Object -Property bytes -Sum).Sum;preserved='Original game, user saves, source scripts, original and recovered core, earned natural states, ledgers, lab inputs, outputs, validation logs, reusable Godot dependency. Regenerate projects with work/restore-speed-tests.cjs.'}
$record | ConvertTo-Json -Depth 7 | Set-Content -LiteralPath "$taskRoot/work/logs/speed-cleanup-result.json" -Encoding utf8
$record | Select-Object date,ownedTestsStopped,files,bytes | ConvertTo-Json -Compress
