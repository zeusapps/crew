Ledger format: 1

# Ledger: pull-request-delivery

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 15:48
- Stage: 6. Close
- Target: baseline `3664dba`, identity `files=19 diff=e3eaef9a7cd2 untracked=0`; committed on `change/pull-request-delivery`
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
| 2026-12-30 | A project may replace the stop of gate B before a pull request, through a setting or another way to change the flow. The form is open, and no design is approved | Design decisions 3 and 4 propose the form and the limits, for gate A |
| 2026-12-30 | Plan every item of the read of 2026-12-30 now, in one go, so that none is lost | This change is planned together with `overlay-readiness` and `suggestion-fixes` |
| 2026-12-30 10:37 | Gate A: the plans of `overlay-readiness`, `pull-request-delivery` and `suggestion-fixes` are approved. Build all three before the next check by the user. The session that made the read of 2026-12-30 then judges the result and says whether another round of fixes is needed | Build may start. No trial in a team repository comes before this build, so the order that the Plan entry recommends does not apply. One stop for the user, at gate B, after all three |
| 2026-12-30 14:48 | Gate B, in part: push the three branches to `origin`, with nothing merged into `main` until the session that made the read of 2026-12-30 has judged the result | The PM pushes `change/overlay-readiness`, `change/pull-request-delivery` and `change/suggestion-fixes`. The merge, the archive and the closing records wait for the user |
| 2026-12-30 15:29 | Gate B: the three changes are accepted, after the session that made the read of 2026-12-30 judged them. With the acceptance came a follow-up of three items from that session. Before it is planned, the user wants a review of the approach: Crew must be a foundation that each repository adjusts to its needs, such as its branches, its host, its set of agents, its flow, its rules for accepting a change and its rules for comments on a pull request | The changes are accepted. The merge into `main`, the push of `main` and the archive still need the user's word. The follow-up is not planned yet; the review of the approach comes first |
| 2026-12-30 15:45 | The merge of the three branches into `main`, the push of `main` and the archive are approved. The split of the base into a core, policies and the project's own content is right in principle, with one change: what needs the user's approval before it leaves the machine is a policy that a project can adjust, not a part of the core. A follow-up change is to be planned for the split | The PM closes the three changes: closing records, merge by fast-forward in the order of the stack, archive, push of `main`. Then it plans the follow-up change and stops at gate A |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 1: task 1.1 | `3664dba` | 2026-12-30 11:24 | 2026-12-30 11:31 | handed off | hand-back in History | none |
| Build 2 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 2: tasks 2.1-2.4 | `3664dba` + `diff=eab0666050b6` | 2026-12-30 11:31 | 2026-12-30 11:34 | handed off | hand-back in History | none |
| Build 3 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 3: task 3.1 | `3664dba` + `diff=73ac482fe5ef` | 2026-12-30 11:34 | 2026-12-30 11:37 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Final review with the groups, tasks 1.1 to 4.1; the full Pester suite | `3664dba` + `diff=fa33d513602b` | 2026-12-30 11:37 | 2026-12-30 11:45 | handed off: 4 findings | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | Final review with the groups, tasks 1.1 to 3.1; targeted checks only | `3664dba` + `diff=fa33d513602b` | 2026-12-30 11:37 | 2026-12-30 11:41 | handed off: 13 findings | `analysis-001.md` | ANALYSIS-001-020 |
| Fix 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | ANALYSIS-001, ANALYSIS-002, ANALYSIS-003, QA-004 | `3664dba` + `diff=fa33d513602b` | 2026-12-30 11:46 | 2026-12-30 11:49 | handed off | hand-back in History | none |
| Analysis 2 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | Recheck of ANALYSIS-001, ANALYSIS-002, ANALYSIS-003 and regression; no Pester run | `3664dba` + `diff=d19ad573174c` | 2026-12-30 11:49 | 2026-12-30 11:51 | handed off: 3 verified, 1 new, 1 point with no ID | `analysis-002.md` | ANALYSIS-021-030 |
| QA 2 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Recheck of QA-004, with QA-001 and QA-002, and regression; `tests/Build.Tests.ps1` only | `3664dba` + `diff=d19ad573174c` | 2026-12-30 11:49 | 2026-12-30 11:52 | handed off: 3 verified, 0 new | `qa-002.md` | QA-021-030 |
| Fix 2 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | ANALYSIS-022 | `3664dba` + `diff=d19ad573174c` | 2026-12-30 11:52 | 2026-12-30 11:53 | handed off | hand-back in History | none |
| Analysis 3 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | Recheck of ANALYSIS-022 and ANALYSIS-021, and regression; `tests/Build.Tests.ps1` | `3664dba` + `diff=e3eaef9a7cd2` | 2026-12-30 11:53 | 2026-12-30 11:55 | handed off: 2 verified, 0 new | `analysis-003.md` | ANALYSIS-031-040 |

