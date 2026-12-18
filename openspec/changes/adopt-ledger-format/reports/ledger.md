Ledger format: 1
# Ledger: adopt-ledger-format

Only the PM writes this file. It follows [the ledger format](../../../../docs/ledger.md), written by hand until task 1.1 makes the template (design decision 7).

## Now

- Updated (UTC): 2026-12-18 22:56
- Stage: 2. Build of area 1 (tasks 1.1-1.3)
- Target: baseline `93074eb` plus the plan commit
- Waiting for the user: nothing
- Next: QA and analysis of areas 1 and 2 together, after Build 2

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `af643411-3c77-453f-8325-14909a44c4d0`
- Since (UTC): 2026-12-18 22:30
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-18 22:20 | Old ledgers are not named in the instructions. The ledger is always `reports/ledger.md` with a format line, `crew migrate` converts an older ledger once, and `crew check` lists open changes that need it | Proposal, `ledger` spec and `crew-check` spec |
| 2026-12-18 22:52 | Gate A: "fix specs first, then proceed with the plan", after the summary with the three changes to the user's wording (plain file moves instead of `git mv`, no "stop" in the rule, the PM writes the Now block and the decisions) | The step 1 specs are restored as `93074eb`. Areas 1 to 3 may start |

## Runs

Specialists are general-purpose agents of the client that follow the role files that step 1 built in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

## History

### 2026-12-18 22:56 · PM decisions before Build 1

- The areas run one after the other, not 2 and 3 in parallel as `tasks.md` allows. Area 2 runs the build, which copies `scripts/crew.ps1` into `plugin/` and `codex/`, and area 3 changes that script. Running them together would give generated files from a half-done script.
- QA and the code analyzer review areas 1 and 2 together, then area 3, as `tasks.md` says.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

Not started.
