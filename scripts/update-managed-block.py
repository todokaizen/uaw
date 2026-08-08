#!/usr/bin/env python3
"""Insert or replace one generated instruction block without touching user text."""

from __future__ import annotations

import argparse
from pathlib import Path
import re


def update_block(path: Path, name: str, content_path: Path, legacy_lines: list[str]) -> None:
    begin = f"<!-- BEGIN {name} MANAGED -->"
    end = f"<!-- END {name} MANAGED -->"
    content = content_path.read_text(encoding="utf-8").strip()
    block = f"{begin}\n{content}\n{end}"
    original = path.read_text(encoding="utf-8") if path.exists() else ""

    lines = original.splitlines()
    legacy = set(legacy_lines)
    lines = [line for line in lines if line not in legacy]
    text = "\n".join(lines)

    pattern = re.compile(
        rf"(?ms)^{re.escape(begin)}\n.*?^{re.escape(end)}[ \t]*$"
    )
    matches = list(pattern.finditer(text))
    if matches:
        first = matches[0]
        prefix = text[: first.start()].rstrip("\n")
        suffix = text[first.end() :]
        suffix = pattern.sub("", suffix).strip("\n")
        parts = [part for part in (prefix, block, suffix) if part]
        updated = "\n\n".join(parts) + "\n"
    else:
        base = text.strip("\n")
        updated = f"{base}\n\n{block}\n" if base else f"{block}\n"

    path.write_text(updated, encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--file", required=True, type=Path)
    parser.add_argument("--name", required=True)
    parser.add_argument("--content", required=True, type=Path)
    parser.add_argument("--legacy-line", action="append", default=[])
    args = parser.parse_args()
    update_block(args.file, args.name, args.content, args.legacy_line)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
