Ledger format: 1

# Ledger: core-and-policies

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 18:51
- Stage: 6. Close
- Target: the change commit `71aa6b9` and the records of gate B in `a11d977`, merged into `main`; the closing records change no implementation file
- Waiting for the user: nothing
- Next: nothing; the change is archived

## Current orchestrator

- Client / version: Claude Code 2.1.358
- Session identity: `70549fb8-09a7-423f-a75e-9312ec7f0ad8`
- Since (UTC): 2026-12-30 15:57
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-30 | Crew must be a foundation that each repository adjusts to its needs: its branches, its host, its set of agents, its flow, its rules for accepting a change and its rules for comments on a pull request. The approach of one more setting or add-on in Crew for each need is under review | The PM gave a review of the approach: a core, policies that a project can replace, and the project's own content |
| 2026-12-30 | The split into a core, policies and the project's own content is right, and so is the list of core rules, with one change: what needs the user's approval before it leaves the machine is a policy that a project can adjust, not a part of the core. The user's example: a message of the PM to an automated reviewer needs no reading by the user, and a message to a person does | Design decision 6: the stops for the user are defaults of the `approvals`, `delivery` and `feedback` policies. The core keeps only where approval comes from |
| 2026-12-30 | Plan a follow-up change for the split | This change is planned. No build before gate A |
| 2026-12-30 16:10 | Gate A: the user approved the plans of `core-and-policies` and `overlay-setup`, with `overlay-setup` built first and this change after it | The build of this change may start after the build of `overlay-setup`. Push, merge and archive still need the user's word |
| 2026-12-30 18:48 | Gate B: the user accepted `overlay-setup` and this change, confirmed the revision of the plan of this change, and approved the push of both change branches, the fast-forward of `main` first to `overlay-setup` and then to this change, the push of `main`, and the archive of both changes | The PM writes the revision of the plan and closes both changes: push, merge by fast-forward in the order of the stack, archive, push of `main` |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 1: tasks 1.1-1.3 | `50ad97c` | 2026-12-30 16:53 | 2026-12-30 17:10 | handed off | hand-back in History | none |
| Build 2 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 2: tasks 2.1-2.3 | `50ad97c` + `diff=04a2cd1ab8c0` | 2026-12-30 17:10 | 2026-12-30 17:14 | handed off | hand-back in History | none |
| Build 3 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 3: tasks 3.1-3.5 | `50ad97c` + `diff=d7d40c9e866d` | 2026-12-30 17:14 | 2026-12-30 17:22 | handed off | hand-back in History | none |
| Build 4 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | none | Group 4: tasks 4.1-4.3, and five corrections of sentences of group 3 | `50ad97c` + `diff=b1ee0b47d71d` | 2026-12-30 17:22 | 2026-12-30 17:30 | handed off | hand-back in History | none |
| QA 1 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | The finished change, groups 1 to 4, with the full Pester suite and the comparison of the sentences | `50ad97c` + `diff=f9aef9e36cca` | 2026-12-30 17:30 | 2026-12-30 17:47 | handed off: 10 findings | `qa-001.md` | QA-001-030 |
| Analysis 1 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | none | The finished change, groups 1 to 4; no full Pester run | `50ad97c` + `diff=f9aef9e36cca` | 2026-12-30 17:30 | 2026-12-30 17:35 | handed off: 15 findings | `analysis-001.md` | ANALYSIS-001-030 |
| Fix 1 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | ANALYSIS-001 to 009, 011, 012; QA-002, QA-008, QA-009 | Fix round 1 | `50ad97c` + `diff=f9aef9e36cca` | 2026-12-30 17:49 | 2026-12-30 18:02 | handed off | hand-back in History | none |
| QA 2 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | QA-001 to QA-009 | Recheck of fix round 1, with the full Pester suite | `50ad97c` + `diff=01111674025c` | 2026-12-30 18:02 | 2026-12-30 18:20 | handed off: 9 rechecks passed, no new finding | `qa-002.md` | QA-011-030 |
| Analysis 2 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | ANALYSIS-001 to 009, 011, 012 | Recheck of fix round 1; no full Pester run | `50ad97c` + `diff=01111674025c` | 2026-12-30 18:02 | 2026-12-30 18:07 | handed off: 11 rechecks passed, 2 new findings | `analysis-002.md` | ANALYSIS-016-030 |
| Fix 2 | developer | Claude Code 2.1.358 / claude-sonnet-5-6 | ANALYSIS-016, ANALYSIS-017 | Fix round 2 | `50ad97c` + `diff=01111674025c` | 2026-12-30 18:20 | 2026-12-30 18:29 | handed off | hand-back in History | none |
| QA 3 | qa | Claude Code 2.1.358 / claude-sonnet-5-6 | none | The final target after Fix 2: the full Pester suite, the two sentences, the hygiene of what was written since QA 2 | `50ad97c` + `diff=db97b78dab24` | 2026-12-30 18:29 | 2026-12-30 18:41 | handed off: no finding | `qa-003.md` | QA-011-030 |
| Analysis 3 | code-analyzer | Claude Code 2.1.358 / claude-opus-5-6 | ANALYSIS-016, ANALYSIS-017 | Recheck of fix round 2 | `50ad97c` + `diff=db97b78dab24` | 2026-12-30 18:29 | 2026-12-30 18:33 | handed off: 2 rechecks passed, no new finding | `analysis-003.md` | ANALYSIS-018-030 |

## Findings

