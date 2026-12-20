# Analysis report: addons / 005

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-20
- Change root / assignment: `openspec/changes/addons` / fix-tier recheck of ANALYSIS-051 (a `review` or `commits` setting written as a list skipped the shape check)
- Task and requirement references: task 3.2 ([tasks.md](../tasks.md)); design decision 5 ([design.md](../design.md)); [specs/crew-check/spec.md](../specs/crew-check/spec.md)
- Scope and relevant neighboring paths: `scripts/crew.ps1:189-199`, `:288-290`; `tests/Check.Tests.ps1:247-256`. Generated copies `plugin/bin/crew.ps1` and `codex/crew/bin/crew.ps1` checked through the build's verify mode and a search.
- Baseline commit: `f3af746`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline f3af746 -Paths roles templates addons scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md README.md plugin codex` -> `head=f3af746 baseline=f3af746 files=55 diff=44ec9ed6d40f untracked=12/906e5f9bb143`
- Before/after identity: the same command before and after the analysis gave the same summary line. No unexpected change.
- Prior reports / rechecked findings: [analysis-004.md](analysis-004.md) (ANALYSIS-051)

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Fix | Read `scripts/crew.ps1:189-199`; `git diff f3af746 -- scripts/crew.ps1` | Line 193 keeps `@($settings[$key])` for the list keys. Line 194 replaces it with a one-item array that holds the value itself when `$key -in 'commits', 'review'`. The loop then checks that one item: a dictionary goes to `Test-Keys`, anything else gets "An entry of '<key>' must be an object" | As proposed in ANALYSIS-051 |
| Trial | Two copies of the kit (`roles`, `templates`, `addons`, `scripts`, `openspec-version.txt`) in a temporary folder outside the repository: one as is, one with line 194 removed (mutant). A fixture repository per case, as `tests/Check.Tests.ps1` builds it; `pwsh -NoProfile -File <kit>/scripts/crew.ps1 check <fixture> -OpenSpecVersion <pin>` | See the table below | Measured. Trial data deleted |
| Generated copies | `pwsh -NoProfile -File scripts/build.ps1 -Verify`; `Select-String "key -in 'commits', 'review'"` in `plugin/bin/crew.ps1`, `codex/crew/bin/crew.ps1` | `Up to date: 42 generated files.` Exit 0. The line is at `:195` in both copies | Passed |
| New test | Read `tests/Check.Tests.ps1:247-256`; ran only that test (`Filter.FullName`) against each kit copy | Fixed kit: 1 passed. Mutant kit: 1 failed (`Expected 1, because {` ... the exit code). The `-replace` patterns change the json, so a pattern that stops matching gives exit 0 and fails the test | The test detects the regression |
| Pester | `Invoke-Pester -Path tests` | `Tests Passed: 90, Failed: 0, Skipped: 0, Inconclusive: 0, NotRun: 0` (Build 17, Check 42, Install 9, Migrate 22; 121.22 s) | Passed |
| Performance | Inspection | One extra comparison per settings key | Not applicable |

Trial results (exit code and the `review` or `commits` message):

| Case | Fixed | Mutant (before the fix) |
| --- | --- | --- |
| Valid profile, no `review` | 0 | 0 |
| `"review": { "final": ["qa", "code-analyzer"], "fixRounds": 3 }` | 0 | 0 |
| `"review": {}` | 0 | 0 |
| `"review": { "final": ["code-analyzer"] }` | 1, "must name 'qa'" | 1, the same |
| `"review": [{ "final": ["code-analyzer"] }]` | 1, "An entry of 'review' must be an object" | 0, no message |
| `"review": [{ "final": ["qa"] }, { "groups": [] }]` | 1, "must be an object" | 0, no message |
| `"review": []` | 1, "must be an object" | 0, no message |
| `"review": null` | 1, "must be an object" | 1, the same |
| `"review": "qa"` | 1, "must be an object" | 1, the same |
| `"commits": [{ "defaultBranch": "main" }]` | 1, "An entry of 'commits' must be an object" | 0, no message |
| `"commits": { "defaultBranch": "main", "x": 1 }` | 1, "has the key 'x'" | 1, the same |

Each failing case gives one message only. `Test-Addons` still returns at `:290` for a value that is not an object, so a list gets no second message.

## Findings

None. No regression of this fix.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-051 | `scripts/crew.ps1:192-194`; `tests/Check.Tests.ps1:247` | The verification plan's trial, `"review": [{ "final": ["code-analyzer"] }]`, now reports "An entry of 'review' must be an object" with exit 1. `commits` as a list gets the same check. Valid objects, `{}` and the bad-key case behave as before. The new test passes on the fixed script and fails on the mutant | Holds |

## Assessment and limitations

The fix of ANALYSIS-051 holds. The only change in behavior for other inputs: `"review": []` and `"commits": []` now fail the check. Before, they passed with no message. The template and the example write `commits` as an object, and design decision 5 writes `review` as an object ([design.md](../design.md) line 42), so this matches the defined shape.

Not performed: the macOS paths (not available). The trials ran in a temporary folder outside the repository and were deleted. No repository file other than this report was written.
