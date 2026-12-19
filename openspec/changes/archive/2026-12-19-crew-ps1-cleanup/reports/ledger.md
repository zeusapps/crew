Ledger format: 1

# Ledger: crew-ps1-cleanup

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-19 22:02
- Stage: 6. Close done: merged and archived
- Target: branch `change/crew-ps1-cleanup`, `68dae26` + `files=5 diff=7671e19a5af8 untracked=0/e3b0c44298fc`
- Waiting for the user: nothing
- Next: plan step 3 and stop at gate A

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `0f6a6115-4a06-4683-b957-4a19955156b6`
- Since (UTC): 2026-12-19 21:00
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-19 21:00 | "do the cleanup first", before step 3 | Planning starts |
| 2026-12-19 21:40 | Gate A: "approved, commit the plan and start build 1" | The plan is committed and Build 1 starts |
| 2026-12-19 22:00 | Gate B: "yes, please" to pushing the branch and fast-forwarding `main` | Task 2.1, push and merge |
| 2026-12-19 22:02 | "yes, archive it" | The change is archived |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.353 / sonnet | none | Tasks 1.1-1.4 | `68dae26`, `files=0` | 2026-12-19 21:41 | 2026-12-19 21:46 | handed off | `scripts/crew.ps1`, `tests/Migrate.Tests.ps1`, `tests/Check.Tests.ps1`, generated files; handoff in History | none |
| QA 1 | qa | Claude Code 2.1.353 / sonnet | none | Milestone: tasks 1.1-1.4 | `68dae26` + `files=5 diff=7671e19a5af8 untracked=0/e3b0c44298fc` | 2026-12-19 21:48 | 2026-12-19 21:52 | handed off | [`qa-001.md`](qa-001.md) | QA-001-020 (used 001) |
| Analysis 1 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Milestone: tasks 1.1-1.4 | same as QA 1 | 2026-12-19 21:48 | 2026-12-19 21:57 | handed off | [`analysis-001.md`](analysis-001.md) | ANALYSIS-001-020 (used 001-002) |

## Findings

Open 0 · deferred 2 · verified 0 · dismissed 1 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| QA-001 | [`qa-001.md`](qa-001.md) | none (existing behavior) | suggestion | no | deferred | PM | |
| ANALYSIS-001 | [`analysis-001.md`](analysis-001.md) | 1.1 | suggestion | no | deferred | PM | |
| ANALYSIS-002 | [`analysis-001.md`](analysis-001.md) | 1.3 | suggestion | no | dismissed | PM | |


## History

### 2026-12-19 21:05 · Plan

- The change covers ANALYSIS-023, 024 and 025 from step 2's `analysis-002.md`. ANALYSIS-021 was fixed in step 2 (`assigned` is in the state table). ANALYSIS-022 waits for format 2, and ANALYSIS-026 is a documentation change, so both are non-goals.
- No behavior changes, so the change sets `skip_specs: true` and has no spec deltas.
- The PM added task 1.1: no existing test has a `dismissed` or `duplicate` finding, so the refactor of the status table could change those counts with no failure. The new test runs on the old code first.
- One task group, reviewed as one milestone by QA and the code analyzer, because `crew.ps1` is Crew's product code.

### 2026-12-19 21:46 · Build 1 hand-back

- Tasks 1.1 to 1.4 are written. `$FindingGroups` and the `switch` became one table, `$FindingSlots`, with five slots; the sort group is `[Math]::Min($slot, 2)`. The new helper `Get-LedgerState` takes the reports folder and the template's first line and returns the ledger's first line and whether it is current (`-ceq`). `Invoke-Migrate` and `Test-Ledgers` use it, migrate keeps its version-line check, and the three `TrimEnd` calls are gone. The repeated Check test is removed.
- Task 1.1: the new Migrate test passed on `crew.ps1` at `68dae26`, before the refactor (Migrate 22 of 22).
- Checks: Pester 73 passed, 0 failed (Build 15, Check 29, Install 7, Migrate 22), on Pester 6.3.0; `-Verify` passed. macOS not run.
- Task 1.4's trial as planned does not show what it should: with `templates/ledger.md` renamed, `crew check` throws because the ledger template is missing, so the loop test fails with 25 other Check tests. The fault is in the plan's check, not the build. The PM rewords task 1.4: in a temporary copy, take `ledger` out of the template names in `$CrewNames`; the loop test fails and no other test does. Analysis 1 runs that trial.
- PM check: the identity matches the hand-back, Pester 73 passed, `-Verify` passed, and the diff of `crew.ps1` and `Check.Tests.ps1` is what design decisions 1, 2 and 4 describe.