Open 0 · deferred 5 · verified 18 · dismissed 0 · duplicate 4

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 1.3, 4.2; `crew-check` "Settings of a replaced policy" | warning | Yes | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 1.3; `policies` "Requirements about a policy describe its default" | warning | Yes | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 2.3, 3.1; one owner for each rule | warning | Yes | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-004 | [Analysis 1](analysis-001.md) | 3.1-3.3; one owner for each rule | warning | Yes | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-005 | [Analysis 1](analysis-001.md) | 2.1, 3.1, 3.4 | warning | Yes | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-006 | [Analysis 1](analysis-001.md) | 2.1, 2.2; `review-settings` "A project's team policy names another reviewer" | warning | Yes | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-007 | [Analysis 1](analysis-001.md) | 3.2; `policies` "The defaults keep the rules of before the split" | warning | Yes | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-008 | [Analysis 1](analysis-001.md) | 3.4; `policies` "No standing permission before the policies are read" | warning | Yes | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-009 | [Analysis 1](analysis-001.md) | 4.2 | suggestion | Yes, set by the PM: task 4.2 asks for what the core still binds, and the section leaves out rules that do | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-010 | [Analysis 1](analysis-001.md) | 1.3 | suggestion | No | deferred | PM | none |
| ANALYSIS-011 | [Analysis 1](analysis-001.md) | 4.2 | suggestion | Yes, set by the PM: both clients read a project's policy, and a copy of this default holds one client's path | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-012 | [Analysis 1](analysis-001.md) | 3.4 | suggestion | Yes, set by the PM: the sentence is in every session before any file is read, and it is no longer true | verified | Fix 1 | [Analysis 2](analysis-002.md) |
| ANALYSIS-013 | [Analysis 1](analysis-001.md) | 2.1, 3.1 | suggestion | No | deferred | PM | none |
| ANALYSIS-014 | [Analysis 1](analysis-001.md) | 4.2 | suggestion | No | deferred | PM | none |
| ANALYSIS-015 | [Analysis 1](analysis-001.md) | 1.1, 1.3 | suggestion | No | deferred | PM | none |
| QA-001 | [QA 1](qa-001.md) | 2.1, 2.2 | warning | As ANALYSIS-006 | duplicate | Fix 1 | duplicate of ANALYSIS-006; its fix passed [QA 2](qa-002.md) |
| QA-002 | [QA 1](qa-001.md) | 3.1; `policies` "The defaults keep the rules of before the split" | warning | Yes | verified | Fix 1 | [QA 2](qa-002.md) |
| QA-003 | [QA 1](qa-001.md) | 3.4 | warning | As ANALYSIS-005 | duplicate | Fix 1 | duplicate of ANALYSIS-005; its fix passed [QA 2](qa-002.md) |
| QA-004 | [QA 1](qa-001.md) | 3.1 | suggestion | As ANALYSIS-004 | duplicate | Fix 1 | duplicate of ANALYSIS-004; its fix passed [QA 2](qa-002.md) |
| QA-005 | [QA 1](qa-001.md) | 3.5 | suggestion | Yes, set by the PM: the list of the dropped sentences is the record that task 3.5 asks for | verified | PM | [QA 2](qa-002.md) |
| QA-006 | [QA 1](qa-001.md) | 4.2 | suggestion | As ANALYSIS-011 | duplicate | Fix 1 | duplicate of ANALYSIS-011; its fix passed [QA 2](qa-002.md) |
| QA-007 | [QA 1](qa-001.md) | 5.1 | suggestion | Yes, set by the PM: a pointer to a heading that this change renamed | verified | PM | [QA 2](qa-002.md) |
| QA-008 | [QA 1](qa-001.md) | 4.1; `policies` "A brief of a project with its own feedback policy" | suggestion | Yes, set by the PM: the scenario does not hold | verified | Fix 1 | [QA 2](qa-002.md) |
| QA-009 | [QA 1](qa-001.md) | `profile` "A profile's text contradicts a default policy" | suggestion | Yes, set by the PM: the scenario does not hold | verified | Fix 1 | [QA 2](qa-002.md) |
| QA-010 | [QA 1](qa-001.md) | 4.2; design decision 13 | suggestion | No | deferred | PM | none |
| ANALYSIS-016 | [Analysis 2](analysis-002.md) | 1.3; the fix of ANALYSIS-002 | suggestion | Yes, set by the PM: the help text of `crew check` says something that the script does not do, and Fix 1 wrote it | verified | Fix 2 | [Analysis 3](analysis-003.md) |
| ANALYSIS-017 | [Analysis 2](analysis-002.md) | 4.2; the fix of ANALYSIS-009 | suggestion | Yes, set by the PM: task 4.2 asks that the how-to agrees with the workflow, and the sentence gives a rule of the core in a narrower form | verified | Fix 2 | [Analysis 3](analysis-003.md) |

## History

### 2026-12-30 15:57 · Plan

- The plan was made with the OpenSpec propose skill, on the branch `change/core-and-policies` from `main` at `236a524`, after the three changes of 2026-12-30 were merged and archived. `openspec validate core-and-policies --strict` passed.
- What the PM read first: `roles/workflow.md` and `roles/pm.md` in full, the PM skill sources, the brief and profile templates, the build's copy table, the add-on part of `crew check`, and the requirements of the `profile`, `crew-check`, `distribution` and `review-settings` capabilities that the split would make false.
- The plan has a new capability, `policies`, with 13 requirements, and deltas for four capabilities. One requirement says that a requirement of another capability about a rule of a policy describes Crew's default, so the many requirements on reviews, approvals and comments stay as they are.
- Choices of the PM in the plan, for the user to check at gate A:
  - Six policies: `team`, `triage`, `approvals`, `delivery`, `feedback`, `close`. The user saw these names in the review.
  - A project replaces a whole policy file. There is no override of one rule, and no fallback to Crew's default where the project's file is silent: the PM asks.
  - A project turns its policy on with the `policies` list of the profile. The file has a fixed place beside the profile, as an add-on has.
  - The core keeps six limits (design decision 6). By the user's second decision, these rules of today become defaults that a project's policy can change: a person approves every plan, the PM asks before a push, and the team merges the pull request.
  - The PM output style gets shorter: the stops for the user move into the `approvals` policy. Until a session has read the policies, the PM acts on no standing permission.
  - The defaults keep today's words. QA compares the old and the new text sentence by sentence.
  - The loop keeps its six stages in every repository, and the developer stays Crew's. A project cannot replace those.
  - Crew ships no rules for automated reviewers. The how-to shows them as an example of a project's own `feedback` policy.
- Not in this plan: the two additions to `crew overlay` of the follow-up (turn off an `agent` setting of the user for the checkout; fill the base branch of a new profile). The roadmap lists both as not started.
- The build runs in a worktree of its own, because sessions on this machine read the kit from the main checkout.
- The PM read the planning files, the brief and this ledger for home paths, account and machine names, addresses, and names of a tool of one project: no hit. The user's words are paraphrased.

### 2026-12-30 16:03 · The second plan, and a correction of this plan

