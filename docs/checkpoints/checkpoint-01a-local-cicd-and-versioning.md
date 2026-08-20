# Checkpoint 01a — Local CI/CD and Versioning

## Scope
Adds local versioning and enforcement on top of the checkpoint-01 MVP. No 
change to triage categories, voices, or hard rules — this is tooling around 
the existing instructions, not new functionality.

## Decisions
- Semver applied to instructions/project-instructions.md:
  - MAJOR — change to a hard rule (draft-only, propose-only, no-fabrication)
  - MINOR — new functionality (new voice, category, logic) — matches a new
    checkpoint-NN
  - PATCH — fix/improvement/scope change — matches a checkpoint-NNa
- Version header embedded directly in instructions/project-instructions.md
  (line 1: `<!-- VERSION: X.Y.Z | LAST UPDATED: date -->`), plus an
  instruction rule so the Project can report its own version on request.
- VERSION file is the source of truth for what's in the repo.
- SYNC-LOG.md is the source of truth for what's actually been pushed live
  via the Claude Project's GitHub Sync button — deliberately separate from
  VERSION, since sync stays a manual step (see checkpoint background below).
- Git pre-commit hook (.githooks/pre-commit → scripts/validate.ps1) blocks
  a commit touching instructions/project-instructions.md unless: VERSION is
  also staged, CHANGELOG.md has a new entry, the version header matches
  VERSION, and both hard rules are still present in the file text.
- scripts/bump-version.ps1, scripts/log-sync.ps1, scripts/install-hooks.ps1
  added to automate the mechanical parts of the loop.

## Why local instead of remote CI/CD
- Confirmed no way to trigger the Claude Project's GitHub Sync programmatically
  — no API, no CLI command, no webhook (open Anthropic issue,
  anthropics/claude-ai-mcp#180, unresolved as of this checkpoint).
- Considered and rejected: browser automation (Playwright) against the Sync
  button — works mechanically but risks the account under Anthropic's Usage
  Policy on automated interaction with claude.ai, and doesn't remove the
  actual manual step that matters (verifying the change landed).
- Local enforcement (git hook) achieves the actual goal — never commit a
  drifted/unversioned instructions file — without needing remote automation.

## Updated daily loop
1. claude (edit instructions/project-instructions.md)
2. scripts/bump-version.ps1 -Type <major|minor|patch>
3. Fill in the CHANGELOG.md entry
4. git commit (pre-commit hook validates) → git push
5. Open Project on Desktop → Sync
6. scripts/log-sync.ps1

## Next checkpoint triggers
- Any change to what counts as a MAJOR change
- If Anthropic ships programmatic Project sync (revisit "local only" decision)
- If the pre-commit hook starts producing false positives/negatives