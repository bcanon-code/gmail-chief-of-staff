# CLAUDE.md — context for Claude Code CLI sessions in this repo

This repo is the source of truth for the "Gmail Chief of Staff" Claude Project
(a claude.ai chat Project, not a Cowork agent, not application code).

## What lives here
- instructions/project-instructions.md — the actual system prompt used by
  the Claude Project, pulled in via the GitHub connector's manual Sync.
- docs/checkpoints/ — one file per change, per Bryan's standing convention:
  checkpoint-01-summary.md for new functionality,
  checkpoint-01a-summary.md for a fix/improvement to an existing checkpoint.

## Rules when editing instructions/project-instructions.md
- Preserve the hard rules block (draft-only, propose-only calendar, no
  fabrication) — never remove or soften these without Bryan explicitly asking.
- Keep it copy/paste-ready plain text — this file is pasted/synced directly
  into a Claude Project, not rendered as a webpage.
- After any edit, write a checkpoint file summarizing what changed and why.

## What NOT to do
- Don't add automation, scoring systems, or scheduled tasks — this project is
  intentionally pull-when-asked, not autonomous.
- Don't invent new categories, voices, or logic not requested — confirm with
  Bryan first.