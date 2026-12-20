Ledger format: 1

# Ledger: addons

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-20 09:26
- Stage: 1. Plan done; waiting at gate A
- Target: none yet; the base is set when the plan is committed
- Waiting for the user: approval of the plan (gate A)
- Next: on approval, commit the plan, set the base commit in the brief, and start Build 1 for group 1

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `5755e614-b68c-430a-ad17-be9137e4c9c9`
- Since (UTC): 2026-12-20 09:07
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-20 09:07 | "continue" after the lighter-context archive | Planning of step 4 starts |
| 2026-12-20 09:15 | Step 4 as planned is not the right thing: Crew is "open for extensions and closed for modifications"; not every product needs Azure, "countless reviews and reworks" or extra subagents; Crew is "a set of extra rules the user can configure and extend the base package" | Step 4 becomes a base, settings and add-ons. The roadmap records it |
| 2026-12-20 09:19 | The split into base and add-ons is right; the default rules of who reviews what, when and how often need "a way to override"; Azure is an add-on | The `review` setting and the `azure` add-on are in this change |
| 2026-12-20 09:44 | Gate A: "yes, let's give this a try" | The plan is committed and Build 1 starts |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

## History

### 2026-12-20 09:26 · Plan

- The plan has four groups: role text for review settings and add-ons, Crew's two add-ons, the scripts, and the close. `openspec validate addons --strict` passed.
- "Tools for each role" from the old step 4 comes with an add-on: the add-on names its tool, and the profile names the roles that may use it. There is no separate setting. The roadmap records it.
- Machine add-ons and a live Azure trial are left out (proposal, Non-goals).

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
