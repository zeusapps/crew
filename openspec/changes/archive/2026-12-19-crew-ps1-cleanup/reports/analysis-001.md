# Analysis report: crew-ps1-cleanup / Analysis 1 (milestone review of Build 1)

## Review target

- Reviewer / role: Claude Code subagent / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code (version 2.1.353 as the ledger records it; I did not observe it myself) / auto mode / `claude-opus-5-5`, effort high
- Date: 2026-12-19 21:56 UTC
- Change root / assignment: `openspec/changes/crew-ps1-cleanup` / Analysis 1
- Task and requirement references: tasks 1.1-1.4 ([tasks.md](../tasks.md)); design decisions 1-4 ([design.md](../design.md)); ANALYSIS-023, 024 and 025 from `openspec/changes/archive/2026-12-19-adopt-ledger-format/reports/analysis-002.md`
- Scope and relevant neighboring paths: `scripts/crew.ps1` (tables, ledger helpers, `Invoke-Migrate`, `Test-Ledgers`), `tests/Migrate.Tests.ps1`, `tests/Check.Tests.ps1`, the generated copies `plugin/bin/crew.ps1` and `codex/crew/bin/crew.ps1`; neighbors `templates/ledger.md`, `.gitattributes`
- Baseline commit: `68dae26`
- Implementation identity (before): `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 68dae26 -Paths scripts,tests,plugin/bin,codex/crew/bin` gives HEAD `68dae26b6f58…`, manifest `M codex/crew/bin/crew.ps1`, `M plugin/bin/crew.ps1`, `M scripts/crew.ps1`, `M tests/Check.Tests.ps1`, `M tests/Migrate.Tests.ps1`, tracked diff SHA-256 `7671e19a5af87c6bb72589ec132846054c3b339e26274cedd3594e77e411a00a`, no untracked files. Summary: `head=68dae26 baseline=68dae26 files=5 diff=7671e19a5af8 untracked=0/e3b0c44298fc`
- Before/after identity: after the analysis the same command gave `head=68dae26 baseline=68dae26 files=5 diff=7671e19a5af8 untracked=0/e3b0c44298fc`, the same as before. Every trial ran in a copy of the repository in the session temp folder, and that copy has been deleted.
- Prior reports / rechecked findings: none for this change

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| ANALYSIS-023 (two status tables) | Read the diff and `scripts/crew.ps1:61-66`, `:483-495` | `$FindingGroups` and the `switch` are gone. `$FindingSlots` holds the five slots that decision 1 names. `$counts[$slot]++` gives the counts, and `Group = [Math]::Min($slot, 2)` gives the sort group. An unknown status gets slot 0 and is still added to `$unknown` | Removed as decision 1 describes. The status list exists only once now |
| ANALYSIS-024 (two copies of "is the ledger current") | Read `scripts/crew.ps1:266-271`, `:386-400`, `:532-543`; searched for `` TrimEnd("`r") `` | `Get-LedgerState` is the only place with the comparison (`-ceq`). Migrate and check both call it. No `` TrimEnd("`r") `` is left in `crew.ps1`. Migrate's `^Ledger format: (\d+)$` check stays at `:388` and runs before the helper. `Test-Ledgers` has no such check, so `crew check` fails in no new case | Removed as decision 2 describes. See the notes on the helper and ANALYSIS-002 |
| ANALYSIS-025 (repeated Check test) | Read the diff; trial in a copy (below) | The 7 lines of "treats ledger as a reserved template name" are removed. The loop test (`tests/Check.Tests.ps1:214-226`) still covers `ledger`, and exit code 1 for a shadowed template is still checked at `:116-121` | Removed as decision 4 describes |
| Task 1.4 trial (the PM's new wording) | In a copy of the repository, took `'ledger'` out of `$CrewNames.template` and ran `Invoke-Pester -Path tests/Check.Tests.ps1` | `passed 28, failed 1`. The one failure was "treats every role and template that the build makes as a shadowed name": `Expected regular expression '\.agents/templates/ledger\.md: .*name of a Crew template' to match …` | Passed: only the loop test fails |
| Task 1.1 test: strength against changes to the table | In the copy, made four changes to `crew.ps1` one at a time and ran `tests/Migrate.Tests.ps1` after each | `dismissed = 2` and `duplicate = 3` each failed only the new test, on its count line. `Group = $slot` (no `Min`) failed only the new test, on the order of the IDs. `deferred = 2` failed the new test and "maps the findings, open first, with the counts" | Passed: the new test catches each change, on both the counts and the order |
| Task 1.1 test on the old code | In the copy, put `scripts/crew.ps1` from `68dae26` back and ran `tests/Migrate.Tests.ps1` | `passed 22, failed 0` | Confirms the developer's claim that the test passes on the code before the refactor |
| Removing the `TrimEnd` calls: CRLF and other line endings | In the copy, used both the build's `crew.ps1` and the one from `68dae26`, with an LF and with a CRLF `templates/ledger.md`. Ran `crew check` and `crew migrate` on 7 `ledger.md` files | LF, CRLF, one line with LF, one line with CRLF, one line with no newline: both versions call the ledger current, and so does a template with either line ending. A line with a trailing space: neither version does. A file that is just the version line followed by a lone `\r`: the old code says current, the new code warns (check) or refuses with exit 1 (migrate) | Same result for every input that Crew, Git (`.gitattributes`: `* text=auto eol=lf`) or an LF or CRLF editor writes. It differs for one malformed input, and by reading the code, for `\r\r\n` too. See ANALYSIS-002 |
| `Get-LedgerState` name and shape | Inspection | The name uses an approved verb and says what the function returns. It returns `[pscustomobject]@{ First; Current }`: migrate uses both fields, and check uses `Current`. Decision 2's text says the helper takes only the reports folder. The developer also passes `$Version` (the template's first line). Both callers need that line anyway: migrate checks its form and prints it, and reading it once is enough. If the helper read the template itself, migrate would read the template twice and still need the line | Good. The only rule left in both callers is "the template's first line is the version", `$template[0]` and `(Get-KitTemplateLines)[0]`. That is one indexing step, and moving it would make the code no simpler. Note: `Invoke-Migrate` now has a `$state` variable for the ledger state (`:395`), and the run converter in the same function has its own local `$state` (`:457`). The converter runs in a child scope (`& $Convert`, `:347`), and `$state` is not read after `:397`, so nothing goes wrong. This is a readability note, not a finding |
| New duplication, complexity or drift | Read the whole diff; searched the repository, archive excluded, for `FindingGroups`, `Get-LedgerState`, `counted as open` and `finding\(s\)` | No other code or doc names the old table. The new test repeats a check that an existing test already makes. See ANALYSIS-001. The new test also adds coverage: before it, no test checked the stdout line "N finding(s): …" | ANALYSIS-001 |
| Generated copies and full checks | `pwsh -File scripts/build.ps1 -Verify` and `Invoke-Pester -Path tests` (Pester 6.3.0), run in the copy | `Up to date: 32 generated files.` Pester passed 73 and failed 0 (Build 15, Check 29, Install 7, Migrate 22) | Passed |
| Performance | Inspection | A hash lookup now replaces the hash lookup plus the `switch`. The helper reads the same file as before | Not applicable |

