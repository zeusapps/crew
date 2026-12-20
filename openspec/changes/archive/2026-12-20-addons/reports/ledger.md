Ledger format: 1

# Ledger: addons

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-20 11:39
- Stage: 6. Close done: merged and archived
- Target: `f3af746` + `files=55 diff=44ec9ed6d40f untracked=12/906e5f9bb143`
- Waiting for the user: nothing
- Next: plan the next roadmap step and stop at gate A

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `5755e614-b68c-430a-ad17-be9137e4c9c9`
- Since (UTC): 2026-12-20 09:07
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-20 09:07 | "continue" after the lighter-context archive | Planning of step 4 starts |
| 2026-12-20 09:15 | Step 4 as planned is not the right thing: Crew is "open for extensions and closed for modifications"; not every product needs Azure, "countless reviews and reworks" or extra subagents; Crew is "a set of extra rules the user can configure and extend the base package" | Step 4 becomes a base, settings and add-ons. The roadmap records it |
| 2026-12-20 09:19 | The split into base and add-ons is right; the default rules of who reviews what, when and how often need "a way to override"; Azure is an add-on | The `review` setting and the `azure` add-on are in this change |
| 2026-12-20 09:44 | Gate A: "yes, let's give this a try" | The plan is committed and Build 1 starts |
| 2026-12-20 11:35 | Gate B: "yes", to the question that asked to push `change/addons`, fast-forward `main` and push `main` | Push and merge; archiving waits for its own approval |
| 2026-12-20 11:39 | "yes", to the question that asked to archive the change and push the archive commit to `main` | The change is archived; its deltas go into the main specs |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.353 / sonnet | none | Tasks 1.1-1.5 | `f3af746`, `files=0` | 2026-12-20 09:44 | 2026-12-20 09:49 | handed off | Group 1 sources and generated files; handoff in History | none |
| QA 1 | qa | Claude Code 2.1.353 / sonnet | none | Milestone: tasks 1.1-1.5 | `f3af746` + `files=29 diff=358ffff4ea96 untracked=0/e3b0c44298fc` | 2026-12-20 09:49 | 2026-12-20 09:55 | handed off | [`qa-001.md`](qa-001.md) | QA-001-020 (used 001-002) |
| Analysis 1 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Milestone: tasks 1.1-1.5 | same as QA 1 | 2026-12-20 09:49 | 2026-12-20 09:54 | handed off | [`analysis-001.md`](analysis-001.md) | ANALYSIS-001-020 (used 001-011) |
| Build 2 | developer | Claude Code 2.1.353 / sonnet | none | Fix round 1: ANALYSIS-001 to ANALYSIS-011 | `f3af746` + `files=29 diff=358ffff4ea96 untracked=0/e3b0c44298fc` | 2026-12-20 09:55 | 2026-12-20 09:58 | handed off | Group 1 sources and generated files; handoff in History | none |
| Analysis 2 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Fix tier: recheck of ANALYSIS-001 to ANALYSIS-011 | `f3af746` + `files=34 diff=7a13386a1619 untracked=0/e3b0c44298fc` | 2026-12-20 09:58 | 2026-12-20 10:03 | handed off | [`analysis-002.md`](analysis-002.md) | ANALYSIS-021-030 (used 021-023) |
| Build 3 | developer | Claude Code 2.1.353 / sonnet | none | Tasks 2.1-2.4; fix round 2: ANALYSIS-010, 021-023 | `f3af746` + `files=34 diff=7a13386a1619 untracked=0/e3b0c44298fc` | 2026-12-20 10:03 | 2026-12-20 10:06 | handed off | Group 2 sources and generated files; handoff in History | none |
| Build 4 | developer | Claude Code 2.1.353 / sonnet | none | Tasks 3.1-3.3 | `f3af746` + `files=45 diff=a9be4e11f5a4 untracked=8/f9b28c7d9ff7` | 2026-12-20 10:06 | 2026-12-20 10:15 | handed off | Group 3 sources and generated files; handoff in History | none |
| QA 2 | qa | Claude Code 2.1.353 / sonnet | none | Milestone: groups 2 and 3, and the final target | `f3af746` + `files=53 diff=acaf44eb133b untracked=12/eba9481430f7` | 2026-12-20 10:15 | 2026-12-20 10:20 | handed off | [`qa-002.md`](qa-002.md) | QA-021-040 (none used) |
| Analysis 3 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Milestone: groups 2 and 3, and the final target; recheck of ANALYSIS-010, 021-023 | same as QA 2 | 2026-12-20 10:15 | 2026-12-20 10:21 | handed off | [`analysis-003.md`](analysis-003.md) | ANALYSIS-031-050 (used 031-038) |
| Build 5 | developer | Claude Code 2.1.353 / sonnet | none | Fix round: ANALYSIS-031 to 038; task 3.4 | `f3af746` + `files=53 diff=acaf44eb133b untracked=12/eba9481430f7` | 2026-12-20 10:21 | 2026-12-20 10:29 | handed off | Sources of groups 1-3 and generated files; handoff in History | none |
| Analysis 4 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Fix tier: recheck of ANALYSIS-031 to 038 and task 3.4 | `f3af746` + `files=55 diff=84e2a87a161a untracked=12/906e5f9bb143` | 2026-12-20 10:29 | 2026-12-20 10:34 | handed off | [`analysis-004.md`](analysis-004.md) | ANALYSIS-051-060 (used 051) |
| Build 6 | developer | Claude Code 2.1.353 / sonnet | none | Fix round: ANALYSIS-051 | `f3af746` + `files=55 diff=84e2a87a161a untracked=12/906e5f9bb143` | 2026-12-20 10:34 | 2026-12-20 10:50 | handed off | `scripts/crew.ps1`, `tests/Check.Tests.ps1`, generated copies; handoff in History | none |
| Analysis 5 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Fix tier: recheck of ANALYSIS-051 | `f3af746` + `files=55 diff=44ec9ed6d40f untracked=12/906e5f9bb143` | 2026-12-20 10:50 | 2026-12-20 10:53 | handed off | [`analysis-005.md`](analysis-005.md) | ANALYSIS-061-070 (none used) |
| QA 3 | qa | Claude Code 2.1.353 / sonnet | none | Final target: regression after Builds 5 and 6, hygiene | `f3af746` + `files=55 diff=44ec9ed6d40f untracked=12/906e5f9bb143` | 2026-12-20 10:53 | 2026-12-20 10:58 | handed off | [`qa-003.md`](qa-003.md) | QA-041-060 (none used) |

