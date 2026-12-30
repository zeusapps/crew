Ledger format: 1

# Ledger: core-and-policies

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 16:10
- Stage: 2. Build; not started: it waits for the change commit of `overlay-setup`
- Target: baseline `236a524`; no implementation yet
- Waiting for the user: nothing
- Next: When `overlay-setup` has its change commit: move this branch onto that commit, make a worktree, then Build 1 for group 1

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

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

No review has run yet.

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

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: none yet
- Acceptance: not started
- Findings: none yet
- Gaps not verified: nothing is built
- Commit: the plan is committed on `change/core-and-policies`; no implementation commit yet. CI run: none (Crew has no CI check)
- OpenSpec tasks: 0 of 15
