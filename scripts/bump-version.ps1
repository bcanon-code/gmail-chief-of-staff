# scripts/bump-version.ps1
# Bumps VERSION and the version header in instructions/project-instructions.md.
# Usage: scripts/bump-version.ps1 -Type <major|minor|patch>

param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('major', 'minor', 'patch')]
    [string]$Type
)

$ErrorActionPreference = 'Stop'

$repoRoot = (git rev-parse --show-toplevel).Trim()
Set-Location $repoRoot

$versionFile = 'VERSION'
$instructionsFile = 'instructions/project-instructions.md'

$current = (Get-Content $versionFile -Raw).Trim()
if ($current -notmatch '^(\d+)\.(\d+)\.(\d+)$') {
    throw "VERSION file does not contain a valid semver string: '$current'"
}
$major = [int]$Matches[1]
$minor = [int]$Matches[2]
$patch = [int]$Matches[3]

switch ($Type) {
    'major' { $major++; $minor = 0; $patch = 0 }
    'minor' { $minor++; $patch = 0 }
    'patch' { $patch++ }
}

$newVersion = "$major.$minor.$patch"
$today = Get-Date -Format 'yyyy-MM-dd'

Set-Content -Path $versionFile -Value $newVersion

$lines = Get-Content $instructionsFile
$newHeader = "<!-- VERSION: $newVersion | LAST UPDATED: $today -->"
if ($lines[0] -match '^<!--\s*VERSION:') {
    $lines[0] = $newHeader
}
else {
    $lines = , $newHeader + $lines
}
Set-Content -Path $instructionsFile -Value $lines

Write-Host "Bumped $Type: $current -> $newVersion (header updated to $today)" -ForegroundColor Green
Write-Host "Reminder: add a CHANGELOG.md entry for $newVersion before committing." -ForegroundColor Yellow
