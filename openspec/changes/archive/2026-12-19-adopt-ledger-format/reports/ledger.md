Ledger format: 1
# Ledger: adopt-ledger-format

Only the PM writes this file. It follows [the ledger format](../../../../../docs/ledger.md), written by hand until task 1.1 makes the template (design decision 7).

## Now

- Updated (UTC): 2026-12-19 20:00
- Stage: 6. Close. Gate B passed
- Target: the closing commit on branch `change/adopt-ledger-format`, then `main`
- Waiting for the user: nothing
- Next: none. The follow-ups go to the roadmap

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `3244445a-e976-4197-9da4-05efb2a840c3`
- Since (UTC): 2026-12-19 19:50
- Previous owner: `af643411-3c77-453f-8325-14909a44c4d0`, which ended at gate B

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-18 22:20 | Old ledgers are not named in the instructions. The ledger is always `reports/ledger.md` with a format line, `crew migrate` converts an older ledger once, and `crew check` lists open changes that need it | Proposal, `ledger` spec and `crew-check` spec |
| 2026-12-19 19:55 | Gate B: "okay, go ahead", after the PM's advice on the six deferred suggestions. The change is merged as built. QA-022 is dismissed. ANALYSIS-004 (templates copied with no "Do not edit" mark) becomes its own small change. ANALYSIS-005, 023, 024 and 025 become one cleanup before any ledger format 2 | Push, merge and close; Follow-ups; roadmap |
| 2026-12-18 22:52 | Gate A: "fix specs first, then proceed with the plan", after the summary with the three changes to the user's wording (plain file moves instead of `git mv`, no "stop" in the rule, the PM writes the Now block and the decisions) | The step 1 specs are restored as `93074eb`. Areas 1 to 3 may start |

## Runs

Specialists are general-purpose agents of the client that follow the role files that step 1 built in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 1: tasks 1.1-1.3 | `751716a` | 2026-12-18 22:55 | 2026-12-18 22:57 | handed off | `templates/`, `scripts/build.ps1`, `tests/Build.Tests.ps1`, `docs/ledger.md`, generated templates; handoff in History | none |
| Build 2 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 2: tasks 2.1-2.3 | `751716a` + Build 1 | 2026-12-18 22:58 | 2026-12-18 22:59 | handed off | `roles/`, `skills/pm.shared.md`, `docs/how-to.md`, `README.md`, generated files; handoff in History | none |
| QA 1 | qa | Claude Code 2.1.353 / sonnet | none | Milestone, areas 1 and 2 | `751716a` + `files=25 diff=49f9d4e981d1 untracked=3/6cf438ea0e7c` | 2026-12-18 23:00 | 2026-12-18 23:03 | handed off | [`qa-001.md`](qa-001.md) | QA-001-020 (used QA-001, QA-002) |
| Analysis 1 | code-analyzer | Claude Code 2.1.353 / claude-opus-5-5, effort high | none | Milestone, areas 1 and 2 | same as QA 1 | 2026-12-18 23:00 | 2026-12-18 23:05 | handed off | [`analysis-001.md`](analysis-001.md) | ANALYSIS-001-020 (used 001-005) |
| Build 3 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Fix round 1: QA-001, QA-002, ANALYSIS-002, ANALYSIS-003 | `751716a` + `files=25 diff=49f9d4e981d1 untracked=3/6cf438ea0e7c` | 2026-12-18 23:06 | 2026-12-18 23:07 | handed off | `docs/ledger.md`, `templates/ledger.md`, `roles/workflow.md`, `scripts/build.ps1`, `tests/Build.Tests.ps1`, generated files; handoff in History | none |
| Build 4 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 3: tasks 3.1-3.4 | `751716a` + `files=27 diff=7ae3001e0cec untracked=5/13d5bfa17ef1` | 2026-12-18 23:07 | 2026-12-18 23:17 | handed off | `scripts/crew.ps1`, `tests/Migrate.Tests.ps1`, `tests/Check.Tests.ps1`, generated scripts; trial copies outside the repository; handoff in History | none |
| QA 2 | qa | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Milestone, area 3, and rechecks of QA-001 and QA-002 | `751716a` + `files=32 diff=d749fb050c86 untracked=6/78f60a1c9030` | 2026-12-18 23:18 | 2026-12-18 23:25 | handed off | [`qa-002.md`](qa-002.md) | QA-021-040 (used QA-021, QA-022) |
| Analysis 2 | code-analyzer | Claude Code 2.1.353 / claude-opus-5-5, effort high | none | Milestone, area 3, and rechecks of ANALYSIS-002 and ANALYSIS-003 | same as QA 2 | 2026-12-18 23:18 | 2026-12-18 23:26 | handed off | [`analysis-002.md`](analysis-002.md) | ANALYSIS-021-040 (used 021-026) |
| Build 5 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Fix round 2: QA-021, ANALYSIS-021, ANALYSIS-026 | `751716a` + `files=32 diff=d749fb050c86 untracked=6/78f60a1c9030` | 2026-12-18 23:28 | 2026-12-18 23:31 | handed off | `scripts/crew.ps1`, `tests/Migrate.Tests.ps1`, `tests/Check.Tests.ps1`, `roles/pm.md`, `docs/ledger.md`, generated files; handoff in History | none |
| QA 3 | qa | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Fix tier: recheck of QA-021 | `751716a` + `files=32 diff=34334ce9dd02 untracked=6/fff6505b632a` | 2026-12-18 23:31 | 2026-12-18 23:33 | handed off | [`qa-003.md`](qa-003.md) | QA-041-050 (none used) |
| Analysis 3 | code-analyzer | Claude Code 2.1.353 / claude-opus-5-5, effort high | none | Fix tier: recheck of ANALYSIS-021, ANALYSIS-022, ANALYSIS-026 | same as QA 3 | 2026-12-18 23:31 | 2026-12-18 23:33 | handed off | [`analysis-003.md`](analysis-003.md) | ANALYSIS-041-050 (none used) |

