Ledger format: 1

# Ledger: templates-without-mark

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-19 20:20
- Stage: 1. Plan done. Gate A
- Target: branch `change/templates-without-mark`, base `2bab219`
- Waiting for the user: approval of the plan
- Next: after gate A, Build 1 for tasks 1.1 to 1.4, then QA and the code analyzer as one milestone

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `3244445a-e976-4197-9da4-05efb2a840c3`
- Since (UTC): 2026-12-19 20:05
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-19 19:55 | Copy the templates with no "Do not edit" comment, as its own small change (ANALYSIS-004 of step 2, at step 2's gate B) | This change |
| 2026-12-19 20:05 | "do the templates change first", before step 3 | Planning starts |

## Runs

No runs yet.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

No reviews yet.

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

## History

### 2026-12-19 20:20 · Plan

- The `distribution` spec requires every generated file to say that it is generated. The change modifies that requirement to exempt the templates and the OpenSpec version pin. The pin already had no comment, so the spec and the build disagreed before this change, and the modified requirement covers it too.
- One task group, reviewed as one milestone by QA and the code analyzer: the build is Crew's product code.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: none yet
- Acceptance: not started
- Findings: none yet
- Gaps not verified: not started
- Commit: not yet committed, and its CI run: not run (this repository has no CI workflow)
- OpenSpec tasks: none done
