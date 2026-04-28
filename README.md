# UAW — Unambiguous Agentic Workflow

A file-authoritative operating contract for collaboration between humans and AI agents.

The agent reads written files. Conversation is secondary. If a conflict exists, written files win.

## What's here

- `templates/` — per-project template set. Copy into a project root as `uaw/` to onboard a new project.
- `Unambiguous-Agentic-Workflow-v3.docx` — canonical specification (v3).

## Setup

To initialize a new project under UAW:

```
cp -R templates/ your-project/uaw/
```

Your project will have:

```
your-project/
  uaw/
    CLAUDE.md          ← agent operating contract — read first on every session
    resume.md          ← current state — the one file to read on return
    decisions.md       ← append-only architectural decisions
    specs/             ← spec files for non-exploratory work
      spec-template.md ← copy and rename per spec
    archive/           ← dated resume.md copies from prior sessions
    README.md          ← per-project setup guide
```

See `templates/README.md` for the full setup procedure (Linear status configuration, first-run instructions, agent read order, session end protocol).

## Core ideas

- **Authority order**: spec > decisions.md > resume.md > backlog tool > conversation
- **Phase classification**: Exploratory / Structural / Production / Durable Knowledge — each with its own spec and verification depth
- **Session protocol**: agent reads state files at start, updates them at end
- **Spec rule**: every non-exploratory task has a spec before execution begins

## Versioning

`templates/` is the v3 template set. The `.docx` is a v3 snapshot. Major template revisions become v4, v5 in-tree (with the prior version archived under `templates-vN/` if needed).

## Known extensions

- [tf-devflow](https://github.com/todokaizen/tf-devflow) — multi-project governance, decision rubrics, three-check spec review, and solo-operator discipline layered on top of UAW.

## Known orchestrator bindings

A binding adapts UAW (and any extension) to a specific agent orchestrator (the system that schedules agent runs, manages approvals, etc.):

- [tf-paperclip](https://github.com/todokaizen/tf-paperclip) — binding of tf-devflow on top of [Paperclip](https://github.com/paperclipai/paperclip).

Other workflows can fork this foundation: replace `templates/` with a different operating contract while keeping the layered extension/binding pattern.