## Findings

Open 0 · deferred 10 · verified 6 · dismissed 0 · duplicate 3

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-004 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-005 | [Analysis 1](analysis-001.md) | 2.1, 2.2, 2.3 | suggestion | No | deferred | PM | none |
| ANALYSIS-006 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-007 | [Analysis 1](analysis-001.md) | 2.1, 3.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-008 | [Analysis 1](analysis-001.md) | 2.1, 2.3 | suggestion | No | deferred | PM | none |
| ANALYSIS-009 | [Analysis 1](analysis-001.md) | 2.1, 3.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-010 | [Analysis 1](analysis-001.md) | 2.1, 2.3 | suggestion | No | deferred | PM | none |
| ANALYSIS-011 | [Analysis 1](analysis-001.md) | 2.1, 2.2 | suggestion | No | deferred | PM | none |
| ANALYSIS-012 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-013 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | No | deferred | PM | none |
| QA-001 | [QA 1](qa-001.md) | 2.1 | warning | As ANALYSIS-001 | duplicate | PM | duplicate of ANALYSIS-001; its fix passed [QA 2](qa-002.md) |
| QA-002 | [QA 1](qa-001.md) | 2.2 | warning | As ANALYSIS-002 | duplicate | PM | duplicate of ANALYSIS-002; its fix passed [QA 2](qa-002.md) |
| QA-003 | [QA 1](qa-001.md) | 2.1 | suggestion | No | duplicate | PM | duplicate of ANALYSIS-004 |
| ANALYSIS-021 | [Analysis 2](analysis-002.md) | proposal | suggestion | No | verified | PM | [Analysis 3](analysis-003.md) |
| ANALYSIS-022 | [Analysis 2](analysis-002.md) | 2.3 | warning | Yes: an example of the ledger format shows a push that condition 1 forbids | verified | Fix 2 | [Analysis 3](analysis-003.md) |
| QA-004 | [QA 1](qa-001.md) | 2.1 | suggestion | Yes: the delta asks for the recheck before the push | verified | Fix 1 | [QA 2](qa-002.md) |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 2.1 | warning | Yes: two lists of limits disagree on a forced push | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 2.2 | warning | Yes: two rules give two answers for a push in unattended work | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 2.1 | warning | Yes: the scenario of a small comment gets two answers | verified | Fix 1 | [Analysis 2](analysis-002.md) |

## History

### 2026-12-30 11:05 · Plan

- The plan was made with OpenSpec explore, from the read of 2026-12-30. The PM checked each cited place of the read in the kit. No pull request has run under Crew, so the design comes from reading.
- Choices of the plan for the user to check at gate A:
  - The form is two entries of `commits`, `pullRequestSkill` and `pullRequestApproval`. A flow that a project defines step by step is not built (design decision 3).
  - There is no entry for a skill after the merge. An add-on for the PM does that work (decision 1).
  - `az repos` leaves the base. `gh` stays the default (decision 1).
  - Standing approval does not apply to a plan that the PM approved in the user's place, to a change with a check that is not verified, or to a change that starts from another change's branch (decision 4).
  - A draft pull request is not a setting. A project's skill may open one (decision 3).
  - A comment with a clear fix goes to the developer with no question. Every other comment waits for the user. The PM never answers a comment (decision 5).
- Recommended order: build this change after the first trial in a team repository, with the pull request opened by hand, and revise the plan first when the trial shows something else.

### 2026-12-30 11:24 · Gate A and the start of the build

- The user approved the three plans and asked for all three to be built before their next check.
- This change starts from the finished branch of `overlay-readiness`, at its change commit `3664dba`, because the two changes touch the same files and the earlier one is not merged yet. The PM moved the plan commit onto that branch. The brief has the new base commit. This change merges only after `overlay-readiness`. When the user changes the earlier change at gate B, the PM brings this one onto the result and has the affected checks run again.
- The design still comes from reading: no pull request has run under Crew. The user chose to build now and to let the session that made the read judge the result.
- Correction: the time in the heading of the Plan entry above was an estimate. The plan commit was made at 10:30 UTC.
- Build 1 started: the developer, group 1, task 1.1.
### 2026-12-30 11:31 · Build 1 hand-back, task 4.1, Build 2 started

