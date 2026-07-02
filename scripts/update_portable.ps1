param(
    [string]$TargetPath = ""
)

$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")

if ([string]::IsNullOrWhiteSpace($TargetPath)) {
    $TargetPath = Join-Path $projectRoot "dist\Caisse-Cafeteria"
}

$targetName = Split-Path -Path $TargetPath -Leaf
$targetParent = Split-Path -Path $TargetPath -Parent

if ([string]::IsNullOrWhiteSpace($targetName) -or [string]::IsNullOrWhiteSpace($targetParent)) {
    throw "TargetPath invalide: $TargetPath"
}

& (Join-Path $PSScriptRoot "package_windows.ps1") -OutputName $targetName

$builtPath = Join-Path $projectRoot "dist\$targetName"
if ((Test-Path $TargetPath) -and (Resolve-Path $builtPath).Path -ne (Resolve-Path $TargetPath).Path) {
    Write-Host "Package mis a jour: $builtPath"
    Write-Host "Copier ce dossier vers: $TargetPath"
} else {
    Write-Host "Application mise a jour: $TargetPath"
}
