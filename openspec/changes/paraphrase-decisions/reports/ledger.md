Ledger format: 1

# Ledger: paraphrase-decisions

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-22 21:22
- Stage: Gate B
- Target: `head=3c77aee baseline=e034623 files=21 diff=efbc469e1637 untracked=0/e3b0c44298fc`, accepted
- Waiting for the user: push and merge; the three deferred suggestions
- Next: after the approval, push, merge into `main` and archive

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

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Groups 1 and 2: tasks 1.1 to 1.3, 2.1 | `e034623` | 2026-12-22 21:10 | 2026-12-22 21:11 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Final review, tasks 1.1 to 3.1; the full Pester suite | `e034623` + `diff=e80cd635437e` | 2026-12-22 21:11 | 2026-12-22 21:16 | handed off: 3 findings | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code 2.1.356 / claude-opus-5-6 | none | Final review, tasks 1.1 to 3.1; targeted checks only | `e034623` + `diff=e80cd635437e` | 2026-12-22 21:11 | 2026-12-22 21:14 | handed off: 6 findings | `analysis-001.md` | ANALYSIS-001-020 |
| Fix 1 | developer | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Fix round 1: QA-001, ANALYSIS-001, ANALYSIS-002 | `e034623` + `diff=e80cd635437e` | 2026-12-22 21:17 | 2026-12-22 21:18 | handed off | hand-back in History | none |
| QA 2 | qa | Claude Code 2.1.356 / claude-sonnet-5-6 | none | Recheck of QA-001, ANALYSIS-001, ANALYSIS-002, ANALYSIS-006 and regression; the full Pester suite | `e034623` + `diff=efbc469e1637` | 2026-12-22 21:18 | 2026-12-22 21:22 | handed off: 4 verified, 0 new | `qa-002.md` | QA-021-030 |
| Analysis 2 | code-analyzer | Claude Code 2.1.356 / claude-opus-5-6 | none | Recheck of ANALYSIS-001, ANALYSIS-002, ANALYSIS-006, QA-001 and regression | `e034623` + `diff=efbc469e1637` | 2026-12-22 21:18 | 2026-12-22 21:22 | handed off: 4 verified, 0 new | `analysis-002.md` | ANALYSIS-021-030 |

## Findings

Open 0 · deferred 3 · verified 4 · dismissed 0 · duplicate 2

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 1.3 | suggestion | no | deferred | unassigned | n/a |
| ANALYSIS-004 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | no | deferred | unassigned | n/a |
| ANALYSIS-005 | [Analysis 1](analysis-001.md) | 1.3 | suggestion | no | deferred | unassigned | n/a |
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

## Follow-ups

None yet.

## Completion

- Current reports: [QA 2](qa-002.md) and [Analysis 2](analysis-002.md), for the target in Now; [QA 1](qa-001.md) and [Analysis 1](analysis-001.md) for the parts that Fix 1 did not change
- Acceptance: satisfied. Each scenario of both deltas maps to a sentence of the rules
- Findings: 9 in all: 4 verified, 3 deferred, 2 duplicate
- Gaps not verified: a live session in Claude Code, in Codex and in overlay mode; macOS
- Commit: the commit on `change/paraphrase-decisions` that holds this entry. CI run: none
- OpenSpec tasks: 5 of 5
