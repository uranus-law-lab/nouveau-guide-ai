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

  # Lint tous les .md (ignore .gitignore)
  npx --yes markdownlint-cli2 "**/*.md"
}
finally {
  Pop-Location
}


