Ledger format: 1

# Ledger: overlay-setup

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 18:50
- Stage: 6. Close
- Target: the change commit `50ad97c`, merged into `main`; the closing records change no implementation file
- Waiting for the user: nothing
- Next: nothing; the change is archived

## Current orchestrator

- Client / version: Claude Code 2.1.358
- Session identity: `70549fb8-09a7-423f-a75e-9312ec7f0ad8`
- Since (UTC): 2026-12-30 16:02
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-30 | The user passed on a follow-up of the session that read Crew against a team repository. Its items 2 and 3 ask for two additions to `crew overlay`. The user asked for a follow-up change for the split of Crew's rules, and gave no word on these two items | The PM planned them as this change, so that they are not lost, and presents the plan at gate A together with `core-and-policies`. Nothing is built before the user's approval |
| 2026-12-30 16:10 | Gate A: the user approved the plans of `overlay-setup` and `core-and-policies`, with this change built first | The build of this change may start. Push, merge and archive still need the user's word |
| 2026-12-30 18:48 | Gate B: the user accepted this change and `core-and-policies`, and approved the push of both change branches, the fast-forward of `main` first to this change and then to `core-and-policies`, the push of `main`, and the archive of both changes | The PM closes both changes: push, merge by fast-forward in the order of the stack, archive, push of `main` |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 1: tasks 1.1-1.4 | `236a524` | 2026-12-30 16:10 | 2026-12-30 16:23 | handed off | hand-back in History | none |
| Build 2 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 2: tasks 2.1-2.2 | `236a524` + `diff=d5413d1088f0` | 2026-12-30 16:23 | 2026-12-30 16:25 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | The finished change, groups 1 and 2, with the full Pester suite | `236a524` + `diff=90e83ff9126d` | 2026-12-30 16:25 | 2026-12-30 16:36 | handed off: 1 finding | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | The finished change, groups 1 and 2; no full Pester run | `236a524` + `diff=90e83ff9126d` | 2026-12-30 16:25 | 2026-12-30 16:32 | handed off: 3 findings | `analysis-001.md` | ANALYSIS-001-020 |
| Fix 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | ANALYSIS-001, with its duplicate QA-001 | `236a524` + `diff=90e83ff9126d` | 2026-12-30 16:36 | 2026-12-30 16:43 | handed off | hand-back in History | none |
| Analysis 2 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | Recheck of ANALYSIS-001 and regression; no full Pester run | `236a524` + `diff=d6be5a5d54b7` | 2026-12-30 16:43 | 2026-12-30 16:49 | handed off: 1 verified, 0 new | `analysis-002.md` | ANALYSIS-021-030 |
| QA 2 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Recheck of QA-001 (duplicate of ANALYSIS-001) and regression, with the full Pester suite on the new target | `236a524` + `diff=d6be5a5d54b7` | 2026-12-30 16:43 | 2026-12-30 16:52 | handed off: 1 verified, 0 new | `qa-002.md` | QA-021-030 |

## Findings

Open 0 · deferred 2 · verified 1 · dismissed 0 · duplicate 1

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 1.1; the requirement on the `agent` of the user's own settings | suggestion | Yes, set by the PM: the new output line can say that the key was written when the file did not change | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| QA-001 | [QA 1](qa-001.md) | 1.1 | suggestion | As ANALYSIS-001 | duplicate | Fix 1 | duplicate of ANALYSIS-001; its fix passed [QA 2](qa-002.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 1.2 | suggestion | No | deferred | PM | none |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 1.1, 1.2 | suggestion | No | deferred | PM | none |

## History

### 2026-12-30 16:02 · Plan

