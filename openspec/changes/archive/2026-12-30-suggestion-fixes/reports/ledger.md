Ledger format: 1

# Ledger: suggestion-fixes

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 15:48
- Stage: 6. Close
- Target: baseline `bebe077`, identity `files=13 diff=96d12c886243 untracked=0`; committed on `change/suggestion-fixes`
- Waiting for the user: nothing
- Next: nothing; the change is archived

## Current orchestrator

- Client / version: Claude Code 2.1.358
- Session identity: `70549fb8-09a7-423f-a75e-9312ec7f0ad8`
- Since (UTC): 2026-12-30 10:20
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-30 | Plan every item of the read of 2026-12-30 now, in one go, so that none is lost | This change is planned together with `overlay-readiness` and `pull-request-delivery` |
| 2026-12-30 10:37 | Gate A: the plans of `overlay-readiness`, `pull-request-delivery` and `suggestion-fixes` are approved. Build all three before the next check by the user. The session that made the read of 2026-12-30 then judges the result and says whether another round of fixes is needed | Build may start. The choices that the Plan entry lists are approved with the plan. One stop for the user, at gate B, after all three |
| 2026-12-30 14:48 | Gate B, in part: push the three branches to `origin`, with nothing merged into `main` until the session that made the read of 2026-12-30 has judged the result | The PM pushes `change/overlay-readiness`, `change/pull-request-delivery` and `change/suggestion-fixes`. The merge, the archive and the closing records wait for the user |
| 2026-12-30 15:29 | Gate B: the three changes are accepted, after the session that made the read of 2026-12-30 judged them. With the acceptance came a follow-up of three items from that session. Before it is planned, the user wants a review of the approach: Crew must be a foundation that each repository adjusts to its needs, such as its branches, its host, its set of agents, its flow, its rules for accepting a change and its rules for comments on a pull request | The changes are accepted. The merge into `main`, the push of `main` and the archive still need the user's word. The follow-up is not planned yet; the review of the approach comes first |
| 2026-12-30 15:45 | The merge of the three branches into `main`, the push of `main` and the archive are approved. The split of the base into a core, policies and the project's own content is right in principle, with one change: what needs the user's approval before it leaves the machine is a policy that a project can adjust, not a part of the core. A follow-up change is to be planned for the split | The PM closes the three changes: closing records, merge by fast-forward in the order of the stack, archive, push of `main`. Then it plans the follow-up change and stops at gate A |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 1: task 1.1 | `bebe077` | 2026-12-30 11:57 | 2026-12-30 12:02 | handed off | hand-back in History | none |
| Build 2 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 2: tasks 2.1-2.3 | `bebe077` + `diff=516fbd665704` | 2026-12-30 12:02 | 2026-12-30 12:05 | handed off | hand-back in History | none |
| Build 3 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 3: task 3.1 | `bebe077` + `diff=18cf01ad1240` | 2026-12-30 12:05 | 2026-12-30 12:07 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | The finished change, groups 1 to 4, with the full Pester suite | `bebe077` + `diff=0d76c0d54517` | 2026-12-30 12:07 | 2026-12-30 12:15 | handed off: 2 findings | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | The finished change, groups 1 to 3; no Pester run | `bebe077` + `diff=0d76c0d54517` | 2026-12-30 12:07 | 2026-12-30 12:10 | handed off: 10 findings | `analysis-001.md` | ANALYSIS-001-020 |
| Fix 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | ANALYSIS-001, ANALYSIS-002, ANALYSIS-003, ANALYSIS-005, ANALYSIS-008, QA-002 | `bebe077` + `diff=0d76c0d54517` | 2026-12-30 12:17 | 2026-12-30 12:20 | handed off | hand-back in History | none |
| Analysis 2 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | Recheck of ANALYSIS-001, ANALYSIS-002, ANALYSIS-003, ANALYSIS-005, ANALYSIS-008 and regression; no Pester run | `bebe077` + `diff=96d12c886243` | 2026-12-30 12:20 | 2026-12-30 12:22 | handed off: 5 verified, 0 new | `analysis-002.md` | ANALYSIS-021-030 |
| QA 2 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Recheck of QA-002, with QA-001, the six new scenarios, and regression; `tests/Build.Tests.ps1` only | `bebe077` + `diff=96d12c886243` | 2026-12-30 12:20 | 2026-12-30 12:22 | handed off: 2 verified, 0 new | `qa-002.md` | QA-021-030 |