- Build 1 handed off group 1. It changed `scripts/crew.ps1`, `tests/Check.Tests.ps1` and the two generated copies of the script. Its checks: `tests/Check.Tests.ps1` 105 of 105 passed, the build and `build.ps1 -Verify` passed. It did not run the full suite or anything on macOS.
- The PM checked the hand-back: the identity `files=4 diff=eab0666050b6 untracked=0` agrees with the developer's line, and the PM read the new messages.
- Choices of the developer where the design said nothing: names and values are compared with exact case; a value that is not text is an error; with a wrong `flow` value, the error for `flow` and the error that the entry needs the `pull-request` flow both show.
- Task 4.1: the PM wrote the roadmap part while Build 1 ran: the changed shared decision with a dated note, the Settings row, the line of this change in the block of the read, and step 6. `docs/roadmap.md` is outside the review identity.
- Plan correction by the PM: task 4.1 asked for the status "done" with the user's approval. The review of `overlay-readiness` showed (its QA-001) that this can be true only after gate B. The task now asks for the status "built", and names the change to "done" as a closing record.
- Build 2 started: the developer, group 2, tasks 2.1 to 2.4.
### 2026-12-30 11:34 · Build 2 hand-back, Build 3 started

- Build 2 handed off group 2. It changed `roles/workflow.md`, `roles/pm.md`, `templates/profile.md`, `docs/ledger.md` and the generated copies. The pull request rules have their own heading in the workflow, "The `pull-request` flow". Its checks: the build and `build.ps1 -Verify` passed, `tests/Build.Tests.ps1` 19 of 19 passed.
- The PM checked the hand-back: the identity `files=16 diff=73ac482fe5ef untracked=0` agrees with the developer's line, no source file names `az repos`, and the PM read the new section of the workflow against design decisions 1 to 6.
- Three choices of the developer, which the PM accepts for the review:
  - A choice that the PM made in the user's place blocks standing approval until the user keeps or changes it. This is condition 3 of decision 4, said in full.
  - The limit says that the PM does not push the change to another branch than the change branch. So the existing rule for records with no open change branch, a pull request that the user approves, stays.
  - The `PR-` prefix is for comments only. A finding from a conflict or a red run gets no prefix rule, as today.
- Build 3 started: the developer, group 3, task 3.1.
### 2026-12-30 11:37 · Build 3 hand-back, review started

- Build 3 handed off group 3. It changed `docs/how-to.md` and its two generated copies: a new section "Pull requests in a team repository" after "Overlay mode", a note under the picture of the loop that the picture shows the `merge` flow, and the exception for standing approval in "Targets, commits, and versions". Its checks: the build and `build.ps1 -Verify` passed, `tests/Build.Tests.ps1` 19 of 19 passed, and a trial of the example block with the built script in a temporary repository passed.
- The PM checked the hand-back: the identity `files=19 diff=fa33d513602b untracked=0` agrees with the developer's line.
- A choice of the developer: the example block uses the value `standing`, and the text says so.
- The review of the finished change started: QA 1 with the full Pester suite, and Analysis 1 with targeted checks only. The groups are reviewed with it.
### 2026-12-30 11:42 · Analysis 1 returned

- Analysis 1 handed off [its report](analysis-001.md) with 13 findings: ANALYSIS-001, ANALYSIS-002 and ANALYSIS-003 are warnings, each a contradiction between rules; ANALYSIS-004 to ANALYSIS-013 are suggestions. Its identity before and after is the target's. It ran `build.ps1 -Verify` and a trial of `crew check` with six `commits` blocks in a temporary repository, and no Pester test.
- It finds no drift from design decisions 1 to 9, and no rule of the old `pull-request` text lost. It judges the developer's choices as right or acceptable.
- The triage waits for QA 1, which still runs on the same target.
### 2026-12-30 11:46 · QA 1 returned; triage of QA 1 and Analysis 1

