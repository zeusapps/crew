Ledger format: 1

# Ledger: lighter-context

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-19 22:23
- Stage: 2. Build 1 (tasks 1.1-1.7)
- Target: branch `change/lighter-context`, plan committed on `82531eb`
- Waiting for the user: nothing
- Next: start Build 1, then the milestone review by QA and the code analyzer

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `0f6a6115-4a06-4683-b957-4a19955156b6`
- Since (UTC): 2026-12-19 22:13
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-19 22:03 | "ok, go on" after the cleanup was archived | Planning of step 3 starts |
| 2026-12-19 22:06 | Step 3 is one change with three task groups, not three changes | One plan with groups for role text, the usage stop and local extras |
| 2026-12-19 22:06 | The choice of what saves Claude Code's usage readings is made with the plan of the usage stop | The design compares the two ways and recommends one at gate A |
| 2026-12-19 22:21 | Usage readings are left out: "not easely accessible" | The usage stop leaves the change; turn limits stay. The roadmap records it |
| 2026-12-19 22:21 | Screenshots "depend on the project"; they go in a special folder | The profile says whether QA takes screenshots |
| 2026-12-19 22:21 | Agents "sometimes can't write the reports for no reason"; the PM writes the report as fallback | No probe; the fallback covers every failed write |
| 2026-12-19 22:23 | Gate A: "yes, go ahead" on the revised plan | The plan is committed and Build 1 starts |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

No reviews have run yet.

## History

### 2026-12-19 22:13 · Plan

- Probes for the plan, on Windows: the newest Codex session log (Codex 0.179.0) has a `token_count` event with `rate_limits`, with a 300-minute and a 10080-minute window. The Claude Code status line documentation gives `rate_limits.five_hour` and `seven_day` only in the status line input. Bell Tower's source reads no `rate_limits`. Claude Code agent files accept `maxTurns`; the Codex configuration has no turn limit for a role.
- The design recommends a Crew status line filter over a Bell Tower change, so that the kit works on a machine with no Bell Tower. The user chooses at gate A.
- "Screenshots at acceptance" has no detail in the roadmap. The design reads it as "QA takes screenshots only for the final target". The user confirms or corrects it at gate A.
- The report-write probe needs Crew's own agents. The design recommends that the build runs in a session started with the plugin loaded.
- The analysis document that the roadmap names is not in this repository; the plan uses the roadmap only.
- The change brief does not exist yet as a template, so this change has no `brief.md`. Group 1 adds the template.

### 2026-12-19 22:21 · Plan revised after the user's answers

- The user left out the usage readings, so the `usage-limits` and `profile` spec deltas, `crew usage`, the status line filter and `usageStop` are gone. Turn limits stay as group 2, because a run that does not end is a risk with or without readings. The roadmap's "Usage limits" section and its two open questions record the decision.
- Screenshots: the profile's "Tests" section says whether QA takes them. The folder and the reserved names stay as today.
- Report writes: no probe. The contract's fallback now covers every failed write, not only a refusal. The roadmap's open question records the user's answer.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: none yet
- Acceptance: not started
- Findings: none
- Gaps not verified: not known yet
- Commit: not yet committed, and its CI run: not run
- OpenSpec tasks: 1.1 to 4.1 open