- The plan was made with the OpenSpec propose skill, on the branch `change/overlay-setup` from `main` at `236a524`. `openspec validate overlay-setup --strict` passed.
- What the PM read first: the client file and profile steps of `crew overlay` and the `agent` and template checks of `crew check` in `scripts/crew.ps1`; the requirements of `overlay-mode` and `crew-check` on them; the how-to's text on the `agent` setting; the home folder handling of the two test files.
- Choices of the PM in the plan, for the user to check at gate A:
  - The command acts only when the user's own settings file is the one that decides. It keeps an `agent` of the checkout's local file, and it does not turn off an `agent` of the repository's own tracked settings: that is the team's choice, and `crew check` keeps its warning. The follow-up named only the user's own file.
  - The base branch comes from `origin/HEAD` of the local repository, with no call to the remote. With no `origin/HEAD`, the profile keeps `main`, and the command says so.
  - The how-to records the result on an empty `agent` over the user's own file as a report from another repository, with the client version and the date. Crew's own trial of 2026-12-30 covered only the repository's settings file.
- The order of the two plans: both change `scripts/crew.ps1`, the two test files and the how-to, so they are built one after the other. The PM's recommendation: this change first, because it is small, and `core-and-policies` then starts from its result.
- The PM read the planning files, the brief and this ledger for home paths, account and machine names, addresses, and names of a tool of one project: no hit. The user's words are paraphrased.

### 2026-12-30 16:10 · Gate A and the start of the build

- The user approved both plans and the order: this change first, then `core-and-policies`, which starts from the change commit of this one.
- Worktree: `D:\Code\ZeusApps.Crew\.worktrees\overlay-setup`, on the branch `change/overlay-setup`. The folder `.worktrees/` is in the local exclude file of the repository, so the main checkout shows no new file. The main checkout stays on `main`, which is what other sessions on this machine read as the kit. The brief names the worktree and the change root in it.
- Identity before the build, for the brief's paths: `Summary: head=cea1bb5 baseline=236a524 files=0 diff=e3b0c44298fc untracked=0/e3b0c44298fc`.
- Build 1 started: the developer, group 1, tasks 1.1 to 1.4.

### 2026-12-30 16:23 · Build 1 hand-back, task 3.1, Build 2 started

- Build 1 handed off group 1. It changed `scripts/crew.ps1`, `tests/Overlay.Tests.ps1`, `tests/Check.Tests.ps1` and the two generated copies of the script. It added eleven tests: one for each of the ten scenarios, and the test that pins the `defaultBranch` key of the template.
- The developer's checks: the build and its verify mode passed; `tests/Check.Tests.ps1` 108 passed, `tests/Build.Tests.ps1` 19 passed, `tests/Overlay.Tests.ps1` 25 passed on a second run, after the developer corrected one of its own new tests. It says that the ten scenario tests fail against the script of `236a524`. It did not run the full suite or macOS.
- The PM checked the hand-back: its own run of the identity command gives `files=5 diff=d5413d1088f0 untracked=0`, as the developer's does.
- A note of the developer, for the reviewers: a second run of `crew overlay` changes the order of the keys in the local settings file and keeps their values. The developer says that the command did this before the change, and did not change it.
- Task 3.1: the PM wrote this change into the roadmap while Build 1 ran: the item on the base branch in the small changes of step 2, and items 2 and 3 and the result on `agent` in the block of 2026-12-30. Each says "built" and "not merged yet". The roadmap is outside the identity paths.
- Build 2 started: the developer, group 2, tasks 2.1 and 2.2.

### 2026-12-30 16:25 · Build 2 hand-back, review started

- Build 2 handed off group 2. It changed `docs/how-to.md` and its two generated copies: "The loop", "Overlay mode" and two entries of "Known client restrictions". Its checks: the build and its verify mode passed, `tests/Build.Tests.ps1` 19 passed. It did not run the full suite.
- The PM checked the hand-back: its own run of the identity command gives `files=8 diff=90e83ff9126d untracked=0`, as the developer's does.
- Review started on the finished change, for both groups together, as the brief says: QA 1 with the full Pester suite, and Analysis 1 with no full run. Reserved: `qa-001.md` with QA-001 to QA-020, and `analysis-001.md` with ANALYSIS-001 to ANALYSIS-020.

### 2026-12-30 16:36 · Both reviews returned; triage; Fix 1 started

