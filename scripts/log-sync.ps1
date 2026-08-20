# scripts/log-sync.ps1
# Appends an entry to SYNC-LOG.md for the current VERSION.
# Run immediately after clicking Sync on the GitHub connector in the Project.
# Usage: scripts/log-sync.ps1 [-Notes "optional note"]

param(
    [string]$Notes = 'Synced live via GitHub connector Sync button.'
)

$ErrorActionPreference = 'Stop'

$repoRoot = (git rev-parse --show-toplevel).Trim()
Set-Location $repoRoot

$version = (Get-Content 'VERSION' -Raw).Trim()
$today = Get-Date -Format 'yyyy-MM-dd'

$entry = "`n## v$version - $today`n$Notes`n"
Add-Content -Path 'SYNC-LOG.md' -Value $entry

Write-Host "Logged sync of v$version on $today to SYNC-LOG.md" -ForegroundColor Green