## Findings

Open 0 · deferred 0 · verified 23 · dismissed 1 · duplicate 1

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | [`analysis-001.md`](analysis-001.md) | 1.1; review-settings | warning | yes: a `final` without `qa` blocks the commit rule and verify. PM decision: `final` always names `qa`; plan updated | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-002 | [`analysis-001.md`](analysis-001.md) | 1.1, 1.4 | warning | yes: "never relaxes" contradicts the `review` override | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-003 | [`analysis-001.md`](analysis-001.md) | 1.1 | warning | yes: QA text names the removed tiers | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-004 | [`analysis-001.md`](analysis-001.md) | 1.2; design 1 | warning | yes: an add-on could place its role outside `review` | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-005 | [`analysis-001.md`](analysis-001.md) | 1.1 | suggestion | yes: the stop rule twice; breaks the change's acceptance (each rule once) | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-006 | [`analysis-001.md`](analysis-001.md) | 1.1 | suggestion | yes: recheck rules in two sections; breaks the change's acceptance (each rule once) | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-007 | [`analysis-001.md`](analysis-001.md) | 1.2 | suggestion | yes: two add-on rules twice; breaks the change's acceptance (each rule once) | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-008 | [`analysis-001.md`](analysis-001.md) | 1.2 | suggestion | yes: the conflict rule in two files; breaks the change's acceptance (each rule once) | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-009 | [`analysis-001.md`](analysis-001.md) | 1.1 | suggestion | yes: completion and Accept read as fixed reviews; breaks "A small product"; breaks the change's acceptance (each rule once) | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-010 | [`analysis-001.md`](analysis-001.md) | 1.1, 1.2, 1.5 | suggestion | yes: fixed lists of three specialists; breaks the change's acceptance (each rule once) | verified | Build 3 | [`analysis-003.md`](analysis-003.md) |
| ANALYSIS-011 | [`analysis-001.md`](analysis-001.md) | 1.4, 1.5 | suggestion | yes: Crew add-on names and review limits copied; breaks the change's acceptance (each rule once) | verified | Build 2 | [`analysis-002.md`](analysis-002.md) |
| ANALYSIS-021 | [`analysis-002.md`](analysis-002.md) | 1.1 | suggestion | yes: regression of ANALYSIS-003; the light-review naming rule twice; breaks each rule once | verified | Build 3 | [`analysis-003.md`](analysis-003.md) |
| ANALYSIS-022 | [`analysis-002.md`](analysis-002.md) | 1.4 | suggestion | yes: regression of ANALYSIS-001 against ANALYSIS-011; a review limit copied into the profile template | verified | Build 3 | [`analysis-003.md`](analysis-003.md) |
| ANALYSIS-023 | [`analysis-002.md`](analysis-002.md) | 1.4 | suggestion | yes: regression of ANALYSIS-002; the sentence order lets the profile sections read as overrides | verified | Build 3 | [`analysis-003.md`](analysis-003.md) |
| ANALYSIS-031 | [`analysis-003.md`](analysis-003.md) | 3.2 | suggestion | yes: a project add-on with a Crew name is not reported without a profile; the name checks act differently | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-032 | [`analysis-003.md`](analysis-003.md) | 3.2 | suggestion | yes: a second key check for `review`; two mechanisms for one job | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-033 | [`analysis-003.md`](analysis-003.md) | 2.3 | suggestion | yes: the bug hunter add-on restates workflow and role rules; breaks task 2.3 | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-034 | [`analysis-003.md`](analysis-003.md) | 2.3 | suggestion | yes: the Azure add-on restates the hygiene rule; breaks task 2.3 | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-035 | [`analysis-003.md`](analysis-003.md) | 2.1 | suggestion | yes: four reviewer rules in three roles, and a registered reviewer gets none; breaks each rule once | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-036 | [`analysis-003.md`](analysis-003.md) | 2.1 | suggestion | yes: no boundary between the bug hunter and QA's heuristics; duplicate reviews, against the user's goal | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-037 | [`analysis-003.md`](analysis-003.md) | 2.1, 2.2 | suggestion | yes: fixed lists of three specialists and two report templates; the same class as ANALYSIS-010 | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-038 | [`analysis-003.md`](analysis-003.md) | 3.1, 3.3 | suggestion | yes: tests that check one behavior twice: remove the Build add-on edit test, rename the Check test; the Install test stays, task 3.3 asks for it | verified | Build 5 | [`analysis-004.md`](analysis-004.md) |
| ANALYSIS-051 | [`analysis-004.md`](analysis-004.md) | 3.2; review-settings | suggestion | yes: regression of the ANALYSIS-032 fix; a `review` written as a list skips every review check, so the scenario "A profile with no final QA review" fails for that shape | verified | Build 6 | [`analysis-005.md`](analysis-005.md) |
| QA-001 | [`qa-001.md`](qa-001.md) | 1.1 | warning | no: duplicate | duplicate | none | see ANALYSIS-003 |
| QA-002 | [`qa-001.md`](qa-001.md) | 1.3, 1.4 | suggestion | no | dismissed | none | n/a |

