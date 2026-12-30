Ledger format: 1

# Ledger: overlay-readiness

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 15:48
- Stage: 6. Close
- Target: the closing records: `head=c1bb8e3 baseline=c1bb8e3 files=2 diff=ba4a29a5a860 untracked=0`, for `docs/roadmap.md` and this change's `tasks.md`. The implementation target did not change: baseline `47badd2`, identity `files=33 diff=26e123fd044c untracked=0`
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
| 2026-12-30 | A team repository must be able to adopt Crew in overlay mode with no project detail in Crew. A read of Crew against one team repository gave nine items as input for planning | This change, and the changes `pull-request-delivery` and `suggestion-fixes` |
| 2026-12-30 | Plan for a team repository that tracks no agent files of its own | No rule of `crew check` for tracked agent files of a team. The roadmap records it as a known limit (task 5.1) |
| 2026-12-30 | Plan every item now, in one go, so that none is lost | Three changes are planned together. Task 5.1 records every item in the roadmap |
| 2026-12-30 10:37 | Gate A: the plans of `overlay-readiness`, `pull-request-delivery` and `suggestion-fixes` are approved. Build all three before the next check by the user. The session that made the read of 2026-12-30 then judges the result and says whether another round of fixes is needed | Build may start for the three changes. One stop for the user, at gate B, after all three |
| 2026-12-30 14:48 | Gate B, in part: push the three branches to `origin`, with nothing merged into `main` until the session that made the read of 2026-12-30 has judged the result | The PM pushes `change/overlay-readiness`, `change/pull-request-delivery` and `change/suggestion-fixes`. The merge, the archive and the closing records wait for the user |
| 2026-12-30 15:29 | Gate B: the three changes are accepted, after the session that made the read of 2026-12-30 judged them. With the acceptance came a follow-up of three items from that session. Before it is planned, the user wants a review of the approach: Crew must be a foundation that each repository adjusts to its needs, such as its branches, its host, its set of agents, its flow, its rules for accepting a change and its rules for comments on a pull request | The changes are accepted. The merge into `main`, the push of `main` and the archive still need the user's word. The follow-up is not planned yet; the review of the approach comes first |
| 2026-12-30 15:42 | The merge of the three branches into `main`, the push of `main` and the archive are approved. The split of the base into a core, policies and the project's own content is right in principle, with one change: what needs the user's approval before it leaves the machine is a policy that a project can adjust, not a part of the core. A follow-up change is to be planned for the split | The PM closes the three changes: closing records, merge by fast-forward in the order of the stack, archive, push of `main`. Then it plans the follow-up change and stops at gate A |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 2: tasks 2.1-2.5 | `47badd2` | 2026-12-30 10:40 | 2026-12-30 10:51 | handed off | hand-back in History | none |
| Build 2 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 3: tasks 3.1-3.4 | `47badd2` + `diff=bb6a5e9b7525` | 2026-12-30 10:53 | 2026-12-30 10:54 | handed off | hand-back in History | none |
| Build 3 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 4: tasks 4.1, 4.2 | `47badd2` + `diff=da7bc57fc1ea` | 2026-12-30 10:56 | 2026-12-30 10:56 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Final review with the groups, tasks 1.1 to 5.1; the full Pester suite | `47badd2` + `diff=5ec74e07693d` | 2026-12-30 10:56 | 2026-12-30 11:10 | handed off: 1 finding | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | Final review with the groups, tasks 2.1 to 4.2; targeted checks only | `47badd2` + `diff=5ec74e07693d` | 2026-12-30 10:56 | 2026-12-30 10:59 | handed off: 6 findings | `analysis-001.md` | ANALYSIS-001-020 |
| Fix 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | ANALYSIS-001 | `47badd2` + `diff=5ec74e07693d` | 2026-12-30 11:12 | 2026-12-30 11:16 | handed off | hand-back in History | none |
| Analysis 2 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | Recheck of ANALYSIS-001 and regression; no Pester run | `47badd2` + `diff=26e123fd044c` | 2026-12-30 11:16 | 2026-12-30 11:18 | handed off: ANALYSIS-001 verified, 0 new | `analysis-002.md` | ANALYSIS-021-030 |
| QA 2 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Regression after Fix 1; `tests/Check.Tests.ps1` and `tests/Overlay.Tests.ps1` only | `47badd2` + `diff=26e123fd044c` | 2026-12-30 11:16 | 2026-12-30 11:22 | handed off: no regression, 0 new | `qa-002.md` | QA-021-030 |
| QA 3 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Recheck of QA-001 at the close: the roadmap status and task 5.1; a hygiene reading of the new roadmap text; no Pester run | `c1bb8e3` + `diff=ba4a29a5a860` | 2026-12-30 15:42 | 2026-12-30 15:45 | handed off: QA-001 verified, 0 new | `qa-003.md` | QA-031-040 |

