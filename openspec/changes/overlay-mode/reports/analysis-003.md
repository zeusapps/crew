# Analysis report: overlay-mode / Analysis 3 (verification of fix round 2)

## Review target

- Reviewer / role: Analysis 3 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-21 UTC
- Change root / assignment: `openspec/changes/overlay-mode`, Analysis 3, verification of fix round 2 (Build 5)
- Task and requirement references: tasks 1.1, 2.1, 3.1; [design](../design.md), [specs](../specs/)
- Scope and relevant neighboring paths: [analysis-002.md](analysis-002.md); Build 5's handoff in the [ledger](ledger.md) History; `Get-OpenSpecVersionResult`, `Get-OverlayAdvice` and their callers in `scripts/crew.ps1`; the ledger pointer in `roles/workflow.md` and its generated copies; the leftover-folder test in `tests/Overlay.Tests.ps1`; the new version-check test in `tests/Check.Tests.ps1`.
- Baseline commit: `f5ae8cd`
- Implementation identity (before): `Summary: head=456ee1d baseline=f5ae8cd files=25 diff=4d3b1052acca untracked=1/0859fa8e582b`, the expected identity
- Before/after identity: after the analysis, the same summary line. No unexpected change. No `testResults.xml` at the root. `~/agent-work` does not exist.
- Prior reports / rechecked findings: [analysis-002.md](analysis-002.md); ANALYSIS-002 (the rest), ANALYSIS-021, ANALYSIS-022, ANALYSIS-023.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| One way to read the CLI version | Read `scripts/crew.ps1`; searched for `& openspec` | `Get-OpenSpecVersionResult` at lines 216-220; callers at 604 (`Test-Versions`) and 1234 (`Invoke-OverlayCore`). The only `& openspec` is in `Invoke-OpenSpecCli` (line 523) | ANALYSIS-002 fixed |
| Output of `openspec --version` with the stderr merge | Probe: `openspec --version 2>&1` with `XDG_CONFIG_HOME`, `XDG_DATA_HOME` in my temporary folder and telemetry off | Exit code 0, one line `2.4.1`, no error stream text; nothing written in the temporary folders | The merge of the error stream that `Test-Versions` now gets has no effect today. No finding |
| Overlay advice in one place | Searched `scripts/crew.ps1` for "crew overlay in this checkout" | 1 match: `Get-OverlayAdvice` (line 214). Used at lines 227, 600, 630, 1051 | ANALYSIS-021 fixed |
| Rule pointer | Searched `roles/workflow.md` and the copies in `plugin/` and `codex/` | Line 148 says `{{crew}}/docs/ledger.md`; the copies say `${CLAUDE_PLUGIN_ROOT}/docs/ledger.md` and `~/.crew/docs/ledger.md`. No bare `docs/ledger.md` | ANALYSIS-022 fixed |
| Leftover-folder test | Read `tests/Overlay.Tests.ps1` lines 270-304 | The test sets `TEMP` and `TMP` to its own folder `$ownTemp` around the one `crew overlay` run and counts folders only there (line 303). `TMPDIR` is not set | ANALYSIS-023 fixed on Windows; macOS: ANALYSIS-041 |
| New version-check test | Read the diff of `tests/Check.Tests.ps1` | "the version check says to run crew overlay when the store lacks one skill, or all of them" covers both overlay messages of `Test-Versions` | Closes the test gap I noted for ANALYSIS-004 in Analysis 2 |
| Targeted tests | Child `pwsh` with `TEMP` and `TMP` in my temporary folder; `Invoke-Pester` on `tests/Overlay.Tests.ps1` and `tests/Check.Tests.ps1`, filtered to `crew overlay*`, `crew check: overlay mode*` and the Stage tests; test results file off | 26 passed, 0 failed (14 overlay, 12 check), 111 s. 0 `crew-openspec-config-*` folders left in my temporary folder. QA ran its full suite at the same time; no interference | Passed |
| Generated copies | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | "Up to date: 54 generated files." | Passed |

## Findings

### ANALYSIS-041: On macOS the leftover-folder test checks a folder that the CLI wrapper does not use

