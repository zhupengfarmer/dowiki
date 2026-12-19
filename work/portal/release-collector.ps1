$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$collector=(Resolve-Path -LiteralPath (Join-Path $taskRoot 'outputs/排队采集器')).Path
if(-not $collector.StartsWith($taskRoot+'\')){throw 'Unexpected collector destination'}
$required=@('queue-collector.cjs','queue-version.json','queue-monitor.cjs','queue-status-file.cjs','steam-account-auth.cjs','queue-game.json','queue.env.example','dungekon-queue.service','steam-auth/dungekon-steam-login','steam-auth/SteamKit2.dll','source/steam-auth/Program.cs','source/steam-auth/packages.lock.json','README.md','CHANGELOG.md','THIRD-PARTY-NOTICES.md','third-party-source/SteamKit-49387aec55c24104946af7a7b160148358e538b4.zip')
foreach($name in $required){if(-not (Test-Path -LiteralPath (Join-Path $collector $name) -PathType Leaf)){throw ('Missing collector artifact: '+$name)}}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$build=Join-Path $taskRoot 'work/build/queue-independent-20261212'
[void][IO.Directory]::CreateDirectory($build)
$version=(Get-Content -LiteralPath (Join-Path $collector 'queue-version.json') -Raw | ConvertFrom-Json).version
if($version -ne '1.0.0'){throw 'Unexpected collector version'}
$name='排队采集器-v'+$version+'-game0.53.172-linux-x64.zip'
$temporary=Join-Path $build $name
if(Test-Path -LiteralPath $temporary){throw 'Collector staging archive already exists'}
$archive=[IO.Compression.ZipFile]::Open($temporary,[IO.Compression.ZipArchiveMode]::Create)
try{
 foreach($f in Get-ChildItem -LiteralPath $collector -Recurse -File){
  if(($f.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0){throw 'Unexpected collector link'}
  $relative=[IO.Path]::GetRelativePath($collector,$f.FullName).Replace('\','/')
  if($relative -match '(^|/)(work|private|data|bin|obj|node_modules)/|(^|/)(steam-account.json|authenticator.maFile|queue-session.json|session.json|queue.env|queue-status.json|collector.lock)$|\.(sqlite|log|pdb)$'){throw ('Unexpected private/generated artifact: '+$relative)}
  [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,$f.FullName,$relative,[IO.Compression.CompressionLevel]::Optimal)
 }
}finally{$archive.Dispose()}
$archive=[IO.Compression.ZipFile]::OpenRead($temporary)
try{
 $entries=@($archive.Entries | ForEach-Object FullName)
 foreach($n in $required){if($n -notin $entries){throw ('Missing archived file '+$n)}}
 foreach($entry in $archive.Entries){$stream=$entry.Open();$sha=[Security.Cryptography.SHA256]::Create();try{$hash=[Convert]::ToHexString($sha.ComputeHash($stream))}finally{$stream.Dispose();$sha.Dispose()};if($hash -ne (Get-FileHash -LiteralPath (Join-Path $collector $entry.FullName) -Algorithm SHA256).Hash){throw 'Collector entry mismatch'}}
 $count=$archive.Entries.Count
}finally{$archive.Dispose()}
$destination=Join-Path $taskRoot ('outputs/'+$name)
Move-Item -LiteralPath $temporary -Destination $destination -Force
Copy-Item -LiteralPath $destination -Destination (Join-Path $taskRoot 'outputs/排队采集器-部署包.zip') -Force
$manifest=@{collectorVersion=$version;siteVersion='1.11.8';gameVersion='0.53.172';file=$name;files=$count;bytes=(Get-Item -LiteralPath $destination).Length;sha256=(Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash.ToLowerInvariant();platform='linux-x64 glibc';normalPollSeconds=30;credentialsIncluded=$false;steamAccountLoginTested=$true;liveGameQueueTested=$true;linuxRuntimeTested=$false;deployed=$false}
$manifest | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $taskRoot ('outputs/排队采集器-v'+$version+'-交付清单.json')) -Encoding utf8
$manifest | ConvertTo-Json -Depth 4
