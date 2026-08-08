#!/usr/bin/env bash
# uaw/bootstrap.sh — install UAW into the current project.
#
# Usage: cd /path/to/project && bash /path/to/uaw/bootstrap.sh
#
# Idempotent: re-running preserves existing workflows/uaw/ state files while
# refreshing generated contracts and managed root instruction blocks.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES_DIR="${SCRIPT_DIR}/templates/workflows"
PROJECT_ROOT="$(pwd)"
MANAGED_BLOCK_TOOL="${SCRIPT_DIR}/scripts/update-managed-block.py"
VERSION_MANIFEST_TOOL="${SCRIPT_DIR}/scripts/write-version-manifest.py"
VERSION_FILE="${SCRIPT_DIR}/VERSION"

if ! command -v rsync >/dev/null 2>&1; then
    echo "Error: rsync is required" >&2
    exit 1
fi

if [[ ! -d "${TEMPLATES_DIR}" ]]; then
    echo "Error: templates not found at ${TEMPLATES_DIR}" >&2
    exit 1
fi

if [[ ! -f "${MANAGED_BLOCK_TOOL}" ]]; then
    echo "Error: managed-block tool not found at ${MANAGED_BLOCK_TOOL}" >&2
    exit 1
fi

if [[ ! -f "${VERSION_MANIFEST_TOOL}" || ! -f "${VERSION_FILE}" ]]; then
    echo "Error: version metadata tooling is incomplete" >&2
    exit 1
fi

echo "Installing UAW into ${PROJECT_ROOT}"

# Refresh generated contracts while preserving project-owned state.
rsync -a \
    --exclude "uaw/resume.md" \
    --exclude "uaw/decisions.md" \
    --exclude "uaw/archive/" \
    "${TEMPLATES_DIR}/" "${PROJECT_ROOT}/workflows/"

install_if_missing() {
    local src="$1"
    local dest="$2"

    if [[ ! -f "${dest}" ]]; then
        mkdir -p "$(dirname "${dest}")"
        cp "${src}" "${dest}"
        echo "  created ${dest#"${PROJECT_ROOT}"/}"
    else
        echo "  preserved existing ${dest#"${PROJECT_ROOT}"/}"
    fi
}

install_if_missing \
    "${TEMPLATES_DIR}/uaw/resume.md" \
    "${PROJECT_ROOT}/workflows/uaw/resume.md"
install_if_missing \
    "${TEMPLATES_DIR}/uaw/decisions.md" \
    "${PROJECT_ROOT}/workflows/uaw/decisions.md"
mkdir -p "${PROJECT_ROOT}/workflows/uaw/archive"
touch "${PROJECT_ROOT}/workflows/uaw/archive/.gitkeep"
python3 "${VERSION_MANIFEST_TOOL}" \
    --file "${PROJECT_ROOT}/workflows/uaw/version.json" \
    --workflow "uaw" \
    --version-file "${VERSION_FILE}" \
    --source-dir "${SCRIPT_DIR}"
echo "  refreshed workflows/uaw/version.json"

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
python3 "${MANAGED_BLOCK_TOOL}" \
    --file "${PROJECT_ROOT}/AGENTS.md" \
    --name "UAW" \
    --content "${PROJECT_ROOT}/workflows/uaw/AGENTS.md" \
    --legacy-line "@workflows/uaw/AGENTS.md"
echo "  refreshed UAW managed block in AGENTS.md"

echo ""
echo "UAW installed."
echo ""
echo "Next steps:"
echo "  1. Edit workflows/uaw/resume.md — fill in project name, phase, objective"
echo "  2. Start a session:  claude   (or: codex)"
echo ""
echo "To extend with TF-Devflow governance discipline:"
echo "  bash ${SCRIPT_DIR%/uaw}/tf-devflow/bootstrap.sh"
