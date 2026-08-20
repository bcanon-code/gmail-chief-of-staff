# scripts/install-hooks.ps1
# Points git at the repo's tracked hooks directory (.githooks) instead of
# the default untracked .git/hooks, so the pre-commit validation is active
# for anyone who clones the repo and runs this once.

$ErrorActionPreference = 'Stop'

$repoRoot = (git rev-parse --show-toplevel).Trim()
Set-Location $repoRoot

git config core.hooksPath .githooks

Write-Host 'core.hooksPath set to .githooks' -ForegroundColor Green
