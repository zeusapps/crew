Ledger format: 1

# Ledger: switchyard-fixes

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-22 20:39
- Stage: 6. Close
- Target: `head=e229a34 baseline=6dc48c2 files=26 diff=0dca2560aab8 untracked=0/e3b0c44298fc`
- Waiting for the user: nothing
- Next: nothing; the change is archived

## Current orchestrator

- Client / version: Claude Code 2.1.356
- Session identity: `46630234-6dc7-4b90-bf5e-c78ae94cc6a9`
- Since (UTC): 2026-12-22 20:12
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-22 | "can you propose the aggregated fix?" | One change for the four small changes from Switchyard's adoption, in place of one for each |
| 2026-12-22 | Tests must be headless, "since sometimes i see tests are running visible instances of the app" | The headless rule and the visible checks were added to the plan |
| 2026-12-22 20:12 | Gate A: "okay" to the plan with the headless addition | Commit the plan on the change branch and build groups 1 to 3. No push and no merge |
| 2026-12-22 20:39 | Gate B: "you can archive. and commit and push", as the answer to the question about push and merge | Push the branch, merge into `main`, archive, and push `main`. The deferred suggestions stay deferred |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Group 1: tasks 1.1, 1.2 | `6dc48c2` | 2026-12-22 20:13 | 2026-12-22 20:14 | handed off | hand-back in History | none |
| Build 2 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Group 2: task 2.1 | `6dc48c2` + `diff=3ecc0199a306` | 2026-12-22 20:15 | 2026-12-22 20:16 | handed off | hand-back in History | none |
| Build 3 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Group 3: tasks 3.1, 3.2 | `6dc48c2` + `diff=40dc9931d268` | 2026-12-22 20:16 | 2026-12-22 20:17 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Final review, tasks 1.1-3.2; the full Pester suite | `6dc48c2` + `diff=eaa6b3fa19e7` | 2026-12-22 20:17 | 2026-12-22 20:25 | handed off: 9 findings | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code 2.1.356 / claude-opus-5-6, effort high | none | Final review, tasks 1.1-3.2; targeted tests only | `6dc48c2` + `diff=eaa6b3fa19e7` | 2026-12-22 20:17 | 2026-12-22 20:21 | handed off: 7 findings | `analysis-001.md` | ANALYSIS-001-020 |
| Fix 1 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Fix round 1: QA-001 to QA-004, ANALYSIS-001 to ANALYSIS-004 | `6dc48c2` + `diff=eaa6b3fa19e7` | 2026-12-22 20:25 | 2026-12-22 20:27 | handed off | hand-back in History | none |
| QA 2 | qa | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Recheck of QA-001 to QA-004 and regression; the full Pester suite | `6dc48c2` + `diff=0dca2560aab8` | 2026-12-22 20:27 | 2026-12-22 20:36 | handed off: 4 verified, 0 new | `qa-002.md` | QA-021-030 |
| Analysis 2 | code-analyzer | Claude Code 2.1.356 / claude-opus-5-6, effort high | none | Recheck of ANALYSIS-001 to ANALYSIS-004 and regression | `6dc48c2` + `diff=0dca2560aab8` | 2026-12-22 20:27 | 2026-12-22 20:36 | handed off: 4 verified, 0 new | `analysis-002.md` | ANALYSIS-021-030 |

## Findings

Open 0 · deferred 5 · verified 8 · dismissed 0 · duplicate 3

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| QA-007 | [QA 1](qa-001.md) | 1.1 | suggestion | no | deferred | unassigned | n/a |
| QA-008 | [QA 1](qa-001.md) | 1.1 | suggestion | no | deferred | unassigned | n/a |
| ANALYSIS-005 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | no | deferred | unassigned | n/a |
| ANALYSIS-006 | [Analysis 1](analysis-001.md) | 1.1, 1.2, 3.1 | suggestion | no | deferred | unassigned | n/a |
| ANALYSIS-007 | [Analysis 1](analysis-001.md) | 1.2 | suggestion | no | deferred | unassigned | n/a |
| QA-005 | [QA 1](qa-001.md) | 1.1 | suggestion | no: see ANALYSIS-002 | duplicate | none | n/a |
| QA-006 | [QA 1](qa-001.md) | 3.1 | suggestion | no: see ANALYSIS-004 | duplicate | none | n/a |
| QA-009 | [QA 1](qa-001.md) | 1.1, 1.2 | suggestion | no: see ANALYSIS-001 | duplicate | none | n/a |
| QA-001 | [QA 1](qa-001.md) | 1.1, 3.1, 3.2 | warning | yes: two answers for a visible check in the platform checks | verified | Fix 1 | [QA 2](qa-002.md) |
| QA-002 | [QA 1](qa-001.md) | 1.2 | warning | yes: files of two overnight changes can mix | verified | Fix 1 | [QA 2](qa-002.md) |
| QA-003 | [QA 1](qa-001.md) | 1.1 | warning | yes: some records have no permitted commit | verified | Fix 1 | [QA 2](qa-002.md) |
| QA-004 | [QA 1](qa-001.md) | 1.2 | suggestion | yes: the PM role contradicts the requirement on visible checks in unattended work | verified | Fix 1 | [QA 2](qa-002.md) |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 1.1, 1.2 | warning | yes: stage 5 contradicts the headless rule | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 1.1 | warning | yes: an older profile cannot run its window checks | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 1.1 | warning | yes: with QA-003 | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-004 | [Analysis 1](analysis-001.md) | 3.1 | warning | yes: the example breaks the headless rule | verified | Fix 1 | [Analysis 2](analysis-002.md) |

