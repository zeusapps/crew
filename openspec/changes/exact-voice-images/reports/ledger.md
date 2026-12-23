Ledger format: 1

# Ledger: exact-voice-images

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-23 21:06
- Stage: 6. Close
- Target: `head=f0d9369 baseline=0058b16 files=6 diff=47917ac1d7c4 untracked=0/e3b0c44298fc`, accepted
- Waiting for the user: nothing
- Next: push the branch, merge into `main`, archive, push `main`

## Current orchestrator

- Client / version: Claude Code 2.1.357
- Session identity: not available to the session
- Since (UTC): 2026-12-23 20:44
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-23 | Put the rule for exact images in the kit, so that it applies on other machines too | The planning files, committed as `d79870d` |
| 2026-12-23 20:43 | Gate A: plan approved | Build and review on the change branch. No push and no merge |
| 2026-12-23 | Gate B: do ANALYSIS-001, 002 and 003 in this change. Then push the branch, merge into `main`, push `main` and archive | Fix 1 and rechecks, then the closing steps |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.357 / claude-sonnet-5-6 | none | Group 1: tasks 1.1, 1.2 | `0058b16` | 2026-12-23 20:44 | 2026-12-23 20:45 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.357 / claude-sonnet-5-6 | none | Final review, tasks 1.1 to 2.1; the full Pester suite | `0058b16` + `diff=f9f2896bcd74` | 2026-12-23 20:45 | 2026-12-23 20:51 | handed off: 1 finding | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code 2.1.357 / claude-opus-5-6 | none | Final review, tasks 1.1 to 2.1; targeted checks only | `0058b16` + `diff=f9f2896bcd74` | 2026-12-23 20:45 | 2026-12-23 20:47 | handed off: 3 findings | `analysis-001.md` | ANALYSIS-001-020 |
| Fix 1 | developer | Claude Code 2.1.357 / claude-sonnet-5-6 | none | ANALYSIS-001, ANALYSIS-002, ANALYSIS-003 | `0058b16` + `diff=f9f2896bcd74` | 2026-12-23 21:02 | 2026-12-23 21:04 | handed off | hand-back in History | none |
| QA 2 | qa | Claude Code 2.1.357 / claude-sonnet-5-6 | none | Recheck of ANALYSIS-001 to 003 and regression; `tests/Build.Tests.ps1` only | `0058b16` + `diff=47917ac1d7c4` | 2026-12-23 21:04 | 2026-12-23 21:05 | handed off: 3 verified, 0 new | `qa-002.md` | QA-021-030 |
| Analysis 2 | code-analyzer | Claude Code 2.1.357 / claude-opus-5-6 | none | Recheck of ANALYSIS-001 to 003 and regression | `0058b16` + `diff=47917ac1d7c4` | 2026-12-23 21:04 | 2026-12-23 21:05 | handed off: 3 verified, 0 new | `analysis-002.md` | ANALYSIS-021-030 |

## Findings

Open 0 · deferred 0 · verified 3 · dismissed 0 · duplicate 1

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 1.2 | suggestion | no | verified | Fix 1 | [QA 2](qa-002.md), [Analysis 2](analysis-002.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | no | verified | Fix 1 | [QA 2](qa-002.md), [Analysis 2](analysis-002.md) |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | no | verified | Fix 1 | [QA 2](qa-002.md), [Analysis 2](analysis-002.md) |
| QA-001 | [QA 1](qa-001.md) | 1.2 | suggestion | no: see ANALYSIS-001 | duplicate | none | n/a |

## History

### 2026-12-23 20:44 · Gate A and Build 1

- The user approved the plan. Build 1 started on group 1.

### 2026-12-23 20:45 · Build 1 returned, reviews started

- Build 1 built tasks 1.1 and 1.2. `build.ps1` and `build.ps1 -Verify` passed. The PM read the diff: it holds the bullet "Images" and the how-to advice, with the example of design decision 4.
- The PM wrote the roadmap text of task 2.1. It is outside the review identity, because its status line changes later.

### 2026-12-23 20:52 · Triage of QA 1 and Analysis 1, change accepted

- QA 1: the Pester suite passed, 156 of 156. Each scenario maps to a sentence of the role text. No hygiene hit, no quote and no private context in the change.
- ANALYSIS-001, 002, 003: deferred under the severity gate. The PM shows them to the user at gate B, with a recommendation to do them in this change.
- QA-001: a duplicate of ANALYSIS-001.
- The PM read the text written after QA 1 (this ledger and `tasks.md`) and repeated the hygiene search over it.

### 2026-12-23 · Gate B and Fix 1

- The user approved the closing steps and asked for the three suggestions first. Fix 1 started on them.
- ANALYSIS-002: the delta stays as it is. The limit to explanations stays in the role text and in design decision 2.

### 2026-12-23 21:04 · Fix 1 returned, rechecks started

- Fix 1 changed `roles/pm.md`, `docs/how-to.md` and the generated copies. `build.ps1` and `build.ps1 -Verify` passed.
- QA 2 runs only `tests/Build.Tests.ps1` of the Pester suite. The fix changes Markdown text in two source files and their generated copies, and only the build tests read those. The full run of QA 1, 156 of 156, covers the scripts, which did not change.

### 2026-12-23 21:06 · Rechecks passed, closing

- QA 2 and Analysis 2 verified ANALYSIS-001, ANALYSIS-002 and ANALYSIS-003, with no regression and no new finding. `tests/Build.Tests.ps1` passed, 19 of 19.
- The PM read the text written after QA 2 (this ledger and the roadmap status) and repeated the hygiene search over it.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: [QA 2](qa-002.md) and [Analysis 2](analysis-002.md), for the target in Now; [QA 1](qa-001.md) for the full Pester suite, whose scripts did not change after it
- Acceptance: satisfied. Each scenario of the delta maps to a sentence of the role text
- Findings: 4 in all: 3 verified, 1 duplicate
- Gaps not verified: a live PM session with a voice file, in Claude Code and in Codex; macOS
- Commit: the commit on `change/exact-voice-images` that holds this entry. CI run: none
- OpenSpec tasks: 3 of 3
