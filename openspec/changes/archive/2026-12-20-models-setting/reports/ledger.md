Ledger format: 1

# Ledger: models-setting

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-20 19:17
- Stage: 7. Archived
- Target: `main` at the archive commit
- Waiting for the user: nothing
- Next: none in this change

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
| 2026-12-20 17:54 | "haiku - that's to much of a thrift :) Approved - go ahead" (gate A) | Examples use `sonnet` for every role, not `haiku`; plan committed as `214261f`; Build 1 starts |
| 2026-12-20 18:43 | ANALYSIS-001: "what do you recommend?", then "okay" to `ask` (default) and `never` only | `allowed` is removed; the PM never overrides on its own judgment, for every role. The PM changed the proposal, design decisions 1 and 2, and both spec deltas |
| 2026-12-20 19:13 | "yes" (gate B) | Branch pushed, `main` fast-forwarded to `6c7ccd4` and pushed; close commit for task 3.1 |
| 2026-12-20 19:17 | "yes" to the archive | Archive; then plan step 5 |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code / sonnet | none | group 1, task 1.1 | `214261f` | 2026-12-20 17:54 | 2026-12-20 17:56 | handed off | [`handoff-build-1.md`](handoff-build-1.md) | none |
| Build 2 | developer | Claude Code / sonnet | none | group 2, task 2.1 | `214261f` + `files=16 diff=78106441bae0 untracked=0/e3b0c44298fc` | 2026-12-20 17:56 | 2026-12-20 18:02 | handed off | [`handoff-build-2.md`](handoff-build-2.md) | none |
| QA 1 | qa | Claude Code / sonnet | none | Final: whole change | `214261f` + `files=20 diff=f7b3ba0d3c51 untracked=0/e3b0c44298fc` | 2026-12-20 18:02 | 2026-12-20 18:07 | handed off: no findings | [`qa-001.md`](qa-001.md) | QA-001-020 (none used) |
| Analysis 1 | code-analyzer | Claude Code / opus, effort high | none | Final: whole change | same as QA 1 | 2026-12-20 18:02 | 2026-12-20 18:23 | handed off: 6 findings | [`analysis-001.md`](analysis-001.md) | ANALYSIS-001-020 (used 001-006) |
| Build 3 | developer | Claude Code / sonnet | none | Fix round 1: ANALYSIS-001 to ANALYSIS-005 | `214261f` + `files=20 diff=f7b3ba0d3c51 untracked=0/e3b0c44298fc` | 2026-12-20 18:43 | 2026-12-20 18:49 | handed off: 5 fixed | [`handoff-build-3.md`](handoff-build-3.md) | none |
| Analysis 2 | code-analyzer | Claude Code / opus, effort high | none | Recheck: ANALYSIS-001 to ANALYSIS-005 | `214261f` + `files=20 diff=a9f65987992b untracked=0/e3b0c44298fc` | 2026-12-20 18:49 | 2026-12-20 19:00 | handed off: 5 verified, 1 new | [`analysis-002.md`](analysis-002.md) | ANALYSIS-021-040 (used 021) |

## Findings

Open 0 · deferred 0 · verified 6 · dismissed 1 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | Analysis 1 | 1.1 / The PM applies the models setting | warning | yes | verified | developer | Analysis 2 |
| ANALYSIS-002 | Analysis 1 | 1.1 | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-003 | Analysis 1 | 1.1 | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-004 | Analysis 1 | 2.1 | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-005 | Analysis 1 | 2.1 | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-021 | Analysis 2 | design decision 3; roadmap | suggestion | no | verified | PM | PM: the stale text is gone (`grep allowed`) |
| ANALYSIS-006 | Analysis 1 | 2.1 | suggestion | no | dismissed | PM | |

## History

### 2026-12-20 17:15 · Plan

- The key the PM first called `upgrades` is `overrides` in the plan (design decision 1): "stronger" needs an order of models that Crew does not have.
- `openspec validate models-setting --strict` passed.