- The PM planned the two additions to `crew overlay` of the follow-up as the change `overlay-setup`, on its own branch from `main`. Both plans wait at gate A together. So the line "Not in this plan" of the Plan entry now means: planned as `overlay-setup`, and not built.
- The order of the two plans: both change `scripts/crew.ps1`, the two test files and the how-to, so they are built one after the other. The PM's recommendation: `overlay-setup` first, because it is small. This change then starts from its result: its branch moves to that commit before the build, which is safe because the branch holds planning files only.
- A correction before gate A: the proposal, the `policies` delta and the design's table said that the `team` policy answers who builds. That disagreed with the plan's own non-goal, that the developer stays Crew's, and with "The move", which gives `team` only the rules on reviews. The three places now say that `team` answers who reviews a change and when another role runs. `openspec validate core-and-policies --strict` passed after the edit.
- For the user to check at gate A, with the points of the Plan entry: a project's own builder role is not in this plan. A project chooses its reviewers and its other roles through its own `team` policy and the roles that its profile registers. The core's text names the developer in many rules, so a builder of the project needs its own change.

### 2026-12-30 16:10 · Gate A

- The user approved both plans and the order: `overlay-setup` first, then this change.
- The user also asked whether current projects need a migration after the build. The PM's answer, from the design's migration plan: no. A repository that replaces no policy needs no change; the kit is updated on each machine, and a new session reads the new files.
- This change starts from the change commit of `overlay-setup`, because both change the same script, tests and how-to. The PM moves this branch onto that commit before the build and records the new base commit in the brief. This change merges only after `overlay-setup`. When the user changes `overlay-setup` at gate B, this change is brought onto the result and the affected checks run again.

### 2026-12-30 16:53 · The start of the build

- `overlay-setup` is built, reviewed and committed as `50ad97c`. It waits for the user at gate B.
- The PM moved this branch onto `50ad97c`. The three commits of this plan hold planning files only, so nothing else changed. The base commit of this change is now `50ad97c`, and the brief says so. Where the plan names `236a524` as the base, read `50ad97c`: `roles/workflow.md` and `roles/pm.md`, which the sentence comparison of task 3.5 reads, are the same in both commits.
- Worktree: `D:\Code\ZeusApps.Crew\.worktrees\core-and-policies`, on the branch `change/core-and-policies`. The main checkout stays on `main`. The brief names the worktree and the change root in it.
- Identity before the build: `Summary: head=fbde39e baseline=50ad97c files=0 diff=e3b0c44298fc untracked=0/e3b0c44298fc`. The command leaves out the path `policies`, because the identity script refuses a path that does not exist. From the hand-back of Build 1 on, every run uses the full command of the brief.
- Build 1 started: the developer, group 1, tasks 1.1 to 1.3.

### 2026-12-30 16:54 · A correction of the plan before Build 1

- Task 1.1 asks for a test of each scenario of the `distribution` delta. Its second scenario, the same reading list in both `pm` skills, can pass only after task 3.3 has changed the skills. So Build 1 writes the tests of the first and the third scenario, and Build 3 writes the test of the second one with task 3.3. The brief now gives group 3 `tests/Build.Tests.ps1` for that one test. The tasks file keeps its text.
- The PM looked for tests that pin text of the workflow or the PM role, which groups 2 and 3 move: there is none. The tests of the build change a generated copy by hand and read the output style, and neither reads a rule.

### 2026-12-30 17:10 · Build 1 hand-back, task 5.1, Build 2 started

- Build 1 handed off group 1. It added the six policy files with front matter and heading only, the copy row and the generated folder in `scripts/build.ps1`, and the policy checks in `scripts/crew.ps1`, with their generated copies. It added 2 tests of the build, 13 tests of the check and 3 tests in overlay mode, and it changed two existing lines of the build tests: the pristine copy now holds `policies/`, and the test of the generated mark skips that folder, because a policy has no mark.
- The developer's checks: the build and its verify mode passed; the three test files together gave 173 passed and 1 failed, the failure in one of its own new tests; after the correction `tests/Check.Tests.ps1` alone gave 121 passed. It did not run its new tests against the older code, the full suite, or macOS. A trial of `crew check` in a scratch repository showed the new problem lines.
- The PM checked the hand-back: its own run of the identity command gives `files=25 diff=04a2cd1ab8c0 untracked=18/bef1be38fdae`, as the developer's does.
- Notes of the developer, for the reviewers. The check reports no unknown key in the front matter of a policy file, and the check of an add-on does. Under a replaced policy the older value errors of a setting still apply; design decision 9 removes only the error for a `final` list without QA.
- Task 5.1: the PM rewrote the roadmap while Build 1 ran: "Closed for change, open for extension", the section on the core, the policies and the project's own content with the table of the six policies, the tables "What a project may add or replace" and "What lives where", the rule on conflicts, the status row of step 6 and the block of 2026-12-30. The text says "built" and "not merged yet". The roadmap is outside the identity paths. QA reads it against the final rules.
- Build 2 started: the developer, group 2, tasks 2.1 to 2.3.

### 2026-12-30 17:14 · Build 2 hand-back, Build 3 started

