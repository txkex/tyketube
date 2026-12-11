# Builds TykeTube into dist\TykeTube.zip (ready to sideload or upload as a Roku beta channel).
# Usage:  powershell -ExecutionPolicy Bypass -File build-tyketube.ps1 [-SkipWeb]
param([switch]$SkipWeb)
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$bs = "--lintConfig", "../config/bslint.jsonc", "--sourceMap=false", "--create-package"

function Invoke-Step($name, [scriptblock]$block) {
    Write-Host "== $name" -ForegroundColor Cyan
    & $block
    if ($LASTEXITCODE -ne 0) { throw "$name failed (exit $LASTEXITCODE)" }
}

Push-Location $root
try {
    if (-not $SkipWeb) { Invoke-Step "Web remote" { npm run build:web --silent } }

    Push-Location playlet-lib
    Invoke-Step "Library" { node ../tools/rm.js ../build/playlet-lib; npx bsc @bs }
    Pop-Location

    New-Item -ItemType Directory -Force playlet-app/src/lib | Out-Null
    Copy-Item dist/playlet-lib.zip playlet-app/src/lib/playlet-lib.zip -Force

    Push-Location playlet-app
    Invoke-Step "App" { node ../tools/rm.js ../build/playlet-app; npx bsc @bs }
    Pop-Location

    Copy-Item dist/playlet-app.zip dist/TykeTube.zip -Force
    $size = [math]::Round((Get-Item dist/TykeTube.zip).Length / 1MB, 2)
    Write-Host "== Done: dist\TykeTube.zip ($size MB)" -ForegroundColor Green
}
finally { Pop-Location }
