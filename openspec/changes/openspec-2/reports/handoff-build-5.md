# Handoff: Build 5 (fix round 2)

Written by the PM from the developer's hand-back, because the developer did not write this file.

- Findings: ANALYSIS-041 (document part), ANALYSIS-042, ANALYSIS-044. ANALYSIS-043 not changed, as assigned.
- ANALYSIS-041: `docs/openspec-upgrade.md` and `docs/how-to.md` agree with "Version comparison" and design decision 3: only changes to files in the repository count; a planned change in the home folder does not; a failed dry run gives the CLI's message; a planned delete of a workflow skill gives the profile warning. The build copied `how-to.md` to `codex/crew/docs/how-to.md`.
- ANALYSIS-042: `scripts/build.ps1` adds `disable-model-invocation: true` to the 12 `opsx` commands; the first Build test checks the line in each.
- ANALYSIS-044: the Build test for the generated mark also reads `opsx/`.
- New scenarios: each already had a Check test ("counts no dry-run change in the home folder"; "reports the version as unknown, with the CLI message"; "says the OpenSpec profile lacks the workflow").
- Changed paths: `scripts/build.ps1`, `tests/Build.Tests.ps1`, `docs/openspec-upgrade.md`, `docs/how-to.md`, `opsx/commands/*.md`, `codex/crew/docs/how-to.md`.
- Checks: `Invoke-Pester -Path tests` passed 113/113 in one run; `build.ps1` passed; `build.ps1 -Verify` passed. No `testResults.xml`; no background process.
- Identity after: `head=4f71ccc baseline=4f71ccc files=80 diff=5f4fcbb20796 untracked=21/9b2c42d4bde8`.
