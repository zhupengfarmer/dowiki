$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if(-not $taskRoot.StartsWith('E:\codex\',[StringComparison]::OrdinalIgnoreCase)){throw 'Unexpected physical workspace'}
$env:TEMP=Join-Path $taskRoot 'work/tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$site=(Resolve-Path -LiteralPath (Join-Path $taskRoot 'outputs/攻略站')).Path
$service=(Resolve-Path -LiteralPath (Join-Path $taskRoot 'outputs/攻略站统计服务')).Path
$releaseName='攻略站-v1.11.4-game0.53.172'
$records=@('content-validation.json','baseline-validation.json','statistics-validation.json')
foreach($name in $records){
 $v=Get-Content -LiteralPath (Join-Path $taskRoot ('work/logs/monster-atlas-20261212/'+$name)) -Raw -Encoding utf8 | ConvertFrom-Json
 if($v.passed -ne $v.total -or $v.total -lt 1 -or $v.siteVersion -ne '1.11.4' -or $v.gameVersion -ne '0.53.172'){throw ('Incomplete validation: '+$name)}
}
$runtime=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/monster-atlas-20261212/runtime-validation.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($runtime.passed -ne $runtime.total -or $runtime.total -ne 16017 -or $runtime.failures.Count -or $runtime.gameVersion -ne '0.53.172'){throw 'Original function runtime verification incomplete'}
$focused=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/portal-combat-validation-v1.11.4.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($focused.passed -ne $focused.total -or $focused.total -ne 309 -or $focused.errors.Count){throw 'Combat browser verification incomplete'}
$v=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/portal-encyclopedia-validation-v1.11.4.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($v.passed -ne $v.total -or $v.total -ne 442 -or $v.errors.Count -or $v.gameVersion -ne '0.53.172'){throw 'Browser verification incomplete'}
$proof=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/monster-atlas-20261212/source-provenance.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($proof.verifiedCoreScripts -ne 26 -or $proof.installedPackageSha256 -ne (Get-FileHash -LiteralPath 'F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck' -Algorithm SHA256).Hash.ToLowerInvariant()){throw 'Package provenance mismatch'}
$entries=Get-Content -LiteralPath (Join-Path $taskRoot 'work/logs/monster-atlas-20261212/monster-browser-validation.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($entries.passed -ne $entries.total -or $entries.total -lt 680 -or $entries.errors.Count){throw 'Monster atlas page verification incomplete'}
$files=@(Get-ChildItem -LiteralPath $site -Recurse -File)
$assetSet=[Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
foreach($f in $files | Where-Object Extension -In @('.html','.js','.css')){foreach($m in [regex]::Matches([IO.File]::ReadAllText($f.FullName),'assets/[a-f0-9]{16}\.png')){[void]$assetSet.Add($m.Value)}}
foreach($f in $files | Where-Object { $_.Extension -eq '.html' -and $_.Name -ne '404.html' }){
 if(-not [IO.File]::ReadAllText($f.FullName).Contains('src="stats.js"')){throw ('Statistics script missing: '+$f.FullName)}
}
$siteFiles=@($files | Where-Object { $_.Extension -ne '.png' -or $assetSet.Contains([IO.Path]::GetRelativePath($site,$_.FullName).Replace('\','/')) })
$doc=Join-Path $taskRoot 'work/portal/statistics-deploy.md'
Copy-Item -LiteralPath $doc -Destination (Join-Path $service 'README.md') -Force
Copy-Item -LiteralPath $doc -Destination (Join-Path $taskRoot ('outputs/'+$releaseName+'-使用与部署.md')) -Force
Copy-Item -LiteralPath $doc -Destination (Join-Path $taskRoot 'outputs/攻略站-使用与部署.md') -Force
Add-Type -AssemblyName System.IO.Compression.FileSystem
$build=Join-Path $taskRoot 'work/build/monster-atlas-20261212'
[void][IO.Directory]::CreateDirectory($build)
$manifests=@()
foreach($kind in @('发布包','服务部署包')){
 $fileName=$releaseName+'-'+$kind+'.zip'
 $temporary=Join-Path $build $fileName
 if(Test-Path -LiteralPath $temporary){throw 'Staging package already exists'}
 $sources=@{}
 foreach($f in $siteFiles){
  if(($f.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0){throw 'Unexpected source link'}
  $relative=[IO.Path]::GetRelativePath($site,$f.FullName).Replace('\','/')
  if($relative -match '(^|/)(work|recovered|node_modules|data|\.godot)/|\.(log|gdc|gd|sqlite|key)$|research|evidence'){throw ('Private artifact: '+$relative)}
  $entry=if($kind -eq '服务部署包'){'public/'+$relative}else{$relative}
  $sources[$entry]=$f.FullName
 }
 if($kind -eq '服务部署包'){
  foreach($name in @('server.cjs','package.json','README.md')){$sources[$name]=Join-Path $service $name}
 }
 $archive=[IO.Compression.ZipFile]::Open($temporary,[IO.Compression.ZipArchiveMode]::Create)
 try{foreach($entry in $sources.Keys){[void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,$sources[$entry],$entry,[IO.Compression.CompressionLevel]::Optimal)}}finally{$archive.Dispose()}
 $archive=[IO.Compression.ZipFile]::OpenRead($temporary)
 try{
  $names=@($archive.Entries | ForEach-Object FullName)
  $prefix=if($kind -eq '服务部署包'){'public/'}else{''}
  foreach($required in @('index.html','data.js','monster-endless.js','site.js','site.css','stats.js','stats.css','updates/index.html','guide/systems/combat/index.html','guide/combat/index.html','enemies/enemy/hollow_king/index.html','enemies/enemy/void_devourer/index.html','enemies/ability/DefiledKeepDragonUndying/index.html','enemies/effect/index.html','enemies/effect/aftershock/index.html','enemies/effect/granite-burst/index.html','enemies/effect/knell-toll/index.html','enemies/effect/ascnode-as_earthshaker_3-followup-0/index.html','enemies/stat/boss_bp/index.html','enemies/stat/dodge_bp/index.html','guide/systems/version-0172/index.html','shop/product/market/index.html','guide/knight/7/index.html','guide/monk/7/index.html','guide/elementalist/7/index.html','guide/assassin/7/index.html','guide/mage/7/index.html','guide/ranger/7/index.html')){if(($prefix+$required) -notin $names){throw ('Missing route: '+$required)}}
  foreach($asset in $assetSet){if(($prefix+$asset) -notin $names){throw ('Missing image: '+$asset)}}
  foreach($entry in $archive.Entries){
   $stream=$entry.Open();$sha=[Security.Cryptography.SHA256]::Create()
   try{$entryHash=[Convert]::ToHexString($sha.ComputeHash($stream))}finally{$stream.Dispose();$sha.Dispose()}
   if($entryHash -ne (Get-FileHash -LiteralPath $sources[$entry.FullName] -Algorithm SHA256).Hash){throw ('Corrupt archive entry: '+$entry.FullName)}
  }
  $count=$archive.Entries.Count
 }finally{$archive.Dispose()}
 $destination=Join-Path $taskRoot ('outputs/'+$fileName)
 Move-Item -LiteralPath $temporary -Destination $destination -Force
 $latest=if($kind -eq '服务部署包'){'攻略站-服务部署包.zip'}else{'攻略站-发布包.zip'}
 Copy-Item -LiteralPath $destination -Destination (Join-Path $taskRoot ('outputs/'+$latest)) -Force
 $manifests+=@{kind=$kind;file=$fileName;files=$count;bytes=(Get-Item -LiteralPath $destination).Length;sha256=(Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash.ToLowerInvariant()}
}
$manifest=@{siteVersion='1.11.4';gameVersion='0.53.172';date='2026-12-12';packages=$manifests;assets=$assetSet.Count;publicOnly=$true;statsDatabaseIncluded=$false;tests=@{runtime=16017;damageContent=36902;baseline=62691;statistics=26;combatBrowser=309;regressionBrowser=442;calculatorVectors=96;monsterAtlasBrowser=$entries.total}}
$manifest | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $taskRoot ('outputs/'+$releaseName+'-交付清单.json')) -Encoding utf8
$manifest | ConvertTo-Json -Depth 6