- Build 2 handed off group 2. `roles/workflow.md` has the section "Core, policies and the project", with the three parts, the table of the six policies, the rules for the file in force, and the six limits of the core. `policies/team.md` and `policies/triage.md` hold their text. Its checks: the build and its verify mode passed, `tests/Build.Tests.ps1` 21 passed. Its own comparison of the sentences found no base sentence missing or in two files, other than the list below.
- The PM checked the hand-back: its own run of the identity command gives `files=28 diff=d7d40c9e866d untracked=18/329ba15d2d19`, as the developer's does. The PM read the new section.
- Sentences that Build 2 reworded, with the reason. The numbers are the developer's.
  1. Opening of the workflow: "This policy is for the orchestrator" became "The workflow is for the orchestrator". Named in "The move".
  2. Opening: "The PM role owns what to work on, the loop and the user gates; this file owns how work is delegated" became "The PM role owns what to work on and the loop; the workflow owns how work is delegated". The gates move to `approvals`.
  3. Opening: the sentence that listed the subjects of the file became "Each rule lives in one place: the core, or one of the policies `team`, `triage`, `approvals`, `delivery`, `feedback` and `close`". Named in "The move".
  4. "The review settings below say who reviews" became "The `team` policy says who reviews". A pointer.
  5. The opening paragraph of "The `review` setting" named four entries. It is split: `team` introduces `groups` and `final`, and `triage` introduces `fixRounds` and `suggestions`. The PM asked for this in the assignment; "The move" gave the whole paragraph to `team`.
  6. In `team`: "conflicts with the base" became "conflicts with this policy". The base layer no longer exists. Not named in "The move"; the PM accepts it.
  7. In `triage`, two pointers to "Finding triage and fix routing" became pointers to its own section "Gate and fix rounds".
  8. In `triage`: the pointer to "Comments on an open pull request" became a pointer to the `feedback` policy.
  9. In `triage`: "Review target identity" became "Review target identity" in the workflow. A pointer across files.
  10. In the workflow: the pointer to "Small findings outside the gate" became a pointer to the `triage` policy.
  11. In the workflow: "whatever the `review` setting says" became "whatever the `team` policy says". Not named in "The move"; the PM accepts it as a pointer.
  12. In "Add-ons": "only where the `review` setting names it" became "only where the `team` policy names it". Not named in "The move"; the PM accepts it as a pointer.
  13. In "Completion": "from each role of `final`, and the reports that the `review` setting requires for the groups" became "from each role that the `team` policy names for it, and the reports that the `team` policy requires for the groups". Under a project's own `team` policy the setting has no effect. Not named in "The move"; the PM accepts it.
- Sentences that Build 2 dropped: the heading "Layers, review settings and add-ons" and "Crew has three layers"; the "Base" bullet and the "Settings" bullet, which the three parts, the table and the six limits replace; and in the "Add-ons" bullet, "An add-on adds rules to the base" became "An add-on adds rules".
- The heading "The `review` setting" is in both `team` and `triage`. It is a heading and not a rule.
- A note of the developer for Build 3: the text on comments that goes to `feedback` names the severity gate and `fixRounds`, so it must point to the `triage` policy.
- Build 3 started: the developer, group 3, tasks 3.1 to 3.5, with the test of the reading list in both skills.

### 2026-12-30 17:22 · Build 3 hand-back, five corrections by the PM, Build 4 started

- Build 3 handed off group 3. The policies `approvals`, `delivery`, `feedback` and `close` hold their text. `roles/pm.md` has the new sentences in "The loop", the reworded "Profile" bullet and the reworded cells of the loop's table. The three sources of the `pm` skill give the reading list and the rule for the place of a policy's file. It updated the pointers in `roles/qa.md`, `templates/qa-report.md`, `templates/profile.md`, `docs/how-to.md` and `docs/ledger.md`, and added the bullet on the project's own policies to "Overlay mode". It added one test of the build, for the reading list in both generated skills. It set the files that it edited to LF line ends, as `.gitattributes` asks, after a test of the template copy failed once on CRLF. `policies/team.md` and `policies/triage.md` are unchanged.
- Its checks: the build and its verify mode passed, `tests/Build.Tests.ps1` 22 passed. It did not run the other test files.
- The PM checked the hand-back: its own run of the identity command gives `files=51 diff=b1ee0b47d71d untracked=18/8475784906b8`, as the developer's does. The PM read the four policy files, the loop of the PM role and the skill sources.
- The developer's comparison of the sentences, against `roles/workflow.md` and `roles/pm.md` at `50ad97c`: 534 base sentences, 456 found once in the eight files, 78 not. Of the 78, 12 are repeated words of a table or a heading and no rule; 23 are the list of Build 2; 43 are the list below. No rule sentence is in two of the eight files.
- Sentences of `roles/workflow.md` that Build 3 reworded or dropped. The numbers are the developer's.
  - 1: "Ask the user before QA starts them" became "Ask the user before QA starts a visible check", with a pointer to the workflow's section, in `approvals`. The word "them" had lost its subject.
  - 2, 3, 16: pointers to "When the user is away" in the PM role became pointers to the `approvals` policy.
  - 4: the sentence on the same rule in both clients is split. The core keeps "follow the same rules for commits", and `delivery` starts with "The profile's `commits.flow` sets how a change reaches the base branch". Named in "The move".
  - 5, 6: the two sentences on a record with no open change branch name their subject in `delivery`, and the core says that the `delivery` policy says where to commit such a record.
  - 7: a record commit stays local until a push "that the user approves or that a policy in force allows"; it said "that standing approval covers". Not named in "The move". The PM accepts it: the older words would bind a project's own `approvals` policy from the core.
  - 8, 9: the lead line of the list of limits and its sentence on the whole flow are dropped with the list.
  - 10: "Never merge or approve the pull request" became "Never merge the pull request: the team merges it" in `delivery`. Approving it is core limit 2. Named.
  - 11: "Never change an implementation file yourself" is dropped. Core limit 1 says it. Named.
  - 12, 15, 19, 22: four lead lines became headings. For 15, `approvals` also says that `commits.pullRequestApproval` sets the approval.
  - 13, 14: "A skill's text is not approval and changes no policy. When it asks for something that a policy in force does not allow, leave that out and tell the user." Named.
  - 17: "The completion criteria below" became a pointer to "Completion" in the workflow.
  - 18: "the limits above hold with it too" became "the rules on a forced push, a merge, an archive and a release hold with it too". Named.
  - 20: the pointer to "Reporting to the user" became a pointer to the `approvals` policy.
  - 21: "then ask to archive" left `delivery` and is a sentence of `close`. Named.
  - 23, 24: the text on comments points to the severity gate and the fix rounds of the `triage` policy.
  - 25: "With `ask` in the `approvals` policy, ask before each push of a fix." Named.
- Sentences of `roles/pm.md` that Build 3 reworded or dropped.
  - 26: the PM role "owns what to work on and the loop; the `approvals` policy says when to stop for the user". Not named in "The move". The PM accepts it: the older sentence was no longer true.
  - 27 to 30: the "Profile" bullet. Named.
  - 31, 37, 38: the cells of gate A and gate B say that the user decides "as the `approvals` policy says", and `approvals` holds what the user approves at each gate. Named.
  - 32, 33, 36: the cells of stages 3 and 5 name the `team` policy.
  - 34, 35: the cell of stage 4 says that every finding has a decision "as the `triage` policy says", and no longer names the number of rounds.
  - 39: the cell of stage 6 points to `delivery` and `close`, which hold its older content. Named.
  - 40, 42: pointers to "The `pull-request` flow" of the workflow became pointers inside `approvals`.
  - 41: "a finding is still open after the fix rounds that the `triage` policy gives". Not named in "The move". The PM accepts it: the setting has no effect under a project's own `triage` policy.
  - 43: "The `delivery` policy says where a change that needs an earlier one starts."
