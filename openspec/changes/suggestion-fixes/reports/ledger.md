Ledger format: 1

# Ledger: suggestion-fixes

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 11:30
- Stage: Gate A
- Target: none yet. Base commit `47badd2`
- Waiting for the user: approval of the plan, and the choices that the History entry lists
- Next: after the approval, bring the branch onto the base branch, then the developer for group 1

## Current orchestrator

- Client / version: Claude Code 2.1.358
- Session identity: `70549fb8-09a7-423f-a75e-9312ec7f0ad8`
- Since (UTC): 2026-12-30 10:20
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-30 | Plan every item of the read of 2026-12-30 now, in one go, so that none is lost | This change is planned together with `overlay-readiness` and `pull-request-delivery` |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

No review has run yet.

## History

### 2026-12-30 11:30 · Plan

- The plan was made with OpenSpec explore, from the read of 2026-12-30. The PM checked the cited places of the read in the kit. The user has not decided this item yet; the read only proposed it.
- Choices of the plan for the user to check at gate A:
  - The entry is `review.suggestions`, with `defer` as the default and `fix-small` as the other value (design decision 1).
  - `fix-small` also covers a `warning` that breaks no agreed acceptance or safety. The read named only suggestions (decision 2).
  - The PM judges what is small, and the developer can hand a finding back. The report templates get no size field (decision 2).
  - A fix that fails its recheck is taken out of the code, and the PM starts no second attempt (decision 3). The read said only that such a finding is deferred.
  - `fixRounds` does not apply to these fixes (decision 3).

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
