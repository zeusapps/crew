# Handoff: Build 2 (fix round 1)

Result: ANALYSIS-001 to ANALYSIS-005 fixed, awaiting independent verification. Nothing committed; no box ticked.

- 001: test 'reads older run states by their words' asserts `Runs: 23 run(s), 6 running, 8 handed off, 1 not recorded, 5 partial, 3 stopped: PM.`
- 002: `$Format0Sections` is `[ordered]`; `$Format0SectionOrder` removed; "was not found" loop reads `.Values`.
- 003: a missing "Current orchestrator" gives one item (`elseif ($src)` on the "no known field" item). The order test checks it.
- 004: `$Format0FindingColumns` takes lists of headings (`Source report(s)`, `Source`; `Blocking decision`, `Blocking`); `ConvertTo-NewRows` takes the first one the table has. New test with Bell Tower headings, and with both headings (the newer wins). `docs/ledger.md` has one new sentence.
- 005: tests for rule 1 first word only, rule 3 before rule 4, `canceled`, and `awaiting-verification (QA-002)`.
- Changed: `scripts/crew.ps1`, `tests/Migrate.Tests.ps1`, `docs/ledger.md`, generated copies in `plugin/` and `codex/` (build).
- Checks: full Pester 117 passed, 0 failed (one run); `build.ps1` built; `build.ps1 -Verify` up to date (54 files); no `testResults.xml`.
- Bell Tower copies (3 changes, temporary, deleted): findings with `not recorded` in Source or Blocking: 0 of 14; no `Summary column` item in "Not read". Runs: 13, 6, 7 runs, none `not recorded`.
- Identity: `head=c91f0c4 baseline=c91f0c4 files=7 diff=cfba79f52073 untracked=0/e3b0c44298fc`
