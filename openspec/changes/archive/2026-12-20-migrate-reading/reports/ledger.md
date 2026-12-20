Ledger format: 1

# Ledger: migrate-reading

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-20 17:13
- Stage: 7. Archived
- Target: `main` at the archive commit
- Waiting for the user: nothing
- Next: none in this change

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
| 2026-12-20 15:53 | "approve, go" (gate A) | Plan committed as `c91f0c4`; Build 1 starts |
| 2026-12-20 17:12 | "before the pilot. push" | Gate B approved: branch pushed, `main` fast-forwarded to `0e86c60` and pushed; the `models` setting comes before the pilot |
| 2026-12-20 17:13 | "yes, archive and go ahead" | Archive; then plan the `models` setting |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code / sonnet | none | tasks 1.1-1.2 | `c91f0c4` | 2026-12-20 15:53 | 2026-12-20 16:02 | handed off | [`handoff-build-1.md`](handoff-build-1.md) | none |
| QA 1 | qa | Claude Code / sonnet | none | Final: whole change | `c91f0c4` + `files=7 diff=7e9d323d3761 untracked=0/e3b0c44298fc` | 2026-12-20 16:02 | 2026-12-20 16:08 | handed off: no findings | [`qa-001.md`](qa-001.md) | QA-001-020 (none used) |
| Analysis 1 | code-analyzer | Claude Code / opus, effort high | none | Final: whole change | same as QA 1 | 2026-12-20 16:02 | 2026-12-20 16:26 | handed off: 5 findings | [`analysis-001.md`](analysis-001.md) | ANALYSIS-001-020 (used 001-005) |
| Build 2 | developer | Claude Code / sonnet | none | Fix round 1: ANALYSIS-001 to ANALYSIS-005 | `c91f0c4` + `files=7 diff=7e9d323d3761 untracked=0/e3b0c44298fc` | 2026-12-20 16:26 | 2026-12-20 16:31 | handed off: 5 fixed | [`handoff-build-2.md`](handoff-build-2.md) | none |
| Analysis 2 | code-analyzer | Claude Code / opus, effort high | none | Recheck: ANALYSIS-001 to ANALYSIS-005 | `c91f0c4` + `files=7 diff=cfba79f52073 untracked=0/e3b0c44298fc` | 2026-12-20 16:31 | 2026-12-20 16:47 | handed off: 5 verified | [`analysis-002.md`](analysis-002.md) | ANALYSIS-021-040 (none used) |

## Findings

Open 0 · deferred 0 · verified 5 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | Analysis 1 | 1.1 | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-002 | Analysis 1 | 1.1 | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-003 | Analysis 1 | 1.1 (older than this change) | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-004 | Analysis 1 | 1.1 / A migration fills what it can read | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-005 | Analysis 1 | 1.1 | suggestion | no | verified | developer | Analysis 2 |

## History

### 2026-12-20 15:50 · Plan

- A dry run on 2026-12-20 (OpenSpec dry run, `crew check`, `crew migrate` on copies) found the misread values; the roadmap section "Adoption in a repository" records it. The PM read the real run states and finding statuses of the five older ledgers; the design's Context table holds them.
- `openspec validate migrate-reading --strict` passed.

### 2026-12-20 16:02 · Build 1

- Ordered state rules, first-word statuses and a fixed "Not read" order in `crew.ps1`; the Runs summary line now counts each outcome. 3 new Migrate tests; one old expectation changed (`returned` now gives `handed off`). Pester 116/116; build 54 files; `-Verify` passed. On copies of Bell Tower's three changes, no mapped value was listed; WorkLog's `implementation released` stays listed. Final review started.

### 2026-12-20 16:26 · Final review and triage

- QA 1: no findings. 68 real run states and 25 statuses compared on copies; 0 disagree; "Not read" lines equal on two copies. Pester 116/116.
- Analysis 1: 5 suggestions, all accepted for one fix round: a test for the per-outcome Runs line (001); one ordered section table (002); no second "Not read" item for a missing "Current orchestrator" (003, older than this change); map Bell Tower's `Source` and `Blocking` headings, so the pilot keeps those values (004; design decision 4 added); tests for rule 1's first word, rule 3 before rule 4, `canceled` and a hyphenated status (005).
- The user asked about subagent models during the review. The PM added a `models` profile setting (Claude Code only) to the roadmap's small changes, uncommitted, for the close commit.

### 2026-12-20 16:47 · Recheck and build commit

- Analysis 2: ANALYSIS-001 to ANALYSIS-005 verified; 15 mutation trials all fail a test; Bell Tower copies: 0 of 14 findings `not recorded` in Source or Blocking. Pester 117/117; `-Verify` up to date. Build commit made; the roadmap edit stays for the close commit.

### 2026-12-20 17:12 · Gate B and close

- Pushed `change/migrate-reading`; `main` fast-forwarded to `0e86c60` and pushed. Task 2.1: the roadmap marks both `crew migrate` items done and puts the `models` setting before the pilot. Close commit on the branch, fast-forwarded to `main`.

### 2026-12-20 17:13 · Archive

- `openspec archive migrate-reading --yes` updated the `ledger` main spec; `openspec validate --all --strict` passed.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: `qa-001.md`, `analysis-001.md`, `analysis-002.md`
- Acceptance: QA 1 on the first target, Analysis 2 on the final target; all scenarios passed
- Findings: 5 verified; none open
- Gaps not verified: other operating systems; QA did not rerun after the fix round (the analyzer's recheck covered it, with the real ledgers)
- Commit: `0e86c60` (build), merged to `main` on 2026-12-20, then the close commit, and its CI run: none, the repository has no CI workflow
- OpenSpec tasks: all done
