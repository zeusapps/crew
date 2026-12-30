Ledger format: 1

# Ledger: overlay-readiness

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 10:40
- Stage: Gate A
- Target: none yet. Base commit `47badd2`
- Waiting for the user: approval of the plan, and the choices that the History entry lists
- Next: after the approval, task 1.1 (the trial of the `agent` setting), then the developer for group 2

## Current orchestrator

- Client / version: Claude Code 2.1.358
- Session identity: `70549fb8-09a7-423f-a75e-9312ec7f0ad8`
- Since (UTC): 2026-12-30 10:20
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-30 | A team repository must be able to adopt Crew in overlay mode with no project detail in Crew. A read of Crew against one team repository gave nine items as input for planning | This change, and the changes `pull-request-delivery` and `suggestion-fixes` |
| 2026-12-30 | Plan for a team repository that tracks no agent files of its own | No rule of `crew check` for tracked agent files of a team. The roadmap records it as a known limit (task 5.1) |
| 2026-12-30 | Plan every item now, in one go, so that none is lost | Three changes are planned together. Task 5.1 records every item in the roadmap |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

No review has run yet.

## History

### 2026-12-30 10:40 · Plan

- The plan was made with OpenSpec explore, from the read of 2026-12-30. The PM checked each cited place of the read in the kit.
- A trial with `crew check` on a scratch repository in overlay mode showed two facts: an add-on in `<overlay>/addons/` gets the error that no folder holds it, and a profile that is the unchanged template gets no problem line. The scratch repository was deleted.
- Choices of the plan for the user to check at gate A:
  - `crew overlay` keeps the stop for another OpenSpec version and gets a better message. The read proposed a warning for a newer version. The plan does not build it, because it contradicts the shared decision that a new OpenSpec version comes to Crew first (design decision 4).
  - Two items are added to the read: the warning for a profile that is still the template (decision 3), and the how-to list of where a project's content lives in overlay mode (decision 8).
  - The `agent` item is in this change, before the trial in a team repository, with a warning that reads the user's settings file too (decision 6).
  - The README names the pin file and holds no second copy of the OpenSpec version (decision 5).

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