- QA 1 handed off [its report](qa-001.md) with 4 findings. Its checks, all on Windows: the full Pester suite, 175 passed and 0 failed; `build.ps1 -Verify` passed; `openspec validate --strict` passed; trials of `crew check` with the how-to example, the Stage line and invalid values passed. The check, the how-to and the roadmap part of task 4.1 pass. The hygiene check passed. It marks a live pull request, a live client session and macOS as not performed. Its identity before and after is the target's.
- The PM read both reports. Each check is marked with its result and evidence type.
- ANALYSIS-001 and QA-001 (duplicate): fix. A comment that asks for a small change, such as a rename, is a suggestion by its severity, and the severity gate defers every suggestion. The scenario of the `roles` delta sends it to the developer. Decision: the severity gate does not apply to a finding from a comment, because a person asked for the change. The design says so now (decision 5).
- ANALYSIS-002 and QA-002 (duplicate, with the main requirement): fix. The PM role says that a push waits in unattended work. The workflow let standing approval open the pull request when the user approved the plan in person and then named the change for unattended work. QA 1 adds that the main requirement "Unattended work keeps the other stops" says that the PM waits before a push, and no delta changes it. Decision by the PM, the narrower one: unattended work always waits. Condition 1 of standing approval now says that the change is not unattended work. The main requirement stays as it is. The PM changed the `profile` delta (the requirement "Conditions of standing approval", with a new scenario) and design decision 4. The user sees this choice at gate B.
- ANALYSIS-003: fix. The limits are in two lists that disagree on a forced push. The approved scenario "A fix that needs a rewrite of pushed commits" has the PM ask the user first, so the user can allow one. Decision: one list of limits for the whole flow; a forced push only with the user's word, never on a skill's text or on standing approval. The PM changed the `profile` delta (the requirement "The limits of the pull request skill", with a new scenario) and design decision 2.
- QA-004: fix. Its severity is suggestion, but the `roles` delta asks for the recheck before the push, and the workflow does not give that order. Required behavior is not deferred by its severity.
- ANALYSIS-004 and QA-003 (duplicate): deferred. A pull request that is closed and not merged has no next step. No requirement names the case.
- ANALYSIS-005 to ANALYSIS-013: deferred, by the severity gate. Each is a suggestion and breaks no agreed scenario. ANALYSIS-007 and ANALYSIS-008 need a decision of the user and go to gate B as questions: what condition 4 means for a check that only the CI run performs, and how a conflict with the base branch is fixed. The others go to the roadmap's list of small changes at the close.
- `openspec validate --strict` passes after the PM's changes to the delta.
- Fix 1 started: the developer, ANALYSIS-001, ANALYSIS-002, ANALYSIS-003 and QA-004.
### 2026-12-30 11:49 · Fix 1 hand-back, rechecks started

- Fix 1 handed off ANALYSIS-001, ANALYSIS-002, ANALYSIS-003 and QA-004. It changed `roles/workflow.md`, `roles/pm.md` and their generated copies. It found no sentence to change in the profile template, the ledger format and the how-to. Its checks: the build and `build.ps1 -Verify` passed, `tests/Build.Tests.ps1` 19 of 19 passed.
- What the text says now: one list of limits at the start of "The `pull-request` flow", with a forced push only with the user's word and for that push only; condition 1 says that the change is not unattended work; the severity gate names its exception for a finding from a comment; QA rechecks a comment fix before the push, and the push comes only after the finding is verified.
- The developer also removed the sentence of condition 3 on a choice made in the user's place. Such a choice exists only in unattended work, which condition 1 now leaves out, so the sentence had no case left.
- The PM checked the hand-back: the identity `files=19 diff=d19ad573174c untracked=0` agrees with the developer's line, and the PM read the section and the sentence of the PM role.
- The four findings are awaiting verification. Analysis 2 rechecks ANALYSIS-001 to ANALYSIS-003. QA 2 rechecks QA-004 and its duplicates QA-001 and QA-002, with `tests/Build.Tests.ps1`. The fix changed no script and no test, so the full suite of QA 1 holds for the other test files.
### 2026-12-30 11:51 · Analysis 2 returned

- Analysis 2 handed off [its report](analysis-002.md). ANALYSIS-001, ANALYSIS-002 and ANALYSIS-003: verified. Each case of the assignment gets one answer, the forced push and the merge each have one place, and the fix lost no rule. The removal of the sentence of condition 3 loses no case. `build.ps1 -Verify` passed. Its identity before and after is the target's. The PM marks the three findings as verified, by that report.
- A point that the report names with no ID: an example row of `docs/ledger.md` shows a push on standing approval for a change that the rows above it make unattended work, with a plan that the PM approved. Condition 1 forbids that push. The row came with Build 2, before Fix 1; the first reviews did not see it. The PM records it as ANALYSIS-022, the next ID of the range of Analysis 2, with the severity that the report gives, warning.
- ANALYSIS-021, new, suggestion: the proposal still said that the PM never forces a push. The file is the PM's. The PM changed the sentence so that it agrees with the delta and the design. A reviewer reads it in the next recheck.
- QA 2 still runs. The fix of ANALYSIS-022 starts after it returns.
### 2026-12-30 11:52 · QA 2 returned; triage of ANALYSIS-022; Fix 2 started

