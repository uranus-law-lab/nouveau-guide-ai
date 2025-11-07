# Nouveau guide IA — Projet livre

Ce dépôt contient les sources Markdown du livre, la méthodologie de travail et des scripts d’export.

## Structure
- `sources/` — chapitres (`00-*.md`, `01-*.md`, …) et `Manuscrit_en_cours.md`
- `notes/` — journal, références, installation/outillage
- `outils/` — scripts PowerShell (concat, export HTML/PDF, lint, liens) + `theme.css`
- `archives/` — versions gelées/exportées
- `Methodologie.md` — workflow et bonnes pratiques
- `Plan_update_contenu.md` — plan d’update avec zones « Vos modifications »
- `Raccourcis_Clavier_Cursor.md` — raccourcis utiles (Cursor/VS Code)

## Prérequis
- Windows + PowerShell
- Pandoc (export HTML/PDF) — `pandoc --version`
- wkhtmltopdf ou LaTeX (xelatex) pour le PDF
- Node.js (pour `npx` – lint et vérif. liens)

## Démarrage rapide
1. Concaténer les chapitres → `dist/Manuscrit.md`
   ```powershell
   cd "Test livre/outils"
   ./concat_manuscrit.ps1
   ```
2. Export HTML/PDF
   ```powershell
   ./export_html.ps1
   ./export_pdf.ps1
   ```
3. Qualité (facultatif)
   ```powershell
   ./lint_markdown.ps1
   ./check_links.ps1
   ```

## Git & GitHub (SSH)
1. Installer Git (une des options):
   - `winget install --id Git.Git -e --source winget`
   - ou télécharger via `https://git-scm.com/download/win`
2. Clé SSH ed25519 (recommandé):
   ```powershell
   ssh-keygen -t ed25519 -C "votre_email_github@example.com"
   Get-Service ssh-agent | Set-Service -StartupType Automatic
   Start-Service ssh-agent
   ssh-add $HOME\.ssh\id_ed25519
   Get-Content $HOME\.ssh\id_ed25519.pub | Set-Clipboard
   ```
   Ajouter la clé sur GitHub → Settings → SSH and GPG keys → New SSH key.
3. Init/premier push (dans `Test livre`):
   ```powershell
   git init
   git branch -M main
   git add .
   git commit -m "Initial commit"
   git remote add origin git@github.com:uranus-law-lab/nouveau-guide-ai.git
   git push -u origin main
   ```

## Rendu Markdown amélioré
- Installer « Markdown Preview Enhanced » (MPE) et ouvrir la preview améliorée
- Option: personnaliser le CSS via « Customize CSS » (look Notion-like)
- Voir `Methodologie.md` pour les détails

## Contribuer / Mise à jour du contenu
- Remplir `Plan_update_contenu.md` dans les blocs « Vos modifications »
- Demander « applique » pour reporter les modifications dans les fichiers sources


