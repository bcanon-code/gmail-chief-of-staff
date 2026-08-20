# Checkpoint 01 — Gmail Chief of Staff MVP

## Scope
Initial MVP: single Claude Project, Gmail + Google Calendar connectors,
draft-only replies, propose-only calendar events. No automation, no scoring,
no scheduled tasks.

## Decisions
- Repo location: C:\repo\claude\30-hybrid\gmail-chief-of-staff (hybrid: chat
  Project managed via code repo + Claude Code CLI, not Cowork, not pure code).
- Project Instructions field kept short — points to
  instructions/project-instructions.md as source of truth, synced via GitHub
  connector.
- GitHub sync is manual (click Sync in the Project) — no webhook auto-sync
  available as of this checkpoint.
- 5 voices: loving husband, loving father, job-search candidate, coach,
  app-development consultant.
- 7 triage categories: urgent/time-sensitive, important, reply needed,
  follow-up needed, calendar candidate, useful FYI, ignore.
- No supporting knowledge files beyond project-instructions.md — deliberately
  minimal per MVP goal.

## Open items / not yet verified
- Google Calendar connector's full read/write capability confirmed via
  expert-tier sources, not fully verified in official docs at time of writing.
- iOS ability to trigger GitHub Sync not confirmed — assumed Desktop/web only.

## Next checkpoint triggers
- Any change to hard rules (draft-only, propose-only)
- Any new voice or category added
- Any move away from manual-sync workflow (e.g., if auto-sync ships)