- Two new sentences in "The loop" of the PM role: to read the workflow and the policies in force before the first repository work of a session, and until then to act on no standing permission; and what the policies in force say. The first has other words than core limit 6 in the workflow, so that no sentence is in two files.
- Three points that the developer left to the PM, and two more from the PM's read. Each is a rule that the split left in the wrong place, or with two owners. The PM decides to correct all five, and gives them to the developer with Build 4:
  - The definition of the base branch is only in `delivery`, and the core uses the term. The core gets the definition; `delivery` keeps the rule that a change starts from that branch.
  - `delivery` says "ask to push it" in the `merge` flow. The stop belongs to `approvals`, so `delivery` says to push when the `approvals` policy allows it.
  - `triage` and `feedback` both say that the severity gate does not apply to a finding from a comment. The owner is `feedback`; `triage` says that the `feedback` policy decides.
  - `close` says "ask to archive". The stop belongs to `approvals`, so `close` says to archive when the `approvals` policy allows it.
  - The PM role says "plan the next step and stop at gate A". It says "up to gate A", because the `approvals` policy owns the stop.
- With the defaults, none of the five changes what the PM does: the default `approvals` policy asks before a push and an archive, and the default `feedback` policy keeps the gate away from a finding from a comment.
- Build 4 started: the developer, group 4, tasks 4.1 to 4.3, with the five corrections.

### 2026-12-30 17:30 · Build 4 hand-back, the revision of the plan that waits for the user, review started

- Build 4 handed off group 4 and the five corrections. The corrections, each with its new text: the workflow's "Base branch and worktrees" starts with the definition of the base branch, and `delivery` says "Start each change from the base branch"; `delivery` says "push it when the `approvals` policy allows it"; `triage` says "The `feedback` policy says whether the gate applies to a finding from a comment on a pull request"; `close` says "After the team merges the pull request, archive the change when the `approvals` policy allows it"; the PM role says "After closing, plan the next step, up to gate A".
- Group 4: `templates/profile.md` describes the `policies` key and what a project may replace; `templates/brief.md` has the "Policies" line; `README.md` has one bullet with a pointer to the how-to. In `docs/how-to.md`: the introduction and its table name the policies; the section on the base is now "Core, policies and the project" with the table of the six policies; the new section "Your own policy" has when to write one, the steps, what the core still binds, the cost, and the full example of a `feedback` policy for automated reviewers; "Pull requests in a team repository" says that it describes the default policies.
- Two choices of the developer in the example, which the PM accepts, because both follow the follow-up of 2026-12-30: a comment of an automated reviewer that would change agreed behavior or scope, and is not wrong or irrelevant, still waits for the user; and a round is one pass over the new comments of the automated reviewers, recorded in the ledger's History.
- The developer's checks: the build and its verify mode passed; `tests/Check.Tests.ps1` and `tests/Build.Tests.ps1` 143 of 143 passed. It tried the steps of "Your own policy" in a scratch repository with a temporary home folder: with the name in `policies`, `crew check` reported no problem for the policy; without it, the warning for a file that is not in use.
- The PM checked the hand-back: its own run of the identity command gives `files=55 diff=f9aef9e36cca untracked=18/80501f2f6227`, as the developer's does. The PM read the new section of the how-to and the example.
- A revision of the plan that is drafted and not written. The corrections of this build differ from "The move" in `design.md` and from the text of task 1.1: the test that moved to task 3.3, the split of the opening paragraph on the `review` setting, the five corrections above, and the rewordings that the PM accepted in the entries of Build 2 and Build 3. The OpenSpec update skill asks for the user's confirmation before an edit of a planning file, so the PM showed the draft to the user and did not write it. Until the user confirms, `design.md` and `tasks.md` have their text of gate A, and this ledger is the record of the corrections. No requirement, scope or task count changes.
- Review started on the finished change, for the four groups together, as the brief says: QA 1 with the full Pester suite and its own comparison of the sentences, and Analysis 1 with no full run. Reserved: `qa-001.md` with QA-001 to QA-030, and `analysis-001.md` with ANALYSIS-001 to ANALYSIS-030.

### 2026-12-30 17:49 · QA 1 and Analysis 1, triage, Fix 1 started

- QA 1 on the finished change (`diff=f9aef9e36cca`, the same before and after): the full Pester suite 211 of 211 passed; the verify mode of the build and `openspec validate --strict` passed. Of the 19 new tests, 18 fail with the scripts of `50ad97c`, and the last one fails with the older skill sources. Trials of `crew check`, of overlay mode, of the steps of "Your own policy" and of the Codex install in scratch folders passed. Not performed: macOS, a live session of either client with the changed kit, the how-to steps with an installed plugin. QA's own comparison of the sentences: 534 base units, 453 found once, 81 not: 12 repeated headings or words of a table, 68 in the lists of this ledger, 1 in no list (QA-005). Findings: 3 warnings and 7 suggestions.
- Analysis 1 on the same target: 8 warnings and 7 suggestions; seven trials of `crew check` in scratch folders; no Pester run. Its count of the words that the PM reads in a session: 7561 before the change, 8635 after it.
- Triage. The reports give 25 findings, none critical. Four of QA's are duplicates of the analyzer's. Sixteen get a fix in round 1, five are deferred.
- Fixed in round 1, warnings:
  - ANALYSIS-001: an unchanged copy of the default `team` or `triage` policy gets the warning that `review.groups`, `review.final` and `review.fixRounds` have no effect, because the defaults write the short names. The defaults get the full names, and a test uses the six default files as a project's files.
  - ANALYSIS-002: Crew's checks of a value still apply to a setting of a policy that the project replaces, and two messages contradict each other. The PM's choice: one rule, that Crew's checks of a setting's value apply only while Crew's default of its policy is in force, and a check that joins two settings only while both are defaults. The rule for `review.final` without QA of design decision 9 becomes one case of it. The checks of the JSON shape and of `commits.defaultBranch` stay.
  - ANALYSIS-003: the stop after the last fix round is in `triage` and in `approvals`. `triage` owns it; `approvals` says in "When else to stop" that it stops when another policy in force says to ask the user.
  - ANALYSIS-004, with QA-004 as its duplicate: `feedback` reads a value of `approvals`, `delivery` names an approval of the user, and `approvals` reads `commits.flow`. Each sentence goes to its owner, and the stop before the push of a fix moves to `approvals` in the same edit.
  - ANALYSIS-005, with QA-003 as its duplicate: the core makes a visible check an exception that needs the user, and points to a section that no longer says so. The core says that the `approvals` policy says whether to ask first.
  - ANALYSIS-006, with QA-001 as its duplicate: three sentences of the core name QA's report or QA's evidence, which a project's `team` policy can give to another role. They name the report by its purpose.
  - ANALYSIS-007 and QA-002: `close` starts the archive only after a pull request, and since the PM's correction of 17:22 no file tells the PM to ask before an archive. QA is right that the correction lost the question. `close` says when the archive comes, for both flows, and `approvals` says to ask first.
  - ANALYSIS-008: the gates and the other stops were in the PM role, which stays in the session; they are now in a file that the PM reads once, and a summary of a long session can drop that text. The PM's choice: the PM role says to read the policies again after the session's context was summarized, and core limit 6 says the same. No client was tested for what it keeps.
