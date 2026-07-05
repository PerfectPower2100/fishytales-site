# Downloads all website images from the current Square Online CDN into the images folder.
# Run this BEFORE cancelling the Square Online subscription.
# Right-click this file > Run with PowerShell (run it from inside the fishytales-site folder).
$dir = Join-Path $PSScriptRoot "images"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$list = Import-Csv (Join-Path $PSScriptRoot "images-manifest.csv")
foreach ($row in $list) {
  $dest = Join-Path $dir $row.local_filename
  if (Test-Path $dest) { Write-Host "skip $($row.local_filename)"; continue }
  try { Invoke-WebRequest -Uri $row.source_url -OutFile $dest -UseBasicParsing; Write-Host "ok   $($row.local_filename)" }
  catch { Write-Host "FAIL $($row.local_filename)  $($row.source_url)" -ForegroundColor Red }
}
Write-Host "Done. Check for any FAIL lines above." -ForegroundColor Green