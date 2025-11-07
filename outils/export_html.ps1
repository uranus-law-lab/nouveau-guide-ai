Param(
  [string]$Input = "../dist/Manuscrit.md",
  [string]$OutputDir = "../dist",
  [string]$OutputFile = "Manuscrit.html",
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
  # Vérifier Pandoc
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

  & pandoc $inputPath.Path -f gfm -t html5 @cssArg --toc --toc-depth=3 -s -o $outFile
  Write-Host ("HTML généré: {0}" -f $outFile) -ForegroundColor Green
}
finally {
  Pop-Location
}