## Findings

Open 0 · deferred 5 · verified 8 · dismissed 1 · duplicate 1

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-004 | [Analysis 1](analysis-001.md) | Design decision 1 | suggestion | No | deferred | PM | not needed |
| ANALYSIS-005 | [Analysis 1](analysis-001.md) | 1.2 | suggestion | No | deferred | PM | not needed |
| ANALYSIS-023 | [Analysis 2](analysis-002.md) | 3.1 | suggestion | No | deferred | PM | not needed |
| ANALYSIS-024 | [Analysis 2](analysis-002.md) | 3.1, 3.3 | suggestion | No: the two copies agree today. The trigger comes with format 2 | deferred | PM | not needed |
| ANALYSIS-025 | [Analysis 2](analysis-002.md) | 3.3 | suggestion | No | deferred | PM | not needed |
| QA-001 | [QA 1](qa-001.md) | `ledger` spec "Sections"; 2.1 | warning | Yes: the workflow and the template point to rules that the kit does not ship | verified | none | [QA 2](qa-002.md) |
| QA-002 | [QA 1](qa-001.md) | 2.1 Verify | warning | Yes: task 2.1 asks that the workflow name each section where it uses it, and the Now block is not named | verified | none | [QA 2](qa-002.md) |
| QA-021 | [QA 2](qa-002.md) | `ledger` spec scenario "Archived changes"; `crew-check` scenario "Archived changes" | warning | Yes: on Windows, `ARCHIVE` in a path is the same folder as `archive`, and `migrate` then changes an archived change | verified | none | [QA 3](qa-003.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | `ledger` spec "Rewritten and added-only parts" | suggestion | Yes: the template's rule leaves out moving a finding's row, so it contradicts the spec. Fixed in the same line as QA-001 | verified | none | [Analysis 2](analysis-002.md) |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | `ledger` spec "Resume from the ledger" | suggestion | Yes: "read the marker first" contradicts the required resume order, and the severity cannot make required behavior optional | verified | none | [Analysis 2](analysis-002.md); its regression is ANALYSIS-026 |
| ANALYSIS-021 | [Analysis 2](analysis-002.md) | `ledger` spec "Resume from the ledger"; design decision 3 | warning | Yes: an old run in state `assigned` becomes `not recorded`, so the resume rule never checks an interrupted run | verified | none | [Analysis 3](analysis-003.md) |
| ANALYSIS-022 | [Analysis 2](analysis-002.md) | Design decision 3 | suggestion | No, but the PM fixes the design text, because it is the PM's file | verified | none | [Analysis 3](analysis-003.md) |
| ANALYSIS-026 | [Analysis 2](analysis-002.md) | `ledger` spec "Resume from the ledger" | suggestion | Yes: the shipped `docs/ledger.md` and the PM role give two resume orders that differ, and only one checks a running run's outputs and identity, which the spec requires | verified | none | [Analysis 3](analysis-003.md) |
| QA-022 | [QA 2](qa-002.md) | `crew-check` "Ledgers that need migration" | suggestion | No: OpenSpec change names are kebab-case and have no spaces. Dismissed at gate B: the case cannot occur | dismissed | none | not needed |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | `ledger` spec "Sections" | warning | Duplicate of QA-001 | duplicate | none | see QA-001 |

## History

### 2026-12-18 22:56 · PM decisions before Build 1

- The areas run one after the other, not 2 and 3 in parallel as `tasks.md` allows. Area 2 runs the build, which copies `scripts/crew.ps1` into `plugin/` and `codex/`, and area 3 changes that script. Running them together would give generated files from a half-done script.
- QA and the code analyzer review areas 1 and 2 together, then area 3, as `tasks.md` says.

### 2026-12-18 22:57 · Build 1 hand-back

- Tasks 1.1 to 1.3 are written. `templates/ledger.md` starts with the version line, and the build puts its mark on line 2. `templates/findings.md` and its generated copies are removed. `docs/ledger.md` is version 1, with the outcome `not recorded` and a Migration section.
- Checks: the build and `-Verify` passed. Pester: 42 passed, 1 failed. The failure is the `Check.Tests.ps1` test that treats every built role and template as a shadowed name, because `crew.ps1` still reserves `findings`. Task 3.3 changes that, so the failure is expected until Build 3. The developer called the run partial for this reason. The PM records it as handed off, because every assigned task is done.
- Identity: `head=751716a baseline=751716a files=9 diff=d5b31b9ee789 untracked=3/6cf438ea0e7c`.
- The PM checked the generated template: line 1 is the version line, line 2 is the mark, and the eight headings come in order.

### 2026-12-18 22:59 · Build 2 hand-back

- Tasks 2.1 to 2.3 are written. The workflow, the PM role, the developer role, the `pm` skill text, `docs/how-to.md` and `README.md` name only `reports/ledger.md`. The migration rule is in the workflow's mixed-client section, and the resume order is in the PM role's loop.
- Checks: the build and `-Verify` passed. The search for `findings.md` and `handoff.md` found nothing. Pester gave the same single expected failure as Build 1.
- Identity: `head=751716a baseline=751716a files=20 diff=346041aa439e untracked=2/81b281db135a`.
- The developer left the word "handoff" in `roles/contract.md`, where it means a hand-back, not a file. The PM agrees: step 3 rewrites hand-backs.
- PM check: the workflow points to `{{crew}}/docs/ledger.md`, but the build ships only `docs/how-to.md`, so that path does not exist in `plugin/` or in `~/.crew/`. The reviewers get this as a lead to confirm, not as a finding.

### 2026-12-18 23:05 · QA 1 and Analysis 1 triage, and fix round 1

- Both reports: no critical finding; the identity was the same before and after each review. Only the known Pester failure remains.
- QA-001: fix. The build copies `docs/ledger.md` into the kit. Before that, the line that names the old ledgers and the table "Changes from the current findings.md" leave `docs/ledger.md`, so the generated copies pass the "No other ledger name" search. The reasons in that table are in the proposal and in Git history. ANALYSIS-001 is its duplicate.
- QA-002: fix. The workflow names the Now block in its rule for a change of state.
- ANALYSIS-002: fix in the same pass. The template's line 5 restates a rule of `docs/ledger.md` and leaves part of it out. Once `docs/ledger.md` ships, the line only points to it.
- ANALYSIS-003: fix. The workflow's mixed-client section follows the resume order of the PM role, and the takeover question stays in one file.
- ANALYSIS-004: deferred. Copied templates with no mark would drop the build's special case, but that changes design decision 1, which the user approved. To be offered to the user at gate B.
- ANALYSIS-005: deferred. The hard-coded version in the build test changes anyway when the format changes.
- Rechecks: QA rechecks QA-001 and QA-002, and the analyzer rechecks ANALYSIS-002 and ANALYSIS-003, in the milestone review of area 3. That review covers the same tree, so no separate fix review is needed.

### 2026-12-18 23:07 · Build 3 hand-back

- QA-001: `docs/ledger.md` is in the build's copy table and in the build test tree. Its line on the older ledgers and the section on changes from them are removed. QA-001, QA-002, ANALYSIS-002 and ANALYSIS-003 now await verification.
- ANALYSIS-002: template line 5 points to the ledger format and restates no rule.
- QA-002: the workflow has a rule to rewrite the Now block at each change of state.
- ANALYSIS-003: the workflow's resume bullet points to "The loop" in the PM role, and keeps only the marker update and the numbering.
- Checks: the build wrote 6 files and `-Verify` passed with 32 generated files. Pester gave the same single expected failure. The search for the older names found nothing, also in `docs/ledger.md`.
- Identity: `head=751716a baseline=751716a files=27 diff=7ae3001e0cec untracked=5/13d5bfa17ef1`.

### 2026-12-18 23:08 · Spec correction by the PM

- The `ledger` spec scenario "No other ledger name" searched all generated files. By design decision 3, `crew.ps1` is the one place that knows the older formats, and the build copies it into `plugin/bin/` and `codex/crew/bin/`, so the scenario contradicted the design. The scenario now searches Markdown files only: `roles/`, `skills/`, `templates/`, `docs/` (except the roadmap, which records the decision) and the generated Markdown in `plugin/` and `codex/`. This follows the user's intent, that the instructions name no older format. `openspec validate --strict` passes.

### 2026-12-18 23:17 · Build 4 hand-back

- Tasks 3.1 to 3.4 are written: `crew migrate`, the ledger warning in `crew check`, and `ledger` as the reserved template name. Pester: 70 passed, 0 failed. The build and `-Verify` passed.
- The search for the older names hits only the two generated copies of `crew.ps1`, as the corrected spec scenario allows.
- Trial on copies outside the repository; every old line was kept in each:
  - Git.6 `stage-and-commit` with its `handoff.md`: 367 of 367 lines; 31 runs, all `not recorded`; 48 findings. Not read: Gates, Choices for the user's review, Finding details and history, Completion assessment.
  - WorkLog `extract-dashboard-shell`: 106 of 106; 42 runs, 8 of them `running`; 11 findings. Not read: Current state, Finding details and history, Completion assessment.
  - Bell Tower `reassert-session-background`: 30 of 30; 3 runs, 2 `running`; no findings table. Not read: Orchestrator notes.
  - Crew `extract-core-kit`, copied into an open folder: 332 of 332; nothing mapped, because that ledger already has the new headings. The PM would fill those sections from the kept text.
- Developer choices for the reviewers: the old text sits in a fenced block under "Before format 1", so its headings do not mix with the ledger's; line endings become LF; a run state other than reserved, running or returned becomes `not recorded`; an unknown finding status counts as open. A `ledger.md` that is not current with no older ledger is an error with no change.
- Identity: `head=751716a baseline=751716a files=32 diff=d749fb050c86 untracked=6/78f60a1c9030`.

### 2026-12-18 23:27 · QA 2 and Analysis 2 triage, and fix round 2

- Both reports: no critical finding, no mutation of the target, Pester 70 of 70. QA's own check of the task 3.4 trial found every line of the four originals in the migrated ledgers.
- Rechecks: QA-001 and QA-002 verified by QA 2. ANALYSIS-002 and ANALYSIS-003 verified by Analysis 2.
- QA-021: fix. The archive test ignores letter case in `migrate` and in `check`, with a test for each.
- ANALYSIS-021: fix. The old run state `assigned` becomes `running`, like `reserved` and `running`, so the resume rule checks the run. Three of the four real open ledgers use `assigned`.
- ANALYSIS-026: fix. The PM role owns the resume order and adds the check of a running run's outputs and target identity. The Resuming section of `docs/ledger.md` points to the PM role instead of giving its own order. This is a regression of the ANALYSIS-001 fix, which made `docs/ledger.md` ship.
- ANALYSIS-022: the PM changes design decision 3 to match the code: each older format is converted straight to the current one. The analyzer rechecks the text.
- QA-022, ANALYSIS-023, ANALYSIS-024 and ANALYSIS-025: deferred under the severity gate. To be offered to the user at gate B with ANALYSIS-004 and ANALYSIS-005.

### 2026-12-18 23:31 · Build 5 hand-back

- QA-021: the archive test ignores letter case in `migrate` and in `check`, with an `ARCHIVE` test for each.
- ANALYSIS-021: `assigned` becomes `running`, with a fixture row and an assertion.
- ANALYSIS-026: the PM role's loop says to check a running run's outputs and target identity, then record its real outcome and end time. It also says that History is read only for the findings being triaged. The Resuming section of `docs/ledger.md` points to the loop. `roles/workflow.md` already pointed there and is unchanged.
- Checks: the build and `-Verify` passed. Pester: 72 passed, 0 failed. The developer's first run failed on its own fixture row count, which it fixed before the green run. The search for the older names over Markdown found nothing.
- Identity: `head=751716a baseline=751716a files=32 diff=34334ce9dd02 untracked=6/fff6505b632a`.

### 2026-12-18 23:33 · Analysis 3 recheck

- ANALYSIS-021, ANALYSIS-022 and ANALYSIS-026 verified. No regression.
- The analyzer noted that the table of design decision 3 still named only `reserved` and `running`. The PM added `assigned` there, so the plan matches the verified code. This is a text fix in the PM's own file, and the behavior was verified in the code and the tests, so no further run is needed.

### 2026-12-18 23:33 · QA 3 recheck, and acceptance

- QA-021 verified: `ARCHIVE`, `Archive` and `archive` are refused by `migrate` and skipped by `check`, with the script and both generated copies. No regression.
- PM acceptance checks on the final tree: Pester 72 passed, 0 failed; `build.ps1 -Verify` up to date with 32 files; `openspec validate --strict` passed; the older-names search over Markdown found nothing; the hygiene search over the files written after QA 2 found only pattern names in reports and spec text.
- Tasks 1.1 to 3.4 are ticked. Task 4.1 is done at closing, after the merge, as in step 1. The roadmap's open question about the file name is answered now.
- This repository has no CI workflow, so the merge rule's CI run does not apply. Recorded in Completion.

### 2026-12-19 20:00 · Takeover, gate B and closing

- This session took over from `af643411`, which ended at gate B with no run active. The Now block, the Runs and the Git state agreed: the acceptance commit `fde6544` on the branch, a clean tree, no run without an outcome.
- The PM advised the user on the six deferred suggestions: merge as built, dismiss QA-022, give ANALYSIS-004 its own change, and gather the rest in one cleanup before format 2. The user approved this and the push and merge.
- Task 4.1 is done: the roadmap shows step 2 done, and its open question already had its answer. The follow-ups are in the table below and in the roadmap.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| ANALYSIS-004 | Copy `templates/*.md` with no "Do not edit" mark; drop the ledger's special case in `build.ps1`, its line-order test and the rule in `docs/ledger.md`; reword design decision 1 | Roadmap, "Small changes": its own change, approved by the user on 2026-12-19 |
| ANALYSIS-005 | The line-order test reads the version line from the source template, not a literal | Roadmap, "Small changes": the cleanup before format 2; moot if ANALYSIS-004 is done first |
| ANALYSIS-023 | One table of finding statuses in `crew migrate` | Roadmap, "Small changes": the cleanup before format 2 |
| ANALYSIS-024 | One helper for "is the ledger current" in `migrate` and `check` | Roadmap, "Small changes": the cleanup before format 2 |
| ANALYSIS-025 | Remove the test that repeats the reserved-name loop test | Roadmap, "Small changes": the cleanup before format 2 |

## Completion

- Current reports: [QA 2](qa-002.md) and [Analysis 2](analysis-002.md) for areas 1 to 3, with the fix rechecks [QA 3](qa-003.md) and [Analysis 3](analysis-003.md). [QA 1](qa-001.md) and [Analysis 1](analysis-001.md) cover areas 1 and 2 before fix round 1.
- Acceptance: every scenario of the `ledger` and `crew-check` specs has a test or a recorded manual check. The trial on four real ledgers kept every line (task 3.4, checked again by QA 2).
- Findings: 15 in all. 8 verified, 1 duplicate, 1 dismissed, 5 deferred suggestions with follow-ups, none open.
- Not verified: macOS (no system available). Codex: the same script and the same generated text, but no Codex session ran in this change. A sandbox that blocks `.git` writes was not tried; `crew migrate` runs no Git command.
- Commit: acceptance `fde6544` and the closing commit on branch `change/adopt-ledger-format`, merged into `main` by fast-forward on 2026-12-19. No CI workflow exists in this repository, so there is no CI run ID.
- OpenSpec tasks: 1.1 to 4.1 done.