## Findings

Open 0 · deferred 5 · verified 6 · dismissed 0 · duplicate 1

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-004 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-006 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-007 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-009 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-010 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No | deferred | PM | none |
| QA-001 | [QA 1](qa-001.md) | 2.1 | suggestion | As ANALYSIS-001 | duplicate | PM | duplicate of ANALYSIS-001; its fix passed [QA 2](qa-002.md) |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 2.1 | warning | Yes: two sentences give two answers on whether the entry may change anything | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 2.1, 3.1 | warning | Yes: the how-to's cost does not agree with the workflow, which task 3.1 asks for | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 2.1 | warning | Yes: the scenario of a failed recheck has no source for the earlier code | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-005 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | Yes: a restore that fails has no end, and it is the same scenario as ANALYSIS-003 | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-008 | [Analysis 1](analysis-001.md) | 3.1 | suggestion | Yes: a wrong fact about the cost, which came from the plan | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| QA-002 | [QA 1](qa-001.md) | 2.1 | suggestion | Yes: the design's second check needs a developer that knows it may hand a finding back | verified | Fix 1 | [QA 2](qa-002.md) |

## History

### 2026-12-30 11:30 · Plan

- The plan was made with OpenSpec explore, from the read of 2026-12-30. The PM checked the cited places of the read in the kit. The user has not decided this item yet; the read only proposed it.
- Choices of the plan for the user to check at gate A:
  - The entry is `review.suggestions`, with `defer` as the default and `fix-small` as the other value (design decision 1).
  - `fix-small` also covers a `warning` that breaks no agreed acceptance or safety. The read named only suggestions (decision 2).
  - The PM judges what is small, and the developer can hand a finding back. The report templates get no size field (decision 2).
  - A fix that fails its recheck is taken out of the code, and the PM starts no second attempt (decision 3). The read said only that such a finding is deferred.
  - `fixRounds` does not apply to these fixes (decision 3).

### 2026-12-30 11:57 · Gate A and the start of the build

- The user approved the three plans and asked for all three to be built before their next check.
- This change starts from the finished branch of `pull-request-delivery`, at its change commit `bebe077`, because the three changes touch the same files and the earlier two are not merged yet. The PM moved the plan commit onto that branch; the plan is still valid with `openspec validate --strict`. The brief has the new base commit. This change merges only after the other two. When the user changes an earlier change at gate B, the PM brings this one onto the result and has the affected reviews run again.
- No earlier change of the three changes the requirements that this one changes.
- `pull-request-delivery` gave the severity gate an exception for a finding from a comment on a pull request. This change leaves it as it is: the new entry is about findings of the reviewers' reports. The brief says so.
- The PM changed task 4.1: it asks for the roadmap status "built". The status "done" is a closing record, after the user's approval at gate B.
- Correction: the time in the heading of the Plan entry above was an estimate. The plan commit was made at 10:33 UTC.
- Build 1 started: the developer, group 1, task 1.1.
### 2026-12-30 12:02 · Build 1 hand-back, a correction of the plan, task 4.1, Build 2 started

