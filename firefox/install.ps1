# Install Phil's Firefox setup on Windows.
#   .\install.ps1            -> copy user.js into every Firefox profile (backs up any existing user.js)
#   .\install.ps1 -Policies  -> also install policies.json (run PowerShell as Administrator)
#   .\install.ps1 -DryRun    -> show what would happen
# Close Firefox first. If scripts are blocked: powershell -ExecutionPolicy Bypass -File .\install.ps1
param([switch]$Policies, [switch]$DryRun)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
if (Get-Process firefox -ErrorAction SilentlyContinue) { Write-Host 'Firefox is running; close it first.'; if (-not $DryRun) { exit 1 } }
$root = Join-Path $env:APPDATA 'Mozilla\Firefox\Profiles'
$n = 0
if (Test-Path $root) {
  Get-ChildItem $root -Directory | ForEach-Object {
    $p = $_.FullName
    if (-not ((Test-Path "$p\prefs.js") -or (Test-Path "$p\times.json"))) { return }
    $dst = Join-Path $p 'user.js'
    if ((Test-Path $dst) -and ((Get-FileHash $dst).Hash -ne (Get-FileHash "$here\user.js").Hash)) {
      if ($DryRun) { Write-Host "[dry-run] backup $dst" } else { Copy-Item $dst "$dst.bak-$stamp" }
    }
    if ($DryRun) { Write-Host "[dry-run] user.js -> $p" } else { Copy-Item "$here\user.js" $dst -Force; Write-Host "user.js -> $p" }
    $n++
  }
}
if ($n -eq 0) { Write-Host 'No Firefox profiles found. Launch Firefox once, close it, then re-run.' }
if ($Policies) {
  $dist = Join-Path $env:ProgramFiles 'Mozilla Firefox\distribution'
  if ($DryRun) { Write-Host "[dry-run] policies.json -> $dist" } else {
    New-Item -ItemType Directory -Force $dist | Out-Null
    Copy-Item "$here\policies.json" (Join-Path $dist 'policies.json') -Force
    Write-Host "policies.json -> $dist (check about:policies after launch)"
  }
}