## History

### 2026-12-20 09:26 · Plan

- The plan has four groups: role text for review settings and add-ons, Crew's two add-ons, the scripts, and the close. `openspec validate addons --strict` passed.
- "Tools for each role" from the old step 4 comes with an add-on: the add-on names its tool, and the profile names the roles that may use it. There is no separate setting. The roadmap records it.
- Machine add-ons and a live Azure trial are left out (proposal, Non-goals).

### 2026-12-20 09:49 · Build 1 handoff

- Tasks 1.1-1.5 done. The `review` defaults are in `roles/workflow.md` only, in a new section "Layers, review settings and add-ons"; `roles/pm.md` points to it. The profile template describes `review` in its key list and leaves it out of the JSON block, so a copied profile does not restate the defaults. `templates/brief.md` is 40 lines. `docs/ledger.md` needed no change.
- Checks: `-Verify` passed; Pester 73 passed, 1 failed. The failed test is "passes the headings and keys of the profile template and the example": `crew check` still rejects `addons` until group 3. Expected.
- PM check: the identity matches the handoff, `-Verify` passed, and the workflow and PM role diffs match design decisions 1-4.

### 2026-12-20 09:55 · QA 1 and Analysis 1, triage

- QA 1: group 1 passes; Pester 73 passed, 1 failed (the expected profile test); hygiene passed; identity the same before and after. QA-001 (tier text in `roles/qa.md` and `templates/qa-report.md`) is a duplicate of ANALYSIS-003. QA-002 dismissed: the example leaves `review` out on purpose, so it shows the defaults; the brief template went from 38 to 40 lines, and the workflow's "about 30" still holds for the written brief.
- Analysis 1: identity the same before and after; 4 warnings, 7 suggestions.
- ANALYSIS-001: PM decision, within the user's goal of one independent review: `final` always names `qa`, because the commit rule and verify need a current QA report. The design, the `review-settings` and `crew-check` deltas, the proposal and task 1.1 now say so. `crew check` enforces it in group 3. `openspec validate addons --strict` passed. The user hears of it at gate B.
- ANALYSIS-002 to 004: fix. ANALYSIS-005 to 011: suggestions, fixed because each breaks the change's own acceptance (each rule once; the small-product scenario), as in step 3.
- The brief's group 1 paths now include `roles/qa.md`, `roles/pm-output-style.md` and `templates/qa-report.md`, which ANALYSIS-003 and 010 need.

