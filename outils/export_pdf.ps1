Param(
  [string]$Input = "../dist/Manuscrit.md",
  [string]$OutputDir = "../dist",
  [string]$OutputFile = "Manuscrit.pdf",
  [string]$PdfEngine = "wkhtmltopdf",
  [string]$Css = "../outils/theme.css"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Ensure-Directory {
  param([string]$Path)
  if (-not (Test-Path -Path $Path)) { New-Item -ItemType Directory -Path $Path | Out-Null }
}

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $root
try {
  $pandoc = Get-Command pandoc -ErrorAction SilentlyContinue
  if (-not $pandoc) {
    Write-Host "Pandoc introuvable. Installez-le: https://pandoc.org/install.html" -ForegroundColor Red
    exit 1
  }

  $inputPath = Resolve-Path $Input -ErrorAction SilentlyContinue
  if (-not $inputPath) {
    Write-Host "Entrée introuvable: $Input (exécutez d'abord concat_manuscrit.ps1)" -ForegroundColor Yellow
    exit 1
  }

  $outDirPath = Resolve-Path $OutputDir -ErrorAction SilentlyContinue
  if (-not $outDirPath) { Ensure-Directory $OutputDir; $outDirPath = Resolve-Path $OutputDir }
  $outFile = Join-Path $outDirPath $OutputFile

  $cssPath = Resolve-Path $Css -ErrorAction SilentlyContinue
  $cssArg = $null
  if ($cssPath) { $cssArg = @('--css', $cssPath.Path) }

  # Essaye wkhtmltopdf; sinon, bascule sur xelatex si disponible
  $engineArg = @('--pdf-engine', $PdfEngine)
  try {
    & pandoc $inputPath.Path -f gfm -t html5 @cssArg --toc --toc-depth=3 -s @engineArg -o $outFile
  } catch {
    Write-Host "Échec avec $PdfEngine, tentative avec xelatex…" -ForegroundColor Yellow
    & pandoc $inputPath.Path -f gfm -t pdf --toc --toc-depth=3 -s --pdf-engine xelatex -o $outFile
  }
  Write-Host ("PDF généré: {0}" -f $outFile) -ForegroundColor Green
}
finally {
  Pop-Location
}


