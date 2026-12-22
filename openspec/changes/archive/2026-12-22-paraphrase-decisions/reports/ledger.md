Ledger format: 1

# Ledger: paraphrase-decisions

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-22 21:40
- Stage: 6. Close
- Target: `head=d7dea36 baseline=e034623 files=27 diff=56c4832d7371 untracked=2/c39b1ecf937f`, accepted
- Waiting for the user: nothing
- Next: merge into `main`, push, scan the history, and make the repository public

## Current orchestrator

- Client / version: Claude Code 2.1.356
- Session identity: `616d07e5-ecae-4944-b9fb-1f164bcdbb9f`
- Since (UTC): 2026-12-22 21:10
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-22 | Plan this change on a new local branch. Paraphrase the permissions for unattended work too | The planning files, committed as `3c77aee` |
| 2026-12-22 21:10 | Gate A: plan approved | Build and review on the change branch. No push and no merge |
| 2026-12-22 21:33 | Gate B: do ANALYSIS-003 and ANALYSIS-004 in this change, then archive, merge and push. Make the repository public | Fix 2 and a recheck, then the closing steps. ANALYSIS-005 stays deferred |
| 2026-12-22 21:34 | Add an MIT license before the repository becomes public | Build 2 adds the license and the notice for the OpenSpec skills, before the last review |
| 2026-12-22 21:40 | Publish the repository with its older records and commit author details as they are. The PM had named these before the user answered | No cleanup of files or history before the visibility change |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Groups 1 and 2: tasks 1.1 to 1.3, 2.1 | `e034623` | 2026-12-22 21:10 | 2026-12-22 21:11 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Final review, tasks 1.1 to 3.1; the full Pester suite | `e034623` + `diff=e80cd635437e` | 2026-12-22 21:11 | 2026-12-22 21:16 | handed off: 3 findings | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code 2.1.356 / claude-opus-5-6 | none | Final review, tasks 1.1 to 3.1; targeted checks only | `e034623` + `diff=e80cd635437e` | 2026-12-22 21:11 | 2026-12-22 21:14 | handed off: 6 findings | `analysis-001.md` | ANALYSIS-001-020 |
| Fix 1 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Fix round 1: QA-001, ANALYSIS-001, ANALYSIS-002 | `e034623` + `diff=e80cd635437e` | 2026-12-22 21:17 | 2026-12-22 21:18 | handed off | hand-back in History | none |
| QA 2 | qa | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Recheck of QA-001, ANALYSIS-001, ANALYSIS-002, ANALYSIS-006 and regression; the full Pester suite | `e034623` + `diff=efbc469e1637` | 2026-12-22 21:18 | 2026-12-22 21:22 | handed off: 4 verified, 0 new | `qa-002.md` | QA-021-030 |
| Analysis 2 | code-analyzer | Claude Code 2.1.356 / claude-opus-5-6 | none | Recheck of ANALYSIS-001, ANALYSIS-002, ANALYSIS-006, QA-001 and regression | `e034623` + `diff=efbc469e1637` | 2026-12-22 21:18 | 2026-12-22 21:22 | handed off: 4 verified, 0 new | `analysis-002.md` | ANALYSIS-021-030 |
| Fix 2 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Task 1.4: ANALYSIS-003, ANALYSIS-004 | `e034623` + `diff=efbc469e1637` | 2026-12-22 21:33 | 2026-12-22 21:34 | handed off | hand-back in History | none |
| Build 2 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | License files and the README section | `e034623` + `diff=6c6597429b99` | 2026-12-22 21:34 | 2026-12-22 21:35 | handed off | hand-back in History | none |
| QA 3 | qa | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Recheck of ANALYSIS-003 and ANALYSIS-004, the license files, regression; the full Pester suite | `e034623` + `diff=56c4832d7371 untracked=2/c39b1ecf937f` | 2026-12-22 21:35 | 2026-12-22 21:40 | handed off: 2 verified, 0 new | `qa-003.md` | QA-031-040 |
| Analysis 3 | code-analyzer | Claude Code 2.1.356 / claude-opus-5-6 | none | Recheck of ANALYSIS-003 and ANALYSIS-004, regression | `e034623` + `diff=56c4832d7371 untracked=2/c39b1ecf937f` | 2026-12-22 21:35 | 2026-12-22 21:40 | handed off: 2 verified, 0 new | `analysis-003.md` | ANALYSIS-031-040 |

## Findings

