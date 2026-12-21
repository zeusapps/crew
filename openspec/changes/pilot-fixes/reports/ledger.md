Ledger format: 1

# Ledger: pilot-fixes

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-21 08:02
- Stage: 2. Build of group 1 (Build 1 running)
- Target: base `debd80b`
- Waiting for the user: nothing
- Next: check Build 1's handoff, then Build 2 (group 2)

## Current orchestrator

- Client / version: Claude Code / Opus 5.5
- Session identity: `5755e614-b68c-430a-ad17-be9137e4c9c9`
- Since (UTC): 2026-12-21 07:55
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-21 | "yes, plan the small fixes as one Crew change" | This change |
| 2026-12-21 | Worktrees: seldom in pet projects, almost always at work | Worktrees are a normal case (design decision 2) |
| 2026-12-21 | Pet projects have only `main`; at work, changes start from `develop` | `commits.defaultBranch` is the base of every change (design decision 1) |
| 2026-12-21 | "the plan looks good"; then "yes, go ahead" to write it as an OpenSpec change | Planning files and brief written |
| 2026-12-21 08:01 | Gate A: "go ahead" | Plan committed on `change/pilot-fixes`; groups 1 to 4 may start, one after the other |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code / sonnet (role default) | none | Group 1: tasks 1.1, 1.2 | `debd80b` (plan commit on top) | 2026-12-21 08:02 | | running | handoff in History | none |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

No findings yet: no review has run.

## History

### 2026-12-21 07:59 · Plan

- Change created with the `openspec-propose` skill from the roadmap's "Small changes, from the Bell Tower pilot" and the user's notes on worktrees and the base branch. `openspec validate pilot-fixes --strict` passes.
- The plan reuses `commits.defaultBranch` as the base branch instead of a new setting (design decision 1).
- Codex's subagent limit comes from the user's Codex configuration, `[agents] max_concurrent_threads_per_session`, read in the Codex source through Context7 (design decision 5).

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: none yet
- Acceptance: not started
- Findings: none
- Gaps not verified: not started
- Commit: not yet committed, and its CI run: not run
- OpenSpec tasks: none done
