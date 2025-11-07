Param(
  [string]$SourcesDir = "../sources",
  [string]$OutputDir = "../dist",
  [string]$OutputFile = "Manuscrit.md"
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
  $sourcesPath = Resolve-Path $SourcesDir
  $outputPath = Resolve-Path $OutputDir -ErrorAction SilentlyContinue
  if (-not $outputPath) { Ensure-Directory $OutputDir; $outputPath = Resolve-Path $OutputDir }

  # Récupère les .md commençant par un index numérique (00-, 01-, 02-, etc.)
  $files = Get-ChildItem $sourcesPath -File -Filter "*.md" |
    Where-Object { $_.BaseName -match '^[0-9]{2}-' } |
    Sort-Object Name

  if (-not $files -or $files.Count -eq 0) {
    Write-Host "Aucun fichier correspondant (xx-*.md) dans $sourcesPath" -ForegroundColor Yellow
    exit 1
  }

  $outFile = Join-Path $outputPath $OutputFile
  "# Manuscrit (concaténé)" | Set-Content -Encoding UTF8 $outFile
  "" | Add-Content -Encoding UTF8 $outFile

  foreach ($f in $files) {
    Write-Host ("Ajout: {0}" -f $f.Name)
    "\n\n---\n\n" | Add-Content -Encoding UTF8 $outFile
    Get-Content -Path $f.FullName -Raw | Add-Content -Encoding UTF8 $outFile
  }

  Write-Host ("Fichier généré: {0}" -f $outFile) -ForegroundColor Green
}
finally {
  Pop-Location
}


