# Caisse Cafeteria

Application Flutter de caisse pour cafeteria, coffee shop ou snack.

## Fonctionnalites

- Caisse POS avec produits, panier, paiement, remise et monnaie
- Produits personnalisables avec categorie, prix, actif/inactif et stock utilise
- Categories cafe, boissons, patisserie, repas et chicha
- Stocks avec seuil bas, date d'expiration et deduction automatique apres vente
- Tableau de bord, rapports, equipe, reglages et cloture service
- Connexion par role: caissier ou responsable
- Premier acces:
  - ecran `Configuration initiale`
  - le responsable choisit le nom boutique
  - le responsable cree son PIN admin
- Persistance locale SQLite sur desktop Windows
- Exports reels PDF, CSV et Excel dans `data\exports`
- Backup/restauration depuis l'interface dans `data\backups`
- Restauration manuelle: choisir le backup exact depuis les reglages
- Licence locale par PC avec code machine et cle d'activation
- Permissions: le caissier vend et cloture, le responsable gere produits, stock, rapports, reglages et backups
- Journal audit: suppressions, prix modifies, restaurations, clotures, ventes annulees
- Annulation de vente par responsable sans supprimer l'historique
- Changement PIN responsable depuis `Reglages`
- Recuperation PIN avec cle reset vendeur
- Recettes stock multi-ingredients par produit
- Catalogue cafe par defaut avec visuels: espresso, double espresso, macchiato, americano, cappuccino, vanilla latte, latte macchiato, hot chocolate, mocaccino, tea
- Produits boissons courants inclus: eau 0.5L, eau 1.5L et Coca Cola
- Credits clients: vente a payer plus tard et marquer paye
- Rappel si aucun backup n'a ete cree aujourd'hui
- Base versionnee avec migrations pour les futures mises a jour
- Nouvelle installation guidee: configuration boutique, PIN responsable, catalogue de base, aucun stock ni vente pre-remplis

## Base de donnees

Sur Windows, la base SQLite est creee ici:

```text
data\caisse_cafeteria.db
```

Elle conserve:

- produits, categories, prix et etat actif/inactif
- stock et dates d'expiration
- employes, roles et PIN
- ventes
- reglages boutique
- clotures de service

Au premier lancement, la base est creee et l'app demande la configuration initiale.
Le catalogue de base est ajoute pour demarrer rapidement, mais le stock, les ventes et les employes clients restent vides.

Dans le navigateur web de preview, l'app utilise une memoire temporaire pour garder le build web compatible.

## Lancer en preview web

```powershell
flutter build web
python -m http.server 5174 --bind 127.0.0.1 -d build\web
```

Puis ouvrir:

```text
http://127.0.0.1:5174
```

## Tester

```powershell
flutter analyze
flutter test
```

## Generer l'application Windows

Flutter a besoin de Visual Studio avec le module "Desktop development with C++".

```powershell
flutter build windows
```

Quand Visual Studio est installe, le fichier sera genere ici:

```text
build\windows\x64\runner\Release\cafeteria_pos.exe
```

## Creer un dossier portable

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\package_windows.ps1
```

Le script cree:

```text
dist\Caisse-Cafeteria
```

Copier tout ce dossier sur un autre PC.

## Mettre a jour un client

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\update_portable.ps1
```

Le script reconstruit l'application et garde:

- `data\caisse_cafeteria.db`
- `data\backups`
- `data\exports`

Avant de copier vers un autre PC, creer aussi un backup depuis l'ecran Reglages.

## Creer un installateur Windows

Installer Inno Setup 6 sur le PC de build, puis lancer:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\build_installer.ps1
```

Le setup sera cree ici:

```text
dist\installer\Caisse-Cafeteria-Setup.exe
```

Il ajoute les raccourcis Windows et l'option de desinstallation.
Il embarque aussi le runtime Microsoft Visual C++ necessaire aux PC Windows qui n'ont pas encore `VCRUNTIME140_1.dll`.

## Licence

Dans `Reglages`, copier le `Code PC`. La cle locale attendue est affichee par le bouton:

```text
Remplir cle de ce PC
```

Pour une vraie vente a grande echelle, remplacer cette validation locale par un serveur de licences.
