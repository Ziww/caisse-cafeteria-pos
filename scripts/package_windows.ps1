param(
    [string]$OutputName = "Caisse-Cafeteria"
)

$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$releaseSource = Join-Path $projectRoot "build\windows\x64\runner\Release"
$distRoot = Join-Path $projectRoot "dist"
$packageRoot = Join-Path $distRoot $OutputName
$preserveRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("caisse-cafeteria-preserve-" + [guid]::NewGuid().ToString())

Set-Location $projectRoot

flutter build windows

if (-not (Test-Path $releaseSource)) {
    throw "Le dossier de build Windows est introuvable: $releaseSource"
}

New-Item -ItemType Directory -Force -Path $preserveRoot | Out-Null

if (Test-Path $packageRoot) {
    $existingData = Join-Path $packageRoot "data"
    if (Test-Path (Join-Path $existingData "caisse_cafeteria.db")) {
        Copy-Item -LiteralPath (Join-Path $existingData "caisse_cafeteria.db") -Destination $preserveRoot -Force
    }
    foreach ($folder in @("backups", "exports")) {
        $sourceFolder = Join-Path $existingData $folder
        if (Test-Path $sourceFolder) {
            Copy-Item -LiteralPath $sourceFolder -Destination $preserveRoot -Recurse -Force
        }
    }
    Remove-Item -LiteralPath $packageRoot -Recurse -Force
}

New-Item -ItemType Directory -Force -Path $packageRoot | Out-Null
Copy-Item -Path (Join-Path $releaseSource "*") -Destination $packageRoot -Recurse -Force

$dataPath = Join-Path $packageRoot "data"
New-Item -ItemType Directory -Force -Path $dataPath | Out-Null
if (Test-Path (Join-Path $preserveRoot "caisse_cafeteria.db")) {
    Copy-Item -LiteralPath (Join-Path $preserveRoot "caisse_cafeteria.db") -Destination $dataPath -Force
}
foreach ($folder in @("backups", "exports")) {
    $sourceFolder = Join-Path $preserveRoot $folder
    if (Test-Path $sourceFolder) {
        Copy-Item -LiteralPath $sourceFolder -Destination $dataPath -Recurse -Force
    }
}
Remove-Item -LiteralPath $preserveRoot -Recurse -Force

@"
Caisse Cafeteria

Pour lancer l'application:
1. Ouvrir ce dossier.
2. Double-cliquer sur cafeteria_pos.exe.

Important:
- Garder tous les fichiers dans ce meme dossier.
- Ne pas supprimer le dossier data.
- Pour installer sur un autre PC, copier tout ce dossier "$OutputName".
- Les exports sont dans data\exports.
- Les backups sont dans data\backups.

Premier acces:
- L'application affiche l'ecran Configuration initiale.
- Le responsable choisit le nom boutique et cree son PIN admin.

La premiere installation est vide: aucun produit, aucun stock, aucune vente.
La base de donnees locale SQLite sera creee automatiquement dans le dossier data.
"@ | Set-Content -LiteralPath (Join-Path $packageRoot "LIRE-MOI.txt") -Encoding UTF8

Write-Host "Package pret: $packageRoot"
