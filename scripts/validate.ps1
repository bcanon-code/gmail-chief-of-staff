# scripts/validate.ps1
# Pre-commit validation for instructions/project-instructions.md.
# Invoked by .githooks/pre-commit. See
# docs/checkpoints/checkpoint-01a-local-cicd-and-versioning.md for the rules.

$ErrorActionPreference = 'Stop'

$repoRoot = (git rev-parse --show-toplevel).Trim()
Set-Location $repoRoot

$stagedFiles = git diff --cached --name-only

if ($stagedFiles -notcontains 'instructions/project-instructions.md') {
    exit 0
}

$failures = @()

if ($stagedFiles -notcontains 'VERSION') {
    $failures += "instructions/project-instructions.md is staged but VERSION is not."
}

if ($stagedFiles -notcontains 'CHANGELOG.md') {
    $failures += "instructions/project-instructions.md is staged but CHANGELOG.md has no new entry staged."
}

$stagedInstructions = (git show ':instructions/project-instructions.md') -join "`n"
$stagedVersion = $null
if ($stagedFiles -contains 'VERSION') {
    $stagedVersion = (git show ':VERSION').Trim()
}

$headerMatch = [regex]::Match($stagedInstructions, '<!--\s*VERSION:\s*([0-9]+\.[0-9]+\.[0-9]+)\s*\|')
if (-not $headerMatch.Success) {
    $failures += "instructions/project-instructions.md is missing a '<!-- VERSION: X.Y.Z | ... -->' header on line 1."
}
elseif ($stagedVersion -and $headerMatch.Groups[1].Value -ne $stagedVersion) {
    $failures += "Version header ($($headerMatch.Groups[1].Value)) does not match staged VERSION file ($stagedVersion)."
}

if ($stagedInstructions -notmatch [regex]::Escape('Never send an email. Draft only, every time, no exceptions')) {
    $failures += "Hard rule missing or altered: 'Never send an email. Draft only...'"
}

if ($stagedInstructions -notmatch [regex]::Escape('Never create, edit, or delete a calendar event unless I explicitly say to do it.')) {
    $failures += "Hard rule missing or altered: 'Never create, edit, or delete a calendar event...'"
}

if ($failures.Count -gt 0) {
    Write-Host 'Pre-commit validation failed:' -ForegroundColor Red
    foreach ($f in $failures) { Write-Host " - $f" -ForegroundColor Red }
    exit 1
}

Write-Host 'Pre-commit validation passed.' -ForegroundColor Green
exit 0
