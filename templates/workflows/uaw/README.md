# UAW — per-project state

This directory holds UAW state for this project. The agent reads these files at session start and updates them at session end. Don't let agent runs edit this README — it's a fixed reference.

## Files

- `CLAUDE.md` — operating contract the agent follows. Imported from project-root CLAUDE.md via `@workflows/uaw/CLAUDE.md`.
- `AGENTS.md` — complete Codex operating contract copied into a managed root block.
- `resume.md` — current project state and resume point. **The one file to read on return.**
- `decisions.md` — append-only architectural decisions. Never edit past entries.
- `version.json` — generated UAW release, exact source commit, and dirty state.
- `archive/` — dated resume.md snapshots from prior sessions.

Specs live one level up at `workflows/specs/`, shared across workflow layers.

## First Run

1. Open `resume.md` and fill in the Project State section (project name, phase, objective).
2. Delete the placeholder text in each field.
3. The agent will maintain `resume.md` and `decisions.md` from this point forward.

## Linear Setup (optional backlog/oversight integration)

Configure your Linear project with these statuses in order:

1. IDEA
2. SPEC
3. TODO
4. IN PROGRESS
5. BLOCKED
6. REVIEW
7. DONE

## Agent Read Order

On every session start, the agent reads:

1. `workflows/uaw/resume.md`
2. `workflows/uaw/decisions.md`
3. Active spec at `workflows/specs/{name}.md` (if referenced in resume)
4. TF-Devflow task ledger when installed; otherwise the configured backlog

## Session End

On every session end, the agent:

1. Synchronizes the configured backlog when one is in use
2. Copies `workflows/uaw/resume.md` to `workflows/uaw/archive/resume-YYYY-MM-DD-HHMMSS.md`
3. Writes fresh `workflows/uaw/resume.md` with current state
4. Updates `workflows/uaw/decisions.md` if any decisions were made

With TF schema 2, use only TF Lane artifact gates. Update resume at meaningful
checkpoints and archive at material handoffs/transitions/decisions. New explicit
user directions can amend earlier scope; record attribution. The active generated
contracts contain the 1.0.1 amendment to UAW's historical phase guidance.