## Findings

### ANALYSIS-001: The new Migrate test repeats an assertion of an existing test

- Severity: suggestion
- Related task / requirement: 1.1; design decision 3
- Locations: `tests/Migrate.Tests.ps1:188`; `tests/Migrate.Tests.ps1:156`; also `:145` and `:147` compared with `:185` and `:187`
- Observation: `:188` checks for `finding status\(es\) counted as open: resolved`, which is the same message, for the same unknown status, that `:156` ("lists what it did not read") already checks. The new test's count line and order (`:185`, `:187`) also cover everything that `:145` and `:147` check in "maps the findings, open first, with the counts". In the mutation trials, three of the four changes failed only the new test, and the fourth failed both.
- Proposed improvement and benefit: remove line `:188` (1 line). The message is still checked at `:156`, and the new test still shows that `resolved` is counted as open (the count line) and keeps its place in the order (the IDs). Keep `:145` and `:147` in this change, because decision 3 and the risks section of the design say the existing tests stay unchanged.
- Behavior-preservation risks: none. Removing it only removes an assertion, and the same assertion runs in another test.
- Evidence type: source observation, plus the mutation trials measured above
- Verification / measurement plan: `Invoke-Pester -Path tests/Migrate.Tests.ps1` passes. The `dismissed = 2` mutation still fails the new test.
- Relationship: none