- QA 2 handed off [its report](qa-002.md): QA-001, QA-002 and QA-004 pass the recheck, with no regression and no new finding. It maps each scenario that the fix touched to its sentence, the two new scenarios included. The main requirement on unattended work agrees with the workflow and the PM role. `tests/Build.Tests.ps1` 19 of 19 passed, `build.ps1 -Verify` passed, `openspec validate --strict` passed. The hygiene reading passed. The result of QA 1 holds for the other test files, because the fix changed no script and no test. Its identity before and after is the target's.
- The PM marks QA-004 as verified, by that report. QA-001 and QA-002 stay duplicates; their fix passed the same recheck.
- ANALYSIS-022: fix. The example is in the ledger format, which the PM follows, and it shows a push that the rules forbid. It is the first fix round for this finding. Assigned to Fix 2: the example row gets a change that is not unattended work.
- Fix 2 started: the developer, ANALYSIS-022.
### 2026-12-30 11:53 · Fix 2 hand-back, recheck started

- Fix 2 handed off ANALYSIS-022. The example row for standing approval in `docs/ledger.md` now names the change `export-list`, which no example makes unattended work. The developer found no other place with the same contradiction. It changed `docs/ledger.md` and, through the build, its two copies. Its checks: the build and `build.ps1 -Verify` passed, `tests/Build.Tests.ps1` 19 of 19 passed.
- The PM checked the hand-back: the identity `files=19 diff=e3eaef9a7cd2 untracked=0` agrees with the developer's line, and the new row is in the three copies.
- Analysis 3 rechecks ANALYSIS-022, and reads the proposal sentence of ANALYSIS-021. No QA run follows this fix: it changes one cell of an example table and its copies, no scenario reads that cell, and the analyzer runs `build.ps1 -Verify` and `tests/Build.Tests.ps1`. The PM reads the new cell for hygiene.
### 2026-12-30 11:55 · Analysis 3 returned; acceptance

- Analysis 3 handed off [its report](analysis-003.md): ANALYSIS-022 and ANALYSIS-021 pass the recheck, with no regression and no new finding. With the old name put back in a temporary copy, the identity was again the one before Fix 2, so only that row and its two copies changed. `build.ps1 -Verify` passed and `tests/Build.Tests.ps1` 19 of 19 passed. The PM marks both findings as verified, by that report.
- A note of that report, with no ID: the brief still said that no rule lets the PM force a push. The PM changed the line of the brief so that it agrees with the design.
- The PM looked at the result with the built script, with no window, in a scratch repository with a temporary home folder: a valid `commits` block with both entries gives no problem line; standing approval with no flow gives its error; a skill that is not registered and an unknown approval value give their errors. The scratch folders are deleted. No session can show the PM following the new rules on a pull request; that stays not verified.
- The PM searched the change folder and the roadmap's new text for home paths, account and machine names, addresses and quotes of the user: no hit. The PM read the text written after QA 2: the last ledger entries, the third analysis report and the changed lines of the proposal and the brief.
- Accepted. All seven tasks are checked. Task 4.1 asks for the status "built"; the status "done" is a closing record.
- For the user at gate B, three points to check: unattended work always waits before a push, also with standing approval (the PM chose the narrower rule); a forced push is possible only with the user's word; and the open questions of ANALYSIS-007 (a check that only the CI run performs keeps standing approval from applying) and ANALYSIS-008 (how a conflict with the base branch is fixed).
- The change is committed on its branch. The push and the merge wait for the user, who asked for one stop after all three changes.
### 2026-12-30 12:24 · The stop at gate B

- `pull-request-delivery` and `suggestion-fixes` are built and committed on their branches, each on top of the earlier one. The newest copy of this ledger is on `change/suggestion-fixes`, the top branch of the three.
- The PM checked the top of the three once more: `build.ps1 -Verify` passed, and `openspec validate --strict` passed for the three changes.
- The PM asks the user at gate B for the three changes together. Nothing is pushed or merged.
### 2026-12-30 14:34 · Check of each branch tip, asked by the user

