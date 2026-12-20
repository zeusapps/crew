Ledger format: 1

# Ledger: lighter-context

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-20 07:42
- Stage: 6. Close done: merged and archived
- Target: branch `change/lighter-context`, `a989cc0` + `files=6 diff=57e983808b9e untracked=0/e3b0c44298fc`
- Waiting for the user: nothing
- Next: plan the next roadmap step and stop at gate A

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
| 2026-12-19 23:14 | Gate B: "yes do the fixes now", to the question that asked to fold F-1 into this change, then push the branch and fast-forward `main` | Build 6 fixes F-1; after its review, push and merge |
| 2026-12-20 07:41 | "yes", to the question that asked to archive the change and push the archive commit to `main` | The change is archived; its spec deltas go into `roles` and the new `local-extras` spec |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.353 / sonnet | none | Tasks 1.1-1.7 | `5d4ac1b`, `files=0` | 2026-12-19 22:24 | 2026-12-19 22:28 | handed off | Group 1 sources and generated files; handoff in History | none |
| QA 1 | qa | Claude Code 2.1.353 / sonnet | none | Milestone: tasks 1.1-1.7 | `5d4ac1b` + `files=32 diff=793c9195ceae untracked=3/e326d65f5648` | 2026-12-19 22:29 | 2026-12-19 22:31 | handed off | [`qa-001.md`](qa-001.md) | QA-001-020 (none used) |
| Analysis 1 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Milestone: tasks 1.1-1.7 | same as QA 1 | 2026-12-19 22:29 | 2026-12-19 22:35 | handed off | [`analysis-001.md`](analysis-001.md) | ANALYSIS-001-020 (used 001-011) |
| Build 2 | developer | Claude Code 2.1.353 / sonnet | none | Fix round 1: ANALYSIS-001 to ANALYSIS-010 | `5d4ac1b` + `files=32 diff=793c9195ceae untracked=3/e326d65f5648` | 2026-12-19 22:35 | 2026-12-19 22:41 | handed off | Group 1 sources and generated files; handoff in History | none |
| Analysis 2 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Fix tier: recheck of ANALYSIS-001 to ANALYSIS-010 | `5d4ac1b` + `files=34 diff=64cf0a9e4b17 untracked=3/e66d682f1fb2` | 2026-12-19 22:41 | 2026-12-19 22:43 | handed off | [`analysis-002.md`](analysis-002.md) | ANALYSIS-021-030 (none used) |
| Build 3 | developer | Claude Code 2.1.353 / sonnet | none | Tasks 2.1-2.2 | `5d4ac1b` + `files=34 diff=64cf0a9e4b17 untracked=3/e66d682f1fb2` | 2026-12-19 22:43 | 2026-12-19 22:50 | handed off | Group 2 sources and generated files; handoff in History | none |
| Build 4 | developer | Claude Code 2.1.353 / sonnet | none | Tasks 3.1-3.2 | `5d4ac1b` + `files=36 diff=bf8bf75ef230 untracked=3/e66d682f1fb2` | 2026-12-19 22:50 | 2026-12-19 22:53 | handed off | Group 3 sources and generated files; handoff in History | none |
| QA 2 | qa | Claude Code 2.1.353 / sonnet | none | Milestone: groups 2 and 3, and the final target | `5d4ac1b` + `files=36 diff=35cd7df0c944 untracked=3/e66d682f1fb2` | 2026-12-19 22:53 | 2026-12-19 22:56 | handed off | [`qa-002.md`](qa-002.md) | QA-021-040 (none used) |
| Analysis 3 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Milestone: groups 2 and 3, and the final target | same as QA 2 | 2026-12-19 22:53 | 2026-12-19 22:59 | handed off | [`analysis-003.md`](analysis-003.md) | ANALYSIS-031-050 (used 031-036) |
| Build 5 | developer | Claude Code 2.1.353 / sonnet | none | Fix round 2: ANALYSIS-031 to ANALYSIS-036 | `5d4ac1b` + `files=36 diff=35cd7df0c944 untracked=3/e66d682f1fb2` | 2026-12-19 22:59 | 2026-12-19 23:06 | handed off | `docs/how-to.md`, `roles/pm.md`, `roles/workflow.md`, `scripts/build.ps1`, generated files; handoff in History | none |
| Analysis 4 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Fix tier: recheck of ANALYSIS-031 to ANALYSIS-036 | `5d4ac1b` + `files=36 diff=c01f73dd5787 untracked=3/e66d682f1fb2` | 2026-12-19 23:06 | 2026-12-19 23:09 | handed off | [`analysis-004.md`](analysis-004.md) | ANALYSIS-051-060 (none used) |
| Build 6 | developer | Claude Code 2.1.353 / sonnet | none | F-1: ANALYSIS-011 and the brief's identity command | `a989cc0`, `files=0` | 2026-12-19 23:14 | 2026-12-19 23:24 | handed off | `roles/workflow.md`, `templates/brief.md`, generated files; handoff in History | none |
| Analysis 5 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Fix tier: recheck of ANALYSIS-011 and the brief's identity line | `a989cc0` + `files=6 diff=98d01cafcf76 untracked=0/e3b0c44298fc` | 2026-12-19 23:24 | 2026-12-19 23:27 | handed off | [`analysis-005.md`](analysis-005.md) | ANALYSIS-061-070 (used 061) |
| Build 7 | developer | Claude Code 2.1.353 / sonnet | none | Fix round 3: ANALYSIS-061 | `a989cc0` + `files=6 diff=98d01cafcf76 untracked=0/e3b0c44298fc` | 2026-12-19 23:27 | 2026-12-19 23:29 | handed off | `roles/workflow.md`, generated copies; handoff in History | none |
| Analysis 6 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Fix tier: recheck of ANALYSIS-061 | `a989cc0` + `files=6 diff=57e983808b9e untracked=0/e3b0c44298fc` | 2026-12-19 23:29 | 2026-12-19 23:32 | handed off | [`analysis-006.md`](analysis-006.md) | ANALYSIS-071-080 (none used) |