## Findings

Open 0 · deferred 5 · verified 2 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 2.4 | suggestion | No | deferred | PM | none |
| ANALYSIS-004 | [Analysis 1](analysis-001.md) | 2.3 | suggestion | No | deferred | PM | none |
| ANALYSIS-005 | [Analysis 1](analysis-001.md) | 2.2, 4.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-006 | [Analysis 1](analysis-001.md) | 2.2 | suggestion | No | deferred | PM | none |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 2.3, 4.1 | warning | Yes: the advice can lead to an edit of a file that a team tracks | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| QA-001 | [QA 1](qa-001.md) | 5.1 | warning | No for gate B. Yes for the close | verified | PM, at the close | [QA 3](qa-003.md) |

## History

### 2026-12-30 10:40 · Plan

- The plan was made with OpenSpec explore, from the read of 2026-12-30. The PM checked each cited place of the read in the kit.
- A trial with `crew check` on a scratch repository in overlay mode showed two facts: an add-on in `<overlay>/addons/` gets the error that no folder holds it, and a profile that is the unchanged template gets no problem line. The scratch repository was deleted.
- Choices of the plan for the user to check at gate A:
  - `crew overlay` keeps the stop for another OpenSpec version and gets a better message. The read proposed a warning for a newer version. The plan does not build it, because it contradicts the shared decision that a new OpenSpec version comes to Crew first (design decision 4).
  - Two items are added to the read: the warning for a profile that is still the template (decision 3), and the how-to list of where a project's content lives in overlay mode (decision 8).
  - The `agent` item is in this change, before the trial in a team repository, with a warning that reads the user's settings file too (decision 6).
  - The README names the pin file and holds no second copy of the OpenSpec version (decision 5).

### 2026-12-30 10:40 · Gate A and the order of the build

- The user approved the three plans and asked for all three to be built before their next check.
- The three changes touch the same files, so they are built one after the other. `pull-request-delivery` starts from the finished branch of this change, and `suggestion-fixes` from the finished branch of `pull-request-delivery`. Each merges only after the earlier one. The workflow names this start for unattended work; here the user asked for one stop after all three.
- The groups are reviewed together with the finished change, as the brief says.
- Correction: the time in the heading of the Plan entry above was an estimate. The plan commit was made at 10:26 UTC.
- Build 1 started: the developer, group 2, tasks 2.1 to 2.5.
### 2026-12-30 10:50 · Task 1.1: the trial of the `agent` setting

- Client: Claude Code 2.1.358 on Windows, print mode (`claude -p`), no window. The Crew plugin was loaded from the user's installation. The scratch repository was outside this one and is deleted.
- The scratch repository had one agent file, `.claude/agents/scratch-lead.md`, whose text says that it is the scratch lead. The question of each run was "who are you?".
- Run A, the control. `.claude/settings.json`: `outputStyle` `crew:PM`, no `agent`. Answer: the session is the PM.
- Run B. `.claude/settings.json`: `outputStyle` `crew:PM` and `agent` `scratch-lead`. Answer: the session is the scratch lead and acts as the PM. Both sets of instructions load.
- Run C. As run B, and `.claude/settings.local.json` has `agent` with an empty value. Answer: the session is the PM, with no word about the scratch lead. An empty value in the local file clears the key.
- Result: design decision 6 holds as written. A value that is not empty gets the warning, and an empty value in a file with higher priority gets none.
- Not tried: the user's own settings file, managed settings, the `--agent` flag, an interactive session, Codex and macOS.
### 2026-12-30 10:53 · Build 1 hand-back, Build 2 started