- Analysis 1 handed off [its report](analysis-001.md) at 16:32 with 3 findings, all suggestions. It says that the change follows design decisions 1 to 7, that the script has one reading of the `agent` key and one expression for the base branch, and that a new profile is written only when none exists. It ran `tests/Overlay.Tests.ps1` alone: 25 passed. It tried branch names with unusual characters and seven contents of the local settings file in scratch repositories. Its identity before and after is the target's.
- QA 1 handed off [its report](qa-001.md) with 1 finding, a suggestion. Its checks, all on Windows: the full Pester suite, run once, 188 passed and 0 failed; `build.ps1 -Verify` passed; `openspec validate overlay-setup --strict` passed. Each of the twelve scenarios has a test, and QA tried each new one by hand in a scratch repository with a temporary home folder. The ten new scenario tests fail against the script of `236a524`. A trial with a remote that does not exist shows that the command calls no remote. The how-to, the help text and the roadmap agree with the change. The hygiene check and the read for quotes and private context over the files that Git would commit passed. Not performed: macOS, and a real client session with an empty `agent`. Its identity before and after is the target's.
- The PM read both reports. Each check has a result, and automated tests, trials by hand and inspection are labeled.
- ANALYSIS-001 and QA-001 (duplicate): fix. Both reviewers rate it a suggestion, because the weak test of the local settings file is older than the change. The PM sets the blocking disposition at triage and decides otherwise: with a local file that holds a bare text, the new output line says that the key was written, and the file did not change. The requirement says that the command says which agent it turned off, so a line about a write that did not happen is a defect of this change's own behavior. The fix is clear and small: read the local file without unrolling a list, and test for an object, so that the stop of the help text holds. It stays inside the permitted paths and needs no choice of behavior.
- ANALYSIS-002: deferred. A default branch with letters outside ASCII goes wrong into the profile when the console is not UTF-8. The cause is in the older Git helper of the script, the case is rare, `crew check` warns, and one edit of the profile repairs it. A fix belongs in that helper, for every caller.
- ANALYSIS-003: deferred. Four test runs repeat what other tests show, about 17 seconds. They are positive controls that the developer added on purpose, and the analyzer calls the finding optional.
- Observed by the reviewers and not raised: a second run changes the order of the keys in the local settings file and keeps their values; a key that differs from `agent` only in its case is replaced, as the older `outputStyle` line does.
- Fix 1 started: the developer, ANALYSIS-001.

### 2026-12-30 16:43 · Fix 1 hand-back, rechecks started

- Fix 1 handed off ANALYSIS-001. It changed the read and the test of the local settings file in `scripts/crew.ps1` (three lines, one of them a comment) and added one test case with four contents to `tests/Overlay.Tests.ps1`: a list with one object, a list with one number, a bare text and a number. It says that all four failed before the fix. Its checks: `tests/Overlay.Tests.ps1` and `tests/Build.Tests.ps1` 48 of 48 passed, the build and its verify mode passed.
- The PM checked the hand-back: its own run of the identity command gives `files=8 diff=d6be5a5d54b7 untracked=0`, as the developer's does.
- A note of the developer, for the rechecks: the `permissions` value in the same function has the same kind of test. It is outside this fix and was not tried.
- The fix changes the review target. Both reviewers recheck: the analyzer its finding, QA the duplicate that it reported, and QA runs the full Pester suite again, so that the suite covers the final code. Reserved: `analysis-002.md` with ANALYSIS-021 to ANALYSIS-030, and `qa-002.md` with QA-021 to QA-030.

### 2026-12-30 16:52 · Both rechecks returned; acceptance

