# UAW — Unambiguous Agentic Workflow

A file-authoritative operating contract for collaboration between humans and AI agents.

The agent reads written files. Conversation is secondary. If a conflict exists, written files win.

## What's here

- `templates/workflows/` — per-project template tree. Bootstrap copies this into a project's root, producing `<project>/workflows/uaw/` and `<project>/workflows/specs/`.
- `Unambiguous-Agentic-Workflow-v3.docx` — canonical specification (v3).

## Project layout (after bootstrap)

```
<project>/
  CLAUDE.md                ← project-root entry: imports @workflows/uaw/CLAUDE.md
                              (plus any active workflow layers via @-imports)
  AGENTS.md                ← Codex entry: imports @workflows/uaw/AGENTS.md
  workflows/
    uaw/
      CLAUDE.md            ← UAW operating contract
      AGENTS.md            ← @CLAUDE.md
      resume.md            ← current state
      decisions.md         ← append-only decisions
      README.md            ← per-project notes
      archive/             ← dated resume snapshots
    specs/                 ← spec files (shared across active workflow layers)
      spec-template.md
```

## Bootstrap (forthcoming)

A `bootstrap.sh` script will:

1. Detect existing `workflows/` (idempotent — preserve existing state).
2. Recursively copy `templates/workflows/` into the project root.
3. Add `@workflows/uaw/CLAUDE.md` to project-root `CLAUDE.md` (creating the file if absent, merging via marker block if present).
4. Same for `AGENTS.md`.
5. Print next steps.

Until the script exists, manual setup is `cp -R templates/workflows /path/to/project/` plus the project-root CLAUDE.md/AGENTS.md import lines.

## Core ideas

- **Authority order**: spec > decisions.md > resume.md > backlog tool > conversation
- **Phase classification**: Exploratory / Structural / Production / Durable Knowledge — each with its own spec and verification depth
- **Session protocol**: agent reads state files at start, updates them at end
- **Spec rule**: every non-exploratory task has a spec before execution begins

## Versioning

`templates/workflows/` is the v3 template set. The `.docx` is a v3 snapshot. Major template revisions become v4, v5 in-tree.

## Known extensions

- [tf-devflow](https://github.com/todokaizen/tf-devflow) — multi-project governance, decision rubrics, three-check spec review, and solo-operator discipline layered on top of UAW. Adds `workflows/tf-devflow/` when activated.

## Known orchestrator bindings

A binding adapts UAW (and any extension) to a specific agent orchestrator:

- [tf-paperclip](https://github.com/todokaizen/tf-paperclip) — binding of tf-devflow on top of [Paperclip](https://github.com/paperclipai/paperclip). Adds `workflows/tf-paperclip/` when activated.

Other workflows can fork this foundation: replace `templates/workflows/uaw/` with a different operating contract while keeping the layered extension/binding pattern.
