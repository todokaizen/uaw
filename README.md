# UAW — Unambiguous Agentic Workflow

A file-authoritative operating contract for collaboration between humans and AI agents.

The agent reads written files. Conversation is secondary. If a conflict exists, written files win.

## What's here

- `templates/workflows/` — per-project template tree. Bootstrap copies this into a project's root, producing `<project>/workflows/uaw/` and `<project>/workflows/specs/`.
- `Unambiguous-Agentic-Workflow.docx` — canonical specification (release 1.0.0).
- `VERSION` — canonical SemVer release identifier (`1.0.0`).

## Project layout (after bootstrap)

```
<project>/
  CLAUDE.md                ← project-root entry: imports @workflows/uaw/CLAUDE.md
                              (plus any active workflow layers via @-imports)
  AGENTS.md                ← Codex entry: contains a managed UAW instruction block
  workflows/
    uaw/
      CLAUDE.md            ← UAW operating contract
      AGENTS.md            ← complete Codex operating contract
      resume.md            ← current state
      decisions.md         ← append-only decisions
      version.json         ← installed release and exact source revision
      README.md            ← per-project notes
      archive/             ← dated resume snapshots
    specs/                 ← spec files (shared across active workflow layers)
      spec-template.md
```

## Bootstrap

The `bootstrap.sh` script will:

1. Detect existing `workflows/` (idempotent — preserve existing state).
2. Recursively copy `templates/workflows/` into the project root.
3. Add `@workflows/uaw/CLAUDE.md` to project-root `CLAUDE.md`.
4. Insert or refresh a complete UAW managed block in project-root `AGENTS.md` while preserving user-authored content.
5. Write deterministic release provenance to `workflows/uaw/version.json`.
6. Print next steps.

Run it from the target project root with `bash /path/to/uaw/bootstrap.sh`.

## Core ideas

- **Authority order**: spec > decisions.md > resume.md > backlog tool > conversation
- **Phase classification**: Exploratory / Structural / Production / Durable Knowledge — each with its own spec and verification depth
- **Session protocol**: agent reads state files at start, updates them at end
- **Spec rule**: every non-exploratory task has a spec before execution begins

## Versioning

`VERSION` follows SemVer and the matching annotated Git tag uses `vX.Y.Z`.
The canonical document and templates correspond to release `1.0.0`. Bootstrap
writes the semantic version, exact source commit, and dirty state into the
installed `workflows/uaw/version.json`; projects should commit that file and
record adoption or upgrades in `workflows/uaw/decisions.md`. See
[`RELEASE_LINEAGE.md`](RELEASE_LINEAGE.md) for the historical `v3.x` labels.

## Known extensions

- [tf-devflow](https://github.com/todokaizen/tf-devflow) — multi-project governance, decision rubrics, three-check spec review, and solo-operator discipline layered on top of UAW. Adds `workflows/tf-devflow/` when activated.

## Known orchestrator bindings

A binding adapts UAW (and any extension) to a specific agent orchestrator:

- [tf-paperclip](https://github.com/todokaizen/tf-paperclip) — binding of tf-devflow on top of [Paperclip](https://github.com/paperclipai/paperclip). Adds `workflows/tf-paperclip/` when activated.

Other workflows can fork this foundation: replace `templates/workflows/uaw/` with a different operating contract while keeping the layered extension/binding pattern.

## 1.0.1 Lane companion patch

The generated AGENTS/CLAUDE operating contracts in `templates/workflows/uaw/`
are the normative 1.0.1 execution amendment to the retained 1.0.0 DOCX baseline.
They preserve user authority, delegate schema-2 artifact rules exclusively to
TF-Devflow, and use checkpoint resume and outcome continuation. The DOCX remains
the unchanged 1.0.0 historical specification; it is not a claim of 1.0.1 behavior.
Historical 3.x labels are not supported Lane compatibility declarations.
Existing TF projects must use the paired TF migration preview/apply, not run
UAW bootstrap over a live legacy installation. No installed manifest is relabeled.
