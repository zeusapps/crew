Ledger format: 1

# Ledger: openspec-2

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-20 11:59
- Stage: 1. Plan done; waiting at gate A
- Target: none yet; the base is set when the plan is committed
- Waiting for the user: approval of the plan (gate A)
- Next: on approval, commit the plan, set the base commit in the brief, and start Build 1 for group 1

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `5755e614-b68c-430a-ad17-be9137e4c9c9`
- Since (UTC): 2026-12-20 11:40
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-20 11:40 | "continue" after the addons archive | Planning of step 4a starts |
| 2026-12-20 11:53 | "i like the /opsx: prefix" (11:45); "yes, ad the opsx prefix" | Group 3: the `opsx` plugin |
| 2026-12-20 11:45 | Upgrade the OpenSpec CLI on this machine to 2.4.1: "Yes. go ahead" | The PM installed 2.4.1 during planning |
| 2026-12-20 11:53 | Project or global skills: "I don't know, it's hard to maintain. Each approach have pros and cons" | No choice in this change: every repository keeps project skills; the roadmap records the open question for step 6 |
| 2026-12-20 12:00 | "okay, let's put skills on the project level", to the plan at gate A | Gate A approved with the decision: skills stay in each project, `skillsScope: project`, and `crew check` warns without it. The plan, the roadmap and the brief say so; Build 1 starts |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

## History

### 2026-12-20 11:59 · Plan

- Release notes v1.13.2 to v2.4.1 read from GitHub. The changes that touch Crew are in the design's Context.
- The user approved the CLI upgrade. The PM ran `npm install -g @fission-ai/openspec@2.4.1`; `openspec --version` gives 2.4.1. Under 2.4.1, `openspec validate --all --strict` fails 6 of 9 main specs on 8 requirements over 500 characters; the change's spec deltas split them. `openspec validate openspec-2 --strict` passed.
- Bulk-archive still exists in 2.4.1; the core profile of a new install leaves it and verify out. This machine's profile is custom with all 12 workflows.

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