- Build 1 handed off group 1. It changed `scripts/crew.ps1`, `tests/Check.Tests.ps1` and the two generated copies of the script. The function that checks an allowed value now serves `commits` and `review`, with no second copy; the messages for `commits` did not change. Its checks: `tests/Check.Tests.ps1` 107 of 107 passed, the build and `build.ps1 -Verify` passed. It did not run the full suite or anything on macOS.
- The PM checked the hand-back: the identity `files=4 diff=516fbd665704 untracked=0` agrees with the developer's line, and the PM read the diff of the script.
- Correction of the plan. The design said that the bug hunter role does not forbid new suggestions in a recheck, and task 2.2 added that sentence. The role forbids every new finding in a recheck, and has done so since before this change. So no reviewer role changes. The PM took the role out of task 2.2, the design, the proposal and the brief's permitted paths. No behavior of the plan changes.
- Task 4.1: the PM wrote this change into the roadmap while Build 1 ran: the entry in the two places that list a project's settings, and the status "built" with what the change holds. The roadmap is outside the review target. The task is checked at acceptance.
- Build 2 started: the developer, group 2, tasks 2.1 to 2.3.
### 2026-12-30 12:05 · Build 2 hand-back, Build 3 started

- Build 2 handed off group 2. It changed `roles/workflow.md`, `templates/profile.md` and their generated copies. The rules are in a small section, "Small findings outside the gate", at the end of "Finding triage and fix routing". The default is written once, next to the entry. The gate bullet gives the behavior of `defer` and points to the section. The sentence on a failed recheck points to the section for its one exception. It gave the sentence for each of the ten scenarios of the delta. Its checks: the build and `build.ps1 -Verify` passed, `tests/Build.Tests.ps1` 19 of 19 passed.
- The PM checked the hand-back: the identity `files=10 diff=18cf01ad1240 untracked=0` agrees with the developer's line. The PM read the new section against design decisions 1 to 3: the three conditions, the example, the one round, the hand-back, and the end after a failed recheck are there, each once.
- Build 3 started: the developer, group 3, task 3.1.
### 2026-12-30 12:07 · Build 3 hand-back, review started

- Build 3 handed off group 3. It changed `docs/how-to.md` and its two generated copies. The part on review settings now explains the entry: what `fix-small` does, that it also covers a warning outside the gate, the default, when it is worth its cost, the cost, and an example. Its checks: the build and `build.ps1 -Verify` passed, `tests/Build.Tests.ps1` 19 of 19 passed, and a trial of `crew check` with the example gave no problem for `review`.
- The developer made the cost more exact than the task text: when a target already has a fix round, a role that reported only small findings still adds its own recheck. That follows from the rule that the reporter rechecks. The PM added the same point to the risks of the design.
- The PM checked the hand-back: the identity `files=13 diff=0d76c0d54517 untracked=0` agrees with the developer's line, and the PM read the new text against the workflow section.
- The build is complete. By the brief, QA and the code analyzer review the finished change, together with the groups. QA 1 and Analysis 1 started on the same target. Only QA runs the full Pester suite.
### 2026-12-30 12:17 · Both reviews returned; triage

