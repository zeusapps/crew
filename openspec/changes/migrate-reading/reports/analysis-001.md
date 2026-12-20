# Analysis report: migrate-reading / final review 1

## Review target

- Reviewer / role: Analysis 1 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 (general-purpose subagent that follows `plugin/agents/code-analyzer.md`), auto mode, `claude-opus-5-5`
- Date: 2026-12-20 16:10 UTC
- Change root / assignment: `openspec/changes/migrate-reading` / final review of the whole change
- Task and requirement references: tasks 1.1-1.2; [`specs/ledger/spec.md`](../specs/ledger/spec.md): "A migration reads older run states and statuses by their words" (added), "A migration fills what it can read" (modified)
- Scope and relevant neighboring paths: `scripts/crew.ps1` (lines 59-93, 583-606, 632-790), `tests/Migrate.Tests.ps1`, `docs/ledger.md` (section "Migration"), generated copies under `plugin/` and `codex/`
- Baseline commit: `c91f0c4`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline c91f0c4 -Paths scripts tests docs/ledger.md plugin codex` before the analysis: HEAD `c91f0c4`; manifest `M` codex/crew/bin/crew.ps1, codex/crew/docs/ledger.md, docs/ledger.md, plugin/bin/crew.ps1, plugin/docs/ledger.md, scripts/crew.ps1, tests/Migrate.Tests.ps1; tracked diff SHA-256 `7e9d323d376130f13e2fb950346a2cc63b1160da5586cb104bfceba7c4e5b647`; no untracked files. Summary: `head=c91f0c4 baseline=c91f0c4 files=7 diff=7e9d323d3761 untracked=0/e3b0c44298fc`. It matches the assignment.
- Before/after identity: the same command after the analysis gives `head=c91f0c4 baseline=c91f0c4 files=7 diff=7e9d323d3761 untracked=0/e3b0c44298fc`. No unexpected mutation.
- Prior reports / rechecked findings: none. [`handoff-build-1.md`](handoff-build-1.md) read.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Full suite and build | `Invoke-Pester -Path tests`; `pwsh -File scripts/build.ps1 -Verify` | 116 passed, 0 failed; "Up to date: 54 generated files." | Passed. No `testResults.xml` at the repository root. |
| State rules: order, word splitting, case | Source reading of `Get-Format0Outcome` and `$Format0StateRules`; 23 odd states through `crew migrate` on a scratch copy outside the repository | See "Edge probes" below | Matches design decision 1 and `docs/ledger.md`. Empty and odd cells give `not recorded`; a non-empty odd cell is listed. |
| First-word status reading | Source reading; 11 odd statuses through the same probe | See "Edge probes" below | Matches design decision 2. A status of only punctuation (`-`, `--`, `—`) is counted as open and listed. `awaiting-verification (QA-002)` gives `awaiting-verification`. |
| Fixed "Not read" order | Source reading of lines 769-771 and of every `$notRead.Add`; `ConvertTo-NewRows` loops over the table header, not over a hash table | Only line 769 looped over a hash table (`$Format0Sections.Values`); it now loops over `$Format0SectionOrder` | Fixed. Every other item comes in table or row order. See ANALYSIS-002 for the copy of the section names. |
| Runs summary line | Source reading of lines 719-721; `Group-Object` order checked in PowerShell 7.6.11 | `Group-Object` sorts the groups by name: `handed off / not recorded / partial / stopped: PM` | Deterministic. Not in the design and not tested. See ANALYSIS-001. |
| Agreement of docs, spec delta and code | Read `docs/ledger.md` "How a migration reads older states and statuses", the spec delta, design decisions 1-3 and the code | Same five rules in the same order; same first-word rule (letters and hyphens); same section order | They agree. The spec names `cancelled` only; the code and the doc also take `canceled` (no contradiction). |
| Test strength | 19 mutation trials on a copy of `scripts/`, `templates/` and `tests/Migrate.Tests.ps1` in a temporary folder outside the repository; each trial runs the Migrate tests in a new `pwsh` process | See "Mutation trials" below | 10 of 19 killed; 3 survivors are equivalent (M06 on real data, M08, M18); M17 is ANALYSIS-001; M02, M04, M09, M11 are ANALYSIS-005; M19 is minor. |
| Real older ledgers (task 1.2) | `crew migrate` on copies of Bell Tower's three open changes and WorkLog's `extract-dashboard-shell` in a temporary folder outside every repository; copies deleted | Same Runs, Findings and "Not read" lines as the handoff | Confirmed. No mapped state or status is listed. See ANALYSIS-004 for the `Source` and `Blocking` columns. |
| Duplication / simplification | Source reading of the changed lines | ANALYSIS-001, ANALYSIS-002, ANALYSIS-003 | The guard `if ($words.Count -eq 0)` in `Get-Format0Outcome` is redundant (the script runs without strict mode, so `$w[0]` of an empty array is `$null` and no rule matches; trial M18), but it is one clear line; no finding. |
| Performance | Not applicable | The migration runs once per change on tables of at most about 50 rows | Not performed. |

### Edge probes

Run states (input -> outcome):

| Input | Outcome | Listed |
| --- | --- | --- |
| empty cell | `not recorded` | no |
| `-`, `—` | `not recorded` | yes |
| `handed-off`, `Handed  Off` | `handed off` | no |
| `handedoff`, `off handed` | `not recorded` | yes |
| `RETURNED (DONE)`, `Accepted.`, `  returned  `, `1. returned` | `handed off` | no |
| `not handed off` | `handed off` | no |
| `never returned`, `done`, `awaiting-verification`, `réturned` | `not recorded` | yes |
| `returned; blocked on review` | `partial` | no |
| `cancelled: never started, partial plan` | `partial` | no |
| `canceled` | `stopped: PM` | no |
| `assigned; partial`, `reserved-for QA`, `running?` | `running` | no |
| `returned (done: no blockers, unblocked)` | `handed off` | no |

Finding statuses (input -> new status):

| Input | New status | Counted as | Listed as |
| --- | --- | --- | --- |
| `-`, `--`, `—`, `(verified)`, `deferred-later` | unchanged | open | counted as open |
| `awaiting-verification (QA-002)` | `awaiting-verification` | open | shortened |
| `awaiting-user-decision: wait` | `awaiting-user-decision` | open | shortened |
| `Duplicate of X` | `duplicate` | duplicate | shortened |
| `verified.` | `verified` | verified | shortened |
| `reported, then fixed` | `reported` | open | shortened |
| `Verified` | `Verified` (case kept, as before the change) | verified | not listed |

`not handed off` gives `handed off`, and `réturned` is split at the accented letter. Neither text is in the five older ledgers, and the design accepts word reading with the PM's check of the old text. No finding.

The probe also shows that a ledger with no "Current orchestrator" section gives two items for it (ANALYSIS-003).

### Mutation trials

Each trial changes one thing in the scratch copy of `scripts/crew.ps1` and runs `tests/Migrate.Tests.ps1` (25 tests) in a new `pwsh` process. The unchanged copy passes 25 of 25.

| Trial | Change | Result |
| --- | --- | --- |
| M01 | `running` rule moved after `handed off` | killed: 'reads older run states by their words' |
| M02 | `running` rule reads any word, not the first word | survived |
| M03 | `blocked` removed from the `partial` rule | killed |
| M04 | `canceled` spelling removed | survived |
| M05 | `handed off` clause removed | killed |
| M06 | `handed off` matched as the one word `handed` | survived (same result on all real values) |
| M07 | `accepted` removed | killed |
| M08 | no `ToLowerInvariant()` | survived: equivalent. `-split`, `-contains` and `-match` do not look at case in PowerShell |
| M09 | `stopped: PM` rule moved after `handed off` | survived |
| M10 | `partial` rule moved after `handed off` | killed |
| M11 | status first word: letters only, no hyphens | survived |
| M12 | shortened status not written in the row | killed: 'reads a finding status by its first word' |
| M13 | shortened statuses not listed | killed |
| M14 | no first-word reading | killed |
| M15 | missing sections listed from the hash table, as before the change | killed: 'lists the missing sections in the same order on every run' |
| M16 | section order reversed | killed |
| M17 | old Runs summary line | survived (ANALYSIS-001) |
| M18 | empty-words guard removed | survived: equivalent (no strict mode) |
| M19 | shortened status keeps its case | survived (minor: a status known as a whole also keeps its case) |

The tests fail on each broken rule that the real values of the design use (M01, M03, M05, M07, M10, M12-M16). Four survivors are real gaps of the rules that the doc states (M02, M04, M09, M11; see ANALYSIS-005).

## Findings

### ANALYSIS-001: The new per-outcome Runs summary line is not in the design and no test reads it

- Severity: suggestion
- Related task / requirement: 1.1; "A migration fills what it can read"
- Locations: `scripts/crew.ps1:719-721` at the reviewed identity
- Observation: The Runs line that `crew migrate` prints changed from `<n> run(s), <r> running, <n-r> not recorded` to `<n> run(s), <r> running, <count> <outcome>, ...`. The design and the tasks do not ask for it. It fits the spec: the spec and `docs/ledger.md` describe the ledger file and the "Not read" line, not this console line, and the line uses only outcome values of the ledger format's outcome table. After this change the old line would be wrong (it called every non-running run `not recorded`), so a change was needed. But: (1) no test asserts the line (trial M17: the old line passes every Migrate test); (2) the other outcomes come in the alphabetical order of `Group-Object` (`handed off, not recorded, partial, stopped: PM`), not in the order of the outcome table; (3) `running` is counted twice, once with `Where-Object` (always printed, also `0 running`) and once in the groups, where it is filtered out.
- Proposed improvement and benefit: Keep the line; the PM used it in the 1.2 check. Add one assertion to the test 'reads older run states by their words', for example `Runs: 20 run(s), 6 running, 7 handed off, 1 not recorded, 5 partial, 1 stopped: PM.` Optionally record the line in the handoff or the History entry as an accepted extra. A fixed outcome order is not needed: the sort is stable.
- Behavior-preservation risks: none; output only.
- Evidence type: source observation; mutation trial M17.
- Verification / measurement plan: the new assertion fails when line 721 is reverted to the old text.
- Relationship: none

### ANALYSIS-002: The older section names now live in two variables

- Severity: suggestion
- Related task / requirement: 1.1; "The same order on every run"
- Locations: `scripts/crew.ps1:61` (`$Format0Sections`, a hash table), `scripts/crew.ps1:73-74` (`$Format0SectionOrder`), `scripts/crew.ps1:769`
- Observation: The fix adds a second list of the same three names so that line 769 has a fixed order. A new section name must now be added in two places, and the two can disagree.
- Proposed improvement and benefit: Make `$Format0Sections` an `[ordered]@{ ... }` in the order Orchestrator, Runs, Findings, loop over `$Format0Sections.Values` at line 769, and remove lines 73-74. One copy of the rule; 2 lines fewer.
- Behavior-preservation risks: line 676 also reads `$Format0Sections.Values` for a lookup; an ordered dictionary gives the same values. The keyed reads (`$Format0Sections.Runs` and the others) work the same on an ordered dictionary.
- Evidence type: source observation; trials M15 and M16 show that the tests pin the order, so the refactor is safe to check.
- Verification / measurement plan: the Migrate tests pass, and trial M15 (loop over an unordered hash table) still fails them.
- Relationship: none

### ANALYSIS-003: A missing "Current orchestrator" section gives two "Not read" items

- Severity: suggestion
- Related task / requirement: 1.1 (the "Not read" line); found in code that the change touches, not caused by it
- Locations: `scripts/crew.ps1:699` and `scripts/crew.ps1:769-771`
- Observation: When the older ledger has no "Current orchestrator" section, line 699 adds `section 'Current orchestrator': no known field` and line 770 adds `section 'Current orchestrator' was not found`. The edge probe printed both. The base `c91f0c4` does the same. "Assignments and reservations" and "Summary" add their own item only when the section exists (`if ($src)`), so the three sections are handled in two ways.
- Proposed improvement and benefit: At line 699, add the item only when `$src` is set, as the Runs and Findings branches do. One message for one cause.
- Behavior-preservation risks: no test reads `no known field`. A section that exists with no known field still gives its item.
- Evidence type: source observation; edge probe output.
- Verification / measurement plan: the test 'lists the missing sections in the same order on every run' can assert the whole "Not read" line.
- Relationship: none

### ANALYSIS-004: Bell Tower's Source and Blocking columns are not read

- Severity: suggestion
- Related task / requirement: proposal "Why" (the pilot should show the tool working); not in the design's scope
- Locations: `scripts/crew.ps1:69-72` (`$Format0FindingColumns`); Bell Tower `reports/findings.md` of the three open changes (read only)
- Observation: The Summary tables of all three Bell Tower changes use the headings `Source` and `Blocking`, not `Source report(s)` and `Blocking decision`. `crew migrate` lists `Summary column 'Source'; Summary column 'Blocking'` and writes `not recorded` in the Source and Blocking cells of all 14 migrated Bell Tower findings. The values are kept under "Before format 1", and the "Not read" line names the columns, so nothing is lost or silent. The rows are all closed or deferred (open 0).
- Proposed improvement and benefit: The PM decides: (a) accept it for the pilot and fill the cells by hand, or (b) let a new column take any of a short list of older headings, for example `'Source' = @('Source report(s)', 'Source')` and `'Blocking' = @('Blocking decision', 'Blocking')`, with `ConvertTo-NewRows` taking the first heading that the table has. Option (b) is about 5 lines and one test.
- Behavior-preservation risks: option (b) changes which headings count as read, so the "Not read" column items change for such tables.
- Evidence type: measured result (`crew migrate` on copies outside every repository).
- Verification / measurement plan: for option (b), a Migrate test with `Source` and `Blocking` headings, and a new run on copies of Bell Tower's three changes with no `Summary column` item.
- Relationship: none

### ANALYSIS-005: Four rules that `docs/ledger.md` states have no test

- Severity: suggestion
- Related task / requirement: 1.1 ("a Migrate test for each scenario"); "A migration reads older run states and statuses by their words"
- Locations: `tests/Migrate.Tests.ps1:192-222` (the tests 'reads older run states by their words' and 'reads a finding status by its first word'); `scripts/crew.ps1:77-80`, `scripts/crew.ps1:746`
- Observation: The tests cover every scenario of the spec and every real value of the design's Context table. But the mutation trials show that these parts of the documented rules can break with all tests passing: rule 1 reads only the first word (M02); rule 3 comes before rule 4 (M09); rule 3 takes `canceled` (M04); the first word of a status can hold hyphens (M11). No real value of the five older ledgers depends on them today, so this is not a defect of the migration.
- Proposed improvement and benefit: Either add 3 rows and 1 status to the two tests, or remove what nothing uses. Rows: `returned; assigned to QA next` -> `handed off` (M02); `cancelled before it was handed off` -> `stopped: PM` (M09); `canceled` -> `stopped: PM` (M04). Status: `awaiting-verification (QA-002)` -> `awaiting-verification`, listed as shortened (M11). Under the scope of robustness, the `canceled` spelling is a safeguard for a value that no older ledger has; removing it from the code and from rule 3 of `docs/ledger.md` is the smaller option (one clause and two words).
- Behavior-preservation risks: none for the tests. Removing `canceled` changes rule 3 in the doc and the code together.
- Evidence type: measured result (mutation trials M02, M04, M09, M11).
- Verification / measurement plan: run the four trials again; each must fail at least one Migrate test.
- Relationship: none

## Re-verification

Not applicable: first analysis of this change.

## Assessment and limitations

The change does what tasks 1.1 and 1.2 ask. The five state rules, the first-word status reading and the fixed section order agree in the code, `docs/ledger.md`, design decisions 1-3 and the spec delta. The full suite (116) and `build.ps1 -Verify` pass. A run on copies of the real older ledgers gives the handoff's lines, with no mapped value listed.

No finding blocks the change. All five findings are suggestions:

- ANALYSIS-001: the new Runs summary line fits the spec and the ledger format (it is console output and uses outcome values of the format) but has no test.
- ANALYSIS-002: two copies of the older section names.
- ANALYSIS-003: two "Not read" items for one missing "Current orchestrator" section (older behavior).
- ANALYSIS-004: decision for the PM before step 5: Bell Tower's `Source` and `Blocking` columns are not read.
- ANALYSIS-005: four documented rule details have no test.

Limitations: the mutation trials ran on a scratch copy of `scripts/`, `templates/` and the one test file, outside the repository; the copy is deleted. Bell Tower and WorkLog were only read; their change folders were copied to a temporary folder outside every repository and the copies are deleted. No performance measurement (not needed). No file in the repository was written except this report.
