# Handoff: Build 1 (tasks 1.1, 1.2)

Result: done. Tasks not ticked, nothing committed.

Changed: `scripts/crew.ps1` (ordered state rules, first-word statuses, fixed "Not read" order), `tests/Migrate.Tests.ps1` (3 new tests with the Context table values; 1 expectation changed: `returned` now gives `handed off`), `docs/ledger.md`, generated `plugin/docs/ledger.md` (build).

Run summary line now counts each outcome, for example `42 run(s), 18 running, 20 handed off, 1 not recorded, 3 partial`.

Checks: Pester full run passed (see return block); `build.ps1` built 54 files; `build.ps1 -Verify` passed; no `testResults.xml` left.

## Last check of 1.2: `crew migrate` on copies outside every repository (copies deleted)

Bell Tower `reassert-session-background`:
- Runs: 13 run(s), 0 running, 7 handed off, 4 partial, 2 stopped: PM.
- Findings: 7 finding(s): open 0, deferred 3, verified 2, dismissed 1, duplicate 1.
- Not read: section 'User decisions'; section 'Orchestrator notes (paused 2026-12-08, usage limit)'; section 'Live investigation (2026-12-19, orchestrator, read-only)'; section 'Completion assessment (2026-12-19)'; section 'Installed check, task 3.2 (in progress, 2026-12-19)'; Summary column 'Source'; Summary column 'Blocking'; finding status(es) shortened to their first word: duplicate of ANALYSIS-040.

Bell Tower `release-0-2-2`:
- Runs: 6 run(s), 0 running, 5 handed off, 1 partial.
- Findings: 3 finding(s): open 0, deferred 0, verified 2, dismissed 1, duplicate 0.
- Not read: section 'User decisions'; section 'Completion assessment'; Summary column 'Source'; Summary column 'Blocking'.

Bell Tower `share-state-file-reads`:
- Runs: 7 run(s), 0 running, 6 handed off, 1 partial.
- Findings: 4 finding(s): open 0, deferred 1, verified 2, dismissed 0, duplicate 1.
- Not read: section 'User decisions'; section 'Completion assessment'; Summary column 'Source'; Summary column 'Blocking'; finding status(es) shortened to their first word: deferred (known limitation in design.md), duplicate of ANALYSIS-001.

WorkLog `extract-dashboard-shell`:
- Runs: 42 run(s), 18 running, 20 handed off, 1 not recorded, 3 partial.
- Findings: 11 finding(s): open 0, deferred 1, verified 10, dismissed 0, duplicate 0.
- Not read: section 'Current state'; section 'Finding details and history'; section 'Completion assessment'; 1 run state(s) taken as 'not recorded', 1 different, for example: implementation released.

No Bell Tower run state or status is listed that the design table maps. The WorkLog `implementation released` stays listed, as the design says.
