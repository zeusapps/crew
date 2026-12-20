Ledger format: 1

# Ledger: migrate-reading

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-20 15:50
- Stage: 1. Plan done; waiting at gate A
- Target: none yet; the base is set when the plan is committed
- Waiting for the user: approval of the plan (gate A)
- Next: on approval, commit the plan with the roadmap edits, set the base commit in the brief, and start Build 1

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `5755e614-b68c-430a-ad17-be9137e4c9c9`
- Since (UTC): 2026-12-20 15:50
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-20 15:24 | Adoption must not degrade the user's flow: compare the local agent files with Crew's and turn the differences into rules; keep the replaced files for rollback or reference | Roadmap section "Adoption in a repository"; applies to step 5 |
| 2026-12-20 15:47 | "let's use BellTower as for the first test" | Step 5 is the pilot in Bell Tower; Switchyard and WorkLog move to step 7 |
| 2026-12-20 15:48 | "yes, go ahead" to plan step 5, starting with the `crew migrate` fix | This change, then step 5 |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

## History

### 2026-12-20 15:50 · Plan

- A dry run on 2026-12-20 (OpenSpec dry run, `crew check`, `crew migrate` on copies) found the misread values; the roadmap section "Adoption in a repository" records it. The PM read the real run states and finding statuses of the five older ledgers; the design's Context table holds them.
- `openspec validate migrate-reading --strict` passed.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: none yet
- Acceptance: not started
- Findings: none yet
- Gaps not verified: not known yet
- Commit: not yet committed, and its CI run: not run
- OpenSpec tasks: none done