### 2026-12-20 17:56 · Build 1

- The rules of design decision 2 are in the new subsection "The `models` setting" of `roles/workflow.md`; the PM role, the brief template, the profile template, the profile example and the how-to refer to it. Build tests 19/19; `-Verify` passed. Note for the review: the subsection names the role defaults (`sonnet`, `opus`, `high`), while "Model selection" says model values live only in the role files.

### 2026-12-20 18:02 · Build 2

- `models` checks in `crew.ps1` with three value tables; 7 new Check tests; Pester 124/124 in one run; `-Verify` passed. Final review started.

### 2026-12-20 18:07 · QA 1

- No findings. Thrifty and generous fixture profiles pass `crew check`; every error case gives its message; the PM scenarios are stated exactly in the workflow (live check not performed). Pester 124/124; `-Verify` passed.
- Notes: the role defaults appear in the workflow and in the role files, and no check keeps them equal; no check of effort against model.
- QA reports that its cleanup deleted `qa001`, `qa001-results` and `qa001-full.txt` in `%TEMP%`, which it does not think it made. All were temporary files. The code analyzer ran at the same time; its hand-back is awaited to see whether it lost files.

### 2026-12-20 18:23 · Analysis 1 and triage

- 6 findings. Pester 124/124; `-Verify` passed; 22 mutations, 15 killed. The analyzer lost no files to QA's cleanup, as far as its hand-back shows.
- ANALYSIS-001 needs the user: with `overrides: allowed`, the PM may choose another effort or a costlier model on its own judgment, and the Claude Code start tool forbids an effort or a costlier model than the orchestrator's unless the user or instructions ask. The same conflict is in today's "Model selection" rule.
- Accepted for the fix round: ANALYSIS-002 (the brief rule and the override rule each in one place), ANALYSIS-003 (the defaults say "in Claude Code", or point to the role files), ANALYSIS-004 (one profile with wrong case and non-string values kills the 7 surviving mutations), ANALYSIS-005 (simpler inner-key and model checks).
- ANALYSIS-006 dismissed: a registered role named `overrides` is unlikely, and the reserved-name error would say it is a Crew role, which is wrong.

### 2026-12-20 19:00 · Recheck and build commit

- Analysis 2: ANALYSIS-001 to ANALYSIS-005 verified; 22 of 24 mutants killed, the 7 survivors of Analysis 1 among them; Pester 125/125. Notes, not findings: one more test input (`"overrides": ["ask"]`) would kill M03; the handoff wrongly called M10 equivalent, but the tests kill it.
- ANALYSIS-021: the PM fixed the stale `allowed` text in design decision 3 and in the roadmap (the roadmap line goes into the close commit).
- Build commit made. QA did not rerun after the fix round; the analyzer's recheck covered the changed lines.

### 2026-12-20 19:13 · Gate B and close

- Pushed `change/models-setting`; `main` fast-forwarded to `6c7ccd4` and pushed. Task 3.1: the roadmap marks the `models` setting done. Close commit on the branch, fast-forwarded to `main`.

### 2026-12-20 19:17 · Archive

- `openspec archive models-setting --yes` created the `model-settings` main spec and updated `crew-check`. The PM wrote the Purpose of `model-settings`. `openspec validate --all --strict`: 10 passed.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: `qa-001.md`, `analysis-001.md`, `analysis-002.md`
- Acceptance: QA 1 on the first target, Analysis 2 on the final target; all `crew check` scenarios passed
- Findings: 6 verified, 1 dismissed; none open
- Gaps not verified: the PM's behavior in a live session (the first real check is the Bell Tower pilot); other operating systems; QA did not rerun after the fix round
- Commit: `6c7ccd4` (build), merged to `main` on 2026-12-20, then the close commit, and its CI run: none, the repository has no CI workflow
- OpenSpec tasks: all done
