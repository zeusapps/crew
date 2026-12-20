# Handoff: build 2 (tasks 2.1, 2.2, 2.3)

Result: done. Nothing is committed. No box is ticked.
Pester: 102 passed, 0 failed (54 Check tests, 15 new or rewritten). `build.ps1` built 42 files; `build.ps1 -Verify` says up to date.
2.1: `openspec-version.txt` is `2.4.1`.
2.2: `scripts/crew.ps1` has a table `$WorkflowSkills` (six names), the test parameter `-OpenSpecDryRun`, a `Get-DryRun` function that runs `openspec update --dry-run --json <repo>` at most once, and `Test-OpenSpecName` (skips `openspec` and `openspec-*`). New warnings: missing workflow skill per client folder (names `openspec config profile`), missing `skillsScope: project`, dry run with changes, dry run unreadable (version unknown). Skills with `generatedBy` keep the old comparison and cause no dry run.
2.3: updated `docs/openspec-upgrade.md`, `docs/how-to.md`, `roles/pm.md` (`retire_capabilities: true`), `roles/qa.md` ("not verified"). No `/opsx:` in roles, skills, templates or docs (roadmap aside).
`crew check .` on Crew: the only line is `error: .agents/profile.md: There is no profile...` (Crew has no profile; expected). No OpenSpec line, so no version, skill or scope warning.
Link test: a symbolic link was made on this machine; the test ran and passed (not skipped).
Tests use the fixture `-OpenSpecDryRun`; a fake `openspec` on PATH proves one CLI call. `testResults.xml` deleted.
Review identity: Summary: head=4f71ccc baseline=4f71ccc files=63 diff=ef49260155e2 untracked=8/777b6db352a9
Open: the old test "unknown version without generatedBy" now means "read through the dry run"; spec scenarios match this.
