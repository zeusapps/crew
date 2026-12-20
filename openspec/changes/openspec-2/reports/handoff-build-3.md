# Handoff build 3: fix round 1 (ANALYSIS-001 to ANALYSIS-004)

Result: all four fixes are done and await independent verification. Pester 106 passed, 0 failed. `build.ps1` and `build.ps1 -Verify` pass (42 generated files).

- ANALYSIS-001: `tests/Check.Tests.ps1` has a fake CLI that records its arguments and `OPENSPEC_TELEMETRY`, with a fixture path that has a space, and a case that exits 1. Mutation trials in a scratch copy outside the repository: no `--dry-run`, no exit-code check, no repository argument, and no telemetry setting each fail one test. The real code passes all 11 selected tests.
- ANALYSIS-002: `roles/qa.md` now says "mark it not performed, with the reason". Generated copies rebuilt. The words "not verified" remain only in `roles/pm.md` line 58 (gaps the PM reports at a gate). That is a different meaning, not a check state, and is unchanged.
- ANALYSIS-003: `Get-DryRun` in `scripts/crew.ps1` sets `OPENSPEC_TELEMETRY=0` for the call only and restores the old value.
- ANALYSIS-004: a failed dry run now gives the CLI's own message. A missing CLI gives no second warning. `failures` give their own warning. A planned delete of one of the six workflow skills gives the profile warning (`openspec config profile`, fix before `openspec update`).

Changed: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `roles/qa.md`, `plugin/agents/qa.md`, `codex/agents/crew-qa.toml`.
