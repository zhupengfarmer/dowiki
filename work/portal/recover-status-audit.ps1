$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$env:TEMP=Join-Path $taskRoot 'work/tmp'
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
$env:APPDATA=Join-Path $taskRoot 'work/cache/status-audit-20261212-gdre'
$env:LOCALAPPDATA=$env:APPDATA
$auditLog=Join-Path $taskRoot 'work/logs/status-audit-20261212'
[void][IO.Directory]::CreateDirectory($auditLog)
$auditOutput=Join-Path $taskRoot 'work/reproduction/status-audit-0171'
$idx=Get-Content -LiteralPath (Join-Path $taskRoot 'outputs/pck-index.json') -Raw | ConvertFrom-Json
$auditArgs=@('--headless',('--recover='+$idx.input),('--output='+$auditOutput))
foreach($entry in $idx.entries | Where-Object {$_.path -match '^core/.*\.gdc$'}){$auditArgs+=('--include=res://'+$entry.path)}
$quotedAuditArgs=$auditArgs | ForEach-Object {'"'+$_+'"'}
$proc=Start-Process -FilePath 'E:/codex/workspace/mini/work/gdre-tool/gdre_tools.exe' -ArgumentList $quotedAuditArgs -WindowStyle Hidden -PassThru -RedirectStandardOutput (Join-Path $auditLog 'recover.log') -RedirectStandardError (Join-Path $auditLog 'recover-error.log')
$proc.WaitForExit()
Get-Content -LiteralPath (Join-Path $auditLog 'recover.log') -Tail 12
Get-Content -LiteralPath (Join-Path $auditLog 'recover-error.log') -Tail 8
if($proc.ExitCode -ne 0){throw 'Status recovery failed'}