## Findings

Open 0 · deferred 0 · verified 18 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | [`analysis-001.md`](analysis-001.md) | 1.1, 1.3 | warning | yes: the fallback and the 15-line rule contradict | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-002 | [`analysis-001.md`](analysis-001.md) | 1.6 | suggestion | yes: breaks the scenario "A project with no screenshots" | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-003 | [`analysis-001.md`](analysis-001.md) | 1.3 | suggestion | yes: wrong reference and no evidence, added by this change | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-004 | [`analysis-001.md`](analysis-001.md) | 1.7 | suggestion | yes: a rule in two places; tasks ask for one place | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-005 | [`analysis-001.md`](analysis-001.md) | 1.4, 1.5 | suggestion | yes: a rule in three places; tasks ask for one place | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-006 | [`analysis-001.md`](analysis-001.md) | 1.1 | suggestion | yes: task 1.1 asks the contract to hold the rule once | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-007 | [`analysis-001.md`](analysis-001.md) | 1.1, 1.5 | suggestion | yes: a rule for no specialist, and a rule in two places | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-008 | [`analysis-001.md`](analysis-001.md) | 1.5 | suggestion | yes: role text contradicts the brief requirement | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-009 | [`analysis-001.md`](analysis-001.md) | 1.6 | suggestion | yes: changes stage 5, which the design does not ask for | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-010 | [`analysis-001.md`](analysis-001.md) | 1.6 | suggestion | yes: a rule in four places; tasks ask for one place | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-031 | [`analysis-003.md`](analysis-003.md) | 1.3, 2.2 | suggestion | yes: a wrong reference again, after the fix of ANALYSIS-003 | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-032 | [`analysis-003.md`](analysis-003.md) | 3.1 | suggestion | yes: contradicts the scenario "A voice at a gate" | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-033 | [`analysis-003.md`](analysis-003.md) | 3.1 | suggestion | yes: in a project the bare path names the wrong file | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-034 | [`analysis-003.md`](analysis-003.md) | 1.5, 3.1 | suggestion | yes: a rule in three places with different lists; tasks ask for one place | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-035 | [`analysis-003.md`](analysis-003.md) | 2.1 | suggestion | yes: the spec requires a turn limit in each role; the build accepts none | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-036 | [`analysis-003.md`](analysis-003.md) | 2.2 | suggestion | yes: a wrong claim ("about five times") and a copy of the values | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-061 | [`analysis-005.md`](analysis-005.md) | F-1 | suggestion | yes: a rule copied into a second place; tasks ask for one place | verified | Build 7 | [`analysis-006.md`](analysis-006.md) |
| ANALYSIS-011 | [`analysis-001.md`](analysis-001.md) | 1.5 | suggestion | no; fixed at the user's request | verified | Build 6 | [`analysis-005.md`](analysis-005.md) |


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