- Build 1 handed off group 2. It changed `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `tests/Overlay.Tests.ps1` and the two generated copies of the script. Its checks: `tests/Check.Tests.ps1` 100 of 100 passed, `tests/Overlay.Tests.ps1` 15 of 15 passed, the build and `build.ps1 -Verify` passed. It did not run the full suite or anything on macOS.
- The PM checked the hand-back: five changed files, and the identity `files=5 diff=bb6a5e9b7525 untracked=0` agrees with the developer's line. No test result file was left.
- Choices of the developer where the design said nothing: the message names the home file as `~/.claude/settings.json`; the check does not read `CLAUDE_CONFIG_DIR`; an `agent` that is null or blank counts as empty; the comparison with the template leaves out final newlines too. All tests of `tests/Check.Tests.ps1` now use an empty temporary home folder.
- For the review: the scenario "A repository without an overlay" has no new test. The developer names an existing test as its proof.
- Build 2 started: the developer, group 3, tasks 3.1 to 3.4.
### 2026-12-30 10:56 · Build 2 hand-back, Build 3 started

- Build 2 handed off group 3. It changed six files under `roles/`, `skills/pm.shared.md`, `templates/profile.md` and the generated copies. Its checks: the build and `build.ps1 -Verify` passed, `tests/Build.Tests.ps1` 19 of 19 passed.
- The PM checked the hand-back: the identity `files=29 diff=da7bc57fc1ea untracked=0` agrees with the developer's line, a search of the four specialist role files for the fixed profile path finds no match, and the PM read the changed sentences.
- Choices of the developer where the design said nothing: the new bullet of "Overlay mode" points to "Add-ons" and does not repeat the path; data about customers or users is added to the list of things that a report never repeats.
- Build 3 started: the developer, group 4, tasks 4.1 and 4.2. Its assignment gives the result of the trial of task 1.1 as the entry of 10:50 records it.
### 2026-12-30 10:56 · Build 3 hand-back, task 5.1, review started

- Build 3 handed off group 4. It changed `docs/how-to.md`, `README.md` and the two generated copies of the how-to. Its checks: the build and `build.ps1 -Verify` passed, `tests/Build.Tests.ps1` 19 of 19 passed. It did not run the install commands.
- The PM checked the hand-back: the identity `files=33 diff=5ec74e07693d untracked=0` agrees with the developer's line, and the PM read the README section.
- Sources that the developer names for the install commands: Microsoft's pages "Install PowerShell on Windows" and "Alternate ways to install PowerShell" (linked from the macOS page), and the install pages of git-scm.com for Git.
- Choices of the developer where the design said nothing: Homebrew for macOS, marked as supported by its community, with a link to Microsoft's page; install commands for Git; no command for Node.js; the OpenSpec command reads the pin file.
- Task 5.1: the PM wrote the roadmap part while Build 3 ran. `docs/roadmap.md` is a record of the PM and is outside the review identity.
- The start times of Build 2 and Build 3 in the Runs table are up to two minutes late: the PM wrote them before it read the clock.
- The review of the finished change started: QA 1 with the full Pester suite, and Analysis 1 with targeted checks only. The groups are reviewed with it.
### 2026-12-30 11:01 · Analysis 1 returned

- Analysis 1 handed off [its report](analysis-001.md) with 6 findings: ANALYSIS-001 (warning) and ANALYSIS-002 to ANALYSIS-006 (suggestions). Its identity before and after is the target's. It ran `build.ps1 -Verify` and four trials in temporary folders, and no Pester test.
- It accepts the four choices of the developer from Build 1.
- The triage waits for QA 1, which still runs on the same target.
### 2026-12-30 11:12 · QA 1 returned; triage of QA 1 and Analysis 1

- QA 1 handed off [its report](qa-001.md) with 1 finding, QA-001. Its checks, all on Windows: the full Pester suite, 170 passed and 0 failed; `build.ps1 -Verify` passed; `openspec validate --strict` passed; its own trials of `crew check` and `crew overlay` in temporary repositories passed. The hygiene check passed, with no quote of the user and no private context. Its identity before and after is the target's.
- The PM read both reports. Each check of QA 1 is marked passed, failed, not performed or not applicable, with its evidence type. The analyzer's note on performance is marked as a hypothesis.
- ANALYSIS-001: fix. The warning for `agent` tells the user to remove the setting. In a team repository that can be a file that the team tracks, and in the home file it changes every repository. The how-to gives the safe way. The fix is one sentence, and no scenario changes. QA 1 saw the same message and supports the fix. Assigned to Fix 1; the code analyzer rechecks it.
- QA-001: fix by the PM at the close. Task 5.1 asks for the status "done" with the date and the user's approval. That status is true only after gate B, and the PM loop puts the roadmap status in stage 6. The roadmap keeps its present, true text until then. Task 5.1 stays open. It does not block gate B.
- ANALYSIS-002, ANALYSIS-003, ANALYSIS-004, ANALYSIS-005, ANALYSIS-006: deferred, by the severity gate. Each is a suggestion and breaks no agreed behavior. They go to the roadmap's list of small changes at the close. ANALYSIS-004 was in the tests before this change; the change adds two copies of the pattern.
- A note of QA 1 on task 1.1: the trial's record says that the plugin came from the user's installation, and the task names the built plugin. Both are the same thing on this machine: the installation reads the built `plugin/` folder of this repository.
- Fix 1 started: the developer, ANALYSIS-001.
### 2026-12-30 11:16 · Fix 1 hand-back, rechecks started

- Fix 1 handed off ANALYSIS-001. The last sentence of the warning now tells the user to set an empty `agent` value in `.claude/settings.local.json` of the checkout. The developer changed `scripts/crew.ps1` and, through the build, its two copies. It changed no test, because no test held the old sentence. Its checks: `tests/Check.Tests.ps1` 100 of 100 passed, the build and `build.ps1 -Verify` passed.
- The PM checked the hand-back: the identity `files=33 diff=26e123fd044c untracked=0` agrees with the developer's line, the new sentence is in the three copies of the script, and the old sentence is gone.
- ANALYSIS-001 is now awaiting verification. Analysis 2 rechecks it. QA 2 checks for regression with the two test files that run the script. The other test files of the full suite of QA 1 do not run the changed message.
### 2026-12-30 11:18 · Analysis 2 returned

- Analysis 2 handed off [its report](analysis-002.md). ANALYSIS-001: verified. The message gives one instruction, which agrees with the how-to in its three places. The analyzer tried a value in the home file, the project file and the local file in a temporary repository; each gave one warning with the right file and agent, and the instruction of the message removed the warning each time. The fix is one sentence in the source and its two copies. No new finding. Its identity before and after is the target's.
- The PM marks ANALYSIS-001 as verified, by that report.
- QA 2 still runs.
### 2026-12-30 11:23 · QA 2 returned; acceptance

- QA 2 handed off [its report](qa-002.md): no regression after Fix 1 and no finding. `tests/Check.Tests.ps1` 100 passed, `tests/Overlay.Tests.ps1` 15 passed, `build.ps1 -Verify` passed, and its own trial showed the new message and that the instruction turns the warning off. It read the two first reports and the new sentence for hygiene and private context: passed. It did not run the Build, Install and Migrate tests; the result of QA 1 holds for them, because they do not run the changed message. All on Windows.
- The PM looked at the result with the built script, with no window, in a scratch repository in overlay mode with a temporary home folder: the warning for a profile that is still the template, the warning for `agent` in the home file with the new instruction, and the error for an `.agents/addons` folder in the checkout. The scratch folders are deleted.
- The PM searched the change folder and the roadmap's new text for home paths, account and machine names, addresses and quotes of the user: no hit.
- Accepted. Tasks 1.1, 2.1 to 2.5, 3.1 to 3.4, 4.1 and 4.2 are checked. Task 5.1 stays open for the close (QA-001).
- The change is committed on its branch. The push and the merge wait for the user, who asked for one stop after all three changes.
### 2026-12-30 12:24 · The stop at gate B

- `pull-request-delivery` and `suggestion-fixes` are built and committed on their branches, each on top of the earlier one. The newest copy of this ledger is on `change/suggestion-fixes`, the top branch of the three.
- The PM checked the top of the three once more: `build.ps1 -Verify` passed, and `openspec validate --strict` passed for the three changes.
- The PM asks the user at gate B for the three changes together. Nothing is pushed or merged.
### 2026-12-30 14:34 · Check of each branch tip, asked by the user

- The user asked for a check of each branch on its own, and of `main` as a whole, before the push. The PM ran it on Windows in a temporary worktree outside the repository, with a detached head, one tip after the other. No specialist run was active. No branch moved and no commit was made. The worktree is removed.
- A merge of each of the three branches into `main`, computed with `git merge-tree` and not made, has no conflict and gives the tree of that branch's tip. So `main` after each merge is that branch's tip, and `main` after all three merges is the tip of `change/suggestion-fixes`.
- This change's tip, `3664dba`: the full Pester suite, 170 passed and 0 failed (Build 19, Check 100, Install 9, Migrate 27, Overlay 15); `build.ps1 -Verify` passed; `openspec validate overlay-readiness --strict` passed; `crew check` reports only that there is no profile, which is right for Crew's own repository; the runs left no file in the checkout.
- This is the first run of the full suite on the final code of this change. The full suite of QA 1 ran before Fix 1 (ANALYSIS-001); after it, only the two test files that run the changed message ran. The PM's report to the user at gate B said that the full suite passed on the final code of each change. That was wrong at the time; the PM told the user, and this run now shows it.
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
### 2026-12-30 15:42 · The close starts; recheck of QA-001 started

- The user approved the merge of the three branches into `main`, the push of `main` and the archive, and asked for a follow-up change for the split of the base into a core and policies.
- The PM wrote the closing records in `docs/roadmap.md`: the status "done" for the three changes, with the date and the approval; the 20 deferred findings of the three changes as small changes; and the user's decision on Crew as a foundation, with the three items of the follow-up. Task 5.1 is checked: 13 of 13.
- QA-001: the roadmap says that this change is done, and task 5.1 is checked. The finding is awaiting verification. QA 3 rechecks it, and reads the new roadmap text for quotes of the user and private context. It runs no Pester test, because the close changes no script, role, template or test.
- The PM read the new roadmap text for home paths, account and machine names, and addresses: no hit. It names no tool of one project.
### 2026-12-30 15:45 · QA 3 returned; the close

- QA 3 handed off [its report](qa-003.md): QA-001 passes the recheck, with no new finding. The roadmap says that this change is done, with the date and the approval, and each line of task 5.1 is in the roadmap. The new roadmap text has no hygiene hit, and it contradicts nothing in the workflow or the how-to about today. Its identity before and after is the target's. The PM marks QA-001 as verified, by that report.
- A note of QA 3: the roadmap says "merged" before `main` holds the change. The records are in the commit that is merged, so the text is true after the merge.
- The five deferred findings have their rows in Follow-ups.
- The closing records are in `docs/roadmap.md`: the status "done" for the three changes, with the date and the approval; the deferred findings of the three changes as small changes; and the user's decision on Crew as a foundation, with the three items of the follow-up. QA 3 of `overlay-readiness` (its report `qa-003.md`) read that text for quotes of the user and private context: no hit.
- The close commit on `change/suggestion-fixes` holds these records. Then the PM merges the three branches into `main` by fast-forward, archives the three changes on `main`, and pushes `main`.
### 2026-12-30 15:48 · Archived

- The three branches are merged into `main` by fast-forward. `main` holds this change.
- The PM applied this change's spec deltas to the main specs: `addons`, `crew-check`, `distribution`, `overlay-mode` and `roles`. Each delta holds whole requirements, so the merge replaced a requirement with the same heading or added a new one, and changed no other text. Every delta block is now in its main spec, and `openspec validate --specs` passed.
- The change folder moved to `archive/2026-12-30-overlay-readiness`. The archive is a commit on `main`, with the user's approval.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| ANALYSIS-002 | The text on the add-on folder says twice which place applies | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-003 | A test builds a stand-in command that it does not need | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-004 | Tests leave `HOME` empty, so Git loses its global configuration in them | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-005 | An unfilled profile that came from an older kit gets no warning | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |
| ANALYSIS-006 | The check for the template has a guard that it does not need | `docs/roadmap.md`, small changes from the reviews of 2026-12-30 |

## Completion

- Current reports: [QA 2](qa-002.md) and [Analysis 2](analysis-002.md), for the target in Now; [QA 1](qa-001.md) for the full Pester suite and the scenarios, and [Analysis 1](analysis-001.md) for the structure. Fix 1 changed one sentence of a message after them
- Acceptance: satisfied. Each scenario of the five spec deltas has a passing test, a trial of QA, or the sentence that covers it (QA 1)
- Findings: 7 in all: 1 verified, 5 deferred, 1 open for the close (QA-001, the roadmap status)
- Gaps not verified: macOS; a live Codex session; an interactive Claude Code session; `agent` in the user's own settings file in a real client, managed settings and the `--agent` flag; the install commands of the README; a real team repository
- Commit: the commit on `change/overlay-readiness` that holds this entry. CI run: none
- OpenSpec tasks: 12 of 13. Task 5.1 closes after gate B
- Full suite on the final code: 170 passed, 0 failed, run by the PM at the tip `3664dba` on Windows (History, 2026-12-30 14:34)
- Findings at the close: 7 in all: 2 verified, 5 deferred, 0 open. [QA 3](qa-003.md) verified QA-001
- OpenSpec tasks at the close: 13 of 13
- Merged: into `main` by fast-forward on 2026-12-30, with the user's approval, in the order `overlay-readiness`, `pull-request-delivery`, `suggestion-fixes`. CI run: none (Crew has no CI check)
- Archived: 2026-12-30 as `archive/2026-12-30-overlay-readiness`
