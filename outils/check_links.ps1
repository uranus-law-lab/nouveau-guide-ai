Param(
  [string]$Pattern = "sources/*.md"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location (Join-Path $root "..")
try {
  $npx = Get-Command npx -ErrorAction SilentlyContinue
  if (-not $npx) {
    Write-Host "npx introuvable. Installez Node.js: https://nodejs.org/" -ForegroundColor Red
    exit 1
  }

  $files = Get-ChildItem -Path $Pattern -File
  if (-not $files) {
    Write-Host "Aucun fichier ne correspond au motif: $Pattern" -ForegroundColor Yellow
    exit 0
  }

  foreach ($f in $files) {
    Write-Host ("Vérification des liens: {0}" -f $f.FullName) -ForegroundColor Cyan
    npx --yes markdown-link-check -q $f.FullName
  }
}
finally {
  Pop-Location
}


