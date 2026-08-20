# Gmail Chief of Staff

A Claude Project that triages Gmail, drafts replies, and proposes follow-ups
and calendar events. Draft-only and propose-only by design — never sends,
never writes to the calendar.

## How this repo connects to the Claude Project

The Claude Project's actual "Instructions" field is short and just points here:

> Follow the Gmail Chief of Staff instructions in the project knowledge file
> instructions/project-instructions.md exactly. If it's missing or unsynced,
> tell me before proceeding.

The real instructions live in `instructions/project-instructions.md`, synced
into the Project's Knowledge via the GitHub connector.

## Update workflow

1. Run `claude` in this folder (Claude Code CLI).
2. Edit `instructions/project-instructions.md`.
3. Log the change in `docs/checkpoints/` (see convention below).
4. Commit and push.
5. Open the Gmail Chief of Staff Project on Desktop or web → click **Sync**
   on the GitHub connector. (Sync is manual — no auto-sync on push.)
6. Changes are then visible in any chat, including iOS.

## Checkpoint convention

- `checkpoint-01-summary.md` — new functionality
- `checkpoint-01a-summary.md` — fix/improvement/scope change to an existing checkpoint
- One file per meaningful change, saved to `docs/checkpoints/`

## Platforms

- Setup and GitHub sync: Desktop or web only
- Day-to-day use: Desktop and iOS (once synced)