# Analysis report: migrate-reading / recheck 1 (fix round 1)

## Review target

- Reviewer / role: Analysis 2 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 (subagent that follows `plugin/agents/code-analyzer.md`), auto mode, `claude-opus-5-5`
- Date: 2026-12-20 16:50 UTC
- Change root / assignment: `openspec/changes/migrate-reading` / recheck of ANALYSIS-001 to ANALYSIS-005
- Task and requirement references: tasks 1.1-1.2; [`specs/ledger/spec.md`](../specs/ledger/spec.md); [`design.md`](../design.md) decisions 1-4
- Scope and relevant neighboring paths: the lines that fix round 1 changed in `scripts/crew.ps1` (lines 61-62, 64-74, 583-595, 703, 724-725, 773-774), `tests/Migrate.Tests.ps1` (the tests at lines 192-282, changed in fix round 1), `docs/ledger.md` (section "How a migration reads older states and statuses"), generated copies under `plugin/` and `codex/`
- Baseline commit: `c91f0c4`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline c91f0c4 -Paths scripts tests docs/ledger.md plugin codex` before the analysis: HEAD `c91f0c4`; manifest `M` codex/crew/bin/crew.ps1, codex/crew/docs/ledger.md, docs/ledger.md, plugin/bin/crew.ps1, plugin/docs/ledger.md, scripts/crew.ps1, tests/Migrate.Tests.ps1; tracked diff SHA-256 `cfba79f52073091313e0d654afb54f4e7188a80eab5bc1abd825251214f34c45`; no untracked files. Summary: `head=c91f0c4 baseline=c91f0c4 files=7 diff=cfba79f52073 untracked=0/e3b0c44298fc`. It matches the assignment.
- Before/after identity: the same command after the analysis gives `head=c91f0c4 baseline=c91f0c4 files=7 diff=cfba79f52073 untracked=0/e3b0c44298fc`. No unexpected mutation.
- Prior reports / rechecked findings: [`analysis-001.md`](analysis-001.md) (ANALYSIS-001 to ANALYSIS-005); [`handoff-build-2.md`](handoff-build-2.md) read; History entry "Final review and triage" in [`ledger.md`](ledger.md) read.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Full suite and build | `Invoke-Pester -Path tests`; `pwsh -File scripts/build.ps1 -Verify` | 117 passed, 0 failed; "Up to date: 54 generated files." | Passed. No `testResults.xml` at the repository root. |
| Test strength of the fixes | 15 mutation trials on a copy of `scripts/`, `templates/` and `tests/Migrate.Tests.ps1` in a temporary folder outside the repository; each trial runs the Migrate tests (26) in a new `pwsh` process | See "Mutation trials" below | The unchanged copy passes 26 of 26. Every trial is killed. The copy is deleted. |
| Real older ledgers | `crew migrate` on copies of Bell Tower's three open changes and WorkLog's `extract-dashboard-shell` in a temporary folder outside every repository; copies deleted | Bell Tower: 0 of 14 findings with `not recorded`; no `Summary column` item in "Not read"; Runs lines `13 run(s), 0 running, 7 handed off, 4 partial, 2 stopped: PM`, `6 run(s), 0 running, 5 handed off, 1 partial`, `7 run(s), 0 running, 6 handed off, 1 partial`. WorkLog: `42 run(s), 18 running, 20 handed off, 1 not recorded, 3 partial`; 0 of 11 findings with `not recorded`; the one listed state is `implementation released`, as the design says. | Confirms the handoff. No new "Not read" item for "Current orchestrator" in the four copies. |
| Agreement of `docs/ledger.md`, design decision 4 and the code | Read the three side by side | Design decision 4: each new column may have more than one older heading, "the first one that the older table has wins". `docs/ledger.md`: `Source report(s)` or `Source`, `Blocking decision` or `Blocking`, "The first heading that the older table has wins." Code: `$Format0FindingColumns` lists `@('Source report(s)', 'Source')` and `@('Blocking decision', 'Blocking')`; `ConvertTo-NewRows` takes the first heading of the list that the table has (`break` at line 590). The test 'reads the older headings Source and Blocking and prefers the newer ones' pins it. | They agree. "First" means first in the list, and the doc and the design name the newer heading first. A table with both headings is in no real ledger. |
| New problems in the changed lines | Source reading of lines 61-62, 583-595, 703, 724-725, 773-774 | `[ordered]@{}` keeps the dot reads (`$Format0Sections.Runs`) and the lookup at line 680. `@($Map[$name])` on a string gives one item; on a missing key the `if (-not $old)` guard skips it. `@($Map.Values \| ForEach-Object { $_ })` flattens the lists, so `Source` and `Blocking` are not listed as unread columns (trial R10). `elseif ($src)` keeps the item for a section that exists with no known field. | No new problem. |
| Performance | Not applicable | The column loop runs once per table header cell on tables of at most about 50 rows | Not performed. |

### Mutation trials

Each trial changes one thing in the scratch copy of `scripts/crew.ps1`. R02 ran three times, because the order of an unordered hash table can change between processes.

| Trial | Change | For | Result |
| --- | --- | --- | --- |
| R01 | old Runs line (`<n> run(s), <r> running, <n-r> not recorded`), as M17 | 001 | killed: 'reads older run states by their words, with the real values of the design' |
| R02a-c | `$Format0Sections` unordered (`@{}`), as M15 | 002 | killed 3 of 3: 'lists the missing sections in the same order on every run' |
| R03 | sections in reversed order, as M16 | 002 | killed: same test |
| R04 | "no known field" item also for a missing section (`else`, as at base) | 003 | killed: same test |
| R05 | `Source` maps only to `Source report(s)` | 004 | killed: 'reads the older headings Source and Blocking and prefers the newer ones' |
| R06 | `Blocking` maps only to `Blocking decision` | 004 | killed: same test |
| R07 | `Source` list reversed (older heading first) | 004 | killed: same test |
| R08 | `Blocking` list reversed | 004 | killed: same test |
| R09 | no `break`: the last heading found wins | 004 | killed: same test |
| R10 | `@($Map.Values)` not flattened | 004 | killed: same test |
| R11 | rule 1 reads any word, as M02 | 005 | killed: 'reads older run states by their words, with the real values of the design' |
| R12 | `canceled` removed, as M04 | 005 | killed: same test |
| R13 | rule 3 after rule 4, as M09 | 005 | killed: same test |
| R14 | status first word: letters only, as M11 | 005 | killed: 'reads a finding status by its first word and lists the shortened statuses' |

## Findings

**No findings.** The recheck found no new problem in the changed lines.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `files=7 diff=cfba79f52073` | `tests/Migrate.Tests.ps1:224` asserts `Runs: 23 run(s), 6 running, 8 handed off, 1 not recorded, 5 partial, 3 stopped: PM.`; trial R01 (the old line) fails it. | verified |
| ANALYSIS-002 | same | `scripts/crew.ps1:62` is `[ordered]@{ Orchestrator; Runs; Findings }`; `$Format0SectionOrder` is gone (no match in `scripts/`); line 773 loops over `$Format0Sections.Values`. One copy of the names. Trials R02a-c and R03 fail the order test. | verified |
| ANALYSIS-003 | same | `scripts/crew.ps1:703` adds "no known field" only when the section exists (`elseif ($src)`). The test at line 249 asserts no `no known field` and one `section 'Current orchestrator'` item; trial R04 fails it. | verified |
| ANALYSIS-004 | same | `scripts/crew.ps1:69-72` lists both headings; `ConvertTo-NewRows` (lines 585-595) takes the first listed heading the table has and does not list the older headings as unread. The new test covers the Bell Tower headings and a table with both. Trials R05-R10 fail it. `crew migrate` on copies of the three Bell Tower changes: 0 of 14 findings with `not recorded`, no `Summary column` item. `docs/ledger.md` and design decision 4 agree with the code. | verified |
| ANALYSIS-005 | same | The run-state test has the rows `returned; assigned to QA next` -> `handed off`, `cancelled before it was handed off` -> `stopped: PM`, `canceled` -> `stopped: PM`; the status test has `awaiting-verification (QA-002)` -> `awaiting-verification`, listed as shortened. Trials R11-R14 (the earlier survivors M02, M04, M09, M11) each fail a Migrate test. | verified |

## Assessment and limitations

All five findings are fixed and verified with independent evidence. The fixes add no new problem in the changed lines. `docs/ledger.md`, design decision 4 and the code agree. The full suite (117) and `build.ps1 -Verify` pass.

Limitations: the mutation trials ran on a scratch copy of `scripts/`, `templates/` and the one test file, outside the repository; the copy is deleted. Bell Tower and WorkLog were only read; their change folders were copied to a temporary folder outside every repository, and the copies are deleted. No performance measurement (not needed). No file in the repository was written except this report. The orchestrator owns the ledger status of the five findings.
