#!/usr/bin/env bash
# uaw/bootstrap.sh — install UAW into the current project.
#
# Usage: cd /path/to/project && bash /path/to/uaw/bootstrap.sh
#
# Idempotent: re-running preserves existing workflows/uaw/ state files
# (resume.md, decisions.md, archive snapshots) and only adds @-imports
# to project-root CLAUDE.md / AGENTS.md if not already present.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES_DIR="${SCRIPT_DIR}/templates/workflows"
PROJECT_ROOT="$(pwd)"

if ! command -v rsync >/dev/null 2>&1; then
    echo "Error: rsync is required" >&2
    exit 1
fi

if [[ ! -d "${TEMPLATES_DIR}" ]]; then
    echo "Error: templates not found at ${TEMPLATES_DIR}" >&2
    exit 1
fi

echo "Installing UAW into ${PROJECT_ROOT}"

# --ignore-existing preserves resume.md, decisions.md, and any archive
# snapshots from a prior install. New files (CLAUDE.md, README.md,
# spec-template.md, AGENTS.md) are added; existing state is untouched.
rsync -a --ignore-existing "${TEMPLATES_DIR}/" "${PROJECT_ROOT}/workflows/"

add_import() {
    local root_file="$1"
    local import_line="$2"

    if [[ ! -f "${root_file}" ]]; then
        printf '%s\n' "${import_line}" > "${root_file}"
        echo "  created ${root_file##*/} with UAW import"
    elif grep -qF "${import_line}" "${root_file}"; then
        echo "  ${root_file##*/} already imports UAW — leaving alone"
    else
        local tmp
        tmp="$(mktemp)"
        printf '%s\n\n' "${import_line}" > "${tmp}"
        cat "${root_file}" >> "${tmp}"
        mv "${tmp}" "${root_file}"
        echo "  prepended UAW import to existing ${root_file##*/}"
    fi
}

add_import "${PROJECT_ROOT}/CLAUDE.md" "@workflows/uaw/CLAUDE.md"
add_import "${PROJECT_ROOT}/AGENTS.md" "@workflows/uaw/AGENTS.md"

echo ""
echo "UAW installed."
echo ""
echo "Next steps:"
echo "  1. Edit workflows/uaw/resume.md — fill in project name, phase, objective"
echo "  2. Start a session:  claude   (or: codex)"
echo ""
echo "To extend with TF-Devflow governance discipline:"
echo "  bash ${SCRIPT_DIR%/uaw}/tf-devflow/bootstrap.sh"
