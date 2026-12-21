# Analysis report: overlay-mode / Analysis 2 (verification of fix round 1)

## Review target

- Reviewer / role: Analysis 2 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-21 UTC
- Change root / assignment: `openspec/changes/overlay-mode`, Analysis 2, verification of fix round 1 (Build 4)
- Task and requirement references: tasks 1.1, 2.1, 3.1; [design](../design.md), [specs](../specs/)
- Scope and relevant neighboring paths: [analysis-001.md](analysis-001.md); Build 4's handoff in the [ledger](ledger.md) History; `git diff f5ae8cd -- scripts/crew.ps1 tests roles templates docs README.md` and `tests/Overlay.Tests.ps1`. Focus: `Invoke-OpenSpecCli -CrewProfile` and its use in `Get-DryRun`, the helper move and renames, the places of the Stage line rule and of the overlay advice.
- Baseline commit: `f5ae8cd`
- Implementation identity (before): `Summary: head=456ee1d baseline=f5ae8cd files=25 diff=9892ff310b11 untracked=1/5318915ea7e7`, the expected identity
- Before/after identity: after the analysis, the same summary line. No unexpected change. No `testResults.xml` at the root. `~/agent-work` does not exist.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md); ANALYSIS-001 to 005 and 007. ANALYSIS-006 (duplicate of QA-001): design look only.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Fixes of ANALYSIS-001 to 005, 007 | Read the diff of `scripts/crew.ps1` and the rule files against each proposal | `scripts/crew.ps1` lines 474-532, 589-693, 1020-1083, 1150-1305; `roles/workflow.md` line 148; `docs/ledger.md` line 40; `docs/openspec-upgrade.md` lines 7, 19 | See "Re-verification" |
| Private configuration, cleanup | Probe in a child `pwsh`: the function `Invoke-OpenSpecCli` taken from the script by its syntax tree, with `XDG_CONFIG_HOME` set to a sentinel value. Three calls with `-CrewProfile`: a failing CLI command, `config list --json`, and a `PATH` with no `openspec` (the call throws). Home, data and temp variables in a temporary folder | Failing command: exit code 1, `XDG_CONFIG_HOME` back to the sentinel, telemetry variable removed, no `crew-openspec-config-*` folder left. `config list`: the custom profile with `explore, propose, apply, verify, archive, update`. Throw: code 1 with the "not recognized" message, the variable restored, no folder left | Safe. The workflow ids that come from `$WorkflowSkills` are right |
| Store skills with the private configuration | Isolated probe: `openspec init <store> --tools 'claude,codex' --scope project --force --no-animation` with the private configuration, `delivery` `both` and then `skills` | Both: the same 26 files; skill folders `openspec`, the six workflow skills and `openspec-sync-specs`, for each client. Nothing in the home folder. `init` writes `projects.json` in the data folder (`XDG_DATA_HOME`), which `-CrewProfile` does not move | As designed: only the configuration is private. See "Assessment" |
| Targeted tests | Child `pwsh` with `TEMP` and `TMP` in my temporary folder (so that my runs do not touch QA's concurrent run). `Invoke-Pester` on `tests/Overlay.Tests.ps1`, and on `tests/Check.Tests.ps1` filtered to the overlay block and the Stage tests. Test results file off | Overlay: 14 passed in 62.0 s (Analysis 1: 12 tests in 129.7 s). Check filter: 11 passed in 48.0 s. 0 private folders left in my temporary folder | Passed |
| Generated copies | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | "Up to date: 54 generated files." | Passed |
| Overlay advice in one place | Searched `scripts/crew.ps1` for "crew overlay in this checkout" | Lines 218, 591, 622, 1043 | ANALYSIS-021 |
| Rule pointer | Read `roles/workflow.md` for the references to the ledger format | Line 141 says `{{crew}}/docs/ledger.md`; line 148 says "docs/ledger.md" | ANALYSIS-022 |
| Test isolation | Read the environment block of `tests/Overlay.Tests.ps1` and the assertion at line 292 | `TEMP`, `TMP` and `TMPDIR` are not isolated; line 292 counts folders in the machine's temporary folder | ANALYSIS-023 |

## Findings

### ANALYSIS-021: The overlay advice is written in four places

- Severity: suggestion
- Related task / requirement: 2.1; "Check in overlay mode"
- Locations: `scripts/crew.ps1` line 218 (`Read-Profile`), 591-592 (`Test-Versions`, `$refresh`), 622 (`Test-Versions`, the "no skills" line), 1043 (`Test-Overlay`, `$fix`)
- Observation: The fix of ANALYSIS-004 made one variable in `Test-Versions`, but the same advice is also a variable in `Test-Overlay` and a literal in two more lines. Line 622 already differs: it has no checkout path, and lines 591 and 1043 have it. A change of the advice must find all four.
- Proposed improvement and benefit: Set `$script:OverlayFix = "Run crew overlay in this checkout ($script:Repo)."` once in `Invoke-Check`, next to `$script:StoreRoot`. Use it in the four places (`Test-Versions` keeps `$refresh` for the repository case only). About 3 lines less, and one text for the advice.
- Behavior-preservation risks: The text of line 622 and line 218 gains the checkout path. The tests match "Run crew overlay in this checkout" only as a prefix (`tests/Check.Tests.ps1` line 928).
- Evidence type: source observation
- Verification / measurement plan: Search `scripts/crew.ps1` for "crew overlay in this checkout": one match. The `crew check: overlay mode` block of `tests/Check.Tests.ps1`.
- Relationship: ANALYSIS-004

### ANALYSIS-022: The workflow points to the Stage line rule with a path that is not the kit's

- Severity: suggestion
- Related task / requirement: 3.1; `profile` spec, scenario "Waiting for the team"
- Locations: `roles/workflow.md` line 148 ("set the Stage line as "docs/ledger.md" says"), and its copies in `plugin/roles/workflow.md` and `codex/crew/roles/workflow.md`
- Observation: The fix of ANALYSIS-005 puts the rule in one place, `docs/ledger.md` line 40. That is good. But the pointer in "Commits" says "docs/ledger.md". The rest of the file writes `{{crew}}/docs/ledger.md` (line 141). The PM works in a project repository, so a bare `docs/ledger.md` means the project's own file, which may not exist or may be another document. A team repository in the `pull-request` flow is the case where this applies.
- Proposed improvement and benefit: Write `{{crew}}/docs/ledger.md` at line 148, then run the build. One token; the PM finds the rule.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: Search `roles/workflow.md` for `"docs/ledger.md"`: no bare match. `pwsh -File scripts/build.ps1 -Verify`.
- Relationship: ANALYSIS-005

### ANALYSIS-023: The overlay test checks the machine's temporary folder, so concurrent runs can break it

- Severity: suggestion
- Related task / requirement: 1.1 tests
- Locations: `tests/Overlay.Tests.ps1` lines 12-19 (the isolated variables) and 292 (the assertion); `tests/Check.Tests.ps1` lines 852-859 (the copy of the block)
- Observation: Line 292 asserts that the machine's temporary folder holds no `crew-openspec-config-*` folder. Every `crew overlay` run and every `crew check` in overlay mode makes such a folder for a few seconds, in any process on the machine. In this workflow, QA and the code analyzer run tests at the same time (the brief says so), so the assertion can fail for a reason outside the test. The tests also write the private configuration into the machine's temporary folder, not into the test's work folder.
- Proposed improvement and benefit: Add `TEMP`, `TMP` and `TMPDIR` to `$script:Isolated` (and to `$script:OvEnv` in `tests/Check.Tests.ps1`), with the value `Join-Path $script:Work 'tmp'`, and create that folder. `GetTempPath` then gives the test's own folder in the test process and in each `crew` child process. The assertion then sees only this run's folders. Measured: with `TEMP` and `TMP` set to my own folder, the 14 overlay tests passed and the folder had no private folder left.
- Behavior-preservation risks: `$script:Work` is computed from `GetTempPath` before the isolation; keep that order. `AfterAll` restores the variables.
- Evidence type: source observation; measured result (the targeted run with my own `TEMP` and `TMP`)
- Verification / measurement plan: `tests/Overlay.Tests.ps1` passes while another run of `crew check` in overlay mode runs in parallel.
- Relationship: ANALYSIS-008 (test time, deferred)

## Re-verification

| ID | Result | Evidence |
| --- | --- | --- |
| ANALYSIS-001 | Fixed | One `$OverlayClientFiles`, `$OverlayClientSkills`, `Get-OverlayExcludeLines` and `Get-ExcludePath` (`scripts/crew.ps1` lines 1023-1039). `Test-Overlay` and `Invoke-OverlayCore` both compare with `Get-OverlayExcludeLines`. `Invoke-OverlayCore` makes one `git ls-files` call; `Test-Overlay` makes two, because it reports the profile files and `openspec/` with different texts. That is acceptable. The enumeration of the store's skill folders is still written in three places, one line each; acceptable. |
| ANALYSIS-002 | Fixed in part | Done: `Invoke-Git`, `Invoke-OpenSpecCli`, `Test-SamePath` and `Stop-Crew` are with the shared helpers (lines 474-532); `Get-DryRun` calls `Invoke-OpenSpecCli -DiscardStderr` (the parse risk is handled); `Get-CliMessage` and `ConvertFrom-CliJson` replace the old names, with no wrapper left; `Get-Pin` is the one pin read; `Test-BaseBranch` uses `Invoke-Git`. Not done: `Get-InstalledOpenSpec`. The installed CLI version is still read in two ways: `Test-Versions` line 596 (`& openspec --version`, telemetry not off) and `Invoke-OverlayCore` line 1226 (`Invoke-OpenSpecCli`, with its own `-OpenSpecVersion` fallback). Remaining benefit: about 3 lines and one way to read the version. Not blocking. |
| ANALYSIS-003 | Fixed | The alternative of the proposal: `Stop-Crew` throws an `ErrorRecord` with the error ID `CrewStop`, and `Invoke-Overlay` tests the ID, not a text prefix. Other exceptions go to the outer handler (exit code 2). The output prefix stays `error:`; acceptable. Test: `crew overlay: one way to stop`. |
| ANALYSIS-004 | Fixed | `$refresh` is computed once at the start of `Test-Versions` (line 591). The "behind the CLI" line and the missing-skill line use it; in overlay mode both name the store's folder by `Get-Relative` and say `crew overlay`. The repository messages are word for word as before. `docs/openspec-upgrade.md` step 7 names `crew overlay`. Residual copies of the advice: ANALYSIS-021. No test covers the two overlay messages of `Test-Versions` (searched `tests/` for "overlay store lacks"); that is QA's to judge. |
| ANALYSIS-005 | Fixed | The rule is in one place, `docs/ledger.md` line 40 ("`6. Close; waiting for the pull request <link>`"), and the "Commits" text of `roles/workflow.md` points to it. A Check test proves that the line passes the stage check. The pointer's path: ANALYSIS-022. |
| ANALYSIS-007 | Fixed | `Resolve-OverlayRoot` uses `Join-Path $HOME 'agent-work'` (line 1171). `-OverlayRoot` stays, now as a user option ("keep overlays elsewhere") in the help text and in `docs/how-to.md`. A forgotten argument in a test now stays in the isolated home. |
| ANALYSIS-006 (design look only) | Good design | The private configuration is one switch of the one CLI wrapper, and both `crew overlay` (`init`) and the check's dry run use it. My earlier concern, two mechanisms, does not apply. Cleanup is in `finally` and holds on a CLI failure and on a throw (probe). Only `XDG_CONFIG_HOME` changes; the store registry and `projects.json` stay in the machine's data folder, as overlay mode needs. QA verifies QA-001. |

## Assessment and limitations

- The new code is simpler than in Analysis 1: one CLI wrapper, one way to stop, one source for the exclude lines. The three new findings are small and do not block.
- `-CrewProfile` writes `delivery: both`. OpenSpec's default is `skills`. In OpenSpec 2.4.1 both values give the same 26 files in the store (probe). `skills` is the smaller request, but the difference has no effect today, so it is no finding.
- The help text of `check` says "It reads and never writes." In overlay mode, the dry run now writes a private configuration in the temporary folder and deletes it. This is a temporary file only; no finding.
- ANALYSIS-008 (deferred): the overlay tests now take 62 s in my run (Build 4 reports 56 s), against 129.7 s in Analysis 1.
- Checks run: `Invoke-Pester` on `tests/Overlay.Tests.ps1` (14 passed) and on a filtered part of `tests/Check.Tests.ps1` (11 passed), both with `TEMP` and `TMP` in my temporary folder; `scripts/build.ps1 -Verify` (passed). The full suite was not run (QA owns it). No `testResults.xml` was left. The probe folder was deleted. I wrote nothing outside this report and my temporary folder.
- Not done: macOS. I did not stop a run with Ctrl+C during `openspec init`; PowerShell runs `finally` on a stopped pipeline, but a killed process would leave one small folder with `config.json` in the temporary folder.