- Analysis 2 handed off [its report](analysis-002.md) at 16:49: ANALYSIS-001 verified, no new finding. Each of the six contents of the expected result, and two more, stops with the "not a JSON object" error as the only output; the file keeps its bytes and nothing else is written. An object passes and keeps its other keys. The new test case fails 4 of 4 without the fix. With the fix taken out, the identity is that of the first review, so the fix is the only difference. The `permissions` value that the developer named is not a defect: a value that is read from a key is not unrolled or wrapped.
- QA 2 handed off [its report](qa-002.md): QA-001 verified, no new finding. The full Pester suite on this target, run once: 192 passed, 0 failed. `build.ps1 -Verify` and `openspec validate overlay-setup --strict` passed. QA repeated by hand one scenario of each requirement and the template warning. The hygiene check and the read for quotes and private context passed over the fix, the four reports and the new text of the ledger. Not performed: macOS and a real client session.
- The PM marked ANALYSIS-001 verified on the evidence of Analysis 2, and recorded for its duplicate QA-001 that the fix passed QA 2.
- Seen by both rechecks, older than the change, and not raised as a finding: a local settings file of zero bytes ends `crew overlay` with an unclear PowerShell message, and nothing is written. The PM put it in the roadmap with the two deferred findings.
- Acceptance by the PM. Both roles of the final review have a current report on the final target. Every finding is triaged. Each of the twelve scenarios has a test and a trial by hand. No blocking finding is open. The PM checked the seven task checkboxes: tasks 1.1 to 2.2 on the evidence of QA 1 and QA 2, and task 3.1 on QA 1's read of the roadmap.
- After QA 2 the PM wrote this entry, the Follow-ups rows, the task checkboxes and five lines of the roadmap for the deferred items. The PM ran the hygiene search over that text before the commit: no hit.
- The change is committed on `change/overlay-setup`. Nothing is pushed or merged. The PM does not stop here: the user approved both plans and the order, so the build of `core-and-policies` starts from this commit, and the user sees both changes at gate B together.

### 2026-12-30 18:48 · Gate B

- The PM reported this change at gate B together with `core-and-policies`: what it does, the full Pester suite on its final code (192 passed), the suggestion that the PM sent to a fix against the default (ANALYSIS-001), what is not verified, and the two deferred findings.
- The user accepted the change and approved the push, the merge and the archive. The decision is in User decisions.
- This record is committed on `change/core-and-policies`, which is stacked on this change, so that the history stays linear. The change commit of this change is `50ad97c`.

### 2026-12-30 18:50 · Close

- The PM pushed `change/overlay-setup` at `50ad97c` and merged it into `main` by fast-forward, then `core-and-policies` on top of it.
- The archive, on `main`: the delta of `crew-check` changes the requirement "A profile that is still the template" and adds one scenario; the delta of `overlay-mode` adds the two requirements on the `agent` of the user's own settings and on the base branch of a new profile. `openspec validate --specs` passes for the 11 main specs after the merge of the deltas.
- The two deferred findings are in `docs/roadmap.md`, in the list "From `overlay-setup`". The roadmap gets its status with the archive of `core-and-policies`.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| ANALYSIS-002 | A default branch with letters outside ASCII goes wrong into a new profile when the console is not UTF-8 | `docs/roadmap.md`, small changes from the reviews of 2026-12-30, under `overlay-setup` |
| ANALYSIS-003 | Four test runs repeat what other tests show, and one check command is written twice | `docs/roadmap.md`, small changes from the reviews of 2026-12-30, under `overlay-setup` |

## Completion

- Current reports: [QA 2](qa-002.md) and [Analysis 2](analysis-002.md) for the target in Now; [QA 1](qa-001.md) and [Analysis 1](analysis-001.md) for the twelve scenarios, the how-to, the help text and the roadmap, on the target before Fix 1. Both rechecks show that the fix is the only difference between the two targets
- Acceptance: satisfied. Each of the twelve scenarios has a test and a trial by hand (QA 1). The full Pester suite on the final code: 192 passed, 0 failed (QA 2)
- Findings: 4 in all: 1 verified, 2 deferred, 1 duplicate
- Gaps not verified: macOS; a real Claude Code session with an empty `agent` (the result for the user's own settings file is a report from another repository, and the how-to says so); a console that is not UTF-8 with a default branch outside ASCII (ANALYSIS-002, deferred)
- Commit: the commit on `change/overlay-setup` that holds this entry. CI run: none (Crew has no CI check)
- OpenSpec tasks: 7 of 7
- Pushed: `change/overlay-setup` at `50ad97c`, on 2026-12-30, with the user's approval
- Merged: into `main` by fast-forward on 2026-12-30, with the user's approval, before `core-and-policies`. CI run: none (Crew has no CI check)
- Archived: 2026-12-30 as `archive/2026-12-30-overlay-setup`, with the two deltas merged into the main specs
