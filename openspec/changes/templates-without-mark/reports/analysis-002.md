# Analysis report: templates-without-mark / round 2 (fix tier recheck)

## Review target

- Reviewer / role: Crew code analyzer subagent / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`, effort high
- Date: 2026-12-19 20:31 UTC
- Change root / assignment: `openspec/changes/templates-without-mark` / Analysis 2, fix tier recheck of ANALYSIS-001 and ANALYSIS-002
- Task and requirement references: tasks 1.2 and 1.3 ([tasks](../tasks.md), checks as reworded at triage); `distribution` "One source for both clients" ([delta spec](../specs/distribution/spec.md)); triage in [ledger](ledger.md) History "Review and triage"
- Scope and relevant neighboring paths: the developer's diff to `tests/Build.Tests.ps1` and `tests/Migrate.Tests.ps1`; read for context: `scripts/build.ps1:36-39` and `:178-204` (copy table and copy loop). The rest of the change was not re-reviewed.
- Baseline commit: `2ab5ea3`
- Implementation identity: `review-identity.ps1 -Baseline 2ab5ea3 -Paths scripts/build.ps1 scripts/crew.ps1 tests docs/ledger.md plugin codex` before the analysis: HEAD `2ab5ea3`, 17 modified files (the 16 of round 1 plus `tests/Migrate.Tests.ps1`), tracked diff SHA-256 `130c71c42f08eb3a8c3cfea8238ca18decdc95b631e01932768055276a631450`, no untracked files. Summary: `head=2ab5ea3 baseline=2ab5ea3 files=17 diff=130c71c42f08 untracked=0/e3b0c44298fc`
- Before/after identity: after the analysis the same command gave `head=2ab5ea3 baseline=2ab5ea3 files=17 diff=130c71c42f08 untracked=0/e3b0c44298fc`. Same as before and the same as the assignment; no unexpected mutation.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md): ANALYSIS-001, ANALYSIS-002. ANALYSIS-003 was dismissed at triage and is not rechecked.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Fix diff | `git diff 2ab5ea3 -- tests` | `tests/Build.Tests.ps1:117-124` adds "copies the OpenSpec version pin unchanged into both client folders": for `plugin/openspec-version.txt` and `codex/crew/openspec-version.txt`, the file exists and its bytes equal `openspec-version.txt`. `tests/Migrate.Tests.ps1` loses only the three lines of "does not copy the generated mark of the template" and a blank line | Matches both proposals. No other test edits beyond round 1 |
| Full suite | `pwsh -NoProfile -Command "Invoke-Pester -Path tests"` (Pester 6.3.0), counts per container | Build 15, Check 30, Install 7, Migrate 21: 73 passed, 0 failed | Passed; matches the developer's counts |
| Build verify | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 32 generated files.`, exit 0 | Passed |
| Mutation trial for ANALYSIS-001 | Temporary copy outside the repository of `roles/`, `templates/`, `skills/`, `scripts/`, `tests/`, `openspec-version.txt`, `docs/how-to.md`, `docs/ledger.md`, `plugin/.claude-plugin/plugin.json`; removed `; Mark = $false` from the pin row (`scripts/build.ps1:39`); ran `tests/Build.Tests.ps1` there. Then restored `scripts/build.ps1` and ran again. The copy was deleted afterwards | With the field removed: 14 passed, 1 failed, the failure is only the new pin test: "Expected exactly @(49, 46, 49, 51, 46, 49, 10) … but got @(60, 33, 45, 45, 32, 71, …114 more)", that is, the built pin starts with `<!--`. With the field back: 15 passed, 0 failed | The new test catches the regression that round 1 showed no test caught; it passes on the correct build. Developer claim confirmed |
| Strength of the byte comparison | Four probe tests in the same temporary copy: a byte array piped to `Should -BeExactly` with another byte array, with an extra trailing byte, a missing trailing byte, an inserted CR, and equal arrays | The first three fail, the equal one passes | Under Pester 6.3.0 the comparison is element by element and length-sensitive, so the pin and template tests catch an extra newline or CRLF too, not only a mark |
| ANALYSIS-002 removal | Diff; `Invoke-Pester` Migrate count; `git grep` for the removed test name outside the reports | Migrate 21 passed; no reference to the removed test outside this change's reports. The migrated ledger content is still checked by "keeps every line of the older ledger unchanged" (`tests/Migrate.Tests.ps1:118`) and the heading and section tests | Removal as proposed; nothing else depended on the test |
| Regression from the fixes | Inspection of the two diffs against task 1.2 and 1.3 checks | The pin test does not overlap the mark test, which leaves the pin out by name (`tests/Build.Tests.ps1:104`), so every `Mark = $false` row now has one equality test and no test checks it twice. Task 1.3's reworded check ("the only test removed is the Migrate test of the removed filter") holds | No regression |

## Findings

**No findings.** No regression from the fixes; ANALYSIS-021 to ANALYSIS-030 are unused.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `head=2ab5ea3 baseline=2ab5ea3 files=17 diff=130c71c42f08 untracked=0/e3b0c44298fc` | New test at `tests/Build.Tests.ps1:117-124`. Mutation trial in a temporary copy: with `Mark = $false` removed from the pin row only this test fails (14 passed, 1 failed); with it back, 15 passed. Full suite 73 passed | verified |
| ANALYSIS-002 | same | The test "does not copy the generated mark of the template" is gone from `tests/Migrate.Tests.ps1`; Migrate 21 passed; no remaining references | verified |

## Assessment and limitations

Both fixes do what the findings proposed. The new pin test fails when the pin's row loses `Mark = $false` and passes otherwise, so the spec's pin clause now has a check; the Migrate test of the removed filter is gone and nothing else referred to it. The suite is 73 passed, 0 failed, and `build.ps1 -Verify` is up to date, as the developer reported. This recheck covered only the two IDs and regression from their diffs, per the fix tier; the rest of the change was not re-reviewed. The trial ran in a temporary folder outside the repository, deleted afterwards. macOS not run. No unexpected writes: the identity before and after is the same. The orchestrator owns triage and the ledger status.