- Analysis 1 handed off [its report](analysis-001.md) at 12:10 with 10 findings: 3 warnings and 7 suggestions. It found no drift from the design, the same answers as before with `defer`, the default written once, and no second copy of logic in the check. `build.ps1 -Verify` passed. Its identity before and after is the target's.
- QA 1 handed off [its report](qa-001.md) at 12:15 with 2 findings, both suggestions. Its checks, all on Windows: the full Pester suite, 177 passed and 0 failed; `build.ps1 -Verify` passed; `openspec validate --strict` passed; trials of `crew check` with both values, an unknown value and a value that is not a text passed. Every scenario of both deltas has a test, a trial or a sentence. Task 4.1 passes. The hygiene check passed. It marks macOS and a live client session as not performed. Its identity before and after is the target's.
- The PM read both reports. The analyzer says that no warning breaks agreed acceptance or safety. The PM sets the blocking disposition at triage, and decides otherwise for these, with the reason for each:
- ANALYSIS-001 and QA-001 (duplicate): fix. The workflow lists the severity gate as a rule that no setting changes, and the gate bullet says that `fix-small` changes it. The PM role tells the PM to follow the base when a profile contradicts it, so a strict reading makes the entry do nothing. The requirement that a small finding can be fixed then has two answers. Decision: the gate says which findings must get fix rounds, and no setting changes that; the entry decides about the other findings. The design says so now (decision 2), and the delta has a scenario for a gated finding with the entry on.
- ANALYSIS-002: fix. A fix changes the review target, and the base rule for a later implementation change asks for the other reviews again. The how-to counts only the reporter's recheck. Task 3.1 asks that the how-to agrees with the workflow, the cost included.
- ANALYSIS-008: fix, with ANALYSIS-002. The how-to says that a project with no group reviews pays more. Such a project has one target and pays at most once. The wrong fact came from the risks of the design; the PM replaced that risk.
- ANALYSIS-003: fix. The change is not committed when a small fix runs, so Git cannot give the code of before the fix, and the scenario of a failed recheck cannot be met. Decision by the PM: before a developer run that holds such a fix, the PM saves a copy of every file with uncommitted changes in a temporary folder outside the repository; the restore puts back only what the failed fix changed, from that copy; the reporter confirms with the same copy.
- ANALYSIS-005: fix, with ANALYSIS-003. A restore that the reporter cannot confirm has no end: no second attempt is allowed, and the finding cannot be deferred while the failed code is there. Decision: a failed restore, like a failed fix that broke agreed behavior, is a gated finding with its own ID, and the restore is its first fix round.
- QA-002: fix. The design uses the developer's hand-back as the second check on the PM's judgment. The developer does not read the workflow, and nothing tells it that it may hand such a finding back. Decision: the assignment names these findings as optional and says so.
- The PM changed the plan to match: design decisions 2 and 3 and the risks, task 3.1, and the `review-settings` delta (one new scenario, and two new requirements with five scenarios). `openspec validate --strict` passes. The user approved the plan before these additions; they go to gate B as points to check.
- Deferred, by the severity gate, each a suggestion that breaks no agreed scenario: ANALYSIS-004 (a finding that meets the conditions and that the PM does not choose has no named state), ANALYSIS-006 (a finding that is wrong is deferred and not dismissed), ANALYSIS-007 (a bullet repeats the recheck rule of the role contract), ANALYSIS-009 (the brief template names three review entries and not the new one), ANALYSIS-010 (condition 2 names one task group, and a finished change has several). They go to the roadmap's list of small changes at the close.
- Fix 1 started: the developer, six findings.
### 2026-12-30 12:20 · Fix 1 hand-back, rechecks started

- Fix 1 handed off the six findings. It changed `roles/workflow.md`, `docs/how-to.md` and their generated copies. It found no sentence to change in the profile template. Its checks: the build and `build.ps1 -Verify` passed, `tests/Build.Tests.ps1` 19 of 19 passed. It gave the sentence for each of the six new scenarios, and named the three earlier sentences that changed.
- What the text says now: the gate bullet says which findings get fix rounds and that no setting changes this, and that the entry decides about the others; the assignment names a small finding as optional; the PM saves a copy of the files with uncommitted changes before such a run; a restore puts back only what the failed fix changed, and the reporter confirms it with the same copy; a failed restore, or a failed fix that broke agreed behavior, is a gated finding with its own ID; a pointer to "Review target identity" for the other reviews. The how-to's cost list has the possible QA run in place of the wrong line.
- The PM checked the hand-back: the identity `files=13 diff=96d12c886243 untracked=0` agrees with the developer's line, and the PM read the gate bullet, the section and the cost list.
- The six findings are awaiting verification. Analysis 2 rechecks its five. QA 2 rechecks QA-002 and its duplicate QA-001, maps the six new scenarios, and runs `tests/Build.Tests.ps1`. The fix changed no script and no test, so the full suite of QA 1 holds for the other test files.
### 2026-12-30 12:23 · Both rechecks returned; acceptance

