## Scripts de production (PowerShell)

Tous les scripts sont à lancer depuis `Test livre/outils/` (clic droit → Run with PowerShell), ou en PowerShell:

```powershell
cd "Test livre/outils"
```

### 1) Concaténer les chapitres → dist/Manuscrit.md

```powershell
./concat_manuscrit.ps1
```

- Concatène les fichiers `sources/xx-*.md` triés par nom dans `dist/Manuscrit.md`.
- Paramètres optionnels: `-SourcesDir`, `-OutputDir`, `-OutputFile`.

### 2) Exporter en HTML (Pandoc)

Prérequis: Pandoc (`pandoc --version`).

```powershell
./export_html.ps1
```

- Lit `dist/Manuscrit.md` et génère `dist/Manuscrit.html` avec `outils/theme.css`.
- Paramètres: `-Input`, `-OutputDir`, `-OutputFile`, `-Css`.

### 3) Exporter en PDF (Pandoc)

Prérequis: Pandoc + soit `wkhtmltopdf`, soit une distribution LaTeX (xelatex).

```powershell
./export_pdf.ps1
```

- Tente d'abord `--pdf-engine=wkhtmltopdf`, sinon bascule sur `xelatex`.
- Paramètres: `-Input`, `-OutputDir`, `-OutputFile`, `-PdfEngine`, `-Css`.

### 4) Linter Markdown

Prérequis: Node.js (`npx --version`).

```powershell
./lint_markdown.ps1
```

- Exécute `markdownlint-cli2` sur tous les `.md`.

### 5) Vérifier les liens Markdown

Prérequis: Node.js.

```powershell
./check_links.ps1
```

- Utilise `markdown-link-check` sur les fichiers de `sources/*.md`.
- Paramètre: `-Pattern` pour cibler un sous-ensemble.

---

Astuce: ajoute ces commandes en tâches VS Code (tasks.json) ou en scripts npm pour un accès rapide.