### 2026-12-20 09:58 · Build 2 handoff

- ANALYSIS-001 to 011 fixed as each finding proposed, with the PM's decisions of the assignment. `-Verify` passed; Pester 73 passed, 1 failed (the expected profile test); no "tier" in `roles/` or `templates/`.
- PM check: the identity matches the handoff; `-Verify` passed.

### 2026-12-20 10:03 · Analysis 2 recheck and triage

- Identity the same before and after. ANALYSIS-001 to 009 and 011 verified. ANALYSIS-010 failed its recheck: the front-matter `description` of `roles/pm-output-style.md` still names three agents. It goes back to `reported`, then to fix round 2 of 2.
- ANALYSIS-021 to 023: regressions of the round 1 fixes, suggestions. Fixed because each breaks the change's acceptance (each rule once; the profile never relaxes a Crew rule).
- The four fixes are a few words each. They go with Build 3 (group 2) instead of a separate round, and QA 2 and Analysis 3 recheck them at the final target.

### 2026-12-20 10:06 · Build 3 handoff

- Tasks 2.1-2.4 done: `roles/bug-hunter.md`, `templates/bug-hunt-report.md`, `addons/bug-hunter/addon.md`, `addons/azure/addon.md`, the two Crew names in `scripts/crew.ps1`, the how-to. ANALYSIS-010, 021, 022 and 023 fixed as proposed.
- Checks: `-Verify` passed (38 files); Pester 73 passed, 1 failed (the expected profile test).
- PM check: the identity matches the handoff; `-Verify` passed; the two add-ons follow design decisions 3, 6 and 7 and restate no contract rule.

### 2026-12-20 10:15 · Build 4 handoff

