from __future__ import annotations

import json
from pathlib import Path
import subprocess
import tempfile
import unittest


REPO_ROOT = Path(__file__).resolve().parents[1]
BOOTSTRAP = REPO_ROOT / "bootstrap.sh"


class BootstrapTests(unittest.TestCase):
    def test_rerun_refreshes_contract_and_preserves_project_state(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            project = Path(directory)
            (project / "AGENTS.md").write_text("# Project rules\n\nKeep this.\n", encoding="utf-8")

            subprocess.run(["bash", str(BOOTSTRAP)], cwd=project, check=True, capture_output=True, text=True)
            resume = project / "workflows/uaw/resume.md"
            decisions = project / "workflows/uaw/decisions.md"
            resume.write_text("project-owned resume\n", encoding="utf-8")
            decisions.write_text("project-owned decisions\n", encoding="utf-8")
            archive = project / "workflows/uaw/archive/resume-20260807-120000.md"
            archive.write_text("snapshot\n", encoding="utf-8")

            subprocess.run(["bash", str(BOOTSTRAP)], cwd=project, check=True, capture_output=True, text=True)

            agents = (project / "AGENTS.md").read_text(encoding="utf-8")
            version = json.loads((project / "workflows/uaw/version.json").read_text(encoding="utf-8"))
            self.assertEqual(agents.count("<!-- BEGIN UAW MANAGED -->"), 1)
            self.assertEqual(agents.count("<!-- END UAW MANAGED -->"), 1)
            self.assertIn("Keep this.", agents)
            self.assertNotIn("@workflows/uaw/AGENTS.md", agents)
            self.assertEqual(resume.read_text(encoding="utf-8"), "project-owned resume\n")
            self.assertEqual(decisions.read_text(encoding="utf-8"), "project-owned decisions\n")
            self.assertEqual(archive.read_text(encoding="utf-8"), "snapshot\n")
            self.assertEqual(version["manifest_schema_version"], 1)
            self.assertEqual(version["workflow"], "uaw")
            self.assertEqual(version["version"], "3.2.0")
            self.assertRegex(version["source_commit"], r"^[0-9a-f]{40}$")
            self.assertIsInstance(version["source_dirty"], bool)


if __name__ == "__main__":
    unittest.main()
