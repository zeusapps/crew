Ledger format: 1

# Ledger: exact-voice-images

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-23 20:52
- Stage: Gate B
- Target: `head=d79870d baseline=0058b16 files=6 diff=f9f2896bcd74 untracked=0/e3b0c44298fc`
- Waiting for the user: the decision on the three deferred suggestions, and the approval of the push and the merge
- Next: the closing steps, after the user's answer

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

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.357 / claude-sonnet-5-6 | none | Group 1: tasks 1.1, 1.2 | `0058b16` | 2026-12-23 20:44 | 2026-12-23 20:45 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.357 / claude-sonnet-5-6 | none | Final review, tasks 1.1 to 2.1; the full Pester suite | `0058b16` + `diff=f9f2896bcd74` | 2026-12-23 20:45 | 2026-12-23 20:51 | handed off: 1 finding | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code 2.1.357 / claude-opus-5-6 | none | Final review, tasks 1.1 to 2.1; targeted checks only | `0058b16` + `diff=f9f2896bcd74` | 2026-12-23 20:45 | 2026-12-23 20:47 | handed off: 3 findings | `analysis-001.md` | ANALYSIS-001-020 |

## Findings

Open 0 · deferred 3 · verified 0 · dismissed 0 · duplicate 1

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 1.2 | suggestion | no | deferred | unassigned | n/a |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | no | deferred | unassigned | n/a |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | no | deferred | unassigned | n/a |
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

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: [QA 1](qa-001.md) and [Analysis 1](analysis-001.md), for the target in Now
- Acceptance: satisfied. Each scenario of the delta maps to a sentence of the role text
- Findings: 4 in all: 3 deferred, 1 duplicate
- Gaps not verified: a live PM session with a voice file, in Claude Code and in Codex; macOS
- Commit: the commit on `change/exact-voice-images` that holds this entry. CI run: none
- OpenSpec tasks: 3 of 3
