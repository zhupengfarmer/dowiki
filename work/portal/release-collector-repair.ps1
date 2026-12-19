$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
$collector=(Resolve-Path -LiteralPath (Join-Path $taskRoot 'outputs/排队采集器')).Path
$checks=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/queue-persistent-20261212/persistent-validation.json') -Raw | ConvertFrom-Json
if($checks.total -lt 42 -or $checks.total -ne $checks.passed){throw 'Persistent Steam validation incomplete'}
$required=@('steam-helper-client.cjs','steam-account-auth.cjs','queue-collector.cjs','queue-version.json','steam-auth/dungekon-steam-login','steam-auth/dungekon-steam-login.dll','source/steam-auth/Program.cs')
foreach($name in $required){if(-not (Test-Path -LiteralPath (Join-Path $collector $name) -PathType Leaf)){throw ('Missing collector artifact: '+$name)}}
foreach($f in Get-ChildItem -LiteralPath $collector -Recurse -File){
 $relative=[IO.Path]::GetRelativePath($collector,$f.FullName).Replace('\','/')
 if(($f.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0 -or $relative -match '(^|/)(work|private|data|bin|obj|node_modules)/|(^|/)(steam-account.json|authenticator.maFile|queue-session.json|session.json|queue.env|queue-status.json|collector.lock|auth-retry.json)$|\.(sqlite|log|pdb)$'){throw ('Unexpected private/generated artifact: '+$relative)}
}
$destination=Join-Path $taskRoot 'outputs/排队采集器-v1.0.1-game0.53.172-linux-x64.tar.gz'
tar -czf $destination -C $collector .
if($LASTEXITCODE -ne 0){throw 'Collector archive failed'}
$hash=(Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash.ToLowerInvariant()
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip=Join-Path $taskRoot 'outputs/排队采集器-v1.0.1-game0.53.172-linux-x64.zip'
if(Test-Path -LiteralPath $zip){Remove-Item -LiteralPath $zip -Force}
[IO.Compression.ZipFile]::CreateFromDirectory($collector,$zip,[IO.Compression.CompressionLevel]::Optimal,$false)
$archive=[IO.Compression.ZipFile]::OpenRead($zip)
try{foreach($entry in $archive.Entries){if($entry.FullName.EndsWith('/')){continue};$stream=$entry.Open();$sha=[Security.Cryptography.SHA256]::Create();try{$entryHash=[Convert]::ToHexString($sha.ComputeHash($stream))}finally{$stream.Dispose();$sha.Dispose()};if($entryHash -ne (Get-FileHash -LiteralPath (Join-Path $collector $entry.FullName) -Algorithm SHA256).Hash){throw 'Collector archive hash mismatch'}}}finally{$archive.Dispose()}
Copy-Item -LiteralPath $zip -Destination (Join-Path $taskRoot 'outputs/排队采集器-部署包.zip') -Force
$manifest=@{collectorVersion='1.0.1';gameVersion='0.53.172';file=[IO.Path]::GetFileName($destination);sha256=$hash;bytes=(Get-Item -LiteralPath $destination).Length;zip=@{file=[IO.Path]::GetFileName($zip);sha256=(Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()};steamPersistent=$true;normalPollSeconds=30;credentialsIncluded=$false;tests=@{persistent=$checks.total};liveGameQueueTested=$false;linuxRuntimeTested=$false;deployed=$false}
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskRoot 'outputs/排队采集器-v1.0.1-交付清单.json') -Encoding utf8
$manifest | ConvertTo-Json -Depth 5