- Tasks 3.1-3.3 done. The build copies `addons/*/addon.md` with no mark; `crew check` reads `addons` and `review` and reports each problem of design decision 5, with kit add-on names from the kit's `addons/` folder; the Install test finds both add-ons. Checks: `-Verify` passed (42 files); Pester 88 passed, 0 failed (Build 18, Check 40, Install 8, Migrate 22).
- The developer noted that the build replaces `{crew}` in the add-on copies. Every copy does that, so the design and the `distribution` delta said too much ("unchanged", "same text"). The PM corrected both; `openspec validate addons --strict` passed.
- PM check: the identity matches the handoff; `-Verify` passed.

### 2026-12-20 10:20 · QA 2 handoff, and a write to the user's home folder

- QA 2: no findings. Identity the same before and after. `-Verify` passed; Pester 88 passed, 0 failed; `crew check` in 45 disposable repositories covered every error of design decision 5, the old keys, a valid project add-on, the small-product profile, CRLF, BOM, an empty `addon.md` and a missing front matter end line; `crew check` changed no file; the install into a temporary home put both add-ons under `.crew/addons/`. macOS not performed.
- QA ran `install.ps1` once with a wrong parameter name (`-TestHome`; the name is `-TargetHome`). The script ignored the unknown name and installed into the user's real home folder: `~/.crew/`, `~/.codex/agents/` with four `crew-` roles, and `~/.agents/skills/crew-pm/`, all created at 10:18:21 UTC. Nothing of Crew was there before. The PM checked the creation times, found no older file in those three places, and removed them. The user's other skill in `~/.agents/skills/` was not touched. The user is told.
- Cause: `install.ps1` accepts an unknown parameter and then uses its default home. This is older than this change. Follow-up F-1; the PM decides after Analysis 3 whether this change takes it.

### 2026-12-20 10:21 · Analysis 3 and triage

- Analysis 3: identity the same before and after. ANALYSIS-010, 021, 022 and 023 verified. Eight new suggestions, ANALYSIS-031 to 038; a trial showed ANALYSIS-031.
- All eight go to Build 5, each for the reason in its Blocking cell. ANALYSIS-038 in part: the Install test of task 3.3 stays.
- The analyzer noted that an add-on's `role` is not checked against the known roles. Not a finding: the PM starts only Crew's roles and registered roles. No action.
- F-1: this change takes it as task 3.4, because the gap caused a real write to the user's home folder during this change. `tasks.md` has the new task.

### 2026-12-20 10:29 · Build 5 handoff

- ANALYSIS-031 to 038 fixed as proposed, with the PM's decisions. Task 3.4: `install.ps1` has `[CmdletBinding()]`; a new Install test passes `-TestHome` with a temporary `-TargetHome` and checks that the call fails and writes nothing. The handoff did not use the return block's form; its content was complete.
- Checks: `-Verify` passed (42 files); Pester 89 passed, 0 failed (Build 17, Check 41, Install 9, Migrate 22).
- PM check: the identity matches the handoff; `-Verify` passed; `~/.crew`, `~/.codex/agents` and `~/.agents/skills/crew-pm` are still absent.

### 2026-12-20 10:34 · Analysis 4 recheck and triage

- Identity the same before and after. ANALYSIS-031 to 038 verified; no role lost a rule in the ANALYSIS-035 move. Task 3.4 holds: in a temporary copy without `[CmdletBinding()]`, the new Install test fails; with it, the test passes. Pester 89 passed; `-Verify` passed.
- ANALYSIS-051: a regression of the ANALYSIS-032 fix. Fixed: it lets a profile skip the base's final QA review by a wrong shape. `commits` had the same gap before this change; the same fix covers it.
- The analyzer noted that task 3.1 still said "unchanged". The PM corrected the task text, as for the design after Build 4.

### 2026-12-20 10:50 · Build 6 handoff

- ANALYSIS-051 fixed: `review` and `commits` given as a list get "An entry of '<key>' must be an object. Fix the json." A new Check test covers both keys. `-Verify` passed; Pester 90 passed, 0 failed (Build 17, Check 42, Install 9, Migrate 22).
- PM check: the identity matches the handoff; `-Verify` passed.

### 2026-12-20 10:50 · PM hygiene search

