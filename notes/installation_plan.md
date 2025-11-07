# Plan d’installation des outils (Windows)

## Objectifs
- Installer les outils nécessaires pour rédiger, vérifier et exporter le livre.
- Standardiser les commandes d’usage.

## 1) Pré-requis système
- Windows 10/11 avec PowerShell.
- Droits d’installation (winget).

## 2) Outils à installer (ordre recommandé)
1. Pandoc (conversion/exports)
   - Commande: `winget install --id JohnMacFarlane.Pandoc -e`
2. wkhtmltopdf (PDF via moteur HTML, optionnel mais pratique)
   - Commande: `winget install wkhtmltopdf`
3. Node.js LTS (pour utilitaires JS comme markdownlint, link-check)
   - Commande: `winget install OpenJS.NodeJS.LTS`
4. markdownlint (lint Markdown)
   - Commande: `npm install -g markdownlint-cli`
5. Vale (lint éditorial/style)
   - Commande: `winget install ValeApp.Vale`
6. LanguageTool (vérif. linguistique) – via extension LTeX/Grammarly dans Cursor/VS Code
   - VS Code marketplace: LTeX ou Grammarly (installation manuelle)
7. ImageMagick (traitement images)
   - Commande: `winget install ImageMagick.ImageMagick`

Optionnel (liens, citations):
- markdown-link-check (vérifier liens): `npm install -g markdown-link-check`
- Zotero + Better BibTeX (gestion références/citations): installation manuelle via site Zotero

## 3) Vérification post-install
Exécuter dans PowerShell:
```
pandoc -v
wkhtmltopdf --version
node -v
npm -v
markdownlint --version
vale -v
magick -version
```

## 4) Structure des scripts (dans `outils/`)
- `build.ps1`: exports EPUB/PDF à partir du plan `sources/00-plan.md`
- `check.ps1`: markdownlint + Vale (+ link-check si installé)
- `toc.ps1`: ajout/MAJ de la table des matières par fichier
- `wordcount.ps1`: comptage de mots par chapitre
- `normalize.ps1`: normalisation des noms de fichiers

## 5) Configurations minimales
- Vale: créer un `.vale.ini` à la racine (plus tard) + styles (optionnel)
- markdownlint: `.markdownlint.json` (règles simples/cohérence titres)

## 6) Étapes d’exécution standard
1. Éditer/relire un chapitre
2. Lancer `outils/check.ps1`
3. Lancer `outils/wordcount.ps1` (suivi progression)
4. Lancer `outils/build.ps1` (générer EPUB/PDF dans `dist/`)

## 7) Suivi et journal
- Noter incidents/versions dans `notes/journal.md`
- Déplacer exports validés dans `archives/`
