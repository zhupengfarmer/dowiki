$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if (-not $root.StartsWith('E:\codex\', [StringComparison]::OrdinalIgnoreCase)) { throw 'Workspace outside E:\codex' }
$build = (Resolve-Path -LiteralPath (Join-Path $root 'work/build')).Path
$stage = Join-Path $build 'wiki-v1123-package'
$zip = Join-Path $root 'outputs/攻略站-v1.12.3-game0.53.172-服务部署包.zip'
$manifest = Join-Path $root 'outputs/攻略站-v1.12.3-game0.53.172-交付清单.json'
if ((Test-Path -LiteralPath $stage) -or (Test-Path -LiteralPath $zip)) { throw 'Staging or release package already exists' }
if (-not $stage.StartsWith($build, [StringComparison]::OrdinalIgnoreCase)) { throw 'Unsafe staging path' }
[void][IO.Directory]::CreateDirectory((Join-Path $stage 'public'))
try {
    Copy-Item -Path (Join-Path $root 'outputs/攻略站/*') -Destination (Join-Path $stage 'public') -Recurse -Force
    Copy-Item -LiteralPath (Join-Path $root 'outputs/攻略站统计服务/server.cjs') -Destination $stage
    Copy-Item -LiteralPath (Join-Path $root 'outputs/攻略站统计服务/package.json') -Destination $stage
    $readme = Get-Content -LiteralPath (Join-Path $root 'work/portal/statistics-deploy.md') -Raw -Encoding utf8
    $readme = $readme -replace '1\.12\.2', '1.12.3'
    $readme = $readme -replace '本次更新精简站点功能，网站仅提供游戏资料、攻略、计算工具与持久化访问统计。', '本次更新在战斗机制页补充通用增伤与全伤害增幅组的区别及计算示例。'
    Set-Content -LiteralPath (Join-Path $stage 'README.md') -Value $readme -Encoding utf8
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [IO.Compression.ZipFile]::CreateFromDirectory($stage, $zip, [IO.Compression.CompressionLevel]::Optimal, $false)
    $archive = [IO.Compression.ZipFile]::OpenRead($zip)
    try {
        $names = @($archive.Entries | ForEach-Object { $_.FullName.Replace('\', '/') })
        foreach ($required in @('server.cjs', 'package.json', 'README.md', 'public/data.js', 'public/site.js', 'public/site.css', 'public/guide/systems/combat/index.html')) {
            if ($required -notin $names) { throw "Archive missing $required" }
        }
    } finally { $archive.Dispose() }
    $notePage = [IO.File]::ReadAllText((Join-Path $stage 'public/guide/systems/combat/index.html'))
    if (-not $notePage.Contains('combat-small-note')) { throw 'Small combat note missing from package' }
    $result = @{
        siteVersion = '1.12.3'; gameVersion = '0.53.172'; date = '2026-12-12'
        file = [IO.Path]::GetFileName($zip); bytes = (Get-Item -LiteralPath $zip).Length
        sha256 = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()
        entries = $names.Count; containsCombatNote = $true
    }
    $result | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $manifest -Encoding utf8
    $result | ConvertTo-Json -Compress | Write-Output
} finally {
    if (Test-Path -LiteralPath $stage) {
        $resolvedStage = (Resolve-Path -LiteralPath $stage).Path
        if (-not $resolvedStage.StartsWith($build, [StringComparison]::OrdinalIgnoreCase)) { throw 'Unsafe cleanup path' }
        Remove-Item -LiteralPath $resolvedStage -Recurse -Force
    }
}