### ANALYSIS-002: With the `TrimEnd` calls gone, a ledger whose first line ends in a lone `\r` is no longer current

- Severity: suggestion
- Related task / requirement: 1.3; design decision 2 and the Context section ("no line that these functions return ends in `\r`"); the proposal's "No output, exit code or file that `crew` writes changes"
- Locations: `scripts/crew.ps1:260-264` (`Get-FirstLine` splits on `` `r?`n ``); `:268-271`
- Observation: `Get-FirstLine` removes one `\r` only when an `\n` follows it. So a first line still ends in `\r` in two cases: the file ends in a lone `\r` (measured: `Ledger format: 1` followed by `\r` and nothing else), and a line ends in `\r\r\n` (by reading the code: the old `TrimEnd` removed every trailing `\r`). For these inputs the old code said the ledger was current. Now `crew check` warns, and `crew migrate` exits 1 with "starts with …, not …". For LF and CRLF ledgers and templates, the measured results are the same as before.
- Proposed improvement and benefit: change no code. Neither input comes from Crew, from Git with this repository's `eol=lf`, or from an LF or CRLF editor. When the orchestrator triages, it can record that the claim "does nothing" holds for LF and CRLF files only, so the change's record is accurate. A test for these inputs would guard a path that the single user does not hit.
- Behavior-preservation risks: a hand-edited or doubly converted ledger would now get a warning and a refused migrate where it used to pass. The message names the file, so the user can fix it. No data is lost.
- Evidence type: measured result (lone `\r`); source observation (`\r\r\n`)
- Verification / measurement plan: none needed beyond the trial above, unless the orchestrator wants the old behavior back. In that case, `Get-FirstLine` would split on `` `r*`n `` and trim the end, in one place.
- Relationship: none

## Re-verification

None. This is the first analysis of this change.

## Assessment and limitations

Build 1 removes ANALYSIS-023, 024 and 025 as design decisions 1, 2 and 4 describe. Each rule is now in one place: `$FindingSlots`, `Get-LedgerState`, and the loop test. Migrate keeps its version-line check. The comparison is still case-sensitive. The developer's choice of helper shape (it is passed the template's first line) is the right one. The build adds no complexity. Its one new duplication is a single assertion in a test (ANALYSIS-001). The trial that the PM reworded for task 1.4 shows what it should: with `ledger` taken out of `$CrewNames`, only the loop test fails, 1 of 29. The task 1.1 test catches each change to a slot that I tried, and also a sort that drops `Min`. It passes on the code before the refactor. The `TrimEnd` removal is safe for every line ending that the user's tools write. The one difference it makes is for malformed input (ANALYSIS-002).

Neither finding blocks the change. I did not run anything on macOS. The CRLF trials ran on Windows only, but the code paths do not depend on the platform (`[System.IO.File]::ReadAllText` and a regex split). I did not test `\r\r\n`; that result is from reading the code. I did not read `qa-001.md`, which QA is writing at the same time. No unexpected writes: the identity was the same before and after. My only write in the repository is this report.
