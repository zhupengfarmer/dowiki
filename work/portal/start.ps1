$ErrorActionPreference = 'Stop'
$taskRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..'))
$taskTmp = Join-Path $taskRoot 'work/tmp'
if (-not (Test-Path -LiteralPath $taskTmp)) { New-Item -ItemType Directory -Path $taskTmp | Out-Null }
if (-not (Resolve-Path -LiteralPath $taskTmp).Path.StartsWith('E:\codex\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Unexpected temporary directory' }
$env:TEMP = $taskTmp
$env:TMP = $taskTmp
$env:TMPDIR = $taskTmp
$taskNode = 'D:/nodejs/node.exe'
if (-not (Test-Path -LiteralPath $taskNode)) { $taskNode = (Get-Command node -ErrorAction Stop).Source }
Write-Host 'DUNGEKON WIKI - http://127.0.0.1:4173/' -ForegroundColor Yellow
Write-Host 'Close this window to stop the preview.'
& $taskNode (Join-Path $PSScriptRoot 'serve.cjs') 4173
