Ledger format: 1

# Ledger: models-setting

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-20 17:15
- Stage: 1. Plan done; waiting at gate A
- Target: none yet; the base is set when the plan is committed
- Waiting for the user: approval of the plan (gate A)
- Next: on approval, commit the plan, set the base commit in the brief, and start Build 1

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `5755e614-b68c-430a-ad17-be9137e4c9c9`
- Since (UTC): 2026-12-20 17:15
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-20 16:17 | Thrifty in pet projects, generous at work | A per-project `models` setting |
| 2026-12-20 16:18 | "I'm using codex only localy. Claude is the main drivver" | The setting is for Claude Code; Codex keeps the role defaults, a recorded exception to the parity rule |
| 2026-12-20 17:12 | "before the pilot" | This change comes before step 5 |
| 2026-12-20 17:13 | "yes, archive and go ahead" | Plan this change |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

## History

### 2026-12-20 17:15 · Plan

- The key the PM first called `upgrades` is `overrides` in the plan (design decision 1): "stronger" needs an order of models that Crew does not have.
- `openspec validate models-setting --strict` passed.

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
