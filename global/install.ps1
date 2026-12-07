# Links this PC's global CLAUDE.md to the repo's global/CLAUDE.md via an @import line.
$repoFile = Join-Path $PSScriptRoot 'CLAUDE.md'
$claudeDir = Join-Path $env:USERPROFILE '.claude'
$target = Join-Path $claudeDir 'CLAUDE.md'
$importLine = '@' + ($repoFile -replace '\\', '/')

New-Item -ItemType Directory -Force $claudeDir | Out-Null

if (Test-Path $target) {
    $current = [IO.File]::ReadAllText($target)
    if ($current.Contains($importLine)) {
        Write-Host "Already linked: $target"
        exit 0
    }
    $backup = "$target.bak"
    Copy-Item $target $backup -Force
    Write-Host "Backed up existing file: $backup"
}

[IO.File]::WriteAllText($target, $importLine + "`n", (New-Object Text.UTF8Encoding $false))
Write-Host "Linked: $target -> $repoFile"