- Analysis 2 handed off [its report](analysis-002.md): ANALYSIS-001, ANALYSIS-002, ANALYSIS-003, ANALYSIS-005 and ANALYSIS-008 pass the recheck, with no regression and no new finding. Each case of the assignment gets one answer, no sentence says that a setting changes the severity gate, and the fix made no deferred finding worse. `build.ps1 -Verify` passed. Its identity before and after is the target's. The PM marks the five findings as verified, by that report.
- QA 2 handed off [its report](qa-002.md): QA-001 and QA-002 pass the recheck, with no new finding. It gives the sentence for each of the six new scenarios, and says that the earlier scenarios still map. `tests/Build.Tests.ps1` 19 of 19 passed, `build.ps1 -Verify` passed, `openspec validate --strict` passed. The hygiene reading passed, with the first analysis report read in full. The result of QA 1 holds for the other test files, because the fix changed no script and no test. Its identity before and after is the target's. The PM marks QA-002 as verified, by that report. QA-001 stays a duplicate; its fix passed the same recheck.
- A note of Analysis 2, outside the target: the proposal gave the cost without the possible QA run. The PM changed three sentences of the proposal so that it agrees with the design: the cost, the copy for a restore, and the number of new requirements. No reviewer read these sentences; the PM read them for hygiene.
- The PM looked at the result with the built script, with no window, in a scratch repository with a temporary home folder: both values give no problem line; an unknown value, a value that is not a text and an unknown key each give their error. The scratch folders are deleted. No session can show the PM following the new rules on a real finding; that stays not verified.
- The PM searched the change folder and the roadmap's new text for home paths, account and machine names, and addresses: no hit.
- Accepted. All six tasks are checked. Task 4.1 asks for the status "built"; the status "done" is a closing record.
- For the user at gate B, the points to check: the plan grew after the approval at gate A (the assignment names a small finding as optional; the PM saves a copy before a run with small fixes; a restore that fails is a gated finding; a fix can need the other reviews again); the bug hunter role did not need the change that the plan named; the five deferred findings.
- The change is committed on its branch. The push and the merge wait for the user.
### 2026-12-30 12:24 · The stop at gate B

- The PM checked the top of the three changes once more: `build.ps1 -Verify` passed, and `openspec validate --strict` passed for the three changes.
- The PM asks the user at gate B for the three changes together. Nothing is pushed or merged.
### 2026-12-30 14:34 · Check of each branch tip, asked by the user

- The user asked for a check of each branch on its own, and of `main` as a whole, before the push. The PM ran it on Windows in a temporary worktree outside the repository, with a detached head, one tip after the other. No specialist run was active. No branch moved and no commit was made. The worktree is removed.
- A merge of each of the three branches into `main`, computed with `git merge-tree` and not made, has no conflict and gives the tree of that branch's tip. So `main` after each merge is that branch's tip, and `main` after all three merges is the tip of `change/suggestion-fixes`.
- This change's tip, `1c66a4d`, which is `main` after all three merges: the full Pester suite, 177 passed and 0 failed (Build 19, Check 107, Install 9, Migrate 27, Overlay 15); `build.ps1 -Verify` passed; `openspec validate --strict` passed for the three changes; `crew check` reports only that there is no profile, which is right for Crew's own repository; the runs left no file in the checkout. The tip is the records commit on top of the change's commit `9d53051`; it differs from it only in the three ledgers.
- This is the first run of the full suite on the final code of this change. The full suite of QA 1 ran before Fix 1, which changed no script and no test; after it, only `tests/Build.Tests.ps1` ran. The PM's report to the user at gate B said that the full suite passed on the final code of each change. That was wrong at the time; the PM told the user, and this run now shows it.
- The other two tips passed the same checks: `3664dba` with 170 tests and `bebe077` with 175 tests, 0 failed.
- The commit that holds this entry changes only the three ledgers, after the run.
### 2026-12-30 14:48 · The user approved the push, with no merge

