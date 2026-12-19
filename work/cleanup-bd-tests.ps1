$ErrorActionPreference='Stop'
$taskRoot='E:\codex\workspace\地下城'
$env:TEMP=Join-Path $taskRoot 'work\tmp'; $env:TMP=$env:TEMP; $env:TMPDIR=$env:TEMP
$record=Get-Content -LiteralPath (Join-Path $taskRoot 'work\logs\bd-viewer-validation.json') -Raw | ConvertFrom-Json
if(-not $record.ownedBrowserExited){throw 'Owned test browser has not exited'}
$target=Join-Path $taskRoot 'work\cache\bd-browser'
$allowed=(Resolve-Path -LiteralPath (Join-Path $taskRoot 'work\cache')).ProviderPath.TrimEnd('\')+'\'
$files=0; $bytes=0
if(Test-Path -LiteralPath $target){
    $resolved=(Resolve-Path -LiteralPath $target).ProviderPath
    if(-not $resolved.StartsWith($allowed,[System.StringComparison]::OrdinalIgnoreCase)){throw 'Cleanup target outside task cache'}
    $item=Get-Item -LiteralPath $resolved -Force
    if($item.Attributes -band [IO.FileAttributes]::ReparsePoint){throw 'Preserving cache reparse point'}
    $children=@(Get-ChildItem -LiteralPath $resolved -Recurse -Force)
    if(@($children | Where-Object {$_.Attributes -band [IO.FileAttributes]::ReparsePoint}).Count){throw 'Preserving cache containing a reparse point'}
    $ownedFiles=@($children | Where-Object {-not $_.PSIsContainer})
    $files=$ownedFiles.Count; $bytes=($ownedFiles | Measure-Object -Property Length -Sum).Sum
    Remove-Item -LiteralPath $resolved -Recurse -Force
}
$result=[ordered]@{date='2026-12-10';target=$target;removedFiles=$files;removedBytes=$bytes;browserStopped=$record.ownedBrowserExited;validationChecks=$record.checks.Count;allPassed=(@($record.checks | Where-Object {-not $_.pass}).Count -eq 0);preserved='Reports, scripts, screenshots, validation logs, original game and user data'}
$result | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $taskRoot 'work\logs\bd-cleanup.json') -Encoding utf8
$result | ConvertTo-Json