### 2026-12-19 21:59 · Review and triage

- QA 1: no defects. In disposable folders, the script at `68dae26` and the target gave the same count line, order, written files and exit codes for an older ledger with every status (LF and CRLF), a current ledger, a first line that differs only in case, a CRLF current ledger, and a missing ledger. Pester 73 passed, `-Verify` passed, hygiene passed. macOS not run.
- Analysis 1: the three duplications are gone as decisions 1, 2 and 4 describe. Task 1.4's reworded trial: with `ledger` out of `$CrewNames`, only the loop test failed (Check 28 of 29). The new Migrate test failed for each slot change tried (`dismissed = 2`, `duplicate = 3`, sort by slot without `Min`) and passed on the `68dae26` script.
- QA-001: deferred. The order of the "was not found" items in migrate's "Not read" line varies between runs, in the old script too. A fix changes output, which this change promises not to do. Follow-up F-1.
- ANALYSIS-001: deferred. The new Migrate test repeats one assertion ("counted as open: resolved") that an existing test already makes. Harmless; follow-up F-2.
- ANALYSIS-002: dismissed. A ledger whose first line ends in a lone `\r` was current before and is not now. No tool writes such a file, and LF and CRLF files, the only ones in use, behave as before. The design's statement that the `TrimEnd` calls did nothing holds for LF and CRLF files only; this entry records the correction.
- Every finding is a suggestion, so there is no fix round.

### 2026-12-19 22:00 · Acceptance

- PM checks on the final tree: identity `68dae26` + `files=5 diff=7671e19a5af8 untracked=0/e3b0c44298fc`, the same as both reviews before and after; Pester 73 passed, 0 failed; `build.ps1 -Verify` up to date with 32 files; `openspec validate --all --strict` passed; the hygiene search over the diff from `68dae26` and the change's files found nothing.
- The proposal's promise of no output change has evidence from QA 1's old-versus-new trials, and the guard of the status table from Analysis 1's slot trials. `crew` is a command-line tool, so those trials are the look at the running app.
- Tasks 1.1 to 1.4 are ticked. Task 2.1 is done at closing, after the merge.

### 2026-12-19 22:02 · Closing

- Task 2.1 is done: the roadmap shows this change done and lists the fixed order of the "Not read" items (F-1) as a new small change. F-2 waits for the next change that edits the Migrate tests.
- The user approved the push and the merge, and then the archive. The change has no spec deltas (`skip_specs: true`), so the archive writes no specs.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| F-1 | QA-001: give the "Not read" items of `crew migrate` a fixed order, with a test | `docs/roadmap.md`, small changes |
| F-2 | ANALYSIS-001: drop the repeated assertion in the new Migrate test | the next change that edits `tests/Migrate.Tests.ps1` (ledger format 2) |

## Completion

- Current reports: [`qa-001.md`](qa-001.md), [`analysis-001.md`](analysis-001.md), both on the target above
- Acceptance: passed on Windows (see History, 22:00)
- Findings: 2 deferred (QA-001, ANALYSIS-001), 1 dismissed (ANALYSIS-002); none open
- Gaps not verified: macOS
- Commit: acceptance `396272c` and the closing commit on branch `change/crew-ps1-cleanup`, merged into `main` by fast-forward on 2026-12-19, and its CI run: not run (this repository has no CI workflow)
- OpenSpec tasks: 1.1 to 2.1 done
