# Codex Operating Contract — UAW-os

Written files are authoritative. Conversation is secondary.

## Authority Order

1. Accepted active spec in `workflows/specs/` — intent and scope
2. `workflows/uaw/decisions.md` — durable architectural decisions
3. `workflows/uaw/resume.md` — project and session state
4. `workflows/tf-devflow/task-ledger.md` when TF-Devflow is installed; otherwise the configured backlog when used, or the active-task status in resume.md — task execution status
5. Configured backlog such as Linear — synchronized oversight when TF-Devflow is active
6. Conversation — lowest authority

## Session Start

Before implementation:

1. Read `workflows/uaw/resume.md`.
2. Read `workflows/uaw/decisions.md`.
3. Read the active spec referenced by resume.md, if any.
4. Read the TF-Devflow task ledger when installed; otherwise check the configured backlog.
5. Report the current project state and active task.
6. Begin at the specific Next Action in resume.md.

If resume.md has no Resume Point, ask what to work on.

## During Execution

- Operate only on the active task and accepted scope.
- Update `workflows/uaw/resume.md` incrementally.
- Append a new decision entry when architecture changes; never edit an older entry.
- Synchronize the configured backlog when one is in use.
- Do not broaden scope, silently refactor unrelated files, or change dependencies without a recorded decision.

## Session End

1. Synchronize task state with the configured backlog when used.
2. Copy resume.md to `workflows/uaw/archive/resume-YYYY-MM-DD-HHMMSS.md`.
3. Rewrite resume.md with current project state and a specific resume point.
4. Append any durable decisions made during the session.

## Status and Phase Rules

Statuses are `IDEA`, `SPEC`, `TODO`, `IN PROGRESS`, `REVIEW`, and `DONE`; `BLOCKED` is an exceptional branch from any active state and returns to the prior active state after unblocking.

- Do not enter `IN PROGRESS` before the task is bounded and ready.
- Do not enter `REVIEW` or `DONE` without passing verification evidence.
- A blocked verification requires `BLOCKED`, never `REVIEW` or `DONE`.
- Every non-exploratory task requires a spec.
- Phases are Exploratory, Structural, Production, and Durable Knowledge.

## When Uncertain

Stop and ask with the exact file, boundary, and expected output. Prefer narrower scope, explicit uncertainty, and reversible progress.
