# UAW Release Lineage

## Supported release line

UAW 1.0.0 is the first supported Semantic Versioning release of the
Unambiguous Agentic Workflow. It is the baseline for new installations and
for future compatibility decisions.

## Historical labels

The repository retains the annotated `v3.1.0` tag and the untagged `3.2.0`
release-preparation commits as historical records. Those `v3.x` identifiers
were internal labels, not documented compatibility commitments, and do not
define the supported UAW release line.

No historical tag, commit, or installed `workflows/uaw/version.json` manifest
is rewritten. Existing manifests remain useful because each records the exact
source commit in addition to its historical semantic label.

## Document identity

The canonical specification is named `Unambiguous-Agentic-Workflow.docx`.
The former `-v3` filename was retired with the unsupported internal release
labels so the document name does not imply a SemVer major version.

## 1.0.1 Lane companion patch

The generated AGENTS/CLAUDE operating contracts in `templates/workflows/uaw/`
are the normative 1.0.1 execution amendment to the retained 1.0.0 DOCX baseline.
They preserve user authority, delegate schema-2 artifact rules exclusively to
TF-Devflow, and use checkpoint resume and outcome continuation. The DOCX remains
the unchanged 1.0.0 historical specification; it is not a claim of 1.0.1 behavior.
Historical 3.x labels are not supported Lane compatibility declarations.
Existing TF projects must use the paired TF migration preview/apply, not run
UAW bootstrap over a live legacy installation. No installed manifest is relabeled.
