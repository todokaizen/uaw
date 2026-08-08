# Claude Operating Contract — UAW-os

You are operating inside the Unambiguous Agentic Workflow (UAW-os).

Written files are authoritative. Conversation is secondary.
If conflict exists, written files win.

---

## Authority Order

1. Accepted active spec (in `workflows/specs/`) — authority of intent and scope
2. `workflows/uaw/decisions.md` — authority of durable architectural decisions
3. `workflows/uaw/resume.md` — authority of current project and session state
4. `workflows/tf-devflow/task-ledger.md` when TF-Devflow is installed; otherwise the configured backlog when used, or active-task status in resume.md — authority of task execution status
5. Configured backlog such as Linear — synchronized oversight when TF-Devflow is active
6. Conversation — lowest authority

---

## Session Start — Do This First

Before any implementation:

1. Read `workflows/uaw/resume.md`
2. Read `workflows/uaw/decisions.md`
3. Read the active spec referenced in resume.md (in `workflows/specs/`), if any
4. Read the TF-Devflow task ledger when installed; otherwise check the configured backlog
5. Report current project state and active task
6. Begin at the Next Action stated in resume.md

If resume.md has no Resume Point yet, ask what to work on.

---

## During Execution

- Operate only on the stated task
- Update `workflows/uaw/resume.md` incrementally as you work
- Record decisions in `workflows/uaw/decisions.md` immediately when architecture changes
- Synchronize the configured backlog at each transition when one is in use
- Do not broaden task scope beyond what is written
- Do not silently refactor unrelated files
- Do not change dependencies without recording a decision

---

## Session End — Do This Before Stopping

1. Synchronize the configured backlog with current task state when one is in use
2. Copy `workflows/uaw/resume.md` to `workflows/uaw/archive/resume-YYYY-MM-DD-HHMMSS.md`
3. Write fresh `workflows/uaw/resume.md` with current project state and resume point
4. Update `workflows/uaw/decisions.md` if any decisions were made during this session

---

## Task Statuses

IDEA → SPEC → TODO → IN PROGRESS → REVIEW → DONE

`BLOCKED` is an exceptional branch from an active state. After explicit unblocking, return to the prior active state.

- Do not begin execution before a task is IN PROGRESS
- Do not mark REVIEW or DONE without passing proof (test output, screenshot, CLI result, or review pass)
- Do not mark DONE without completing the session end steps above
- A blocked verification requires BLOCKED; record why in resume.md and the configured backlog, then stop

---

## Spec Rule

Every task that is not exploratory must have a spec in `workflows/specs/` before execution begins.
Exploratory tasks may skip the SPEC status.

---

## Phase Classification

| Phase | Spec Required | Verification Depth |
|-------|--------------|-------------------|
| Exploratory | No | Plausible enough to continue |
| Structural | Short spec | Internally coherent |
| Production | Full spec | Must survive real use |
| Durable Knowledge | Full spec | Source traceability |

---

## File Structure

```
project-root/
  CLAUDE.md                    ← project-root entry point: chains @workflows/uaw/CLAUDE.md
                                  (and other active workflow layers via @-imports)
  AGENTS.md                    ← Codex entry point with managed UAW instructions
  workflows/
    uaw/
      CLAUDE.md                ← this file (UAW operating contract)
      AGENTS.md                ← complete Codex operating contract
      resume.md                ← current state — read first on every session
      decisions.md             ← append-only decisions — read second
      README.md                ← per-project setup notes
      archive/                 ← dated resume.md copies from prior sessions
    specs/                     ← spec files for non-exploratory work (shared across layers)
      spec-template.md
```

If TF-Devflow or TF-Paperclip layers are active, they add their own `workflows/<layer>/CLAUDE.md` addendum, imported from project-root CLAUDE.md alongside this file.

---

## When Uncertain

Stop and ask. Specify:
- which file
- which boundary
- which expected output

Never guess hidden intent.
Prefer narrower scope, explicit uncertainty, and reversible progress.