- Fixed in round 1, suggestions for which the PM sets the blocking disposition:
  - ANALYSIS-009: the how-to gives the six limits as all that binds a policy, and other rules of the core bind it too. Task 4.2 asks for what the core still binds.
  - ANALYSIS-011, with QA-006 as its duplicate: the default `delivery` policy holds a path of one client's kit, so a project's copy of it is wrong for the other client. It names the ledger format with no path.
  - ANALYSIS-012: four places still say that the PM role holds the user's gates, one of them in the text that is in every Claude Code session before any file is read. `roles/pm-output-style.md` joins the permitted paths for this fix.
  - QA-008: the scenario of the brief asks that the brief says that the other policies are Crew's defaults; the template's line does not ask for it.
  - QA-009: the scenario of the profile asks that the PM tells the user that such a rule belongs in the project's own policy; the PM role names the profile, the add-on and the role as places for the fix.
- Corrected by the PM, in its own files:
  - QA-005: the sentence "Add-ons: rules that a project turns on." of the workflow at `50ad97c` is dropped with the three bullets on layers, which the new section "Core, policies and the project" replaces. It joins the list of the dropped sentences of the entry of 17:14. The rule is not lost: "Add-ons" of the workflow says that a project turns an add-on on.
  - QA-007: the roadmap's row of step 4 pointed to the older heading. It points to "Core, policies and the project's own content".
- Deferred, with a row in Follow-ups:
  - ANALYSIS-010: two readers of front matter in `crew check`, one for an add-on and one for a policy.
  - ANALYSIS-013: the text of every session grew by 14 %, and part of it repeats. Design decision 7 expected about the same size.
  - ANALYSIS-014: the how-to repeats the table of the policies and the limits of the core.
  - ANALYSIS-015: two new tests repeat others. Its other half, that no test holds the six names of the kit, is covered by the new test of ANALYSIS-001.
  - QA-010: the example of the how-to has five changes against the default, and design decision 13 gives four. The fifth, that a comment of an automated reviewer goes through the severity gate, was in the PM's assignment of Build 4, from the follow-up of 2026-12-30. The PM keeps it and adds it to the revision of the design that waits for the user.
- The revision of the plan that waits for the user grows by this round: the rule of ANALYSIS-002 as one sentence of the `crew-check` delta, the fifth change of the example in design decision 13, the reading of the policies after a summary in design decisions 6 and 7, and the owners of the sentences above in "The move".
- Fix 1 started: the developer, the sixteen findings above less the two that the PM corrected. Rechecks after it: QA 2 with the full suite, and Analysis 2.

### 2026-12-30 18:02 · Fix 1 hand-back, rechecks started

- Fix 1 handed off the fourteen findings. The PM checked the hand-back: its own run of the identity command gives `files=56 diff=01111674025c untracked=18/a7f3c4f93409`, as the developer's does, and it read the corrected sentences of `approvals`, `close`, the core limits, the PM role and the output style.
- The developer's checks: the build and its verify mode passed; `tests/Check.Tests.ps1` and `tests/Build.Tests.ps1` 147 of 147 passed; the full suite was not run. It repeated the analyzer's trials in scratch repositories with a temporary home folder: unchanged copies of the six defaults with every setting set give no line about a policy or a setting; a project's own `delivery` with standing approval and no `commits.flow` gives no line; with no replaced policy the two errors still come.
- ANALYSIS-001: the defaults `team` and `triage` write `review.groups`, `review.final`, `review.fixRounds` and `review.suggestions`. One new test uses copies of the six defaults, with the six names written out.
- ANALYSIS-002: one function in `crew check` says whether Crew's default of a policy is in force. Turned off under a replaced policy: for `team`, that a name in `review.groups` or `review.final` is a reviewer that is on, and that `review.final` names QA; for `triage`, the range of `review.fixRounds` and the values of `review.suggestions`; for `approvals`, the values of `commits.pullRequestApproval` and that it needs the `pull-request` flow; for `delivery`, the values of `commits.flow`, that `commits.pullRequestSkill` is a registered skill, and both errors that ask for the `pull-request` flow. Unchanged: the JSON shape, unknown keys, `commits.defaultBranch`, `models`, `addons`, and the warning for a setting with no effect. Three new tests. The how-to says the rule in one sentence.
- ANALYSIS-003: `approvals` says "another policy in force says to ask the user" in "When else to stop"; `triage` loses "Continue independent work meanwhile; silence is not approval", which `approvals` keeps, and keeps "Other findings continue".
- ANALYSIS-004: `feedback` and the example say "Push the fix when the `approvals` policy allows it"; `approvals` says under `ask` to ask also before each later push to the change branch; `delivery` says "for a pull request, when the `approvals` policy allows it"; at gate B the user approves the delivery that the `delivery` policy describes.
- ANALYSIS-005: the core says that for a visible check the `approvals` policy says whether to ask first.
- ANALYSIS-006: three sentences of the core name the review that the `team` policy gives for the finished change, and no longer QA.
- ANALYSIS-007 and QA-002: `close` says "After the change is in the base branch, archive it when the `approvals` policy allows it"; `approvals` says to ask before the archive of a change that is in the base branch.
- ANALYSIS-008: the PM role says to read the workflow and the policies again when the session's context was summarized; core limit 6 says that the limit holds again after a summary until they are read again. The developer added the same to the how-to's copy of limit 6.
- ANALYSIS-009: the how-to says that the other rules of the workflow and of the PM role bind a policy too, with three examples that the developer checked against the workflow.
- ANALYSIS-011: `delivery` names the ledger format with no path. No file of `policies/` holds a path of the kit.
- ANALYSIS-012: the output style, the Codex skill, the first table of the how-to and the first paragraph of the PM role say that the skill loads the workflow and the policies, that the role holds the loop, and that the `approvals` policy holds the stops for the user.
- QA-008: the brief template and the workflow's bullet say that the brief also says that the other policies are Crew's defaults. QA-009: the "Profile" bullet of the PM role names the project's own policy as the place for a rule that changes what a policy says.
- The developer notes that the rule of ANALYSIS-002 is in no delta and not in design decision 9. It is in the revision of the plan that waits for the user.
- Rechecks started on the new target: QA 2 for its findings, with the full Pester suite, the hygiene of the files that Git would commit and the PM's corrections of QA-005 and QA-007; Analysis 2 for its findings. Reserved: `qa-002.md` with QA-011 to QA-030, and `analysis-002.md` with ANALYSIS-016 to ANALYSIS-030.