### 2026-12-19 22:28 · Build 1 hand-back

- Tasks 1.1 to 1.7 are written. The contract has "Plain words", the git command list and the wider report fallback. The workflow has the brief in the assignment table, splitting by code area, at most four agents, and the PM's own records in plain words. `templates/brief.md` is new, and `brief` is a Crew template name. The profile's "Tests" section has a "Screenshots" item, and QA, the QA report template and the PM follow it.
- Checks: build 34 files; `-Verify` passed; Pester 73 passed, 0 failed (no test changed: the loop test covers `brief`). macOS not run.
- The hand-back had 12 lines and started with its result, as the change asks.
- PM check: the identity matches the hand-back, `-Verify` and Pester pass, and the source diff (43 lines added, 16 removed in 9 files) is what design decisions 1 to 4 describe.

### 2026-12-19 22:29 · Brief

- The template exists now, so the PM wrote `brief.md` for this change. The review assignments name it.

### 2026-12-19 22:35 · Review and triage of group 1

- QA 1: no findings. `-Verify` passed, Pester 73 passed, the profile template and example pass `crew check`, the brief template works, each rule is in one file, hygiene and residue searches found nothing. Most scenarios were checked by reading the text; the report says so. macOS not run.
- Analysis 1: 11 findings, 1 warning and 10 suggestions.
- ANALYSIS-001 (warning): fix. The fallback returns the full report, and the contract limits a hand-back to 15 lines.
- ANALYSIS-002 to 010: fix, although the analyzer rated them suggestions. Each one breaks this change's own acceptance: tasks 1.1 and 1.5 ask that each rule is in one place (004, 005, 006, 007, 010); 002 breaks a scenario of "Screenshots follow the profile"; 003 adds a wrong reference and a restriction with no evidence; 008 leaves role text that contradicts the brief requirement; 009 changes stage 5, which the design does not ask for. The blocking cell records each reason.
- ANALYSIS-011: deferred. The assignment table asks for the full identity output, where the command and its summary line are enough. The rule is older than this change, and it is a suggestion. Follow-up F-1.
- The analyzer's note on "handoff" and "hand-back" (in ANALYSIS-006): the fix uses one word in the contract.

### 2026-12-19 22:41 · Build 2 hand-back

- ANALYSIS-001 to 010 are fixed as the report proposes. The contract says that the returned report text does not count in the 15 lines, and it uses only "handoff". A finding's screenshot is `qa-<nnn>-<scenario>.png`. The brief's rules are in the workflow only, and the template keeps "the assignment wins". Stage 5 asks for the running app where there is one. The screenshot rule is in `roles/qa.md` only. The three specialist intros name the brief.
- Checks: build 34 files, `-Verify` passed, Pester 73 passed, 0 failed.
- The handoff had 18 lines, 3 more than the limit; the PM notes it and takes no action.
- PM check: the identity matches the handoff, `-Verify` and Pester pass. The PM updated this change's `brief.md` to the shorter template text.

