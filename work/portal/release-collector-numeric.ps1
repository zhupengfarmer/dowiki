$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$collector=(Resolve-Path -LiteralPath (Join-Path $taskRoot 'outputs/排队采集器')).Path
$version=(Get-Content -LiteralPath (Join-Path $collector 'queue-version.json') -Raw | ConvertFrom-Json).version
if($version -ne '1.0.2'){throw 'Unexpected collector version'}
$live=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/queue-repair-20261212/local-live-validation.json') -Raw | ConvertFrom-Json
if(-not $live.authPassed -or -not $live.liveGameQueueTested -or -not $live.releasedCharacter){throw 'Local live verification incomplete'}
foreach($f in Get-ChildItem -LiteralPath $collector -Recurse -File){
 $relative=[IO.Path]::GetRelativePath($collector,$f.FullName).Replace('\','/')
 if(($f.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0 -or $relative -match '(^|/)(work|private|data|bin|obj|node_modules)/|(^|/)(steam-account.json|authenticator.maFile|queue-session.json|session.json|queue.env|queue-status.json|collector.lock|auth-retry.json)$|\.(sqlite|log|pdb)$'){throw ('Unexpected private/generated artifact: '+$relative)}
}
$base='排队采集器-v1.0.2-game0.53.172-linux-x64'
$tar=Join-Path $taskRoot ('outputs/'+$base+'.tar.gz')
tar -czf $tar -C $collector .
if($LASTEXITCODE -ne 0){throw 'Collector archive failed'}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip=Join-Path $taskRoot ('outputs/'+$base+'.zip')
if(Test-Path -LiteralPath $zip){throw 'Versioned archive already exists'}
[IO.Compression.ZipFile]::CreateFromDirectory($collector,$zip,[IO.Compression.CompressionLevel]::Optimal,$false)
$archive=[IO.Compression.ZipFile]::OpenRead($zip)
try{foreach($entry in $archive.Entries){if($entry.FullName.EndsWith('/')){continue};$stream=$entry.Open();$sha=[Security.Cryptography.SHA256]::Create();try{$entryHash=[Convert]::ToHexString($sha.ComputeHash($stream))}finally{$stream.Dispose();$sha.Dispose()};if($entryHash -ne (Get-FileHash -LiteralPath (Join-Path $collector $entry.FullName) -Algorithm SHA256).Hash){throw 'Collector archive hash mismatch'}}}finally{$archive.Dispose()}
Copy-Item -LiteralPath $zip -Destination (Join-Path $taskRoot 'outputs/排队采集器-部署包.zip') -Force
$manifest=@{collectorVersion=$version;gameVersion='0.53.172';file=[IO.Path]::GetFileName($tar);sha256=(Get-FileHash -LiteralPath $tar -Algorithm SHA256).Hash.ToLowerInvariant();bytes=(Get-Item -LiteralPath $tar).Length;zip=@{file=[IO.Path]::GetFileName($zip);sha256=(Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()};steamPersistent=$true;normalPollSeconds=30;credentialsIncluded=$false;localLiveGameQueueTested=$true;localLiveSampleCount=2;localCharacterReleased=$true;linuxRuntimeTested=$false;linuxLiveGameQueueTested=$false;deployed=$false;tests=@{numericResponse=14;persistent=42;provider=22;windowsHelper=35}}
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'outputs/排队采集器-v1.0.2-交付清单.json') -Encoding utf8
$manifest | ConvertTo-Json -Depth 5
