$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$issFile = Join-Path $projectRoot "installer\caisse-cafeteria.iss"

Set-Location $projectRoot

powershell -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot "package_windows.ps1")

$isccCandidates = @(
    "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe",
    "${env:ProgramFiles}\Inno Setup 6\ISCC.exe"
)

$iscc = $isccCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $iscc) {
    throw "Inno Setup 6 est introuvable. Installez Inno Setup puis relancez ce script: https://jrsoftware.org/isinfo.php"
}

& $iscc $issFile

Write-Host "Installer pret: $(Join-Path $projectRoot 'dist\installer\Caisse-Cafeteria-Setup.exe')"
