Ledger format: 1

# Ledger: pull-request-delivery

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 11:05
- Stage: Gate A
- Target: none yet. Base commit `47badd2`
- Waiting for the user: approval of the plan, and the choices that the History entry lists
- Next: after the approval and after `overlay-readiness` is merged, bring the branch onto the base branch, then the developer for group 1

## Current orchestrator

- Client / version: Claude Code 2.1.358
- Session identity: `70549fb8-09a7-423f-a75e-9312ec7f0ad8`
- Since (UTC): 2026-12-30 10:20
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-30 | A project may replace the stop of gate B before a pull request, through a setting or another way to change the flow. The form is open, and no design is approved | Design decisions 3 and 4 propose the form and the limits, for gate A |
| 2026-12-30 | Plan every item of the read of 2026-12-30 now, in one go, so that none is lost | This change is planned together with `overlay-readiness` and `suggestion-fixes` |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

No review has run yet.

## History

### 2026-12-30 11:05 · Plan

- The plan was made with OpenSpec explore, from the read of 2026-12-30. The PM checked each cited place of the read in the kit. No pull request has run under Crew, so the design comes from reading.
- Choices of the plan for the user to check at gate A:
  - The form is two entries of `commits`, `pullRequestSkill` and `pullRequestApproval`. A flow that a project defines step by step is not built (design decision 3).
  - There is no entry for a skill after the merge. An add-on for the PM does that work (decision 1).
  - `az repos` leaves the base. `gh` stays the default (decision 1).
  - Standing approval does not apply to a plan that the PM approved in the user's place, to a change with a check that is not verified, or to a change that starts from another change's branch (decision 4).
  - A draft pull request is not a setting. A project's skill may open one (decision 3).
  - A comment with a clear fix goes to the developer with no question. Every other comment waits for the user. The PM never answers a comment (decision 5).
- Recommended order: build this change after the first trial in a team repository, with the pull request opened by hand, and revise the plan first when the trial shows something else.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: none yet
- Acceptance: not started
- Findings: none yet
- Gaps not verified: none yet
- Commit: not yet committed, and its CI run: not run
- OpenSpec tasks: none done
