$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip=[IO.Compression.ZipFile]::OpenRead((Join-Path $taskRoot 'outputs/攻略站-v1.9.1-game0.53.171-发布包.zip'))
try{
 $entry=$zip.GetEntry('data.js');$reader=[IO.StreamReader]::new($entry.Open())
 try{$text=$reader.ReadToEnd()}finally{$reader.Dispose()}
 [IO.File]::WriteAllText((Join-Path $taskRoot 'work/tmp/damage-scaling-baseline-data.js'),$text,[Text.UTF8Encoding]::new($false))
}finally{$zip.Dispose()}
node (Join-Path $PSScriptRoot 'check-damage-baseline.cjs')
if($LASTEXITCODE -ne 0){throw 'Baseline check failed'}