- Severity: suggestion
- Related task / requirement: 1.1 tests; ANALYSIS-023
- Locations: `tests/Overlay.Tests.ps1` lines 282-290 (the `TEMP` and `TMP` override) and 303 (the assertion)
- Observation: `Invoke-OpenSpecCli` makes its private folder in `[System.IO.Path]::GetTempPath()` (`scripts/crew.ps1` line 516). On Windows that path comes from `TMP` and `TEMP`. On macOS and Linux, .NET takes it from `TMPDIR` (or `/tmp`). The test sets only `TEMP` and `TMP`. On macOS the private folder therefore goes to the machine's temporary folder, and `$ownTemp` stays empty. The assertion at line 303 then always passes: it does not prove the cleanup there. The brief says the scripts must also run on macOS.
- Proposed improvement and benefit: Set `TMPDIR` to `$ownTemp` too, and restore it in the same `finally` block (`$savedTemp` gets a third key). Two lines. The assertion then checks the cleanup on all three systems. Optional: a guard that the private folder was made in `$ownTemp` is not possible after the cleanup, so no more is needed.
- Behavior-preservation risks: none on Windows (`TMPDIR` has no effect there). On macOS the `crew` child process then also writes its other temporary files in `$ownTemp`, which `AfterAll` deletes with `$script:Work`.
- Evidence type: source observation (.NET `GetTempPath` behavior on Unix); not run on macOS
- Verification / measurement plan: On macOS, run `tests/Overlay.Tests.ps1`. Then remove the `finally` cleanup in `Invoke-OpenSpecCli` in a scratch copy and confirm that the test fails.
- Relationship: ANALYSIS-023

## Re-verification

| ID | Result | Evidence |
| --- | --- | --- |
| ANALYSIS-002 | Fixed | `Get-OpenSpecVersionResult` (`scripts/crew.ps1` lines 216-220) is the one read of the installed CLI version. It returns `-OpenSpecVersion` in tests and otherwise calls `Invoke-OpenSpecCli @('--version')`, so telemetry is off in the check too. `Test-Versions` (line 604) and `Invoke-OverlayCore` (lines 1234-1236) both use it; the old `& openspec --version` and the second fallback are gone. `Test-Versions` still looks at the CLI with `Get-Command` first, because it needs its own "not installed" warning; acceptable. Small note, no finding: the function sits with the profile checks (line 217), about 300 lines from `Invoke-OpenSpecCli` (line 509), the shared helper it wraps. |
| ANALYSIS-021 | Fixed | `Get-OverlayAdvice` (line 214) holds the one text, with the checkout path. `Read-Profile` (227), `Test-Versions` (600, 630) and `Test-Overlay` (1051) use it. The text of the "no profile" and "no skills" lines now has the path, as the proposal said. A function in place of a `$script:` variable is equivalent: `$script:Repo` is set before any caller runs. |
| ANALYSIS-022 | Fixed | `roles/workflow.md` line 148: "set the Stage line as `{{crew}}/docs/ledger.md` says". The build turns it into the kit path in `plugin/roles/workflow.md` and `codex/crew/roles/workflow.md` (line 150 each). `build.ps1 -Verify` passed. |
| ANALYSIS-023 | Fixed (Windows) | The test now gives the one `crew overlay` run its own `TEMP` and `TMP` and counts private folders only in that folder. Folders of other processes (QA's concurrent run) cannot reach it. My run passed while QA's full suite ran. The rest of the overlay tests still write their short-lived private folders in the machine's temporary folder; with no assertion on it, that does no harm. The `tests/Check.Tests.ps1` part of the proposal is not needed, because that file has no such assertion. On macOS the test does not check the cleanup: ANALYSIS-041. |

## Assessment and limitations

- Build 5 made the code smaller and more consistent: one version read, one advice text, one correct pointer. The new version-check test closes a test gap. One new suggestion, ANALYSIS-041, for the macOS case. It does not block.
- `Test-Versions` now reads the version through `Invoke-OpenSpecCli` without `-DiscardStderr`, so an error stream line would join the text. In OpenSpec 2.4.1 `--version` prints only `2.4.1` and nothing on the error stream (probe). No finding.
- ANALYSIS-008 (deferred): the overlay tests took 59 s in my run (Analysis 2: 62 s).
- Checks run: targeted `Invoke-Pester` (26 passed) with `TEMP` and `TMP` in my temporary folder; `scripts/build.ps1 -Verify` (passed). The full suite was not run (QA owns it). No `testResults.xml` was left. My temporary folder was deleted. I wrote nothing outside this report and my temporary folder.
- Not done: macOS.