### 2026-12-19 22:43 · Analysis 2 recheck

- ANALYSIS-001 to 010 verified: each fix is as proposed, no regression, no new findings. `-Verify` passed, Pester 73 passed. Target unchanged before and after.
- Group 1 is done: tasks 1.1 to 1.7 are ticked.

### 2026-12-19 22:50 · Build 3 hand-back

- Tasks 2.1 and 2.2 are written. The three role sources have `claude-max-turns` (developer 150, QA 100, code analyzer 100), and the build writes `maxTurns` in each Claude Code agent file. Codex files changed only in their source hash. A new Build test checks both. The how-to has the limits in "Models" and the Codex gap, with its evidence, in "Known client restrictions".
- Checks: `-Verify` passed, Pester 74 passed, 0 failed.
- The assignment pointed to the brief for the identity paths, but the brief listed only permitted paths, so the developer first left out `scripts`. Its second summary line, with `scripts`, matches the PM's. The PM added the identity command to this change's brief. Whether the brief template needs the same line goes with F-1 at gate B.
- PM check: identity `files=36 diff=bf8bf75ef230`, `-Verify` and Pester pass, and `plugin/agents/qa.md` has `maxTurns: 100`.

### 2026-12-19 22:53 · Build 4 hand-back

- Tasks 3.1 and 3.2 are written. `roles/pm.md` has a short "Local extras" section (voice in the chat only, names in the chat and the Role cells, plain words for approvals, no copy into Git). `docs/how-to.md` has a "Local extras" section with an invented example. A search for `crew-extras` finds only the expected files.
- Checks: `-Verify` passed, Pester 74 passed, 0 failed. PM check: identity matches, and the section is 6 lines.

### 2026-12-19 22:59 · Final review and triage

- QA 2: no findings. `maxTurns` is 150, 100 and 100 in the Claude Code agent files and the Build test; the Codex files have none. Each `local-extras` scenario passes against `roles/pm.md` and both generated PM files. No regression in group 1. Hygiene passed. `-Verify` passed, Pester 74 passed. Not performed: a real run that stops at `maxTurns`, and macOS.
- Analysis 3: 6 suggestions, ANALYSIS-031 to 036. All go to fix round 2, for the same reason as round 1: each breaks this change's own acceptance or adds a wrong statement (see the Blocking cells).
- Not tried at run time (Analysis 3): what Claude Code does when a subagent reaches `maxTurns`. It stays a gap in Completion.

### 2026-12-19 23:06 · Build 5 hand-back

- ANALYSIS-031 to 036 are fixed as proposed, with the shorter text each time. The full list of the PM's plain-words records is in `roles/workflow.md` only; `roles/pm.md` points to it and asks for approvals in plain words. `claude-max-turns` is a required key. The how-to has no values and no ratio.
- Checks: `-Verify` passed, Pester 74 passed. PM check: the identity matches the handoff.

### 2026-12-19 23:09 · Analysis 4 recheck, and acceptance

- ANALYSIS-031 to 036 verified: each fix is as proposed, no regression, no new findings. In a temporary copy, a role with no `claude-max-turns` fails the build.
- PM acceptance checks on the final tree: identity `5d4ac1b` + `files=36 diff=c01f73dd5787 untracked=3/e66d682f1fb2`, the same as Analysis 4 before and after; Pester 74 passed, 0 failed; `build.ps1 -Verify` up to date with 34 files; `openspec validate --all --strict` passed; the hygiene search over the diff from `5d4ac1b`, the untracked files and the change's files found only QA's own list of patterns.
- Evidence for the specs: the `roles` and `local-extras` scenarios were checked against the text by QA 1 and QA 2, and the turn limit by the Build test and QA 2. This change is instruction text and a build field, so there is no running app to look at; the PM read the generated files.
- The change's own runs used its rules: handoffs of 12 to 18 lines (one over the limit), and assignments that name the brief.
- Tasks 2.1 to 3.2 are ticked. Task 4.1 is done at closing.