## History

### 2026-12-22 20:13 · Plan approved, Build 1 assigned

- The plan was made with `openspec-propose` and revised with `openspec-update-change`. `openspec validate --strict` passes.
- The PM read Switchyard's records and test configuration. Its browser suite is headless already. The smoke test opens the real window. The PM did not watch a run, so the source of the windows that the user saw is not confirmed.
- Build 1 gets group 1.

### 2026-12-22 20:15 · Build 1 handed off, Build 2 assigned

- Build 1 wrote tasks 1.1 and 1.2. `build.ps1 -Verify` passed, and `tests/Build.Tests.ps1` passed (19 of 19). The full suite did not run; QA runs it.
- The PM read the whole diff of `roles/` against the delta and accepted it. The identity that the PM recorded is equal to the hand-off.
- Known limit: no rule says where a closing record goes after a merge with `commits.flow` `pull-request`. The delta does not ask for one.
- Build 2 gets group 2.

### 2026-12-22 20:16 · Build 2 handed off, Build 3 assigned

- Build 2 wrote task 2.1. `build.ps1 -Verify` passed. The PM read the diff and accepted it.
- Build 3 gets group 3.

### 2026-12-22 20:17 · Build 3 handed off, final review started

- Build 3 wrote tasks 3.1 and 3.2. `build.ps1 -Verify` and the test of the template and the example passed. The PM read both files and accepted them.
- Build 3 made two choices, and the PM accepts them. The example gives the window check the same kinds of change as the smoke test, because the source names none. The template's platform checks list the slow suite and not the visible checks.
- QA 1 and Analysis 1 review one target at the same time in one checkout. Only QA 1 runs the full Pester suite.

### 2026-12-22 20:25 · Triage of QA 1 and Analysis 1, fix round 1 assigned

- QA 1: the full Pester suite passed (156 of 156), and `build.ps1 -Verify`, `openspec validate --strict` and the hygiene search passed. Both reviewers recorded equal identities before and after.
- QA-001 to QA-003 and ANALYSIS-001 to ANALYSIS-004: fix. Each is a case with two answers or no answer in agreed behavior.
- QA-004: fix, although it is a suggestion. The text contradicts a requirement of the delta.
- QA-005, QA-006 and QA-009: duplicates of ANALYSIS-002, ANALYSIS-004 and ANALYSIS-001.
- QA-007, QA-008, ANALYSIS-005, ANALYSIS-006 and ANALYSIS-007: deferred as suggestions. The user sees them at gate B.
- The PM made the delta and the design clear for QA-001, QA-002, QA-003 and ANALYSIS-002. New in the plan: with `pull-request`, a record with no open change branch goes on a new branch from the base branch. The user sees this at gate B.

### 2026-12-22 20:27 · Fix 1 handed off, rechecks started

- Fix 1 changed `roles/pm.md`, `roles/workflow.md`, `roles/qa.md` and `templates/profile.md` for QA-001 to QA-004 and ANALYSIS-001 to ANALYSIS-004. The build check and the targeted tests passed.
- QA 2 and Analysis 2 recheck their own findings. Only QA 2 runs the full Pester suite.

### 2026-12-22 20:36 · Rechecks passed

- QA 2 verified QA-001 to QA-004. The full Pester suite passed (156 of 156). Analysis 2 verified ANALYSIS-001 to ANALYSIS-004. No new finding. Both recorded equal identities.
- The roadmap says that the change is built. Task 4.1 stays open until the user approves gate B.

### 2026-12-22 20:39 · Gate B approved, change closed

- The user approved push, merge and archive. Task 4.1 is done, and the five deferred findings are in the roadmap.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| ANALYSIS-005 | The slow suite runs also when the change cannot affect it | `docs/roadmap.md`, small changes |
| ANALYSIS-006 | About 150 words repeat a rule | `docs/roadmap.md`, small changes |
| ANALYSIS-007 | Which ledger gets the user's words | `docs/roadmap.md`, small changes |
| QA-007 | The words of the PM's record commit | `docs/roadmap.md`, small changes |
| QA-008 | Two limits are not in the text of the role | `docs/roadmap.md`, small changes |

## Completion

- Current reports: [QA 1](qa-001.md), [Analysis 1](analysis-001.md), and the rechecks [QA 2](qa-002.md) and [Analysis 2](analysis-002.md) on `diff=0dca2560aab8`
- Acceptance: each scenario of the three deltas has a sentence in the text, by reading. The builds and all 156 tests passed on Windows
- Findings: 8 verified, 5 deferred, 3 duplicates, 0 open
- Gaps not verified: no live session in Claude Code or Codex followed the new rules yet; the tests did not run on macOS
- Commit: the commit "Build the fixes from Switchyard's adoption" on `change/switchyard-fixes`; merged into `main` by fast-forward; CI run: none (Crew has no CI check)
- OpenSpec tasks: 1.1 to 4.1 done
- Archived: 2026-12-22 as `archive/2026-12-22-switchyard-fixes`