- The search over the diff from `f3af746` and the untracked files found one hit: `testResults.xml` at the repository root, a Pester result file written at 10:10 UTC during Build 4. It held the computer name and the account name. It is not in the review target and was never committed. The PM deleted it. Follow-up F-2.

### 2026-12-20 10:53 · Analysis 5 recheck, and QA 3

- ANALYSIS-051 verified: identity the same before and after; a list for `review` or `commits` fails with "An entry of '<key>' must be an object"; the new test fails on a copy without the fix. `"review": []` and `"commits": []` now fail too, which matches the object shape of the design. Pester 90 passed; `-Verify` passed.
- QA 2 covers the target before Builds 5 and 6. Those builds rewrote how `crew check` reads the profile (ANALYSIS-032), moved the add-on name check (ANALYSIS-031), moved reviewer rules into the contract (ANALYSIS-035) and changed `install.ps1` (task 3.4). The analyzer rechecked each fix. QA 3 runs a regression review of the final target so that the final QA report is current, with the hygiene check over the reports written since QA 2.

### 2026-12-20 10:58 · QA 3 and acceptance

- QA 3: no findings. Identity the same before and after. `-Verify` passed; Pester 90 passed, 0 failed; 60 `crew check` trials in disposable repositories passed, among them a project add-on named `azure` with no profile and `review`/`commits` as lists, with no file changed; install into a temporary home passed twice; `install.ps1 -TestHome` failed and wrote nothing; all 8 generated specialist files carry "Reviewers"; hygiene over 41 committable files found nothing; no stray file at the root. macOS not performed.
- PM checks on the final tree: identity `f3af746` + `files=55 diff=44ec9ed6d40f untracked=12/906e5f9bb143`, the same as QA 3 and Analysis 5; `-Verify` passed; `openspec validate --all --strict` passed; the hygiene search over the change, `roles/`, `templates/`, `addons/`, `docs/` and `README.md` found only the contract's own list of secret kinds; `~/.crew`, `~/.codex/agents` and `~/.agents/skills/crew-pm` are still absent.
- `crew check` is the running app of this change: QA 2 and QA 3 ran it in 105 disposable repositories. Tasks 1.1 to 3.4 are ticked. Task 4.1 is done at closing.

### 2026-12-20 11:35 · Closing

- The user approved the push and the fast-forward of `main` at gate B. Task 4.1 is done: the roadmap shows step 4 done and lists F-2 as a small change. Archiving waits for the user's answer.

### 2026-12-20 11:39 · Archive

- The user approved the archive. `openspec archive addons --yes` moves the change to the archive and writes its deltas: new specs `addons` and `review-settings`; changes to `profile`, `crew-check`, `roles` and `distribution`.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| F-1 | `install.ps1` ignores an unknown parameter and installs into the real home folder (QA 2's accident). It should reject the call | this change, task 3.4, Build 5 |
| F-2 | A Pester run can leave `testResults.xml` at the repository root, with the computer and account names; nothing ignores it | `docs/roadmap.md`, small changes (added at closing) |

## Completion

- Current reports: [`qa-003.md`](qa-003.md) and [`analysis-005.md`](analysis-005.md) on the final target; [`qa-002.md`](qa-002.md) and [`analysis-003.md`](analysis-003.md) for groups 2 and 3, rechecked in [`analysis-004.md`](analysis-004.md); [`qa-001.md`](qa-001.md) and [`analysis-001.md`](analysis-001.md) for group 1, rechecked in [`analysis-002.md`](analysis-002.md)
- Acceptance: passed on Windows (see History)
- Findings: 23 verified, 1 dismissed, 1 duplicate; none open, none deferred
- Gaps not verified: macOS; a live `az` trial (left out by the proposal); no Codex or Claude Code session ran with the new bug hunter agent or the add-ons
- Commit: acceptance `58be931` and the closing commit on branch `change/addons`, merged into `main` by fast-forward on 2026-12-20, and its CI run: not run (this repository has no CI workflow)
- OpenSpec tasks: 1.1 to 4.1 done
