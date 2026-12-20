# Handoff: Build 4

Result: tasks 3.1 and 3.2 and ANALYSIS-021 are done. Awaiting independent verification. No box is ticked.

- 3.1: `scripts/build.ps1` has `$OpsxTable` (12 rows) and makes `opsx/commands/<name>.md`; `opsx/commands` is a generated folder. Hand-written: `opsx/.claude-plugin/plugin.json`, and the `opsx` entry in `.claude-plugin/marketplace.json`. Build tests: the 12 files with skill names, and a verify failure after a hand edit.
- 3.2: `docs/how-to.md` and `README.md` describe `claude plugin install opsx@crew`, `--plugin-dir`, and `$openspec-propose` / `$openspec` for Codex.
- ANALYSIS-021: `Test-InsideRepository` in `scripts/crew.ps1`. A `~` path or an absolute path outside the repository is not counted. Tests: a home-folder add alone (no warning); with a repository change (names only the repository path); an absolute path inside the repository counts. Two tests from the Analysis 2 notes added: telemetry restore (set and not set), one warning when no CLI is on PATH.
- Checks: Pester all 4 files, 111 passed and 2 failed in the first run. I fixed both new tests, and the Check file then ran 63 of 63. Build and `-Verify` pass (54 files).
- Identity (with `opsx`): `head=4f71ccc baseline=4f71ccc files=80 diff=3b56ae9b08fd untracked=21/3f411a7b7134`
- Not done: the other test files were not re-run after the test fix. They had passed before it, and I did not change them after.