Open 0 · deferred 1 · verified 6 · dismissed 0 · duplicate 2

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-005 | [Analysis 1](analysis-001.md) | 1.3 | suggestion | no | deferred | unassigned | n/a |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 1.3 | suggestion | no | verified | Fix 2 | [QA 3](qa-003.md), [Analysis 3](analysis-003.md) |
| ANALYSIS-004 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | no | verified | Fix 2 | [QA 3](qa-003.md), [Analysis 3](analysis-003.md) |
| QA-001 | [QA 1](qa-001.md) | 1.3 | warning | yes: QA does not read some records | verified | Fix 1 | [QA 2](qa-002.md), [Analysis 2](analysis-002.md) |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 1.1, 2.1 | warning | yes: two rules contradict each other | verified | Fix 1 | [QA 2](qa-002.md), [Analysis 2](analysis-002.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 1.3 | warning | yes: QA reads no record in overlay mode | verified | Fix 1 | [QA 2](qa-002.md), [Analysis 2](analysis-002.md) |
| ANALYSIS-006 | [Analysis 1](analysis-001.md) | 3.1 | suggestion | no | verified | PM | [QA 2](qa-002.md), [Analysis 2](analysis-002.md) |
| QA-002 | [QA 1](qa-001.md) | 1.1, 2.1 | warning | no: see ANALYSIS-001 | duplicate | none | n/a |
| QA-003 | [QA 1](qa-001.md) | 1.3 | suggestion | no: see ANALYSIS-003 | duplicate | none | n/a |

## History

### 2026-12-22 21:10 · Gate A and Build 1

- The user approved the plan. Build 1 started on groups 1 and 2.

### 2026-12-22 21:11 · Build 1 returned, reviews started

- Build 1 built tasks 1.1 to 1.3 and 2.1. `build.ps1` and `build.ps1 -Verify` passed. The search of task 2.1 found no rule that asks for exact words in a record.
- Build 1 named one gap: "Commits" of `roles/workflow.md` has only the pattern search for records that the PM writes with no later QA report. The reviewers assess it.
- The PM wrote the roadmap text of task 3.1. It is outside the review identity, because its status line changes later.
- QA 1 runs the five Pester files at the same time, each in its own process with its own temporary folder. The tests share no files.

### 2026-12-22 21:17 · Triage of QA 1 and Analysis 1, fix round 1

- QA 1: the Pester suite passed, 156 of 156, with the five files at the same time. No quote and no private context in the change.
- QA-001, ANALYSIS-001, ANALYSIS-002: fixed in this change. The PM changed both deltas, the design and the proposal to match.
- ANALYSIS-006: the PM corrected its two roadmap lines, because task 3.1 asks for agreement with the contract.
- ANALYSIS-003, 004, 005: deferred under the severity gate. The PM shows them to the user at gate B, ANALYSIS-003 and 004 with a recommendation to do them.

### 2026-12-22 21:18 · Fix 1 returned, rechecks started

- Fix 1 changed `docs/ledger.md`, `roles/qa.md` and the generated copies. `build.ps1` and `build.ps1 -Verify` passed.

### 2026-12-22 21:22 · Rechecks passed, change accepted

- QA 2 and Analysis 2 verified QA-001, ANALYSIS-001, ANALYSIS-002 and ANALYSIS-006, with no regression. The Pester suite passed again, 156 of 156.
- The PM repeated the hygiene search and the reading over the text written after QA 2: this ledger, `tasks.md` and the roadmap status.

### 2026-12-22 21:33 · Gate B and Fix 2

- The user approved the closing steps and asked for ANALYSIS-003 and ANALYSIS-004 first. The PM added a requirement, task 1.4 and design text for them.

### 2026-12-22 21:34 · Fix 2 returned, Build 2 started

- Fix 2 added one sentence for each finding in `roles/workflow.md`. `build.ps1 -Verify` passed.
- Build 2 adds the license. The holder is the GitHub organization name, as in another public repository of the same owner. The repository holds copies of OpenSpec's MIT skills, so their notice is needed too.

### 2026-12-22 21:40 · Last rechecks passed, closing

- QA 3 and Analysis 3 verified ANALYSIS-003 and ANALYSIS-004, and found the license files correct. The Pester suite passed, 156 of 156.
- Both asked for the user's decision on the older records before publication. User decisions has it.
- The PM read the text written after QA 3 (this ledger, `tasks.md`, the roadmap status) and repeated the hygiene search over it.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| ANALYSIS-005 | Merge the two hygiene bullets of `roles/qa.md` | `docs/roadmap.md`, small changes |

## Completion

- Current reports: [QA 3](qa-003.md) and [Analysis 3](analysis-003.md), for the target in Now; the earlier reports for the parts that did not change after them
- Acceptance: satisfied. Each scenario of both deltas maps to a sentence of the rules
- Findings: 9 in all: 6 verified, 1 deferred, 2 duplicate
- Gaps not verified: a live session in Claude Code, in Codex and in overlay mode; macOS
- Commit: the commit on `change/paraphrase-decisions` that holds this entry. CI run: none
- OpenSpec tasks: 6 of 6