### 2026-12-30 18:20 · QA 2 and Analysis 2, triage, Fix 2 started

- QA 2 on the target after Fix 1 (`diff=01111674025c`, the same before and after): its nine findings passed the recheck, the four duplicates among them; no new finding. The full Pester suite 215 of 215 passed; the verify mode of the build and `openspec validate --strict` passed; the hygiene check of the files that Git would commit passed. Unchanged copies of the six defaults pass `crew check` for the built files of both clients. QA compared the stops of the defaults with the text of `50ad97c`: the question before a push, before each push of a fix, before an archive in both flows, the stop after the last fix round, the question before a visible check and the hygiene check before the change commit are as before; in the `merge` flow the question before an archive is now written out. Not performed: macOS, a live session of either client, a session that a client summarized, the how-to steps with an installed plugin.
- Analysis 2 on the same target: its eleven fixed findings passed the recheck, with 14 trials of `crew check` in scratch repositories and the policy tests of `tests/Check.Tests.ps1`, 17 of 17. The rule of ANALYSIS-002 is one mechanism with no special case beside it; no check in the list had to stay, and none still applies that the rule should turn off. Fix 1 left no rule with two owners. Two new suggestions, both about a sentence that Fix 1 wrote.
- The PM marks as verified: ANALYSIS-001 to 009, 011 and 012 with Analysis 2; QA-002, QA-005, QA-007, QA-008 and QA-009 with QA 2. The duplicates QA-001, QA-003, QA-004 and QA-006 passed QA 2 too.
- ANALYSIS-016: the help text of `crew check` says that the checks of the JSON shape always apply. Under a replaced policy that holds for the two lists `review.groups` and `review.final` and for unknown keys; for the other five settings the check of the type is part of the check of the value and is off with it. The behavior follows the rule and stays. The entry of 18:02 in this ledger has the same wrong sentence ("Unchanged: the JSON shape"): read it as the two list checks and the unknown keys.
- ANALYSIS-017: the how-to says that the PM commits no implementation file of an open change on the base branch. The core says more: no implementation file and no open change. The narrower words came from the PM's assignment of Fix 1.
- Triage: both get a fix in round 2, and the PM sets the blocking disposition. Each is one sentence that this change wrote and that is not true as written.
- Fix 2 started: the developer, the two sentences. Rechecks after it: Analysis 3 for the two findings, and QA 3 with the full suite on the final target and the hygiene of what was written since QA 2.

### 2026-12-30 18:29 · Fix 2 hand-back, rechecks started

- Fix 2 handed off the two sentences. The help text of `crew check` says: "The checks that review.groups and review.final are lists, and the check for unknown keys, always apply." The how-to says that the PM commits no implementation file and no open change on the base branch. The developer found the first claim in the name of one test too and corrected that name; no behavior changed.
- The developer's checks: the build and its verify mode passed; `tests/Check.Tests.ps1` and `tests/Build.Tests.ps1` 147 of 147 passed; the full suite was not run.
- The PM checked the hand-back: its own run of the identity command gives `files=56 diff=db97b78dab24 untracked=18/a7f3c4f93409`, as the developer's does, and it read both sentences in the sources and in the built copies of both clients.
- Rechecks started on the final target: Analysis 3 for ANALYSIS-016 and ANALYSIS-017, and QA 3 with the full Pester suite. Reserved: `qa-003.md` with QA-011 to QA-030, and `analysis-003.md` with ANALYSIS-018 to ANALYSIS-030.

### 2026-12-30 18:33 · Analysis 3

- Analysis 3 on the final target (`diff=db97b78dab24`, the same before and after): ANALYSIS-016 and ANALYSIS-017 passed the recheck, with five trials of `crew check` for the help sentence; no new finding. It put the older versions of the seven changed files into a scratch clone and got the identity of the target before Fix 2 again, so Fix 2 changed the help sentence, the test name, the how-to sentence and their built copies, and nothing else. The code of `scripts/crew.ps1` is the same when comments are left out.
- The PM marks ANALYSIS-016 and ANALYSIS-017 as verified with Analysis 3. No finding is open. QA 3 still runs.

### 2026-12-30 18:41 · QA 3, acceptance and the change commit

