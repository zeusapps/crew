Ledger format: 1

# Ledger: switchyard-fixes

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-22 20:13
- Stage: 2. Build of group 1 (Build 1 running)
- Target: baseline `6dc48c2`; no review target yet
- Waiting for the user: nothing
- Next: check the hand-back of Build 1, then assign group 2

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

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.356 / role default (sonnet) | none | Group 1: tasks 1.1, 1.2 | `6dc48c2` | 2026-12-22 20:13 | | running | hand-back in History | none |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

No review has run yet.

## History

### 2026-12-22 20:13 · Plan approved, Build 1 assigned

- The plan was made with `openspec-propose` and revised with `openspec-update-change`. `openspec validate --strict` passes.
- The PM read Switchyard's records and test configuration. Its browser suite is headless already. The smoke test opens the real window. The PM did not watch a run, so the source of the windows that the user saw is not confirmed.
- Build 1 gets group 1.

## Follow-ups

None yet.

## Completion

Not complete.
