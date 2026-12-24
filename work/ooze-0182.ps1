param(
    [ValidateSet('waist','variants','life','check','stars')][string]$Mode = 'waist',
    [string]$Godot = $env:PLANNER_GODOT
)
$ErrorActionPreference = 'Stop'
$fixture = Join-Path $PSScriptRoot 'tests/monster-0182'
if (-not (Test-Path -LiteralPath "$fixture/core/sim.gd")) { throw 'Prepare the 0.53.182 native fixture first.' }
if (-not $Godot) { throw 'Set PLANNER_GODOT to the Godot 4.6.2 console executable.' }
$old = @{}
$paths = @{
    TEMP='tmp'; TMP='tmp'; TMPDIR='tmp'; XDG_CACHE_HOME='cache/ooze-0182'
    APPDATA='tests/ooze-0182'; LOCALAPPDATA='tests/ooze-0182'
}
try {
    foreach ($key in $paths.Keys) {
        $old[$key] = [Environment]::GetEnvironmentVariable($key)
        $dir = Join-Path $PSScriptRoot $paths[$key]
        [void][IO.Directory]::CreateDirectory($dir)
        [Environment]::SetEnvironmentVariable($key,$dir)
    }
    $logs = Join-Path $PSScriptRoot 'logs/ooze-0182'
    [void][IO.Directory]::CreateDirectory($logs)
    & $Godot --headless --path $fixture --log-file "$logs/$Mode.log" --script "$PSScriptRoot/ooze-0182.gd" -- $Mode "$PSScriptRoot/ooze-0182.json" | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "Godot exited with $LASTEXITCODE" }
    $lines = Get-Content -Encoding UTF8 -LiteralPath "$logs/$Mode.log"
    if ($lines -match 'SCRIPT ERROR|ERROR:') { throw "Check $logs/$Mode.log" }
    $runs = @($lines | Where-Object { $_.StartsWith('{') } | ConvertFrom-Json)
    $expected = @{waist=216; variants=48; life=72; check=96; stars=72}
    if ($runs.Count -ne $expected[$Mode]) { throw "Incomplete run: $($runs.Count) rows" }
    $runs | Group-Object id,skill,n | ForEach-Object {
        $pass = @($_.Group | Where-Object phase -eq 'done')
        [pscustomobject]@{
            Case=$_.Name; Passed="$($pass.Count)/$($_.Count)"
            Seconds=if ($pass.Count) { [Math]::Round(($pass | Measure-Object time -Average).Average,1) }
            LowestHP=if ($pass.Count) { ($pass | Measure-Object min -Minimum).Minimum }
            PeakPoison=($_.Group | Measure-Object poison -Maximum).Maximum
        }
    }
} finally {
    foreach ($key in $old.Keys) { [Environment]::SetEnvironmentVariable($key,$old[$key]) }
}