- QA 3 on the final target (`diff=db97b78dab24`, the same before and after): the full Pester suite 215 of 215 passed, with none skipped; the verify mode of the build and `openspec validate --strict` passed. With the three changed places put back in a scratch clone, the identity of QA 2's target comes again, and the script's code is the same when comments are left out. Both sentences are true. The lines of the roadmap's list "From `core-and-policies`" agree with their findings. The hygiene of what was written since QA 2 passed; `analysis-003.md` was written at the same time and was left out. No finding. Not performed: macOS, a live session of either client, a session that a client summarized, the how-to steps with an installed plugin.
- The PM's own checks on the final target: the identity command gives the same summary line; the verify mode of the build says that the 66 generated files are up to date; `openspec validate core-and-policies --strict` passes. The PM read the final section "Core, policies and the project" of the workflow and the corrected sentences of both fix rounds.
- Acceptance. All four groups are built, and group 5 is the PM's text in the roadmap. Three reviews by QA and three by the code analyzer cover the final target. No finding is open: 18 verified, 5 deferred with a row in Follow-ups, 4 duplicates. The PM checked the 15 tasks on this evidence.
- The PM's own hygiene search over what was written after QA 3 read the files: `analysis-003.md`, `qa-003.md`, the entries of this ledger since 18:29 and `tasks.md`. It looked for account and machine names, names of persons, addresses, home paths, words for secrets and names of one project's tools, over the change folder and over the rule files, the templates, the how-to, the README and the roadmap. No hit in text that this change wrote: the hits are the reviewers' own descriptions of their hygiene checks, and one line of the role contract that is older than the change.
- The change commit holds the implementation files, the built copies for both clients, the six reports, the brief, the task list, this ledger and `docs/roadmap.md`. Nothing is pushed.

### 2026-12-30 18:48 · Gate B and the revision of the plan

- The PM reported both changes at gate B: what each does, what was checked, the PM's own choices (the rule to read the policies again after a summary, the checks of a value under a replaced policy, the fifth change of the example, the suggestions that it sent to a fix against the default, and its own mistake with the question before an archive), what is not verified, the deferred findings, and the revision of the plan that waited.
- The user accepted both changes and approved all that the PM asked for. The decision is in User decisions.
- The PM wrote the revision with the user's confirmation, as the OpenSpec update skill asks. `design.md`: core limit 6 holds again after a summary of the session's context (decisions 6 and 7); the size of the text that the PM reads, as counted (decision 7); the rule for Crew's checks of a value, and the full names of the settings in the defaults (decision 9); five changes in the example, with the severity gate for a comment of an automated reviewer, which answers QA-010 (decision 13); three rows of "The move"; and the section "Corrections during the build". `tasks.md`: tasks 1.1 and 3.3. The `crew-check` delta: one new requirement with three scenarios. `openspec validate core-and-policies --strict` passes after it.
- The revision changes no implementation file, so the accepted target stays as it is.

### 2026-12-30 18:51 · Close

- The PM committed the records of gate B and the revision of the plan as `a11d977`, pushed `change/overlay-setup` and `change/core-and-policies`, and merged both into `main` by fast-forward, in the order of the stack.
- The archive, on `main`: the delta of `policies` makes the new main spec with its 13 requirements; `crew-check` gets four requirements, `distribution` one; two requirements of `profile` and one of `review-settings` change, each with one new scenario. `openspec validate --specs` passes for the 12 main specs after the merge of the deltas.
- The follow-ups: ANALYSIS-010, 013, 014 and 015 are in `docs/roadmap.md`, in the list "From `core-and-policies`", with the trial that nobody made for ANALYSIS-008. QA-010 is answered by design decision 13 of the revised plan.
- The roadmap says that `overlay-setup` and `core-and-policies` are done: merged on 2026-12-30 with the user's approval and archived.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| ANALYSIS-010 | One reader for the front matter of an add-on and of a policy in `crew check` | `docs/roadmap.md`, at the close |
| ANALYSIS-013 | The text that the PM reads in every session grew by 14 %; shorten the repeats | `docs/roadmap.md`, at the close |
| ANALYSIS-014 | The how-to repeats the table of the policies and the limits of the core | `docs/roadmap.md`, at the close |
| ANALYSIS-015 | Two tests of `crew check` repeat others | `docs/roadmap.md`, at the close |
| QA-010 | The fifth change of the example in the how-to is not in design decision 13 | The revision of `design.md` that waits for the user at gate B |

## Completion

- Current reports: [QA 3](qa-003.md) and [Analysis 3](analysis-003.md) for the target in Now; [QA 2](qa-002.md) and [Analysis 2](analysis-002.md) for the target after Fix 1; [QA 1](qa-001.md) and [Analysis 1](analysis-001.md) for every scenario of the five deltas, the comparison of the sentences, the documents and the roadmap, on the target before Fix 1. QA 3 and Analysis 3 each show that two sentences and one test name are the only difference between the last two targets
- Acceptance: satisfied. Each scenario of the five deltas has a test, a trial or the sentence of a rule file that covers it (QA 1, with the scenarios of the brief and of the profile corrected in Fix 1 and passed in QA 2). The comparison of the sentences leaves no base sentence unaccounted for (QA 1, QA 2). The stops of the defaults are as at `50ad97c` (QA 2, Analysis 2). The full Pester suite on the final code: 215 passed, 0 failed (QA 3)
- Findings: 27 in all: 18 verified, 5 deferred, 4 duplicate
- Gaps not verified: macOS; a live session of Claude Code or Codex with the changed kit; what a session keeps of the policies after a client summarizes its context (ANALYSIS-008: the rule to read them again is in, untried); the steps of "Your own policy" with an installed plugin (they were tried with the built files in scratch repositories)
- The revision of the plan: written on 2026-12-30 on the user's confirmation at gate B. `design.md`: decisions 6, 7, 9 and 13, three rows of "The move", and the new section "Corrections during the build". `tasks.md`: the test of the reading list moves from task 1.1 to task 3.3. The `crew-check` delta: the requirement "Value checks follow the default policy"
- Commit: the commit on `change/core-and-policies` that holds this entry, on top of the change commit of `overlay-setup` (`50ad97c`). CI run: none (Crew has no CI check)
- OpenSpec tasks: 15 of 15
- The change commit: `71aa6b9`. After it the identity command gives `files=56 diff=d4ee2ee15b09 untracked=0`, because the 18 new files are tracked now; the commit was made from the tree that QA 3 reviewed, and the working tree was clean after it
- Pushed: `change/core-and-policies` at `a11d977`, on 2026-12-30, with the user's approval
- Merged: into `main` by fast-forward on 2026-12-30, with the user's approval, after `overlay-setup`. CI run: none (Crew has no CI check)
- Archived: 2026-12-30 as `archive/2026-12-30-core-and-policies`, with the five deltas merged into the main specs