### 2026-12-19 23:24 · Build 6 hand-back

- F-1: the workflow's assignment table and "Review target identity" ask for the identity command and its summary line, with the paths from the brief. `templates/brief.md` has a line for the identity command.
- PM check: the first handoff's brief line named `scripts/review-identity.ps1`, which exists only in Crew's repository. The PM sent it back in the same run. The build copies templates unchanged, so the line now uses the placeholder `<kit folder>/bin/review-identity.ps1`.
- The developer's first write had CRLF line endings and failed one Build test; it fixed them. It did not rerun the full suite; the PM did: Pester 74 passed, 0 failed, and `-Verify` passed. After the path fix the developer ran the full suite: 74 passed.

### 2026-12-19 23:27 · Analysis 5 recheck and triage

- ANALYSIS-011 verified: an assignment gets only the identity command and its summary line. The brief template's identity line worked in a temporary project with `plugin` and with `codex/crew` as the kit folder.
- ANALYSIS-061 (suggestion, a regression of Build 6): two new sentences in "Review target identity" copy the assignment table and the contract. Fix: delete them. Fixed for the same reason as round 1: one place for each rule.

### 2026-12-19 23:29 · Build 7 hand-back

- ANALYSIS-061: the two sentences are deleted, nothing else. `-Verify` passed, Pester 74 passed. PM check: the identity matches the handoff, and the workflow diff from `a989cc0` holds only the two intended edits.

### 2026-12-19 23:32 · Analysis 6 recheck, and closing

- ANALYSIS-061 verified: the two sentences are gone, each rule stays in its one place, no regression. `-Verify` passed, Pester 74 passed.
- PM checks on the final tree: identity `a989cc0` + `files=6 diff=57e983808b9e untracked=0/e3b0c44298fc`, the same as Analysis 6 before and after; `openspec validate --all --strict` passed; the hygiene search over the diff from `a989cc0` found nothing.
- Task 4.1 is done: the roadmap shows step 3 done. Its three open questions were answered at planning.
- The user approved the push and the fast-forward of `main` at gate B, together with the F-1 fix. Archiving waits for the user's answer.

### 2026-12-20 07:42 · Archive

- The user approved the archive. `openspec archive lighter-context --yes` moves the change to the archive and writes its spec deltas into `openspec/specs/roles` and a new `openspec/specs/local-extras`.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| F-1 | ANALYSIS-011: an assignment gives the identity command and its summary line, not the full output. With it: the brief template gives the identity command (Build 3 showed the gap) | this change, Build 6, at the user's request |

## Completion

- Current reports: F-1 and its regression in [`analysis-005.md`](analysis-005.md) and [`analysis-006.md`](analysis-006.md); [`qa-001.md`](qa-001.md) and [`analysis-001.md`](analysis-001.md) for group 1, rechecked in [`analysis-002.md`](analysis-002.md); [`qa-002.md`](qa-002.md) and [`analysis-003.md`](analysis-003.md) for groups 2 and 3 and the final target, rechecked in [`analysis-004.md`](analysis-004.md)
- Acceptance: passed on Windows (see History)
- Findings: 18 verified; none open, none deferred
- Gaps not verified: macOS; what Claude Code does when a subagent reaches `maxTurns` (not tried at run time); the Codex turn-limit gap is from the source and documentation of Codex 0.179.0, not a run; no Codex session ran in this change
- Commit: acceptance `a989cc0`, the F-1 commit and the closing commit on branch `change/lighter-context`, merged into `main` by fast-forward on 2026-12-19, and its CI run: not run (this repository has no CI workflow)
- OpenSpec tasks: 1.1 to 4.1 done
