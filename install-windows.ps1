$target = Join-Path $HOME ".codex\\pets"
New-Item -ItemType Directory -Force -Path $target | Out-Null

$sourceYiEr = Join-Path $PSScriptRoot "yi-er"
$sourceBuBu = Join-Path $PSScriptRoot "bubu"

if (Test-Path $sourceYiEr) {
  Copy-Item -Recurse -Force -Path $sourceYiEr -Destination $target
}

if (Test-Path $sourceBuBu) {
  Copy-Item -Recurse -Force -Path $sourceBuBu -Destination $target
}

Write-Host "Installed pets to $target"
Write-Host "Restart Codex if the new pets do not appear immediately."
