#!/usr/bin/env python3
"""Write deterministic workflow release provenance for an installed project."""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import re
import subprocess
from typing import Any


SEMVER = re.compile(r"^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(?:-[0-9A-Za-z.-]+)?(?:\+[0-9A-Za-z.-]+)?$")


def git_output(source_dir: Path, *args: str) -> str | None:
    try:
        result = subprocess.run(
            ["git", "-C", str(source_dir), *args],
            check=True,
            capture_output=True,
            text=True,
        )
    except (FileNotFoundError, subprocess.CalledProcessError):
        return None
    return result.stdout.strip()


def build_manifest(
    workflow: str,
    version_file: Path,
    source_dir: Path,
    record_schema_version: int | None,
) -> dict[str, Any]:
    version = version_file.read_text(encoding="utf-8").strip()
    if not SEMVER.fullmatch(version):
        raise ValueError(f"VERSION must contain SemVer; found {version!r}")

    commit = git_output(source_dir, "rev-parse", "HEAD")
    status = git_output(source_dir, "status", "--porcelain", "--untracked-files=normal")
    manifest: dict[str, Any] = {
        "manifest_schema_version": 1,
        "workflow": workflow,
        "version": version,
        "source_commit": commit,
        "source_dirty": bool(status) if status is not None else None,
    }
    if record_schema_version is not None:
        manifest["record_schema_version"] = record_schema_version
    return manifest


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--file", required=True, type=Path)
    parser.add_argument("--workflow", required=True)
    parser.add_argument("--version-file", required=True, type=Path)
    parser.add_argument("--source-dir", required=True, type=Path)
    parser.add_argument("--record-schema-version", type=int)
    args = parser.parse_args()

    manifest = build_manifest(
        args.workflow,
        args.version_file,
        args.source_dir,
        args.record_schema_version,
    )
    rendered = json.dumps(manifest, indent=2) + "\n"
    args.file.parent.mkdir(parents=True, exist_ok=True)
    if not args.file.exists() or args.file.read_text(encoding="utf-8") != rendered:
        args.file.write_text(rendered, encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