- The user asked for a check of each branch on its own, and of `main` as a whole, before the push. The PM ran it on Windows in a temporary worktree outside the repository, with a detached head, one tip after the other. No specialist run was active. No branch moved and no commit was made. The worktree is removed.
- A merge of each of the three branches into `main`, computed with `git merge-tree` and not made, has no conflict and gives the tree of that branch's tip. So `main` after each merge is that branch's tip, and `main` after all three merges is the tip of `change/suggestion-fixes`.
- This change's tip, `bebe077`: the full Pester suite, 175 passed and 0 failed (Build 19, Check 105, Install 9, Migrate 27, Overlay 15); `build.ps1 -Verify` passed; `openspec validate --strict` passed for this change and for `overlay-readiness`; `crew check` reports only that there is no profile, which is right for Crew's own repository; the runs left no file in the checkout.
- This is the first run of the full suite on the final code of this change. The full suite of QA 1 ran before Fix 1 and Fix 2, which changed no script and no test; after them, only `tests/Build.Tests.ps1` ran. The PM's report to the user at gate B said that the full suite passed on the final code of each change. That was wrong at the time; the PM told the user, and this run now shows it.
- The top of the three, `1c66a4d`, which is `main` after all three merges: the full suite, 177 passed and 0 failed; `build.ps1 -Verify` passed; `openspec validate --strict` passed for the three changes; `crew check` reports only that there is no profile; no file left behind.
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
- The ten deferred findings have their rows in Follow-ups. ANALYSIS-007 and ANALYSIS-008 still need the user's decision; the roadmap says so.
- The closing records are in `docs/roadmap.md`: the status "done" for the three changes, with the date and the approval; the deferred findings of the three changes as small changes; and the user's decision on Crew as a foundation, with the three items of the follow-up. QA 3 of `overlay-readiness` (its report `qa-003.md`) read that text for quotes of the user and private context: no hit.
- The close commit on `change/suggestion-fixes` holds these records. Then the PM merges the three branches into `main` by fast-forward, archives the three changes on `main`, and pushes `main`.
### 2026-12-30 15:48 · Archived

- The three branches are merged into `main` by fast-forward. `main` holds this change.
- The PM applied this change's spec deltas to the main specs: `crew-check`, `profile` and `roles`. Each delta holds whole requirements, so the merge replaced a requirement with the same heading or added a new one, and changed no other text. Every delta block is now in its main spec, and `openspec validate --specs` passed.
- The change folder moved to `archive/2026-12-30-pull-request-delivery`. The archive is a commit on `main`, with the user's approval.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| ANALYSIS-004 | A pull request that is closed without a merge has no next step | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-005 | Small repeats in the rules | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-006 | Records written after the pull request opens may never reach the base branch | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-007 | Standing approval may never apply where a required check runs only in the pull request's CI run. Needs the user's decision | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-008 | A conflict with the base branch has no finding ID, no rechecker and no fix path. Needs the user's decision | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-009 | The host's part does not name a change of the title or the description, or the posting of an approved answer | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-010 | The result of the checks does not exist yet when the pull request is recorded; the link has no field in Completion | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-011 | No rule says whether the PM goes on with other work while a pull request waits | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-012 | A second copy of the code that reads a skill's name, and one awkward message | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-013 | A third test covers the same typing error | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |

## Completion

- Current reports: [Analysis 3](analysis-003.md) for the target in Now; [QA 2](qa-002.md) and [Analysis 2](analysis-002.md) for the rules after Fix 1; [QA 1](qa-001.md) for the full Pester suite, the check, the how-to and the roadmap. Fix 2 changed one cell of an example and its copies after QA 2
- Acceptance: satisfied by tests for the check, and by the sentence that covers each scenario for the rules (QA 1 and QA 2). No scenario about the PM's work on a pull request has a live trial
- Findings: 19 in all: 6 verified, 10 deferred, 3 duplicates
- Gaps not verified: a live pull request, with `gh` and with a project skill; a session of Claude Code or Codex that follows the new rules; macOS
- Commit: the commit on `change/pull-request-delivery` that holds this entry. CI run: none
- OpenSpec tasks: 7 of 7
- Full suite on the final code: 175 passed, 0 failed, run by the PM at the tip `bebe077` on Windows (History, 2026-12-30 14:34)
- Merged: into `main` by fast-forward on 2026-12-30, with the user's approval, in the order `overlay-readiness`, `pull-request-delivery`, `suggestion-fixes`. CI run: none (Crew has no CI check)
- Archived: 2026-12-30 as `archive/2026-12-30-pull-request-delivery`
