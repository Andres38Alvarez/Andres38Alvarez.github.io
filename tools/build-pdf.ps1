# Builds Andres_Alvarez_Portfolio.pdf from index.html with headless Microsoft Edge.
# The print styles in index.html (@media print) define the A4 layout; links stay clickable.
# Usage (from the repository root):  powershell -File tools\build-pdf.ps1
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$edge = @(
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $edge) { throw "Microsoft Edge not found." }

$src = "file:///" + ((Join-Path $root "index.html") -replace "\\", "/")
$out = Join-Path $root "Andres_Alvarez_Portfolio.pdf"
$profileDir = Join-Path $env:TEMP "portfolio-pdf-edge"

& $edge --headless=new --disable-gpu --no-first-run --user-data-dir="$profileDir" `
  --no-pdf-header-footer --virtual-time-budget=8000 `
  --print-to-pdf="$out" "$src" | Out-Null

if (-not (Test-Path $out)) { throw "PDF was not created." }
"{0} ({1:N0} KB)" -f $out, ((Get-Item $out).Length / 1KB)