- The user approved the push of the three branches to `origin`, with nothing merged into `main` until the session that made the read of 2026-12-30 has judged the result.
- The PM pushes `change/overlay-readiness` at `3664dba`, `change/pull-request-delivery` at `bebe077`, and `change/suggestion-fixes` at the commit that holds this entry. The newest copy of the three ledgers is on `change/suggestion-fixes`.
- The merge into `main`, the archive and the closing records wait for the user.
### 2026-12-30 15:29 · The user accepted the three changes

- The user accepted the three changes. The session that made the read of 2026-12-30 had judged the pushed branches.
- A follow-up of three items came with the acceptance: rules for automated reviewers on a pull request, and two additions to `crew overlay` (turn off an `agent` setting of the user for the checkout, and fill the base branch of a new profile from the repository's default branch). One result came with it: on Claude Code 2.1.358 for Windows, an empty `agent` in the checkout's local settings overrides an `agent` of the user's own settings file.
- The user wants a review of the approach before the follow-up is planned: Crew must be a foundation that each repository adjusts to its needs. The first item of the follow-up would add rules for one way of working to Crew, with an exception to the rule that an add-on never relaxes the base.
- The acceptance is not yet an approval of the merge, the push of `main` or the archive. The PM asks for it.
### 2026-12-30 15:45 · The close

- The user approved the merge of the three branches into `main`, the push of `main` and the archive, and asked for a follow-up change for the split of the base into a core and policies.
- The five deferred findings have their rows in Follow-ups.
- The closing records are in `docs/roadmap.md`: the status "done" for the three changes, with the date and the approval; the deferred findings of the three changes as small changes; and the user's decision on Crew as a foundation, with the three items of the follow-up. QA 3 of `overlay-readiness` (its report `qa-003.md`) read that text for quotes of the user and private context: no hit.
- The close commit on `change/suggestion-fixes` holds these records. Then the PM merges the three branches into `main` by fast-forward, archives the three changes on `main`, and pushes `main`.
### 2026-12-30 15:48 · Archived

- The three branches are merged into `main` by fast-forward. `main` holds this change.
- The PM applied this change's spec deltas to the main specs: `crew-check` and `review-settings`. Each delta holds whole requirements, so the merge replaced a requirement with the same heading or added a new one, and changed no other text. Every delta block is now in its main spec, and `openspec validate --specs` passed.
- The change folder moved to `archive/2026-12-30-suggestion-fixes`. The archive is a commit on `main`, with the user's approval.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| ANALYSIS-004 | A finding that meets the conditions and that the PM does not choose has no named state | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-006 | A finding that turns out to be wrong is deferred, not dismissed | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-007 | One bullet repeats the recheck rule of the role contract | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-009 | `templates/brief.md` names three review entries and not `suggestions` | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-010 | The second condition names one task group, and a finished change has several | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |

## Completion

- Current reports: [QA 2](qa-002.md) and [Analysis 2](analysis-002.md) for the target in Now; [QA 1](qa-001.md) for the full Pester suite, the check, the how-to and the roadmap
- Acceptance: satisfied by tests for the check, and by the sentence that covers each scenario for the rules (QA 1 and QA 2). No scenario about the PM's work on a small finding has a live trial
- Findings: 12 in all: 6 verified, 5 deferred, 1 duplicate
- Gaps not verified: a session of Claude Code or Codex that follows the new rules, with a real small fix, a hand-back and a restore; macOS
- Commit: the commit on `change/suggestion-fixes` that holds this entry. CI run: none
- OpenSpec tasks: 6 of 6
- Full suite on the final code: 177 passed, 0 failed, run by the PM at the tip `1c66a4d` on Windows (History, 2026-12-30 14:34)
- Merged: into `main` by fast-forward on 2026-12-30, with the user's approval, in the order `overlay-readiness`, `pull-request-delivery`, `suggestion-fixes`. CI run: none (Crew has no CI check)
- Archived: 2026-12-30 as `archive/2026-12-30-suggestion-fixes`
